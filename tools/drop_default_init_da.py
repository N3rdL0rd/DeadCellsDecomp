#!/usr/bin/env python3
"""Drop bogus default initializers (`var x: T = "";` etc.) when a conservative
definite-assignment analysis proves the variable is assigned on every path
before any read.

usage: drop_default_init_da.py [--root DIR] [--dry]
"""
import argparse, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from variants import Source

DECL = re.compile(r'(?m)^(?P<i>[ \t]+)var (?P<n>\w+): (?P<t>[^=;{}]+?) = (?P<v>""|0|0\.0|false|null);[ \t]*$')
ASSIGN = re.compile(r'^(?P<n>\w+)\s*=')
READ = re.compile(r'\b\w+\b')

KEYWORDS = {'if','else','while','for','switch','case','default','return','break',
            'continue','try','catch','finally','throw','do','in','var','function',
            'new','cast','typeof','untyped','trace','static','null','true','false',
            'this','super','extends','implements','import','package','class',
            'interface','enum','abstract','typedef','using','inline','extern',
            'override','dynamic','final','private','public','macro','overload',
            'is','as','public','private','get','set','field','operator','@:','=>'}

ENUM_CTORS = {}  # enum_name -> set(ctor names), populated in main()

# tokens that can never be an identifier read/write
PUNCT = {'{','}','(',')','[',']',';',',','.','<','>','+','-','*','/','%','=','!','&','|','^','~','?','@',':','::'}

def is_ident(v):
    return re.fullmatch(r'[A-Za-z_][A-Za-z_0-9]*', v) is not None

def lex(body):
    """Tokenize method body text into (kind, value) pairs using variants.tokens.
    Post-process to merge '...' into a single token."""
    from variants import tokens as _tok
    raw = []
    for t in _tok(body):
        v = t.value
        if v in PUNCT or v in ('->','=>'):
            raw.append(('punct', v))
        elif v in KEYWORDS:
            raw.append(('kw', v))
        elif is_ident(v):
            raw.append(('id', v))
        elif v.startswith('"') or v.startswith("'") or v.startswith('~/'):
            raw.append(('lit', v))
        elif v == '//' or v.startswith('//'):
            pass
        else:
            raw.append(('punct', v))
    # Merge consecutive '.' tokens into '...' when they form range operator
    out = []
    i = 0
    while i < len(raw):
        if raw[i] == ('punct','.') and i+2 < len(raw) and raw[i+1] == ('punct','.') and raw[i+2] == ('punct','.'):
            out.append(('punct','...'))
            i += 3
        else:
            out.append(raw[i])
            i += 1
    return out

def find_blocks(toks):
    """Return list of (open_idx, close_idx) for every {} block and () paren group."""
    blocks = []
    stack = []
    pairs = {')':'(', ']':'[', '}':'{'}
    for i,(k,v) in enumerate(toks):
        if v in ('{','(','['):
            stack.append((v,i))
        elif v in (')',']','}'):
            if stack:
                op,oi = stack.pop()
                if (op=='{' and v=='}') or (op=='(' and v==')') or (op=='[' and v==']'):
                    blocks.append((oi,i))
    return blocks

def brace_depths(toks, n):
    """Depth of {} nesting at each token index."""
    d = [0]*n
    depth = 0
    for i,(k,v) in enumerate(toks):
        d[i] = depth
        if v == '{':
            depth += 1
        elif v == '}':
            depth -= 1
    return d

def matching(toks):
    """Map index -> matching closer index for {} () []."""
    m = {}
    stack = []
    pairs = {')':'(', ']':'[', '}':'{'}
    for i,(k,v) in enumerate(toks):
        if v in ('{','(','['):
            stack.append(i)
        elif v in (')',']','}'):
            if stack:
                oi = stack.pop()
                m[oi] = i
                m[i] = oi
    return m

class Analyzer:
    def __init__(self, toks, match, enum_ctors=None):
        self.t = toks
        self.m = match
        self.n = len(toks)
        self.enum_ctors = enum_ctors or {}
        self.var_types = {}  # name -> type string
        self.assigned_before_read = set()  # vars that were assigned before any read on some path

    # ---------- expression utilities ----------
    def is_simple_assign_target(self, i):
        """toks[i] is identifier; return index of '=' if simple assignment target, else -1."""
        if i+1 < self.n and self.t[i+1] == ('punct','=') and self.t[i+2][1] != '=':
            return i+1
        return -1

    def expr_has_assign(self, a, b):
        """True if tokens a..b contain an assignment (name =) or compound assign at this level."""
        depth = 0
        for j in range(a, b+1):
            k,v = self.t[j]
            if v in ('{','(','['): depth += 1
            elif v in ('}',')',']'): depth -= 1
            elif depth == 0 and v == '=' and self.t[j-1] != ('punct','=') and self.t[j-1] != ('punct','!') and self.t[j-1] != ('punct','<') and self.t[j-1] != ('punct','>'):
                return True
            elif depth == 0 and v in ('+=','-=','*=','/=','%=','&=','|=','^=','<<=','>>=','>>>='):
                return True
        return False

    def expr_reads(self, a, b, name):
        """Does token range a..b read `name` (identifier use not followed by =)?"""
        depth = 0
        for j in range(a, b+1):
            k,v = self.t[j]
            if v in ('{','(','['): depth += 1
            elif v in ('}',')',']'): depth -= 1
            elif depth == 0 and k=='id' and v==name:
                # assignment target? then it's a write, not a read
                if j+1 < self.n and self.t[j+1] == ('punct','=') and self.t[j+1+1][1] != '=':
                    continue
                return True
        return False

    # ---------- statement-level helpers ----------
    def stmt_end(self, i):
        """Given index of statement start, return index of last token of statement (inclusive)."""
        # find first ; or { or } at this level
        depth_paren = 0
        j = i
        while j < self.n:
            k,v = self.t[j]
            if v in ('(', '[', '<'):
                # only count parens/brackets for statement end
                if v in ('(', '['): depth_paren += 1
            elif v in (')', ']'):
                depth_paren -= 1
            elif depth_paren == 0:
                if v == ';':
                    return j
                if v == '{':
                    # block statement: skip to matching }
                    close = self.m.get(j)
                    if close is not None:
                        return close
                    return j
                if v == '}':
                    return j-1  # statement ends before this }
            j += 1
        return self.n-1

    def next_stmt(self, i):
        """Return index of first token of next statement after statement ending at stmt_end(i)."""
        e = self.stmt_end(i)
        if e < self.n and self.t[e] == ('punct',';'):
            return e+1
        if e < self.n and self.t[e][1] == '}':
            # block ended; next is after the closing brace (which is stmt_end)
            return e+1
        return e+1

    # ---------- control flow parsing ----------
    def parse_block(self, i):
        """Parse a braced block starting at token i ('{'). Return (set_of_names_assigned_on_all_paths, set_of_names_read, next_index)."""
        # We'll do a simpler approach: return list of (kind, data) for structured analysis.
        raise NotImplementedError

    # ---------- main analysis ----------
    def analyze_function(self, decl_names):
        """Perform flow analysis. Returns dict name -> 'safe'/'unsafe'/'unknown'."""
        # Strategy: recursive descent over token stream producing a CFG-ish summary.
        # For each var we track: definitely assigned (DA), maybe assigned (MA).
        # We process statements sequentially; branches merge.
        result = {n: 'unknown' for n in decl_names}
        # We analyze the whole function body once, collecting for each var:
        # - reads before any assignment on some path => unsafe
        # - assigned on all paths before any read => safe
        # Conservative: any read while not DA => unsafe; loops/try/closures => unknown.
        self.result = result
        self.current = {n: False for n in decl_names}  # DA set
        # Process tokens sequentially with control-flow awareness.
        # We'll implement a worklist over "program points" is overkill;
        # instead do a single forward pass with branch merging via explicit stack.
        self._walk(0, self.n, self.current)
        return result

    def _walk(self, a, b, da):
        """Walk tokens a..b (exclusive) with definite-assignment set da (mutated copy semantics).
        Handles if/else, switch, while/for/do, try, return, break, continue, blocks, lambdas.
        """
        i = a
        while i < b:
            k, v = self.t[i]
            if v == '{':
                close = self.m.get(i)
                if close is not None and close < b:
                    # nested block: same DA scope (Haxe block doesn't create scope for vars declared outside)
                    sub_da = set(da)
                    self._walk(i+1, close, sub_da)
                    da |= sub_da  # assignments inside propagate? Only if block always executes - it does.
                    i = close + 1
                    continue
            elif v == '}' :
                return
            elif k == 'kw' and v == 'if':
                i = self._handle_if(i, b, da)
                continue
            elif k == 'kw' and v == 'switch':
                i = self._handle_switch(i, b, da)
                continue
            elif k == 'kw' and v in ('while','for','do'):
                i = self._handle_loop(i, b, da)
                continue
            elif k == 'kw' and v == 'try':
                i = self._handle_try(i, b, da)
                continue
            elif k == 'kw' and v == 'return':
                # check reads in return expr
                e = self.stmt_end(i)
                self._check_reads(i+1, e, da)
                # after return, rest is unreachable in this path; but other paths may continue
                # We stop this linear walk; caller handles merging.
                return e+1
            elif k == 'kw' and v in ('break','continue','throw'):
                return self.next_stmt(i)
            elif k == 'kw' and v == 'function':
                # lambda: skip its body entirely (closure may run later)
                # find body { ... } or expression
                j = i+1
                # skip params
                if self.t[j][1] == '(':
                    j = self.m.get(j, j)+1
                # skip return type
                if self.t[j] == (':',): pass
                # find first { or ; or ,
                while j < b and self.t[j][1] not in ('{',';',','):
                    j += 1
                if j < b and self.t[j][1] == '{':
                    close = self.m.get(j)
                    # do NOT propagate assignments from lambda body
                    i = close+1 if close else j+1
                    continue
                else:
                    i = j
                    continue
            elif k == 'lit' and '$' in v:
                # string literal with interpolation - check reads
                self._check_string_interp(v, da)
                i += 1
                continue
            elif k == 'id':
                name = v
                # Track var declarations: `var name: Type` or `var name: Type = ...`
                # Check if previous token is 'var' and next is ':'
                if i > a and self.t[i-1] == ('kw','var') and i+1 < b and self.t[i+1] == ('punct',':'):
                    # parse type tokens until = or ; or ,
                    j = i+2
                    type_tokens = []
                    depth = 0
                    while j < b:
                        kk,vv = self.t[j]
                        if vv in ('(', '[', '{'): depth += 1
                        elif vv in (')', ']', '}'): depth -= 1
                        elif depth == 0 and vv in ('=', ';', ','):
                            break
                        type_tokens.append(vv)
                        j += 1
                    if type_tokens:
                        self.var_types[name] = ''.join(type_tokens)
                    # skip to after declaration (don't process as read/write)
                    i = j
                    continue
                # check if this is a declaration `var name:`
                if name in self.result:
                    # is it being assigned here? pattern: name = ... or name op= ...
                    if i+1 < b and self.t[i+1] == ('punct','=') and (i+2>=b or self.t[i+2][1] != '='):
                        # assignment: check RHS for reads of self before marking
                        e = self.stmt_end(i)
                        # RHS starts after '='
                        rhs_start = i+2
                        # reads of `name` in RHS before assignment count
                        self._check_reads(rhs_start, e, da, skip_self_assign=True)
                        da.add(name)
                        self.assigned_before_read.add(name)
                        i = e+1
                        continue
                    elif i+1 < b and self.t[i+1][1] in ('+=','-=','*=','/=','%=','&=','|=','^=','<<=','>>=','>>>='):
                        # compound assign reads the var
                        if name not in da:
                            self.result[name] = 'unsafe'
                        else:
                            self.assigned_before_read.add(name)
                        i = self.next_stmt(i)
                        continue
                    else:
                        # possible read
                        # but exclude if it's a declaration `var name:` or field access `x.name` or label
                        # check previous token
                        prev = self.t[i-1] if i>0 else ('','')
                        nxt = self.t[i+1] if i+1<self.n else ('','')
                        # `var name` declaration
                        if prev == ('kw','var'):
                            i += 1
                            continue
                        # `name:` label or case? check next is ':' and not '::'
                        # But `cast name : Type` and `(name : Type)` also have ':'
                        if nxt == ('punct',':'):
                            # could be label, named arg, or cast type annotation
                            # `cast x : T` - prev is 'cast' keyword
                            # `(x : T)` - prev is '(' and this is inside cast parens
                            is_cast = False
                            if prev == ('kw','cast'):
                                is_cast = True
                            elif prev == ('punct','('):
                                # check if this looks like (name : Type) - scan ahead for ')' then check context
                                # Simple heuristic: if next-next is identifier and then ')', likely cast
                                if i+3 < b and self.t[i+2][0] == 'id' and self.t[i+3] == ('punct',')'):
                                    is_cast = True
                            if is_cast:
                                # this is a read in cast expression
                                if name not in da:
                                    self.result[name] = 'unsafe'
                                i += 1
                                continue
                            i += 1
                            continue
                        # field access: prev is '.'
                        if prev == ('punct','.'):
                            i += 1
                            continue
                        # named argument? `name:` in call - rare, treat as read to be safe? Actually named args use `name:` 
                        # We already excluded ':' next.
                        if name not in da:
                            self.result[name] = 'unsafe'
                        i += 1
                        continue
                else:
                    i += 1
                    continue
            else:
                i += 1

    def _check_reads(self, a, b, da, skip_self_assign=False):
        """Check tokens a..b for reads of tracked vars not in da. Marks unsafe."""
        for j in range(a, min(b+1, self.n)):
            k,v = self.t[j]
            # Check string literals for interpolation reads
            if k == 'lit' and ('$' in v):
                self._check_string_interp(v, da)
                continue
            if k != 'id' or v not in self.result:
                continue
            name = v
            # skip if this is the assignment target itself (first ident followed by =)
            if j+1 < self.n and self.t[j+1] == ('punct','=') and (j+2>=self.n or self.t[j+2][1] != '='):
                continue
            # skip declaration `var name`
            if j > a and self.t[j-1] == ('kw','var'):
                continue
            # skip field access `.name`
            if j > 0 and self.t[j-1] == ('punct','.'):
                continue
            # skip `name:` (label/named arg), but not `cast name : Type` or `(name : Type)`
            if j+1 < self.n and self.t[j+1] == ('punct',':'):
                is_cast = False
                if j > 0 and self.t[j-1] == ('kw','cast'):
                    is_cast = True
                elif j > 0 and self.t[j-1] == ('punct','('):
                    if j+3 < self.n and self.t[j+2][0] == 'id' and self.t[j+3] == ('punct',')'):
                        is_cast = True
                if not is_cast:
                    continue
            if name not in da:
                self.result[name] = 'unsafe'

    def _check_string_interp(self, lit, da):
        """Check string literal for $var and ${expr} interpolations that read tracked vars."""
        # Pattern: $identifier or ${expression}
        # Simple $var: $ followed by identifier chars
        # ${expr}: ${ followed by balanced braces
        i = 0
        while i < len(lit):
            if lit[i] == '$':
                if i+1 < len(lit) and lit[i+1] == '{':
                    # ${expr} - find matching }
                    depth = 1
                    j = i+2
                    expr = ''
                    while j < len(lit) and depth > 0:
                        if lit[j] == '{': depth += 1
                        elif lit[j] == '}': depth -= 1
                        if depth > 0:
                            expr += lit[j]
                        j += 1
                    # Check expr for tracked var reads (simple: look for identifiers)
                    for name in self.result:
                        if re.search(r'\b' + re.escape(name) + r'\b', expr):
                            if name not in da:
                                self.result[name] = 'unsafe'
                    i = j
                    continue
                elif i+1 < len(lit) and (lit[i+1].isalpha() or lit[i+1] == '_'):
                    # $var - read identifier
                    j = i+1
                    while j < len(lit) and (lit[j].isalnum() or lit[j] == '_'):
                        j += 1
                    varname = lit[i+1:j]
                    if varname in self.result and varname not in da:
                        self.result[varname] = 'unsafe'
                    i = j
                    continue
            i += 1

    def _handle_if(self, i, b, da):
        """Handle if/else starting at 'if' token i. Returns next index after if statement."""
        # find condition parens
        j = i+1
        if self.t[j][1] != '(':
            return i+1
        cond_close = self.m.get(j)
        if cond_close is None:
            return i+1
        # check reads in condition
        self._check_reads(j+1, cond_close, da)
        j = cond_close + 1
        # then branch
        then_da = set(da)
        else_da = set(da)
        has_else = False
        if j < b and self.t[j][1] == '{':
            close = self.m.get(j)
            self._walk(j+1, close, then_da)
            j = close + 1
        else:
            # single statement then branch
            e = self.stmt_end(j)
            self._walk(j, e+1, then_da)
            j = e + 1
        # check for else
        if j < b and self.t[j] == ('kw','else'):
            has_else = True
            j += 1
            if j < b and self.t[j][1] == '{':
                close = self.m.get(j)
                self._walk(j+1, close, else_da)
                j = close + 1
            elif j < b and self.t[j] == ('kw','if'):
                # else if: recurse
                j = self._handle_if(j, b, else_da)
            else:
                e = self.stmt_end(j)
                self._walk(j, e+1, else_da)
                j = e + 1
        # merge: DA = intersection of then_da and else_da (if no else, else_da = da)
        if has_else:
            da.intersection_update(then_da | else_da)  # wrong, need intersection
            # Actually: var is DA after if only if DA in BOTH branches
            da &= (then_da | else_da)  # placeholder, fix below
            # correct: da = (then_da & else_da) | (da & ~(assigned in either))
            # simpler: da = then_da & else_da for vars assigned in either; keep original da for others
            new_da = set()
            for name in self.result:
                if name in then_da and name in else_da:
                    new_da.add(name)
                elif name in da and name not in then_da and name not in else_da:
                    # was already DA and not assigned in branches -> still DA? No: if branch didn't assign, it stays DA from before.
                    # Actually if it was DA before, it remains DA regardless.
                    new_da.add(name)
                elif name in da:
                    # was DA before, branches may or may not assign -> still DA
                    new_da.add(name)
            # The above is just: new_da = da | (then_da & else_da)
            new_da = set(da) | (then_da & else_da)
            da.clear(); da.update(new_da)
        else:
            # no else: DA after = da | (then_da - vars that might not be assigned)
            # vars assigned in then branch are NOT DA after (path skips then)
            # vars already DA stay DA
            # vars not DA and not assigned in then stay not-DA
            # vars not DA but assigned in then -> still not DA (else path doesn't assign)
            # So DA unchanged? No: if var was DA before if, it stays DA. If not DA, then-branch assignment doesn't help.
            # BUT: reads inside then-branch used then_da which included then assignments - correct.
            # After if without else, DA set = original da (assignments in then don't propagate).
            pass
        return j

    def _handle_switch(self, i, b, da):
        """Handle switch statement or switch expression."""
        # find ( expr )
        j = i+1
        if self.t[j][1] != '(':
            return i+1
        expr_close = self.m.get(j)
        if expr_close is None:
            return i+1
        # check reads in switch expr
        self._check_reads(j+1, expr_close, da)
        j = expr_close + 1
        # determine if this is expression switch (returns value) or statement switch
        # Look ahead: if after ) comes '{' -> block switch; if comes identifier/expr -> expression switch
        # Expression switch: `x = switch(e) { case ...: expr; }` - the { is still there.
        # Both have { after ). Difference: statement switch cases have statements, expr switch cases have expressions.
        # For DA analysis, treat both same: each case is a branch.
        if j >= b or self.t[j][1] != '{':
            return j
        open_brace = j
        close_brace = self.m.get(open_brace)
        if close_brace is None or close_brace >= b:
            return j
        # Parse cases
        # Find all 'case' and 'default' at depth open_brace+1
        case_starts = []
        depth = 0
        for k in range(open_brace+1, close_brace):
            kk,vv = self.t[k]
            if vv == '{': depth += 1
            elif vv == '}': depth -= 1
            elif depth == 0 and kk == 'kw' and vv in ('case','default'):
                case_starts.append(k)
        if not case_starts:
            return close_brace + 1
        # For each case, find its body range: from after case label to next case/default or close_brace
        # Case label ends at ':' (first ':' at depth 0 after case token)
        case_bodies = []
        for idx, cs in enumerate(case_starts):
            # find ':' ending the label
            depth = 0
            label_end = None
            for k in range(cs+1, close_brace):
                kk,vv = self.t[k]
                if vv in ('(', '[', '{'): depth += 1
                elif vv in (')', ']', '}'): depth -= 1
                elif depth == 0 and vv == ':':
                    label_end = k
                    break
                elif depth == 0 and kk == 'kw' and vv in ('case','default'):
                    break
            if label_end is None:
                continue
            # body starts after ':'
            body_start = label_end + 1
            # body ends at next case/default or close_brace
            body_end = close_brace
            if idx+1 < len(case_starts):
                body_end = case_starts[idx+1]
            # but need to back up to before the 'case' token's line? The next case token is the boundary.
            case_bodies.append((body_start, body_end))
        # Check if switch is exhaustive: has default OR covers all enum cases
        has_default = any(self.t[cs] == ('kw','default') for cs in case_starts)
        covers_all = has_default
        if not covers_all:
            # Try enum exhaustiveness: subject is simple var with known enum type,
            # and case labels cover all constructors.
            # Extract switch subject from tokens j+1..expr_close (we saved expr_close earlier? need to recompute)
            # We have open_brace = j (the '{' after ')'), so subject tokens are between the '(' and ')'.
            # Find the '(' that opened the switch expr: it's before open_brace.
            # Actually we parsed: j was '(' after 'switch', expr_close was ')'.
            # Subject tokens = expr_start+1 .. expr_close-1 where expr_start was the '(' index.
            # We need to recover: the '(' is at position (i+1) typically.
            paren_idx = i+1
            if self.t[paren_idx][1] == '(':
                subj_close = self.m.get(paren_idx)
                if subj_close is not None:
                    subj_tokens = self.t[paren_idx+1:subj_close]
                    # subject must be simple identifier
                    if len(subj_tokens) == 1 and subj_tokens[0][0] == 'id':
                        subj_name = subj_tokens[0][1]
                        subj_type = self.var_types.get(subj_name, '')
                        # type may be qualified: take last component
                        type_short = subj_type.split('.')[-1].split('<')[0].strip()
                        if type_short in self.enum_ctors:
                            ctors = set(self.enum_ctors[type_short])
                            # extract case label root names
                            label_names = set()
                            for cs in case_starts:
                                if self.t[cs] == ('kw','default'):
                                    continue
                                # case label: tokens until ':' at depth 0
                                depth = 0
                                label_end = None
                                for k in range(cs+1, close_brace):
                                    kk,vv = self.t[k]
                                    if vv in ('(', '[', '{'): depth += 1
                                    elif vv in (')', ']', '}'): depth -= 1
                                    elif depth == 0 and vv == ':':
                                        label_end = k
                                        break
                                    elif depth == 0 and kk == 'kw' and vv in ('case','default'):
                                        break
                                if label_end:
                                    # first ident in label is ctor name
                                    for k in range(cs+1, label_end):
                                        if self.t[k][0] == 'id':
                                            label_names.add(self.t[k][1])
                                            break
                            if label_names == ctors:
                                covers_all = True
        # Analyze each case body
        branch_das = []
        branch_reads_ok = True
        for bs, be in case_bodies:
            case_da = set(da)
            self._walk(bs, be, case_da)
            branch_das.append(case_da)
        if covers_all and branch_das:
            # var is DA after switch iff DA in every branch (or was DA before and
            # branches don't unassign - they can't). Branch DAs all contain `da`,
            # so the intersection gives vars assigned on every path.
            inter = branch_das[0]
            for bd in branch_das[1:]:
                inter = inter & bd
            da.clear(); da.update(inter)
        # if not covers_all, DA unchanged (some path may skip switch)
        return close_brace + 1

    def _handle_loop(self, i, b, da):
        """Handle while/for/do. Loops may execute 0 times -> assignments inside don't count.
        But reads inside loop body see DA from before loop + assignments earlier in same iteration.
        Conservative: analyze body once with da (assignments don't propagate out)."""
        j = i+1
        kw = self.t[i][1]
        if kw == 'while':
            if self.t[j][1] != '(':
                return i+1
            cond_close = self.m.get(j)
            self._check_reads(j+1, cond_close, da)
            j = cond_close + 1
            # body
            if j < b and self.t[j][1] == '{':
                close = self.m.get(j)
                body_da = set(da)
                self._walk(j+1, close, body_da)
                j = close + 1
            else:
                e = self.stmt_end(j)
                body_da = set(da)
                self._walk(j, e+1, body_da)
                j = e + 1
            return j
        elif kw == 'for':
            if self.t[j][1] != '(':
                return i+1
            paren_close = self.m.get(j)
            # Check for for-in: `for (x in expr)` - has 'in' keyword, no semicolons
            has_in = False
            has_semi = False
            depth = 0
            for k in range(j+1, paren_close):
                kk,vv = self.t[k]
                if vv in ('(', '[', '{'): depth += 1
                elif vv in (')', ']', '}'): depth -= 1
                elif depth == 0:
                    if vv == 'in': has_in = True
                    if vv == ';': has_semi = True
            if has_in and not has_semi:
                # for-in loop: `for (var in expr)` or `for (x in expr)`
                # The iterable expr may read vars; loop var is assigned each iteration
                # Find 'in' position
                in_idx = None
                depth = 0
                for k in range(j+1, paren_close):
                    kk,vv = self.t[k]
                    if vv in ('(', '[', '{'): depth += 1
                    elif vv in (')', ']', '}'): depth -= 1
                    elif depth == 0 and vv == 'in':
                        in_idx = k
                        break
                if in_idx is not None:
                    # iterable expr: in_idx+1 .. paren_close
                    self._check_reads(in_idx+1, paren_close, da)
                    # loop var: j+1 .. in_idx (may be `var x` or just `x`)
                    # It's assigned each iteration, but doesn't count as DA after loop
                    # Check if loop var reads tracked var before assignment? It's a write.
                    # Skip loop var tokens.
                j = paren_close + 1
                # body
                if j < b and self.t[j][1] == '{':
                    close = self.m.get(j)
                    body_da = set(da)
                    self._walk(j+1, close, body_da)
                    j = close + 1
                else:
                    e = self.stmt_end(j)
                    body_da = set(da)
                    self._walk(j, e+1, body_da)
                    j = e + 1
                return j
            # C-style for: for (init; cond; incr)
            parts = []
            depth = 0
            last = j+1
            for k in range(j+1, paren_close):
                kk,vv = self.t[k]
                if vv in ('(', '[', '{'): depth += 1
                elif vv in (')', ']', '}'): depth -= 1
                elif depth == 0 and vv == ';':
                    parts.append((last, k))
                    last = k+1
            parts.append((last, paren_close))
            # init part may declare/assign vars
            if parts:
                init_a, init_b = parts[0]
                # process init as statements (may contain var decl + assign)
                self._walk(init_a, init_b, da)
            # cond and incr: check reads
            for pi in range(1, len(parts)):
                pa, pb = parts[pi]
                self._check_reads(pa, pb, da)
            j = paren_close + 1
            # body
            if j < b and self.t[j][1] == '{':
                close = self.m.get(j)
                body_da = set(da)
                self._walk(j+1, close, body_da)
                j = close + 1
            else:
                e = self.stmt_end(j)
                body_da = set(da)
                self._walk(j, e+1, body_da)
                j = e + 1
            return j
        elif kw == 'do':
            j += 1
            # body first
            if j < b and self.t[j][1] == '{':
                close = self.m.get(j)
                body_da = set(da)
                self._walk(j+1, close, body_da)
                j = close + 1
            else:
                e = self.stmt_end(j)
                body_da = set(da)
                self._walk(j, e+1, body_da)
                j = e + 1
            # while cond
            if j < b and self.t[j] == ('kw','while'):
                j += 1
                if j < b and self.t[j][1] == '(':
                    cc = self.m.get(j)
                    self._check_reads(j+1, cc, da)
                    j = cc + 1
                if j < b and self.t[j] == ('punct',';'):
                    j += 1
            return j
        return i+1

    def _handle_try(self, i, b, da):
        """Handle try/catch/finally. Conservative: any var read in try/catch/finally
        that isn't DA before try is unsafe; assignments don't propagate reliably."""
        j = i+1
        # try block
        try_da = set(da)
        if j < b and self.t[j][1] == '{':
            close = self.m.get(j)
            self._walk(j+1, close, try_da)
            j = close + 1
        else:
            e = self.stmt_end(j)
            self._walk(j, e+1, try_da)
            j = e + 1
        # catch blocks
        while j < b and self.t[j] == ('kw','catch'):
            j += 1
            if j < b and self.t[j][1] == '(':
                pc = self.m.get(j)
                # catch param may declare var - skip
                j = pc + 1
            if j < b and self.t[j][1] == '{':
                close = self.m.get(j)
                catch_da = set(da)
                self._walk(j+1, close, catch_da)
                j = close + 1
            else:
                e = self.stmt_end(j)
                catch_da = set(da)
                self._walk(j, e+1, catch_da)
                j = e + 1
        # finally
        if j < b and self.t[j] == ('kw','finally'):
            j += 1
            if j < b and self.t[j][1] == '{':
                close = self.m.get(j)
                fin_da = set(da)
                self._walk(j+1, close, fin_da)
                j = close + 1
            else:
                e = self.stmt_end(j)
                fin_da = set(da)
                self._walk(j, e+1, fin_da)
                j = e + 1
        # After try: DA = intersection of try_da and all catch_das (finally doesn't add)
        # Conservative: only keep vars DA before try that remain DA in all paths.
        # Since exceptions can happen anywhere, a var assigned in try might not be assigned if exception before assignment.
        # So DA after try = da (original) intersected with... actually vars DA before try stay DA.
        # Vars assigned in try are NOT guaranteed DA after (exception path).
        # Vars assigned in ALL catch blocks AND try? Complex; be conservative: DA after = original da.
        # But reads inside finally see fin_da which started from da - correct.
        return j


def parse_param_types(header_text):
    """Extract {param_name: type} from method header text."""
    types = {}
    # find (...) params
    m = re.search(r'\(([^)]*)\)', header_text)
    if not m:
        return types
    params = m.group(1)
    # split by comma at top level (no nested parens in types usually)
    depth = 0
    current = ''
    parts = []
    for ch in params:
        if ch in '(<[': depth += 1
        elif ch in ')>]': depth -= 1
        if ch == ',' and depth == 0:
            parts.append(current)
            current = ''
        else:
            current += ch
    if current.strip():
        parts.append(current)
    for p in parts:
        p = p.strip()
        # patterns: name: Type, ?name: Type, name:Type, name (no type)
        pm = re.match(r'^\??(\w+)\s*:\s*(.+)$', p)
        if pm:
            name = pm.group(1)
            typ = pm.group(2).strip()
            types[name] = typ
    return types

def find_lambda_ranges(toks, match):
    """Find token ranges of lambda bodies: (start, end) exclusive of braces."""
    ranges = []
    n = len(toks)
    for i,(k,v) in enumerate(toks):
        if v == 'function':
            # skip params and return type to find body {
            j = i+1
            if j < n and toks[j][1] == '(':
                j = match.get(j, j)+1
            # skip return type: : Type
            if j < n and toks[j] == ('punct',':'):
                # skip type tokens until { or ; or ,
                j += 1
                depth = 0
                while j < n:
                    kk,vv = toks[j]
                    if vv in ('(', '[', '{'): depth += 1
                    elif vv in (')', ']', '}'): depth -= 1
                    elif depth == 0 and vv in ('{',';',','):
                        break
                    j += 1
            if j < n and toks[j][1] == '{':
                close = match.get(j)
                if close is not None:
                    ranges.append((j+1, close))
        elif v == '->':
            # arrow lambda: -> { ... } or -> expr
            j = i+1
            if j < n and toks[j][1] == '{':
                close = match.get(j)
                if close is not None:
                    ranges.append((j+1, close))
            else:
                # expression body: skip to ; or , or } at same level
                depth = 0
                j2 = j
                while j2 < n:
                    kk,vv = toks[j2]
                    if vv in ('(', '[', '{'): depth += 1
                    elif vv in (')', ']', '}'):
                        if depth == 0: break
                        depth -= 1
                    elif depth == 0 and vv in (';', ','):
                        break
                    j2 += 1
                # expression lambda doesn't declare vars, skip
    return ranges

def is_inside_ranges(pos, ranges):
    """Check if char offset pos is inside any lambda range."""
    # We need token positions for this; use approximate: check if decl offset falls within lambda text range
    # This requires mapping token index to char offset, which we don't have directly.
    # Instead, we'll filter decls by checking if they're inside lambda text spans.
    return False

def analyze_file(path):
    """Analyze one .hx file. Returns dict: (file, line) -> 'safe'/'unsafe'/'unknown' for each candidate."""
    text = path.read_text(errors='ignore')
    try:
        src = Source(text)
    except Exception:
        return {}
    results = {}
    for cls in src.classes:
        for m in cls.methods:
            if not m.braced:
                continue
            body = text[m.body_start:m.end]
            header = text[m.header:m.body_start]
            param_types = parse_param_types(header)
            body_toks = lex(body)
            match = matching_from_tokens(body_toks)
            # Find lambda ranges and exclude decls inside them
            lambda_ranges = find_lambda_ranges(body_toks, match)
            # Map lambda token ranges to char offsets in body
            # We need token->char mapping. lex() loses positions, so re-lex with positions.
            from variants import tokens as _tok
            raw_toks = list(_tok(body))
            # Build mapping from lex() index to raw token start
            # lex() filters comments/whitespace, so we need to align.
            # Simpler: find lambda char ranges by searching for 'function'/'->' in body text
            # and matching braces. But that's complex.
            # Alternative: for each decl, check if it's inside a lambda by looking at
            # whether the analyzer marked it unsafe due to lambda scope issues.
            # Simplest safe approach: skip decls that are inside lambda bodies.
            # To find lambda char ranges, use Source.pairs on the whole file? No, that's for class braces.
            # Let's use a simpler heuristic: decls inside lambdas are typically more deeply indented
            # and appear after '->' or 'function' on the same or previous lines.
            # For now, let's just exclude decls where the analyzer result is 'safe' but
            # the var name appears in multiple lambda scopes. Too complex.
            # PRAGMATIC: skip decls inside lambdas by checking token-level lambda ranges
            # and mapping decl offsets to token indices.
            
            # Build token index -> char offset mapping
            # lex() processes raw_toks in order; we can reconstruct by matching values
            lex_to_raw = []
            raw_idx = 0
            for lt in body_toks:
                # find next raw token matching lt value
                while raw_idx < len(raw_toks):
                    rt = raw_toks[raw_idx]
                    rv = rt.value
                    # lex() may merge '...' from three '.' tokens
                    if lt[1] == '...' and rv == '.':
                        # check if next two raw are also '.'
                        if raw_idx+2 < len(raw_toks) and raw_toks[raw_idx+1].value=='.' and raw_toks[raw_idx+2].value=='.':
                            lex_to_raw.append(raw_idx)
                            raw_idx += 3
                            break
                    if rv == lt[1] or (lt[0]=='lit' and rv.startswith(lt[1][:1])):
                        lex_to_raw.append(raw_idx)
                        raw_idx += 1
                        break
                    raw_idx += 1
                else:
                    lex_to_raw.append(-1)
            
            # Convert lambda token ranges to char ranges
            lambda_char_ranges = []
            for ls, le in lambda_ranges:
                if ls < len(lex_to_raw) and lex_to_raw[ls] >= 0:
                    start_char = raw_toks[lex_to_raw[ls]].start
                else:
                    start_char = 0
                if le-1 < len(lex_to_raw) and lex_to_raw[le-1] >= 0:
                    end_char = raw_toks[lex_to_raw[le-1]].end
                else:
                    end_char = len(body)
                lambda_char_ranges.append((start_char, end_char))
            
            # Find candidate decls
            decl_info = []
            for dm in DECL.finditer(body):
                name = dm.group('n')
                off = dm.start()
                # Skip if inside lambda
                in_lambda = False
                for ls, le in lambda_char_ranges:
                    if ls <= off < le:
                        in_lambda = True
                        break
                if not in_lambda:
                    decl_info.append((name, off))
            if not decl_info:
                continue
            # Run analyzer
            an = Analyzer(body_toks, match, enum_ctors=ENUM_CTORS)
            an.var_types.update(param_types)
            da = set()
            an.result = {name: 'unknown' for name,_ in decl_info}
            an.current = da
            an._walk(0, len(body_toks), da)
            # Map results back
            for name, off in decl_info:
                file_off = m.body_start + off
                line_no = text.count('\n', 0, file_off) + 1
                if an.result.get(name) == 'unsafe':
                    status = 'unsafe'
                elif name in an.assigned_before_read:
                    status = 'safe'
                else:
                    status = 'unknown'
                results[(str(path), line_no, name)] = status
    return results


def matching_from_tokens(toks):
    m = {}
    stack = []
    pairs = {')':'(', ']':'[', '}':'{'}
    for i,(k,v) in enumerate(toks):
        if v in ('{','(','['):
            stack.append(i)
        elif v in (')',']','}'):
            if stack:
                oi = stack.pop()
                m[oi] = i
                m[i] = oi
    return m


ENUM_RE = re.compile(r'enum\s+(\w+)[^\{]*\{([^}]*)\}', re.DOTALL)
CTOR_RE = re.compile(r'(\w+)')

def build_enum_ctors(root):
    """Scan all .hx files for enum declarations, return {enum_name: set(ctor_names)}."""
    result = {}
    for f in root.rglob('*.hx'):
        text = f.read_text(errors='ignore')
        for m in ENUM_RE.finditer(text):
            name = m.group(1)
            body = m.group(2)
            ctors = set()
            for part in body.split(';'):
                part = part.strip()
                if not part or part.startswith('//') or part.startswith('@'):
                    continue
                cm = CTOR_RE.match(part)
                if cm:
                    ctors.add(cm.group(1))
            if ctors:
                result[name] = ctors
    return result

def main():
    global ENUM_CTORS
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    ap.add_argument('--report', action='store_true', help='print analysis results without editing')
    a = ap.parse_args()
    root = pathlib.Path(a.root)
    ENUM_CTORS = build_enum_ctors(root)
    total_safe = 0
    total_unsafe = 0
    total_unknown = 0
    edits = []
    for f in sorted(root.rglob('*.hx')):
        res = analyze_file(f)
        if not res:
            continue
        lines = f.read_text(errors='ignore').split('\n')
        file_edits = []
        for (fp, line_no, name), status in res.items():
            if status == 'safe':
                total_safe += 1
                # edit line
                idx = line_no - 1
                if idx < len(lines):
                    m = DECL.match(lines[idx])
                    if m and m.group('n') == name:
                        file_edits.append((idx, f"{m['i']}var {name}: {m['t']};"))
            elif status == 'unsafe':
                total_unsafe += 1
            else:
                total_unknown += 1
        if file_edits and not a.dry:
            for idx, newline in file_edits:
                lines[idx] = newline
            f.write_text('\n'.join(lines))
        edits.extend(file_edits)
    print(f'safe={total_safe} unsafe={total_unsafe} unknown={total_unknown} edited={len(edits)}')


if __name__ == '__main__':
    main()

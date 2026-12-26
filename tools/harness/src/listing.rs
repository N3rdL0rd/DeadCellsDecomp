//! What an agent is told about bytecode beyond raw opcode text: original source lines, local
//! names, member and register types, closure bodies and callee signatures. Verdicts use none of it.

use hlbc::{
    index::{findex_fun, full_func_name, type_name},
    opcodes::Opcode,
    types::{FunPtr, Function, RefFun, RefType, Reg, Type},
    Bytecode, Resolve,
};
use hlbc_equiv::score::{func_asm_lines, unified_diff};
use std::{collections::BTreeSet, fmt::Write};

/// Unchanged instructions shown around each difference.
const CONTEXT: usize = 10;

fn short_type(code: &Bytecode, ty: RefType) -> String {
    let mut name = type_name(code, code.get(ty));
    if let Some((cut, _)) = name.char_indices().nth(80) { name.truncate(cut); name.push_str("..."); }
    name
}

/// The member an op reaches through an object register, and the callee when it is a method.
fn member(code: &Bytecode, func: &Function, op: &Opcode) -> Option<(String, Option<RefFun>)> {
    let (reg, index, method) = match op {
        Opcode::Field { obj, field, .. } | Opcode::SetField { obj, field, .. } => (*obj, field.0, false),
        Opcode::GetThis { field, .. } | Opcode::SetThis { field, .. } => (Reg(0), field.0, false),
        Opcode::CallThis { field, .. } => (Reg(0), field.0, true),
        Opcode::CallMethod { field, args, .. } if !args.is_empty() => (args[0], field.0, true),
        _ => return None,
    };
    let rtype = *func.regs.get(reg.0 as usize)?;
    let owner = short_type(code, rtype);
    let ty = code.get(rtype);
    if let Type::Virtual { fields } = ty {
        let field = fields.get(index)?;
        return Some((format!("{owner}.{}: {}", field.name(code), short_type(code, field.t)), None));
    }
    let mut obj = ty.get_type_obj();
    if !method {
        let field = obj?.fields.get(index)?;
        return Some((format!("{owner}.{}: {}", field.name(code), short_type(code, field.t)), None));
    }
    while let Some(o) = obj {
        if let Some(p) = o.protos.iter().find(|p| p.pindex == index as i32) {
            return Some((format!("{owner}.{}()", p.name(code)), Some(p.findex)));
        }
        obj = o.super_.and_then(|s| code.get(s).get_type_obj());
    }
    None
}

/// One note per instruction. Source lines only make sense for the original.
fn notes(code: &Bytecode, func: &Function, lines: bool) -> Vec<String> {
    let debug = func.debug_info.as_ref().filter(|_| lines);
    // The closing return belongs to the function's own file; any other file was inlined.
    let home = debug.and_then(|d| d.last()).map(|d| d.0);
    let mut out: Vec<String> = func.ops.iter().enumerate().map(|(i, op)| {
        let mut note = Vec::new();
        if let Some(&(file, line)) = debug.and_then(|d| d.get(i)) {
            match code.debug_files.as_ref().and_then(|f| f.get(file)).map(|p| p.to_string()) {
                // The compiler's placeholder for code with no source position.
                Some(path) if path == "?" => {}
                Some(path) if Some(file) != home => note.push(format!("@{}:{line}", path.rsplit("/std/").next().unwrap_or_default())),
                _ => note.push(format!("@{line}")),
            }
        }
        if let Some((name, _)) = member(code, func, op) { note.push(name); }
        note.join(" ")
    }).collect();
    // An assign position is one past its instruction; 0 marks an argument.
    for &(name, at) in func.assigns.iter().flatten() {
        if let Some(note) = at.checked_sub(1).and_then(|i| out.get_mut(i)) {
            let _ = write!(note, " [var {}]", code.get(name));
        }
    }
    out
}

fn registers(code: &Bytecode, func: &Function) -> String {
    func.regs.iter().enumerate().map(|(i, &t)| format!("r{i}: {}", short_type(code, t))).collect::<Vec<_>>().join(", ")
}

/// Anonymous functions created by `func`, outermost first.
fn closures<'a>(code: &'a Bytecode, func: &Function, out: &mut Vec<&'a Function>) {
    for op in &func.ops {
        let (Opcode::StaticClosure { fun, .. } | Opcode::InstanceClosure { fun, .. }) = op else { continue };
        let Some(f) = fun.as_fn(code) else { continue };
        if full_func_name(code, FunPtr::Fun(f)).contains('.') || out.iter().any(|g| g.findex == f.findex) { continue; }
        out.push(f);
        closures(code, f, out);
    }
}

fn signature(code: &Bytecode, fun: RefFun) -> Option<String> {
    let fun = findex_fun(code, fun.0)?;
    let ty = match fun { FunPtr::Fun(f) => f.ty(code), FunPtr::Native(n) => n.ty(code) };
    let names: Vec<String> = fun.as_fn().and_then(|f| f.assigns.as_ref()).into_iter().flatten()
        .filter(|a| a.1 == 0).map(|a| code.get(a.0).to_string()).collect();
    // Debug names skip `this`, so they line up with the last arguments.
    let skip = ty.args.len().saturating_sub(names.len());
    let args: Vec<String> = ty.args.iter().enumerate().map(|(i, &t)| match i.checked_sub(skip).and_then(|j| names.get(j)) {
        Some(n) => format!("{n}: {}", short_type(code, t)),
        None => short_type(code, t),
    }).collect();
    Some(format!("{}({}) -> {}", full_func_name(code, fun), args.join(", "), short_type(code, ty.ret)))
}

fn body_listing(code: &Bytecode, func: &Function) -> String {
    let mut out = format!("Registers: {}\n", registers(code, func));
    for (asm, note) in func_asm_lines(code, func).iter().zip(notes(code, func, true)) {
        let _ = writeln!(out, "{asm}  ; {note}");
    }
    out
}

/// The whole original function: instructions, closures and what it calls.
pub fn original(code: &Bytecode, func: &Function) -> String {
    let mut out = body_listing(code, func);
    let mut inner = Vec::new();
    closures(code, func, &mut inner);
    for (i, f) in inner.iter().enumerate() {
        let _ = write!(out, "\nClosure #{} inside it:\n{}", i + 1, body_listing(code, f));
    }
    let called: BTreeSet<RefFun> = std::iter::once(func).chain(inner.iter().copied())
        .flat_map(|f| f.ops.iter().filter_map(move |op| match op {
            Opcode::Call0 { fun, .. } | Opcode::Call1 { fun, .. } | Opcode::Call2 { fun, .. } | Opcode::Call3 { fun, .. }
            | Opcode::Call4 { fun, .. } | Opcode::CallN { fun, .. } => Some(*fun),
            _ => member(code, f, op).and_then(|m| m.1),
        })).collect();
    let signatures: BTreeSet<String> = called.into_iter().filter_map(|f| signature(code, f)).collect();
    if !signatures.is_empty() {
        let _ = write!(out, "\nSignatures of what it calls:\n{}\n", signatures.into_iter().collect::<Vec<_>>().join("\n"));
    }
    out
}

/// The hunks of the plain opcode diff, each instruction followed by its note.
fn hunks(orig: &Bytecode, of: &Function, rec: &Bytecode, rf: &Function) -> String {
    let (a, b) = (func_asm_lines(orig, of), func_asm_lines(rec, rf));
    if a == b { return String::new(); }
    let (an, bn) = (notes(orig, of, true), notes(rec, rf, false));
    let (mut i, mut j) = (0, 0);
    let mut out = String::from("--- orig\n+++ rec\n");
    for line in unified_diff(&a, &b, "orig", "rec", CONTEXT).lines().skip(2) {
        if let Some(header) = line.strip_prefix("@@ -") {
            // "a,n +b,m @@", counting from 1.
            let mut numbers = header.split([' ', ',', '+']).filter_map(|p| p.parse::<usize>().ok());
            i = numbers.next().unwrap_or(0).saturating_sub(1);
            j = numbers.nth(1).unwrap_or(0).saturating_sub(1);
            let _ = writeln!(out, "{line}");
            continue;
        }
        let note = if line.starts_with('+') {
            j += 1;
            bn.get(j - 1)
        } else {
            if line.starts_with(' ') { j += 1; }
            i += 1;
            an.get(i - 1)
        };
        match note.filter(|n| !n.is_empty()) {
            Some(n) => { let _ = writeln!(out, "{line}  ; {n}"); }
            None => { let _ = writeln!(out, "{line}"); }
        }
    }
    out
}

/// Everything that differs between the original and a rebuilt function.
pub fn diff(orig: &Bytecode, of: &Function, rec: &Bytecode, rf: &Function) -> String {
    let mut out = hunks(orig, of, rec, rf);
    let (was, now) = (registers(orig, of), registers(rec, rf));
    if was != now { let _ = write!(out, "\nRegister types differ.\noriginal: {was}\nyours: {now}\n"); }
    let (mut a, mut b) = (Vec::new(), Vec::new());
    closures(orig, of, &mut a);
    closures(rec, rf, &mut b);
    if a.len() != b.len() { let _ = writeln!(out, "\nThe original creates {} closures, yours {}.", a.len(), b.len()); }
    for (n, (f, g)) in a.iter().zip(&b).enumerate() {
        let body = hunks(orig, f, rec, g);
        let (was, now) = (registers(orig, f), registers(rec, g));
        if body.is_empty() && was == now { continue; }
        let _ = write!(out, "\nClosure #{} differs:\n{body}", n + 1);
        if was != now { let _ = write!(out, "original registers: {was}\nyour registers: {now}\n"); }
    }
    out
}

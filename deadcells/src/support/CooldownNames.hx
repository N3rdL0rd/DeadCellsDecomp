#if macro
import haxe.macro.Context;
import haxe.macro.Expr;
#else
import haxe.macro.Expr.ExprOf;
#end

/**
    Cooldowns of `tool.Cooldown` by name, like the macros of `libs.Cooldown`:
    `cd.has("name")`, `cd.setS("name", seconds, onlyIfLonger)`.

    A name stands for its position in the `@indexes` list of `tool.Cooldown`,
    shifted past the 21 bits of the sub-index; `"name" + n` selects the
    sub-cooldown `n`. Add new names to that list.
**/
class CooldownNames {
    public static macro function key(cd:ExprOf<tool.Cooldown>, name:ExprOf<String>):ExprOf<Int> {
        return index(name);
    }

    public static macro function has(cd:ExprOf<tool.Cooldown>, name:ExprOf<String>):ExprOf<Bool> {
        return macro $cd.fastCheck.exists(${index(name)});
    }

    public static macro function getS(cd:ExprOf<tool.Cooldown>, name:ExprOf<String>):ExprOf<Float> {
        return macro $cd._getF(${index(name)}) / $cd.baseFps;
    }

    public static macro function getF(cd:ExprOf<tool.Cooldown>, name:ExprOf<String>):ExprOf<Float> {
        return macro $cd._getF(${index(name)});
    }

    public static macro function setF(cd:ExprOf<tool.Cooldown>, name:ExprOf<String>, frames:ExprOf<Float>, onlyIfLonger:ExprOf<Bool>):ExprOf<Void> {
        return macro $cd._setF(${index(name)}, $frames, $onlyIfLonger);
    }

    public static macro function setS(cd:ExprOf<tool.Cooldown>, name:ExprOf<String>, seconds:ExprOf<Float>, onlyIfLonger:ExprOf<Bool>):ExprOf<Void> {
        return macro $cd._setS(${index(name)}, $seconds, $onlyIfLonger);
    }

    public static macro function hasSetF(cd:ExprOf<tool.Cooldown>, name:ExprOf<String>, frames:ExprOf<Float>, onlyIfLonger:ExprOf<Bool>):ExprOf<Bool> {
        return macro $cd._hasSetF(${index(name)}, $frames, $onlyIfLonger);
    }

    public static macro function hasSetS(cd:ExprOf<tool.Cooldown>, name:ExprOf<String>, seconds:ExprOf<Float>, onlyIfLonger:ExprOf<Bool>):ExprOf<Bool> {
        return macro $cd._hasSetS(${index(name)}, $seconds, $onlyIfLonger);
    }

    public static macro function unset(cd:ExprOf<tool.Cooldown>, name:ExprOf<String>):ExprOf<Void> {
        return macro $cd._unsetK(${index(name)});
    }

    #if macro
    static function index(name:Expr):Expr {
        var sub:Expr = null;
        var text = switch (name.expr) {
            case EConst(CString(s)): s;
            case EBinop(OpAdd, {expr: EConst(CString(s))}, e):
                sub = e;
                s;
            default:
                Context.error("Expected a cooldown name, optionally + a sub-index", name.pos);
        }
        var names = switch (Context.getType("tool.Cooldown")) {
            case TInst(ref, _): ref.get().meta.extract("indexes")[0].params;
            default: null;
        }
        for (i in 0...names.length)
            switch (names[i].expr) {
                case EConst(CString(s)) if (s == text):
                    var key = {expr: EConst(CInt(Std.string(i << 21))), pos: name.pos};
                    return sub == null ? key : macro @:pos(name.pos) ($key) | (($sub) & 2097151);
                default:
            }
        return Context.error('"$text" is not in the @indexes list of tool.Cooldown', name.pos);
    }
    #end
}

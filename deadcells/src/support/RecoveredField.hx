import haxe.macro.Expr;
#if macro
import haxe.macro.Context;
import haxe.macro.Type;
#end

class RecoveredField {
    public static macro function read(e:Expr, expected:Expr):Expr {
        var field = Context.typeExpr(e);
        var proto = Context.typeExpr(expected);
        switch field.expr {
            case TField(_, FInstance(_, _, f)) if (f.get().name == "shader" && Context.unify(proto.t, field.t)):
                return Context.storeTypedExpr({expr: field.expr, pos: field.pos, t: proto.t});
            default: return Context.error("Expected a compatible shader field", e.pos);
        }
    }
}

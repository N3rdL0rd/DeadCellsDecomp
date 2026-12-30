import haxe.macro.Expr;
#if macro
import haxe.macro.Context;
import haxe.macro.Type;
#end

#if !macro
extern class EffectSignature {
    public function addEffect<T:hxd.snd.Effect>(effect:T):T;
}

#end
class TypedEffect {
    public static macro function attach(call:Expr):Expr {
        var typed = Context.typeExpr(call);
        var proto = Context.typeExpr(macro (null:TypedEffect.EffectSignature).addEffect((null:hxd.snd.Effect)));
        var generic = switch proto.expr {
            case TCall({expr:TField(_, FInstance(_, _, field))}, _): field;
            default: return Context.error("Expected generic effect declaration", call.pos);
        }
        return switch typed.expr {
            case TCall(fn = {expr:TField(receiver, FInstance(cl, params, field))}, [effect])
                if (cl.get().module == "hxd.snd.ChannelBase" && field.get().name == "addEffect" && Context.unify(effect.t,typed.t)):
                var callee = {expr:TField(receiver, FInstance(cl, params, generic)), pos:fn.pos, t:fn.t};
                Context.storeTypedExpr({expr:TCall(callee, [effect]), pos:typed.pos, t:effect.t});
            default: Context.error("Expected ChannelBase.addEffect",call.pos);
        }
    }
}

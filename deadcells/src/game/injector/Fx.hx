package injector;

#if macro
import haxe.macro.Context;
import haxe.macro.Expr;
#end

/** Gives the effect methods of `Fx` marked `@:inject` short names for the maths helpers they are written with. **/
class Fx {
    #if macro
    public static function build(): Array<Field> {
        var fields = Context.getBuildFields();
        for (field in fields) {
            if (!Lambda.exists(field.meta, function(m) return m.name == ":inject"))
                continue;
            switch (field.kind) {
                case FFun(fun):
                    var locals = helpers();
                    locals.sort(function(a, b) return Reflect.compare(b.name, a.name));
                    var end = closing();
                    fun.expr = {expr: EBlock([{expr: EVars(locals), pos: end.pos}, fun.expr]), pos: end.pos};
                default:
                    Context.error("Only a method can be marked @:inject", field.pos);
            }
        }
        return fields;
    }

    static function helper(name: String, value: Expr): Var {
        return {name: name, type: null, expr: value};
    }















    static function helpers(): Array<Var> return [
        helper("rnd", macro Lib.rnd),
        helper("irnd", macro Lib.irnd),
        helper("PI", macro 3.141592653589793),
        helper("PI2", macro 6.283185307179586),
        helper("PIHALF", macro 1.5707963267948966),
        helper("sign", macro MLib.sign),
        helper("rand", macro MLib.rand),
        helper("randRange", macro MLib.frandRange),
        helper("lerp", macro MLib.lerp),
        helper("isEven", macro MLib.isEven),
        helper("min", macro MLib.fmin),
        helper("imin", macro MLib.min),
        helper("max", macro MLib.fmax),
        helper("wrap", macro MLib.fwrap),
        helper("abs", macro MLib.fabs),
        helper("mod", macro MLib.sMod),
        helper("signMod", macro MLib.hMod),
        helper("clamp", macro MLib.fclamp),
        helper("int", macro function(v: Int) return v),
        helper("ceil", macro MLib.ceil),
        helper("floor", macro MLib.floor),
        helper("round", macro MLib.round),
        helper("dist", macro MLib.dist2Sq),
        helper("distGx", macro MathEx.dist),
        helper("distBetween", macro Lib.distance),
        helper("sqrt", macro Math.sqrt),
        helper("rad", macro MLib.toRad),
        helper("deg", macro MLib.toDeg),
        helper("cos", macro Math.cos),
        helper("sin", macro Math.sin),
        helper("atan2", macro Math.atan2),
        helper("pow", macro Math.pow),
        helper("isNaN", macro Math.isNaN),
        helper("lerpColor", macro Color.interpolateInt),
        helper("brightnessInt", macro Color.brightnessInt),
        helper("GRID", macro 24),
    ];

    /* The end of a marked method takes its position from here. */





















































































































































    static function closing(): Expr return macro {};
    #end
}

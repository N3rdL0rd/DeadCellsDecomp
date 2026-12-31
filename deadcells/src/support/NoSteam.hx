#if macro
import haxe.macro.Context;
import haxe.macro.Expr;

/**
    `-D deadcells_no_steam`: turns every Steam native of the hlsteam library into
    an ordinary function. Each already has a body returning false, zero or null,
    so calls into Steam do nothing and report that nothing is there.
**/
class NoSteam {
    public static function stub():Array<Field> {
        var ref = Context.getLocalClass();
        if (ref == null)
            return null;
        ref.get().meta.remove(":hlNative");
        var fields = Context.getBuildFields();
        for (field in fields)
            if (field.meta != null)
                field.meta = field.meta.filter(function(m) return m.name != ":hlNative");
        return fields;
    }
}
#end

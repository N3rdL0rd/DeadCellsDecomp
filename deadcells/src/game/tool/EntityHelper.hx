// This file has been completely decompiled.
package tool;

#if macro
import haxe.macro.Context;
#end
import haxe.macro.Expr;

#if !macro
@:autoBuild(tool.EntityHelper.EntityHelperMacro.build())
#end
interface EntityHelper {
}

#if macro
class EntityHelperMacro {
    public static function build(): Array<Field> {
        var fields = Context.getBuildFields();
        // what the original build appended after hxbit's members
        var generated = function(f: Field) return f.name == "getEntityCLIDS"
            || Lambda.exists(f.meta, function(m) return m.name == ":generated");
        return fields.filter(function(f) return !generated(f)).concat(fields.filter(generated));
    }
}
#end

class EntityInit {
    /** The end of every entity's `create`: initialises `e` and returns it. **/
    public static macro function spawn(e:Expr):Expr {
        return macro { $e.init(); return $e; };
    }
}

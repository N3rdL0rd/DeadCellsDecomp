#if macro
import haxe.macro.Compiler;
import haxe.macro.Context;

/** Build settings that the decompiled game code needs on top of the stock libraries. */
class GameSetup {
    public static function run(sourceRoots:Array<String>):Void {
        // Where the original build inlined library code into the game, the
        // decompiled code touches private library members directly.
        var access = [for (pack in ["cdb", "h2d", "h3d", "hxbit", "hxd", "hxsl", "libs", "sdl", "spine"]) '@:access($pack)'].join(" ");
        Compiler.addGlobalMetadata("", access, true);

        if (Context.defined("deadcells_no_steam"))
            Compiler.addGlobalMetadata("steam", "@:build(NoSteam.stub())", true);

        // The build uses `-dce full` for the libraries. Every game class is kept,
        // including functions that nothing in the decompiled sources references.
        Context.onGenerate(function(types) {
            for (type in types) {
                switch (type) {
                    case TInst(ref, _):
                        var cls = ref.get();
                        var file = Context.getPosInfos(cls.pos).file;
                        if (Lambda.exists(sourceRoots, function(root) return file.indexOf(root) != -1))
                            cls.meta.add(":keep", [], cls.pos);
                    default:
                }
            }
        });
    }
}
#end

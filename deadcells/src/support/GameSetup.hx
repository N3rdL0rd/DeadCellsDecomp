#if macro
import haxe.macro.Compiler;
import haxe.macro.Context;
import haxe.io.Path;
import sys.FileSystem;

/** Build settings that the decompiled game code needs on top of the stock libraries. */
class GameSetup {
    /**
     * Points `hxd.Res` at deadcells/res, the expanded res.pak that
     * tools/setup_res.py creates. `-D resourcesPath=DIR` names another one.
     */
    public static function resources():Void {
        if (!Context.defined("resourcesPath")) {
            var support = Path.directory(FileSystem.fullPath(Context.resolvePath("GameSetup.hx")));
            Compiler.define("resourcesPath", Path.normalize(support + "/../../res"));
        }
        var data = Context.definedValue("resourcesPath") + "/data.cdb";
        if (!FileSystem.exists(data))
            Context.fatalError('$data not found. The build reads the game\'s resources: run tools/setup_res.py', Context.currentPos());
        Context.registerModuleDependency("GameSetup", data);
        // cdb.Module.build("data.cdb") in Data.hx reads the sheets from there.
        Compiler.addClassPath(Context.definedValue("resourcesPath"));
    }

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
                        // The generated sheet types are dead-code eliminated like library code.
                        if (cls.module == "Data")
                            continue;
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

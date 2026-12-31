#if macro
import haxe.macro.Compiler;
import haxe.macro.Context;
import haxe.io.Path;
import sys.FileSystem;
import sys.io.File;

/** Build settings that the decompiled game code needs on top of the stock libraries. */
class GameSetup {
    /**
     * Provides the directory from which `hxd.res.FileTree` builds the `hxd.Res`
     * accessors. The game's assets are not part of the repository, so the files
     * listed in resources.txt are created empty under deadcells/bin/resources.
     * `-D resourcesPath=DIR` uses a real extracted res.pak instead.
     */
    public static function resources():Void {
        if (Context.defined("resourcesPath"))
            return;

        var manifest = FileSystem.fullPath(Context.resolvePath("resources.txt"));
        var target = Path.normalize(Path.directory(manifest) + "/../../bin/resources");
        var wanted = new Map<String, Bool>();
        for (line in File.getContent(manifest).split("\n")) {
            var path = StringTools.trim(line);
            if (path == "" || StringTools.startsWith(path, "#"))
                continue;
            var file = target + "/" + path;
            wanted.set(file, true);
            if (!FileSystem.exists(file)) {
                FileSystem.createDirectory(Path.directory(file));
                File.saveContent(file, "");
            }
        }
        removeUnlisted(target, wanted);
        Compiler.define("resourcesPath", target);
        Context.registerModuleDependency("GameSetup", manifest);
    }

    // A file left over from an older manifest would change the accessor names.
    static function removeUnlisted(dir:String, wanted:Map<String, Bool>):Void {
        for (name in FileSystem.readDirectory(dir)) {
            var path = dir + "/" + name;
            if (FileSystem.isDirectory(path))
                removeUnlisted(path, wanted);
            else if (!wanted.exists(path))
                FileSystem.deleteFile(path);
        }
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

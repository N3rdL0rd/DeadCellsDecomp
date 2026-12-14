package hxd.res;

class Loader {
    public static var currentInstance: hxd.res.Loader;

    public var fs: hxd.fs.FileSystem;
    public var cache: haxe.ds.StringMap<Dynamic>;

    public function new(fs: hxd.fs.FileSystem) {
        this.fs = fs;
        this.cache = new haxe.ds.StringMap<Dynamic>();
    }

    public function exists(path: String): Bool {
        return this.fs.exists(path);
    }

    public function load(path: String): hxd.res.Any {
        return new hxd.res.Any(this, this.fs.get(path));
    }

    public function loadCache(path: String, c: Class<Dynamic>): hxd.res.Resource {
        var res: hxd.res.Resource = (cast this.cache.get(path) : hxd.res.Resource);
        if (res == null) {
            var entry: hxd.fs.FileEntry = this.fs.get(path);
            var old: hxd.res.Loader = hxd.res.Loader.currentInstance;
            hxd.res.Loader.currentInstance = this;
            res = (cast Type.createInstance(c, [entry]) : hxd.res.Resource);
            hxd.res.Loader.currentInstance = old;
            this.cache.set(path, res);
        } else {
            if ((Std.is(res, c) ? res : null) == null) {
                throw path + " has been reintrepreted from " + Std.string(Type.getClass(res)) + " to " + Std.string(c);
            }
        }
        return res;
    }
}

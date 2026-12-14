package hxd;

class Res {
    public static function set_loader(l: hxd.res.Loader): hxd.res.Loader {
        hxd.res.Loader.currentInstance = l;
        return l;
    }

    public static function get_loader(): hxd.res.Loader {
        var l: hxd.res.Loader = hxd.res.Loader.currentInstance;
        if (l == null) {
            throw "Resource loader not initialized: call to hxd.Res.initXXX() required";
        }
        return l;
    }

    public static function load(name: String): hxd.res.Any {
        return hxd.Res.get_loader().load(name);
    }
}

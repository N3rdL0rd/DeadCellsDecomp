package hxd.prefab;

class Library extends hxd.prefab.Prefab {
    public static var registeredElements: haxe.ds.StringMap<Dynamic> = new haxe.ds.StringMap();
    public static var registeredExtensions: haxe.ds.StringMap<String> = new haxe.ds.StringMap();
    public static var _: Bool = hxd.prefab.Library.register("prefab", hxd.prefab.Library, "prefab");

    public var inRec: Bool;

    public function new() {
        this.inRec = false;
        super(null);
        this.type = "prefab";
    }

    public static function getPrefabType(path: String): String {
        var extension: String = (path.split(".").pop() : String).toLowerCase();
        return hxd.prefab.Library.registeredExtensions.get(extension);
    }

    public static function create(extension: String): hxd.prefab.Prefab {
        var p: hxd.prefab.Prefab;
        var type: String = hxd.prefab.Library.getPrefabType(extension);
        if (type == null) {
            p = new hxd.prefab.Library();
        } else {
            p = (cast Type.createInstance((cast hxd.prefab.Library.registeredElements.get(type) : { var cl: Class<Dynamic>; }).cl, []) : hxd.prefab.Prefab);
        }
        return p;
    }

    public static function register(type: String, cl: Class<Dynamic>, extension: String): Bool {
        hxd.prefab.Library.registeredElements.set(type, { cl: cl });
        if (extension != null) {
            hxd.prefab.Library.registeredExtensions.set(extension, type);
        }
        return true;
    }

    public static function isOfType(prefabKind: String, cl: Class<Dynamic>): Bool {
        var inf: { var cl: Class<Dynamic>; } = hxd.prefab.Library.registeredElements.get(prefabKind);
        if (inf == null) {
            return false;
        }
        var c: Class<Dynamic> = inf.cl;
        while (c != null) {
            if (c == cl) {
                return true;
            }
            c = Type.getSuperClass(c);
        }
        return false;
    }

    public static inline function getRegistered(): haxe.ds.StringMap<Dynamic> {
        return hxd.prefab.Library.registeredElements;
    }

    public override function load(obj: Dynamic): Void {
        if (this.inRec) {
            return;
        }
        var children: Array<Dynamic> = (obj : Dynamic).children;
        if (children != null) {
            for (v in children) {
                hxd.prefab.Prefab.loadRec(v, this);
            }
        }
    }

    public override function reload(v: Dynamic): Void {
        this.inRec = true;
        super.reload(v);
        this.inRec = false;
    }

    public override function save(): Dynamic {
        if (this.inRec) {
            return {};
        }
        this.inRec = true;
        var obj: Dynamic = super.saveRec();
        this.inRec = false;
        return obj;
    }

    public override function makeInstance(ctx: hxd.prefab.Context): hxd.prefab.Context {
        if (this.inRec) {
            return ctx;
        }
        this.inRec = true;
        super.makeInstanceRec(ctx);
        this.inRec = false;
        return ctx;
    }
}

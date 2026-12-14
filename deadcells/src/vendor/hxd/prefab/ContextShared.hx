package hxd.prefab;

class ContextShared {
    public var root2d: h2d.Object<Dynamic>;
    public var root3d: hxd.impl.Serializable.Object;
    public var contexts: haxe.ds.ObjectMap<Dynamic,Dynamic>;
    public var references: haxe.ds.ObjectMap<Dynamic,Dynamic>;
    public var cache: h3d.prim.ModelCache;
    public var shaderCache: haxe.ds.StringMap<Dynamic>;

    public function new() {
        this.root2d = new h2d.Object<Dynamic>(null);
        this.root3d = new hxd.impl.Serializable.Object(null);
        this.contexts = new haxe.ds.ObjectMap<Dynamic,Dynamic>();
        this.references = new haxe.ds.ObjectMap<Dynamic,Dynamic>();
        this.cache = new h3d.prim.ModelCache();
        this.shaderCache = new haxe.ds.StringMap<Dynamic>();
    }
}

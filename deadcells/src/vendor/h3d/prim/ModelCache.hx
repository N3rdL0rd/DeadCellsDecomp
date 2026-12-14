package h3d.prim;

class ModelCache {
    public var models: haxe.ds.StringMap<Dynamic>;
    public var textures: haxe.ds.StringMap<Dynamic>;
    public var anims: haxe.ds.StringMap<Dynamic>;

    public function new() {
        this.models = new haxe.ds.StringMap<Dynamic>();
        this.textures = new haxe.ds.StringMap<Dynamic>();
        this.anims = new haxe.ds.StringMap<Dynamic>();
    }
}

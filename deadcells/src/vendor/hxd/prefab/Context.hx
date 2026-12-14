package hxd.prefab;

class Context {
    public var local2d: h2d.Object<Dynamic>;
    public var local3d: hxd.impl.Serializable.Object;
    public var shared: hxd.prefab.ContextShared;

    public function new() {
    }

    public function init(): Void {
        if (this.shared == null) {
            this.shared = new hxd.prefab.ContextShared();
        }
        this.local2d = this.shared.root2d;
        this.local3d = this.shared.root3d;
    }
}

package hxd.prefab;

class Unknown extends hxd.prefab.Prefab {
    public var data: Dynamic;

    public function new(parent: hxd.prefab.Prefab) {
        super(parent);
    }

    public override function load(v: Dynamic): Void {
        this.data = v;
    }

    public override function save(): Dynamic {
        return this.data;
    }
}

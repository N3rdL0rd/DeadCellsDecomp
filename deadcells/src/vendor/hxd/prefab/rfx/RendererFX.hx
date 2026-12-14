package hxd.prefab.rfx;

class RendererFX extends hxd.prefab.Prefab {
    public function new(parent: hxd.prefab.Prefab) {
        super(parent);
    }

    public function apply(r: h3d.scene.Renderer, step: hxd.prefab.rfx.Step): Void {
    }

    public override function save(): Dynamic {
        return {};
    }

    public override function load(v: Dynamic): Void {
    }

    public function dispose(): Void {
    }
}

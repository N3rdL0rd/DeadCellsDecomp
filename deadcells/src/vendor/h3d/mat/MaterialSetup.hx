package h3d.mat;

class MaterialSetup {
    public static var current: h3d.mat.MaterialSetup = new h3d.mat.MaterialSetup("Default");

    public var name: String;
    public var database: h3d.mat.MaterialDatabase;

    public function new(name: String) {
        if (this.database == null) {
            this.database = new h3d.mat.MaterialDatabase();
        }
        this.name = name;
    }

    public function createRenderer(): h3d.scene.Renderer {
        return new h3d.scene.DefaultRenderer();
    }

    public function createLightSystem(): h3d.scene.LightSystem {
        return new h3d.scene.LightSystem();
    }

    public function createMaterial(): h3d.mat.Material {
        return new h3d.mat.Material(null);
    }
}

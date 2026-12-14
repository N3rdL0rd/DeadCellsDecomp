package h3d.mat;

class Material extends hxd.impl.Serializable.BaseMaterial {
    public var mshader: h3d.shader.BaseMesh;
    public var castShadows: Bool;
    public var receiveShadows: Bool;
    public var staticShadows: Bool;
    public var textureShader: h3d.shader.Texture;
    public var blendMode: h2d.BlendMode;

    public function new(texture: h3d.mat.Texture) {
        this.mshader = new h3d.shader.BaseMesh();
        this.set_blendMode(h2d.BlendMode.None);
        super(this.mshader);
        this.set_texture(texture);
    }

    public function set_castShadows(v: Bool): Bool {
        if (this.castShadows == v) {
            return v;
        }
        if (this.passes != null) {
            if (v) {
                super.addPass(new hxd.impl.Serializable.Pass("shadow", null, this.passes)).isStatic = this.staticShadows;
            } else {
                super.removePass(super.getPass("shadow"));
            }
        }
        this.castShadows = v;
        return v;
    }

    public function set_receiveShadows(v: Bool): Bool {
        if (v == this.receiveShadows) {
            return v;
        }
        if (this.passes != null) {
            var shadows: hxsl.Shader = h3d.mat.Defaults.get_shadowShader();
            if (v) {
                this.passes.addShader(shadows);
            } else {
                this.passes.removeShader(shadows);
            }
        }
        this.receiveShadows = v;
        return v;
    }

    public function set_blendMode(v: h2d.BlendMode): h2d.BlendMode {
        if (this.passes != null) {
            this.passes.setBlendMode(v);
            switch (v) {
                case None:
                    this.passes.set_depthWrite(true);
                    this.passes.setPassName("default");
                case Alpha:
                    this.passes.set_depthWrite(true);
                    this.passes.setPassName("alpha");
                case Add, AlphaAdd, SoftAdd, Multiply, Erase, Screen, Sub, Max, Min:
                    this.passes.set_depthWrite(false);
                    this.passes.setPassName("additive");
            }
        }
        this.blendMode = v;
        return v;
    }

    public function set_texture(t: h3d.mat.Texture): h3d.mat.Texture {
        if (t == null) {
            if (this.textureShader != null) {
                this.passes.removeShader(this.textureShader);
                this.textureShader = null;
            }
        } else {
            if (this.textureShader == null) {
                this.textureShader = new h3d.shader.Texture(null);
                (cast this.passes.addShader(this.textureShader) : h3d.shader.Texture);
            }
            this.textureShader.texture__ = t;
        }
        return t;
    }

    public override function getDefaultProps(type: String): Dynamic {
        var props: { var culling: Bool; var kind: String; var light: Bool; var shadows: Bool; };
        if (type == null) {
            props = { kind: "Opaque", shadows: true, culling: true, light: true };
        } else {
            props = switch (type) {
                case "particles3D", "trail3D": { kind: "Alpha", shadows: false, culling: false, light: true };
                case "ui": { kind: "Alpha", shadows: false, culling: false, light: false };
                default: { kind: "Opaque", shadows: true, culling: true, light: true };
            }
        }
        return props;
    }

    public override function refreshProps(): Void {
        var var15: h3d.mat.Face;
        if (this.props == null || this.passes == null) {
            return;
        }
        var props: { var culling: Bool; var kind: String; var light: Bool; var shadows: Bool; } = this.props;
        var propsKind: String = props.kind;
        switch (propsKind) {
            case "Add":
                this.set_blendMode(h2d.BlendMode.Add);
            case "Alpha":
                this.set_blendMode(h2d.BlendMode.Alpha);
            case "AlphaKill", "Opaque":
                this.set_blendMode(h2d.BlendMode.None);
            case "SoftAdd":
                this.set_blendMode(h2d.BlendMode.SoftAdd);
        }
        var tshader: h3d.shader.Texture = this.textureShader;
        if (tshader != null) {
            tshader.constModified = true;
            tshader.killAlpha__ = props.kind == "AlphaKill";
            tshader.killAlphaThreshold__ = 0.5;
        }
        var passes2: hxd.impl.Serializable.Pass = this.passes;
        if (props.culling) {
            var15 = h3d.mat.Face.Back;
        } else {
            var15 = h3d.mat.Face.None;
        }
        passes2.set_culling(var15);
        this.passes.enableLights = props.light;
        var propsShadows: Bool = props.shadows;
        this.set_castShadows(propsShadows);
        this.set_receiveShadows(propsShadows);
        if (this.castShadows && this.receiveShadows) {
            super.getPass("shadow").set_culling(this.passes.culling);
        }
    }
}

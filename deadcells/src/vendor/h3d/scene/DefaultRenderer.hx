package h3d.scene;

class DefaultRenderer extends h3d.scene.Renderer {
    public var depth: h3d.pass.Base;
    public var normal: h3d.pass.Base;
    public var shadow: h3d.pass.DefaultShadowMap;

    public function new() {
        this.shadow = new h3d.pass.DefaultShadowMap(1024, null);
        this.normal = new h3d.scene.DefaultRenderer.NormalPass();
        this.depth = new h3d.scene.DefaultRenderer.DepthPass();
        super();
        this.defaultPass = new h3d.pass.Default("default");
        this.allPasses = [this.defaultPass, this.depth, this.normal, this.shadow];
    }

    public function renderPass(p: h3d.pass.Base, passes: h3d.pass.Object): Void {
        p.draw(passes);
    }

    public override function render(): Void {
        if (super.has("shadow")) {
            this.renderPass(this.shadow, super.get("shadow"));
        }
        if (super.has("depth")) {
            this.renderPass(this.depth, super.get("depth"));
        }
        if (super.has("normal")) {
            this.renderPass(this.normal, super.get("normal"));
        }
        this.renderPass(this.defaultPass, super.getSort("default", true));
        this.renderPass(this.defaultPass, super.getSort("alpha"));
        this.renderPass(this.defaultPass, super.get("additive"));
    }
}

class DepthPass extends h3d.pass.Default {
    public var depthMapId: Int;
    public var enableSky: Bool;

    public function new() {
        this.enableSky = false;
        super("depth");
        this.depthMapId = cast(hxsl.Globals.allocID("depthMap"), Int);
    }

    public override function getOutputs(): Array<hxsl.Output> {
        var var2: hl.NativeArray<hxsl.Output> = new hl.NativeArray<hxsl.Output>(1);
        var var5: hxsl.Output = hxsl.Output.Value("output.depth", null);
        var2[0] = hxsl.Output.PackFloat(var5);
        return cast hl.types.ArrayObj.alloc(var2);
    }

    public override function draw(passes: h3d.pass.Object): h3d.pass.Object {
        var var16: Null<Int>;
        var texture: h3d.mat.Texture = this.ctx.textures.allocTarget("depthMap", this.ctx.engine.width, this.ctx.engine.height, true, null, null);
        this.ctx.engine.pushTarget(texture);
        var ctxEngine: h3d.Engine = this.ctx.engine;
        if (this.enableSky) {
            var16 = 0;
        } else {
            var16 = 16711680;
        }
        ctxEngine.clear(var16, cast 1, null);
        passes = super.draw(passes);
        this.ctx.engine.popTarget();
        this.ctx.setGlobalID(this.depthMapId, { texture: texture });
        return passes;
    }
}

class NormalPass extends h3d.pass.Default {
    public var normalMapId: Int;

    public function new() {
        super("normal");
        this.normalMapId = cast(hxsl.Globals.allocID("normalMap"), Int);
    }

    public override function getOutputs(): Array<hxsl.Output> {
        var var2: hl.NativeArray<hxsl.Output> = new hl.NativeArray<hxsl.Output>(1);
        var var5: hxsl.Output = hxsl.Output.Value("output.normal", null);
        var2[0] = hxsl.Output.PackNormal(var5);
        return cast hl.types.ArrayObj.alloc(var2);
    }

    public override function draw(passes: h3d.pass.Object): h3d.pass.Object {
        var texture: h3d.mat.Texture = this.ctx.textures.allocTarget("normalMap", this.ctx.engine.width, this.ctx.engine.height, true, null, null);
        this.ctx.engine.pushTarget(texture);
        this.ctx.engine.clear(8421504, cast 1, null);
        passes = super.draw(passes);
        this.ctx.engine.popTarget();
        this.ctx.setGlobalID(this.normalMapId, texture);
        return passes;
    }
}

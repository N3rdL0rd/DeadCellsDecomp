package h3d.pass;

class DefaultShadowMap extends h3d.pass.DirShadowMap {
    public var shadowMapId: Int;
    public var shadowProjId: Int;
    public var shadowColorId: Int;
    public var shadowPowerId: Int;
    public var shadowBiasId: Int;
    public var color: h3d.Vector;

    public function new(size: Int = 1024, format_: hxd.PixelFormat) {
        if (format_ != null) {
            this.format = format_;
        }
        super(null);
        super.set_size(size);
        this.color = new h3d.Vector();
        super.set_mode(h3d.pass.RenderMode.Dynamic);
        this.shadowMapId = cast(hxsl.Globals.allocID("shadow.map"), Int);
        this.shadowProjId = cast(hxsl.Globals.allocID("shadow.proj"), Int);
        this.shadowColorId = cast(hxsl.Globals.allocID("shadow.color"), Int);
        this.shadowPowerId = cast(hxsl.Globals.allocID("shadow.power"), Int);
        this.shadowBiasId = cast(hxsl.Globals.allocID("shadow.bias"), Int);
    }

    public override function draw(passes: h3d.pass.Object): h3d.pass.Object {
        var var9: hxsl.Channel;
        super.draw(passes);
        var ctx2: h3d.scene.RenderContext = this.ctx;
        var shadowMapId2: Int = this.shadowMapId;
        var var6: { var channel: hxsl.Channel; var texture: h3d.mat.Texture; } = cast {};
        var6.texture = this.dshader.shadowMap__;
        if (this.format == h3d.mat.Texture.nativeFormat) {
            var9 = hxsl.Channel.PackedFloat;
        } else {
            var9 = hxsl.Channel.R;
        }
        var6.channel = var9;
        ctx2.setGlobalID(shadowMapId2, cast var6);
        this.ctx.setGlobalID(this.shadowProjId, super.getShadowProj());
        this.ctx.setGlobalID(this.shadowColorId, this.color);
        this.ctx.setGlobalID(this.shadowPowerId, this.power);
        this.ctx.setGlobalID(this.shadowBiasId, this.bias);
        return passes;
    }
}

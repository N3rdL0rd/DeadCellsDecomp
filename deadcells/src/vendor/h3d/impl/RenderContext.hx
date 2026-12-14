package h3d.impl;

class RenderContext {
    public var engine: h3d.Engine;
    public var time: Float;
    public var elapsedTime: Float;
    public var frame: Int;
    public var textures: h3d.impl.TextureCache;

    public function new() {
        this.engine = h3d.Engine.CURRENT;
        this.frame = 0;
        this.time = 0.0;
        this.elapsedTime = 1.0 / hxd.System.getDefaultFrameRate();
        this.textures = new h3d.impl.TextureCache(this);
    }
}

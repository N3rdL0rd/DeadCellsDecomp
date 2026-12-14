package h3d.impl;

class Driver {
    public var logEnable: Bool;

    public function hasFeature(f: h3d.impl.Feature): Bool {
        return false;
    }

    public function setRenderFlag(r: h3d.impl.RenderFlag, value: Int): Void {
    }

    public function isSupportedFormat(fmt: hxd.PixelFormat): Bool {
        return false;
    }

    public function isDisposed(): Bool {
        return true;
    }

    public function begin(frame: Int): Void {
    }

    public function generateMipMaps(texture: h3d.mat.Texture): Void {
        throw "Mipmaps auto generation is not supported on this platform";
    }

    public function clear(color: h3d.Vector, depth: Null<Float>, stencil: Null<Int>): Void {
    }

    public function capturePixels(tex: h3d.mat.Texture, layer: Int, mipLevel: Int): hxd.Pixels {
        throw "Can't capture pixels on this platform";
    }

    public function init(onCreate: ((Bool) -> Void), forceSoftware: Bool = false): Void {
    }

    public function resize(width: Int, height: Int): Void {
    }

    public function selectShader(shader_: hxsl.RuntimeShader): Bool {
        return false;
    }

    public function selectMaterial(pass: hxd.impl.Serializable.Pass): Void {
    }

    public function uploadShaderBuffers(buffers: h3d.shader.Buffers, which: Int): Void {
    }

    public function selectBuffer(buffer: h3d.Buffer): Void {
    }

    public function draw(ibuf: { @:optional var b: Null<Int>; var is32: Bool; }, startIndex: Int, ntriangles: Int): Void {
    }

    public function setRenderZone(x: Int, y: Int, width: Int, height: Int): Void {
    }

    public function setRenderTarget(tex: h3d.mat.Texture, layer: Int = 0, mipLevel: Int = 0): Void {
    }

    public function setRenderTargets(textures: Array<Dynamic>): Void {
    }

    public function allocDepthBuffer(b: h3d.mat.DepthBuffer): { @:optional var r: Null<Int>; } {
        return null;
    }

    public function disposeDepthBuffer(b: h3d.mat.DepthBuffer): Void {
    }

    public function getDefaultDepthBuffer(): h3d.mat.DepthBuffer {
        return null;
    }

    public function present(): Void {
    }

    public function end(): Void {
    }

    public function setDebug(b: Bool): Void {
    }

    public function allocTexture(t: h3d.mat.Texture): { var bind: Int; var bits: Int; var height: Int; var internalFmt: Int; var pixelFmt: Int; @:optional var t: Null<Int>; var width: Int; } {
        return null;
    }

    public function allocIndexes(count: Int, is32: Bool): { @:optional var b: Null<Int>; var is32: Bool; } {
        return null;
    }

    public function allocVertexes(m: h3d.impl.ManagedBuffer): { @:optional var b: Null<Int>; var stride: Int; } {
        return null;
    }

    public function disposeTexture(t: h3d.mat.Texture): Void {
    }

    public function disposeIndexes(i: { @:optional var b: Null<Int>; var is32: Bool; }): Void {
    }

    public function disposeVertexes(v: { @:optional var b: Null<Int>; var stride: Int; }): Void {
    }

    public function uploadIndexBuffer(i: { @:optional var b: Null<Int>; var is32: Bool; }, startIndice: Int, indiceCount: Int, buf: Array<hl.UI16>, bufPos: Int): Void {
    }

    public function uploadVertexBuffer(v: { @:optional var b: Null<Int>; var stride: Int; }, startVertex: Int, vertexCount: Int, buf: Array<Single>, bufPos: Int): Void {
    }

    public function uploadTextureBitmap(t: h3d.mat.Texture, bmp: hxd.BitmapData, mipLevel: Int, side: Int): Void {
    }

    public function uploadTexturePixels(t: h3d.mat.Texture, pixels: hxd.Pixels, mipLevel: Int, side: Int): Void {
    }

    public function copyTexture(from: h3d.mat.Texture, to: h3d.mat.Texture): Bool {
        return false;
    }
}

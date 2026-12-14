package h3d.shader;

class Buffers {
    public var vertex: h3d.shader.Buffers.ShaderBuffers;
    public var fragment: h3d.shader.Buffers.ShaderBuffers;

    public function new(s: hxsl.RuntimeShader) {
        this.vertex = new h3d.shader.Buffers.ShaderBuffers(s.vertex);
        this.fragment = new h3d.shader.Buffers.ShaderBuffers(s.fragment);
    }
}

class ShaderBuffers {
    public var globals: Array<Single>;
    public var params: Array<Single>;
    public var tex: Array<h3d.mat.Texture>;
    public var buffers: Array<h3d.Buffer>;

    public function new(s: hxsl.RuntimeShader.RuntimeShaderData) {
        var var16: Array<h3d.Buffer>;
        var var20: Int = s.globalsSize << 2;
        var var5: Array<Single> = ([] : Array<Single>);
        if (var20 > 0) {
            var5[var20 - 1] = cast(null, Single);
        }
        this.globals = var5;
        var var32: Int = s.paramsSize << 2;
        var var8: Array<Single> = ([] : Array<Single>);
        if (var32 > 0) {
            var8[var32 - 1] = cast(null, Single);
        }
        this.params = var8;
        var sTexturesCount: Int = s.texturesCount;
        var var12: Array<h3d.mat.Texture> = ([] : Array<h3d.mat.Texture>);
        if (sTexturesCount > 0) {
            var12[sTexturesCount - 1] = cast null;
        }
        this.tex = var12;
        if (s.bufferCount > 0) {
            var sBufferCount: Int = s.bufferCount;
            var16 = ([] : Array<h3d.Buffer>);
            if (sBufferCount > 0) {
                var16[sBufferCount - 1] = cast null;
            }
        } else {
            var16 = null;
        }
        this.buffers = var16;
    }

    public function grow(s: hxsl.RuntimeShader.RuntimeShaderData): Void {
        var ng: Int = s.globalsSize << 2;
        var np: Int = s.paramsSize << 2;
        var nt: Int = s.texturesCount;
        var nb: Int = s.bufferCount;
        if (this.globals.length < ng) {
            var var22: Array<Single> = ([] : Array<Single>);
            if (ng > 0) {
                var22[ng - 1] = cast(null, Single);
            }
            this.globals = var22;
        }
        if (this.params.length < np) {
            var var35: Array<Single> = ([] : Array<Single>);
            if (np > 0) {
                var35[np - 1] = cast(null, Single);
            }
            this.params = var35;
        }
        if (this.tex.length < nt) {
            var var47: Array<h3d.mat.Texture> = ([] : Array<h3d.mat.Texture>);
            if (nt > 0) {
                var47[nt - 1] = cast null;
            }
            this.tex = var47;
        }
        if (nb > 0 && (this.buffers == null || this.buffers.length < nb)) {
            var var61: Array<h3d.Buffer> = ([] : Array<h3d.Buffer>);
            if (nb > 0) {
                var61[nb - 1] = cast null;
            }
            this.buffers = var61;
        }
    }
}

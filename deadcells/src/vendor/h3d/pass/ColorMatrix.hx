package h3d.pass;

class ColorMatrix extends h3d.pass.ScreenFx {
    public function new(m: h3d.Matrix) {
        super(new h3d.pass.Macros.ColorMatrixShader(), null);
        if (m != null) {
            (cast this.shader : h3d.pass.Macros.ColorMatrixShader).matrix__ = m;
        } else {
            (cast this.shader : h3d.pass.Macros.ColorMatrixShader).matrix__.identity();
        }
        (cast this.shader : h3d.pass.Macros.ColorMatrixShader).maskPower__ = 1.0;
        var maskChannel__2: h3d.Vector = (cast this.shader : h3d.pass.Macros.ColorMatrixShader).maskChannel__;
        maskChannel__2.x = 1.0;
        maskChannel__2.y = 0.0;
        maskChannel__2.z = 0.0;
        maskChannel__2.w = 0.0;
    }

    public function apply(src: h3d.mat.Texture, out: h3d.mat.Texture, mask: h3d.mat.Texture, maskMatrix: h2d.col.Matrix): Void {
        var maskMatA__2: h3d.Vector;
        var maskMatB__2: h3d.Vector;
        var maskMatA__3: h3d.Vector;
        var maskMatrixX: Float;
        var maskMatB__3: h3d.Vector;
        var maskMatrixY: Float;
        super.get_engine().pushTarget(out);
        (cast this.shader : h3d.pass.Macros.ColorMatrixShader).texture__ = src;
        var shader2: h3d.pass.Macros.ColorMatrixShader = (cast this.shader : h3d.pass.Macros.ColorMatrixShader);
        shader2.constModified = true;
        shader2.useMask__ = mask != null;
        if (mask != null) {
            (cast this.shader : h3d.pass.Macros.ColorMatrixShader).mask__ = mask;
            if (maskMatrix == null) {
                maskMatA__2 = (cast this.shader : h3d.pass.Macros.ColorMatrixShader).maskMatA__;
                maskMatA__2.x = 1.0;
                maskMatA__2.y = 0.0;
                maskMatA__2.z = 0.0;
                maskMatA__2.w = 1.0;
                maskMatB__2 = (cast this.shader : h3d.pass.Macros.ColorMatrixShader).maskMatB__;
                maskMatB__2.x = 0.0;
                maskMatB__2.y = 1.0;
                maskMatB__2.z = 0.0;
                maskMatB__2.w = 1.0;
            } else {
                maskMatA__3 = (cast this.shader : h3d.pass.Macros.ColorMatrixShader).maskMatA__;
                maskMatrixX = maskMatrix.x;
                maskMatA__3.x = maskMatrix.a;
                maskMatA__3.y = maskMatrix.c;
                maskMatA__3.z = maskMatrixX;
                maskMatA__3.w = 1.0;
                maskMatB__3 = (cast this.shader : h3d.pass.Macros.ColorMatrixShader).maskMatB__;
                maskMatrixY = maskMatrix.y;
                maskMatB__3.x = maskMatrix.b;
                maskMatB__3.y = maskMatrix.d;
                maskMatB__3.z = maskMatrixY;
                maskMatB__3.w = 1.0;
            }
        }
        super.render();
        super.get_engine().popTarget();
    }
}

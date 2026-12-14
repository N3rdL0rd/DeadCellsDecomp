package h3d;

class Matrix {
    public static var tmp: h3d.Matrix = new h3d.Matrix();

    public var _11: Float;
    public var _12: Float;
    public var _13: Float;
    public var _14: Float;
    public var _21: Float;
    public var _22: Float;
    public var _23: Float;
    public var _24: Float;
    public var _31: Float;
    public var _32: Float;
    public var _33: Float;
    public var _34: Float;
    public var _41: Float;
    public var _42: Float;
    public var _43: Float;
    public var _44: Float;

    public function new() {
    }

    public static function L(a: Array<Float>): h3d.Matrix {
        var m: h3d.Matrix = new h3d.Matrix();
        m.loadValues(a);
        return m;
    }

    public static function I(): h3d.Matrix {
        var m: h3d.Matrix = new h3d.Matrix();
        m.identity();
        return m;
    }

    public function zero(): Void {
        this._11 = 0.0;
        this._12 = 0.0;
        this._13 = 0.0;
        this._14 = 0.0;
        this._21 = 0.0;
        this._22 = 0.0;
        this._23 = 0.0;
        this._24 = 0.0;
        this._31 = 0.0;
        this._32 = 0.0;
        this._33 = 0.0;
        this._34 = 0.0;
        this._41 = 0.0;
        this._42 = 0.0;
        this._43 = 0.0;
        this._44 = 0.0;
    }

    public function identity(): Void {
        this._11 = 1.0;
        this._12 = 0.0;
        this._13 = 0.0;
        this._14 = 0.0;
        this._21 = 0.0;
        this._22 = 1.0;
        this._23 = 0.0;
        this._24 = 0.0;
        this._31 = 0.0;
        this._32 = 0.0;
        this._33 = 1.0;
        this._34 = 0.0;
        this._41 = 0.0;
        this._42 = 0.0;
        this._43 = 0.0;
        this._44 = 1.0;
    }

    public function multiply3x4(a: h3d.Matrix, b: h3d.Matrix): Void {
        var var3: Float = a._11;
        var var5: Float = a._12;
        var var6: Float = a._13;
        var var7: Float = a._21;
        var var8: Float = a._22;
        var var9: Float = a._23;
        var var10: Float = a._31;
        var var11: Float = a._32;
        var var12: Float = a._33;
        var var13: Float = a._41;
        var var14: Float = a._42;
        var var15: Float = a._43;
        var var16: Float = b._11;
        var var17: Float = b._12;
        var var18: Float = b._13;
        var var19: Float = b._21;
        var var20: Float = b._22;
        var var21: Float = b._23;
        var var22: Float = b._31;
        var var23: Float = b._32;
        var var24: Float = b._33;
        var var25: Float = b._41;
        var var26: Float = b._42;
        var var27: Float = b._43;
        this._11 = var3 * var16 + var5 * var19 + var6 * var22;
        this._12 = var3 * var17 + var5 * var20 + var6 * var23;
        this._13 = var3 * var18 + var5 * var21 + var6 * var24;
        this._14 = 0.0;
        this._21 = var7 * var16 + var8 * var19 + var9 * var22;
        this._22 = var7 * var17 + var8 * var20 + var9 * var23;
        this._23 = var7 * var18 + var8 * var21 + var9 * var24;
        this._24 = 0.0;
        this._31 = var10 * var16 + var11 * var19 + var12 * var22;
        this._32 = var10 * var17 + var11 * var20 + var12 * var23;
        this._33 = var10 * var18 + var11 * var21 + var12 * var24;
        this._34 = 0.0;
        this._41 = var13 * var16 + var14 * var19 + var15 * var22 + var25;
        this._42 = var13 * var17 + var14 * var20 + var15 * var23 + var26;
        this._43 = var13 * var18 + var14 * var21 + var15 * var24 + var27;
        this._44 = 1.0;
    }

    public function multiply(a: h3d.Matrix, b: h3d.Matrix): Void {
        var a11: Float = a._11;
        var a12: Float = a._12;
        var a13: Float = a._13;
        var a14: Float = a._14;
        var a21: Float = a._21;
        var a22: Float = a._22;
        var a23: Float = a._23;
        var a24: Float = a._24;
        var a31: Float = a._31;
        var a32: Float = a._32;
        var a33: Float = a._33;
        var a34: Float = a._34;
        var a41: Float = a._41;
        var a42: Float = a._42;
        var a43: Float = a._43;
        var a44: Float = a._44;
        var b11: Float = b._11;
        var b12: Float = b._12;
        var b13: Float = b._13;
        var b14: Float = b._14;
        var b21: Float = b._21;
        var b22: Float = b._22;
        var b23: Float = b._23;
        var b24: Float = b._24;
        var b31: Float = b._31;
        var b32: Float = b._32;
        var b33: Float = b._33;
        var b34: Float = b._34;
        var b41: Float = b._41;
        var b42: Float = b._42;
        var b43: Float = b._43;
        var b44: Float = b._44;
        this._11 = a11 * b11 + a12 * b21 + a13 * b31 + a14 * b41;
        this._12 = a11 * b12 + a12 * b22 + a13 * b32 + a14 * b42;
        this._13 = a11 * b13 + a12 * b23 + a13 * b33 + a14 * b43;
        this._14 = a11 * b14 + a12 * b24 + a13 * b34 + a14 * b44;
        this._21 = a21 * b11 + a22 * b21 + a23 * b31 + a24 * b41;
        this._22 = a21 * b12 + a22 * b22 + a23 * b32 + a24 * b42;
        this._23 = a21 * b13 + a22 * b23 + a23 * b33 + a24 * b43;
        this._24 = a21 * b14 + a22 * b24 + a23 * b34 + a24 * b44;
        this._31 = a31 * b11 + a32 * b21 + a33 * b31 + a34 * b41;
        this._32 = a31 * b12 + a32 * b22 + a33 * b32 + a34 * b42;
        this._33 = a31 * b13 + a32 * b23 + a33 * b33 + a34 * b43;
        this._34 = a31 * b14 + a32 * b24 + a33 * b34 + a34 * b44;
        this._41 = a41 * b11 + a42 * b21 + a43 * b31 + a44 * b41;
        this._42 = a41 * b12 + a42 * b22 + a43 * b32 + a44 * b42;
        this._43 = a41 * b13 + a42 * b23 + a43 * b33 + a44 * b43;
        this._44 = a41 * b14 + a42 * b24 + a43 * b34 + a44 * b44;
    }

    public function inverse3x4(m: h3d.Matrix): Void {
        var m11: Float = m._11;
        var m12: Float = m._12;
        var m13: Float = m._13;
        var m21: Float = m._21;
        var m22: Float = m._22;
        var m23: Float = m._23;
        var m31: Float = m._31;
        var m32: Float = m._32;
        var m33: Float = m._33;
        var m41: Float = m._41;
        var m42: Float = m._42;
        var m43: Float = m._43;
        this._11 = m22 * m33 - m23 * m32;
        this._12 = m13 * m32 - m12 * m33;
        this._13 = m12 * m23 - m13 * m22;
        this._14 = 0.0;
        this._21 = m23 * m31 - m21 * m33;
        this._22 = m11 * m33 - m13 * m31;
        this._23 = m13 * m21 - m11 * m23;
        this._24 = 0.0;
        this._31 = m21 * m32 - m22 * m31;
        this._32 = m12 * m31 - m11 * m32;
        this._33 = m11 * m22 - m12 * m21;
        this._34 = 0.0;
        this._41 = -m21 * m32 * m43 + m21 * m33 * m42 + m31 * m22 * m43 - m31 * m23 * m42 - m41 * m22 * m33 + m41 * m23 * m32;
        this._42 = m11 * m32 * m43 - m11 * m33 * m42 - m31 * m12 * m43 + m31 * m13 * m42 + m41 * m12 * m33 - m41 * m13 * m32;
        this._43 = -m11 * m22 * m43 + m11 * m23 * m42 + m21 * m12 * m43 - m21 * m13 * m42 - m41 * m12 * m23 + m41 * m13 * m22;
        this._44 = m11 * m22 * m33 - m11 * m23 * m32 - m21 * m12 * m33 + m21 * m13 * m32 + m31 * m12 * m23 - m31 * m13 * m22;
        this._44 = 1.0;
        var det: Float = m11 * this._11 + m12 * this._21 + m13 * this._31;
        if ((det < 0.0 ? -det : det) < 1e-10) {
            this.zero();
            return;
        }
        var invDet: Float = 1.0 / det;
        this._11 *= invDet;
        this._12 *= invDet;
        this._13 *= invDet;
        this._21 *= invDet;
        this._22 *= invDet;
        this._23 *= invDet;
        this._31 *= invDet;
        this._32 *= invDet;
        this._33 *= invDet;
        this._41 *= invDet;
        this._42 *= invDet;
        this._43 *= invDet;
    }

    public function initInverse(m: h3d.Matrix): Void {
        var m11: Float = m._11;
        var m12: Float = m._12;
        var m13: Float = m._13;
        var m14: Float = m._14;
        var m21: Float = m._21;
        var m22: Float = m._22;
        var m23: Float = m._23;
        var m24: Float = m._24;
        var m31: Float = m._31;
        var m32: Float = m._32;
        var m33: Float = m._33;
        var m34: Float = m._34;
        var m41: Float = m._41;
        var m42: Float = m._42;
        var m43: Float = m._43;
        var m44: Float = m._44;
        this._11 = m22 * m33 * m44 - m22 * m34 * m43 - m32 * m23 * m44 + m32 * m24 * m43 + m42 * m23 * m34 - m42 * m24 * m33;
        this._12 = -m12 * m33 * m44 + m12 * m34 * m43 + m32 * m13 * m44 - m32 * m14 * m43 - m42 * m13 * m34 + m42 * m14 * m33;
        this._13 = m12 * m23 * m44 - m12 * m24 * m43 - m22 * m13 * m44 + m22 * m14 * m43 + m42 * m13 * m24 - m42 * m14 * m23;
        this._14 = -m12 * m23 * m34 + m12 * m24 * m33 + m22 * m13 * m34 - m22 * m14 * m33 - m32 * m13 * m24 + m32 * m14 * m23;
        this._21 = -m21 * m33 * m44 + m21 * m34 * m43 + m31 * m23 * m44 - m31 * m24 * m43 - m41 * m23 * m34 + m41 * m24 * m33;
        this._22 = m11 * m33 * m44 - m11 * m34 * m43 - m31 * m13 * m44 + m31 * m14 * m43 + m41 * m13 * m34 - m41 * m14 * m33;
        this._23 = -m11 * m23 * m44 + m11 * m24 * m43 + m21 * m13 * m44 - m21 * m14 * m43 - m41 * m13 * m24 + m41 * m14 * m23;
        this._24 = m11 * m23 * m34 - m11 * m24 * m33 - m21 * m13 * m34 + m21 * m14 * m33 + m31 * m13 * m24 - m31 * m14 * m23;
        this._31 = m21 * m32 * m44 - m21 * m34 * m42 - m31 * m22 * m44 + m31 * m24 * m42 + m41 * m22 * m34 - m41 * m24 * m32;
        this._32 = -m11 * m32 * m44 + m11 * m34 * m42 + m31 * m12 * m44 - m31 * m14 * m42 - m41 * m12 * m34 + m41 * m14 * m32;
        this._33 = m11 * m22 * m44 - m11 * m24 * m42 - m21 * m12 * m44 + m21 * m14 * m42 + m41 * m12 * m24 - m41 * m14 * m22;
        this._34 = -m11 * m22 * m34 + m11 * m24 * m32 + m21 * m12 * m34 - m21 * m14 * m32 - m31 * m12 * m24 + m31 * m14 * m22;
        this._41 = -m21 * m32 * m43 + m21 * m33 * m42 + m31 * m22 * m43 - m31 * m23 * m42 - m41 * m22 * m33 + m41 * m23 * m32;
        this._42 = m11 * m32 * m43 - m11 * m33 * m42 - m31 * m12 * m43 + m31 * m13 * m42 + m41 * m12 * m33 - m41 * m13 * m32;
        this._43 = -m11 * m22 * m43 + m11 * m23 * m42 + m21 * m12 * m43 - m21 * m13 * m42 - m41 * m12 * m23 + m41 * m13 * m22;
        this._44 = m11 * m22 * m33 - m11 * m23 * m32 - m21 * m12 * m33 + m21 * m13 * m32 + m31 * m12 * m23 - m31 * m13 * m22;
        var det: Float = m11 * this._11 + m12 * this._21 + m13 * this._31 + m14 * this._41;
        if ((det < 0.0 ? -det : det) < 1e-10) {
            this.zero();
            return;
        }
        det = 1.0 / det;
        this._11 *= det;
        this._12 *= det;
        this._13 *= det;
        this._14 *= det;
        this._21 *= det;
        this._22 *= det;
        this._23 *= det;
        this._24 *= det;
        this._31 *= det;
        this._32 *= det;
        this._33 *= det;
        this._34 *= det;
        this._41 *= det;
        this._42 *= det;
        this._43 *= det;
        this._44 *= det;
    }

    public function loadValues(a: Array<Float>): Void {
        this._11 = a[0];
        this._12 = a[1];
        this._13 = a[2];
        this._14 = a[3];
        this._21 = a[4];
        this._22 = a[5];
        this._23 = a[6];
        this._24 = a[7];
        this._31 = a[8];
        this._32 = a[9];
        this._33 = a[10];
        this._34 = a[11];
        this._41 = a[12];
        this._42 = a[13];
        this._43 = a[14];
        this._44 = a[15];
    }

    public function colorHue(hue: Float): Void {
        if (hue == 0.0) {
            return;
        }
        var cosA: Float = Math.cos(-hue);
        var sinA: Float = Math.sin(-hue);
        var ch: Float = (1.0 - cosA) / 3.0;
        var tmp: h3d.Matrix = h3d.Matrix.tmp;
        tmp._11 = cosA + ch;
        tmp._12 = ch - 0.5773502691896257 * sinA;
        tmp._13 = ch + 0.5773502691896257 * sinA;
        tmp._21 = ch + 0.5773502691896257 * sinA;
        tmp._22 = cosA + ch;
        tmp._23 = ch - 0.5773502691896257 * sinA;
        tmp._31 = ch - 0.5773502691896257 * sinA;
        tmp._32 = ch + 0.5773502691896257 * sinA;
        tmp._33 = cosA + ch;
        tmp._34 = 0.0;
        tmp._41 = 0.0;
        tmp._42 = 0.0;
        tmp._43 = 0.0;
        this.multiply3x4(this, tmp);
    }

    public function colorSaturate(sat: Float): Void {
        sat += 1.0;
        var is: Float = 1.0 - sat;
        var r: Float = is * 0.212671;
        var g: Float = is * 0.71516;
        var b: Float = is * 0.072169;
        var tmp: h3d.Matrix = h3d.Matrix.tmp;
        tmp._11 = r + sat;
        tmp._12 = r;
        tmp._13 = r;
        tmp._21 = g;
        tmp._22 = g + sat;
        tmp._23 = g;
        tmp._31 = b;
        tmp._32 = b;
        tmp._33 = b + sat;
        tmp._41 = 0.0;
        tmp._42 = 0.0;
        tmp._43 = 0.0;
        this.multiply3x4(this, tmp);
    }

    public function colorContrast(contrast: Float): Void {
        var tmp: h3d.Matrix = h3d.Matrix.tmp;
        var v: Float = contrast + 1.0;
        tmp._11 = v;
        tmp._12 = 0.0;
        tmp._13 = 0.0;
        tmp._21 = 0.0;
        tmp._22 = v;
        tmp._23 = 0.0;
        tmp._31 = 0.0;
        tmp._32 = 0.0;
        tmp._33 = v;
        tmp._41 = -contrast * 0.5;
        tmp._42 = -contrast * 0.5;
        tmp._43 = -contrast * 0.5;
        this.multiply3x4(this, tmp);
    }

    public function colorLightness(lightness: Float): Void {
        this._41 += lightness;
        this._42 += lightness;
        this._43 += lightness;
    }

    public function colorGain(color: Int, alpha: Float): Void {
        var tmp: h3d.Matrix = h3d.Matrix.tmp;
        tmp._11 = 1.0 - alpha;
        tmp._12 = 0.0;
        tmp._13 = 0.0;
        tmp._21 = 0.0;
        tmp._22 = 1.0 - alpha;
        tmp._23 = 0.0;
        tmp._31 = 0.0;
        tmp._32 = 0.0;
        tmp._33 = 1.0 - alpha;
        tmp._41 = (color >> 16 & 255) / 255.0 * alpha;
        tmp._42 = (color >> 8 & 255) / 255.0 * alpha;
        tmp._43 = (color & 255) / 255.0 * alpha;
        this.multiply3x4(this, tmp);
    }

    public function adjustColor(col: { @:optional var contrast: Null<Float>; @:optional var gain: { var alpha: Float; var color: Int; }; @:optional var hue: Null<Float>; @:optional var lightness: Null<Float>; @:optional var saturation: Null<Float>; }): Void {
        if (col.hue != null) {
            this.colorHue(cast(col.hue, Float));
        }
        if (col.saturation != null) {
            this.colorSaturate(cast(col.saturation, Float));
        }
        if (col.contrast != null) {
            this.colorContrast(cast(col.contrast, Float));
        }
        if (col.lightness != null) {
            this.colorLightness(cast(col.lightness, Float));
        }
        if (col.gain != null) {
            this.colorGain(col.gain.color, col.gain.alpha);
        }
    }
}

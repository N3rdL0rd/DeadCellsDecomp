package h3d;

class Quat {
    public var x: Float;
    public var y: Float;
    public var z: Float;
    public var w: Float;

    public function new(x: Float = 0.0, y: Float = 0.0, z: Float = 0.0, w: Float = 1.0) {
        this.x = x;
        this.y = y;
        this.z = z;
        this.w = w;
    }

    public function toMatrix(m: h3d.Matrix): h3d.Matrix {
        if (m == null) {
            m = new h3d.Matrix();
        }
        var xx: Float = this.x * this.x;
        var xy: Float = this.x * this.y;
        var xz: Float = this.x * this.z;
        var xw: Float = this.x * this.w;
        var yy: Float = this.y * this.y;
        var yz: Float = this.y * this.z;
        var yw: Float = this.y * this.w;
        var zz: Float = this.z * this.z;
        var zw: Float = this.z * this.w;
        m._11 = 1.0 - 2.0 * (yy + zz);
        m._12 = 2.0 * (xy + zw);
        m._13 = 2.0 * (xz - yw);
        m._14 = 0.0;
        m._21 = 2.0 * (xy - zw);
        m._22 = 1.0 - 2.0 * (xx + zz);
        m._23 = 2.0 * (yz + xw);
        m._24 = 0.0;
        m._31 = 2.0 * (xz + yw);
        m._32 = 2.0 * (yz - xw);
        m._33 = 1.0 - 2.0 * (xx + yy);
        m._34 = 0.0;
        m._41 = 0.0;
        m._42 = 0.0;
        m._43 = 0.0;
        m._44 = 1.0;
        return m;
    }
}

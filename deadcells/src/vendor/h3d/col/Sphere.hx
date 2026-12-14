package h3d.col;

class Sphere implements hxd.impl.Serializable.Collider {
    public var x: Float;
    public var y: Float;
    public var z: Float;
    public var r: Float;

    public function new(x: Float = 0.0, y: Float = 0.0, z: Float = 0.0, r: Float = 0.0) {
        this.x = x;
        this.y = y;
        this.z = z;
        this.r = r;
    }

    public function rayIntersection(r: h3d.col.Ray, bestMatch: Bool): Float {
        var r2: Float = this.r * this.r;
        var px: Float = r.px + r.lx;
        var py: Float = r.py + r.ly;
        var pz: Float = r.pz + r.lz;
        var a: Float = r.lx * r.lx + r.ly * r.ly + r.lz * r.lz;
        var b: Float = 2.0 * r.lx * (this.x - px) + 2.0 * r.ly * (this.y - py) + 2.0 * r.lz * (this.z - pz);
        var c: Float = this.x * this.x + this.y * this.y + this.z * this.z + (px * px + py * py + pz * pz) - 2.0 * (this.x * px + this.y * py + this.z * pz) - r2;
        var d: Float = b * b - 4.0 * a * c;
        if (d < 0.0) {
            return -1.0;
        }
        d = Math.sqrt(d);
        var t: Float = (-b + d) / (2.0 * a);
        return 1.0 - t;
    }
}

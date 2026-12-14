package h3d.col;

class Ray {
    public var px: Float;
    public var py: Float;
    public var pz: Float;
    public var lx: Float;
    public var ly: Float;
    public var lz: Float;

    public function new() {
    }

    public function normalize(): Void {
        var l: Float = this.lx * this.lx + this.ly * this.ly + this.lz * this.lz;
        if (l == 1.0) {
            return;
        }
        if (l < 1e-10) {
            l = 0.0;
        } else {
            var var16: Float = Math.sqrt(l);
            l = 1.0 / var16;
        }
        this.lx *= l;
        this.ly *= l;
        this.lz *= l;
    }
}

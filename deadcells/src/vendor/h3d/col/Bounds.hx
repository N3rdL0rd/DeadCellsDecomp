package h3d.col;

class Bounds implements hxd.impl.Serializable.Collider {
    public var xMin: Float;
    public var xMax: Float;
    public var yMin: Float;
    public var yMax: Float;
    public var zMin: Float;
    public var zMax: Float;

    public function new() {
        this.xMin = 1e+20;
        this.xMax = -1e+20;
        this.yMin = 1e+20;
        this.yMax = -1e+20;
        this.zMin = 1e+20;
        this.zMax = -1e+20;
    }

    public function rayIntersection(r: h3d.col.Ray, bestMatch: Bool): Float {
        var realMinTx: Float;
        var realMinTy: Float;
        var realMinTz: Float;
        var realMaxTx: Float;
        var realMaxTy: Float;
        var realMaxTz: Float;
        var var15: Float;
        var minmax: Float;
        var var17: Float;
        var maxmin: Float;
        var minTx: Float = (this.xMin - r.px) / r.lx;
        var minTy: Float = (this.yMin - r.py) / r.ly;
        var minTz: Float = (this.zMin - r.pz) / r.lz;
        var maxTx: Float = (this.xMax - r.px) / r.lx;
        var maxTy: Float = (this.yMax - r.py) / r.ly;
        var maxTz: Float = (this.zMax - r.pz) / r.lz;
        if (maxTx < minTx) {
            realMinTx = maxTx;
        } else {
            realMinTx = minTx;
        }
        if (maxTy < minTy) {
            realMinTy = maxTy;
        } else {
            realMinTy = minTy;
        }
        if (maxTz < minTz) {
            realMinTz = maxTz;
        } else {
            realMinTz = minTz;
        }
        if (minTx < maxTx) {
            realMaxTx = maxTx;
        } else {
            realMaxTx = minTx;
        }
        if (minTy < maxTy) {
            realMaxTy = maxTy;
        } else {
            realMaxTy = minTy;
        }
        if (minTz < maxTz) {
            realMaxTz = maxTz;
        } else {
            realMaxTz = minTz;
        }
        if (realMaxTy < realMaxTx) {
            var15 = realMaxTy;
        } else {
            var15 = realMaxTx;
        }
        if (realMaxTz < var15) {
            minmax = realMaxTz;
        } else {
            minmax = var15;
        }
        if (realMinTx < realMinTy) {
            var17 = realMinTy;
        } else {
            var17 = realMinTx;
        }
        if (var17 < realMinTz) {
            maxmin = realMinTz;
        } else {
            maxmin = var17;
        }
        return (minmax < maxmin ? -1.0 : maxmin);
    }

    public function intersection(a: h3d.col.Bounds, b: h3d.col.Bounds): Void {
        var xMin: Float;
        var yMin: Float;
        var zMin: Float;
        var xMax: Float;
        var yMax: Float;
        var zMax: Float;
        var aXMin: Float = a.xMin;
        var bXMin: Float = b.xMin;
        if (aXMin < bXMin) {
            xMin = bXMin;
        } else {
            xMin = aXMin;
        }
        var aYMin: Float = a.yMin;
        var bYMin: Float = b.yMin;
        if (aYMin < bYMin) {
            yMin = bYMin;
        } else {
            yMin = aYMin;
        }
        var aZMin: Float = a.zMin;
        var bZMin: Float = b.zMin;
        if (aZMin < bZMin) {
            zMin = bZMin;
        } else {
            zMin = aZMin;
        }
        var aXMax: Float = a.xMax;
        var bXMax: Float = b.xMax;
        if (bXMax < aXMax) {
            xMax = bXMax;
        } else {
            xMax = aXMax;
        }
        var aYMax: Float = a.yMax;
        var bYMax: Float = b.yMax;
        if (bYMax < aYMax) {
            yMax = bYMax;
        } else {
            yMax = aYMax;
        }
        var aZMax: Float = a.zMax;
        var bZMax: Float = b.zMax;
        if (bZMax < aZMax) {
            zMax = bZMax;
        } else {
            zMax = aZMax;
        }
        this.xMin = xMin;
        this.xMax = xMax;
        this.yMin = yMin;
        this.yMax = yMax;
        this.zMin = zMin;
        this.zMax = zMax;
    }

    public function scaleCenter(v: Float): Void {
        var dx: Float = (this.xMax - this.xMin) * 0.5 * v;
        var dy: Float = (this.yMax - this.yMin) * 0.5 * v;
        var dz: Float = (this.zMax - this.zMin) * 0.5 * v;
        var mx: Float = (this.xMax + this.xMin) * 0.5;
        var my: Float = (this.yMax + this.yMin) * 0.5;
        var mz: Float = (this.zMax + this.zMin) * 0.5;
        this.xMin = mx - dx;
        this.yMin = my - dy;
        this.zMin = mz - dz;
        this.xMax = mx + dx;
        this.yMax = my + dy;
        this.zMax = mz + dz;
    }
}

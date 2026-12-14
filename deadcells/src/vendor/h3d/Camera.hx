package h3d;

class Camera {
    public var zoom: Float;
    public var screenRatio: Float;
    public var fovY: Float;
    public var zNear: Float;
    public var zFar: Float;
    public var orthoBounds: h3d.col.Bounds;
    public var rightHanded: Bool;
    public var mproj: h3d.Matrix;
    public var mcam: h3d.Matrix;
    public var m: h3d.Matrix;
    public var pos: h3d.Vector;
    public var up: h3d.Vector;
    public var target: h3d.Vector;
    public var viewX: Float;
    public var viewY: Float;
    public var follow: { var pos: hxd.impl.Serializable.Object; var target: hxd.impl.Serializable.Object; };
    public var frustum: h3d.col.Frustum;
    public var minv: h3d.Matrix;
    public var miview: h3d.Matrix;
    public var needInv: Bool;

    public function new(fovY: Float = 25.0, zoom: Float = 1.0, screenRatio: Float = 1.333333, zNear: Float = 0.02, zFar: Float = 4000.0, rightHanded: Bool = false) {
        this.frustum = new h3d.col.Frustum(null);
        this.viewY = 0.0;
        this.viewX = 0.0;
        this.fovY = fovY;
        this.zoom = zoom;
        this.screenRatio = screenRatio;
        this.zNear = zNear;
        this.zFar = zFar;
        this.rightHanded = rightHanded;
        this.pos = new h3d.Vector(cast 2, cast 3, cast 4);
        this.up = new h3d.Vector(cast 0, cast 0, cast 1);
        this.target = new h3d.Vector(cast 0, cast 0, cast 0);
        this.m = new h3d.Matrix();
        this.mcam = new h3d.Matrix();
        this.mproj = new h3d.Matrix();
        this.update();
    }

    public function getInverseViewProj(): h3d.Matrix {
        if (this.minv == null) {
            this.minv = new h3d.Matrix();
        }
        if (this.needInv) {
            this.minv.initInverse(this.m);
            this.needInv = false;
        }
        return this.minv;
    }

    public function unproject(screenX: Float, screenY: Float, camZ: Float): h3d.Vector {
        var p: h3d.Vector = new h3d.Vector(screenX, screenY, camZ);
        var inverseViewProj: h3d.Matrix = this.getInverseViewProj();
        var var32: Float = p.x * inverseViewProj._11 + p.y * inverseViewProj._21 + p.z * inverseViewProj._31 + p.w * inverseViewProj._41;
        var var46: Float = p.x * inverseViewProj._12 + p.y * inverseViewProj._22 + p.z * inverseViewProj._32 + p.w * inverseViewProj._42;
        var var60: Float = p.x * inverseViewProj._13 + p.y * inverseViewProj._23 + p.z * inverseViewProj._33 + p.w * inverseViewProj._43;
        var var75: Float = 1.0 / (p.x * inverseViewProj._14 + p.y * inverseViewProj._24 + p.z * inverseViewProj._34 + p.w * inverseViewProj._44);
        p.x = var32 * var75;
        p.y = var46 * var75;
        p.z = var60 * var75;
        p.w = 1.0;
        return p;
    }

    public function update(): Void {
        var p: hxd.impl.Serializable.Object;
        var v: Null<Float>;
        if (this.follow != null) {
            var pos2: h3d.Vector = this.pos;
            pos2.x = 0.0;
            pos2.y = 0.0;
            pos2.z = 0.0;
            pos2.w = 1.0;
            var target2: h3d.Vector = this.target;
            target2.x = 0.0;
            target2.y = 0.0;
            target2.z = 0.0;
            target2.w = 1.0;
            this.follow.pos.localToGlobal(this.pos);
            this.follow.target.localToGlobal(this.target);
            if (this.follow.pos.name != null) {
                p = this.follow.pos;
                while (p != null) {
                    if (p.currentAnimation != null) {
                        v = p.currentAnimation.getPropValue(this.follow.pos.name, "FOVY");
                        if (v != null) {
                            this.fovY = cast(v, Float);
                            break;
                        }
                    }
                    p = p.parent;
                }
            }
        }
        this.makeCameraMatrix(this.mcam);
        this.makeFrustumMatrix(this.mproj);
        this.m.multiply(this.mcam, this.mproj);
        this.needInv = true;
        if (this.miview != null) {
            this.miview._44 = 0.0;
        }
        this.frustum.loadMatrix(this.m);
    }

    public function getFrustumCorners(): Array<h3d.Vector> {
        return [this.unproject(-1.0, 1.0, 0.0), this.unproject(1.0, 1.0, 0.0), this.unproject(1.0, -1.0, 0.0), this.unproject(-1.0, -1.0, 0.0), this.unproject(-1.0, 1.0, 1.0), this.unproject(1.0, 1.0, 1.0), this.unproject(1.0, -1.0, 1.0), this.unproject(-1.0, -1.0, 1.0)];
    }

    public function makeCameraMatrix(m: h3d.Matrix): Void {
        var az: h3d.Vector;
        if (this.rightHanded) {
            var pos2: h3d.Vector = this.pos;
            var target2: h3d.Vector = this.target;
            az = new h3d.Vector(pos2.x - target2.x, pos2.y - target2.y, pos2.z - target2.z, pos2.w - target2.w);
        } else {
            var target3: h3d.Vector = this.target;
            var pos5: h3d.Vector = this.pos;
            az = new h3d.Vector(target3.x - pos5.x, target3.y - pos5.y, target3.z - pos5.z, target3.w - pos5.w);
        }
        az.normalize();
        var up2: h3d.Vector = this.up;
        var ax: h3d.Vector = new h3d.Vector(up2.y * az.z - up2.z * az.y, up2.z * az.x - up2.x * az.z, up2.x * az.y - up2.y * az.x, cast 1);
        ax.normalize();
        var var62: Float = Math.sqrt(ax.x * ax.x + ax.y * ax.y + ax.z * ax.z);
        if (var62 == 0.0) {
            ax.x = az.y;
            ax.y = az.z;
            ax.z = az.x;
        }
        var var73: Float = az.y * ax.z - az.z * ax.y;
        var var79: Float = az.z * ax.x - az.x * ax.z;
        var var85: Float = az.x * ax.y - az.y * ax.x;
        m._11 = ax.x;
        m._12 = var73;
        m._13 = az.x;
        m._14 = 0.0;
        m._21 = ax.y;
        m._22 = var79;
        m._23 = az.y;
        m._24 = 0.0;
        m._31 = ax.z;
        m._32 = var85;
        m._33 = az.z;
        m._34 = 0.0;
        var pos6: h3d.Vector = this.pos;
        m._41 = -(ax.x * pos6.x + ax.y * pos6.y + ax.z * pos6.z);
        var pos3: h3d.Vector = this.pos;
        m._42 = -(var73 * pos3.x + var79 * pos3.y + var85 * pos3.z);
        var pos4: h3d.Vector = this.pos;
        m._43 = -(az.x * pos4.x + az.y * pos4.y + az.z * pos4.z);
        m._44 = 1.0;
    }

    public function makeFrustumMatrix(m: h3d.Matrix): Void {
        m.zero();
        var bounds: h3d.col.Bounds = this.orthoBounds;
        if (bounds != null) {
            var w: Float = 1.0 / (bounds.xMax - bounds.xMin);
            var h: Float = 1.0 / (bounds.yMax - bounds.yMin);
            var d: Float = 1.0 / (bounds.zMax - bounds.zMin);
            m._11 = 2.0 * w;
            m._22 = 2.0 * h;
            m._33 = d;
            m._41 = -(bounds.xMin + bounds.xMax) * w;
            m._42 = -(bounds.yMin + bounds.yMax) * h;
            m._43 = -bounds.zMin * d;
            m._44 = 1.0;
        } else {
            var halfFovX: Float = Math.atan(Math.tan(this.fovY * 0.5 * (Math.PI / 180.0)) * this.screenRatio);
            var var49: Float = this.zoom / Math.tan(halfFovX);
            m._11 = var49;
            m._22 = var49 * this.screenRatio;
            m._33 = this.zFar / (this.zFar - this.zNear);
            m._34 = 1.0;
            m._43 = -(this.zNear * this.zFar) / (this.zFar - this.zNear);
        }
        m._11 += this.viewX * m._14;
        m._21 += this.viewX * m._24;
        m._31 += this.viewX * m._34;
        m._41 += this.viewX * m._44;
        m._12 += this.viewY * m._14;
        m._22 += this.viewY * m._24;
        m._32 += this.viewY * m._34;
        m._42 += this.viewY * m._44;
        if (this.rightHanded) {
            m._33 *= -1.0;
            m._34 *= -1.0;
        }
    }
}

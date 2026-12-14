package h3d.col;

class Frustum {
    public var pleft: h3d.col.Plane;
    public var pright: h3d.col.Plane;
    public var ptop: h3d.col.Plane;
    public var pbottom: h3d.col.Plane;
    public var pnear: h3d.col.Plane;
    public var pfar: h3d.col.Plane;
    public var checkNearFar: Bool;

    public function new(mvp: h3d.Matrix) {
        this.checkNearFar = true;
        this.pleft = new h3d.col.Plane(1.0, 0.0, 0.0, 0.0);
        this.pright = new h3d.col.Plane(1.0, 0.0, 0.0, 0.0);
        this.ptop = new h3d.col.Plane(1.0, 0.0, 0.0, 0.0);
        this.pbottom = new h3d.col.Plane(1.0, 0.0, 0.0, 0.0);
        this.pnear = new h3d.col.Plane(1.0, 0.0, 0.0, 0.0);
        this.pfar = new h3d.col.Plane(1.0, 0.0, 0.0, 0.0);
        if (mvp != null) {
            this.loadMatrix(mvp);
        }
    }

    public function loadMatrix(mvp: h3d.Matrix): Void {
        var pleft2: h3d.col.Plane = this.pleft;
        var var9: Float = mvp._14 + mvp._11;
        var var11: Float = mvp._24 + mvp._21;
        var var13: Float = mvp._34 + mvp._31;
        var var15: Float = mvp._44 + mvp._41;
        pleft2.nx = var9;
        pleft2.ny = var11;
        pleft2.nz = var13;
        pleft2.d = -var15;
        var pright2: h3d.col.Plane = this.pright;
        var var20: Float = mvp._14 - mvp._11;
        var var23: Float = mvp._24 - mvp._21;
        var var26: Float = mvp._34 - mvp._31;
        var var29: Float = mvp._41 - mvp._44;
        pright2.nx = var20;
        pright2.ny = var23;
        pright2.nz = var26;
        pright2.d = var29;
        var ptop2: h3d.col.Plane = this.ptop;
        var var33: Float = mvp._14 - mvp._12;
        var var36: Float = mvp._24 - mvp._22;
        var var39: Float = mvp._34 - mvp._32;
        var var42: Float = mvp._42 - mvp._44;
        ptop2.nx = var33;
        ptop2.ny = var36;
        ptop2.nz = var39;
        ptop2.d = var42;
        var pbottom2: h3d.col.Plane = this.pbottom;
        var var46: Float = mvp._14 + mvp._12;
        var var49: Float = mvp._24 + mvp._22;
        var var52: Float = mvp._34 + mvp._32;
        var var55: Float = mvp._44 + mvp._42;
        pbottom2.nx = var46;
        pbottom2.ny = var49;
        pbottom2.nz = var52;
        pbottom2.d = -var55;
        var pnear2: h3d.col.Plane = this.pnear;
        var var59: Float = mvp._23;
        var var60: Float = mvp._33;
        var var62: Float = -mvp._43;
        pnear2.nx = mvp._13;
        pnear2.ny = var59;
        pnear2.nz = var60;
        pnear2.d = var62;
        var pfar2: h3d.col.Plane = this.pfar;
        var var66: Float = mvp._14 - mvp._13;
        var var69: Float = mvp._24 - mvp._23;
        var var72: Float = mvp._34 - mvp._33;
        var var75: Float = mvp._43 - mvp._44;
        pfar2.nx = var66;
        pfar2.ny = var69;
        pfar2.nz = var72;
        pfar2.d = var75;
        var pleft3: h3d.col.Plane = this.pleft;
        var var90: Float = 1.0 / Math.sqrt(pleft3.nx * pleft3.nx + pleft3.ny * pleft3.ny + pleft3.nz * pleft3.nz);
        pleft3.nx *= var90;
        pleft3.ny *= var90;
        pleft3.nz *= var90;
        pleft3.d *= var90;
        var pright3: h3d.col.Plane = this.pright;
        var var113: Float = 1.0 / Math.sqrt(pright3.nx * pright3.nx + pright3.ny * pright3.ny + pright3.nz * pright3.nz);
        pright3.nx *= var113;
        pright3.ny *= var113;
        pright3.nz *= var113;
        pright3.d *= var113;
        var ptop3: h3d.col.Plane = this.ptop;
        var var136: Float = 1.0 / Math.sqrt(ptop3.nx * ptop3.nx + ptop3.ny * ptop3.ny + ptop3.nz * ptop3.nz);
        ptop3.nx *= var136;
        ptop3.ny *= var136;
        ptop3.nz *= var136;
        ptop3.d *= var136;
        var pbottom3: h3d.col.Plane = this.pbottom;
        var var159: Float = 1.0 / Math.sqrt(pbottom3.nx * pbottom3.nx + pbottom3.ny * pbottom3.ny + pbottom3.nz * pbottom3.nz);
        pbottom3.nx *= var159;
        pbottom3.ny *= var159;
        pbottom3.nz *= var159;
        pbottom3.d *= var159;
        var pnear3: h3d.col.Plane = this.pnear;
        var var182: Float = 1.0 / Math.sqrt(pnear3.nx * pnear3.nx + pnear3.ny * pnear3.ny + pnear3.nz * pnear3.nz);
        pnear3.nx *= var182;
        pnear3.ny *= var182;
        pnear3.nz *= var182;
        pnear3.d *= var182;
        var pfar3: h3d.col.Plane = this.pfar;
        var var205: Float = 1.0 / Math.sqrt(pfar3.nx * pfar3.nx + pfar3.ny * pfar3.ny + pfar3.nz * pfar3.nz);
        pfar3.nx *= var205;
        pfar3.ny *= var205;
        pfar3.nz *= var205;
        pfar3.d *= var205;
    }

    public function hasSphere(s: h3d.col.Sphere): Bool {
        var pnear2: h3d.col.Plane;
        var pfar2: h3d.col.Plane;
        var sX: Float = s.x;
        var sY: Float = s.y;
        var sZ: Float = s.z;
        var pleft2: h3d.col.Plane = this.pleft;
        if (pleft2.nx * sX + pleft2.ny * sY + pleft2.nz * sZ - pleft2.d < -s.r) {
            return false;
        }
        var pright2: h3d.col.Plane = this.pright;
        if (pright2.nx * sX + pright2.ny * sY + pright2.nz * sZ - pright2.d < -s.r) {
            return false;
        }
        var ptop2: h3d.col.Plane = this.ptop;
        if (ptop2.nx * sX + ptop2.ny * sY + ptop2.nz * sZ - ptop2.d < -s.r) {
            return false;
        }
        var pbottom2: h3d.col.Plane = this.pbottom;
        if (pbottom2.nx * sX + pbottom2.ny * sY + pbottom2.nz * sZ - pbottom2.d < -s.r) {
            return false;
        }
        if (this.checkNearFar) {
            pnear2 = this.pnear;
            if (pnear2.nx * sX + pnear2.ny * sY + pnear2.nz * sZ - pnear2.d < -s.r) {
                return false;
            }
            pfar2 = this.pfar;
            if (pfar2.nx * sX + pfar2.ny * sY + pfar2.nz * sZ - pfar2.d < -s.r) {
                return false;
            }
        }
        return true;
    }
}

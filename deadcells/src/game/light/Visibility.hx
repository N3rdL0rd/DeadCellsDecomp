// This file has been completely decompiled.
package light;

import light.LightGraphics;
import light.LightGraphics.LightGraphicsContent;

class Visibility {
    public var walls: Array<Wall>;
    public var dynamicWalls: Array<Wall>;
    public var center: IPoint;
    public var range: Float;
    public var tmpPoint: IPoint;
    public var tmpPoint2: IPoint;
    public var tmpRay: h2d.col.Ray;

    public function new() {
        this.walls = ([] : Array<Wall>);
        this.dynamicWalls = ([] : Array<Wall>);
        this.center = new IPoint();
        this.tmpPoint = new IPoint();
        this.tmpPoint2 = new IPoint();
        this.tmpRay = new h2d.col.Ray(this.tmpPoint, this.tmpPoint);
    }

    public static function isSameDir(dBase: Int, d: Int): Bool {
        if (d != 0) {
            return dBase & 255 == d || dBase >> 8 & 255 == d;
        }
        return false;
    }

    public static function getEdgeDir(e: Edge): Int {
        return Visibility.getDir(e, e.wall) | Visibility.getDir(e, e.nextWall) << 8;
    }

    public static function getDir(p: h2d.col.Point, w: Wall): Int {
        if (w == null) {
            return 0;
        }
        if (w.dx == 0.0) {
            if (p.y == w.y) {
                return (w.dy > 0.0 ? 1 : 2);
            }
            if (p.y == w.y + w.dy) {
                return (w.dy > 0.0 ? 2 : 1);
            }
        } else {
            if (w.dy == 0.0) {
                if (p.x == w.x) {
                    return (w.dx > 0.0 ? 1 : 2);
                }
                if (p.x == w.x + w.dx) {
                    return (w.dx > 0.0 ? 2 : 1);
                }
            }
        }
        return 0;
    }

    public static function getAngleBetween(x1: Float, y1: Float, x2: Float, y2: Float): Float {
        var dot: Float = x1 * x2 + y1 * y2;
        var det: Float = x1 * y2 - y1 * x2;
        var angle: Float = Math.atan2(det, dot);
        if (angle < 0.0) {
            angle += Math.PI * 2.0;
        }
        return angle;
    }

    public static function compareEdge(a: Edge, b: Edge): Int {
        if (a.angle > b.angle) {
            return 1;
        }
        if (a.angle < b.angle) {
            return -1;
        }
        if (a.distSq < b.distSq) {
            return 1;
        }
        if (a.distSq > b.distSq) {
            return -1;
        }
        return 0;
    }

    public function addStaticWall(x1: Float, y1: Float, x2: Float, y2: Float, mask: Int = -1): Void {
        var w: Wall = new Wall(this.tmpPoint, this.tmpPoint);
        w.mask = mask;
        w.setValues(x1, y1, x2, y2);
        this.walls.push(w);
    }

    public function createDynamicWall(mask: Int = -1): Wall {
        var w: Wall = new Wall(this.tmpPoint, this.tmpPoint);
        w.mask = mask;
        this.walls.push(w);
        this.dynamicWalls.push(w);
        return w;
    }

    public function clear(): Void {
        this.walls = ([] : Array<Wall>);
        this.dynamicWalls = ([] : Array<Wall>);
    }

    public function releaseDynamicWall(w: Wall): Void {
        if (this.dynamicWalls.indexOf(w, null) < 0) {
            throw "this wall is not a a dynamic wall";
        }
        this.walls.remove(w);
        w.changed = true;
        w.deleted = true;
    }

    public function postUpdate(): Void {
        for (w in this.dynamicWalls) {
            if (w.deleted) {
                this.dynamicWalls.remove(w);
            } else {
                w.changed = false;
            }
        }
    }

    public function drawPolygon(g: LightGraphics, x: Float, y: Float, range: Float, absolute: Bool = false, group: Int = -1): Void {
        this.range = range;
        var center2: IPoint = this.center;
        center2.x = x;
        center2.y = y;
        this.center.index = -1;
        var closeWalls: Wall = null;
        var edges: Edge = null;
        var rangeSq: Float = range * range;
        for (w in this.walls) {
            var wMask: Int;
            wMask = w.mask;
            if (group & w.mask == 0) {
                continue;
            }
            var center5: IPoint;
            center5 = this.center;
            var wX: Float;
            wX = w.x;
            var var60: Float;
            var60 = center5.x - w.x;
            var wY: Float;
            wY = w.y;
            var var62: Float;
            var62 = center5.y - w.y;
            var wDx: Float;
            wDx = w.dx;
            var var63: Float;
            var63 = var60 * w.dx;
            var wDy: Float;
            wDy = w.dy;
            var var65: Float;
            var65 = var63 + var62 * w.dy;
            var var69: Float;
            if (var65 < 0.0) {
                var69 = var60 * var60 + var62 * var62;
            } else {
                if (w.lenSq < var65) {
                    var wDx2: Float;
                    wDx2 = w.dx;
                    var var74: Float;
                    var74 = center5.x - (w.x + w.dx);
                    var wDy2: Float;
                    wDy2 = w.dy;
                    var var78: Float;
                    var78 = center5.y - (w.y + w.dy);
                    var69 = var74 * var74 + var78 * var78;
                } else {
                    var wInvLenSq: Float;
                    wInvLenSq = w.invLenSq;
                    var var83: Float;
                    var83 = var65 * w.invLenSq;
                    var wDx3: Float;
                    wDx3 = w.dx;
                    var var87: Float;
                    var87 = w.x + var83 * w.dx;
                    var x2: Float;
                    x2 = center5.x;
                    var var89: Float;
                    var89 = var87 - center5.x;
                    var wDy3: Float;
                    wDy3 = w.dy;
                    var var92: Float;
                    var92 = w.y + var83 * w.dy;
                    var y2: Float;
                    y2 = center5.y;
                    var var94: Float;
                    var94 = var92 - center5.y;
                    var69 = var89 * var89 + var94 * var94;
                }
            }
            if (var69 >= rangeSq || !w.updateEdges(this.center, range)) {
                continue;
            }
            var wE2: Edge;
            wE2 = w.e2;
            w.e2.next = edges;
            var wE1: Edge;
            wE1 = w.e1;
            var wE22: Edge;
            wE22 = w.e2;
            wE1.next = w.e2;
            var wE12: Edge;
            wE12 = w.e1;
            edges = w.e1;
            w.next = closeWalls;
            closeWalls = w;
        }
        edges = this.sortAndRemoveDuplicateEdges(edges);
        edges = this.projectAndRemoveOccludedEdges(edges, closeWalls);
        var e: Edge = edges;
        if (edges == null) {
            if (absolute) {
                g.content.reset();
                var gContent3: LightGraphicsContent;
                gContent3 = g.content;
                var gCol: h3d.Vector;
                gCol = g.col;
                var tmp2: Array<Single>;
                tmp2 = gContent3.tmp;
                var var105: Int;
                var105 = gContent3.pos + 8;
                if (tmp2.length < var105) {
                    var var39: Single;
                    var39 = 0.0;
                    tmp2[var105 - 1] = var39;
                }
                var tmp3: Array<Single>;
                tmp3 = gContent3.tmp;
                var pos2: Int;
                pos2 = gContent3.pos;
                gContent3.pos = pos2 + 1;
                tmp3[pos2] = x;
                var tmp4: Array<Single>;
                tmp4 = gContent3.tmp;
                var pos3: Int;
                pos3 = gContent3.pos;
                gContent3.pos = pos3 + 1;
                tmp4[pos3] = y;
                var tmp5: Array<Single>;
                tmp5 = gContent3.tmp;
                var pos4: Int;
                pos4 = gContent3.pos;
                gContent3.pos = pos4 + 1;
                tmp5[pos4] = (1 : Single);
                var tmp6: Array<Single>;
                tmp6 = gContent3.tmp;
                var pos5: Int;
                pos5 = gContent3.pos;
                gContent3.pos = pos5 + 1;
                tmp6[pos5] = (1 : Single);
                var tmp7: Array<Single>;
                tmp7 = gContent3.tmp;
                var pos6: Int;
                pos6 = gContent3.pos;
                gContent3.pos = pos6 + 1;
                tmp7[pos6] = gCol.x;
                var tmp8: Array<Single>;
                tmp8 = gContent3.tmp;
                var pos7: Int;
                pos7 = gContent3.pos;
                gContent3.pos = pos7 + 1;
                tmp8[pos7] = gCol.y;
                var tmp9: Array<Single>;
                tmp9 = gContent3.tmp;
                var pos8: Int;
                pos8 = gContent3.pos;
                gContent3.pos = pos8 + 1;
                tmp9[pos8] = gCol.z;
                var tmp10: Array<Single>;
                tmp10 = gContent3.tmp;
                var pos9: Int;
                pos9 = gContent3.pos;
                gContent3.pos = pos9 + 1;
                tmp10[pos9] = gCol.w;
                var gContent4: LightGraphicsContent;
                gContent4 = g.content;
                var gCol3: h3d.Vector;
                gCol3 = g.col;
                var tmp11: Array<Single>;
                tmp11 = gContent4.tmp;
                var var188: Int;
                var188 = gContent4.pos + 8;
                if (tmp11.length < var188) {
                    var var193: Single;
                    var193 = 0.0;
                    tmp11[var188 - 1] = var193;
                }
                var tmp12: Array<Single>;
                tmp12 = gContent4.tmp;
                var pos10: Int;
                pos10 = gContent4.pos;
                gContent4.pos = pos10 + 1;
                tmp12[pos10] = x + range;
                var tmp13: Array<Single>;
                tmp13 = gContent4.tmp;
                var pos11: Int;
                pos11 = gContent4.pos;
                gContent4.pos = pos11 + 1;
                tmp13[pos11] = y;
                var tmp14: Array<Single>;
                tmp14 = gContent4.tmp;
                var pos12: Int;
                pos12 = gContent4.pos;
                gContent4.pos = pos12 + 1;
                tmp14[pos12] = (1 : Single);
                var tmp15: Array<Single>;
                tmp15 = gContent4.tmp;
                var pos13: Int;
                pos13 = gContent4.pos;
                gContent4.pos = pos13 + 1;
                tmp15[pos13] = (1 : Single);
                var tmp16: Array<Single>;
                tmp16 = gContent4.tmp;
                var pos14: Int;
                pos14 = gContent4.pos;
                gContent4.pos = pos14 + 1;
                tmp16[pos14] = gCol3.x;
                var tmp17: Array<Single>;
                tmp17 = gContent4.tmp;
                var pos15: Int;
                pos15 = gContent4.pos;
                gContent4.pos = pos15 + 1;
                tmp17[pos15] = gCol3.y;
                var tmp18: Array<Single>;
                tmp18 = gContent4.tmp;
                var pos16: Int;
                pos16 = gContent4.pos;
                gContent4.pos = pos16 + 1;
                tmp18[pos16] = gCol3.z;
                var tmp19: Array<Single>;
                tmp19 = gContent4.tmp;
                var pos17: Int;
                pos17 = gContent4.pos;
                gContent4.pos = pos17 + 1;
                tmp19[pos17] = gCol3.w;
                var var272: Int;
                var272 = (gContent4.pos >> 3) - 1;
                for (var42 in 0...32) {
                    var gContent: LightGraphicsContent;
                    gContent = g.content;
                    var index2: Array<hl.UI16>;
                    index2 = gContent.index;
                    var ipos2: Int;
                    ipos2 = gContent.ipos;
                    var var46: Int;
                    var46 = ipos2;
                    gContent.ipos = ipos2 + 1;
                    var var47: hl.UI16;
                    var47 = 0;
                    index2[ipos2] = var47;
                    var gContent5: LightGraphicsContent;
                    gContent5 = g.content;
                    var index3: Array<hl.UI16>;
                    index3 = gContent5.index;
                    var ipos3: Int;
                    ipos3 = gContent5.ipos;
                    var var284: Int;
                    var284 = ipos3;
                    gContent5.ipos = ipos3 + 1;
                    var var286: hl.UI16;
                    var286 = var272;
                    index3[ipos3] = var286;
                    var var299: Float;
                    var299 = Math.cos(6.283 * (var42 + 1) / (cast 32));
                    var var309: Float;
                    var309 = Math.sin(6.283 * (var42 + 1) / (cast 32));
                    var gContent6: LightGraphicsContent;
                    gContent6 = g.content;
                    var gCol2: h3d.Vector;
                    gCol2 = g.col;
                    var tmp20: Array<Single>;
                    tmp20 = gContent6.tmp;
                    var pos18: Int;
                    pos18 = gContent6.pos;
                    var var316: Int;
                    var316 = gContent6.pos + 8;
                    if (tmp20.length < var316) {
                        var var321: Single;
                        var321 = 0.0;
                        tmp20[var316 - 1] = var321;
                    }
                    var tmp21: Array<Single>;
                    tmp21 = gContent6.tmp;
                    var pos19: Int;
                    pos19 = gContent6.pos;
                    gContent6.pos = pos19 + 1;
                    var var333: Single;
                    var333 = x + var299 * range;
                    tmp21[pos19] = var333;
                    var tmp22: Array<Single>;
                    tmp22 = gContent6.tmp;
                    var pos20: Int;
                    pos20 = gContent6.pos;
                    gContent6.pos = pos20 + 1;
                    var var341: Single;
                    var341 = y + var309 * range;
                    tmp22[pos20] = var341;
                    var tmp23: Array<Single>;
                    tmp23 = gContent6.tmp;
                    var pos21: Int;
                    pos21 = gContent6.pos;
                    gContent6.pos = pos21 + 1;
                    tmp23[pos21] = (1 : Single);
                    var tmp24: Array<Single>;
                    tmp24 = gContent6.tmp;
                    var pos22: Int;
                    pos22 = gContent6.pos;
                    gContent6.pos = pos22 + 1;
                    tmp24[pos22] = (1 : Single);
                    var tmp25: Array<Single>;
                    tmp25 = gContent6.tmp;
                    var pos23: Int;
                    pos23 = gContent6.pos;
                    gContent6.pos = pos23 + 1;
                    var x3: Float;
                    x3 = gCol2.x;
                    var x4: Single;
                    x4 = gCol2.x;
                    tmp25[pos23] = x4;
                    var tmp26: Array<Single>;
                    tmp26 = gContent6.tmp;
                    var pos24: Int;
                    pos24 = gContent6.pos;
                    gContent6.pos = pos24 + 1;
                    var y3: Float;
                    y3 = gCol2.y;
                    var y4: Single;
                    y4 = gCol2.y;
                    tmp26[pos24] = y4;
                    var tmp27: Array<Single>;
                    tmp27 = gContent6.tmp;
                    var pos25: Int;
                    pos25 = gContent6.pos;
                    gContent6.pos = pos25 + 1;
                    var z2: Float;
                    z2 = gCol2.z;
                    var z3: Single;
                    z3 = gCol2.z;
                    tmp27[pos25] = z3;
                    var tmp28: Array<Single>;
                    tmp28 = gContent6.tmp;
                    var pos26: Int;
                    pos26 = gContent6.pos;
                    gContent6.pos = pos26 + 1;
                    var w2: Float;
                    w2 = gCol2.w;
                    var w3: Single;
                    w3 = gCol2.w;
                    tmp28[pos26] = w3;
                    var pos27: Int;
                    pos27 = gContent6.pos;
                    var272 = (gContent6.pos >> 3) - 1;
                    var gContent2: LightGraphicsContent;
                    gContent2 = g.content;
                    var index4: Array<hl.UI16>;
                    index4 = gContent2.index;
                    var ipos4: Int;
                    ipos4 = gContent2.ipos;
                    gContent2.ipos = ipos4 + 1;
                    var var405: hl.UI16;
                    var405 = var272;
                    index4[ipos4] = var405;
                }
            } else {
                g.content.reset();
                var gContent7: LightGraphicsContent;
                gContent7 = g.content;
                var gCol4: h3d.Vector;
                gCol4 = g.col;
                var tmp29: Array<Single>;
                tmp29 = gContent7.tmp;
                var var418: Int;
                var418 = gContent7.pos + 8;
                if (tmp29.length < var418) {
                    var var423: Single;
                    var423 = 0.0;
                    tmp29[var418 - 1] = var423;
                }
                var tmp30: Array<Single>;
                tmp30 = gContent7.tmp;
                var pos28: Int;
                pos28 = gContent7.pos;
                gContent7.pos = pos28 + 1;
                tmp30[pos28] = (0 : Single);
                var tmp31: Array<Single>;
                tmp31 = gContent7.tmp;
                var pos29: Int;
                pos29 = gContent7.pos;
                gContent7.pos = pos29 + 1;
                tmp31[pos29] = (0 : Single);
                var tmp32: Array<Single>;
                tmp32 = gContent7.tmp;
                var pos30: Int;
                pos30 = gContent7.pos;
                gContent7.pos = pos30 + 1;
                tmp32[pos30] = (1 : Single);
                var tmp33: Array<Single>;
                tmp33 = gContent7.tmp;
                var pos31: Int;
                pos31 = gContent7.pos;
                gContent7.pos = pos31 + 1;
                tmp33[pos31] = (1 : Single);
                var tmp34: Array<Single>;
                tmp34 = gContent7.tmp;
                var pos32: Int;
                pos32 = gContent7.pos;
                gContent7.pos = pos32 + 1;
                tmp34[pos32] = gCol4.x;
                var tmp35: Array<Single>;
                tmp35 = gContent7.tmp;
                var pos33: Int;
                pos33 = gContent7.pos;
                gContent7.pos = pos33 + 1;
                tmp35[pos33] = gCol4.y;
                var tmp36: Array<Single>;
                tmp36 = gContent7.tmp;
                var pos34: Int;
                pos34 = gContent7.pos;
                gContent7.pos = pos34 + 1;
                tmp36[pos34] = gCol4.z;
                var tmp37: Array<Single>;
                tmp37 = gContent7.tmp;
                var pos35: Int;
                pos35 = gContent7.pos;
                gContent7.pos = pos35 + 1;
                tmp37[pos35] = gCol4.w;
                var gContent8: LightGraphicsContent;
                gContent8 = g.content;
                var gCol5: h3d.Vector;
                gCol5 = g.col;
                var tmp38: Array<Single>;
                tmp38 = gContent8.tmp;
                var var505: Int;
                var505 = gContent8.pos + 8;
                if (tmp38.length < var505) {
                    var var510: Single;
                    var510 = 0.0;
                    tmp38[var505 - 1] = var510;
                }
                var tmp39: Array<Single>;
                tmp39 = gContent8.tmp;
                var pos36: Int;
                pos36 = gContent8.pos;
                gContent8.pos = pos36 + 1;
                tmp39[pos36] = range;
                var tmp40: Array<Single>;
                tmp40 = gContent8.tmp;
                var pos37: Int;
                pos37 = gContent8.pos;
                gContent8.pos = pos37 + 1;
                tmp40[pos37] = (0 : Single);
                var tmp41: Array<Single>;
                tmp41 = gContent8.tmp;
                var pos38: Int;
                pos38 = gContent8.pos;
                gContent8.pos = pos38 + 1;
                tmp41[pos38] = (1 : Single);
                var tmp42: Array<Single>;
                tmp42 = gContent8.tmp;
                var pos39: Int;
                pos39 = gContent8.pos;
                gContent8.pos = pos39 + 1;
                tmp42[pos39] = (1 : Single);
                var tmp43: Array<Single>;
                tmp43 = gContent8.tmp;
                var pos40: Int;
                pos40 = gContent8.pos;
                gContent8.pos = pos40 + 1;
                tmp43[pos40] = gCol5.x;
                var tmp44: Array<Single>;
                tmp44 = gContent8.tmp;
                var pos41: Int;
                pos41 = gContent8.pos;
                gContent8.pos = pos41 + 1;
                tmp44[pos41] = gCol5.y;
                var tmp45: Array<Single>;
                tmp45 = gContent8.tmp;
                var pos42: Int;
                pos42 = gContent8.pos;
                gContent8.pos = pos42 + 1;
                tmp45[pos42] = gCol5.z;
                var tmp46: Array<Single>;
                tmp46 = gContent8.tmp;
                var pos43: Int;
                pos43 = gContent8.pos;
                gContent8.pos = pos43 + 1;
                tmp46[pos43] = gCol5.w;
                var var590: Int;
                var590 = (gContent8.pos >> 3) - 1;
                for (var593 in 0...32) {
                    var gContent9: LightGraphicsContent;
                    gContent9 = g.content;
                    var index5: Array<hl.UI16>;
                    index5 = gContent9.index;
                    var ipos5: Int;
                    ipos5 = gContent9.ipos;
                    var var597: Int;
                    var597 = ipos5;
                    gContent9.ipos = ipos5 + 1;
                    var var600: hl.UI16;
                    var600 = 0;
                    index5[ipos5] = var600;
                    var gContent10: LightGraphicsContent;
                    gContent10 = g.content;
                    var index6: Array<hl.UI16>;
                    index6 = gContent10.index;
                    var ipos6: Int;
                    ipos6 = gContent10.ipos;
                    var var609: Int;
                    var609 = ipos6;
                    gContent10.ipos = ipos6 + 1;
                    var var611: hl.UI16;
                    var611 = var590;
                    index6[ipos6] = var611;
                    var var624: Float;
                    var624 = Math.cos(6.283 * (var593 + 1) / (cast 32));
                    var var633: Float;
                    var633 = Math.sin(6.283 * (var593 + 1) / (cast 32));
                    var gContent11: LightGraphicsContent;
                    gContent11 = g.content;
                    var gCol6: h3d.Vector;
                    gCol6 = g.col;
                    var tmp47: Array<Single>;
                    tmp47 = gContent11.tmp;
                    var pos44: Int;
                    pos44 = gContent11.pos;
                    var var640: Int;
                    var640 = gContent11.pos + 8;
                    if (tmp47.length < var640) {
                        var var645: Single;
                        var645 = 0.0;
                        tmp47[var640 - 1] = var645;
                    }
                    var tmp48: Array<Single>;
                    tmp48 = gContent11.tmp;
                    var pos45: Int;
                    pos45 = gContent11.pos;
                    gContent11.pos = pos45 + 1;
                    var var657: Single;
                    var657 = var624 * range;
                    tmp48[pos45] = var657;
                    var tmp49: Array<Single>;
                    tmp49 = gContent11.tmp;
                    var pos46: Int;
                    pos46 = gContent11.pos;
                    gContent11.pos = pos46 + 1;
                    var var665: Single;
                    var665 = var633 * range;
                    tmp49[pos46] = var665;
                    var tmp50: Array<Single>;
                    tmp50 = gContent11.tmp;
                    var pos47: Int;
                    pos47 = gContent11.pos;
                    gContent11.pos = pos47 + 1;
                    tmp50[pos47] = (1 : Single);
                    var tmp51: Array<Single>;
                    tmp51 = gContent11.tmp;
                    var pos48: Int;
                    pos48 = gContent11.pos;
                    gContent11.pos = pos48 + 1;
                    tmp51[pos48] = (1 : Single);
                    var tmp52: Array<Single>;
                    tmp52 = gContent11.tmp;
                    var pos49: Int;
                    pos49 = gContent11.pos;
                    gContent11.pos = pos49 + 1;
                    var x5: Float;
                    x5 = gCol6.x;
                    var x6: Single;
                    x6 = gCol6.x;
                    tmp52[pos49] = x6;
                    var tmp53: Array<Single>;
                    tmp53 = gContent11.tmp;
                    var pos50: Int;
                    pos50 = gContent11.pos;
                    gContent11.pos = pos50 + 1;
                    var y5: Float;
                    y5 = gCol6.y;
                    var y6: Single;
                    y6 = gCol6.y;
                    tmp53[pos50] = y6;
                    var tmp54: Array<Single>;
                    tmp54 = gContent11.tmp;
                    var pos51: Int;
                    pos51 = gContent11.pos;
                    gContent11.pos = pos51 + 1;
                    var z4: Float;
                    z4 = gCol6.z;
                    var z5: Single;
                    z5 = gCol6.z;
                    tmp54[pos51] = z5;
                    var tmp55: Array<Single>;
                    tmp55 = gContent11.tmp;
                    var pos52: Int;
                    pos52 = gContent11.pos;
                    gContent11.pos = pos52 + 1;
                    var w4: Float;
                    w4 = gCol6.w;
                    var w5: Single;
                    w5 = gCol6.w;
                    tmp55[pos52] = w5;
                    var pos53: Int;
                    pos53 = gContent11.pos;
                    var590 = (gContent11.pos >> 3) - 1;
                    var gContent12: LightGraphicsContent;
                    gContent12 = g.content;
                    var index7: Array<hl.UI16>;
                    index7 = gContent12.index;
                    var ipos7: Int;
                    ipos7 = gContent12.ipos;
                    gContent12.ipos = ipos7 + 1;
                    var var730: hl.UI16;
                    var730 = var590;
                    index7[ipos7] = var730;
                }
            }
            return;
        }
        var pe: Edge = e;
        while (pe.next != null) {
            pe = pe.next;
        }
        g.content.reset();
        while (e != null) {
            var pOnCircle: Bool = !pe.hasProj && pe.onCircle || pe.hasProj && !pe.begin && pe.proj.wall == null;
            var onCircle: Bool = !e.hasProj && e.onCircle || e.hasProj && e.begin && e.proj.wall == null;
            if (!pOnCircle || !onCircle || pe.begin || !this.drawPie(g, pe, e, absolute)) {
                if (pe.hasProj && !pe.begin && e.hasProj && e.begin) {
                    var center6: IPoint;
                    center6 = this.center;
                    if (center6.index < 0) {
                        var var755: Float;
                        if (absolute) {
                            var755 = center6.x;
                        } else {
                            var center3: IPoint;
                            center3 = this.center;
                            var755 = center6.x - this.center.x;
                        }
                        var var758: Float;
                        if (absolute) {
                            var758 = center6.y;
                        } else {
                            var center7: IPoint;
                            center7 = this.center;
                            var758 = center6.y - this.center.y;
                        }
                        var gContent13: LightGraphicsContent;
                        gContent13 = g.content;
                        var gCol7: h3d.Vector;
                        gCol7 = g.col;
                        var tmp56: Array<Single>;
                        tmp56 = gContent13.tmp;
                        var pos54: Int;
                        pos54 = gContent13.pos;
                        var var767: Int;
                        var767 = gContent13.pos + 8;
                        if (tmp56.length < var767) {
                            var var772: Single;
                            var772 = 0.0;
                            tmp56[var767 - 1] = var772;
                        }
                        var tmp57: Array<Single>;
                        tmp57 = gContent13.tmp;
                        var pos55: Int;
                        pos55 = gContent13.pos;
                        gContent13.pos = pos55 + 1;
                        var var784: Single;
                        var784 = var755;
                        tmp57[pos55] = var784;
                        var tmp58: Array<Single>;
                        tmp58 = gContent13.tmp;
                        var pos56: Int;
                        pos56 = gContent13.pos;
                        gContent13.pos = pos56 + 1;
                        var var792: Single;
                        var792 = var758;
                        tmp58[pos56] = var792;
                        var tmp59: Array<Single>;
                        tmp59 = gContent13.tmp;
                        var pos57: Int;
                        pos57 = gContent13.pos;
                        gContent13.pos = pos57 + 1;
                        tmp59[pos57] = (1 : Single);
                        var tmp60: Array<Single>;
                        tmp60 = gContent13.tmp;
                        var pos58: Int;
                        pos58 = gContent13.pos;
                        gContent13.pos = pos58 + 1;
                        tmp60[pos58] = (1 : Single);
                        var tmp61: Array<Single>;
                        tmp61 = gContent13.tmp;
                        var pos59: Int;
                        pos59 = gContent13.pos;
                        gContent13.pos = pos59 + 1;
                        var x7: Float;
                        x7 = gCol7.x;
                        var x8: Single;
                        x8 = gCol7.x;
                        tmp61[pos59] = x8;
                        var tmp62: Array<Single>;
                        tmp62 = gContent13.tmp;
                        var pos60: Int;
                        pos60 = gContent13.pos;
                        gContent13.pos = pos60 + 1;
                        var y7: Float;
                        y7 = gCol7.y;
                        var y8: Single;
                        y8 = gCol7.y;
                        tmp62[pos60] = y8;
                        var tmp63: Array<Single>;
                        tmp63 = gContent13.tmp;
                        var pos61: Int;
                        pos61 = gContent13.pos;
                        gContent13.pos = pos61 + 1;
                        var z6: Float;
                        z6 = gCol7.z;
                        var z7: Single;
                        z7 = gCol7.z;
                        tmp63[pos61] = z7;
                        var tmp64: Array<Single>;
                        tmp64 = gContent13.tmp;
                        var pos62: Int;
                        pos62 = gContent13.pos;
                        gContent13.pos = pos62 + 1;
                        var w6: Float;
                        w6 = gCol7.w;
                        var w7: Single;
                        w7 = gCol7.w;
                        tmp64[pos62] = w7;
                        var pos63: Int;
                        pos63 = gContent13.pos;
                        center6.index = (gContent13.pos >> 3) - 1;
                    }
                    var gContent14: LightGraphicsContent;
                    gContent14 = g.content;
                    var index8: Array<hl.UI16>;
                    index8 = gContent14.index;
                    var ipos8: Int;
                    ipos8 = gContent14.ipos;
                    var var855: Int;
                    var855 = ipos8;
                    gContent14.ipos = ipos8 + 1;
                    var index9: Int;
                    index9 = center6.index;
                    var index10: hl.UI16;
                    index10 = center6.index;
                    index8[ipos8] = index10;
                    if (pe.index < 0) {
                        var var866: Float;
                        if (absolute) {
                            var866 = pe.x;
                        } else {
                            var center8: IPoint;
                            center8 = this.center;
                            var866 = pe.x - this.center.x;
                        }
                        var var870: Float;
                        if (absolute) {
                            var870 = pe.y;
                        } else {
                            var center9: IPoint;
                            center9 = this.center;
                            var870 = pe.y - this.center.y;
                        }
                        var gContent15: LightGraphicsContent;
                        gContent15 = g.content;
                        var gCol8: h3d.Vector;
                        gCol8 = g.col;
                        var tmp65: Array<Single>;
                        tmp65 = gContent15.tmp;
                        var pos64: Int;
                        pos64 = gContent15.pos;
                        var var879: Int;
                        var879 = gContent15.pos + 8;
                        if (tmp65.length < var879) {
                            var var884: Single;
                            var884 = 0.0;
                            tmp65[var879 - 1] = var884;
                        }
                        var tmp66: Array<Single>;
                        tmp66 = gContent15.tmp;
                        var pos65: Int;
                        pos65 = gContent15.pos;
                        gContent15.pos = pos65 + 1;
                        var var896: Single;
                        var896 = var866;
                        tmp66[pos65] = var896;
                        var tmp67: Array<Single>;
                        tmp67 = gContent15.tmp;
                        var pos66: Int;
                        pos66 = gContent15.pos;
                        gContent15.pos = pos66 + 1;
                        var var904: Single;
                        var904 = var870;
                        tmp67[pos66] = var904;
                        var tmp68: Array<Single>;
                        tmp68 = gContent15.tmp;
                        var pos67: Int;
                        pos67 = gContent15.pos;
                        gContent15.pos = pos67 + 1;
                        tmp68[pos67] = (1 : Single);
                        var tmp69: Array<Single>;
                        tmp69 = gContent15.tmp;
                        var pos68: Int;
                        pos68 = gContent15.pos;
                        gContent15.pos = pos68 + 1;
                        tmp69[pos68] = (1 : Single);
                        var tmp70: Array<Single>;
                        tmp70 = gContent15.tmp;
                        var pos69: Int;
                        pos69 = gContent15.pos;
                        gContent15.pos = pos69 + 1;
                        var x9: Float;
                        x9 = gCol8.x;
                        var x10: Single;
                        x10 = gCol8.x;
                        tmp70[pos69] = x10;
                        var tmp71: Array<Single>;
                        tmp71 = gContent15.tmp;
                        var pos70: Int;
                        pos70 = gContent15.pos;
                        gContent15.pos = pos70 + 1;
                        var y9: Float;
                        y9 = gCol8.y;
                        var y10: Single;
                        y10 = gCol8.y;
                        tmp71[pos70] = y10;
                        var tmp72: Array<Single>;
                        tmp72 = gContent15.tmp;
                        var pos71: Int;
                        pos71 = gContent15.pos;
                        gContent15.pos = pos71 + 1;
                        var z8: Float;
                        z8 = gCol8.z;
                        var z9: Single;
                        z9 = gCol8.z;
                        tmp72[pos71] = z9;
                        var tmp73: Array<Single>;
                        tmp73 = gContent15.tmp;
                        var pos72: Int;
                        pos72 = gContent15.pos;
                        gContent15.pos = pos72 + 1;
                        var w8: Float;
                        w8 = gCol8.w;
                        var w9: Single;
                        w9 = gCol8.w;
                        tmp73[pos72] = w9;
                        var pos73: Int;
                        pos73 = gContent15.pos;
                        pe.index = (gContent15.pos >> 3) - 1;
                    }
                    var gContent16: LightGraphicsContent;
                    gContent16 = g.content;
                    var index11: Array<hl.UI16>;
                    index11 = gContent16.index;
                    var ipos9: Int;
                    ipos9 = gContent16.ipos;
                    var var967: Int;
                    var967 = ipos9;
                    gContent16.ipos = ipos9 + 1;
                    var peIndex: Int;
                    peIndex = pe.index;
                    var peIndex2: hl.UI16;
                    peIndex2 = pe.index;
                    index11[ipos9] = peIndex2;
                    if (e.index < 0) {
                        var var978: Float;
                        if (absolute) {
                            var978 = e.x;
                        } else {
                            var center10: IPoint;
                            center10 = this.center;
                            var978 = e.x - this.center.x;
                        }
                        var var982: Float;
                        if (absolute) {
                            var982 = e.y;
                        } else {
                            var center11: IPoint;
                            center11 = this.center;
                            var982 = e.y - this.center.y;
                        }
                        var gContent17: LightGraphicsContent;
                        gContent17 = g.content;
                        var gCol9: h3d.Vector;
                        gCol9 = g.col;
                        var tmp74: Array<Single>;
                        tmp74 = gContent17.tmp;
                        var pos74: Int;
                        pos74 = gContent17.pos;
                        var var991: Int;
                        var991 = gContent17.pos + 8;
                        if (tmp74.length < var991) {
                            var var996: Single;
                            var996 = 0.0;
                            tmp74[var991 - 1] = var996;
                        }
                        var tmp75: Array<Single>;
                        tmp75 = gContent17.tmp;
                        var pos75: Int;
                        pos75 = gContent17.pos;
                        gContent17.pos = pos75 + 1;
                        var var1008: Single;
                        var1008 = var978;
                        tmp75[pos75] = var1008;
                        var tmp76: Array<Single>;
                        tmp76 = gContent17.tmp;
                        var pos76: Int;
                        pos76 = gContent17.pos;
                        gContent17.pos = pos76 + 1;
                        var var1016: Single;
                        var1016 = var982;
                        tmp76[pos76] = var1016;
                        var tmp77: Array<Single>;
                        tmp77 = gContent17.tmp;
                        var pos77: Int;
                        pos77 = gContent17.pos;
                        gContent17.pos = pos77 + 1;
                        tmp77[pos77] = (1 : Single);
                        var tmp78: Array<Single>;
                        tmp78 = gContent17.tmp;
                        var pos78: Int;
                        pos78 = gContent17.pos;
                        gContent17.pos = pos78 + 1;
                        tmp78[pos78] = (1 : Single);
                        var tmp79: Array<Single>;
                        tmp79 = gContent17.tmp;
                        var pos79: Int;
                        pos79 = gContent17.pos;
                        gContent17.pos = pos79 + 1;
                        var x11: Float;
                        x11 = gCol9.x;
                        var x12: Single;
                        x12 = gCol9.x;
                        tmp79[pos79] = x12;
                        var tmp80: Array<Single>;
                        tmp80 = gContent17.tmp;
                        var pos80: Int;
                        pos80 = gContent17.pos;
                        gContent17.pos = pos80 + 1;
                        var y11: Float;
                        y11 = gCol9.y;
                        var y12: Single;
                        y12 = gCol9.y;
                        tmp80[pos80] = y12;
                        var tmp81: Array<Single>;
                        tmp81 = gContent17.tmp;
                        var pos81: Int;
                        pos81 = gContent17.pos;
                        gContent17.pos = pos81 + 1;
                        var z10: Float;
                        z10 = gCol9.z;
                        var z11: Single;
                        z11 = gCol9.z;
                        tmp81[pos81] = z11;
                        var tmp82: Array<Single>;
                        tmp82 = gContent17.tmp;
                        var pos82: Int;
                        pos82 = gContent17.pos;
                        gContent17.pos = pos82 + 1;
                        var w10: Float;
                        w10 = gCol9.w;
                        var w11: Single;
                        w11 = gCol9.w;
                        tmp82[pos82] = w11;
                        var pos83: Int;
                        pos83 = gContent17.pos;
                        e.index = (gContent17.pos >> 3) - 1;
                    }
                    var gContent18: LightGraphicsContent;
                    gContent18 = g.content;
                    var index12: Array<hl.UI16>;
                    index12 = gContent18.index;
                    var ipos10: Int;
                    ipos10 = gContent18.ipos;
                    var var1079: Int;
                    var1079 = ipos10;
                    gContent18.ipos = ipos10 + 1;
                    var eIndex: Int;
                    eIndex = e.index;
                    var eIndex2: hl.UI16;
                    eIndex2 = e.index;
                    index12[ipos10] = eIndex2;
                    var peProj: Proj;
                    peProj = pe.proj;
                    var peProj2: IPoint;
                    peProj2 = pe.proj;
                    var eProj: Proj;
                    eProj = e.proj;
                    if (pe.index < 0) {
                        var var1093: Float;
                        if (absolute) {
                            var1093 = pe.x;
                        } else {
                            var center4: IPoint;
                            center4 = this.center;
                            var1093 = pe.x - this.center.x;
                        }
                        var var1096: Float;
                        if (absolute) {
                            var1096 = pe.y;
                        } else {
                            var center12: IPoint;
                            center12 = this.center;
                            var1096 = pe.y - this.center.y;
                        }
                        var gContent19: LightGraphicsContent;
                        gContent19 = g.content;
                        var gCol10: h3d.Vector;
                        gCol10 = g.col;
                        var tmp83: Array<Single>;
                        tmp83 = gContent19.tmp;
                        var pos84: Int;
                        pos84 = gContent19.pos;
                        var var1105: Int;
                        var1105 = gContent19.pos + 8;
                        if (tmp83.length < var1105) {
                            var var1110: Single;
                            var1110 = 0.0;
                            tmp83[var1105 - 1] = var1110;
                        }
                        var tmp84: Array<Single>;
                        tmp84 = gContent19.tmp;
                        var pos85: Int;
                        pos85 = gContent19.pos;
                        gContent19.pos = pos85 + 1;
                        var var1122: Single;
                        var1122 = var1093;
                        tmp84[pos85] = var1122;
                        var tmp85: Array<Single>;
                        tmp85 = gContent19.tmp;
                        var pos86: Int;
                        pos86 = gContent19.pos;
                        gContent19.pos = pos86 + 1;
                        var var1130: Single;
                        var1130 = var1096;
                        tmp85[pos86] = var1130;
                        var tmp86: Array<Single>;
                        tmp86 = gContent19.tmp;
                        var pos87: Int;
                        pos87 = gContent19.pos;
                        gContent19.pos = pos87 + 1;
                        tmp86[pos87] = (1 : Single);
                        var tmp87: Array<Single>;
                        tmp87 = gContent19.tmp;
                        var pos88: Int;
                        pos88 = gContent19.pos;
                        gContent19.pos = pos88 + 1;
                        tmp87[pos88] = (1 : Single);
                        var tmp88: Array<Single>;
                        tmp88 = gContent19.tmp;
                        var pos89: Int;
                        pos89 = gContent19.pos;
                        gContent19.pos = pos89 + 1;
                        var x13: Float;
                        x13 = gCol10.x;
                        var x14: Single;
                        x14 = gCol10.x;
                        tmp88[pos89] = x14;
                        var tmp89: Array<Single>;
                        tmp89 = gContent19.tmp;
                        var pos90: Int;
                        pos90 = gContent19.pos;
                        gContent19.pos = pos90 + 1;
                        var y13: Float;
                        y13 = gCol10.y;
                        var y14: Single;
                        y14 = gCol10.y;
                        tmp89[pos90] = y14;
                        var tmp90: Array<Single>;
                        tmp90 = gContent19.tmp;
                        var pos91: Int;
                        pos91 = gContent19.pos;
                        gContent19.pos = pos91 + 1;
                        var z12: Float;
                        z12 = gCol10.z;
                        var z13: Single;
                        z13 = gCol10.z;
                        tmp90[pos91] = z13;
                        var tmp91: Array<Single>;
                        tmp91 = gContent19.tmp;
                        var pos92: Int;
                        pos92 = gContent19.pos;
                        gContent19.pos = pos92 + 1;
                        var w12: Float;
                        w12 = gCol10.w;
                        var w13: Single;
                        w13 = gCol10.w;
                        tmp91[pos92] = w13;
                        var pos93: Int;
                        pos93 = gContent19.pos;
                        pe.index = (gContent19.pos >> 3) - 1;
                    }
                    var gContent20: LightGraphicsContent;
                    gContent20 = g.content;
                    var index13: Array<hl.UI16>;
                    index13 = gContent20.index;
                    var ipos11: Int;
                    ipos11 = gContent20.ipos;
                    var var1193: Int;
                    var1193 = ipos11;
                    gContent20.ipos = ipos11 + 1;
                    var peIndex3: Int;
                    peIndex3 = pe.index;
                    var peIndex4: hl.UI16;
                    peIndex4 = pe.index;
                    index13[ipos11] = peIndex4;
                    if (peProj2.index < 0) {
                        var var1204: Float;
                        if (absolute) {
                            var1204 = peProj2.x;
                        } else {
                            var center13: IPoint;
                            center13 = this.center;
                            var1204 = peProj2.x - this.center.x;
                        }
                        var var1208: Float;
                        if (absolute) {
                            var1208 = peProj2.y;
                        } else {
                            var center14: IPoint;
                            center14 = this.center;
                            var1208 = peProj2.y - this.center.y;
                        }
                        var gContent21: LightGraphicsContent;
                        gContent21 = g.content;
                        var gCol11: h3d.Vector;
                        gCol11 = g.col;
                        var tmp92: Array<Single>;
                        tmp92 = gContent21.tmp;
                        var pos94: Int;
                        pos94 = gContent21.pos;
                        var var1217: Int;
                        var1217 = gContent21.pos + 8;
                        if (tmp92.length < var1217) {
                            var var1222: Single;
                            var1222 = 0.0;
                            tmp92[var1217 - 1] = var1222;
                        }
                        var tmp93: Array<Single>;
                        tmp93 = gContent21.tmp;
                        var pos95: Int;
                        pos95 = gContent21.pos;
                        gContent21.pos = pos95 + 1;
                        var var1234: Single;
                        var1234 = var1204;
                        tmp93[pos95] = var1234;
                        var tmp94: Array<Single>;
                        tmp94 = gContent21.tmp;
                        var pos96: Int;
                        pos96 = gContent21.pos;
                        gContent21.pos = pos96 + 1;
                        var var1242: Single;
                        var1242 = var1208;
                        tmp94[pos96] = var1242;
                        var tmp95: Array<Single>;
                        tmp95 = gContent21.tmp;
                        var pos97: Int;
                        pos97 = gContent21.pos;
                        gContent21.pos = pos97 + 1;
                        tmp95[pos97] = (1 : Single);
                        var tmp96: Array<Single>;
                        tmp96 = gContent21.tmp;
                        var pos98: Int;
                        pos98 = gContent21.pos;
                        gContent21.pos = pos98 + 1;
                        tmp96[pos98] = (1 : Single);
                        var tmp97: Array<Single>;
                        tmp97 = gContent21.tmp;
                        var pos99: Int;
                        pos99 = gContent21.pos;
                        gContent21.pos = pos99 + 1;
                        var x15: Float;
                        x15 = gCol11.x;
                        var x16: Single;
                        x16 = gCol11.x;
                        tmp97[pos99] = x16;
                        var tmp98: Array<Single>;
                        tmp98 = gContent21.tmp;
                        var pos100: Int;
                        pos100 = gContent21.pos;
                        gContent21.pos = pos100 + 1;
                        var y15: Float;
                        y15 = gCol11.y;
                        var y16: Single;
                        y16 = gCol11.y;
                        tmp98[pos100] = y16;
                        var tmp99: Array<Single>;
                        tmp99 = gContent21.tmp;
                        var pos101: Int;
                        pos101 = gContent21.pos;
                        gContent21.pos = pos101 + 1;
                        var z14: Float;
                        z14 = gCol11.z;
                        var z15: Single;
                        z15 = gCol11.z;
                        tmp99[pos101] = z15;
                        var tmp100: Array<Single>;
                        tmp100 = gContent21.tmp;
                        var pos102: Int;
                        pos102 = gContent21.pos;
                        gContent21.pos = pos102 + 1;
                        var w14: Float;
                        w14 = gCol11.w;
                        var w15: Single;
                        w15 = gCol11.w;
                        tmp100[pos102] = w15;
                        var pos103: Int;
                        pos103 = gContent21.pos;
                        peProj2.index = (gContent21.pos >> 3) - 1;
                    }
                    var gContent22: LightGraphicsContent;
                    gContent22 = g.content;
                    var index14: Array<hl.UI16>;
                    index14 = gContent22.index;
                    var ipos12: Int;
                    ipos12 = gContent22.ipos;
                    var var1305: Int;
                    var1305 = ipos12;
                    gContent22.ipos = ipos12 + 1;
                    var index15: Int;
                    index15 = peProj2.index;
                    var index16: hl.UI16;
                    index16 = peProj2.index;
                    index14[ipos12] = index16;
                    if (eProj.index < 0) {
                        var var1316: Float;
                        if (absolute) {
                            var1316 = eProj.x;
                        } else {
                            var center15: IPoint;
                            center15 = this.center;
                            var1316 = eProj.x - this.center.x;
                        }
                        var var1320: Float;
                        if (absolute) {
                            var1320 = eProj.y;
                        } else {
                            var center16: IPoint;
                            center16 = this.center;
                            var1320 = eProj.y - this.center.y;
                        }
                        var gContent23: LightGraphicsContent;
                        gContent23 = g.content;
                        var gCol12: h3d.Vector;
                        gCol12 = g.col;
                        var tmp101: Array<Single>;
                        tmp101 = gContent23.tmp;
                        var pos104: Int;
                        pos104 = gContent23.pos;
                        var var1329: Int;
                        var1329 = gContent23.pos + 8;
                        if (tmp101.length < var1329) {
                            var var1334: Single;
                            var1334 = 0.0;
                            tmp101[var1329 - 1] = var1334;
                        }
                        var tmp102: Array<Single>;
                        tmp102 = gContent23.tmp;
                        var pos105: Int;
                        pos105 = gContent23.pos;
                        gContent23.pos = pos105 + 1;
                        var var1346: Single;
                        var1346 = var1316;
                        tmp102[pos105] = var1346;
                        var tmp103: Array<Single>;
                        tmp103 = gContent23.tmp;
                        var pos106: Int;
                        pos106 = gContent23.pos;
                        gContent23.pos = pos106 + 1;
                        var var1354: Single;
                        var1354 = var1320;
                        tmp103[pos106] = var1354;
                        var tmp104: Array<Single>;
                        tmp104 = gContent23.tmp;
                        var pos107: Int;
                        pos107 = gContent23.pos;
                        gContent23.pos = pos107 + 1;
                        tmp104[pos107] = (1 : Single);
                        var tmp105: Array<Single>;
                        tmp105 = gContent23.tmp;
                        var pos108: Int;
                        pos108 = gContent23.pos;
                        gContent23.pos = pos108 + 1;
                        tmp105[pos108] = (1 : Single);
                        var tmp106: Array<Single>;
                        tmp106 = gContent23.tmp;
                        var pos109: Int;
                        pos109 = gContent23.pos;
                        gContent23.pos = pos109 + 1;
                        var x17: Float;
                        x17 = gCol12.x;
                        var x18: Single;
                        x18 = gCol12.x;
                        tmp106[pos109] = x18;
                        var tmp107: Array<Single>;
                        tmp107 = gContent23.tmp;
                        var pos110: Int;
                        pos110 = gContent23.pos;
                        gContent23.pos = pos110 + 1;
                        var y17: Float;
                        y17 = gCol12.y;
                        var y18: Single;
                        y18 = gCol12.y;
                        tmp107[pos110] = y18;
                        var tmp108: Array<Single>;
                        tmp108 = gContent23.tmp;
                        var pos111: Int;
                        pos111 = gContent23.pos;
                        gContent23.pos = pos111 + 1;
                        var z16: Float;
                        z16 = gCol12.z;
                        var z17: Single;
                        z17 = gCol12.z;
                        tmp108[pos111] = z17;
                        var tmp109: Array<Single>;
                        tmp109 = gContent23.tmp;
                        var pos112: Int;
                        pos112 = gContent23.pos;
                        gContent23.pos = pos112 + 1;
                        var w16: Float;
                        w16 = gCol12.w;
                        var w17: Single;
                        w17 = gCol12.w;
                        tmp109[pos112] = w17;
                        var pos113: Int;
                        pos113 = gContent23.pos;
                        eProj.index = (gContent23.pos >> 3) - 1;
                    }
                    var gContent24: LightGraphicsContent;
                    gContent24 = g.content;
                    var index17: Array<hl.UI16>;
                    index17 = gContent24.index;
                    var ipos13: Int;
                    ipos13 = gContent24.ipos;
                    var var1417: Int;
                    var1417 = ipos13;
                    gContent24.ipos = ipos13 + 1;
                    var index18: Int;
                    index18 = eProj.index;
                    var index19: hl.UI16;
                    index19 = eProj.index;
                    index17[ipos13] = index19;
                    var eProj2: Proj;
                    eProj2 = e.proj;
                    if (pe.index < 0) {
                        var var1429: Float;
                        if (absolute) {
                            var1429 = pe.x;
                        } else {
                            var center17: IPoint;
                            center17 = this.center;
                            var1429 = pe.x - this.center.x;
                        }
                        var var1433: Float;
                        if (absolute) {
                            var1433 = pe.y;
                        } else {
                            var center18: IPoint;
                            center18 = this.center;
                            var1433 = pe.y - this.center.y;
                        }
                        var gContent25: LightGraphicsContent;
                        gContent25 = g.content;
                        var gCol13: h3d.Vector;
                        gCol13 = g.col;
                        var tmp110: Array<Single>;
                        tmp110 = gContent25.tmp;
                        var pos114: Int;
                        pos114 = gContent25.pos;
                        var var1442: Int;
                        var1442 = gContent25.pos + 8;
                        if (tmp110.length < var1442) {
                            var var1447: Single;
                            var1447 = 0.0;
                            tmp110[var1442 - 1] = var1447;
                        }
                        var tmp111: Array<Single>;
                        tmp111 = gContent25.tmp;
                        var pos115: Int;
                        pos115 = gContent25.pos;
                        gContent25.pos = pos115 + 1;
                        var var1459: Single;
                        var1459 = var1429;
                        tmp111[pos115] = var1459;
                        var tmp112: Array<Single>;
                        tmp112 = gContent25.tmp;
                        var pos116: Int;
                        pos116 = gContent25.pos;
                        gContent25.pos = pos116 + 1;
                        var var1467: Single;
                        var1467 = var1433;
                        tmp112[pos116] = var1467;
                        var tmp113: Array<Single>;
                        tmp113 = gContent25.tmp;
                        var pos117: Int;
                        pos117 = gContent25.pos;
                        gContent25.pos = pos117 + 1;
                        tmp113[pos117] = (1 : Single);
                        var tmp114: Array<Single>;
                        tmp114 = gContent25.tmp;
                        var pos118: Int;
                        pos118 = gContent25.pos;
                        gContent25.pos = pos118 + 1;
                        tmp114[pos118] = (1 : Single);
                        var tmp115: Array<Single>;
                        tmp115 = gContent25.tmp;
                        var pos119: Int;
                        pos119 = gContent25.pos;
                        gContent25.pos = pos119 + 1;
                        var x19: Float;
                        x19 = gCol13.x;
                        var x20: Single;
                        x20 = gCol13.x;
                        tmp115[pos119] = x20;
                        var tmp116: Array<Single>;
                        tmp116 = gContent25.tmp;
                        var pos120: Int;
                        pos120 = gContent25.pos;
                        gContent25.pos = pos120 + 1;
                        var y19: Float;
                        y19 = gCol13.y;
                        var y20: Single;
                        y20 = gCol13.y;
                        tmp116[pos120] = y20;
                        var tmp117: Array<Single>;
                        tmp117 = gContent25.tmp;
                        var pos121: Int;
                        pos121 = gContent25.pos;
                        gContent25.pos = pos121 + 1;
                        var z18: Float;
                        z18 = gCol13.z;
                        var z19: Single;
                        z19 = gCol13.z;
                        tmp117[pos121] = z19;
                        var tmp118: Array<Single>;
                        tmp118 = gContent25.tmp;
                        var pos122: Int;
                        pos122 = gContent25.pos;
                        gContent25.pos = pos122 + 1;
                        var w18: Float;
                        w18 = gCol13.w;
                        var w19: Single;
                        w19 = gCol13.w;
                        tmp118[pos122] = w19;
                        var pos123: Int;
                        pos123 = gContent25.pos;
                        pe.index = (gContent25.pos >> 3) - 1;
                    }
                    var gContent26: LightGraphicsContent;
                    gContent26 = g.content;
                    var index20: Array<hl.UI16>;
                    index20 = gContent26.index;
                    var ipos14: Int;
                    ipos14 = gContent26.ipos;
                    var var1530: Int;
                    var1530 = ipos14;
                    gContent26.ipos = ipos14 + 1;
                    var peIndex5: Int;
                    peIndex5 = pe.index;
                    var peIndex6: hl.UI16;
                    peIndex6 = pe.index;
                    index20[ipos14] = peIndex6;
                    if (eProj2.index < 0) {
                        var var1541: Float;
                        if (absolute) {
                            var1541 = eProj2.x;
                        } else {
                            var center19: IPoint;
                            center19 = this.center;
                            var1541 = eProj2.x - this.center.x;
                        }
                        var var1545: Float;
                        if (absolute) {
                            var1545 = eProj2.y;
                        } else {
                            var center20: IPoint;
                            center20 = this.center;
                            var1545 = eProj2.y - this.center.y;
                        }
                        var gContent27: LightGraphicsContent;
                        gContent27 = g.content;
                        var gCol14: h3d.Vector;
                        gCol14 = g.col;
                        var tmp119: Array<Single>;
                        tmp119 = gContent27.tmp;
                        var pos124: Int;
                        pos124 = gContent27.pos;
                        var var1554: Int;
                        var1554 = gContent27.pos + 8;
                        if (tmp119.length < var1554) {
                            var var1559: Single;
                            var1559 = 0.0;
                            tmp119[var1554 - 1] = var1559;
                        }
                        var tmp120: Array<Single>;
                        tmp120 = gContent27.tmp;
                        var pos125: Int;
                        pos125 = gContent27.pos;
                        gContent27.pos = pos125 + 1;
                        var var1571: Single;
                        var1571 = var1541;
                        tmp120[pos125] = var1571;
                        var tmp121: Array<Single>;
                        tmp121 = gContent27.tmp;
                        var pos126: Int;
                        pos126 = gContent27.pos;
                        gContent27.pos = pos126 + 1;
                        var var1579: Single;
                        var1579 = var1545;
                        tmp121[pos126] = var1579;
                        var tmp122: Array<Single>;
                        tmp122 = gContent27.tmp;
                        var pos127: Int;
                        pos127 = gContent27.pos;
                        gContent27.pos = pos127 + 1;
                        tmp122[pos127] = (1 : Single);
                        var tmp123: Array<Single>;
                        tmp123 = gContent27.tmp;
                        var pos128: Int;
                        pos128 = gContent27.pos;
                        gContent27.pos = pos128 + 1;
                        tmp123[pos128] = (1 : Single);
                        var tmp124: Array<Single>;
                        tmp124 = gContent27.tmp;
                        var pos129: Int;
                        pos129 = gContent27.pos;
                        gContent27.pos = pos129 + 1;
                        var x21: Float;
                        x21 = gCol14.x;
                        var x22: Single;
                        x22 = gCol14.x;
                        tmp124[pos129] = x22;
                        var tmp125: Array<Single>;
                        tmp125 = gContent27.tmp;
                        var pos130: Int;
                        pos130 = gContent27.pos;
                        gContent27.pos = pos130 + 1;
                        var y21: Float;
                        y21 = gCol14.y;
                        var y22: Single;
                        y22 = gCol14.y;
                        tmp125[pos130] = y22;
                        var tmp126: Array<Single>;
                        tmp126 = gContent27.tmp;
                        var pos131: Int;
                        pos131 = gContent27.pos;
                        gContent27.pos = pos131 + 1;
                        var z20: Float;
                        z20 = gCol14.z;
                        var z21: Single;
                        z21 = gCol14.z;
                        tmp126[pos131] = z21;
                        var tmp127: Array<Single>;
                        tmp127 = gContent27.tmp;
                        var pos132: Int;
                        pos132 = gContent27.pos;
                        gContent27.pos = pos132 + 1;
                        var w20: Float;
                        w20 = gCol14.w;
                        var w21: Single;
                        w21 = gCol14.w;
                        tmp127[pos132] = w21;
                        var pos133: Int;
                        pos133 = gContent27.pos;
                        eProj2.index = (gContent27.pos >> 3) - 1;
                    }
                    var gContent28: LightGraphicsContent;
                    gContent28 = g.content;
                    var index21: Array<hl.UI16>;
                    index21 = gContent28.index;
                    var ipos15: Int;
                    ipos15 = gContent28.ipos;
                    var var1642: Int;
                    var1642 = ipos15;
                    gContent28.ipos = ipos15 + 1;
                    var index22: Int;
                    index22 = eProj2.index;
                    var index23: hl.UI16;
                    index23 = eProj2.index;
                    index21[ipos15] = index23;
                    if (e.index < 0) {
                        var var1653: Float;
                        if (absolute) {
                            var1653 = e.x;
                        } else {
                            var center21: IPoint;
                            center21 = this.center;
                            var1653 = e.x - this.center.x;
                        }
                        var var1657: Float;
                        if (absolute) {
                            var1657 = e.y;
                        } else {
                            var center22: IPoint;
                            center22 = this.center;
                            var1657 = e.y - this.center.y;
                        }
                        var gContent29: LightGraphicsContent;
                        gContent29 = g.content;
                        var gCol15: h3d.Vector;
                        gCol15 = g.col;
                        var tmp128: Array<Single>;
                        tmp128 = gContent29.tmp;
                        var pos134: Int;
                        pos134 = gContent29.pos;
                        var var1666: Int;
                        var1666 = gContent29.pos + 8;
                        if (tmp128.length < var1666) {
                            var var1671: Single;
                            var1671 = 0.0;
                            tmp128[var1666 - 1] = var1671;
                        }
                        var tmp129: Array<Single>;
                        tmp129 = gContent29.tmp;
                        var pos135: Int;
                        pos135 = gContent29.pos;
                        gContent29.pos = pos135 + 1;
                        var var1683: Single;
                        var1683 = var1653;
                        tmp129[pos135] = var1683;
                        var tmp130: Array<Single>;
                        tmp130 = gContent29.tmp;
                        var pos136: Int;
                        pos136 = gContent29.pos;
                        gContent29.pos = pos136 + 1;
                        var var1691: Single;
                        var1691 = var1657;
                        tmp130[pos136] = var1691;
                        var tmp131: Array<Single>;
                        tmp131 = gContent29.tmp;
                        var pos137: Int;
                        pos137 = gContent29.pos;
                        gContent29.pos = pos137 + 1;
                        tmp131[pos137] = (1 : Single);
                        var tmp132: Array<Single>;
                        tmp132 = gContent29.tmp;
                        var pos138: Int;
                        pos138 = gContent29.pos;
                        gContent29.pos = pos138 + 1;
                        tmp132[pos138] = (1 : Single);
                        var tmp133: Array<Single>;
                        tmp133 = gContent29.tmp;
                        var pos139: Int;
                        pos139 = gContent29.pos;
                        gContent29.pos = pos139 + 1;
                        var x23: Float;
                        x23 = gCol15.x;
                        var x24: Single;
                        x24 = gCol15.x;
                        tmp133[pos139] = x24;
                        var tmp134: Array<Single>;
                        tmp134 = gContent29.tmp;
                        var pos140: Int;
                        pos140 = gContent29.pos;
                        gContent29.pos = pos140 + 1;
                        var y23: Float;
                        y23 = gCol15.y;
                        var y24: Single;
                        y24 = gCol15.y;
                        tmp134[pos140] = y24;
                        var tmp135: Array<Single>;
                        tmp135 = gContent29.tmp;
                        var pos141: Int;
                        pos141 = gContent29.pos;
                        gContent29.pos = pos141 + 1;
                        var z22: Float;
                        z22 = gCol15.z;
                        var z23: Single;
                        z23 = gCol15.z;
                        tmp135[pos141] = z23;
                        var tmp136: Array<Single>;
                        tmp136 = gContent29.tmp;
                        var pos142: Int;
                        pos142 = gContent29.pos;
                        gContent29.pos = pos142 + 1;
                        var w22: Float;
                        w22 = gCol15.w;
                        var w23: Single;
                        w23 = gCol15.w;
                        tmp136[pos142] = w23;
                        var pos143: Int;
                        pos143 = gContent29.pos;
                        e.index = (gContent29.pos >> 3) - 1;
                    }
                    var gContent30: LightGraphicsContent;
                    gContent30 = g.content;
                    var index24: Array<hl.UI16>;
                    index24 = gContent30.index;
                    var ipos16: Int;
                    ipos16 = gContent30.ipos;
                    var var1754: Int;
                    var1754 = ipos16;
                    gContent30.ipos = ipos16 + 1;
                    var eIndex3: Int;
                    eIndex3 = e.index;
                    var eIndex4: hl.UI16;
                    eIndex4 = e.index;
                    index24[ipos16] = eIndex4;
                } else {
                    if (pe.hasProj && !pe.begin) {
                        var center23: IPoint;
                        center23 = this.center;
                        if (center23.index < 0) {
                            var var1768: Float;
                            if (absolute) {
                                var1768 = center23.x;
                            } else {
                                var center24: IPoint;
                                center24 = this.center;
                                var1768 = center23.x - this.center.x;
                            }
                            var var1772: Float;
                            if (absolute) {
                                var1772 = center23.y;
                            } else {
                                var center25: IPoint;
                                center25 = this.center;
                                var1772 = center23.y - this.center.y;
                            }
                            var gContent31: LightGraphicsContent;
                            gContent31 = g.content;
                            var gCol16: h3d.Vector;
                            gCol16 = g.col;
                            var tmp137: Array<Single>;
                            tmp137 = gContent31.tmp;
                            var pos144: Int;
                            pos144 = gContent31.pos;
                            var var1781: Int;
                            var1781 = gContent31.pos + 8;
                            if (tmp137.length < var1781) {
                                var var1786: Single;
                                var1786 = 0.0;
                                tmp137[var1781 - 1] = var1786;
                            }
                            var tmp138: Array<Single>;
                            tmp138 = gContent31.tmp;
                            var pos145: Int;
                            pos145 = gContent31.pos;
                            gContent31.pos = pos145 + 1;
                            var var1798: Single;
                            var1798 = var1768;
                            tmp138[pos145] = var1798;
                            var tmp139: Array<Single>;
                            tmp139 = gContent31.tmp;
                            var pos146: Int;
                            pos146 = gContent31.pos;
                            gContent31.pos = pos146 + 1;
                            var var1806: Single;
                            var1806 = var1772;
                            tmp139[pos146] = var1806;
                            var tmp140: Array<Single>;
                            tmp140 = gContent31.tmp;
                            var pos147: Int;
                            pos147 = gContent31.pos;
                            gContent31.pos = pos147 + 1;
                            tmp140[pos147] = (1 : Single);
                            var tmp141: Array<Single>;
                            tmp141 = gContent31.tmp;
                            var pos148: Int;
                            pos148 = gContent31.pos;
                            gContent31.pos = pos148 + 1;
                            tmp141[pos148] = (1 : Single);
                            var tmp142: Array<Single>;
                            tmp142 = gContent31.tmp;
                            var pos149: Int;
                            pos149 = gContent31.pos;
                            gContent31.pos = pos149 + 1;
                            var x25: Float;
                            x25 = gCol16.x;
                            var x26: Single;
                            x26 = gCol16.x;
                            tmp142[pos149] = x26;
                            var tmp143: Array<Single>;
                            tmp143 = gContent31.tmp;
                            var pos150: Int;
                            pos150 = gContent31.pos;
                            gContent31.pos = pos150 + 1;
                            var y25: Float;
                            y25 = gCol16.y;
                            var y26: Single;
                            y26 = gCol16.y;
                            tmp143[pos150] = y26;
                            var tmp144: Array<Single>;
                            tmp144 = gContent31.tmp;
                            var pos151: Int;
                            pos151 = gContent31.pos;
                            gContent31.pos = pos151 + 1;
                            var z24: Float;
                            z24 = gCol16.z;
                            var z25: Single;
                            z25 = gCol16.z;
                            tmp144[pos151] = z25;
                            var tmp145: Array<Single>;
                            tmp145 = gContent31.tmp;
                            var pos152: Int;
                            pos152 = gContent31.pos;
                            gContent31.pos = pos152 + 1;
                            var w24: Float;
                            w24 = gCol16.w;
                            var w25: Single;
                            w25 = gCol16.w;
                            tmp145[pos152] = w25;
                            var pos153: Int;
                            pos153 = gContent31.pos;
                            center23.index = (gContent31.pos >> 3) - 1;
                        }
                        var gContent32: LightGraphicsContent;
                        gContent32 = g.content;
                        var index25: Array<hl.UI16>;
                        index25 = gContent32.index;
                        var ipos17: Int;
                        ipos17 = gContent32.ipos;
                        var var1869: Int;
                        var1869 = ipos17;
                        gContent32.ipos = ipos17 + 1;
                        var index26: Int;
                        index26 = center23.index;
                        var index27: hl.UI16;
                        index27 = center23.index;
                        index25[ipos17] = index27;
                        if (pe.index < 0) {
                            var var1880: Float;
                            if (absolute) {
                                var1880 = pe.x;
                            } else {
                                var center26: IPoint;
                                center26 = this.center;
                                var1880 = pe.x - this.center.x;
                            }
                            var var1884: Float;
                            if (absolute) {
                                var1884 = pe.y;
                            } else {
                                var center27: IPoint;
                                center27 = this.center;
                                var1884 = pe.y - this.center.y;
                            }
                            var gContent33: LightGraphicsContent;
                            gContent33 = g.content;
                            var gCol17: h3d.Vector;
                            gCol17 = g.col;
                            var tmp146: Array<Single>;
                            tmp146 = gContent33.tmp;
                            var pos154: Int;
                            pos154 = gContent33.pos;
                            var var1893: Int;
                            var1893 = gContent33.pos + 8;
                            if (tmp146.length < var1893) {
                                var var1898: Single;
                                var1898 = 0.0;
                                tmp146[var1893 - 1] = var1898;
                            }
                            var tmp147: Array<Single>;
                            tmp147 = gContent33.tmp;
                            var pos155: Int;
                            pos155 = gContent33.pos;
                            gContent33.pos = pos155 + 1;
                            var var1910: Single;
                            var1910 = var1880;
                            tmp147[pos155] = var1910;
                            var tmp148: Array<Single>;
                            tmp148 = gContent33.tmp;
                            var pos156: Int;
                            pos156 = gContent33.pos;
                            gContent33.pos = pos156 + 1;
                            var var1918: Single;
                            var1918 = var1884;
                            tmp148[pos156] = var1918;
                            var tmp149: Array<Single>;
                            tmp149 = gContent33.tmp;
                            var pos157: Int;
                            pos157 = gContent33.pos;
                            gContent33.pos = pos157 + 1;
                            tmp149[pos157] = (1 : Single);
                            var tmp150: Array<Single>;
                            tmp150 = gContent33.tmp;
                            var pos158: Int;
                            pos158 = gContent33.pos;
                            gContent33.pos = pos158 + 1;
                            tmp150[pos158] = (1 : Single);
                            var tmp151: Array<Single>;
                            tmp151 = gContent33.tmp;
                            var pos159: Int;
                            pos159 = gContent33.pos;
                            gContent33.pos = pos159 + 1;
                            var x27: Float;
                            x27 = gCol17.x;
                            var x28: Single;
                            x28 = gCol17.x;
                            tmp151[pos159] = x28;
                            var tmp152: Array<Single>;
                            tmp152 = gContent33.tmp;
                            var pos160: Int;
                            pos160 = gContent33.pos;
                            gContent33.pos = pos160 + 1;
                            var y27: Float;
                            y27 = gCol17.y;
                            var y28: Single;
                            y28 = gCol17.y;
                            tmp152[pos160] = y28;
                            var tmp153: Array<Single>;
                            tmp153 = gContent33.tmp;
                            var pos161: Int;
                            pos161 = gContent33.pos;
                            gContent33.pos = pos161 + 1;
                            var z26: Float;
                            z26 = gCol17.z;
                            var z27: Single;
                            z27 = gCol17.z;
                            tmp153[pos161] = z27;
                            var tmp154: Array<Single>;
                            tmp154 = gContent33.tmp;
                            var pos162: Int;
                            pos162 = gContent33.pos;
                            gContent33.pos = pos162 + 1;
                            var w26: Float;
                            w26 = gCol17.w;
                            var w27: Single;
                            w27 = gCol17.w;
                            tmp154[pos162] = w27;
                            var pos163: Int;
                            pos163 = gContent33.pos;
                            pe.index = (gContent33.pos >> 3) - 1;
                        }
                        var gContent34: LightGraphicsContent;
                        gContent34 = g.content;
                        var index28: Array<hl.UI16>;
                        index28 = gContent34.index;
                        var ipos18: Int;
                        ipos18 = gContent34.ipos;
                        var var1981: Int;
                        var1981 = ipos18;
                        gContent34.ipos = ipos18 + 1;
                        var peIndex7: Int;
                        peIndex7 = pe.index;
                        var peIndex8: hl.UI16;
                        peIndex8 = pe.index;
                        index28[ipos18] = peIndex8;
                        if (e.index < 0) {
                            var var1992: Float;
                            if (absolute) {
                                var1992 = e.x;
                            } else {
                                var center28: IPoint;
                                center28 = this.center;
                                var1992 = e.x - this.center.x;
                            }
                            var var1996: Float;
                            if (absolute) {
                                var1996 = e.y;
                            } else {
                                var center29: IPoint;
                                center29 = this.center;
                                var1996 = e.y - this.center.y;
                            }
                            var gContent35: LightGraphicsContent;
                            gContent35 = g.content;
                            var gCol18: h3d.Vector;
                            gCol18 = g.col;
                            var tmp155: Array<Single>;
                            tmp155 = gContent35.tmp;
                            var pos164: Int;
                            pos164 = gContent35.pos;
                            var var2005: Int;
                            var2005 = gContent35.pos + 8;
                            if (tmp155.length < var2005) {
                                var var2010: Single;
                                var2010 = 0.0;
                                tmp155[var2005 - 1] = var2010;
                            }
                            var tmp156: Array<Single>;
                            tmp156 = gContent35.tmp;
                            var pos165: Int;
                            pos165 = gContent35.pos;
                            gContent35.pos = pos165 + 1;
                            var var2022: Single;
                            var2022 = var1992;
                            tmp156[pos165] = var2022;
                            var tmp157: Array<Single>;
                            tmp157 = gContent35.tmp;
                            var pos166: Int;
                            pos166 = gContent35.pos;
                            gContent35.pos = pos166 + 1;
                            var var2030: Single;
                            var2030 = var1996;
                            tmp157[pos166] = var2030;
                            var tmp158: Array<Single>;
                            tmp158 = gContent35.tmp;
                            var pos167: Int;
                            pos167 = gContent35.pos;
                            gContent35.pos = pos167 + 1;
                            tmp158[pos167] = (1 : Single);
                            var tmp159: Array<Single>;
                            tmp159 = gContent35.tmp;
                            var pos168: Int;
                            pos168 = gContent35.pos;
                            gContent35.pos = pos168 + 1;
                            tmp159[pos168] = (1 : Single);
                            var tmp160: Array<Single>;
                            tmp160 = gContent35.tmp;
                            var pos169: Int;
                            pos169 = gContent35.pos;
                            gContent35.pos = pos169 + 1;
                            var x29: Float;
                            x29 = gCol18.x;
                            var x30: Single;
                            x30 = gCol18.x;
                            tmp160[pos169] = x30;
                            var tmp161: Array<Single>;
                            tmp161 = gContent35.tmp;
                            var pos170: Int;
                            pos170 = gContent35.pos;
                            gContent35.pos = pos170 + 1;
                            var y29: Float;
                            y29 = gCol18.y;
                            var y30: Single;
                            y30 = gCol18.y;
                            tmp161[pos170] = y30;
                            var tmp162: Array<Single>;
                            tmp162 = gContent35.tmp;
                            var pos171: Int;
                            pos171 = gContent35.pos;
                            gContent35.pos = pos171 + 1;
                            var z28: Float;
                            z28 = gCol18.z;
                            var z29: Single;
                            z29 = gCol18.z;
                            tmp162[pos171] = z29;
                            var tmp163: Array<Single>;
                            tmp163 = gContent35.tmp;
                            var pos172: Int;
                            pos172 = gContent35.pos;
                            gContent35.pos = pos172 + 1;
                            var w28: Float;
                            w28 = gCol18.w;
                            var w29: Single;
                            w29 = gCol18.w;
                            tmp163[pos172] = w29;
                            var pos173: Int;
                            pos173 = gContent35.pos;
                            e.index = (gContent35.pos >> 3) - 1;
                        }
                        var gContent36: LightGraphicsContent;
                        gContent36 = g.content;
                        var index29: Array<hl.UI16>;
                        index29 = gContent36.index;
                        var ipos19: Int;
                        ipos19 = gContent36.ipos;
                        var var2093: Int;
                        var2093 = ipos19;
                        gContent36.ipos = ipos19 + 1;
                        var eIndex5: Int;
                        eIndex5 = e.index;
                        var eIndex6: hl.UI16;
                        eIndex6 = e.index;
                        index29[ipos19] = eIndex6;
                        var peProj3: Proj;
                        peProj3 = pe.proj;
                        if (pe.index < 0) {
                            var var2105: Float;
                            if (absolute) {
                                var2105 = pe.x;
                            } else {
                                var center30: IPoint;
                                center30 = this.center;
                                var2105 = pe.x - this.center.x;
                            }
                            var var2109: Float;
                            if (absolute) {
                                var2109 = pe.y;
                            } else {
                                var center31: IPoint;
                                center31 = this.center;
                                var2109 = pe.y - this.center.y;
                            }
                            var gContent37: LightGraphicsContent;
                            gContent37 = g.content;
                            var gCol19: h3d.Vector;
                            gCol19 = g.col;
                            var tmp164: Array<Single>;
                            tmp164 = gContent37.tmp;
                            var pos174: Int;
                            pos174 = gContent37.pos;
                            var var2118: Int;
                            var2118 = gContent37.pos + 8;
                            if (tmp164.length < var2118) {
                                var var2123: Single;
                                var2123 = 0.0;
                                tmp164[var2118 - 1] = var2123;
                            }
                            var tmp165: Array<Single>;
                            tmp165 = gContent37.tmp;
                            var pos175: Int;
                            pos175 = gContent37.pos;
                            gContent37.pos = pos175 + 1;
                            var var2135: Single;
                            var2135 = var2105;
                            tmp165[pos175] = var2135;
                            var tmp166: Array<Single>;
                            tmp166 = gContent37.tmp;
                            var pos176: Int;
                            pos176 = gContent37.pos;
                            gContent37.pos = pos176 + 1;
                            var var2143: Single;
                            var2143 = var2109;
                            tmp166[pos176] = var2143;
                            var tmp167: Array<Single>;
                            tmp167 = gContent37.tmp;
                            var pos177: Int;
                            pos177 = gContent37.pos;
                            gContent37.pos = pos177 + 1;
                            tmp167[pos177] = (1 : Single);
                            var tmp168: Array<Single>;
                            tmp168 = gContent37.tmp;
                            var pos178: Int;
                            pos178 = gContent37.pos;
                            gContent37.pos = pos178 + 1;
                            tmp168[pos178] = (1 : Single);
                            var tmp169: Array<Single>;
                            tmp169 = gContent37.tmp;
                            var pos179: Int;
                            pos179 = gContent37.pos;
                            gContent37.pos = pos179 + 1;
                            var x31: Float;
                            x31 = gCol19.x;
                            var x32: Single;
                            x32 = gCol19.x;
                            tmp169[pos179] = x32;
                            var tmp170: Array<Single>;
                            tmp170 = gContent37.tmp;
                            var pos180: Int;
                            pos180 = gContent37.pos;
                            gContent37.pos = pos180 + 1;
                            var y31: Float;
                            y31 = gCol19.y;
                            var y32: Single;
                            y32 = gCol19.y;
                            tmp170[pos180] = y32;
                            var tmp171: Array<Single>;
                            tmp171 = gContent37.tmp;
                            var pos181: Int;
                            pos181 = gContent37.pos;
                            gContent37.pos = pos181 + 1;
                            var z30: Float;
                            z30 = gCol19.z;
                            var z31: Single;
                            z31 = gCol19.z;
                            tmp171[pos181] = z31;
                            var tmp172: Array<Single>;
                            tmp172 = gContent37.tmp;
                            var pos182: Int;
                            pos182 = gContent37.pos;
                            gContent37.pos = pos182 + 1;
                            var w30: Float;
                            w30 = gCol19.w;
                            var w31: Single;
                            w31 = gCol19.w;
                            tmp172[pos182] = w31;
                            var pos183: Int;
                            pos183 = gContent37.pos;
                            pe.index = (gContent37.pos >> 3) - 1;
                        }
                        var gContent38: LightGraphicsContent;
                        gContent38 = g.content;
                        var index30: Array<hl.UI16>;
                        index30 = gContent38.index;
                        var ipos20: Int;
                        ipos20 = gContent38.ipos;
                        var var2206: Int;
                        var2206 = ipos20;
                        gContent38.ipos = ipos20 + 1;
                        var peIndex9: Int;
                        peIndex9 = pe.index;
                        var peIndex10: hl.UI16;
                        peIndex10 = pe.index;
                        index30[ipos20] = peIndex10;
                        if (peProj3.index < 0) {
                            var var2217: Float;
                            if (absolute) {
                                var2217 = peProj3.x;
                            } else {
                                var center32: IPoint;
                                center32 = this.center;
                                var2217 = peProj3.x - this.center.x;
                            }
                            var var2221: Float;
                            if (absolute) {
                                var2221 = peProj3.y;
                            } else {
                                var center33: IPoint;
                                center33 = this.center;
                                var2221 = peProj3.y - this.center.y;
                            }
                            var gContent39: LightGraphicsContent;
                            gContent39 = g.content;
                            var gCol20: h3d.Vector;
                            gCol20 = g.col;
                            var tmp173: Array<Single>;
                            tmp173 = gContent39.tmp;
                            var pos184: Int;
                            pos184 = gContent39.pos;
                            var var2230: Int;
                            var2230 = gContent39.pos + 8;
                            if (tmp173.length < var2230) {
                                var var2235: Single;
                                var2235 = 0.0;
                                tmp173[var2230 - 1] = var2235;
                            }
                            var tmp174: Array<Single>;
                            tmp174 = gContent39.tmp;
                            var pos185: Int;
                            pos185 = gContent39.pos;
                            gContent39.pos = pos185 + 1;
                            var var2247: Single;
                            var2247 = var2217;
                            tmp174[pos185] = var2247;
                            var tmp175: Array<Single>;
                            tmp175 = gContent39.tmp;
                            var pos186: Int;
                            pos186 = gContent39.pos;
                            gContent39.pos = pos186 + 1;
                            var var2255: Single;
                            var2255 = var2221;
                            tmp175[pos186] = var2255;
                            var tmp176: Array<Single>;
                            tmp176 = gContent39.tmp;
                            var pos187: Int;
                            pos187 = gContent39.pos;
                            gContent39.pos = pos187 + 1;
                            tmp176[pos187] = (1 : Single);
                            var tmp177: Array<Single>;
                            tmp177 = gContent39.tmp;
                            var pos188: Int;
                            pos188 = gContent39.pos;
                            gContent39.pos = pos188 + 1;
                            tmp177[pos188] = (1 : Single);
                            var tmp178: Array<Single>;
                            tmp178 = gContent39.tmp;
                            var pos189: Int;
                            pos189 = gContent39.pos;
                            gContent39.pos = pos189 + 1;
                            var x33: Float;
                            x33 = gCol20.x;
                            var x34: Single;
                            x34 = gCol20.x;
                            tmp178[pos189] = x34;
                            var tmp179: Array<Single>;
                            tmp179 = gContent39.tmp;
                            var pos190: Int;
                            pos190 = gContent39.pos;
                            gContent39.pos = pos190 + 1;
                            var y33: Float;
                            y33 = gCol20.y;
                            var y34: Single;
                            y34 = gCol20.y;
                            tmp179[pos190] = y34;
                            var tmp180: Array<Single>;
                            tmp180 = gContent39.tmp;
                            var pos191: Int;
                            pos191 = gContent39.pos;
                            gContent39.pos = pos191 + 1;
                            var z32: Float;
                            z32 = gCol20.z;
                            var z33: Single;
                            z33 = gCol20.z;
                            tmp180[pos191] = z33;
                            var tmp181: Array<Single>;
                            tmp181 = gContent39.tmp;
                            var pos192: Int;
                            pos192 = gContent39.pos;
                            gContent39.pos = pos192 + 1;
                            var w32: Float;
                            w32 = gCol20.w;
                            var w33: Single;
                            w33 = gCol20.w;
                            tmp181[pos192] = w33;
                            var pos193: Int;
                            pos193 = gContent39.pos;
                            peProj3.index = (gContent39.pos >> 3) - 1;
                        }
                        var gContent40: LightGraphicsContent;
                        gContent40 = g.content;
                        var index31: Array<hl.UI16>;
                        index31 = gContent40.index;
                        var ipos21: Int;
                        ipos21 = gContent40.ipos;
                        var var2318: Int;
                        var2318 = ipos21;
                        gContent40.ipos = ipos21 + 1;
                        var index32: Int;
                        index32 = peProj3.index;
                        var index33: hl.UI16;
                        index33 = peProj3.index;
                        index31[ipos21] = index33;
                        if (e.index < 0) {
                            var var2329: Float;
                            if (absolute) {
                                var2329 = e.x;
                            } else {
                                var center34: IPoint;
                                center34 = this.center;
                                var2329 = e.x - this.center.x;
                            }
                            var var2333: Float;
                            if (absolute) {
                                var2333 = e.y;
                            } else {
                                var center35: IPoint;
                                center35 = this.center;
                                var2333 = e.y - this.center.y;
                            }
                            var gContent41: LightGraphicsContent;
                            gContent41 = g.content;
                            var gCol21: h3d.Vector;
                            gCol21 = g.col;
                            var tmp182: Array<Single>;
                            tmp182 = gContent41.tmp;
                            var pos194: Int;
                            pos194 = gContent41.pos;
                            var var2342: Int;
                            var2342 = gContent41.pos + 8;
                            if (tmp182.length < var2342) {
                                var var2347: Single;
                                var2347 = 0.0;
                                tmp182[var2342 - 1] = var2347;
                            }
                            var tmp183: Array<Single>;
                            tmp183 = gContent41.tmp;
                            var pos195: Int;
                            pos195 = gContent41.pos;
                            gContent41.pos = pos195 + 1;
                            var var2359: Single;
                            var2359 = var2329;
                            tmp183[pos195] = var2359;
                            var tmp184: Array<Single>;
                            tmp184 = gContent41.tmp;
                            var pos196: Int;
                            pos196 = gContent41.pos;
                            gContent41.pos = pos196 + 1;
                            var var2367: Single;
                            var2367 = var2333;
                            tmp184[pos196] = var2367;
                            var tmp185: Array<Single>;
                            tmp185 = gContent41.tmp;
                            var pos197: Int;
                            pos197 = gContent41.pos;
                            gContent41.pos = pos197 + 1;
                            tmp185[pos197] = (1 : Single);
                            var tmp186: Array<Single>;
                            tmp186 = gContent41.tmp;
                            var pos198: Int;
                            pos198 = gContent41.pos;
                            gContent41.pos = pos198 + 1;
                            tmp186[pos198] = (1 : Single);
                            var tmp187: Array<Single>;
                            tmp187 = gContent41.tmp;
                            var pos199: Int;
                            pos199 = gContent41.pos;
                            gContent41.pos = pos199 + 1;
                            var x35: Float;
                            x35 = gCol21.x;
                            var x36: Single;
                            x36 = gCol21.x;
                            tmp187[pos199] = x36;
                            var tmp188: Array<Single>;
                            tmp188 = gContent41.tmp;
                            var pos200: Int;
                            pos200 = gContent41.pos;
                            gContent41.pos = pos200 + 1;
                            var y35: Float;
                            y35 = gCol21.y;
                            var y36: Single;
                            y36 = gCol21.y;
                            tmp188[pos200] = y36;
                            var tmp189: Array<Single>;
                            tmp189 = gContent41.tmp;
                            var pos201: Int;
                            pos201 = gContent41.pos;
                            gContent41.pos = pos201 + 1;
                            var z34: Float;
                            z34 = gCol21.z;
                            var z35: Single;
                            z35 = gCol21.z;
                            tmp189[pos201] = z35;
                            var tmp190: Array<Single>;
                            tmp190 = gContent41.tmp;
                            var pos202: Int;
                            pos202 = gContent41.pos;
                            gContent41.pos = pos202 + 1;
                            var w34: Float;
                            w34 = gCol21.w;
                            var w35: Single;
                            w35 = gCol21.w;
                            tmp190[pos202] = w35;
                            var pos203: Int;
                            pos203 = gContent41.pos;
                            e.index = (gContent41.pos >> 3) - 1;
                        }
                        var gContent42: LightGraphicsContent;
                        gContent42 = g.content;
                        var index34: Array<hl.UI16>;
                        index34 = gContent42.index;
                        var ipos22: Int;
                        ipos22 = gContent42.ipos;
                        var var2430: Int;
                        var2430 = ipos22;
                        gContent42.ipos = ipos22 + 1;
                        var eIndex7: Int;
                        eIndex7 = e.index;
                        var eIndex8: hl.UI16;
                        eIndex8 = e.index;
                        index34[ipos22] = eIndex8;
                    } else {
                        if (e.hasProj && e.begin) {
                            var center36: IPoint;
                            center36 = this.center;
                            if (center36.index < 0) {
                                var var2444: Float;
                                if (absolute) {
                                    var2444 = center36.x;
                                } else {
                                    var center37: IPoint;
                                    center37 = this.center;
                                    var2444 = center36.x - this.center.x;
                                }
                                var var2448: Float;
                                if (absolute) {
                                    var2448 = center36.y;
                                } else {
                                    var center38: IPoint;
                                    center38 = this.center;
                                    var2448 = center36.y - this.center.y;
                                }
                                var gContent43: LightGraphicsContent;
                                gContent43 = g.content;
                                var gCol22: h3d.Vector;
                                gCol22 = g.col;
                                var tmp191: Array<Single>;
                                tmp191 = gContent43.tmp;
                                var pos204: Int;
                                pos204 = gContent43.pos;
                                var var2457: Int;
                                var2457 = gContent43.pos + 8;
                                if (tmp191.length < var2457) {
                                    var var2462: Single;
                                    var2462 = 0.0;
                                    tmp191[var2457 - 1] = var2462;
                                }
                                var tmp192: Array<Single>;
                                tmp192 = gContent43.tmp;
                                var pos205: Int;
                                pos205 = gContent43.pos;
                                gContent43.pos = pos205 + 1;
                                var var2474: Single;
                                var2474 = var2444;
                                tmp192[pos205] = var2474;
                                var tmp193: Array<Single>;
                                tmp193 = gContent43.tmp;
                                var pos206: Int;
                                pos206 = gContent43.pos;
                                gContent43.pos = pos206 + 1;
                                var var2482: Single;
                                var2482 = var2448;
                                tmp193[pos206] = var2482;
                                var tmp194: Array<Single>;
                                tmp194 = gContent43.tmp;
                                var pos207: Int;
                                pos207 = gContent43.pos;
                                gContent43.pos = pos207 + 1;
                                tmp194[pos207] = (1 : Single);
                                var tmp195: Array<Single>;
                                tmp195 = gContent43.tmp;
                                var pos208: Int;
                                pos208 = gContent43.pos;
                                gContent43.pos = pos208 + 1;
                                tmp195[pos208] = (1 : Single);
                                var tmp196: Array<Single>;
                                tmp196 = gContent43.tmp;
                                var pos209: Int;
                                pos209 = gContent43.pos;
                                gContent43.pos = pos209 + 1;
                                var x37: Float;
                                x37 = gCol22.x;
                                var x38: Single;
                                x38 = gCol22.x;
                                tmp196[pos209] = x38;
                                var tmp197: Array<Single>;
                                tmp197 = gContent43.tmp;
                                var pos210: Int;
                                pos210 = gContent43.pos;
                                gContent43.pos = pos210 + 1;
                                var y37: Float;
                                y37 = gCol22.y;
                                var y38: Single;
                                y38 = gCol22.y;
                                tmp197[pos210] = y38;
                                var tmp198: Array<Single>;
                                tmp198 = gContent43.tmp;
                                var pos211: Int;
                                pos211 = gContent43.pos;
                                gContent43.pos = pos211 + 1;
                                var z36: Float;
                                z36 = gCol22.z;
                                var z37: Single;
                                z37 = gCol22.z;
                                tmp198[pos211] = z37;
                                var tmp199: Array<Single>;
                                tmp199 = gContent43.tmp;
                                var pos212: Int;
                                pos212 = gContent43.pos;
                                gContent43.pos = pos212 + 1;
                                var w36: Float;
                                w36 = gCol22.w;
                                var w37: Single;
                                w37 = gCol22.w;
                                tmp199[pos212] = w37;
                                var pos213: Int;
                                pos213 = gContent43.pos;
                                center36.index = (gContent43.pos >> 3) - 1;
                            }
                            var gContent44: LightGraphicsContent;
                            gContent44 = g.content;
                            var index35: Array<hl.UI16>;
                            index35 = gContent44.index;
                            var ipos23: Int;
                            ipos23 = gContent44.ipos;
                            var var2545: Int;
                            var2545 = ipos23;
                            gContent44.ipos = ipos23 + 1;
                            var index36: Int;
                            index36 = center36.index;
                            var index37: hl.UI16;
                            index37 = center36.index;
                            index35[ipos23] = index37;
                            if (pe.index < 0) {
                                var var2556: Float;
                                if (absolute) {
                                    var2556 = pe.x;
                                } else {
                                    var center39: IPoint;
                                    center39 = this.center;
                                    var2556 = pe.x - this.center.x;
                                }
                                var var2560: Float;
                                if (absolute) {
                                    var2560 = pe.y;
                                } else {
                                    var center40: IPoint;
                                    center40 = this.center;
                                    var2560 = pe.y - this.center.y;
                                }
                                var gContent45: LightGraphicsContent;
                                gContent45 = g.content;
                                var gCol23: h3d.Vector;
                                gCol23 = g.col;
                                var tmp200: Array<Single>;
                                tmp200 = gContent45.tmp;
                                var pos214: Int;
                                pos214 = gContent45.pos;
                                var var2569: Int;
                                var2569 = gContent45.pos + 8;
                                if (tmp200.length < var2569) {
                                    var var2574: Single;
                                    var2574 = 0.0;
                                    tmp200[var2569 - 1] = var2574;
                                }
                                var tmp201: Array<Single>;
                                tmp201 = gContent45.tmp;
                                var pos215: Int;
                                pos215 = gContent45.pos;
                                gContent45.pos = pos215 + 1;
                                var var2586: Single;
                                var2586 = var2556;
                                tmp201[pos215] = var2586;
                                var tmp202: Array<Single>;
                                tmp202 = gContent45.tmp;
                                var pos216: Int;
                                pos216 = gContent45.pos;
                                gContent45.pos = pos216 + 1;
                                var var2594: Single;
                                var2594 = var2560;
                                tmp202[pos216] = var2594;
                                var tmp203: Array<Single>;
                                tmp203 = gContent45.tmp;
                                var pos217: Int;
                                pos217 = gContent45.pos;
                                gContent45.pos = pos217 + 1;
                                tmp203[pos217] = (1 : Single);
                                var tmp204: Array<Single>;
                                tmp204 = gContent45.tmp;
                                var pos218: Int;
                                pos218 = gContent45.pos;
                                gContent45.pos = pos218 + 1;
                                tmp204[pos218] = (1 : Single);
                                var tmp205: Array<Single>;
                                tmp205 = gContent45.tmp;
                                var pos219: Int;
                                pos219 = gContent45.pos;
                                gContent45.pos = pos219 + 1;
                                var x39: Float;
                                x39 = gCol23.x;
                                var x40: Single;
                                x40 = gCol23.x;
                                tmp205[pos219] = x40;
                                var tmp206: Array<Single>;
                                tmp206 = gContent45.tmp;
                                var pos220: Int;
                                pos220 = gContent45.pos;
                                gContent45.pos = pos220 + 1;
                                var y39: Float;
                                y39 = gCol23.y;
                                var y40: Single;
                                y40 = gCol23.y;
                                tmp206[pos220] = y40;
                                var tmp207: Array<Single>;
                                tmp207 = gContent45.tmp;
                                var pos221: Int;
                                pos221 = gContent45.pos;
                                gContent45.pos = pos221 + 1;
                                var z38: Float;
                                z38 = gCol23.z;
                                var z39: Single;
                                z39 = gCol23.z;
                                tmp207[pos221] = z39;
                                var tmp208: Array<Single>;
                                tmp208 = gContent45.tmp;
                                var pos222: Int;
                                pos222 = gContent45.pos;
                                gContent45.pos = pos222 + 1;
                                var w38: Float;
                                w38 = gCol23.w;
                                var w39: Single;
                                w39 = gCol23.w;
                                tmp208[pos222] = w39;
                                var pos223: Int;
                                pos223 = gContent45.pos;
                                pe.index = (gContent45.pos >> 3) - 1;
                            }
                            var gContent46: LightGraphicsContent;
                            gContent46 = g.content;
                            var index38: Array<hl.UI16>;
                            index38 = gContent46.index;
                            var ipos24: Int;
                            ipos24 = gContent46.ipos;
                            var var2657: Int;
                            var2657 = ipos24;
                            gContent46.ipos = ipos24 + 1;
                            var peIndex11: Int;
                            peIndex11 = pe.index;
                            var peIndex12: hl.UI16;
                            peIndex12 = pe.index;
                            index38[ipos24] = peIndex12;
                            if (e.index < 0) {
                                var var2668: Float;
                                if (absolute) {
                                    var2668 = e.x;
                                } else {
                                    var center41: IPoint;
                                    center41 = this.center;
                                    var2668 = e.x - this.center.x;
                                }
                                var var2672: Float;
                                if (absolute) {
                                    var2672 = e.y;
                                } else {
                                    var center42: IPoint;
                                    center42 = this.center;
                                    var2672 = e.y - this.center.y;
                                }
                                var gContent47: LightGraphicsContent;
                                gContent47 = g.content;
                                var gCol24: h3d.Vector;
                                gCol24 = g.col;
                                var tmp209: Array<Single>;
                                tmp209 = gContent47.tmp;
                                var pos224: Int;
                                pos224 = gContent47.pos;
                                var var2681: Int;
                                var2681 = gContent47.pos + 8;
                                if (tmp209.length < var2681) {
                                    var var2686: Single;
                                    var2686 = 0.0;
                                    tmp209[var2681 - 1] = var2686;
                                }
                                var tmp210: Array<Single>;
                                tmp210 = gContent47.tmp;
                                var pos225: Int;
                                pos225 = gContent47.pos;
                                gContent47.pos = pos225 + 1;
                                var var2698: Single;
                                var2698 = var2668;
                                tmp210[pos225] = var2698;
                                var tmp211: Array<Single>;
                                tmp211 = gContent47.tmp;
                                var pos226: Int;
                                pos226 = gContent47.pos;
                                gContent47.pos = pos226 + 1;
                                var var2706: Single;
                                var2706 = var2672;
                                tmp211[pos226] = var2706;
                                var tmp212: Array<Single>;
                                tmp212 = gContent47.tmp;
                                var pos227: Int;
                                pos227 = gContent47.pos;
                                gContent47.pos = pos227 + 1;
                                tmp212[pos227] = (1 : Single);
                                var tmp213: Array<Single>;
                                tmp213 = gContent47.tmp;
                                var pos228: Int;
                                pos228 = gContent47.pos;
                                gContent47.pos = pos228 + 1;
                                tmp213[pos228] = (1 : Single);
                                var tmp214: Array<Single>;
                                tmp214 = gContent47.tmp;
                                var pos229: Int;
                                pos229 = gContent47.pos;
                                gContent47.pos = pos229 + 1;
                                var x41: Float;
                                x41 = gCol24.x;
                                var x42: Single;
                                x42 = gCol24.x;
                                tmp214[pos229] = x42;
                                var tmp215: Array<Single>;
                                tmp215 = gContent47.tmp;
                                var pos230: Int;
                                pos230 = gContent47.pos;
                                gContent47.pos = pos230 + 1;
                                var y41: Float;
                                y41 = gCol24.y;
                                var y42: Single;
                                y42 = gCol24.y;
                                tmp215[pos230] = y42;
                                var tmp216: Array<Single>;
                                tmp216 = gContent47.tmp;
                                var pos231: Int;
                                pos231 = gContent47.pos;
                                gContent47.pos = pos231 + 1;
                                var z40: Float;
                                z40 = gCol24.z;
                                var z41: Single;
                                z41 = gCol24.z;
                                tmp216[pos231] = z41;
                                var tmp217: Array<Single>;
                                tmp217 = gContent47.tmp;
                                var pos232: Int;
                                pos232 = gContent47.pos;
                                gContent47.pos = pos232 + 1;
                                var w40: Float;
                                w40 = gCol24.w;
                                var w41: Single;
                                w41 = gCol24.w;
                                tmp217[pos232] = w41;
                                var pos233: Int;
                                pos233 = gContent47.pos;
                                e.index = (gContent47.pos >> 3) - 1;
                            }
                            var gContent48: LightGraphicsContent;
                            gContent48 = g.content;
                            var index39: Array<hl.UI16>;
                            index39 = gContent48.index;
                            var ipos25: Int;
                            ipos25 = gContent48.ipos;
                            var var2769: Int;
                            var2769 = ipos25;
                            gContent48.ipos = ipos25 + 1;
                            var eIndex9: Int;
                            eIndex9 = e.index;
                            var eIndex10: hl.UI16;
                            eIndex10 = e.index;
                            index39[ipos25] = eIndex10;
                            var eProj3: Proj;
                            eProj3 = e.proj;
                            if (pe.index < 0) {
                                var var2781: Float;
                                if (absolute) {
                                    var2781 = pe.x;
                                } else {
                                    var center43: IPoint;
                                    center43 = this.center;
                                    var2781 = pe.x - this.center.x;
                                }
                                var var2785: Float;
                                if (absolute) {
                                    var2785 = pe.y;
                                } else {
                                    var center44: IPoint;
                                    center44 = this.center;
                                    var2785 = pe.y - this.center.y;
                                }
                                var gContent49: LightGraphicsContent;
                                gContent49 = g.content;
                                var gCol25: h3d.Vector;
                                gCol25 = g.col;
                                var tmp218: Array<Single>;
                                tmp218 = gContent49.tmp;
                                var pos234: Int;
                                pos234 = gContent49.pos;
                                var var2794: Int;
                                var2794 = gContent49.pos + 8;
                                if (tmp218.length < var2794) {
                                    var var2799: Single;
                                    var2799 = 0.0;
                                    tmp218[var2794 - 1] = var2799;
                                }
                                var tmp219: Array<Single>;
                                tmp219 = gContent49.tmp;
                                var pos235: Int;
                                pos235 = gContent49.pos;
                                gContent49.pos = pos235 + 1;
                                var var2811: Single;
                                var2811 = var2781;
                                tmp219[pos235] = var2811;
                                var tmp220: Array<Single>;
                                tmp220 = gContent49.tmp;
                                var pos236: Int;
                                pos236 = gContent49.pos;
                                gContent49.pos = pos236 + 1;
                                var var2819: Single;
                                var2819 = var2785;
                                tmp220[pos236] = var2819;
                                var tmp221: Array<Single>;
                                tmp221 = gContent49.tmp;
                                var pos237: Int;
                                pos237 = gContent49.pos;
                                gContent49.pos = pos237 + 1;
                                tmp221[pos237] = (1 : Single);
                                var tmp222: Array<Single>;
                                tmp222 = gContent49.tmp;
                                var pos238: Int;
                                pos238 = gContent49.pos;
                                gContent49.pos = pos238 + 1;
                                tmp222[pos238] = (1 : Single);
                                var tmp223: Array<Single>;
                                tmp223 = gContent49.tmp;
                                var pos239: Int;
                                pos239 = gContent49.pos;
                                gContent49.pos = pos239 + 1;
                                var x43: Float;
                                x43 = gCol25.x;
                                var x44: Single;
                                x44 = gCol25.x;
                                tmp223[pos239] = x44;
                                var tmp224: Array<Single>;
                                tmp224 = gContent49.tmp;
                                var pos240: Int;
                                pos240 = gContent49.pos;
                                gContent49.pos = pos240 + 1;
                                var y43: Float;
                                y43 = gCol25.y;
                                var y44: Single;
                                y44 = gCol25.y;
                                tmp224[pos240] = y44;
                                var tmp225: Array<Single>;
                                tmp225 = gContent49.tmp;
                                var pos241: Int;
                                pos241 = gContent49.pos;
                                gContent49.pos = pos241 + 1;
                                var z42: Float;
                                z42 = gCol25.z;
                                var z43: Single;
                                z43 = gCol25.z;
                                tmp225[pos241] = z43;
                                var tmp226: Array<Single>;
                                tmp226 = gContent49.tmp;
                                var pos242: Int;
                                pos242 = gContent49.pos;
                                gContent49.pos = pos242 + 1;
                                var w42: Float;
                                w42 = gCol25.w;
                                var w43: Single;
                                w43 = gCol25.w;
                                tmp226[pos242] = w43;
                                var pos243: Int;
                                pos243 = gContent49.pos;
                                pe.index = (gContent49.pos >> 3) - 1;
                            }
                            var gContent50: LightGraphicsContent;
                            gContent50 = g.content;
                            var index40: Array<hl.UI16>;
                            index40 = gContent50.index;
                            var ipos26: Int;
                            ipos26 = gContent50.ipos;
                            var var2882: Int;
                            var2882 = ipos26;
                            gContent50.ipos = ipos26 + 1;
                            var peIndex13: Int;
                            peIndex13 = pe.index;
                            var peIndex14: hl.UI16;
                            peIndex14 = pe.index;
                            index40[ipos26] = peIndex14;
                            if (eProj3.index < 0) {
                                var var2893: Float;
                                if (absolute) {
                                    var2893 = eProj3.x;
                                } else {
                                    var center45: IPoint;
                                    center45 = this.center;
                                    var2893 = eProj3.x - this.center.x;
                                }
                                var var2897: Float;
                                if (absolute) {
                                    var2897 = eProj3.y;
                                } else {
                                    var center46: IPoint;
                                    center46 = this.center;
                                    var2897 = eProj3.y - this.center.y;
                                }
                                var gContent51: LightGraphicsContent;
                                gContent51 = g.content;
                                var gCol26: h3d.Vector;
                                gCol26 = g.col;
                                var tmp227: Array<Single>;
                                tmp227 = gContent51.tmp;
                                var pos244: Int;
                                pos244 = gContent51.pos;
                                var var2906: Int;
                                var2906 = gContent51.pos + 8;
                                if (tmp227.length < var2906) {
                                    var var2911: Single;
                                    var2911 = 0.0;
                                    tmp227[var2906 - 1] = var2911;
                                }
                                var tmp228: Array<Single>;
                                tmp228 = gContent51.tmp;
                                var pos245: Int;
                                pos245 = gContent51.pos;
                                gContent51.pos = pos245 + 1;
                                var var2923: Single;
                                var2923 = var2893;
                                tmp228[pos245] = var2923;
                                var tmp229: Array<Single>;
                                tmp229 = gContent51.tmp;
                                var pos246: Int;
                                pos246 = gContent51.pos;
                                gContent51.pos = pos246 + 1;
                                var var2931: Single;
                                var2931 = var2897;
                                tmp229[pos246] = var2931;
                                var tmp230: Array<Single>;
                                tmp230 = gContent51.tmp;
                                var pos247: Int;
                                pos247 = gContent51.pos;
                                gContent51.pos = pos247 + 1;
                                tmp230[pos247] = (1 : Single);
                                var tmp231: Array<Single>;
                                tmp231 = gContent51.tmp;
                                var pos248: Int;
                                pos248 = gContent51.pos;
                                gContent51.pos = pos248 + 1;
                                tmp231[pos248] = (1 : Single);
                                var tmp232: Array<Single>;
                                tmp232 = gContent51.tmp;
                                var pos249: Int;
                                pos249 = gContent51.pos;
                                gContent51.pos = pos249 + 1;
                                var x45: Float;
                                x45 = gCol26.x;
                                var x46: Single;
                                x46 = gCol26.x;
                                tmp232[pos249] = x46;
                                var tmp233: Array<Single>;
                                tmp233 = gContent51.tmp;
                                var pos250: Int;
                                pos250 = gContent51.pos;
                                gContent51.pos = pos250 + 1;
                                var y45: Float;
                                y45 = gCol26.y;
                                var y46: Single;
                                y46 = gCol26.y;
                                tmp233[pos250] = y46;
                                var tmp234: Array<Single>;
                                tmp234 = gContent51.tmp;
                                var pos251: Int;
                                pos251 = gContent51.pos;
                                gContent51.pos = pos251 + 1;
                                var z44: Float;
                                z44 = gCol26.z;
                                var z45: Single;
                                z45 = gCol26.z;
                                tmp234[pos251] = z45;
                                var tmp235: Array<Single>;
                                tmp235 = gContent51.tmp;
                                var pos252: Int;
                                pos252 = gContent51.pos;
                                gContent51.pos = pos252 + 1;
                                var w44: Float;
                                w44 = gCol26.w;
                                var w45: Single;
                                w45 = gCol26.w;
                                tmp235[pos252] = w45;
                                var pos253: Int;
                                pos253 = gContent51.pos;
                                eProj3.index = (gContent51.pos >> 3) - 1;
                            }
                            var gContent52: LightGraphicsContent;
                            gContent52 = g.content;
                            var index41: Array<hl.UI16>;
                            index41 = gContent52.index;
                            var ipos27: Int;
                            ipos27 = gContent52.ipos;
                            var var2994: Int;
                            var2994 = ipos27;
                            gContent52.ipos = ipos27 + 1;
                            var index42: Int;
                            index42 = eProj3.index;
                            var index43: hl.UI16;
                            index43 = eProj3.index;
                            index41[ipos27] = index43;
                            if (e.index < 0) {
                                var var3005: Float;
                                if (absolute) {
                                    var3005 = e.x;
                                } else {
                                    var center47: IPoint;
                                    center47 = this.center;
                                    var3005 = e.x - this.center.x;
                                }
                                var var3009: Float;
                                if (absolute) {
                                    var3009 = e.y;
                                } else {
                                    var center48: IPoint;
                                    center48 = this.center;
                                    var3009 = e.y - this.center.y;
                                }
                                var gContent53: LightGraphicsContent;
                                gContent53 = g.content;
                                var gCol27: h3d.Vector;
                                gCol27 = g.col;
                                var tmp236: Array<Single>;
                                tmp236 = gContent53.tmp;
                                var pos254: Int;
                                pos254 = gContent53.pos;
                                var var3018: Int;
                                var3018 = gContent53.pos + 8;
                                if (tmp236.length < var3018) {
                                    var var3023: Single;
                                    var3023 = 0.0;
                                    tmp236[var3018 - 1] = var3023;
                                }
                                var tmp237: Array<Single>;
                                tmp237 = gContent53.tmp;
                                var pos255: Int;
                                pos255 = gContent53.pos;
                                gContent53.pos = pos255 + 1;
                                var var3035: Single;
                                var3035 = var3005;
                                tmp237[pos255] = var3035;
                                var tmp238: Array<Single>;
                                tmp238 = gContent53.tmp;
                                var pos256: Int;
                                pos256 = gContent53.pos;
                                gContent53.pos = pos256 + 1;
                                var var3043: Single;
                                var3043 = var3009;
                                tmp238[pos256] = var3043;
                                var tmp239: Array<Single>;
                                tmp239 = gContent53.tmp;
                                var pos257: Int;
                                pos257 = gContent53.pos;
                                gContent53.pos = pos257 + 1;
                                tmp239[pos257] = (1 : Single);
                                var tmp240: Array<Single>;
                                tmp240 = gContent53.tmp;
                                var pos258: Int;
                                pos258 = gContent53.pos;
                                gContent53.pos = pos258 + 1;
                                tmp240[pos258] = (1 : Single);
                                var tmp241: Array<Single>;
                                tmp241 = gContent53.tmp;
                                var pos259: Int;
                                pos259 = gContent53.pos;
                                gContent53.pos = pos259 + 1;
                                var x47: Float;
                                x47 = gCol27.x;
                                var x48: Single;
                                x48 = gCol27.x;
                                tmp241[pos259] = x48;
                                var tmp242: Array<Single>;
                                tmp242 = gContent53.tmp;
                                var pos260: Int;
                                pos260 = gContent53.pos;
                                gContent53.pos = pos260 + 1;
                                var y47: Float;
                                y47 = gCol27.y;
                                var y48: Single;
                                y48 = gCol27.y;
                                tmp242[pos260] = y48;
                                var tmp243: Array<Single>;
                                tmp243 = gContent53.tmp;
                                var pos261: Int;
                                pos261 = gContent53.pos;
                                gContent53.pos = pos261 + 1;
                                var z46: Float;
                                z46 = gCol27.z;
                                var z47: Single;
                                z47 = gCol27.z;
                                tmp243[pos261] = z47;
                                var tmp244: Array<Single>;
                                tmp244 = gContent53.tmp;
                                var pos262: Int;
                                pos262 = gContent53.pos;
                                gContent53.pos = pos262 + 1;
                                var w46: Float;
                                w46 = gCol27.w;
                                var w47: Single;
                                w47 = gCol27.w;
                                tmp244[pos262] = w47;
                                var pos263: Int;
                                pos263 = gContent53.pos;
                                e.index = (gContent53.pos >> 3) - 1;
                            }
                            var gContent54: LightGraphicsContent;
                            gContent54 = g.content;
                            var index44: Array<hl.UI16>;
                            index44 = gContent54.index;
                            var ipos28: Int;
                            ipos28 = gContent54.ipos;
                            var var3106: Int;
                            var3106 = ipos28;
                            gContent54.ipos = ipos28 + 1;
                            var eIndex11: Int;
                            eIndex11 = e.index;
                            var eIndex12: hl.UI16;
                            eIndex12 = e.index;
                            index44[ipos28] = eIndex12;
                        } else {
                            var center49: IPoint;
                            center49 = this.center;
                            if (center49.index < 0) {
                                var var3118: Float;
                                if (absolute) {
                                    var3118 = center49.x;
                                } else {
                                    var center50: IPoint;
                                    center50 = this.center;
                                    var3118 = center49.x - this.center.x;
                                }
                                var var3122: Float;
                                if (absolute) {
                                    var3122 = center49.y;
                                } else {
                                    var center51: IPoint;
                                    center51 = this.center;
                                    var3122 = center49.y - this.center.y;
                                }
                                var gContent55: LightGraphicsContent;
                                gContent55 = g.content;
                                var gCol28: h3d.Vector;
                                gCol28 = g.col;
                                var tmp245: Array<Single>;
                                tmp245 = gContent55.tmp;
                                var pos264: Int;
                                pos264 = gContent55.pos;
                                var var3131: Int;
                                var3131 = gContent55.pos + 8;
                                if (tmp245.length < var3131) {
                                    var var3136: Single;
                                    var3136 = 0.0;
                                    tmp245[var3131 - 1] = var3136;
                                }
                                var tmp246: Array<Single>;
                                tmp246 = gContent55.tmp;
                                var pos265: Int;
                                pos265 = gContent55.pos;
                                gContent55.pos = pos265 + 1;
                                var var3148: Single;
                                var3148 = var3118;
                                tmp246[pos265] = var3148;
                                var tmp247: Array<Single>;
                                tmp247 = gContent55.tmp;
                                var pos266: Int;
                                pos266 = gContent55.pos;
                                gContent55.pos = pos266 + 1;
                                var var3156: Single;
                                var3156 = var3122;
                                tmp247[pos266] = var3156;
                                var tmp248: Array<Single>;
                                tmp248 = gContent55.tmp;
                                var pos267: Int;
                                pos267 = gContent55.pos;
                                gContent55.pos = pos267 + 1;
                                tmp248[pos267] = (1 : Single);
                                var tmp249: Array<Single>;
                                tmp249 = gContent55.tmp;
                                var pos268: Int;
                                pos268 = gContent55.pos;
                                gContent55.pos = pos268 + 1;
                                tmp249[pos268] = (1 : Single);
                                var tmp250: Array<Single>;
                                tmp250 = gContent55.tmp;
                                var pos269: Int;
                                pos269 = gContent55.pos;
                                gContent55.pos = pos269 + 1;
                                var x49: Float;
                                x49 = gCol28.x;
                                var x50: Single;
                                x50 = gCol28.x;
                                tmp250[pos269] = x50;
                                var tmp251: Array<Single>;
                                tmp251 = gContent55.tmp;
                                var pos270: Int;
                                pos270 = gContent55.pos;
                                gContent55.pos = pos270 + 1;
                                var y49: Float;
                                y49 = gCol28.y;
                                var y50: Single;
                                y50 = gCol28.y;
                                tmp251[pos270] = y50;
                                var tmp252: Array<Single>;
                                tmp252 = gContent55.tmp;
                                var pos271: Int;
                                pos271 = gContent55.pos;
                                gContent55.pos = pos271 + 1;
                                var z48: Float;
                                z48 = gCol28.z;
                                var z49: Single;
                                z49 = gCol28.z;
                                tmp252[pos271] = z49;
                                var tmp253: Array<Single>;
                                tmp253 = gContent55.tmp;
                                var pos272: Int;
                                pos272 = gContent55.pos;
                                gContent55.pos = pos272 + 1;
                                var w48: Float;
                                w48 = gCol28.w;
                                var w49: Single;
                                w49 = gCol28.w;
                                tmp253[pos272] = w49;
                                var pos273: Int;
                                pos273 = gContent55.pos;
                                center49.index = (gContent55.pos >> 3) - 1;
                            }
                            var gContent56: LightGraphicsContent;
                            gContent56 = g.content;
                            var index45: Array<hl.UI16>;
                            index45 = gContent56.index;
                            var ipos29: Int;
                            ipos29 = gContent56.ipos;
                            var var3219: Int;
                            var3219 = ipos29;
                            gContent56.ipos = ipos29 + 1;
                            var index46: Int;
                            index46 = center49.index;
                            var index47: hl.UI16;
                            index47 = center49.index;
                            index45[ipos29] = index47;
                            if (pe.index < 0) {
                                var var3230: Float;
                                if (absolute) {
                                    var3230 = pe.x;
                                } else {
                                    var center52: IPoint;
                                    center52 = this.center;
                                    var3230 = pe.x - this.center.x;
                                }
                                var var3234: Float;
                                if (absolute) {
                                    var3234 = pe.y;
                                } else {
                                    var center53: IPoint;
                                    center53 = this.center;
                                    var3234 = pe.y - this.center.y;
                                }
                                var gContent57: LightGraphicsContent;
                                gContent57 = g.content;
                                var gCol29: h3d.Vector;
                                gCol29 = g.col;
                                var tmp254: Array<Single>;
                                tmp254 = gContent57.tmp;
                                var pos274: Int;
                                pos274 = gContent57.pos;
                                var var3243: Int;
                                var3243 = gContent57.pos + 8;
                                if (tmp254.length < var3243) {
                                    var var3248: Single;
                                    var3248 = 0.0;
                                    tmp254[var3243 - 1] = var3248;
                                }
                                var tmp255: Array<Single>;
                                tmp255 = gContent57.tmp;
                                var pos275: Int;
                                pos275 = gContent57.pos;
                                gContent57.pos = pos275 + 1;
                                var var3260: Single;
                                var3260 = var3230;
                                tmp255[pos275] = var3260;
                                var tmp256: Array<Single>;
                                tmp256 = gContent57.tmp;
                                var pos276: Int;
                                pos276 = gContent57.pos;
                                gContent57.pos = pos276 + 1;
                                var var3268: Single;
                                var3268 = var3234;
                                tmp256[pos276] = var3268;
                                var tmp257: Array<Single>;
                                tmp257 = gContent57.tmp;
                                var pos277: Int;
                                pos277 = gContent57.pos;
                                gContent57.pos = pos277 + 1;
                                tmp257[pos277] = (1 : Single);
                                var tmp258: Array<Single>;
                                tmp258 = gContent57.tmp;
                                var pos278: Int;
                                pos278 = gContent57.pos;
                                gContent57.pos = pos278 + 1;
                                tmp258[pos278] = (1 : Single);
                                var tmp259: Array<Single>;
                                tmp259 = gContent57.tmp;
                                var pos279: Int;
                                pos279 = gContent57.pos;
                                gContent57.pos = pos279 + 1;
                                var x51: Float;
                                x51 = gCol29.x;
                                var x52: Single;
                                x52 = gCol29.x;
                                tmp259[pos279] = x52;
                                var tmp260: Array<Single>;
                                tmp260 = gContent57.tmp;
                                var pos280: Int;
                                pos280 = gContent57.pos;
                                gContent57.pos = pos280 + 1;
                                var y51: Float;
                                y51 = gCol29.y;
                                var y52: Single;
                                y52 = gCol29.y;
                                tmp260[pos280] = y52;
                                var tmp261: Array<Single>;
                                tmp261 = gContent57.tmp;
                                var pos281: Int;
                                pos281 = gContent57.pos;
                                gContent57.pos = pos281 + 1;
                                var z50: Float;
                                z50 = gCol29.z;
                                var z51: Single;
                                z51 = gCol29.z;
                                tmp261[pos281] = z51;
                                var tmp262: Array<Single>;
                                tmp262 = gContent57.tmp;
                                var pos282: Int;
                                pos282 = gContent57.pos;
                                gContent57.pos = pos282 + 1;
                                var w50: Float;
                                w50 = gCol29.w;
                                var w51: Single;
                                w51 = gCol29.w;
                                tmp262[pos282] = w51;
                                var pos283: Int;
                                pos283 = gContent57.pos;
                                pe.index = (gContent57.pos >> 3) - 1;
                            }
                            var gContent58: LightGraphicsContent;
                            gContent58 = g.content;
                            var index48: Array<hl.UI16>;
                            index48 = gContent58.index;
                            var ipos30: Int;
                            ipos30 = gContent58.ipos;
                            var var3331: Int;
                            var3331 = ipos30;
                            gContent58.ipos = ipos30 + 1;
                            var peIndex15: Int;
                            peIndex15 = pe.index;
                            var peIndex16: hl.UI16;
                            peIndex16 = pe.index;
                            index48[ipos30] = peIndex16;
                            if (e.index < 0) {
                                var var3342: Float;
                                if (absolute) {
                                    var3342 = e.x;
                                } else {
                                    var center54: IPoint;
                                    center54 = this.center;
                                    var3342 = e.x - this.center.x;
                                }
                                var var3346: Float;
                                if (absolute) {
                                    var3346 = e.y;
                                } else {
                                    var center55: IPoint;
                                    center55 = this.center;
                                    var3346 = e.y - this.center.y;
                                }
                                var gContent59: LightGraphicsContent;
                                gContent59 = g.content;
                                var gCol30: h3d.Vector;
                                gCol30 = g.col;
                                var tmp263: Array<Single>;
                                tmp263 = gContent59.tmp;
                                var pos284: Int;
                                pos284 = gContent59.pos;
                                var var3355: Int;
                                var3355 = gContent59.pos + 8;
                                if (tmp263.length < var3355) {
                                    var var3360: Single;
                                    var3360 = 0.0;
                                    tmp263[var3355 - 1] = var3360;
                                }
                                var tmp264: Array<Single>;
                                tmp264 = gContent59.tmp;
                                var pos285: Int;
                                pos285 = gContent59.pos;
                                gContent59.pos = pos285 + 1;
                                var var3372: Single;
                                var3372 = var3342;
                                tmp264[pos285] = var3372;
                                var tmp265: Array<Single>;
                                tmp265 = gContent59.tmp;
                                var pos286: Int;
                                pos286 = gContent59.pos;
                                gContent59.pos = pos286 + 1;
                                var var3380: Single;
                                var3380 = var3346;
                                tmp265[pos286] = var3380;
                                var tmp266: Array<Single>;
                                tmp266 = gContent59.tmp;
                                var pos287: Int;
                                pos287 = gContent59.pos;
                                gContent59.pos = pos287 + 1;
                                tmp266[pos287] = (1 : Single);
                                var tmp267: Array<Single>;
                                tmp267 = gContent59.tmp;
                                var pos288: Int;
                                pos288 = gContent59.pos;
                                gContent59.pos = pos288 + 1;
                                tmp267[pos288] = (1 : Single);
                                var tmp268: Array<Single>;
                                tmp268 = gContent59.tmp;
                                var pos289: Int;
                                pos289 = gContent59.pos;
                                gContent59.pos = pos289 + 1;
                                var x53: Float;
                                x53 = gCol30.x;
                                var x54: Single;
                                x54 = gCol30.x;
                                tmp268[pos289] = x54;
                                var tmp269: Array<Single>;
                                tmp269 = gContent59.tmp;
                                var pos290: Int;
                                pos290 = gContent59.pos;
                                gContent59.pos = pos290 + 1;
                                var y53: Float;
                                y53 = gCol30.y;
                                var y54: Single;
                                y54 = gCol30.y;
                                tmp269[pos290] = y54;
                                var tmp270: Array<Single>;
                                tmp270 = gContent59.tmp;
                                var pos291: Int;
                                pos291 = gContent59.pos;
                                gContent59.pos = pos291 + 1;
                                var z52: Float;
                                z52 = gCol30.z;
                                var z53: Single;
                                z53 = gCol30.z;
                                tmp270[pos291] = z53;
                                var tmp271: Array<Single>;
                                tmp271 = gContent59.tmp;
                                var pos292: Int;
                                pos292 = gContent59.pos;
                                gContent59.pos = pos292 + 1;
                                var w52: Float;
                                w52 = gCol30.w;
                                var w53: Single;
                                w53 = gCol30.w;
                                tmp271[pos292] = w53;
                                var pos293: Int;
                                pos293 = gContent59.pos;
                                e.index = (gContent59.pos >> 3) - 1;
                            }
                            var gContent60: LightGraphicsContent;
                            gContent60 = g.content;
                            var index49: Array<hl.UI16>;
                            index49 = gContent60.index;
                            var ipos31: Int;
                            ipos31 = gContent60.ipos;
                            var var3443: Int;
                            var3443 = ipos31;
                            gContent60.ipos = ipos31 + 1;
                            var eIndex13: Int;
                            eIndex13 = e.index;
                            var eIndex14: hl.UI16;
                            eIndex14 = e.index;
                            index49[ipos31] = eIndex14;
                        }
                    }
                }
            }
            pe = e;
            e = e.next;
        }
    }

    public function drawPie(g: LightGraphics, from: Edge, to: Edge, absolute: Bool): Bool {
        var startAngle: Float = from.angle;
        var endAngle: Float = to.angle;
        if (endAngle < startAngle) {
            startAngle -= Math.PI * 2.0;
        }
        var angleLen: Float = endAngle - startAngle;
        var var12: Int = Math.ceil(this.range * angleLen / 24.0);
        var npoints: Int = (var12 > 2 ? var12 : 2);
        if (npoints <= 2) {
            return false;
        }
        var angle: Float = angleLen / (npoints - 1);
        var tmpPoint3: IPoint = this.tmpPoint;
        tmpPoint3.x = from.x;
        tmpPoint3.y = from.y;
        this.tmpPoint.index = from.index;
        var var49: Int = npoints - 1;
        for (i in 1...var49) {
            var a: Float;
            a = i * angle + startAngle;
            var tmpPoint23: IPoint;
            tmpPoint23 = this.tmpPoint2;
            var center2: IPoint;
            center2 = this.center;
            var centerX: Float;
            centerX = this.center.x;
            var var22: Float;
            var22 = Math.cos(a);
            var range2: Float;
            range2 = this.range;
            var var54: Float;
            var54 = centerX + var22 * this.range;
            var center4: IPoint;
            center4 = this.center;
            var centerY: Float;
            centerY = this.center.y;
            var var57: Float;
            var57 = Math.sin(a);
            var range3: Float;
            range3 = this.range;
            var var59: Float;
            var59 = centerY + var57 * this.range;
            tmpPoint23.x = var54;
            tmpPoint23.y = var59;
            var tmpPoint24: IPoint;
            tmpPoint24 = this.tmpPoint2;
            this.tmpPoint2.index = -1;
            var center5: IPoint;
            center5 = this.center;
            var tmpPoint4: IPoint;
            tmpPoint4 = this.tmpPoint;
            var tmpPoint22: IPoint;
            tmpPoint22 = this.tmpPoint2;
            if (center5.index < 0) {
                var var64: Float;
                if (absolute) {
                    var64 = center5.x;
                } else {
                    var center3: IPoint;
                    center3 = this.center;
                    var64 = center5.x - this.center.x;
                }
                var var67: Float;
                if (absolute) {
                    var67 = center5.y;
                } else {
                    var center6: IPoint;
                    center6 = this.center;
                    var67 = center5.y - this.center.y;
                }
                var gContent: LightGraphicsContent;
                gContent = g.content;
                var gCol: h3d.Vector;
                gCol = g.col;
                var tmp2: Array<Single>;
                tmp2 = gContent.tmp;
                var pos2: Int;
                pos2 = gContent.pos;
                var var73: Int;
                var73 = gContent.pos + 8;
                if (tmp2.length < var73) {
                    var var32: Single;
                    var32 = 0.0;
                    tmp2[var73 - 1] = var32;
                }
                var tmp3: Array<Single>;
                tmp3 = gContent.tmp;
                var pos3: Int;
                pos3 = gContent.pos;
                gContent.pos = pos3 + 1;
                var var87: Single;
                var87 = var64;
                tmp3[pos3] = var87;
                var tmp4: Array<Single>;
                tmp4 = gContent.tmp;
                var pos4: Int;
                pos4 = gContent.pos;
                gContent.pos = pos4 + 1;
                var var95: Single;
                var95 = var67;
                tmp4[pos4] = var95;
                var tmp5: Array<Single>;
                tmp5 = gContent.tmp;
                var pos5: Int;
                pos5 = gContent.pos;
                gContent.pos = pos5 + 1;
                tmp5[pos5] = (1 : Single);
                var tmp6: Array<Single>;
                tmp6 = gContent.tmp;
                var pos6: Int;
                pos6 = gContent.pos;
                gContent.pos = pos6 + 1;
                tmp6[pos6] = (1 : Single);
                var tmp7: Array<Single>;
                tmp7 = gContent.tmp;
                var pos7: Int;
                pos7 = gContent.pos;
                gContent.pos = pos7 + 1;
                var x2: Float;
                x2 = gCol.x;
                var x3: Single;
                x3 = gCol.x;
                tmp7[pos7] = x3;
                var tmp8: Array<Single>;
                tmp8 = gContent.tmp;
                var pos8: Int;
                pos8 = gContent.pos;
                gContent.pos = pos8 + 1;
                var y2: Float;
                y2 = gCol.y;
                var y3: Single;
                y3 = gCol.y;
                tmp8[pos8] = y3;
                var tmp9: Array<Single>;
                tmp9 = gContent.tmp;
                var pos9: Int;
                pos9 = gContent.pos;
                gContent.pos = pos9 + 1;
                var z2: Float;
                z2 = gCol.z;
                var z3: Single;
                z3 = gCol.z;
                tmp9[pos9] = z3;
                var tmp10: Array<Single>;
                tmp10 = gContent.tmp;
                var pos10: Int;
                pos10 = gContent.pos;
                gContent.pos = pos10 + 1;
                var w2: Float;
                w2 = gCol.w;
                var w3: Single;
                w3 = gCol.w;
                tmp10[pos10] = w3;
                var pos11: Int;
                pos11 = gContent.pos;
                center5.index = (gContent.pos >> 3) - 1;
            }
            var gContent2: LightGraphicsContent;
            gContent2 = g.content;
            var index2: Array<hl.UI16>;
            index2 = gContent2.index;
            var ipos2: Int;
            ipos2 = gContent2.ipos;
            var var157: Int;
            var157 = ipos2;
            gContent2.ipos = ipos2 + 1;
            var index4: Int;
            index4 = center5.index;
            var index3: hl.UI16;
            index3 = center5.index;
            index2[ipos2] = index3;
            if (tmpPoint4.index < 0) {
                var var167: Float;
                if (absolute) {
                    var167 = tmpPoint4.x;
                } else {
                    var center7: IPoint;
                    center7 = this.center;
                    var167 = tmpPoint4.x - this.center.x;
                }
                var var171: Float;
                if (absolute) {
                    var171 = tmpPoint4.y;
                } else {
                    var center8: IPoint;
                    center8 = this.center;
                    var171 = tmpPoint4.y - this.center.y;
                }
                var gContent3: LightGraphicsContent;
                gContent3 = g.content;
                var gCol2: h3d.Vector;
                gCol2 = g.col;
                var tmp11: Array<Single>;
                tmp11 = gContent3.tmp;
                var pos12: Int;
                pos12 = gContent3.pos;
                var var180: Int;
                var180 = gContent3.pos + 8;
                if (tmp11.length < var180) {
                    var var185: Single;
                    var185 = 0.0;
                    tmp11[var180 - 1] = var185;
                }
                var tmp12: Array<Single>;
                tmp12 = gContent3.tmp;
                var pos13: Int;
                pos13 = gContent3.pos;
                gContent3.pos = pos13 + 1;
                var var197: Single;
                var197 = var167;
                tmp12[pos13] = var197;
                var tmp13: Array<Single>;
                tmp13 = gContent3.tmp;
                var pos14: Int;
                pos14 = gContent3.pos;
                gContent3.pos = pos14 + 1;
                var var205: Single;
                var205 = var171;
                tmp13[pos14] = var205;
                var tmp14: Array<Single>;
                tmp14 = gContent3.tmp;
                var pos15: Int;
                pos15 = gContent3.pos;
                gContent3.pos = pos15 + 1;
                tmp14[pos15] = (1 : Single);
                var tmp15: Array<Single>;
                tmp15 = gContent3.tmp;
                var pos16: Int;
                pos16 = gContent3.pos;
                gContent3.pos = pos16 + 1;
                tmp15[pos16] = (1 : Single);
                var tmp16: Array<Single>;
                tmp16 = gContent3.tmp;
                var pos17: Int;
                pos17 = gContent3.pos;
                gContent3.pos = pos17 + 1;
                var x4: Float;
                x4 = gCol2.x;
                var x5: Single;
                x5 = gCol2.x;
                tmp16[pos17] = x5;
                var tmp17: Array<Single>;
                tmp17 = gContent3.tmp;
                var pos18: Int;
                pos18 = gContent3.pos;
                gContent3.pos = pos18 + 1;
                var y4: Float;
                y4 = gCol2.y;
                var y5: Single;
                y5 = gCol2.y;
                tmp17[pos18] = y5;
                var tmp18: Array<Single>;
                tmp18 = gContent3.tmp;
                var pos19: Int;
                pos19 = gContent3.pos;
                gContent3.pos = pos19 + 1;
                var z4: Float;
                z4 = gCol2.z;
                var z5: Single;
                z5 = gCol2.z;
                tmp18[pos19] = z5;
                var tmp19: Array<Single>;
                tmp19 = gContent3.tmp;
                var pos20: Int;
                pos20 = gContent3.pos;
                gContent3.pos = pos20 + 1;
                var w4: Float;
                w4 = gCol2.w;
                var w5: Single;
                w5 = gCol2.w;
                tmp19[pos20] = w5;
                var pos21: Int;
                pos21 = gContent3.pos;
                tmpPoint4.index = (gContent3.pos >> 3) - 1;
            }
            var gContent4: LightGraphicsContent;
            gContent4 = g.content;
            var index5: Array<hl.UI16>;
            index5 = gContent4.index;
            var ipos3: Int;
            ipos3 = gContent4.ipos;
            var var268: Int;
            var268 = ipos3;
            gContent4.ipos = ipos3 + 1;
            var index6: Int;
            index6 = tmpPoint4.index;
            var index7: hl.UI16;
            index7 = tmpPoint4.index;
            index5[ipos3] = index7;
            if (tmpPoint22.index < 0) {
                var var279: Float;
                if (absolute) {
                    var279 = tmpPoint22.x;
                } else {
                    var center9: IPoint;
                    center9 = this.center;
                    var279 = tmpPoint22.x - this.center.x;
                }
                var var283: Float;
                if (absolute) {
                    var283 = tmpPoint22.y;
                } else {
                    var center10: IPoint;
                    center10 = this.center;
                    var283 = tmpPoint22.y - this.center.y;
                }
                var gContent5: LightGraphicsContent;
                gContent5 = g.content;
                var gCol3: h3d.Vector;
                gCol3 = g.col;
                var tmp20: Array<Single>;
                tmp20 = gContent5.tmp;
                var pos22: Int;
                pos22 = gContent5.pos;
                var var292: Int;
                var292 = gContent5.pos + 8;
                if (tmp20.length < var292) {
                    var var297: Single;
                    var297 = 0.0;
                    tmp20[var292 - 1] = var297;
                }
                var tmp21: Array<Single>;
                tmp21 = gContent5.tmp;
                var pos23: Int;
                pos23 = gContent5.pos;
                gContent5.pos = pos23 + 1;
                var var309: Single;
                var309 = var279;
                tmp21[pos23] = var309;
                var tmp22: Array<Single>;
                tmp22 = gContent5.tmp;
                var pos24: Int;
                pos24 = gContent5.pos;
                gContent5.pos = pos24 + 1;
                var var317: Single;
                var317 = var283;
                tmp22[pos24] = var317;
                var tmp23: Array<Single>;
                tmp23 = gContent5.tmp;
                var pos25: Int;
                pos25 = gContent5.pos;
                gContent5.pos = pos25 + 1;
                tmp23[pos25] = (1 : Single);
                var tmp24: Array<Single>;
                tmp24 = gContent5.tmp;
                var pos26: Int;
                pos26 = gContent5.pos;
                gContent5.pos = pos26 + 1;
                tmp24[pos26] = (1 : Single);
                var tmp25: Array<Single>;
                tmp25 = gContent5.tmp;
                var pos27: Int;
                pos27 = gContent5.pos;
                gContent5.pos = pos27 + 1;
                var x6: Float;
                x6 = gCol3.x;
                var x7: Single;
                x7 = gCol3.x;
                tmp25[pos27] = x7;
                var tmp26: Array<Single>;
                tmp26 = gContent5.tmp;
                var pos28: Int;
                pos28 = gContent5.pos;
                gContent5.pos = pos28 + 1;
                var y6: Float;
                y6 = gCol3.y;
                var y7: Single;
                y7 = gCol3.y;
                tmp26[pos28] = y7;
                var tmp27: Array<Single>;
                tmp27 = gContent5.tmp;
                var pos29: Int;
                pos29 = gContent5.pos;
                gContent5.pos = pos29 + 1;
                var z6: Float;
                z6 = gCol3.z;
                var z7: Single;
                z7 = gCol3.z;
                tmp27[pos29] = z7;
                var tmp28: Array<Single>;
                tmp28 = gContent5.tmp;
                var pos30: Int;
                pos30 = gContent5.pos;
                gContent5.pos = pos30 + 1;
                var w6: Float;
                w6 = gCol3.w;
                var w7: Single;
                w7 = gCol3.w;
                tmp28[pos30] = w7;
                var pos31: Int;
                pos31 = gContent5.pos;
                tmpPoint22.index = (gContent5.pos >> 3) - 1;
            }
            var gContent6: LightGraphicsContent;
            gContent6 = g.content;
            var index8: Array<hl.UI16>;
            index8 = gContent6.index;
            var ipos4: Int;
            ipos4 = gContent6.ipos;
            var var380: Int;
            var380 = ipos4;
            gContent6.ipos = ipos4 + 1;
            var index9: Int;
            index9 = tmpPoint22.index;
            var index10: hl.UI16;
            index10 = tmpPoint22.index;
            index8[ipos4] = index10;
            if (i == 1 && from.hasProj) {
                var fromProj: Proj;
                fromProj = from.proj;
                var tmpPoint25: IPoint;
                tmpPoint25 = this.tmpPoint2;
                if (from.index < 0) {
                    var var394: Float;
                    if (absolute) {
                        var394 = from.x;
                    } else {
                        var center11: IPoint;
                        center11 = this.center;
                        var394 = from.x - this.center.x;
                    }
                    var var398: Float;
                    if (absolute) {
                        var398 = from.y;
                    } else {
                        var center12: IPoint;
                        center12 = this.center;
                        var398 = from.y - this.center.y;
                    }
                    var gContent7: LightGraphicsContent;
                    gContent7 = g.content;
                    var gCol4: h3d.Vector;
                    gCol4 = g.col;
                    var tmp29: Array<Single>;
                    tmp29 = gContent7.tmp;
                    var pos32: Int;
                    pos32 = gContent7.pos;
                    var var407: Int;
                    var407 = gContent7.pos + 8;
                    if (tmp29.length < var407) {
                        var var412: Single;
                        var412 = 0.0;
                        tmp29[var407 - 1] = var412;
                    }
                    var tmp30: Array<Single>;
                    tmp30 = gContent7.tmp;
                    var pos33: Int;
                    pos33 = gContent7.pos;
                    gContent7.pos = pos33 + 1;
                    var var424: Single;
                    var424 = var394;
                    tmp30[pos33] = var424;
                    var tmp31: Array<Single>;
                    tmp31 = gContent7.tmp;
                    var pos34: Int;
                    pos34 = gContent7.pos;
                    gContent7.pos = pos34 + 1;
                    var var432: Single;
                    var432 = var398;
                    tmp31[pos34] = var432;
                    var tmp32: Array<Single>;
                    tmp32 = gContent7.tmp;
                    var pos35: Int;
                    pos35 = gContent7.pos;
                    gContent7.pos = pos35 + 1;
                    tmp32[pos35] = (1 : Single);
                    var tmp33: Array<Single>;
                    tmp33 = gContent7.tmp;
                    var pos36: Int;
                    pos36 = gContent7.pos;
                    gContent7.pos = pos36 + 1;
                    tmp33[pos36] = (1 : Single);
                    var tmp34: Array<Single>;
                    tmp34 = gContent7.tmp;
                    var pos37: Int;
                    pos37 = gContent7.pos;
                    gContent7.pos = pos37 + 1;
                    var x8: Float;
                    x8 = gCol4.x;
                    var x9: Single;
                    x9 = gCol4.x;
                    tmp34[pos37] = x9;
                    var tmp35: Array<Single>;
                    tmp35 = gContent7.tmp;
                    var pos38: Int;
                    pos38 = gContent7.pos;
                    gContent7.pos = pos38 + 1;
                    var y8: Float;
                    y8 = gCol4.y;
                    var y9: Single;
                    y9 = gCol4.y;
                    tmp35[pos38] = y9;
                    var tmp36: Array<Single>;
                    tmp36 = gContent7.tmp;
                    var pos39: Int;
                    pos39 = gContent7.pos;
                    gContent7.pos = pos39 + 1;
                    var z8: Float;
                    z8 = gCol4.z;
                    var z9: Single;
                    z9 = gCol4.z;
                    tmp36[pos39] = z9;
                    var tmp37: Array<Single>;
                    tmp37 = gContent7.tmp;
                    var pos40: Int;
                    pos40 = gContent7.pos;
                    gContent7.pos = pos40 + 1;
                    var w8: Float;
                    w8 = gCol4.w;
                    var w9: Single;
                    w9 = gCol4.w;
                    tmp37[pos40] = w9;
                    var pos41: Int;
                    pos41 = gContent7.pos;
                    from.index = (gContent7.pos >> 3) - 1;
                }
                var gContent8: LightGraphicsContent;
                gContent8 = g.content;
                var index11: Array<hl.UI16>;
                index11 = gContent8.index;
                var ipos5: Int;
                ipos5 = gContent8.ipos;
                var var495: Int;
                var495 = ipos5;
                gContent8.ipos = ipos5 + 1;
                var fromIndex: Int;
                fromIndex = from.index;
                var fromIndex2: hl.UI16;
                fromIndex2 = from.index;
                index11[ipos5] = fromIndex2;
                if (fromProj.index < 0) {
                    var var506: Float;
                    if (absolute) {
                        var506 = fromProj.x;
                    } else {
                        var center13: IPoint;
                        center13 = this.center;
                        var506 = fromProj.x - this.center.x;
                    }
                    var var510: Float;
                    if (absolute) {
                        var510 = fromProj.y;
                    } else {
                        var center14: IPoint;
                        center14 = this.center;
                        var510 = fromProj.y - this.center.y;
                    }
                    var gContent9: LightGraphicsContent;
                    gContent9 = g.content;
                    var gCol5: h3d.Vector;
                    gCol5 = g.col;
                    var tmp38: Array<Single>;
                    tmp38 = gContent9.tmp;
                    var pos42: Int;
                    pos42 = gContent9.pos;
                    var var519: Int;
                    var519 = gContent9.pos + 8;
                    if (tmp38.length < var519) {
                        var var524: Single;
                        var524 = 0.0;
                        tmp38[var519 - 1] = var524;
                    }
                    var tmp39: Array<Single>;
                    tmp39 = gContent9.tmp;
                    var pos43: Int;
                    pos43 = gContent9.pos;
                    gContent9.pos = pos43 + 1;
                    var var536: Single;
                    var536 = var506;
                    tmp39[pos43] = var536;
                    var tmp40: Array<Single>;
                    tmp40 = gContent9.tmp;
                    var pos44: Int;
                    pos44 = gContent9.pos;
                    gContent9.pos = pos44 + 1;
                    var var544: Single;
                    var544 = var510;
                    tmp40[pos44] = var544;
                    var tmp41: Array<Single>;
                    tmp41 = gContent9.tmp;
                    var pos45: Int;
                    pos45 = gContent9.pos;
                    gContent9.pos = pos45 + 1;
                    tmp41[pos45] = (1 : Single);
                    var tmp42: Array<Single>;
                    tmp42 = gContent9.tmp;
                    var pos46: Int;
                    pos46 = gContent9.pos;
                    gContent9.pos = pos46 + 1;
                    tmp42[pos46] = (1 : Single);
                    var tmp43: Array<Single>;
                    tmp43 = gContent9.tmp;
                    var pos47: Int;
                    pos47 = gContent9.pos;
                    gContent9.pos = pos47 + 1;
                    var x10: Float;
                    x10 = gCol5.x;
                    var x11: Single;
                    x11 = gCol5.x;
                    tmp43[pos47] = x11;
                    var tmp44: Array<Single>;
                    tmp44 = gContent9.tmp;
                    var pos48: Int;
                    pos48 = gContent9.pos;
                    gContent9.pos = pos48 + 1;
                    var y10: Float;
                    y10 = gCol5.y;
                    var y11: Single;
                    y11 = gCol5.y;
                    tmp44[pos48] = y11;
                    var tmp45: Array<Single>;
                    tmp45 = gContent9.tmp;
                    var pos49: Int;
                    pos49 = gContent9.pos;
                    gContent9.pos = pos49 + 1;
                    var z10: Float;
                    z10 = gCol5.z;
                    var z11: Single;
                    z11 = gCol5.z;
                    tmp45[pos49] = z11;
                    var tmp46: Array<Single>;
                    tmp46 = gContent9.tmp;
                    var pos50: Int;
                    pos50 = gContent9.pos;
                    gContent9.pos = pos50 + 1;
                    var w10: Float;
                    w10 = gCol5.w;
                    var w11: Single;
                    w11 = gCol5.w;
                    tmp46[pos50] = w11;
                    var pos51: Int;
                    pos51 = gContent9.pos;
                    fromProj.index = (gContent9.pos >> 3) - 1;
                }
                var gContent10: LightGraphicsContent;
                gContent10 = g.content;
                var index12: Array<hl.UI16>;
                index12 = gContent10.index;
                var ipos6: Int;
                ipos6 = gContent10.ipos;
                var var607: Int;
                var607 = ipos6;
                gContent10.ipos = ipos6 + 1;
                var index13: Int;
                index13 = fromProj.index;
                var index14: hl.UI16;
                index14 = fromProj.index;
                index12[ipos6] = index14;
                if (tmpPoint25.index < 0) {
                    var var618: Float;
                    if (absolute) {
                        var618 = tmpPoint25.x;
                    } else {
                        var center15: IPoint;
                        center15 = this.center;
                        var618 = tmpPoint25.x - this.center.x;
                    }
                    var var622: Float;
                    if (absolute) {
                        var622 = tmpPoint25.y;
                    } else {
                        var center16: IPoint;
                        center16 = this.center;
                        var622 = tmpPoint25.y - this.center.y;
                    }
                    var gContent11: LightGraphicsContent;
                    gContent11 = g.content;
                    var gCol6: h3d.Vector;
                    gCol6 = g.col;
                    var tmp47: Array<Single>;
                    tmp47 = gContent11.tmp;
                    var pos52: Int;
                    pos52 = gContent11.pos;
                    var var631: Int;
                    var631 = gContent11.pos + 8;
                    if (tmp47.length < var631) {
                        var var636: Single;
                        var636 = 0.0;
                        tmp47[var631 - 1] = var636;
                    }
                    var tmp48: Array<Single>;
                    tmp48 = gContent11.tmp;
                    var pos53: Int;
                    pos53 = gContent11.pos;
                    gContent11.pos = pos53 + 1;
                    var var648: Single;
                    var648 = var618;
                    tmp48[pos53] = var648;
                    var tmp49: Array<Single>;
                    tmp49 = gContent11.tmp;
                    var pos54: Int;
                    pos54 = gContent11.pos;
                    gContent11.pos = pos54 + 1;
                    var var656: Single;
                    var656 = var622;
                    tmp49[pos54] = var656;
                    var tmp50: Array<Single>;
                    tmp50 = gContent11.tmp;
                    var pos55: Int;
                    pos55 = gContent11.pos;
                    gContent11.pos = pos55 + 1;
                    tmp50[pos55] = (1 : Single);
                    var tmp51: Array<Single>;
                    tmp51 = gContent11.tmp;
                    var pos56: Int;
                    pos56 = gContent11.pos;
                    gContent11.pos = pos56 + 1;
                    tmp51[pos56] = (1 : Single);
                    var tmp52: Array<Single>;
                    tmp52 = gContent11.tmp;
                    var pos57: Int;
                    pos57 = gContent11.pos;
                    gContent11.pos = pos57 + 1;
                    var x12: Float;
                    x12 = gCol6.x;
                    var x13: Single;
                    x13 = gCol6.x;
                    tmp52[pos57] = x13;
                    var tmp53: Array<Single>;
                    tmp53 = gContent11.tmp;
                    var pos58: Int;
                    pos58 = gContent11.pos;
                    gContent11.pos = pos58 + 1;
                    var y12: Float;
                    y12 = gCol6.y;
                    var y13: Single;
                    y13 = gCol6.y;
                    tmp53[pos58] = y13;
                    var tmp54: Array<Single>;
                    tmp54 = gContent11.tmp;
                    var pos59: Int;
                    pos59 = gContent11.pos;
                    gContent11.pos = pos59 + 1;
                    var z12: Float;
                    z12 = gCol6.z;
                    var z13: Single;
                    z13 = gCol6.z;
                    tmp54[pos59] = z13;
                    var tmp55: Array<Single>;
                    tmp55 = gContent11.tmp;
                    var pos60: Int;
                    pos60 = gContent11.pos;
                    gContent11.pos = pos60 + 1;
                    var w12: Float;
                    w12 = gCol6.w;
                    var w13: Single;
                    w13 = gCol6.w;
                    tmp55[pos60] = w13;
                    var pos61: Int;
                    pos61 = gContent11.pos;
                    tmpPoint25.index = (gContent11.pos >> 3) - 1;
                }
                var gContent12: LightGraphicsContent;
                gContent12 = g.content;
                var index15: Array<hl.UI16>;
                index15 = gContent12.index;
                var ipos7: Int;
                ipos7 = gContent12.ipos;
                var var719: Int;
                var719 = ipos7;
                gContent12.ipos = ipos7 + 1;
                var index16: Int;
                index16 = tmpPoint25.index;
                var index17: hl.UI16;
                index17 = tmpPoint25.index;
                index15[ipos7] = index17;
            }
            var tmpPoint5: IPoint;
            tmpPoint5 = this.tmpPoint;
            var tmpPoint26: IPoint;
            tmpPoint26 = this.tmpPoint2;
            tmpPoint5.x = this.tmpPoint2.x;
            var tmpPoint27: IPoint;
            tmpPoint27 = this.tmpPoint2;
            tmpPoint5.y = this.tmpPoint2.y;
            var tmpPoint6: IPoint;
            tmpPoint6 = this.tmpPoint;
            var tmpPoint28: IPoint;
            tmpPoint28 = this.tmpPoint2;
            tmpPoint6.index = this.tmpPoint2.index;
        }
        var center17: IPoint = this.center;
        var tmpPoint7: IPoint = this.tmpPoint;
        if (center17.index < 0) {
            var var740: Float;
            if (absolute) {
                var740 = center17.x;
            } else {
                var740 = center17.x - this.center.x;
            }
            var var744: Float;
            if (absolute) {
                var744 = center17.y;
            } else {
                var744 = center17.y - this.center.y;
            }
            var gContent13: LightGraphicsContent = g.content;
            var gCol7: h3d.Vector = g.col;
            var tmp56: Array<Single> = gContent13.tmp;
            var var753: Int = gContent13.pos + 8;
            if (tmp56.length < var753) {
                var var758: Single;
                var758 = 0.0;
                tmp56[var753 - 1] = var758;
            }
            var tmp57: Array<Single> = gContent13.tmp;
            var pos62: Int = gContent13.pos;
            gContent13.pos = pos62 + 1;
            tmp57[pos62] = var740;
            var tmp58: Array<Single> = gContent13.tmp;
            var pos63: Int = gContent13.pos;
            gContent13.pos = pos63 + 1;
            tmp58[pos63] = var744;
            var tmp59: Array<Single> = gContent13.tmp;
            var pos64: Int = gContent13.pos;
            gContent13.pos = pos64 + 1;
            tmp59[pos64] = (1 : Single);
            var tmp60: Array<Single> = gContent13.tmp;
            var pos65: Int = gContent13.pos;
            gContent13.pos = pos65 + 1;
            tmp60[pos65] = (1 : Single);
            var tmp61: Array<Single> = gContent13.tmp;
            var pos66: Int = gContent13.pos;
            gContent13.pos = pos66 + 1;
            tmp61[pos66] = gCol7.x;
            var tmp62: Array<Single> = gContent13.tmp;
            var pos67: Int = gContent13.pos;
            gContent13.pos = pos67 + 1;
            tmp62[pos67] = gCol7.y;
            var tmp63: Array<Single> = gContent13.tmp;
            var pos68: Int = gContent13.pos;
            gContent13.pos = pos68 + 1;
            tmp63[pos68] = gCol7.z;
            var tmp64: Array<Single> = gContent13.tmp;
            var pos69: Int = gContent13.pos;
            gContent13.pos = pos69 + 1;
            tmp64[pos69] = gCol7.w;
            center17.index = (gContent13.pos >> 3) - 1;
        }
        var gContent14: LightGraphicsContent = g.content;
        var index18: Array<hl.UI16> = gContent14.index;
        var ipos8: Int = gContent14.ipos;
        gContent14.ipos = ipos8 + 1;
        index18[ipos8] = center17.index;
        if (tmpPoint7.index < 0) {
            var var852: Float;
            if (absolute) {
                var852 = tmpPoint7.x;
            } else {
                var852 = tmpPoint7.x - this.center.x;
            }
            var var856: Float;
            if (absolute) {
                var856 = tmpPoint7.y;
            } else {
                var856 = tmpPoint7.y - this.center.y;
            }
            var gContent15: LightGraphicsContent = g.content;
            var gCol8: h3d.Vector = g.col;
            var tmp65: Array<Single> = gContent15.tmp;
            var var865: Int = gContent15.pos + 8;
            if (tmp65.length < var865) {
                var var870: Single;
                var870 = 0.0;
                tmp65[var865 - 1] = var870;
            }
            var tmp66: Array<Single> = gContent15.tmp;
            var pos70: Int = gContent15.pos;
            gContent15.pos = pos70 + 1;
            tmp66[pos70] = var852;
            var tmp67: Array<Single> = gContent15.tmp;
            var pos71: Int = gContent15.pos;
            gContent15.pos = pos71 + 1;
            tmp67[pos71] = var856;
            var tmp68: Array<Single> = gContent15.tmp;
            var pos72: Int = gContent15.pos;
            gContent15.pos = pos72 + 1;
            tmp68[pos72] = (1 : Single);
            var tmp69: Array<Single> = gContent15.tmp;
            var pos73: Int = gContent15.pos;
            gContent15.pos = pos73 + 1;
            tmp69[pos73] = (1 : Single);
            var tmp70: Array<Single> = gContent15.tmp;
            var pos74: Int = gContent15.pos;
            gContent15.pos = pos74 + 1;
            tmp70[pos74] = gCol8.x;
            var tmp71: Array<Single> = gContent15.tmp;
            var pos75: Int = gContent15.pos;
            gContent15.pos = pos75 + 1;
            tmp71[pos75] = gCol8.y;
            var tmp72: Array<Single> = gContent15.tmp;
            var pos76: Int = gContent15.pos;
            gContent15.pos = pos76 + 1;
            tmp72[pos76] = gCol8.z;
            var tmp73: Array<Single> = gContent15.tmp;
            var pos77: Int = gContent15.pos;
            gContent15.pos = pos77 + 1;
            tmp73[pos77] = gCol8.w;
            tmpPoint7.index = (gContent15.pos >> 3) - 1;
        }
        var gContent16: LightGraphicsContent = g.content;
        var index19: Array<hl.UI16> = gContent16.index;
        var ipos9: Int = gContent16.ipos;
        gContent16.ipos = ipos9 + 1;
        index19[ipos9] = tmpPoint7.index;
        if (to.index < 0) {
            var var964: Float;
            if (absolute) {
                var964 = to.x;
            } else {
                var964 = to.x - this.center.x;
            }
            var var968: Float;
            if (absolute) {
                var968 = to.y;
            } else {
                var968 = to.y - this.center.y;
            }
            var gContent17: LightGraphicsContent = g.content;
            var gCol9: h3d.Vector = g.col;
            var tmp74: Array<Single> = gContent17.tmp;
            var var977: Int = gContent17.pos + 8;
            if (tmp74.length < var977) {
                var var982: Single;
                var982 = 0.0;
                tmp74[var977 - 1] = var982;
            }
            var tmp75: Array<Single> = gContent17.tmp;
            var pos78: Int = gContent17.pos;
            gContent17.pos = pos78 + 1;
            tmp75[pos78] = var964;
            var tmp76: Array<Single> = gContent17.tmp;
            var pos79: Int = gContent17.pos;
            gContent17.pos = pos79 + 1;
            tmp76[pos79] = var968;
            var tmp77: Array<Single> = gContent17.tmp;
            var pos80: Int = gContent17.pos;
            gContent17.pos = pos80 + 1;
            tmp77[pos80] = (1 : Single);
            var tmp78: Array<Single> = gContent17.tmp;
            var pos81: Int = gContent17.pos;
            gContent17.pos = pos81 + 1;
            tmp78[pos81] = (1 : Single);
            var tmp79: Array<Single> = gContent17.tmp;
            var pos82: Int = gContent17.pos;
            gContent17.pos = pos82 + 1;
            tmp79[pos82] = gCol9.x;
            var tmp80: Array<Single> = gContent17.tmp;
            var pos83: Int = gContent17.pos;
            gContent17.pos = pos83 + 1;
            tmp80[pos83] = gCol9.y;
            var tmp81: Array<Single> = gContent17.tmp;
            var pos84: Int = gContent17.pos;
            gContent17.pos = pos84 + 1;
            tmp81[pos84] = gCol9.z;
            var tmp82: Array<Single> = gContent17.tmp;
            var pos85: Int = gContent17.pos;
            gContent17.pos = pos85 + 1;
            tmp82[pos85] = gCol9.w;
            to.index = (gContent17.pos >> 3) - 1;
        }
        var gContent18: LightGraphicsContent = g.content;
        var index20: Array<hl.UI16> = gContent18.index;
        var ipos10: Int = gContent18.ipos;
        gContent18.ipos = ipos10 + 1;
        index20[ipos10] = to.index;
        if (to.hasProj) {
            var tmpPoint8: IPoint = this.tmpPoint;
            var toProj: Proj = to.proj;
            if (to.index < 0) {
                var var1079: Float;
                if (absolute) {
                    var1079 = to.x;
                } else {
                    var1079 = to.x - this.center.x;
                }
                var var1083: Float;
                if (absolute) {
                    var1083 = to.y;
                } else {
                    var1083 = to.y - this.center.y;
                }
                var gContent19: LightGraphicsContent;
                gContent19 = g.content;
                var gCol10: h3d.Vector;
                gCol10 = g.col;
                var tmp83: Array<Single>;
                tmp83 = gContent19.tmp;
                var var1092: Int;
                var1092 = gContent19.pos + 8;
                if (tmp83.length < var1092) {
                    var var1097: Single;
                    var1097 = 0.0;
                    tmp83[var1092 - 1] = var1097;
                }
                var tmp84: Array<Single>;
                tmp84 = gContent19.tmp;
                var pos86: Int;
                pos86 = gContent19.pos;
                gContent19.pos = pos86 + 1;
                tmp84[pos86] = var1079;
                var tmp85: Array<Single>;
                tmp85 = gContent19.tmp;
                var pos87: Int;
                pos87 = gContent19.pos;
                gContent19.pos = pos87 + 1;
                tmp85[pos87] = var1083;
                var tmp86: Array<Single>;
                tmp86 = gContent19.tmp;
                var pos88: Int;
                pos88 = gContent19.pos;
                gContent19.pos = pos88 + 1;
                tmp86[pos88] = (1 : Single);
                var tmp87: Array<Single>;
                tmp87 = gContent19.tmp;
                var pos89: Int;
                pos89 = gContent19.pos;
                gContent19.pos = pos89 + 1;
                tmp87[pos89] = (1 : Single);
                var tmp88: Array<Single>;
                tmp88 = gContent19.tmp;
                var pos90: Int;
                pos90 = gContent19.pos;
                gContent19.pos = pos90 + 1;
                tmp88[pos90] = gCol10.x;
                var tmp89: Array<Single>;
                tmp89 = gContent19.tmp;
                var pos91: Int;
                pos91 = gContent19.pos;
                gContent19.pos = pos91 + 1;
                tmp89[pos91] = gCol10.y;
                var tmp90: Array<Single>;
                tmp90 = gContent19.tmp;
                var pos92: Int;
                pos92 = gContent19.pos;
                gContent19.pos = pos92 + 1;
                tmp90[pos92] = gCol10.z;
                var tmp91: Array<Single>;
                tmp91 = gContent19.tmp;
                var pos93: Int;
                pos93 = gContent19.pos;
                gContent19.pos = pos93 + 1;
                tmp91[pos93] = gCol10.w;
                to.index = (gContent19.pos >> 3) - 1;
            }
            var gContent20: LightGraphicsContent = g.content;
            var index21: Array<hl.UI16> = gContent20.index;
            var ipos11: Int = gContent20.ipos;
            gContent20.ipos = ipos11 + 1;
            index21[ipos11] = to.index;
            if (tmpPoint8.index < 0) {
                var var1191: Float;
                if (absolute) {
                    var1191 = tmpPoint8.x;
                } else {
                    var1191 = tmpPoint8.x - this.center.x;
                }
                var var1195: Float;
                if (absolute) {
                    var1195 = tmpPoint8.y;
                } else {
                    var1195 = tmpPoint8.y - this.center.y;
                }
                var gContent21: LightGraphicsContent;
                gContent21 = g.content;
                var gCol11: h3d.Vector;
                gCol11 = g.col;
                var tmp92: Array<Single>;
                tmp92 = gContent21.tmp;
                var var1204: Int;
                var1204 = gContent21.pos + 8;
                if (tmp92.length < var1204) {
                    var var1209: Single;
                    var1209 = 0.0;
                    tmp92[var1204 - 1] = var1209;
                }
                var tmp93: Array<Single>;
                tmp93 = gContent21.tmp;
                var pos94: Int;
                pos94 = gContent21.pos;
                gContent21.pos = pos94 + 1;
                tmp93[pos94] = var1191;
                var tmp94: Array<Single>;
                tmp94 = gContent21.tmp;
                var pos95: Int;
                pos95 = gContent21.pos;
                gContent21.pos = pos95 + 1;
                tmp94[pos95] = var1195;
                var tmp95: Array<Single>;
                tmp95 = gContent21.tmp;
                var pos96: Int;
                pos96 = gContent21.pos;
                gContent21.pos = pos96 + 1;
                tmp95[pos96] = (1 : Single);
                var tmp96: Array<Single>;
                tmp96 = gContent21.tmp;
                var pos97: Int;
                pos97 = gContent21.pos;
                gContent21.pos = pos97 + 1;
                tmp96[pos97] = (1 : Single);
                var tmp97: Array<Single>;
                tmp97 = gContent21.tmp;
                var pos98: Int;
                pos98 = gContent21.pos;
                gContent21.pos = pos98 + 1;
                tmp97[pos98] = gCol11.x;
                var tmp98: Array<Single>;
                tmp98 = gContent21.tmp;
                var pos99: Int;
                pos99 = gContent21.pos;
                gContent21.pos = pos99 + 1;
                tmp98[pos99] = gCol11.y;
                var tmp99: Array<Single>;
                tmp99 = gContent21.tmp;
                var pos100: Int;
                pos100 = gContent21.pos;
                gContent21.pos = pos100 + 1;
                tmp99[pos100] = gCol11.z;
                var tmp100: Array<Single>;
                tmp100 = gContent21.tmp;
                var pos101: Int;
                pos101 = gContent21.pos;
                gContent21.pos = pos101 + 1;
                tmp100[pos101] = gCol11.w;
                tmpPoint8.index = (gContent21.pos >> 3) - 1;
            }
            var gContent22: LightGraphicsContent = g.content;
            var index22: Array<hl.UI16> = gContent22.index;
            var ipos12: Int = gContent22.ipos;
            gContent22.ipos = ipos12 + 1;
            index22[ipos12] = tmpPoint8.index;
            if (toProj.index < 0) {
                var var1303: Float;
                if (absolute) {
                    var1303 = toProj.x;
                } else {
                    var1303 = toProj.x - this.center.x;
                }
                var var1307: Float;
                if (absolute) {
                    var1307 = toProj.y;
                } else {
                    var1307 = toProj.y - this.center.y;
                }
                var gContent23: LightGraphicsContent;
                gContent23 = g.content;
                var gCol12: h3d.Vector;
                gCol12 = g.col;
                var tmp101: Array<Single>;
                tmp101 = gContent23.tmp;
                var var1316: Int;
                var1316 = gContent23.pos + 8;
                if (tmp101.length < var1316) {
                    var var1321: Single;
                    var1321 = 0.0;
                    tmp101[var1316 - 1] = var1321;
                }
                var tmp102: Array<Single>;
                tmp102 = gContent23.tmp;
                var pos102: Int;
                pos102 = gContent23.pos;
                gContent23.pos = pos102 + 1;
                tmp102[pos102] = var1303;
                var tmp103: Array<Single>;
                tmp103 = gContent23.tmp;
                var pos103: Int;
                pos103 = gContent23.pos;
                gContent23.pos = pos103 + 1;
                tmp103[pos103] = var1307;
                var tmp104: Array<Single>;
                tmp104 = gContent23.tmp;
                var pos104: Int;
                pos104 = gContent23.pos;
                gContent23.pos = pos104 + 1;
                tmp104[pos104] = (1 : Single);
                var tmp105: Array<Single>;
                tmp105 = gContent23.tmp;
                var pos105: Int;
                pos105 = gContent23.pos;
                gContent23.pos = pos105 + 1;
                tmp105[pos105] = (1 : Single);
                var tmp106: Array<Single>;
                tmp106 = gContent23.tmp;
                var pos106: Int;
                pos106 = gContent23.pos;
                gContent23.pos = pos106 + 1;
                tmp106[pos106] = gCol12.x;
                var tmp107: Array<Single>;
                tmp107 = gContent23.tmp;
                var pos107: Int;
                pos107 = gContent23.pos;
                gContent23.pos = pos107 + 1;
                tmp107[pos107] = gCol12.y;
                var tmp108: Array<Single>;
                tmp108 = gContent23.tmp;
                var pos108: Int;
                pos108 = gContent23.pos;
                gContent23.pos = pos108 + 1;
                tmp108[pos108] = gCol12.z;
                var tmp109: Array<Single>;
                tmp109 = gContent23.tmp;
                var pos109: Int;
                pos109 = gContent23.pos;
                gContent23.pos = pos109 + 1;
                tmp109[pos109] = gCol12.w;
                toProj.index = (gContent23.pos >> 3) - 1;
            }
            var gContent24: LightGraphicsContent = g.content;
            var index23: Array<hl.UI16> = gContent24.index;
            var ipos13: Int = gContent24.ipos;
            gContent24.ipos = ipos13 + 1;
            index23[ipos13] = toProj.index;
        }
        return true;
    }

    public function sortAndRemoveDuplicateEdges(edges: Edge): Edge {
        var head: Edge = edges;
        var cmp: (Edge, Edge) -> Int = Visibility.compareEdge;
        if (edges == null) {
            edges = null;
        } else {
            var width: Int = 1;
            var left: Int = 0;
            var right: Int = 0;
            while (true) {
                var cur: Edge = head;
                head = null;
                var tail: Edge = null;
                var count: Int = 0;
                while (cur != null) {
                    count++;
                    var rightNode: Edge = cur;
                    left = 0;
                    var i: Int = 0;
                    while (i < width) {
                        i++;
                        left++;
                        rightNode = rightNode.next;
                        if (rightNode == null) {
                            break;
                        }
                    }
                    right = width;
                    while (left > 0 || right > 0 && rightNode != null) {
                        var pick: Edge;
                        if (left == 0) {
                            pick = rightNode;
                            rightNode = rightNode.next;
                            right--;
                        } else {
                            if (right != 0 && rightNode != null && cmp(cur, rightNode) > 0) {
                                pick = rightNode;
                                rightNode = rightNode.next;
                                right--;
                            } else {
                                pick = cur;
                                cur = cur.next;
                                left--;
                            }
                        }
                        if (tail != null) {
                            tail.next = pick;
                        } else {
                            head = pick;
                        }
                        tail = pick;
                    }
                    cur = rightNode;
                }
                tail.next = null;
                if (count <= 1) {
                    break;
                }
                width *= 2;
            }
            edges = head;
        }
        var e: Edge = edges;
        while (e != null) {
            var amin: Float = Math.POSITIVE_INFINITY;
            var amax: Float = 0.0;
            var eX: Float = e.x;
            var ldx: Float = e.x - this.center.x;
            var eY: Float = e.y;
            var ldy: Float = e.y - this.center.y;
            var next: Edge = e.next;
            e.next = null;
            e.nextWall = null;
            e.hasProj = true;
            e.index = -1;
            var eProj: Proj = e.proj;
            e.proj.index = -1;
            var overlaps: Bool = false;
            var other: Edge;
            var angle: Float;
            while (next != null) {
                if (next.x != e.x || next.y != e.y) {
                    break;
                }
                if (next.wall.e1 == next) {
                    other = next.wall.e2;
                } else {
                    other = next.wall.e1;
                }
                angle = Visibility.getAngleBetween(ldx, ldy, e.x - other.x, e.y - other.y);
                if (angle < amin) {
                    amin = angle;
                    e.nextWall = next.wall;
                }
                if (amax < angle) {
                    amax = angle;
                    e.nextWall = next.wall;
                }
                var var70: Bool = e.begin || next.begin;
                e.begin = var70;
                var nextNext: Edge = next.next;
                next = next.next;
                overlaps = true;
            }
            if (e.onCircle) {
                e.hasProj = false;
            } else {
                if (overlaps) {
                    if (e.wall.e1 == e) {
                        other = e.wall.e2;
                    } else {
                        other = e.wall.e1;
                    }
                    angle = Visibility.getAngleBetween(ldx, ldy, e.x - other.x, e.y - other.y);
                    var min2: Float;
                    min2 = Math.min(amin, angle);
                    amin = min2;
                    var max2: Float;
                    max2 = Math.max(amax, angle);
                    amax = max2;
                    if (amin < Math.PI && Math.PI < amax) {
                        e.hasProj = false;
                    }
                }
            }
            e.next = next;
            e = next;
        }
        return edges;
    }

    public function projectAndRemoveOccludedEdges(edges: Edge, walls: Wall): Edge {
        var rangeSq: Float = this.range * this.range;
        var e: Edge = edges;
        var last: Edge = null;
        edges = null;
        while (e != null) {
            var tmpRay2: h2d.col.Ray = this.tmpRay;
            var center2: IPoint = this.center;
            tmpRay2.x = center2.x;
            tmpRay2.y = center2.y;
            tmpRay2.dx = e.x - tmpRay2.x;
            tmpRay2.dy = e.y - tmpRay2.y;
            var skip: Bool;
            skip = false;
            var projFound: Bool = false;
            var closestInterDsq: Float = Math.POSITIVE_INFINITY;
            var eDir: Int = Visibility.getEdgeDir(e);
            var w: Wall = walls;
            while (w != null) {
                var var21: Bool;
                if (w == null) {
                    var21 = false;
                } else {
                    var21 = e.wall == w || e.nextWall == w;
                }
                if (var21) {
                    w = w.next;
                } else {
                    var tmpRay3: h2d.col.Ray = this.tmpRay;
                    var tmpPoint2: IPoint = this.tmpPoint;
                    var var11: h2d.col.Point = tmpPoint2;
                    var inter: h2d.col.Point;
                    if ((tmpRay3.dx * (w.y - tmpRay3.y) - tmpRay3.dy * (w.x - tmpRay3.x)) * (tmpRay3.dx * (w.y + w.dy - tmpRay3.y) - tmpRay3.dy * (w.x + w.dx - tmpRay3.x)) > 0.0) {
                        inter = null;
                    } else {
                        var var87: Float;
                        var87 = (tmpRay3.dx * (w.y - tmpRay3.y) - tmpRay3.dy * (w.x - tmpRay3.x)) / (tmpRay3.dy * w.dx - tmpRay3.dx * w.dy);
                        if (!(var87 < 0.0) && !(1.0 < var87)) {
                            if (tmpPoint2 == null) {
                                var11 = new h2d.col.Point();
                            }
                            var11.x = w.x + var87 * w.dx;
                            var11.y = w.y + var87 * w.dy;
                            inter = var11;
                        } else {
                            inter = null;
                        }
                    }
                    if (inter != null && !((inter.x - this.tmpRay.x) * this.tmpRay.dx < 0.0) && !((inter.y - this.tmpRay.y) * this.tmpRay.dy < 0.0)) {
                        var center3: IPoint;
                        center3 = this.center;
                        var var119: Float;
                        var119 = inter.x - center3.x;
                        var var122: Float;
                        var122 = inter.y - center3.y;
                        var interDsq: Float;
                        interDsq = var119 * var119 + var122 * var122;
                        if (interDsq < e.distSq) {
                            skip = true;
                            break;
                        }
                        if (e.hasProj) {
                            if (eDir != 0 && Visibility.isSameDir(eDir, Visibility.getDir(inter, w))) {
                                var wNext: Wall;
                                wNext = w.next;
                                w = w.next;
                                continue;
                            }
                            var onCircle: Bool;
                            onCircle = false;
                            if (rangeSq < interDsq) {
                                var interX: Float;
                                interX = inter.x;
                                var centerX: Float;
                                centerX = this.center.x;
                                inter.x = interX - centerX;
                                var interY: Float;
                                interY = inter.y;
                                var centerY: Float;
                                centerY = this.center.y;
                                inter.y = interY - centerY;
                                inter.normalize();
                                var range2: Float;
                                range2 = this.range;
                                inter.x *= range2;
                                inter.y *= range2;
                                var interX2: Float;
                                interX2 = inter.x;
                                var centerX2: Float;
                                centerX2 = this.center.x;
                                inter.x = interX2 + centerX2;
                                var interY2: Float;
                                interY2 = inter.y;
                                var centerY2: Float;
                                centerY2 = this.center.y;
                                inter.y = interY2 + centerY2;
                                interDsq = rangeSq;
                                onCircle = true;
                            }
                            if (interDsq < closestInterDsq) {
                                closestInterDsq = interDsq;
                                var eProj: Proj;
                                eProj = e.proj;
                                eProj.x = inter.x;
                                eProj.y = inter.y;
                                e.proj.wall = (onCircle ? null : w);
                                projFound = true;
                            }
                        }
                        w = w.next;
                    } else {
                        w = w.next;
                    }
                }
            }
            if (skip) {
                e = e.next;
            } else {
                if (e.hasProj && !projFound) {
                    e.proj.wall = null;
                    var eProj2: Proj;
                    eProj2 = e.proj;
                    var eX: Float;
                    eX = e.x;
                    var centerX3: Float;
                    centerX3 = this.center.x;
                    eProj2.x = eX - centerX3;
                    var eY: Float;
                    eY = e.y;
                    var centerY3: Float;
                    centerY3 = this.center.y;
                    eProj2.y = eY - centerY3;
                    e.proj.normalize();
                    var eProj3: Proj;
                    eProj3 = e.proj;
                    var range3: Float;
                    range3 = this.range;
                    eProj3.x *= range3;
                    eProj3.y *= range3;
                    var eProj4: Proj;
                    eProj4 = e.proj;
                    var projX: Float;
                    projX = e.proj.x;
                    var centerX4: Float;
                    centerX4 = this.center.x;
                    eProj4.x = projX + centerX4;
                    var projY: Float;
                    projY = e.proj.y;
                    var centerY4: Float;
                    centerY4 = this.center.y;
                    eProj4.y = projY + centerY4;
                }
                var next: Edge = e.next;
                e.next = null;
                if (last == null) {
                    edges = e;
                } else {
                    last.next = e;
                }
                last = e;
                e = next;
            }
        }
        return edges;
    }
}

@:native("light._Visibility.IPoint")
class IPoint extends h2d.col.Point {
    public var index: Int;

    public function new(x: Float = 0.0, y: Float = 0.0) {
        super(x, y);
    }
}

@:native("light._Visibility.Proj")
class Proj extends IPoint {
    public var wall: Wall;

    public function new(x: Float = 0.0, y: Float = 0.0) {
        super(x, y);
    }
}

@:native("light._Visibility.Edge")
class Edge extends IPoint {
    public var next: Edge;
    public var wall: Wall;
    public var nextWall: Wall;
    public var angle: Float;
    public var onCircle: Bool;
    public var distSq: Float;
    public var proj: Proj;
    public var hasProj: Bool;
    public var begin: Bool;

    public function new(w: Wall) {
        this.angle = 0.0;
        super();
        this.wall = w;
        this.proj = new Proj();
    }
}

class Wall extends h2d.col.Segment {
    public static var ID: Int = 0;

    public var mask: Int;
    public var id: Int;
    public var e1: Edge;
    public var e2: Edge;
    public var changed: Bool;
    public var deleted: Bool;
    public var next: Wall;

    public function new(p1: h2d.col.Point, p2: h2d.col.Point) {
        super(p1, p2);
        this.e1 = new Edge(this);
        this.e2 = new Edge(this);
        this.id = Wall.ID++;
        this.mask = -1;
        this.changed = true;
    }

    public static function clampInCircle(center: h2d.col.Point, radius: Float, p1: Edge, p2: Edge): Void {
        var dx: Float = p2.x - p1.x;
        var dy: Float = p2.y - p1.y;
        var A: Float = dx * dx + dy * dy;
        var B: Float = 2.0 * (dx * (p1.x - center.x) + dy * (p1.y - center.y));
        var C: Float = (p1.x - center.x) * (p1.x - center.x) + (p1.y - center.y) * (p1.y - center.y) - radius * radius;
        var det: Float = B * B - 4.0 * A * C;
        if (A < 1e-07 || det <= 0.0) {
            return;
        }
        var sqrtDet: Float = Math.sqrt(det);
        var rsqr: Float = radius * radius;
        var x: Float = p1.x;
        var y: Float = p1.y;
        p1.onCircle = p2.onCircle = false;
        var var53: Float = p1.x - center.x;
        var var55: Float = p1.y - center.y;
        var t: Float;
        if (rsqr < var53 * var53 + var55 * var55) {
            t = (-B - sqrtDet) / (2.0 * A);
            p1.x = x + t * dx;
            p1.y = y + t * dy;
            p1.onCircle = true;
        }
        var var68: Float = p2.x - center.x;
        var var71: Float = p2.y - center.y;
        if (rsqr < var68 * var68 + var71 * var71) {
            t = (-B + sqrtDet) / (2.0 * A);
            p2.x = x + t * dx;
            p2.y = y + t * dy;
            p2.onCircle = true;
        }
    }

    public function setValues(x1: Float, y1: Float, x2: Float, y2: Float): Void {
        this.x = x1;
        this.y = y1;
        this.dx = x2 - x1;
        this.dy = y2 - y1;
        this.lenSq = this.dx * this.dx + this.dy * this.dy;
        this.invLenSq = 1.0 / this.lenSq;
        this.changed = true;
    }

    public function updateEdges(center: h2d.col.Point, range: Float): Bool {
        var e12: Edge = this.e1;
        e12.x = this.x;
        e12.y = this.y;
        var e22: Edge = this.e2;
        e22.x = this.x + this.dx;
        e22.y = this.y + this.dy;
        Wall.clampInCircle(center, range, this.e1, this.e2);
        this.e1.angle = Math.atan2(this.e1.y - center.y, this.e1.x - center.x);
        this.e2.angle = Math.atan2(this.e2.y - center.y, this.e2.x - center.x);
        var e13: Edge = this.e1;
        var var48: Float = e13.x - center.x;
        var var51: Float = e13.y - center.y;
        this.e1.distSq = var48 * var48 + var51 * var51;
        var e23: Edge = this.e2;
        var var58: Float = e23.x - center.x;
        var var60: Float = e23.y - center.y;
        this.e2.distSq = var58 * var58 + var60 * var60;
        var dAngle: Float = this.e2.angle - this.e1.angle;
        if (-Math.PI >= dAngle) {
            dAngle += 2.0 * Math.PI;
        }
        if (Math.PI < dAngle) {
            dAngle -= 2.0 * Math.PI;
        }
        this.e1.begin = dAngle > 0.0;
        var e24: Edge = this.e2;
        var e1Begin: Bool = this.e1.begin;
        e24.begin = !e1Begin;
        return this.e1.angle != this.e2.angle;
    }
}

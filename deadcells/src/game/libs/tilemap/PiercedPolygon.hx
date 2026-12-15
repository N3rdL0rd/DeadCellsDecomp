// This file has been completely decompiled.
package libs.tilemap;

import libs.tilemap.Data.RayIntersection;
import libs.tilemap.Data.Selector;
import libs.tilemap.Parser;
import libs.tilemap.Polygon;
import libs.tilemap.Ray;
import libs.tilemap.Rectangle;
import libs.tilemap.Segment;
import libs.tilemap.SplitMode;
import libs.tilemap.Vertex;

class PiercedPolygon {
    public static var HDIAG_START_MATRIX: Array<Bool>;
    public static var HDIAG_END_MATRIX: Array<Bool>;
    public static var VDIAG_START_MATRIX: Array<Bool>;
    public static var VDIAG_END_MATRIX: Array<Bool>;

    public var shape: Polygon;
    public var holes: Array<Polygon>;

    public function new(shape: Polygon, holes: Array<Polygon>) {
        var var3: Array<Polygon>;
        this.shape = shape;
        if (holes == null) {
            var3 = ([] : Array<Polygon>);
        } else {
            var3 = holes;
        }
        this.holes = var3;
    }

    public static function initDiagMatrices(): Void {
        var o: Bool = false;
        var x: Bool = true;
        PiercedPolygon.HDIAG_START_MATRIX = [o, o, o, o, o, o, o, x, o, o, o, o, o, o, x, o];
        PiercedPolygon.HDIAG_END_MATRIX = [o, o, o, o, o, o, o, o, o, o, o, x, o, x, o, o];
        PiercedPolygon.VDIAG_START_MATRIX = [o, o, o, o, o, o, o, o, o, o, o, o, o, x, x, o];
        PiercedPolygon.VDIAG_END_MATRIX = [o, o, o, o, o, o, o, x, o, o, o, x, o, o, o, o];
    }

    public function iterator(): PiercedPolygonIterator {
        return new PiercedPolygonIterator(this);
    }

    public function getVertices(): Array<Vertex> {
        var var1: Array<Vertex> = ([] : Array<Vertex>);
        var p: PiercedPolygonIterator = this.iterator();
        while (p.hasNext()) {
            var p1: Polygon = p.next();
            for (v in p1.vertices) {
                var1.push(v);
            }
        }
        return var1;
    }

    public function getEdges(): Array<Segment> {
        var var1: Array<Segment> = ([] : Array<Segment>);
        var p: PiercedPolygonIterator = this.iterator();
        while (p.hasNext()) {
            var p1: Polygon = p.next();
            for (e in p1.getEdges()) {
                var1.push(e);
            }
        }
        return var1;
    }

    public function getDiagonals(): Array<Segment> {
        var var18: Array<Bool>;
        var sample2: Int;
        var var22: Array<Bool>;
        var sample3: Int;
        var var24: ((Dynamic, Dynamic) -> Int);
        var var74: ((Dynamic, Dynamic) -> Int);
        var var76: ((Dynamic, Dynamic) -> Int);
        var vEndsLength: Int;
        var vEnd: Vertex;
        var valid: Bool;
        var edges1Length: Int;
        var edge: Segment;
        var var140: Array<Bool>;
        var sample4: Int;
        var var159: Array<Bool>;
        var sample5: Int;
        var var167: ((Dynamic, Dynamic) -> Int);
        var var169: ((Dynamic, Dynamic) -> Int);
        var var171: ((Dynamic, Dynamic) -> Int);
        var vEndsLength2: Int;
        var edgesLength: Int;
        if (PiercedPolygon.HDIAG_START_MATRIX == null) {
            PiercedPolygon.initDiagMatrices();
        }
        var diags: Array<Segment> = new Array();
        var verts: Array<Vertex> = this.getVertices();
        var edges: Array<Segment> = this.getEdges();
        var var6: Array<Segment> = ([] : Array<Segment>);
        for (var14 in edges) {
            if (var14.a.x == var14.b.x) {
                var6.push(var14);
            }
        }
        var edges1: Array<Segment> = var6;
        var var13: Array<Vertex> = ([] : Array<Vertex>);
        for (var48 in verts) {
            if (PiercedPolygon.HDIAG_START_MATRIX[var48.sample]) {
                var13.push(var48);
            }
        }
        var vStarts: Array<Vertex> = var13;
        var var60: Array<Vertex> = ([] : Array<Vertex>);
        for (var64 in verts) {
            if (PiercedPolygon.HDIAG_END_MATRIX[var64.sample]) {
                var60.push(var64);
            }
        }
        var vEnds: Array<Vertex> = var60;
        edges1.sort(Segment.xMinSort);
        vStarts.sort(Vertex.xSort);
        vEnds.sort(Vertex.xSort);
        var iEnds: Int = 0;
        var iEdges: Int = 0;
        var vStart: Vertex = null;
        for (vStart_it in vStarts) {
            vStart = vStart_it;
            while (iEnds < vEnds.length) {
                if (vStart.x < vEnds[iEnds].x) {
                    break;
                }
                iEnds++;
            }
            while (iEdges < edges1.length) {
                if (vStart.x < edges1[iEdges].a.x) {
                    break;
                }
                iEdges++;
            }
            for (i in iEnds...vEnds.length) {
                vEnd = vEnds[i];
                if (vEnd.y != vStart.y) {
                    continue;
                }
                valid = true;
                for (j in iEdges...edges1.length) {
                    edge = edges1[j];
                    if (edge.a.x >= vEnd.x) {
                        break;
                    }
                    if (edge.a.y < vEnd.y && vEnd.y < edge.b.y) {
                        valid = false;
                        break;
                    }
                }
                if (valid) {
                    diags.push(new Segment(vStart, vEnd));
                }
                break;
            }
        }
        var var115: Array<Segment> = ([] : Array<Segment>);
        for (var120 in edges) {
            if (var120.a.y == var120.b.y) {
                var115.push(var120);
            }
        }
        edges = var115;
        var var131: Array<Vertex> = ([] : Array<Vertex>);
        for (var136 in verts) {
            if (PiercedPolygon.VDIAG_START_MATRIX[var136.sample]) {
                var131.push(var136);
            }
        }
        vStarts = var131;
        var var150: Array<Vertex> = ([] : Array<Vertex>);
        for (var155 in verts) {
            if (PiercedPolygon.VDIAG_END_MATRIX[var155.sample]) {
                var150.push(var155);
            }
        }
        vEnds = var150;
        edges.sort(Segment.yMinSort);
        vStarts.sort(Vertex.ySort);
        vEnds.sort(Vertex.ySort);
        iEnds = 0;
        iEdges = 0;
        for (vStart in vStarts) {
            while (iEnds < vEnds.length) {
                if (vStart.y < vEnds[iEnds].y) {
                    break;
                }
                iEnds++;
            }
            while (iEdges < edges.length) {
                if (vStart.y < edges[iEdges].a.y) {
                    break;
                }
                iEdges++;
            }
            for (i in iEnds...vEnds.length) {
                vEnd = vEnds[i];
                if (vEnd.x != vStart.x) {
                    continue;
                }
                valid = true;
                for (j in iEdges...edges.length) {
                    edge = edges[j];
                    if (edge.a.y >= vEnd.y) {
                        break;
                    }
                    if (edge.a.x < vEnd.x && vEnd.x < edge.b.x) {
                        valid = false;
                        break;
                    }
                }
                if (valid) {
                    diags.push(new Segment(vStart, vEnd));
                }
                break;
            }
        }
        return diags;
    }

    public function getCoveringRectangles(parser: Parser, s: Selector, mode: SplitMode): Array<Rectangle> {
        var var13: Array<Null<Bool>>;
        var sample2: Int;
        var var18: Bool;
        var vSample: Int;
        var var92: Int;
        var var102: Int;
        var var112: Int;
        var var122: Int;
        var var132: Int;
        var var142: Int;
        var var152: Int;
        var var162: Int;
        var hInter: RayIntersection;
        var vInter: RayIntersection;
        var var32: RayIntersection;
        var inter: RayIntersection = cast null;
        var toVert: Vertex;
        var interX2: Int;
        var interY2: Int;
        var interX: Int;
        var interY: Int;
        var var36: Int;
        var var196: Int;
        var sOutsideVal: Int;
        var var39: Int;
        var var209: Int;
        var var210: Int;
        var var225: Bool;
        var var226: Int;
        var var227: Int;
        var sOutsideVal2: Int;
        var var48: Int;
        var var243: Int;
        var var245: Int;
        var var260: Bool;
        var var263: Int;
        var sOutsideVal3: Int;
        var var266: Int;
        var var280: Int;
        var var282: Int;
        var var297: Bool;
        var var300: Int;
        var var302: Int;
        var sOutsideVal4: Int;
        var var57: Int;
        var var318: Int;
        var var320: Int;
        var newSeg: Segment;
        var segs: Array<Segment> = this.getEdges();
        var var6: Array<Vertex> = ([] : Array<Vertex>);
        for (var14 in this.getVertices()) {
            var13 = cast Vertex.CONCAVE_MATRIX;
            sample2 = var14.sample;
            var18 = var13[var14.sample];
            if (var18) {
                var6.push(var14);
            }
        }
        var verts: Array<Vertex> = var6;
        if (mode == SplitMode.MinRects) {
            var diags: Array<Segment> = this.getDiagonals();
            diags = Segment.getMaximumIndependentSet(diags);
            segs = cast segs.concat(diags);
            for (d in diags) {
                verts.remove(d.a);
                var18 = verts.remove(d.b);
            }
        }
        var hRay: Ray = new Ray();
        var vRay: Ray = new Ray();
        for (v in verts) {
            hRay.x = vRay.x = v.x;
            hRay.y = vRay.y = v.y;
            vSample = v.sample;
            switch (vSample) {
                case 7:
                    var92 = 1;
                    switch (1) {
                        case 0:
                            hRay.dx = 0;
                            hRay.dy = -1;
                        case 1:
                            hRay.dx = 1;
                            hRay.dy = 0;
                        case 2:
                            hRay.dx = 0;
                            hRay.dy = 1;
                        case 3:
                            hRay.dx = -1;
                            hRay.dy = 0;
                        default:
                            throw "wrong direction";
                    }
                    hRay.dir = 1;
                    var102 = 0;
                    switch (0) {
                        case 0:
                            vRay.dx = 0;
                            vRay.dy = -1;
                        case 1:
                            vRay.dx = 1;
                            vRay.dy = 0;
                        case 2:
                            vRay.dx = 0;
                            vRay.dy = 1;
                        case 3:
                            vRay.dx = -1;
                            vRay.dy = 0;
                        default:
                            throw "wrong direction";
                    }
                    vRay.dir = 0;
                case 11:
                    var112 = 3;
                    switch (3) {
                        case 0:
                            hRay.dx = 0;
                            hRay.dy = -1;
                        case 1:
                            hRay.dx = 1;
                            hRay.dy = 0;
                        case 2:
                            hRay.dx = 0;
                            hRay.dy = 1;
                        case 3:
                            hRay.dx = -1;
                            hRay.dy = 0;
                        default:
                            throw "wrong direction";
                    }
                    hRay.dir = 3;
                    var122 = 0;
                    switch (0) {
                        case 0:
                            vRay.dx = 0;
                            vRay.dy = -1;
                        case 1:
                            vRay.dx = 1;
                            vRay.dy = 0;
                        case 2:
                            vRay.dx = 0;
                            vRay.dy = 1;
                        case 3:
                            vRay.dx = -1;
                            vRay.dy = 0;
                        default:
                            throw "wrong direction";
                    }
                    vRay.dir = 0;
                case 13:
                    var132 = 3;
                    switch (3) {
                        case 0:
                            hRay.dx = 0;
                            hRay.dy = -1;
                        case 1:
                            hRay.dx = 1;
                            hRay.dy = 0;
                        case 2:
                            hRay.dx = 0;
                            hRay.dy = 1;
                        case 3:
                            hRay.dx = -1;
                            hRay.dy = 0;
                        default:
                            throw "wrong direction";
                    }
                    hRay.dir = 3;
                    var142 = 2;
                    switch (2) {
                        case 0:
                            vRay.dx = 0;
                            vRay.dy = -1;
                        case 1:
                            vRay.dx = 1;
                            vRay.dy = 0;
                        case 2:
                            vRay.dx = 0;
                            vRay.dy = 1;
                        case 3:
                            vRay.dx = -1;
                            vRay.dy = 0;
                        default:
                            throw "wrong direction";
                    }
                    vRay.dir = 2;
                case 14:
                    var152 = 1;
                    switch (1) {
                        case 0:
                            hRay.dx = 0;
                            hRay.dy = -1;
                        case 1:
                            hRay.dx = 1;
                            hRay.dy = 0;
                        case 2:
                            hRay.dx = 0;
                            hRay.dy = 1;
                        case 3:
                            hRay.dx = -1;
                            hRay.dy = 0;
                        default:
                            throw "wrong direction";
                    }
                    hRay.dir = 1;
                    var162 = 2;
                    switch (2) {
                        case 0:
                            vRay.dx = 0;
                            vRay.dy = -1;
                        case 1:
                            vRay.dx = 1;
                            vRay.dy = 0;
                        case 2:
                            vRay.dx = 0;
                            vRay.dy = 1;
                        case 3:
                            vRay.dx = -1;
                            vRay.dy = 0;
                        default:
                            throw "wrong direction";
                    }
                    vRay.dir = 2;
                default:
                    throw "non concave vertex";
            }
            switch (mode) {
                case MinRects:
                    hInter = hRay.rayCast(segs);
                    vInter = vRay.rayCast(segs);
                    if (hInter.dist < vInter.dist) {
                        var32 = hInter;
                    } else {
                        var32 = vInter;
                    }
                    inter = var32;
                case Vertical:
                    inter = vRay.rayCast(segs);
                case Horizontal:
                    inter = hRay.rayCast(segs);
            }
            toVert = null;
            if (inter.x == inter.seg.a.x && inter.y == inter.seg.a.y) {
                toVert = inter.seg.a;
            } else {
                if (inter.x == inter.seg.b.x && inter.y == inter.seg.b.y) {
                    toVert = inter.seg.b;
                } else {
                    interX2 = inter.x;
                    interY2 = inter.y;
                    interX = inter.x;
                    interY = inter.y;
                    var36 = interX - 1;
                    var196 = interY - 1;
                    var39 = (var36 >= 0 && var36 < parser.wid && var196 >= 0 && var196 < parser.hei) ? parser.grid[var196 * parser.wid + var36] : s.outsideVal;
                    if (s.earlyFilter != null && !s.earlyFilter(var39)) {
                        var18 = false;
                    } else {
                        var39 = var39 & s.mask;
                        switch (s.test) {
                            case Always:
                                var18 = true;
                            case Never:
                                var18 = false;
                            case Equal:
                                var18 = var39 == s.ref;
                            case NotEqual:
                                var18 = var39 != s.ref;
                            case Greater:
                                var18 = var39 > s.ref;
                            case GreaterEqual:
                                var18 = var39 >= s.ref;
                            case Less:
                                var18 = var39 < s.ref;
                            case LessEqual:
                                var18 = var39 <= s.ref;
                        }
                    }
                    var225 = var18;
                    var226 = (var18 ? 1 : 0);
                    var227 = interY - 1;
                    var48 = (interX >= 0 && interX < parser.wid && var227 >= 0 && var227 < parser.hei) ? parser.grid[var227 * parser.wid + interX] : s.outsideVal;
                    if (s.earlyFilter != null && !s.earlyFilter(var48)) {
                        var225 = false;
                    } else {
                        var48 = var48 & s.mask;
                        switch (s.test) {
                            case Always:
                                var225 = true;
                            case Never:
                                var225 = false;
                            case Equal:
                                var225 = var48 == s.ref;
                            case NotEqual:
                                var225 = var48 != s.ref;
                            case Greater:
                                var225 = var48 > s.ref;
                            case GreaterEqual:
                                var225 = var48 >= s.ref;
                            case Less:
                                var225 = var48 < s.ref;
                            case LessEqual:
                                var225 = var48 <= s.ref;
                        }
                    }
                    var260 = var225;
                    var263 = var226 | (var225 ? 1 : 0) << 1;
                    var266 = (interX >= 0 && interX < parser.wid && interY >= 0 && interY < parser.hei) ? parser.grid[interY * parser.wid + interX] : s.outsideVal;
                    if (s.earlyFilter != null && !s.earlyFilter(var266)) {
                        var260 = false;
                    } else {
                        var266 = var266 & s.mask;
                        switch (s.test) {
                            case Always:
                                var260 = true;
                            case Never:
                                var260 = false;
                            case Equal:
                                var260 = var266 == s.ref;
                            case NotEqual:
                                var260 = var266 != s.ref;
                            case Greater:
                                var260 = var266 > s.ref;
                            case GreaterEqual:
                                var260 = var266 >= s.ref;
                            case Less:
                                var260 = var266 < s.ref;
                            case LessEqual:
                                var260 = var266 <= s.ref;
                        }
                    }
                    var297 = var260;
                    var300 = var263 | (var260 ? 1 : 0) << 2;
                    var302 = interX - 1;
                    var57 = (var302 >= 0 && var302 < parser.wid && interY >= 0 && interY < parser.hei) ? parser.grid[interY * parser.wid + var302] : s.outsideVal;
                    if (s.earlyFilter != null && !s.earlyFilter(var57)) {
                        var297 = false;
                    } else {
                        var57 = var57 & s.mask;
                        switch (s.test) {
                            case Always:
                                var297 = true;
                            case Never:
                                var297 = false;
                            case Equal:
                                var297 = var57 == s.ref;
                            case NotEqual:
                                var297 = var57 != s.ref;
                            case Greater:
                                var297 = var57 > s.ref;
                            case GreaterEqual:
                                var297 = var57 >= s.ref;
                            case Less:
                                var297 = var57 < s.ref;
                            case LessEqual:
                                var297 = var57 <= s.ref;
                        }
                    }
                    toVert = new Vertex(interX2, interY2, var300 | (var297 ? 1 : 0) << 3);
                    segs.remove(inter.seg);
                    segs.push(new Segment(inter.seg.a, toVert));
                    segs.push(new Segment(toVert, inter.seg.b));
                }
            }
            newSeg = new Segment(v, toVert);
            segs.push(newSeg);
        }
        return Segment.toRectangles(segs);
    }
}

@:native("libs.tilemap._PiercedPolygon.PiercedPolygonIterator")
class PiercedPolygonIterator {
    public var p: PiercedPolygon;
    public var i: Int;

    public function new(p: PiercedPolygon) {
        this.p = p;
        this.i = 0;
    }

    public function hasNext(): Bool {
        return this.i < this.p.holes.length + 1;
    }

    public function next(): Polygon {
        var t: Int = this.i++;
        if (t == 0) {
            return this.p.shape;
        }
        var pHoles: Array<Polygon> = cast this.p.holes;
        return pHoles[t - 1];
    }
}

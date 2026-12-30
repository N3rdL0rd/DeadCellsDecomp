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
        this.shape = shape;
        var var3: Array<Polygon> = (holes == null ? ([] : Array<Polygon>) : holes);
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
        if (PiercedPolygon.HDIAG_START_MATRIX == null) {
            PiercedPolygon.initDiagMatrices();
        }
        var diags: Array<Segment> = new Array();
        var verts: Array<Vertex> = this.getVertices();
        var edges: Array<Segment> = this.getEdges();
        var var6: Array<Segment> = ([] : Array<Segment>);
        for (var14 in (edges : Array<Segment>)) {
            if (var14.a.x == var14.b.x) {
                var6.push(var14);
            }
        }
        var edges1: Array<Segment> = var6;
        var var13: Array<Vertex> = ([] : Array<Vertex>);
        for (var48 in (verts : Array<Vertex>)) {
            if (PiercedPolygon.HDIAG_START_MATRIX[var48.sample]) {
                var13.push(var48);
            }
        }
        var vStarts: Array<Vertex> = var13;
        var var60: Array<Vertex> = ([] : Array<Vertex>);
        for (var64 in (verts : Array<Vertex>)) {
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
        for (vStart in vStarts) {
            while (iEnds < vEnds.length) {
                if (vEnds[iEnds].x > vStart.x) {
                    break;
                }
                iEnds++;
            }
            while (iEdges < edges1.length) {
                if (edges1[iEdges].a.x > vStart.x) {
                    break;
                }
                iEdges++;
            }
            for (i in iEnds...vEnds.length) {
                var vEnd: Vertex = vEnds[i];
                if (vEnd.y != vStart.y) {
                    continue;
                }
                var valid: Bool = true;
                for (j in iEdges...edges1.length) {
                    var edge: Segment = edges1[j];
                    if (edge.a.x >= vEnd.x) {
                        break;
                    }
                    if (edge.a.y < vEnd.y && edge.b.y > vEnd.y) {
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
        for (var120 in (edges : Array<Segment>)) {
            if (var120.a.y == var120.b.y) {
                var115.push(var120);
            }
        }
        edges1 = var115;
        var var131: Array<Vertex> = ([] : Array<Vertex>);
        for (var136 in (verts : Array<Vertex>)) {
            if (PiercedPolygon.VDIAG_START_MATRIX[var136.sample]) {
                var131.push(var136);
            }
        }
        vStarts = var131;
        var var150: Array<Vertex> = ([] : Array<Vertex>);
        for (var155 in (verts : Array<Vertex>)) {
            if (PiercedPolygon.VDIAG_END_MATRIX[var155.sample]) {
                var150.push(var155);
            }
        }
        vEnds = var150;
        edges1.sort(Segment.yMinSort);
        vStarts.sort(Vertex.ySort);
        vEnds.sort(Vertex.ySort);
        iEnds = 0;
        iEdges = 0;
        for (vStart in vStarts) {
            while (iEnds < vEnds.length) {
                if (vEnds[iEnds].y > vStart.y) {
                    break;
                }
                iEnds++;
            }
            while (iEdges < edges1.length) {
                if (edges1[iEdges].a.y > vStart.y) {
                    break;
                }
                iEdges++;
            }
            for (i in iEnds...vEnds.length) {
                var vEnd: Vertex = vEnds[i];
                if (vEnd.x != vStart.x) {
                    continue;
                }
                var valid: Bool = true;
                for (j in iEdges...edges1.length) {
                    var edge: Segment = edges1[j];
                    if (edge.a.y >= vEnd.y) {
                        break;
                    }
                    if (edge.a.x < vEnd.x && edge.b.x > vEnd.x) {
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
        var segs: Array<Segment> = this.getEdges();
        var var6: Array<Vertex> = ([] : Array<Vertex>);
        for (var14 in this.getVertices()) {
            if(Vertex.CONCAVE_MATRIX[var14.sample]) {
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
                verts.remove(d.b);
            }
        }
        var hRay: Ray = new Ray();
        var vRay: Ray = new Ray();
        for (v in verts) {
            hRay.x = vRay.x = v.x;
            hRay.y = vRay.y = v.y;
            switch ((v.sample)) {
                case 7:
                    var var92: Int = 1;
                    switch (var92) {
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
                    @:bypassAccessor hRay.dir = var92;
                    var var102: Int = 0;
                    switch (var102) {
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
                    @:bypassAccessor vRay.dir = var102;
                case 11:
                    var var112: Int = 3;
                    switch (var112) {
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
                    @:bypassAccessor hRay.dir = var112;
                    var var122: Int = 0;
                    switch (var122) {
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
                    @:bypassAccessor vRay.dir = var122;
                case 13:
                    var var132: Int = 3;
                    switch (var132) {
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
                    @:bypassAccessor hRay.dir = var132;
                    var var142: Int = 2;
                    switch (var142) {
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
                    @:bypassAccessor vRay.dir = var142;
                case 14:
                    var var152: Int = 1;
                    switch (var152) {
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
                    @:bypassAccessor hRay.dir = var152;
                    var var162: Int = 2;
                    switch (var162) {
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
                    @:bypassAccessor vRay.dir = var162;
                default:
                    throw "non concave vertex";
            }
            var inter:RayIntersection; switch(mode){
                case MinRects:
                    var hInter: RayIntersection = hRay.rayCast(segs);
                    var vInter: RayIntersection = vRay.rayCast(segs);
                    var var32: RayIntersection;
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
            var toVert: Vertex = null;
            if (inter.x == inter.seg.a.x && inter.y == inter.seg.a.y) {
                toVert = inter.seg.a;
            } else {
                if (inter.x == inter.seg.b.x && inter.y == inter.seg.b.y) {
                    toVert = inter.seg.b;
                } else {
                    var interX2: Int = inter.x;
                    var interY2: Int = inter.y;
                    var interX: Int = inter.x;
                    var interY: Int = inter.y;
                    var var36: Int = interX - 1;
                    var var196: Int = interY - 1;
                    var outside209=s.outsideVal; var var39: Int = var36 < 0 || var36 >= parser.wid ? outside209 : (var196 < 0 || var196 >= parser.hei ? outside209 : parser.grid[var196 * parser.wid + var36]);
                    var var18:Bool;                if (s.earlyFilter != null && !s.earlyFilter(var39)) {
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
                    var var225: Bool;
                    var var226: Int = (var18 ? 1 : 0);
                    var var227: Int = interY - 1;
                    var outside236=s.outsideVal; var var48: Int = interX < 0 || interX >= parser.wid ? outside236 : (var227 < 0 || var227 >= parser.hei ? outside236 : parser.grid[var227 * parser.wid + interX]);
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
                    var var260: Bool;
                    var var263: Int = var226 | (var225 ? 1 : 0) << 1;
                    var outside262=s.outsideVal; var var266: Int = interX < 0 || interX >= parser.wid ? outside262 : (interY < 0 || interY >= parser.hei ? outside262 : parser.grid[interY * parser.wid + interX]);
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
                    var var297: Bool;
                    var var300: Int = var263 | (var260 ? 1 : 0) << 2;
                    var var302: Int = interX - 1;
                    var outside289=s.outsideVal; var var57: Int = var302 < 0 || var302 >= parser.wid ? outside289 : (interY < 0 || interY >= parser.hei ? outside289 : parser.grid[interY * parser.wid + var302]);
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
            var newSeg: Segment = new Segment(v, toVert);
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

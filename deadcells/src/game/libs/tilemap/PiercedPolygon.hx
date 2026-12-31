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
        var holes2: Array<Polygon> = (holes == null ? ([] : Array<Polygon>) : holes);
        this.holes = holes2;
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
        var result: Array<Vertex> = ([] : Array<Vertex>);
        var p: PiercedPolygonIterator = this.iterator();
        while (p.hasNext()) {
            var p: Polygon = p.next();
            for (v in p.vertices) {
                result.push(v);
            }
        }
        return result;
    }

    public function getEdges(): Array<Segment> {
        var result: Array<Segment> = ([] : Array<Segment>);
        var p: PiercedPolygonIterator = this.iterator();
        while (p.hasNext()) {
            var p: Polygon = p.next();
            for (e in p.getEdges()) {
                result.push(e);
            }
        }
        return result;
    }

    public function getDiagonals(): Array<Segment> {
        if (PiercedPolygon.HDIAG_START_MATRIX == null) {
            PiercedPolygon.initDiagMatrices();
        }
        var diags: Array<Segment> = new Array();
        var verts: Array<Vertex> = this.getVertices();
        var edges: Array<Segment> = this.getEdges();
        var segments: Array<Segment> = ([] : Array<Segment>);
        for (edge2 in (edges : Array<Segment>)) {
            if (edge2.a.x == edge2.b.x) {
                segments.push(edge2);
            }
        }
        var edges2: Array<Segment> = segments;
        var vertexes: Array<Vertex> = ([] : Array<Vertex>);
        for (vert in (verts : Array<Vertex>)) {
            if (PiercedPolygon.HDIAG_START_MATRIX[vert.sample]) {
                vertexes.push(vert);
            }
        }
        var vStarts: Array<Vertex> = vertexes;
        var vertexes2: Array<Vertex> = ([] : Array<Vertex>);
        for (vert2 in (verts : Array<Vertex>)) {
            if (PiercedPolygon.HDIAG_END_MATRIX[vert2.sample]) {
                vertexes2.push(vert2);
            }
        }
        var vEnds: Array<Vertex> = vertexes2;
        edges2.sort(Segment.xMinSort);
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
            while (iEdges < edges2.length) {
                if (edges2[iEdges].a.x > vStart.x) {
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
                for (j in iEdges...edges2.length) {
                    var edge: Segment = edges2[j];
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
        var segments2: Array<Segment> = ([] : Array<Segment>);
        for (edge3 in (edges : Array<Segment>)) {
            if (edge3.a.y == edge3.b.y) {
                segments2.push(edge3);
            }
        }
        edges2 = segments2;
        var vertexes3: Array<Vertex> = ([] : Array<Vertex>);
        for (vert3 in (verts : Array<Vertex>)) {
            if (PiercedPolygon.VDIAG_START_MATRIX[vert3.sample]) {
                vertexes3.push(vert3);
            }
        }
        vStarts = vertexes3;
        var vertexes4: Array<Vertex> = ([] : Array<Vertex>);
        for (vert4 in (verts : Array<Vertex>)) {
            if (PiercedPolygon.VDIAG_END_MATRIX[vert4.sample]) {
                vertexes4.push(vert4);
            }
        }
        vEnds = vertexes4;
        edges2.sort(Segment.yMinSort);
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
            while (iEdges < edges2.length) {
                if (edges2[iEdges].a.y > vStart.y) {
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
                for (j in iEdges...edges2.length) {
                    var edge: Segment = edges2[j];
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
        var vertexes: Array<Vertex> = ([] : Array<Vertex>);
        for (vertice in this.getVertices()) {
            if(Vertex.CONCAVE_MATRIX[vertice.sample]) {
                vertexes.push(vertice);
            }
        }
        var verts: Array<Vertex> = vertexes;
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
                    var dir: Int = 1;
                    switch (dir) {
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
                    @:bypassAccessor hRay.dir = dir;
                    var dir2: Int = 0;
                    switch (dir2) {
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
                    @:bypassAccessor vRay.dir = dir2;
                case 11:
                    var dir3: Int = 3;
                    switch (dir3) {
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
                    @:bypassAccessor hRay.dir = dir3;
                    var dir4: Int = 0;
                    switch (dir4) {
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
                    @:bypassAccessor vRay.dir = dir4;
                case 13:
                    var dir5: Int = 3;
                    switch (dir5) {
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
                    @:bypassAccessor hRay.dir = dir5;
                    var dir6: Int = 2;
                    switch (dir6) {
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
                    @:bypassAccessor vRay.dir = dir6;
                case 14:
                    var dir7: Int = 1;
                    switch (dir7) {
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
                    @:bypassAccessor hRay.dir = dir7;
                    var dir8: Int = 2;
                    switch (dir8) {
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
                    @:bypassAccessor vRay.dir = dir8;
                default:
                    throw "non concave vertex";
            }
            var inter:RayIntersection; switch(mode){
                case MinRects:
                    var hInter: RayIntersection = hRay.rayCast(segs);
                    var vInter: RayIntersection = vRay.rayCast(segs);
                    var hInter2: RayIntersection;
                    if (hInter.dist < vInter.dist) {
                        hInter2 = hInter;
                    } else {
                        hInter2 = vInter;
                    }
                    inter = hInter2;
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
                    var leftInterX: Int = interX - 1;
                    var aboveInterY: Int = interY - 1;
                    var outside209=s.outsideVal; var outside: Int = leftInterX < 0 || leftInterX >= parser.wid ? outside209 : (aboveInterY < 0 || aboveInterY >= parser.hei ? outside209 : parser.grid[aboveInterY * parser.wid + leftInterX]);
                    var flag:Bool;                if (s.earlyFilter != null && !s.earlyFilter(outside)) {
                        flag = false;
                    } else {
                        outside = outside & s.mask;
                        switch (s.test) {
                            case Always:
                                flag = true;
                            case Never:
                                flag = false;
                            case Equal:
                                flag = outside == s.ref;
                            case NotEqual:
                                flag = outside != s.ref;
                            case Greater:
                                flag = outside > s.ref;
                            case GreaterEqual:
                                flag = outside >= s.ref;
                            case Less:
                                flag = outside < s.ref;
                            case LessEqual:
                                flag = outside <= s.ref;
                        }
                    }
                    var flag2: Bool;
                    var n3: Int = (flag ? 1 : 0);
                    var aboveInterY2: Int = interY - 1;
                    var outside236=s.outsideVal; var outside2: Int = interX < 0 || interX >= parser.wid ? outside236 : (aboveInterY2 < 0 || aboveInterY2 >= parser.hei ? outside236 : parser.grid[aboveInterY2 * parser.wid + interX]);
                    if (s.earlyFilter != null && !s.earlyFilter(outside2)) {
                        flag2 = false;
                    } else {
                        outside2 = outside2 & s.mask;
                        switch (s.test) {
                            case Always:
                                flag2 = true;
                            case Never:
                                flag2 = false;
                            case Equal:
                                flag2 = outside2 == s.ref;
                            case NotEqual:
                                flag2 = outside2 != s.ref;
                            case Greater:
                                flag2 = outside2 > s.ref;
                            case GreaterEqual:
                                flag2 = outside2 >= s.ref;
                            case Less:
                                flag2 = outside2 < s.ref;
                            case LessEqual:
                                flag2 = outside2 <= s.ref;
                        }
                    }
                    var flag3: Bool;
                    var n5: Int = n3 | (flag2 ? 1 : 0) << 1;
                    var outside262=s.outsideVal; var outside3: Int = interX < 0 || interX >= parser.wid ? outside262 : (interY < 0 || interY >= parser.hei ? outside262 : parser.grid[interY * parser.wid + interX]);
                    if (s.earlyFilter != null && !s.earlyFilter(outside3)) {
                        flag3 = false;
                    } else {
                        outside3 = outside3 & s.mask;
                        switch (s.test) {
                            case Always:
                                flag3 = true;
                            case Never:
                                flag3 = false;
                            case Equal:
                                flag3 = outside3 == s.ref;
                            case NotEqual:
                                flag3 = outside3 != s.ref;
                            case Greater:
                                flag3 = outside3 > s.ref;
                            case GreaterEqual:
                                flag3 = outside3 >= s.ref;
                            case Less:
                                flag3 = outside3 < s.ref;
                            case LessEqual:
                                flag3 = outside3 <= s.ref;
                        }
                    }
                    var flag4: Bool;
                    var n6: Int = n5 | (flag3 ? 1 : 0) << 2;
                    var leftInterX2: Int = interX - 1;
                    var outside289=s.outsideVal; var outside4: Int = leftInterX2 < 0 || leftInterX2 >= parser.wid ? outside289 : (interY < 0 || interY >= parser.hei ? outside289 : parser.grid[interY * parser.wid + leftInterX2]);
                    if (s.earlyFilter != null && !s.earlyFilter(outside4)) {
                        flag4 = false;
                    } else {
                        outside4 = outside4 & s.mask;
                        switch (s.test) {
                            case Always:
                                flag4 = true;
                            case Never:
                                flag4 = false;
                            case Equal:
                                flag4 = outside4 == s.ref;
                            case NotEqual:
                                flag4 = outside4 != s.ref;
                            case Greater:
                                flag4 = outside4 > s.ref;
                            case GreaterEqual:
                                flag4 = outside4 >= s.ref;
                            case Less:
                                flag4 = outside4 < s.ref;
                            case LessEqual:
                                flag4 = outside4 <= s.ref;
                        }
                    }
                    toVert = new Vertex(interX2, interY2, n6 | (flag4 ? 1 : 0) << 3);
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

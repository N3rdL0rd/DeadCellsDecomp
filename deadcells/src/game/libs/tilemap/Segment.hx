// This file has been completely decompiled.
package libs.tilemap;

import libs.graph.BipartiteGraph;
import libs.tilemap.Rectangle;
import libs.tilemap.Vertex;

class Segment {
    public var a: Vertex;
    public var b: Vertex;
    public var normal: Int;

    public function new(a: Vertex, b: Vertex) {
        this.a = a;
        this.b = b;
        if (this.a.y != this.b.y && this.a.x != this.b.x) {
            throw "A tilemat segment must be either horizontal or vertical";
        }
        if (this.a.y == this.b.y) {
            if (a.x < b.x) {
                this.normal = 0;
            } else {
                this.normal = 2;
                this.swapVertices();
            }
        } else {
            if (a.y < b.y) {
                this.normal = 1;
            } else {
                this.normal = 3;
                this.swapVertices();
            }
        }
    }

    public static function xMinSort(s1: Segment, s2: Segment): Int {
        return s1.a.x - s2.a.x;
    }

    public static function yMinSort(s1: Segment, s2: Segment): Int {
        return s1.a.y - s2.a.y;
    }

    public static function hvSplit(segments: Array<Segment>, hSegs: Array<Segment>, vSegs: Array<Segment>): Void {
        for (s in segments) {
            var var7: Array<Segment>;
            if (s.a.y == s.b.y) {
                var7 = hSegs;
            } else {
                var7 = vSegs;
            }
            var7.push(s);
        }
    }

    public static function getIntersectionGroups(segments: Array<Segment>): Array<IntersectionGroup> {
        var hSegs: Array<Segment> = new Array();
        var vSegs: Array<Segment> = new Array();
        var groups: Array<IntersectionGroup> = new Array();
        Segment.hvSplit(segments, hSegs, vSegs);
        while (hSegs.length > 0) {
            var var10: hl.NativeArray<Segment> = new hl.NativeArray<Segment>(1);
            var10[0] = hSegs[0];
            var stack: Array<Segment> = cast hl.types.ArrayObj.alloc(var10);
            var group: IntersectionGroup;
            group = new IntersectionGroup();
            while (stack.length > 0) {
                var s: Segment = stack.shift();
                var others: Array<Segment>;
                if (s.a.y == s.b.y) {
                    others = vSegs;
                } else {
                    others = hSegs;
                }
                var last: Int = stack.length;
                var var7: Array<Segment>;
                if (s.a.y == s.b.y) {
                    var7 = hSegs;
                } else {
                    var7 = vSegs;
                }
                var7.remove(s);
                for (o in others) {
                    if (s.intersects(o)) {
                        group.addIntersection(s, o);
                        stack.push(o);
                    }
                }
            }
            if (group.intersections.length > 0) {
                groups.push(group);
            }
        }
        return groups;
    }

    public static function getMaximumIndependentSet(segments: Array<Segment>): Array<Segment> {
        var groups: Array<IntersectionGroup> = Segment.getIntersectionGroups(segments);
        if (groups.length == 0) {
            return segments;
        }
        var result: Array<Segment> = new Array();
        var map: haxe.ds.ObjectMap<Dynamic,Bool> = new haxe.ds.ObjectMap<Dynamic,Bool>();
        var g: IntersectionGroup = null;
        var set: Array<Array<Int>>;
        for (g_it in groups) {
            g = g_it;
            var s: Segment = null;
            for (s_it in g.hSegs) {
                s = s_it;
                map.set(s, true);
            }
            for (s in g.vSegs) {
                map.set(s, true);
            }
        }
        for (s in segments) {
            if (!map.exists(s)) {
                result.push(s);
            }
        }
        for (g in groups) {
            var lSegs: Array<Segment>;
            lSegs = cast g.hSegs;
            var rSegs: Array<Segment>;
            rSegs = cast g.vSegs;
            if (rSegs.length < lSegs.length) {
                var tmp: Array<Segment>;
                tmp = lSegs;
                lSegs = rSegs;
                rSegs = tmp;
            }
            var lSegsLength: Int;
            lSegsLength = lSegs.length;
            var rSegsLength: Int;
            rSegsLength = rSegs.length;
            var graph: BipartiteGraph;
            graph = new BipartiteGraph(lSegsLength, rSegs.length);
            for (inter in g.intersections) {
                if (lSegs == g.hSegs) {
                    graph.addEdge(inter.h, inter.v);
                } else {
                    graph.addEdge(inter.v, inter.h);
                }
            }
            set = graph.maximumIndependentSet();
            for (vi in set[0]) {
                result.push(lSegs[vi]);
            }
            for (hi in set[1]) {
                result.push(rSegs[hi]);
            }
        }
        return result;
    }

    public static function toRectangles(segments: Array<Segment>): Array<Rectangle> {
        var vertToSegs: haxe.ds.ObjectMap<Dynamic,Neighbors> = new haxe.ds.ObjectMap<Dynamic,Neighbors>();
        for (s in segments) {
            var sA: Vertex;
            sA = s.a;
            var vsa: Neighbors;
            vsa = vertToSegs.get(sA);
            if (vsa == null) {
                vsa = new Neighbors(sA);
                vertToSegs.set(sA, vsa);
            }
            var sB: Vertex;
            sB = s.b;
            var vsb: Neighbors;
            vsb = vertToSegs.get(sB);
            if (vsb == null) {
                vsb = new Neighbors(sB);
                vertToSegs.set(sB, vsb);
            }
            if (s.a.y == s.b.y) {
                var sB2: Vertex;
                sB2 = s.b;
                var var18: Neighbors;
                var18 = vertToSegs.get(sB2);
                if (var18 == null) {
                    var neighbors: Neighbors;
                    neighbors = new Neighbors(sB2);
                    var18 = neighbors;
                    vertToSegs.set(sB2, neighbors);
                }
                vsa.right = var18;
                var sA2: Vertex;
                sA2 = s.a;
                var var33: Neighbors;
                var33 = vertToSegs.get(sA2);
                if (var33 == null) {
                    var neighbors2: Neighbors;
                    neighbors2 = new Neighbors(sA2);
                    var33 = neighbors2;
                    vertToSegs.set(sA2, neighbors2);
                }
                vsb.left = var33;
            } else {
                var sB3: Vertex;
                sB3 = s.b;
                var var36: Neighbors;
                var36 = vertToSegs.get(sB3);
                if (var36 == null) {
                    var neighbors3: Neighbors;
                    neighbors3 = new Neighbors(sB3);
                    var36 = neighbors3;
                    vertToSegs.set(sB3, neighbors3);
                }
                vsa.down = var36;
                var sA3: Vertex;
                sA3 = s.a;
                var var40: Neighbors;
                var40 = vertToSegs.get(sA3);
                if (var40 == null) {
                    var neighbors4: Neighbors;
                    neighbors4 = new Neighbors(sA3);
                    var40 = neighbors4;
                    vertToSegs.set(sA3, neighbors4);
                }
                vsb.up = var40;
            }
        }
        var rects: Array<Rectangle> = new Array();
        var vs: { function hasNext(): Bool; function next(): Neighbors; } = vertToSegs.iterator();
        while (vs.hasNext()) {
            var vs1: Neighbors;
            vs1 = vs.next();
            if (vs1.vert.sample & 4 != 0 && vs1.right != null && vs1.down != null) {
                var r: Rectangle = Segment.getRectangle(vertToSegs, vs1);
                if (r != null) {
                    rects.push(r);
                }
            }
        }
        return rects;
    }

    public static function getRectangle(neighbors: haxe.ds.ObjectMap<Dynamic,Neighbors>, start: Neighbors): Rectangle {
        var valid: Bool = true;
        var v: Neighbors = start.right;
        var xmax: Int = 0;
        var ymax: Int = 0;
        while (valid) {
            xmax = v.vert.x;
            if (v.down != null) {
                v = v.down;
                break;
            }
            if (v.right != null) {
                v = v.right;
            } else {
                valid = false;
            }
        }
        while (valid) {
            ymax = v.vert.y;
            if (v.left != null) {
                v = v.left;
                break;
            }
            if (v.down != null) {
                v = v.down;
            } else {
                valid = false;
            }
        }
        while (valid) {
            if (v.up != null) {
                v = v.up;
                break;
            }
            if (v.left != null) {
                v = v.left;
            } else {
                valid = false;
            }
        }
        while (valid) {
            if (v.right != null) {
                if (v != start) {
                    valid = false;
                }
                break;
            }
            if (v.up != null) {
                v = v.up;
            } else {
                valid = false;
            }
        }
        if (!valid) {
            return null;
        }
        return new Rectangle(start.vert.x, start.vert.y, xmax - start.vert.x, ymax - start.vert.y);
    }

    public function swapVertices(): Void {
        var tmp: Vertex = this.a;
        this.a = this.b;
        this.b = tmp;
    }

    public function intersects(s: Segment): Bool {
        if (this.a.y == this.b.y && s.a.y == s.b.y) {
            if (this.a.y != s.a.y) {
                return false;
            }
            if (this.a.x <= s.b.x && this.b.x >= s.a.x) {
                return true;
            }
            return false;
        }
        if (this.a.x == this.b.x && s.a.x == s.b.x) {
            if (this.a.x != s.a.x) {
                return false;
            }
            if (this.a.y <= s.b.y && this.b.y >= s.a.y) {
                return true;
            }
            return false;
        }
        var s1: Segment = this;
        var s2: Segment = s;
        var aY: Int = s1.a.y;
        if (aY == s1.b.y) {
            s2 = this;
            s1 = s;
        }
        if (s1.a.x >= s2.a.x && s2.b.x >= s1.a.x && s2.a.y >= s1.a.y && s1.b.y >= s2.a.y) {
            return true;
        }
        return false;
    }
}

@:native("libs.tilemap._Segment.Intersection")
class Intersection {
    public var h: Int;
    public var v: Int;

    public function new(h: Int, v: Int) {
        this.h = h;
        this.v = v;
    }
}

@:native("libs.tilemap._Segment.IntersectionGroup")
class IntersectionGroup {
    public var hSegs: Array<Segment>;
    public var vSegs: Array<Segment>;
    public var intersections: Array<Intersection>;
    public var hSegToIndex: haxe.ds.ObjectMap<Dynamic,Int>;
    public var vSegToIndex: haxe.ds.ObjectMap<Dynamic,Int>;

    public function new() {
        this.hSegs = ([] : Array<Segment>);
        this.vSegs = ([] : Array<Segment>);
        this.intersections = ([] : Array<Intersection>);
        this.hSegToIndex = new haxe.ds.ObjectMap<Dynamic,Int>();
        this.vSegToIndex = new haxe.ds.ObjectMap<Dynamic,Int>();
    }

    public function addIntersection(a: Segment, b: Segment): Void {
        if ((a.a.y == a.b.y) == (b.a.y == b.b.y)) {
            throw "Cannot add an intersection between two vertical/horizontal segments";
        }
        var hs: Segment = a;
        var vs: Segment = b;
        if (a.a.y != a.b.y) {
            hs = b;
            vs = a;
        }
        var hi: Null<Int> = this.hSegToIndex.get(hs);
        if (hi == null) {
            hi = this.hSegs.length;
            this.hSegs.push(hs);
            this.hSegToIndex.set(hs, hi);
        }
        var vi: Null<Int> = this.vSegToIndex.get(vs);
        if (vi == null) {
            vi = this.vSegs.length;
            this.vSegs.push(vs);
            this.vSegToIndex.set(vs, vi);
        }
        this.intersections.push(new Intersection(cast(hi, Int), cast(vi, Int)));
    }
}

@:native("libs.tilemap._Segment.Neighbors")
class Neighbors {
    public var vert: Vertex;
    public var up: Neighbors;
    public var right: Neighbors;
    public var down: Neighbors;
    public var left: Neighbors;

    public function new(v: Vertex) {
        this.vert = v;
    }
}

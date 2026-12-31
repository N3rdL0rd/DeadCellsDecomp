// This file has been completely decompiled.
package libs.tilemap;

import libs.tilemap.Corner;
import libs.tilemap.CornerType;
import libs.tilemap.Data.Selector;
import libs.tilemap.PiercedPolygon;
import libs.tilemap.Polygon;
import libs.tilemap.Rectangle;
import libs.tilemap.Segment;
import libs.tilemap.SplitMode;
import libs.tilemap.Vertex;

class Parser {
    public static var START_MATRIX: Array<Bool>;
    public static var STEP_MATRIX: Array<Array<Int>>;

    public var grid: Array<Int>;
    public var wid: Int;
    public var hei: Int;

    public function new(grid: Array<Int>, wid: Int, hei: Int) {
        this.grid = grid;
        this.wid = wid;
        this.hei = hei;
        if (Parser.START_MATRIX == null) {
            var o: Bool = false;
            var x: Bool = true;
            Parser.START_MATRIX = [o, o, o, o, o, o, o, o, x, o, x, o, o, o, x, o];
            Parser.STEP_MATRIX = [Parser.createStepMatrix(0), Parser.createStepMatrix(1), Parser.createStepMatrix(2), Parser.createStepMatrix(3)];
        }
    }

    public static function createStepMatrix(dir: Int): Array<Int> {
        var a: Int = -1;
        var b: Int = -1;
        switch (dir) {
            case -1:
                throw "cannot create a dir matrix for the null direction";
            case 0:
                a = 1;
                b = 3;
            case 1:
                a = 0;
                b = 2;
            case 2:
                a = 3;
                b = 1;
            case 3:
                a = 2;
                b = 0;
        }
        return [-1, 3, 0, 3, 1, a, 0, 3, 2, 2, b, 2, 1, 1, 0, -1].copy();
    }

    public function getCollisionPolygons(s: Selector): Array<Polygon> {
        inline function test(s: Selector, v: Int): Bool {
            return if (s.earlyFilter != null && !s.earlyFilter(v)) {
                false;
            } else {
                v = v & s.mask;
                switch (s.test) {
                    case Always: true;
                    case Never: false;
                    case Equal: v == s.ref;
                    case NotEqual: v != s.ref;
                    case Greater: v > s.ref;
                    case GreaterEqual: v >= s.ref;
                    case Less: v < s.ref;
                    case LessEqual: v <= s.ref;
                }
            }
        }
        var y: Int;
        var result: Array<Polygon> = ([] : Array<Polygon>);
        var startCoords: Array<{ var id: Int; var x: Int; var y: Int; }> = ([] : Array<{ var id: Int; var x: Int; var y: Int; }>);
        for (y in 0...this.hei + 1) {
            for (x in 0...this.wid + 1) {
                var low: Int = (test(s, ({ var n: Int = x - 1; var n2: Int = y - 1; var outside: Int = s.outsideVal; (n < 0 || n >= this.wid) ? outside : ((n2 < 0 || n2 >= this.hei) ? outside : this.grid[n2 * this.wid + n]); })) ? 1 : 0)
                    | (test(s, ({ var n3: Int = y - 1; var outside: Int = s.outsideVal; (x < 0 || x >= this.wid) ? outside : ((n3 < 0 || n3 >= this.hei) ? outside : this.grid[n3 * this.wid + x]); })) ? 1 : 0) << 1
                    | (test(s, ({ var outside: Int = s.outsideVal; (x < 0 || x >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x]); })) ? 1 : 0) << 2;
                var high: Bool = test(s, ({ var n4: Int = x - 1; var outside: Int = s.outsideVal; (n4 < 0 || n4 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + n4]); }));
                if (Parser.START_MATRIX[low | (high ? 1 : 0) << 3]) {
                    startCoords.push({ id: x & 65535 | y << 16, x: x, y: y });
                }
            }
        }
        while (startCoords.length > 0) {
            var first: { var id: Int; var x: Int; var y: Int; } = startCoords[0];
            var gc: Array<Int> = ([] : Array<Int>);
            var prevDir: Int = 1;
            var x1: Int = first.x;
            var y: Int = first.y;
            var id: Int = first.id;
            var sample: Int = (test(s, ({ var n5: Int = x1 - 1; var n6: Int = y - 1; var outside: Int = s.outsideVal; (n5 < 0 || n5 >= this.wid) ? outside : ((n6 < 0 || n6 >= this.hei) ? outside : this.grid[n6 * this.wid + n5]); })) ? 1 : 0)
                | (test(s, ({ var n7: Int = y - 1; var outside: Int = s.outsideVal; (x1 < 0 || x1 >= this.wid) ? outside : ((n7 < 0 || n7 >= this.hei) ? outside : this.grid[n7 * this.wid + x1]); })) ? 1 : 0) << 1
                | (test(s, ({ var outside: Int = s.outsideVal; (x1 < 0 || x1 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x1]); })) ? 1 : 0) << 2
                | (test(s, ({ var n8: Int = x1 - 1; var outside: Int = s.outsideVal; (n8 < 0 || n8 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + n8]); })) ? 1 : 0) << 3;
            var points: Array<Vertex> = ([] : Array<Vertex>);
            var dir: Int = Parser.STEP_MATRIX[prevDir][sample];
            while (true) {
                if (Parser.START_MATRIX[sample] && prevDir == 1) {
                    gc.push(id);
                }
                if (dir != prevDir) {
                    points.push(new Vertex(x1, y, sample));
                }
                switch (dir) {
                    case 0:
                        y--;
                    case 1:
                        x1++;
                    case 2:
                        y++;
                    case 3:
                        x1--;
                    default:
                        throw "error while stepping a polygon";
                }
                prevDir = dir;
                id = x1 & 65535 | y << 16;
                sample = (test(s, ({ var n9: Int = x1 - 1; var n10: Int = y - 1; var outside: Int = s.outsideVal; (n9 < 0 || n9 >= this.wid) ? outside : ((n10 < 0 || n10 >= this.hei) ? outside : this.grid[n10 * this.wid + n9]); })) ? 1 : 0)
                    | (test(s, ({ var n11: Int = y - 1; var outside: Int = s.outsideVal; (x1 < 0 || x1 >= this.wid) ? outside : ((n11 < 0 || n11 >= this.hei) ? outside : this.grid[n11 * this.wid + x1]); })) ? 1 : 0) << 1
                    | (test(s, ({ var outside: Int = s.outsideVal; (x1 < 0 || x1 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x1]); })) ? 1 : 0) << 2
                    | (test(s, ({ var n12: Int = x1 - 1; var outside: Int = s.outsideVal; (n12 < 0 || n12 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + n12]); })) ? 1 : 0) << 3;
                var stepMatrix: Array<Int> = Parser.STEP_MATRIX[dir];
                dir = stepMatrix[sample];
                if (id == first.id) {
                    break;
                }
            }
            result.push(new Polygon(points));
            for (id in gc) {
                for (e in startCoords) {
                    if (e.id != id) {
                        continue;
                    }
                    startCoords.remove(e);
                    break;
                }
            }
        }
        return result;
    }

    public function getPiercedPolygons(s: Selector): Array<PiercedPolygon> {
        var shapes: Array<Polygon> = new Array();
        var holes: Array<Polygon> = new Array();
        for (p in this.getCollisionPolygons(s)) {
            if (p.isClockwise()) {
                shapes.push(p);
            } else {
                holes.push(p);
            }
        }
        var polygonses: Array<Array<Polygon>> = [];
        var i: Int = 0;
        var shapesLength2: Int = shapes.length;
        while (i < shapesLength2) {
            i++;
            polygonses.push(new Array());
        }
        var shapeHoles: Array<Array<Polygon>> = polygonses;
        var holesLength: Int = holes.length;
        for (i in 0...holesLength) {
            var bestShape: Int;
            bestShape = -1;
            var bestScore: Float;
            bestScore = Math.POSITIVE_INFINITY;
            var shapesLength: Int;
            shapesLength = shapes.length;
            for (j in 0...shapesLength) {
                var score: Int;
                score = holes[i].inclusionScore(shapes[j]);
                if (score >= 0 && (bestShape < 0 || score < bestScore)) {
                    bestScore = score;
                    bestShape = j;
                }
            }
            if (bestShape >= 0) {
                shapeHoles[bestShape].push(holes[i]);
            }
        }
        var result: Array<PiercedPolygon> = ([] : Array<PiercedPolygon>);
        var shapesLength3: Int = shapes.length;
        for (i in 0...shapesLength3) {
            result.push(new PiercedPolygon(shapes[i], cast shapeHoles[i]));
        }
        return result;
    }

    public function getCoveringRectangles(s: Selector, mode: SplitMode): Array<Rectangle> {
        var polys: Array<PiercedPolygon> = this.getPiercedPolygons(s);
        var rects: Array<Rectangle> = new Array();
        for (p in polys) {
            for (r in p.getCoveringRectangles(this, s, mode)) {
                rects.push(r);
            }
        }
        return rects;
    }

    public function getTransitionSegments(nrm: Int, sA: Selector, sB: Selector): Array<Segment> {
        inline function test(s: Selector, v: Int): Bool {
            return if (s.earlyFilter != null && !s.earlyFilter(v)) {
                false;
            } else {
                v = v & s.mask;
                switch (s.test) {
                    case Always: true;
                    case Never: false;
                    case Equal: v == s.ref;
                    case NotEqual: v != s.ref;
                    case Greater: v > s.ref;
                    case GreaterEqual: v >= s.ref;
                    case Less: v < s.ref;
                    case LessEqual: v <= s.ref;
                }
            }
        }
        var sA2: Selector;
        var n: Int;
        var flag: Bool;
        var flag2: Bool;
        var n2: Int;
        var valid: Bool;
        var flag3: Bool;
        var segment3: Segment;
        var segment4: Segment;
        var sA3: Selector;
        var n3: Int;
        var n4: Int;
        var flag4: Bool;
        var segment: Segment;
        var segment2: Segment;
        if (nrm == -1) {
            throw "invalid direction";
        }
        var result: Array<Segment> = new Array();
        if (!(nrm != 0 && nrm != 2)) {
            if (nrm == 0) {
                sA3 = sA;
                sA = sB;
                sB = sA3;
            }
            for (y in 0...this.hei + 1) {
                var start: Int = -1;
                for (x in 0...this.wid) {
                                        flag4 = test(sA, ({ var n5: Int = y - 1; var outside: Int = sA.outsideVal; (x < 0 || x >= this.wid) ? outside : ((n5 < 0 || n5 >= this.hei) ? outside : this.grid[n5 * this.wid + x]); })) && test(sB, ({ var outside: Int = sB.outsideVal; (x < 0 || x >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x]); }));
                    if (start < 0 && flag4) {
                        start = x;
                    }
                    if (start >= 0 && !flag4) {
                        segment = new Segment(new Vertex(start, y, 0), new Vertex(x, y, 0));
                        segment.normal = nrm;
                        result.push(segment);
                    }
                    if (!flag4) {
                        start = -1;
                    }
                }
                if (start >= 0) {
                    var endX: Int = this.wid;
                    segment2 = new Segment(new Vertex(start, y, 0), new Vertex(endX, y, 0));
                    segment2.normal = nrm;
                    result.push(segment2);
                }
            }
        } else {
            if (nrm == 3) {
                sA2 = sA;
                sA = sB;
                sB = sA2;
            }
            for (x in 0...this.wid + 1) {
                var start: Int = -1;
                for (y in 0...this.hei) {
                                        flag3 = test(sA, ({ var n6: Int = x - 1; var outside: Int = sA.outsideVal; (n6 < 0 || n6 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + n6]); })) && test(sB, ({ var outside: Int = sB.outsideVal; (x < 0 || x >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x]); }));
                    if (start < 0 && flag3) {
                        start = y;
                    }
                    if (start >= 0 && !flag3) {
                        segment3 = new Segment(new Vertex(x, start, 0), new Vertex(x, y, 0));
                        segment3.normal = nrm;
                        result.push(segment3);
                    }
                    if (!flag3) {
                        start = -1;
                    }
                }
                if (start >= 0) {
                    var endY: Int = this.hei;
                    segment4 = new Segment(new Vertex(x, start, 0), new Vertex(x, endY, 0));
                    segment4.normal = nrm;
                    result.push(segment4);
                }
            }
        }
        return result;
    }

    public function getCorners(innerSel: Selector, outerSel: Selector, expanded: Bool = false): Array<Corner> {
        inline function test(s: Selector, v: Int): Bool {
            return if (s.earlyFilter != null && !s.earlyFilter(v)) {
                false;
            } else {
                v = v & s.mask;
                switch (s.test) {
                    case Always: true;
                    case Never: false;
                    case Equal: v == s.ref;
                    case NotEqual: v != s.ref;
                    case Greater: v > s.ref;
                    case GreaterEqual: v >= s.ref;
                    case Less: v < s.ref;
                    case LessEqual: v <= s.ref;
                }
            }
        }
        var e: Corner;
        var result: Array<Corner> = new Array();
        for (y in 0...this.hei + 1) {
            for (x in 0...this.wid + 1) {
                var sample: Int = 0 | (test(outerSel, ({ var n: Int = x - 1; var n2: Int = y - 1; var outside: Int = outerSel.outsideVal; (n < 0 || n >= this.wid) ? outside : ((n2 < 0 || n2 >= this.hei) ? outside : this.grid[n2 * this.wid + n]); })) ? 1 : 0)
                    | (test(outerSel, ({ var n3: Int = y - 1; var outside: Int = outerSel.outsideVal; (x < 0 || x >= this.wid) ? outside : ((n3 < 0 || n3 >= this.hei) ? outside : this.grid[n3 * this.wid + x]); })) ? 1 : 0) << 1
                    | (test(outerSel, ({ var outside: Int = outerSel.outsideVal; (x < 0 || x >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x]); })) ? 1 : 0) << 2
                    | (test(outerSel, ({ var n4: Int = x - 1; var outside: Int = outerSel.outsideVal; (n4 < 0 || n4 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + n4]); })) ? 1 : 0) << 3
                    | (test(innerSel, ({ var n5: Int = x - 1; var n6: Int = y - 1; var outside: Int = innerSel.outsideVal; (n5 < 0 || n5 >= this.wid) ? outside : ((n6 < 0 || n6 >= this.hei) ? outside : this.grid[n6 * this.wid + n5]); })) ? 1 : 0) << 4
                    | (test(innerSel, ({ var n7: Int = y - 1; var outside: Int = innerSel.outsideVal; (x < 0 || x >= this.wid) ? outside : ((n7 < 0 || n7 >= this.hei) ? outside : this.grid[n7 * this.wid + x]); })) ? 1 : 0) << 5
                    | (test(innerSel, ({ var outside: Int = innerSel.outsideVal; (x < 0 || x >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x]); })) ? 1 : 0) << 6
                    | (test(innerSel, ({ var n8: Int = x - 1; var outside: Int = innerSel.outsideVal; (n8 < 0 || n8 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + n8]); })) ? 1 : 0) << 7;
                e = switch (sample) {
                    case 30: new Corner(CornerType.BotRight, x, y);
                    case 45: new Corner(CornerType.BotLeft, x, y);
                    case 75: new Corner(CornerType.TopLeft, x, y);
                    case 135: new Corner(CornerType.TopRight, x, y);
                    default: null;
                }
                if (e != null) {
                    result.push(e);
                }
            }
        }
        if (!expanded) {
            return result;
        }
        for (e in result) {
            var enumIndex: Int = Type.enumIndex(e.type);
            switch (enumIndex) {
                case 0:
                    e.wid = this.scanTransition(e.x, e.y, 1, outerSel, innerSel);
                    e.hei = this.scanTransition(e.x, e.y, 2, outerSel, innerSel);
                case 1:
                    e.wid = this.scanTransition(e.x - 1, e.y, 3, outerSel, innerSel);
                    e.hei = this.scanTransition(e.x, e.y, 2, innerSel, outerSel);
                case 2:
                    e.wid = this.scanTransition(e.x - 1, e.y, 3, innerSel, outerSel);
                    e.hei = this.scanTransition(e.x, e.y - 1, 0, innerSel, outerSel);
                case 3:
                    e.wid = this.scanTransition(e.x, e.y, 1, innerSel, outerSel);
                    e.hei = this.scanTransition(e.x, e.y - 1, 0, outerSel, innerSel);
            }
        }
        return result;
    }

    public function scanTransition(x: Int, y: Int, dir: Int, sA: Selector, sB: Selector): Int {
        inline function test(s: Selector, v: Int): Bool {
            return if (s.earlyFilter != null && !s.earlyFilter(v)) {
                false;
            } else {
                v = v & s.mask;
                switch (s.test) {
                    case Always: true;
                    case Never: false;
                    case Equal: v == s.ref;
                    case NotEqual: v != s.ref;
                    case Greater: v > s.ref;
                    case GreaterEqual: v >= s.ref;
                    case Less: v < s.ref;
                    case LessEqual: v <= s.ref;
                }
            }
        }
        var dx: Int = 0;
        var dy: Int = 0;
        switch (dir) {
            case 0:
                dx = 0;
                dy = -1;
            case 1:
                dx = 1;
                dy = 0;
            case 2:
                dx = 0;
                dy = 1;
            case 3:
                dx = -1;
                dy = 0;
            default:
                throw "invalid normal";
        }
        var size: Int = 0;
        if (dir == 1 || dir == 3) {
            while (x >= 0 && x < this.wid) {
                if (!test(sA, ({ var py: Int = y - 1; var px: Int = x; ({ var outside: Int = sA.outsideVal; (px < 0 || px >= this.wid) ? outside : ((py < 0 || py >= this.hei) ? outside : this.grid[py * this.wid + px]); }); })) || !test(sB, ({ var outside: Int = sB.outsideVal; (x < 0 || x >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x]); }))) {
                    break;
                }
                size++;
                x += dx;
            }
        } else {
            while (y >= 0 && y < this.hei) {
                if (!test(sA, ({ var py: Int = y; var px: Int = x - 1; ({ var outside: Int = sA.outsideVal; (px < 0 || px >= this.wid) ? outside : ((py < 0 || py >= this.hei) ? outside : this.grid[py * this.wid + px]); }); })) || !test(sB, ({ var outside: Int = sB.outsideVal; (x < 0 || x >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x]); }))) {
                    break;
                }
                size++;
                y += dy;
            }
        }
        return size;
    }

    public function scanRectangle(from: Segment, dir: Int, innerSel: Selector, sideSel: Selector): Rectangle {
        var dx: Int;
        var n: Int;
        var dy: Int;
        switch (dir) {
            case 0:
                dx = 0;
                dy = -1;
            case 1:
                dx = 1;
                dy = 0;
            case 2:
                dx = 0;
                dy = 1;
            case 3:
                dx = -1;
                dy = 0;
            default:
                throw "invalid dir";
        }
        if (dy != 0) {
            var valid = true;
            var y = from.a.y;
            if (dir == 0) {
                y--;
            }
            while (y >= 0 && y < this.hei) {
                var flag: Bool;
                if (sideSel != null) { var flag2: Bool;
                    var n2: Int = from.a.x - 1;
                    var outsideVal = sideSel.outsideVal;
                    var outsideVal2 = (n2 < 0 || n2 >= this.wid ? outsideVal : (y < 0 || y >= this.hei ? outsideVal : this.grid[y * this.wid + n2]));
                    if (sideSel.earlyFilter != null && !sideSel.earlyFilter(outsideVal2)) {
                        flag2 = false;
                    } else {
                        outsideVal2 = outsideVal2 & sideSel.mask;
                        switch (sideSel.test) {
                            case Always:
                                flag2 = true;
                            case Never:
                                flag2 = false;
                            case Equal:
                                flag2 = outsideVal2 == sideSel.ref;
                            case NotEqual:
                                flag2 = outsideVal2 != sideSel.ref;
                            case Greater:
                                flag2 = outsideVal2 > sideSel.ref;
                            case GreaterEqual:
                                flag2 = outsideVal2 >= sideSel.ref;
                            case Less:
                                flag2 = outsideVal2 < sideSel.ref;
                            case LessEqual:
                                flag2 = outsideVal2 <= sideSel.ref;
                        }
                    }
                    if (flag2) { var valid2: Bool;
                        var x2 = from.b.x;
                        var sideSelOutsideVal: Int = sideSel.outsideVal;
                        var sideSelOutsideVal2 = (x2 < 0 || x2 >= this.wid ? sideSelOutsideVal : (y < 0 || y >= this.hei ? sideSelOutsideVal : this.grid[y * this.wid + x2]));
                        if (sideSel.earlyFilter != null && !sideSel.earlyFilter(sideSelOutsideVal2)) {
                            valid2 = false;
                        } else {
                            sideSelOutsideVal2 = sideSelOutsideVal2 & sideSel.mask;
                            switch (sideSel.test) {
                                case Always:
                                    valid2 = true;
                                case Never:
                                    valid2 = false;
                                case Equal:
                                    valid2 = sideSelOutsideVal2 == sideSel.ref;
                                case NotEqual:
                                    valid2 = sideSelOutsideVal2 != sideSel.ref;
                                case Greater:
                                    valid2 = sideSelOutsideVal2 > sideSel.ref;
                                case GreaterEqual:
                                    valid2 = sideSelOutsideVal2 >= sideSel.ref;
                                case Less:
                                    valid2 = sideSelOutsideVal2 < sideSel.ref;
                                case LessEqual:
                                    valid2 = sideSelOutsideVal2 <= sideSel.ref;
                            }
                        }
                        flag = !valid2;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
                if (flag) {
                    break;
                }
                var valid = true; var valid2: Bool;
                for (x in from.a.x...from.b.x) {
                    var x2 = innerSel.outsideVal;
                    var x3 = (x < 0 || x >= this.wid ? x2 : (y < 0 || y >= this.hei ? x2 : this.grid[y * this.wid + x]));
                    if (innerSel.earlyFilter != null && !innerSel.earlyFilter(x3)) {
                        valid2 = false;
                    } else {
                        x3 = x3 & innerSel.mask;
                        switch (innerSel.test) {
                            case Always:
                                valid2 = true;
                            case Never:
                                valid2 = false;
                            case Equal:
                                valid2 = x3 == innerSel.ref;
                            case NotEqual:
                                valid2 = x3 != innerSel.ref;
                            case Greater:
                                valid2 = x3 > innerSel.ref;
                            case GreaterEqual:
                                valid2 = x3 >= innerSel.ref;
                            case Less:
                                valid2 = x3 < innerSel.ref;
                            case LessEqual:
                                valid2 = x3 <= innerSel.ref;
                        }
                    }
                    if (valid2) {
                        continue;
                    }
                    valid = false;
                    break;
                }
                valid2 = valid;
                if (!valid) {
                    break;
                }
                y += dy;
            }
            var height = dir == 0 ? from.a.y - (y + 1) : y - from.a.y;
            if (height == 0) return null;
            return new Rectangle(from.a.x, dir == 0 ? y + 1 : from.a.y, from.b.x - from.a.x, height);
        }
        var valid = true;
        var x = from.a.x;
        if (dir == 3) {
            x--;
        }
        while (x >= 0 && x < this.wid) {
            var flag3: Bool;
            if (sideSel != null) { var flag2: Bool;
                var n3: Int = from.a.y - 1;
                var sideSelOutsideVal2 = sideSel.outsideVal;
                var sideSelOutsideVal3 = (x < 0 || x >= this.wid ? sideSelOutsideVal2 : (n3 < 0 || n3 >= this.hei ? sideSelOutsideVal2 : this.grid[n3 * this.wid + x]));
                if (sideSel.earlyFilter != null && !sideSel.earlyFilter(sideSelOutsideVal3)) {
                    flag2 = false;
                } else {
                    sideSelOutsideVal3 = sideSelOutsideVal3 & sideSel.mask;
                    switch (sideSel.test) {
                        case Always:
                            flag2 = true;
                        case Never:
                            flag2 = false;
                        case Equal:
                            flag2 = sideSelOutsideVal3 == sideSel.ref;
                        case NotEqual:
                            flag2 = sideSelOutsideVal3 != sideSel.ref;
                        case Greater:
                            flag2 = sideSelOutsideVal3 > sideSel.ref;
                        case GreaterEqual:
                            flag2 = sideSelOutsideVal3 >= sideSel.ref;
                        case Less:
                            flag2 = sideSelOutsideVal3 < sideSel.ref;
                        case LessEqual:
                            flag2 = sideSelOutsideVal3 <= sideSel.ref;
                    }
                }
                if (flag2) { var valid2: Bool;
                    var n4: Int = from.b.y;
                    var outside = sideSel.outsideVal; var outside2 = (x < 0 || x >= this.wid ? outside : (n4 < 0 || n4 >= this.hei ? outside : this.grid[n4 * this.wid + x]));
                    if (sideSel.earlyFilter != null && !sideSel.earlyFilter(outside2)) {
                        valid2 = false;
                    } else {
                        outside2 = outside2 & sideSel.mask;
                        switch (sideSel.test) {
                            case Always:
                                valid2 = true;
                            case Never:
                                valid2 = false;
                            case Equal:
                                valid2 = outside2 == sideSel.ref;
                            case NotEqual:
                                valid2 = outside2 != sideSel.ref;
                            case Greater:
                                valid2 = outside2 > sideSel.ref;
                            case GreaterEqual:
                                valid2 = outside2 >= sideSel.ref;
                            case Less:
                                valid2 = outside2 < sideSel.ref;
                            case LessEqual:
                                valid2 = outside2 <= sideSel.ref;
                        }
                    }
                    flag3 = !valid2;
                } else {
                    flag3 = true;
                }
            } else {
                flag3 = false;
            }
            if (flag3) {
                break;
            }
            var valid = true; var valid2: Bool;
            for (y in from.a.y...from.b.y) {
                var outside = innerSel.outsideVal; var outside3 = (x < 0 || x >= this.wid ? outside : (y < 0 || y >= this.hei ? outside : this.grid[y * this.wid + x]));
                if (innerSel.earlyFilter != null && !innerSel.earlyFilter(outside3)) {
                    valid2 = false;
                } else {
                    outside3 = outside3 & innerSel.mask;
                    switch (innerSel.test) {
                        case Always:
                            valid2 = true;
                        case Never:
                            valid2 = false;
                        case Equal:
                            valid2 = outside3 == innerSel.ref;
                        case NotEqual:
                            valid2 = outside3 != innerSel.ref;
                        case Greater:
                            valid2 = outside3 > innerSel.ref;
                        case GreaterEqual:
                            valid2 = outside3 >= innerSel.ref;
                        case Less:
                            valid2 = outside3 < innerSel.ref;
                        case LessEqual:
                            valid2 = outside3 <= innerSel.ref;
                    }
                }
                if (valid2) {
                    continue;
                }
                valid = false;
                break;
            }
            valid2 = valid;
            if (!valid) {
                break;
            }
            x += dx;
        }
        var width = dir == 3 ? from.a.x - (x + 1) : x - from.a.x;
        if (width == 0) return null;
        return new Rectangle(dir == 3 ? x + 1 : from.a.x, from.a.y, width, from.b.y - from.a.y);
    }

    public function scanRectangles(from: Segment, dir: Int, innerSel: Selector, sideSel: Selector): Array<Rectangle> {
        var parser = this;
        var initial: Rectangle = this.scanRectangle(from, dir, innerSel, sideSel);
        if (initial == null) {
            return null;
        }
        var result: Array<Rectangle> = new Array();
        var rects: Array<Rectangle> = [initial];
        while (rects.length > 0) {
            var r = rects.shift();
            switch (dir) {
                case 0:
                    var edge = r.y;
                    var spans = new Array<Segment>();
                    var first = -1;
                    var cross = dir == 0 ? edge - 1 : edge;
                    for (pos in r.x...(r.x + r.wid)) {
                        var outside = innerSel.outsideVal;
                        var pixel = pos < 0 || pos >= parser.wid ? outside : (cross < 0 || cross >= parser.hei ? outside : parser.grid[cross * parser.wid + pos]);
                        var matches: Bool;
                        if (innerSel.earlyFilter != null && !innerSel.earlyFilter(pixel)) {
                            matches = false;
                        } else {
                            pixel = pixel & innerSel.mask;
                            switch (innerSel.test) {
                                case Always:
                                    matches = true;
                                case Never:
                                    matches = false;
                                case Equal:
                                    matches = pixel == innerSel.ref;
                                case NotEqual:
                                    matches = pixel != innerSel.ref;
                                case Greater:
                                    matches = pixel > innerSel.ref;
                                case GreaterEqual:
                                    matches = pixel >= innerSel.ref;
                                case Less:
                                    matches = pixel < innerSel.ref;
                                case LessEqual:
                                    matches = pixel <= innerSel.ref;
                            }
                        }
                        if (first < 0 && matches) first = pos;
                        if (first >= 0 && !matches) { var nextSpan = new Segment(new Vertex(first, edge, 0), new Vertex(pos, edge, 0)); spans.push(nextSpan); }
                        if (!matches) first = -1;
                    }
                    if (first >= 0) {
                        var limit = r.x + r.wid;
                        { var nextSpan = new Segment(new Vertex(first, edge, 0), new Vertex(limit, edge, 0)); spans.push(nextSpan); }
                    }
                    var cursor = r.x;
                    for (segment in spans) {
                        var extension = parser.scanRectangle(segment, dir, innerSel, sideSel);
                        if (extension == null) {
                            cursor = segment.b.x;
                            continue;
                        }
                        if (segment.a.x > r.x) result.push(new Rectangle(cursor, r.y, segment.a.x - cursor, r.hei));
                        var start = r.y < extension.y ? r.y : extension.y;
                        var stop = r.y + r.hei > extension.y + extension.hei ? r.y + r.hei : extension.y + extension.hei;
                        rects.push(new Rectangle(segment.a.x, start, extension.wid, stop - start));
                        cursor = segment.b.x;
                    }
                    if (cursor < r.x + r.wid) result.push(new Rectangle(cursor, r.y, r.x + r.wid - cursor, r.hei));
                case 1:
                    var edge = r.x + r.wid;
                    var spans = new Array<Segment>();
                    var first = -1;
                    var cross = dir == 3 ? edge - 1 : edge;
                    for (pos in r.y...(r.y + r.hei)) {
                        var outside = innerSel.outsideVal;
                        var pixel = cross < 0 || cross >= parser.wid ? outside : (pos < 0 || pos >= parser.hei ? outside : parser.grid[pos * parser.wid + cross]);
                        var matches: Bool;
                        if (innerSel.earlyFilter != null && !innerSel.earlyFilter(pixel)) {
                            matches = false;
                        } else {
                            pixel = pixel & innerSel.mask;
                            switch (innerSel.test) {
                                case Always:
                                    matches = true;
                                case Never:
                                    matches = false;
                                case Equal:
                                    matches = pixel == innerSel.ref;
                                case NotEqual:
                                    matches = pixel != innerSel.ref;
                                case Greater:
                                    matches = pixel > innerSel.ref;
                                case GreaterEqual:
                                    matches = pixel >= innerSel.ref;
                                case Less:
                                    matches = pixel < innerSel.ref;
                                case LessEqual:
                                    matches = pixel <= innerSel.ref;
                            }
                        }
                        if (first < 0 && matches) first = pos;
                        if (first >= 0 && !matches) { var nextSpan = new Segment(new Vertex(edge, first, 0), new Vertex(edge, pos, 0)); spans.push(nextSpan); }
                        if (!matches) first = -1;
                    }
                    if (first >= 0) {
                        var limit = r.y + r.hei;
                        { var nextSpan = new Segment(new Vertex(edge, first, 0), new Vertex(edge, limit, 0)); spans.push(nextSpan); }
                    }
                    var cursor = r.y;
                    for (segment in spans) {
                        var extension = parser.scanRectangle(segment, dir, innerSel, sideSel);
                        if (extension == null) {
                            cursor = segment.b.y;
                            continue;
                        }
                        if (segment.a.y > r.y) result.push(new Rectangle(r.x, cursor, r.wid, segment.a.y - cursor));
                        var start = r.x < extension.x ? r.x : extension.x;
                        var stop = r.x + r.wid > extension.x + extension.wid ? r.x + r.wid : extension.x + extension.wid;
                        rects.push(new Rectangle(start, segment.a.y, stop - start, extension.hei));
                        cursor = segment.b.y;
                    }
                    if (cursor < r.y + r.hei) result.push(new Rectangle(r.x, cursor, r.wid, r.y + r.hei - cursor));
                case 2:
                    var edge = r.y + r.hei;
                    var spans = new Array<Segment>();
                    var first = -1;
                    var cross = dir == 0 ? edge - 1 : edge;
                    for (pos in r.x...(r.x + r.wid)) {
                        var outside = innerSel.outsideVal;
                        var pixel = pos < 0 || pos >= parser.wid ? outside : (cross < 0 || cross >= parser.hei ? outside : parser.grid[cross * parser.wid + pos]);
                        var matches: Bool;
                        if (innerSel.earlyFilter != null && !innerSel.earlyFilter(pixel)) {
                            matches = false;
                        } else {
                            pixel = pixel & innerSel.mask;
                            switch (innerSel.test) {
                                case Always:
                                    matches = true;
                                case Never:
                                    matches = false;
                                case Equal:
                                    matches = pixel == innerSel.ref;
                                case NotEqual:
                                    matches = pixel != innerSel.ref;
                                case Greater:
                                    matches = pixel > innerSel.ref;
                                case GreaterEqual:
                                    matches = pixel >= innerSel.ref;
                                case Less:
                                    matches = pixel < innerSel.ref;
                                case LessEqual:
                                    matches = pixel <= innerSel.ref;
                            }
                        }
                        if (first < 0 && matches) first = pos;
                        if (first >= 0 && !matches) { var nextSpan = new Segment(new Vertex(first, edge, 0), new Vertex(pos, edge, 0)); spans.push(nextSpan); }
                        if (!matches) first = -1;
                    }
                    if (first >= 0) {
                        var limit = r.x + r.wid;
                        { var nextSpan = new Segment(new Vertex(first, edge, 0), new Vertex(limit, edge, 0)); spans.push(nextSpan); }
                    }
                    var cursor = r.x;
                    for (segment in spans) {
                        var extension = parser.scanRectangle(segment, dir, innerSel, sideSel);
                        if (extension == null) {
                            cursor = segment.b.x;
                            continue;
                        }
                        if (segment.a.x > r.x) result.push(new Rectangle(cursor, r.y, segment.a.x - cursor, r.hei));
                        var start = r.y < extension.y ? r.y : extension.y;
                        var stop = r.y + r.hei > extension.y + extension.hei ? r.y + r.hei : extension.y + extension.hei;
                        rects.push(new Rectangle(segment.a.x, start, extension.wid, stop - start));
                        cursor = segment.b.x;
                    }
                    if (cursor < r.x + r.wid) result.push(new Rectangle(cursor, r.y, r.x + r.wid - cursor, r.hei));
                case 3:
                    var edge = r.x;
                    var spans = new Array<Segment>();
                    var first = -1;
                    var cross = dir == 3 ? edge - 1 : edge;
                    for (pos in r.y...(r.y + r.hei)) {
                        var outside = innerSel.outsideVal;
                        var pixel = cross < 0 || cross >= parser.wid ? outside : (pos < 0 || pos >= parser.hei ? outside : parser.grid[pos * parser.wid + cross]);
                        var matches: Bool;
                        if (innerSel.earlyFilter != null && !innerSel.earlyFilter(pixel)) {
                            matches = false;
                        } else {
                            pixel = pixel & innerSel.mask;
                            switch (innerSel.test) {
                                case Always:
                                    matches = true;
                                case Never:
                                    matches = false;
                                case Equal:
                                    matches = pixel == innerSel.ref;
                                case NotEqual:
                                    matches = pixel != innerSel.ref;
                                case Greater:
                                    matches = pixel > innerSel.ref;
                                case GreaterEqual:
                                    matches = pixel >= innerSel.ref;
                                case Less:
                                    matches = pixel < innerSel.ref;
                                case LessEqual:
                                    matches = pixel <= innerSel.ref;
                            }
                        }
                        if (first < 0 && matches) first = pos;
                        if (first >= 0 && !matches) { var nextSpan = new Segment(new Vertex(edge, first, 0), new Vertex(edge, pos, 0)); spans.push(nextSpan); }
                        if (!matches) first = -1;
                    }
                    if (first >= 0) {
                        var limit = r.y + r.hei;
                        { var nextSpan = new Segment(new Vertex(edge, first, 0), new Vertex(edge, limit, 0)); spans.push(nextSpan); }
                    }
                    var cursor = r.y;
                    for (segment in spans) {
                        var extension = parser.scanRectangle(segment, dir, innerSel, sideSel);
                        if (extension == null) {
                            cursor = segment.b.y;
                            continue;
                        }
                        if (segment.a.y > r.y) result.push(new Rectangle(r.x, cursor, r.wid, segment.a.y - cursor));
                        var start = r.x < extension.x ? r.x : extension.x;
                        var stop = r.x + r.wid > extension.x + extension.wid ? r.x + r.wid : extension.x + extension.wid;
                        rects.push(new Rectangle(start, segment.a.y, stop - start, extension.hei));
                        cursor = segment.b.y;
                    }
                    if (cursor < r.y + r.hei) result.push(new Rectangle(r.x, cursor, r.wid, r.y + r.hei - cursor));
                default:
                    throw "invalid dir";
            }
        }
        return result;
    }
}

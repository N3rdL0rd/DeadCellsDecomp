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
                var low: Int = (test(s, ({ var var13: Int = x - 1; var var75: Int = y - 1; var outside: Int = s.outsideVal; (var13 < 0 || var13 >= this.wid) ? outside : ((var75 < 0 || var75 >= this.hei) ? outside : this.grid[var75 * this.wid + var13]); })) ? 1 : 0)
                    | (test(s, ({ var var106: Int = y - 1; var outside: Int = s.outsideVal; (x < 0 || x >= this.wid) ? outside : ((var106 < 0 || var106 >= this.hei) ? outside : this.grid[var106 * this.wid + x]); })) ? 1 : 0) << 1
                    | (test(s, ({ var outside: Int = s.outsideVal; (x < 0 || x >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x]); })) ? 1 : 0) << 2;
                var high: Bool = test(s, ({ var var181: Int = x - 1; var outside: Int = s.outsideVal; (var181 < 0 || var181 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + var181]); }));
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
            var sample: Int = (test(s, ({ var var237: Int = x1 - 1; var var239: Int = y - 1; var outside: Int = s.outsideVal; (var237 < 0 || var237 >= this.wid) ? outside : ((var239 < 0 || var239 >= this.hei) ? outside : this.grid[var239 * this.wid + var237]); })) ? 1 : 0)
                | (test(s, ({ var var278: Int = y - 1; var outside: Int = s.outsideVal; (x1 < 0 || x1 >= this.wid) ? outside : ((var278 < 0 || var278 >= this.hei) ? outside : this.grid[var278 * this.wid + x1]); })) ? 1 : 0) << 1
                | (test(s, ({ var outside: Int = s.outsideVal; (x1 < 0 || x1 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x1]); })) ? 1 : 0) << 2
                | (test(s, ({ var var362: Int = x1 - 1; var outside: Int = s.outsideVal; (var362 < 0 || var362 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + var362]); })) ? 1 : 0) << 3;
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
                sample = (test(s, ({ var var430: Int = x1 - 1; var var432: Int = y - 1; var outside: Int = s.outsideVal; (var430 < 0 || var430 >= this.wid) ? outside : ((var432 < 0 || var432 >= this.hei) ? outside : this.grid[var432 * this.wid + var430]); })) ? 1 : 0)
                    | (test(s, ({ var var467: Int = y - 1; var outside: Int = s.outsideVal; (x1 < 0 || x1 >= this.wid) ? outside : ((var467 < 0 || var467 >= this.hei) ? outside : this.grid[var467 * this.wid + x1]); })) ? 1 : 0) << 1
                    | (test(s, ({ var outside: Int = s.outsideVal; (x1 < 0 || x1 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x1]); })) ? 1 : 0) << 2
                    | (test(s, ({ var var542: Int = x1 - 1; var outside: Int = s.outsideVal; (var542 < 0 || var542 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + var542]); })) ? 1 : 0) << 3;
                var var581: Array<Int> = Parser.STEP_MATRIX[dir];
                dir = var581[sample];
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
        var var33: Array<Array<Polygon>> = [];
        var i: Int = 0;
        var shapesLength2: Int = shapes.length;
        while (i < shapesLength2) {
            i++;
            var33.push(new Array());
        }
        var shapeHoles: Array<Array<Polygon>> = var33;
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
        var var57: Array<PiercedPolygon> = ([] : Array<PiercedPolygon>);
        var shapesLength3: Int = shapes.length;
        for (i in 0...shapesLength3) {
            var57.push(new PiercedPolygon(shapes[i], cast shapeHoles[i]));
        }
        return var57;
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
        var var114: Selector;
        var var126: Int;
        var var22: Bool;
        var var23: Bool;
        var var162: Int;
        var valid: Bool;
        var var235: Bool;
        var segment3: Segment;
        var segment4: Segment;
        var var9: Selector;
        var var17: Int;
        var var67: Int;
        var var2310: Bool;
        var segment: Segment;
        var segment2: Segment;
        if (nrm == -1) {
            throw "invalid direction";
        }
        var result: Array<Segment> = new Array();
        if (!(nrm != 0 && nrm != 2)) {
            if (nrm == 0) {
                var9 = sA;
                sA = sB;
                sB = var9;
            }
            for (y in 0...this.hei + 1) {
                var start: Int = -1;
                for (x in 0...this.wid) {
                                        var2310 = test(sA, ({ var var15: Int = y - 1; var outside: Int = sA.outsideVal; (x < 0 || x >= this.wid) ? outside : ((var15 < 0 || var15 >= this.hei) ? outside : this.grid[var15 * this.wid + x]); })) && test(sB, ({ var outside: Int = sB.outsideVal; (x < 0 || x >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x]); }));
                    if (start < 0 && var2310) {
                        start = x;
                    }
                    if (start >= 0 && !var2310) {
                        segment = new Segment(new Vertex(start, y, 0), new Vertex(x, y, 0));
                        segment.normal = nrm;
                        result.push(segment);
                    }
                    if (!var2310) {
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
                var114 = sA;
                sA = sB;
                sB = var114;
            }
            for (x in 0...this.wid + 1) {
                var start: Int = -1;
                for (y in 0...this.hei) {
                                        var235 = test(sA, ({ var var122: Int = x - 1; var outside: Int = sA.outsideVal; (var122 < 0 || var122 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + var122]); })) && test(sB, ({ var outside: Int = sB.outsideVal; (x < 0 || x >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x]); }));
                    if (start < 0 && var235) {
                        start = y;
                    }
                    if (start >= 0 && !var235) {
                        segment3 = new Segment(new Vertex(x, start, 0), new Vertex(x, y, 0));
                        segment3.normal = nrm;
                        result.push(segment3);
                    }
                    if (!var235) {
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
                var sample: Int = 0 | (test(outerSel, ({ var var13: Int = x - 1; var var67: Int = y - 1; var outside: Int = outerSel.outsideVal; (var13 < 0 || var13 >= this.wid) ? outside : ((var67 < 0 || var67 >= this.hei) ? outside : this.grid[var67 * this.wid + var13]); })) ? 1 : 0)
                    | (test(outerSel, ({ var var100: Int = y - 1; var outside: Int = outerSel.outsideVal; (x < 0 || x >= this.wid) ? outside : ((var100 < 0 || var100 >= this.hei) ? outside : this.grid[var100 * this.wid + x]); })) ? 1 : 0) << 1
                    | (test(outerSel, ({ var outside: Int = outerSel.outsideVal; (x < 0 || x >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x]); })) ? 1 : 0) << 2
                    | (test(outerSel, ({ var var175: Int = x - 1; var outside: Int = outerSel.outsideVal; (var175 < 0 || var175 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + var175]); })) ? 1 : 0) << 3
                    | (test(innerSel, ({ var var213: Int = x - 1; var var214: Int = y - 1; var outside: Int = innerSel.outsideVal; (var213 < 0 || var213 >= this.wid) ? outside : ((var214 < 0 || var214 >= this.hei) ? outside : this.grid[var214 * this.wid + var213]); })) ? 1 : 0) << 4
                    | (test(innerSel, ({ var var252: Int = y - 1; var outside: Int = innerSel.outsideVal; (x < 0 || x >= this.wid) ? outside : ((var252 < 0 || var252 >= this.hei) ? outside : this.grid[var252 * this.wid + x]); })) ? 1 : 0) << 5
                    | (test(innerSel, ({ var outside: Int = innerSel.outsideVal; (x < 0 || x >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + x]); })) ? 1 : 0) << 6
                    | (test(innerSel, ({ var var327: Int = x - 1; var outside: Int = innerSel.outsideVal; (var327 < 0 || var327 >= this.wid) ? outside : ((y < 0 || y >= this.hei) ? outside : this.grid[y * this.wid + var327]); })) ? 1 : 0) << 7;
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
            var var370: Int = Type.enumIndex(e.type);
            switch (var370) {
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
        var var9: Int;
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
                var var74: Bool;
                if (sideSel != null) { var var19: Bool;
                    var var42: Int = from.a.x - 1;
                    var var13 = sideSel.outsideVal;
                    var var14 = (var42 < 0 || var42 >= this.wid ? var13 : (y < 0 || y >= this.hei ? var13 : this.grid[y * this.wid + var42]));
                    if (sideSel.earlyFilter != null && !sideSel.earlyFilter(var14)) {
                        var19 = false;
                    } else {
                        var14 = var14 & sideSel.mask;
                        switch (sideSel.test) {
                            case Always:
                                var19 = true;
                            case Never:
                                var19 = false;
                            case Equal:
                                var19 = var14 == sideSel.ref;
                            case NotEqual:
                                var19 = var14 != sideSel.ref;
                            case Greater:
                                var19 = var14 > sideSel.ref;
                            case GreaterEqual:
                                var19 = var14 >= sideSel.ref;
                            case Less:
                                var19 = var14 < sideSel.ref;
                            case LessEqual:
                                var19 = var14 <= sideSel.ref;
                        }
                    }
                    if (var19) { var var20: Bool;
                        var var15 = from.b.x;
                        var sideSelOutsideVal: Int = sideSel.outsideVal;
                        var var23 = (var15 < 0 || var15 >= this.wid ? sideSelOutsideVal : (y < 0 || y >= this.hei ? sideSelOutsideVal : this.grid[y * this.wid + var15]));
                        if (sideSel.earlyFilter != null && !sideSel.earlyFilter(var23)) {
                            var20 = false;
                        } else {
                            var23 = var23 & sideSel.mask;
                            switch (sideSel.test) {
                                case Always:
                                    var20 = true;
                                case Never:
                                    var20 = false;
                                case Equal:
                                    var20 = var23 == sideSel.ref;
                                case NotEqual:
                                    var20 = var23 != sideSel.ref;
                                case Greater:
                                    var20 = var23 > sideSel.ref;
                                case GreaterEqual:
                                    var20 = var23 >= sideSel.ref;
                                case Less:
                                    var20 = var23 < sideSel.ref;
                                case LessEqual:
                                    var20 = var23 <= sideSel.ref;
                            }
                        }
                        var74 = !var20;
                    } else {
                        var74 = true;
                    }
                } else {
                    var74 = false;
                }
                if (var74) {
                    break;
                }
                var valid = true; var var20: Bool;
                for (x in from.a.x...from.b.x) {
                    var var15 = innerSel.outsideVal;
                    var var78 = (x < 0 || x >= this.wid ? var15 : (y < 0 || y >= this.hei ? var15 : this.grid[y * this.wid + x]));
                    if (innerSel.earlyFilter != null && !innerSel.earlyFilter(var78)) {
                        var20 = false;
                    } else {
                        var78 = var78 & innerSel.mask;
                        switch (innerSel.test) {
                            case Always:
                                var20 = true;
                            case Never:
                                var20 = false;
                            case Equal:
                                var20 = var78 == innerSel.ref;
                            case NotEqual:
                                var20 = var78 != innerSel.ref;
                            case Greater:
                                var20 = var78 > innerSel.ref;
                            case GreaterEqual:
                                var20 = var78 >= innerSel.ref;
                            case Less:
                                var20 = var78 < innerSel.ref;
                            case LessEqual:
                                var20 = var78 <= innerSel.ref;
                        }
                    }
                    if (var20) {
                        continue;
                    }
                    valid = false;
                    break;
                }
                var20 = valid;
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
            var var167: Bool;
            if (sideSel != null) { var var19: Bool;
                var var111: Int = from.a.y - 1;
                var var23 = sideSel.outsideVal;
                var var24 = (x < 0 || x >= this.wid ? var23 : (var111 < 0 || var111 >= this.hei ? var23 : this.grid[var111 * this.wid + x]));
                if (sideSel.earlyFilter != null && !sideSel.earlyFilter(var24)) {
                    var19 = false;
                } else {
                    var24 = var24 & sideSel.mask;
                    switch (sideSel.test) {
                        case Always:
                            var19 = true;
                        case Never:
                            var19 = false;
                        case Equal:
                            var19 = var24 == sideSel.ref;
                        case NotEqual:
                            var19 = var24 != sideSel.ref;
                        case Greater:
                            var19 = var24 > sideSel.ref;
                        case GreaterEqual:
                            var19 = var24 >= sideSel.ref;
                        case Less:
                            var19 = var24 < sideSel.ref;
                        case LessEqual:
                            var19 = var24 <= sideSel.ref;
                    }
                }
                if (var19) { var var20: Bool;
                    var var26: Int = from.b.y;
                    var outside = sideSel.outsideVal; var var34 = (x < 0 || x >= this.wid ? outside : (var26 < 0 || var26 >= this.hei ? outside : this.grid[var26 * this.wid + x]));
                    if (sideSel.earlyFilter != null && !sideSel.earlyFilter(var34)) {
                        var20 = false;
                    } else {
                        var34 = var34 & sideSel.mask;
                        switch (sideSel.test) {
                            case Always:
                                var20 = true;
                            case Never:
                                var20 = false;
                            case Equal:
                                var20 = var34 == sideSel.ref;
                            case NotEqual:
                                var20 = var34 != sideSel.ref;
                            case Greater:
                                var20 = var34 > sideSel.ref;
                            case GreaterEqual:
                                var20 = var34 >= sideSel.ref;
                            case Less:
                                var20 = var34 < sideSel.ref;
                            case LessEqual:
                                var20 = var34 <= sideSel.ref;
                        }
                    }
                    var167 = !var20;
                } else {
                    var167 = true;
                }
            } else {
                var167 = false;
            }
            if (var167) {
                break;
            }
            var valid = true; var var20: Bool;
            for (y in from.a.y...from.b.y) {
                var outside = innerSel.outsideVal; var var173 = (x < 0 || x >= this.wid ? outside : (y < 0 || y >= this.hei ? outside : this.grid[y * this.wid + x]));
                if (innerSel.earlyFilter != null && !innerSel.earlyFilter(var173)) {
                    var20 = false;
                } else {
                    var173 = var173 & innerSel.mask;
                    switch (innerSel.test) {
                        case Always:
                            var20 = true;
                        case Never:
                            var20 = false;
                        case Equal:
                            var20 = var173 == innerSel.ref;
                        case NotEqual:
                            var20 = var173 != innerSel.ref;
                        case Greater:
                            var20 = var173 > innerSel.ref;
                        case GreaterEqual:
                            var20 = var173 >= innerSel.ref;
                        case Less:
                            var20 = var173 < innerSel.ref;
                        case LessEqual:
                            var20 = var173 <= innerSel.ref;
                    }
                }
                if (var20) {
                    continue;
                }
                valid = false;
                break;
            }
            var20 = valid;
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

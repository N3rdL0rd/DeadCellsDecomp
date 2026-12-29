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
                var9 = -1;
                dy = -1;
            case 1:
                dx = 1;
                var9 = 0;
                dy = 0;
            case 2:
                dx = 0;
                var9 = 1;
                dy = 1;
            case 3:
                dx = -1;
                var9 = 0;
                dy = 0;
            default:
                throw "invalid dir";
        }
        var valid: Bool;
        var y: Int;
        var var19: Bool;
        var var20: Bool;
        var var24: Int;
        var var23: Int;
        var x: Int;
        var hei: Int;
        if (var9 != 0) {
            valid = true;
            y = from.a.y;
            if (dir == 0) {
                y--;
            }
            var var13: Int;
            var var14: Int;
            while (y >= 0) {
                if (y >= this.hei) {
                    break;
                }
                var var15: Int;
                var var74: Bool;
                if (sideSel != null) {
                    var var42: Int;
                    var42 = from.a.x - 1;
                    var13 = sideSel.outsideVal;
                    if (var42 >= 0 && var42 < this.wid) {
                        if (y >= 0 && y < this.hei) {
                            var14 = y * this.wid + var42;
                            var14 = this.grid[var14];
                        } else {
                            var14 = var13;
                        }
                    } else {
                        var14 = var13;
                    }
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
                    var20 = var19;
                    if (var19) {
                        var15 = from.b.x;
                        var sideSelOutsideVal: Int;
                        sideSelOutsideVal = sideSel.outsideVal;
                        var24 = 0;
                        if (var15 >= 0 && var15 < this.wid) {
                            var24 = 0;
                            if (y >= 0 && y < this.hei) {
                                var grid2: Array<Int>;
                                grid2 = this.grid;
                                var24 = this.wid;
                                var23 = y * var24 + var15;
                                var24 = grid2.length;
                                if ((var23 : UInt) >= (var24 : UInt)) {
                                    var23 = 0;
                                } else {
                                    var24 = var23 << 2;
                                    var23 = grid2[var23];
                                }
                            } else {
                                var23 = sideSelOutsideVal;
                            }
                        } else {
                            var23 = sideSelOutsideVal;
                        }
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
                        var20 = true;
                        var74 = true;
                    }
                } else {
                    var19 = false;
                    var74 = false;
                }
                if (var74) {
                    break;
                }
                valid = true;
                var13 = from.b.x;
                for (x in from.a.x...var13) {
                    var15 = innerSel.outsideVal;
                    var23 = 0;
                    var var78: Int;
                    if (x >= 0 && x < this.wid) {
                        var23 = 0;
                        if (y >= 0 && y < this.hei) {
                            var78 = this.grid[y * this.wid + x];
                        } else {
                            var78 = var15;
                        }
                    } else {
                        var78 = var15;
                    }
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
            if (dir == 0) {
                hei = from.a.y - (y + 1);
            } else {
                hei = y - from.a.y;
            }
            var14 = 0;
            if (hei == 0) {
                return null;
            }
            var13 = from.a.x;
            if (dir == 0) {
                var14 = y + 1;
            } else {
                var14 = from.a.y;
            }
            return new Rectangle(var13, var14, from.b.x - from.a.x, hei);
        }
        valid = true;
        x = from.a.x;
        var23 = 3;
        if (dir == 3) {
            x--;
        }
        while (x >= 0) {
            var23 = this.wid;
            if (x >= var23) {
                break;
            }
            var var167: Bool;
            if (sideSel != null) {
                var var111: Int = from.a.y - 1;
                var23 = sideSel.outsideVal;
                if (x >= 0 && x < this.wid) {
                    if (var111 >= 0 && var111 < this.hei) {
                        var24 = var111 * this.wid + x;
                        var24 = this.grid[var24];
                    } else {
                        var24 = var23;
                    }
                } else {
                    var24 = var23;
                }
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
                var20 = var19;
                if (var19) {
                    var var26: Int;
                    var26 = from.b.y;
                    var var34: Int;
                    var34 = (x >= 0 && x < this.wid && var26 >= 0 && var26 < this.hei) ? this.grid[var26 * this.wid + x] : sideSel.outsideVal;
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
                    var20 = true;
                    var167 = true;
                }
            } else {
                var19 = false;
                var167 = false;
            }
            if (var167) {
                break;
            }
            valid = true;
            var23 = from.b.y;
            for (y in from.a.y...var23) {
                var var173: Int;
                var173 = (x >= 0 && x < this.wid && y >= 0 && y < this.hei) ? this.grid[y * this.wid + x] : innerSel.outsideVal;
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
        var var1010: Int;
        if (dir == 3) {
            var var209: Int = from.a.x;
            var23 = x + 1;
            var209 -= x + 1;
            var1010 = var209;
        } else {
            var23 = from.a.x;
            var wid: Int = x - var23;
            var1010 = wid;
        }
        if (var1010 == 0) {
            return null;
        }
        if (dir == 3) {
            var23 = x + 1;
        } else {
            var23 = from.a.x;
        }
        return new Rectangle(var23, from.a.y, var1010, from.b.y - from.a.y);
    }

    public function scanRectangles(from: Segment, dir: Int, innerSel: Selector, sideSel: Selector): Array<Rectangle> {
        var r: Rectangle = this.scanRectangle(from, dir, innerSel, sideSel);
        if (r == null) {
            return null;
        }
        var result: Array<Rectangle> = new Array();
        var rects: Array<Rectangle> = [r];
        while (rects.length > 0) {
            r = rects.shift();
            var var23: Int;
            var var24: Int;
            var var25: Int;
            var var30: Bool;
            var var32: Int;
            var var35: Int;
            var var48: Int;
            var var49: Int;
            var var50: Int;
            var var52: Int;
            var var60: Int;
            var var61: Int;
            var var62: Int;
            var var64: Int;
            var var65: Int;
            var var72: Int;
            var var73: Int;
            var var74: Int;
            var var76: Int;
            switch (dir) {
                case 0:
                    var rY: Int = r.y;
                    var arrayObj: Array<Segment> = new Array();
                    var var87: Int = -1;
                    var var20: Int = (dir == 0 ? rY - 1 : rY);
                    var var22: Int = r.x;
                    var22 = r.x + r.wid;
                    for (var23 in r.x...var22) {
                        var24 = innerSel.outsideVal;
                        if (var23 >= 0 && var23 < this.wid) {
                            if (var20 >= 0 && var20 < this.hei) {
                                var25 = var20 * this.wid + var23;
                                var25 = this.grid[var25];
                            } else {
                                var25 = var24;
                            }
                        } else {
                            var25 = var24;
                        }
                        if (innerSel.earlyFilter != null && !innerSel.earlyFilter(var25)) {
                            var30 = false;
                        } else {
                            var25 = var25 & innerSel.mask;
                            switch (innerSel.test) {
                                case Always:
                                    var30 = true;
                                case Never:
                                    var30 = false;
                                case Equal:
                                    var30 = var25 == innerSel.ref;
                                case NotEqual:
                                    var30 = var25 != innerSel.ref;
                                case Greater:
                                    var30 = var25 > innerSel.ref;
                                case GreaterEqual:
                                    var30 = var25 >= innerSel.ref;
                                case Less:
                                    var30 = var25 < innerSel.ref;
                                case LessEqual:
                                    var30 = var25 <= innerSel.ref;
                            }
                        }
                        if (var87 < 0 && var30) {
                            var87 = var23;
                        }
                        if (var87 >= 0 && !var30) {
                            arrayObj.push(new Segment(new Vertex(var87, rY, 0), new Vertex(var23, rY, 0)));
                        }
                        if (!var30) {
                            var87 = -1;
                        }
                    }
                    if (var87 >= 0) {
                        var var111: Int;
                        var111 = r.x + r.wid;
                        arrayObj.push(new Segment(new Vertex(var87, rY, 0), new Vertex(var111, rY, 0)));
                    }
                    var var115: Int = r.x;
                    var22 = 0;
                    while (true) {
                        if (var22 >= arrayObj.length) {
                            break;
                        }
                        var24 = arrayObj.length;
                        var var116: Segment;
                        var116 = arrayObj[var22];
                        var22++;
                        var scanRectangle2: Rectangle;
                        scanRectangle2 = this.scanRectangle(var116, dir, innerSel, sideSel);
                        if (scanRectangle2 == null) {
                            var115 = var116.b.x;
                        } else {
                            var23 = var116.a.x;
                            var24 = r.x;
                            if (var24 < var23) {
                                var24 = r.y;
                                var25 = var116.a.x;
                                var25 = var116.a.x - var115;
                                var23 = result.push(new Rectangle(var115, var24, var25, r.hei));
                            }
                            var32 = r.y;
                            if (var32 < scanRectangle2.y) {
                                var32 = r.y;
                            } else {
                                var32 = scanRectangle2.y;
                            }
                            var35 = r.y;
                            var35 = r.y + r.hei;
                            var y2: Int;
                            y2 = scanRectangle2.y;
                            if (scanRectangle2.y + scanRectangle2.hei < var35) {
                                var35 = r.y;
                                var35 = r.y + r.hei;
                            } else {
                                var35 = scanRectangle2.y;
                                var35 = scanRectangle2.y + scanRectangle2.hei;
                            }
                            rects.push(new Rectangle(var116.a.x, var32, scanRectangle2.wid, var35 - var32));
                            var115 = var116.b.x;
                        }
                    }
                    var32 = r.x;
                    if (var115 >= r.x + r.wid) {
                        continue;
                    }
                    var32 = r.y;
                    var35 = r.x;
                    var35 = r.x + r.wid;
                    var35 -= var115;
                    result.push(new Rectangle(var115, var32, var35, r.hei));
                case 1:
                    var var139: Int = r.x + r.wid;
                    var arrayObj2: Array<Segment> = new Array();
                    var var141: Int = -1;
                    var var144: Int = (dir == 3 ? var139 - 1 : var139);
                    var var47: Int = r.y;
                    var47 = r.y + r.hei;
                    for (var48 in r.y...var47) {
                        var49 = innerSel.outsideVal;
                        if (var144 >= 0 && var144 < this.wid) {
                            if (var48 >= 0 && var48 < this.hei) {
                                var50 = var48 * this.wid + var144;
                                var50 = this.grid[var50];
                            } else {
                                var50 = var49;
                            }
                        } else {
                            var50 = var49;
                        }
                        if (innerSel.earlyFilter != null && !innerSel.earlyFilter(var50)) {
                            var30 = false;
                        } else {
                            var50 = var50 & innerSel.mask;
                            switch (innerSel.test) {
                                case Always:
                                    var30 = true;
                                case Never:
                                    var30 = false;
                                case Equal:
                                    var30 = var50 == innerSel.ref;
                                case NotEqual:
                                    var30 = var50 != innerSel.ref;
                                case Greater:
                                    var30 = var50 > innerSel.ref;
                                case GreaterEqual:
                                    var30 = var50 >= innerSel.ref;
                                case Less:
                                    var30 = var50 < innerSel.ref;
                                case LessEqual:
                                    var30 = var50 <= innerSel.ref;
                            }
                        }
                        if (var141 < 0 && var30) {
                            var141 = var48;
                        }
                        if (var141 >= 0 && !var30) {
                            arrayObj2.push(new Segment(new Vertex(var139, var141, 0), new Vertex(var139, var48, 0)));
                        }
                        if (!var30) {
                            var141 = -1;
                        }
                    }
                    if (var141 >= 0) {
                        var var175: Int;
                        var175 = r.y + r.hei;
                        arrayObj2.push(new Segment(new Vertex(var139, var141, 0), new Vertex(var139, var175, 0)));
                    }
                    var var179: Int = r.y;
                    var47 = 0;
                    while (true) {
                        if (var47 >= arrayObj2.length) {
                            break;
                        }
                        var49 = arrayObj2.length;
                        var var180: Segment;
                        var180 = arrayObj2[var47];
                        var47++;
                        var scanRectangle3: Rectangle;
                        scanRectangle3 = this.scanRectangle(var180, dir, innerSel, sideSel);
                        if (scanRectangle3 == null) {
                            var179 = var180.b.y;
                        } else {
                            var48 = var180.a.y;
                            if (r.y < var48) {
                                var48 = r.x;
                                var50 = r.wid;
                                var rectangle: Rectangle;
                                rectangle = new Rectangle(var48, var179, var50, var180.a.y - var179);
                                var48 = result.push(rectangle);
                            }
                            var52 = r.x;
                            if (var52 < scanRectangle3.x) {
                                var52 = r.x;
                            } else {
                                var52 = scanRectangle3.x;
                            }
                            var var53: Int;
                            var53 = r.x;
                            var53 = r.x + r.wid;
                            var x2: Int;
                            x2 = scanRectangle3.x;
                            if (scanRectangle3.x + scanRectangle3.wid < var53) {
                                var53 = r.x;
                                var53 = r.x + r.wid;
                            } else {
                                var53 = scanRectangle3.x;
                                var53 = scanRectangle3.x + scanRectangle3.wid;
                            }
                            rects.push(new Rectangle(var52, var180.a.y, var53 - var52, scanRectangle3.hei));
                            var179 = var180.b.y;
                        }
                    }
                    var52 = r.y;
                    if (var179 >= r.y + r.hei) {
                        continue;
                    }
                    result.push(new Rectangle(r.x, var179, r.wid, r.y + r.hei - var179));
                case 2:
                    var var211: Int = r.y + r.hei;
                    var arrayObj3: Array<Segment> = new Array();
                    var var213: Int = -1;
                    var var216: Int = (dir == 0 ? var211 - 1 : var211);
                    var var59: Int = r.x;
                    var59 = r.x + r.wid;
                    for (var60 in r.x...var59) {
                        var61 = innerSel.outsideVal;
                        if (var60 >= 0 && var60 < this.wid) {
                            if (var216 >= 0 && var216 < this.hei) {
                                var62 = var216 * this.wid + var60;
                                var62 = this.grid[var62];
                            } else {
                                var62 = var61;
                            }
                        } else {
                            var62 = var61;
                        }
                        if (innerSel.earlyFilter != null && !innerSel.earlyFilter(var62)) {
                            var30 = false;
                        } else {
                            var62 = var62 & innerSel.mask;
                            switch (innerSel.test) {
                                case Always:
                                    var30 = true;
                                case Never:
                                    var30 = false;
                                case Equal:
                                    var30 = var62 == innerSel.ref;
                                case NotEqual:
                                    var30 = var62 != innerSel.ref;
                                case Greater:
                                    var30 = var62 > innerSel.ref;
                                case GreaterEqual:
                                    var30 = var62 >= innerSel.ref;
                                case Less:
                                    var30 = var62 < innerSel.ref;
                                case LessEqual:
                                    var30 = var62 <= innerSel.ref;
                            }
                        }
                        if (var213 < 0 && var30) {
                            var213 = var60;
                        }
                        if (var213 >= 0 && !var30) {
                            arrayObj3.push(new Segment(new Vertex(var213, var211, 0), new Vertex(var60, var211, 0)));
                        }
                        if (!var30) {
                            var213 = -1;
                        }
                    }
                    if (var213 >= 0) {
                        var var247: Int;
                        var247 = r.x + r.wid;
                        arrayObj3.push(new Segment(new Vertex(var213, var211, 0), new Vertex(var247, var211, 0)));
                    }
                    var var251: Int = r.x;
                    var59 = 0;
                    while (true) {
                        if (var59 >= arrayObj3.length) {
                            break;
                        }
                        var61 = arrayObj3.length;
                        var var252: Segment;
                        var252 = arrayObj3[var59];
                        var59++;
                        var scanRectangle4: Rectangle;
                        scanRectangle4 = this.scanRectangle(var252, dir, innerSel, sideSel);
                        if (scanRectangle4 == null) {
                            var251 = var252.b.x;
                        } else {
                            var60 = var252.a.x;
                            var61 = r.x;
                            if (var61 < var60) {
                                var61 = r.y;
                                var62 = var252.a.x;
                                var62 = var252.a.x - var251;
                                var60 = result.push(new Rectangle(var251, var61, var62, r.hei));
                            }
                            var64 = r.y;
                            if (var64 < scanRectangle4.y) {
                                var64 = r.y;
                            } else {
                                var64 = scanRectangle4.y;
                            }
                            var65 = r.y;
                            var65 = r.y + r.hei;
                            var y3: Int;
                            y3 = scanRectangle4.y;
                            if (scanRectangle4.y + scanRectangle4.hei < var65) {
                                var65 = r.y;
                                var65 = r.y + r.hei;
                            } else {
                                var65 = scanRectangle4.y;
                                var65 = scanRectangle4.y + scanRectangle4.hei;
                            }
                            rects.push(new Rectangle(var252.a.x, var64, scanRectangle4.wid, var65 - var64));
                            var251 = var252.b.x;
                        }
                    }
                    var64 = r.x;
                    if (var251 >= r.x + r.wid) {
                        continue;
                    }
                    var64 = r.y;
                    var65 = r.x;
                    var65 = r.x + r.wid;
                    var65 -= var251;
                    result.push(new Rectangle(var251, var64, var65, r.hei));
                case 3:
                    var rX: Int = r.x;
                    var arrayObj4: Array<Segment> = new Array();
                    var var281: Int = -1;
                    var var284: Int = (dir == 3 ? rX - 1 : rX);
                    var var71: Int = r.y;
                    var71 = r.y + r.hei;
                    for (var72 in r.y...var71) {
                        var73 = innerSel.outsideVal;
                        if (var284 >= 0 && var284 < this.wid) {
                            if (var72 >= 0 && var72 < this.hei) {
                                var74 = var72 * this.wid + var284;
                                var74 = this.grid[var74];
                            } else {
                                var74 = var73;
                            }
                        } else {
                            var74 = var73;
                        }
                        if (innerSel.earlyFilter != null && !innerSel.earlyFilter(var74)) {
                            var30 = false;
                        } else {
                            var74 = var74 & innerSel.mask;
                            switch (innerSel.test) {
                                case Always:
                                    var30 = true;
                                case Never:
                                    var30 = false;
                                case Equal:
                                    var30 = var74 == innerSel.ref;
                                case NotEqual:
                                    var30 = var74 != innerSel.ref;
                                case Greater:
                                    var30 = var74 > innerSel.ref;
                                case GreaterEqual:
                                    var30 = var74 >= innerSel.ref;
                                case Less:
                                    var30 = var74 < innerSel.ref;
                                case LessEqual:
                                    var30 = var74 <= innerSel.ref;
                            }
                        }
                        if (var281 < 0 && var30) {
                            var281 = var72;
                        }
                        if (var281 >= 0 && !var30) {
                            arrayObj4.push(new Segment(new Vertex(rX, var281, 0), new Vertex(rX, var72, 0)));
                        }
                        if (!var30) {
                            var281 = -1;
                        }
                    }
                    if (var281 >= 0) {
                        var var315: Int;
                        var315 = r.y + r.hei;
                        arrayObj4.push(new Segment(new Vertex(rX, var281, 0), new Vertex(rX, var315, 0)));
                    }
                    var var319: Int = r.y;
                    var71 = 0;
                    while (true) {
                        if (var71 >= arrayObj4.length) {
                            break;
                        }
                        var73 = arrayObj4.length;
                        var var320: Segment;
                        var320 = arrayObj4[var71];
                        var71++;
                        var scanRectangle5: Rectangle;
                        scanRectangle5 = this.scanRectangle(var320, dir, innerSel, sideSel);
                        if (scanRectangle5 == null) {
                            var319 = var320.b.y;
                        } else {
                            var72 = var320.a.y;
                            if (r.y < var72) {
                                var72 = r.x;
                                var74 = r.wid;
                                var rectangle2: Rectangle;
                                rectangle2 = new Rectangle(var72, var319, var74, var320.a.y - var319);
                                var72 = result.push(rectangle2);
                            }
                            var76 = r.x;
                            if (var76 < scanRectangle5.x) {
                                var76 = r.x;
                            } else {
                                var76 = scanRectangle5.x;
                            }
                            var var77: Int;
                            var77 = r.x;
                            var77 = r.x + r.wid;
                            var x3: Int;
                            x3 = scanRectangle5.x;
                            if (scanRectangle5.x + scanRectangle5.wid < var77) {
                                var77 = r.x;
                                var77 = r.x + r.wid;
                            } else {
                                var77 = scanRectangle5.x;
                                var77 = scanRectangle5.x + scanRectangle5.wid;
                            }
                            rects.push(new Rectangle(var76, var320.a.y, var77 - var76, scanRectangle5.hei));
                            var319 = var320.b.y;
                        }
                    }
                    var76 = r.y;
                    if (var319 >= r.y + r.hei) {
                        continue;
                    }
                    result.push(new Rectangle(r.x, var319, r.wid, r.y + r.hei - var319));
                default:
                    throw "invalid dir";
            }
        }
        return result;
    }
}

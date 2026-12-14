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
    public static var START_MATRIX: Array<Null<Bool>>;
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
        var m: Array<Int>;
        var a: Int = -1;
        var b: Int = -1;
        switch (dir) {
            case -1:
                throw "cannot create a dir matrix for the null direction";
            case 0:
            default:
                switch (dir) {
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
                m = [-1, 3, 0, 3, 1, a, 0, 3, 2, 2, b, 2, 1, 1, 0, -1];
                return m.copy();
        }
        a = 1;
        b = 3;
        m = [-1, 3, 0, 3, 1, a, 0, 3, 2, 2, b, 2, 1, 1, 0, -1];
        return m.copy();
    }

    public function getCollisionPolygons(s: Selector): Array<Polygon> {
        var y: Int;
        var wid2: Int;
        var var74: Int;
        var var13: Int;
        var var75: Int;
        var sOutsideVal: Int;
        var wid3: Int;
        var var16: Int;
        var sEarlyFilter: ((Int) -> Bool);
        var var21: Bool = false;
        var var88: Int;
        var var89: Int;
        var var104: Bool;
        var var105: Int;
        var var106: Int;
        var sOutsideVal2: Int;
        var wid4: Int;
        var var26: Int;
        var sEarlyFilter2: ((Int) -> Bool);
        var var122: Int;
        var var124: Int;
        var var139: Bool;
        var var142: Int;
        var sOutsideVal3: Int;
        var wid5: Int;
        var var145: Int;
        var sEarlyFilter3: ((Int) -> Bool);
        var var159: Int;
        var var161: Int;
        var var176: Bool;
        var var179: Int;
        var var181: Int;
        var sOutsideVal4: Int;
        var wid6: Int;
        var var35: Int;
        var sEarlyFilter4: ((Int) -> Bool);
        var var197: Int;
        var var199: Int;
        var wid7: Int;
        var var243: Int;
        var var258: Int;
        var var260: Int;
        var wid8: Int;
        var var282: Int;
        var var298: Int;
        var var300: Int;
        var wid9: Int;
        var var323: Int;
        var var339: Int;
        var var341: Int;
        var wid10: Int;
        var var366: Int;
        var var382: Int;
        var var384: Int;
        var wid11: Int;
        var var49: Int;
        var var448: Int;
        var var450: Int;
        var wid12: Int;
        var var54: Int;
        var var483: Int;
        var var485: Int;
        var wid13: Int;
        var var506: Int;
        var var520: Int;
        var var522: Int;
        var wid14: Int;
        var var63: Int;
        var var558: Int;
        var var560: Int;
        var result: Array<Polygon> = ([] : Array<Polygon>);
        var startCoords: Array<{ var id: Int; var x: Int; var y: Int; }> = ([] : Array<{ var id: Int; var x: Int; var y: Int; }>);
        var var73: Int = this.hei + 1;
        for (y in 0...var73) {
            wid2 = this.wid;
            var74 = this.wid + 1;
            for (x in 0...var74) {
                var13 = x - 1;
                var75 = y - 1;
                sOutsideVal = s.outsideVal;
                if (var13 >= 0 && var13 < this.wid) {
                    if (var75 >= 0 && var75 < this.hei) {
                        wid3 = this.wid;
                        var16 = this.grid[var75 * this.wid + var13];
                    } else {
                        var16 = sOutsideVal;
                    }
                } else {
                    var16 = sOutsideVal;
                }
                if (s.earlyFilter != null) {
                    sEarlyFilter = s.earlyFilter;
                    var21 = s.earlyFilter(var16);
                    if (!var21) {
                        var21 = false;
                    } else {
                        var88 = var16 & s.mask;
                        var89 = Type.enumIndex(s.test);
                        switch (var89) {
                            case 0:
                                var21 = true;
                            case 1:
                                var21 = false;
                            case 2:
                                var21 = var88 == s.ref;
                            case 3:
                                var21 = var88 != s.ref;
                            case 4:
                                var21 = var88 > s.ref;
                            case 5:
                                var21 = var88 >= s.ref;
                            case 6:
                                var21 = var88 < s.ref;
                            case 7:
                                var21 = var88 <= s.ref;
                        }
                    }
                } else {
                    var88 = var16 & s.mask;
                    var89 = Type.enumIndex(s.test);
                    switch (var89) {
                        case 0:
                            var21 = true;
                        case 1:
                            var21 = false;
                        case 2:
                            var21 = var88 == s.ref;
                        case 3:
                            var21 = var88 != s.ref;
                        case 4:
                            var21 = var88 > s.ref;
                        case 5:
                            var21 = var88 >= s.ref;
                        case 6:
                            var21 = var88 < s.ref;
                        case 7:
                            var21 = var88 <= s.ref;
                    }
                }
                var104 = var21;
                var105 = (var21 ? 1 : 0);
                var106 = y - 1;
                sOutsideVal2 = s.outsideVal;
                if (x >= 0 && x < this.wid) {
                    if (var106 >= 0 && var106 < this.hei) {
                        wid4 = this.wid;
                        var26 = this.grid[var106 * this.wid + x];
                    } else {
                        var26 = sOutsideVal2;
                    }
                } else {
                    var26 = sOutsideVal2;
                }
                if (s.earlyFilter != null) {
                    sEarlyFilter2 = s.earlyFilter;
                    var104 = s.earlyFilter(var26);
                    if (!var104) {
                        var104 = false;
                    } else {
                        var122 = var26 & s.mask;
                        var124 = Type.enumIndex(s.test);
                        switch (var124) {
                            case 0:
                                var104 = true;
                            case 1:
                                var104 = false;
                            case 2:
                                var104 = var122 == s.ref;
                            case 3:
                                var104 = var122 != s.ref;
                            case 4:
                                var104 = var122 > s.ref;
                            case 5:
                                var104 = var122 >= s.ref;
                            case 6:
                                var104 = var122 < s.ref;
                            case 7:
                                var104 = var122 <= s.ref;
                        }
                    }
                } else {
                    var122 = var26 & s.mask;
                    var124 = Type.enumIndex(s.test);
                    switch (var124) {
                        case 0:
                            var104 = true;
                        case 1:
                            var104 = false;
                        case 2:
                            var104 = var122 == s.ref;
                        case 3:
                            var104 = var122 != s.ref;
                        case 4:
                            var104 = var122 > s.ref;
                        case 5:
                            var104 = var122 >= s.ref;
                        case 6:
                            var104 = var122 < s.ref;
                        case 7:
                            var104 = var122 <= s.ref;
                    }
                }
                var139 = var104;
                var142 = var105 | (var104 ? 1 : 0) << 1;
                sOutsideVal3 = s.outsideVal;
                if (x >= 0 && x < this.wid) {
                    if (y >= 0 && y < this.hei) {
                        wid5 = this.wid;
                        var145 = this.grid[y * this.wid + x];
                    } else {
                        var145 = sOutsideVal3;
                    }
                } else {
                    var145 = sOutsideVal3;
                }
                if (s.earlyFilter != null) {
                    sEarlyFilter3 = s.earlyFilter;
                    var139 = s.earlyFilter(var145);
                    if (!var139) {
                        var139 = false;
                    } else {
                        var159 = var145 & s.mask;
                        var161 = Type.enumIndex(s.test);
                        switch (var161) {
                            case 0:
                                var139 = true;
                            case 1:
                                var139 = false;
                            case 2:
                                var139 = var159 == s.ref;
                            case 3:
                                var139 = var159 != s.ref;
                            case 4:
                                var139 = var159 > s.ref;
                            case 5:
                                var139 = var159 >= s.ref;
                            case 6:
                                var139 = var159 < s.ref;
                            case 7:
                                var139 = var159 <= s.ref;
                        }
                    }
                } else {
                    var159 = var145 & s.mask;
                    var161 = Type.enumIndex(s.test);
                    switch (var161) {
                        case 0:
                            var139 = true;
                        case 1:
                            var139 = false;
                        case 2:
                            var139 = var159 == s.ref;
                        case 3:
                            var139 = var159 != s.ref;
                        case 4:
                            var139 = var159 > s.ref;
                        case 5:
                            var139 = var159 >= s.ref;
                        case 6:
                            var139 = var159 < s.ref;
                        case 7:
                            var139 = var159 <= s.ref;
                    }
                }
                var176 = var139;
                var179 = var142 | (var139 ? 1 : 0) << 2;
                var181 = x - 1;
                sOutsideVal4 = s.outsideVal;
                if (var181 >= 0 && var181 < this.wid) {
                    if (y >= 0 && y < this.hei) {
                        wid6 = this.wid;
                        var35 = this.grid[y * this.wid + var181];
                    } else {
                        var35 = sOutsideVal4;
                    }
                } else {
                    var35 = sOutsideVal4;
                }
                if (s.earlyFilter != null) {
                    sEarlyFilter4 = s.earlyFilter;
                    var176 = s.earlyFilter(var35);
                    if (!var176) {
                        var176 = false;
                    } else {
                        var197 = var35 & s.mask;
                        var199 = Type.enumIndex(s.test);
                        switch (var199) {
                            case 0:
                                var176 = true;
                            case 1:
                                var176 = false;
                            case 2:
                                var176 = var197 == s.ref;
                            case 3:
                                var176 = var197 != s.ref;
                            case 4:
                                var176 = var197 > s.ref;
                            case 5:
                                var176 = var197 >= s.ref;
                            case 6:
                                var176 = var197 < s.ref;
                            case 7:
                                var176 = var197 <= s.ref;
                        }
                    }
                } else {
                    var197 = var35 & s.mask;
                    var199 = Type.enumIndex(s.test);
                    switch (var199) {
                        case 0:
                            var176 = true;
                        case 1:
                            var176 = false;
                        case 2:
                            var176 = var197 == s.ref;
                        case 3:
                            var176 = var197 != s.ref;
                        case 4:
                            var176 = var197 > s.ref;
                        case 5:
                            var176 = var197 >= s.ref;
                        case 6:
                            var176 = var197 < s.ref;
                        case 7:
                            var176 = var197 <= s.ref;
                    }
                }
                if (Parser.START_MATRIX[var179 | (var176 ? 1 : 0) << 3]) {
                    startCoords.push({ id: x & 65535 | y << 16, x: x, y: y });
                }
            }
        }
        while (startCoords.length > 0) {
            var first: { var id: Int; var x: Int; var y: Int; } = startCoords[0];
            var gc: Array<Int> = ([] : Array<Int>);
            var prevDir: Int = 1;
            var x1: Int = first.x;
            y = first.y;
            var id: Int = first.id;
            var var237: Int = x1 - 1;
            var var239: Int = y - 1;
            var sOutsideVal5: Int = s.outsideVal;
            if (var237 >= 0 && var237 < this.wid) {
                if (var239 >= 0 && var239 < this.hei) {
                    wid7 = this.wid;
                    var243 = this.grid[var239 * this.wid + var237];
                } else {
                    var243 = sOutsideVal5;
                }
            } else {
                var243 = sOutsideVal5;
            }
            if (s.earlyFilter != null) {
                var sEarlyFilter5: ((Int) -> Bool) = s.earlyFilter;
                var21 = s.earlyFilter(var243);
                if (!var21) {
                    var21 = false;
                } else {
                    var258 = var243 & s.mask;
                    var260 = Type.enumIndex(s.test);
                    switch (var260) {
                        case 0:
                            var21 = true;
                        case 1:
                            var21 = false;
                        case 2:
                            var21 = var258 == s.ref;
                        case 3:
                            var21 = var258 != s.ref;
                        case 4:
                            var21 = var258 > s.ref;
                        case 5:
                            var21 = var258 >= s.ref;
                        case 6:
                            var21 = var258 < s.ref;
                        case 7:
                            var21 = var258 <= s.ref;
                    }
                }
            } else {
                var258 = var243 & s.mask;
                var260 = Type.enumIndex(s.test);
                switch (var260) {
                    case 0:
                        var21 = true;
                    case 1:
                        var21 = false;
                    case 2:
                        var21 = var258 == s.ref;
                    case 3:
                        var21 = var258 != s.ref;
                    case 4:
                        var21 = var258 > s.ref;
                    case 5:
                        var21 = var258 >= s.ref;
                    case 6:
                        var21 = var258 < s.ref;
                    case 7:
                        var21 = var258 <= s.ref;
                }
            }
            var var275: Bool = var21;
            var var276: Int = (var21 ? 1 : 0);
            var var278: Int = y - 1;
            var sOutsideVal6: Int = s.outsideVal;
            if (x1 >= 0 && x1 < this.wid) {
                if (var278 >= 0 && var278 < this.hei) {
                    wid8 = this.wid;
                    var282 = this.grid[var278 * this.wid + x1];
                } else {
                    var282 = sOutsideVal6;
                }
            } else {
                var282 = sOutsideVal6;
            }
            if (s.earlyFilter != null) {
                var sEarlyFilter6: ((Int) -> Bool) = s.earlyFilter;
                var275 = s.earlyFilter(var282);
                if (!var275) {
                    var275 = false;
                } else {
                    var298 = var282 & s.mask;
                    var300 = Type.enumIndex(s.test);
                    switch (var300) {
                        case 0:
                            var275 = true;
                        case 1:
                            var275 = false;
                        case 2:
                            var275 = var298 == s.ref;
                        case 3:
                            var275 = var298 != s.ref;
                        case 4:
                            var275 = var298 > s.ref;
                        case 5:
                            var275 = var298 >= s.ref;
                        case 6:
                            var275 = var298 < s.ref;
                        case 7:
                            var275 = var298 <= s.ref;
                    }
                }
            } else {
                var298 = var282 & s.mask;
                var300 = Type.enumIndex(s.test);
                switch (var300) {
                    case 0:
                        var275 = true;
                    case 1:
                        var275 = false;
                    case 2:
                        var275 = var298 == s.ref;
                    case 3:
                        var275 = var298 != s.ref;
                    case 4:
                        var275 = var298 > s.ref;
                    case 5:
                        var275 = var298 >= s.ref;
                    case 6:
                        var275 = var298 < s.ref;
                    case 7:
                        var275 = var298 <= s.ref;
                }
            }
            var var315: Bool = var275;
            var var319: Int = var276 | (var275 ? 1 : 0) << 1;
            var sOutsideVal7: Int = s.outsideVal;
            if (x1 >= 0 && x1 < this.wid) {
                if (y >= 0 && y < this.hei) {
                    wid9 = this.wid;
                    var323 = this.grid[y * this.wid + x1];
                } else {
                    var323 = sOutsideVal7;
                }
            } else {
                var323 = sOutsideVal7;
            }
            if (s.earlyFilter != null) {
                var sEarlyFilter7: ((Int) -> Bool) = s.earlyFilter;
                var315 = s.earlyFilter(var323);
                if (!var315) {
                    var315 = false;
                } else {
                    var339 = var323 & s.mask;
                    var341 = Type.enumIndex(s.test);
                    switch (var341) {
                        case 0:
                            var315 = true;
                        case 1:
                            var315 = false;
                        case 2:
                            var315 = var339 == s.ref;
                        case 3:
                            var315 = var339 != s.ref;
                        case 4:
                            var315 = var339 > s.ref;
                        case 5:
                            var315 = var339 >= s.ref;
                        case 6:
                            var315 = var339 < s.ref;
                        case 7:
                            var315 = var339 <= s.ref;
                    }
                }
            } else {
                var339 = var323 & s.mask;
                var341 = Type.enumIndex(s.test);
                switch (var341) {
                    case 0:
                        var315 = true;
                    case 1:
                        var315 = false;
                    case 2:
                        var315 = var339 == s.ref;
                    case 3:
                        var315 = var339 != s.ref;
                    case 4:
                        var315 = var339 > s.ref;
                    case 5:
                        var315 = var339 >= s.ref;
                    case 6:
                        var315 = var339 < s.ref;
                    case 7:
                        var315 = var339 <= s.ref;
                }
            }
            var var356: Bool = var315;
            var var360: Int = var319 | (var315 ? 1 : 0) << 2;
            var var362: Int = x1 - 1;
            var sOutsideVal8: Int = s.outsideVal;
            if (var362 >= 0 && var362 < this.wid) {
                if (y >= 0 && y < this.hei) {
                    wid10 = this.wid;
                    var366 = this.grid[y * this.wid + var362];
                } else {
                    var366 = sOutsideVal8;
                }
            } else {
                var366 = sOutsideVal8;
            }
            if (s.earlyFilter != null) {
                var sEarlyFilter8: ((Int) -> Bool) = s.earlyFilter;
                var356 = s.earlyFilter(var366);
                if (!var356) {
                    var356 = false;
                } else {
                    var382 = var366 & s.mask;
                    var384 = Type.enumIndex(s.test);
                    switch (var384) {
                        case 0:
                            var356 = true;
                        case 1:
                            var356 = false;
                        case 2:
                            var356 = var382 == s.ref;
                        case 3:
                            var356 = var382 != s.ref;
                        case 4:
                            var356 = var382 > s.ref;
                        case 5:
                            var356 = var382 >= s.ref;
                        case 6:
                            var356 = var382 < s.ref;
                        case 7:
                            var356 = var382 <= s.ref;
                    }
                }
            } else {
                var382 = var366 & s.mask;
                var384 = Type.enumIndex(s.test);
                switch (var384) {
                    case 0:
                        var356 = true;
                    case 1:
                        var356 = false;
                    case 2:
                        var356 = var382 == s.ref;
                    case 3:
                        var356 = var382 != s.ref;
                    case 4:
                        var356 = var382 > s.ref;
                    case 5:
                        var356 = var382 >= s.ref;
                    case 6:
                        var356 = var382 < s.ref;
                    case 7:
                        var356 = var382 <= s.ref;
                }
            }
            var sample: Int = var360 | (var356 ? 1 : 0) << 3;
            var points: Array<Vertex> = ([] : Array<Vertex>);
            var dir: Int = Parser.STEP_MATRIX[prevDir][sample];
            while (true) {
                var var418: Bool = Parser.START_MATRIX[sample];
                if (var418 && prevDir == 1) {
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
                var var430: Int = x1 - 1;
                var var432: Int = y - 1;
                var sOutsideVal9: Int = s.outsideVal;
                if (var430 >= 0 && var430 < this.wid) {
                    if (var432 >= 0 && var432 < this.hei) {
                        wid11 = this.wid;
                        var49 = this.grid[var432 * this.wid + var430];
                    } else {
                        var49 = sOutsideVal9;
                    }
                } else {
                    var49 = sOutsideVal9;
                }
                if (s.earlyFilter != null) {
                    var sEarlyFilter9: ((Int) -> Bool) = s.earlyFilter;
                    var418 = s.earlyFilter(var49);
                    if (!var418) {
                        var418 = false;
                    } else {
                        var448 = var49 & s.mask;
                        var450 = Type.enumIndex(s.test);
                        switch (var450) {
                            case 0:
                                var418 = true;
                            case 1:
                                var418 = false;
                            case 2:
                                var418 = var448 == s.ref;
                            case 3:
                                var418 = var448 != s.ref;
                            case 4:
                                var418 = var448 > s.ref;
                            case 5:
                                var418 = var448 >= s.ref;
                            case 6:
                                var418 = var448 < s.ref;
                            case 7:
                                var418 = var448 <= s.ref;
                        }
                    }
                } else {
                    var448 = var49 & s.mask;
                    var450 = Type.enumIndex(s.test);
                    switch (var450) {
                        case 0:
                            var418 = true;
                        case 1:
                            var418 = false;
                        case 2:
                            var418 = var448 == s.ref;
                        case 3:
                            var418 = var448 != s.ref;
                        case 4:
                            var418 = var448 > s.ref;
                        case 5:
                            var418 = var448 >= s.ref;
                        case 6:
                            var418 = var448 < s.ref;
                        case 7:
                            var418 = var448 <= s.ref;
                    }
                }
                var var465: Bool = var418;
                var var466: Int = (var418 ? 1 : 0);
                var var467: Int = y - 1;
                var sOutsideVal10: Int = s.outsideVal;
                if (x1 >= 0 && x1 < this.wid) {
                    if (var467 >= 0 && var467 < this.hei) {
                        wid12 = this.wid;
                        var54 = this.grid[var467 * this.wid + x1];
                    } else {
                        var54 = sOutsideVal10;
                    }
                } else {
                    var54 = sOutsideVal10;
                }
                if (s.earlyFilter != null) {
                    var sEarlyFilter10: ((Int) -> Bool) = s.earlyFilter;
                    var465 = s.earlyFilter(var54);
                    if (!var465) {
                        var465 = false;
                    } else {
                        var483 = var54 & s.mask;
                        var485 = Type.enumIndex(s.test);
                        switch (var485) {
                            case 0:
                                var465 = true;
                            case 1:
                                var465 = false;
                            case 2:
                                var465 = var483 == s.ref;
                            case 3:
                                var465 = var483 != s.ref;
                            case 4:
                                var465 = var483 > s.ref;
                            case 5:
                                var465 = var483 >= s.ref;
                            case 6:
                                var465 = var483 < s.ref;
                            case 7:
                                var465 = var483 <= s.ref;
                        }
                    }
                } else {
                    var483 = var54 & s.mask;
                    var485 = Type.enumIndex(s.test);
                    switch (var485) {
                        case 0:
                            var465 = true;
                        case 1:
                            var465 = false;
                        case 2:
                            var465 = var483 == s.ref;
                        case 3:
                            var465 = var483 != s.ref;
                        case 4:
                            var465 = var483 > s.ref;
                        case 5:
                            var465 = var483 >= s.ref;
                        case 6:
                            var465 = var483 < s.ref;
                        case 7:
                            var465 = var483 <= s.ref;
                    }
                }
                var var500: Bool = var465;
                var var503: Int = var466 | (var465 ? 1 : 0) << 1;
                var sOutsideVal11: Int = s.outsideVal;
                if (x1 >= 0 && x1 < this.wid) {
                    if (y >= 0 && y < this.hei) {
                        wid13 = this.wid;
                        var506 = this.grid[y * this.wid + x1];
                    } else {
                        var506 = sOutsideVal11;
                    }
                } else {
                    var506 = sOutsideVal11;
                }
                if (s.earlyFilter != null) {
                    var sEarlyFilter11: ((Int) -> Bool) = s.earlyFilter;
                    var500 = s.earlyFilter(var506);
                    if (!var500) {
                        var500 = false;
                    } else {
                        var520 = var506 & s.mask;
                        var522 = Type.enumIndex(s.test);
                        switch (var522) {
                            case 0:
                                var500 = true;
                            case 1:
                                var500 = false;
                            case 2:
                                var500 = var520 == s.ref;
                            case 3:
                                var500 = var520 != s.ref;
                            case 4:
                                var500 = var520 > s.ref;
                            case 5:
                                var500 = var520 >= s.ref;
                            case 6:
                                var500 = var520 < s.ref;
                            case 7:
                                var500 = var520 <= s.ref;
                        }
                    }
                } else {
                    var520 = var506 & s.mask;
                    var522 = Type.enumIndex(s.test);
                    switch (var522) {
                        case 0:
                            var500 = true;
                        case 1:
                            var500 = false;
                        case 2:
                            var500 = var520 == s.ref;
                        case 3:
                            var500 = var520 != s.ref;
                        case 4:
                            var500 = var520 > s.ref;
                        case 5:
                            var500 = var520 >= s.ref;
                        case 6:
                            var500 = var520 < s.ref;
                        case 7:
                            var500 = var520 <= s.ref;
                    }
                }
                var var537: Bool = var500;
                var var540: Int = var503 | (var500 ? 1 : 0) << 2;
                var var542: Int = x1 - 1;
                var sOutsideVal12: Int = s.outsideVal;
                if (var542 >= 0 && var542 < this.wid) {
                    if (y >= 0 && y < this.hei) {
                        wid14 = this.wid;
                        var63 = this.grid[y * this.wid + var542];
                    } else {
                        var63 = sOutsideVal12;
                    }
                } else {
                    var63 = sOutsideVal12;
                }
                if (s.earlyFilter != null) {
                    var sEarlyFilter12: ((Int) -> Bool) = s.earlyFilter;
                    var537 = s.earlyFilter(var63);
                    if (!var537) {
                        var537 = false;
                    } else {
                        var558 = var63 & s.mask;
                        var560 = Type.enumIndex(s.test);
                        switch (var560) {
                            case 0:
                                var537 = true;
                            case 1:
                                var537 = false;
                            case 2:
                                var537 = var558 == s.ref;
                            case 3:
                                var537 = var558 != s.ref;
                            case 4:
                                var537 = var558 > s.ref;
                            case 5:
                                var537 = var558 >= s.ref;
                            case 6:
                                var537 = var558 < s.ref;
                            case 7:
                                var537 = var558 <= s.ref;
                        }
                    }
                } else {
                    var558 = var63 & s.mask;
                    var560 = Type.enumIndex(s.test);
                    switch (var560) {
                        case 0:
                            var537 = true;
                        case 1:
                            var537 = false;
                        case 2:
                            var537 = var558 == s.ref;
                        case 3:
                            var537 = var558 != s.ref;
                        case 4:
                            var537 = var558 > s.ref;
                        case 5:
                            var537 = var558 >= s.ref;
                        case 6:
                            var537 = var558 < s.ref;
                        case 7:
                            var537 = var558 <= s.ref;
                    }
                }
                sample = var540 | (var537 ? 1 : 0) << 3;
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
        var bestShape: Int;
        var bestScore: Float;
        var shapesLength: Int;
        var score: Int;
        var shapes: Array<Polygon> = new Array();
        var holes: Array<Polygon> = new Array();
        for (p in this.getCollisionPolygons(s)) {
            if (p.isClockwise()) {
                shapes.push(p);
            } else {
                holes.push(p);
            }
        }
        var var33: Array<Array<Dynamic>> = [];
        var i: Int = 0;
        var shapesLength2: Int = shapes.length;
        while (i < shapesLength2) {
            i++;
            var33.push(new Array());
        }
        var shapeHoles: Array<Array<Dynamic>> = var33;
        var holesLength: Int = holes.length;
        for (i in 0...holesLength) {
            bestShape = -1;
            bestScore = Math.POSITIVE_INFINITY;
            shapesLength = shapes.length;
            for (j in 0...shapesLength) {
                score = holes[i].inclusionScore(shapes[j]);
                if (score < 0 || bestShape >= 0 && !(score < bestScore)) {
                    continue;
                }
                bestScore = score;
                bestShape = j;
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
        var var114: Selector;
        var start: Int;
        var hei2: Int;
        var var122: Int;
        var sAOutsideVal2: Int;
        var var126: Int;
        var var22: Bool = false;
        var var142: Int;
        var var144: Int;
        var var23: Bool;
        var sBOutsideVal2: Int;
        var var162: Int;
        var valid: Bool;
        var var232: Bool;
        var var178: Int;
        var var180: Int;
        var var231: Bool;
        var var234: Bool;
        var var233: Bool;
        var var235: Bool;
        var segment3: Segment;
        var segment4: Segment;
        var var9: Selector;
        var wid2: Int;
        var var15: Int;
        var sAOutsideVal: Int;
        var var17: Int;
        var var49: Int;
        var var50: Int;
        var sBOutsideVal: Int;
        var var67: Int;
        var var237: Bool;
        var var81: Int;
        var var83: Int;
        var var236: Bool;
        var var239: Bool;
        var var238: Bool;
        var var2310: Bool;
        var segment: Segment;
        var segment2: Segment;
        if (nrm == -1) {
            throw "invalid direction";
        }
        var result: Array<Segment> = new Array();
        if (nrm != 0 && nrm != 2) {
            if (nrm == 3) {
                var114 = sA;
                sA = sB;
                sB = var114;
            }
            var var118: Int = this.wid + 1;
            for (x in 0...var118) {
                start = -1;
                hei2 = this.hei;
                for (y in 0...hei2) {
                    var122 = x - 1;
                    sAOutsideVal2 = sA.outsideVal;
                    if (var122 >= 0 && var122 < this.wid) {
                        if (y >= 0 && y < this.hei) {
                            var126 = this.grid[y * this.wid + var122];
                        } else {
                            var126 = sAOutsideVal2;
                        }
                    } else {
                        var126 = sAOutsideVal2;
                    }
                    if (sA.earlyFilter != null) {
                        var22 = sA.earlyFilter(var126);
                        if (!var22) {
                            var22 = false;
                        } else {
                            var142 = var126 & sA.mask;
                            var144 = Type.enumIndex(sA.test);
                            switch (var144) {
                                case 0:
                                    var22 = true;
                                case 1:
                                    var22 = false;
                                case 2:
                                    var22 = var142 == sA.ref;
                                case 3:
                                    var22 = var142 != sA.ref;
                                case 4:
                                    var22 = var142 > sA.ref;
                                case 5:
                                    var22 = var142 >= sA.ref;
                                case 6:
                                    var22 = var142 < sA.ref;
                                case 7:
                                    var22 = var142 <= sA.ref;
                            }
                        }
                    } else {
                        var142 = var126 & sA.mask;
                        var144 = Type.enumIndex(sA.test);
                        switch (var144) {
                            case 0:
                                var22 = true;
                            case 1:
                                var22 = false;
                            case 2:
                                var22 = var142 == sA.ref;
                            case 3:
                                var22 = var142 != sA.ref;
                            case 4:
                                var22 = var142 > sA.ref;
                            case 5:
                                var22 = var142 >= sA.ref;
                            case 6:
                                var22 = var142 < sA.ref;
                            case 7:
                                var22 = var142 <= sA.ref;
                        }
                    }
                    var23 = var22;
                    if (var22) {
                        sBOutsideVal2 = sB.outsideVal;
                        if (x >= 0 && x < this.wid) {
                            if (y >= 0 && y < this.hei) {
                                var162 = this.grid[y * this.wid + x];
                            } else {
                                var162 = sBOutsideVal2;
                            }
                        } else {
                            var162 = sBOutsideVal2;
                        }
                        if (sB.earlyFilter != null) {
                            var23 = sB.earlyFilter(var162);
                            if (!var23) {
                                valid = false;
                                var232 = valid;
                            } else {
                                var178 = var162 & sB.mask;
                                var180 = Type.enumIndex(sB.test);
                                switch (var180) {
                                    case 0:
                                        valid = true;
                                        var231 = valid;
                                    case 1:
                                        valid = false;
                                        var231 = valid;
                                    case 2:
                                        valid = var178 == sB.ref;
                                        var231 = valid;
                                    case 3:
                                        valid = var178 != sB.ref;
                                        var231 = valid;
                                    case 4:
                                        valid = var178 > sB.ref;
                                        var231 = valid;
                                    case 5:
                                        valid = var178 >= sB.ref;
                                        var231 = valid;
                                    case 6:
                                        valid = var178 < sB.ref;
                                        var231 = valid;
                                    case 7:
                                        valid = var178 <= sB.ref;
                                        var231 = valid;
                                    default:
                                        var231 = var23;
                                }
                                var232 = var231;
                            }
                            var234 = var232;
                        } else {
                            var178 = var162 & sB.mask;
                            var180 = Type.enumIndex(sB.test);
                            switch (var180) {
                                case 0:
                                    valid = true;
                                    var233 = valid;
                                case 1:
                                    valid = false;
                                    var233 = valid;
                                case 2:
                                    valid = var178 == sB.ref;
                                    var233 = valid;
                                case 3:
                                    valid = var178 != sB.ref;
                                    var233 = valid;
                                case 4:
                                    valid = var178 > sB.ref;
                                    var233 = valid;
                                case 5:
                                    valid = var178 >= sB.ref;
                                    var233 = valid;
                                case 6:
                                    valid = var178 < sB.ref;
                                    var233 = valid;
                                case 7:
                                    valid = var178 <= sB.ref;
                                    var233 = valid;
                                default:
                                    var233 = var22;
                            }
                            var234 = var233;
                        }
                        var235 = var234;
                    } else {
                        valid = false;
                        var235 = valid;
                    }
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
                    segment4 = new Segment(new Vertex(x, start, 0), new Vertex(x, this.hei, 0));
                    segment4.normal = nrm;
                    result.push(segment4);
                }
            }
        } else {
            if (nrm == 0) {
                var9 = sA;
                sA = sB;
                sB = var9;
            }
            var var36: Int = this.hei + 1;
            for (y in 0...var36) {
                start = -1;
                wid2 = this.wid;
                for (x in 0...wid2) {
                    var15 = y - 1;
                    sAOutsideVal = sA.outsideVal;
                    if (x >= 0 && x < this.wid) {
                        if (var15 >= 0 && var15 < this.hei) {
                            var17 = this.grid[var15 * this.wid + x];
                        } else {
                            var17 = sAOutsideVal;
                        }
                    } else {
                        var17 = sAOutsideVal;
                    }
                    if (sA.earlyFilter != null) {
                        var22 = sA.earlyFilter(var17);
                        if (!var22) {
                            var22 = false;
                        } else {
                            var49 = var17 & sA.mask;
                            var50 = Type.enumIndex(sA.test);
                            switch (var50) {
                                case 0:
                                    var22 = true;
                                case 1:
                                    var22 = false;
                                case 2:
                                    var22 = var49 == sA.ref;
                                case 3:
                                    var22 = var49 != sA.ref;
                                case 4:
                                    var22 = var49 > sA.ref;
                                case 5:
                                    var22 = var49 >= sA.ref;
                                case 6:
                                    var22 = var49 < sA.ref;
                                case 7:
                                    var22 = var49 <= sA.ref;
                            }
                        }
                    } else {
                        var49 = var17 & sA.mask;
                        var50 = Type.enumIndex(sA.test);
                        switch (var50) {
                            case 0:
                                var22 = true;
                            case 1:
                                var22 = false;
                            case 2:
                                var22 = var49 == sA.ref;
                            case 3:
                                var22 = var49 != sA.ref;
                            case 4:
                                var22 = var49 > sA.ref;
                            case 5:
                                var22 = var49 >= sA.ref;
                            case 6:
                                var22 = var49 < sA.ref;
                            case 7:
                                var22 = var49 <= sA.ref;
                        }
                    }
                    var23 = var22;
                    if (var22) {
                        sBOutsideVal = sB.outsideVal;
                        if (x >= 0 && x < this.wid) {
                            if (y >= 0 && y < this.hei) {
                                var67 = this.grid[y * this.wid + x];
                            } else {
                                var67 = sBOutsideVal;
                            }
                        } else {
                            var67 = sBOutsideVal;
                        }
                        if (sB.earlyFilter != null) {
                            var23 = sB.earlyFilter(var67);
                            if (!var23) {
                                valid = false;
                                var237 = valid;
                            } else {
                                var81 = var67 & sB.mask;
                                var83 = Type.enumIndex(sB.test);
                                switch (var83) {
                                    case 0:
                                        valid = true;
                                        var236 = valid;
                                    case 1:
                                        valid = false;
                                        var236 = valid;
                                    case 2:
                                        valid = var81 == sB.ref;
                                        var236 = valid;
                                    case 3:
                                        valid = var81 != sB.ref;
                                        var236 = valid;
                                    case 4:
                                        valid = var81 > sB.ref;
                                        var236 = valid;
                                    case 5:
                                        valid = var81 >= sB.ref;
                                        var236 = valid;
                                    case 6:
                                        valid = var81 < sB.ref;
                                        var236 = valid;
                                    case 7:
                                        valid = var81 <= sB.ref;
                                        var236 = valid;
                                    default:
                                        var236 = var23;
                                }
                                var237 = var236;
                            }
                            var239 = var237;
                        } else {
                            var81 = var67 & sB.mask;
                            var83 = Type.enumIndex(sB.test);
                            switch (var83) {
                                case 0:
                                    valid = true;
                                    var238 = valid;
                                case 1:
                                    valid = false;
                                    var238 = valid;
                                case 2:
                                    valid = var81 == sB.ref;
                                    var238 = valid;
                                case 3:
                                    valid = var81 != sB.ref;
                                    var238 = valid;
                                case 4:
                                    valid = var81 > sB.ref;
                                    var238 = valid;
                                case 5:
                                    valid = var81 >= sB.ref;
                                    var238 = valid;
                                case 6:
                                    valid = var81 < sB.ref;
                                    var238 = valid;
                                case 7:
                                    valid = var81 <= sB.ref;
                                    var238 = valid;
                                default:
                                    var238 = var22;
                            }
                            var239 = var238;
                        }
                        var2310 = var239;
                    } else {
                        valid = false;
                        var2310 = valid;
                    }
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
                    segment2 = new Segment(new Vertex(start, y, 0), new Vertex(this.wid, y, 0));
                    segment2.normal = nrm;
                    result.push(segment2);
                }
            }
        }
        return result;
    }

    public function getCorners(innerSel: Selector, outerSel: Selector, expanded: Bool = false): Array<Corner> {
        var var66: Int;
        var var13: Int;
        var var67: Int;
        var outerSelOutsideVal: Int;
        var var16: Int;
        var var21: Bool = false;
        var var80: Int;
        var var81: Int;
        var var97: Bool;
        var var99: Int;
        var var100: Int;
        var outerSelOutsideVal2: Int;
        var var26: Int;
        var var116: Int;
        var var118: Int;
        var var133: Bool;
        var var136: Int;
        var outerSelOutsideVal3: Int;
        var var139: Int;
        var var153: Int;
        var var155: Int;
        var var170: Bool;
        var var173: Int;
        var var175: Int;
        var outerSelOutsideVal4: Int;
        var var35: Int;
        var var191: Int;
        var var193: Int;
        var var208: Bool;
        var var211: Int;
        var var213: Int;
        var var214: Int;
        var innerSelOutsideVal: Int;
        var var41: Int;
        var var230: Int;
        var var232: Int;
        var var247: Bool;
        var var250: Int;
        var var252: Int;
        var innerSelOutsideVal2: Int;
        var var46: Int;
        var var268: Int;
        var var270: Int;
        var var285: Bool;
        var var288: Int;
        var innerSelOutsideVal3: Int;
        var var291: Int;
        var var305: Int;
        var var307: Int;
        var var322: Bool;
        var var325: Int;
        var var327: Int;
        var innerSelOutsideVal4: Int;
        var var55: Int;
        var var343: Int;
        var var345: Int;
        var sample: Int;
        var e: Corner;
        var var370: Int;
        var result: Array<Corner> = new Array();
        var var65: Int = this.hei + 1;
        for (y in 0...var65) {
            var66 = this.wid + 1;
            for (x in 0...var66) {
                var13 = x - 1;
                var67 = y - 1;
                outerSelOutsideVal = outerSel.outsideVal;
                if (var13 >= 0 && var13 < this.wid) {
                    if (var67 >= 0 && var67 < this.hei) {
                        var16 = this.grid[var67 * this.wid + var13];
                    } else {
                        var16 = outerSelOutsideVal;
                    }
                } else {
                    var16 = outerSelOutsideVal;
                }
                if (outerSel.earlyFilter != null) {
                    var21 = outerSel.earlyFilter(var16);
                    if (!var21) {
                        var21 = false;
                    } else {
                        var80 = var16 & outerSel.mask;
                        var81 = Type.enumIndex(outerSel.test);
                        switch (var81) {
                            case 0:
                                var21 = true;
                            case 1:
                                var21 = false;
                            case 2:
                                var21 = var80 == outerSel.ref;
                            case 3:
                                var21 = var80 != outerSel.ref;
                            case 4:
                                var21 = var80 > outerSel.ref;
                            case 5:
                                var21 = var80 >= outerSel.ref;
                            case 6:
                                var21 = var80 < outerSel.ref;
                            case 7:
                                var21 = var80 <= outerSel.ref;
                        }
                    }
                } else {
                    var80 = var16 & outerSel.mask;
                    var81 = Type.enumIndex(outerSel.test);
                    switch (var81) {
                        case 0:
                            var21 = true;
                        case 1:
                            var21 = false;
                        case 2:
                            var21 = var80 == outerSel.ref;
                        case 3:
                            var21 = var80 != outerSel.ref;
                        case 4:
                            var21 = var80 > outerSel.ref;
                        case 5:
                            var21 = var80 >= outerSel.ref;
                        case 6:
                            var21 = var80 < outerSel.ref;
                        case 7:
                            var21 = var80 <= outerSel.ref;
                    }
                }
                var97 = var21;
                var99 = 0 | (var21 ? 1 : 0);
                var100 = y - 1;
                outerSelOutsideVal2 = outerSel.outsideVal;
                if (x >= 0 && x < this.wid) {
                    if (var100 >= 0 && var100 < this.hei) {
                        var26 = this.grid[var100 * this.wid + x];
                    } else {
                        var26 = outerSelOutsideVal2;
                    }
                } else {
                    var26 = outerSelOutsideVal2;
                }
                if (outerSel.earlyFilter != null) {
                    var97 = outerSel.earlyFilter(var26);
                    if (!var97) {
                        var97 = false;
                    } else {
                        var116 = var26 & outerSel.mask;
                        var118 = Type.enumIndex(outerSel.test);
                        switch (var118) {
                            case 0:
                                var97 = true;
                            case 1:
                                var97 = false;
                            case 2:
                                var97 = var116 == outerSel.ref;
                            case 3:
                                var97 = var116 != outerSel.ref;
                            case 4:
                                var97 = var116 > outerSel.ref;
                            case 5:
                                var97 = var116 >= outerSel.ref;
                            case 6:
                                var97 = var116 < outerSel.ref;
                            case 7:
                                var97 = var116 <= outerSel.ref;
                        }
                    }
                } else {
                    var116 = var26 & outerSel.mask;
                    var118 = Type.enumIndex(outerSel.test);
                    switch (var118) {
                        case 0:
                            var97 = true;
                        case 1:
                            var97 = false;
                        case 2:
                            var97 = var116 == outerSel.ref;
                        case 3:
                            var97 = var116 != outerSel.ref;
                        case 4:
                            var97 = var116 > outerSel.ref;
                        case 5:
                            var97 = var116 >= outerSel.ref;
                        case 6:
                            var97 = var116 < outerSel.ref;
                        case 7:
                            var97 = var116 <= outerSel.ref;
                    }
                }
                var133 = var97;
                var136 = var99 | (var97 ? 1 : 0) << 1;
                outerSelOutsideVal3 = outerSel.outsideVal;
                if (x >= 0 && x < this.wid) {
                    if (y >= 0 && y < this.hei) {
                        var139 = this.grid[y * this.wid + x];
                    } else {
                        var139 = outerSelOutsideVal3;
                    }
                } else {
                    var139 = outerSelOutsideVal3;
                }
                if (outerSel.earlyFilter != null) {
                    var133 = outerSel.earlyFilter(var139);
                    if (!var133) {
                        var133 = false;
                    } else {
                        var153 = var139 & outerSel.mask;
                        var155 = Type.enumIndex(outerSel.test);
                        switch (var155) {
                            case 0:
                                var133 = true;
                            case 1:
                                var133 = false;
                            case 2:
                                var133 = var153 == outerSel.ref;
                            case 3:
                                var133 = var153 != outerSel.ref;
                            case 4:
                                var133 = var153 > outerSel.ref;
                            case 5:
                                var133 = var153 >= outerSel.ref;
                            case 6:
                                var133 = var153 < outerSel.ref;
                            case 7:
                                var133 = var153 <= outerSel.ref;
                        }
                    }
                } else {
                    var153 = var139 & outerSel.mask;
                    var155 = Type.enumIndex(outerSel.test);
                    switch (var155) {
                        case 0:
                            var133 = true;
                        case 1:
                            var133 = false;
                        case 2:
                            var133 = var153 == outerSel.ref;
                        case 3:
                            var133 = var153 != outerSel.ref;
                        case 4:
                            var133 = var153 > outerSel.ref;
                        case 5:
                            var133 = var153 >= outerSel.ref;
                        case 6:
                            var133 = var153 < outerSel.ref;
                        case 7:
                            var133 = var153 <= outerSel.ref;
                    }
                }
                var170 = var133;
                var173 = var136 | (var133 ? 1 : 0) << 2;
                var175 = x - 1;
                outerSelOutsideVal4 = outerSel.outsideVal;
                if (var175 >= 0 && var175 < this.wid) {
                    if (y >= 0 && y < this.hei) {
                        var35 = this.grid[y * this.wid + var175];
                    } else {
                        var35 = outerSelOutsideVal4;
                    }
                } else {
                    var35 = outerSelOutsideVal4;
                }
                if (outerSel.earlyFilter != null) {
                    var170 = outerSel.earlyFilter(var35);
                    if (!var170) {
                        var170 = false;
                    } else {
                        var191 = var35 & outerSel.mask;
                        var193 = Type.enumIndex(outerSel.test);
                        switch (var193) {
                            case 0:
                                var170 = true;
                            case 1:
                                var170 = false;
                            case 2:
                                var170 = var191 == outerSel.ref;
                            case 3:
                                var170 = var191 != outerSel.ref;
                            case 4:
                                var170 = var191 > outerSel.ref;
                            case 5:
                                var170 = var191 >= outerSel.ref;
                            case 6:
                                var170 = var191 < outerSel.ref;
                            case 7:
                                var170 = var191 <= outerSel.ref;
                        }
                    }
                } else {
                    var191 = var35 & outerSel.mask;
                    var193 = Type.enumIndex(outerSel.test);
                    switch (var193) {
                        case 0:
                            var170 = true;
                        case 1:
                            var170 = false;
                        case 2:
                            var170 = var191 == outerSel.ref;
                        case 3:
                            var170 = var191 != outerSel.ref;
                        case 4:
                            var170 = var191 > outerSel.ref;
                        case 5:
                            var170 = var191 >= outerSel.ref;
                        case 6:
                            var170 = var191 < outerSel.ref;
                        case 7:
                            var170 = var191 <= outerSel.ref;
                    }
                }
                var208 = var170;
                var211 = var173 | (var170 ? 1 : 0) << 3;
                var213 = x - 1;
                var214 = y - 1;
                innerSelOutsideVal = innerSel.outsideVal;
                if (var213 >= 0 && var213 < this.wid) {
                    if (var214 >= 0 && var214 < this.hei) {
                        var41 = this.grid[var214 * this.wid + var213];
                    } else {
                        var41 = innerSelOutsideVal;
                    }
                } else {
                    var41 = innerSelOutsideVal;
                }
                if (innerSel.earlyFilter != null) {
                    var208 = innerSel.earlyFilter(var41);
                    if (!var208) {
                        var208 = false;
                    } else {
                        var230 = var41 & innerSel.mask;
                        var232 = Type.enumIndex(innerSel.test);
                        switch (var232) {
                            case 0:
                                var208 = true;
                            case 1:
                                var208 = false;
                            case 2:
                                var208 = var230 == innerSel.ref;
                            case 3:
                                var208 = var230 != innerSel.ref;
                            case 4:
                                var208 = var230 > innerSel.ref;
                            case 5:
                                var208 = var230 >= innerSel.ref;
                            case 6:
                                var208 = var230 < innerSel.ref;
                            case 7:
                                var208 = var230 <= innerSel.ref;
                        }
                    }
                } else {
                    var230 = var41 & innerSel.mask;
                    var232 = Type.enumIndex(innerSel.test);
                    switch (var232) {
                        case 0:
                            var208 = true;
                        case 1:
                            var208 = false;
                        case 2:
                            var208 = var230 == innerSel.ref;
                        case 3:
                            var208 = var230 != innerSel.ref;
                        case 4:
                            var208 = var230 > innerSel.ref;
                        case 5:
                            var208 = var230 >= innerSel.ref;
                        case 6:
                            var208 = var230 < innerSel.ref;
                        case 7:
                            var208 = var230 <= innerSel.ref;
                    }
                }
                var247 = var208;
                var250 = var211 | (var208 ? 1 : 0) << 4;
                var252 = y - 1;
                innerSelOutsideVal2 = innerSel.outsideVal;
                if (x >= 0 && x < this.wid) {
                    if (var252 >= 0 && var252 < this.hei) {
                        var46 = this.grid[var252 * this.wid + x];
                    } else {
                        var46 = innerSelOutsideVal2;
                    }
                } else {
                    var46 = innerSelOutsideVal2;
                }
                if (innerSel.earlyFilter != null) {
                    var247 = innerSel.earlyFilter(var46);
                    if (!var247) {
                        var247 = false;
                    } else {
                        var268 = var46 & innerSel.mask;
                        var270 = Type.enumIndex(innerSel.test);
                        switch (var270) {
                            case 0:
                                var247 = true;
                            case 1:
                                var247 = false;
                            case 2:
                                var247 = var268 == innerSel.ref;
                            case 3:
                                var247 = var268 != innerSel.ref;
                            case 4:
                                var247 = var268 > innerSel.ref;
                            case 5:
                                var247 = var268 >= innerSel.ref;
                            case 6:
                                var247 = var268 < innerSel.ref;
                            case 7:
                                var247 = var268 <= innerSel.ref;
                        }
                    }
                } else {
                    var268 = var46 & innerSel.mask;
                    var270 = Type.enumIndex(innerSel.test);
                    switch (var270) {
                        case 0:
                            var247 = true;
                        case 1:
                            var247 = false;
                        case 2:
                            var247 = var268 == innerSel.ref;
                        case 3:
                            var247 = var268 != innerSel.ref;
                        case 4:
                            var247 = var268 > innerSel.ref;
                        case 5:
                            var247 = var268 >= innerSel.ref;
                        case 6:
                            var247 = var268 < innerSel.ref;
                        case 7:
                            var247 = var268 <= innerSel.ref;
                    }
                }
                var285 = var247;
                var288 = var250 | (var247 ? 1 : 0) << 5;
                innerSelOutsideVal3 = innerSel.outsideVal;
                if (x >= 0 && x < this.wid) {
                    if (y >= 0 && y < this.hei) {
                        var291 = this.grid[y * this.wid + x];
                    } else {
                        var291 = innerSelOutsideVal3;
                    }
                } else {
                    var291 = innerSelOutsideVal3;
                }
                if (innerSel.earlyFilter != null) {
                    var285 = innerSel.earlyFilter(var291);
                    if (!var285) {
                        var285 = false;
                    } else {
                        var305 = var291 & innerSel.mask;
                        var307 = Type.enumIndex(innerSel.test);
                        switch (var307) {
                            case 0:
                                var285 = true;
                            case 1:
                                var285 = false;
                            case 2:
                                var285 = var305 == innerSel.ref;
                            case 3:
                                var285 = var305 != innerSel.ref;
                            case 4:
                                var285 = var305 > innerSel.ref;
                            case 5:
                                var285 = var305 >= innerSel.ref;
                            case 6:
                                var285 = var305 < innerSel.ref;
                            case 7:
                                var285 = var305 <= innerSel.ref;
                        }
                    }
                } else {
                    var305 = var291 & innerSel.mask;
                    var307 = Type.enumIndex(innerSel.test);
                    switch (var307) {
                        case 0:
                            var285 = true;
                        case 1:
                            var285 = false;
                        case 2:
                            var285 = var305 == innerSel.ref;
                        case 3:
                            var285 = var305 != innerSel.ref;
                        case 4:
                            var285 = var305 > innerSel.ref;
                        case 5:
                            var285 = var305 >= innerSel.ref;
                        case 6:
                            var285 = var305 < innerSel.ref;
                        case 7:
                            var285 = var305 <= innerSel.ref;
                    }
                }
                var322 = var285;
                var325 = var288 | (var285 ? 1 : 0) << 6;
                var327 = x - 1;
                innerSelOutsideVal4 = innerSel.outsideVal;
                if (var327 >= 0 && var327 < this.wid) {
                    if (y >= 0 && y < this.hei) {
                        var55 = this.grid[y * this.wid + var327];
                    } else {
                        var55 = innerSelOutsideVal4;
                    }
                } else {
                    var55 = innerSelOutsideVal4;
                }
                if (innerSel.earlyFilter != null) {
                    var322 = innerSel.earlyFilter(var55);
                    if (!var322) {
                        var322 = false;
                    } else {
                        var343 = var55 & innerSel.mask;
                        var345 = Type.enumIndex(innerSel.test);
                        switch (var345) {
                            case 0:
                                var322 = true;
                            case 1:
                                var322 = false;
                            case 2:
                                var322 = var343 == innerSel.ref;
                            case 3:
                                var322 = var343 != innerSel.ref;
                            case 4:
                                var322 = var343 > innerSel.ref;
                            case 5:
                                var322 = var343 >= innerSel.ref;
                            case 6:
                                var322 = var343 < innerSel.ref;
                            case 7:
                                var322 = var343 <= innerSel.ref;
                        }
                    }
                } else {
                    var343 = var55 & innerSel.mask;
                    var345 = Type.enumIndex(innerSel.test);
                    switch (var345) {
                        case 0:
                            var322 = true;
                        case 1:
                            var322 = false;
                        case 2:
                            var322 = var343 == innerSel.ref;
                        case 3:
                            var322 = var343 != innerSel.ref;
                        case 4:
                            var322 = var343 > innerSel.ref;
                        case 5:
                            var322 = var343 >= innerSel.ref;
                        case 6:
                            var322 = var343 < innerSel.ref;
                        case 7:
                            var322 = var343 <= innerSel.ref;
                    }
                }
                sample = var325 | (var322 ? 1 : 0) << 7;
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
            var370 = Type.enumIndex(e.type);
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
        var var104: Int;
        var sAOutsideVal2: Int;
        var var108: Int;
        var var17: Bool = false;
        var var124: Int;
        var var126: Int;
        var var141: Bool;
        var sBOutsideVal2: Int;
        var var145: Int;
        var var161: Int;
        var var163: Int;
        var var179: Bool;
        var var10: Int;
        var sAOutsideVal: Int;
        var var12: Int;
        var var48: Int;
        var var49: Int;
        var var64: Bool;
        var sBOutsideVal: Int;
        var var67: Int;
        var var81: Int;
        var var83: Int;
        var var98: Bool;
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
        if (dir != 1 && dir != 3) {
            while (y >= 0) {
                if (y >= this.hei) {
                    break;
                }
                var104 = x - 1;
                sAOutsideVal2 = sA.outsideVal;
                if (var104 >= 0 && var104 < this.wid) {
                    if (y >= 0 && y < this.hei) {
                        var108 = this.grid[y * this.wid + var104];
                    } else {
                        var108 = sAOutsideVal2;
                    }
                } else {
                    var108 = sAOutsideVal2;
                }
                if (sA.earlyFilter != null) {
                    var17 = sA.earlyFilter(var108);
                    if (!var17) {
                        var17 = false;
                    } else {
                        var124 = var108 & sA.mask;
                        var126 = Type.enumIndex(sA.test);
                        switch (var126) {
                            case 0:
                                var17 = true;
                            case 1:
                                var17 = false;
                            case 2:
                                var17 = var124 == sA.ref;
                            case 3:
                                var17 = var124 != sA.ref;
                            case 4:
                                var17 = var124 > sA.ref;
                            case 5:
                                var17 = var124 >= sA.ref;
                            case 6:
                                var17 = var124 < sA.ref;
                            case 7:
                                var17 = var124 <= sA.ref;
                        }
                    }
                } else {
                    var124 = var108 & sA.mask;
                    var126 = Type.enumIndex(sA.test);
                    switch (var126) {
                        case 0:
                            var17 = true;
                        case 1:
                            var17 = false;
                        case 2:
                            var17 = var124 == sA.ref;
                        case 3:
                            var17 = var124 != sA.ref;
                        case 4:
                            var17 = var124 > sA.ref;
                        case 5:
                            var17 = var124 >= sA.ref;
                        case 6:
                            var17 = var124 < sA.ref;
                        case 7:
                            var17 = var124 <= sA.ref;
                    }
                }
                var141 = var17;
                if (var17) {
                    sBOutsideVal2 = sB.outsideVal;
                    if (x >= 0 && x < this.wid) {
                        if (y >= 0 && y < this.hei) {
                            var145 = this.grid[y * this.wid + x];
                        } else {
                            var145 = sBOutsideVal2;
                        }
                    } else {
                        var145 = sBOutsideVal2;
                    }
                    if (sB.earlyFilter != null) {
                        var141 = sB.earlyFilter(var145);
                        if (!var141) {
                            var141 = false;
                        } else {
                            var161 = var145 & sB.mask;
                            var163 = Type.enumIndex(sB.test);
                            switch (var163) {
                                case 0:
                                    var141 = true;
                                case 1:
                                    var141 = false;
                                case 2:
                                    var141 = var161 == sB.ref;
                                case 3:
                                    var141 = var161 != sB.ref;
                                case 4:
                                    var141 = var161 > sB.ref;
                                case 5:
                                    var141 = var161 >= sB.ref;
                                case 6:
                                    var141 = var161 < sB.ref;
                                case 7:
                                    var141 = var161 <= sB.ref;
                            }
                        }
                    } else {
                        var161 = var145 & sB.mask;
                        var163 = Type.enumIndex(sB.test);
                        switch (var163) {
                            case 0:
                                var141 = true;
                            case 1:
                                var141 = false;
                            case 2:
                                var141 = var161 == sB.ref;
                            case 3:
                                var141 = var161 != sB.ref;
                            case 4:
                                var141 = var161 > sB.ref;
                            case 5:
                                var141 = var161 >= sB.ref;
                            case 6:
                                var141 = var161 < sB.ref;
                            case 7:
                                var141 = var161 <= sB.ref;
                        }
                    }
                    var179 = !var141;
                } else {
                    var179 = true;
                }
                if (var179) {
                    break;
                }
                size++;
                y += dy;
            }
        } else {
            while (x >= 0) {
                if (x >= this.wid) {
                    break;
                }
                var10 = y - 1;
                sAOutsideVal = sA.outsideVal;
                if (x >= 0 && x < this.wid) {
                    if (var10 >= 0 && var10 < this.hei) {
                        var12 = this.grid[var10 * this.wid + x];
                    } else {
                        var12 = sAOutsideVal;
                    }
                } else {
                    var12 = sAOutsideVal;
                }
                if (sA.earlyFilter != null) {
                    var17 = sA.earlyFilter(var12);
                    if (!var17) {
                        var17 = false;
                    } else {
                        var48 = var12 & sA.mask;
                        var49 = Type.enumIndex(sA.test);
                        switch (var49) {
                            case 0:
                                var17 = true;
                            case 1:
                                var17 = false;
                            case 2:
                                var17 = var48 == sA.ref;
                            case 3:
                                var17 = var48 != sA.ref;
                            case 4:
                                var17 = var48 > sA.ref;
                            case 5:
                                var17 = var48 >= sA.ref;
                            case 6:
                                var17 = var48 < sA.ref;
                            case 7:
                                var17 = var48 <= sA.ref;
                        }
                    }
                } else {
                    var48 = var12 & sA.mask;
                    var49 = Type.enumIndex(sA.test);
                    switch (var49) {
                        case 0:
                            var17 = true;
                        case 1:
                            var17 = false;
                        case 2:
                            var17 = var48 == sA.ref;
                        case 3:
                            var17 = var48 != sA.ref;
                        case 4:
                            var17 = var48 > sA.ref;
                        case 5:
                            var17 = var48 >= sA.ref;
                        case 6:
                            var17 = var48 < sA.ref;
                        case 7:
                            var17 = var48 <= sA.ref;
                    }
                }
                var64 = var17;
                if (var17) {
                    sBOutsideVal = sB.outsideVal;
                    if (x >= 0 && x < this.wid) {
                        if (y >= 0 && y < this.hei) {
                            var67 = this.grid[y * this.wid + x];
                        } else {
                            var67 = sBOutsideVal;
                        }
                    } else {
                        var67 = sBOutsideVal;
                    }
                    if (sB.earlyFilter != null) {
                        var64 = sB.earlyFilter(var67);
                        if (!var64) {
                            var64 = false;
                        } else {
                            var81 = var67 & sB.mask;
                            var83 = Type.enumIndex(sB.test);
                            switch (var83) {
                                case 0:
                                    var64 = true;
                                case 1:
                                    var64 = false;
                                case 2:
                                    var64 = var81 == sB.ref;
                                case 3:
                                    var64 = var81 != sB.ref;
                                case 4:
                                    var64 = var81 > sB.ref;
                                case 5:
                                    var64 = var81 >= sB.ref;
                                case 6:
                                    var64 = var81 < sB.ref;
                                case 7:
                                    var64 = var81 <= sB.ref;
                            }
                        }
                    } else {
                        var81 = var67 & sB.mask;
                        var83 = Type.enumIndex(sB.test);
                        switch (var83) {
                            case 0:
                                var64 = true;
                            case 1:
                                var64 = false;
                            case 2:
                                var64 = var81 == sB.ref;
                            case 3:
                                var64 = var81 != sB.ref;
                            case 4:
                                var64 = var81 > sB.ref;
                            case 5:
                                var64 = var81 >= sB.ref;
                            case 6:
                                var64 = var81 < sB.ref;
                            case 7:
                                var64 = var81 <= sB.ref;
                        }
                    }
                    var98 = !var64;
                } else {
                    var98 = true;
                }
                if (var98) {
                    break;
                }
                size++;
                x += dx;
            }
        }
        return size;
    }

    public function scanRectangle(from: Segment, dir: Int, innerSel: Selector, sideSel: Selector): Rectangle {
        var dx: Int;
        var var9: Int;
        var dy: Int;
        var valid: Bool;
        var y: Int;
        var var42: Int;
        var var13: Int;
        var var14: Int;
        var var19: Bool = false;
        var var15: Int;
        var var20: Bool = false;
        var sideSelOutsideVal: Int;
        var var24: Int;
        var grid2: Array<Int>;
        var var23: Int;
        var var74: Bool;
        var x: Int;
        var var78: Int;
        var var86: Int;
        var hei: Int;
        var var26: Int;
        var sideSelOutsideVal2: Int;
        var var34: Int;
        var var149: Int;
        var var151: Int;
        var var167: Bool;
        var var173: Int;
        var var189: Int;
        var var191: Int;
        var var1010: Int;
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
        if (var9 != 0) {
            valid = true;
            y = from.a.y;
            if (dir == 0) {
                y--;
            }
            while (y >= 0) {
                if (y >= this.hei) {
                    break;
                }
                if (sideSel != null) {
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
                    if (sideSel.earlyFilter != null) {
                        var19 = sideSel.earlyFilter(var14);
                        if (!var19) {
                            var19 = false;
                        } else {
                            var14 = var14 & sideSel.mask;
                            var15 = Type.enumIndex(sideSel.test);
                            switch (var15) {
                                case 0:
                                    var19 = true;
                                case 1:
                                    var19 = false;
                                case 2:
                                    var19 = var14 == sideSel.ref;
                                case 3:
                                    var19 = var14 != sideSel.ref;
                                case 4:
                                    var19 = var14 > sideSel.ref;
                                case 5:
                                    var19 = var14 >= sideSel.ref;
                                case 6:
                                    var19 = var14 < sideSel.ref;
                                case 7:
                                    var19 = var14 <= sideSel.ref;
                            }
                        }
                    } else {
                        var14 = var14 & sideSel.mask;
                        var15 = Type.enumIndex(sideSel.test);
                        switch (var15) {
                            case 0:
                                var19 = true;
                            case 1:
                                var19 = false;
                            case 2:
                                var19 = var14 == sideSel.ref;
                            case 3:
                                var19 = var14 != sideSel.ref;
                            case 4:
                                var19 = var14 > sideSel.ref;
                            case 5:
                                var19 = var14 >= sideSel.ref;
                            case 6:
                                var19 = var14 < sideSel.ref;
                            case 7:
                                var19 = var14 <= sideSel.ref;
                        }
                    }
                    var20 = var19;
                    if (var19) {
                        var15 = from.b.x;
                        sideSelOutsideVal = sideSel.outsideVal;
                        var24 = 0;
                        if (var15 >= 0 && var15 < this.wid) {
                            var24 = 0;
                            if (y >= 0 && y < this.hei) {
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
                        if (sideSel.earlyFilter != null) {
                            var20 = sideSel.earlyFilter(var23);
                            if (!var20) {
                                var20 = false;
                            } else {
                                var23 = var23 & sideSel.mask;
                                var24 = Type.enumIndex(sideSel.test);
                                switch (var24) {
                                    case 0:
                                        var20 = true;
                                    case 1:
                                        var20 = false;
                                    case 2:
                                        var20 = var23 == sideSel.ref;
                                    case 3:
                                        var20 = var23 != sideSel.ref;
                                    case 4:
                                        var20 = var23 > sideSel.ref;
                                    case 5:
                                        var20 = var23 >= sideSel.ref;
                                    case 6:
                                        var20 = var23 < sideSel.ref;
                                    case 7:
                                        var20 = var23 <= sideSel.ref;
                                }
                            }
                        } else {
                            var23 = var23 & sideSel.mask;
                            var24 = Type.enumIndex(sideSel.test);
                            switch (var24) {
                                case 0:
                                    var20 = true;
                                case 1:
                                    var20 = false;
                                case 2:
                                    var20 = var23 == sideSel.ref;
                                case 3:
                                    var20 = var23 != sideSel.ref;
                                case 4:
                                    var20 = var23 > sideSel.ref;
                                case 5:
                                    var20 = var23 >= sideSel.ref;
                                case 6:
                                    var20 = var23 < sideSel.ref;
                                case 7:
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
                    if (innerSel.earlyFilter != null) {
                        var20 = innerSel.earlyFilter(var78);
                        if (!var20) {
                            var20 = false;
                        } else {
                            var24 = innerSel.mask;
                            var86 = var78 & var24;
                            var23 = Type.enumIndex(innerSel.test);
                            switch (var23) {
                                case 0:
                                    var20 = true;
                                case 1:
                                    var20 = false;
                                case 2:
                                    var20 = var86 == innerSel.ref;
                                case 3:
                                    var20 = var86 != innerSel.ref;
                                case 4:
                                    var20 = var86 > innerSel.ref;
                                case 5:
                                    var20 = var86 >= innerSel.ref;
                                case 6:
                                    var20 = var86 < innerSel.ref;
                                case 7:
                                    var20 = var86 <= innerSel.ref;
                            }
                        }
                    } else {
                        var24 = innerSel.mask;
                        var86 = var78 & var24;
                        var23 = Type.enumIndex(innerSel.test);
                        switch (var23) {
                            case 0:
                                var20 = true;
                            case 1:
                                var20 = false;
                            case 2:
                                var20 = var86 == innerSel.ref;
                            case 3:
                                var20 = var86 != innerSel.ref;
                            case 4:
                                var20 = var86 > innerSel.ref;
                            case 5:
                                var20 = var86 >= innerSel.ref;
                            case 6:
                                var20 = var86 < innerSel.ref;
                            case 7:
                                var20 = var86 <= innerSel.ref;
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
                if (sideSel.earlyFilter != null) {
                    var19 = sideSel.earlyFilter(var24);
                    if (!var19) {
                        var19 = false;
                    } else {
                        var24 = var24 & sideSel.mask;
                        var26 = Type.enumIndex(sideSel.test);
                        switch (var26) {
                            case 0:
                                var19 = true;
                            case 1:
                                var19 = false;
                            case 2:
                                var19 = var24 == sideSel.ref;
                            case 3:
                                var19 = var24 != sideSel.ref;
                            case 4:
                                var19 = var24 > sideSel.ref;
                            case 5:
                                var19 = var24 >= sideSel.ref;
                            case 6:
                                var19 = var24 < sideSel.ref;
                            case 7:
                                var19 = var24 <= sideSel.ref;
                        }
                    }
                } else {
                    var24 = var24 & sideSel.mask;
                    var26 = Type.enumIndex(sideSel.test);
                    switch (var26) {
                        case 0:
                            var19 = true;
                        case 1:
                            var19 = false;
                        case 2:
                            var19 = var24 == sideSel.ref;
                        case 3:
                            var19 = var24 != sideSel.ref;
                        case 4:
                            var19 = var24 > sideSel.ref;
                        case 5:
                            var19 = var24 >= sideSel.ref;
                        case 6:
                            var19 = var24 < sideSel.ref;
                        case 7:
                            var19 = var24 <= sideSel.ref;
                    }
                }
                var20 = var19;
                if (var19) {
                    var26 = from.b.y;
                    sideSelOutsideVal2 = sideSel.outsideVal;
                    if (x >= 0 && x < this.wid) {
                        if (var26 >= 0 && var26 < this.hei) {
                            var34 = this.grid[var26 * this.wid + x];
                        } else {
                            var34 = sideSelOutsideVal2;
                        }
                    } else {
                        var34 = sideSelOutsideVal2;
                    }
                    if (sideSel.earlyFilter != null) {
                        var20 = sideSel.earlyFilter(var34);
                        if (!var20) {
                            var20 = false;
                        } else {
                            var149 = var34 & sideSel.mask;
                            var151 = Type.enumIndex(sideSel.test);
                            switch (var151) {
                                case 0:
                                    var20 = true;
                                case 1:
                                    var20 = false;
                                case 2:
                                    var20 = var149 == sideSel.ref;
                                case 3:
                                    var20 = var149 != sideSel.ref;
                                case 4:
                                    var20 = var149 > sideSel.ref;
                                case 5:
                                    var20 = var149 >= sideSel.ref;
                                case 6:
                                    var20 = var149 < sideSel.ref;
                                case 7:
                                    var20 = var149 <= sideSel.ref;
                            }
                        }
                    } else {
                        var149 = var34 & sideSel.mask;
                        var151 = Type.enumIndex(sideSel.test);
                        switch (var151) {
                            case 0:
                                var20 = true;
                            case 1:
                                var20 = false;
                            case 2:
                                var20 = var149 == sideSel.ref;
                            case 3:
                                var20 = var149 != sideSel.ref;
                            case 4:
                                var20 = var149 > sideSel.ref;
                            case 5:
                                var20 = var149 >= sideSel.ref;
                            case 6:
                                var20 = var149 < sideSel.ref;
                            case 7:
                                var20 = var149 <= sideSel.ref;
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
                var26 = innerSel.outsideVal;
                if (x >= 0 && x < this.wid) {
                    if (y >= 0 && y < this.hei) {
                        var173 = this.grid[y * this.wid + x];
                    } else {
                        var173 = var26;
                    }
                } else {
                    var173 = var26;
                }
                if (innerSel.earlyFilter != null) {
                    var20 = innerSel.earlyFilter(var173);
                    if (!var20) {
                        var20 = false;
                    } else {
                        var189 = var173 & innerSel.mask;
                        var191 = Type.enumIndex(innerSel.test);
                        switch (var191) {
                            case 0:
                                var20 = true;
                            case 1:
                                var20 = false;
                            case 2:
                                var20 = var189 == innerSel.ref;
                            case 3:
                                var20 = var189 != innerSel.ref;
                            case 4:
                                var20 = var189 > innerSel.ref;
                            case 5:
                                var20 = var189 >= innerSel.ref;
                            case 6:
                                var20 = var189 < innerSel.ref;
                            case 7:
                                var20 = var189 <= innerSel.ref;
                        }
                    }
                } else {
                    var189 = var173 & innerSel.mask;
                    var191 = Type.enumIndex(innerSel.test);
                    switch (var191) {
                        case 0:
                            var20 = true;
                        case 1:
                            var20 = false;
                        case 2:
                            var20 = var189 == innerSel.ref;
                        case 3:
                            var20 = var189 != innerSel.ref;
                        case 4:
                            var20 = var189 > innerSel.ref;
                        case 5:
                            var20 = var189 >= innerSel.ref;
                        case 6:
                            var20 = var189 < innerSel.ref;
                        case 7:
                            var20 = var189 <= innerSel.ref;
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
        var var23: Int;
        var var24: Int;
        var var25: Int;
        var var30: Bool = false;
        var var99: Int;
        var var111: Int;
        var var116: Segment;
        var scanRectangle2: Rectangle;
        var var32: Int;
        var var35: Int;
        var y2: Int;
        var var48: Int;
        var var49: Int;
        var var50: Int;
        var var160: Int;
        var var175: Int;
        var var180: Segment;
        var scanRectangle3: Rectangle;
        var rectangle: Rectangle;
        var var52: Int;
        var var53: Int;
        var x2: Int;
        var var60: Int;
        var var61: Int;
        var var62: Int;
        var var232: Int;
        var var247: Int;
        var var252: Segment;
        var scanRectangle4: Rectangle;
        var var64: Int;
        var var65: Int;
        var y3: Int;
        var var72: Int;
        var var73: Int;
        var var74: Int;
        var var300: Int;
        var var315: Int;
        var var320: Segment;
        var scanRectangle5: Rectangle;
        var rectangle2: Rectangle;
        var var76: Int;
        var var77: Int;
        var x3: Int;
        var r: Rectangle = this.scanRectangle(from, dir, innerSel, sideSel);
        if (r == null) {
            return null;
        }
        var result: Array<Rectangle> = new Array();
        var rects: Array<Rectangle> = [r];
        while (rects.length > 0) {
            r = rects.shift();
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
                        if (innerSel.earlyFilter != null) {
                            var30 = innerSel.earlyFilter(var25);
                            if (!var30) {
                                var30 = false;
                            } else {
                                var25 = var25 & innerSel.mask;
                                var99 = Type.enumIndex(innerSel.test);
                                switch (var99) {
                                    case 0:
                                        var30 = true;
                                    case 1:
                                        var30 = false;
                                    case 2:
                                        var30 = var25 == innerSel.ref;
                                    case 3:
                                        var30 = var25 != innerSel.ref;
                                    case 4:
                                        var30 = var25 > innerSel.ref;
                                    case 5:
                                        var30 = var25 >= innerSel.ref;
                                    case 6:
                                        var30 = var25 < innerSel.ref;
                                    case 7:
                                        var30 = var25 <= innerSel.ref;
                                }
                            }
                        } else {
                            var25 = var25 & innerSel.mask;
                            var99 = Type.enumIndex(innerSel.test);
                            switch (var99) {
                                case 0:
                                    var30 = true;
                                case 1:
                                    var30 = false;
                                case 2:
                                    var30 = var25 == innerSel.ref;
                                case 3:
                                    var30 = var25 != innerSel.ref;
                                case 4:
                                    var30 = var25 > innerSel.ref;
                                case 5:
                                    var30 = var25 >= innerSel.ref;
                                case 6:
                                    var30 = var25 < innerSel.ref;
                                case 7:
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
                        var116 = arrayObj[var22];
                        var22++;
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
                        if (innerSel.earlyFilter != null) {
                            var30 = innerSel.earlyFilter(var50);
                            if (!var30) {
                                var30 = false;
                            } else {
                                var50 = var50 & innerSel.mask;
                                var160 = Type.enumIndex(innerSel.test);
                                switch (var160) {
                                    case 0:
                                        var30 = true;
                                    case 1:
                                        var30 = false;
                                    case 2:
                                        var30 = var50 == innerSel.ref;
                                    case 3:
                                        var30 = var50 != innerSel.ref;
                                    case 4:
                                        var30 = var50 > innerSel.ref;
                                    case 5:
                                        var30 = var50 >= innerSel.ref;
                                    case 6:
                                        var30 = var50 < innerSel.ref;
                                    case 7:
                                        var30 = var50 <= innerSel.ref;
                                }
                            }
                        } else {
                            var50 = var50 & innerSel.mask;
                            var160 = Type.enumIndex(innerSel.test);
                            switch (var160) {
                                case 0:
                                    var30 = true;
                                case 1:
                                    var30 = false;
                                case 2:
                                    var30 = var50 == innerSel.ref;
                                case 3:
                                    var30 = var50 != innerSel.ref;
                                case 4:
                                    var30 = var50 > innerSel.ref;
                                case 5:
                                    var30 = var50 >= innerSel.ref;
                                case 6:
                                    var30 = var50 < innerSel.ref;
                                case 7:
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
                        var180 = arrayObj2[var47];
                        var47++;
                        scanRectangle3 = this.scanRectangle(var180, dir, innerSel, sideSel);
                        if (scanRectangle3 == null) {
                            var179 = var180.b.y;
                        } else {
                            var48 = var180.a.y;
                            if (r.y < var48) {
                                var48 = r.x;
                                var50 = r.wid;
                                rectangle = new Rectangle(var48, var179, var50, var180.a.y - var179);
                                var48 = result.push(rectangle);
                            }
                            var52 = r.x;
                            if (var52 < scanRectangle3.x) {
                                var52 = r.x;
                            } else {
                                var52 = scanRectangle3.x;
                            }
                            var53 = r.x;
                            var53 = r.x + r.wid;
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
                        if (innerSel.earlyFilter != null) {
                            var30 = innerSel.earlyFilter(var62);
                            if (!var30) {
                                var30 = false;
                            } else {
                                var62 = var62 & innerSel.mask;
                                var232 = Type.enumIndex(innerSel.test);
                                switch (var232) {
                                    case 0:
                                        var30 = true;
                                    case 1:
                                        var30 = false;
                                    case 2:
                                        var30 = var62 == innerSel.ref;
                                    case 3:
                                        var30 = var62 != innerSel.ref;
                                    case 4:
                                        var30 = var62 > innerSel.ref;
                                    case 5:
                                        var30 = var62 >= innerSel.ref;
                                    case 6:
                                        var30 = var62 < innerSel.ref;
                                    case 7:
                                        var30 = var62 <= innerSel.ref;
                                }
                            }
                        } else {
                            var62 = var62 & innerSel.mask;
                            var232 = Type.enumIndex(innerSel.test);
                            switch (var232) {
                                case 0:
                                    var30 = true;
                                case 1:
                                    var30 = false;
                                case 2:
                                    var30 = var62 == innerSel.ref;
                                case 3:
                                    var30 = var62 != innerSel.ref;
                                case 4:
                                    var30 = var62 > innerSel.ref;
                                case 5:
                                    var30 = var62 >= innerSel.ref;
                                case 6:
                                    var30 = var62 < innerSel.ref;
                                case 7:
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
                        var252 = arrayObj3[var59];
                        var59++;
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
                        if (innerSel.earlyFilter != null) {
                            var30 = innerSel.earlyFilter(var74);
                            if (!var30) {
                                var30 = false;
                            } else {
                                var74 = var74 & innerSel.mask;
                                var300 = Type.enumIndex(innerSel.test);
                                switch (var300) {
                                    case 0:
                                        var30 = true;
                                    case 1:
                                        var30 = false;
                                    case 2:
                                        var30 = var74 == innerSel.ref;
                                    case 3:
                                        var30 = var74 != innerSel.ref;
                                    case 4:
                                        var30 = var74 > innerSel.ref;
                                    case 5:
                                        var30 = var74 >= innerSel.ref;
                                    case 6:
                                        var30 = var74 < innerSel.ref;
                                    case 7:
                                        var30 = var74 <= innerSel.ref;
                                }
                            }
                        } else {
                            var74 = var74 & innerSel.mask;
                            var300 = Type.enumIndex(innerSel.test);
                            switch (var300) {
                                case 0:
                                    var30 = true;
                                case 1:
                                    var30 = false;
                                case 2:
                                    var30 = var74 == innerSel.ref;
                                case 3:
                                    var30 = var74 != innerSel.ref;
                                case 4:
                                    var30 = var74 > innerSel.ref;
                                case 5:
                                    var30 = var74 >= innerSel.ref;
                                case 6:
                                    var30 = var74 < innerSel.ref;
                                case 7:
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
                        var320 = arrayObj4[var71];
                        var71++;
                        scanRectangle5 = this.scanRectangle(var320, dir, innerSel, sideSel);
                        if (scanRectangle5 == null) {
                            var319 = var320.b.y;
                        } else {
                            var72 = var320.a.y;
                            if (r.y < var72) {
                                var72 = r.x;
                                var74 = r.wid;
                                rectangle2 = new Rectangle(var72, var319, var74, var320.a.y - var319);
                                var72 = result.push(rectangle2);
                            }
                            var76 = r.x;
                            if (var76 < scanRectangle5.x) {
                                var76 = r.x;
                            } else {
                                var76 = scanRectangle5.x;
                            }
                            var77 = r.x;
                            var77 = r.x + r.wid;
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

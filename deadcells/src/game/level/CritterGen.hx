// This file has been completely decompiled.
package level;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import critter.Bat;
import critter.Crow;
import critter.Rat;
import libs.Rand;
import libs.misc.Bresenham;

class CritterGen {
    public static var LAST_LOG: Array<{ var c: Int; var str: String; }>;

    public var level: pr.Level;
    public var rseed: Rand;

    public function new(lvl: pr.Level) {
        this.level = lvl;
        CritterGen.LAST_LOG = ([] : Array<{ var c: Int; var str: String; }>);
        this.generate();
    }

    public function generate(): Void {
        var rpOwner = this;
        var var4: Null<Int> = 9361908;
        if (var4 == null) {
            var4 = 16777215;
        }
        CritterGen.LAST_LOG.push({ str: "--- INIT ---", c: cast(var4, Int) });
        this.rseed = new Rand(Std.random(99999));
        var rooms: Array<Room> = cast this.level.map.rooms;
        this.rseed = new Rand(Std.random(99999));
        var total: Int = 0;
        var n: Int;
        for (r in rooms) {
            if (r.flags.toInt() & 8 != 0 || r.flags.toInt() & 1024 != 0) continue;
                for (pf in this.level.map.getRoomPlatforms(r.id, true)) {
                    var levelMap4: LevelMap = this.level.map;
                    var rpBitvar104: Int = 5;
                    var var97: Int = pf.left + pf.walkY * levelMap4.wid;
                    var var28: Bool;
                    if (var97 >= levelMap4.fastSpots.length) {
                        var28 = false;
                    } else {
                        var var29: SpotFlags = levelMap4.fastSpots[var97];
                        var28 = var29 != null && (31 < rpBitvar104 ? var29.high : var29.low) & 1 << rpBitvar104 != 0;
                    }
                    var var31: Bool;
                    if (!var28) {
                        var levelMap: LevelMap = this.level.map;
                        var pfLeft2: Int = pf.left;
                        var pfCollY: Int = pf.collY;
                        var31 = pfLeft2 >= 0 && pfLeft2 < levelMap.wid && pfCollY >= 0 && pfCollY < levelMap.hei && levelMap.collisions[pfLeft2 + pfCollY * levelMap.wid] & 32 != 0;
                    } else {
                        var31 = true;
                    }
                    if (var31) {
                        continue;
                    }
                    var levelMap5: LevelMap = this.level.map;
                    var rpBitvar139: Int = 23;
                    var var130: Int = pf.left + pf.walkY * levelMap5.wid;
                    var var37: Bool;
                    if (var130 >= levelMap5.fastSpots.length) {
                        var37 = false;
                    } else {
                        var var135: SpotFlags = levelMap5.fastSpots[var130];
                        var37 = var135 != null && (31 < rpBitvar139 ? var135.high : var135.low) & 1 << rpBitvar139 != 0;
                    }
                    if (var37) {
                        continue;
                    }
                    if (pf.wid <= 8) {
                        n = 0;
                    } else {
                        if (pf.wid < 15) {
                            var rseed2: Rand = this.rseed;
                            var var152: Float = (rseed2.seed * 16807.0) % 2147483647.0;
                            rseed2.seed = var152;
                            n = ((Std.int(var152) & 1073741823) : Int) % 2;
                        } else {
                            var rseed3: Rand = this.rseed;
                            var var163: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                            rseed3.seed = var163;
                            n = ((Std.int(var163) & 1073741823) : Int) % 3;
                        }
                    }
                    total += n;
                    var i = 0;
                    while (i < n) {
                        i++;
                        var rseed4: Rand = this.rseed;
                        var pfLeft: Int = pf.left;
                        var var174: Int = pf.left + pf.wid - 1;
                        var seed2: Float = rseed4.seed;
                        var var179: Float = (seed2 * 16807.0) % 2147483647.0;
                        rseed4.seed = var179;
                        new Rat(this.level, pfLeft + ((Std.int(var179) & 1073741823) : Int) % ((var174 - pfLeft + 1) : Int), pf.walkY);
                    }
                }
        }
        if (total > 0) {
            var var189: Null<Int> = 11324077;
            if (var189 == null) {
                var189 = 16777215;
            }
            CritterGen.LAST_LOG.push({ str: Std.string(total + " rats"), c: cast(var189, Int) });
        }
        this.rseed = new Rand(Std.random(99999));
        var rpCrowCount: Int = 0;
        for (r in rooms) {
            if (r.flags.toInt() & 8 == 0 || r.flags.toInt() & 1024 != 0) continue;
                var all: Array<Platform> = this.level.map.getRoomPlatforms(r.id, true);
                var rseed5: Rand = this.rseed;
                var var229: Float = (rseed5.seed * 16807.0) % 2147483647.0;
                rseed5.seed = var229;
                var pfCount: Int = ((Std.int(var229) & 1073741823) : Int) % 4;
                while (pfCount > 0 && all.length > 0) {
                    var pf: Platform = this.rseed.arraySplice((cast all : Array<Dynamic>));
                    var levelMap6: LevelMap = this.level.map;
                    var rpBitvar255: Int = 5;
                    var var245: Int = pf.left + pf.walkY * levelMap6.wid;
                    var var248: Bool;
                    if (var245 >= levelMap6.fastSpots.length) {
                        var248 = false;
                    } else {
                        var var251: SpotFlags = levelMap6.fastSpots[var245];
                        var248 = var251 != null && (31 < rpBitvar255 ? var251.high : var251.low) & 1 << rpBitvar255 != 0;
                    }
                    var var279: Bool;
                    if (!var248) {
                        var levelMap7: LevelMap = this.level.map;
                        var pfLeft3: Int = pf.left;
                        var pfCollY2: Int = pf.collY;
                        var279 = pfLeft3 >= 0 && pfLeft3 < levelMap7.wid && pfCollY2 >= 0 && pfCollY2 < levelMap7.hei && levelMap7.collisions[pfLeft3 + pfCollY2 * levelMap7.wid] & 32 != 0;
                    } else {
                        var279 = true;
                    }
                    if (var279) {
                        continue;
                    }
                    var levelMap8: LevelMap = this.level.map;
                    var rpBitvar297: Int = 23;
                    var var287: Int = pf.left + pf.walkY * levelMap8.wid;
                    var var290: Bool;
                    if (var287 >= levelMap8.fastSpots.length) {
                        var290 = false;
                    } else {
                        var var293: SpotFlags = levelMap8.fastSpots[var287];
                        var290 = var293 != null && (31 < rpBitvar297 ? var293.high : var293.low) & 1 << rpBitvar297 != 0;
                    }
                    if (var290) {
                        continue;
                    }
                    if (pf.wid <= 6) {
                        var rseed6: Rand = this.rseed;
                        var var308: Float = (rseed6.seed * 16807.0) % 2147483647.0;
                        rseed6.seed = var308;
                        n = 2 + ((Std.int(var308) & 1073741823) : Int) % 5;
                    } else {
                        if (pf.wid <= 10) {
                            var rseed7: Rand = this.rseed;
                            var var323: Float = (rseed7.seed * 16807.0) % 2147483647.0;
                            rseed7.seed = var323;
                            n = 5 + ((Std.int(var323) & 1073741823) : Int) % 4;
                        } else {
                            var rseed8: Rand = this.rseed;
                            var var336: Float = (rseed8.seed * 16807.0) % 2147483647.0;
                            rseed8.seed = var336;
                            n = 10 + ((Std.int(var336) & 1073741823) : Int) % 6;
                        }
                    }
                    rpCrowCount += n;
                    var i = 0;
                    while (i < n) {
                        i++;
                        var rseed9: Rand = this.rseed;
                        var pfLeft4: Int = pf.left;
                        var var352: Int = pf.left + pf.wid - 1;
                        var seed3: Float = rseed9.seed;
                        var var357: Float = (seed3 * 16807.0) % 2147483647.0;
                        rseed9.seed = var357;
                        new Crow(this.level, pfLeft4 + ((Std.int(var357) & 1073741823) : Int) % ((var352 - pfLeft4 + 1) : Int), pf.walkY);
                    }
                    pfCount--;
                }
        }
        if (rpCrowCount > 0) {
            var var369: Null<Int> = 15249550;
            if (var369 == null) {
                var369 = 16777215;
            }
            CritterGen.LAST_LOG.push({ str: Std.string(rpCrowCount + " crows"), c: cast(var369, Int) });
        }
        this.rseed = new Rand(Std.random(99999));
        var rpBatCount: Int = 0;
        var var390: Float = rooms.length * 0.2;
        var var396: Int = Std.int((var390 > 0.0 ? var390 + 0.5 : (var390 < 0.0 ? var390 - 0.5 : 0.0)));
        var rseed10: Rand = this.rseed;
        var var402: Float = (rseed10.seed * 16807.0) % 2147483647.0;
        rseed10.seed = var402;
        var nests: Int = var396 + (-1 + ((Std.int(var402) & 1073741823) : Int) % 3);
        var totalNests: Int = nests;
        if (nests > 0) {
            var var412: Null<Int> = 9799123;
            if (var412 == null) {
                var412 = 16777215;
            }
            CritterGen.LAST_LOG.push({ str: Std.string(nests + " bat nest(s)"), c: cast(var412, Int) });
            var spots: Array<tool.CPoint> = this.level.map.getSpots(11).copy();
            while (nests > 0 && spots.length > 0) {
                var pt: tool.CPoint = this.rseed.arraySplice((cast spots : Array<Dynamic>));
                var ptCx: Int = pt.cx;
                var ptCy: Int = pt.cy;
                var levelMap9: LevelMap = this.level.map;
                var var457: Bool = (ptCx >= 0 && ptCx < levelMap9.wid && ptCy >= 0 && ptCy < levelMap9.hei ? levelMap9.collisions[ptCx + ptCy * levelMap9.wid] & 1 != 0 : true);
                var h: Int;
                if (var457) {
                    h = -1;
                } else {
                    var var459: Int = 1;
                    while (true) {
                        var levelMap10: LevelMap = this.level.map;
                        var rpAy = ptCy - var459;
                        var var480: Bool = (ptCx >= 0 && ptCx < levelMap10.wid && rpAy >= 0 && rpAy < levelMap10.hei ? levelMap10.collisions[ptCx + (rpAy) * levelMap10.wid] & 1 != 0 : true);
                        if (var480 || var459 >= 10) {
                            break;
                        }
                        var459++;
                    }
                    h = (var459 >= 10 ? -1 : var459);
                }
                var var504: Bool;
                if (h > 0) {
                    var levelMap11: LevelMap = this.level.map;
                    var504 = levelMap11.collisions[pt.cx + (pt.cy - h + 1) * levelMap11.wid] & 8 != 0;
                } else {
                    var504 = true;
                }
                if (var504) {
                    continue;
                }
                var levelMap12: LevelMap = this.level.map;
                var rpBitvar525: Int = 23;
                var var515: Int = pt.cx + (pt.cy - h + 1) * levelMap12.wid;
                var var518: Bool;
                if (var515 >= levelMap12.fastSpots.length) {
                    var518 = false;
                } else {
                    var var521: SpotFlags = levelMap12.fastSpots[var515];
                    var518 = var521 != null && (31 < rpBitvar525 ? var521.high : var521.low) & 1 << rpBitvar525 != 0;
                }
                if (var518) {
                    continue;
                }
                var r1: Int = 7;
                var var532: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
                for (var60 in Bresenham.getDisc(pt.cx, pt.cy - h + 1, r1)) {
                    var levelMap2: LevelMap = rpOwner.level.map;
                    var x2: Int = var60.x;
                    var var547: Int = var60.y - 1;
                    var var583: Bool;
                    if (levelMap2.hasColl(x2, var547)) {
                        var levelMap3: LevelMap = rpOwner.level.map;
                        var x3: Int = var60.x;
                        var y2: Int = var60.y;
                        var583 = !(levelMap3.hasColl(x3, y2));
                    } else {
                        var583 = false;
                    }
                    var var64: Bool;
                    if (var583) {
                        var levelMap13: LevelMap = rpOwner.level.map;
                        var64 = levelMap13.collisions[var60.x + (var60.y - 1) * levelMap13.wid] & 8 == 0;
                    } else {
                        var64 = false;
                    }
                    var var624: Bool;
                    if (var64) {
                        var levelMap14: LevelMap = rpOwner.level.map;
                        var x4: Int = var60.x;
                        var var607: Int = var60.y - 1;
                        var624 = !(x4 >= 0 && x4 < levelMap14.wid && var607 >= 0 && var607 < levelMap14.hei && levelMap14.collisions[x4 + var607 * levelMap14.wid] & 32 != 0);
                    } else {
                        var624 = false;
                    }
                    if (var624) {
                        var532.push(var60);
                    }
                }
                var pts: Array<h2d.col.IPoint> = var532;
                if (pts.length == 0) {
                    continue;
                }
                var rseed11: Rand = this.rseed;
                var seed4: Float = rseed11.seed;
                var var632: Float = (seed4 * 16807.0) % 2147483647.0;
                rseed11.seed = var632;
                var rpBatN: Int = 20 + ((Std.int(var632) & 1073741823) : Int) % 6;
                var var640: Null<Int> = 9799123;
                if (var640 == null) {
                    var640 = 16777215;
                }
                CritterGen.LAST_LOG.push({ str: Std.string('Added nest around ${pt.cx},${pt.cy} n=' + rpBatN), c: cast(var640, Int) });
                var i = 0;
                while (i < rpBatN) {
                    i++;
                    var pt1: h2d.col.IPoint = this.rseed.arrayPick((cast pts : Array<Dynamic>));
                    new Bat(this.level, pt1.x, pt1.y);
                }
                rpBatCount += rpBatN;
                nests--;
            }
            if (nests > 0) {
                var var677: Null<Int> = 16711680;
                if (var677 == null) {
                    var677 = 16777215;
                }
                CritterGen.LAST_LOG.push({ str: Std.string("ERROR: no room for " + (totalNests - nests) + " nest(s)"), c: cast(var677, Int) });
            }
        }
        if (rpBatCount > 0) {
            var var696: Null<Int> = 9799123;
            if (var696 == null) {
                var696 = 16777215;
            }
            CritterGen.LAST_LOG.push({ str: Std.string(" -> " + rpBatCount + " bats"), c: cast(var696, Int) });
        }
        CritterGen.LAST_LOG.push({ str: "Done.", c: 16777215 });
    }
}

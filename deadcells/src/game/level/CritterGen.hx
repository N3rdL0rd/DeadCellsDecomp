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
        var n2: Null<Int> = 9361908;
        if (n2 == null) {
            n2 = 16777215;
        }
        CritterGen.LAST_LOG.push({ str: "--- INIT ---", c: cast(n2, Int) });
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
                    var n3: Int = pf.left + pf.walkY * levelMap4.wid;
                    var flag: Bool;
                    if (n3 >= levelMap4.fastSpots.length) {
                        flag = false;
                    } else {
                        var fastSpot: SpotFlags = levelMap4.fastSpots[n3];
                        flag = fastSpot != null && (31 < rpBitvar104 ? fastSpot.high : fastSpot.low) & 1 << rpBitvar104 != 0;
                    }
                    var flag2: Bool;
                    if (!flag) {
                        var levelMap: LevelMap = this.level.map;
                        var pfLeft2: Int = pf.left;
                        var pfCollY: Int = pf.collY;
                        flag2 = pfLeft2 >= 0 && pfLeft2 < levelMap.wid && pfCollY >= 0 && pfCollY < levelMap.hei && levelMap.collisions[pfLeft2 + pfCollY * levelMap.wid] & 32 != 0;
                    } else {
                        flag2 = true;
                    }
                    if (flag2) {
                        continue;
                    }
                    var levelMap5: LevelMap = this.level.map;
                    var rpBitvar139: Int = 23;
                    var n4: Int = pf.left + pf.walkY * levelMap5.wid;
                    var flag3: Bool;
                    if (n4 >= levelMap5.fastSpots.length) {
                        flag3 = false;
                    } else {
                        var fastSpot2: SpotFlags = levelMap5.fastSpots[n4];
                        flag3 = fastSpot2 != null && (31 < rpBitvar139 ? fastSpot2.high : fastSpot2.low) & 1 << rpBitvar139 != 0;
                    }
                    if (flag3) {
                        continue;
                    }
                    if (pf.wid <= 8) {
                        n = 0;
                    } else {
                        if (pf.wid < 15) {
                            var rseed2: Rand = this.rseed;
                            var seed: Float = (rseed2.seed * 16807.0) % 2147483647.0;
                            rseed2.seed = seed;
                            n = ((Std.int(seed) & 1073741823) : Int) % 2;
                        } else {
                            var rseed3: Rand = this.rseed;
                            var seed5: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                            rseed3.seed = seed5;
                            n = ((Std.int(seed5) & 1073741823) : Int) % 3;
                        }
                    }
                    total += n;
                    var i = 0;
                    while (i < n) {
                        i++;
                        var rseed4: Rand = this.rseed;
                        var pfLeft: Int = pf.left;
                        var n5: Int = pf.left + pf.wid - 1;
                        var seed2: Float = rseed4.seed;
                        var seed6: Float = (seed2 * 16807.0) % 2147483647.0;
                        rseed4.seed = seed6;
                        new Rat(this.level, pfLeft + ((Std.int(seed6) & 1073741823) : Int) % ((n5 - pfLeft + 1) : Int), pf.walkY);
                    }
                }
        }
        if (total > 0) {
            var n6: Null<Int> = 11324077;
            if (n6 == null) {
                n6 = 16777215;
            }
            CritterGen.LAST_LOG.push({ str: Std.string(total + " rats"), c: cast(n6, Int) });
        }
        this.rseed = new Rand(Std.random(99999));
        var rpCrowCount: Int = 0;
        for (r in rooms) {
            if (r.flags.toInt() & 8 == 0 || r.flags.toInt() & 1024 != 0) continue;
                var all: Array<Platform> = this.level.map.getRoomPlatforms(r.id, true);
                var rseed5: Rand = this.rseed;
                var seed7: Float = (rseed5.seed * 16807.0) % 2147483647.0;
                rseed5.seed = seed7;
                var pfCount: Int = ((Std.int(seed7) & 1073741823) : Int) % 4;
                while (pfCount > 0 && all.length > 0) {
                    var pf: Platform = this.rseed.arraySplice((cast all : Array<Dynamic>));
                    var levelMap6: LevelMap = this.level.map;
                    var rpBitvar255: Int = 5;
                    var n7: Int = pf.left + pf.walkY * levelMap6.wid;
                    var flag4: Bool;
                    if (n7 >= levelMap6.fastSpots.length) {
                        flag4 = false;
                    } else {
                        var fastSpot3: SpotFlags = levelMap6.fastSpots[n7];
                        flag4 = fastSpot3 != null && (31 < rpBitvar255 ? fastSpot3.high : fastSpot3.low) & 1 << rpBitvar255 != 0;
                    }
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap7: LevelMap = this.level.map;
                        var pfLeft3: Int = pf.left;
                        var pfCollY2: Int = pf.collY;
                        flag5 = pfLeft3 >= 0 && pfLeft3 < levelMap7.wid && pfCollY2 >= 0 && pfCollY2 < levelMap7.hei && levelMap7.collisions[pfLeft3 + pfCollY2 * levelMap7.wid] & 32 != 0;
                    } else {
                        flag5 = true;
                    }
                    if (flag5) {
                        continue;
                    }
                    var levelMap8: LevelMap = this.level.map;
                    var rpBitvar297: Int = 23;
                    var n8: Int = pf.left + pf.walkY * levelMap8.wid;
                    var flag6: Bool;
                    if (n8 >= levelMap8.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot4: SpotFlags = levelMap8.fastSpots[n8];
                        flag6 = fastSpot4 != null && (31 < rpBitvar297 ? fastSpot4.high : fastSpot4.low) & 1 << rpBitvar297 != 0;
                    }
                    if (flag6) {
                        continue;
                    }
                    if (pf.wid <= 6) {
                        var rseed6: Rand = this.rseed;
                        var seed8: Float = (rseed6.seed * 16807.0) % 2147483647.0;
                        rseed6.seed = seed8;
                        n = 2 + ((Std.int(seed8) & 1073741823) : Int) % 5;
                    } else {
                        if (pf.wid <= 10) {
                            var rseed7: Rand = this.rseed;
                            var seed9: Float = (rseed7.seed * 16807.0) % 2147483647.0;
                            rseed7.seed = seed9;
                            n = 5 + ((Std.int(seed9) & 1073741823) : Int) % 4;
                        } else {
                            var rseed8: Rand = this.rseed;
                            var seed10: Float = (rseed8.seed * 16807.0) % 2147483647.0;
                            rseed8.seed = seed10;
                            n = 10 + ((Std.int(seed10) & 1073741823) : Int) % 6;
                        }
                    }
                    rpCrowCount += n;
                    var i = 0;
                    while (i < n) {
                        i++;
                        var rseed9: Rand = this.rseed;
                        var pfLeft4: Int = pf.left;
                        var n9: Int = pf.left + pf.wid - 1;
                        var seed3: Float = rseed9.seed;
                        var seed11: Float = (seed3 * 16807.0) % 2147483647.0;
                        rseed9.seed = seed11;
                        new Crow(this.level, pfLeft4 + ((Std.int(seed11) & 1073741823) : Int) % ((n9 - pfLeft4 + 1) : Int), pf.walkY);
                    }
                    pfCount--;
                }
        }
        if (rpCrowCount > 0) {
            var n10: Null<Int> = 15249550;
            if (n10 == null) {
                n10 = 16777215;
            }
            CritterGen.LAST_LOG.push({ str: Std.string(rpCrowCount + " crows"), c: cast(n10, Int) });
        }
        this.rseed = new Rand(Std.random(99999));
        var rpBatCount: Int = 0;
        var value: Float = rooms.length * 0.2;
        var n11: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
        var rseed10: Rand = this.rseed;
        var seed12: Float = (rseed10.seed * 16807.0) % 2147483647.0;
        rseed10.seed = seed12;
        var nests: Int = n11 + (-1 + ((Std.int(seed12) & 1073741823) : Int) % 3);
        var totalNests: Int = nests;
        if (nests > 0) {
            var n12: Null<Int> = 9799123;
            if (n12 == null) {
                n12 = 16777215;
            }
            CritterGen.LAST_LOG.push({ str: Std.string(nests + " bat nest(s)"), c: cast(n12, Int) });
            var spots: Array<tool.CPoint> = this.level.map.getSpots(11).copy();
            while (nests > 0 && spots.length > 0) {
                var pt: tool.CPoint = this.rseed.arraySplice((cast spots : Array<Dynamic>));
                var ptCx: Int = pt.cx;
                var ptCy: Int = pt.cy;
                var levelMap9: LevelMap = this.level.map;
                var flag7: Bool = (ptCx >= 0 && ptCx < levelMap9.wid && ptCy >= 0 && ptCy < levelMap9.hei ? levelMap9.collisions[ptCx + ptCy * levelMap9.wid] & 1 != 0 : true);
                var h: Int;
                if (flag7) {
                    h = -1;
                } else {
                    var n13: Int = 1;
                    while (true) {
                        var levelMap10: LevelMap = this.level.map;
                        var rpAy = ptCy - n13;
                        var flag8: Bool = (ptCx >= 0 && ptCx < levelMap10.wid && rpAy >= 0 && rpAy < levelMap10.hei ? levelMap10.collisions[ptCx + (rpAy) * levelMap10.wid] & 1 != 0 : true);
                        if (flag8 || n13 >= 10) {
                            break;
                        }
                        n13++;
                    }
                    h = (n13 >= 10 ? -1 : n13);
                }
                var flag9: Bool;
                if (h > 0) {
                    var levelMap11: LevelMap = this.level.map;
                    flag9 = levelMap11.collisions[pt.cx + (pt.cy - h + 1) * levelMap11.wid] & 8 != 0;
                } else {
                    flag9 = true;
                }
                if (flag9) {
                    continue;
                }
                var levelMap12: LevelMap = this.level.map;
                var rpBitvar525: Int = 23;
                var n14: Int = pt.cx + (pt.cy - h + 1) * levelMap12.wid;
                var flag10: Bool;
                if (n14 >= levelMap12.fastSpots.length) {
                    flag10 = false;
                } else {
                    var fastSpot5: SpotFlags = levelMap12.fastSpots[n14];
                    flag10 = fastSpot5 != null && (31 < rpBitvar525 ? fastSpot5.high : fastSpot5.low) & 1 << rpBitvar525 != 0;
                }
                if (flag10) {
                    continue;
                }
                var r1: Int = 7;
                var iPoints: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
                for (item in Bresenham.getDisc(pt.cx, pt.cy - h + 1, r1)) {
                    var levelMap2: LevelMap = rpOwner.level.map;
                    var x2: Int = item.x;
                    var n15: Int = item.y - 1;
                    var flag11: Bool;
                    if (levelMap2.hasColl(x2, n15)) {
                        var levelMap3: LevelMap = rpOwner.level.map;
                        var x3: Int = item.x;
                        var y2: Int = item.y;
                        flag11 = !(levelMap3.hasColl(x3, y2));
                    } else {
                        flag11 = false;
                    }
                    var flag12: Bool;
                    if (flag11) {
                        var levelMap13: LevelMap = rpOwner.level.map;
                        flag12 = levelMap13.collisions[item.x + (item.y - 1) * levelMap13.wid] & 8 == 0;
                    } else {
                        flag12 = false;
                    }
                    var flag13: Bool;
                    if (flag12) {
                        var levelMap14: LevelMap = rpOwner.level.map;
                        var x4: Int = item.x;
                        var n16: Int = item.y - 1;
                        flag13 = !(x4 >= 0 && x4 < levelMap14.wid && n16 >= 0 && n16 < levelMap14.hei && levelMap14.collisions[x4 + n16 * levelMap14.wid] & 32 != 0);
                    } else {
                        flag13 = false;
                    }
                    if (flag13) {
                        iPoints.push(item);
                    }
                }
                var pts: Array<h2d.col.IPoint> = iPoints;
                if (pts.length == 0) {
                    continue;
                }
                var rseed11: Rand = this.rseed;
                var seed4: Float = rseed11.seed;
                var seed13: Float = (seed4 * 16807.0) % 2147483647.0;
                rseed11.seed = seed13;
                var rpBatN: Int = 20 + ((Std.int(seed13) & 1073741823) : Int) % 6;
                var n17: Null<Int> = 9799123;
                if (n17 == null) {
                    n17 = 16777215;
                }
                CritterGen.LAST_LOG.push({ str: Std.string('Added nest around ${pt.cx},${pt.cy} n=' + rpBatN), c: cast(n17, Int) });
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
                var n18: Null<Int> = 16711680;
                if (n18 == null) {
                    n18 = 16777215;
                }
                CritterGen.LAST_LOG.push({ str: Std.string("ERROR: no room for " + (totalNests - nests) + " nest(s)"), c: cast(n18, Int) });
            }
        }
        if (rpBatCount > 0) {
            var n19: Null<Int> = 9799123;
            if (n19 == null) {
                n19 = 16777215;
            }
            CritterGen.LAST_LOG.push({ str: Std.string(" -> " + rpBatCount + " bats"), c: cast(n19, Int) });
        }
        CritterGen.LAST_LOG.push({ str: "Done.", c: 16777215 });
    }
}

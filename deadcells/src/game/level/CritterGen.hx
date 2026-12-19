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
        var var4: Null<Int> = 9361908;
        if (var4 == null) {
            var4 = 16777215;
        }
        CritterGen.LAST_LOG.push(cast { str: "--- INIT ---", c: cast(var4, Int) });
        this.rseed = new Rand(Std.random(99999));
        var rooms: Array<Room> = cast this.level.map.rooms;
        this.rseed = new Rand(Std.random(99999));
        var total: Int = 0;
        var r: Room = null;
        var pf: Platform;
        var n: Int;
        var i: Int;
        for (r_it in rooms) {
            r = r_it;
            if (r.flags.value & 8 == 0 && r.flags.value & 1024 == 0) {
                for (pf in this.level.map.getRoomPlatforms(r.id, true)) {
                    var levelMap4: LevelMap;
                    levelMap4 = this.level.map;
                    var wid2: Int;
                    wid2 = levelMap4.wid;
                    var var97: Int;
                    var97 = pf.left + pf.walkY * levelMap4.wid;
                    var var28: Bool;
                    if (var97 >= levelMap4.fastSpots.length) {
                        var28 = false;
                    } else {
                        var var29: SpotFlags;
                        var29 = levelMap4.fastSpots[var97];
                        if (var29 != null) {
                            var var104: Int;
                            if (31 < 5) {
                                var104 = var29.high;
                            } else {
                                var104 = var29.low;
                            }
                            var28 = var104 & 1 << 5 != 0;
                        } else {
                            var28 = false;
                        }
                    }
                    var var31: Bool;
                    if (!var28) {
                        var levelMap: LevelMap;
                        levelMap = this.level.map;
                        var pfLeft2: Int;
                        pfLeft2 = pf.left;
                        var pfCollY: Int;
                        pfCollY = pf.collY;
                        if (pfLeft2 >= 0 && pfLeft2 < levelMap.wid && pfCollY >= 0 && pfCollY < levelMap.hei) {
                            var31 = levelMap.collisions[pfLeft2 + pfCollY * levelMap.wid] & 32 != 0;
                        } else {
                            var31 = false;
                        }
                    } else {
                        var31 = true;
                    }
                    if (var31) {
                        continue;
                    }
                    var levelMap5: LevelMap;
                    levelMap5 = this.level.map;
                    var wid3: Int;
                    wid3 = levelMap5.wid;
                    var var130: Int;
                    var130 = pf.left + pf.walkY * levelMap5.wid;
                    var var37: Bool;
                    if (var130 >= levelMap5.fastSpots.length) {
                        var37 = false;
                    } else {
                        var var135: SpotFlags;
                        var135 = levelMap5.fastSpots[var130];
                        if (var135 != null) {
                            var var139: Int;
                            if (31 < 23) {
                                var139 = var135.high;
                            } else {
                                var139 = var135.low;
                            }
                            var37 = var139 & 1 << 23 != 0;
                        } else {
                            var37 = false;
                        }
                    }
                    if (var37) {
                        continue;
                    }
                    if (pf.wid <= 8) {
                        n = 0;
                    } else {
                        if (pf.wid < 15) {
                            var rseed2: Rand;
                            rseed2 = this.rseed;
                            var var152: Float;
                            var152 = (rseed2.seed * 16807.0) % 2147483647.0;
                            rseed2.seed = var152;
                            n = ((Std.int(var152) & 1073741823) : Int) % 2;
                        } else {
                            var rseed3: Rand;
                            rseed3 = this.rseed;
                            var var163: Float;
                            var163 = (rseed3.seed * 16807.0) % 2147483647.0;
                            rseed3.seed = var163;
                            n = ((Std.int(var163) & 1073741823) : Int) % 3;
                        }
                    }
                    total += n;
                    i = 0;
                    while (i < n) {
                        i++;
                        var rseed4: Rand;
                        rseed4 = this.rseed;
                        var pfLeft: Int;
                        pfLeft = pf.left;
                        var var174: Int;
                        var174 = pf.left + pf.wid - 1;
                        var seed2: Float;
                        seed2 = rseed4.seed;
                        var var179: Float;
                        var179 = (rseed4.seed * 16807.0) % 2147483647.0;
                        rseed4.seed = var179;
                        new Rat(this.level, pfLeft + ((Std.int(var179) & 1073741823) : Int) % ((var174 - pfLeft + 1) : Int), pf.walkY);
                    }
                }
            }
        }
        if (total > 0) {
            var var189: Null<Int> = 11324077;
            if (var189 == null) {
                var189 = 16777215;
            }
            CritterGen.LAST_LOG.push(cast { str: Std.string(total + " rats"), c: cast(var189, Int) });
        }
        this.rseed = new Rand(Std.random(99999));
        total = 0;
        for (r in rooms) {
            if (r.flags.value & 8 != 0 && r.flags.value & 1024 == 0) {
                var all: Array<Platform>;
                all = this.level.map.getRoomPlatforms(r.id, true);
                var rseed5: Rand;
                rseed5 = this.rseed;
                var var229: Float;
                var229 = (rseed5.seed * 16807.0) % 2147483647.0;
                rseed5.seed = var229;
                var pfCount: Int;
                pfCount = ((Std.int(var229) & 1073741823) : Int) % 4;
                while (pfCount > 0) {
                    if (all.length <= 0) {
                        break;
                    }
                    pf = this.rseed.arraySplice((cast all : Array<Dynamic>));
                    var levelMap6: LevelMap;
                    levelMap6 = this.level.map;
                    var var245: Int;
                    var245 = pf.left + pf.walkY * levelMap6.wid;
                    var var248: Bool;
                    if (var245 >= levelMap6.fastSpots.length) {
                        var248 = false;
                    } else {
                        var var251: SpotFlags;
                        var251 = levelMap6.fastSpots[var245];
                        if (var251 != null) {
                            var var255: Int;
                            if (31 < 5) {
                                var255 = var251.high;
                            } else {
                                var255 = var251.low;
                            }
                            var248 = var255 & 1 << 5 != 0;
                        } else {
                            var248 = false;
                        }
                    }
                    var var279: Bool;
                    if (!var248) {
                        var levelMap7: LevelMap;
                        levelMap7 = this.level.map;
                        var pfLeft3: Int;
                        pfLeft3 = pf.left;
                        var pfCollY2: Int;
                        pfCollY2 = pf.collY;
                        if (pfLeft3 >= 0 && pfLeft3 < levelMap7.wid && pfCollY2 >= 0 && pfCollY2 < levelMap7.hei) {
                            var279 = levelMap7.collisions[pfLeft3 + pfCollY2 * levelMap7.wid] & 32 != 0;
                        } else {
                            var279 = false;
                        }
                    } else {
                        var279 = true;
                    }
                    if (var279) {
                        continue;
                    }
                    var levelMap8: LevelMap;
                    levelMap8 = this.level.map;
                    var var287: Int;
                    var287 = pf.left + pf.walkY * levelMap8.wid;
                    var var290: Bool;
                    if (var287 >= levelMap8.fastSpots.length) {
                        var290 = false;
                    } else {
                        var var293: SpotFlags;
                        var293 = levelMap8.fastSpots[var287];
                        if (var293 != null) {
                            var var297: Int;
                            if (31 < 23) {
                                var297 = var293.high;
                            } else {
                                var297 = var293.low;
                            }
                            var290 = var297 & 1 << 23 != 0;
                        } else {
                            var290 = false;
                        }
                    }
                    if (var290) {
                        continue;
                    }
                    if (pf.wid <= 6) {
                        var rseed6: Rand;
                        rseed6 = this.rseed;
                        var var308: Float;
                        var308 = (rseed6.seed * 16807.0) % 2147483647.0;
                        rseed6.seed = var308;
                        n = 2 + ((Std.int(var308) & 1073741823) : Int) % 5;
                    } else {
                        if (pf.wid <= 10) {
                            var rseed7: Rand;
                            rseed7 = this.rseed;
                            var var323: Float;
                            var323 = (rseed7.seed * 16807.0) % 2147483647.0;
                            rseed7.seed = var323;
                            n = 5 + ((Std.int(var323) & 1073741823) : Int) % 4;
                        } else {
                            var rseed8: Rand;
                            rseed8 = this.rseed;
                            var var336: Float;
                            var336 = (rseed8.seed * 16807.0) % 2147483647.0;
                            rseed8.seed = var336;
                            n = 10 + ((Std.int(var336) & 1073741823) : Int) % 6;
                        }
                    }
                    total += n;
                    i = 0;
                    while (i < n) {
                        i++;
                        var rseed9: Rand;
                        rseed9 = this.rseed;
                        var pfLeft4: Int;
                        pfLeft4 = pf.left;
                        var var352: Int;
                        var352 = pf.left + pf.wid - 1;
                        var seed3: Float;
                        seed3 = rseed9.seed;
                        var var357: Float;
                        var357 = (rseed9.seed * 16807.0) % 2147483647.0;
                        rseed9.seed = var357;
                        new Crow(this.level, pfLeft4 + ((Std.int(var357) & 1073741823) : Int) % ((var352 - pfLeft4 + 1) : Int), pf.walkY);
                    }
                    pfCount--;
                }
            }
        }
        if (total > 0) {
            var var369: Null<Int> = 15249550;
            if (var369 == null) {
                var369 = 16777215;
            }
            CritterGen.LAST_LOG.push(cast { str: Std.string(total + " crows"), c: cast(var369, Int) });
        }
        this.rseed = new Rand(Std.random(99999));
        total = 0;
        var var390: Float = rooms.length * 0.2;
        var var396: Int = Std.int((var390 > 0.0 ? var390 + 0.5 : (var390 < 0.0 ? var390 - 0.5 : 0.0)));
        var rseed10: Rand = this.rseed;
        var var402: Float = (rseed10.seed * 16807.0) % 2147483647.0;
        rseed10.seed = var402;
        var nests: Int = var396 + -1 + ((Std.int(var402) & 1073741823) : Int) % 3;
        var totalNests: Int = nests;
        if (nests > 0) {
            var var412: Null<Int> = 9799123;
            if (var412 == null) {
                var412 = 16777215;
            }
            CritterGen.LAST_LOG.push(cast { str: Std.string(nests + " bat nest(s)"), c: cast(var412, Int) });
            var spots: Array<Dynamic> = this.level.map.getSpots(11).copy();
            while (nests > 0) {
                if (spots.length <= 0) {
                    break;
                }
                var pt: tool.CPoint;
                pt = this.rseed.arraySplice((cast spots : Array<Dynamic>));
                var ptCx: Int;
                ptCx = pt.cx;
                var ptCy: Int;
                ptCy = pt.cy;
                var levelMap9: LevelMap;
                levelMap9 = this.level.map;
                var var457: Bool;
                if (ptCx >= 0 && ptCx < levelMap9.wid && ptCy >= 0 && ptCy < levelMap9.hei) {
                    var457 = levelMap9.collisions[ptCx + ptCy * levelMap9.wid] & 1 != 0;
                } else {
                    var457 = true;
                }
                var h: Int;
                if (var457) {
                    h = -1;
                } else {
                    var var459: Int;
                    var459 = 1;
                    while (true) {
                        var levelMap10: LevelMap;
                        levelMap10 = this.level.map;
                        var var480: Bool;
                        if (ptCx >= 0 && ptCx < levelMap10.wid && ptCy - var459 >= 0 && ptCy - var459 < levelMap10.hei) {
                            var480 = levelMap10.collisions[ptCx + (ptCy - var459) * levelMap10.wid] & 1 != 0;
                        } else {
                            var480 = true;
                        }
                        if (var480 || var459 >= 10) {
                            break;
                        }
                        var459++;
                    }
                    h = (var459 >= 10 ? -1 : var459);
                }
                var var504: Bool;
                if (h > 0) {
                    var levelMap11: LevelMap;
                    levelMap11 = this.level.map;
                    var504 = levelMap11.collisions[pt.cx + (pt.cy - h + 1) * levelMap11.wid] & 8 != 0;
                } else {
                    var504 = true;
                }
                if (var504) {
                    continue;
                }
                var levelMap12: LevelMap;
                levelMap12 = this.level.map;
                var var515: Int;
                var515 = pt.cx + (pt.cy - h + 1) * levelMap12.wid;
                var var518: Bool;
                if (var515 >= levelMap12.fastSpots.length) {
                    var518 = false;
                } else {
                    var var521: SpotFlags;
                    var521 = levelMap12.fastSpots[var515];
                    if (var521 != null) {
                        var var525: Int;
                        if (31 < 23) {
                            var525 = var521.high;
                        } else {
                            var525 = var521.low;
                        }
                        var518 = var525 & 1 << 23 != 0;
                    } else {
                        var518 = false;
                    }
                }
                if (var518) {
                    continue;
                }
                var r1: Int;
                r1 = 7;
                var var532: Array<h2d.col.IPoint>;
                var532 = ([] : Array<h2d.col.IPoint>);
                for (var60 in Bresenham.getDisc(pt.cx, pt.cy - h + 1, r1)) {
                    var levelMap2: LevelMap;
                    levelMap2 = this.level.map;
                    var x2: Int;
                    x2 = var60.x;
                    var var547: Int;
                    var547 = var60.y - 1;
                    var var583: Bool;
                    if (x2 < 0 || x2 >= levelMap2.wid || var547 < 0 || var547 >= levelMap2.hei || levelMap2.collisions[x2 + var547 * levelMap2.wid] & 1 != 0) {
                        var levelMap3: LevelMap;
                        levelMap3 = this.level.map;
                        var x3: Int;
                        x3 = var60.x;
                        var y2: Int;
                        y2 = var60.y;
                        var583 = !(x3 < 0 || x3 >= levelMap3.wid || y2 < 0 || y2 >= levelMap3.hei || levelMap3.collisions[x3 + y2 * levelMap3.wid] & 1 != 0);
                    } else {
                        var583 = false;
                    }
                    var var64: Bool;
                    if (var583) {
                        var levelMap13: LevelMap;
                        levelMap13 = this.level.map;
                        var64 = levelMap13.collisions[var60.x + (var60.y - 1) * levelMap13.wid] & 8 == 0;
                    } else {
                        var64 = false;
                    }
                    var var624: Bool;
                    if (var64) {
                        var levelMap14: LevelMap;
                        levelMap14 = this.level.map;
                        var x4: Int;
                        x4 = var60.x;
                        var var607: Int;
                        var607 = var60.y - 1;
                        var624 = !(x4 >= 0 && x4 < levelMap14.wid && var607 >= 0 && var607 < levelMap14.hei && levelMap14.collisions[x4 + var607 * levelMap14.wid] & 32 != 0);
                    } else {
                        var624 = false;
                    }
                    if (var624) {
                        var532.push(var60);
                    }
                }
                var pts: Array<h2d.col.IPoint>;
                pts = var532;
                if (pts.length == 0) {
                    continue;
                }
                var rseed11: Rand;
                rseed11 = this.rseed;
                var seed4: Float;
                seed4 = rseed11.seed;
                var var632: Float;
                var632 = (rseed11.seed * 16807.0) % 2147483647.0;
                rseed11.seed = var632;
                n = 20 + ((Std.int(var632) & 1073741823) : Int) % 6;
                var var640: Null<Int>;
                var640 = 9799123;
                if (var640 == null) {
                    var640 = 16777215;
                }
                var var59: Array<{ var c: Int; var str: String; }>;
                var59 = cast CritterGen.LAST_LOG;
                var var659: String;
                var659 = 'Added nest around ${pt.cx},${pt.cy} n=';
                var var663: String;
                var663 = Std.string(n);
                var var664: String;
                var664 = var659 + var663;
                var string2: String;
                string2 = Std.string(var664);
                var59.push({ str: string2, c: cast(var640, Int) });
                i = 0;
                while (i < n) {
                    i++;
                    var pt1: h2d.col.IPoint;
                    pt1 = this.rseed.arrayPick((cast pts : Array<Dynamic>));
                    new Bat(this.level, pt1.x, pt1.y);
                }
                total += n;
                nests--;
            }
            if (nests > 0) {
                var var677: Null<Int>;
                var677 = 16711680;
                if (var677 == null) {
                    var677 = 16777215;
                }
                CritterGen.LAST_LOG.push(cast { str: Std.string("ERROR: no room for " + (totalNests - nests) + " nest(s)"), c: cast(var677, Int) });
            }
        }
        if (total > 0) {
            var var696: Null<Int> = 9799123;
            if (var696 == null) {
                var696 = 16777215;
            }
            CritterGen.LAST_LOG.push(cast { str: Std.string(" -> " + total + " bats"), c: cast(var696, Int) });
        }
        CritterGen.LAST_LOG.push(cast { str: "Done.", c: 16777215 });
    }
}

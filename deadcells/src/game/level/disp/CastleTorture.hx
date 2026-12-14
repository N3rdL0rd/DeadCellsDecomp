// This file has been completely decompiled.
package level.disp;

import level.LevelMap;
import level.Room;
import libs.Rand;
import level.disp.Castle;

class CastleTorture extends Castle {
    public function new(p: pr.Level, m: LevelMap, biome: String) {
        super(p, m, biome);
        this.fxTorch = "fxTorchRed";
    }

    public override function decorateRoom(r: Room): Void {
        var var75: Int;
        var lmap2: LevelMap;
        var var81: Int;
        var lmap3: LevelMap;
        var var96: Int;
        var var29: Bool;
        var lmap4: LevelMap;
        var var113: Int;
        var var30: Bool;
        var px: Int;
        var py: Int;
        var cMaxHei: Int;
        var pMaxHei: Int;
        var lmap5: LevelMap;
        var var125: Int;
        var var134: Int;
        var rng2: Rand;
        var var144: Float;
        var count: Int;
        var i: Int;
        var rng3: Rand;
        var var156: Float;
        var seed2: Float;
        var var160: Float;
        var hei: Int;
        var rng4: Rand;
        var seed3: Float;
        var var174: Float;
        super.decorateRoom(r);
        if (this.landmarksActivated) {
            var landmarkRoomMinX: Int = -1;
            var landmarkRoomMaxX: Int = -1;
            var landmarkRoomMinY: Int = -1;
            var landmarkRoomMaxY: Int = -1;
            var landmarkX: Int = -1;
            var landmarkY: Int = -1;
            for (m in r.getMarkersOfType("CustomDeco")) {
                if (m.customId == "LandmarkTorture") {
                    landmarkRoomMinX = r.x;
                    landmarkRoomMaxX = r.x + r.wid;
                    landmarkRoomMinY = r.y;
                    landmarkRoomMaxY = r.y + r.hei;
                    landmarkX = r.x + m.cx;
                    landmarkY = r.y + m.cy;
                }
            }
            var var74: Int = r.x + r.wid;
            for (x in r.x...var74) {
                var75 = r.y + r.hei;
                for (y in r.y...var75) {
                    lmap2 = this.lmap;
                    if (x >= 0 && x < lmap2.wid && y >= 0 && y < lmap2.hei) {
                        var81 = lmap2.decoGrid[x + y * lmap2.wid];
                    } else {
                        var81 = 0;
                    }
                    if (var81 & 4194304 != 0) {
                        lmap3 = this.lmap;
                        if (x >= 0 && x < lmap3.wid && y >= 0 && y < lmap3.hei) {
                            var96 = lmap3.decoGrid[x + y * lmap3.wid];
                        } else {
                            var96 = 0;
                        }
                        var29 = var96 & 4096 == 0;
                    } else {
                        var29 = false;
                    }
                    if (var29) {
                        lmap4 = this.lmap;
                        if (x >= 0 && x < lmap4.wid && y >= 0 && y < lmap4.hei) {
                            var113 = lmap4.decoGrid[x + y * lmap4.wid];
                        } else {
                            var113 = 0;
                        }
                        var30 = var113 & 2 == 0;
                    } else {
                        var30 = false;
                    }
                    if (var30) {
                        px = x * 24;
                        py = y * 24;
                        cMaxHei = this.lmap.getGroundY(x, y) - y;
                        pMaxHei = cMaxHei * 24;
                        lmap5 = this.lmap;
                        var125 = y + (cMaxHei >> 1);
                        if (x >= 0 && x < lmap5.wid && y + (cMaxHei >> 1) >= 0 && y + (cMaxHei >> 1) < lmap5.hei) {
                            var134 = lmap5.decoGrid[x + var125 * lmap5.wid];
                        } else {
                            var134 = 0;
                        }
                        if (var134 & 2 != 0 || cMaxHei < 5) {
                            continue;
                        }
                        rng2 = this.rng;
                        var144 = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var144;
                        count = 1 + ((Std.int(var144) & 1073741823) : Int) % (((y >= landmarkRoomMinY && landmarkRoomMaxY >= y && x >= landmarkRoomMinX && landmarkRoomMaxX >= x ? 3 : 1) - 1 + 1) : Int);
                        i = 0;
                        while (i < count) {
                            i++;
                            rng3 = this.rng;
                            var156 = pMaxHei * 0.25;
                            seed2 = rng3.seed;
                            var160 = (rng3.seed * 16807.0) % 2147483647.0;
                            rng3.seed = var160;
                            hei = Std.int(var156 + ((Std.int(var160) & 1073741823) : Int) % 10007 / 10007.0 * (pMaxHei * 0.75 - var156));
                            rng4 = this.rng;
                            seed3 = rng4.seed;
                            var174 = (rng4.seed * 16807.0) % 2147483647.0;
                            rng4.seed = var174;
                            (new en.deco.DeadCorpse(this.level, px + (-12.0 + ((Std.int(var174) & 1073741823) : Int) % 10007 / 10007.0 * 24.0), py + hei)).init();
                        }
                    }
                }
            }
            if (landmarkX != -1) {
                (new en.deco.PipeFall(this.level, landmarkX + 2, landmarkY + 8, 5, true)).init();
            }
        }
    }

    public override function getFloorJunkNames(): String {
        return "tortureFloorJunk";
    }

    public override function getWallJunkNames(): String {
        return "tortureWallJunk";
    }
}

// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoFlags;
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
        super.decorateRoom(r);
        if (this.landmarksActivated) {
            var landmarkRoomMinX: Int = -1;
            var landmarkRoomMaxX: Int = -1;
            var landmarkRoomMinY: Int = -1;
            var landmarkRoomMaxY: Int = -1;
            var landmarkX: Int = -1;
            var landmarkY: Int = -1;
            var hei: Int;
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
            var n: Int = r.x + r.wid;
            for (x in r.x...n) {
                var n2: Int = r.y + r.hei;
                for (y in r.y...n2) {
                    var lmap2: LevelMap = this.lmap;
                    var decoGrid: Int = (x >= 0 && x < lmap2.wid && y >= 0 && y < lmap2.hei ? lmap2.decoGrid[x + y * lmap2.wid] : 0);
                    var flag: Bool;
                    if (DecoFlags.has(decoGrid, Ceiling)) {
                        var lmap3: LevelMap = this.lmap;
                        var decoGrid2: Int = (x >= 0 && x < lmap3.wid && y >= 0 && y < lmap3.hei ? lmap3.decoGrid[x + y * lmap3.wid] : 0);
                        flag = !DecoFlags.has(decoGrid2, UnderOneWay);
                    } else {
                        flag = false;
                    }
                    var flag2: Bool;
                    if (flag) {
                        var lmap4: LevelMap = this.lmap;
                        var decoGrid3: Int = (x >= 0 && x < lmap4.wid && y >= 0 && y < lmap4.hei ? lmap4.decoGrid[x + y * lmap4.wid] : 0);
                        flag2 = !DecoFlags.has(decoGrid3, NoDeco);
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        var px: Int = x * 24;
                        var py: Int = y * 24;
                        var cMaxHei: Int = this.lmap.getGroundY(x, y) - y;
                        var pMaxHei: Int = cMaxHei * 24;
                        var lmap5: LevelMap = this.lmap;
                        var n3: Int = y + (cMaxHei >> 1);
                        var decoGrid4: Int = (x >= 0 && x < lmap5.wid && y + (cMaxHei >> 1) >= 0 && y + (cMaxHei >> 1) < lmap5.hei ? lmap5.decoGrid[x + n3 * lmap5.wid] : 0);
                        if (DecoFlags.has(decoGrid4, NoDeco) || cMaxHei < 5) {
                            continue;
                        }
                        var rng2: Rand = this.rng;
                        var seed: Float;
                        seed = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = seed;
                        var count: Int = 1 + ((Std.int(seed) & 1073741823) : Int) % (((y >= landmarkRoomMinY
                            && landmarkRoomMaxY >= y
                            && x >= landmarkRoomMinX
                            && landmarkRoomMaxX >= x ? 3 : 1) - 1 + 1) : Int);
                        var i: Int = 0;
                        while (i < count) {
                            i++;
                            var rng3: Rand = this.rng;
                            var value: Float = pMaxHei * 0.25;
                            var seed2: Float = rng3.seed;
                            var seed4: Float = (rng3.seed * 16807.0) % 2147483647.0;
                            rng3.seed = seed4;
                            hei = Std.int(value + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (pMaxHei * 0.75 - value));
                            var rng4: Rand = this.rng;
                            var seed3: Float = rng4.seed;
                            var seed5: Float = (rng4.seed * 16807.0) % 2147483647.0;
                            rng4.seed = seed5;
                            (new en.deco.DeadCorpse(this.level, px + (-12.0 + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * 24.0), py + hei)).init();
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

// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.disp.Astrolab;
import libs.heaps.StaticGeometryGroup;

class Observatory extends Astrolab {
    public var curBiome: Int;

    public function new(p: pr.Level, map: LevelMap) {
        super(p, map);
        Assets.loadAtlas(DynamicLoadAtlas.FxCollector);
        this.curBiome = 0;
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        var m: Marker = null;
        var var7: Int;
        var var32: Float;
        for (m_it in r.getMarkersOfType("CustomSpot")) {
            m = m_it;
            var var6: Int;
            var6 = m.customId.indexOf("spawnMob", null);
            if (var6 != -1) {
                var level2: pr.Level;
                level2 = this.level;
                var6 = r.x;
                var6 = r.x + m.cx;
                var7 = r.y;
                (new en.deco.CollectorAddDoor(level2, var6, r.y + m.cy)).init();
            }
            var6 = m.customId.indexOf("battleZone4", null);
            if (var6 != -1) {
                var6 = r.x;
                var6 = r.x + m.cx;
                var7 = r.y;
                var7 = r.y + m.cy;
                var7 += m.height;
                var7 -= 1;
                super.addTile(this.groupBackWalls, "testObservatory_b", var6, var7, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                var6 = r.x;
                var6 = r.x + m.cx;
                var6 -= 1;
                var7 = r.y;
                var7 = r.y + m.cy;
                var7 += m.height;
                var7 -= 1;
                var7 -= 10;
                super.addTile(this.groupFrontWalls, "stoneObservatory", var6, var7, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                var groupMainProps2: StaticGeometryGroup;
                groupMainProps2 = this.groupMainProps;
                var tile: h2d.Tile;
                tile = this.level.slib.getTile("telescopeObservatory", 0, 0.0, 1.0, null);
                var7 = r.x;
                var7 = r.x + m.cx;
                var7 -= 2;
                var32 = var7;
                var7 = Std.int(var32);
                var7 *= 24;
                var var33: Float;
                var33 = r.y + m.cy + m.height;
                var var37: Float;
                var37 = var7;
                super.addPixelTile(groupMainProps2, tile, var37, Std.int(var33) * 24 - 1, null, null, null, null, null, null);
                super.addTile(this.groupBackWalls, "posterObservatory", r.x + m.cx + m.width - 2, r.y + m.cy + m.height - 3, cast 1, cast 1, cast 1, cast 1, null, null, null, null, null, null);
            }
        }
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "alcoveMagic") {
                var7 = r.x;
                super.addTile(this.groupBackWallProps, "alcoveMagic", r.x + m.cx, r.y + m.cy, 0.0, 0.0, 0.0, 0.0, 262144, null, null, null, null, null);
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var42: DecoFlag;
                var42 = DecoFlag.BgWallHole;
                var7 = r.x;
                var7 = r.x + m.cx;
                var var181: Int;
                var181 = r.y + m.cy;
                var mWidth: Int;
                mWidth = m.width;
                var mHeight: Int;
                mHeight = m.height;
                for (var44 in 0...mHeight) {
                    for (var47 in 0...mWidth) {
                        var var185: Int;
                        var185 = var7 + var47 + (var181 + var44) * lmap2.wid;
                        var decoGrid2: Array<Int>;
                        decoGrid2 = lmap2.decoGrid;
                        var var188: Int;
                        var188 = 1 << Type.enumIndex(var42);
                        var varrmw0: Int;
                        varrmw0 = decoGrid2[var185];
                        decoGrid2[var185] = varrmw0 | var188;
                    }
                }
            } else {
                if (m.customId == "alcoveCacA") {
                    var7 = r.x;
                    super.addTile(this.groupBackWallProps, "alcoveCac_a", r.x + m.cx, r.y + m.cy, cast 0, 1.0, cast 0, 1.0, 262144, null, null, null, null, null);
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var219: DecoFlag;
                    var219 = DecoFlag.BgWallHole;
                    var7 = r.x;
                    var7 = r.x + m.cx;
                    var7 += 1;
                    var var226: Int;
                    var226 = r.y + m.cy - 7;
                    for (var229 in 0...8) {
                        for (var232 in 0...6) {
                            var var237: Int;
                            var237 = var7 + var232 + (var226 + var229) * lmap3.wid;
                            var decoGrid3: Array<Int>;
                            decoGrid3 = lmap3.decoGrid;
                            var var241: Int;
                            var241 = 1 << Type.enumIndex(var219);
                            var varrmw0: Int;
                            varrmw0 = decoGrid3[var237];
                            decoGrid3[var237] = varrmw0 | var241;
                        }
                    }
                } else {
                    if (m.customId == "alcoveCacB") {
                        var7 = r.x;
                        super.addTile(this.groupBackWallProps, "alcoveCac_b", r.x + m.cx, r.y + m.cy, cast 0, 1.0, cast 0, 1.0, 262144, null, null, null, null, null);
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        var var275: DecoFlag;
                        var275 = DecoFlag.BgWallHole;
                        var7 = r.x;
                        var7 = r.x + m.cx;
                        var7 += 1;
                        var var282: Int;
                        var282 = r.y + m.cy - 10;
                        for (var285 in 0...11) {
                            for (var288 in 0...6) {
                                var var293: Int;
                                var293 = var7 + var288 + (var282 + var285) * lmap4.wid;
                                var decoGrid4: Array<Int>;
                                decoGrid4 = lmap4.decoGrid;
                                var var297: Int;
                                var297 = 1 << Type.enumIndex(var275);
                                var varrmw0: Int;
                                varrmw0 = decoGrid4[var293];
                                decoGrid4[var293] = varrmw0 | var297;
                            }
                        }
                    } else {
                        if (m.customId == "alcoveCacC") {
                            var7 = r.x;
                            super.addTile(this.groupBackWallProps, "alcoveCac_c", r.x + m.cx, r.y + m.cy, cast 0, 1.0, cast 0, 1.0, 262144, null, null, null, null, null);
                            var lmap5: LevelMap;
                            lmap5 = this.lmap;
                            var var331: DecoFlag;
                            var331 = DecoFlag.BgWallHole;
                            var7 = r.x;
                            var7 = r.x + m.cx;
                            var7 += 1;
                            var var338: Int;
                            var338 = r.y + m.cy - 7;
                            for (var341 in 0...8) {
                                for (var344 in 0...6) {
                                    var var349: Int;
                                    var349 = var7 + var344 + (var338 + var341) * lmap5.wid;
                                    var decoGrid5: Array<Int>;
                                    decoGrid5 = lmap5.decoGrid;
                                    var var353: Int;
                                    var353 = 1 << Type.enumIndex(var331);
                                    var varrmw0: Int;
                                    varrmw0 = decoGrid5[var349];
                                    decoGrid5[var349] = varrmw0 | var353;
                                }
                            }
                        } else {
                            if (m.customId == "alcoveMonster") {
                                var7 = r.x;
                                super.addTile(this.groupBackWallProps, "alcoveMonster", r.x + m.cx, r.y + m.cy, 0.5, 1.0, 0.5, 1.0, 262144, null, null, null, null, null);
                                var lmap6: LevelMap;
                                lmap6 = this.lmap;
                                var var385: DecoFlag;
                                var385 = DecoFlag.BgWallHole;
                                var7 = r.x;
                                var7 = r.x + m.cx;
                                var7 -= 5;
                                var var392: Int;
                                var392 = r.y + m.cy - 10;
                                for (var395 in 0...11) {
                                    for (var398 in 0...11) {
                                        var var403: Int;
                                        var403 = var7 + var398 + (var392 + var395) * lmap6.wid;
                                        var decoGrid6: Array<Int>;
                                        decoGrid6 = lmap6.decoGrid;
                                        var var407: Int;
                                        var407 = 1 << Type.enumIndex(var385);
                                        var varrmw0: Int;
                                        varrmw0 = decoGrid6[var403];
                                        decoGrid6[var403] = varrmw0 | var407;
                                    }
                                }
                            } else {
                                if (m.customId == "observatoryAlcoveCure") {
                                    var7 = r.x;
                                    super.addTile(this.groupBackWallProps, "alcoveCure", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, cast 0, 262144, null, null, null, null, null);
                                    var lmap7: LevelMap;
                                    lmap7 = this.lmap;
                                    var var443: DecoFlag;
                                    var443 = DecoFlag.BgWallHole;
                                    var7 = r.x;
                                    var7 = r.x + m.cx;
                                    var var447: Int;
                                    var447 = r.y + m.cy;
                                    for (var450 in 0...12) {
                                        for (var453 in 0...12) {
                                            var var458: Int;
                                            var458 = var7 + var453 + (var447 + var450) * lmap7.wid;
                                            var decoGrid7: Array<Int>;
                                            decoGrid7 = lmap7.decoGrid;
                                            var var462: Int;
                                            var462 = 1 << Type.enumIndex(var443);
                                            var varrmw0: Int;
                                            varrmw0 = decoGrid7[var458];
                                            decoGrid7[var458] = varrmw0 | var462;
                                        }
                                    }
                                } else {
                                    var t: h2d.Tile;
                                    if (m.customId == "observatoryArcLeft") {
                                        t = this.level.slib.getTile("observatoryArc");
                                        var7 = r.x;
                                        var7 = r.x + m.cx;
                                        var7 *= 24;
                                        var32 = var7;
                                        var7 = Std.int(var32);
                                        super.addPixelTile(this.groupFrontWalls, t, var7, Std.int((r.y + m.cy) * 24), null, null, null, null, null, null);
                                    } else {
                                        if (m.customId == "observatoryArcRight") {
                                            t = this.level.slib.getTile("observatoryArc", 1, cast 1, cast 0, null);
                                            super.addPixelTile(this.groupFrontWalls, t, Std.int((r.x + m.cx + 1) * 24), Std.int((r.y + m.cy) * 24), null, null, null, null, null, null);
                                        } else {
                                            if (m.customId == "observatoryFence") {
                                                super.addTile(this.groupBackWallProps, "observatoryFence", r.x + m.cx, r.y + m.cy, cast 0, 1.0, cast 0, 1.0, null, null, null, null, null, null);
                                            } else {
                                                if (m.customId == "observatoryFence_start") {
                                                    super.addTile(this.groupBackWallProps, "observatoryFence_start", r.x + m.cx, r.y + m.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                                                } else {
                                                    if (m.customId == "observatoryFence_end") {
                                                        super.addTile(this.groupBackWallProps, "observatoryFence_end", r.x + m.cx, r.y + m.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                                                    } else {
                                                        if (m.customId != "elevatorTile" && m.customId != "elevatorTop" && m.customId != "elevatorBot") {
                                                            if (m.customId == "alchemyDesk") {
                                                                super.addTile(this.groupMainProps, "alchemyDesk", r.x + m.cx, r.y + m.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                                                            } else {
                                                                if (m.customId == "torchEntrance") {
                                                                    super.addTorch((r.x + m.cx + 0.5) * 24.0, (r.y + m.cy) * 24, this.level.slib.getTileRandom("torchBack", 0.5, 0.33, this.rng.random, null), false);
                                                                } else {
                                                                    if (m.customId == "alcoveStart") {
                                                                        super.addTile(this.groupBackWallProps, "alcoveStart", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, cast 0, 262144, null, null, null, null, null);
                                                                        var lmap8: LevelMap;
                                                                        lmap8 = this.lmap;
                                                                        var var736: DecoFlag;
                                                                        var736 = DecoFlag.BgWallHole;
                                                                        var var739: Int;
                                                                        var739 = r.x + m.cx;
                                                                        var var742: Int;
                                                                        var742 = r.y + m.cy;
                                                                        for (var745 in 0...12) {
                                                                            for (var748 in 0...12) {
                                                                                var var753: Int;
                                                                                var753 = var739 + var748 + (var742 + var745) * lmap8.wid;
                                                                                var decoGrid8: Array<Int>;
                                                                                decoGrid8 = lmap8.decoGrid;
                                                                                var var757: Int;
                                                                                var757 = 1 << Type.enumIndex(var736);
                                                                                var varrmw0: Int;
                                                                                varrmw0 = decoGrid8[var753];
                                                                                decoGrid8[var753] = varrmw0 | var757;
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            super.addTile(this.groupBackWallProps, m.customId, r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxCollector);
    }
}

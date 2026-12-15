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
        var var6: Int;
        var level2: pr.Level;
        var var7: Int;
        var groupMainProps2: StaticGeometryGroup;
        var tile: h2d.Tile;
        var var32: Float;
        var var33: Float;
        var var37: Float;
        var lmap2: LevelMap;
        var var42: DecoFlag;
        var var181: Int;
        var mWidth: Int;
        var mHeight: Int;
        var var185: Int;
        var decoGrid2: Array<Int>;
        var var188: Int;
        var lmap3: LevelMap;
        var var219: DecoFlag;
        var var226: Int;
        var var237: Int;
        var decoGrid3: Array<Int>;
        var var241: Int;
        var lmap4: LevelMap;
        var var275: DecoFlag;
        var var282: Int;
        var var293: Int;
        var decoGrid4: Array<Int>;
        var var297: Int;
        var lmap5: LevelMap;
        var var331: DecoFlag;
        var var338: Int;
        var var349: Int;
        var decoGrid5: Array<Int>;
        var var353: Int;
        var lmap6: LevelMap;
        var var385: DecoFlag;
        var var392: Int;
        var var403: Int;
        var decoGrid6: Array<Int>;
        var var407: Int;
        var lmap7: LevelMap;
        var var443: DecoFlag;
        var var447: Int;
        var var458: Int;
        var decoGrid7: Array<Int>;
        var var462: Int;
        var t: h2d.Tile;
        var lmap8: LevelMap;
        var var736: DecoFlag;
        var var739: Int;
        var var742: Int;
        var var753: Int;
        var decoGrid8: Array<Int>;
        var var757: Int;
        super.decorateRoom(r);
        var m: Marker = null;
        for (m_it in r.getMarkersOfType("CustomSpot")) {
            m = m_it;
            var6 = m.customId.indexOf("spawnMob", null);
            if (var6 != -1) {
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
                groupMainProps2 = this.groupMainProps;
                tile = this.level.slib.getTile("telescopeObservatory", 0, 0.0, 1.0, null);
                var7 = r.x;
                var7 = r.x + m.cx;
                var7 -= 2;
                var32 = var7;
                var7 = Std.int(var32);
                var7 *= 24;
                var33 = r.y + m.cy + m.height;
                var37 = var7;
                super.addPixelTile(groupMainProps2, tile, var37, Std.int(var33) * 24 - 1, null, null, null, null, null, null);
                super.addTile(this.groupBackWalls, "posterObservatory", r.x + m.cx + m.width - 2, r.y + m.cy + m.height - 3, cast 1, cast 1, cast 1, cast 1, null, null, null, null, null, null);
            }
        }
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "alcoveMagic") {
                var7 = r.x;
                super.addTile(this.groupBackWallProps, "alcoveMagic", r.x + m.cx, r.y + m.cy, 0.0, 0.0, 0.0, 0.0, 262144, null, null, null, null, null);
                lmap2 = this.lmap;
                var42 = DecoFlag.BgWallHole;
                var7 = r.x;
                var7 = r.x + m.cx;
                var181 = r.y + m.cy;
                mWidth = m.width;
                mHeight = m.height;
                for (var44 in 0...mHeight) {
                    for (var47 in 0...mWidth) {
                        var185 = var7 + var47 + (var181 + var44) * lmap2.wid;
                        decoGrid2 = lmap2.decoGrid;
                        var188 = 1 << Type.enumIndex(var42);
                        decoGrid2[var185] = decoGrid2[var185] | var188;
                    }
                }
            } else {
                if (m.customId == "alcoveCacA") {
                    var7 = r.x;
                    super.addTile(this.groupBackWallProps, "alcoveCac_a", r.x + m.cx, r.y + m.cy, cast 0, 1.0, cast 0, 1.0, 262144, null, null, null, null, null);
                    lmap3 = this.lmap;
                    var219 = DecoFlag.BgWallHole;
                    var7 = r.x;
                    var7 = r.x + m.cx;
                    var7 += 1;
                    var226 = r.y + m.cy - 7;
                    for (var229 in 0...8) {
                        for (var232 in 0...6) {
                            var237 = var7 + var232 + (var226 + var229) * lmap3.wid;
                            decoGrid3 = lmap3.decoGrid;
                            var241 = 1 << Type.enumIndex(var219);
                            decoGrid3[var237] = decoGrid3[var237] | var241;
                        }
                    }
                } else {
                    if (m.customId == "alcoveCacB") {
                        var7 = r.x;
                        super.addTile(this.groupBackWallProps, "alcoveCac_b", r.x + m.cx, r.y + m.cy, cast 0, 1.0, cast 0, 1.0, 262144, null, null, null, null, null);
                        lmap4 = this.lmap;
                        var275 = DecoFlag.BgWallHole;
                        var7 = r.x;
                        var7 = r.x + m.cx;
                        var7 += 1;
                        var282 = r.y + m.cy - 10;
                        for (var285 in 0...11) {
                            for (var288 in 0...6) {
                                var293 = var7 + var288 + (var282 + var285) * lmap4.wid;
                                decoGrid4 = lmap4.decoGrid;
                                var297 = 1 << Type.enumIndex(var275);
                                decoGrid4[var293] = decoGrid4[var293] | var297;
                            }
                        }
                    } else {
                        if (m.customId == "alcoveCacC") {
                            var7 = r.x;
                            super.addTile(this.groupBackWallProps, "alcoveCac_c", r.x + m.cx, r.y + m.cy, cast 0, 1.0, cast 0, 1.0, 262144, null, null, null, null, null);
                            lmap5 = this.lmap;
                            var331 = DecoFlag.BgWallHole;
                            var7 = r.x;
                            var7 = r.x + m.cx;
                            var7 += 1;
                            var338 = r.y + m.cy - 7;
                            for (var341 in 0...8) {
                                for (var344 in 0...6) {
                                    var349 = var7 + var344 + (var338 + var341) * lmap5.wid;
                                    decoGrid5 = lmap5.decoGrid;
                                    var353 = 1 << Type.enumIndex(var331);
                                    decoGrid5[var349] = decoGrid5[var349] | var353;
                                }
                            }
                        } else {
                            if (m.customId == "alcoveMonster") {
                                var7 = r.x;
                                super.addTile(this.groupBackWallProps, "alcoveMonster", r.x + m.cx, r.y + m.cy, 0.5, 1.0, 0.5, 1.0, 262144, null, null, null, null, null);
                                lmap6 = this.lmap;
                                var385 = DecoFlag.BgWallHole;
                                var7 = r.x;
                                var7 = r.x + m.cx;
                                var7 -= 5;
                                var392 = r.y + m.cy - 10;
                                for (var395 in 0...11) {
                                    for (var398 in 0...11) {
                                        var403 = var7 + var398 + (var392 + var395) * lmap6.wid;
                                        decoGrid6 = lmap6.decoGrid;
                                        var407 = 1 << Type.enumIndex(var385);
                                        decoGrid6[var403] = decoGrid6[var403] | var407;
                                    }
                                }
                            } else {
                                if (m.customId == "observatoryAlcoveCure") {
                                    var7 = r.x;
                                    super.addTile(this.groupBackWallProps, "alcoveCure", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, cast 0, 262144, null, null, null, null, null);
                                    lmap7 = this.lmap;
                                    var443 = DecoFlag.BgWallHole;
                                    var7 = r.x;
                                    var7 = r.x + m.cx;
                                    var447 = r.y + m.cy;
                                    for (var450 in 0...12) {
                                        for (var453 in 0...12) {
                                            var458 = var7 + var453 + (var447 + var450) * lmap7.wid;
                                            decoGrid7 = lmap7.decoGrid;
                                            var462 = 1 << Type.enumIndex(var443);
                                            decoGrid7[var458] = decoGrid7[var458] | var462;
                                        }
                                    }
                                } else {
                                    if (m.customId == "observatoryArcLeft") {
                                        t = this.level.slib.getTile("observatoryArc", 0, (null : libs.heaps.slib.TileFlipMode));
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
                                                                        lmap8 = this.lmap;
                                                                        var736 = DecoFlag.BgWallHole;
                                                                        var739 = r.x + m.cx;
                                                                        var742 = r.y + m.cy;
                                                                        for (var745 in 0...12) {
                                                                            for (var748 in 0...12) {
                                                                                var753 = var739 + var748 + (var742 + var745) * lmap8.wid;
                                                                                decoGrid8 = lmap8.decoGrid;
                                                                                var757 = 1 << Type.enumIndex(var736);
                                                                                decoGrid8[var753] = decoGrid8[var753] | var757;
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

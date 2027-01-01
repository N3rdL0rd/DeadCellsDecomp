// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoFlags;
import level.DecoFlag;
import level.LevelMap;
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
        inline function addFlagRect(lmap: LevelMap, decoFlag: DecoFlag, x: Int, y: Int, w: Int, h: Int): Void {
            for (dy in 0...h) {
                for (dx in 0...w) {
                    var cell: Int = x + dx + (y + dy) * lmap.wid;
                    var grid: Array<Int> = lmap.decoGrid;
                    var bit: Int = 1 << Type.enumIndex(decoFlag);
                    var merged: Int = grid[cell] | bit;
                    grid[cell] = merged;
                }
            }
        }
        for (m in r.getMarkersOfType("CustomSpot")) {
            if (m.customId.indexOf("spawnMob", null) != -1) {
                (new en.deco.CollectorAddDoor(this.level, r.x + m.cx, r.y + m.cy)).init();
            }
            if (m.customId.indexOf("battleZone4", null) != -1) {
                super.addTile(this.groupBackWalls, "testObservatory_b", r.x + m.cx, r.y + m.cy + m.height - 1, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                super.addTile(this.groupFrontWalls, "stoneObservatory", r.x + m.cx - 1, r.y + m.cy + m.height - 1 - 10, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                var groupMainProps: StaticGeometryGroup = this.groupMainProps;
                var tile: h2d.Tile = this.level.slib.getTile("telescopeObservatory", 0, 0.0, 1.0, null);
                var fx: Float = r.x + m.cx - 2;
                var px: Int = Std.int(fx) * 24;
                var fy: Float = r.y + m.cy + m.height;
                super.addPixelTile(groupMainProps, tile, px, Std.int(fy) * 24 - 1, null, null, null, null, null, null);
                super.addTile(this.groupBackWalls, "posterObservatory", r.x + m.cx + m.width - 2, r.y + m.cy + m.height - 3, cast 1, cast 1, cast 1, cast 1, null, null, null, null, null, null);
            }
        }
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "alcoveMagic") {
                super.addTile(this.groupBackWallProps, "alcoveMagic", r.x + m.cx, r.y + m.cy, 0.0, 0.0, 0.0, 0.0, DecoFlags.mask(WallUsed), null, null, null, null, null);
                addFlagRect(this.lmap, DecoFlag.BgWallHole, r.x + m.cx, r.y + m.cy, m.width, m.height);
            } else {
                if (m.customId == "alcoveCacA") {
                    super.addTile(this.groupBackWallProps, "alcoveCac_a", r.x + m.cx, r.y + m.cy, cast 0, 1.0, cast 0, 1.0, DecoFlags.mask(WallUsed), null, null, null, null, null);
                    addFlagRect(this.lmap, DecoFlag.BgWallHole, r.x + m.cx + 1, r.y + m.cy - 7, 6, 8);
                } else {
                    if (m.customId == "alcoveCacB") {
                        super.addTile(this.groupBackWallProps, "alcoveCac_b", r.x + m.cx, r.y + m.cy, cast 0, 1.0, cast 0, 1.0, DecoFlags.mask(WallUsed), null, null, null, null, null);
                        addFlagRect(this.lmap, DecoFlag.BgWallHole, r.x + m.cx + 1, r.y + m.cy - 10, 6, 11);
                    } else {
                        if (m.customId == "alcoveCacC") {
                            super.addTile(this.groupBackWallProps, "alcoveCac_c", r.x + m.cx, r.y + m.cy, cast 0, 1.0, cast 0, 1.0, DecoFlags.mask(WallUsed), null, null, null, null, null);
                            addFlagRect(this.lmap, DecoFlag.BgWallHole, r.x + m.cx + 1, r.y + m.cy - 7, 6, 8);
                        } else {
                            if (m.customId == "alcoveMonster") {
                                super.addTile(this.groupBackWallProps, "alcoveMonster", r.x + m.cx, r.y + m.cy, 0.5, 1.0, 0.5, 1.0, DecoFlags.mask(WallUsed), null, null, null, null, null);
                                addFlagRect(this.lmap, DecoFlag.BgWallHole, r.x + m.cx - 5, r.y + m.cy - 10, 11, 11);
                            } else {
                                if (m.customId == "observatoryAlcoveCure") {
                                    super.addTile(this.groupBackWallProps, "alcoveCure", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, cast 0, DecoFlags.mask(WallUsed), null, null, null, null, null);
                                    addFlagRect(this.lmap, DecoFlag.BgWallHole, r.x + m.cx, r.y + m.cy, 12, 12);
                                } else {
                                    var t: h2d.Tile;
                                    if (m.customId == "observatoryArcLeft") {
                                        t = this.level.slib.getTile("observatoryArc");
                                        var fx: Float = (r.x + m.cx) * 24;
                                        var px: Int = Std.int(fx);
                                        var fy: Float = (r.y + m.cy) * 24;
                                        super.addPixelTile(this.groupFrontWalls, t, px, Std.int(fy), null, null, null, null, null, null);
                                    } else {
                                        if (m.customId == "observatoryArcRight") {
                                            t = this.level.slib.getTile("observatoryArc", 1, cast 1, cast 0, null);
                                            var fx: Float = (r.x + m.cx + 1) * 24;
                                            var px: Int = Std.int(fx);
                                            var fy: Float = (r.y + m.cy) * 24;
                                            super.addPixelTile(this.groupFrontWalls, t, px, Std.int(fy), null, null, null, null, null, null);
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
                                                        if (m.customId == "elevatorTile" || m.customId == "elevatorTop" || m.customId == "elevatorBot") {
                                                            super.addTile(this.groupBackWallProps, m.customId, r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
                                                        } else {
                                                            if (m.customId == "alchemyDesk") {
                                                                super.addTile(this.groupMainProps, "alchemyDesk", r.x + m.cx, r.y + m.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                                                            } else {
                                                                if (m.customId == "torchEntrance") {
                                                                    super.addTorch((r.x + m.cx + 0.5) * 24.0, (r.y + m.cy) * 24, this.level.slib.getTileRandom("torchBack", 0.5, 0.33, this.rng.random, null), false);
                                                                } else {
                                                                    if (m.customId == "alcoveStart") {
                                                                        super.addTile(this.groupBackWallProps, "alcoveStart", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, cast 0, DecoFlags.mask(WallUsed), null, null, null, null, null);
                                                                        addFlagRect(this.lmap, DecoFlag.BgWallHole, r.x + m.cx, r.y + m.cy, 12, 12);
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
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxCollector);
    }
}

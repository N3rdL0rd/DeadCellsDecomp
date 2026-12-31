// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.Rand;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import level.BiomeDisp;

class BossRushZone extends BiomeDisp {
    public var gears: Array<{ var delay: Float; var hbe: HSpriteBE; }>;
    public var smallDoorTiles: Array<{ var space: Int; var tile: String; }>;

    public function new(p: pr.Level, m: LevelMap) {
        super(p, m, null);
        var tex: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        tex.set_wrap(h3d.mat.Data.Wrap.Repeat);
        var c: Int = 16777215;
        this.gears = ([] : Array<{ var delay: Float; var hbe: HSpriteBE; }>);
        var nativeArray: hl.NativeArray<{ var space: Int; var tile: String; }> = new hl.NativeArray<{ var space: Int; var tile: String; }>(1);
        nativeArray[0] = cast { tile: "smallDoor", space: 3 };
        this.smallDoorTiles = cast hl.types.ArrayObj.alloc(nativeArray);
        this.fxTorch = "fxTorchTurquoise";
        this.fxCauldron = "fxTorchTurquoise";
        this.fxBrasero = "fxTorchTurquoise";
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "slammerSkeleton") {
                super.addTile(this.groupFrontWallProps, "slammerSkeleton", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "snakeSkeleton") {
                super.addTile(this.groupFrontWallProps, "snakeSkeleton", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
        }
    }

    public override function initDecoEntities(): Void {
        super.initDecoEntities();
        if (pr.Game.ME != null && pr.Game.ME.isBossRush() && pr.Game.ME.bossRush.currentStageBosses != null) {
            for (r in this.lmap.rooms) {
                if (r.rTemplate == "BossRushUpChoice") {
                    var array: Array<Rows.MobRow>;
                    array = ([] : Array<Rows.MobRow>);
                    if (pr.Game.ME.bossRush.currentBossRushData != null) {
                        array.push((cast pr.Game.ME.bossRush.currentBossRushData.bossData : Data.BossRush_bosses).boss);
                    }
                    for (b in pr.Game.ME.bossRush.currentStageBosses) {
                        array.push((cast b.bossData : Data.BossRush_bosses).boss);
                    }
                    super.initBossParts(r, array, true);
                }
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        var canGear: Bool = true;
        for (x in z.xmin...z.xmax) {
            var flag: Bool;
            if (z.hasCeiling) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var n: Int;
                n = z.ymin - 1;
                var decoGrid: Int = (x >= 0 && x < lmap2.wid && n >= 0 && n < lmap2.hei ? lmap2.decoGrid[x + n * lmap2.wid] : 0);
                flag = decoGrid & 128 != 0;
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (!flag) {
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var spotK: Int = 17;
                var n2: Int;
                n2 = x + z.ymin * lmap4.wid;
                if (n2 >= lmap4.fastSpots.length) {
                    flag2 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = lmap4.fastSpots[n2];
                    flag2 = fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0;
                }
            } else {
                flag2 = true;
            }
            if (!flag2 && (z.ymax - z.ymin != 1 || !z.hasGround)) {
                continue;
            }
            canGear = false;
        }
        var flag3: Bool;
        if (canGear) {
            var rng2: Rand = this.rng;
            var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed;
            flag3 = ((Std.int(seed) & 1073741823) : Int) % 100 < 75;
        } else {
            flag3 = false;
        }
        if (flag3) {
            var can: Bool = true;
            for (x in z.xmin...z.xmax) {
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var n3: Int;
                n3 = z.ymin - 1;
                var decoGrid2: Int = (x >= 0 && x < lmap5.wid && n3 >= 0 && n3 < lmap5.hei ? lmap5.decoGrid[x + n3 * lmap5.wid] : 0);
                var flag4: Bool;
                if (decoGrid2 & 64 != 0) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var n4: Int;
                    n4 = z.ymin - 2;
                    var decoGrid3: Int = (x >= 0 && x < lmap3.wid && n4 >= 0 && n4 < lmap3.hei ? lmap3.decoGrid[x + n4 * lmap3.wid] : 0);
                    flag4 = decoGrid3 & 64 == 0;
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    can = false;
                }
            }
            var px: Float = 0.0;
            var ids: Array<String> = ["engrenageSmall"];
            if (z.xmax - z.xmin >= 2) {
                ids.push("engrenageMedium");
            }
            if (z.xmax - z.xmin >= 3 && can) {
                ids.push("engrenageBig");
            }
            var id: String = this.rng.arrayPick((cast ids : Array<Dynamic>));
            var rng4: Rand;
            var value: Float;
            var value2: Float;
            var seed2: Float;
            var rng5: Rand;
            var value3: Float;
            var value4: Float;
            var seed3: Float;
            switch (id) {
                case "engrenageBig":
                    rng4 = this.rng;
                    value = z.xmin + 1.5;
                    value2 = z.xmax - 1.5;
                    seed2 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = seed2;
                    px = value + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (value2 - value);
                case "engrenageMedium":
                    rng5 = this.rng;
                    value3 = z.xmin + 1;
                    value4 = z.xmax - 1;
                    seed3 = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = seed3;
                    px = value3 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * (value4 - value3);
                case "engrenageSmall":
                    if (z.xmax - z.xmin == 1) {
                        px = (z.xmax + z.xmin) * 0.5;
                    } else {
                        var rng6: Rand;
                        rng6 = this.rng;
                        var value5: Float;
                        value5 = z.xmin + 0.5;
                        var value6: Float;
                        value6 = z.xmax - 0.5;
                        var seed4: Float;
                        seed4 = (rng6.seed * 16807.0) % 2147483647.0;
                        rng6.seed = seed4;
                        px = value5 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (value6 - value5);
                    }
            }
            var levelSlib: SpriteLib = this.level.slib;
            var sbLevelPropsFront: HSpriteBatch = this.sbLevelPropsFront;
            if (sbLevelPropsFront.tile.isDisposed() && levelSlib.pages.length == 1) {
                sbLevelPropsFront.tile.setTexture(levelSlib.pages[0].innerTex);
            }
            var hbe: HSpriteBE = new HSpriteBE(sbLevelPropsFront, levelSlib, id, 0);
            var hbePivot: SpritePivot = hbe.pivot;
            hbePivot.centerFactorX = 0.0;
            hbePivot.centerFactorY = 0.0;
            hbePivot.usingFactor = true;
            hbePivot.isUndefined = false;
            hbe.updateTile();
            if (hbe._animManager == null) {
                hbe._animManager = new AnimManager(hbe);
                if (hbe.batch != null) {
                    hbe.batch.hasUpdate = true;
                }
                if (hbe.onAnimManAlloc != null) {
                    hbe.onAnimManAlloc(hbe._animManager);
                }
            }
            hbe._animManager.genSpeed = 0.25;
            var hbePivot2: SpritePivot = hbe.pivot;
            hbePivot2.centerFactorX = 0.5;
            hbePivot2.centerFactorY = 0.5;
            hbePivot2.usingFactor = true;
            hbePivot2.isUndefined = false;
            hbe.updateTile();
            hbe.x = px * 24.0;
            hbe.y = z.ymin * 24;
            var rng7: Rand = this.rng;
            var seed5: Float = (rng7.seed * 16807.0) % 2147483647.0;
            rng7.seed = seed5;
            this.gears.push({ hbe: hbe, delay: ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 });
        }
        var rng8: Rand = this.rng;
        var seed6: Float = (rng8.seed * 16807.0) % 2147483647.0;
        rng8.seed = seed6;
        if (((Std.int(seed6) & 1073741823) : Int) % 100 < 25 && z.flags & 16 == 0 && z.hasGround && z.xmax - z.xmin >= 3 && z.ymax - z.ymin >= 4) {
            this.addSmallDoors(z);
        }
        z.updateFlags(this.lmap);
        if (z.hasGround && z.xmax - z.xmin >= 5 && z.ymax - z.ymin >= 5 && z.flags & 16 == 0 && z.flags & 262144 == 0) {
            var rng3: Rand = this.rng;
            var seed7: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = seed7;
            if (((Std.int(seed7) & 1073741823) : Int) % 100 < 65) {
                this.addAlcoves(z);
            } else {
                this.addSmallArch(z);
            }
        }
    }

    public function addSmallDoors(z: DecoZone): Void {
        var d: { var space: Int; var tile: String; } = this.rng.arrayPick((cast this.smallDoorTiles : Array<Dynamic>));
        var ndoors: Int = Std.int((z.xmax - z.xmin) / d.space);
        if (ndoors == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTile(d.tile, 0, 0.5, 1.0, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - ndoors * tile.width) / (ndoors + 1);
        var floorY: Int = z.ymax * 24;
        for (i in 0...ndoors) {
            var rng: Rand;
            rng = this.rng;
            var seed: Float;
            seed = rng.seed;
            var seed3: Float;
            seed3 = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed3;
            if (((Std.int(seed3) & 1073741823) : Int) % 100 < 50) {
                continue;
            }
            var cx: Float;
            cx = (margin + tile.width) * (i + 1) - (tile.width >> 1);
            var doorX: Int;
            doorX = Std.int(z.xmin * 24 + cx);
            this.groupBackWallProps.add(doorX, floorY, tile);
        }
        var lmap: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var n: Int = z.xmax - z.xmin;
        var n2: Int = z.ymax - z.ymin;
        for (i2 in 0...n2) {
            for (i3 in 0...n) {
                var n3: Int;
                n3 = zXmin + i3 + (zYmin + i2) * lmap.wid;
                var decoGrid: Array<Int>;
                decoGrid = lmap.decoGrid;
                var n4: Int;
                n4 = 1 << Type.enumIndex(wallUsed);
                var varrmw: Int;
                varrmw = decoGrid[n3];
                decoGrid[n3] = varrmw | n4;
            }
        }
    }

    public function addAlcoves(z: DecoZone): Void {
        var r: Room = z.rooms[0];
        var size: Int = 8;
        var nalcoves: Int = Std.int((z.xmax - z.xmin) / size);
        if (nalcoves == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nalcoves * tile.width) / (nalcoves + 1);
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 72;
        for (i in 0...nalcoves) {
            var levelSlib: SpriteLib = this.level.slib;
            var rngRandom: ((Int) -> Int) = this.rng.random;
            var zero: Int = 0;
            if (zero < 0 || !levelSlib.groups.exists("alcove") || (levelSlib.groups.get("alcove") : LibGroup).frames.length <= zero) {
                throw "Unknown group " + "alcove";
            }
            var rngRandom2: ((Int) -> Int) = (rngRandom == null ? Std.random : rngRandom);
            var frame: Int = rngRandom2((levelSlib.groups.get("alcove") : LibGroup).frames.length);
            tile = this.level.slib.getTile("alcove", frame, 0.5, 1.0, null);
            var px: Int = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            this.groupBackWallProps.add(px, floorY, tile);
            if (frame == 1) {
                (new en.deco.TrainingPuppet(this.level, px + 24, floorY - 49)).init();
            }
            var lightX: Int;
            if (i < nalcoves - 1) {
                lightX = px + (Std.int(tile.width + margin) >> 1);
                this.addWallLight(r, lightX, lightY);
            }
            if (nalcoves == 1) {
                var n: Int = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                var rng: Rand = this.rng;
                var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed;
                lightX = px + n * (((Std.int(seed) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                this.addWallLight(r, lightX, lightY);
            }
        }
        var lmap: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var n2: Int = z.xmax - z.xmin;
        var n3: Int = z.ymax - z.ymin;
        for (i2 in 0...n3) {
            for (i3 in 0...n2) {
                var n4: Int = zXmin + i3 + (zYmin + i2) * lmap.wid;
                var decoGrid: Array<Int> = lmap.decoGrid;
                var n5: Int = 1 << Type.enumIndex(wallUsed);
                var varrmw: Int = decoGrid[n4];
                decoGrid[n4] = varrmw | n5;
            }
        }
    }

    public function addSmallArch(z: DecoZone): Void {
        var lmap: LevelMap;
        var wid: Int;
        var n: Int;
        var decoGrid: Array<Int>;
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5);
        var cy1: Int = Std.int(z.ymax - 1);
        super.addTile(this.groupBackWallProps, "archeSmall", cx, cy1, 0.5, 1.0, 0.5, 1.0, null, null, null, null, null, null);
        var xmin: Int = Std.int(cx - (((z.xmax - z.xmin) : Int) % 2 == 0 ? 1 : 2));
        var xmax: Int = cx + 3;
        var ymin: Int = cy1 - 4;
        var ymax: Int = cy1 + 1;
        for (cy in ymin...ymax) {
            for (cx in xmin...xmax) {
                lmap = this.lmap;
                wid = lmap.wid;
                n = cx + cy * wid;
                decoGrid = lmap.decoGrid;
                var varrmw: Int;
                varrmw = decoGrid[n];
                decoGrid[n] = varrmw | 16;
            }
        }
        var bg2: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/secretRooms/archeSmallBg_0.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.75, cast 1, (null:Null<Float>), null);
        var bg1: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/secretRooms/archeSmallFg_0.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.85, cast 1, (null:Null<Float>), null);
        var fo0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/secretRooms/fog.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.9, cast 1, (null:Null<Float>), null);
        fo0.blendMode = h2d.BlendMode.Add;
        fo0.alpha = 0.25;
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - tile.width) / 2.0;
        var px: Int = Std.int(z.xmin * 24 + (margin + tile.width) - (tile.width >> 1));
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 72;
        if (z.xmax - z.xmin == 7) {
            var rng: Rand = this.rng;
            var lightX = if (((Std.int(rng.seed = (rng.seed * 16807.0) % 2147483647.0) & 1073741823) : Int) % 2 > 0) {
                (cx + 1) * 24 + tile.width * 0.5;
            } else {
                cx * 24 - tile.width * 0.5;
            };
            this.addWallLight(z.rooms[0], lightX, lightY);
        } else {
            if (z.xmax - z.xmin >= 8) {
                var rtEast = (cx + 1) * 24 + tile.width * 0.5;
                this.addWallLight(z.rooms[0], rtEast, lightY);
                var rtWest = cx * 24 - tile.width * 0.5;
                this.addWallLight(z.rooms[0], rtWest, lightY);
            }
        }
    }

    public function addWallLight(r: Room, px: Float, py: Float): Void {
        super.addTorch(px, py, null);
    }

    public override function renderFloorStamps(): Void {
        super.addCeilingStamps("stampCeiling", null, null);
        super.addFloorStamps("floorStamp", null, null);
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        var gearsLength: Int = this.gears.length;
        for (i in 0...gearsLength) {
            var g: { var delay: Float; var hbe: HSpriteBE; } = this.gears[i];
            var cd2: Cooldown = this.cd;
            var n: Int = 411041792 | (i & 4194303);
            var value: Float = g.delay * this.cd.baseFps;
            var fastCheck: haxe.ds.IntMap<Dynamic> = cd2.fastCheck;
            var flag: Bool;
            if (cd2.fastCheck.exists(n)) {
                flag = true;
            } else {
                cd2._setCd(n, value, false, null);
                flag = false;
            }
            var flag2: Bool;
            if (!flag) {
                var gHbe: HSpriteBE = g.hbe;
                if (gHbe._animManager == null) {
                    gHbe._animManager = new AnimManager(gHbe);
                    if (gHbe.batch != null) {
                        gHbe.batch.hasUpdate = true;
                    }
                    if (gHbe.onAnimManAlloc != null) {
                        gHbe.onAnimManAlloc(gHbe._animManager);
                    }
                }
                var animManager: AnimManager = gHbe._animManager;
                flag2 = !(!animManager.destroyed && animManager.stack.length > 0);
            } else {
                flag2 = false;
            }
            if (flag2) {
                var tw2: Tweenie = this.tw;
                var _tween: Tween = tw2.create_(function(): Dynamic { return g.hbe.rotation; }, function(_setV: Dynamic): Void { g.hbe.rotation = cast(_setV, Float); }, null, g.hbe.rotation + 0.10466666666666667, TType.TElasticEnd, 200.0);
            }
        }
    }
}

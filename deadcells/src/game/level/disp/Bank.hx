// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoZone;
import level.JunkMode;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.BiomeDisp;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.tilemap.Compare;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.SplitMode;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
class Bank extends BiomeDisp {
    public var darkSprites: Array<h2d.Graphics>;
    public var candleLights: HSpriteBatch;

    public function new(p: pr.Level, map: LevelMap) {
        this.darkSprites = ([] : Array<h2d.Graphics>);
        super(p, map, (cast Data.level.byId.get("Bank") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        Assets.loadAtlas(DynamicLoadAtlas.FxGoldGorger);
        this.floorStampOffset = 5;
        this.junkMode = JunkMode.InsideOutside;
        this.fxTorch = "fxTorchPurple";
        this.fxCauldron = "fxTorchPurple";
        this.fxBrasero = "fxTorchYellow";
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle != null) {
            if (fxLevelCandle.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.candleLights = new HSpriteBatch(fxLevelCandle.pages[0], null);
            this.candleLights.blendMode = h2d.BlendMode.Add;
            this.level.scroller.addChildAt(this.candleLights, Const.DP_ROOM_BACK_FX);
        }
    }

    public override function render(): Void {
        Boot.tryRender();
        this.lmap.initDecoFlags();
        Boot.tryRender();
        super.render();
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        this.addStoneStamps();
        this.renderWindows();
    }

    public function addStoneStamps(): Void {
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.8;
        var threshold: Float = 0.5;
        var flags: Int = 16777216;
        var var56: Int = this.lmap.hei >> 1;
        for (y in 0...var56) {
            var var58: Int;
            var58 = this.lmap.wid >> 1;
            for (x in 0...var58) {
                var cx: Int;
                cx = x << 1;
                var cy: Int;
                cy = y << 1;
                var v: Float;
                v = 1.0 - Math.pow((this.lmap.blurredCols[cx + cy * this.lmap.wid] - 0.5) * 2.0, 1.5);
                if (v <= 0.1) {
                    continue;
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var100: Bool;
                if (cx < 0 || cx >= lmap3.wid || cy < 0 || cy >= lmap3.hei || lmap3.collisions[cx + cy * lmap3.wid] & 225 == 1) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var100 = !(cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei && lmap2.collisions[cx + cy * lmap2.wid] & 64 != 0);
                } else {
                    var100 = false;
                }
                var var27: Bool;
                if (var100) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var27 = cx + 1 < 0 || cx + 1 >= lmap4.wid || cy < 0 || cy >= lmap4.hei || lmap4.collisions[cx + 1 + cy * lmap4.wid] & 225 == 1;
                } else {
                    var27 = false;
                }
                var var138: Bool;
                if (var27) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var138 = !(cx + 1 >= 0 && cx + 1 < lmap5.wid && cy >= 0 && cy < lmap5.hei && lmap5.collisions[cx + 1 + cy * lmap5.wid] & 64 != 0);
                } else {
                    var138 = false;
                }
                var var30: Bool;
                if (var138) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var30 = cx < 0 || cx >= lmap6.wid || cy + 1 < 0 || cy + 1 >= lmap6.hei || lmap6.collisions[cx + (cy + 1) * lmap6.wid] & 225 == 1;
                } else {
                    var30 = false;
                }
                var var177: Bool;
                if (var30) {
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var177 = !(cx >= 0 && cx < lmap7.wid && cy + 1 >= 0 && cy + 1 < lmap7.hei && lmap7.collisions[cx + (cy + 1) * lmap7.wid] & 64 != 0);
                } else {
                    var177 = false;
                }
                var var32: Bool;
                if (var177) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var var180: Int;
                    var180 = cx + 1;
                    var32 = var180 < 0 || var180 >= lmap8.wid || cy + 1 < 0 || cy + 1 >= lmap8.hei || lmap8.collisions[var180 + (cy + 1) * lmap8.wid] & 225 == 1;
                } else {
                    var32 = false;
                }
                var var219: Bool;
                if (var32) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    var var200: Int;
                    var200 = cx + 1;
                    var219 = !(var200 >= 0 && var200 < lmap9.wid && cy + 1 >= 0 && cy + 1 < lmap9.hei && lmap9.collisions[var200 + (cy + 1) * lmap9.wid] & 64 != 0);
                } else {
                    var219 = false;
                }
                if (var219 && threshold < (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.5) {
                    var t: h2d.Tile;
                    t = this.level.slib.getTileRandom("stoneStamp", cast 0, cast 0, this.rng.random, null);
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var235: Float;
                    var235 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var235;
                    if (((Std.int(var235) & 1073741823) : Int) % 2 == 0) {
                        t.flipX();
                        t.dx = -Std.int(0.0 * t.width);
                        t.dy = -Std.int(0.0 * t.height);
                    }
                    super.addPixelTile(this.groupFrontWallProps, t, cx * 24, cy * 24, flags, flags, null, null, null, null);
                }
            }
        }
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        if (r.flags.value & 512 != 0) {
            var posX: Int = (r.x + 1) * 24;
            var posY: Int = (r.y + 1) * 24;
            var wid: Int = (r.wid - 1) * 24;
            var hei: Int = (r.hei - 1) * 24;
            var ds: h2d.Graphics = new h2d.Graphics(null);
            ds.blendMode = h2d.BlendMode.Alpha;
            ds.beginFill(1114154, 0.4);
            ds.drawRect(posX, posY, wid, hei);
            ds.endFill();
            this.level.scroller.addChildAt(ds, Const.DP_ROOM_BACK);
            this.darkSprites.push(ds);
        }
        var var66: Int = 0;
        var markersOfType: Array<Marker> = r.getMarkersOfType("CustomDeco");
        while (var66 < markersOfType.length) {
            var m: Marker;
            if ((var66 : UInt) >= (markersOfType.length : UInt)) {
                m = null;
            } else {
                m = markersOfType[var66];
            }
            var66++;
            var var5: Int;
            var var6: Int;
            if (m.customId == "entryDoor") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupBackWallProps2, "exitDoorBank", var5, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "clientsCorpes") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupBackProps, "clientsCorpes", var5, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "fenceEnd") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupFrontWallProps, "fenceEnd", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "fenceTile") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupFrontWallProps, "fenceTile", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "counter") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupFrontWallProps, "counter", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "counterBack") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupBackProps, "counterBack", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "counterBack") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupBackProps, "counterBack", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "counterCeiling") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupFrontWallProps, "counterCeiling", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "exitBankSign") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupBackWallProps2, "exitBankSign", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, true);
            }
            if (m.customId == "parkourBankSign") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupBackWallProps2, "parkourBankSign", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, true);
            }
            if (m.customId == "guillainBag0") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupFrontWalls, "guillainBag0", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "guillainBag1") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupFrontWalls, "guillainBag1", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "guillainBag2") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupFrontWalls, "guillainBag2", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "guillainChest0") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupFrontWalls, "guillainChest0", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "guillainChest1") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupFrontWalls, "guillainChest1", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "guillainChest2") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupFrontWalls, "guillainChest2", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "bankChandelier") {
                var5 = r.x;
                var5 = r.x + m.cx;
                var6 = r.y;
                super.addTile(this.groupFrontWallProps, "bankChandelier", var5, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
                var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
                if (fxLevelCandle != null) {
                    var candleLights2: HSpriteBatch;
                    candleLights2 = this.candleLights;
                    var tile2: h2d.Tile;
                    tile2 = candleLights2.tile;
                    var isDisposed2: Bool;
                    isDisposed2 = candleLights2.tile.isDisposed();
                    if (isDisposed2 && fxLevelCandle.pages.length == 1) {
                        candleLights2.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                    }
                    var fx: HSpriteBE;
                    fx = new HSpriteBE(candleLights2, fxLevelCandle, "fxCandleChandelierBank", 0);
                    var fxPivot: SpritePivot;
                    fxPivot = fx.pivot;
                    fxPivot.centerFactorX = 0.0;
                    fxPivot.centerFactorY = 0.0;
                    fxPivot.usingFactor = true;
                    fxPivot.isUndefined = false;
                    fx.updateTile();
                    if (fx._animManager == null) {
                        fx._animManager = new AnimManager(fx);
                        if (fx.batch != null) {
                            fx.batch.hasUpdate = true;
                        }
                        if (fx.onAnimManAlloc != null) {
                            fx.onAnimManAlloc(fx._animManager);
                        }
                    }
                    fx._animManager.play("fxCandleChandelierBank", 99999, null);
                    var6 = r.x;
                    var6 = r.x + m.cx;
                    var6 *= 24;
                    var6 -= 1;
                    fx.x = var6;
                    var6 = r.y;
                    var6 = r.y + m.cy;
                    var6 *= 24;
                    fx.y = var6;
                    if (fx._animManager == null) {
                        fx._animManager = new AnimManager(fx);
                        if (fx.batch != null) {
                            fx.batch.hasUpdate = true;
                        }
                        if (fx.onAnimManAlloc != null) {
                            fx.onAnimManAlloc(fx._animManager);
                        }
                    }
                    var var467: AnimManager;
                    var467 = fx._animManager;
                    var6 = Std.random(20);
                    var6 -= 10;
                    var var473: Float;
                    var473 = 0.25 + var6 / 300.0;
                    if (!var467.destroyed && var467.stack.length > 0) {
                        var stack2: Array<AnimInstance>;
                        stack2 = cast var467.stack;
                        var6 = var467.stack.length;
                        var6 = var467.stack.length - 1;
                        stack2[var6].speed = var473;
                    }
                    var fxGroup: LibGroup;
                    fxGroup = fx.group;
                    var groupFrames: Array<Dynamic>;
                    groupFrames = fx.group.frames;
                    var6 = groupFrames.length;
                    var6 = Std.random(groupFrames.length);
                    fx.setFrame(var6);
                    var6 = r.x;
                    var6 = r.x + m.cx;
                    var6 *= 24;
                    var var485: Float;
                    var485 = var6;
                    var6 = r.y;
                    var6 = r.y + m.cy;
                    var6 *= 24;
                    var6 -= 24;
                    super.addDecoLight(var485 + 1.5, var6, "BankChandelier");
                }
            }
            if (m.customId == "darkRoomGradient") {
                var var496: Null<Int> = 0;
                var var498: Null<Float> = cast 0;
                var var500: Null<Float> = cast 0;
                if (var500 == null) {
                    var500 = 0.0;
                }
                if (var498 == null) {
                    var498 = 0.0;
                }
                if (var496 == null) {
                    var496 = 0;
                }
                var grad: HSprite = new HSprite(this.level.slib, "bankRampParkourroom", var496, null);
                if (null != null) {
                    null.addChild(grad);
                }
                var gradPivot: SpritePivot = grad.pivot;
                gradPivot.centerFactorX = cast(var498, Float);
                gradPivot.centerFactorY = cast(var500, Float);
                gradPivot.usingFactor = true;
                gradPivot.isUndefined = false;
                if (null != null) {
                    grad.smooth = null;
                }
                grad.posChanged = true;
                var var523: Int = (r.x + m.cx) * 24 - 2;
                grad.x = var523;
                grad.posChanged = true;
                var var530: Int = (r.y + m.cy) * 24;
                grad.y = var530;
                grad.posChanged = true;
                grad.scaleX = 2.0;
                grad.posChanged = true;
                grad.scaleY = 2.5;
                grad.alpha = 0.4;
                this.level.scroller.addChildAt(grad, Const.DP_ROOM_BACK);
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        if (z.hasGround && z.flags & 16 == 0 && z.flags & 8 != 0 && z.flags & 64 == 0 && z.ymax - z.ymin >= 5 && z.xmax - z.xmin >= 5) {
            this.addAlcoves(z, 5);
        }
        if (!z.hasGround && z.xmax - z.xmin < z.ymax - z.ymin && z.ymax - z.ymin > 2 && z.xmax - z.xmin >= 2) {
            var var14: Bool;
            if (z.hasCeiling && z.flags & 262144 == 0 && z.flags & 2 == 0 && z.flags & 256 == 0) {
                var var8: Array<Room>;
                var8 = ([] : Array<Room>);
                for (var12 in z.rooms) {
                    if (var12.flags.value & 512 != 0) {
                        var8.push(var12);
                    }
                }
                var14 = var8.length == 0;
            } else {
                var14 = false;
            }
            var var18: Bool;
            if (var14) {
                if (z.flags & 16 == 0) {
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var102: Float;
                    var102 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var102;
                    var18 = ((Std.int(var102) & 1073741823) : Int) % 10007 / 10007.0 < 0.75;
                } else {
                    var18 = true;
                }
            } else {
                var18 = false;
            }
            if (var18) {
                var var113: Int;
                var113 = z.xmax - z.xmin - 1;
                var var310: Int;
                var310 = (var113 == 0 ? 1 : var113);
                var dx: Float;
                dx = (z.xmax - z.xmin) * 24 / (var310 + 1);
                var dy: Float;
                dy = (z.ymax - z.ymin) * 24 / (var310 + 1);
                var var20: Array<Int>;
                var20 = ([] : Array<Int>);
                for (i in 0...var310) {
                    var rng3: Rand;
                    rng3 = this.rng;
                    var seed2: Float;
                    seed2 = rng3.seed;
                    var var144: Float;
                    var144 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var144;
                    var20.push(Std.int((i + 1) * dy + ((Std.int(var144) & 1073741823) : Int) % 10007 / 10007.0 * 24.0));
                }
                var heights: Array<Int>;
                heights = var20;
                Lib.shuffleArray((cast heights : Array<Dynamic>), this.rng.random);
                for (i in 0...var310) {
                    var px: Int;
                    px = Std.int(z.xmin * 24 + dx * (i + 1));
                    this.addSuspendedChest(z, px, z.ymin * 24, cast(heights.pop(), Int));
                }
            }
        }
    }

    public function addSuspendedChest(z: DecoZone, px: Int, py: Int, phei: Int): Void {
        var ymax: Int = py + phei;
        var rng2: Rand = this.rng;
        var var39: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var39;
        var posX: Float = px + (-12.0 + ((Std.int(var39) & 1073741823) : Int) % 10007 / 10007.0 * 24.0);
        (new en.deco.SuspendedChest(this.level, posX, ymax, "chainTile", "chainBot", false)).init();
        var lmap2: LevelMap = this.lmap;
        var var22: DecoFlag = DecoFlag.NoDeco;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var var51: Int = z.xmax - z.xmin;
        var var53: Int = z.ymax - z.ymin;
        for (var54 in 0...var53) {
            for (var29 in 0...var51) {
                var var56: Int;
                var56 = zXmin + var29 + (zYmin + var54) * lmap2.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                var var59: Int;
                var59 = 1 << Type.enumIndex(var22);
                decoGrid2[var56] = decoGrid2[var56] | var59;
            }
        }
    }

    public function addAlcoves(zone: DecoZone, _size: Int): Void {
        if (zone.xmax - zone.xmin < 6) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcoveInside", 0.0, 1.0, this.rng.random, null);
        var floorY: Int = zone.ymax * 24;
        var lightY: Int = floorY - 72;
        var posX: Int = zone.xmin;
        var tWidth: Int = _size;
        var tHeight: Int = _size;
        var outside: Bool = false;
        while (zone.xmax >= posX + _size) {
            var px: Int = posX * 24;
            var var24: Bool;
            var24 = this.lmap.hasZoneDecoFlag(DecoFlag.WallUsed, posX - 1, zone.ymin, _size + 2, _size);
            if (!var24 && !this.lmap.hasZoneDecoFlag(DecoFlag.Collision, posX - 1, zone.ymin, tWidth + 2, tHeight) && !this.lmap.hasZoneDecoFlag(DecoFlag.Door, posX - 1, zone.ymin, tWidth + 2, tHeight) && !this.lmap.hasZoneDecoFlag(DecoFlag.Water, posX - 1, zone.ymin, tWidth + 2, tHeight) && !this.lmap.hasZoneDecoFlag(DecoFlag.NoDeco, posX - 1, zone.ymin, tWidth + 2, tHeight)) {
                var24 = this.lmap.hasZoneDecoFlag(DecoFlag.BgWall, posX - 1, zone.ymin, tWidth + 2, tHeight, true);
                if (!var24) {
                    outside = true;
                }
                var t: h2d.Tile = null;
                var rng2: Rand = this.rng;
                var var102: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var102;
                var var36: Float = ((Std.int(var102) & 1073741823) : Int) % 10007;
                var36 /= 10007.0;
                var frame: Int;
                if (var36 < 0.8 && !outside) {
                    var levelSlib: SpriteLib;
                    levelSlib = this.level.slib;
                    var rngRandom: ((Int) -> Int);
                    rngRandom = this.rng.random;
                    if (0 < 0 || !levelSlib.groups.exists("alcoveInside") || (levelSlib.groups.get("alcoveInside") : LibGroup).frames.length <= 0) {
                        throw "Unknown group " + "alcoveInside";
                    }
                    frame = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("alcoveInside") : LibGroup).frames.length);
                    t = this.level.slib.getTile("alcoveInside", frame, 0.0, 1.0, null);
                } else {
                    var rng3: Rand;
                    rng3 = this.rng;
                    var var132: Float;
                    var132 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var132;
                    var var47: Float;
                    var47 = ((Std.int(var132) & 1073741823) : Int) % 10007;
                    var47 /= 10007.0;
                    if (var47 < 0.5 && outside) {
                        var levelSlib2: SpriteLib;
                        levelSlib2 = this.level.slib;
                        var rngRandom2: ((Int) -> Int);
                        rngRandom2 = this.rng.random;
                        if (0 < 0 || !levelSlib2.groups.exists("alcove") || (levelSlib2.groups.get("alcove") : LibGroup).frames.length <= 0) {
                            throw "Unknown group " + "alcove";
                        }
                        frame = (rngRandom2 == null ? Std.random : rngRandom2)((levelSlib2.groups.get("alcove") : LibGroup).frames.length);
                        t = this.level.slib.getTile("alcove", frame, 0.0, 1.0, null);
                    }
                }
                if (t != null) {
                    this.groupBackWallProps.add(posX * 24, floorY, t);
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var var172: DecoFlag;
                    var172 = DecoFlag.WallUsed;
                    var zoneYmin: Int;
                    zoneYmin = zone.ymin;
                    for (var51 in 0...tHeight) {
                        for (var54 in 0...tWidth) {
                            var var176: Int;
                            var176 = posX + var54 + (zoneYmin + var51) * lmap2.wid;
                            var decoGrid2: Array<Int>;
                            decoGrid2 = lmap2.decoGrid;
                            var var179: Int;
                            var179 = 1 << Type.enumIndex(var172);
                            decoGrid2[var176] = decoGrid2[var176] | var179;
                        }
                    }
                }
                outside = false;
                posX += tWidth;
            } else {
                posX += tWidth;
            }
        }
    }

    public override function renderStructures(): Void {
        var levelSlib: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib.groups.exists("columnTile") && (levelSlib.groups.get("columnTile") : LibGroup).frames.length > 0) {
            for (r in this.level.map.rooms) {
                for (m in r.getMarkersOfType("UnderStructure")) {
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var68: Int;
                    var68 = m.width - 4;
                    var seed2: Float;
                    seed2 = rng2.seed;
                    var var70: Float;
                    var70 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var70;
                    var cx: Int;
                    cx = r.x + m.cx + ((Std.int(var70) & 1073741823) : Int) % ((var68 + 1) : Int);
                    var cy: Int;
                    cy = r.y + m.cy - 1;
                    var hei: Int;
                    hei = 1;
                    while (true) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var var83: Int;
                        var83 = cy + hei;
                        var var95: Bool;
                        if (cx >= 0 && cx < lmap3.wid && cy + hei >= 0 && cy + hei < lmap3.hei) {
                            var95 = lmap3.collisions[cx + var83 * lmap3.wid] & 1 != 0;
                        } else {
                            var95 = true;
                        }
                        var var35: Bool;
                        if (var95) {
                            var lmap2: LevelMap;
                            lmap2 = this.lmap;
                            var var97: Int;
                            var97 = cx + 1;
                            var35 = var97 < 0 || var97 >= lmap2.wid || cy + hei < 0 || cy + hei >= lmap2.hei || lmap2.collisions[var97 + (cy + hei) * lmap2.wid] & 1 != 0;
                        } else {
                            var35 = false;
                        }
                        var var38: Bool;
                        if (var35) {
                            var lmap4: LevelMap;
                            lmap4 = this.lmap;
                            var var115: Int;
                            var115 = cx + 2;
                            var38 = var115 < 0 || var115 >= lmap4.wid || cy + hei < 0 || cy + hei >= lmap4.hei || lmap4.collisions[var115 + (cy + hei) * lmap4.wid] & 1 != 0;
                        } else {
                            var38 = false;
                        }
                        var var39: Bool;
                        if (var38) {
                            var lmap5: LevelMap;
                            lmap5 = this.lmap;
                            var var135: Int;
                            var135 = cx + 3;
                            var39 = var135 < 0 || var135 >= lmap5.wid || cy + hei < 0 || cy + hei >= lmap5.hei || lmap5.collisions[var135 + (cy + hei) * lmap5.wid] & 1 != 0;
                        } else {
                            var39 = false;
                        }
                        if (var39) {
                            break;
                        }
                        hei++;
                    }
                    var remainingHei: Int;
                    remainingHei = hei;
                    var levelSlib2: SpriteLib;
                    levelSlib2 = this.level.slib;
                    var t: h2d.Tile;
                    var th: Int;
                    if (0 >= 0 && levelSlib2.groups.exists("columnTileTop") && (levelSlib2.groups.get("columnTileTop") : LibGroup).frames.length > 0) {
                        t = this.level.slib.getTileRandom("column/columnTileTop", 0.0, 0.0, this.rng.random, null);
                        var tHeight: Int;
                        tHeight = t.height;
                        var var47: Float;
                        var47 = t.height;
                        var47 /= 24.0;
                        th = Std.int(var47);
                        if (hei >= th) {
                            this.groupBackWallProps2.add(cx * 24, cy * 24, t);
                            cy += th;
                            remainingHei = hei - th;
                        }
                    }
                    while (remainingHei > 1) {
                        t = this.level.slib.getTileRandom("column/columnTile", 0.0, 0.0, this.rng.random, null);
                        var tHeight2: Int;
                        tHeight2 = t.height;
                        var var50: Float;
                        var50 = t.height;
                        var50 /= 24.0;
                        th = Std.int(var50);
                        if (th < remainingHei) {
                            this.groupBackWallProps2.add(cx * 24, cy * 24, t);
                            cy += th;
                            remainingHei -= th;
                        }
                    }
                    while (remainingHei > 0) {
                        t = this.level.slib.getTileRandom("column/columnTileBase", 0.0, 0.0, this.rng.random, null);
                        th = Std.int(t.height / 24.0);
                        if (remainingHei < th) {
                            break;
                        }
                        this.groupBackWallProps2.add(cx * 24, cy * 24, t);
                        cy += th;
                        remainingHei -= th;
                    }
                }
            }
        }
    }

    public override function renderBackWalls(): Void {
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var df: Int;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    df = lmap2.decoGrid[cx + cy * lmap2.wid];
                } else {
                    df = 0;
                }
                if (df & 24 == 8) {
                    super.addTile(this.groupBackWalls, "backWall", cx, cy, null, null, null, null, null, null, null, null, null, null);
                }
            }
        }
        super.renderLadders();
        super.renderWallStamps();
        var size: Int = 4;
        var lmapHei2: Int = this.lmap.hei;
        for (cy in 0...lmapHei2) {
            var lmapWid2: Int;
            lmapWid2 = this.lmap.wid;
            for (cx in 0...lmapWid2) {
                if (cy % size == 0 && cx % size == 0) {
                    this.tryAddWallPattern(cx, cy, size, "backWall/backWallPatern");
                }
            }
        }
        this.renderTorches();
    }

    public function renderTorches(): Void {
        var ncolSelector: Selector = new Selector(8, 13418650, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        var var13: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var17 in rects) {
            if (var17.wid >= 3 && var17.hei >= 3) {
                var13.push(var17);
            }
        }
        rects = var13;
        for (r in rects) {
            if (Math.random() < 0.5) {
                super.addTorch((r.x + r.wid * 0.5) * 24.0, (r.y + r.hei - 2) * 24, null);
            }
        }
    }

    public override function getStampWallThreshold(): Float {
        return 1.0;
    }

    public function canStampOnAlt(df: Int, canBePlaced: Bool = false): Bool {
        return (df & 8 != 0 || canBePlaced && df & 64 != 0) && df & 16 == 0 && df & 8388608 == 0;
    }

    public override function addWallStamp(cx: Int, cy: Int, size: Int, id: String): Bool {
        var canBePlaced: Bool = false;
        for (i in 0...size) {
            for (j in 0...size) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var13: Int;
                var13 = cx + i;
                var df: Int;
                if (var13 >= 0 && var13 < lmap2.wid && cy + j >= 0 && cy + j < lmap2.hei) {
                    df = lmap2.decoGrid[var13 + (cy + j) * lmap2.wid];
                } else {
                    df = 0;
                }
                var var21: Bool;
                if (!canBePlaced) {
                    var21 = this.canStampOnAlt(df);
                } else {
                    var21 = canBePlaced;
                }
                canBePlaced = var21;
                var21 = this.canStampOnAlt(df, var21);
                if (!var21) {
                    return false;
                }
            }
        }
        super.addTile(this.groupBackWalls, id, cx, cy, null, null, null, null, null, null, null, null, null, null);
        for (i in 0...size) {
            for (j in 0...size) {
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var wid2: Int;
                wid2 = lmap3.wid;
                var var53: Int;
                var53 = cx + i + (cy + j) * lmap3.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap3.decoGrid;
                decoGrid2[var53] = decoGrid2[var53] | 8388608;
            }
        }
        return true;
    }

    public override function addCeilingStamps(name: String, scale: Null<Float> = 0.15, ratio: Null<Float>): Void {
        super.addCeilingStamps(name, scale, cast 1);
    }

    public override function addCeilingStampTile(cx: Int, cy: Int, t: h2d.Tile): Void {
        this.groupFrontWalls.add(cx * 24, cy * 24, t);
    }

    public function canAddWallPatternOn(df: Int): Bool {
        if (df & 16 == 0 && df & 8 != 0) {
            return true;
        }
        return df & 8388608 != 0 && df & 8 != 0;
    }

    public function tryAddWallPattern(cx: Int, cy: Int, size: Int, id: String): Bool {
        var rng2: Rand = this.rng;
        var var40: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var40;
        var r: Int = ((Std.int(var40) & 1073741823) : Int) % 4;
        for (i in 0...size) {
            for (j in 0...size) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var15: Int;
                var15 = cx + j;
                var df: Int;
                if (var15 >= 0 && var15 < lmap2.wid && cy + i >= 0 && cy + i < lmap2.hei) {
                    df = lmap2.decoGrid[var15 + (cy + i) * lmap2.wid];
                } else {
                    df = 0;
                }
                if (this.canAddWallPatternOn(df)) {
                    super.addTile(this.groupBackWalls, id + "" + i + j + r, cx + j, cy + i, null, null, null, null, null, null, null, null, null, null);
                }
            }
        }
        return true;
    }

    public function renderWindows(): Void {
        var size: Int = 4;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                if (cy % size == 0 && cx % size == 0) {
                    var var17: Bool;
                    if (this.canPlaceWindowAt(cx, cy, size)) {
                        var rng2: Rand;
                        rng2 = this.rng;
                        var var48: Float;
                        var48 = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var48;
                        var17 = ((Std.int(var48) & 1073741823) : Int) % 10007 / 10007.0 < 0.4;
                    } else {
                        var17 = false;
                    }
                    if (var17) {
                        var newWindow: String;
                        newWindow = "";
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        var var60: Int;
                        var60 = cy + size - 1;
                        var var67: Int;
                        if (cx >= 0 && cx < lmap4.wid && cy + size - 1 >= 0 && cy + size - 1 < lmap4.hei) {
                            var67 = lmap4.decoGrid[cx + var60 * lmap4.wid];
                        } else {
                            var67 = 0;
                        }
                        var var24: Bool;
                        if (var67 & 64 != 0) {
                            var lmap2: LevelMap;
                            lmap2 = this.lmap;
                            var var75: Int;
                            var75 = cx + size - 1;
                            var var78: Int;
                            var78 = cy + size - 1;
                            var var86: Int;
                            if (var75 >= 0 && var75 < lmap2.wid && cy + size - 1 >= 0 && cy + size - 1 < lmap2.hei) {
                                var86 = lmap2.decoGrid[var75 + var78 * lmap2.wid];
                            } else {
                                var86 = 0;
                            }
                            var24 = var86 & 64 != 0;
                        } else {
                            var24 = false;
                        }
                        if (var24) {
                            newWindow = "windows/windowArcSmall";
                        } else {
                            var lmap5: LevelMap;
                            lmap5 = this.lmap;
                            var var104: Int;
                            if (cx >= 0 && cx < lmap5.wid && cy + size >= 0 && cy + size < lmap5.hei) {
                                var104 = lmap5.decoGrid[cx + (cy + size) * lmap5.wid];
                            } else {
                                var104 = 0;
                            }
                            var var29: Bool;
                            if (var104 & 64 != 0) {
                                var lmap3: LevelMap;
                                lmap3 = this.lmap;
                                var var113: Int;
                                var113 = cx + size - 1;
                                var var123: Int;
                                if (var113 >= 0 && var113 < lmap3.wid && cy + size >= 0 && cy + size < lmap3.hei) {
                                    var123 = lmap3.decoGrid[var113 + (cy + size) * lmap3.wid];
                                } else {
                                    var123 = 0;
                                }
                                var29 = var123 & 64 != 0;
                            } else {
                                var29 = false;
                            }
                            newWindow = (var29 ? "windows/windowArc" : "windows/windowSquare");
                        }
                        super.addTileAtFrame(this.groupBackWalls, newWindow, cx, cy, 0, 0.0, 0.0, 0.0, 0.0, 786448, 262144, null, null, null, null);
                    }
                }
            }
        }
    }

    public function canPlaceWindowAt(cx: Int, cy: Int, size: Int): Bool {
        var lmap2: LevelMap;
        var var16: Int;
        var df: Int;
        var xOffset: Int;
        var yOffset: Int;
        var r: Room = this.level.map.getRoomAt(cx, cy);
        if (r != null && (r.flags.value & 512 != 0 || r.hasParents("NoScrollsParent", true))) {
            return false;
        }
        for (i in 0...size) {
            for (j in 0...size) {
                lmap2 = this.lmap;
                var16 = cx + j;
                if (var16 >= 0 && var16 < lmap2.wid && cy + i >= 0 && cy + i < lmap2.hei) {
                    df = lmap2.decoGrid[var16 + (cy + i) * lmap2.wid];
                } else {
                    df = 0;
                }
                if (df & 16 != 0 || df & 64 != 0 && i != size - 1 || df & 262144 != 0 || df & 2 != 0 || df & 1024 != 0 && df & 2048 == 0 || df & 2097152 != 0 || df & 16384 != 0 || df & 131072 != 0 || df & 4194304 != 0 && df & 65536 != 0 || df & 8 == 0 && i != size - 1) {
                    return false;
                }
                xOffset = 0;
                yOffset = 0;
                if (i == 0) {
                    yOffset--;
                }
                if (i == size - 1) {
                    yOffset++;
                }
                if (!this.checkWindowBorder(cx + j, cy + i + yOffset)) {
                    return false;
                }
                if (j == 0) {
                    xOffset--;
                }
                if (j == size - 1) {
                    xOffset++;
                }
                if (!this.checkWindowBorder(cx + j + xOffset, cy + i)) {
                    return false;
                }
                if (xOffset != 0 && yOffset != 0 && !this.checkWindowBorder(cx + j + xOffset, cy + i + yOffset)) {
                    return false;
                }
            }
        }
        return true;
    }

    public function checkWindowBorder(cx: Int, cy: Int): Bool {
        var lmap2: LevelMap = this.lmap;
        var df = cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0;
        if (df & 8 == 0 && df & 64 == 0 || df & 16 != 0 || df & 1024 != 0 || df & 131072 != 0 || df & 4096 != 0) {
            return false;
        }
        return true;
    }

    public function isOnlyCollision(cx: Int, cy: Int): Bool {
        var lmap2: LevelMap = this.lmap;
        var var26: Int;
        if (cx - 1 >= 0 && cx - 1 < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
            var26 = lmap2.decoGrid[cx - 1 + cy * lmap2.wid];
        } else {
            var26 = 0;
        }
        var var11: Bool;
        if (var26 & 64 == 0) {
            var lmap3: LevelMap = this.lmap;
            var var42: Int;
            if (cx - 1 >= 0 && cx - 1 < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                var42 = lmap3.decoGrid[cx - 1 + cy * lmap3.wid];
            } else {
                var42 = 0;
            }
            var11 = var42 & 8 != 0;
        } else {
            var11 = true;
        }
        var var15: Bool;
        if (var11) {
            var lmap5: LevelMap = this.lmap;
            var var51: Int = cx - 1;
            var var62: Int;
            if (var51 >= 0 && var51 < lmap5.wid && cy - 1 >= 0 && cy - 1 < lmap5.hei) {
                var62 = lmap5.decoGrid[var51 + (cy - 1) * lmap5.wid];
            } else {
                var62 = 0;
            }
            if (var62 & 64 == 0) {
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var var70: Int;
                var70 = cx - 1;
                var var80: Int;
                if (var70 >= 0 && var70 < lmap4.wid && cy - 1 >= 0 && cy - 1 < lmap4.hei) {
                    var80 = lmap4.decoGrid[var70 + (cy - 1) * lmap4.wid];
                } else {
                    var80 = 0;
                }
                var15 = var80 & 8 != 0;
            } else {
                var15 = true;
            }
        } else {
            var15 = false;
        }
        var var18: Bool;
        if (var15) {
            var lmap6: LevelMap = this.lmap;
            var var99: Int;
            if (cx >= 0 && cx < lmap6.wid && cy - 1 >= 0 && cy - 1 < lmap6.hei) {
                var99 = lmap6.decoGrid[cx + (cy - 1) * lmap6.wid];
            } else {
                var99 = 0;
            }
            if (var99 & 64 == 0) {
                var lmap7: LevelMap;
                lmap7 = this.lmap;
                var var118: Int;
                if (cx >= 0 && cx < lmap7.wid && cy - 1 >= 0 && cy - 1 < lmap7.hei) {
                    var118 = lmap7.decoGrid[cx + (cy - 1) * lmap7.wid];
                } else {
                    var118 = 0;
                }
                var18 = var118 & 8 != 0;
            } else {
                var18 = true;
            }
        } else {
            var18 = false;
        }
        var var19: Bool;
        if (var18) {
            var lmap8: LevelMap = this.lmap;
            var var135: Int;
            if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                var135 = lmap8.decoGrid[cx + cy * lmap8.wid];
            } else {
                var135 = 0;
            }
            if (var135 & 64 == 0) {
                var lmap9: LevelMap;
                lmap9 = this.lmap;
                var var152: Int;
                if (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                    var152 = lmap9.decoGrid[cx + cy * lmap9.wid];
                } else {
                    var152 = 0;
                }
                var19 = var152 & 8 != 0;
            } else {
                var19 = true;
            }
        } else {
            var19 = false;
        }
        if (var19) {
            return true;
        }
        return false;
    }

    public override function renderWallTransitions(): Void {
        var lmapWid: Int;
        var lmap2: LevelMap;
        var var17: Int;
        var var90: Int;
        var lmapWid2: Int;
        var sample: Int;
        var t: h2d.Tile;
        var a: Float;
        var groupBackWallProps2: StaticGeometryGroup;
        var objectFromTile: h2d.TileGroup;
        var var71: Int = this.lmap.wid * this.lmap.hei;
        var var6: Array<Dynamic> = [];
        if (var71 > 0) {
            var6[var71 - 1] = cast(null, Bool);
        }
        var hg: Array<Dynamic> = var6;
        var lmapHei: Int = this.lmap.hei;
        for (y in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (x in 0...lmapWid) {
                lmap2 = this.lmap;
                var17 = x + y * this.lmap.wid;
                if (x >= 0 && x < lmap2.wid && y >= 0 && y < lmap2.hei) {
                    var90 = lmap2.decoGrid[x + y * lmap2.wid];
                } else {
                    var90 = 0;
                }
                hg[var17] = var90 & 8 == 0;
            }
        }
        var isHole: ((Int, Int, Array<Dynamic>) -> Bool) = function(cx: Int, cy: Int, holeGrid: Array<Dynamic>): Bool {
        var var25: Int;
        if (cx < 0 || cx >= this.lmap.wid || cy < 0 || cy >= this.lmap.hei) {
            return false;
        }
        var arg0Lmap: LevelMap = this.lmap;
        if (cx >= 0 && cx < arg0Lmap.wid && cy >= 0 && cy < arg0Lmap.hei) {
            var25 = arg0Lmap.decoGrid[cx + cy * arg0Lmap.wid];
        } else {
            var25 = 0;
        }
        if (var25 & 64 != 0) {
            return true;
        }
        return holeGrid[cx + cy * this.lmap.wid];
    };
        var lmapHei2: Int = this.lmap.hei;
        for (cy in 0...lmapHei2) {
            lmapWid2 = this.lmap.wid;
            for (cx in 0...lmapWid2) {
                sample = 0;
                if (this.isOnlyCollision(cx, cy)) {
                    continue;
                }
                sample = sample | (isHole(cx - 1, cy - 1, hg) ? 1 : 0);
                sample = sample | (isHole(cx, cy - 1, hg) ? 1 : 0) << 1;
                sample = sample | (isHole(cx - 1, cy, hg) ? 1 : 0) << 2;
                sample = sample | (isHole(cx, cy, hg) ? 1 : 0) << 3;
                t = null;
                a = 0.0;
                switch (sample) {
                    case 1:
                        t = this.level.slib.getTileRandom("backWall/rockStampCornerLeftTop", 0.5, 0.5, this.rng.random, null);
                    case 3:
                        t = this.level.slib.getTileRandom("backWall/rockStampSideTop", 0.5, 0.5, this.rng.random, null);
                    case 4:
                        t = this.level.slib.getTileRandom("backWall/rockStampCornerRightTop", 0.5, 0.5, this.rng.random, null);
                        t = this.level.slib.getTileRandom("backWall/rockStampCornerLeftDown", 0.5, 0.5, this.rng.random, null);
                    case 5:
                        t = this.level.slib.getTileRandom("backWall/rockStampSideLeft", 0.5, 0.5, this.rng.random, null);
                    case 7:
                        t = this.level.slib.getTileRandom("backWall/rockStampEdgeLeftTop", 0.5, 0.5, this.rng.random, null);
                    case 8:
                        t = this.level.slib.getTileRandom("backWall/rockStampCornerRightDown", 0.5, 0.5, this.rng.random, null);
                    case 10:
                        t = this.level.slib.getTileRandom("backWall/rockStampSideRight", 0.5, 0.5, this.rng.random, null);
                    case 11:
                        t = this.level.slib.getTileRandom("backWall/rockStampEdgeRightTop", 0.5, 0.5, this.rng.random, null);
                    case 12:
                        t = this.level.slib.getTileRandom("backWall/rockStampSideDown", 0.5, 0.5, this.rng.random, null);
                    case 14:
                        t = this.level.slib.getTileRandom("backWall/rockStampEdgeRightDown", 0.5, 0.5, this.rng.random, null);
                        t = this.level.slib.getTileRandom("backWall/rockStampEdgeRightDown", 0.5, 0.5, this.rng.random, null);
                    default:
                        continue;
                }
                groupBackWallProps2 = this.groupBackWallProps;
                if (t == null) {
                    tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
                } else {
                    objectFromTile = groupBackWallProps2.getObjectFromTile(t);
                    if (objectFromTile != null) {
                        objectFromTile.content.addTransform(cx * 24, cy * 24, 1.0, 1.0, a, objectFromTile.curColor, t);
                    }
                }
            }
        }
    }

    public override function clear(): Void {
        super.clear();
        if (this.candleLights != null) {
            var candleLightsChildren: Array<h2d.Object<Dynamic>> = cast this.candleLights.children;
            var length2: Int = candleLightsChildren.length;
            for (var6 in 0...length2) {
                var e: h2d.Object<Dynamic>;
                e = candleLightsChildren[var6];
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var candleLights2: HSpriteBatch = this.candleLights;
        if (candleLights2 != null && candleLights2.parent != null) {
            candleLights2.parent.removeChild(candleLights2);
        }
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
        Assets.disposeAtlas(DynamicLoadAtlas.FxGoldGorger);
    }
}

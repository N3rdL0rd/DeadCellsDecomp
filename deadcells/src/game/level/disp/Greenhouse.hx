// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoZone;
import level.DynamicBiomeDisp;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Platform;
import level.Room;
import level.ScrollerMovementDirection;
import libs.Rand;
import libs.RandDeck;
import libs.RandList;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.misc.Lib;
import libs.tilemap.Compare;
import libs.tilemap.CornerType;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.SplitMode;
import light.Scatterer;
import shader.Foggy;
import shader.GlowKey;
import shader.LScatContrib;
import shader.Reflected;

enum __ClosureCtx_18660 {
    Ctx(arg0: haxe.ds.StringMap<Dynamic>, arg1: Float, arg2: Float, arg3: ((String) -> String), arg4: Greenhouse);
}

class Greenhouse extends DynamicBiomeDisp {
    public var fogs: Array<h2d.Bitmap>;
    public var glowShader: GlowKey;
    public var groupAlpha: StaticGeometryGroup;
    public var horizonCY: Int;
    public var horizonY: Float;
    public var centerX: Float;
    public var surfaceDeck: RandList;
    public var undergroundDeck: RandList;

    public function new(p: pr.Level, m: LevelMap, biome1: String, biome2: String) {
        var blendConf: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; } = { blendLights: true, blendCamDust: true, blendCamFog: true, blendAmbientFog: false, blendAmbient: false, blendGroundSmoke: true, blendShadows: false };
        super(p, m, biome1, biome2, blendConf, (cast Data.level.byId.get("Greenhouse") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        this.groupAlpha = new StaticGeometryGroup([this.level.slib], null);
        this.groupAlpha.setBlendMode(h2d.BlendMode.Alpha);
        super.addGroupToScroller(this.groupAlpha, Const.DP_ROOM_BACK);
        super.moveGroupInScroller(this.groupAlpha, ScrollerMovementDirection.Under);
        super.moveGroupInScroller(this.groupBackProps, ScrollerMovementDirection.Under);
        this.fxTorch = "fxTorchGreen";
        this.fxCauldron = "fxTorchBlue";
        this.fxBrasero = "fxTorchYellow";
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: 4438814, outer: 2509740 }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        this.glowShader = new GlowKey(colorsData);
        this.groupFrontWalls.addShader(this.glowShader);
        this.computeHorizonY();
        this.initJunkDecks();
    }

    public function computeHorizonY(): Void {
        var rooms: Array<Room> = cast this.lmap.rooms;
        var entranceRooms: Array<Room> = ([] : Array<Room>);
        for (var11 in rooms) {
            if (var11.name == "start") {
                entranceRooms.push(var11);
            }
        }
        if (entranceRooms.length > 0) {
            var entranceRoom: Room = entranceRooms[0];
            var entrance: Marker = entranceRoom.getMarker("SpecialEquipment", null);
            this.horizonCY = this.lmap.getGroundY(entranceRoom.x + entrance.cx, entranceRoom.y + entrance.cy) + 1;
            this.centerX = (entranceRoom.x + entrance.cx + entrance.width / 2.0) * 24.0;
        } else {
            this.horizonCY = 0;
        }
        this.horizonY = this.horizonCY * 24;
    }

    public override function render(): Void {
        super.render();
        var ncolSelector: Selector = new Selector(8, 9175194, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        var var13: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var17 in rects) {
            if (var17.wid >= 3 && var17.hei >= 3) {
                var13.push(var17);
            }
        }
        rects = var13;
        for (r in rects) {
            super.addTorch((r.x + r.wid * 0.5) * 24.0, (r.y + r.hei - 2) * 24, null);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.groupAlpha.dispose();
    }

    public function isInGreenhouse(r: Room): Bool {
        return r.rGroup == 75 || r.rGroup == 76 || r.rGroup == 77 || r.rGroup == 78;
    }

    public override function decorateLevel(): Void {
        for (x in 0...this.lmap.wid) {
            if (this.lmap.getRoomAt(x, this.horizonCY - 1) == null) super.addTile(this.groupFrontWallProps, "ground", x, this.horizonCY - 1, 0.0, 1.0, 0.0, 1.0, 512, null, null, null, null, null);
            for (y1 in this.horizonCY...this.lmap.hei) {
                if (this.lmap.getRoomAt(x, y1) == null) super.addTile(this.groupFrontWalls, "dirt", x, y1, 0.0, 0.0, 0.0, 0.0, 64, null, null, null, null, null);
            }
        }
        for (x in 0...this.lmap.wid) {
            var lm = this.lmap;
            var y = this.horizonCY;
            if ((((x >= 0 && x < lm.wid && y >= 0 && y < lm.hei) ? lm.decoGrid[x + y * lm.wid]: 0) & 8) != 0 || this.lmap.getRoomAt(x, this.horizonCY) == null) super.addTile(this.groupBackWallProps, "metalicBeam", x, this.horizonCY, 0.0, 0.0, 0.0, 0.0, 262144, null, null, null, null, null);
        }
        super.decorateLevel();
        var splitRectangle = function(rectangle: Rectangle, wid: Int, hei: Int, paddingWid: Int = 0, paddingHei: Int = 0, random: Bool = true, marginWid: Int = 0, marginHei: Int = 0): Array<Rectangle> {
            var cols: Int = Math.floor((rectangle.wid + marginWid * 2) / (wid + paddingWid + marginWid * 2));
            var lines: Int = Math.floor((rectangle.hei + marginHei * 2) / (hei + paddingHei + marginHei * 2));
            if (cols == 0 && rectangle.wid >= wid) {
                cols = 1;
                paddingWid = rectangle.wid - wid;
            }
            if (lines == 0 && rectangle.hei >= hei) {
                lines = 1;
                paddingHei = rectangle.hei - hei;
            }
            var ret: Array<Rectangle> = ([] : Array<Rectangle>);
            for (col in 0...cols) {
                for (lin in 0...lines) {
                    var x = rectangle.x + (col != 0 ? marginWid : 0) + col * (wid + paddingWid) + (if (random) {
                        var xRng: Rand = this.rng;
                        var xSeed = (xRng.seed * 16807.0) % 2147483647.0;
                        xRng.seed = xSeed;
                        ((Std.int(xSeed) & 1073741823) : Int) % ((paddingWid + 1) : Int);
                    } else 0);
                    var y = rectangle.y + (lin != 0 ? marginHei : 0) + lin * (hei + paddingHei) + (if (random) {
                        var yRng: Rand = this.rng;
                        var ySeed = (yRng.seed * 16807.0) % 2147483647.0;
                        yRng.seed = ySeed;
                        ((Std.int(ySeed) & 1073741823) : Int) % ((paddingHei + 1) : Int);
                    } else 0);
                    ret.push(new Rectangle(x, y, wid, hei));
                }
            }
            return ret;
        };
        {
            var selector: Selector = new Selector(8, 262170, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
            var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(selector, SplitMode.MinRects);
            rects = rects.filter(r -> r.y + r.hei < this.horizonCY);
            for (r in rects) {
                if (!this.placeWindowsInRect(r, 10, "windowBot", 2, "windowMid", 1, "windowTop", 6) && !this.placeWindowsInRect(r, 6, "fenetre5px_bas", 2, "fenetre5px_centre", 1, "fenetre5px_haut", 4)) {
                    this.placeWindowsInRect(r, 4, "fenetre3px_bas", 2, "fenetre3px_centre", 1, "fenetre3px_haut", 4);
                }
            }
        }
        {
            var selector: Selector = new Selector(8, 262810, Compare.Equal, 0, null);
            var rects = this.lmap.parser.getCoveringRectangles(selector, SplitMode.MinRects);
            var cutRects: Array<Rectangle> = ([] : Array<Rectangle>);
            for (rect in rects) {
                for (cutRect in splitRectangle(rect, 3, 4, 3, 1, true)) cutRects.push(cutRect);
            }
            cutRects = cutRects.filter(r -> r.y > this.horizonCY);
            if (cutRects.length == 0) {
                return;
            }
            var selectedRects: Array<Rectangle> = ([] : Array<Rectangle>);
            selectedRects.push(this.rng.arraySplice((cast cutRects : Array<Dynamic>)));
            var isFarAway: ((Rectangle) -> Bool) = function(rect: Rectangle): Bool {
                for (explored in selectedRects) {
                    if ((Math.abs(explored.y - (rect.y + rect.hei)) <= 5.0 || Math.abs(explored.y + explored.hei - rect.y) <= 5.0)
                    && (Math.abs(explored.x - (rect.x + rect.wid)) <= 5.0 || Math.abs(explored.x + explored.wid - rect.x) <= 5.0)) return false;
                }
                return true;
            };
            var farAway = cutRects.filter(isFarAway);
            while (farAway.length > 0) {
                var selected: Rectangle = this.rng.arraySplice(cast farAway);
                selectedRects.push(selected);
                farAway = cutRects.filter(isFarAway);
            }
            for (r in selectedRects) {
                super.addTile(this.groupBackWallProps, "stainedGlass", r.x, r.y, 0.0, 0.0, 0.0, 0.0, 262144, 262144, null, null, null, null);
                super.addDecoLight((r.x + r.wid / 2.0) * 24.0, (r.y + r.hei / 2.0) * 24.0, "GreenhouseRedWindow");
                var be: HSpriteBE = super.addFX("BloomStainedGlass", r.x, r.y, 0.3, 0.18);
                var val = (r.y - this.horizonCY) / 150.0;
                var alpha = 0.1 + (val < 0.0 ? 0.0 : (val > 1.0 ? 1.0: val)) * 0.5;
                be.a = alpha;
            }
        }
        {
            var selector: Selector = new Selector(768, 840, Compare.Equal, 0, null);
            var rects = this.lmap.parser.getCoveringRectangles(selector, SplitMode.MinRects);
            var cornerWid: Int = 5;
            var repeatWid: Int = 1;
            var hei: Int = 5;
            rects = rects.filter(r -> r.wid > cornerWid * 2 && r.y + r.hei < this.horizonCY - 1 && this.lmap.getRoomAt(r.x, r.y + r.hei + 1) != null && this.isInGreenhouse(this.lmap.getRoomAt(r.x, r.y + r.hei + 1))).filter(function(r) {
                var z = new DecoZone(null, null, null, null);
                z.xmin = r.x + 1;
                z.xmax = r.x + r.wid + 1;
                z.ymin = r.y + r.hei - 7;
                z.ymax = r.y + r.hei;
                z.init(this.lmap);
                return (z.flags & 64) == 0;
            });
            for (r in rects) {
                var cx = r.x;
                var cy = r.y + r.hei;
                var remainingWid = r.wid;
                super.addTile(this.groupFrontWallProps, "RoofLeft", cx + cornerWid - 1, cy, 1.0, 1.0, 1.0, 1.0, 524288, null, null, null, null, null);
                remainingWid -= cornerWid;
                cx += cornerWid;
                var deco = false;
                while (remainingWid >= repeatWid + cornerWid) {
                    super.addTile(this.groupFrontWallProps, "RoofCenter", cx, cy, 0.0, 1.0, 0.0, 1.0, 524288, null, null, null, null, null);
                    if (deco) super.addRandomPixelTile(this.groupFrontWallProps, "RoofDeco", cx * 24, (cy - hei + 1) * 24, 0.5, 1.0, null, null, null, null, null, null, null);
                    deco = !deco;
                    remainingWid -= repeatWid;
                    cx += repeatWid;
                }
                super.addTile(this.groupFrontWallProps, "RoofRight", r.x + r.wid - cornerWid, cy, 0.0, 1.0, 0.0, 1.0, 524288, null, null, null, null, null);
                super.addRandomPixelTile(this.groupFrontWallProps, "RoofDeco", (r.x + r.wid - cornerWid) * 24, (cy - hei + 1) * 24, 0.5, 1.0, null, null, null, null, null, null, null);
            }
        }
        {
            var selector = new Selector(768, 525128, Compare.Equal, 0, null);
            var rects = this.lmap.parser.getCoveringRectangles(selector, SplitMode.MinRects);
            rects = rects.filter(r -> this.lmap.getRoomAt(r.x, r.y + r.hei + 1) != null);
            for (r1 in rects) for (x in r1.x...r1.x + r1.wid) {
                var left = x == r1.x && !{ var lm = this.lmap;var xx = x - 1;var y = r1.y + r1.hei; (xx >= 0 && xx < lm.wid && y >= 0 && y < lm.hei)? (lm.collisions[xx + y * lm.wid] & 225) == 1: true; };
                var corner = left || (x == r1.x + r1.wid - 1 && !{ var lm = this.lmap;var xx = x + 1;var y = r1.y + r1.hei; (xx >= 0 && xx < lm.wid && y >= 0 && y < lm.hei)? (lm.collisions[xx + y * lm.wid] & 225) == 1: true; });
                if (corner) {
                    var tile = this.level.slib.getTileRandom("balustrade_corner", 0.0, 1.0, this.rng.random, null);
                    if (x != r1.x) tile.flipX();
                    super.addPixelTile(this.groupMainProps, tile, (x + (x != r1.x ? 1: 0)) * 24, (r1.y + r1.hei) * 24, null, null, null, null, null, null);
                } else super.addTile(this.groupMainProps, "balustrade", x, r1.y + r1.hei - 1, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
            }
            var rects1 = rects.filter(r -> r.wid > 6 && r.y > 5);
            if (rects1.length > 0) {
                var rng4: Rand = this.rng;
                var lastRect: Int = rects1.length - 1;
                var seed = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = seed;
                var r1 = rects1[(Std.int(seed) & 1073741823) % (lastRect + 1)];
                var rng2: Rand = this.rng;
                var lastX: Int = r1.wid - 2;
                var nextSeed = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = nextSeed;
                var skeletonX = 1 + (Std.int(nextSeed) & 1073741823) % (lastX - 1 + 1);
                var tile = this.level.slib.getTileRandom("exterieur/chillSkeleton", 0.5, 1.0, this.rng.random, null);
                if (skeletonX > r1.wid / 2.0) {
                    tile.flipX();
                }
                super.addPixelTile(this.groupFrontWallProps, tile, (r1.x + skeletonX) * 24, (r1.y + 1) * 24, 524544, 524288, null, null, null, null);
            }
        }
        {
            var selector = new Selector(8, 2883594, Compare.Equal, 0, null);
            var rects = this.lmap.parser.getCoveringRectangles(selector, SplitMode.Vertical);
            rects = rects.filter(r -> r.wid >= 5 && r.hei > 9);
            for (r1 in rects) {
                var abort: Bool = false;
                for (x in r1.x...r1.x + r1.wid + 1) {
                    var lm = this.lmap;
                    var y = r1.y + r1.hei + 1;
                    var blocked = x >= 0 && x < lm.wid && y >= 0 && y < lm.hei ? (lm.collisions[x + y * lm.wid] & 1) != 0: true;
                    if (!blocked) {
                        abort = true;
                        break;
                    }
                }
                if (abort) {
                    continue;
                }
                var px = (r1.x + r1.wid / 2.0) * 24.0;
                var py: Int = (r1.y + r1.hei) * 24;
                if (r1.hei > 12 && r1.wid > 6) {
                    var groupMainProps4: StaticGeometryGroup = this.groupMainProps;
                    var plant = r1.y > this.horizonCY ? "lettuceRedBig": "lettuceGreenBig";
                    super.addRandomPixelTile(groupMainProps4, plant, px, py, 0.5, 1.0, 524288, 786432, null, null, null, null, null);
                } else {
                    this.addFlask("FlaskBigRound", px, py, 0.5, 1.0, null);
                }
            }
        }
        {
            var selector = new Selector(64, 285475008, Compare.Equal, 0, null);
            var rects = this.lmap.parser.getCoveringRectangles(selector, SplitMode.MinRects);
            rects = rects.filter(r -> r.wid > 22 && r.hei > 20);
            var rng5: Rand = this.rng;
            var seed = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = seed;
            var rootsLeft: Int = 1 + ((Std.int(seed) & 1073741823) : Int) % 2;
            while (rects.length > 0 && rootsLeft > 0) {
                var r1: Rectangle = this.rng.arraySplice(cast rects);
                rootsLeft--;
                if (this.lmap.getRoomAt(r1.x, r1.y) != null) {
                    super.addTile(this.groupFrontWallProps, "gigaRoot", r1.x, r1.y, 0.0, 0.0, 0.0, 0.0, 262208, 262144, null, null, null, null);
                } else if (this.lmap.getRoomAt(r1.x, r1.y + r1.hei) != null) {
                    super.addTile(this.groupFrontWallProps, "gigaRoot", r1.x, r1.y + r1.hei - 21, 0.0, 0.0, 0.0, 0.0, 262208, 262144, null, null, null, null);
                } else if (this.lmap.getRoomAt(r1.x + r1.wid, r1.y) != null) {
                    super.addTile(this.groupFrontWallProps, "gigaRoot", r1.x + r1.wid - 23, r1.y, 0.0, 0.0, 0.0, 0.0, 262208, 262144, null, null, null, null);
                } else if (this.lmap.getRoomAt(r1.x + r1.wid, r1.y + r1.hei) != null) {
                    super.addTile(this.groupFrontWallProps, "gigaRoot", r1.x + r1.wid - 23, r1.y + r1.hei - 21, 0.0, 0.0, 0.0, 0.0, 262208, 262144, null, null, null, null);
                } else {
                    rootsLeft++;
                }
            }
        }
        {
            var selector = new Selector(64, 285475008, Compare.Equal, 0, null);
            var rects = this.lmap.parser.getCoveringRectangles(selector, SplitMode.MinRects);
            for (r1 in rects) {
                if (r1.wid >= 8 && r1.hei >= 9) {
                    var splitRects = splitRectangle(r1, 5, 6, 3, 3);
                    for (splitRect in splitRects) {
                        super.addTile(this.groupFrontWallProps, "platformDecoRoot", splitRect.x, splitRect.y, 0.0, 0.0, 0.0, 0.0, 262208, 262144, null, null, null, null);
                    }
                }
                var splitRects = ([] : Array<Rectangle>);
                if (r1.wid >= 5 && r1.hei >= 5) {
                    splitRects = splitRectangle(r1, 2, 2, 3, 3);
                } else {
                    if (r1.wid >= 3 && r1.hei >= 5) {
                        splitRects = splitRectangle(r1, 2, 2, 1, 3);
                    } else {
                        if (r1.wid >= 5 && r1.hei >= 3) {
                            splitRects = splitRectangle(r1, 2, 2, 3, 1);
                        }
                    }
                }
                for (splitRect in splitRects) {
                    super.addTile(this.groupFrontWallProps, "platformDecoMush", splitRect.x, splitRect.y, 0.0, 0.0, 0.0, 0.0, 262208, 262144, null, null, null, null);
                }
            }
        }
        {
            for (x in 0...this.lmap.wid) {
                for (y in 0...this.lmap.hei) {
                    var lmap16: LevelMap = this.lmap;
                    var cellFlags: Int;
                    if (x >= 0 && x < lmap16.wid && y >= 0 && y < lmap16.hei) {
                        cellFlags = lmap16.decoGrid[x + y * lmap16.wid];
                    } else {
                        cellFlags = 0;
                    }
                    var hasBackground: Bool;
                    if (cellFlags & 16384 != 0) {
                        var lmap17: LevelMap = this.lmap;
                        var backgroundFlags: Int;
                        if (x >= 0 && x < lmap17.wid && y >= 0 && y < lmap17.hei) {
                            backgroundFlags = lmap17.decoGrid[x + y * lmap17.wid];
                        } else {
                            backgroundFlags = 0;
                        }
                        hasBackground = backgroundFlags & 512 != 0;
                    } else {
                        hasBackground = false;
                    }
                    var canPlace: Bool;
                    if (hasBackground) {
                        var lmap18: LevelMap = this.lmap;
                        var obstacleFlags: Int;
                        if (x >= 0 && x < lmap18.wid && y >= 0 && y < lmap18.hei) {
                            obstacleFlags = lmap18.decoGrid[x + y * lmap18.wid];
                        } else {
                            obstacleFlags = 0;
                        }
                        canPlace = obstacleFlags & 2097152 == 0;
                    } else {
                        canPlace = false;
                    }
                    var placeLettuce: Bool;
                    if (canPlace) {
                        var rng6: Rand = this.rng;
                        var seed = (rng6.seed * 16807.0) % 2147483647.0;
                        rng6.seed = seed;
                        placeLettuce = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 > 0.5;
                    } else {
                        placeLettuce = false;
                    }
                    if (placeLettuce) {
                        var groupFrontWallProps14: StaticGeometryGroup = this.groupFrontWallProps;
                        var rng7: Rand = this.rng;
                        var seed = (rng7.seed * 16807.0) % 2147483647.0;
                        rng7.seed = seed;
                        var tileX: Int = x - 1 + ((Std.int(seed) & 1073741823) : Int) % 2;
                        var rng8: Rand = this.rng;
                        var nextSeed = (rng8.seed * 16807.0) % 2147483647.0;
                        rng8.seed = nextSeed;
                        var offsetX: Float = ((Std.int(nextSeed) & 1073741823) : Int) % 10007 / 10007.0;
                        var rng9: Rand = this.rng;
                        var lastSeed = (rng9.seed * 16807.0) % 2147483647.0;
                        rng9.seed = lastSeed;
                        super.addTile(groupFrontWallProps14, "veryCommon/lettuceGreenLittle", tileX, y, offsetX, 1.0, ((Std.int(lastSeed) & 1073741823) : Int) % 10007 / 10007.0, 1.0, null, null, null, null, null, null);
                    }
                }
            }
        }
        {
            for (x in 1...this.lmap.wid - 1) {
                var lmap19: LevelMap = this.lmap;
                var cellY: Int = this.horizonCY - 1;
                var flags: Int;
                if (x >= 0 && x < lmap19.wid && cellY >= 0 && cellY < lmap19.hei) {
                    flags = lmap19.decoGrid[x + cellY * lmap19.wid];
                } else {
                    flags = 0;
                }
                var hasBackWall: Bool;
                if (flags & 256 != 0) {
                    var lmap20: LevelMap = this.lmap;
                    var backY: Int = this.horizonCY - 1;
                    var backFlags: Int;
                    if (x >= 0 && x < lmap20.wid && backY >= 0 && backY < lmap20.hei) {
                        backFlags = lmap20.decoGrid[x + backY * lmap20.wid];
                    } else {
                        backFlags = 0;
                    }
                    hasBackWall = backFlags & 65536 != 0;
                } else {
                    hasBackWall = false;
                }
                var hasWall: Bool;
                if (hasBackWall) {
                    var lmap21: LevelMap = this.lmap;
                    var wallY: Int = this.horizonCY - 1;
                    var wallFlags: Int;
                    if (x >= 0 && x < lmap21.wid && wallY >= 0 && wallY < lmap21.hei) {
                        wallFlags = lmap21.decoGrid[x + wallY * lmap21.wid];
                    } else {
                        wallFlags = 0;
                    }
                    hasWall = wallFlags & 512 != 0;
                } else {
                    hasWall = false;
                }
                if (hasWall && this.lmap.getRoomAt(x, this.horizonCY - 1) == null) {
                    var lmap22: LevelMap = this.lmap;
                    var leftX: Int = x - 1;
                    var leftY: Int = this.horizonCY - 1;
                    var left: Bool = leftX >= 0 && leftX < lmap22.wid && leftY >= 0 && leftY < lmap22.hei ? (lmap22.collisions[leftX + leftY * lmap22.wid] & 225) == 1 : true;
                    var z: DecoZone = new DecoZone(null, null, null, null);
                    z.xmin = (left ? x : x - 11);
                    z.xmax = (!left ? x : x - 11);
                    z.ymin = this.horizonCY - 17;
                    z.ymax = this.horizonCY;
                    z.init(this.lmap);
                    var checkX: Int = x + (left ? -1 : 1);
                    var ys: Array<Int> = ([] : Array<Int>);
                    for (y in this.horizonCY - 17...this.horizonCY) {
                        ys.push(y);
                    }
                    ys = ys.filter(function(y) {
                        var lm = this.lmap;
                        return !(checkX >= 0 && checkX<lm.wid && y >= 0 && y < lm.hei ? (lm.collisions[checkX + y * lm.wid] & 225) == 1: true);
                    });
                    if (z.flags & 524362 == 0 && ys.length == 0) {
                        var levelSlib2: SpriteLib = this.level.slib;
                        var tile = levelSlib2.getTileRandom("butress", 0.0, 1.0, this.rng.random, null);
                        if (!left) {
                            tile.flipX();
                        }
                        super.addPixelTile(this.groupFrontWallProps, tile, (x + (left ? 0 : 1)) * 24, this.horizonY, 786432, null, null, null, null, null);
                    }
                }
            }
        }
        {
            var selector = new Selector(65792, 328008, Compare.Equal, 0, null);
            var rects = this.lmap.parser.getCoveringRectangles(selector, SplitMode.Vertical);
            rects = rects.filter(r -> r.hei > 10 && r.x > 0 && r.x < this.lmap.wid - 1);
            var cutRects = ([] : Array<Rectangle>);
            for (r in rects) {
                var n = Math.floor(r.hei / 10.0);
                var hei = Math.floor(r.hei / n);
                for (i in 0...n) {
                    var nr: Rectangle = new Rectangle();
                    nr.x = r.x;
                    nr.y = ((r.y + i * hei) : Int);
                    nr.wid = r.wid;
                    nr.hei = hei;
                    cutRects.push(nr);
                }
            }
            for (r in cutRects) {
                var roomAt7: Room = this.lmap.getRoomAt(r.x - 1, r.y);
                var flip: Bool = roomAt7 != null;
                var levelSlib3: SpriteLib = this.level.slib;
                var tile = levelSlib3.getTileRandom("bramblesExt", 0.0, 0.0, this.rng.random, null);
                var rng12: Rand = this.rng;
                var rHei4: Int = r.hei;
                var maxOffset: Int = rHei4 - ((Math.ceil(tile.height / 24.0)) : Int);
                var seed: Float = (rng12.seed * 16807.0) % 2147483647.0;
                rng12.seed = seed;
                var offsetY: Int = ((Std.int(seed) & 1073741823) : Int) % ((maxOffset + 1) : Int);
                if (!flip) {
                    tile.flipX();
                }
                super.addPixelTile(this.groupFrontWallProps, tile, (r.x + (flip ? 0 : 1)) * 24, (r.y + offsetY + 1) * 24, 262144, null, null, null, null, null);
            }
        }
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        super.renderFrontCorner(type, cx, cy, wid, hei, stonePF);
        var var12: Bool;
        if (wid > 4 && hei > 3) {
            var lmap2: LevelMap = this.lmap;
            var var39: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
            var12 = var39 & 8 != 0;
        } else {
            var12 = false;
        }
        if (var12) {
            var rng2: Rand;
            var var48: Float;
            var rng3: Rand;
            var var75: Float;
            switch (type) {
                case BotRight:
                    rng2 = this.rng;
                    var48 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var48;
                    if (((Std.int(var48) & 1073741823) : Int) % 10007 / 10007.0 > 0.3) {
                        super.addRandomPixelTile(this.groupGameplayProps, "bottomCorner_right", (cx + 1) * 24, (cy + 1) * 24, 1.0, 1.0, 524288, 524288, null, null, null, null, null);
                    }
                case BotLeft:
                    rng3 = this.rng;
                    var75 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var75;
                    if (((Std.int(var75) & 1073741823) : Int) % 10007 / 10007.0 > 0.3) {
                        super.addRandomPixelTile(this.groupGameplayProps, "bottomCorner_left", (cx - 0.5) * 24.0, (cy + 1) * 24, 0.0, 1.0, 524288, 524288, null, null, null, null, null);
                    }
                default:
                    return;
            }
        }
    }

    public function addFlask(groupName: String, px: Float, py: Float, rx: Float = 0.0, ry: Float = 0.0, i: Null<Int>): Void {
        var var48: String = "flask/" + groupName;
        groupName = var48;
        if (i == null) {
            var rng2: libs.Rand = this.rng;
            var levelSlib: libs.heaps.slib.SpriteLib = this.level.slib;
            var var49: String = var48 + "_alpha";
            var var16: Int = 0;
            if (var49 == null || var16 < 0 || !levelSlib.groups.exists(var49) || var16 >= (levelSlib.groups.get(var49) : libs.heaps.slib.LibGroup).frames.length) {
                throw "Unknown group " + var49;
            }
            var var53: libs.heaps.slib.LibGroup;
            if (var49 == null) {
                var53 = levelSlib.currentGroup;
            } else {
                var53 = levelSlib.groups.get(var49);
            }
            var framesLength: Int = var53.frames.length;
            var var26: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var26;
            i = ((Std.int(var26) & 1073741823) : Int) % framesLength;
        }
        var levelSlib5: libs.heaps.slib.SpriteLib = this.level.slib;
        var var60: String = groupName + "_BG";
        var var61: libs.heaps.slib.LibGroup;
        if (var60 == null) {
            var61 = levelSlib5.currentGroup;
        } else {
            var61 = levelSlib5.groups.get(var60);
        }
        var var29: Bool;
        if (var61 != null) {
            var levelSlib2: libs.heaps.slib.SpriteLib = this.level.slib;
            var var65: String = groupName + "_BG";
            var var66: libs.heaps.slib.LibGroup;
            if (var65 == null) {
                var66 = levelSlib2.currentGroup;
            } else {
                var66 = levelSlib2.groups.get(var65);
            }
            var29 = var66.frames.length > cast(i, Int);
        } else {
            var29 = false;
        }
        var tile: h2d.Tile;
        var t: h2d.Tile;
        if (var29) {
            tile = this.level.slib.getTile(groupName + "_BG", i, rx, ry);
            t = super.addPixelTile(this.groupBackProps, tile, px, py, 524288, 524290, null, null);
        }
        var levelSlib6: libs.heaps.slib.SpriteLib = this.level.slib;
        var var79: String = groupName + "_alpha";
        var var80: libs.heaps.slib.LibGroup;
        if (var79 == null) {
            var80 = levelSlib6.currentGroup;
        } else {
            var80 = levelSlib6.groups.get(var79);
        }
        var var43: Bool;
        if (var80 != null) {
            var levelSlib3: libs.heaps.slib.SpriteLib = this.level.slib;
            var var84: String = groupName + "_alpha";
            var var85: libs.heaps.slib.LibGroup;
            if (var84 == null) {
                var85 = levelSlib3.currentGroup;
            } else {
                var85 = levelSlib3.groups.get(var84);
            }
            var43 = var85.frames.length > cast(i, Int);
        } else {
            var43 = false;
        }
        if (var43) {
            tile = this.level.slib.getTile(groupName + "_alpha", i, rx, ry);
            t = super.addPixelTile(this.groupAlpha, tile, px, py, null, null, null, null);
        }
        var levelSlib7: libs.heaps.slib.SpriteLib = this.level.slib;
        var var104: libs.heaps.slib.LibGroup;
        if (groupName == null) {
            var104 = levelSlib7.currentGroup;
        } else {
            var104 = levelSlib7.groups.get(groupName);
        }
        var var47: Bool;
        if (var104 != null) {
            var levelSlib4: libs.heaps.slib.SpriteLib = this.level.slib;
            var var108: libs.heaps.slib.LibGroup;
            if (groupName == null) {
                var108 = levelSlib4.currentGroup;
            } else {
                var108 = levelSlib4.groups.get(groupName);
            }
            var47 = var108.frames.length > cast(i, Int);
        } else {
            var47 = false;
        }
        if (var47) {
            tile = this.level.slib.getTile(groupName, i, rx, ry);
            t = super.addPixelTile(this.groupMainProps, tile, px, py, null, null, null, null);
        }
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        var var13: Int;
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int = r.x + m.cx;
            var mcy: Int = r.y + m.cy;
            var mCustomId: String = m.customId;
            switch (mCustomId) {
                case "bigWindow":
                    if (mcy < this.horizonCY) {
                        this.placeWindow(mcx, mcy + m.height - 1, m.height, 10, "windowBot", 2, "windowMid", 1, "windowTop", 6);
                    }
                case "dome":
                    super.addRandomPixelTile(this.groupFrontWallProps, "dome", (mcx - 0.5) * 24.0, (mcy + 1) * 24, 0.0, 1.0, null, null, null, null, null, null, null);
                case "fountainBig_0":
                    if (this.horizonCY < mcy) {
                        (new en.deco.GreenhouseFountainBig(this.level, mcx, mcy + 1)).init();
                    }
                case "fountainDouble":
                    (new en.deco.GreenhouseDoubleFountain(this.level, mcx + (m.width >> 1), mcy + m.height - 1)).init();
                case "fountainSmall":
                    (new en.deco.GreenhouseFountain(this.level, mcx + 2, mcy, 2)).init();
                case "mediumWindow":
                    if (mcy < this.horizonCY) {
                        this.placeWindow(mcx, mcy + m.height - 1, m.height, 6, "fenetre5px_bas", 2, "fenetre5px_centre", 1, "fenetre5px_haut", 4);
                    }
                case "redWindow":
                    super.addTile(this.groupBackWallProps, "stainedGlass", mcx, mcy, 0.0, 0.0, 0.0, 0.0, 262144, 262144, null, null, null, null);
                    super.addDecoLight((mcx + m.width / 2.0) * 24.0, (mcy + m.height / 2.0) * 24.0, "GreenhouseRedWindow");
                    var be: HSpriteBE = super.addFX("BloomStainedGlass", mcx, mcy, 0.3, 0.18);
                    be.a = 0.6;
                case "roundWindow":
                    if (mcy < this.horizonCY) {
                        super.addTile(this.groupBackWalls, "windowSquare", mcx, mcy, 0.0, 0.0, 0.0, 0.0, 262160, 262144, null, null, null, null);
                    }
                case "smallWindow":
                    if (mcy < this.horizonCY) {
                        this.placeWindow(mcx, mcy + m.height - 1, m.height, 4, "fenetre3px_bas", 2, "fenetre3px_centre", 1, "fenetre3px_haut", 4);
                    }
                default:
                    continue;
            }
        }
        var potentialPlaces: Array<DecoZone> = ([] : Array<DecoZone>);

        for (marker in r.getMarkersOfType("Water")) {
            if (r.y + marker.cy > this.horizonCY && r.y + marker.cy - 3 < this.horizonCY) {
                continue;
            }
            for (x in 0...marker.width - 3) {
                var z = new DecoZone(null, null, null, null);
                z.xmin = r.x + marker.cx + x;
                z.xmax = z.xmin + 3;
                z.ymin = r.y + marker.cy - 4;
                z.ymax = z.ymin + 3;
                z.init(this.lmap);
                if (z.flags & 8 != 0 && z.flags & 278738 == 0) {
                    potentialPlaces.push(z);
                }
            }
        }
        if (potentialPlaces.length > 0) {
            var z:DecoZone = this.rng.arrayPick((cast potentialPlaces : Array<Dynamic>));
            for (cy in z.ymin...z.ymax) {
                for (cx in z.xmin...z.xmax) {
                    var lmap2: LevelMap = this.lmap;
                    var rpGrid = lmap2.decoGrid;
                    rpGrid[cx + cy * lmap2.wid] = lmap2.decoGrid[cx + cy * lmap2.wid] | 262144;
                }
            }
            (new en.deco.GreenhouseFountain(this.level, z.xmin + 2, z.ymin, 1)).init();
        }
        if (r.rTemplate == "GH_Entrance") {
            var entranceMarker: Marker = r.getMarker("SpecialEquipment", null);
            var centerX: Float = (r.getMarkerCenter(entranceMarker).cx + 0.5) * 24.0;
            var lmap3: LevelMap = this.lmap;
            var pf: Platform = lmap3.platformGrid[r.x + entranceMarker.cx + this.horizonCY * lmap3.wid];
            super.addRandomPixelTile(this.groupBackWallProps, "SmallWall_Corner", pf.left * 24, this.horizonY, 0.0, 1.0, 524288, null, null, null, null, null, null);
            var cornerTile: h2d.Tile = this.level.slib.getTileRandom("SmallWall_Corner", 0.0, 1.0, this.rng.random, null);
            cornerTile.flipX();
            super.addPixelTile(this.groupBackWallProps, cornerTile, (pf.left + pf.wid - 1 + 1) * 24, this.horizonY, 524288, null, null, null, null, null);
            var randDeck: RandDeck = new RandDeck(this.rng.random);
            var frames = (this.level.slib.groups.get("SmallWall") : LibGroup).frames;
            for (i in 0...frames.length) {
                if (frames[i] != null) {
                    randDeck.push(i);
                }
            }
            randDeck.shuffle();
            var x1: Int = (pf.left + 3) * 24;
            var rpEnd = pf.left + pf.wid - 1 - 2;
            var wid: Int = (rpEnd - (pf.left + 3)) * 24;
            var remainingWid: Int = wid;
            while (remainingWid > 0) {
                var tile: h2d.Tile = this.level.slib.getTile("SmallWall", (randDeck.pop(): Null<Int>), 0.0, 1.0, null);
                var rng2: Rand = this.rng;
                var var356: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var356;
                var flip: Bool = ((Std.int(var356) & 1073741823) : Int) % 10007 / 10007.0 > 0.5;
                if (flip) {
                    tile.flipX();
                }
                if (remainingWid < tile.width) {
                    continue;
                }
                remainingWid -= tile.width;
                var offset: Int = (flip ? tile.width : 0);
                var t: h2d.Tile = super.addPixelTile(this.groupBackWallProps, tile, x1 + offset, this.horizonY, 524288, null, null, null, null, null);

                var var379: Int = (t != null ? t.width : 24);
                x1 += var379;
            }
        } else {
            if (r.rTemplate == "GH_Entrance") {
            }
        }
    }

    public function placeWindowsInRect(r: Rectangle, winW: Int, nameBot: String, botHei: Int, nameMid: String, midHei: Int, nameTop: String, topHei: Int): Bool {
        var winH: Int = botHei + midHei + topHei;
        var windowWid: Int;
        var winMargin: Int;
        var var34: Int;
        var var17: Int;
        if (r.wid >= winW && r.hei >= winH) {
            var nWindows: Int = Math.floor(r.wid / winW);
            windowWid = Math.floor(r.wid / nWindows);
            winMargin = Math.floor((r.wid - windowWid * nWindows) / 2.0);
            var34 = 0;
            var17 = nWindows;
        } else {
            return false;
        }
        for (i in var34...var17) {
            var cx: Int;
            cx = r.x + winMargin + windowWid * i + (windowWid >> 1) - (winW >> 1);
            var cy: Int;
            cy = r.y + r.hei - 1;
            this.placeWindow(cx, cy, r.hei, winW, nameBot, botHei, nameMid, midHei, nameTop, topHei);
        }
        return true;
    }

    public function placeWindow(cx: Int, cy: Int, hei: Int, wid: Int, nameBot: String, botHei: Int, nameMid: String, midHei: Int, nameTop: String, topHei: Int): Void {
        super.addTile(this.groupBackWalls, nameBot, cx, cy, 0.0, 1.0, 0.0, 1.0, 262160, 262144, null, null, null, null);
        super.addDecoLight((cx + wid / 1.5) * 24.0, (cy - botHei / 2.0) * 24.0, "GreenhouseOutsideWindow");
        var remainingHei: Int = hei - botHei;
        cy -= botHei;
        while (remainingHei >= topHei + midHei) {
            super.addTile(this.groupBackWalls, nameMid, cx, cy, 0.0, 1.0, 0.0, 1.0, 262160, 262144, null, null, null, null);
            var var75: Float = (cx + wid / 1.5) * 24.0;
            var var76: Float = cy;
            super.addDecoLight(var75, (var76 - midHei / 2.0) * 24.0, "GreenhouseOutsideWindow");
            remainingHei -= midHei;
            cy -= midHei;
        }
        super.addTile(this.groupBackWalls, nameTop, cx, cy, 0.0, 1.0, 0.0, 1.0, 262160, 262144, null, null, null, null);
        super.addDecoLight((cx + wid / 1.5) * 24.0, (cy - topHei / 2.0) * 24.0, "GreenhouseOutsideWindow");
    }

    public override function generateParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Parallax {
        var var37: h2d.BlendMode;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var limitBounds: h2d.col.Bounds = new h2d.col.Bounds();
        limitBounds.xMin = lmapBounds.xMin;
        limitBounds.yMin = lmapBounds.yMin;
        limitBounds.xMax = lmapBounds.xMax;
        limitBounds.yMax = lmapBounds.yMax;
        var tile: h2d.Tile = this.level.slib.getTileRandom(inf.tileName, inf.pivotX, inf.pivotY, this.rng.random, null);
        if (inf.props.aboveSurface == true) {
            limitBounds.yMax = limitBounds.yMin + (this.horizonY - tile.height * (1.0 - inf.pivotY));
        } else {
            if (inf.props.aboveSurface == false) {
                limitBounds.yMin = this.horizonY + 24.0;
            }
        }
        var p: Parallax = super.createBoundedParallax(super.getDepthFromInfos(inf), limitBounds, inf.scrollX, inf.scrollY);
        p.posChanged = true;
        var var81: Float = (limitBounds.xMax - limitBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        var var85: Float = (cast(inf.props.customCentered, Bool) ? this.centerX : 0.0);
        p.x = var81 + var85;
        p.posChanged = true;
        p.y = (limitBounds.yMax - limitBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int) + limitBounds.yMin;
        var var33: h2d.Bitmap;
        var bitmap: h2d.Bitmap;
        if (inf.scatter) {
            var scatterer: Scatterer = new Scatterer(p);
            var33 = new h2d.Bitmap(tile, scatterer);
            bitmap = var33;
            super.applyScatterConf(scatterer, this.lmap.biome.scatterConf);
        } else {
            var33 = new h2d.Bitmap(tile, p);
            bitmap = var33;
        }
        if (inf.scaling.type != 0) {
            if (inf.scaling.type == 1) {
                var pVwid: Float;
                pVwid = p.vwid;
                var33.posChanged = true;
                var33.scaleX = ((limitBounds.xMax - limitBounds.xMin - pVwid) * p.scrollX + pVwid) / tile.width;
                var pVhei: Float;
                pVhei = p.vhei;
                var33.posChanged = true;
                var33.scaleY = ((limitBounds.yMax - limitBounds.yMin - pVhei) * p.scrollY + pVhei) / tile.height;
            }
            var33.posChanged = true;
            var scaleX2: Float = var33.scaleX;
            var var139: Null<Float> = (cast(inf.scaling.scaleX, Float) > 0.0 ? inf.scaling.scaleX : cast 1);
            var33.scaleX = scaleX2 * cast(var139, Float);
            var33.posChanged = true;
            var scaleY2: Float = var33.scaleY;
            var var151: Null<Float> = (cast(inf.scaling.scaleY, Float) > 0.0 ? inf.scaling.scaleY : cast 1);
            var33.scaleY = scaleY2 * cast(var151, Float);
        }
        if (inf.props.flipY == true) {
            tile.flipY();
        }
        if (inf.props.flipX == true) {
            tile.flipX();
        }
        var infBlendMode: Int = inf.blendMode;
        switch ((infBlendMode : SwitchCases.BlendModeCase)) {
            case 0:
                var37 = h2d.BlendMode.None;
            case 1:
                var37 = h2d.BlendMode.Alpha;
            case 2:
                var37 = h2d.BlendMode.Add;
            case 3:
                var37 = h2d.BlendMode.AlphaAdd;
            case 4:
                var37 = h2d.BlendMode.SoftAdd;
            case 5:
                var37 = h2d.BlendMode.Multiply;
            case 6:
                var37 = h2d.BlendMode.Erase;
            case 7:
                var37 = h2d.BlendMode.Screen;
            case 8:
                var37 = h2d.BlendMode.Sub;
            case 9:
                var37 = h2d.BlendMode.Max;
            case 10:
                var37 = h2d.BlendMode.Min;
        }
        var33.blendMode = var37;
        if (inf.color != null) {
            var color2: h3d.Vector = var33.color;
            var var179: Int = -16777216 | cast(inf.color, Int);
            color2.x = (var179 >> 16 & 255) / 255.0;
            color2.y = (var179 >> 8 & 255) / 255.0;
            color2.z = (var179 & 255) / 255.0;
            color2.w = (var179 >>> 24) / 255.0;
        }
        if (inf.props.alpha != null) {
            var propsAlpha: Null<Float> = inf.props.alpha;
            var33.alpha = cast(propsAlpha, Float);
        }
        if (inf.reflected) {
            var reflected2: Reflected = new Reflected(this.level.scroller.reflectFarY);
            (cast var33.addShader(reflected2) : Reflected);
        }
        if (inf.isCloud) {
            if (this.cloudShader == null) {
                super.initCloudShader();
            }
            var color3: h3d.Vector = var33.color;
            var cloudColor2: h3d.Vector = this.cloudColor;
            color3.x = cloudColor2.x;
            color3.y = cloudColor2.y;
            color3.z = cloudColor2.z;
            color3.w = cloudColor2.w;
            (cast var33.addShader(this.cloudShader) : Foggy);
        }
        if (inf.innerGlow != null && inf.outerGlow != null) {
            var colorData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = cast { inner: cast(inf.innerGlow, Int), outer: inf.outerGlow };
            var glowShader: GlowKey = null;
            for (shader_ in this.parallaxGlowShaders) {
                if (shader_.hasColorData(colorData)) {
                    glowShader = shader_;
                    break;
                }
            }
            if (glowShader == null) {
                glowShader = new GlowKey([colorData]);
                this.groupBackWallProps.addShader(glowShader);
                this.parallaxGlowShaders.push(glowShader);
            }
            (cast bitmap.addShader(glowShader) : GlowKey);
        }
        if ((inf : Data.Level_parallax).layer != null) {
            super.applyLayerConf(bitmap, (inf : Data.Level_parallax).layer.id);
        }
        return p;
    }

    public override function generateParallaxGroup(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): ParallaxGroup {
        var self = this;
        var var31: h2d.BlendMode;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var limitBounds: h2d.col.Bounds = new h2d.col.Bounds();
        limitBounds.xMin = lmapBounds.xMin;
        limitBounds.yMin = lmapBounds.yMin;
        limitBounds.xMax = lmapBounds.xMax;
        limitBounds.yMax = lmapBounds.yMax;
        if (inf.props.aboveSurface == true) {
            limitBounds.yMax = limitBounds.yMin + this.horizonY;
        } else {
            if (inf.props.aboveSurface == false) {
                limitBounds.yMin = this.horizonY + 24.0;
            }
        }
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var p: ParallaxGroup = super.createBoundedParallaxGroup(levelSlib.pages[0], super.getDepthFromInfos(inf), limitBounds, null, inf.scrollX, inf.scrollY, null, null);
        p.posChanged = true;
        p.x = (limitBounds.xMax - limitBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        p.posChanged = true;
        p.y = (limitBounds.yMax - limitBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int) + limitBounds.yMin;
        var infBlendMode: Int = inf.blendMode;
        switch ((infBlendMode : SwitchCases.BlendModeCase)) {
            case 0:
                var31 = h2d.BlendMode.None;
            case 1:
                var31 = h2d.BlendMode.Alpha;
            case 2:
                var31 = h2d.BlendMode.Add;
            case 3:
                var31 = h2d.BlendMode.AlphaAdd;
            case 4:
                var31 = h2d.BlendMode.SoftAdd;
            case 5:
                var31 = h2d.BlendMode.Multiply;
            case 6:
                var31 = h2d.BlendMode.Erase;
            case 7:
                var31 = h2d.BlendMode.Screen;
            case 8:
                var31 = h2d.BlendMode.Sub;
            case 9:
                var31 = h2d.BlendMode.Max;
            case 10:
                var31 = h2d.BlendMode.Min;
        }
        p.blendMode = var31;
        if (inf.color != null) {
            var pColor: h3d.Vector = p.color;
            var infColor: Int = cast(inf.color, Int);
            pColor.x = (infColor >> 16 & 255) / 255.0;
            pColor.y = (infColor >> 8 & 255) / 255.0;
            pColor.z = (infColor & 255) / 255.0;
            pColor.w = (infColor >>> 24) / 255.0;
        }
        if (inf.props.alpha != null) {
            var propsAlpha: Null<Float> = inf.props.alpha;
            p.alpha = cast(propsAlpha, Float);
        }
        if (inf.isCloud) {
            if (this.cloudShader == null) {
                super.initCloudShader();
            }
            var pColor2: h3d.Vector = p.color;
            var cloudColor2: h3d.Vector = this.cloudColor;
            pColor2.x = cloudColor2.x;
            pColor2.y = cloudColor2.y;
            pColor2.z = cloudColor2.z;
            pColor2.w = cloudColor2.w;
            (cast p.addShader(this.cloudShader) : Foggy);
        }
        if ((inf : Data.Level_parallax).layer != null) {
            super.applyLayerConf(p, (inf : Data.Level_parallax).layer.id);
        }
        var levelSlib2: SpriteLib = this.level.slib;
        var infTileName: String = inf.tileName;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var112 in ((infTileName == null ? levelSlib2.currentGroup : levelSlib2.groups.get(infTileName))).anim) {
            var tile2: h2d.Tile = self.level.slib.getTile(inf.tileName, var112, inf.pivotX, inf.pivotY, null);
            if (inf.props.flipY == true) {
                tile2.flipY();
            }
            if (inf.props.flipX == true) {
                tile2.flipX();
            }
            tiles.push(tile2);
        }
        if (inf.fill.hfill != 0) {
            var onAdd: ((Float, Float, Int) -> Void) = null;
            if (inf.fill.vfill != 0) {
                var parallaxOnAddCallback: ((Float, Null<Float>, Int) -> Void) = super.getParallaxOnAddCallback(p, tiles, inf);
                var var55: ((Float, Float, Int) -> Void) = parallaxOnAddCallback;
                onAdd = var55;
            }
            if (inf.fill.hfill == 1) {
                var density: Null<Float> = (cast(inf.fill.densityX, Float) > 0.0 ? inf.fill.densityX : 1.0);
                p.hfill(tiles, cast(inf.fill.offsetY, Float), null, null, density, this.rng.random, onAdd);
            } else {
                if (inf.fill.hfill == 2) {
                    p.hfillRand(tiles, cast(inf.fill.offsetY, Float), null, null, cast(inf.fill.minSpaceX, Int), cast(inf.fill.maxSpaceX, Int), this.rng.random, onAdd, (null : h2d.Tile));
                }
            }
        } else {
            if (inf.fill.vfill != 0) {
                super.parallaxVFill(p, tiles, inf, this.rng.random, null);
            }
        }
        return p;
    }

    public override function renderParallax(infos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, parallaxName: String): Void {
        var self = this;
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        this.fogs = ([] : Array<h2d.Bitmap>);
        if (infos.name == "clouds" || parallaxName == "clouds") {
            var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
            var limitBounds: h2d.col.Bounds = new h2d.col.Bounds();
            limitBounds.xMin = lmapBounds.xMin;
            limitBounds.yMin = lmapBounds.yMin;
            limitBounds.xMax = lmapBounds.xMax;
            limitBounds.yMax = lmapBounds.yMax;
            var horizon: Float = this.horizonY;
                limitBounds.yMax = limitBounds.yMin + horizon;
            var p: ParallaxBatch = new ParallaxBatch(t, limitBounds, this.level.viewport, null);
            this.level.scroller.addChildAt(p, Const.DP_BACKGROUND);
            p.hasRotationScale = false;
            this.parallaxes.insert(5, p);
            super.applyLayerConf(p, "BackgroundFar", true);
            (cast p.addShader(new LScatContrib(0.25)) : LScatContrib);
            p.blendMode = h2d.BlendMode.Alpha;
            var pivotX: Null<Float> = null;
            var pivotY: Null<Float> = null;
            var var96: String = "bg/" + "cloud";
            var var100: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
            for (var103 in ((var96 == null ? atlas.currentGroup : atlas.groups.get(var96))).anim) {
                var100.push(atlas.getTile(var96, var103, pivotX, pivotY));
            }
            var cloudTiles: Array<h2d.Tile> = var100;
            var cloudAvgArea: Float = 0.0;
            var cloudMinScrollX: Float = infos.scrollX;
            var cloudMinScrollY: Float = infos.scrollY;
            for (c in cloudTiles) {
                cloudAvgArea += c.width * c.height;
            }
            cloudAvgArea /= cloudTiles.length;
            var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
            var var118: Float = lmapBounds2.xMax - lmapBounds2.xMin;
            var var120: Float = this.horizonY - 200.0;
            var bounds: h2d.col.Bounds = new h2d.col.Bounds();
            bounds.xMin = 0.0;
            bounds.yMin = 0.0;
            bounds.xMax = var118;
            bounds.yMax = var120;
            var density: Float = 0.33;
            var nclouds: Int = Std.int((bounds.xMax - bounds.xMin) * (bounds.yMax - bounds.yMin) / cloudAvgArea * cloudMinScrollX * density);
            var points: Array<h2d.col.Point> = cast tool.VoronoiExt.genPoints(this.rng, Const.VORONOI_EPSILON, 0.0, 0.0, bounds.xMax - bounds.xMin, bounds.yMax - bounds.yMin, nclouds);
            var diag: h2d.col.Voronoi.Diagram = this.voronoi.compute(points, bounds);
            diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
            diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
            diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
            diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
            diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
            diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
            var layers: Array<ParallaxLayer> = ([] : Array<ParallaxLayer>);
            layers.push(p.createLayer(0, cloudMinScrollX, cloudMinScrollY));
            layers.push(p.createLayer(0, cloudMinScrollX + 0.1, cloudMinScrollY + 0.1));
            layers.push(p.createLayer(0, cloudMinScrollX + 0.2, cloudMinScrollY + 0.2));
            for (p1 in points) {
                var l: ParallaxLayer;
                l = this.rng.arrayPick((cast layers : Array<Dynamic>));
                var e: ParallaxElement;
                var tileName: String = "bg/" + "cloud";
                e = l.alloc(atlas.getTileRandom(tileName, 0.5, 0.5, self.rng.random, null));
                e.setPosition(p1.x, p1.y);
            }
        } else {
            if (infos.name == "bulbi" || parallaxName == "bulbi") {
                super.renderParallax(infos, parallaxName);
            } else {
                if (this.lmap == null || this.lmap.rooms[0] == null || !this.lmap.rooms[0].isInZBranch() || !cast(infos.props.disableInZDoor, Bool)) {
                    super.renderParallax(infos, parallaxName);
                }
            }
        }
    }

    public function initJunkDecks(): Void {
        var groups: haxe.ds.StringMap<LibGroup> = this.level.slib.groups;
        var rx: Float = 0.0;
        var ry: Float = 1.0;
        var getRootName: ((String) -> String) = function(groupName: String): String {
            if (groupName.indexOf("_alpha", null) == groupName.length - 6) {
                return groupName.substring(0, groupName.length - 6);
            }
            if (groupName.indexOf("_BG", null) == groupName.length - 3) {
                return groupName.substring(0, groupName.length - 3);
            }
            return groupName;
        };
        var loadFromFolder: ((String) -> RandDeck) = (function(path: String): RandDeck {
            var ret: RandDeck = new RandDeck(this.rng.random);
            var groupLoaded: Array<String> = ([] : Array<String>);
            var k: { function hasNext(): Bool; function next(): String; } = groups.keys();
            while (k.hasNext()) {
                var k1: String = k.next();
                var var21: Bool = k1.indexOf(path, null) == 0 && ({
                    var var16: String = getRootName(k1);
                    k1 = var16;
                    groupLoaded.indexOf(var16, null) == -1;
                });
                if (var21) {
                    var maxFrames: Int = 0;
                    if (groups.exists(k1)) {
                        var framesLength4: Int;
                        framesLength4 = (groups.get(k1) : LibGroup).frames.length;
                        maxFrames = (framesLength4 < maxFrames ? maxFrames : framesLength4);
                    }
                    if (groups.exists(k1 + "_alpha")) {
                        var framesLength5: Int;
                        framesLength5 = (groups.get(k1 + "_alpha") : LibGroup).frames.length;
                        maxFrames = (framesLength5 < maxFrames ? maxFrames : framesLength5);
                    }
                    if (groups.exists(k1 + "_BG")) {
                        var framesLength6: Int;
                        framesLength6 = (groups.get(k1 + "_BG") : LibGroup).frames.length;
                        maxFrames = (framesLength6 < maxFrames ? maxFrames : framesLength6);
                    }
                    for (i in 0...maxFrames) {
                        var d: { var alpha: h2d.Tile; var background: h2d.Tile; var foreground: h2d.Tile; };
                        d = { foreground: null, alpha: null, background: null };
                        if (groups.exists(k1)) {
                            if ((groups.get(k1) : LibGroup).frames.length > i) {
                                if ((groups.get(k1) : LibGroup).frames[i] != null) {
                                    d.foreground = this.level.slib.getTile(k1, i, rx, ry, null);
                                }
                            }
                        }
                        if (groups.exists(k1 + "_alpha")) {
                            if ((groups.get(k1 + "_alpha") : LibGroup).frames.length > i) {
                                if ((groups.get(k1 + "_alpha") : LibGroup).frames[i] != null) {
                                    d.alpha = this.level.slib.getTile(k1 + "_alpha", i, rx, ry, null);
                                }
                            }
                        }
                        if (groups.exists(k1 + "_BG")) {
                            if ((groups.get(k1 + "_BG") : LibGroup).frames.length > i) {
                                if ((groups.get(k1 + "_BG") : LibGroup).frames[i] != null) {
                                    d.background = this.level.slib.getTile(k1 + "_BG", i, rx, ry, null);
                                }
                            }
                        }
                        if (d.foreground != null || d.alpha != null || d.background != null) {
                            ret.push(cast d);
                        }
                    }
                }
            }
            ret.shuffle();
            return ret;
        });
        var frequentRatio: Float = 0.5;
        var commonRatio: Float = 0.3;
        var rareRatio: Float = 0.2;
        var globalFrequentDeck: RandDeck = loadFromFolder("frequent/");
        var globalCommonDeck: RandDeck = loadFromFolder("veryCommon/");
        var globalRareDeck: RandDeck = loadFromFolder("rare/");
        var surfaceFrequentDeck: RandDeck = loadFromFolder("surface/floorJunk/frequent/");
        var surfaceCommonDeck: RandDeck = loadFromFolder("surface/floorJunk/veryCommon/");
        var undergroundFrequentDeck: RandDeck = loadFromFolder("sousTerre/floorJunk/frequent/");
        var undergroundCommonDeck: RandDeck = loadFromFolder("sousTerre/floorJunk/veryCommon/");
        var undergroundRareDeck: RandDeck = loadFromFolder("sousTerre/floorJunk/rare/");
        var surfaceDeckItems: Array<RandDeck> = [globalFrequentDeck, globalCommonDeck, globalRareDeck, surfaceFrequentDeck, surfaceCommonDeck];
        var surfaceDeckRatio: Array<Int> = [5, 3, 2, 5, 3];
        this.surfaceDeck = new RandList(null, cast null);
        for (i in 0...surfaceDeckItems.length) {
            this.surfaceDeck.add(surfaceDeckItems[i], surfaceDeckRatio[i]);
        }
        var undergroundDeckItems: Array<RandDeck> = [globalFrequentDeck, globalCommonDeck, globalRareDeck, undergroundFrequentDeck, undergroundCommonDeck, undergroundRareDeck];
        var undergroundDeckRatio: Array<Int> = [5, 3, 2, 5, 3, 2];
        this.undergroundDeck = new RandList(null, cast null);
        for (i in 0...undergroundDeckItems.length) {
            this.undergroundDeck.add(undergroundDeckItems[i], undergroundDeckRatio[i]);
        }
    }

    public override function addJunk(z: DecoZone): Void {
        if (z.ymin <= this.horizonCY) {
            if (z.hasGround && z.flags & 2097152 == 0) {
                this.addJunkInFloorZone(z, this.mainBiome.floorJunkDensity, this.surfaceDeck);
            }
        } else {
            if (z.hasGround && z.flags & 2097152 == 0) {
                this.addJunkInFloorZone(z, this.mainBiome.floorJunkDensity, this.undergroundDeck);
            }
        }
        super.addJunk(z);
    }

    public function addJunkInFloorZone(z: DecoZone, density: Float, deck: RandList): Void {
        if (deck.drawList.length == 0) {
            return;
        }
        var remainingWid: Int = (z.xmax - z.xmin) * 24;
        var tiles: Array<{ var alpha: h2d.Tile; var background: h2d.Tile; var foreground: h2d.Tile; var px: Int; }> = ([] : Array<{ var alpha: h2d.Tile; var background: h2d.Tile; var foreground: h2d.Tile; var px: Int; }>);
        var px: Int = z.xmin * 24;
        while (remainingWid > 0) {
            var peekResult: { var alpha: h2d.Tile; var background: h2d.Tile; var foreground: h2d.Tile; } = (deck.draw(null) : RandDeck).peek();
            var tile: h2d.Tile = if (peekResult.foreground != null) peekResult.foreground else if (peekResult.background != null) peekResult.background else peekResult.alpha;
            if (tile == null || remainingWid < tile.width) {
                break;
            }
            var decoZone: DecoZone;
            decoZone = new DecoZone(null, null, null, null);
            decoZone.xmin = Math.ceil(px / 24.0);
            decoZone.xmax = Math.ceil((px + tile.width) / 24.0);
            decoZone.ymin = z.ymax - Math.floor(tile.height / 24.0);
            decoZone.ymax = z.ymax - 1;
            decoZone.init(this.lmap);
            if (decoZone.flags & 64 != 0) {
                var rejected: { var alpha: h2d.Tile; var background: h2d.Tile; var foreground: h2d.Tile; } = (deck.draw(null) : RandDeck).pop();
            } else {
                var t1: { var alpha: h2d.Tile; var background: h2d.Tile; var foreground: h2d.Tile; } = (deck.draw(null) : RandDeck).pop();
                tiles.push({ px: px, foreground: t1.foreground, alpha: t1.alpha, background: t1.background });
                remainingWid -= tile.width;
                px += tile.width;
            }
        }
        Lib.shuffleArray((cast tiles : Array<Dynamic>), this.rng.random);
        var nrm: Int = Math.floor((1.0 - density) * tiles.length);
        for (i in 0...nrm) {
            tiles.pop();
        }
        var py: Int = z.ymax * 24;
        var ranges: Array<{ var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; }> = ([] : Array<{ var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; }>);
        var pushRange: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void) = function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float): Void {
            ranges.push({ xmin: xmin, xmax: xmax, ymin: ymin, ymax: ymax });
        };
        for (t in tiles) {
            if (t.foreground != null) {
                super.addPixelTile(this.groupMainProps, t.foreground, t.px, py, null, 524288, null, pushRange, null, null);
            }
            if (t.alpha != null) {
                super.addPixelTile(this.groupAlpha, t.alpha, t.px, py, null, 524288, null, pushRange, null, null);
            }
            if (t.background != null) {
                super.addPixelTile(this.groupBackProps, t.background, t.px, py, null, 524288, null, pushRange, null, null);
            }
        }
        for (r in ranges) {
            for (cx in r.xmin...r.xmax) {
                var lmap2: LevelMap = this.lmap;
                var var157: Int = z.ymax - 1;
                var decoGrid2: Array<Int> = lmap2.decoGrid;
                decoGrid2[(cx + var157 * lmap2.wid)] = lmap2.decoGrid[cx + var157 * lmap2.wid] | 524288;
                for (cy in r.ymin...r.ymax) {
                    var lmap3: LevelMap = this.lmap;
                    var decoGrid3: Array<Int> = lmap3.decoGrid;
                    decoGrid3[(cx + cy * lmap3.wid)] = lmap3.decoGrid[cx + cy * lmap3.wid] | 262144;
                }
            }
        }
    }

    public override function getBlendRatioAt(_arg: Float, py: Float): Float {
        if (this.lmap != null) {
            if (this.lmap.rooms[0] != null) {
                if (this.lmap.rooms[0].isInZBranch()) {
                    return 0.5;
                }
            }
        }
        var bufferZone: Float = cast(this.mainBiome.camEffects.ambianceChangeBufferSize, Float) * 24.0;
        var ratio: Float = (py - this.horizonY + bufferZone / 2.0) / bufferZone;
        if (ratio < 0.0) {
            return 0.0;
        }
        return (ratio > 1.0 ? 1.0 : ratio);
    }

    public function heroLightUpdate(): Void {
        pr.Game.ME.hero.selfLight.setConf("Hero");
    }

    public override function postUpdate(): Void {
        if (pr.Game.ME.hero != null && pr.Game.ME.hero.selfLight.onUpdate != this.heroLightUpdate) {
            pr.Game.ME.hero.selfLight.onUpdate = this.heroLightUpdate;
        }
        super.postUpdate();
        super.updateAmbianceBlends();
    }

    public static function __anon_33037(groupName: String): String {
        if (groupName.indexOf("_alpha", null) == groupName.length - 6) {
            return groupName.substring(0, groupName.length - 6);
        }
        if (groupName.indexOf("_BG", null) == groupName.length - 3) {
            return groupName.substring(0, groupName.length - 3);
        }
        return groupName;
    }

    public static function __anon_33038(groups: haxe.ds.StringMap<Dynamic>, __cx1: Float, __cx2: Float, __cx3: ((String) -> String), __cx4: Greenhouse, rx: String): RandDeck {
        var ret: RandDeck = new RandDeck(__cx4.rng.random);
        var groupLoaded: Array<String> = ([] : Array<String>);
        var k: { function hasNext(): Bool; function next(): String; } = groups.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            var indexOf2: Int;
            indexOf2 = k1.indexOf(rx, null);
            var var21: Bool;
            if (indexOf2 == 0) {
                var var16: String = __cx3(k1);
                k1 = var16;
                var21 = groupLoaded.indexOf(var16, null) == -1;
            } else {
                var21 = false;
            }
            if (var21) {
                var maxFrames: Int = 0;
                if (groups.exists(k1)) {
                    var framesLength4: Int;
                    framesLength4 = (groups.get(k1) : LibGroup).frames.length;
                    var var25: Int = (framesLength4 < maxFrames ? maxFrames : framesLength4);
                    maxFrames = var25;
                }
                if (groups.exists(k1 + "_alpha")) {
                    var framesLength5: Int;
                    framesLength5 = (groups.get(k1 + "_alpha") : LibGroup).frames.length;
                    var var63: Int = (framesLength5 < maxFrames ? maxFrames : framesLength5);
                    maxFrames = var63;
                }
                if (groups.exists(k1 + "_BG")) {
                    var framesLength6: Int;
                    framesLength6 = (groups.get(k1 + "_BG") : LibGroup).frames.length;
                    var var75: Int = (framesLength6 < maxFrames ? maxFrames : framesLength6);
                    maxFrames = var75;
                }
                for (i in 0...maxFrames) {
                    var d: { var alpha: h2d.Tile; var background: h2d.Tile; var foreground: h2d.Tile; };
                    d = { foreground: null, alpha: null, background: null };
                    if (groups.exists(k1)) {
                        var framesLength: Int;
                        framesLength = (groups.get(k1) : LibGroup).frames.length;
                        if (i < framesLength) {
                            var var31: FrameData;
                            var31 = (groups.get(k1) : LibGroup).frames[i];
                            if (var31 != null) {
                                d.foreground = __cx4.level.slib.getTile(k1, i, __cx1, __cx2, null);
                            }
                        }
                    }
                    if (groups.exists(k1 + "_alpha")) {
                        var framesLength2: Int;
                        framesLength2 = (groups.get(k1 + "_alpha") : LibGroup).frames.length;
                        if (i < framesLength2) {
                            var var111: FrameData;
                            var111 = (groups.get(k1 + "_alpha") : LibGroup).frames[i];
                            if (var111 != null) {
                                d.alpha = __cx4.level.slib.getTile(k1 + "_alpha", i, __cx1, __cx2, null);
                            }
                        }
                    }
                    if (groups.exists(k1 + "_BG")) {
                        var framesLength3: Int;
                        framesLength3 = (groups.get(k1 + "_BG") : LibGroup).frames.length;
                        if (i < framesLength3) {
                            var var140: FrameData;
                            var140 = (groups.get(k1 + "_BG") : LibGroup).frames[i];
                            if (var140 != null) {
                                d.background = __cx4.level.slib.getTile(k1 + "_BG", i, __cx1, __cx2, null);
                            }
                        }
                    }
                    if (d.foreground == null && d.alpha == null && d.background == null) {
                        continue;
                    }
                    ret.push(cast d);
                }
            }
        }
        ret.shuffle();
        return ret;
    }
}

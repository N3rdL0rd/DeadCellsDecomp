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
        var lmapWid: Int = this.lmap.wid;
        var var9: Int;
        var var10: Int;
        var var27: Int;
        for (x in 0...lmapWid) {
            var lmap3: LevelMap;
            lmap3 = this.lmap;
            var9 = this.horizonCY;
            var10 = 1;
            var9 -= var10;
            var roomAt: Room;
            roomAt = lmap3.getRoomAt(x, var9);
            if (roomAt == null) {
                var groupFrontWallProps2: StaticGeometryGroup;
                groupFrontWallProps2 = this.groupFrontWallProps;
                var9 = this.horizonCY;
                var10 = 1;
                var9 -= var10;
                var var15: Null<Float>;
                var15 = 0.0;
                var var16: Null<Float>;
                var16 = 1.0;
                var var17: Null<Float>;
                var17 = 0.0;
                var var18: Null<Float>;
                var18 = 1.0;
                var10 = 512;
                var var19: Null<Int>;
                var19 = var10;
                super.addTile(groupFrontWallProps2, "ground", x, var9, var15, var16, var17, var18, var19, null, null, null, null, null);
            }
            var lmap4: LevelMap;
            lmap4 = this.lmap;
            var9 = this.lmap.hei;
            for (y1 in this.horizonCY...var9) {
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var roomAt2: Room;
                roomAt2 = this.lmap.getRoomAt(x, y1);
                if (roomAt2 == null) {
                    var groupFrontWalls2: StaticGeometryGroup;
                    groupFrontWalls2 = this.groupFrontWalls;
                    var var114: Null<Float>;
                    var114 = 0.0;
                    var var115: Null<Float>;
                    var115 = 0.0;
                    var var116: Null<Float>;
                    var116 = 0.0;
                    var var117: Null<Float>;
                    var117 = 0.0;
                    var27 = 64;
                    var var118: Null<Int>;
                    var118 = var27;
                    super.addTile(groupFrontWalls2, "dirt", x, y1, var114, var115, var116, var117, var118, null, null, null, null, null);
                }
            }
        }
        var lmapWid2: Int = this.lmap.wid;
        var var7: Int;
        var var25: Int;
        for (x in 0...lmapWid2) {
            var lmap6: LevelMap;
            lmap6 = this.lmap;
            var7 = this.horizonCY;
            var10 = 0;
            if (x >= var10 && x < lmap6.wid && var7 >= 0 && var7 < lmap6.hei) {
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap6.decoGrid;
                var25 = lmap6.wid;
                var10 = var7 * var25;
                var9 = x + var10;
                var10 = decoGrid2.length;
                if ((var9 : UInt) >= (var10 : UInt)) {
                    var9 = 0;
                } else {
                    var10 = 2;
                    var10 = var9 << 2;
                    var9 = decoGrid2[var9];
                }
            } else {
                var9 = 0;
            }
            var10 = 8;
            var9 = var9 & var10;
            var10 = 0;
            if (var9 == var10 && this.lmap.getRoomAt(x, this.horizonCY) != null) {
                continue;
            }
            var groupBackWallProps2: StaticGeometryGroup;
            groupBackWallProps2 = this.groupBackWallProps;
            var10 = this.horizonCY;
            var var132: Null<Float>;
            var132 = 0.0;
            var var133: Null<Float>;
            var133 = 0.0;
            var var134: Null<Float>;
            var134 = 0.0;
            var var135: Null<Float>;
            var135 = 0.0;
            var25 = 262144;
            var var136: Null<Int>;
            var136 = var25;
            super.addTile(groupBackWallProps2, "metalicBeam", x, var10, var132, var133, var134, var135, var136, null, null, null, null, null);
        }
        super.decorateLevel();
        var levelSlib: SpriteLib;
        var var86: Float;
        var wid2: Int;
        var splitRectangle: ((Rectangle, Int, Int, ?Null<Int>, ?Null<Int>, ?Null<Bool>, ?Null<Int>, ?Null<Int>) -> Array<Dynamic>) = function(rectangle: Rectangle, wid: Int, hei: Int, paddingWid: Int = 0, paddingHei: Int = 0, random: Bool = true, marginWid: Int = 0, marginHei: Int = 0): Array<Dynamic> {
        var var69: Int;
        var arg0Rng: Rand;
        var levelSlib: Float;
        var rng2: Int;
        var x: Int;
        var var86: Int;
        var arg0Rng2: Rand;
        var wid2: Float;
        var var99: Int;
        var y: Int;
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
                var69 = rectangle.x + (col != 0 ? marginWid : 0);
                if (random) {
                    arg0Rng = this.rng;
                    levelSlib = (arg0Rng.seed * 16807.0) % 2147483647.0;
                    arg0Rng.seed = levelSlib;
                    rng2 = ((Std.int(levelSlib) & 1073741823) : Int) % ((paddingWid + 1) : Int);
                } else {
                    rng2 = 0;
                }
                x = var69 + col * (wid + paddingWid) + rng2;
                var86 = rectangle.y + (lin != 0 ? marginHei : 0);
                if (random) {
                    arg0Rng2 = this.rng;
                    wid2 = (arg0Rng2.seed * 16807.0) % 2147483647.0;
                    arg0Rng2.seed = wid2;
                    var99 = ((Std.int(wid2) & 1073741823) : Int) % ((paddingHei + 1) : Int);
                } else {
                    var99 = 0;
                }
                y = var86 + lin * (hei + paddingHei) + var99;
                ret.push(new Rectangle(x, y, wid, hei));
            }
        }
        return ret;
    };
        var ncolSelector: Selector = new Selector(8, 262170, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        var var38: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var43 in rects) {
            var hei2: Int;
            hei2 = var43.hei;
            if (var43.y + var43.hei < this.horizonCY) {
                var38.push(var43);
            }
        }
        rects = var38;
        var r: Rectangle = null;
        var var46: Bool;
        for (r_it in rects) {
            r = r_it;
            var7 = 1;
            var9 = 6;
            var46 = this.placeWindowsInRect(r, 10, "windowBot", 2, "windowMid", var7, "windowTop", var9);
            if (!var46 && !this.placeWindowsInRect(r, 6, "fenetre5px_bas", 2, "fenetre5px_centre", 1, "fenetre5px_haut", 4)) {
                var7 = 1;
                var9 = 4;
                var46 = this.placeWindowsInRect(r, 4, "fenetre3px_bas", 2, "fenetre3px_centre", var7, "fenetre3px_haut", var9);
            }
        }
        var ncolSelector1: Selector = new Selector(8, 262810, Compare.Equal, 0, null);
        rects = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.MinRects);
        var cutRects: Array<Rectangle> = ([] : Array<Rectangle>);
        for (rect in rects) {
            var var193: Int;
            var193 = 0;
            var7 = 4;
            var9 = 3;
            var var48: hl.Ref<Int>;
            var48 = new hl.Ref(var9);
            var10 = 1;
            var var49: hl.Ref<Int>;
            var49 = new hl.Ref(var10);
            var46 = true;
            var var50: hl.Ref<Bool>;
            var50 = new hl.Ref(var46);
            var var195: Array<Dynamic>;
            var195 = splitRectangle(rect, 3, var7, var9, var10, var46);
            while (true) {
                var7 = var195.length;
                if (var193 >= var7) {
                    break;
                }
                var7 = var195.length;
                var cutRect: Rectangle;
                if ((var193 : UInt) >= (var7 : UInt)) {
                    cutRect = null;
                } else {
                    var array2: hl.NativeArray<Dynamic>;
                    array2 = (@:privateAccess (cast var195 : hl.types.ArrayObj<Dynamic>).array);
                    cutRect = var195[var193];
                }
                var193++;
                cutRects.push(cutRect);
            }
        }
        var var202: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var206 in cutRects) {
            if (this.horizonCY < var206.y) {
                var202.push(var206);
            }
        }
        cutRects = var202;
        if (cutRects.length == 0) {
            return;
        }
        var selectedRects: Array<Rectangle> = ([] : Array<Rectangle>);
        selectedRects.push(this.rng.arraySplice((cast var202 : Array<Dynamic>)));
        var fitlerFunction: ((Rectangle) -> Bool) = function(rect: Rectangle): Bool {
        for (explored in selectedRects) {
            if (!(5.0 >= Math.abs(explored.y - (rect.y + rect.hei))) && !(5.0 >= Math.abs(explored.y + explored.hei - rect.y)) || !(5.0 >= Math.abs(explored.x - (rect.x + rect.wid))) && !(5.0 >= Math.abs(explored.x + explored.wid - rect.x))) {
                continue;
            }
            return false;
        }
        return true;
    };
        var var54: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var45 in var202) {
            if (fitlerFunction(var45)) {
                var54.push(var45);
            }
        }
        var farAway: Array<Rectangle> = var54;
        while (farAway.length > 0) {
            var arraySplice2: Dynamic = this.rng.arraySplice((cast farAway : Array<Dynamic>));
            selectedRects.push(arraySplice2);
            var var59: Array<Rectangle> = ([] : Array<Rectangle>);
            for (var53 in cutRects) {
                if (fitlerFunction(var53)) {
                    var59.push(var53);
                }
            }
            farAway = var59;
        }
        var r: Rectangle = null;
        var var14: Float;
        var var63: Float;
        var var64: Float;
        for (r_it in selectedRects) {
            r = r_it;
            var groupBackWallProps3: StaticGeometryGroup;
            groupBackWallProps3 = this.groupBackWallProps;
            var rX: Int;
            rX = r.x;
            var rY: Int;
            rY = r.y;
            var var255: Null<Float>;
            var255 = 0.0;
            var var256: Null<Float>;
            var256 = 0.0;
            var var257: Null<Float>;
            var257 = 0.0;
            var var258: Null<Float>;
            var258 = 0.0;
            var7 = 262144;
            var var259: Null<Int>;
            var259 = var7;
            var7 = 262144;
            var var260: Null<Int>;
            var260 = var7;
            super.addTile(groupBackWallProps3, "stainedGlass", rX, rY, var255, var256, var257, var258, var259, var260, null, null, null, null);
            var rX2: Int;
            rX2 = r.x;
            var14 = r.x;
            var rWid: Int;
            rWid = r.wid;
            var63 = r.wid;
            var63 /= 2.0;
            var14 += var63;
            var14 *= 24.0;
            var rY2: Int;
            rY2 = r.y;
            var63 = r.y;
            var rHei: Int;
            rHei = r.hei;
            var64 = r.hei;
            var64 /= 2.0;
            var63 += var64;
            var64 = 24.0;
            var63 *= 24.0;
            super.addDecoLight(var14, var63, "GreenhouseRedWindow");
            var be: HSpriteBE;
            be = super.addFX("BloomStainedGlass", r.x, r.y, 0.3, 0.18);
            var horizonCY2: Int;
            horizonCY2 = this.horizonCY;
            var14 = r.y - this.horizonCY;
            var14 /= 150.0;
            var64 = (var14 < 0.0 ? 0.0 : (var14 > 1.0 ? 1.0 : var14));
            var64 *= 0.5;
            var alpha: Float;
            alpha = 0.1 + var64;
            be.a = alpha;
        }
        var ncolSelector11: Selector = new Selector(768, 840, Compare.Equal, 0, null);
        rects = this.lmap.parser.getCoveringRectangles(ncolSelector11, SplitMode.MinRects);
        var cornerWid: Int = 5;
        var repeatWid: Int = 1;
        var hei: Int = 5;
        var7 = 0;
        var var287: hl.NativeArray<Rectangle> = new hl.NativeArray<Rectangle>(var7);
        var var288: Array<Rectangle> = cast hl.types.ArrayObj.alloc(var287);
        var7 = 0;
        var var26: Int;
        while (true) {
            var26 = rects.length;
            if (var7 >= var26) {
                break;
            }
            var26 = rects.length;
            var var290: Rectangle;
            if ((var7 : UInt) >= (var26 : UInt)) {
                var290 = null;
            } else {
                var rectsArray: hl.NativeArray<Dynamic> = (@:privateAccess (cast rects : hl.types.ArrayObj<Dynamic>).array);
                var var292: Dynamic = rects[var7];
                var290 = var292;
            }
            var7++;
            var25 = var290.wid;
            var27 = 2;
            var26 = cornerWid * var27;
            var var68: Bool;
            if (var26 < var25 && var290.y + var290.hei < this.horizonCY - 1 && this.lmap.getRoomAt(var290.x, var290.y + var290.hei + 1) != null) {
                var lmap7: LevelMap = this.lmap;
                var25 = var290.x;
                var26 = var290.y;
                var27 = var290.hei;
                var26 += var27;
                var27 = 1;
                var26 += var27;
                var roomAt3: Room = lmap7.getRoomAt(var25, var26);
                var68 = this.isInGreenhouse(roomAt3);
            } else {
                var68 = false;
            }
            if (var68) {
                var25 = var288.push(var290);
            }
        }
        var7 = 0;
        var var298: hl.NativeArray<Rectangle> = new hl.NativeArray<Rectangle>(var7);
        var var299: Array<Rectangle> = cast hl.types.ArrayObj.alloc(var298);
        var7 = 0;
        while (true) {
            var26 = var288.length;
            if (var7 >= var26) {
                break;
            }
            var26 = var288.length;
            var var301: Rectangle;
            if ((var7 : UInt) >= (var26 : UInt)) {
                var301 = null;
            } else {
                var array3: hl.NativeArray<Dynamic> = (@:privateAccess (cast var288 : hl.types.ArrayObj<Dynamic>).array);
                var var303: Dynamic = var288[var7];
                var301 = var303;
            }
            var7++;
            var decoZone: DecoZone = new DecoZone(null, null, null, null);
            var25 = var301.x;
            var26 = 1;
            var25 += var26;
            decoZone.xmin = var25;
            var25 = var301.x;
            var26 = var301.wid;
            var25 += var26;
            var26 = 1;
            var25 += var26;
            decoZone.xmax = var25;
            var25 = var301.y;
            var26 = var301.hei;
            var25 += var26;
            var26 = 7;
            var25 -= var26;
            decoZone.ymin = var25;
            var25 = var301.y;
            var26 = var301.hei;
            var25 += var26;
            decoZone.ymax = var25;
            var lmap8: LevelMap = this.lmap;
            decoZone.init(this.lmap);
            var25 = decoZone.flags;
            var26 = 64;
            var25 = var25 & var26;
            var26 = 0;
            if (var25 == var26) {
                var25 = var299.push(var301);
            }
        }
        rects = var299;
        var7 = 0;
        var r1: Rectangle;
        var var73: Int;
        var var74: Int;
        var var75: Int;
        while (true) {
            var26 = rects.length;
            if (var7 >= var26) {
                break;
            }
            var26 = rects.length;
            if ((var7 : UInt) >= (var26 : UInt)) {
                r1 = null;
            } else {
                var rectsArray2: hl.NativeArray<Dynamic> = (@:privateAccess (cast rects : hl.types.ArrayObj<Dynamic>).array);
                var var308: Dynamic = rects[var7];
                r1 = var308;
            }
            var7++;
            var cx: Int = r1.x;
            var26 = r1.y;
            var27 = r1.hei;
            var cy: Int = var26 + var27;
            var remainingWid: Int = r1.wid;
            var groupFrontWallProps3: StaticGeometryGroup = this.groupFrontWallProps;
            var73 = cx + cornerWid;
            var74 = 1;
            var73 -= var74;
            var var311: Null<Float> = 1.0;
            var var312: Null<Float> = 1.0;
            var var313: Null<Float> = 1.0;
            var var314: Null<Float> = 1.0;
            var75 = 524288;
            var var315: Null<Int> = var75;
            super.addTile(groupFrontWallProps3, "RoofLeft", var73, cy, var311, var312, var313, var314, var315, null, null, null, null, null);
            var73 = remainingWid - cornerWid;
            remainingWid = var73;
            var73 = cx + cornerWid;
            cx = var73;
            var deco: Bool = false;
            while (true) {
                var74 = repeatWid + cornerWid;
                if (remainingWid < var74) {
                    break;
                }
                var groupFrontWallProps4: StaticGeometryGroup = this.groupFrontWallProps;
                var var324: Null<Float> = 0.0;
                var var325: Null<Float> = 1.0;
                var var326: Null<Float> = 0.0;
                var var327: Null<Float> = 1.0;
                var75 = 524288;
                var var328: Null<Int> = var75;
                super.addTile(groupFrontWallProps4, "RoofCenter", cx, cy, var324, var325, var326, var327, var328, null, null, null, null, null);
                if (deco) {
                    var groupFrontWallProps5: StaticGeometryGroup = this.groupFrontWallProps;
                    var74 = 24;
                    var73 = cx * var74;
                    var14 = var73;
                    var73 = cy - hei;
                    var74 = 1;
                    var73 += var74;
                    var74 = 24;
                    var73 *= var74;
                    var63 = var73;
                    super.addRandomPixelTile(groupFrontWallProps5, "RoofDeco", var14, var63, 0.5, 1.0, null, null, null, null, null, null, null);
                }
                deco = !deco;
                var73 = remainingWid - repeatWid;
                remainingWid = var73;
                var73 = cx + repeatWid;
                cx = var73;
            }
            var groupFrontWallProps6: StaticGeometryGroup = this.groupFrontWallProps;
            var73 = r1.x;
            var74 = r1.wid;
            var73 += var74;
            var73 -= cornerWid;
            var var350: Null<Float> = 0.0;
            var var351: Null<Float> = 1.0;
            var var352: Null<Float> = 0.0;
            var var353: Null<Float> = 1.0;
            var75 = 524288;
            var var354: Null<Int> = var75;
            super.addTile(groupFrontWallProps6, "RoofRight", var73, cy, var350, var351, var352, var353, var354, null, null, null, null, null);
            var groupFrontWallProps7: StaticGeometryGroup = this.groupFrontWallProps;
            var73 = r1.x;
            var74 = r1.wid;
            var73 += var74;
            var73 -= cornerWid;
            var74 = 24;
            var73 *= var74;
            var14 = var73;
            var73 = cy - hei;
            var74 = 1;
            var73 += var74;
            var74 = 24;
            var73 *= var74;
            var63 = var73;
            super.addRandomPixelTile(groupFrontWallProps7, "RoofDeco", var14, var63, 0.5, 1.0, null, null, null, null, null, null, null);
        }
        ncolSelector = new Selector(768, 525128, Compare.Equal, 0, null);
        rects = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        var var385: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var390 in rects) {
            var lmap9: LevelMap;
            lmap9 = this.lmap;
            var x2: Int;
            x2 = var390.x;
            var y2: Int;
            y2 = var390.y;
            var7 = var390.hei;
            var var396: Int;
            var396 = y2 + var7;
            var7 = 1;
            var var397: Int;
            var397 = var396 + var7;
            if (lmap9.getRoomAt(x2, var397) != null) {
                var385.push(var390);
            }
        }
        rects = var385;
        var r1: Rectangle = null;
        var tile: h2d.Tile;
        var var65: Float;
        for (r1_it in rects) {
            r1 = r1_it;
            var r1X: Int;
            r1X = r1.x;
            var7 = r1.wid;
            var var407: Int;
            var407 = r1X + var7;
            for (x in r1.x...var407) {
                var26 = r1.x;
                var var412: Bool;
                if (x == var26) {
                    var lmap10: LevelMap;
                    lmap10 = this.lmap;
                    var26 = 1;
                    var25 = x - var26;
                    var26 = r1.y;
                    var27 = r1.hei;
                    var26 += var27;
                    var73 = 0;
                    var var411: Bool;
                    if (var25 >= var73 && var25 < lmap10.wid && var26 >= 0 && var26 < lmap10.hei) {
                        var collisions2: Array<Int>;
                        collisions2 = lmap10.collisions;
                        var74 = lmap10.wid;
                        var73 = var26 * var74;
                        var27 = var25 + var73;
                        var27 = collisions2[var27];
                        var73 = 225;
                        var27 = var27 & var73;
                        var73 = 1;
                        var411 = var27 == var73;
                    } else {
                        var411 = true;
                    }
                    var412 = !var411;
                } else {
                    var412 = false;
                }
                var var416: Bool;
                if (!var412) {
                    var26 = r1.x;
                    var27 = r1.wid;
                    var26 += var27;
                    var27 = 1;
                    var26 -= var27;
                    if (x == var26) {
                        var lmap11: LevelMap;
                        lmap11 = this.lmap;
                        var26 = 1;
                        var25 = x + var26;
                        var26 = r1.y;
                        var27 = r1.hei;
                        var26 += var27;
                        var73 = 0;
                        var var76: Bool;
                        if (var25 >= var73 && var25 < lmap11.wid && var26 >= 0 && var26 < lmap11.hei) {
                            var collisions3: Array<Int>;
                            collisions3 = lmap11.collisions;
                            var74 = lmap11.wid;
                            var73 = var26 * var74;
                            var27 = var25 + var73;
                            var27 = collisions3[var27];
                            var73 = 225;
                            var27 = var27 & var73;
                            var73 = 1;
                            var76 = var27 == var73;
                        } else {
                            var76 = true;
                        }
                        var416 = !var76;
                    } else {
                        var416 = false;
                    }
                } else {
                    var416 = true;
                }
                if (var416) {
                    var level2: pr.Level;
                    level2 = this.level;
                    levelSlib = this.level.slib;
                    var rng3: Rand;
                    rng3 = this.rng;
                    tile = levelSlib.getTileRandom("balustrade_corner", 0.0, 1.0, this.rng.random, null);
                    var26 = r1.x;
                    if (x != var26) {
                        tile.flipX();
                    }
                    var groupMainProps2: StaticGeometryGroup;
                    groupMainProps2 = this.groupMainProps;
                    var27 = r1.x;
                    var26 = (x != var27 ? 1 : 0);
                    var25 = x + var26;
                    var26 = 24;
                    var25 *= var26;
                    var64 = var25;
                    var25 = r1.y;
                    var26 = r1.hei;
                    var25 += var26;
                    var26 = 24;
                    var25 *= var26;
                    var65 = var25;
                    super.addPixelTile(groupMainProps2, tile, var64, var65, null, null, null, null, null, null);
                } else {
                    var groupMainProps3: StaticGeometryGroup;
                    groupMainProps3 = this.groupMainProps;
                    var26 = r1.y;
                    var27 = r1.hei;
                    var26 += var27;
                    var27 = 1;
                    var26 -= var27;
                    super.addTile(groupMainProps3, "balustrade", x, var26, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                }
            }
        }
        var rects1: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var448 in rects) {
            if (var448.wid > 6 && var448.y > 5) {
                rects1.push(var448);
            }
        }
        if (rects1.length > 0) {
            var rng4: Rand = this.rng;
            var var461: Int = rects1.length - 1;
            var64 = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var64;
            var var464: Int = Std.int(var64) & 1073741823;
            var7 = 1;
            var var465: Int = var461 + var7;
            r1 = rects1[var464 % var465];
            var rng2: Rand = this.rng;
            var var472: Int = r1.wid - 2;
            var65 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var65;
            var7 = Std.int(var65);
            var25 = 1073741823;
            var7 = var7 & var25;
            var26 = 1;
            var25 = var472 - var26;
            var26 = 1;
            var25 += var26;
            var7 = var7 % var25;
            var var474: Int = 1 + var7;
            tile = this.level.slib.getTileRandom("exterieur/chillSkeleton", 0.5, 1.0, this.rng.random, null);
            var86 = var474;
            var7 = r1.wid;
            var var87: Float = var7;
            var87 /= 2.0;
            if (var87 < var86) {
                tile.flipX();
            }
            var groupFrontWallProps8: StaticGeometryGroup = this.groupFrontWallProps;
            var7 = r1.x;
            var7 += var474;
            var25 = 24;
            var7 *= var25;
            var86 = var7;
            var7 = r1.y;
            var25 = 1;
            var7 += var25;
            var25 = 24;
            var7 *= var25;
            var87 = var7;
            var7 = 524544;
            var var483: Null<Int> = var7;
            var7 = 524288;
            var var484: Null<Int> = var7;
            super.addPixelTile(groupFrontWallProps8, tile, var86, var87, var483, var484, null, null, null, null);
        }
        ncolSelector1 = new Selector(8, 2883594, Compare.Equal, 0, null);
        rects = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Vertical);
        var var502: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var507 in rects) {
            if (var507.wid >= 5 && var507.hei > 9) {
                var502.push(var507);
            }
        }
        rects = var502;
        var r1: Rectangle = null;
        for (r1_it in rects) {
            r1 = r1_it;
            var abort: Bool;
            abort = false;
            var r1X2: Int;
            r1X2 = r1.x;
            var7 = r1.wid;
            var var522: Int;
            var522 = r1X2 + var7;
            var7 = 1;
            var var523: Int;
            var523 = var522 + var7;
            for (x in r1.x...var523) {
                var lmap12: LevelMap;
                lmap12 = this.lmap;
                var25 = r1.y;
                var26 = r1.hei;
                var25 += var26;
                var26 = 1;
                var25 += var26;
                var27 = 0;
                var var527: Bool;
                if (x >= var27 && x < lmap12.wid && var25 >= 0 && var25 < lmap12.hei) {
                    var collisions4: Array<Int>;
                    collisions4 = lmap12.collisions;
                    var73 = lmap12.wid;
                    var27 = var25 * var73;
                    var26 = x + var27;
                    var27 = collisions4.length;
                    if ((var26 : UInt) >= (var27 : UInt)) {
                        var26 = 0;
                    } else {
                        var27 = 2;
                        var27 = var26 << 2;
                        var26 = collisions4[var26];
                    }
                    var27 = 1;
                    var26 = var26 & var27;
                    var27 = 0;
                    var527 = var26 != var27;
                } else {
                    var527 = true;
                }
                if (!var527) {
                    abort = true;
                    break;
                }
            }
            if (abort) {
                continue;
            }
            var r1X3: Int;
            r1X3 = r1.x;
            var64 = r1.x;
            var r1Wid: Int;
            r1Wid = r1.wid;
            var65 = r1.wid;
            var65 /= 2.0;
            var64 += var65;
            var px: Float;
            px = var64 * 24.0;
            var r1Hei: Int;
            r1Hei = r1.hei;
            var var535: Int;
            var535 = (r1.y + r1.hei) * 24;
            var r1Hei2: Int;
            r1Hei2 = r1.hei;
            var7 = 12;
            if (var7 < r1Hei2 && r1.wid > 6) {
                var groupMainProps4: StaticGeometryGroup;
                groupMainProps4 = this.groupMainProps;
                var r1Y: Int;
                r1Y = r1.y;
                var7 = this.horizonCY;
                var var540: String;
                var540 = (var7 < r1Y ? "lettuceRedBig" : "lettuceGreenBig");
                super.addRandomPixelTile(groupMainProps4, var540, px, var535, 0.5, 1.0, 524288, 786432, null, null, null, null, null);
            } else {
                this.addFlask("FlaskBigRound", px, var535, 0.5, 1.0, null);
            }
        }
        ncolSelector11 = new Selector(64, 285475008, Compare.Equal, 0, null);
        rects = this.lmap.parser.getCoveringRectangles(ncolSelector11, SplitMode.MinRects);
        var var569: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var574 in rects) {
            if (var574.wid > 22 && var574.hei > 20) {
                var569.push(var574);
            }
        }
        rects = var569;
        var rng5: Rand = this.rng;
        var64 = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = var64;
        var var589: Int = 1 + ((Std.int(var64) & 1073741823) : Int) % 2;
        while (rects.length > 0) {
            if (var589 <= 0) {
                break;
            }
            var arraySplice3: Dynamic = this.rng.arraySplice((cast rects : Array<Dynamic>));
            r1 = arraySplice3;
            var589--;
            var r1Y2: Int = r1.y;
            if (this.lmap.getRoomAt(r1.x, r1.y) != null) {
                var groupFrontWallProps9: StaticGeometryGroup = this.groupFrontWallProps;
                var r1X4: Int = r1.x;
                var r1Y3: Int = r1.y;
                var var604: Null<Float> = 0.0;
                var var605: Null<Float> = 0.0;
                var var606: Null<Float> = 0.0;
                var var607: Null<Float> = 0.0;
                var7 = 262208;
                var var608: Null<Int> = var7;
                var7 = 262144;
                var var609: Null<Int> = var7;
                super.addTile(groupFrontWallProps9, "gigaRoot", r1X4, r1Y3, var604, var605, var606, var607, var608, var609, null, null, null, null);
            } else {
                var lmap13: LevelMap = this.lmap;
                var r1X5: Int = r1.x;
                var r1Y4: Int = r1.y;
                var7 = r1.hei;
                var var618: Int = r1Y4 + var7;
                var roomAt4: Room = lmap13.getRoomAt(r1X5, var618);
                if (roomAt4 != null) {
                    var groupFrontWallProps10: StaticGeometryGroup;
                    groupFrontWallProps10 = this.groupFrontWallProps;
                    var r1X6: Int;
                    r1X6 = r1.x;
                    var r1Y5: Int;
                    r1Y5 = r1.y;
                    var7 = r1.hei;
                    var var624: Int;
                    var624 = r1Y5 + var7;
                    var7 = 21;
                    var var625: Int;
                    var625 = var624 - var7;
                    var var626: Null<Float>;
                    var626 = 0.0;
                    var var627: Null<Float>;
                    var627 = 0.0;
                    var var628: Null<Float>;
                    var628 = 0.0;
                    var var629: Null<Float>;
                    var629 = 0.0;
                    var7 = 262208;
                    var var630: Null<Int>;
                    var630 = var7;
                    var7 = 262144;
                    var var631: Null<Int>;
                    var631 = var7;
                    super.addTile(groupFrontWallProps10, "gigaRoot", r1X6, var625, var626, var627, var628, var629, var630, var631, null, null, null, null);
                } else {
                    var r1Wid2: Int;
                    r1Wid2 = r1.wid;
                    var var640: Int;
                    var640 = r1.x + r1.wid;
                    var r1Y6: Int;
                    r1Y6 = r1.y;
                    var roomAt5: Room;
                    roomAt5 = this.lmap.getRoomAt(var640, r1.y);
                    if (roomAt5 != null) {
                        var groupFrontWallProps11: StaticGeometryGroup;
                        groupFrontWallProps11 = this.groupFrontWallProps;
                        var r1Wid3: Int;
                        r1Wid3 = r1.wid;
                        var var647: Int;
                        var647 = r1.x + r1.wid;
                        var r1Y7: Int;
                        r1Y7 = r1.y;
                        var var651: Null<Float>;
                        var651 = 0.0;
                        var var652: Null<Float>;
                        var652 = 0.0;
                        var var653: Null<Float>;
                        var653 = 0.0;
                        var var654: Null<Float>;
                        var654 = 0.0;
                        var7 = 262208;
                        var var655: Null<Int>;
                        var655 = var7;
                        var7 = 262144;
                        var var656: Null<Int>;
                        var656 = var7;
                        super.addTile(groupFrontWallProps11, "gigaRoot", var647 - 23, r1Y7, var651, var652, var653, var654, var655, var656, null, null, null, null);
                    } else {
                        var lmap14: LevelMap;
                        lmap14 = this.lmap;
                        var r1Wid4: Int;
                        r1Wid4 = r1.wid;
                        var var665: Int;
                        var665 = r1.x + r1.wid;
                        var r1Y8: Int;
                        r1Y8 = r1.y;
                        var7 = r1.hei;
                        var var667: Int;
                        var667 = r1Y8 + var7;
                        var roomAt6: Room;
                        roomAt6 = lmap14.getRoomAt(var665, var667);
                        if (roomAt6 != null) {
                            var groupFrontWallProps12: StaticGeometryGroup;
                            groupFrontWallProps12 = this.groupFrontWallProps;
                            var r1Wid5: Int;
                            r1Wid5 = r1.wid;
                            var var673: Int;
                            var673 = r1.x + r1.wid;
                            var r1Y9: Int;
                            r1Y9 = r1.y;
                            var7 = r1.hei;
                            var var677: Int;
                            var677 = r1Y9 + var7;
                            var7 = 21;
                            var var678: Int;
                            var678 = var677 - var7;
                            var var679: Null<Float>;
                            var679 = 0.0;
                            var var680: Null<Float>;
                            var680 = 0.0;
                            var var681: Null<Float>;
                            var681 = 0.0;
                            var var682: Null<Float>;
                            var682 = 0.0;
                            var7 = 262208;
                            var var683: Null<Int>;
                            var683 = var7;
                            var7 = 262144;
                            var var684: Null<Int>;
                            var684 = var7;
                            super.addTile(groupFrontWallProps12, "gigaRoot", var673 - 23, var678, var679, var680, var681, var682, var683, var684, null, null, null, null);
                        } else {
                            var589++;
                        }
                    }
                }
            }
        }
        ncolSelector = new Selector(64, 285475008, Compare.Equal, 0, null);
        rects = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        for (r1 in rects) {
            var splitRects: Array<Rectangle>;
            var splitRect: Rectangle;
            var t: h2d.Tile;
            if (r1.wid >= 8 && r1.hei >= 9) {
                var7 = 3;
                var var710: hl.Ref<Int>;
                var710 = new hl.Ref(var7);
                var25 = 3;
                var var711: hl.Ref<Int>;
                var711 = new hl.Ref(var25);
                splitRects = cast splitRectangle(r1, 5, 6, var7, var25);
                var var715: Int;
                var715 = 0;
                while (true) {
                    var26 = splitRects.length;
                    if (var715 >= var26) {
                        break;
                    }
                    var26 = splitRects.length;
                    if ((var715 : UInt) >= (var26 : UInt)) {
                        splitRect = null;
                    } else {
                        var splitRectsArray: hl.NativeArray<Dynamic>;
                        splitRectsArray = (@:privateAccess (cast splitRects : hl.types.ArrayObj<Dynamic>).array);
                        splitRect = splitRects[var715];
                    }
                    var715++;
                    var groupFrontWallProps13: StaticGeometryGroup;
                    groupFrontWallProps13 = this.groupFrontWallProps;
                    var splitRectX: Int;
                    splitRectX = splitRect.x;
                    var26 = splitRect.y;
                    var var721: Null<Float>;
                    var721 = 0.0;
                    var var722: Null<Float>;
                    var722 = 0.0;
                    var var723: Null<Float>;
                    var723 = 0.0;
                    var var724: Null<Float>;
                    var724 = 0.0;
                    var27 = 262208;
                    var var725: Null<Int>;
                    var725 = var27;
                    var27 = 262144;
                    var var726: Null<Int>;
                    var726 = var27;
                    t = super.addTile(groupFrontWallProps13, "platformDecoRoot", splitRectX, var26, var721, var722, var723, var724, var725, var726, null, null, null, null);
                }
            }
            splitRects = ([] : Array<Rectangle>);
            if (r1.wid >= 5 && r1.hei >= 5) {
                var26 = 3;
                var var740: hl.Ref<Int>;
                var740 = new hl.Ref(var26);
                var27 = 3;
                var var741: hl.Ref<Int>;
                var741 = new hl.Ref(var27);
                splitRects = cast splitRectangle(r1, 2, 2, var26, var27);
            } else {
                if (r1.wid >= 3 && r1.hei >= 5) {
                    var73 = 1;
                    var var752: hl.Ref<Int>;
                    var752 = new hl.Ref(var73);
                    var74 = 3;
                    var var753: hl.Ref<Int>;
                    var753 = new hl.Ref(var74);
                    splitRects = cast splitRectangle(r1, 2, 2, var73, var74);
                } else {
                    if (r1.wid >= 5 && r1.hei >= 3) {
                        var75 = 3;
                        var var764: hl.Ref<Int>;
                        var764 = new hl.Ref(var75);
                        var var89: Int;
                        var89 = 1;
                        var var765: hl.Ref<Int>;
                        var765 = new hl.Ref(var89);
                        splitRects = cast splitRectangle(r1, 2, 2, var75, var89);
                    }
                }
            }
            for (splitRect in splitRects) {
                t = super.addTile(this.groupFrontWallProps, "platformDecoMush", splitRect.x, splitRect.y, 0.0, 0.0, 0.0, 0.0, 262208, 262144, null, null, null, null);
            }
        }
        var lmapWid3: Int = this.lmap.wid;
        var var98: Float;
        for (x in 0...lmapWid3) {
            var lmap15: LevelMap;
            lmap15 = this.lmap;
            var lmapHei: Int;
            lmapHei = this.lmap.hei;
            for (y in 0...lmapHei) {
                var lmap16: LevelMap;
                lmap16 = this.lmap;
                var var802: Int;
                if (x >= 0 && x < lmap16.wid && y >= 0 && y < lmap16.hei) {
                    wid2 = lmap16.wid;
                    var802 = lmap16.decoGrid[x + y * lmap16.wid];
                } else {
                    var802 = 0;
                }
                var var826: Bool;
                if (var802 & 16384 != 0) {
                    var lmap17: LevelMap;
                    lmap17 = this.lmap;
                    var var819: Int;
                    if (x >= 0 && x < lmap17.wid && y >= 0 && y < lmap17.hei) {
                        var wid4: Int;
                        wid4 = lmap17.wid;
                        var819 = lmap17.decoGrid[x + y * lmap17.wid];
                    } else {
                        var819 = 0;
                    }
                    var826 = var819 & 512 != 0;
                } else {
                    var826 = false;
                }
                var var844: Bool;
                if (var826) {
                    var lmap18: LevelMap;
                    lmap18 = this.lmap;
                    var var837: Int;
                    if (x >= 0 && x < lmap18.wid && y >= 0 && y < lmap18.hei) {
                        var wid5: Int;
                        wid5 = lmap18.wid;
                        var837 = lmap18.decoGrid[x + y * lmap18.wid];
                    } else {
                        var837 = 0;
                    }
                    var844 = var837 & 2097152 == 0;
                } else {
                    var844 = false;
                }
                var var97: Bool;
                if (var844) {
                    var rng6: Rand;
                    rng6 = this.rng;
                    var64 = rng6.seed;
                    var64 = rng6.seed * 16807.0;
                    var64 %= 2147483647.0;
                    rng6.seed = var64;
                    var65 = ((Std.int(var64) & 1073741823) : Int) % 10007;
                    var65 /= 10007.0;
                    var97 = var65 > 0.5;
                } else {
                    var97 = false;
                }
                if (var97) {
                    var groupFrontWallProps14: StaticGeometryGroup;
                    groupFrontWallProps14 = this.groupFrontWallProps;
                    var rng7: Rand;
                    rng7 = this.rng;
                    var64 = rng7.seed;
                    var64 = rng7.seed * 16807.0;
                    var64 %= 2147483647.0;
                    rng7.seed = var64;
                    var var860: Int;
                    var860 = x - 1 + ((Std.int(var64) & 1073741823) : Int) % 2;
                    var rng8: Rand;
                    rng8 = this.rng;
                    var65 = rng8.seed;
                    var65 = rng8.seed * 16807.0;
                    var65 %= 2147483647.0;
                    rng8.seed = var65;
                    var86 = ((Std.int(var65) & 1073741823) : Int) % 10007;
                    var86 /= 10007.0;
                    var rng9: Rand;
                    rng9 = this.rng;
                    var98 = rng9.seed;
                    var98 = rng9.seed * 16807.0;
                    var98 %= 2147483647.0;
                    rng9.seed = var98;
                    super.addTile(groupFrontWallProps14, "veryCommon/lettuceGreenLittle", var860, y, var86, 1.0, ((Std.int(var98) & 1073741823) : Int) % 10007 / 10007.0, 1.0, null, null, null, null, null, null);
                }
            }
        }
        var var892: Int = this.lmap.wid - 1;
        for (x in 1...var892) {
            var lmap19: LevelMap;
            lmap19 = this.lmap;
            var horizonCY3: Int;
            horizonCY3 = this.horizonCY;
            var var896: Int;
            var896 = this.horizonCY - 1;
            var var905: Int;
            if (x >= 0 && x < lmap19.wid && var896 >= 0 && var896 < lmap19.hei) {
                var wid6: Int;
                wid6 = lmap19.wid;
                var905 = lmap19.decoGrid[x + var896 * lmap19.wid];
            } else {
                var905 = 0;
            }
            var var932: Bool;
            if (var905 & 256 != 0) {
                var lmap20: LevelMap;
                lmap20 = this.lmap;
                var horizonCY4: Int;
                horizonCY4 = this.horizonCY;
                var var915: Int;
                var915 = this.horizonCY - 1;
                var var925: Int;
                if (x >= 0 && x < lmap20.wid && var915 >= 0 && var915 < lmap20.hei) {
                    var wid7: Int;
                    wid7 = lmap20.wid;
                    var925 = lmap20.decoGrid[x + var915 * lmap20.wid];
                } else {
                    var925 = 0;
                }
                var932 = var925 & 65536 != 0;
            } else {
                var932 = false;
            }
            var var953: Bool;
            if (var932) {
                var lmap21: LevelMap;
                lmap21 = this.lmap;
                var horizonCY5: Int;
                horizonCY5 = this.horizonCY;
                var var936: Int;
                var936 = this.horizonCY - 1;
                var var946: Int;
                if (x >= 0 && x < lmap21.wid && var936 >= 0 && var936 < lmap21.hei) {
                    var wid8: Int;
                    wid8 = lmap21.wid;
                    var946 = lmap21.decoGrid[x + var936 * lmap21.wid];
                } else {
                    var946 = 0;
                }
                var953 = var946 & 512 != 0;
            } else {
                var953 = false;
            }
            if (var953 && this.lmap.getRoomAt(x, this.horizonCY - 1) == null) {
                var lmap22: LevelMap;
                lmap22 = this.lmap;
                var var961: Int;
                var961 = x - 1;
                var horizonCY6: Int;
                horizonCY6 = this.horizonCY;
                var var964: Int;
                var964 = this.horizonCY - 1;
                var left: Bool;
                if (var961 >= 0 && var961 < lmap22.wid && var964 >= 0 && var964 < lmap22.hei) {
                    var wid9: Int;
                    wid9 = lmap22.wid;
                    left = lmap22.collisions[var961 + var964 * lmap22.wid] & 225 == 1;
                } else {
                    left = true;
                }
                var z: DecoZone;
                z = new DecoZone(null, null, null, null);
                z.xmin = (left ? x : x - 11);
                z.xmax = (!left ? x : x - 11);
                var horizonCY7: Int;
                horizonCY7 = this.horizonCY;
                z.ymin = this.horizonCY - 17;
                var horizonCY8: Int;
                horizonCY8 = this.horizonCY;
                z.ymax = this.horizonCY;
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                z.init(this.lmap);
                var checkX: Int;
                checkX = x + (left ? -1 : 1);
                var ys: Array<Int>;
                ys = ([] : Array<Int>);
                var horizonCY9: Int;
                horizonCY9 = this.horizonCY;
                var horizonCY10: Int;
                horizonCY10 = this.horizonCY;
                for (y in this.horizonCY - 17...horizonCY10) {
                    ys.push(y);
                }
                ys = ([] : Array<Int>);
                for (var1010 in ys) {
                    var lmap23: LevelMap;
                    lmap23 = this.lmap;
                    var var1029: Bool;
                    if (checkX >= 0 && checkX < lmap23.wid && var1010 >= 0 && var1010 < lmap23.hei) {
                        var wid3: Int;
                        wid3 = lmap23.wid;
                        var1029 = lmap23.collisions[checkX + var1010 * lmap23.wid] & 225 == 1;
                    } else {
                        var1029 = true;
                    }
                    if (!var1029) {
                        ys.push(var1010);
                    }
                }
                var zFlags: Int;
                zFlags = z.flags;
                if (z.flags & 524362 == 0 && ys.length == 0) {
                    var level3: pr.Level;
                    level3 = this.level;
                    var levelSlib2: SpriteLib;
                    levelSlib2 = this.level.slib;
                    var rng10: Rand;
                    rng10 = this.rng;
                    tile = levelSlib2.getTileRandom("butress", 0.0, 1.0, this.rng.random, null);
                    if (!left) {
                        tile.flipX();
                    }
                    super.addPixelTile(this.groupFrontWallProps, tile, (x + (left ? 0 : 1)) * 24, this.horizonY, 786432, null, null, null, null, null);
                }
            }
        }
        ncolSelector1 = new Selector(65792, 328008, Compare.Equal, 0, null);
        rects = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Vertical);
        var var1070: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var1075 in rects) {
            if (var1075.hei > 10 && var1075.x > 0 && var1075.x < this.lmap.wid - 1) {
                var1070.push(var1075);
            }
        }
        rects = var1070;
        cutRects = ([] : Array<Rectangle>);
        var r: Rectangle = null;
        for (r_it in rects) {
            r = r_it;
            var rHei2: Int;
            rHei2 = r.hei;
            var86 = r.hei;
            var86 /= 10.0;
            var n: Int;
            n = Math.floor(var86);
            var rHei3: Int;
            rHei3 = r.hei;
            var86 = r.hei;
            var98 = n;
            var86 /= var98;
            hei = Math.floor(var86);
            for (i in 0...n) {
                var nr: Rectangle;
                nr = new Rectangle();
                var rX3: Int;
                rX3 = r.x;
                nr.x = r.x;
                var rY3: Int;
                rY3 = r.y;
                var var1107: Int;
                var1107 = r.y + i * hei;
                nr.y = var1107;
                var rWid2: Int;
                rWid2 = r.wid;
                nr.wid = r.wid;
                nr.hei = hei;
                cutRects.push(nr);
            }
        }
        for (r in cutRects) {
            var rX4: Int;
            rX4 = r.x;
            var var1118: Int;
            var1118 = r.x - 1;
            var rY4: Int;
            rY4 = r.y;
            var roomAt7: Room;
            roomAt7 = this.lmap.getRoomAt(var1118, r.y);
            var flip: Bool;
            flip = roomAt7 != null;
            var level4: pr.Level;
            level4 = this.level;
            var levelSlib3: SpriteLib;
            levelSlib3 = this.level.slib;
            var rng11: Rand;
            rng11 = this.rng;
            tile = levelSlib3.getTileRandom("bramblesExt", 0.0, 0.0, this.rng.random, null);
            var rng12: Rand;
            rng12 = this.rng;
            var rHei4: Int;
            rHei4 = r.hei;
            var tileHeight: Int;
            tileHeight = tile.height;
            var var1135: Int;
            var1135 = Math.ceil(tile.height / 24.0);
            var var1136: Int;
            var1136 = rHei4 - var1135;
            var seed2: Float;
            seed2 = rng12.seed;
            var var1141: Float;
            var1141 = (rng12.seed * 16807.0) % 2147483647.0;
            rng12.seed = var1141;
            var var1147: Int;
            var1147 = ((Std.int(var1141) & 1073741823) : Int) % ((var1136 + 1) : Int);
            if (!flip) {
                tile.flipX();
            }
            var var1154: Float;
            var1154 = (r.x + (flip ? 0 : 1)) * 24;
            var rY5: Int;
            rY5 = r.y;
            super.addPixelTile(this.groupFrontWallProps, tile, var1154, (r.y + var1147 + 1) * 24, 262144, null, null, null, null, null);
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
            var mcx: Int;
            mcx = r.x + m.cx;
            var mcy: Int;
            mcy = r.y + m.cy;
            var mCustomId: String;
            mCustomId = m.customId;
            var level2: pr.Level;
            var var122: Int;
            var var26: Float;
            var var158: Float;
            var var27: Float;
            var be: HSpriteBE;
            switch (mCustomId) {
                case "bigWindow":
                    if (mcy >= this.horizonCY) {
                        continue;
                    }
                    var13 = mcy + m.height;
                    var13 -= 1;
                    this.placeWindow(mcx, var13, m.height, 10, "windowBot", 2, "windowMid", 1, "windowTop", 6);
                case "dome":
                    super.addRandomPixelTile(this.groupFrontWallProps, "dome", (mcx - 0.5) * 24.0, (mcy + 1) * 24, 0.0, 1.0, null, null, null, null, null, null, null);
                case "fountainBig_0":
                    if (this.horizonCY >= mcy) {
                        continue;
                    }
                    (new en.deco.GreenhouseFountainBig(this.level, mcx, mcy + 1)).init();
                case "fountainDouble":
                    level2 = this.level;
                    var13 = m.width;
                    var122 = mcx + (m.width >> 1);
                    var13 = mcy + m.height;
                    var13 -= 1;
                    (new en.deco.GreenhouseDoubleFountain(level2, var122, var13)).init();
                case "fountainSmall":
                    (new en.deco.GreenhouseFountain(this.level, mcx + 2, mcy, 2)).init();
                case "mediumWindow":
                    if (mcy >= this.horizonCY) {
                        continue;
                    }
                    var13 = mcy + m.height;
                    var13 -= 1;
                    this.placeWindow(mcx, var13, m.height, 6, "fenetre5px_bas", 2, "fenetre5px_centre", 1, "fenetre5px_haut", 4);
                case "redWindow":
                    super.addTile(this.groupBackWallProps, "stainedGlass", mcx, mcy, 0.0, 0.0, 0.0, 0.0, 262144, 262144, null, null, null, null);
                    var26 = m.width;
                    var26 /= 2.0;
                    var158 = mcx + var26;
                    var26 = mcy;
                    var27 = m.height;
                    var27 /= 2.0;
                    var26 += var27;
                    var26 *= 24.0;
                    super.addDecoLight(var158 * 24.0, var26, "GreenhouseRedWindow");
                    be = super.addFX("BloomStainedGlass", mcx, mcy, 0.3, 0.18);
                    be.a = 0.6;
                case "roundWindow":
                    if (mcy >= this.horizonCY) {
                        continue;
                    }
                    super.addTile(this.groupBackWalls, "windowSquare", mcx, mcy, 0.0, 0.0, 0.0, 0.0, 262160, 262144, null, null, null, null);
                case "smallWindow":
                    if (mcy >= this.horizonCY) {
                        continue;
                    }
                    var13 = mcy + m.height;
                    var13 -= 1;
                    this.placeWindow(mcx, var13, m.height, 4, "fenetre3px_bas", 2, "fenetre3px_centre", 1, "fenetre3px_haut", 4);
                default:
                    continue;
            }
        }
        var potentialPlaces: Array<DecoZone> = ([] : Array<DecoZone>);
        var z: DecoZone;
        for (marker in r.getMarkersOfType("Water")) {
            if (this.horizonCY < r.y + marker.cy && r.y + marker.cy - 3 < this.horizonCY) {
                continue;
            }
            var var215: Int;
            var215 = marker.width - 3;
            for (x in 0...var215) {
                z = new DecoZone(null, null, null, null);
                var13 = r.x;
                var13 = r.x + marker.cx;
                var13 += x;
                z.xmin = var13;
                var13 = z.xmin;
                var13 = z.xmin + 3;
                z.xmax = var13;
                var13 = r.y;
                var13 = r.y + marker.cy;
                var13 -= 4;
                z.ymin = var13;
                var13 = z.ymin;
                var13 = z.ymin + 3;
                z.ymax = var13;
                z.init(this.lmap);
                var13 = z.flags;
                var13 = z.flags & 8;
                if (var13 != 0 && z.flags & 278738 == 0) {
                    potentialPlaces.push(z);
                }
            }
        }
        if (potentialPlaces.length > 0) {
            z = this.rng.arrayPick((cast potentialPlaces : Array<Dynamic>));
            var zYmax: Int = z.ymax;
            for (cy in z.ymin...zYmax) {
                var13 = z.xmax;
                for (cx in z.xmin...var13) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var decoGrid2: Array<Int>;
                    decoGrid2 = lmap2.decoGrid;
                    var wid2: Int;
                    wid2 = lmap2.wid;
                    var var236: Int;
                    var236 = cx + cy * lmap2.wid;
                    var wid3: Int;
                    wid3 = lmap2.wid;
                    decoGrid2[var236] = lmap2.decoGrid[cx + cy * lmap2.wid] | 262144;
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
            var frames: Array<Dynamic> = (this.level.slib.groups.get("SmallWall") : LibGroup).frames;
            var framesLength: Int = frames.length;
            for (i in 0...framesLength) {
                if (frames[i] != null) {
                    randDeck.push(i);
                }
            }
            randDeck.shuffle();
            var x1: Int = (pf.left + 3) * 24;
            var wid: Int = (pf.left + pf.wid - 1 - 2 - (pf.left + 3)) * 24;
            var remainingWid: Int = wid;
            while (remainingWid > 0) {
                var tile: h2d.Tile;
                tile = this.level.slib.getTile("SmallWall", randDeck.pop(), 0.0, 1.0, null);
                var rng2: Rand;
                rng2 = this.rng;
                var var356: Float;
                var356 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var356;
                var flip: Bool;
                flip = ((Std.int(var356) & 1073741823) : Int) % 10007 / 10007.0 > 0.5;
                if (flip) {
                    tile.flipX();
                }
                if (remainingWid < tile.width) {
                    continue;
                }
                remainingWid -= tile.width;
                var offset: Int = (flip ? tile.width : 0);
                var t: h2d.Tile;
                t = super.addPixelTile(this.groupBackWallProps, tile, x1 + offset, this.horizonY, 524288, null, null, null, null, null);
                if (t == null) {
                }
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
        var var31: h2d.BlendMode = cast null;
        var var43: LibGroup;
        var tile2: h2d.Tile;
        var parallaxOnAddCallback: ((Float, Null<Float>, Int) -> Void);
        var var55: ((Float, Float, Int) -> Void);
        var density: Null<Float>;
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
        switch (infBlendMode) {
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
        if (infTileName == null) {
            var43 = levelSlib2.currentGroup;
        } else {
            var43 = levelSlib2.groups.get(infTileName);
        }
        for (var112 in var43.anim) {
            tile2 = this.level.slib.getTile(inf.tileName, var112, inf.pivotX, inf.pivotY, null);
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
                parallaxOnAddCallback = super.getParallaxOnAddCallback(p, tiles, inf);
                var55 = parallaxOnAddCallback;
                onAdd = var55;
            }
            if (inf.fill.hfill == 1) {
                if (cast(inf.fill.densityX, Float) > 0.0) {
                    density = inf.fill.densityX;
                } else {
                    density = 1.0;
                }
                p.hfill(tiles, cast(inf.fill.offsetY, Float), null, null, density, this.rng.random, onAdd);
            } else {
                if (inf.fill.hfill == 2) {
                    p.hfillRand(tiles, cast(inf.fill.offsetY, Float), null, null, cast(inf.fill.minSpaceX, Int), cast(inf.fill.maxSpaceX, Int), this.rng.random, onAdd, 0.0, null);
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
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        this.fogs = ([] : Array<h2d.Bitmap>);
        if (infos.name != "clouds" && parallaxName != "clouds") {
            if (infos.name != "bulbi" && parallaxName != "bulbi") {
                if (this.lmap != null) {
                    if (this.lmap.rooms[0] != null) {
                        if (!this.lmap.rooms[0].isInZBranch() || !cast(infos.props.disableInZDoor, Bool)) {
                            super.renderParallax(infos, parallaxName);
                        }
                    } else {
                        super.renderParallax(infos, parallaxName);
                    }
                } else {
                    super.renderParallax(infos, parallaxName);
                }
            } else {
                super.renderParallax(infos, parallaxName);
            }
        } else {
            var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
            var limitBounds: h2d.col.Bounds = new h2d.col.Bounds();
            limitBounds.xMin = lmapBounds.xMin;
            limitBounds.yMin = lmapBounds.yMin;
            limitBounds.xMax = lmapBounds.xMax;
            limitBounds.yMax = lmapBounds.yMax;
            limitBounds.yMax = limitBounds.yMin + this.horizonY;
            var p: ParallaxBatch = new ParallaxBatch(t, limitBounds, this.level.viewport, null);
            this.level.scroller.addChildAt(p, Const.DP_BACKGROUND);
            p.hasRotationScale = false;
            this.parallaxes.insert(5, p);
            super.applyLayerConf(p, "BackgroundFar", true);
            (cast p.addShader(new LScatContrib(0.25)) : LScatContrib);
            p.blendMode = h2d.BlendMode.Alpha;
            var var96: String = "bg/" + "cloud";
            var var100: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
            var var39: LibGroup = (var96 == null ? atlas.currentGroup : atlas.groups.get(var96));
            for (var103 in var39.anim) {
                var100.push(atlas.getTile(var96, var103));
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
                e = l.alloc(atlas.getTileRandom("bg/" + "cloud", 0.5, 0.5, this.rng.random, null));
                e.setPosition(p1.x, p1.y);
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
                var indexOf2: Int;
                indexOf2 = k1.indexOf(path, null);
                var var21: Bool;
                if (indexOf2 == 0) {
                    var var16: String = getRootName(k1);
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
                                    d.foreground = this.level.slib.getTile(k1, i, rx, ry, null);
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
                                    d.alpha = this.level.slib.getTile(k1 + "_alpha", i, rx, ry, null);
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
                                    d.background = this.level.slib.getTile(k1 + "_BG", i, rx, ry, null);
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
                (deck.draw(null) : RandDeck).pop();
            } else {
                var t1: { var alpha: h2d.Tile; var background: h2d.Tile; var foreground: h2d.Tile; } = (deck.draw(null) : RandDeck).pop();
                tiles.push({ px: px, foreground: t1.foreground, alpha: t1.alpha, background: t1.background });
                remainingWid -= tile.width;
                px += tile.width;
            }
        }
        Lib.shuffleArray((cast tiles : Array<Dynamic>), this.rng.random);
        var nrm: Int = Math.floor((1.0 - density) * tiles.length);
        var i: Int = 0;
        while (i < nrm) {
            i++;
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
            var rXmax: Int = r.xmax;
            for (cx in r.xmin...rXmax) {
                var lmap2: LevelMap = this.lmap;
                var var157: Int = z.ymax - 1;
                var decoGrid2: Array<Int> = lmap2.decoGrid;
                var wid2: Int = lmap2.wid;
                var var158: Int = cx + var157 * lmap2.wid;
                var wid3: Int = lmap2.wid;
                decoGrid2[var158] = lmap2.decoGrid[cx + var157 * lmap2.wid] | 524288;
                var rYmax: Int = r.ymax;
                for (cy in r.ymin...rYmax) {
                    var lmap3: LevelMap = this.lmap;
                    var decoGrid3: Array<Int> = lmap3.decoGrid;
                    var wid4: Int = lmap3.wid;
                    var var176: Int = cx + cy * lmap3.wid;
                    var wid5: Int = lmap3.wid;
                    decoGrid3[var176] = lmap3.decoGrid[cx + cy * lmap3.wid] | 262144;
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

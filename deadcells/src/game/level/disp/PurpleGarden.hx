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
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.heaps.slib.TileFlipMode;
import shader.Foggy;
import shader.ReflectIgnored;

enum __ClosureCtx_18764 {
    Ctx(arg0: ParallaxGroup, arg1: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, arg2: ((Float, Float, Int) -> Void), arg3: PurpleGarden);
}

enum __ClosureCtx_18768 {
    Ctx(arg0: Int, arg1: Int, arg2: Int, arg3: StaticGeometryGroup, arg4: PurpleGarden);
}

class PurpleGarden extends BiomeDisp {
    public var sbGodRays: HSpriteBatch;

    public function new(p: pr.Level, map: LevelMap) {
        super(p, map, (cast Data.level.byId.get("PurpleGarden") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        this.floorStampOffset = 5;
        this.junkMode = JunkMode.InsideOutside;
        this.fxTorch = "fxTorchDoubleBlue";
        this.fxCauldron = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
        this.fxTorchEmitterColor = 9239547;
    }

    public override function initGroups(): Void {
        super.initGroups();
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbGodRays = new HSpriteBatch(levelSlib.pages[0], null);
        this.sbGodRays.blendMode = h2d.BlendMode.Add;
        (cast this.sbGodRays.addShader(new ReflectIgnored()) : ReflectIgnored);
        this.sbGodRays.alpha = 0.5;
        this.level.scroller.addChildAt(this.sbGodRays, Const.DP_ROOM_BACK_FX);
    }

    public function towerPartRand(n: Int, ratio: Float, lastFrame: Int): Int {
        var var12: Float = n * ratio;
        var nAug: Int = n + Std.int((var12 > 0.0 ? var12 + 0.5 : (var12 < 0.0 ? var12 - 0.5 : 0.0)));
        var rng2: Rand = this.rng;
        var var20: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var20;
        var i: Int = ((Std.int(var20) & 1073741823) : Int) % nAug;
        if (i == lastFrame && i != 0) {
            i++;
        }
        return (i >= n ? 0 : i);
    }

    public function placeTower(x: Float, y: Float, hei: Float, px: Float, py: Float, group: ParallaxGroup): Void {
        var remainingHei: Float = hei;
        var lastFrameUsed: Array<Int> = [0];
        while (remainingHei > 0.0) {
            var levelSlib: SpriteLib = this.level.slib;
            var var19: ((Int) -> Int) = (this_) -> this.towerPartRand(this_, 0.5, lastFrameUsed[0]);
            if (0 < 0 || !levelSlib.groups.exists("bgFrontTowerMiddle") || (levelSlib.groups.get("bgFrontTowerMiddle") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "bgFrontTowerMiddle";
            }
            lastFrameUsed[0] = (var19 == null ? Std.random : var19)((levelSlib.groups.get("bgFrontTowerMiddle") : LibGroup).frames.length);
            var t: h2d.Tile = this.level.slib.getTile("bgFrontTowerMiddle", lastFrameUsed[0], px, py, null);
            y -= t.height;
            group.parallaxAdd(x, y, t);
            remainingHei -= t.height;
        }
    }

    public override function renderBackWalls(): Void {
        super.renderBackWalls();
        this.renderBgGrids();
    }

    public function renderBgGrids(): Void {
        var levelSlib: SpriteLib = this.level.slib;
        if (0 < 0 || !levelSlib.groups.exists("bgGrille") || (levelSlib.groups.get("bgGrille") : LibGroup).frames.length <= 0) {
            return;
        }
        var grids: Array<Grid> = ([] : Array<Grid>);
        var cx: Int;
        var cy: Int;
        var addToGrids: ((Int, Int) -> Void) = function(cx: Int, cy: Int) {
        var lastGrid: Grid;
        var gridsLength: Int = grids.length;
        for (i in 0...gridsLength) {
            lastGrid = grids[grids.length - (i + 1)];
            if (lastGrid.yPos == cy && lastGrid.rightPos == cx - 1) {
                lastGrid.rightPos = cx;
                return;
            }
        }
        var newGrid: Grid = new Grid(cx, cy);
        grids.push(newGrid);
    };
        var lmapRooms: Array<Room> = cast this.lmap.rooms;
        var var26: Int;
        var var30: Int;
        for (room in lmapRooms) {
            if (room.rGroup == 116 && room.name != "towerBase" && room.name != "towerTop" && room.name != "towerTopLore") {
                continue;
            }
            var roomHei: Int;
            roomHei = room.hei;
            for (y in 0...roomHei) {
                var roomWid: Int;
                roomWid = room.wid;
                for (x in 0...roomWid) {
                    var26 = room.x;
                    cx = room.x + x;
                    cy = room.y + y;
                    var flagsToTest: Int;
                    flagsToTest = (room.name == "start" ? 2568 : 2570);
                    var expectedResult: Int;
                    expectedResult = 512;
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                        var30 = cx + cy * lmap3.wid;
                        var30 = lmap3.decoGrid[var30];
                    } else {
                        var30 = 0;
                    }
                    var30 = var30 & flagsToTest;
                    if (var30 == expectedResult) {
                        addToGrids(cx, cy);
                    }
                }
            }
        }
        var i: Int = 0;
        var minHoleLength: Int = 3;
        var maxHoleLength: Int = 6;
        var var25: Int;
        var var28: Int;
        while (i < grids.length) {
            var curGrid: Grid = grids[i];
            var rng2: Rand = this.rng;
            var var39: Float = rng2.seed;
            var39 = rng2.seed * 16807.0;
            var39 %= 2147483647.0;
            rng2.seed = var39;
            var var41: Float;
            var41 = ((Std.int(var39) & 1073741823) : Int) % 100;
            var var42: Float;
            var42 = 90.0 / curGrid.get_length();
            if (var41 < var42) {
                i++;
            } else {
                var rng3: Rand = this.rng;
                var length2: Int = curGrid.get_length();
                var var96: Int = maxHoleLength - 1;
                var41 = rng3.seed;
                var41 = rng3.seed * 16807.0;
                var41 %= 2147483647.0;
                rng3.seed = var41;
                var var97: Int = Std.int(var41);
                var25 = 1073741823;
                var var98: Int = var97 & 1073741823;
                if (length2 < var96) {
                    var25 = length2;
                } else {
                    var25 = var96;
                }
                var holeLength: Int = var98 % var25 + minHoleLength;
                if (curGrid.get_length() < holeLength) {
                    holeLength = curGrid.get_length();
                }
                var rng4: Rand = this.rng;
                var25 = curGrid.get_length();
                var25 += 1;
                var25 -= holeLength;
                var42 = rng4.seed;
                var42 = rng4.seed * 16807.0;
                var42 %= 2147483647.0;
                rng4.seed = var42;
                var26 = Std.int(var42);
                var26 = var26 & 1073741823;
                var26 = var26 % var25;
                grids.remove(curGrid);
                var hasAddedGrid: Bool = false;
                if (var26 > 0) {
                    var leftGrid: Grid;
                    leftGrid = new Grid(curGrid.leftPos, curGrid.yPos, var26 + 1);
                    grids.insert(i, leftGrid);
                    i++;
                }
                var28 = curGrid.get_length();
                if (var26 + holeLength < var28) {
                    var var106: Int;
                    var106 = curGrid.leftPos + var26 + holeLength;
                    var28 = curGrid.yPos;
                    var30 = curGrid.get_length();
                    var30 -= var26 + holeLength;
                    var rightGrid: Grid;
                    rightGrid = new Grid(var106, var28, var30);
                    grids.insert(i, rightGrid);
                    i++;
                }
            }
        }
        for (grid in grids) {
            var t: h2d.Tile;
            t = null;
            var lmap4: LevelMap;
            lmap4 = this.lmap;
            var var116: Int;
            var116 = grid.leftPos - 1;
            var gridYPos: Int;
            gridYPos = grid.yPos;
            var var121: Bool;
            if (var116 >= 0 && var116 < lmap4.wid && gridYPos >= 0 && gridYPos < lmap4.hei) {
                var collisions2: Array<Int>;
                collisions2 = lmap4.collisions;
                var wid2: Int;
                wid2 = lmap4.wid;
                var25 = var116 + gridYPos * wid2;
                var26 = collisions2.length;
                if ((var116 + gridYPos * wid2 : UInt) >= (var26 : UInt)) {
                    var25 = 0;
                } else {
                    var25 = collisions2[var25];
                }
                var25 = var25 & 1;
                var121 = var25 != 0;
            } else {
                var121 = true;
            }
            if (var121) {
                t = this.level.slib.getTile("bgGrille", 0, 0.0, 1.0, null);
            } else {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var26 = grid.leftPos;
                var26 = grid.leftPos - 1;
                var var127: Int;
                var127 = grid.yPos + 1;
                var var131: Bool;
                if (var26 >= 0 && var26 < lmap2.wid && var127 >= 0 && var127 < lmap2.hei) {
                    var collisions3: Array<Int>;
                    collisions3 = lmap2.collisions;
                    var wid3: Int;
                    wid3 = lmap2.wid;
                    var28 = var26 + var127 * wid3;
                    if ((var26 + var127 * wid3 : UInt) >= (collisions3.length : UInt)) {
                        var28 = 0;
                    } else {
                        var28 = collisions3[var28];
                    }
                    var28 = var28 & 1;
                    var131 = var28 != 0;
                } else {
                    var131 = true;
                }
                if (!var131) {
                    t = this.level.slib.getTile("bgGrille", 0, 0.0, 1.0, null);
                } else {
                    t = this.level.slib.getTile("bgGrille", 0, 0.0, 1.0, null);
                }
            }
            var26 = grid.leftPos;
            this.groupBackProps.add(grid.leftPos * 24, (grid.yPos + 1) * 24, t);
            var gridRightPos: Int;
            gridRightPos = grid.rightPos;
            for (x1 in grid.leftPos + 1...gridRightPos) {
                t = this.level.slib.getTileRandom("bgGrille", 0.0, 1.0, this.rng.random, null);
                this.groupBackProps.add(x1 * 24, (grid.yPos + 1) * 24, t);
            }
            t = null;
            var lmap5: LevelMap;
            lmap5 = this.lmap;
            var var172: Int;
            var172 = grid.rightPos + 1;
            var gridYPos2: Int;
            gridYPos2 = grid.yPos;
            var var187: Bool;
            if (var172 >= 0 && var172 < lmap5.wid && gridYPos2 >= 0 && gridYPos2 < lmap5.hei) {
                var26 = var172 + gridYPos2 * lmap5.wid;
                var26 = lmap5.collisions[var26];
                var26 = var26 & 1;
                var187 = var26 != 0;
            } else {
                var187 = true;
            }
            if (var187) {
                t = this.level.slib.getTile("bgGrille", 0, 0.0, 1.0, null);
            } else {
                var lmap6: LevelMap;
                lmap6 = this.lmap;
                var var198: Int;
                var198 = grid.rightPos + 1;
                var var200: Int;
                var200 = grid.yPos + 1;
                var var203: Bool;
                if (var198 >= 0 && var198 < lmap6.wid && var200 >= 0 && var200 < lmap6.hei) {
                    var var57: Int;
                    var57 = var198 + var200 * lmap6.wid;
                    var57 = lmap6.collisions[var57];
                    var57 = var57 & 1;
                    var203 = var57 != 0;
                } else {
                    var203 = true;
                }
                if (!var203) {
                    t = this.level.slib.getTile("bgGrille", 0, 0.0, 1.0, null);
                } else {
                    t = this.level.slib.getTile("bgGrille", 0, 0.0, 1.0, null);
                }
            }
            this.groupBackProps.add(grid.rightPos * 24, (grid.yPos + 1) * 24, t);
        }
    }

    public override function onAddParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, p: Parallax, pg: ParallaxGroup): Void {
        if (inf.name == "PGarden_fogtest") {
            var tex: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
            tex.set_wrap(h3d.mat.Wrap.Repeat);
            var smokeShader: Foggy = new Foggy(tex);
            (cast pg.addShader(smokeShader) : Foggy);
            if (this.lmap.biome.smokeShader != null) {
                var sdat: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; };
                sdat = this.lmap.biome.smokeShader;
                if (sdat.mode != null) {
                    smokeShader.constModified = true;
                    smokeShader.mode__ = cast(sdat.mode, Int);
                }
                if (sdat.alpha != null) {
                    smokeShader.alpha__ = cast(sdat.alpha, Float);
                }
                if (sdat.contrib != null) {
                    smokeShader.contrib__ = cast(sdat.contrib, Float);
                }
                if (sdat.power != null) {
                    smokeShader.power__ = cast(sdat.power, Float);
                }
                if (sdat.scale != null) {
                    smokeShader.scale__ = cast(sdat.scale, Float);
                }
                if (sdat.speed != null) {
                    smokeShader.speed__ = cast(sdat.speed, Float);
                }
            }
        }
        var var60: Float = 1e+20;
        var var24: Float = 1e+20;
        var var25: Float = -1e+20;
        var var26: Float = -1e+20;
        var var61: Bool = true;
        for (var31 in this.lmap.rooms) {
            for (var35 in (cast var31.markers : Array<Marker>)) {
                if (var35.kind == "CustomSpot" && var35.customId == "groundLevel") {
                    var var74: Int;
                    var74 = var31.x + var35.cx;
                    var var76: Int;
                    var76 = var31.y + var35.cy;
                    if (var61 || var74 < var60) {
                        var60 = var74;
                    }
                    if (var61 || var76 < var24) {
                        var24 = var76;
                    }
                    if (var61 || var25 < var74 + var35.width) {
                        var25 = var74 + var35.width;
                    }
                    if (var61 || var26 < var76 + var35.height) {
                        var26 = var76 + var35.height;
                    }
                    var61 = false;
                }
            }
        }
        var groundLevel: Int = Std.int((this.lmap.hei - var24) * 24.0);
        var groundLevelWhenParallaxAreCorrect: Int = 768;
        var correctionY: Int = groundLevelWhenParallaxAreCorrect - groundLevel;
        if (p != null) {
            p.posChanged = true;
            p.y += correctionY;
        }
        if (pg != null) {
            pg.posChanged = true;
            pg.y += correctionY;
        }
    }

    public override function parallaxHFill(p: ParallaxGroup, tiles: Array<Dynamic>, inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, rng: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void), y: Float = 0.0, randomAdditionalTile: h2d.Tile): Void {
        var newOnAdd: ((Float, Float, Int) -> Void) = onAdd;
        if (inf.name == "PGarden_FrontTower") {
            newOnAdd = (function(__a0: Float, __a1: Float, __a2: Int): Void { __anon_33177(p, inf, onAdd, this, __a0, __a1, __a2); });
        }
        super.parallaxHFill(p, cast tiles, inf, rng, newOnAdd, y, null);
    }

    public function addColumns(r: Room): Void {
        var abortFlags: Int = 262144;
        for (pf in this.lmap.getRoomPlatforms(r.id, true)) {
            if (pf.wid < 5) {
                continue;
            }
            var xmin: Int;
            xmin = -1;
            var xmax: Int;
            xmax = -1;
            var height: Int;
            height = -1;
            var left: Int;
            left = pf.left;
            var right: Int;
            right = pf.left + pf.wid - 1;
            var var17: Int;
            var17 = right + 1;
            for (x in left...var17) {
                var curHeight: Int;
                curHeight = 0;
                var shouldBreak: Bool;
                shouldBreak = false;
                while (true) {
                    var var116: Bool;
                    if (r.y < pf.walkY - curHeight) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var var43: Int;
                        var43 = pf.walkY - curHeight;
                        var var112: Bool;
                        if (x >= 0 && x < lmap3.wid && var43 >= 0 && var43 < lmap3.hei) {
                            if (x < 0 || x >= lmap3.wid || var43 < 0 || var43 >= lmap3.hei || lmap3.collisions[x + var43 * lmap3.wid] & 225 == 1) {
                                var var29: Bool;
                                if (x >= 0 && x < lmap3.wid && var43 >= 0 && var43 < lmap3.hei) {
                                    if (lmap3.collisions[x + var43 * lmap3.wid] & 8 != 0) {
                                        if (x < 0 || x >= lmap3.wid || var43 + 1 < 0 || var43 + 1 >= lmap3.hei || lmap3.collisions[x + (var43 + 1) * lmap3.wid] & 1 != 0) {
                                            var29 = x >= 0 && x < lmap3.wid && var43 - 1 >= 0 && var43 - 1 < lmap3.hei && lmap3.collisions[x + (var43 - 1) * lmap3.wid] & 512 != 0;
                                        } else {
                                            var29 = true;
                                        }
                                    } else {
                                        var29 = false;
                                    }
                                } else {
                                    var29 = false;
                                }
                                var112 = !var29;
                            } else {
                                var112 = false;
                            }
                        } else {
                            var112 = false;
                        }
                        var116 = !var112;
                    } else {
                        var116 = false;
                    }
                    if (!var116) {
                        break;
                    }
                    curHeight++;
                }
                if (shouldBreak) {
                    break;
                }
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var pfCollY: Int;
                pfCollY = pf.collY;
                var var196: Bool;
                if (x >= 0 && x < lmap4.wid && pfCollY >= 0 && pfCollY < lmap4.hei) {
                    if (x < 0 || x >= lmap4.wid || pfCollY < 0 || pfCollY >= lmap4.hei || lmap4.collisions[x + pfCollY * lmap4.wid] & 225 == 1) {
                        var var194: Bool;
                        if (x >= 0 && x < lmap4.wid && pfCollY >= 0 && pfCollY < lmap4.hei) {
                            if (lmap4.collisions[x + pfCollY * lmap4.wid] & 8 != 0) {
                                if (x < 0 || x >= lmap4.wid || pfCollY + 1 < 0 || pfCollY + 1 >= lmap4.hei || lmap4.collisions[x + (pfCollY + 1) * lmap4.wid] & 1 != 0) {
                                    var194 = x >= 0 && x < lmap4.wid && pfCollY - 1 >= 0 && pfCollY - 1 < lmap4.hei && lmap4.collisions[x + (pfCollY - 1) * lmap4.wid] & 512 != 0;
                                } else {
                                    var194 = true;
                                }
                            } else {
                                var194 = false;
                            }
                        } else {
                            var194 = false;
                        }
                        var196 = !var194;
                    } else {
                        var196 = false;
                    }
                } else {
                    var196 = false;
                }
                var var276: Bool;
                if (var196 && (xmin == -1 || curHeight == height)) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var var201: Int;
                    var201 = pf.walkY - curHeight;
                    if (x >= 0 && x < lmap2.wid && var201 >= 0 && var201 < lmap2.hei) {
                        if (x < 0 || x >= lmap2.wid || var201 < 0 || var201 >= lmap2.hei || lmap2.collisions[x + var201 * lmap2.wid] & 225 == 1) {
                            var var275: Bool;
                            if (x >= 0 && x < lmap2.wid && var201 >= 0 && var201 < lmap2.hei) {
                                if (lmap2.collisions[x + var201 * lmap2.wid] & 8 != 0) {
                                    if (x < 0 || x >= lmap2.wid || var201 + 1 < 0 || var201 + 1 >= lmap2.hei || lmap2.collisions[x + (var201 + 1) * lmap2.wid] & 1 != 0) {
                                        var275 = x >= 0 && x < lmap2.wid && var201 - 1 >= 0 && var201 - 1 < lmap2.hei && lmap2.collisions[x + (var201 - 1) * lmap2.wid] & 512 != 0;
                                    } else {
                                        var275 = true;
                                    }
                                } else {
                                    var275 = false;
                                }
                            } else {
                                var275 = false;
                            }
                            var276 = !var275;
                        } else {
                            var276 = false;
                        }
                    } else {
                        var276 = false;
                    }
                } else {
                    var276 = false;
                }
                if (var276) {
                    if (xmin == -1) {
                        xmin = x;
                        height = curHeight;
                    }
                    xmax = x;
                } else {
                    if (xmin != -1) {
                        if (xmax - xmin > 6) {
                            this.addColumnsInArea(xmin, xmax, pf.walkY - height + 1, pf.walkY);
                        }
                        xmin = -1;
                        height = -1;
                    }
                }
            }
        }
    }

    public function addColumnsInArea(xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        var setFlags: Int = 262144;
        var abortFlags: Int = 0;
        var requiredFlags: Int = 0;
        var group: StaticGeometryGroup = this.groupBackWallProps;
        var width: Int = xmax - xmin + 1;
        var margin: Int = 2;
        var padding: Int = 4;
        this.fillHorizontalCentered(width, margin, padding, xmin, ymax, 0.5, 1.0, 0.9, ["columnTileBase"], setFlags, abortFlags, requiredFlags, group, (function(__a0: String, __a1: Int, __a2: Int, __a3: Int, __a4: Int): Void { __anon_33178(ymin, setFlags, abortFlags, group, this, __a0, __a1, __a2, __a3, __a4); }));
    }

    public function addAlcoves(z: DecoZone): Void {
        if (z.xmax - z.xmin < 4 || z.ymax - z.ymin < 5) {
            return;
        }
        var abortFlags: Int = 262144;
        var requiredFlags: Int = 8;
        var var10: Bool;
        if (this.isAboveGround(z) && !this.level.isSubLevel) {
            var rng2: Rand = this.rng;
            var var32: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var32;
            var10 = ((Std.int(var32) & 1073741823) : Int) % 10007 / 10007.0 <= 0.66;
        } else {
            var10 = true;
        }
        if (var10) {
            var setFlags: Int = 786432;
            var assetList: Array<String> = ["alcove"];
            if (z.flags & 2097152 == 0) {
                assetList.push("cheminee");
            }
            this.fillHorizontalCenteredZone(z, 1, 3, z.ymax - 1, 0.0, 1.0, 0.7, assetList, setFlags, abortFlags, requiredFlags, this.groupBackWallProps, null);
        } else {
            this.fillHorizontalCenteredZone(z, 1, 3, z.ymax - 1, 0.0, 1.0, 0.7, ["arche_open"], 786448, abortFlags, requiredFlags, this.groupBackWallProps, null);
        }
    }

    public function addSmallWindows(z: DecoZone, tileNames: Array<String>): Void {
        if (z.xmax - z.xmin < 4 || z.ymax - z.ymin < 6) {
            return;
        }
        var setFlags: Int = 262160;
        var abortFlags: Int = 262160;
        var requiredFlags: Int = 8;
        var marginY: Int = 3;
        var paddingY: Int = 4;
        var marginX: Int = 1;
        var paddingX: Int = 0;
        var toFillY: Int = z.ymax - z.ymin - marginY;
        var curY: Int = z.ymax - 1;
        while (marginY < toFillY) {
            var maxHei: Int = this.fillHorizontalCenteredZone(z, marginX, paddingX, curY, 0.0, 1.0, 1.0, tileNames, setFlags, abortFlags, requiredFlags, this.groupBackWalls, function(tileName: String, pixelPosX: Int, pixelPosY: Int, wid: Int, hei: Int) {
        var levelSlib2: SpriteLib;
        var arg0SbGodRays2: HSpriteBatch;
        var var73: Null<Int>;
        var var76: Null<Float>;
        var var79: Null<Float>;
        var hSpriteBE: HSpriteBE;
        var pivot2: SpritePivot;
        this.addDecoLight(pixelPosX + wid * 0.5, pixelPosY - hei / 4.0, "PurpleGardenWindow");
        if (tileName != "window_A" && tileName != "window_A_G") {
            if (tileName == "windowC") {
                levelSlib2 = this.level.slib;
                arg0SbGodRays2 = this.sbGodRays;
                var73 = 0;
                var76 = cast 1;
                var79 = cast 0;
                if (var79 == null) {
                    var79 = 0.0;
                }
                if (var76 == null) {
                    var76 = 0.0;
                }
                if (var73 == null) {
                    var73 = 0;
                }
                if (arg0SbGodRays2.tile.isDisposed() && levelSlib2.pages.length == 1) {
                    arg0SbGodRays2.tile.setTexture(levelSlib2.pages[0].innerTex);
                }
                hSpriteBE = new HSpriteBE(arg0SbGodRays2, levelSlib2, "castleWindowGlow_b", var73);
                pivot2 = hSpriteBE.pivot;
                pivot2.centerFactorX = cast(var76, Float);
                pivot2.centerFactorY = cast(var79, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                hSpriteBE.updateTile();
                hSpriteBE.x = pixelPosX + wid - 14;
                hSpriteBE.y = pixelPosY - hei + 18;
            }
        } else {
            var levelSlib: SpriteLib = this.level.slib;
            var arg0SbGodRays: HSpriteBatch = this.sbGodRays;
            var var19: Null<Int> = 0;
            var var20: Null<Float> = cast 1;
            var var21: Null<Float> = cast 0;
            if (var21 == null) {
                var21 = 0.0;
            }
            if (var20 == null) {
                var20 = 0.0;
            }
            if (var19 == null) {
                var19 = 0;
            }
            if (arg0SbGodRays.tile.isDisposed() && levelSlib.pages.length == 1) {
                arg0SbGodRays.tile.setTexture(levelSlib.pages[0].innerTex);
            }
            var godRay: HSpriteBE = new HSpriteBE(arg0SbGodRays, levelSlib, "castleWindowGlow", var19);
            var godRayPivot: SpritePivot = godRay.pivot;
            godRayPivot.centerFactorX = cast(var20, Float);
            godRayPivot.centerFactorY = cast(var21, Float);
            godRayPivot.usingFactor = true;
            godRayPivot.isUndefined = false;
            godRay.updateTile();
            godRay.x = pixelPosX + wid;
            godRay.y = pixelPosY - hei + 33;
        }
    });
            toFillY -= maxHei + paddingY;
            curY -= maxHei + paddingY;
        }
    }

    public function fillHorizontalCenteredZone(z: DecoZone, marginX: Int, paddingX: Int, curY: Int, pivotX: Float, pivotY: Float, placeChance: Float, tileNames: Array<String>, setFlags: Int, abortFlags: Int, requiredFlags: Int, group: StaticGeometryGroup, onAdd: ((String, Int, Int, Int, Int) -> Void)): Int {
        return this.fillHorizontalCentered(z.xmax - z.xmin, marginX, paddingX, z.xmin, curY, pivotX, pivotY, placeChance, tileNames, setFlags, abortFlags, requiredFlags, group, onAdd);
    }

    public function fillHorizontalCentered(widthToFill: Int, marginX: Int, paddingX: Int, initX: Int, curY: Int, pivotX: Float, pivotY: Float, placeChance: Float, tileNames: Array<String>, setFlags: Int, abortFlags: Int, requiredFlags: Int, group: StaticGeometryGroup, onAdd: ((String, Int, Int, Int, Int) -> Void)): Int {
        var toFillX: Int = widthToFill - marginX;
        var curX: Int = initX + marginX;
        var maxHei: Int = 0;
        var objectsToPlace: Array<{ var name: String; var tile: h2d.Tile; var x: Int; }> = ([] : Array<{ var name: String; var tile: h2d.Tile; var x: Int; }>);
        while (marginX < toFillX) {
            var tileName: String = this.rng.arrayPick((cast tileNames : Array<Dynamic>));
            var tile: h2d.Tile = group.getTileRandom(tileName, pivotX, pivotY, this.rng.random, TileFlipMode.None, Main.ME != null && Main.ME.options.noBlood == false);
            if (tile == null) {
                break;
            }
            var wid: Int = Std.int(tile.width * 0.041666666666666664);
            var hei: Int = Std.int(tile.height * 0.041666666666666664);
            if (maxHei < hei) {
                maxHei = hei;
            }
            if (toFillX - wid < marginX) {
                break;
            }
            objectsToPlace.push({ x: curX, tile: tile, name: tileName });
            toFillX -= wid;
            curX += wid;
            if (marginX < toFillX - paddingX) {
                toFillX -= paddingX;
                curX += paddingX;
            } else {
                break;
            }
        }
        var centerOffset: Int = Std.int(toFillX / 2);
        for (object in objectsToPlace) {
            var pixelPosX: Int;
            pixelPosX = (object.x + centerOffset) * 24;
            var pixelPosY: Int;
            pixelPosY = (curY + 1) * 24;
            var rng2: Rand;
            rng2 = this.rng;
            var seed2: Float;
            seed2 = rng2.seed;
            var var86: Float;
            var86 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var86;
            if (((Std.int(var86) & 1073741823) : Int) % 10007 / 10007.0 < placeChance) {
                var success: Bool;
                success = super.addPixelTile(group, object.tile, pixelPosX, pixelPosY, setFlags, abortFlags, requiredFlags, null, null, null) != null;
                if (success && onAdd != null) {
                    onAdd(object.name, pixelPosX, pixelPosY, object.tile.width, object.tile.height);
                }
            }
        }
        return maxHei;
    }

    public function isAboveGround(z: DecoZone): Bool {
        var var2: Float = 1e+20;
        var var3: Float = 1e+20;
        var var4: Float = -1e+20;
        var var5: Float = -1e+20;
        var var6: Bool = true;
        for (var13 in this.lmap.rooms) {
            for (var17 in (cast var13.markers : Array<Marker>)) {
                if (var17.kind == "CustomSpot" && var17.customId == "groundLevel") {
                    var var32: Int;
                    var32 = var13.x + var17.cx;
                    var var34: Int;
                    var34 = var13.y + var17.cy;
                    if (var6 || var32 < var2) {
                        var2 = var32;
                    }
                    if (var6 || var34 < var3) {
                        var3 = var34;
                    }
                    if (var6 || var4 < var32 + var17.width) {
                        var4 = var32 + var17.width;
                    }
                    if (var6 || var5 < var34 + var17.height) {
                        var5 = var34 + var17.height;
                    }
                    var6 = false;
                }
            }
        }
        return z.ymax <= var5;
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        if (z.flags & 16 == 0 && z.flags & 8 != 0) {
            if (z.hasGround) {
                this.addAlcoves(z);
            }
            if (this.isAboveGround(z) && !this.level.isSubLevel) {
                this.addSmallWindows(z, ["meurtriere", "window_A", "window_A_G", "window_B", "window_B_G", "windowC"]);
            } else {
                this.addSmallWindows(z, ["window_B", "window_B_G", "vitrail"]);
            }
        }
    }

    public function shouldSkipLightPoint(px: Int, py: Int, maxDist: Int): Bool {
        for (p in this.lightPoints) {
            var pCx: Float;
            pCx = p.cx;
            var pCy: Float;
            pCy = p.cy;
            if ((pCx - px) * (pCx - px) + (pCy - py) * (pCy - py) < maxDist * maxDist) {
                return true;
            }
        }
        return false;
    }

    public function addLights(r: Room): Void {
        if (r.rTemplate == "PGTowerTopLore") {
            this.addCarriageDoorLights(r);
        }
        var var45: Int = r.y + r.hei;
        for (cy in r.y...var45) {
            var var46: Int;
            var46 = r.x + r.wid;
            for (cx in r.x...var46) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var decoFlags: Int;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    decoFlags = lmap2.decoGrid[cx + cy * lmap2.wid];
                } else {
                    decoFlags = 0;
                }
                if (decoFlags & 512 != 0 && decoFlags & 2 == 0) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var18: Bool;
                    if (cx >= 0 && cx < lmap3.wid && cy - 1 >= 0 && cy - 1 < lmap3.hei) {
                        var18 = lmap3.collisions[cx + (cy - 1) * lmap3.wid] & 1 != 0;
                    } else {
                        var18 = true;
                    }
                    var var22: Bool;
                    if (!var18) {
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        var22 = cx - 1 < 0 || cx - 1 >= lmap4.wid || cy < 0 || cy >= lmap4.hei || lmap4.collisions[cx - 1 + cy * lmap4.wid] & 1 != 0;
                    } else {
                        var22 = true;
                    }
                    var var24: Bool;
                    if (!var22) {
                        var lmap5: LevelMap;
                        lmap5 = this.lmap;
                        var24 = cx + 1 < 0 || cx + 1 >= lmap5.wid || cy < 0 || cy >= lmap5.hei || lmap5.collisions[cx + 1 + cy * lmap5.wid] & 1 != 0;
                    } else {
                        var24 = true;
                    }
                    var var25: Bool;
                    if (!var24) {
                        var lmap6: LevelMap;
                        lmap6 = this.lmap;
                        var var114: Int;
                        var114 = cx - 1;
                        var25 = var114 < 0 || var114 >= lmap6.wid || cy + 1 < 0 || cy + 1 >= lmap6.hei || lmap6.collisions[var114 + (cy + 1) * lmap6.wid] & 1 != 0;
                        var25 = !var25;
                    } else {
                        var25 = true;
                    }
                    if (var25) {
                        continue;
                    }
                    var px: Int;
                    px = cx * 24 + 6;
                    var py: Int;
                    py = (cy + 1) * 24;
                    var25 = this.shouldSkipLightPoint(px, py, 240);
                    if (var25) {
                        continue;
                    }
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var141: Float;
                    var141 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var141;
                    if (!(((Std.int(var141) & 1073741823) : Int) % 10007 / 10007.0 < 0.2)) {
                        var rng3: Rand;
                        rng3 = this.rng;
                        var var154: Float;
                        var154 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = var154;
                        if (((Std.int(var154) & 1073741823) : Int) % 10007 / 10007.0 < 0.25) {
                            py -= 72;
                            var25 = this.lmap.hasZoneDecoFlag(DecoFlag.Water, cx - 1, cy - 3, 3, 2);
                            if (!var25) {
                                var lmap7: LevelMap;
                                lmap7 = this.lmap;
                                var var172: DecoFlag;
                                var172 = DecoFlag.BgWall;
                                var25 = true;
                                if (lmap7.hasZoneDecoFlag(var172, cx - 1, cy - 3, 3, 2, true) && !this.lmap.hasZoneDecoFlag(DecoFlag.BgWallHole, cx - 1, cy - 3, 3, 2)) {
                                    super.addTorch(px, py, null);
                                }
                            }
                        } else {
                            var rng4: Rand;
                            rng4 = this.rng;
                            var var196: Float;
                            var196 = (rng4.seed * 16807.0) % 2147483647.0;
                            rng4.seed = var196;
                            if (((Std.int(var196) & 1073741823) : Int) % 10007 / 10007.0 < 0.33) {
                                py -= 72;
                                if (this.lmap.hasZoneDecoFlag(DecoFlag.BgWall, cx - 1, cy - 3, 3, 2, true) && !this.lmap.hasZoneDecoFlag(DecoFlag.BgWallHole, cx - 1, cy - 3, 3, 2)) {
                                    super.addLantern(px, py);
                                }
                            } else {
                                var rng5: Rand;
                                rng5 = this.rng;
                                var var232: Float;
                                var232 = (rng5.seed * 16807.0) % 2147483647.0;
                                rng5.seed = var232;
                                if (((Std.int(var232) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
                                    var lmap8: LevelMap;
                                    lmap8 = this.lmap;
                                    if (!(cx < 0 || cx >= lmap8.wid || cy - 4 < 0 || cy - 4 >= lmap8.hei || lmap8.collisions[cx + (cy - 4) * lmap8.wid] & 1 != 0)) {
                                        super.addCauldronBrasero(px, py, "fireCauldronPurple");
                                    }
                                } else {
                                    if (decoFlags & 2097152 == 0) {
                                        super.addCandle(px, py);
                                        this.lightPoints.push(new tool.CPoint(px, py));
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public function addCarriageDoorLights(r: Room): Void {
        var markers: Array<Marker> = r.getMarkersOfType("LoreDeco");
        var carriageMarker: Marker = null;
        for (marker in markers) {
            if (marker.customId == "rondoCarriage") {
                carriageMarker = marker;
                break;
            }
        }
        if (carriageMarker == null) {
            return;
        }
        var markerPosX: Int = (r.x + carriageMarker.cx) * 24;
        var markerPosY: Int = (r.y + carriageMarker.cy + 1) * 24;
        super.addCauldronBrasero(markerPosX - 24, markerPosY, "fireCauldronPurple");
        super.addCauldronBrasero(markerPosX - 120, markerPosY, "fireCauldronPurple");
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        this.addLights(r);
        if (this.level.map.infos.group != 1) {
            this.addColumns(r);
        }
    }

    public override function clear(): Void {
        super.clear();
        var sbGodRaysChildren: Array<h2d.Object<Dynamic>> = cast this.sbGodRays.children;
        var length2: Int = sbGodRaysChildren.length;
        for (var6 in 0...length2) {
            var e: h2d.Object<Dynamic>;
            e = sbGodRaysChildren[var6];
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var sbGodRays2: HSpriteBatch = this.sbGodRays;
        if (sbGodRays2 != null && sbGodRays2.parent != null) {
            sbGodRays2.parent.removeChild(sbGodRays2);
        }
    }

    public override function onAddWallJunk(deckEntry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, px: Float, py: Float, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        if (deckEntry.name == "wallJunk/vitrail") {
            super.addDecoLight(px, py + 36.0, "PurpleGardenVitrail");
            super.addDecoLight(px + 24.0, py + 120.0, "PurpleGardenVitrail");
            super.addDecoLight(px - 24.0, py + 120.0, "PurpleGardenVitrail");
        } else {
            if (deckEntry.name == "wallJunk/rosace") {
                super.addDecoLight(px, (ymin + ymax) * 24 / 2.0, "PurpleGardenRosace");
            }
        }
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

    public function hasNormalTransitions(cx: Int, cy: Int): Bool {
        var lmap2: LevelMap = this.lmap;
        var var21: Int;
        if (cx - 1 >= 0 && cx - 1 < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
            var21 = lmap2.decoGrid[cx - 1 + cy * lmap2.wid];
        } else {
            var21 = 0;
        }
        var var11: Bool;
        if (var21 & 16 == 0) {
            var lmap3: LevelMap = this.lmap;
            var var28: Int = cx - 1;
            var var38: Int;
            if (var28 >= 0 && var28 < lmap3.wid && cy - 1 >= 0 && cy - 1 < lmap3.hei) {
                var38 = lmap3.decoGrid[var28 + (cy - 1) * lmap3.wid];
            } else {
                var38 = 0;
            }
            var11 = var38 & 16 != 0;
        } else {
            var11 = true;
        }
        var var14: Bool;
        if (!var11) {
            var lmap4: LevelMap = this.lmap;
            var var55: Int;
            if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                var55 = lmap4.decoGrid[cx + cy * lmap4.wid];
            } else {
                var55 = 0;
            }
            var14 = var55 & 16 != 0;
        } else {
            var14 = true;
        }
        var var74: Int;
        if (!var14) {
            var lmap5: LevelMap = this.lmap;
            if (cx >= 0 && cx < lmap5.wid && cy - 1 >= 0 && cy - 1 < lmap5.hei) {
                var74 = lmap5.decoGrid[cx + (cy - 1) * lmap5.wid];
            } else {
                var74 = 0;
            }
        } else {
            return true;
        }
        return var74 & 16 != 0;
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
        super.renderWallTransitions();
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
                if (!this.isOnlyCollision(cx, cy) && !this.hasNormalTransitions(cx, cy)) {
                    sample = sample | (isHole(cx - 1, cy - 1, hg) ? 1 : 0);
                    sample = sample | (isHole(cx, cy - 1, hg) ? 1 : 0) << 1;
                    sample = sample | (isHole(cx - 1, cy, hg) ? 1 : 0) << 2;
                    sample = sample | (isHole(cx, cy, hg) ? 1 : 0) << 3;
                    t = null;
                    a = 0.0;
                    switch (sample) {
                        case 1:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerExtTopLeft", 0.5, 0.5, this.rng.random, null);
                        case 2:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerExtTopRight", 0.5, 0.5, this.rng.random, null);
                        case 3:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampDown", 0.5, 0.5, this.rng.random, null);
                        case 4:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerExtDownLeft", 0.5, 0.5, this.rng.random, null);
                        case 5:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampSideRight", 0.5, 0.5, this.rng.random, null);
                        case 7:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerIntTopLeft", 0.5, 0.5, this.rng.random, null);
                        case 8:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerExtDownRight", 0.5, 0.5, this.rng.random, null);
                        case 10:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampSideLeft", 0.5, 0.5, this.rng.random, null);
                        case 11:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerIntTopRight", 0.5, 0.5, this.rng.random, null);
                        case 12:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampTop", 0.5, 0.5, this.rng.random, null);
                        case 13:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerIntDownLeft", 0.5, 0.5, this.rng.random, null);
                        case 14:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerIntDownRight", 0.5, 0.5, this.rng.random, null);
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
    }

    public override function renderCustomDeco(r: Room): Void {
        super.renderCustomDeco(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int;
            mcx = r.x + m.cx;
            var mcy: Int;
            mcy = r.y + m.cy;
            var mCustomId: String;
            mCustomId = m.customId;
            var t: h2d.Tile;
            var centerX: Float;
            var centerY: Float;
            switch (mCustomId) {
                case "arche":
                    super.addTile(this.groupBackWalls, m.customId, mcx, mcy, cast 0, cast 0, cast 0, cast 0, 16, null, null, null, null, null);
                case "rosace":
                    t = this.groupBackWalls.getTile(m.customId, 0, 0.5, cast 0, null);
                    centerX = mcx * 24 + t.width / 2.0;
                    centerY = mcy * 24 + t.height / 2.0;
                    super.addPixelTile(this.groupBackWalls, t, centerX, mcy * 24, 16, null, null, null, null, null);
                    super.addDecoLight(centerX, centerY, "PurpleGardenRosace");
                default:
                    continue;
            }
        }
    }

    public static function __anon_33177(p: ParallaxGroup, __cx1: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, __cx2: ((Float, Float, Int) -> Void), __cx3: PurpleGarden, inf: Float, onAdd: Float, this_: Int): Void {
        if (__cx2 != null) {
            __cx2(inf, onAdd, this_);
        }
        var bounds2: h2d.col.Bounds = p.bounds;
        var hei: Float = bounds2.yMax - bounds2.yMin - onAdd;
        __cx3.placeTower(inf, onAdd, hei, __cx1.pivotX, __cx1.pivotY, p);
    }

    public static function __anon_33178(ymin: Int, __cx1: Int, __cx2: Int, __cx3: StaticGeometryGroup, __cx4: PurpleGarden, setFlags: String, abortFlags: Int, group: Int, this_: Int, _arg: Int): Void {
        var tileTop: h2d.Tile = __cx3.getTile("columnTileTop", 0, 0.5, 1.0, TileFlipMode.None, Main.ME != null && Main.ME.options.noBlood == false);
        var curPixY: Int = group - _arg;
        var nTry: Int = 0;
        while (true) {
            var var23: Int = curPixY - tileTop.height;
            if (ymin * 24 >= var23) {
                break;
            }
            if (nTry >= 100) {
                break;
            }
            var var55: StaticGeometryGroup = __cx3;
            var var31: PurpleGarden = __cx4;
            var rng2: Rand = var31.rng;
            var tile: h2d.Tile = var55.getTileRandom("columnTile", 0.5, 1.0, var31.rng.random, TileFlipMode.None, Main.ME != null && Main.ME.options.noBlood == false);
            nTry++;
            var tileHeight: Int;
            tileHeight = tile.height;
            var var70: Int;
            var70 = curPixY - tileTop.height;
            if (var70 - ymin * 24 >= tileHeight) {
                var var74: PurpleGarden = __cx4;
                var var75: StaticGeometryGroup = __cx3;
                var var35: Float = abortFlags;
                var var36: Float = curPixY;
                var74.addPixelTile(var75, tile, var35, var36, __cx1, __cx2, null, null, null, null);
                curPixY -= tile.height;
            }
        }
        if (nTry >= 100) {
            tool.log.LogUtils.logWarning("Number of tries over 100 in column placement for seed " + __cx4.level.map.seed, cast { fileName: "src/level/disp/PurpleGarden.hx", lineNumber: 309, className: "level.disp.PurpleGarden", methodName: "addColumnsInArea" });
        }
        var var90: PurpleGarden = __cx4;
        var var91: StaticGeometryGroup = __cx3;
        var var95: Null<Int> = __cx1;
        var var96: Int = __cx2;
        var90.addPixelTile(var91, tileTop, abortFlags, curPixY, var95, var96, null, null, null, null);
    }
}

class Grid {
    public var leftPos: Int;
    public var rightPos: Int;
    public var yPos: Int;

    public function new(cx: Int, cy: Int, length: Int = 1) {
        this.leftPos = cx;
        this.rightPos = cx + length - 1;
        this.yPos = cy;
    }

    public function get_length(): Int {
        return this.rightPos + 1 - this.leftPos;
    }
}

// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoZone;
import level.JunkMode;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.disp.AnimatedPaintingType;
import level.BiomeDisp;
import libs.Rand;
import libs.RandDeck;
import libs.StdUtils.ArrayStd;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import shader.Foggy;
import shader.ReflectIgnored;

enum __ClosureCtx_18616 {
    Ctx(arg0: Int, arg1: Int, arg2: Int, arg3: Int, arg4: DookuCastle);
}

class DookuCastle extends BiomeDisp {
    public var maxParallaxY: Int;
    public var animatedPaintingsDeck: RandDeck;
    public var sbLevelBackAdd: HSpriteBatch;
    public var alcovePositions: Array<{ var x: Float; var y: Float; }>;
    public var suspendedLightsInf: Array<{ var frame: Int; var lightConf: String; }>;
    public var bigRoomsBounds: Array<{ var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; }>;
    public var roofTilesWidths: Array<{ var name: String; var wid: Int; }>;
    public var towerTilesWidths: Array<{ var name: String; var wid: Int; }>;
    public var customParallaxElements: Array<{ var posX: Int; var posY: Int; var speedX: Float; var speedY: Float; var sprite: HSprite; }>;

    public function new(p: pr.Level, map: LevelMap) {
        this.customParallaxElements = ([] : Array<{ var posX: Int; var posY: Int; var speedX: Float; var speedY: Float; var sprite: HSprite; }>);
        var var48: hl.NativeArray<{ var name: String; var wid: Int; }> = new hl.NativeArray<{ var name: String; var wid: Int; }>(3);
        var48[0] = cast { name: "WallRoofBig", wid: 3 };
        var48[1] = cast { name: "WallRoofMedium", wid: 2 };
        var48[2] = cast { name: "WallRoofSmall", wid: 1 };
        this.towerTilesWidths = cast hl.types.ArrayObj.alloc(var48);
        var var62: hl.NativeArray<{ var name: String; var wid: Int; }> = new hl.NativeArray<{ var name: String; var wid: Int; }>(3);
        var62[0] = cast { name: "roofBig", wid: 3 };
        var62[1] = cast { name: "roofMedium", wid: 2 };
        var62[2] = cast { name: "roofSmall", wid: 1 };
        this.roofTilesWidths = cast hl.types.ArrayObj.alloc(var62);
        this.bigRoomsBounds = ([] : Array<{ var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; }>);
        var var82: hl.NativeArray<{ var frame: Int; var lightConf: String; }> = new hl.NativeArray<{ var frame: Int; var lightConf: String; }>(2);
        var82[0] = cast { frame: 0, lightConf: "DookuCastleTorch" };
        var82[1] = cast { frame: 4, lightConf: "DookuCastleTorch" };
        this.suspendedLightsInf = cast hl.types.ArrayObj.alloc(var82);
        this.alcovePositions = ([] : Array<{ var x: Float; var y: Float; }>);
        this.maxParallaxY = 0;
        super(p, map, (cast Data.level.byId.get("DookuCastle") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        Assets.loadAtlas(DynamicLoadAtlas.FxBuer);
        Assets.loadAtlas(DynamicLoadAtlas.FxMedusa);
        this.floorStampOffset = 5;
        this.junkMode = JunkMode.InsideOutside;
        this.fxTorch = "fxTorchDoubleBlue";
        this.fxCauldron = "fxTorchPurple";
        this.fxBrasero = "fxTorchYellow";
        this.fxTorchEmitterColor = 9239547;
        this.torchConfLightId = "DookuCastleTorch";
        var var20: Float = 1e+20;
        var var21: Float = 1e+20;
        var var22: Float = -1e+20;
        var var23: Float = -1e+20;
        var var24: Bool = true;
        for (var28 in this.level.map.rooms) {
            for (var30 in (cast var28.markers : Array<Marker>)) {
                if (var30.kind == "CustomSpot" && var30.customId == "maxParallaxScroll") {
                    var var118: Int;
                    var118 = var28.x + var30.cx;
                    var var120: Int;
                    var120 = var28.y + var30.cy;
                    if (var24 || var118 < var20) {
                        var20 = var118;
                    }
                    if (var24 || var120 < var21) {
                        var21 = var120;
                    }
                    if (var24 || var22 < var118 + var30.width) {
                        var22 = var118 + var30.width;
                    }
                    if (var24 || var23 < var120 + var30.height) {
                        var23 = var120 + var30.height;
                    }
                    var24 = false;
                }
            }
        }
        this.maxParallaxY = Std.int(var21 * 24.0);
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbLevelBackAdd = new HSpriteBatch(levelSlib.pages[0], null);
        this.sbLevelBackAdd.hasRotationScale = true;
        this.sbLevelBackAdd.blendMode = h2d.BlendMode.Add;
        (cast this.sbLevelBackAdd.addShader(new ReflectIgnored()) : ReflectIgnored);
        this.level.scroller.addChildAt(this.sbLevelBackAdd, Const.DP_ROOM_BACK_FX);
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxBuer);
        Assets.disposeAtlas(DynamicLoadAtlas.FxMedusa);
        var sbLevelBackAdd2: HSpriteBatch = this.sbLevelBackAdd;
        if (sbLevelBackAdd2 != null && sbLevelBackAdd2.parent != null) {
            sbLevelBackAdd2.parent.removeChild(sbLevelBackAdd2);
        }
    }

    public override function fillDecks(): Void {
        super.fillDecks();
        this.fillAnimatedPaintingsDeck();
    }

    public function fillAnimatedPaintingsDeck(): Void {
        this.animatedPaintingsDeck = new RandDeck(this.rng.random);
        this.animatedPaintingsDeck.push(AnimatedPaintingType.Carmilla(0.1));
        this.animatedPaintingsDeck.push(AnimatedPaintingType.Medusa(0.8, 5.0));
        this.animatedPaintingsDeck.push(AnimatedPaintingType.RandomLoopAnim("animatedPainting/wallJunk_PaintingStorm", 0.2, 5.0, 0.5, true));
        this.animatedPaintingsDeck.push(AnimatedPaintingType.LoopAnim("animatedPainting/wallJunk_PaintingSuccubus", 0.15, true));
        this.animatedPaintingsDeck.shuffle();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var vp: Viewport = this.level.viewport;
        for (e in this.customParallaxElements) {
            if (e.speedX < 1.0 || e.speedY < 1.0) {
                var ePosX: Int;
                ePosX = e.posX;
                var eSprite: HSprite;
                eSprite = e.sprite;
                var var23: h2d.col.IPoint;
                if (!eSprite.destroyed && eSprite.lib != null && eSprite.groupName != null && eSprite.frameData != null) {
                    var frameData2: FrameData;
                    frameData2 = eSprite.frameData;
                    eSprite.rawTile.setPosition(frameData2.x, frameData2.y);
                    eSprite.rawTile.setSize(frameData2.wid, frameData2.hei);
                    var realX2: Float;
                    realX2 = frameData2.realX;
                    var realY2: Float;
                    realY2 = frameData2.realY;
                    var realWid2: Float;
                    realWid2 = frameData2.realWid;
                    var realHei2: Float;
                    realHei2 = frameData2.realHei;
                    var23 = new h2d.col.IPoint();
                    var pivot: libs.heaps.slib.SpritePivot;
                    pivot = eSprite.pivot;
                    if (!pivot.isUndefined && !pivot.usingFactor) {
                        var23.x = -Std.int(eSprite.pivot.coordX + realX2);
                        var23.y = -Std.int(eSprite.pivot.coordY + realY2);
                    } else {
                        var pivot2: libs.heaps.slib.SpritePivot;
                        pivot2 = eSprite.pivot;
                        if (!pivot2.isUndefined && pivot2.usingFactor) {
                            var23.x = -Std.int(realWid2 * eSprite.pivot.centerFactorX + realX2);
                            var23.y = -Std.int(realHei2 * eSprite.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth: Float;
                    rawTileWidth = eSprite.rawTile.width;
                    var rawTileHeight: Float;
                    rawTileHeight = eSprite.rawTile.height;
                    var23 = new h2d.col.IPoint();
                    var pivot: libs.heaps.slib.SpritePivot;
                    pivot = eSprite.pivot;
                    if (!pivot.isUndefined && !pivot.usingFactor) {
                        var23.x = -Std.int(eSprite.pivot.coordX);
                        var23.y = -Std.int(eSprite.pivot.coordY);
                    } else {
                        var pivot2: libs.heaps.slib.SpritePivot;
                        pivot2 = eSprite.pivot;
                        if (!pivot2.isUndefined && pivot2.usingFactor) {
                            var23.x = -Std.int(rawTileWidth * eSprite.pivot.centerFactorX);
                            var23.y = -Std.int(rawTileHeight * eSprite.pivot.centerFactorY);
                        }
                    }
                }
                eSprite.rawTile.dx = var23.x;
                eSprite.rawTile.dy = var23.y;
                var xmid: Float;
                xmid = ePosX + eSprite.rawTile.width * 0.5;
                var ePosY: Int;
                ePosY = e.posY;
                var eSprite2: HSprite;
                eSprite2 = e.sprite;
                var var132: h2d.col.IPoint;
                if (!eSprite2.destroyed && eSprite2.lib != null && eSprite2.groupName != null && eSprite2.frameData != null) {
                    var frameData3: FrameData;
                    frameData3 = eSprite2.frameData;
                    eSprite2.rawTile.setPosition(frameData3.x, frameData3.y);
                    eSprite2.rawTile.setSize(frameData3.wid, frameData3.hei);
                    var realX3: Float;
                    realX3 = frameData3.realX;
                    var realY3: Float;
                    realY3 = frameData3.realY;
                    var realWid3: Float;
                    realWid3 = frameData3.realWid;
                    var realHei3: Float;
                    realHei3 = frameData3.realHei;
                    var132 = new h2d.col.IPoint();
                    var pivot3: libs.heaps.slib.SpritePivot;
                    pivot3 = eSprite2.pivot;
                    if (!pivot3.isUndefined && !pivot3.usingFactor) {
                        var132.x = -Std.int(eSprite2.pivot.coordX + realX3);
                        var132.y = -Std.int(eSprite2.pivot.coordY + realY3);
                    } else {
                        var pivot4: libs.heaps.slib.SpritePivot;
                        pivot4 = eSprite2.pivot;
                        if (!pivot4.isUndefined && pivot4.usingFactor) {
                            var132.x = -Std.int(realWid3 * eSprite2.pivot.centerFactorX + realX3);
                            var132.y = -Std.int(realHei3 * eSprite2.pivot.centerFactorY + realY3);
                        }
                    }
                } else {
                    var rawTileWidth2: Float;
                    rawTileWidth2 = eSprite2.rawTile.width;
                    var rawTileHeight2: Float;
                    rawTileHeight2 = eSprite2.rawTile.height;
                    var132 = new h2d.col.IPoint();
                    var pivot3: libs.heaps.slib.SpritePivot;
                    pivot3 = eSprite2.pivot;
                    if (!pivot3.isUndefined && !pivot3.usingFactor) {
                        var132.x = -Std.int(eSprite2.pivot.coordX);
                        var132.y = -Std.int(eSprite2.pivot.coordY);
                    } else {
                        var pivot4: libs.heaps.slib.SpritePivot;
                        pivot4 = eSprite2.pivot;
                        if (!pivot4.isUndefined && pivot4.usingFactor) {
                            var132.x = -Std.int(rawTileWidth2 * eSprite2.pivot.centerFactorX);
                            var132.y = -Std.int(rawTileHeight2 * eSprite2.pivot.centerFactorY);
                        }
                    }
                }
                eSprite2.rawTile.dx = var132.x;
                eSprite2.rawTile.dy = var132.y;
                var ymid: Float;
                ymid = ePosY + eSprite2.rawTile.height * 0.5;
                var dx: Float;
                dx = (vp.x - xmid) * (1.0 - e.speedX);
                var dy: Float;
                dy = (vp.y - ymid) * (1.0 - e.speedY);
                var eSprite3: HSprite;
                eSprite3 = e.sprite;
                eSprite3.posChanged = true;
                eSprite3.x = e.posX + dx;
                eSprite3.posChanged = true;
                eSprite3.y = e.posY + dy;
            }
        }
    }

    public override function renderParallaxes(): Void {
        if (this.parallaxInfo == null) {
            return;
        }
        var parallaxes: Array<{ var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }> = cast this.parallaxInfo.copy();
        parallaxes.reverse();
        for (inf in parallaxes) {
            if (inf.visible) {
                super.renderParallax(inf, null);
            }
        }
    }

    public override function decorateRoom(r: Room): Void {
        var mcx: Int;
        var mcy: Int;
        var mCustomId: String;
        var lmap2: LevelMap;
        var rX: Int;
        var rY: Int;
        var rWid: Int;
        var rHei: Int;
        var var24: Int;
        var var25: Int;
        var lmap3: LevelMap;
        var var128: Int;
        var var131: Int;
        var mWidth: Int;
        var mHeight: Int;
        var var143: Int;
        var decoGrid2: Array<Int>;
        var lmap4: LevelMap;
        var var161: Int;
        var var164: Int;
        var mWidth2: Int;
        var mHeight2: Int;
        var var172: Int;
        var var173: Int;
        var id: String;
        var top: String;
        var leftCorner: String;
        var rightCorner: String;
        var group: StaticGeometryGroup;
        var var226: Float;
        var var228: Int;
        var var229: Int;
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            mcx = r.x + m.cx;
            mcy = r.y + m.cy;
            mCustomId = m.customId;
            switch (mCustomId) {
                case "BigRoom":
                    lmap2 = this.lmap;
                    rX = r.x;
                    rY = r.y;
                    rWid = r.wid;
                    rHei = r.hei;
                    for (var20 in 0...rHei) {
                        for (var23 in 0...rWid) {
                            var24 = rX + var23;
                            var25 = rY + var20;
                            lmap2.decoGrid[var24 + var25 * lmap2.wid] = lmap2.decoGrid[var24 + var25 * lmap2.wid] | 32;
                        }
                    }
                    lmap3 = this.lmap;
                    var128 = r.x + m.cx;
                    var131 = r.y + m.cy;
                    mWidth = m.width;
                    mHeight = m.height;
                    for (var135 in 0...mHeight) {
                        for (var138 in 0...mWidth) {
                            var143 = var128 + var138 + (var131 + var135) * lmap3.wid;
                            decoGrid2 = lmap3.decoGrid;
                            decoGrid2[var143] = decoGrid2[var143] & (32 ^ -1);
                        }
                    }
                    lmap4 = this.lmap;
                    var161 = r.x + m.cx;
                    var164 = r.y + m.cy;
                    mWidth2 = m.width;
                    mHeight2 = m.height;
                    for (var168 in 0...mHeight2) {
                        for (var171 in 0...mWidth2) {
                            var172 = var161 + var171;
                            var173 = var164 + var168;
                            lmap4.decoGrid[var172 + var173 * lmap4.wid] = lmap4.decoGrid[var172 + var173 * lmap4.wid] | 18;
                        }
                    }
                    super.createHoles(r, false, true);
                case "bigWindow":
                    this.placeWindow(mcx, mcy + m.height - 1, m.height, m.width, "windowBigBot", 2, "windowBigMid", 1, "windowBigTop", 6, null);
                case "column", "columnCorners", "columnLCorner", "columnNoTop", "columnRCorner":
                    id = m.customId;
                    if (r.flags.value & 4 != 0 && id != null) {
                        switch (id) {
                            case "columnLCorner":
                                id = "columnRCorner";
                            case "columnRCorner":
                                id = "columnLCorner";
                        }
                    }
                    top = (id != "columnNoTop" ? "columnTileTop" : null);
                    leftCorner = (id != "columnLCorner" && id != "columnCorners" ? null : "columnTileCornerLeft");
                    rightCorner = (id != "columnRCorner" && id != "columnCorners" ? null : "columnTileCornerRight");
                    group = null;
                    if (m.layerId != null) {
                        group = this.getGeometryGroupFromLayer(m.layerId);
                    }
                    var226 = m.width / 2.0;
                    if (var226 >= 0.0) {
                        var228 = Std.int(var226);
                    } else {
                        var229 = Std.int(var226);
                        var228 = (var226 == var229 ? var229 : var229 - 1);
                    }
                    this.placeColumn(mcx + var228 - 4, mcy - 1, mcy + m.height - 1, m.height - 1, "columnTileBase", "columnTile", "columnTileBeforeTop", top, leftCorner, rightCorner, group);
                case "mediumWindow":
                    this.placeWindow(mcx, mcy + m.height - 1, m.height, m.width, "windowBot", 2, "windowMid", 1, "windowTop", 4, null);
                case "roof":
                    this.placeRoof(mcx, mcy + m.height, m.height, m.width, m.layerId);
                case "smallWindow":
                    this.placeWindow(mcx, mcy + m.height - 1, m.height, m.width, "windowSmallBot", 2, "windowSmallMid", 1, "windowSmallTop", 3, null);
                default:
                    continue;
            }
        }
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        for (bigRoomBounds in this.bigRoomsBounds) {
            this.addBigRoomBackground(bigRoomBounds.xmin, bigRoomBounds.xmax, bigRoomBounds.ymin, bigRoomBounds.ymax);
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 == 0 && z.flags & 256 == 0) {
            if (z.hasGround) {
                if (z.flags & 16 == 0 && z.flags & 8 != 0) {
                    if (z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5) {
                        var rng2: Rand;
                        rng2 = this.rng;
                        var var37: Float;
                        var37 = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var37;
                        if (((Std.int(var37) & 1073741823) : Int) % 2 * 2 - 1 > 0) {
                            this.addAlcoves(z);
                        } else {
                            this.addSmallWindows(z);
                        }
                        return;
                    }
                    if (z.xmax - z.xmin >= 4 && z.ymax - z.ymin >= 5) {
                        this.addSmallWindows(z);
                        return;
                    }
                } else {
                    if (z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5) {
                        var rng3: Rand;
                        rng3 = this.rng;
                        var var69: Float;
                        var69 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = var69;
                        if (((Std.int(var69) & 1073741823) : Int) % 2 * 2 - 1 > 0) {
                            this.addAlcoves(z, true);
                        }
                    }
                }
            }
            if (!z.hasGround) {
                if (z.hasCeiling && z.flags & 262144 == 0 && z.ymax - z.ymin > 4) {
                    var var11: Bool;
                    if (z.flags & 16 == 0) {
                        var rng4: Rand;
                        rng4 = this.rng;
                        var var99: Float;
                        var99 = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = var99;
                        var11 = ((Std.int(var99) & 1073741823) : Int) % 10007 / 10007.0 < 0.75;
                    } else {
                        var11 = true;
                    }
                    if (var11) {
                        this.addSuspendedCages(z);
                    }
                }
                if (z.flags & 16 == 0 && z.flags & 8 != 0) {
                }
            }
            return;
        }
    }

    public function addAlcoves(z: DecoZone, outside: Bool = false): Void {
        var floorY: Int = z.ymax * 24;
        var margin: Int = 2;
        var toFill: Int = z.xmax - z.xmin;
        var curX: Int = z.xmin;
        var tile: h2d.Tile;
        var x: Float;
        var y: Float;
        var alcovesToPlace: Array<{ var tile: h2d.Tile; var x: Float; var y: Float; }> = ([] : Array<{ var tile: h2d.Tile; var x: Float; var y: Float; }>);
        var alcove: { var tile: h2d.Tile; var x: Float; var y: Float; };
        while (toFill > 0) {
            var tileName: String = (outside ? "socle" : "alcove");
            tile = this.level.slib.getTileRandom(tileName, 0.5, 1.0, this.rng.random, null);
            var curWid: Int = Math.ceil(tile.width / 24.0);
            if (toFill - curWid - margin <= 0) {
                break;
            }
            toFill -= margin;
            var var55: Int = curX + margin;
            curX = var55;
            var px: Float = var55 * 24 + curWid / 2.0 * 24.0;
            alcovesToPlace.push({ tile: tile, x: px, y: floorY });
            toFill -= curWid;
            curX += curWid;
        }
        var var71: Float = toFill / 2.0 * 24.0;
        var alcovesToPlaceLength: Int = alcovesToPlace.length;
        for (i in 0...alcovesToPlaceLength) {
            alcove = alcovesToPlace[i];
            x = alcove.x + var71;
            y = alcove.y;
            var var37: Bool;
            if (!outside) {
                var rng2: Rand;
                rng2 = this.rng;
                var var79: Float;
                var79 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var79;
                var37 = ((Std.int(var79) & 1073741823) : Int) % 10007 / 10007.0 < 0.1;
            } else {
                var37 = false;
            }
            if (var37 && this.animatedPaintingsDeck.size > 0) {
                this.addAnimatedPainting(x, y);
            } else {
                tile = alcove.tile;
                var t: h2d.Tile;
                t = super.addPixelTile(this.groupBackWallProps, tile, x, y, 786432, 262144, null, null, null, null);
                if (t == null) {
                    continue;
                }
                this.alcovePositions.push({ x: x, y: y });
                if (outside) {
                    continue;
                }
                var torchY: Float;
                torchY = y - tile.height + 48.0;
                var torchX: Float;
                if (i == 0) {
                    torchX = x - tile.width / 2.0 - margin * 24;
                    this.addTorch(torchX, torchY, null);
                }
                if (i == alcovesToPlace.length - 1) {
                    torchX = x + tile.width / 2.0 + margin * 24;
                    this.addTorch(torchX, torchY, null);
                }
            }
        }
    }

    public function addStatuesToAlcoves(): Void {
        var rng2: Rand;
        var var58: Float;
        var var13: Float;
        var frame: Int;
        var rng3: Rand;
        var levelSlib: SpriteLib;
        var var18: Int;
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: Dynamic;
        var var69: LibGroup;
        var frames2: Array<Dynamic>;
        var var17: Int;
        var tile: h2d.Tile;
        var var76: hl.Ref<Int>;
        var var40: hl.Bytes;
        var var78: String;
        var fireFxSprName: String;
        var levelSlib3: SpriteLib;
        var levelSlib2: SpriteLib;
        var sbLevelBackAdd2: HSpriteBatch;
        var var91: hl.Ref<Int>;
        var var92: hl.Bytes;
        var var93: String;
        var var95: String;
        var tile2: h2d.Tile;
        var pages2: Array<h2d.Tile>;
        var var44: h2d.Tile;
        var fireFx: HSpriteBE;
        var fireFxPivot: SpritePivot;
        var fireFxPivot2: SpritePivot;
        var var138: AnimManager;
        var lightOffsetX: Int;
        var lightOffsetY: Int;
        for (alcovePos in this.alcovePositions) {
            rng2 = this.rng;
            var58 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var58;
            var13 = ((Std.int(var58) & 1073741823) : Int) % 10007;
            var13 /= 10007.0;
            if (var13 < 0.5) {
                frame = 4;
            } else {
                rng3 = this.rng;
                levelSlib = this.level.slib;
                var18 = 0;
                if (var18 > 0 || !levelSlib.groups.exists("alcovestatue") || (levelSlib.groups.get("alcovestatue") : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + "alcovestatue";
                }
                groups2 = levelSlib.groups;
                get2 = levelSlib.groups.get("alcovestatue");
                var69 = get2;
                frames2 = var69.frames;
                var17 = var69.frames.length;
                var13 = rng3.seed;
                var13 = rng3.seed * 16807.0;
                var13 %= 2147483647.0;
                rng3.seed = var13;
                var18 = Std.int(var13);
                var18 = var18 & 1073741823;
                var18 = var18 % var17;
                frame = var18;
            }
            tile = this.level.slib.getTile("alcovestatue", frame, 0.5, 1.0, null);
            super.addPixelTile(this.groupBackWallProps, tile, alcovePos.x, alcovePos.y, null, null, null, null, null, null);
            var17 = frame;
            var76 = new hl.Ref(var17);
            var40 = Native.n6267_itos(var17, var76);
            var78 = "alcovestatue_" + (@:privateAccess String.__alloc__(var40, var17));
            fireFxSprName = var78 + "_fx";
            levelSlib3 = this.level.slib;
            var17 = 0;
            if (fireFxSprName != null && var17 >= 0 && levelSlib3.groups.exists(fireFxSprName) && var17 < (levelSlib3.groups.get(fireFxSprName) : LibGroup).frames.length) {
                levelSlib2 = this.level.slib;
                sbLevelBackAdd2 = this.sbLevelBackAdd;
                var18 = frame;
                var91 = new hl.Ref(var18);
                var92 = Native.n6267_itos(var18, var91);
                var93 = "alcovestatue_" + (@:privateAccess String.__alloc__(var92, var18));
                var95 = var93 + "_fx";
                if (sbLevelBackAdd2.tile.isDisposed() && levelSlib2.pages.length == 1) {
                    tile2 = sbLevelBackAdd2.tile;
                    pages2 = cast levelSlib2.pages;
                    var18 = 0;
                    var44 = pages2[var18];
                    tile2.setTexture(var44.innerTex);
                }
                var18 = 0;
                fireFx = new HSpriteBE(sbLevelBackAdd2, levelSlib2, var95, var18);
                fireFxPivot = fireFx.pivot;
                fireFxPivot.centerFactorX = 0.0;
                fireFxPivot.centerFactorY = 0.0;
                fireFxPivot.usingFactor = true;
                fireFxPivot.isUndefined = false;
                fireFx.updateTile();
                if (fireFx._animManager == null) {
                    fireFx._animManager = new AnimManager(fireFx);
                    if (fireFx.batch != null) {
                        fireFx.batch.hasUpdate = true;
                    }
                    if (fireFx.onAnimManAlloc != null) {
                        fireFx.onAnimManAlloc(fireFx._animManager);
                    }
                }
                fireFx._animManager.play(var95, 99999, null);
                this.lightFX.push(fireFx);
                fireFxPivot2 = fireFx.pivot;
                fireFxPivot2.centerFactorX = 0.5;
                fireFxPivot2.centerFactorY = 1.0;
                fireFxPivot2.usingFactor = true;
                fireFxPivot2.isUndefined = false;
                fireFx.updateTile();
                fireFx.x = alcovePos.x;
                fireFx.y = alcovePos.y;
                if (fireFx._animManager == null) {
                    fireFx._animManager = new AnimManager(fireFx);
                    if (fireFx.batch != null) {
                        fireFx.batch.hasUpdate = true;
                    }
                    if (fireFx.onAnimManAlloc != null) {
                        fireFx.onAnimManAlloc(fireFx._animManager);
                    }
                }
                var138 = fireFx._animManager;
                if (!var138.destroyed && var138.stack.length > 0) {
                    var138.stack[var138.stack.length - 1].speed = 0.5;
                }
                fireFx.a = 0.5;
                if (fireFx._animManager == null) {
                    fireFx._animManager = new AnimManager(fireFx);
                    if (fireFx.batch != null) {
                        fireFx.batch.hasUpdate = true;
                    }
                    if (fireFx.onAnimManAlloc != null) {
                        fireFx.onAnimManAlloc(fireFx._animManager);
                    }
                }
                fireFx._animManager.unsync();
                lightOffsetX = (frame == 2 ? 4 : 0);
                lightOffsetY = switch (frame) {
                    case 0: -58;
                    case 2: -57;
                    case 3: -106;
                    default: 0;
                }
                super.addDecoLight(alcovePos.x + lightOffsetX, alcovePos.y + lightOffsetY, "DookuCastleAlcove");
            }
        }
    }

    public function addSmallWindows(z: DecoZone): Void {
        var floorY: Int = z.ymax;
        var margin: Int = 2;
        var toFill: Int = z.xmax - z.xmin;
        var curX: Int = z.xmin;
        var windowsToPlace: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
        while (toFill > 0) {
            toFill -= margin;
            curX += margin;
            var wid: Int = 4;
            if (toFill - wid <= 0) {
                break;
            }
            windowsToPlace.push({ x: curX, y: floorY - 1 });
            toFill -= wid;
            curX += wid;
        }
        var centerOffset: Int = Std.int(toFill / 2);
        for (window in windowsToPlace) {
            this.placeWindow(window.x + centerOffset, window.y, z.ymax - z.ymin + 1, 4, "windowSmallBot", 2, "windowSmallMid", 1, "windowSmallTop", 3, 262144);
        }
    }

    public function addSuspendedCages(z: DecoZone): Void {
        var n: Int = Math.ceil((z.xmax - z.xmin) / 2.0) - 1;
        if (n == 0) {
            n = 1;
        }
        var dx: Float = (z.xmax - z.xmin) * 24 / (n + 1);
        var ymax: Int;
        var dy: Float = (z.ymax - z.ymin - 1) * 24 / (n + 1);
        var var9: Array<Int> = ([] : Array<Int>);
        for (i in 0...n) {
            var rng2: Rand;
            rng2 = this.rng;
            var seed2: Float;
            seed2 = rng2.seed;
            var var90: Float;
            var90 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var90;
            var9.push(Std.int((i + 1) * dy + ((Std.int(var90) & 1073741823) : Int) % 10007 / 10007.0 * 24.0));
        }
        var heights: Array<Int> = var9;
        Lib.shuffleArray((cast heights : Array<Dynamic>), this.rng.random);
        var hasLight: Bool = false;
        for (i in 0...n) {
            var px: Int;
            px = Std.int(z.xmin * 24 + dx * (i + 1));
            ymax = z.ymin * 24 + cast(heights.pop(), Int);
            var cx: Int;
            cx = Std.int(px / 24);
            var cymax: Int;
            cymax = Std.int(ymax / 24);
            var dy1: Int;
            dy1 = 0;
            var var34: Bool;
            var var27: Bool;
            while (true) {
                var var211: Bool;
                if (z.ymin < cymax + dy1) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    if (!(cx < 0 || cx >= lmap2.wid || cymax + dy1 < 0 || cymax + dy1 >= lmap2.hei || lmap2.collisions[cx + (cymax + dy1) * lmap2.wid] & 1 != 0)) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var var135: Int;
                        var135 = cymax + dy1 + 1;
                        var34 = cx < 0 || cx >= lmap3.wid || cymax + dy1 + 1 < 0 || cymax + dy1 + 1 >= lmap3.hei || lmap3.collisions[cx + var135 * lmap3.wid] & 1 != 0;
                    } else {
                        var34 = true;
                    }
                    var var36: Bool;
                    if (!var34) {
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        var var154: Int;
                        var154 = cymax + dy1 + 2;
                        var36 = cx < 0 || cx >= lmap4.wid || cymax + dy1 + 2 < 0 || cymax + dy1 + 2 >= lmap4.hei || lmap4.collisions[cx + var154 * lmap4.wid] & 1 != 0;
                    } else {
                        var36 = true;
                    }
                    var var37: Bool;
                    if (!var36) {
                        var lmap5: LevelMap;
                        lmap5 = this.lmap;
                        var var174: Int;
                        var174 = cymax + dy1 + 3;
                        var37 = cx < 0 || cx >= lmap5.wid || cymax + dy1 + 3 < 0 || cymax + dy1 + 3 >= lmap5.hei || lmap5.collisions[cx + var174 * lmap5.wid] & 1 != 0;
                    } else {
                        var37 = true;
                    }
                    if (!var37) {
                        var lmap6: LevelMap;
                        lmap6 = this.lmap;
                        var var194: Int;
                        var194 = cymax + dy1 + 4;
                        var211 = cx < 0 || cx >= lmap6.wid || cymax + dy1 + 4 < 0 || cymax + dy1 + 4 >= lmap6.hei || lmap6.collisions[cx + var194 * lmap6.wid] & 1 != 0;
                    } else {
                        var211 = true;
                    }
                } else {
                    var27 = false;
                    var211 = false;
                }
                if (!var211) {
                    break;
                }
                dy1--;
            }
            if (z.ymin >= cymax + dy1) {
                continue;
            }
            ymax += dy1 * 24;
            var lightConf: String;
            lightConf = null;
            var levelSlib: SpriteLib;
            levelSlib = this.level.slib;
            var rngRandom: ((Int) -> Int);
            rngRandom = this.rng.random;
            if (0 < 0 || !levelSlib.groups.exists("chainBot") || (levelSlib.groups.get("chainBot") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "chainBot";
            }
            var var48: ((Int) -> Int);
            var48 = (rngRandom == null ? Std.random : rngRandom);
            var groups2: haxe.ds.StringMap<LibGroup>;
            groups2 = levelSlib.groups;
            var get2: LibGroup;
            get2 = levelSlib.groups.get("chainBot");
            var frames2: Array<Dynamic>;
            frames2 = get2.frames;
            var frame: Int;
            frame = var48(get2.frames.length);
            if (!hasLight) {
                for (suspendedLightInf in this.suspendedLightsInf) {
                    if (frame == suspendedLightInf.frame) {
                        lightConf = suspendedLightInf.lightConf;
                        break;
                    }
                }
            }
            if (lightConf != null) {
                var rng3: Rand;
                rng3 = this.rng;
                var var245: Float;
                var245 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var245;
                var level2: pr.Level;
                level2 = this.level;
                var var258: Float;
                var258 = px + (-12.0 + ((Std.int(var245) & 1073741823) : Int) % 10007 / 10007.0 * 24.0);
                var var259: Float;
                var259 = ymax;
                var27 = false;
                (new en.deco.SuspendedLight(level2, var258, var259, lightConf, "fxCandleChandelierDookuCastle", "chainTile", "chainBot", false, frame)).init();
                var34 = true;
                hasLight = true;
            } else {
                var rng4: Rand;
                rng4 = this.rng;
                var var267: Float;
                var267 = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = var267;
                var level3: pr.Level;
                level3 = this.level;
                var var282: Float;
                var282 = px + (-12.0 + ((Std.int(var267) & 1073741823) : Int) % 10007 / 10007.0 * 24.0);
                var var283: Float;
                var283 = ymax;
                var34 = false;
                (new en.deco.SuspendedCage(level3, var282, var283, "chainTile", "chainBot", false, frame)).init();
            }
        }
    }

    public function addAnimatedPainting(x: Float, floorY: Float): Void {
        var painting: AnimatedPaintingType = this.animatedPaintingsDeck.pop();
        this.animatedPaintingsDeck.remove(painting);
        var y: Float = floorY - 72.0;
        var hasNorm: Bool;
        var speed: Float;
        var group: String;
        switch (painting) {
            case LoopAnim(enumParam272, enumParam271, enumParam270):
                hasNorm = enumParam270;
                speed = enumParam271;
                group = enumParam272;
                var en_: en.deco.paintings.LoopPainting = new en.deco.paintings.LoopPainting(this.level, 0, 0, enumParam272, enumParam271, enumParam270);
                en_.init();
                en_.setPosPixel(x, y);
            case RandomLoopAnim(enumParam275, minDelayS, maxDelayS, enumParam274, enumParam273):
                hasNorm = enumParam273;
                speed = enumParam274;
                group = enumParam275;
                var en_1: en.deco.paintings.RandomLoopPainting = new en.deco.paintings.RandomLoopPainting(this.level, 0, 0, enumParam275, minDelayS, maxDelayS, enumParam274, enumParam273);
                en_1.init();
                en_1.setPosPixel(x, y);
            case Medusa(enumParam276, resetDistCase):
                speed = enumParam276;
                var en_2: en.deco.paintings.MedusaPainting = new en.deco.paintings.MedusaPainting(this.level, 0, 0, enumParam276, resetDistCase);
                en_2.init();
                en_2.setPosPixel(x, y);
            case Carmilla(enumParam277):
                speed = enumParam277;
                var en_3: en.deco.paintings.CarmillaPainting = new en.deco.paintings.CarmillaPainting(this.level, 0, 0, enumParam277);
                en_3.init();
                en_3.setPosPixel(x, y);
        }
        var cx: Int = Std.int(x / 24.0);
        var cy: Int = Std.int(y / 24.0);
        var floorCy: Int = Std.int(floorY / 24.0) - 1;
        var lmap2: LevelMap = this.lmap;
        var var50: Int = cx + -1 + floorCy * lmap2.wid;
        var decoGrid2: Array<Int> = lmap2.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid2[var50];
        decoGrid2[var50] = varrmw0 | 524288;
        var lmap3: LevelMap = this.lmap;
        var var67: Int = cx + -1 + (cy + -1) * lmap3.wid;
        var decoGrid3: Array<Int> = lmap3.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid3[var67];
        decoGrid3[var67] = varrmw0 | 262144;
        var lmap4: LevelMap = this.lmap;
        var var85: Int = cx + -1 + cy * lmap4.wid;
        var decoGrid4: Array<Int> = lmap4.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid4[var85];
        decoGrid4[var85] = varrmw0 | 262144;
        var lmap5: LevelMap = this.lmap;
        var var105: Int = cx + -1 + (cy + 1) * lmap5.wid;
        var decoGrid5: Array<Int> = lmap5.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid5[var105];
        decoGrid5[var105] = varrmw0 | 262144;
        var lmap6: LevelMap = this.lmap;
        var var121: Int = cx + floorCy * lmap6.wid;
        var decoGrid6: Array<Int> = lmap6.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid6[var121];
        decoGrid6[var121] = varrmw0 | 524288;
        var lmap7: LevelMap = this.lmap;
        var var139: Int = cx + (cy + -1) * lmap7.wid;
        var decoGrid7: Array<Int> = lmap7.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid7[var139];
        decoGrid7[var139] = varrmw0 | 262144;
        var lmap8: LevelMap = this.lmap;
        var var155: Int = cx + cy * lmap8.wid;
        var decoGrid8: Array<Int> = lmap8.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid8[var155];
        decoGrid8[var155] = varrmw0 | 262144;
        var lmap9: LevelMap = this.lmap;
        var var173: Int = cx + (cy + 1) * lmap9.wid;
        var decoGrid9: Array<Int> = lmap9.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid9[var173];
        decoGrid9[var173] = varrmw0 | 262144;
        var lmap10: LevelMap = this.lmap;
        var var191: Int = cx + 1 + floorCy * lmap10.wid;
        var decoGrid10: Array<Int> = lmap10.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid10[var191];
        decoGrid10[var191] = varrmw0 | 524288;
        var lmap11: LevelMap = this.lmap;
        var var211: Int = cx + 1 + (cy + -1) * lmap11.wid;
        var decoGrid11: Array<Int> = lmap11.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid11[var211];
        decoGrid11[var211] = varrmw0 | 262144;
        var lmap12: LevelMap = this.lmap;
        var var229: Int = cx + 1 + cy * lmap12.wid;
        var decoGrid12: Array<Int> = lmap12.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid12[var229];
        decoGrid12[var229] = varrmw0 | 262144;
        var lmap13: LevelMap = this.lmap;
        var var249: Int = cx + 1 + (cy + 1) * lmap13.wid;
        var decoGrid13: Array<Int> = lmap13.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid13[var249];
        decoGrid13[var249] = varrmw0 | 262144;
    }

    public override function renderBackWalls(): Void {
        this.moveHauntedArmorsToAlcoves();
        this.addStatuesToAlcoves();
        super.renderBackWalls();
        this.renderFrise();
    }

    public override function renderWallTransitions(): Void {
        this.renderCrenels();
        var var47: Int = this.lmap.wid * this.lmap.hei;
        var var6: Array<Dynamic> = [];
        if (var47 > 0) {
            var6[var47 - 1] = cast(null, Bool);
        }
        var hg: Array<Dynamic> = var6;
        var lmapHei: Int = this.lmap.hei;
        for (y in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (x in 0...lmapWid) {
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var var64: Int = (x >= 0 && x < lmap4.wid && y >= 0 && y < lmap4.hei ? lmap4.decoGrid[x + y * lmap4.wid] : 0);
                var var24: Bool;
                if (var64 & 8 == 0) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var var79: Int = (x >= 0 && x < lmap2.wid && y >= 0 && y < lmap2.hei ? lmap2.decoGrid[x + y * lmap2.wid] : 0);
                    if (var79 & 64 != 0) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var var95: Int = (x >= 0 && x < lmap3.wid && y >= 0 && y < lmap3.hei ? lmap3.decoGrid[x + y * lmap3.wid] : 0);
                        var24 = var95 & 128 != 0;
                    } else {
                        var24 = true;
                    }
                } else {
                    var24 = false;
                }
                var var105: Int;
                var105 = x + y * this.lmap.wid;
                hg[var105] = var24;
            }
        }
        var isHole: ((Int, Int, Array<Dynamic>) -> Bool) = function(cx: Int, cy: Int, holeGrid: Array<Dynamic>): Bool {
        if (cx < 0 || cx >= this.lmap.wid || cy < 0 || cy >= this.lmap.hei) {
            return false;
        }
        return holeGrid[cx + cy * this.lmap.wid];
    };
        var var109: Int = 0;
        var lmapHei2: Int = this.lmap.hei;
        while (var109 < lmapHei2) {
            var cy: Int = var109;
            var ty: Int = cy;
            var109++;
            var lmapWid2: Int = this.lmap.wid;
            for (cx in 0...lmapWid2) {
                var sample: Int;
                sample = 0;
                sample = sample | (isHole(cx - 1, cy - 1, hg) ? 1 : 0);
                sample = sample | (isHole(cx, cy - 1, hg) ? 1 : 0) << 1;
                sample = sample | (isHole(cx - 1, cy, hg) ? 1 : 0) << 2;
                sample = sample | (isHole(cx, cy, hg) ? 1 : 0) << 3;
                var tname: String;
                tname = "";
                var tx: Int;
                tx = cx;
                var px: Float;
                px = 0.0;
                switch (sample) {
                    case 1, 4, 5, 7:
                        tname = "wallTr";
                        tx++;
                        px = 1.0;
                    case 2, 8, 10, 11:
                        tname = "wallTrLeft";
                        tx--;
                    default:
                        continue;
                }
                super.addTile(this.groupBackWallProps, tname, tx, cy, 0.0, 0.0, px, null, null, null, null, null, null, null);
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var wid2: Int;
                wid2 = lmap5.wid;
                var var139: Int;
                var139 = tx + cy * lmap5.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap5.decoGrid;
                var varrmw0: Int;
                varrmw0 = decoGrid2[var139];
                decoGrid2[var139] = varrmw0 | 262144;
            }
        }
    }

    public function renderFrise(): Void {
        var lmapWid: Int;
        var lmap2: LevelMap;
        var df: Int;
        var canPlace: Bool;
        var tileToAdd: String;
        var collRight: Bool;
        var collLeft: Bool;
        var canPlaceFrise: ((Int, Int) -> Bool) = function(cx: Int, cy: Int): Bool {
        var arg0Lmap: LevelMap = this.lmap;
        var df: Int = (cx >= 0 && cx < arg0Lmap.wid && cy >= 0 && cy < arg0Lmap.hei ? arg0Lmap.decoGrid[cx + cy * arg0Lmap.wid] : 0);
        return df & 512 != 0 || df & 1073741824 != 0;
    };
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                lmap2 = this.lmap;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    df = lmap2.decoGrid[cx + cy * lmap2.wid];
                } else {
                    df = 0;
                }
                if (df & 24 == 8 && canPlaceFrise(cx, cy)) {
                    canPlace = true;
                    tileToAdd = "frieze";
                    collRight = canPlaceFrise(cx + 1, cy);
                    collLeft = canPlaceFrise(cx - 1, cy);
                    canPlace = collRight || collLeft;
                    if (!canPlace) {
                        continue;
                    }
                    if (!collRight) {
                        tileToAdd = "friezecornerRight";
                    } else {
                        if (!collLeft) {
                            tileToAdd = "friezecornerLeft";
                        }
                    }
                    super.addTile(this.groupBackWalls, tileToAdd, cx, cy, null, null, null, null, null, null, null, null, null, null);
                }
            }
        }
    }

    public function renderCrenels(): Void {
        var crenelCond: { var canPlace: Bool; var isNextToWall: Bool; var isOnSlope: Bool; };
        var canPlaceCrenelAt: ((Int, Int) -> { var canPlace: Bool; var isNextToWall: Bool; var isOnSlope: Bool; }) = function(cx: Int, cy: Int): { var canPlace: Bool; var isNextToWall: Bool; var isOnSlope: Bool; } {
        var dfBot: Int;
        var dfLeft: Int;
        var dfBotLeft: Int;
        var dfRight: Int;
        var dfBotRight: Int;
        var arg0Lmap: LevelMap = this.lmap;
        var df: Int = (cx >= 0 && cx < arg0Lmap.wid && cy >= 0 && cy < arg0Lmap.hei ? arg0Lmap.decoGrid[cx + cy * arg0Lmap.wid] : 0);
        var arg0Lmap2: LevelMap = this.lmap;
        if (cx >= 0 && cx < arg0Lmap2.wid && cy + 1 >= 0 && cy + 1 < arg0Lmap2.hei) {
            dfBot = arg0Lmap2.decoGrid[cx + (cy + 1) * arg0Lmap2.wid];
        } else {
            dfBot = 0;
        }
        var arg0Lmap3: LevelMap = this.lmap;
        if (cx - 1 >= 0 && cx - 1 < arg0Lmap3.wid && cy >= 0 && cy < arg0Lmap3.hei) {
            dfLeft = arg0Lmap3.decoGrid[cx - 1 + cy * arg0Lmap3.wid];
        } else {
            dfLeft = 0;
        }
        var arg0Lmap4: LevelMap = this.lmap;
        var var67: Int = cx - 1;
        if (var67 >= 0 && var67 < arg0Lmap4.wid && cy + 1 >= 0 && cy + 1 < arg0Lmap4.hei) {
            dfBotLeft = arg0Lmap4.decoGrid[var67 + (cy + 1) * arg0Lmap4.wid];
        } else {
            dfBotLeft = 0;
        }
        var arg0Lmap5: LevelMap = this.lmap;
        if (cx + 1 >= 0 && cx + 1 < arg0Lmap5.wid && cy >= 0 && cy < arg0Lmap5.hei) {
            dfRight = arg0Lmap5.decoGrid[cx + 1 + cy * arg0Lmap5.wid];
        } else {
            dfRight = 0;
        }
        var arg0Lmap6: LevelMap = this.lmap;
        var var92: Int = cx + 1;
        if (var92 >= 0 && var92 < arg0Lmap6.wid && cy + 1 >= 0 && cy + 1 < arg0Lmap6.hei) {
            dfBotRight = arg0Lmap6.decoGrid[var92 + (cy + 1) * arg0Lmap6.wid];
        } else {
            dfBotRight = 0;
        }
        var crenelCond: { var canPlace: Bool; var isNextToWall: Bool; var isOnSlope: Bool; } = { canPlace: false, isOnSlope: false, isNextToWall: false };
        var isInInvisible: Bool = df & 256 != 0;
        var isOnFrontOfBgWall: Bool = df & 8 != 0;
        var isOnSolid: Bool = df & 512 != 0 && df & 2048 == 0;
        var isOnBgWall: Bool = dfBot & 8 != 0 && df & 64 == 0;
        var isBehindSlope: Bool = df & 1073741824 != 0;
        crenelCond.canPlace = !isInInvisible && !isOnFrontOfBgWall && (isOnSolid || isOnBgWall) && df & 1 == 0;
        crenelCond.isOnSlope = !isOnFrontOfBgWall && isBehindSlope;
        var wallLeft: Bool = dfLeft & 64 != 0 || dfLeft & 8 != 0 || dfLeft & 1073741824 != 0 || dfBotLeft & 1073741824 != 0;
        var wallRight: Bool = dfRight & 64 != 0 || dfRight & 8 != 0 || dfRight & 1073741824 != 0 || dfBotRight & 1073741824 != 0;
        crenelCond.isNextToWall = wallLeft || wallRight;
        return crenelCond;
    };
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                crenelCond = canPlaceCrenelAt(cx, cy);
                if (!crenelCond.canPlace && !crenelCond.isOnSlope) {
                    continue;
                }
                var nextToWall: Bool;
                nextToWall = crenelCond.isNextToWall;
                var onSlope: Bool;
                onSlope = crenelCond.isOnSlope;
                var tile: String;
                tile = "crenelMid";
                var end: String;
                end = null;
                var endOffset: Int;
                endOffset = 0;
                var tileCx: Int;
                tileCx = cx;
                var tileCy: Int;
                tileCy = cy + 1;
                var tilePivotX: Float;
                tilePivotX = 0.0;
                var tilePivotY: Float;
                tilePivotY = 1.0;
                var widthLeft: Int;
                widthLeft = 7;
                var var23: Int;
                var23 = widthLeft + 1;
                for (i in 1...var23) {
                    var cond: { var canPlace: Bool; var isNextToWall: Bool; var isOnSlope: Bool; };
                    cond = canPlaceCrenelAt(cx + i, cy);
                    if (cond.isNextToWall) {
                        nextToWall = true;
                    }
                    if (!cond.canPlace) {
                        widthLeft = i;
                        break;
                    }
                }
                if (!nextToWall && !onSlope) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var var61: Int = (cx - 1 >= 0 && cx - 1 < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx - 1 + cy * lmap2.wid] : 0);
                    if (var61 & 1 == 0) {
                        if (widthLeft < 2) {
                            tile = "crenelSmallLeft";
                            widthLeft = 1;
                            tileCx++;
                            tilePivotX = 1.0;
                        } else {
                            tile = "crenelMediumLeft";
                            widthLeft = 2;
                            tileCx += 2;
                            tilePivotX = 1.0;
                        }
                    } else {
                        switch (widthLeft) {
                            case 1:
                                tile = "crenelSmallRight";
                            case 2:
                                tile = "crenelMediumRight";
                            case 3:
                                tile = "crenelMid";
                                end = "crenelSmallRight";
                                endOffset = 2;
                            case 4:
                                tile = "crenelMid";
                                end = "crenelMediumRight";
                                endOffset = 2;
                            case 5:
                                tile = "crenelBig";
                                end = "crenelSmallRight";
                                endOffset = 4;
                            case 6:
                                tile = "crenelBig";
                                end = "crenelMediumRight";
                                endOffset = 4;
                            case 7:
                                tile = "crenelBig";
                                widthLeft = 4;
                        }
                    }
                } else {
                    if (!onSlope) {
                        if (widthLeft >= 4) {
                            tile = "crenelBig";
                            widthLeft = 4;
                        } else {
                            if (widthLeft >= 2) {
                                tile = "crenelMid";
                                widthLeft = 2;
                            } else {
                                tile = "crenelSmall";
                                widthLeft = 1;
                            }
                        }
                    } else {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var var110: Int = (cx + 1 >= 0 && cx + 1 < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + 1 + cy * lmap3.wid] : 0);
                        if (var110 & 64 != 0) {
                            tile = "crenelSlopeLeft";
                        } else {
                            tile = "crenelSlopeRight";
                        }
                        widthLeft = 1;
                    }
                }
                super.addTile(this.groupBackWallProps, tile, tileCx, tileCy, 0.0, 0.0, tilePivotX, tilePivotY, null, null, null, null, null, null);
                if (end != null) {
                    super.addTile(this.groupBackWallProps, end, tileCx + endOffset, tileCy, 0.0, 0.0, tilePivotX, tilePivotY, null, null, null, null, null, null);
                }
                for (i in 0...widthLeft) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var wid2: Int;
                    wid2 = lmap4.wid;
                    var var141: Int;
                    var141 = cx + i + cy * lmap4.wid;
                    var decoGrid2: Array<Int>;
                    decoGrid2 = lmap4.decoGrid;
                    var varrmw0: Int;
                    varrmw0 = decoGrid2[var141];
                    decoGrid2[var141] = varrmw0 | 1;
                }
            }
        }
        var lmap5: LevelMap = this.lmap;
        var hei2: Int = lmap5.hei;
        for (var6 in 0...hei2) {
            var wid3: Int;
            wid3 = lmap5.wid;
            for (var9 in 0...wid3) {
                if (var9 >= 0 && var9 < lmap5.wid && var6 >= 0 && var6 < lmap5.hei) {
                    var decoGrid3: Array<Int>;
                    decoGrid3 = lmap5.decoGrid;
                    var var10: Int;
                    var10 = var9 + var6 * lmap5.wid;
                    if (!((var10 : UInt) >= (decoGrid3.length : UInt))) {
                        var var164: Int;
                        var164 = decoGrid3[var10];
                    }
                }
            }
        }
    }

    public override function createHoleGrid(r: Room, rGrid: Array<Bool>): Array<Bool> {
        for (y in 0...r.hei) {
            for (x in 0...r.wid) {
                var lmap2: LevelMap = this.lmap;
                var cx: Int = r.x + x;
                var cy: Int = r.y + y;
                var idx: Int = x + y * r.wid;
                var len: Int = rGrid.length;
                var v: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0;
                rGrid[idx] = v & 32 == 0;
            }
        }
        return rGrid;
    }

    public override function addHoleBackground(room: Room, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        if (this.roomIsPartOfBigRoom(room)) {
            this.computeBigRoomCoords(xmin, xmax, ymin, ymax);
            return;
        }
        super.addHoleBackground(room, xmin, xmax, ymin, ymax);
    }

    public function roomIsPartOfBigRoom(room: Room): Bool {
        var roomRGroup: Int = room.rGroup;
        switch (roomRGroup) {
            case 122, 123, 124:
            default:
                return false;
        }
        return true;
    }

    public function computeBigRoomCoords(xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        var makeNewBigRoomBounds: (Void -> { var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; }) = function(): { var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; } {
            this.bigRoomsBounds.push({ xmin: xmin, xmax: xmax, ymin: ymin, ymax: ymax });
            return this.bigRoomsBounds[this.bigRoomsBounds.length - 1];
        };
        if (this.bigRoomsBounds.length == 0) {
            makeNewBigRoomBounds();
        }
        var curBigRoom: { var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; } = this.bigRoomsBounds[0];
        var hasFoundCorrespondingBigRoom: Bool = false;
        for (bigRoomBounds in this.bigRoomsBounds) {
            if (ymin == bigRoomBounds.ymin) {
                curBigRoom = bigRoomBounds;
                hasFoundCorrespondingBigRoom = true;
                break;
            }
        }
        if (!hasFoundCorrespondingBigRoom) {
            curBigRoom = makeNewBigRoomBounds();
        }
        if (xmin < curBigRoom.xmin) {
            curBigRoom.xmin = xmin;
        }
        if (curBigRoom.xmax < xmax) {
            curBigRoom.xmax = xmax;
        }
        if (curBigRoom.ymax < ymax) {
            curBigRoom.ymax = ymax;
        }
    }

    public function addBigRoomBackground(xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        var BG_SPEED_X: Float = 0.85;
        var BG_SPEED_Y: Float = 1.0;
        var BG_SATURATION: Float = -0.5;
        var BG_LIGHTNESS: Float = -0.12;
        var BG_CONTRAST: Float = -0.3;
        var BG_COLOR: Int = 3736933;
        var BG_COLOR_ALPHA: Float = 0.25;
        var roomWidth: Int = (xmax - xmin) * 24;
        var roomHeight: Int = (ymax - ymin) * 24;
        var roomX: Int = xmin * 24;
        var roomY: Int = ymin * 24;
        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
        bounds.xMin = roomX;
        bounds.yMin = roomY;
        bounds.xMax = roomX + roomWidth;
        bounds.yMax = roomY + roomHeight;
        var roomBounds: h2d.col.Bounds = bounds;
        var bg: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/dookuCastle/wallWindowScroller.png", hxd.res.Image) : hxd.res.Image).toTile(), BG_SPEED_X, BG_SPEED_Y, true, null, null);
        bg.adjustColor(cast { saturation: BG_SATURATION, lightness: BG_LIGHTNESS, contrast: BG_CONTRAST, gain: { color: BG_COLOR, alpha: BG_COLOR_ALPHA } });
        var curStatueX: Int = xmin;
        var speedX: Float;
        var speedY: Float;
        while (curStatueX < xmax) {
            var lerpVal: Float = 0.25;
            speedX = BG_SPEED_X + (1.0 - BG_SPEED_X) * lerpVal;
            speedY = BG_SPEED_Y + (1.0 - BG_SPEED_Y) * lerpVal;
            var statueParallax: { var posX: Int; var posY: Int; var speedX: Float; var speedY: Float; var sprite: HSprite; } = this.addCustomParallaxElement("statue", curStatueX * 24, ymax * 24, speedX, speedY);
            var spritePivot: SpritePivot = statueParallax.sprite.pivot;
            spritePivot.centerFactorX = 0.5;
            spritePivot.centerFactorY = 1.0;
            spritePivot.usingFactor = true;
            spritePivot.isUndefined = false;
            curStatueX += 12;
        }
        var curColumnX: Float = xmin;
        while (curColumnX < xmax) {
            this.placeColumn(Std.int(curColumnX), ymin - 1, ymax - 1, ymax - ymin - 1, "columnTileBase", "columnTile", "columnTileBeforeTop", "columnTileTop", null, null, this.groupBackProps);
            curColumnX += 9.0;
        }
        curColumnX = xmin - 4.5;
        var columnLayerCount: Int = 2;
        for (i in 1...columnLayerCount) {
            var columnName: String;
            columnName = (i == 1 ? "columnFullMid" : "columnFull");
            while (curColumnX < xmax) {
                var var122: Float;
                var122 = i / columnLayerCount;
                speedX = BG_SPEED_X + (1.0 - BG_SPEED_X) * var122;
                speedY = BG_SPEED_Y + (1.0 - BG_SPEED_Y) * var122;
                var columnParallax: { var posX: Int; var posY: Int; var speedX: Float; var speedY: Float; var sprite: HSprite; };
                columnParallax = this.addCustomParallaxElement(columnName, Std.int(curColumnX * 24.0), ymin * 24, speedX, speedY);
                var columnParallaxSprite: HSprite;
                columnParallaxSprite = columnParallax.sprite;
                var var153: { @:optional var contrast: Null<Float>; @:optional var gain: { var alpha: Float; var color: Int; }; @:optional var hue: Null<Float>; @:optional var lightness: Null<Float>; @:optional var saturation: Null<Float>; };
                var153 = cast { saturation: BG_SATURATION + (0.0 - BG_SATURATION) * var122, lightness: BG_LIGHTNESS + (0.0 - BG_LIGHTNESS) * var122, contrast: BG_CONTRAST + (0.0 - BG_CONTRAST) * var122, gain: { color: BG_COLOR, alpha: BG_COLOR_ALPHA + (0.0 - BG_COLOR_ALPHA) * var122 } };
                columnParallaxSprite.adjustColor(var153);
                curColumnX += 9.0;
            }
            curColumnX = xmin - 4;
        }
        var fogTile: h2d.Tile = this.level.slib.getTile("bigRoomFog");
        var fogParallax: ParallaxGroup = new ParallaxGroup(fogTile, roomBounds, this.level.viewport, null, null, null, null, null, null, null);
        fogParallax.hfill([fogTile], ymax * 24 - fogTile.height, null, null, null, null, null);
        fogParallax.autoScrollX = -0.05;
        var tex: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        tex.set_wrap(h3d.mat.Wrap.Repeat);
        var smokeShader: Foggy = new Foggy(tex);
        (cast fogParallax.addShader(smokeShader) : Foggy);
        this.level.scroller.addChildAt(fogParallax, Const.DP_BACKGROUND);
    }

    public function placeWindow(cx: Int, cy: Int, hei: Int, wid: Int, nameBot: String, botHei: Int, nameMid: String, midHei: Int, nameTop: String, topHei: Int, abortFlags: Null<Int>): Void {
        if (abortFlags != null) {
            var y: Int = cy;
            var var15: Int = cy + hei;
            while (y < var15) {
                y++;
                var x: Int;
                x = cx;
                var var18: Int;
                var18 = cx + wid;
                while (x < var18) {
                    x++;
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var var48: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
                    if (var48 & cast(abortFlags, Int) != 0) {
                        return;
                    }
                }
            }
        }
        super.addTile(this.groupBackWalls, nameBot, cx, cy, 0.0, 1.0, 0.0, 1.0, 262160, null, null, null, null, null);
        super.addDecoLight((cx + wid / 1.5) * 24.0, (cy - botHei / 2.0) * 24.0, "DookuCastleWindow");
        var remainingHei: Int = hei - botHei;
        cy -= botHei;
        while (remainingHei >= topHei + midHei) {
            super.addTile(this.groupBackWalls, nameMid, cx, cy, 0.0, 1.0, 0.0, 1.0, 262160, null, null, null, null, null);
            var var93: Float = (cx + wid / 1.5) * 24.0;
            var var94: Float = cy;
            super.addDecoLight(var93, (var94 - midHei / 2.0) * 24.0, "DookuCastleWindow");
            remainingHei -= midHei;
            cy -= midHei;
        }
        super.addTile(this.groupBackWalls, nameTop, cx, cy, 0.0, 1.0, 0.0, 1.0, 262160, null, null, null, null, null);
        super.addDecoLight((cx + wid / 1.5) * 24.0, (cy - topHei / 2.0) * 24.0, "DookuCastleWindow");
    }

    public function placeColumn(cx: Int, cyTop: Int, cyBot: Int, hei: Int, nameBot: String, nameMid: String, nameBeforeTop: String, nameTop: String, nameLeftCorner: String, nameRightCorner: String, overrideGroup: StaticGeometryGroup): Void {
        var group: StaticGeometryGroup = (overrideGroup == null ? this.groupBackWallProps : overrideGroup);
        if (nameLeftCorner != null && nameTop != null) {
            super.addTile(group, nameLeftCorner, cx, cyTop, 0.0, 1.0, 1.0, 0.0, 262144, null, null, null, null, null);
        }
        var topHei: Int = 0;
        var topWid: Int = 0;
        if (nameTop != null) {
            var topTile: h2d.Tile = super.addTile(group, nameTop, cx, cyTop, 0.0, 1.0, 0.0, 0.0, 262144, null, null, null, null, null);
            topHei = Math.ceil(topTile.height / 24.0);
            topWid = Math.ceil(topTile.width / 24.0);
        }
        if (nameRightCorner != null && nameTop != null) {
            super.addTile(group, nameRightCorner, cx + topWid, cyTop, 0.0, 1.0, 0.0, 0.0, 262144, null, null, null, null, null);
        }
        cyTop += topHei;
        var beforeTopTile: h2d.Tile = super.addTile(group, nameBeforeTop, cx, cyTop, 0.0, 1.0, 0.0, 0.0, 262144, null, null, null, null, null);
        var beforeTopHei: Int = Math.ceil(beforeTopTile.height / 24.0);
        var botTile: h2d.Tile = super.addTile(group, nameBot, cx, cyBot, 0.0, 1.0, 0.0, 1.0, 262144, null, null, null, null, null);
        var botHei: Int = Math.ceil(botTile.height / 24.0);
        var remainingHei: Int = hei - botHei;
        cyBot -= botHei;
        while (remainingHei >= topHei + beforeTopHei) {
            var midTile: h2d.Tile = super.addTile(group, nameMid, cx, cyBot, 0.0, 1.0, 0.0, 1.0, 262144, null, null, null, null, null);
            var midHei: Int = Math.ceil(midTile.height / 24.0);
            remainingHei -= midHei;
            cyBot -= midHei;
        }
    }

    public function placeRoof(cx: Int, cy: Int, hei: Int, wid: Int, layer: String): Void {
        var var11: StaticGeometryGroup;
        var offsetCy: Int;
        var offsetCx: Int;
        var newCy: Int;
        var tileWid: Int;
        var remainingWid: Int;
        var var69: Int;
        var middleTiles: Array<{ var name: String; var wid: Int; }>;
        var tileWid1: Int = 0;
        if (wid < 4) {
            wid = 4;
        }
        var group: StaticGeometryGroup = this.groupBackWalls;
        if (layer != null) {
            if (layer == null) {
                var11 = this.groupBackWalls;
            } else {
                if (layer == "MainBackProps") {
                    var11 = this.groupBackWallProps;
                } else {
                    var11 = this.groupBackWalls;
                }
            }
            group = var11;
        }
        var var42: Int = hei - 1;
        for (offsetCy in 0...var42) {
            offsetCx = 0;
            newCy = cy - offsetCy;
            tileWid = 2;
            super.addTile(group, "WallRoofLeft", cx + tileWid, newCy, 0.0, 0.0, 1.0, 1.0, 262144, null, null, null, null, null);
            remainingWid = wid - tileWid;
            offsetCx += tileWid;
            tileWid = 2;
            super.addTile(group, "WallRoofRight", cx + wid - tileWid, newCy, 0.0, 0.0, 0.0, 1.0, 262144, null, null, null, null, null);
            var69 = remainingWid - tileWid;
            remainingWid = var69;
            if (var69 <= 0) {
                continue;
            }
            middleTiles = ([] : Array<{ var name: String; var wid: Int; }>);
            while (remainingWid > 0) {
                for (towerTile in this.towerTilesWidths) {
                    if (remainingWid < towerTile.wid) {
                        continue;
                    }
                    middleTiles.push(towerTile);
                    remainingWid -= towerTile.wid;
                    break;
                }
            }
            (cast (ArrayStd.shuffle((cast middleTiles : Array<Dynamic>), null)));
            for (tile in middleTiles) {
                super.addTile(group, tile.name, cx + offsetCx, newCy, 0.0, 0.0, 0.0, 1.0, 262144, null, null, null, null, null);
                offsetCx += tile.wid;
            }
        }
        offsetCx = 0;
        offsetCy = hei - 1;
        var newCy1: Int = cy - offsetCy;
        super.addTile(group, "roofLeft", cx + 2, newCy1, 0.0, 0.0, 1.0, 1.0, 262144, null, null, null, null, null);
        remainingWid = wid - tileWid1;
        offsetCx += tileWid1;
        super.addTile(group, "roofRight", cx + wid - 2, newCy1, 0.0, 0.0, 0.0, 1.0, 262144, null, null, null, null, null);
        var var146: Int = remainingWid - tileWid1;
        remainingWid = var146;
        if (var146 <= 0) {
            return;
        }
        middleTiles = ([] : Array<{ var name: String; var wid: Int; }>);
        while (remainingWid > 0) {
            for (roofTile in this.roofTilesWidths) {
                if (remainingWid < roofTile.wid) {
                    continue;
                }
                middleTiles.push(roofTile);
                remainingWid -= roofTile.wid;
                break;
            }
        }
        (cast (ArrayStd.shuffle((cast middleTiles : Array<Dynamic>), null)));
        for (tile in middleTiles) {
            super.addTile(group, tile.name, cx + offsetCx, newCy1, 0.0, 0.0, 0.0, 1.0, 262144, null, null, null, null, null);
            offsetCx += tile.wid;
        }
    }

    public function addCustomParallaxElement(name: String, posX: Int, posY: Int, speedX: Float, speedY: Float): { var posX: Int; var posY: Int; var speedX: Float; var speedY: Float; var sprite: HSprite; } {
        var levelSlib: SpriteLib = this.level.slib;
        if (name == null || 0 < 0 || !levelSlib.groups.exists(name) || (levelSlib.groups.get(name) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + name;
        }
        var var34: LibGroup = (name == null ? levelSlib.currentGroup : levelSlib.groups.get(name));
        var var21: Null<Int> = (null == null ? Std.random : null)(var34.frames.length);
        if (var21 == null) {
            var21 = 0;
        }
        var sprite: HSprite = new HSprite(levelSlib, name, var21);
        if (null != null) {
            null.addChild(sprite);
        }
        var spritePivot: SpritePivot = sprite.pivot;
        spritePivot.centerFactorX = 0.0;
        spritePivot.centerFactorY = 0.0;
        spritePivot.usingFactor = true;
        spritePivot.isUndefined = false;
        if (null != null) {
            sprite.smooth = null;
        }
        sprite.posChanged = true;
        sprite.x = posX;
        sprite.posChanged = true;
        sprite.y = posY;
        var element: { var posX: Int; var posY: Int; var speedX: Float; var speedY: Float; var sprite: HSprite; } = { sprite: sprite, posX: posX, posY: posY, speedX: speedX, speedY: speedY };
        this.customParallaxElements.push(element);
        this.level.scroller.addChildAt(sprite, Const.DP_BACKGROUND);
        return element;
    }

    public function moveHauntedArmorsToAlcoves(): Void {
        var hauntedArmors: Array<en.mob.HauntedArmor> = pr.Level.inlineL41(this.level.entitiesByClass, 62075);
        for (e in hauntedArmors) {
            var closestX: Float;
            closestX = (e.cx + e.xr) * 24.0;
            var closestY: Float;
            closestY = (e.cy + e.yr) * 24.0;
            var smallestDist: Float;
            smallestDist = 99999.0;
            var closestAlcoveIndex: Int;
            closestAlcoveIndex = 0;
            var alcovePositionsLength: Int;
            alcovePositionsLength = this.alcovePositions.length;
            for (i in 0...alcovePositionsLength) {
                var alcovePos: { var x: Float; var y: Float; };
                alcovePos = this.alcovePositions[i];
                var alcovePosX: Float;
                alcovePosX = alcovePos.x;
                var alcovePosY: Float;
                alcovePosY = alcovePos.y;
                var var43: Float;
                var43 = (e.cx + e.xr) * 24.0;
                var var51: Float;
                var51 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                var dist: Float;
                dist = Math.sqrt((var43 - alcovePosX) * (var43 - alcovePosX) + (var51 - alcovePosY) * (var51 - alcovePosY));
                if (dist < smallestDist) {
                    smallestDist = dist;
                    closestX = alcovePos.x;
                    closestY = alcovePos.y;
                    closestAlcoveIndex = i;
                }
            }
            e.setPosPixel(closestX, closestY - 1.0);
            this.alcovePositions.splice(closestAlcoveIndex, 1);
        }
    }

    public override function getParallaxScrollMaxY(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Null<Int> {
        return this.maxParallaxY;
    }

    public function getGeometryGroupFromLayer(layer: String): StaticGeometryGroup {
        var group: StaticGeometryGroup;
        if (layer == null) {
            group = this.groupBackProps;
        } else {
            group = switch (layer) {
                case "BackgroundFar": this.groupBackWalls;
                case "BackgroundNear": this.groupBackWalls;
                case "MainAction": this.groupMainPropsTop;
                case "MainBack": this.groupBackProps;
                case "MainBackProps": this.groupBackWallProps;
                case "MainBackWalls": this.groupBackWalls;
                case "MainFrontWalls": this.groupFrontWalls;
                case "MainFrontWallsFX": this.groupFrontWallProps;
                case "MainProps": this.groupMainProps;
                default: this.groupBackProps;
            }
        }
        return group;
    }

    public static function __anon_32992(xmin: __ClosureCtx_18616): { var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; } {
        (switch (xmin) { case __ClosureCtx_18616.Ctx(_, _, _, _, __param): __param; }).bigRoomsBounds.push({ xmin: (switch (xmin) { case __ClosureCtx_18616.Ctx(__param, _, _, _, _): __param; }), xmax: (switch (xmin) { case __ClosureCtx_18616.Ctx(_, __param, _, _, _): __param; }), ymin: (switch (xmin) { case __ClosureCtx_18616.Ctx(_, _, __param, _, _): __param; }), ymax: (switch (xmin) { case __ClosureCtx_18616.Ctx(_, _, _, __param, _): __param; }) });
        return (switch (xmin) { case __ClosureCtx_18616.Ctx(_, _, _, _, __param): __param; }).bigRoomsBounds[(switch (xmin) { case __ClosureCtx_18616.Ctx(_, _, _, _, __param): __param; }).bigRoomsBounds.length - 1];
    }
}

// This file has been completely decompiled.
package level.disp;

import level.LevelMap;
import level.LevelTypes.Marker;
import libs.Cooldown;
import level.BiomeDisp;
import libs.Cooldown.CdInst;
import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;
import libs.misc.Lib;
import shader.GradientHiLo;
import shader.NormalMap;

class QueenArena extends BiomeDisp {
    public var biome: String;
    public var flameFxBefore: Array<{ var baseScale: Float; var hbe: HSpriteBE; }>;
    public var flameFxBehind: Array<{ var baseScale: Float; var hbe: HSpriteBE; }>;
    public var flameFxUnder: Array<{ var baseScale: Float; var hbe: HSpriteBE; }>;
    public var parallaxFireFront: Parallax;
    public var sbFireFront: HSpriteBatch;
    public var frontInf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; };
    public var fireDarkColor: Int;
    public var fireLightColor: Int;
    public var parallaxComets: Parallax;
    public var sbComets: HSpriteBatch;
    public var cometsInf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; };
    public var parallaxToRotate: Array<{ var p: Parallax; var speed: Float; }>;
    public var paddingBefore: Float;
    public var paddingAfter: Float;

    public function new(p: pr.Level, map: LevelMap, biome: String) {
        var var58: CdInst;
        this.paddingAfter = 0.1;
        this.paddingBefore = 0.05;
        this.parallaxToRotate = ([] : Array<{ var p: Parallax; var speed: Float; }>);
        this.fireLightColor = 16777164;
        this.fireDarkColor = 60047;
        super(p, map, (cast Data.level.byId.get("QueenArena") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        this.biome = biome;
        var cd2: Cooldown = this.cd;
        var var39: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var var21: CdInst = cd2._getCdObject(260046848);
        if (var21 == null || !(var39 < var21.frames) || !false) {
            if (var39 <= 0.0) {
                if (var21 != null) {
                    cd2.cdList.remove(var21);
                    var21.frames = 0.0;
                    var21.cb = null;
                    cd2.fastCheck.remove(var21.k);
                }
            } else {
                cd2.fastCheck.set(260046848, true);
                if (var21 != null) {
                    var21.frames = var39;
                } else {
                    cd2.cdList.push(new CdInst(260046848, var39));
                }
            }
            if (null != null) {
                if (var39 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var58 = cd2._getCdObject(260046848);
                    if (var58 == null) {
                        throw 'cannot bind onComplete(${260046848}): cooldown ${260046848} isn\'t running';
                    }
                    var58.cb = null;
                }
            }
        }
        Assets.loadAtlas(DynamicLoadAtlas.FxQueen);
    }

    public override function render(): Void {
        this.flameFxBefore = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        this.flameFxBehind = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        this.flameFxUnder = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        super.render();
    }

    public function initParallaxFXSpritebatch(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, fxtile: h2d.Tile): { var p: Parallax; var sb: HSpriteBatch; } {
        var var19: h2d.BlendMode = cast null;
        var bounds: h2d.col.Bounds = super.getParallaxBounds(inf);
        var p: Parallax = super.createBoundedParallax(Const.DP_BACKGROUND, bounds, inf.scrollX, inf.scrollY);
        var positionBounds: h2d.col.Bounds = (bounds != null ? bounds : this.lmap.bounds);
        var parPosX: Float = (positionBounds.xMax - positionBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        var parPosY: Float = (positionBounds.yMax - positionBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int);
        p.posChanged = true;
        p.x = parPosX;
        p.posChanged = true;
        p.y = parPosY;
        var spriteBatch: HSpriteBatch = new HSpriteBatch(fxtile, p);
        spriteBatch.posChanged = true;
        spriteBatch.x = 0.0;
        spriteBatch.posChanged = true;
        spriteBatch.y = 0.0;
        spriteBatch.hasRotationScale = true;
        var infBlendMode: Int = inf.blendMode;
        switch (infBlendMode) {
            case 0:
                var19 = h2d.BlendMode.None;
            case 1:
                var19 = h2d.BlendMode.Alpha;
            case 2:
                var19 = h2d.BlendMode.Add;
            case 3:
                var19 = h2d.BlendMode.AlphaAdd;
            case 4:
                var19 = h2d.BlendMode.SoftAdd;
            case 5:
                var19 = h2d.BlendMode.Multiply;
            case 6:
                var19 = h2d.BlendMode.Erase;
            case 7:
                var19 = h2d.BlendMode.Screen;
            case 8:
                var19 = h2d.BlendMode.Sub;
            case 9:
                var19 = h2d.BlendMode.Max;
            case 10:
                var19 = h2d.BlendMode.Min;
        }
        spriteBatch.blendMode = var19;
        return { p: p, sb: spriteBatch };
    }

    public override function renderParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, parallaxName: String): Void {
        var assetsFx: SpriteLib;
        var tmp: { var p: Parallax; var sb: HSpriteBatch; };
        var var118: Int;
        var nbFlames: Int;
        var var123: Int;
        var last: Bool;
        var infTileName: String;
        var fx1: HSpriteBE;
        var fx1Pivot: SpritePivot;
        var parallax_Bounds3: h2d.col.Bounds;
        var xMin2: Float;
        var posX: Float;
        var fx1Pivot2: SpritePivot;
        var scalingScaleX: Float;
        var var55: Float;
        var scalingScaleY: Float;
        var var171: Float;
        var var185: AnimManager;
        var var190: Float;
        var stack2: Array<AnimInstance>;
        var var41: Int;
        var var59: { var baseScale: Float; var hbe: HSpriteBE; };
        var fx1ScaleY: Float;
        var infTileName2: String;
        var fx2: HSpriteBE;
        var fx2Pivot: SpritePivot;
        var var228: AnimManager;
        var fx2Pivot2: SpritePivot;
        var scalingScaleX2: Float;
        var var241: Float;
        var scalingScaleY2: Float;
        var var248: Float;
        var var263: AnimManager;
        var var268: Float;
        var var281: { var baseScale: Float; var hbe: HSpriteBE; };
        var fx2ScaleY: Float;
        if (inf.name != "QA_fire_front" && inf.name != "QA_fire_back" && inf.name != "QA_fire_under") {
            if (inf.name == "QA_comets") {
                assetsFx = Assets.fx;
                if (assetsFx.pages.length > 1) {
                    throw "Cannot access tile when there is multiple pages";
                }
                tmp = this.initParallaxFXSpritebatch(inf, assetsFx.pages[0]);
                this.cometsInf = inf;
                this.parallaxComets = tmp.p;
                this.sbComets = tmp.sb;
            } else {
                super.renderParallax(inf, parallaxName);
            }
        } else {
            var infName: String = inf.name;
            var fxArray: Array<{ var baseScale: Float; var hbe: HSpriteBE; }> = switch (infName) {
                case "QA_fire_back": this.flameFxBehind;
                case "QA_fire_front": this.flameFxBefore;
                case "QA_fire_under": this.flameFxUnder;
                default: null;
            }
            var fxLevelFire: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelFire);
            if (fxLevelFire.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var fxParallax: { var p: Parallax; var sb: HSpriteBatch; } = this.initParallaxFXSpritebatch(inf, fxLevelFire.pages[0]);
            var spriteBatch: HSpriteBatch = fxParallax.sb;
            (cast spriteBatch.addShader(new GradientHiLo(this.fireDarkColor, this.fireLightColor, null)) : GradientHiLo);
            var parallax_: Parallax = fxParallax.p;
            if (inf.name == "QA_fire_front") {
                this.parallaxFireFront = parallax_;
                this.frontInf = inf;
                this.sbFireFront = spriteBatch;
            }
            var width: Float = fxLevelFire.getTile(inf.tileName, 0, (null : libs.heaps.slib.TileFlipMode)).width * cast(inf.scaling.scaleX, Float) / cast(inf.fill.densityX, Float);
            var parallax_Bounds: h2d.col.Bounds = parallax_.bounds;
            var parallax_Bounds2: h2d.col.Bounds = parallax_.bounds;
            var boundsWidth: Float = (parallax_Bounds.xMax - parallax_Bounds.xMin) * cast(inf.fill.toX, Float) - (parallax_Bounds2.xMax - parallax_Bounds2.xMin) * cast(inf.fill.fromX, Float);
            var var115: Float = boundsWidth / width;
            if (var115 > 0.0) {
                var118 = Std.int(var115 + 0.5);
                nbFlames = (var118 < var115 ? var118 + 1 : var118);
            } else {
                if (var115 < 0.0) {
                    var123 = Std.int(var115 - 0.5);
                    nbFlames = (var123 < var115 ? var123 + 1 : var123);
                } else {
                    nbFlames = 0;
                }
            }
            for (i in 0...nbFlames) {
                last = i >= nbFlames - 1;
                infTileName = inf.tileName;
                if (spriteBatch.tile.isDisposed() && fxLevelFire.pages.length == 1) {
                    spriteBatch.tile.setTexture(fxLevelFire.pages[0].innerTex);
                }
                fx1 = new HSpriteBE(spriteBatch, fxLevelFire, infTileName, 0);
                fx1Pivot = fx1.pivot;
                fx1Pivot.centerFactorX = 0.0;
                fx1Pivot.centerFactorY = 0.0;
                fx1Pivot.usingFactor = true;
                fx1Pivot.isUndefined = false;
                fx1.updateTile();
                if (fx1._animManager == null) {
                    fx1._animManager = new AnimManager(fx1);
                    if (fx1.batch != null) {
                        fx1.batch.hasUpdate = true;
                    }
                    if (fx1.onAnimManAlloc != null) {
                        fx1.onAnimManAlloc(fx1._animManager);
                    }
                }
                fx1._animManager.play(infTileName, 99999, null);
                parallax_Bounds3 = parallax_.bounds;
                xMin2 = parallax_Bounds3.xMin;
                posX = (parallax_Bounds3.xMax - parallax_Bounds3.xMin) * cast(inf.fill.fromX, Float) + i * width;
                fx1Pivot2 = fx1.pivot;
                fx1Pivot2.centerFactorX = inf.pivotX;
                fx1Pivot2.centerFactorY = inf.pivotY;
                fx1Pivot2.usingFactor = true;
                fx1Pivot2.isUndefined = false;
                fx1.updateTile();
                scalingScaleX = cast(inf.scaling.scaleX, Float);
                if (last) {
                    var55 = 1.0;
                } else {
                    var55 = 0.5 + Math.random();
                }
                fx1.scaleX = scalingScaleX * var55;
                scalingScaleY = cast(inf.scaling.scaleY, Float);
                if (last) {
                    var171 = 1.0;
                } else {
                    var171 = 0.5 + Math.random();
                }
                fx1.scaleY = scalingScaleY * var171;
                fx1.x = posX;
                fx1.y = 0.0;
                if (fx1._animManager == null) {
                    fx1._animManager = new AnimManager(fx1);
                    if (fx1.batch != null) {
                        fx1.batch.hasUpdate = true;
                    }
                    if (fx1.onAnimManAlloc != null) {
                        fx1.onAnimManAlloc(fx1._animManager);
                    }
                }
                var185 = fx1._animManager;
                var190 = 0.4 + Math.random() * 0.19999999999999996;
                if (!var185.destroyed && var185.stack.length > 0) {
                    stack2 = cast var185.stack;
                    var41 = var185.stack.length;
                    var41 = var185.stack.length - 1;
                    stack2[var41].speed = var190;
                }
                var59 = cast {};
                var59.hbe = fx1;
                fx1ScaleY = fx1.scaleY;
                var59.baseScale = fx1.scaleY;
                fxArray.push(var59);
                fx1.scaleY = 0.0;
                infTileName2 = inf.tileName;
                if (spriteBatch.tile.isDisposed() && fxLevelFire.pages.length == 1) {
                    spriteBatch.tile.setTexture(fxLevelFire.pages[0].innerTex);
                }
                fx2 = new HSpriteBE(spriteBatch, fxLevelFire, infTileName2, 0);
                fx2Pivot = fx2.pivot;
                fx2Pivot.centerFactorX = 0.0;
                fx2Pivot.centerFactorY = 0.0;
                fx2Pivot.usingFactor = true;
                fx2Pivot.isUndefined = false;
                fx2.updateTile();
                if (fx2._animManager == null) {
                    fx2._animManager = new AnimManager(fx2);
                    if (fx2.batch != null) {
                        fx2.batch.hasUpdate = true;
                    }
                    if (fx2.onAnimManAlloc != null) {
                        fx2.onAnimManAlloc(fx2._animManager);
                    }
                }
                var228 = fx2._animManager;
                fx2._animManager.play(infTileName2, 99999, null);
                fx2Pivot2 = fx2.pivot;
                fx2Pivot2.centerFactorX = inf.pivotX;
                fx2Pivot2.centerFactorY = inf.pivotY;
                fx2Pivot2.usingFactor = true;
                fx2Pivot2.isUndefined = false;
                fx2.updateTile();
                scalingScaleX2 = cast(inf.scaling.scaleX, Float);
                if (last) {
                    var241 = 1.0;
                } else {
                    var241 = 0.5 + Math.random();
                }
                fx2.scaleX = scalingScaleX2 * var241;
                scalingScaleY2 = cast(inf.scaling.scaleY, Float);
                if (last) {
                    var248 = 1.0;
                } else {
                    var248 = 0.5 + Math.random();
                }
                fx2.scaleY = scalingScaleY2 * var248;
                fx2.x = -posX;
                fx2.y = 0.0;
                if (fx2._animManager == null) {
                    fx2._animManager = new AnimManager(fx2);
                    if (fx2.batch != null) {
                        fx2.batch.hasUpdate = true;
                    }
                    if (fx2.onAnimManAlloc != null) {
                        fx2.onAnimManAlloc(fx2._animManager);
                    }
                }
                var263 = fx2._animManager;
                var268 = 0.4 + Math.random() * 0.19999999999999996;
                if (!var263.destroyed && var263.stack.length > 0) {
                    var263.stack[var263.stack.length - 1].speed = var268;
                }
                var281 = cast {};
                var281.hbe = fx2;
                fx2ScaleY = fx2.scaleY;
                var281.baseScale = fx2.scaleY;
                fxArray.push(var281);
                fx2.scaleY = 0.0;
            }
        }
    }

    public override function onAddParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, p: Parallax, pg: ParallaxGroup): Void {
        var nrmTex: h3d.mat.Texture;
        var nrmShader: NormalMap;
        if (inf.props.rotation != null && p != null) {
            this.parallaxToRotate.push(cast { p: p, speed: inf.props.rotation });
        } else {
            if (inf.name == "QA_rempart1") {
                nrmTex = ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/queenArena_n.png", hxd.res.Image) : hxd.res.Image));
                nrmShader = new NormalMap(nrmTex);
                (cast pg.addShader(nrmShader) : NormalMap);
            } else {
                if (inf.name == "QA_rempart_windows") {
                    for (customDeco in this.customDecos) {
                        this.level.scroller.over(customDeco.sprite);
                    }
                }
            }
        }
    }

    public override function addLoreDeco(m: Marker, casePosX: Int, casePosY: Int, pivotX: Null<Float> = 0.0, pivotY: Null<Float> = 0.0, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), _templateFlip: Null<Bool> = false, dir: Null<Int> = 1, ratio: Float = 0.5, reload: Bool = false): Void {
        super.addLoreDeco(m, casePosX, casePosY, pivotX, pivotY, setFlags, abortFlags, onBounds, _templateFlip, dir, ratio);
    }

    public override function renderFrontCorners(): Void {
    }

    public override function renderWaterPools(): Void {
    }

    public override function addCliffLights(): Void {
    }

    public function invLerp(a: Float, b: Float, value: Float, clamp: Bool = false): Float {
        var val: Float = (value - a) / (b - a);
        if (clamp) {
            if (val < 0.0) {
                return 0.0;
            }
            return (val > 1.0 ? 1.0 : val);
        }
        return val;
    }

    public override function updateBiomeFx(): Void {
        var var9: Bool;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var var17: Dynamic;
        var var131: CdInst;
        var wrap: ((Float, Float, Float) -> Float);
        var sqrt: ((Float) -> Float);
        var sin: ((Float) -> Float);
        var signMod: ((Float, Float) -> Float);
        var sign: ((Float) -> Int);
        var round: ((Float) -> Int);
        var rnd: ((Float, Float, ?Null<Bool>) -> Float);
        var randRange: ((Float, Float, (Void -> Float)) -> Float);
        var rand: ((Null<Int>, (Void -> Float)) -> Int);
        var rad: ((Float) -> Float);
        var mod: ((Float, Float) -> Float);
        var min: ((Float, Float) -> Float);
        var max: ((Float, Float) -> Float);
        var lerpColor: ((Int, Int, Float) -> Int);
        var lerp: ((Float, Float, Float) -> Float);
        var isNaN: ((Float) -> Bool);
        var isEven: ((Int) -> Bool);
        var irnd: ((Int, Int, ?Null<Bool>) -> Int);
        var int: ((Int) -> Int);
        var imin: ((Int, Int) -> Int);
        var floor: ((Float) -> Int);
        var distGx: ((Float, Float, Float, Float) -> Float);
        var distBetween: ((Float, Float, Float, Float) -> Float);
        var dist: ((Float, Float) -> Float);
        var deg: ((Float) -> Float);
        var cos: ((Float) -> Float);
        var clamp: ((Float, Float, Float) -> Float);
        var ceil: ((Float) -> Int);
        var brightnessInt: ((Int, Float) -> Int);
        var atan2: ((Float, Float) -> Float);
        var abs: ((Float) -> Float);
        var PIHALF: Float;
        var PI2: Float;
        var PI: Float;
        var GRID: Int;
        var fx: Fx;
        var width: Int = 0;
        var x1: Int;
        var y1: Int;
        var rx: Float;
        var ry: Float;
        var var80: Float;
        var var79: Float;
        var var81: Float;
        var var84: Bool;
        var n: Int;
        var tile2: tool.FxTileCache.FxTile;
        var var94: hl.Ref<Bool>;
        var p: HParticle;
        var frontInfColor: Int;
        var var170: Float;
        var var173: Float;
        var var187: Float;
        var var102: Float;
        var var194: Float;
        var var206: Float;
        var var104: Float;
        var var211: Float;
        var var106: Bool;
        var var222: hl.Ref<Bool>;
        var pFps: Int;
        var pFps2: Float;
        var var231: Float;
        var var107: Bool;
        var i1: Int;
        var t: tool.FxTileCache.FxTile;
        var fxBgDisplaceSb: HSpriteBatch;
        var var236: hl.Ref<Bool>;
        var var108: Bool;
        var var247: hl.Ref<Bool>;
        var var267: hl.Ref<Bool>;
        var x: Float;
        var y: Float;
        var id: String;
        var var288: Float;
        var pFps3: Int;
        var pFps4: Float;
        var var291: Float;
        var var293: Float;
        var var344: CdInst;
        super.updateBiomeFx();
        var cd2: Cooldown = this.cd;
        var var113: Float = 0.2 * this.cd.baseFps;
        if (cd2.fastCheck.exists(415236096)) {
            var9 = true;
        } else {
            var var116: Float = Math.ffloor(var113 * 1000.0) / 1000.0;
            var var13: CdInst = cd2._getCdObject(415236096);
            if (var13 == null || !(var116 < var13.frames) || !false) {
                if (var116 <= 0.0) {
                    if (var13 != null) {
                        var9 = cd2.cdList.remove(var13);
                        var13.frames = 0.0;
                        var13.cb = null;
                        var9 = cd2.fastCheck.remove(var13.k);
                    }
                } else {
                    fastCheck2 = cd2.fastCheck;
                    var9 = true;
                    var17 = var9;
                    fastCheck2.set(415236096, var17);
                    if (var13 != null) {
                        var13.frames = var116;
                    } else {
                        cd2.cdList.push(new CdInst(415236096, var116));
                    }
                }
                if (null != null) {
                    if (var116 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var131 = cd2._getCdObject(415236096);
                        if (var131 == null) {
                            throw 'cannot bind onComplete(${415236096}): cooldown ${415236096} isn\'t running';
                        }
                        var131.cb = null;
                    }
                }
            }
            var9 = false;
        }
        if (!var9 && this.sbFireFront != null) {
            wrap = MLib.fwrap;
            sqrt = Math.sqrt;
            sin = Math.sin;
            signMod = MLib.hMod;
            sign = MLib.sign;
            round = MLib.round;
            rnd = Lib.rnd;
            randRange = MLib.frandRange;
            rand = MLib.rand;
            rad = MLib.toRad;
            mod = MLib.sMod;
            min = MLib.fmin;
            max = MLib.fmax;
            lerpColor = Color.interpolateInt;
            lerp = MLib.lerp;
            isNaN = Math.isNaN;
            isEven = MLib.isEven;
            irnd = Lib.irnd;
            int = (v) -> v;
            imin = MLib.min;
            floor = MLib.floor;
            distGx = MathEx.dist;
            distBetween = Lib.distance;
            dist = MLib.dist2Sq;
            deg = MLib.toDeg;
            cos = Math.cos;
            var levelFx: Fx = this.level.fx;
            var assetsFxDisplace: SpriteLib = Assets.fxDisplace;
            if (assetsFxDisplace.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var fxDisplaceTile: h2d.Tile = assetsFxDisplace.pages[0];
            var levelViewport: Viewport = this.level.viewport;
            clamp = MLib.fclamp;
            ceil = MLib.ceil;
            brightnessInt = Color.brightnessInt;
            atan2 = Math.atan2;
            abs = MLib.fabs;
            PIHALF = 1.5707963267948966;
            PI2 = 6.283185307179586;
            PI = 3.141592653589793;
            GRID = 24;
            fx = levelFx;
            var sbFireFront: HSpriteBatch = this.sbComets;
            var frontInf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; } = this.frontInf;
            var parallaxFireFront: Parallax = this.parallaxFireFront;
            var viewport: Viewport = levelViewport;
            for (cx in -23...width) {
                x1 = cx * 24;
                y1 = 0;
                rx = parallaxFireFront.x + x1;
                ry = parallaxFireFront.y + y1;
                var80 = viewport.x;
                var79 = rx - var80;
                var80 = (rx - var80 < 0.0 ? -var79 : var79);
                var81 = (viewport.wid >> 1) + 100;
                if (var81 >= var80) {
                    var81 = viewport.y;
                    var80 = ry - var81;
                    var81 = (ry - var81 < 0.0 ? -var80 : var80);
                    var84 = var81 <= (viewport.hei >> 1) + 100;
                } else {
                    var84 = false;
                }
                if (!var84) {
                    continue;
                }
                n = 3;
                for (i in 0...n) {
                    tile2 = fx.getTile("fxDotLarge");
                    var80 = x1;
                    var84 = true;
                    var94 = new hl.Ref(var84);
                    var80 += rnd(0.0, 15.0, var84);
                    var81 = y1;
                    var81 -= rnd(30.0, 35.0);
                    p = fx.allocExternal(sbFireFront, tile2, var80, var81, (null : { var __alloc: Int; }));
                    frontInfColor = cast(frontInf.color, Int);
                    var81 = 16777215 >>> 16;
                    var170 = frontInfColor >>> 16;
                    var173 = var81 + (var170 - var81) * 1.0;
                    p.r = Std.int((var81 + (var170 - var81) * 1.0 > 0.0 ? var173 + 0.5 : (var173 < 0.0 ? var173 - 0.5 : 0.0))) / 255.0;
                    var187 = 16777215 >>> 8 & 255;
                    var102 = frontInfColor >>> 8 & 255;
                    var194 = var187 + (var102 - var187) * 1.0;
                    p.g = Std.int((var187 + (var102 - var187) * 1.0 > 0.0 ? var194 + 0.5 : (var194 < 0.0 ? var194 - 0.5 : 0.0))) / 255.0;
                    var206 = 16777215 & 255;
                    var104 = frontInfColor & 255;
                    var211 = var206 + (var104 - var206) * 1.0;
                    p.b = Std.int((var206 + (var104 - var206) * 1.0 > 0.0 ? var211 + 0.5 : (var211 < 0.0 ? var211 - 0.5 : 0.0))) / 255.0;
                    p.setFadeS(rnd(0.7, 1.0), 0.0, 1.0);
                    var106 = true;
                    var222 = new hl.Ref(var106);
                    p.dx = rnd(0.0, 0.5, var106);
                    var80 = rnd(0.5, 2.0);
                    var80 = -var80;
                    p.dy = var80;
                    p.gx = rnd(0.0, 0.02);
                    p.alphaFlicker = 0.6;
                    p.frictX = 0.97;
                    p.frictY = 0.999;
                    var80 = rnd(0.0, 0.05);
                    var80 += 0.2 * i / n;
                    pFps = p.fps;
                    pFps2 = p.fps;
                    var81 = var80 * pFps2;
                    var231 = (var80 * pFps2 < 0.0 ? 0.0 : var81);
                    var107 = p.killed;
                    var107 = !var107 && var231 <= 0.0;
                    p.visible = var107;
                    p.delayF = var231;
                    var80 = rnd(0.2, 0.6);
                    p.set_lifeS(var80);
                }
                n = 2;
                i1 = 0;
                while (i1 < n) {
                    i1++;
                    t = fx.getDisplaceTile("dispFire");
                    fxBgDisplaceSb = fx.bgDisplaceSb;
                    var107 = true;
                    var236 = new hl.Ref(var107);
                    var81 = rnd(0.0, 4.0, var107);
                    p = fx.allocExternal(fxBgDisplaceSb, t, rx + var81, ry - rnd(50.0, 75.0), (null : { var __alloc: Int; }));
                    p.setFadeS(rnd(0.07, 0.09), 0.5, 0.5);
                    p.rotation = rnd(0.0, 6.28);
                    var108 = true;
                    var247 = new hl.Ref(var108);
                    var80 = rnd(0.02, 0.03, var108);
                    p.dr = var80;
                    var80 = rnd(0.3, 0.45);
                    p.setScale(var80);
                    p.scaleMul = 0.985;
                    p.dx = rnd(0.1, 0.3);
                    var80 = rnd(0.4, 1.1);
                    var80 = -var80;
                    p.dy = var80;
                    var80 = rnd(1.0, 1.1);
                    p.set_lifeS(var80);
                }
            }
        }
        var9 = this.cd.fastCheck.exists(419430400);
        if (!var9) {
            wrap = MLib.fwrap;
            sqrt = Math.sqrt;
            sin = Math.sin;
            signMod = MLib.hMod;
            sign = MLib.sign;
            round = MLib.round;
            rnd = Lib.rnd;
            randRange = MLib.frandRange;
            rand = MLib.rand;
            rad = MLib.toRad;
            mod = MLib.sMod;
            min = MLib.fmin;
            max = MLib.fmax;
            lerpColor = Color.interpolateInt;
            lerp = MLib.lerp;
            isNaN = Math.isNaN;
            isEven = MLib.isEven;
            irnd = Lib.irnd;
            int = (v) -> v;
            imin = MLib.min;
            floor = MLib.floor;
            distGx = MathEx.dist;
            distBetween = Lib.distance;
            dist = MLib.dist2Sq;
            deg = MLib.toDeg;
            cos = Math.cos;
            var levelFx2: Fx = this.level.fx;
            var assetsFx: SpriteLib = Assets.fx;
            var parallax_: Parallax = this.parallaxComets;
            clamp = MLib.fclamp;
            ceil = MLib.ceil;
            brightnessInt = Color.brightnessInt;
            atan2 = Math.atan2;
            abs = MLib.fabs;
            PIHALF = 1.5707963267948966;
            PI2 = 6.283185307179586;
            PI = 3.141592653589793;
            GRID = 24;
            fx = levelFx2;
            var fxCommon: SpriteLib = assetsFx;
            var sb: HSpriteBatch = this.sbComets;
            var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; } = this.cometsInf;
            width = 300;
            var height: Int = 150;
            n = irnd(1, 3);
            for (i1 in 0...n) {
                var9 = true;
                var267 = new hl.Ref(var9);
                x = rnd(0.0, width * 0.5, var9);
                y = rnd(0.0, height);
                id = inf.tileName;
                p = fx.allocExternal(sb, fx.getTile(id, inf.pivotX, inf.pivotY), x, y, (null : { var __alloc: Int; }));
                var81 = rnd(0.5, 1.0);
                p.setScale(var81);
                p.a = rnd(0.4, 0.7);
                p.playAnimAndKill(fxCommon, id, rnd(0.5, 1.5));
                var288 = i1 * rnd(0.5, 0.5);
                pFps3 = p.fps;
                pFps4 = p.fps;
                var291 = var288 * pFps4;
                var293 = (var288 * pFps4 < 0.0 ? 0.0 : var291);
                p.visible = !p.killed && var293 <= 0.0;
                p.delayF = var293;
            }
            var cd4: Cooldown = this.cd;
            var cd3: Cooldown = this.cd;
            var dyn: Float = cast(this.cometsInf.props.range[0], Float);
            var dyn2: Float = cast(this.cometsInf.props.range[1], Float);
            var var320: Float = Math.ffloor((dyn + Math.random() * (dyn2 - dyn)) * cd3.baseFps * 1000.0) / 1000.0;
            var var323: CdInst = cd4._getCdObject(419430400);
            if (var323 == null || !(var320 < var323.frames) || !false) {
                if (var320 <= 0.0) {
                    if (var323 != null) {
                        cd4.cdList.remove(var323);
                        var323.frames = 0.0;
                        var323.cb = null;
                        cd4.fastCheck.remove(var323.k);
                    }
                } else {
                    cd4.fastCheck.set(419430400, true);
                    if (var323 != null) {
                        var323.frames = var320;
                    } else {
                        cd4.cdList.push(new CdInst(419430400, var320));
                    }
                }
                if (null != null) {
                    if (var320 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var344 = cd4._getCdObject(419430400);
                        if (var344 == null) {
                            throw 'cannot bind onComplete(${419430400}): cooldown ${419430400} isn\'t running';
                        }
                        var344.cb = null;
                    }
                }
            }
        }
    }

    public override function update(): Void {
        var var26: Float;
        var var59: Float;
        super.update();
        var var15: Int = this.flameFxBefore.length - 1;
        for (i in 1...var15) {
            var26 = this.flameFxBefore[i].baseScale + (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
            this.flameFxBefore[i].baseScale = (var26 < 0.5 ? 0.5 : (var26 > 1.5 ? 1.5 : var26));
        }
        var var39: Int = this.flameFxBehind.length - 1;
        for (i in 1...var39) {
            var59 = this.flameFxBehind[i].baseScale + (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
            this.flameFxBehind[i].baseScale = (var59 < 0.5 ? 0.5 : (var59 > 1.5 ? 1.5 : var59));
        }
    }

    public override function postUpdate(): Void {
        var toRotateP: Parallax;
        var rotation2: Float;
        var ratioLightUp: Float;
        var ratioFx: Float;
        var ratioFlame: Float;
        var fx: HSpriteBE;
        var scale: Float;
        super.postUpdate();
        for (toRotate in this.parallaxToRotate) {
            toRotateP = toRotate.p;
            toRotateP.posChanged = true;
            rotation2 = toRotateP.rotation;
            toRotateP.rotation += this.tmod * toRotate.speed;
        }
        if (this.cd.fastCheck.exists(260046848)) {
            if (this.cd.fastCheck.exists(423624704)) {
                ratioLightUp = Cooldown.inlineL215(1.0, this.cd, 423624704);
            } else {
                ratioLightUp = 1.0 + this.paddingAfter;
            }
        } else {
            ratioLightUp = -1.0;
        }
        var flameFxBeforeLength: Int = this.flameFxBefore.length;
        for (i in 0...flameFxBeforeLength) {
            ratioFx = i / this.flameFxBefore.length;
            ratioFlame = this.invLerp(0.0, 0.5, ratioLightUp);
            fx = this.flameFxBefore[i].hbe;
            scale = 0.0;
            if (ratioFlame >= ratioFx) {
                scale = 2.0 - this.invLerp(ratioFx, ratioFx + this.paddingAfter, ratioFlame, true);
            } else {
                scale = 2.0 * this.invLerp(ratioFx - this.paddingBefore, ratioFx, ratioFlame, true);
            }
            fx.scaleY = this.flameFxBefore[i].baseScale * scale;
        }
        var flameFxBehindLength: Int = this.flameFxBehind.length;
        for (i in 0...flameFxBehindLength) {
            ratioFx = 1.0 - i / this.flameFxBehind.length;
            ratioFlame = this.invLerp(0.5, 1.0, ratioLightUp);
            fx = this.flameFxBehind[i].hbe;
            scale = 0.0;
            if (ratioFlame >= ratioFx) {
                scale = 2.0 - this.invLerp(ratioFx, ratioFx + this.paddingAfter, ratioFlame, true);
            } else {
                scale = 2.0 * this.invLerp(ratioFx - this.paddingBefore, ratioFx, ratioFlame, true);
            }
            fx.scaleY = this.flameFxBehind[i].baseScale * scale;
        }
        var flameFxUnderLength: Int = this.flameFxUnder.length;
        for (i in 0...flameFxUnderLength) {
            ratioFx = i / this.flameFxUnder.length;
            ratioFlame = this.invLerp(0.0, 0.5, ratioLightUp);
            fx = this.flameFxUnder[i].hbe;
            scale = 0.0;
            if (ratioFlame >= ratioFx) {
                scale = 2.0 - this.invLerp(ratioFx, ratioFx + this.paddingAfter, ratioFlame, true);
            } else {
                scale = 2.0 * this.invLerp(ratioFx - this.paddingBefore, ratioFx, ratioFlame, true);
            }
            fx.scaleY = this.flameFxUnder[i].baseScale * scale;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxQueen);
    }
}

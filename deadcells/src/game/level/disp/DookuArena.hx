// This file has been completely decompiled.
package level.disp;

import level.DynamicBiomeDisp;
import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Delayer;
import libs.Rand;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.TopFx;
import parallax.ScrollingDir;
import parallax.ScrollingParallax;
import shader.Dissolve;

class DookuArena extends DynamicBiomeDisp {
    public var fallingObjectParallax: Array<{ var dissolve: Bool; var kind: String; var randDepth: Bool; }>;
    public var fallingObject: Array<{ var data: { var dissolve: Bool; var kind: String; var randDepth: Bool; }; var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var p: Parallax; var speed: Float; }>;
    public var parralaxesPhase1: Array<String>;
    public var parralaxesPhase2: Array<String>;
    public var destroyedParralaxesPerPhase: Array<{ var destroyed: Bool; var pClean: String; var pDestroy: String; var phase: Int; }>;
    public var allParallaxes: Array<{ var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var p: Parallax; var pg: ParallaxGroup; }>;
    public var columnSize: Int;
    public var parallaxToRotate: Array<{ var p: Parallax; var speed: Float; }>;
    public var horizonCY: Int;
    public var horizonY: Float;
    public var centerX: Float;
    public var phase: Int;
    public var destroyPhase: Int;
    public var dookuCandle: HSprite;
    public var candleAnchorPoint: Parallax;
    public var foDissolveSpeed: Float;
    public var sbBgTop: TopFx;
    public var sbAddTop: TopFx;
    public var sbTop: TopFx;
    public var sbBg: HSpriteBatch;
    public var sbLightning: HSpriteBatch;
    public var emitterSpot: tool.FPoint;
    public var mobPreload: Array<SpriteLib>;
    public var thunderSoundsDeck: Array<hxd.res.Sound>;
    public var intensityTween: Tween;

    public function new(p: pr.Level, m: LevelMap, biome1: String, biome2: String) {
        this.mobPreload = ([] : Array<SpriteLib>);
        this.foDissolveSpeed = 0.01;
        this.destroyPhase = 0;
        this.phase = 0;
        this.parallaxToRotate = ([] : Array<{ var p: Parallax; var speed: Float; }>);
        this.columnSize = 0;
        var blendConf: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; } = { blendLights: true, blendCamDust: true, blendCamFog: true, blendAmbientFog: true, blendAmbient: true, blendGroundSmoke: true, blendShadows: true };
        super(p, m, biome1, biome2, blendConf, (cast Data.level.byId.get("DookuArena") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        Assets.loadAtlas(DynamicLoadAtlas.FxDooku);
        this.fxTorch = "fxTorchDoubleBlue";
        this.fxCauldron = "fxTorchPurple";
        this.fxBrasero = "fxTorchYellow";
        this.computeHorizonY();
        this.fallingObject = ([] : Array<{ var data: { var dissolve: Bool; var kind: String; var randDepth: Bool; }; var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var p: Parallax; var speed: Float; }>);
        this.fallingObjectParallax = ([] : Array<{ var dissolve: Bool; var kind: String; var randDepth: Bool; }>);
        this.parralaxesPhase1 = ([] : Array<String>);
        this.parralaxesPhase2 = ([] : Array<String>);
        this.allParallaxes = ([] : Array<{ var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var p: Parallax; var pg: ParallaxGroup; }>);
        this.destroyedParralaxesPerPhase = ([] : Array<{ var destroyed: Bool; var pClean: String; var pDestroy: String; var phase: Int; }>);
        this.fallingObjectParallax.push(cast { kind: "DBA_towerExtensionLeft", dissolve: false, randDepth: false });
        this.fallingObjectParallax.push(cast { kind: "DBA_towerExtensionRight", dissolve: false, randDepth: false });
        this.fallingObjectParallax.push(cast { kind: "DBA_cloudLV0", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push(cast { kind: "DBA_cloudLV1", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push(cast { kind: "DBA_cloudLV2", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push(cast { kind: "DBA_cloudRV0", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push(cast { kind: "DBA_cloudRV1", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push(cast { kind: "DBA_cloudRV2", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push(cast { kind: "DBA_cloudWind0", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push(cast { kind: "DBA_cloudWind1", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push(cast { kind: "DBA_cloudWind2", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push(cast { kind: "DBA_cloudWind3", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push(cast { kind: "DBA_cloudWind4", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push(cast { kind: "DBA_arcBridgeLeft", dissolve: true, randDepth: false });
        this.fallingObjectParallax.push(cast { kind: "DBA_arcBridgeRight", dissolve: true, randDepth: false });
        this.fallingObjectParallax.push(cast { kind: "DBA_fallingStaires", dissolve: true, randDepth: true });
        this.fallingObjectParallax.push(cast { kind: "DBA_fallingColumn", dissolve: true, randDepth: true });
        this.destroyedParralaxesPerPhase.push(cast { pClean: "DA_archBack1", pDestroy: "DA_archBack1_destroyed", phase: 1, destroyed: false });
        this.destroyedParralaxesPerPhase.push(cast { pClean: "DA_hotel", pDestroy: "DA_hotel_destroyed", phase: 2, destroyed: false });
        this.parralaxesPhase1.push("DA_sky");
        this.parralaxesPhase1.push("DA_stars");
        this.parralaxesPhase1.push("DA_scatter");
        this.parralaxesPhase1.push("DA_moon");
        this.parralaxesPhase1.push("DA_cloudsFarAway");
        this.parralaxesPhase1.push("DA_cloudBand2_0");
        this.parralaxesPhase1.push("DA_cloudBand2_1");
        this.parralaxesPhase1.push("DA_cloudBand2_2");
        this.parralaxesPhase1.push("DA_cloudBand2_3");
        this.parralaxesPhase1.push("DA_cloudBand2_4");
        this.parralaxesPhase1.push("DA_cloudBand_0");
        this.parralaxesPhase1.push("DA_cloudBand_1");
        this.parralaxesPhase1.push("DA_cloudBand_2");
        this.parralaxesPhase1.push("DA_cloudBand_3");
        this.parralaxesPhase1.push("DA_cloudBand_4");
        this.parralaxesPhase1.push("DA_entrance");
        this.parralaxesPhase1.push("DA_entranceExtension");
        this.parralaxesPhase1.push("DA_backgroundArena1");
        this.parralaxesPhase1.push("DA_archBack3");
        this.parralaxesPhase1.push("DA_archBack2");
        this.parralaxesPhase1.push("DA_archBack1");
        this.parralaxesPhase1.push("DA_hotel");
        this.parralaxesPhase1.push("DA_Light");
        this.parralaxesPhase1.push("DA_PillarRight3");
        this.parralaxesPhase1.push("DA_PillarLeft3");
        this.parralaxesPhase1.push("DA_PillarRight2");
        this.parralaxesPhase1.push("DA_PillarLeft2");
        this.parralaxesPhase1.push("DA_PillarRight2CorrectLight");
        this.parralaxesPhase1.push("DA_PillarLeft2CorrectLight");
        this.parralaxesPhase1.push("DA_PillarRight1");
        this.parralaxesPhase1.push("DA_PillarLeft1");
        this.parralaxesPhase2.push("DBA_sky");
        this.parralaxesPhase2.push("DBA_scatter");
        this.parralaxesPhase2.push("DBA_moon");
        this.parralaxesPhase2.push("DBA_cloud0");
        this.parralaxesPhase2.push("DBA_cloudMask");
        this.parralaxesPhase2.push("DBA_cloudBand_0");
        this.parralaxesPhase2.push("DBA_cloudBand_1");
        this.parralaxesPhase2.push("DBA_cloudBand_2");
        this.parralaxesPhase2.push("DBA_cloudBand_3");
        this.parralaxesPhase2.push("DBA_cloudBand_4");
        this.parralaxesPhase2.push("DBA_cloudBand2_0");
        this.parralaxesPhase2.push("DBA_cloudBand2_1");
        this.parralaxesPhase2.push("DBA_cloudBand2_2");
        this.parralaxesPhase2.push("DBA_cloudBand2_3");
        this.parralaxesPhase2.push("DBA_cloudBand2_4");
        this.parralaxesPhase2.push("DBA_leftColumn");
        this.parralaxesPhase2.push("DBA_rightColumn");
        this.parralaxesPhase2.push("DBA_rampRedAmbiant");
        this.foDissolveSpeed = 0.06;
        var fxDooku: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
        this.sbBgTop = new TopFx(null);
        this.sbBgTop.blendMode = h2d.BlendMode.Add;
        this.level.scroller.addChildAt(this.sbBgTop, Const.DP_ROOM_MAIN);
        this.sbAddTop = new TopFx(null);
        this.sbAddTop.blendMode = h2d.BlendMode.Add;
        this.level.scroller.addChildAt(this.sbAddTop, Const.DP_FOREGROUND_FX);
        this.sbTop = new TopFx(null);
        this.level.scroller.addChildAt(this.sbTop, Const.DP_FOREGROUND_FX);
        if (fxDooku.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbLightning = new HSpriteBatch(fxDooku.pages[0], null);
        this.sbLightning.hasRotationScale = true;
        this.level.scroller.addChildAt(this.sbLightning, Const.DP_ROOM_WALLS_BG);
        this.level.scroller.under(this.sbLightning);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbBg = new HSpriteBatch(assetsFx.pages[0], this.sbBgTop);
        var sbBg2: HSpriteBatch = this.sbBg;
        sbBg2.posChanged = true;
        sbBg2.x = 0.0;
        sbBg2.posChanged = true;
        sbBg2.y = 0.0;
        this.sbBg.hasRotationScale = true;
        this.sbBg.blendMode = h2d.BlendMode.Add;
        if (this.lmap.id != "T_DookuArena" && this.lmap.id != "T_DeathArena") {
            for (r in this.lmap.rooms) {
                for (m1 in (cast r.markers : Array<Marker>)) {
                    if (m1.kind == "CustomSpot" && m1.customId == "viewportLimitXMin") {
                        this.emitterSpot = new tool.FPoint((r.x + m1.cx) * 24, (r.y + m1.cy) * 24);
                    }
                }
            }
            var var449: hl.NativeArray<SpriteLib> = new hl.NativeArray<SpriteLib>(6);
            var449[0] = Assets.lib.get("atlas/BoneThrower.atlas");
            var449[1] = Assets.lib.get("atlas/Harpy.atlas");
            var449[2] = Assets.lib.get("atlas/HauntedArmor.atlas");
            var449[3] = Assets.lib.get("atlas/Merman.atlas");
            var449[4] = Assets.lib.get("atlas/lancerPurple.atlas");
            var449[5] = Assets.lib.get("atlas/werewolf.atlas");
            this.mobPreload = cast hl.types.ArrayObj.alloc(var449);
            this.thunderSoundsDeck = [(cast hxd.Res.get_loader().loadCache("sfx/env/cliff_thunder1.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/cliff_thunder2.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/cliff_thunder3.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/cliff_thunder4.wav", hxd.res.Sound) : hxd.res.Sound)];
        }
    }

    public function getParallax(id: String): Parallax {
        var var21: { var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var p: Parallax; var pg: ParallaxGroup; };
        var filteredParallaxes: Array<{ var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var p: Parallax; var pg: ParallaxGroup; }> = ([] : Array<{ var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var p: Parallax; var pg: ParallaxGroup; }>);
        for (var9 in this.allParallaxes) {
            if (var9.inf.name == id) {
                filteredParallaxes.push(var9);
            }
        }
        if (filteredParallaxes.length > 0) {
            var21 = filteredParallaxes[0];
        } else {
            return null;
        }
        return var21.p;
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
            this.horizonCY = this.lmap.getGroundY(entranceRoom.x + entrance.cx, entranceRoom.y + entrance.cy) + 7;
            this.centerX = (entranceRoom.x + entrance.cx + entrance.width / 2.0) * 24.0;
        } else {
            this.horizonCY = 0;
        }
        this.horizonY = this.horizonCY * 24;
    }

    public override function getBlendRatioAt(_arg: Float, py: Float): Float {
        var bufferZone: Float = cast(this.mainBiome.camEffects.ambianceChangeBufferSize, Float) * 24.0;
        var ratio: Float = (py - this.horizonY + bufferZone / 2.0) / bufferZone;
        if (ratio < 0.0) {
            return 0.0;
        }
        return (ratio > 1.0 ? 1.0 : ratio);
    }

    public override function render(): Void {
        super.render();
        Boot.tryRender();
        var manager: Array<en.DookuManager> = pr.Level.inlineL41(this.level.entitiesByClass, 23126);
        if (manager.length > 0) {
            this.startPhase(manager[0].phase);
        } else {
            this.startPhase(this.phase);
        }
        Boot.tryRender();
        var dookuArr: Array<en.mob.boss.Dooku> = pr.Level.inlineL41(this.level.entitiesByClass, 35699);
        if (this.phase == 0 && dookuArr.length > 0 && !dookuArr[0].started) {
            var fakeDooku2: en.FakeDooku = new en.FakeDooku(this.level, 0, 0);
            fakeDooku2.init();
            manager[0].fakeDooku = fakeDooku2;
        }
    }

    public override function renderBackWalls(): Void {
        super.renderBackWalls();
        this.renderFrise();
    }

    public function renderFrise(): Void {
        var lmapWid: Int;
        var lmap5: LevelMap;
        var df: Int;
        var lmap2: LevelMap;
        var tileToAdd: String;
        var lmap3: LevelMap;
        var var67: Int;
        var lmap4: LevelMap;
        var var86: Int;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                lmap5 = this.lmap;
                if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                    df = lmap5.decoGrid[cx + cy * lmap5.wid];
                } else {
                    df = 0;
                }
                if (df & 24 == 8) {
                    lmap2 = this.lmap;
                    if (cx < 0 || cx >= lmap2.wid || cy + 1 < 0 || cy + 1 >= lmap2.hei || lmap2.collisions[cx + (cy + 1) * lmap2.wid] & 225 == 1) {
                        tileToAdd = "frieze";
                        lmap3 = this.lmap;
                        var67 = cx + 1;
                        if (!(var67 < 0 || var67 >= lmap3.wid || cy + 1 < 0 || cy + 1 >= lmap3.hei || lmap3.collisions[var67 + (cy + 1) * lmap3.wid] & 225 == 1)) {
                            tileToAdd = "friezecornerRight";
                        } else {
                            lmap4 = this.lmap;
                            var86 = cx - 1;
                            if (!(var86 < 0 || var86 >= lmap4.wid || cy + 1 < 0 || cy + 1 >= lmap4.hei || lmap4.collisions[var86 + (cy + 1) * lmap4.wid] & 225 == 1)) {
                                tileToAdd = "friezecornerLeft";
                            }
                        }
                        super.addTile(this.groupBackWalls, tileToAdd, cx, cy, null, null, null, null, null, null, null, null, null, null);
                    }
                }
            }
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        if (this.phase == 1) {
            this.level.fx.dookuArenaAmbient(this.sbBg, this.emitterSpot.x, this.emitterSpot.y + 168.0);
        }
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "entranceColumns") {
                super.addTile(this.groupBackWallProps2, "entranceColumns", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "entranceStairs") {
                super.addTile(this.groupFrontWallProps, "entranceStairs", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "entranceStairsFences") {
                super.addTile(this.groupBackWallProps2, "entranceStairsFences", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "carpet") {
                super.addTile(this.groupFrontWallProps, "carpet", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "enterColumn") {
                super.addTile(this.groupBackWallProps2, "enterColumn", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "curtainTop") {
                super.addTile(this.groupBackWallProps, "curtainTop", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "bigColumn") {
                super.addTile(this.groupBackWallProps, "bigColumn", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
        }
    }

    public function startPhase(phase: Int, noParallax: Bool = false): Void {
        this.phase = phase;
        if (noParallax == false) {
            this.renderParallaxesPhase();
        }
    }

    public function incDestroyPhase(): Void {
        var p: Parallax;
        var pDest: Parallax;
        var bmpChild: h2d.Bitmap;
        this.destroyPhase++;
        for (par in this.destroyedParralaxesPerPhase) {
            if (!par.destroyed && this.destroyPhase >= par.phase) {
                p = this.getParallax(par.pClean);
                pDest = null;
                for (pInf in this.parallaxInfo) {
                    if (pInf.name == par.pDestroy) {
                        pDest = super.generateParallax(pInf);
                        break;
                    }
                }
                if (pDest != null) {
                    bmpChild = this.getBmpChild(p);
                    if (bmpChild != null && bmpChild.parent != null) {
                        bmpChild.parent.removeChild(bmpChild);
                    }
                    p.addChild(this.getBmpChild(pDest));
                    if (pDest != null && pDest.parent != null) {
                        pDest.parent.removeChild(pDest);
                    }
                }
            }
        }
    }

    public override function renderParallaxes(): Void {
    }

    public function renderParallaxesPhase(): Void {
        var var72: CdInst;
        var delayer2: Delayer;
        var rng2: Rand;
        var var31: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var35: Array<Float>;
        var var111: Float;
        var var36: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var122: Array<Float>;
        var var126: Float;
        var var133: Float;
        this.destroyAllParallaxes();
        if (this.phase == 0) {
            for (p in this.parralaxesPhase1) {
                super.renderParallax(null, p);
            }
        } else {
            for (p in this.parralaxesPhase2) {
                super.renderParallax(null, p);
            }
            var cd2: Cooldown = this.cd;
            var var53: Float = Math.ffloor(5.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var var18: CdInst = cd2._getCdObject(658505728);
            if (var18 == null || var53 >= var18.frames || !false) {
                if (var53 <= 0.0) {
                    if (var18 != null) {
                        cd2.cdList.remove(var18);
                        var18.frames = 0.0;
                        var18.cb = null;
                        cd2.fastCheck.remove(var18.k);
                    }
                } else {
                    cd2.fastCheck.set(658505728, true);
                    if (var18 != null) {
                        var18.frames = var53;
                    } else {
                        cd2.cdList.push(new CdInst(658505728, var53));
                    }
                }
                if (null != null) {
                    if (var53 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var72 = cd2._getCdObject(658505728);
                        if (var72 == null) {
                            throw 'cannot bind onComplete(${658505728}): cooldown ${658505728} isn\'t running';
                        }
                        var72.cb = null;
                    }
                }
            }
            var var86: CdInst = this.cd._getCdObject(658505728);
            if (var86 == null) {
                throw 'cannot bind onComplete(${658505728}): cooldown ${658505728} isn\'t running';
            }
            var86.cb = (__anon_32937).bind(this.initFallingObject);
            if (Main.ME.options.lightFlashes) {
                delayer2 = this.delayer;
                rng2 = this.rng;
                if (Data.truelle == null) {
                    var31 = null;
                } else {
                    var31 = Data.truelle.byId.get("DookuParallaxLightningDelay");
                }
                if (var31 == null) {
                    var35 = null;
                } else {
                    var35 = var31.value0;
                }
                var111 = var35[0];
                if (Data.truelle == null) {
                    var36 = null;
                } else {
                    var36 = Data.truelle.byId.get("DookuParallaxLightningDelay");
                }
                if (var36 == null) {
                    var122 = null;
                } else {
                    var122 = var36.value0;
                }
                var126 = var122[1];
                var133 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var133;
                delayer2.addS("initThunderLoop", () -> this.initThunderLoop(), var111 + ((Std.int(var133) & 1073741823) : Int) % 10007 / 10007.0 * (var126 - var111));
            }
        }
        this.onAfterRenderParallaxes(this.phase);
    }

    public function onAfterRenderParallaxes(phase: Int): Void {
        if (phase == 0) {
            this.candleAnchorPoint = this.getParallax("DA_hotel");
        }
    }

    public function destroyAllParallaxes(): Void {
        var pP: Parallax;
        var pPg: ParallaxGroup;
        for (p in this.allParallaxes) {
            if (p.p != null) {
                pP = p.p;
                if (pP != null && pP.parent != null) {
                    pP.parent.removeChild(pP);
                }
            } else {
                if (p.pg != null) {
                    pPg = p.pg;
                    if (pPg != null && pPg.parent != null) {
                        pPg.parent.removeChild(pPg);
                    }
                }
            }
            this.allParallaxes.remove(p);
        }
    }

    public function initFallingObject(afterDissolve: Bool = false): Void {
        for (obj in this.fallingObjectParallax) {
            if (afterDissolve && obj.dissolve == true || !afterDissolve) {
                this.createFallingObject(obj);
            }
        }
    }

    public function initThunderLoop(): Void {
        var var14: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var20: Array<Float>;
        var var21: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var59: Array<Float>;
        var var24: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var74: Array<Float>;
        var var27: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var90: Array<Float>;
        var var30: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var105: Array<Float>;
        var var32: Float;
        var var128: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var134: Array<Float>;
        var var144: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var150: Array<Float>;
        var isLastThunder: Bool = false;
        var time: Float = 0.0;
        var thunderCount: Int = 0;
        while (isLastThunder == false) {
            var rng2: Rand = this.rng;
            var seed2: Float = rng2.seed;
            var var37: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var37;
            var var42: Float = ((Std.int(var37) & 1073741823) : Int) % 10007 / 10007.0;
            if (Data.truelle == null) {
                var14 = null;
            } else {
                var14 = Data.truelle.byId.get("DookuLightningFlashes");
            }
            var var45: Float = thunderCount;
            if (var14 == null) {
                var20 = null;
            } else {
                var20 = var14.value0;
            }
            var var51: Float = var45 - var20[0];
            if (Data.truelle == null) {
                var21 = null;
            } else {
                var21 = Data.truelle.byId.get("DookuLightningFlashes");
            }
            if (var21 == null) {
                var59 = null;
            } else {
                var59 = var21.value0;
            }
            var var63: Float = var59[1];
            if (Data.truelle == null) {
                var24 = null;
            } else {
                var24 = Data.truelle.byId.get("DookuLightningFlashes");
            }
            if (var24 == null) {
                var74 = null;
            } else {
                var74 = var24.value0;
            }
            var var25: Float = var51 / (var63 - var74[0]);
            isLastThunder = var42 < (var25 < 0.0 ? 0.0 : (var25 > 1.0 ? 1.0 : var25));
            if (isLastThunder) {
                var rng3: Rand = this.rng;
                if (Data.truelle == null) {
                    var27 = null;
                } else {
                    var27 = Data.truelle.byId.get("DookuParallaxLightningDelay");
                }
                if (var27 == null) {
                    var90 = null;
                } else {
                    var90 = var27.value0;
                }
                var var94: Float = var90[0];
                if (Data.truelle == null) {
                    var30 = null;
                } else {
                    var30 = Data.truelle.byId.get("DookuParallaxLightningDelay");
                }
                if (var30 == null) {
                    var105 = null;
                } else {
                    var105 = var30.value0;
                }
                var var109: Float = var105[1];
                var var116: Float = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var116;
                var32 = var94 + ((Std.int(var116) & 1073741823) : Int) % 10007 / 10007.0 * (var109 - var94);
            } else {
                var rng4: Rand = this.rng;
                if (Data.truelle == null) {
                    var128 = null;
                } else {
                    var128 = Data.truelle.byId.get("DookuParallaxLightningDelay");
                }
                if (var128 == null) {
                    var134 = null;
                } else {
                    var134 = var128.value1;
                }
                var var138: Float = var134[0];
                if (Data.truelle == null) {
                    var144 = null;
                } else {
                    var144 = Data.truelle.byId.get("DookuParallaxLightningDelay");
                }
                if (var144 == null) {
                    var150 = null;
                } else {
                    var150 = var144.value1;
                }
                var var154: Float = var150[1];
                var var162: Float = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = var162;
                var32 = var138 + ((Std.int(var162) & 1073741823) : Int) % 10007 / 10007.0 * (var154 - var138);
            }
            var var173: Float = time + var32;
            time = var173;
            this.initThunder(thunderCount, var173, isLastThunder);
            thunderCount++;
        }
    }

    public function initThunder(index: Int, time: Float, isLastThunder: Bool): Void {
        this.delayer.addS("thunder" + index, () -> {
        this.thunderSoundDelay(index);
        this.thunder(index, time);
        if (isLastThunder) {
            this.initThunderLoop();
        }
        return;
    }, time);
    }

    public function thunder(thunderDepth: Int, time: Float): Void {
        var var15: (Void -> Float);
        var var17: ((Float) -> Void);
        var _tween: Tween;
        var var49: (Void -> Float);
        var var51: ((Float) -> Void);
        if (!Main.ME.options.lightFlashes) {
            return;
        }
        this.level.scroller.lightningShadowIntensity = 0.3;
        if (this.intensityTween != null) {
            this.intensityTween.endWithoutCallbacks();
            var baseIntensity: Float = this.level.scroller.lightningAmount;
            var tw2: Tweenie = this.tw;
            var var14: (Void -> Dynamic) = () -> this.level.scroller.lightningAmount;
            if (var14 == null) {
                var15 = null;
            } else {
                var15 = () -> cast(var14(), Float);
            }
            var var16: ((Dynamic) -> Void) = (_setV) -> this.level.scroller.lightningAmount = cast(_setV, Float);
            var17 = var16;
            _tween = Tweenie.inlineL357(tw2, var15, var17, baseIntensity, 1.0, 0.2 * (1.0 - baseIntensity) * 1000.0);
            this.intensityTween = _tween;
        } else {
            var tw3: Tweenie = this.tw;
            var var48: (Void -> Dynamic) = () -> this.level.scroller.lightningAmount;
            if (var48 == null) {
                var49 = null;
            } else {
                var49 = () -> cast(var48(), Float);
            }
            var var50: ((Dynamic) -> Void) = (_setV) -> this.level.scroller.lightningAmount = cast(_setV, Float);
            var51 = var50;
            _tween = Tweenie.inlineL357(tw3, var49, var51, cast 0, 1.0, 200.0);
            this.intensityTween = _tween;
        }
        this.intensityTween.onEnd = function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.level.scroller.lightningAmount;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.level.scroller.lightningAmount = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, cast 1, 0.0, 600.0);
        this.intensityTween = _tween;
    };
        var i: Int = 0;
        var var61: Int = 4 + Std.random(5);
        while (i < var61) {
            i++;
            var var30: Array<{ var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var p: Parallax; var pg: ParallaxGroup; }> = ([] : Array<{ var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var p: Parallax; var pg: ParallaxGroup; }>);
            for (var36 in this.allParallaxes) {
                if (var36.inf.name == "DBA_moon") {
                    var30.push(var36);
                }
            }
            this.lightningFx(var30[0]);
        }
    }

    public function lightningFx(pData: { var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var p: Parallax; var pg: ParallaxGroup; }): Void {
        var fxDooku: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
        var rng2: Rand = this.rng;
        var var51: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var51;
        var i: Int = 1 + ((Std.int(var51) & 1073741823) : Int) % 2;
        var sbLightning2: HSpriteBatch = this.sbLightning;
        var var56: String = "fxCliffLightning_" + i;
        if (sbLightning2.tile.isDisposed() && fxDooku.pages.length == 1) {
            sbLightning2.tile.setTexture(fxDooku.pages[0].innerTex);
        }
        var fx: HSpriteBE = new HSpriteBE(sbLightning2, fxDooku, var56, 0);
        var fxPivot: SpritePivot = fx.pivot;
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
        fx._animManager.play(var56, 1, null);
        var pBounds: h2d.col.Bounds = pData.p.bounds;
        var newX: Float = pData.p.x / (pBounds.xMax - pBounds.xMin) * pData.p.vwid + pData.p.view.x - pData.p.vwid * 0.5;
        var pBounds2: h2d.col.Bounds = pData.p.bounds;
        var newY: Float = pData.p.y / (pBounds2.yMax - pBounds2.yMin) * pData.p.vhei + pData.p.view.y - pData.p.vhei * 0.5;
        var var111: Float = -80.0 + Math.random() * 160.0;
        var var115: Float = -230.0 + Math.random() * 260.0;
        fx.x = newX + var111;
        fx.y = newY + var115;
        fx.scaleX = cast(pData.inf.scaling.scaleX, Float) * 2.0 * (Std.random(2) * 2 - 1);
        fx.scaleY = cast(pData.inf.scaling.scaleY, Float) * 2.0;
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        var var143: AnimManager = fx._animManager;
        if (!var143.destroyed && var143.stack.length > 0) {
            var143.stack[var143.stack.length - 1].speed = 1.0;
        }
        fx.a = 1.0;
        this.level.scroller.lightningPos = this.level.viewport.getNormalizeScreenPos(fx.x, fx.y);
    }

    public function thunderSoundDelay(thunderDepth: Int): Void {
        var var63: Float;
        var arrayPick2: hxd.res.Sound;
        var playEvent2: Event;
        var var30: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var34: Array<Float>;
        var var77: CdInst;
        var cd2: Cooldown = this.cd;
        var var38: Int = 654311424 | (thunderDepth & 4194303);
        var var43: Float = (thunderDepth + 1) * 0.6 * this.cd.baseFps;
        var var10: (Void -> Void) = () -> {
        var var18: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var22: Array<Float>;
        var volume: Float = 1.0 - thunderDepth * 0.1;
        if (volume > 0.0) {
            var sound: hxd.res.Sound = this.rng.arrayPick((cast this.thunderSoundsDeck : Array<Dynamic>));
            var event: Event = this.level.lAudio.playEvent(sound, volume, null, null);
            if (Data.truelle == null) {
                var18 = null;
            } else {
                var18 = Data.truelle.byId.get("DookuParallaxThunderLowPass");
            }
            if (var18 == null) {
                var22 = null;
            } else {
                var22 = var18.value0;
            }
            var lowPassGain: Float = var22[thunderDepth];
            event.lowPass = lowPassGain;
        }
        return;
    };
        var var47: Float = Math.ffloor(var43 * 1000.0) / 1000.0;
        var var48: Float = var47;
        var var13: CdInst = cd2._getCdObject(var38);
        if (var13 == null || var47 >= var13.frames || !false) {
            if (var47 <= 0.0) {
                if (var13 != null) {
                    cd2.cdList.remove(var13);
                    var13.frames = 0.0;
                    var13.cb = null;
                    cd2.fastCheck.remove(var13.k);
                }
            } else {
                cd2.fastCheck.set(var38, true);
                if (var13 != null) {
                    var13.frames = var47;
                } else {
                    cd2.cdList.push(new CdInst(var38, var47));
                }
            }
            if (var10 != null) {
                if (var48 <= 0.0) {
                    var63 = 1.0 - thunderDepth * 0.1;
                    if (var63 > 0.0) {
                        arrayPick2 = this.rng.arrayPick((cast this.thunderSoundsDeck : Array<Dynamic>));
                        playEvent2 = this.level.lAudio.playEvent(arrayPick2, var63, null, null);
                        if (Data.truelle == null) {
                            var30 = null;
                        } else {
                            var30 = Data.truelle.byId.get("DookuParallaxThunderLowPass");
                        }
                        if (var30 == null) {
                            var34 = null;
                        } else {
                            var34 = var30.value0;
                        }
                        playEvent2.lowPass = var34[thunderDepth];
                    }
                } else {
                    var77 = cd2._getCdObject(var38);
                    if (var77 == null) {
                        throw 'cannot bind onComplete($var38): cooldown $var38 isn\'t running';
                    }
                    var77.cb = var10;
                }
            }
        }
    }

    public function stopThunder(): Void {
        var var15: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var20: Array<Float>;
        var cd2: Cooldown = this.cd;
        for (var8 in cd2.cdList) {
            if (var8.k == 654311424) {
                cd2.cdList.remove(var8);
                var8.frames = 0.0;
                var8.cb = null;
                cd2.fastCheck.remove(var8.k);
                break;
            }
        }
        if (Data.truelle == null) {
            var15 = null;
        } else {
            var15 = Data.truelle.byId.get("DookuLightningFlashes");
        }
        if (var15 == null) {
            var20 = null;
        } else {
            var20 = var15.value0;
        }
        var var42: Int = Std.int(var20[1] * 2.0);
        for (i in 0...var42) {
            if (this.delayer.hasId("thunder" + i)) {
                this.delayer.cancelById("thunder" + i);
            }
        }
    }

    public function createFallingObject(par: { var dissolve: Bool; var kind: String; var randDepth: Bool; }): Void {
        if (this.cd.fastCheck.exists(650117120) && par.dissolve) {
            return;
        }
        super.renderParallax(null, par.kind);
        var var11: Array<{ var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }> = ([] : Array<{ var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }>);
        for (var31 in this.parallaxInfo) {
            if (var31.name == par.kind) {
                var11.push(var31);
            }
        }
        var parallaxObj: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; } = var11[0];
        var propsCount: Int = cast(parallaxObj.props.count, Int);
        this.delayer.addS("fallingObj" + par.kind, () -> this.createFallingObject(par), Math.random() * propsCount + cast(parallaxObj.props.duration, Float));
    }

    public function isAColumn(name: String): Bool {
        switch (name) {
            case "DBA_leftColumn", "DBA_rightColumn":
                return true;
            default:
                return false;
        }
    }

    public override function onAddParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, p: Parallax, pg: ParallaxGroup): Void {
        var depthFactor: Float;
        var color2: h3d.Vector;
        var color3: h3d.Vector;
        var var85: Float;
        var x2: Float;
        var y2: Float;
        var z2: Float;
        var w2: Float;
        var color4: h3d.Vector;
        var color5: h3d.Vector;
        var var101: Float;
        var x3: Float;
        var y3: Float;
        var z3: Float;
        var w3: Float;
        var pX: Float;
        var propsRange: Dynamic;
        var random2: Float;
        var rng2: Rand;
        var var126: Float;
        var var135: Float;
        var sp: ScrollingParallax;
        var hSprite: HSprite;
        var pivot2: SpritePivot;
        var anim: AnimManager;
        var var191: Float;
        this.allParallaxes.push(cast { inf: inf, p: p, pg: pg });
        if (inf.props.scrollY != null) {
            var fallingObjFilter: Array<{ var dissolve: Bool; var kind: String; var randDepth: Bool; }> = ([] : Array<{ var dissolve: Bool; var kind: String; var randDepth: Bool; }>);
            for (var16 in this.fallingObjectParallax) {
                if (var16.kind == inf.name) {
                    fallingObjFilter.push(var16);
                }
            }
            var fallingObjFilterLength: Int = fallingObjFilter.length;
            if (fallingObjFilterLength > 0) {
                depthFactor = 1.0;
                if (fallingObjFilter[0].randDepth) {
                    depthFactor = 0.45 + Math.random() * 0.6500000000000001;
                    p.posChanged = true;
                    p.scaleX = depthFactor;
                    p.posChanged = true;
                    p.scaleY = depthFactor;
                    if (depthFactor <= 1.0) {
                        color2 = this.getBmpChild(p).color;
                        color3 = this.getBmpChild(p).color;
                        var85 = 1.0 - depthFactor;
                        x2 = color3.x;
                        y2 = color3.y;
                        z2 = color3.z;
                        w2 = color3.w;
                        color2.x = x2 + var85 * (0.0 - x2);
                        color2.y = y2 + var85 * (0.0 - y2);
                        color2.z = z2 + var85 * (0.0 - z2);
                        color2.w = w2 + var85 * (1.0 - w2);
                    } else {
                        color4 = this.getBmpChild(p).color;
                        color5 = this.getBmpChild(p).color;
                        var101 = 1.0 - depthFactor;
                        x3 = color5.x;
                        y3 = color5.y;
                        z3 = color5.z;
                        w3 = color5.w;
                        color4.x = x3 + var101 * (1.0 - x3);
                        color4.y = y3 + var101 * (1.0 - y3);
                        color4.z = z3 + var101 * (1.0 - z3);
                        color4.w = w3 + var101 * (1.0 - w3);
                    }
                }
                pX = p.x;
                propsRange = inf.props.range;
                random2 = Math.random();
                rng2 = this.rng;
                var126 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var126;
                var135 = pX + cast(propsRange, Float) * random2 * (((Std.int(var126) & 1073741823) : Int) % 2 * 2 - 1);
                p.posChanged = true;
                p.x = var135;
                this.fallingObject.push(cast { p: p, inf: inf, speed: (cast(inf.props.scrollY, Float) + Math.random() / 7.0) * depthFactor, data: fallingObjFilter[0] });
            } else {
                if (this.isAColumn(inf.name)) {
                    if (p.children[0] == null || this.getBmpChild(p) == null) {
                        return;
                    }
                    this.columnSize = this.getBmpChild(p).tile.height;
                    sp = new ScrollingParallax(this.level, ScrollingDir.BottomToTop, p, inf, p.bounds.yMax - this.columnSize * 4, 4);
                }
            }
        }
        if (inf.name == "DA_hotel") {
            for (r in this.lmap.rooms) {
                for (m in (cast r.markers : Array<Marker>)) {
                    if (m.kind == "CustomDeco" && m.customId == "chandelier") {
                        hSprite = new HSprite(this.level.slib, "hotelFx", 0, null);
                        if (null != null) {
                            null.addChild(hSprite);
                        }
                        pivot2 = hSprite.pivot;
                        pivot2.centerFactorX = 0.0;
                        pivot2.centerFactorY = 0.0;
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                        if (null != null) {
                            hSprite.smooth = null;
                        }
                        hSprite.get_anim().play("hotelFx", 99999, null);
                        this.dookuCandle = hSprite;
                        anim = this.dookuCandle.get_anim();
                        var191 = 0.13 + Math.random() * 0.04999999999999999;
                        if (!anim.destroyed && anim.stack.length > 0) {
                            anim.stack[anim.stack.length - 1].speed = var191;
                        }
                        this.level.scroller.addChildAt(this.dookuCandle, Const.DP_BACKGROUND);
                    }
                }
            }
        }
        if (inf.props.rotation != null && p != null) {
            this.parallaxToRotate.push(cast { p: p, speed: inf.props.rotation });
        }
    }

    public function getBmpChild(p: Parallax): h2d.Bitmap {
        return (cast p.children[0] : h2d.Bitmap);
    }

    public function dissolveAllFallingObj(forS: Float = 10.0): Void {
        var var62: CdInst;
        var bmp: h2d.Bitmap;
        var shader_: Dissolve;
        var cd2: Cooldown = this.cd;
        var var46: Float = Math.ffloor(forS * this.cd.baseFps * 1000.0) / 1000.0;
        var var10: CdInst = cd2._getCdObject(650117120);
        if (var10 == null || var46 >= var10.frames || !false) {
            if (var46 <= 0.0) {
                if (var10 != null) {
                    cd2.cdList.remove(var10);
                    var10.frames = 0.0;
                    var10.cb = null;
                    cd2.fastCheck.remove(var10.k);
                }
            } else {
                cd2.fastCheck.set(650117120, true);
                if (var10 != null) {
                    var10.frames = var46;
                } else {
                    cd2.cdList.push(new CdInst(650117120, var46));
                }
            }
            if (null != null) {
                if (var46 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var62 = cd2._getCdObject(650117120);
                    if (var62 == null) {
                        throw 'cannot bind onComplete(${650117120}): cooldown ${650117120} isn\'t running';
                    }
                    var62.cb = null;
                }
            }
        }
        var var76: CdInst = this.cd._getCdObject(650117120);
        if (var76 == null) {
            throw 'cannot bind onComplete(${650117120}): cooldown ${650117120} isn\'t running';
        }
        var76.cb = (__anon_32954).bind(this.initFallingObject);
        var noiseTex: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("perlinNoise.png", hxd.res.Image) : hxd.res.Image).toTexture();
        noiseTex.set_wrap(h3d.mat.Wrap.Repeat);
        noiseTex.set_filter(h3d.mat.Filter.Nearest);
        for (p in this.fallingObject) {
            if (p.data.dissolve == true) {
                bmp = (cast p.p.children[0] : h2d.Bitmap);
                shader_ = new Dissolve(noiseTex);
                (cast bmp.addShader(shader_) : Dissolve);
            }
        }
    }

    public override function postUpdate(): Void {
        var toRotateP: Parallax;
        var rotation2: Float;
        var toScrollP: Parallax;
        var pY: Float;
        var pBounds: h2d.col.Bounds;
        var yMin2: Float;
        var toScrollP2: Parallax;
        var shader_: Dissolve;
        super.postUpdate();
        for (toRotate in this.parallaxToRotate) {
            toRotateP = toRotate.p;
            toRotateP.posChanged = true;
            rotation2 = toRotateP.rotation;
            toRotateP.rotation += this.tmod * toRotate.speed;
        }
        for (m in this.mobPreload) {
            m.preventAutoDispose();
        }
        super.updateAmbianceBlends();
        for (toScroll in this.fallingObject) {
            if (toScroll.p != null) {
                toScrollP = toScroll.p;
                toScrollP.posChanged = true;
                toScrollP.y += this.tmod * toScroll.speed;
            }
            pY = toScroll.p.y;
            pBounds = toScroll.p.bounds;
            yMin2 = pBounds.yMin;
            if (pY < pBounds.yMin * 1.5) {
                this.fallingObject.remove(toScroll);
                toScrollP2 = toScroll.p;
                if (toScrollP2 != null && toScrollP2.parent != null) {
                    toScrollP2.parent.removeChild(toScrollP2);
                }
            }
        }
        if (this.cd.fastCheck.exists(650117120) && this.fallingObject.length > 0) {
            var fallingObjectLength: Int = this.fallingObject.length;
            for (i in 0...fallingObjectLength) {
                shader_ = (cast ((cast this.fallingObject[i].p.children[0] : h2d.Bitmap).getShader(Dissolve)) : Dissolve);
                if (shader_ != null) {
                    shader_.sTime__ += this.foDissolveSpeed * this.tmod;
                }
            }
        }
        if (this.candleAnchorPoint != null && this.dookuCandle != null) {
            var candleAnchorPointBounds2: h2d.col.Bounds = this.candleAnchorPoint.bounds;
            var x0: Float = this.candleAnchorPoint.x / (candleAnchorPointBounds2.xMax - candleAnchorPointBounds2.xMin) * this.candleAnchorPoint.vwid + this.candleAnchorPoint.view.x - this.candleAnchorPoint.vwid * 0.5;
            var x1: Float = this.candleAnchorPoint.x;
            var candleAnchorPointBounds: h2d.col.Bounds = this.candleAnchorPoint.bounds;
            var y0: Float = this.candleAnchorPoint.y / (candleAnchorPointBounds.yMax - candleAnchorPointBounds.yMin) * this.candleAnchorPoint.vhei + this.candleAnchorPoint.view.y - this.candleAnchorPoint.vhei * 0.5;
            var y1: Float = this.candleAnchorPoint.y;
            var posX: Int = Math.round((x1 - x0) * this.candleAnchorPoint.scrollX + x0);
            var posY: Int = Math.round((y1 - y0) * this.candleAnchorPoint.scrollY + y0);
            var dookuCandle2: HSprite = this.dookuCandle;
            dookuCandle2.posChanged = true;
            dookuCandle2.x = posX;
            dookuCandle2.posChanged = true;
            dookuCandle2.y = posY;
        }
    }

    public override function getDepthFromInfos(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Int {
        var infName: String = inf.name;
        var var4: Int = -1;
        var var5: Int = -1;
        for (var9 in this.parralaxesPhase1) {
            var5++;
            if (var9 == infName) {
                var4 = var5;
                break;
            }
        }
        if (var4 >= 0) {
            return super.getDepthFromInfos(inf);
        }
        if (inf.props.customDepth == null) {
            return Const.DP_ROOM_WALLS_BG;
        }
        var propsCustomDepth: Int = cast(inf.props.customDepth, Int);
        switch (propsCustomDepth) {
            case 0:
                return Const.DP_BACKGROUND;
            case 1:
                return Const.DP_ROOM_WALLS_BG;
            case 2:
                return Const.DP_ROOM_WALLS;
            case 3:
                return Const.DP_ROOM_WALLS_FX;
            case 4:
                return Const.DP_ROOM_BACK_DECO;
            case 5:
                return Const.DP_ROOM_BACK;
            case 6:
                return Const.DP_ROOM_BACK_FX;
            case 7:
                return Const.DP_ROOM_MAIN_BACK;
            case 8:
                return Const.DP_ROOM_MAIN;
            case 9:
                return Const.DP_ROOM_MAIN_HERO;
            case 10:
                return Const.DP_ROOM_FRONT_HERO;
            case 11:
                return Const.DP_ROOM_MAIN_FX;
            case 12:
                return Const.DP_ROOM_FRONT;
            case 13:
                return Const.DP_ROOM_SMOKE;
            case 14:
                return Const.DP_FOREGROUND_BG;
            case 15:
                return Const.DP_FOREGROUND;
            case 16:
                return Const.DP_FOREGROUND_FX;
            case 17:
                return Const.DP_CTX_UI;
            case 18:
                return Const.DP_DEBUG;
            case 19:
                return Const.DP_MAX;
            default:
                return 0;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxDooku);
        if (this.level != null && this.level.scroller != null) {
            this.level.scroller.lightningShadowIntensity = 0.55;
            this.level.scroller.lightningAmount = 0.0;
        }
        if (this.intensityTween != null) {
            this.intensityTween.endWithoutCallbacks();
        }
    }

    public static function __anon_32937(f: ((?Null<Bool>) -> Void)): Void {
        var var2: Bool = false;
        var var3: hl.Ref<Bool> = new hl.Ref(var2);
        f(var2);
    }

    public static function __anon_32954(f: ((?Null<Bool>) -> Void)): Void {
        var var2: Bool = true;
        var var3: hl.Ref<Bool> = new hl.Ref(var2);
        f(var2);
    }
}

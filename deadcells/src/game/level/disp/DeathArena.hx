// This file has been completely decompiled.
package level.disp;

import level.JunkMode;
import level.LevelMap;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.tilemap.Rectangle;
import light.Scatterer;
import shader.LScatContrib;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
import level.BiomeDisp;
class DeathArena extends BiomeDisp {
    public var glowFx: { var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var parallax: Parallax; var sprites: Array<HSprite>; };
    public var fogFx: { var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var parallax: Parallax; var sprites: Array<HSprite>; };
    public var ghostFx: { var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var parallax: Parallax; var sprites: Array<HSprite>; };
    public var phantomFx: { var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var parallax: Parallax; var sprites: Array<HSprite>; };
    public var spectreLoopFx: { var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var parallax: Parallax; var sprites: Array<HSprite>; };
    public var spectreFx: { var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var parallax: Parallax; var sprites: Array<HSprite>; };
    public var parallaxFx: Array<{ var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var parallax: Parallax; var sprites: Array<HSprite>; }>;
    public var skyAnimation: en.mob.boss.death.DeathArenaSkySpr;

    public function new(p: pr.Level, map: LevelMap) {
        super(p, map, (cast Data.level.byId.get("DeathArena") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        this.junkMode = JunkMode.OnlyInside;
        this.fxTorch = "fxTorchTurquoise";
        this.fxCauldron = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
        this.parallaxFx = ([] : Array<{ var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var parallax: Parallax; var sprites: Array<HSprite>; }>);
        this.glowFx = { sprites: ([] : Array<HSprite>), parallax: null, inf: null };
        this.fogFx = { sprites: ([] : Array<HSprite>), parallax: null, inf: null };
        this.ghostFx = { sprites: ([] : Array<HSprite>), parallax: null, inf: null };
        this.phantomFx = { sprites: ([] : Array<HSprite>), parallax: null, inf: null };
        this.spectreLoopFx = { sprites: ([] : Array<HSprite>), parallax: null, inf: null };
        this.spectreFx = { sprites: ([] : Array<HSprite>), parallax: null, inf: null };
        this.parallaxFx.push(this.glowFx);
        this.parallaxFx.push(this.fogFx);
        this.parallaxFx.push(this.ghostFx);
        this.parallaxFx.push(this.phantomFx);
        this.parallaxFx.push(this.spectreLoopFx);
        this.parallaxFx.push(this.spectreFx);
        var tgSmoke2: h2d.TileGroup = this.tgSmoke;
        if (tgSmoke2 != null && tgSmoke2.parent != null) {
            tgSmoke2.parent.removeChild(tgSmoke2);
        }
        this.level.scroller.addChildAt(this.tgSmoke, Const.DP_ROOM_BACK_FX);
        this.level.lAudio.setSpatializationParams(-16.0, 32.0, 36.0, 8.0, 32.0);
    }

    public override function renderFrontWalls(): Void {
        var lmapWid: Int;
        var var10: Int;
        var lmap10: LevelMap;
        var var95: Bool;
        var var74: LevelMap;
        var lmap11: LevelMap;
        var lmap12: LevelMap;
        var lmap2: LevelMap;
        var lmap3: LevelMap;
        var var154: Int;
        var var39: Bool;
        var lc: Bool;
        var lmap13: LevelMap;
        var lmap4: LevelMap;
        var var227: Int;
        var var280: Bool;
        var rc: Bool;
        var lmap14: LevelMap;
        var var292: Int;
        var isLadder: Bool;
        var lmap5: LevelMap;
        var var46: Bool;
        var lmap6: LevelMap;
        var var361: Int;
        var t: String;
        var lmap7: LevelMap;
        var var379: Int;
        var var47: Bool;
        var lmap15: LevelMap;
        var lmap8: LevelMap;
        var lmap16: LevelMap;
        var lmap17: LevelMap;
        var var48: Bool;
        var lmap18: LevelMap;
        var lmap9: LevelMap;
        var var54: Bool;
        var lmap19: LevelMap;
        var var548: Int;
        var var55: Bool;
        var i: Int = 0;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                var10 = i;
                i++;
                if (var10 % 30 == 0) {
                    Boot.tryRender();
                }
                lmap10 = this.lmap;
                if (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei) {
                    if (lmap10.collisions[cx + cy * lmap10.wid] & 32 != 0 && this.lmap.hasMarker("VineLadderUp", cx, this.lmap.getGroundY(cx, cy))) {
                        var95 = true;
                    } else {
                        var74 = this.lmap;
                        var95 = cx >= 0 && cx < var74.wid && cy >= 0 && cy < var74.hei && var74.collisions[cx + cy * var74.wid] & 32 != 0 && this.lmap.hasMarker("VineLadderDown", cx, cy - 1);
                    }
                } else {
                    var74 = this.lmap;
                    var95 = cx >= 0 && cx < var74.wid && cy >= 0 && cy < var74.hei && var74.collisions[cx + cy * var74.wid] & 32 != 0 && this.lmap.hasMarker("VineLadderDown", cx, cy - 1);
                }
                if (var95) {
                    super.addTile(this.groupFrontWalls, "vineTopOff", cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                }
                lmap11 = this.lmap;
                if (!(cx < 0 || cx >= lmap11.wid || cy < 0 || cy >= lmap11.hei || lmap11.collisions[cx + cy * lmap11.wid] & 225 == 1)) {
                    continue;
                }
                lmap12 = this.lmap;
                if (cx >= 0 && cx < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                    if (lmap12.collisions[cx + cy * lmap12.wid] & 64 != 0) {
                        continue;
                    }
                }
                lmap2 = this.lmap;
                if (cx - 1 < 0 || cx - 1 >= lmap2.wid || cy < 0 || cy >= lmap2.hei || lmap2.collisions[cx - 1 + cy * lmap2.wid] & 225 == 1) {
                    lmap3 = this.lmap;
                    var154 = cx - 1;
                    if (cx - 1 >= 0 && cx - 1 < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                        if (lmap3.collisions[var154 + cy * lmap3.wid] & 8 != 0) {
                            if (var154 < 0 || var154 >= lmap3.wid || cy + 1 < 0 || cy + 1 >= lmap3.hei || lmap3.collisions[var154 + (cy + 1) * lmap3.wid] & 1 != 0) {
                                var39 = var154 >= 0 && var154 < lmap3.wid && cy - 1 >= 0 && cy - 1 < lmap3.hei && lmap3.collisions[var154 + (cy - 1) * lmap3.wid] & 512 != 0;
                            } else {
                                var39 = true;
                            }
                        } else {
                            var39 = false;
                        }
                    } else {
                        var39 = false;
                    }
                    lc = !var39;
                } else {
                    lc = false;
                }
                lmap13 = this.lmap;
                if (cx + 1 < 0 || cx + 1 >= lmap13.wid || cy < 0 || cy >= lmap13.hei || lmap13.collisions[cx + 1 + cy * lmap13.wid] & 225 == 1) {
                    lmap4 = this.lmap;
                    var227 = cx + 1;
                    if (cx + 1 >= 0 && cx + 1 < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        if (lmap4.collisions[var227 + cy * lmap4.wid] & 8 != 0) {
                            if (var227 < 0 || var227 >= lmap4.wid || cy + 1 < 0 || cy + 1 >= lmap4.hei || lmap4.collisions[var227 + (cy + 1) * lmap4.wid] & 1 != 0) {
                                var280 = var227 >= 0 && var227 < lmap4.wid && cy - 1 >= 0 && cy - 1 < lmap4.hei && lmap4.collisions[var227 + (cy - 1) * lmap4.wid] & 512 != 0;
                            } else {
                                var280 = true;
                            }
                        } else {
                            var280 = false;
                        }
                    } else {
                        var280 = false;
                    }
                    rc = !var280;
                } else {
                    rc = false;
                }
                lmap14 = this.lmap;
                if (cx >= 0 && cx < lmap14.wid && cy >= 0 && cy < lmap14.hei) {
                    var292 = lmap14.decoGrid[cx + cy * lmap14.wid];
                } else {
                    var292 = 0;
                }
                isLadder = var292 & 16384 != 0;
                lmap5 = this.lmap;
                if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                    if (lmap5.collisions[cx + cy * lmap5.wid] & 8 != 0) {
                        if (cx < 0 || cx >= lmap5.wid || cy + 1 < 0 || cy + 1 >= lmap5.hei || lmap5.collisions[cx + (cy + 1) * lmap5.wid] & 1 != 0) {
                            var46 = cx >= 0 && cx < lmap5.wid && cy - 1 >= 0 && cy - 1 < lmap5.hei && lmap5.collisions[cx + (cy - 1) * lmap5.wid] & 512 != 0;
                        } else {
                            var46 = true;
                        }
                    } else {
                        var46 = false;
                    }
                } else {
                    var46 = false;
                }
                if (!var46 && !isLadder) {
                    lmap6 = this.lmap;
                    if (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                        var361 = lmap6.decoGrid[cx + cy * lmap6.wid];
                    } else {
                        var361 = 0;
                    }
                    if (var361 & 16777216 == 0) {
                        t = "dirt";
                        if (!lc || !rc) {
                            t = "stoneWall";
                        }
                        if (this.useStonePlatform) {
                            lmap7 = this.lmap;
                            if (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                                var379 = lmap7.decoGrid[cx + cy * lmap7.wid];
                            } else {
                                var379 = 0;
                            }
                            var47 = var379 & 1048576 != 0;
                        } else {
                            var47 = false;
                        }
                        if (var47) {
                            lmap15 = this.lmap;
                            if (!(cx - 1 < 0 || cx - 1 >= lmap15.wid || cy < 0 || cy >= lmap15.hei || lmap15.collisions[cx - 1 + cy * lmap15.wid] & 225 == 1)) {
                                t = "stonePlatformRight";
                            } else {
                                lmap8 = this.lmap;
                                if (!(cx + 1 < 0 || cx + 1 >= lmap8.wid || cy < 0 || cy >= lmap8.hei || lmap8.collisions[cx + 1 + cy * lmap8.wid] & 225 == 1)) {
                                    t = "stonePlatformLeft";
                                } else {
                                    t = "stonePlatform";
                                }
                            }
                        }
                        super.addTile(this.groupFrontWalls, t, cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                        lmap16 = this.lmap;
                        if (cx < 0 || cx >= lmap16.wid || cy - 1 < 0 || cy - 1 >= lmap16.hei || lmap16.collisions[cx + (cy - 1) * lmap16.wid] & 225 == 1) {
                            lmap17 = this.lmap;
                            var48 = cx >= 0 && cx < lmap17.wid && cy - 1 >= 0 && cy - 1 < lmap17.hei && lmap17.collisions[cx + (cy - 1) * lmap17.wid] & 64 != 0;
                        } else {
                            var48 = true;
                        }
                        if (var48) {
                            t = "ground";
                            if (!lc) {
                                t = t + "_left";
                            } else {
                                if (!rc) {
                                    t = t + "_right";
                                }
                            }
                            super.addTile(this.groupFrontWalls, t, cx, cy - 1, null, null, null, null, null, null, null, null, null, null);
                        }
                        lmap18 = this.lmap;
                        if (cx < 0 || cx >= lmap18.wid || cy + 1 < 0 || cy + 1 >= lmap18.hei || lmap18.collisions[cx + (cy + 1) * lmap18.wid] & 225 == 1) {
                            lmap9 = this.lmap;
                            var54 = cx >= 0 && cx < lmap9.wid && cy + 1 >= 0 && cy + 1 < lmap9.hei && lmap9.collisions[cx + (cy + 1) * lmap9.wid] & 64 != 0;
                        } else {
                            var54 = true;
                        }
                        if (var54) {
                            if (this.useStonePlatform) {
                                lmap19 = this.lmap;
                                if (cx >= 0 && cx < lmap19.wid && cy >= 0 && cy < lmap19.hei) {
                                    var548 = lmap19.decoGrid[cx + cy * lmap19.wid];
                                } else {
                                    var548 = 0;
                                }
                                var55 = var548 & 1048576 == 0;
                            } else {
                                var55 = true;
                            }
                        } else {
                            var55 = false;
                        }
                        if (var55) {
                            super.addTile(this.groupFrontWalls, "ceiling", cx, cy + 1, null, null, null, null, null, null, null, null, null, null);
                        }
                    }
                } else {
                    this.renderOneWay(cx, cy, lc, rc, isLadder);
                }
            }
        }
    }

    public override function _addFloorStamps(r: Rectangle, first: Bool, last: Bool): Void {
        var var25: Int;
        var lmap2: LevelMap;
        var decoGrid2: Array<Int>;
        var wid2: Int;
        var var12: Int;
        var wid3: Int;
        var setFlags: Int = 16777216;
        var var20: Int = r.y + 2;
        for (cy in r.y...var20) {
            var25 = r.x + r.wid + 4;
            for (cx in r.x - 3...var25) {
                lmap2 = this.lmap;
                decoGrid2 = lmap2.decoGrid;
                wid2 = lmap2.wid;
                var12 = cx + cy * lmap2.wid;
                wid3 = lmap2.wid;
                decoGrid2[var12] = lmap2.decoGrid[cx + cy * lmap2.wid] | setFlags;
            }
        }
    }

    public override function renderOneWay(cx: Int, cy: Int, leftCorner: Bool, rightCorner: Bool, isLadder: Bool): Void {
    }

    public override function applyScatterConf(s: Scatterer, kind: String): Void {
        s.offsetX = 1500.0;
        s.offsetY = 100.0;
        super.applyScatterConf(s, kind);
    }

    public override function renderParallax(infos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, parallaxName: String): Void {
        var infosName: String = infos.name;
        switch (infosName) {
            case "DeathArena_fogFX":
                this.addFogFx(infos);
            case "DeathArena_ghostFX":
                this.addGhostFx(infos);
            case "DeathArena_glowFX":
                this.addGlowFx(infos);
            case "DeathArena_phantomFX":
                this.addPhantomFx(infos);
            case "DeathArena_spectreFX":
                this.addSpectreFx(infos);
            case "DeathArena_spectreLoopFX":
                this.addSpectreLoopFx(infos);
            default:
                super.renderParallax(infos, parallaxName);
        }
    }

    public override function onAddParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, p: Parallax, pg: ParallaxGroup): Void {
        if (inf.name == "DeathArena_sky") {
            this.glowFx.parallax = p;
            this.fogFx.parallax = p;
            this.ghostFx.parallax = p;
            this.phantomFx.parallax = p;
            this.spectreLoopFx.parallax = p;
            this.spectreFx.parallax = p;
            this.skyAnimation = new en.mob.boss.death.DeathArenaSkySpr(p, inf);
            this.level.scroller.addChildAt(this.skyAnimation.anim, Const.DP_BACKGROUND);
        }
    }

    public function getBlendMode(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): h2d.BlendMode {
        var infBlendMode: Int = inf.blendMode;
        switch (infBlendMode) {
            case 0:
                return h2d.BlendMode.None;
            case 1:
                return h2d.BlendMode.Alpha;
            case 2:
                return h2d.BlendMode.Add;
            case 3:
                return h2d.BlendMode.AlphaAdd;
            case 4:
                return h2d.BlendMode.SoftAdd;
            case 5:
                return h2d.BlendMode.Multiply;
            case 6:
                return h2d.BlendMode.Erase;
            case 7:
                return h2d.BlendMode.Screen;
            case 8:
                return h2d.BlendMode.Sub;
            case 9:
                return h2d.BlendMode.Max;
            case 10:
                return h2d.BlendMode.Min;
            default:
                return null;
        }
    }

    public function addGlowFx(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Void {
        var glowFxSpr: HSprite = new HSprite(this.level.slib, "fx_glow", 0, null);
        this.level.scroller.addChildAt(glowFxSpr, Const.DP_BACKGROUND);
        var glowFxSprPivot: SpritePivot = glowFxSpr.pivot;
        glowFxSprPivot.centerFactorX = 0.5;
        glowFxSprPivot.centerFactorY = 0.5;
        glowFxSprPivot.usingFactor = true;
        glowFxSprPivot.isUndefined = false;
        (cast glowFxSpr.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha: Null<Float> = inf.props.alpha;
        glowFxSpr.alpha = cast(propsAlpha, Float);
        var loop2: AnimManager = glowFxSpr.get_anim().play("fx_glow", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.props.prct, Float);
        }
        glowFxSpr.blendMode = this.getBlendMode(inf);
        this.glowFx.sprites.push(glowFxSpr);
        this.glowFx.inf = inf;
    }

    public function addFogFx(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Void {
        var fogFxSpr1: HSprite = new HSprite(this.level.slib, "fx_fog1", 0, null);
        this.level.scroller.addChildAt(fogFxSpr1, Const.DP_BACKGROUND);
        var fogFxSpr1Pivot: SpritePivot = fogFxSpr1.pivot;
        fogFxSpr1Pivot.centerFactorX = 0.5;
        fogFxSpr1Pivot.centerFactorY = 0.5;
        fogFxSpr1Pivot.usingFactor = true;
        fogFxSpr1Pivot.isUndefined = false;
        (cast fogFxSpr1.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha: Null<Float> = inf.props.alpha;
        fogFxSpr1.alpha = cast(propsAlpha, Float);
        fogFxSpr1.blendMode = this.getBlendMode(inf);
        var fogFxSpr2: HSprite = new HSprite(this.level.slib, "fx_fog2", 0, null);
        this.level.scroller.addChildAt(fogFxSpr2, Const.DP_BACKGROUND);
        var fogFxSpr2Pivot: SpritePivot = fogFxSpr2.pivot;
        fogFxSpr2Pivot.centerFactorX = 0.5;
        fogFxSpr2Pivot.centerFactorY = 0.5;
        fogFxSpr2Pivot.usingFactor = true;
        fogFxSpr2Pivot.isUndefined = false;
        (cast fogFxSpr2.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha2: Null<Float> = inf.props.alpha;
        fogFxSpr2.alpha = cast(propsAlpha2, Float);
        fogFxSpr2.blendMode = this.getBlendMode(inf);
        this.fogFx.sprites.push(fogFxSpr1);
        this.fogFx.sprites.push(fogFxSpr2);
        this.fogFx.inf = inf;
    }

    public function addGhostFx(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Void {
        var ghostFxSpr: HSprite = new HSprite(this.level.slib, "fx_ghost1", 0, null);
        this.level.scroller.addChildAt(ghostFxSpr, Const.DP_BACKGROUND);
        var ghostFxSprPivot: SpritePivot = ghostFxSpr.pivot;
        ghostFxSprPivot.centerFactorX = 0.5;
        ghostFxSprPivot.centerFactorY = 0.5;
        ghostFxSprPivot.usingFactor = true;
        ghostFxSprPivot.isUndefined = false;
        (cast ghostFxSpr.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha: Null<Float> = inf.props.alpha;
        ghostFxSpr.alpha = cast(propsAlpha, Float);
        var loop2: AnimManager = ghostFxSpr.get_anim().play("fx_ghost1", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.props.prct, Float);
        }
        ghostFxSpr.blendMode = this.getBlendMode(inf);
        this.ghostFx.sprites.push(ghostFxSpr);
        this.ghostFx.inf = inf;
    }

    public function addPhantomFx(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Void {
        var phantomFxSpr: HSprite = new HSprite(this.level.slib, "fx_phantom", 0, null);
        this.level.scroller.addChildAt(phantomFxSpr, Const.DP_BACKGROUND);
        var phantomFxSprPivot: SpritePivot = phantomFxSpr.pivot;
        phantomFxSprPivot.centerFactorX = 0.5;
        phantomFxSprPivot.centerFactorY = 0.5;
        phantomFxSprPivot.usingFactor = true;
        phantomFxSprPivot.isUndefined = false;
        (cast phantomFxSpr.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha: Null<Float> = inf.props.alpha;
        phantomFxSpr.alpha = cast(propsAlpha, Float);
        var loop2: AnimManager = phantomFxSpr.get_anim().play("fx_phantom", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.props.prct, Float);
        }
        phantomFxSpr.blendMode = this.getBlendMode(inf);
        this.phantomFx.sprites.push(phantomFxSpr);
        this.phantomFx.inf = inf;
    }

    public function addSpectreFx(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Void {
        var spectreFxSpr1: HSprite = new HSprite(this.level.slib, "fx_spectre1", 0, null);
        this.level.scroller.addChildAt(spectreFxSpr1, Const.DP_BACKGROUND);
        var spectreFxSpr1Pivot: SpritePivot = spectreFxSpr1.pivot;
        spectreFxSpr1Pivot.centerFactorX = 0.5;
        spectreFxSpr1Pivot.centerFactorY = 0.5;
        spectreFxSpr1Pivot.usingFactor = true;
        spectreFxSpr1Pivot.isUndefined = false;
        (cast spectreFxSpr1.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha: Null<Float> = inf.props.alpha;
        spectreFxSpr1.alpha = cast(propsAlpha, Float);
        spectreFxSpr1.blendMode = this.getBlendMode(inf);
        var spectreFxSpr2: HSprite = new HSprite(this.level.slib, "fx_spectre2", 0, null);
        this.level.scroller.addChildAt(spectreFxSpr2, Const.DP_BACKGROUND);
        var spectreFxSpr2Pivot: SpritePivot = spectreFxSpr2.pivot;
        spectreFxSpr2Pivot.centerFactorX = 0.5;
        spectreFxSpr2Pivot.centerFactorY = 0.5;
        spectreFxSpr2Pivot.usingFactor = true;
        spectreFxSpr2Pivot.isUndefined = false;
        (cast spectreFxSpr2.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha2: Null<Float> = inf.props.alpha;
        spectreFxSpr2.alpha = cast(propsAlpha2, Float);
        spectreFxSpr2.blendMode = this.getBlendMode(inf);
        this.spectreFx.sprites.push(spectreFxSpr1);
        this.spectreFx.sprites.push(spectreFxSpr2);
        this.spectreFx.inf = inf;
    }

    public function addSpectreLoopFx(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Void {
        var spectreLoopFxSpr: HSprite = new HSprite(this.level.slib, "fx_spectre3", 0, null);
        this.level.scroller.addChildAt(spectreLoopFxSpr, Const.DP_BACKGROUND);
        var spectreLoopFxSprPivot: SpritePivot = spectreLoopFxSpr.pivot;
        spectreLoopFxSprPivot.centerFactorX = 0.5;
        spectreLoopFxSprPivot.centerFactorY = 0.5;
        spectreLoopFxSprPivot.usingFactor = true;
        spectreLoopFxSprPivot.isUndefined = false;
        (cast spectreLoopFxSpr.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha: Null<Float> = inf.props.alpha;
        spectreLoopFxSpr.alpha = cast(propsAlpha, Float);
        var loop2: AnimManager = spectreLoopFxSpr.get_anim().play("fx_spectre3", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.props.prct, Float);
        }
        spectreLoopFxSpr.blendMode = this.getBlendMode(inf);
        this.spectreLoopFx.sprites.push(spectreLoopFxSpr);
        this.spectreLoopFx.inf = inf;
    }

    public override function postUpdate(): Void {
        var parallax_: Parallax;
        var parallax_Bounds: h2d.col.Bounds;
        var xMin2: Float;
        var var64: Float;
        var parallax_Vwid: Float;
        var var66: Float;
        var parallax_View: Viewport;
        var var68: Float;
        var parallax_Vwid2: Float;
        var x0: Float;
        var x1: Float;
        var parallax_Bounds2: h2d.col.Bounds;
        var yMin2: Float;
        var var74: Float;
        var parallax_Vhei: Float;
        var var76: Float;
        var parallax_View2: Viewport;
        var var79: Float;
        var parallax_Vhei2: Float;
        var y0: Float;
        var y1: Float;
        var parallax_ScrollX: Float;
        var posX: Int;
        var parallax_ScrollY: Float;
        var posY: Int;
        var infPosition: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; };
        var offsetX2: Null<Int>;
        var infPosition2: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; };
        var offsetY2: Null<Int>;
        var var37: Bool;
        var var134: CdInst;
        var var170: (Void -> Void);
        var var177: (Void -> Void);
        var var27: HSprite;
        var play4: AnimManager;
        var var236: (Void -> Bool);
        var var237: (Void -> Void);
        var var239: CdInst;
        var var57: Bool;
        var var295: CdInst;
        var var343: (Void -> Void);
        var var352: (Void -> Void);
        var var384: HSprite;
        var play6: AnimManager;
        var var412: (Void -> Bool);
        var var413: (Void -> Void);
        var var416: CdInst;
        super.postUpdate();
        this.skyAnimation.update(this.tmod / 60.0);
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        for (pfx in this.parallaxFx) {
            parallax_ = pfx.parallax;
            parallax_Bounds = parallax_.bounds;
            xMin2 = parallax_Bounds.xMin;
            var64 = parallax_.x / (parallax_Bounds.xMax - parallax_Bounds.xMin);
            parallax_Vwid = parallax_.vwid;
            var66 = var64 * parallax_.vwid;
            parallax_View = parallax_.view;
            var68 = var66 + parallax_.view.x;
            parallax_Vwid2 = parallax_.vwid;
            x0 = var68 - parallax_.vwid * 0.5;
            x1 = parallax_.x;
            parallax_Bounds2 = parallax_.bounds;
            yMin2 = parallax_Bounds2.yMin;
            var74 = parallax_.y / (parallax_Bounds2.yMax - parallax_Bounds2.yMin);
            parallax_Vhei = parallax_.vhei;
            var76 = var74 * parallax_.vhei;
            parallax_View2 = parallax_.view;
            var79 = var76 + parallax_.view.y;
            parallax_Vhei2 = parallax_.vhei;
            y0 = var79 - parallax_.vhei * 0.5;
            y1 = parallax_.y;
            parallax_ScrollX = parallax_.scrollX;
            posX = Math.round((x1 - x0) * parallax_.scrollX + x0);
            parallax_ScrollY = parallax_.scrollY;
            posY = Math.round((y1 - y0) * parallax_.scrollY + y0);
            for (spr in (cast pfx.sprites : Array<HSprite>)) {
                spr.posChanged = true;
                infPosition = pfx.inf.position;
                offsetX2 = infPosition.offsetX;
                spr.x = posX + cast(infPosition.offsetX, Int);
                spr.posChanged = true;
                infPosition2 = pfx.inf.position;
                offsetY2 = infPosition2.offsetY;
                spr.y = posY + cast(infPosition2.offsetY, Int);
            }
        }
        var cd2: Cooldown = this.cd;
        var var106: Float = rnd(4.0, 6.0) * this.cd.baseFps;
        if (cd2.fastCheck.exists(394264576)) {
            var37 = true;
        } else {
            var var113: Float = Math.ffloor(var106 * 1000.0) / 1000.0;
            var var39: CdInst = cd2._getCdObject(394264576);
            if (var39 == null || !(var113 < var39.frames) || !false) {
                if (var113 <= 0.0) {
                    if (var39 != null) {
                        cd2.cdList.remove(var39);
                        var39.frames = 0.0;
                        var39.cb = null;
                        cd2.fastCheck.remove(var39.k);
                    }
                } else {
                    cd2.fastCheck.set(394264576, true);
                    if (var39 != null) {
                        var39.frames = var113;
                    } else {
                        cd2.cdList.push(new CdInst(394264576, var113));
                    }
                }
                if (null != null) {
                    if (var113 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var134 = cd2._getCdObject(394264576);
                        if (var134 == null) {
                            throw 'cannot bind onComplete(${394264576}): cooldown ${394264576} isn\'t running';
                        }
                        var134.cb = null;
                    }
                }
            }
            var37 = false;
        }
        if (!var37) {
            var fogFxSpr1: HSprite = this.fogFx.sprites[0];
            fogFxSpr1.set_visible(true);
            var play3: AnimManager = fogFxSpr1.get_anim().play("fx_fog1", null, null);
            if (!play3.destroyed && play3.stack.length > 0) {
                play3.stack[play3.stack.length - 1].speed = cast(this.fogFx.inf.props.prct, Float);
            }
            var var52: (Void -> Bool) = () -> fogFxSpr1.set_visible(false);
            var170 = var52;
            play3.onEnd(var170);
            var cd3: Cooldown = this.cd;
            var var176: Float = rnd(0.0, 1.5) * this.cd.baseFps;
            var var55: (Void -> AnimManager) = function(): AnimManager {
        var yMin2: (Void -> Void);
        var fogFxSpr2: HSprite = this.fogFx.sprites[1];
        fogFxSpr2.set_visible(true);
        var play2: AnimManager = fogFxSpr2.get_anim().play("fx_fog2", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.fogFx.inf.props.prct, Float);
        }
        var var20: (Void -> Bool) = () -> fogFxSpr2.set_visible(false);
        yMin2 = var20;
        return play2.onEnd(yMin2);
    };
            var177 = var55;
            var var182: Float = Math.ffloor(var176 * 1000.0) / 1000.0;
            var var185: CdInst = cd3._getCdObject(398458880);
            if (var185 == null || !(var182 < var185.frames) || !false) {
                if (var182 <= 0.0) {
                    if (var185 != null) {
                        cd3.cdList.remove(var185);
                        var185.frames = 0.0;
                        var185.cb = null;
                        cd3.fastCheck.remove(var185.k);
                    }
                } else {
                    cd3.fastCheck.set(398458880, true);
                    if (var185 != null) {
                        var185.frames = var182;
                    } else {
                        cd3.cdList.push(new CdInst(398458880, var182));
                    }
                }
                if (var177 != null) {
                    if (var182 <= 0.0) {
                        var27 = this.fogFx.sprites[1];
                        var27.set_visible(true);
                        play4 = var27.get_anim().play("fx_fog2", null, null);
                        if (!play4.destroyed && play4.stack.length > 0) {
                            play4.stack[play4.stack.length - 1].speed = cast(this.fogFx.inf.props.prct, Float);
                        }
                        var236 = () -> var27.set_visible(false);
                        var237 = var236;
                        play4.onEnd(var237);
                    } else {
                        var239 = cd3._getCdObject(398458880);
                        if (var239 == null) {
                            throw 'cannot bind onComplete(${398458880}): cooldown ${398458880} isn\'t running';
                        }
                        var239.cb = var177;
                    }
                }
            }
        }
        var cd5: Cooldown = this.cd;
        var var262: Float = rnd(1.0, 1.5) * this.cd.baseFps;
        if (cd5.fastCheck.exists(402653184)) {
            var57 = true;
        } else {
            var var271: Float = Math.ffloor(var262 * 1000.0) / 1000.0;
            var var274: CdInst = cd5._getCdObject(402653184);
            if (var274 == null || !(var271 < var274.frames) || !false) {
                if (var271 <= 0.0) {
                    if (var274 != null) {
                        cd5.cdList.remove(var274);
                        var274.frames = 0.0;
                        var274.cb = null;
                        cd5.fastCheck.remove(var274.k);
                    }
                } else {
                    cd5.fastCheck.set(402653184, true);
                    if (var274 != null) {
                        var274.frames = var271;
                    } else {
                        cd5.cdList.push(new CdInst(402653184, var271));
                    }
                }
                if (null != null) {
                    if (var271 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var295 = cd5._getCdObject(402653184);
                        if (var295 == null) {
                            throw 'cannot bind onComplete(${402653184}): cooldown ${402653184} isn\'t running';
                        }
                        var295.cb = null;
                    }
                }
            }
            var57 = false;
        }
        if (!var57) {
            var var26: HSprite = this.spectreFx.sprites[0];
            var26.set_visible(true);
            var play5: AnimManager = var26.get_anim().play("fx_spectre1", null, null);
            if (!play5.destroyed && play5.stack.length > 0) {
                play5.stack[play5.stack.length - 1].speed = cast(this.spectreFx.inf.props.prct, Float);
            }
            var var342: (Void -> Bool) = () -> var26.set_visible(false);
            var343 = var342;
            play5.onEnd(var343);
            var cd4: Cooldown = this.cd;
            var var350: Float = rnd(0.0, 0.5) * this.cd.baseFps;
            var var351: (Void -> AnimManager) = function(): AnimManager {
        var yMin2: (Void -> Void);
        var spectreFxSpr2: HSprite = this.spectreFx.sprites[1];
        spectreFxSpr2.set_visible(true);
        var play2: AnimManager = spectreFxSpr2.get_anim().play("fx_spectre2", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.spectreFx.inf.props.prct, Float);
        }
        var var20: (Void -> Bool) = () -> spectreFxSpr2.set_visible(false);
        yMin2 = var20;
        return play2.onEnd(yMin2);
    };
            var352 = var351;
            var var357: Float = Math.ffloor(var350 * 1000.0) / 1000.0;
            var var360: CdInst = cd4._getCdObject(406847488);
            if (var360 == null || !(var357 < var360.frames) || !false) {
                if (var357 <= 0.0) {
                    if (var360 != null) {
                        cd4.cdList.remove(var360);
                        var360.frames = 0.0;
                        var360.cb = null;
                        cd4.fastCheck.remove(var360.k);
                    }
                } else {
                    cd4.fastCheck.set(406847488, true);
                    if (var360 != null) {
                        var360.frames = var357;
                    } else {
                        cd4.cdList.push(new CdInst(406847488, var357));
                    }
                }
                if (var352 != null) {
                    if (var357 <= 0.0) {
                        var384 = this.spectreFx.sprites[1];
                        var384.set_visible(true);
                        play6 = var384.get_anim().play("fx_spectre2", null, null);
                        if (!play6.destroyed && play6.stack.length > 0) {
                            play6.stack[play6.stack.length - 1].speed = cast(this.spectreFx.inf.props.prct, Float);
                        }
                        var412 = () -> var384.set_visible(false);
                        var413 = var412;
                        play6.onEnd(var413);
                    } else {
                        var416 = cd4._getCdObject(406847488);
                        if (var416 == null) {
                            throw 'cannot bind onComplete(${406847488}): cooldown ${406847488} isn\'t running';
                        }
                        var416.cb = var352;
                    }
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxDeath);
    }
}

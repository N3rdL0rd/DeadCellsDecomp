// This file has been completely decompiled.
package level.disp;

import level.JunkMode;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.ScrollerMovementDirection;
import level.disp.DirtExtRectangleType;
import level.BiomeDisp;
import libs.heaps.Emitter;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.heaps.slib.TileFlipMode;
import libs.misc.Color;
import libs.misc.Lib;
import libs.tilemap.Compare;
import libs.tilemap.CornerType;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.SplitMode;
import shader.Foggy;
import shader.GlowKey;

enum __ClosureCtx_18943 {
    Ctx(arg0: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, arg1: ParallaxEmitter, arg2: Float, arg3: Tumulus);
}

class Tumulus extends BiomeDisp {
    public var biome: String;
    public var glowShader: GlowKey;
    public var groupAlpha: StaticGeometryGroup;
    public var groupOutsideBackWalls: StaticGeometryGroup;
    public var cloudGroups: Array<ParallaxGroup>;
    public var godrayLayer: h2d.Object<Dynamic>;
    public var godrayLayerSb: HSpriteBatch;
    public var rainLayer: h2d.Object<Dynamic>;
    public var rainLayerSb: HSpriteBatch;
    public var windLayer: h2d.Object<Dynamic>;
    public var windLayerSb: HSpriteBatch;
    public var sbNormalProps: HSpriteBatch;
    public var startingRectTopOutlineTumulus: Array<Rectangle>;

    public function new(p: pr.Level, m: LevelMap, biome: String) {
        this.startingRectTopOutlineTumulus = ([] : Array<Rectangle>);
        super(p, m, (cast Data.level.byId.get("Tumulus") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        this.biome = biome;
        this.junkMode = JunkMode.InsideOutside;
        this.groupOutsideBackWalls = new StaticGeometryGroup([this.level.slib], null);
        super.applyGroupLayerConf(this.groupOutsideBackWalls, "MainBackWalls");
        super.addGroupToScroller(this.groupOutsideBackWalls, Const.DP_ROOM_WALLS_BG);
        this.groupAlpha = new StaticGeometryGroup([this.level.slib], null);
        this.groupAlpha.setBlendMode(h2d.BlendMode.Alpha);
        super.addGroupToScroller(this.groupAlpha, Const.DP_ROOM_BACK);
        super.moveGroupInScroller(this.groupAlpha, ScrollerMovementDirection.Under);
        super.moveGroupInScroller(this.groupBackProps, ScrollerMovementDirection.Under);
        this.fxTorch = "fxTorchGreen";
        this.fxCauldron = "fxTorchBlue";
        this.fxBrasero = "fxTorchYellow";
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [ cast { inner: cast(this.lmap.infos.props.propsInnerGlow, Int), outer: this.lmap.infos.props.propsOuterGlow } ];
        this.glowShader = new GlowKey(colorsData);
        this.groupBackWallProps.addShader(this.glowShader);
        this.godrayLayer = new h2d.Object<Dynamic>(null);
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.godrayLayerSb = new HSpriteBatch(assetsFx3.pages[0], this.godrayLayer);
        this.godrayLayerSb.blendMode = h2d.BlendMode.Add;
        this.godrayLayerSb.hasRotationScale = true;
        this.rainLayer = new h2d.Object<Dynamic>(null);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.rainLayerSb = new HSpriteBatch(assetsFx.pages[0], this.rainLayer);
        this.rainLayerSb.blendMode = h2d.BlendMode.Add;
        this.rainLayerSb.hasRotationScale = true;
        this.level.scroller.addChildAt(this.rainLayer, Const.DP_ROOM_WALLS_BG);
        var fxLevelWind: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelWind);
        this.windLayer = new h2d.Object<Dynamic>(null);
        if (fxLevelWind.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.windLayerSb = new HSpriteBatch(fxLevelWind.pages[0], this.windLayer);
        this.windLayerSb.blendMode = h2d.BlendMode.Add;
        this.windLayerSb.hasRotationScale = true;
        this.level.scroller.addChildAt(this.windLayer, Const.DP_BACKGROUND);
        this.level.scroller.over(this.windLayer);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbNormalProps = new HSpriteBatch(assetsFx2.pages[0], null);
        this.sbNormalProps.hasRotationScale = true;
        this.sbNormalProps.blendMode = h2d.BlendMode.None;
        this.level.scroller.addChildAt(this.sbNormalProps, Const.DP_ROOM_BACK_FX);
        this.bigFrontCornerMinHei = 15;
        if (this.lmap.id == "Tumulus") {
            if (this.lmap == null || this.lmap.rooms[0] == null || this.lmap.rooms[0].genData.specificBiome == null || this.lmap.rooms[0].genData.specificBiome != "TumulusInt") {
                var rainSound: hxd.res.Sound = tool.MusicManager.get("tumulus_rain", null);
                var entranceRooms: Array<Room> = ([] : Array<Room>);
                for (room in this.lmap.rooms) {
                    if (room.rTemplate == "TU_BasicEntrance") {
                        entranceRooms.push(room);
                    }
                }
                var startRoom: Room = entranceRooms[0];
                var exitRooms: Array<Room> = ([] : Array<Room>);
                for (room in this.lmap.rooms) {
                    if (room.rTemplate == "TU_LastTeleport") {
                        exitRooms.push(room);
                    }
                }
                var endRoom: Room = exitRooms[0];
                var cxMin: Int = startRoom != null ? startRoom.x + startRoom.wid - 20 : 0;
                var cxMax: Int = endRoom != null ? endRoom.x + endRoom.wid : this.lmap.wid;
                var cyMin: Int = 0;
                var cyMax: Int = this.lmap.hei;
                this.level.lAudio.addAmbientZone(rainSound, cxMin, cyMin, cxMax, cyMax, null);
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.groupAlpha.dispose();
        this.groupOutsideBackWalls.dispose();
        var godrayLayer2: h2d.Object<Dynamic> = this.godrayLayer;
        if (godrayLayer2 != null && godrayLayer2.parent != null) {
            godrayLayer2.parent.removeChild(godrayLayer2);
        }
        var rainLayer2: h2d.Object<Dynamic> = this.rainLayer;
        if (rainLayer2 != null && rainLayer2.parent != null) {
            rainLayer2.parent.removeChild(rainLayer2);
        }
        var sbNormalPropsChildren: Array<h2d.Object<Dynamic>> = cast this.sbNormalProps.children;
        var length2: Int = sbNormalPropsChildren.length;
        for (var9 in 0...length2) {
            var e: h2d.Object<Dynamic>;
            e = sbNormalPropsChildren[var9];
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        var sbNormalProps2: HSpriteBatch = this.sbNormalProps;
        if (sbNormalProps2 != null && sbNormalProps2.parent != null) {
            sbNormalProps2.parent.removeChild(sbNormalProps2);
        }
    }

    public override function render(): Void {
        super.render();
        if (this.lmap != null) {
            if (this.lmap.rooms[0] != null) {
                if (this.lmap.rooms[0].genData.specificBiome != null) {
                    if (this.lmap.rooms[0].genData.specificBiome == "TumulusInt") {
                        return;
                    }
                }
            }
        }
        this.cloudGroups = ([] : Array<ParallaxGroup>);
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var tfog: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        tfog.set_wrap(h3d.mat.Wrap.Repeat);
        var cloudShader: Foggy = new Foggy(tfog);
        cloudShader.speed__ = 0.033;
        cloudShader.contrib__ = 0.75;
        cloudShader.constModified = true;
        cloudShader.mode__ = 2;
        cloudShader.alpha__ = 1.0;
        var p: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 1.0, 1.0);
        p.blendMode = h2d.BlendMode.Add;
        var pColor: h3d.Vector = p.color;
        var cloudColor2: h3d.Vector = this.cloudColor;
        pColor.x = cloudColor2.x;
        pColor.y = cloudColor2.y;
        pColor.z = cloudColor2.z;
        pColor.w = cloudColor2.w;
        (cast p.addShader(cloudShader) : Foggy);
        var frameNull: Null<Int> = null;
        var fog3: h2d.Tile = this.level.slib.getTile("bg/fog3", frameNull, 0.5, 0.75, null);
        var fog5: h2d.Tile = this.level.slib.getTile("bg/fog5", frameNull, 0.5, 0.75, null);
        var fog10: h2d.Tile = this.level.slib.getTile("bg/fog10", frameNull, 0.5, 0.75, null);
        var ncolSelector: Selector = new Selector(512, 520, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Horizontal);
        for (rect in rects) {
            if (rect.y < this.lmap.hei / 2.0) {
                if (rect.wid <= 3) {
                    p.parallaxAdd((rect.x + rect.wid / 2.0) * 24.0, (rect.y + rect.hei) * 24, fog3);
                } else {
                    if (rect.wid <= 5) {
                        p.parallaxAdd((rect.x + rect.wid / 2.0) * 24.0, (rect.y + rect.hei) * 24, fog5);
                    } else {
                        p.parallaxAdd((rect.x + rect.wid / 2.0) * 24.0, (rect.y + rect.hei) * 24, fog10);
                    }
                }
            }
        }
        this.level.scroller.over(this.windLayer);
    }

    public function addGodRays(x: Float, y: Float, wid: Float, hei: Float, infos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): ParallaxEmitter {
        var levelFx: Fx = this.level.fx;
        var infosScrollX: Null<Float> = infos.scrollX;
        var infosScrollY: Null<Float> = infos.scrollY;
        var tick: Null<Float> = null;
        var e: ParallaxEmitter = new ParallaxEmitter("Sun", 60, levelFx.level.viewport, levelFx.level.map.bounds);
        if (infosScrollX != null) {
            e.scrollX = cast(infosScrollX, Float);
        }
        if (infosScrollY != null) {
            e.scrollY = cast(infosScrollY, Float);
        }
        if (tick != null) {
            e.tickS = cast(tick, Float);
        }
        levelFx.emitters.push(e);
        e.absX = x;
        e.absY = y;
        e.setSize(wid, hei);
        e.tickS = 0.5;
        var maxAlpha: Float = 0.2;
        if (infos.props.alpha != null) {
            maxAlpha = cast(infos.props.alpha, Float);
        }
        e.onUpdate = function(): Void {
            this.level.fx.godRays(this.godrayLayerSb, e, cast infos.color, maxAlpha);
        };
        return e;
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        { for(start in this.startingRectTopOutlineTumulus) {
                var endX: Int = start.x;
                while (true) {
                    var lmap2: LevelMap = this.lmap;
                    var y=start.y;
                    if (((endX>=0 && endX<lmap2.wid && y>=0 && y<lmap2.hei ? lmap2.decoGrid[endX+y*lmap2.wid] : 0)&2) != 0) {
                        break;
                    }
                    endX++;
                }
                var integerDeck: Array<Int> = [1, 2, 4, 5, 8];
                var widthToComplete=endX-start.x;
                var sampleArray: Array<Int> = ([] : Array<Int>);
                var lastPickedInteger=0;
                while (widthToComplete > 0) {
                    while(integerDeck.length > 0 && widthToComplete < integerDeck[integerDeck.length-1]){
                        integerDeck.resize(integerDeck.length-1);
                    }
                    var rng2=this.rng; var top=integerDeck.length-1; var s=(rng2.seed*16807.0)%2147483647.0; rng2.seed=s; lastPickedInteger=integerDeck[(Std.int(s)&1073741823)%(top+1)];
                    sampleArray.push(lastPickedInteger);
                    widthToComplete -= lastPickedInteger;
                }
                var cxOrigin: Int = start.x;
                var cyOrigin: Int = start.y;
                for(sample in sampleArray){var rng3=this.rng; var s=(rng3.seed*16807.0)%2147483647.0; rng3.seed=s; var flipMode:TileFlipMode; if(((Std.int(s)&1073741823)%10007)/10007.0>0.5){
                        flipMode = TileFlipMode.FlipX;
                    } else {
                        flipMode = TileFlipMode.None;
                    }
                    var groupOutsideBackWalls2: StaticGeometryGroup = this.groupOutsideBackWalls;
                    var var127 = "dirtExtTopHorizontal" + sample;
                    super.addTile(groupOutsideBackWalls2, var127, cxOrigin, cyOrigin, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                    cxOrigin+=sample;
                }
            } }
        {     var ncolSelector: Selector = new Selector(512, 2105864, Compare.Equal, 0, null);
            var rects1: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Horizontal);
            for(rect in rects1){
                this.createRainDropEmitter(rect, true);
            } }
        { var ncolSelector = new Selector(65536, 274792456, Compare.Equal, 0, null);
            var rects2: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
            for(rect in rects2){
                var map=this.lmap;var x=rect.x+1;var y=rect.y;
                var left:Bool;
                if(((x>=0 && x<map.wid && y>=0 && y<map.hei ? map.decoGrid[x+y*map.wid] : 0)&128)==0) {
                    var m=this.lmap; var x=rect.x-1; var y=rect.y;
                    left=((x>=0 && x<m.wid && y>=0 && y<m.hei ? m.decoGrid[x+y*m.wid] : 0)&128)==0;
                } else left=false;
                var pass:Bool;
                if(left){
                    var m=this.lmap; var x=rect.x-1;var y=rect.y;
                    pass=((x>=0 && x<m.wid && y>=0 && y<m.hei ? m.decoGrid[x+y*m.wid] : 0)&64)==0;
                }else pass=false;
                if(pass){
                    this.createRainDropEmitter(rect, false);
                }
            } }
        { var ncolSelector = new Selector(8192, 532488, Compare.Equal, 0, null);
            var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Horizontal);
            for(rect in rects){
                this.createRainDropEmitter(rect, true, 0.25);
                this.createRainDropEmitter(new Rectangle(rect.x-1, rect.y+1, 1,1), false, 0.2);
            } }
        this.displayLittleTumulus();
        {     var ncolSelector1: Selector = new Selector(512, 2099722, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
            var rects1 = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Horizontal);
            var horizontalOffset: Int = 0;
            var flipMode = TileFlipMode.None;
            for(rect in rects1){var grassDistribution:Array<Int>; grassDistribution=this.cutValueInSmallParts(rect.wid,3); for(value in grassDistribution){
                    var rng4: Rand = this.rng;
                    var seed2: Float = rng4.seed;
                    var var214: Float = (seed2 * 16807.0) % 2147483647.0;
                    rng4.seed = var214;
                    if(((Std.int(var214)&1073741823)%10007)/10007.0>0.5){
                        flipMode = TileFlipMode.FlipX;
                    } else {
                        flipMode = TileFlipMode.None;
                    }
                    var groupOutsideBackWalls3: StaticGeometryGroup = this.groupOutsideBackWalls;
                    var var225 = "grass" + value;
                    super.addTile(groupOutsideBackWalls3, var225, rect.x+horizontalOffset, rect.y, 0.0, 1.0, 0.0, 1.0, 0, 0, null, flipMode, null, null); horizontalOffset+=value;
                }
                horizontalOffset=0;
            } }
        {     var ncolSelector11: Selector = new Selector(4194304, 272650250, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
            var rects1 = this.lmap.parser.getCoveringRectangles(ncolSelector11, SplitMode.Horizontal);
            var rects=rects1.filter(function(obj) return obj.wid>4);
            for(rect in rects){
                var lmap6=this.lmap;var x=rect.x; var y=rect.y-2;
                var var270:Bool;
                if(x>=0 && x<lmap6.wid && y>=0 && y<lmap6.hei){
                    var270=(lmap6.collisions[x+y*lmap6.wid]&1)!=0;
                } else {
                    var270 = true;
                }
                if (var270) {
                    continue;
                }
                this.displayPlatformBottom(rect);
            } }
        { var ncolSelector = new Selector(8, 26, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
            var rects1 = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
            var bigRects=rects1.filter(function(r) return r.wid>9 && r.hei>4);
            var midRects=rects1.filter(function(r) return r.wid>4 && r.hei>4);
            midRects=midRects.filter(function(r) return r.wid<10);
            var smallRects=rects1.filter(function(r) return r.wid>2 && r.hei>4);
            var narrow=smallRects.filter(function(r) return r.wid<5);
            this.disposeAlcove(bigRects, "alcove10", 10);
            this.disposeAlcove(midRects, "alcove5", 5);
            this.disposeAlcove(narrow, "alcove3", 3); }
        { for(r1001 in this.lmap.rooms){
                var ms: Array<Marker> = r1001.getMarkersOfType("CustomDeco");
                for (m in ms) {
                    if (m.customId == "column") {
                        var cx:Int; cx=r1001.x+m.cx; var cy:Int; cy=r1001.y+m.cy;var numberOfMid=Std.int((m.height-4)/2.0);
                        var groupBackWallProps2: StaticGeometryGroup = this.groupBackWallProps;
                        super.addTile(groupBackWallProps2, "colonneTop", cx, cy, 0.0, 0.0, 0.0, 0.0, 262144, 0, null, TileFlipMode.None, null, null);
                        var var373: Int = numberOfMid;
                        for (i in 0...numberOfMid) {
                            var spriteName: String = (i % 2 == 0 && i < numberOfMid - 1 ? "colonneMidSnake" : "colonneMid");
                            var groupBackWallProps3: StaticGeometryGroup = this.groupBackWallProps;
                            super.addTile(groupBackWallProps3, spriteName, cx, cy + (i + 1) * 2, 0.0, 0.0, 0.0, 0.0, 262144, 0, null, TileFlipMode.None, null, null);
                        }
                        var groupBackWallProps4: StaticGeometryGroup = this.groupBackWallProps;
                        super.addTile(groupBackWallProps4, "colonneBot", cx, cy+m.height-3, 0.0, 0.0, 0.0, 0.0, 262144, 0, null, TileFlipMode.None, null, null);
                    }
                }
            } }
        var var447: Compare;
        var var448: Null<Int>;
        var var456: Array<Rectangle>;
        var var457: Int;
        var var459: Rectangle;
        var var462: Int;
        var var465: Int;
        var var468: Rand;
        var var469: Float;
        var var471: Float;
        var var473: Float;
        var var474: Int;
        var var475: Int;
        var var476: Int;
        var var479: StaticGeometryGroup;
        var var481: hl.Ref<Int>;
        var var482: hl.Bytes;
        var var484: String;
        var var485: Int;
        var var487: Null<Float>;
        var var489: Null<Float>;
        var var491: Null<Float>;
        var var493: Null<Float>;
        var var494: Null<Int>;
        var var495: Null<Int>;
        var var499: h2d.Tile;
        var var501: hl.Ref<Int>;
        var var502: hl.Bytes;
        var var504: String;
        var var505: Int;
        var beGlow: HSpriteBE;
        var var509: Float;
        var var511: Float;
        var var514: hl.Ref<Int>;
        var var515: hl.Bytes;
        var var517: String;
        var var518: Int;
        var beRay: HSpriteBE;
        var var522: Float;
        var var524: Float;
        var var526: Float;
        var var531: Float;
        { var r: Rectangle;
            if (this.lmap == null || this.lmap.rooms[0] == null || this.lmap.rooms[0].genData.specificBiome == null || this.lmap.rooms[0].genData.specificBiome != "TumulusInt") {
                var ncolSelector1 = new Selector(8, 268697626, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
                var rects = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Horizontal);
                rects=rects.filter(function(obj) return obj.hei>3 && obj.wid>3);
                var flipMode=TileFlipMode.None;
                for(r in rects){var rng=this.rng;var s=(rng.seed*16807.0)%2147483647.0; rng.seed=s; var var476=(Std.int(s)&1073741823)%4;
                    if(r.wid>5 && r.hei>5){
                        var var479 = this.groupBackWalls;
                        var var484 = "ouverture" + var476;
                        var var499 = super.addTile(var479, var484, r.x, r.y, 0.0, 0.0, 0.0, 0.0, 786448, 262144, null, flipMode, null, null);
                        if (var499 != null) {
                            var var504 = "tmOuvertureGlow" + var476;
                            var beGlow=super.addFX(var504,r.x,r.y,0.0,0.0); beGlow.x=r.x*24; beGlow.y=r.y*24; beGlow.a=0.25;
                            var var517 = "tmOuvertureRay" + var476;
                            var beRay=super.addFX(var517,r.x,r.x,0.0,0.0); beRay.x=r.x*24; beRay.y=r.y*24; beRay.a=0.15;
                            super.addDecoLight((r.x+5.5)*24.0,(r.y+5.5)*24.0,"TumulusCandle");
                        }
                    }
                }
            } }
        var ncolSelector1 = new Selector(4194304, 272650250, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
        var rects = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Horizontal);
        for(rect in rects){
            for (i in 0...rect.wid) {
                var rng5: Rand = this.rng;
                var seed3: Float = rng5.seed;
                var var554: Float = (seed3 * 16807.0) % 2147483647.0;
                rng5.seed = var554;
                if(((Std.int(var554)&1073741823)%10007)/10007.0>0.9){
                    var var25 = rect.y;
                    var groundY: Int = this.lmap.getGroundY(rect.x + i, var25);
                    var var565: Int = groundY - var25;
                    if (var565 < 4) {
                        continue;
                    }
                    var rectX3: Int = rect.x;
                    var var568: Int = rectX3 + i;
                    var rectY3: Int = rect.y;
                    this.addHangedDeadBody(var568, rectY3 + 2);
                }
            }
        }
    }

    public function displayPlatformBottom(rect: Rectangle): Void {
        var integerDeck: Array<Int> = [3, 5, 6, 11];
        var innerWidth: Int = rect.wid;
        while (integerDeck.length > 0) {
            if (innerWidth >= integerDeck[integerDeck.length - 1]) {
                break;
            }
            integerDeck.resize(integerDeck.length - 1);
        }
        var sampleArray: Array<Int> = ([] : Array<Int>);
        var lastPickedInteger: Int;
        while (innerWidth > 2) {
            if (integerDeck.length <= 0) {
                break;
            }
            var rng2: Rand = this.rng;
            var var71: Int = integerDeck.length - 1;
            var var74: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var74;
            lastPickedInteger = integerDeck[((Std.int(var74) & 1073741823) : Int) % ((var71 + 1) : Int)];
            sampleArray.push(lastPickedInteger);
            innerWidth -= lastPickedInteger;
            while (integerDeck.length > 0) {
                if (innerWidth >= integerDeck[integerDeck.length - 1]) {
                    break;
                }
                integerDeck.resize(integerDeck.length - 1);
            }
        }
        Lib.shuffleArray((cast sampleArray : Array<Dynamic>), this.rng.random);
        var cxOrigin: Int = rect.x - 1;
        var cyOrigin: Int = rect.y - 1;
        for (sample in sampleArray) {
            super.addTile(this.groupFrontWalls, "platformBottom" + sample, cxOrigin, cyOrigin + 1, 0.0, 0.0, 0.0, 0.0, 2, null, null, null, null, null);
            cxOrigin += sample;
        }
        if (innerWidth > 0) {
            super.addTile(this.groupFrontWalls, "platformBottom" + innerWidth, cxOrigin, cyOrigin + 1, 0.0, 0.0, 0.0, 0.0, 2, null, null, null, null, null);
        }
    }

    public function cutValueInSmallParts(value: Int, maxPart: Int): Array<Int> {
        var result: Array<Int> = ([] : Array<Int>);
        while (value > 0) {
            if (value < maxPart) {
                maxPart = value;
            }
            var rng2: Rand = this.rng;
            var var17: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var17;
            var currentPart: Int = 1 + ((Std.int(var17) & 1073741823) : Int) % ((maxPart - 1 + 1) : Int);
            value -= currentPart;
            result.push(currentPart);
        }
        return result;
    }

    public function createRainDropEmitter(rect: Rectangle, isHorizontal: Bool, tick: Float = 2.0): Void {
        var levelFx: Fx = this.level.fx;
        var nx: Null<Float> = null;
        var ny: Null<Float> = null;
        var nt: Null<Float> = null;
        var e: Emitter = new Emitter("rainDrop", 60);
        if (nx != null) {
            e.x = nx;
        }
        if (ny != null) {
            e.y = ny;
        }
        if (nt != null) {
            e.tickS = nt;
        }
        e.padding = 100;
        levelFx.emitters.push(e);
        e.activeCond = () -> {
            var viewport: Viewport = levelFx.viewport;
            var x: Float = e.x;
            var y: Float = e.y;
            var padding: Int = e.padding;
            if (viewport.x + (viewport.wid >> 1) + padding < x) return false;
            if (x + e.wid < viewport.x - (viewport.wid >> 1) - padding) return false;
            if (viewport.y + (viewport.hei >> 1) + padding < y) return false;
            if (y + e.hei < viewport.y - (viewport.hei >> 1) - padding) return false;
            return true;
        };
        var rw: Null<Float> = null;
        var rh: Null<Float> = null;
        e.x = rect.x * 24;
        e.y = rect.y * 24;
        if (rw != null) {
            e.wid = rw;
        }
        if (rh != null) {
            e.hei = rh;
        }
        if (rh == null && rw != null) {
            e.hei = rw;
        }
        e.wid = rect.wid * 24;
        e.hei = rect.hei * 24;
        e.padding = 50;
        e.tickS = isHorizontal ? tick / rect.wid : tick / rect.hei;
        e.tickS += 0.3 * (e.y / (this.lmap.hei * 24));
        e.onUpdate = this.level.fx.waterRainDrop.bind(e, cast((this.lmap.biome.waterLight == null ? Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25) : this.lmap.biome.waterLight), Int), isHorizontal);
    }

    public function disposeAlcove(rects: Array<Rectangle>, spriteName: String, spriteWidth: Int): Void {
        var onGroundFlag: Int = 512;
        for (r in rects) {
            var isOnGround: Bool;
            isOnGround = true;
            var rWid: Int;
            rWid = r.wid;
            for (cx in 0...rWid) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var40: Int;
                var40 = r.x + cx;
                var var43: Int;
                var43 = r.y + r.hei - 1;
                var var50: Int = (var40 >= 0 && var40 < lmap2.wid && var43 >= 0 && var43 < lmap2.hei ? lmap2.decoGrid[var40 + var43 * lmap2.wid] : 0);
                if (var50 & 512 == 0) {
                    isOnGround = false;
                    break;
                }
            }
            if (isOnGround) {
                var spriteOffset: Int;
                spriteOffset = 0;
                if (spriteWidth < r.wid) {
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var59: Int;
                    var59 = r.wid - spriteWidth;
                    var var62: Float;
                    var62 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var62;
                    spriteOffset = ((Std.int(var62) & 1073741823) : Int) % ((var59 + 1) : Int);
                }
                super.addTile(this.groupBackWallProps, spriteName, r.x + spriteOffset, r.y + r.hei, 0.0, cast 1, 0.0, cast 1, 262152, null, null, null, null, null);
            }
        }
    }

    public function addTumulusCandle(px: Float, py: Float, variant: String): Void {
        if (variant == null) {
            var variants: Array<String> = ["A", "B"];
            var rng2: Rand = this.rng;
            var variantsLength: Int = variants.length;
            var var12: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var12;
            variant = variants[((Std.int(var12) & 1073741823) : Int) % variantsLength];
        }
        var t: h2d.Tile = this.level.slib.getTile("candle" + variant, 0, 0.5, 1.0, null);
        this.groupMainProps.add(Std.int(px), Std.int(py), t);
        var fx: HSpriteBE = super.addLightFX("fxCandle" + variant);
        var fxPivot: SpritePivot = fx.pivot;
        fxPivot.centerFactorX = 0.5;
        fxPivot.centerFactorY = 1.0;
        fxPivot.usingFactor = true;
        fxPivot.isUndefined = false;
        fx.updateTile();
        fx.x = px;
        fx.y = py;
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        var var56: AnimManager = fx._animManager;
        if (!var56.destroyed && var56.stack.length > 0) {
            var56.stack[var56.stack.length - 1].speed = 0.25;
        }
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        fx._animManager.unsync();
        super.addDecoLight(px, py - t.height, "TumulusCandle");
    }

    public override function onAddFloorJunk(deckEntry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, px: Float, py: Float, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        super.onAddFloorJunk(deckEntry, px, py, xmin, xmax, ymin, ymax);
        var deckEntryName: String = deckEntry.name;
        var fx: HSpriteBE;
        switch (deckEntryName) {
            case "floorJunk/candleA":
                fx = super.addLightFX("fxCandleA");
                var fxPivot: SpritePivot = fx.pivot;
                fxPivot.centerFactorX = 0.0;
                fxPivot.centerFactorY = 1.0;
                fxPivot.usingFactor = true;
                fxPivot.isUndefined = false;
                fx.updateTile();
                fx.x = px;
                fx.y = py;
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                var var63: AnimManager = fx._animManager;
                if (!var63.destroyed && var63.stack.length > 0) {
                    var63.stack[var63.stack.length - 1].speed = 0.25;
                }
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                fx._animManager.unsync();
                super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height, "TumulusCandle");
            case "floorJunk/candleB":
                fx = super.addLightFX("fxCandleB");
                var fxPivot2: SpritePivot = fx.pivot;
                fxPivot2.centerFactorX = 0.0;
                fxPivot2.centerFactorY = 1.0;
                fxPivot2.usingFactor = true;
                fxPivot2.isUndefined = false;
                fx.updateTile();
                fx.x = px + 1.0;
                fx.y = py;
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                var var109: AnimManager = fx._animManager;
                if (!var109.destroyed && var109.stack.length > 0) {
                    var109.stack[var109.stack.length - 1].speed = 0.25;
                }
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                fx._animManager.unsync();
                super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height, "TumulusCandle");
            case "floorJunk/pillar":
                if (deckEntry.id > 1) {
                    fx = super.addLightFX("fxCandlePillar_" + deckEntry.id);
                    var fxPivot3: SpritePivot;
                    fxPivot3 = fx.pivot;
                    fxPivot3.centerFactorX = 0.0;
                    fxPivot3.centerFactorY = 1.0;
                    fxPivot3.usingFactor = true;
                    fxPivot3.isUndefined = false;
                    fx.updateTile();
                    fx.x = px + 1.0;
                    fx.y = py;
                    if (fx._animManager == null) {
                        fx._animManager = new AnimManager(fx);
                        if (fx.batch != null) {
                            fx.batch.hasUpdate = true;
                        }
                        if (fx.onAnimManAlloc != null) {
                            fx.onAnimManAlloc(fx._animManager);
                        }
                    }
                    var var170: AnimManager;
                    var170 = fx._animManager;
                    if (!var170.destroyed && var170.stack.length > 0) {
                        var170.stack[var170.stack.length - 1].speed = 0.25;
                    }
                    super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height, "TumulusCandle");
                    super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height / 3.0, "TumulusCandle");
                }
            case "floorJunk/vault":
                if (deckEntry.id == 0) {
                    fx = super.addLightFX("fxCandleVault");
                    var fxPivot4: SpritePivot;
                    fxPivot4 = fx.pivot;
                    fxPivot4.centerFactorX = 0.0;
                    fxPivot4.centerFactorY = 1.0;
                    fxPivot4.usingFactor = true;
                    fxPivot4.isUndefined = false;
                    fx.updateTile();
                    fx.x = px;
                    fx.y = py;
                    if (fx._animManager == null) {
                        fx._animManager = new AnimManager(fx);
                        if (fx.batch != null) {
                            fx.batch.hasUpdate = true;
                        }
                        if (fx.onAnimManAlloc != null) {
                            fx.onAnimManAlloc(fx._animManager);
                        }
                    }
                    var var229: AnimManager;
                    var229 = fx._animManager;
                    if (!var229.destroyed && var229.stack.length > 0) {
                        var229.stack[var229.stack.length - 1].speed = 0.25;
                    }
                    super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height, "TumulusCandle");
                    super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height / 2.0, "TumulusCandle");
                }
        }
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        super.renderFrontCorner(type, cx, cy, wid, hei, stonePF);
    }

    public override function renderParallax(infos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, parallaxName: String): Void {
        if (!(infos.name != "TU_Godrays" && parallaxName != "TU_Godrays")) {
            if (infos.visible) {
                this.level.scroller.addChildAt(this.godrayLayer, Const.DP_BACKGROUND);
                this.addGodRays(-17.0, -67.0, 17.0, 150.0, infos);
            }
        } else {
            if (!(infos.name != "TU_FrontClouds" && parallaxName != "TU_FrontClouds")) {
                if (infos.visible) {
                    var atlas: SpriteLib;
                    atlas = this.level.slib;
                    if (atlas.pages.length > 1) {
                        throw "Cannot access tile when there is multiple pages";
                    }
                    var t: h2d.Tile;
                    t = atlas.pages[0];
                    var p: ParallaxGroup;
                    p = super.createParallaxGroup(t, Const.DP_FOREGROUND, infos.scrollX, infos.scrollY);
                    p.blendMode = h2d.BlendMode.Add;
                    if (infos.color != null) {
                        var pColor: h3d.Vector;
                        pColor = p.color;
                        var var79: Int;
                        var79 = -16777216 | cast(infos.color, Int);
                        pColor.x = (var79 >> 16 & 255) / 255.0;
                        pColor.y = (var79 >> 8 & 255) / 255.0;
                        pColor.z = (var79 & 255) / 255.0;
                        pColor.w = (var79 >>> 24) / 255.0;
                    }
                    if (infos.props.alpha != null) {
                        var propsAlpha: Null<Float>;
                        propsAlpha = infos.props.alpha;
                        p.alpha = cast(propsAlpha, Float);
                    }
                    var cloudTile: h2d.Tile;
                    cloudTile = this.level.slib.getTile("bg/cloud0", 0.5, 0.5);
                    var lmapBounds: h2d.col.Bounds;
                    var bounds: h2d.col.Bounds;
                    lmapBounds = this.lmap.bounds;
                    var var98: Float;
                    var98 = lmapBounds.xMax - lmapBounds.xMin;
                    var lmapBounds2: h2d.col.Bounds;
                    lmapBounds2 = this.lmap.bounds;
                    var var101: Float;
                    var101 = lmapBounds2.yMax - lmapBounds2.yMin;
                    bounds = new h2d.col.Bounds();
                    bounds.xMin = 0.0;
                    bounds.yMin = 0.0;
                    bounds.xMax = var98;
                    bounds.yMax = var101;
                    var highDensity: Float;
                    highDensity = cast(infos.props.topDensity, Float) / 10.0;
                    var midDensity: Float;
                    midDensity = cast(infos.props.midDensity, Float) / 10.0;
                    var highNClouds: Int;
                    highNClouds = Std.int((bounds.xMax - bounds.xMin) / 24.0 * ((bounds.yMax - bounds.yMin) / 24.0) / 3.0 * highDensity);
                    var midNClouds: Int;
                    midNClouds = Std.int((bounds.xMax - bounds.xMin) / 24.0 * ((bounds.yMax - bounds.yMin) / 24.0) / 3.0 * midDensity);
                    var highPoints: Array<h2d.col.Point>;
                    highPoints = cast tool.VoronoiExt.genPoints(this.rng, Const.VORONOI_EPSILON, 0.0, 0.0, bounds.xMax - bounds.xMin, (bounds.yMax - bounds.yMin) / 3.0, highNClouds);
                    var highDiag: h2d.col.Voronoi.Diagram;
                    highDiag = this.voronoi.compute(highPoints, bounds);
                    highDiag = tool.VoronoiExt.relax(this.voronoi, highDiag, bounds);
                    highDiag = tool.VoronoiExt.relax(this.voronoi, highDiag, bounds);
                    highDiag = tool.VoronoiExt.relax(this.voronoi, highDiag, bounds);
                    highDiag = tool.VoronoiExt.relax(this.voronoi, highDiag, bounds);
                    highDiag = tool.VoronoiExt.relax(this.voronoi, highDiag, bounds);
                    highDiag = tool.VoronoiExt.relax(this.voronoi, highDiag, bounds);
                    var lowPoints: Array<h2d.col.Point>;
                    lowPoints = cast tool.VoronoiExt.genPoints(this.rng, Const.VORONOI_EPSILON, 0.0, (bounds.yMax - bounds.yMin) / 3.0, bounds.xMax - bounds.xMin, 2.0 * (bounds.yMax - bounds.yMin) / 3.0, midNClouds);
                    var lowDiag: h2d.col.Voronoi.Diagram;
                    lowDiag = this.voronoi.compute(lowPoints, bounds);
                    lowDiag = tool.VoronoiExt.relax(this.voronoi, lowDiag, bounds);
                    lowDiag = tool.VoronoiExt.relax(this.voronoi, lowDiag, bounds);
                    lowDiag = tool.VoronoiExt.relax(this.voronoi, lowDiag, bounds);
                    lowDiag = tool.VoronoiExt.relax(this.voronoi, lowDiag, bounds);
                    lowDiag = tool.VoronoiExt.relax(this.voronoi, lowDiag, bounds);
                    lowDiag = tool.VoronoiExt.relax(this.voronoi, lowDiag, bounds);
                    for (point in highPoints) {
                        p.parallaxAdd(point.x, point.y, cloudTile);
                    }
                    for (point in lowPoints) {
                        p.parallaxAdd(point.x, point.y, cloudTile);
                    }
                }
            } else {
                if (this.lmap == null || this.lmap.rooms[0] == null || this.lmap.rooms[0].genData.specificBiome == null || this.lmap.rooms[0].genData.specificBiome != "TumulusInt" || !cast(infos.props.disableInZDoor, Bool)) {
                    super.renderParallax(infos, parallaxName);
                }
            }
        }
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        var rRGroup: Int = r.rGroup;
        switch (rRGroup) {
            case 85:
                if (r.rTemplate == "TU_SwordArena") {
                    this.decorateTumulusSide(r, 0, Std.int(r.wid / 2.0));
                    this.decorateTumulusSide(r, Std.int(r.wid / 2.0), r.wid);
                }
            case 86, 87:
                this.decorateTumulusSide(r, 0, r.wid);
            case 88:
                this.displayTumulusBottom(r);
            case 89, 90:
                this.decorateTumulusSide(r, 0, Std.int(r.wid / 2.0));
                this.decorateTumulusSide(r, Std.int(r.wid / 2.0), r.wid);
        }
        var rRTemplate: String = r.rTemplate;
        var cx: Int;
        var cy: Int;
        switch (rRTemplate) {
            case "FlyingSword":
                var rWid: Int = r.wid;
                for (x in 0...rWid) {
                    var rHei: Int;
                    rHei = r.hei;
                    for (y in 0...rHei) {
                        cx = r.x + x;
                        cy = r.y + y;
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        var var81: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
                        var var24: Bool;
                        if (var81 & 512 != 0) {
                            var lmap3: LevelMap;
                            lmap3 = this.lmap;
                            var var97: Int = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                            var24 = var97 & 2 == 0;
                        } else {
                            var24 = false;
                        }
                        if (var24 && Math.random() < 0.5) {
                            this.addTumulusCandle((cx + 0.5) * 24.0, (cy + 1) * 24, null);
                            var lmap4: LevelMap;
                            lmap4 = this.lmap;
                            var var120: Int;
                            var120 = cx + cy * lmap4.wid;
                            var decoGrid2: Array<Int>;
                            decoGrid2 = lmap4.decoGrid;
                            var varrmw0: Int;
                            varrmw0 = decoGrid2[var120];
                            decoGrid2[var120] = varrmw0 | 4;
                        }
                    }
                }
            case "TU_BasicEntrance":
                var ms: Array<Marker> = r.getMarkersOfType("CustomDeco");
                var var133: Int = 0;
                while (true) {
                    if (var133 >= ms.length) {
                        break;
                    }
                    var m: Marker;
                    m = ms[var133];
                    var133++;
                    if (m.customId == "golgoth") {
                        cx = r.x + m.cx;
                        cy = r.y + m.cy;
                        super.addTile(this.groupBackWalls, "GOLGOTH", cx, cy + 1, cast 0, cast 0, 0.5, cast 1, 2, null, null, null, null, null);
                    }
                }
        }
    }

    public function decorateTumulusSide(room: Room, startX: Int, endX: Int): Void {
        var rectToFillWithDirtExt: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> = this.findDirtExtRectangleCandidate(room, startX, endX);
        rectToFillWithDirtExt = this.prepareDirtExtRectangle(rectToFillWithDirtExt);
        this.renderDirtExtRectangle(rectToFillWithDirtExt);
        this.displayTumulusBottom(room);
    }

    public function displayLittleTumulus(): Void {
        var self: Tumulus = this;
        var roomAt: Room;
        var cx: Int;
        var cy: Int;
        var ncolSelector: Selector = new Selector(8, 8, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        var rects1: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var19 in rects) {
            if (var19.wid > 1) {
                rects1.push(var19);
            }
        }
        var var49: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var53 in rects1) {
            roomAt = self.lmap.getRoomAt(var53.x, var53.y);
            if (roomAt != null && roomAt.rGroup == 94) {
                var49.push(var53);
            }
        }
        rects = var49;
        for (r in rects) {
            cx = r.x + Std.int(r.wid / 2.0);
            cy = r.y + r.hei;
            super.addTile(this.groupOutsideBackWalls, "tumulusExt", cx, cy, cast 0, cast 0, 0.5, cast 1, 2, null, null, null, null, null);
        }
    }

    public function findDirtExtRectangleCandidate(room: Room, startX: Int, endX: Int): Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> {
        var type: CornerType;
        var result: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> = ([] : Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>);
        var cx:Int; var cy:Int;
        for (ry in 1...(room.hei - 1)) {
            for (rx in startX + 1...(endX - 1)) {
                cx = rx + room.x;
                cy = ry + room.y;
                var lmap2: LevelMap = this.lmap;
                var var19: Bool = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.collisions[cx + cy * lmap2.wid] & 225 == 1 : true);
                if (var19) {
                    continue;
                }
                var lmap3: LevelMap = this.lmap;
                var var85: Int = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                if (var85 & 8 != 0) {
                    continue;
                }
                var lmap4: LevelMap = this.lmap;
                var rpPos = cx - 1;
                var var109: Bool = (rpPos >= 0 && rpPos < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.collisions[rpPos + cy * lmap4.wid] & 225 == 1 : true);
                var var27: Bool;
                if (!var109) {
                    var lmap5: LevelMap = this.lmap;
                    var rpPos = cx - 1;
                    var var120: Int = (rpPos >= 0 && rpPos < lmap5.wid && cy >= 0 && cy < lmap5.hei ? lmap5.decoGrid[rpPos + cy * lmap5.wid] : 0);
                    var27 = var120 & 131072 != 0;
                } else {
                    var27 = true;
                }
                var var30: Bool;
                if (!var27) {
                    var lmap8: LevelMap = this.lmap;
                    var rpPos = cx - 1;
                    var var139: Int = (rpPos >= 0 && rpPos < lmap8.wid && cy >= 0 && cy < lmap8.hei ? lmap8.decoGrid[rpPos + cy * lmap8.wid] : 0);
                    var30 = var139 & 256 != 0;
                } else {
                    var30 = true;
                }
                var var31: Bool;
                if (!var30) {
                    var lmap9: LevelMap = this.lmap;
                    var rpPos = cx - 1;
                    var31 = rpPos >= 0 && rpPos < lmap9.wid && cy >= 0 && cy < lmap9.hei && lmap9.collisions[rpPos + cy * lmap9.wid] & 64 != 0;
                } else {
                    var31 = true;
                }
                var var32: Bool;
                if (var31) {
                    var lmap10: LevelMap = this.lmap;
                    var rpPos = cy + 1;
                    if (cx >= 0 && cx < lmap10.wid && rpPos >= 0 && rpPos < lmap10.hei) {
                        var32 = lmap10.collisions[cx + (rpPos) * lmap10.wid] & 225 == 1;
                    } else {
                        var32 = true;
                    }
                } else {
                    var32 = false;
                }
                var var228: Bool;
                if (var32) {
                    var lmap11: LevelMap = this.lmap;
                    var var186: Int = cy + 1;
                    var var34: Bool;
                    if (cx >= 0 && cx < lmap11.wid && var186 >= 0 && var186 < lmap11.hei) {
                        if (lmap11.collisions[cx + var186 * lmap11.wid] & 8 != 0) {
                            if (lmap11.hasColl(cx, var186 + 1)) {
                                var rpAbove = var186 - 1;
                                var34 = cx >= 0 && cx < lmap11.wid && rpAbove >= 0 && rpAbove < lmap11.hei && lmap11.collisions[cx + rpAbove * lmap11.wid] & 512 != 0;
                            } else {
                                var34 = true;
                            }
                        } else {
                            var34 = false;
                        }
                    } else {
                        var34 = false;
                    }
                    var228 = !var34;
                } else {
                    var228 = false;
                }
                var var44: Int;
                var var33: Int;
                var var35: Int;
                if (var228) {
                    type = CornerType.BotLeft;
                } else {
                    var lmap12: LevelMap = this.lmap;
                    var rpPos = cx + 1;
                    var var249: Bool = (rpPos >= 0 && rpPos < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.collisions[rpPos + cy * lmap12.wid] & 225 == 1 : true);
                    var var267: Bool;
                    if (!var249) {
                        var lmap6: LevelMap = this.lmap;
                        var rpPos = cx + 1;
                        var267 = (rpPos >= 0 && rpPos < lmap6.wid && cy >= 0 && cy < lmap6.hei ? lmap6.decoGrid[rpPos + cy * lmap6.wid] : 0) & 131072 != 0;
                    } else {
                        var267 = true;
                    }
                    var var40: Bool;
                    if (!var267) {
                        var lmap13: LevelMap = this.lmap;
                        var rpPos = cx + 1;
                        var40 = (rpPos >= 0 && rpPos < lmap13.wid && cy >= 0 && cy < lmap13.hei ? lmap13.decoGrid[rpPos + cy * lmap13.wid] : 0) & 256 != 0;
                    } else {
                        var40 = true;
                    }
                    var var41: Bool;
                    if (!var40) {
                        var lmap14: LevelMap = this.lmap;
                        var rpPos = cx + 1;
                        var41 = rpPos >= 0 && rpPos < lmap14.wid && cy >= 0 && cy < lmap14.hei && lmap14.collisions[rpPos + cy * lmap14.wid] & 64 != 0;
                    } else {
                        var41 = true;
                    }
                    var var42: Bool;
                    if (var41) {
                        var lmap15: LevelMap = this.lmap;
                        var rpPos = cy + 1;
                        if (cx >= 0 && cx < lmap15.wid && rpPos >= 0 && rpPos < lmap15.hei) {
                            var42 = lmap15.collisions[cx + (rpPos) * lmap15.wid] & 225 == 1;
                        } else {
                            var42 = true;
                        }
                    } else {
                        var42 = false;
                    }
                    var var351: Bool;
                    if (var42) {
                        var lmap16: LevelMap = this.lmap;
                        var var324: Int = cy + 1;
                        var var43: Bool;
                        if (cx >= 0 && cx < lmap16.wid && var324 >= 0 && var324 < lmap16.hei) {
                            if (lmap16.collisions[cx + var324 * lmap16.wid] & 8 != 0) {
                                if (lmap16.hasColl(cx, var324 + 1)) {
                                    var rpAbove = var324 - 1;
                                    var43 = cx >= 0 && cx < lmap16.wid && rpAbove >= 0 && rpAbove < lmap16.hei && lmap16.collisions[cx + rpAbove * lmap16.wid] & 512 != 0;
                                } else {
                                    var43 = true;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = false;
                        }
                        var351 = !var43;
                    } else {
                        var351 = false;
                    }
                    if (var351) {
                        type = CornerType.BotRight;
                    } else { continue; }
                }
                var dx: Int = 0;
                var dy: Int = 0;
                switch (type) {
                    case BotRight:
                        dx = -1;
                        dy = -1;
                    case BotLeft:
                        dx = 1;
                        dy = -1;
                    default:
                }
                var currentWidth: Int = 0;
                var valid: Bool = true;
                while (valid && currentWidth < 7) {
                    currentWidth++;
                    var tx: Int = cx + currentWidth * dx;
                    var lmap17: LevelMap = this.lmap;
                    var var361: Bool;
                    if (tx >= 0 && tx < lmap17.wid && cy >= 0 && cy < lmap17.hei) {
                        var361 = lmap17.collisions[tx + cy*lmap17.wid] & 225 == 1;
                    } else {
                        var361 = true;
                    }
                    var var365: Bool;
                    if (!var361) {
                        var lmap18: LevelMap = this.lmap;
                        var var33 = cy - dy;
                        if (tx >= 0 && tx < lmap18.wid && var33 >= 0 && var33 < lmap18.hei) {
                            var365 = lmap18.collisions[tx + var33*lmap18.wid] & 225 == 1;
                        } else {
                            var365 = true;
                        }
                        valid = var365;
                    } else {
                        var365 = false;
                        valid = var365;
                    }
                    if (!var365) {
                        currentWidth--;
                    }
                }
                var currentHeight: Int = 0;
                var valid = true;
                while (valid && currentHeight < 12) {
                    currentHeight++;
                    var ty: Int = cy + currentHeight * dy;
                    var lmap19: LevelMap = this.lmap;
                    var var370: Bool;
                    if (cx >= 0 && cx < lmap19.wid && ty >= 0 && ty < lmap19.hei) {
                        var370 = lmap19.collisions[cx + ty*lmap19.wid] & 225 == 1;
                    } else {
                        var370 = true;
                    }
                    var var394:Bool;
                    if (var370) {
                        var lmap20: LevelMap = this.lmap;
                        if (cx >= 0 && cx < lmap20.wid && ty >= 0 && ty < lmap20.hei) {
                            if (lmap20.collisions[cx + ty * lmap20.wid] & 8 != 0) {
                                if (lmap20.hasColl(cx, ty + 1)) {
                                    var rpAbove = ty - 1;
                                    var394 = cx >= 0 && cx < lmap20.wid && rpAbove >= 0 && rpAbove < lmap20.hei && lmap20.collisions[cx + rpAbove * lmap20.wid] & 512 != 0;
                                } else {
                                    var394 = true;
                                }
                            } else {
                                var394 = false;
                            }
                        } else {
                            var394 = false;
                        }
                    } else {
                        var394 = true;
                    }
                    if (var394) {
                        var lmap21: LevelMap = this.lmap;
                        var var408: Bool;
                        var rpPos = cx - dx;
                        if (rpPos >= 0 && rpPos < lmap21.wid && ty >= 0 && ty < lmap21.hei) {
                            var408 = lmap21.collisions[rpPos + ty*lmap21.wid] & 225 == 1;
                        } else {
                            var408 = true;
                        }
                        var var414: Bool;
                        if (!var408) {
                            var lmap7: LevelMap = this.lmap;
                            var var44 = cx - dx;
                            var414 = (var44 >= 0 && var44 < lmap7.wid && ty >= 0 && ty < lmap7.hei ? lmap7.decoGrid[var44 + ty * lmap7.wid] : 0) & 131072 != 0;
                        } else {
                            var414 = true;
                        }
                        var var421: Bool;
                        if (!var414) {
                            var lmap22: LevelMap = this.lmap;
                            var var44 = cx - dx;
                            var421 = (var44 >= 0 && var44 < lmap22.wid && ty >= 0 && ty < lmap22.hei ? lmap22.decoGrid[var44 + ty * lmap22.wid] : 0) & 256 != 0;
                        } else {
                            var421 = true;
                        }
                        if (!var421) {
                            var lmap23: LevelMap = this.lmap;
                            var var44 = cx - dx;
                            valid = var44 >= 0 && var44 < lmap23.wid && ty >= 0 && ty < lmap23.hei && lmap23.collisions[var44 + ty * lmap23.wid] & 64 != 0;
                        } else {
                            valid = true;
                        }
                    } else {
                        valid = false;
                    }
                    if (!valid) {
                        currentHeight--;
                    }
                }
                if (currentHeight < 1) {
                    continue;
                }
                switch (type) {
                    case BotRight:
                        result.push({ rectangle: new Rectangle(cx - currentWidth, cy - currentHeight, currentWidth + 1, currentHeight + 1), cornerType: type, type: DirtExtRectangleType.None });
                    case BotLeft:
                        result.push({ rectangle: new Rectangle(cx, cy - currentHeight, currentWidth + 1, currentHeight + 1), cornerType: type, type: DirtExtRectangleType.None });
                    default:
                }
            }
        }
        return result;
    }

    public function prepareDirtExtRectangle(rectCandidates: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>): Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> {
        if (rectCandidates.length <= 0) {
            return rectCandidates;
        }
        var topExtCornerRect: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> = ([] : Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>);
        var bottomIntCornerRect: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> = ([] : Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>);
        var horizontalDirtExtRect: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> = ([] : Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>);
        var lastRectCandidate: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; } = rectCandidates[rectCandidates.length - 1];
        lastRectCandidate.type = DirtExtRectangleType.TumulusBottom;
        var newTopRect: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; } = { rectangle: new Rectangle(lastRectCandidate.rectangle.x, lastRectCandidate.rectangle.y - 2, 2, 2), cornerType: lastRectCandidate.cornerType, type: DirtExtRectangleType.ExtCorner };
        if (lastRectCandidate.cornerType == CornerType.BotRight) {
            newTopRect.rectangle.x = lastRectCandidate.rectangle.x + lastRectCandidate.rectangle.wid - 2;
            if (lastRectCandidate.rectangle.wid > 6) {
                lastRectCandidate.rectangle.x += lastRectCandidate.rectangle.wid - 6;
            }
        }
        topExtCornerRect.push(newTopRect);
        for (i in 0...rectCandidates.length - 1) {
            var dirtExtRect: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; } = rectCandidates[i];
            var dirtExtRectRectangle: Rectangle = dirtExtRect.rectangle;
            var rect: Rectangle = dirtExtRectRectangle;
            dirtExtRect.type = DirtExtRectangleType.Vertical;
            if (dirtExtRectRectangle.wid > 2) {
                var horizontalWid: Int = dirtExtRectRectangle.wid - 2;
                var newHorizontalRect: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; } = { rectangle: new Rectangle(0, 0, rect.wid - 2, 2), cornerType: dirtExtRect.cornerType, type: DirtExtRectangleType.Horizontal };
                if (dirtExtRect.cornerType == CornerType.BotRight) {
                    newHorizontalRect.rectangle.x = rect.x;
                    rect.x += horizontalWid;
                } else {
                    newHorizontalRect.rectangle.x = rect.x + 2;
                }
                rect.wid = 2;
                newHorizontalRect.rectangle.y = rect.y + rect.hei - 2 - 1;
                horizontalDirtExtRect.push(newHorizontalRect);
            }
            if (rect.hei > 2) {
                rect.hei = rect.hei - 2;
            }
            bottomIntCornerRect.push({ rectangle: new Rectangle(rect.x, rect.y + rect.hei, rect.wid, 2), cornerType: dirtExtRect.cornerType, type: DirtExtRectangleType.IntCorner });
            if (i != 0) {
                topExtCornerRect.push({ rectangle: new Rectangle(rect.x, rect.y - 2, rect.wid, 2), cornerType: dirtExtRect.cornerType, type: DirtExtRectangleType.ExtCorner });
            } else {
                var horizontalOffset: Int = (dirtExtRect.cornerType == CornerType.BotLeft ? 5 : 0);
                topExtCornerRect.push({ rectangle: new Rectangle(rect.x - horizontalOffset, rect.y - 5, rect.wid + 5, 5), cornerType: dirtExtRect.cornerType, type: DirtExtRectangleType.TumulusTopCorner });
                if (dirtExtRect.cornerType == CornerType.BotRight) {
                    this.startingRectTopOutlineTumulus.push(new Rectangle(rect.x - horizontalOffset + 7, rect.y - 5, 1, 5));
                }
            }
            if (dirtExtRect.cornerType == CornerType.BotRight) {
                dirtExtRect.rectangle.x--;
            }
        }
        for (rect1 in topExtCornerRect) {
            rectCandidates.push(rect1);
        }
        for (rect1 in bottomIntCornerRect) {
            rectCandidates.push(rect1);
        }
        for (rect1 in horizontalDirtExtRect) {
            rectCandidates.push(rect1);
        }
        return rectCandidates;
    }

    public function renderDirtExtRectangle(rectCanditates: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>): Void {
        var type: CornerType;
        var rect: Rectangle;
        var flipMode: TileFlipMode;
        var var4: Int;
        var candidate: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; } = null;
        for (candidate in rectCanditates) {
            type = candidate.cornerType;
            rect = candidate.rectangle;
            if (type == CornerType.BotLeft) {
                flipMode = TileFlipMode.FlipX;
            } else {
                flipMode = TileFlipMode.None;
            }
            var4 = Type.enumIndex(candidate.type);
            var rectX: Int;
            var rectY: Int;
            switch (var4) {
                case 0:
                    rectX = rect.x;
                    rectY = rect.y;
                    super.addTile(this.groupOutsideBackWalls, "dirtExtHorizontal" + rect.wid, rectX, rectY, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                case 1:
                    rectX = rect.x;
                    rectY = rect.y;
                    super.addTile(this.groupOutsideBackWalls, "dirtExtVertical" + rect.hei, rectX, rectY, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                case 2:
                    rectX = rect.x;
                    rectY = rect.y;
                    super.addTile(this.groupOutsideBackWalls, "dirtExtIntCorner", rectX, rectY, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                case 3:
                    rectX = rect.x;
                    rectY = rect.y;
                    super.addTile(this.groupOutsideBackWalls, "dirtExtExtcorner", rectX, rectY, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                case 4:
                    rectX = rect.x;
                    rectY = rect.y;
                    super.addTile(this.groupOutsideBackWalls, "dirtExtBase", rectX, rectY, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                case 5:
                    rectX = rect.x;
                    rectY = rect.y;
                    super.addTile(this.groupOutsideBackWalls, "dirtExtTopCorner", rectX, rectY, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
            }
        }
    }

    public function displayTumulusBottom(room: Room): Void {
        if (room.rGroup == 88) {
            super.addTile(this.groupFrontWalls, "tumulusBottomMid", room.x, room.y + room.hei - 1, 0.0, 0.0, 0.0, 0.0, 268435456, null, null, null, null, null);
        } else {
            var cx: Int;
            var flipMode: TileFlipMode;
            var px: Float;
            if (cast(room.genData.shouldBeFlipped, Bool)) {
                cx = room.x + room.wid - 1;
                flipMode = TileFlipMode.FlipX;
                px = 1.0;
            } else {
                cx = room.x;
                flipMode = TileFlipMode.None;
                px = 0.0;
            }
            var cy: Int = 0;
            var var53: Int = room.hei - 1;
            for (i in 0...var53) {
                var ry: Int;
                ry = room.hei - 1 - i;
                ry += room.y;
                cy = ry;
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var59: Int;
                var59 = (cast(room.genData.shouldBeFlipped, Bool) ? -1 : 1);
                var var60: Int;
                var60 = cx + var59;
                var var67: Int = (cx + var59 >= 0 && cx + var59 < lmap2.wid && ry >= 0 && ry < lmap2.hei ? lmap2.decoGrid[var60 + ry * lmap2.wid] : 0);
                if (var67 & 4194304 != 0) {
                    break;
                }
            }
            if (cast(room.genData.shouldBeFlipped, Bool)) {
                cx++;
            }
            var roomRGroup: Int = room.rGroup;
            var spriteName: String;
            switch (roomRGroup) {
                case 85:
                    if (room.rTemplate == "TU_SwordArena") {
                        cx++;
                        spriteName = "tumulusBottom33";
                    } else {
                        spriteName = "todo";
                    }
                case 86, 87:
                    spriteName = "tumulusBottomCorner";
                case 89:
                    cx++;
                    spriteName = (room.wid > 28 ? "tumulusBottom20" : "tumulusBottom16");
                case 90:
                    cx++;
                    spriteName = "tumulusBottom33";
                default:
                    spriteName = "todo";
            }
            super.addTile(this.groupFrontWalls, spriteName, cx, cy, 0.0, 0.0, px, 0.0, 268435456, null, null, flipMode, null, null);
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        var hero: en.Hero = this.level.game.hero;
        var shouldDisplayDust: Bool = false;
        var shouldDisplayWindAndLeaves: Bool = true;
        if (hero != null) {
            var levelMap: LevelMap = this.level.map;
            shouldDisplayDust = (hero.cx >= 0 && hero.cx < levelMap.wid && hero.cy >= 0 && hero.cy < levelMap.hei ? levelMap.decoGrid[hero.cx + hero.cy * levelMap.wid] : 0) & 8 == 0;
            var room: Room = this.level.map.getRoomAt(hero.cx, hero.cy);
            if (room != null && room.isInZBranch()) {
                shouldDisplayWindAndLeaves = false;
            }
        }
        this.level.fx.biomeTumulus(this.rainLayerSb, this.windLayerSb, cast(this.lmap.biome.waterLight == null ? Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25) : this.lmap.biome.waterLight, Int), this.lmap.hei * 24, shouldDisplayDust, shouldDisplayWindAndLeaves);
    }

    public function addHangedDeadBody(cx: Int, cy: Int): Void {
        (new en.deco.HangedDeadBody(this.level, (cx + 0.5) * 24.0, cy * 24)).init();
    }

    public override function reloadRenderConf(): Void {
        super.reloadRenderConf();
        if (this.cloudGroups != null) {
            for (cb in this.cloudGroups) {
                var cbColor: h3d.Vector;
                cbColor = cb.color;
                var cloudColor2: h3d.Vector;
                cloudColor2 = this.cloudColor;
                cbColor.x = cloudColor2.x;
                cbColor.y = cloudColor2.y;
                cbColor.z = cloudColor2.z;
                cbColor.w = cloudColor2.w;
            }
        }
    }

    public static function __anon_33419(infos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, __cx1: ParallaxEmitter, __cx2: Float, __cx3: Tumulus): Void {
        __cx3.level.fx.godRays(__cx3.godrayLayerSb, __cx1, cast(infos.color, Int), __cx2);
    }
}

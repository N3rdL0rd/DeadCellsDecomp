// This file has been completely decompiled.
package level.disp;

import level.JunkMode;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.ScrollerMovementDirection;
import level.disp.DirtExtRectangleType;
import level.BiomeDisp;
import libs.heaps.HParticle.Emitter;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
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

class Tumulus extends BiomeDisp {
    public var biome: String;
    public var glowShader: GlowKey;
    public var groupAlpha: StaticGeometryGroup;
    public var groupOutsideBackWalls: StaticGeometryGroup;
    public var cloudGroups: Array<ParallaxGroup>;
    public var godrayLayer: h2d.Object;
    public var godrayLayerSb: HSpriteBatch;
    public var rainLayer: h2d.Object;
    public var rainLayerSb: HSpriteBatch;
    public var windLayer: h2d.Object;
    public var windLayerSb: HSpriteBatch;
    public var sbNormalProps: HSpriteBatch;
    public var startingRectTopOutlineTumulus: Array<Rectangle>;

    public function new(p: pr.Level, m: LevelMap, biome: String) {
        this.startingRectTopOutlineTumulus = ([] : Array<Rectangle>);
        super(p, m, Data.level.byId.get("Tumulus").parallax);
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
        this.godrayLayer = new h2d.Object(null);
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.godrayLayerSb = new HSpriteBatch(assetsFx3.pages[0], this.godrayLayer);
        this.godrayLayerSb.blendMode = h2d.BlendMode.Add;
        this.godrayLayerSb.hasRotationScale = true;
        this.rainLayer = new h2d.Object(null);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.rainLayerSb = new HSpriteBatch(assetsFx.pages[0], this.rainLayer);
        this.rainLayerSb.blendMode = h2d.BlendMode.Add;
        this.rainLayerSb.hasRotationScale = true;
        this.level.scroller.addChildAt(this.rainLayer, Const.DP_ROOM_WALLS_BG);
        var fxLevelWind: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelWind);
        this.windLayer = new h2d.Object(null);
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
        var godrayLayer: h2d.Object = this.godrayLayer;
        if (godrayLayer != null && godrayLayer.parent != null) {
            godrayLayer.parent.removeChild(godrayLayer);
        }
        var rainLayer: h2d.Object = this.rainLayer;
        if (rainLayer != null && rainLayer.parent != null) {
            rainLayer.parent.removeChild(rainLayer);
        }
        var sbNormalPropsChildren: Array<h2d.Object> = cast this.sbNormalProps.children;
        var length: Int = sbNormalPropsChildren.length;
        for (i in 0...length) {
            var e: h2d.Object;
            e = sbNormalPropsChildren[i];
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        var sbNormalProps: HSpriteBatch = this.sbNormalProps;
        if (sbNormalProps != null && sbNormalProps.parent != null) {
            sbNormalProps.parent.removeChild(sbNormalProps);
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
        var tfog: h3d.mat.Texture = hxd.Res.rgbCloud.toTexture();
        tfog.set_wrap(h3d.mat.Data.Wrap.Repeat);
        var cloudShader: Foggy = new Foggy(tfog);
        cloudShader.speed = 0.033;
        cloudShader.contrib = 0.75;
        cloudShader.mode = 2;
        cloudShader.alpha = 1.0;
        var p: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 1.0, 1.0);
        p.blendMode = h2d.BlendMode.Add;
        var pColor: h3d.Vector = p.color;
        var cloudColor: h3d.Vector = this.cloudColor;
        pColor.x = cloudColor.x;
        pColor.y = cloudColor.y;
        pColor.z = cloudColor.z;
        pColor.w = cloudColor.w;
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

    public function addGodRays(x: Float, y: Float, wid: Float, hei: Float, infos: Data.Level_parallax): ParallaxEmitter {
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
                    var value2 = "dirtExtTopHorizontal" + sample;
                    super.addTile(groupOutsideBackWalls2, value2, cxOrigin, cyOrigin, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                    cxOrigin+=sample;
                }
            } }
        {     var ncolSelector: Selector = new Selector(512, 2105864, Compare.Equal, 0, null);
            var rects2: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Horizontal);
            for(rect in rects2){
                this.createRainDropEmitter(rect, true);
            } }
        { var ncolSelector = new Selector(65536, 274792456, Compare.Equal, 0, null);
            var rects2: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
            for(rect in rects2){
                var lmap=this.lmap;var x=rect.x+1;var y=rect.y;
                var left:Bool;
                if(((x>=0 && x<lmap.wid && y>=0 && y<lmap.hei ? lmap.decoGrid[x+y*lmap.wid] : 0)&128)==0) {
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
        {     var ncolSelector: Selector = new Selector(512, 2099722, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
            var rects2 = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Horizontal);
            var horizontalOffset: Int = 0;
            var flipMode = TileFlipMode.None;
            for(rect in rects2){var grassDistribution:Array<Int>; grassDistribution=this.cutValueInSmallParts(rect.wid,3); for(value in grassDistribution){
                    var rng4: Rand = this.rng;
                    var seed2: Float = rng4.seed;
                    var seed: Float = (seed2 * 16807.0) % 2147483647.0;
                    rng4.seed = seed;
                    if(((Std.int(seed)&1073741823)%10007)/10007.0>0.5){
                        flipMode = TileFlipMode.FlipX;
                    } else {
                        flipMode = TileFlipMode.None;
                    }
                    var groupOutsideBackWalls3: StaticGeometryGroup = this.groupOutsideBackWalls;
                    var value3 = "grass" + value;
                    super.addTile(groupOutsideBackWalls3, value3, rect.x+horizontalOffset, rect.y, 0.0, 1.0, 0.0, 1.0, 0, 0, null, flipMode, null, null); horizontalOffset+=value;
                }
                horizontalOffset=0;
            } }
        {     var ncolSelector: Selector = new Selector(4194304, 272650250, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
            var rects2 = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Horizontal);
            var rects=rects2.filter(function(obj) return obj.wid>4);
            for(rect in rects){
                var lmap6=this.lmap;var x=rect.x; var y=rect.y-2;
                var flag:Bool;
                if(x>=0 && x<lmap6.wid && y>=0 && y<lmap6.hei){
                    flag=(lmap6.collisions[x+y*lmap6.wid]&1)!=0;
                } else {
                    flag = true;
                }
                if (flag) {
                    continue;
                }
                this.displayPlatformBottom(rect);
            } }
        { var ncolSelector = new Selector(8, 26, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
            var rects2 = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
            var bigRects=rects2.filter(function(r) return r.wid>9 && r.hei>4);
            var midRects=rects2.filter(function(r) return r.wid>4 && r.hei>4);
            midRects=midRects.filter(function(r) return r.wid<10);
            var smallRects=rects2.filter(function(r) return r.wid>2 && r.hei>4);
            var smallRects2=smallRects.filter(function(r) return r.wid<5);
            this.disposeAlcove(bigRects, "alcove10", 10);
            this.disposeAlcove(midRects, "alcove5", 5);
            this.disposeAlcove(smallRects2, "alcove3", 3); }
        { for(r in this.lmap.rooms){
                var ms: Array<Marker> = r.getMarkersOfType("CustomDeco");
                for (m in ms) {
                    if (m.customId == "column") {
                        var cx:Int; cx=r.x+m.cx; var cy:Int; cy=r.y+m.cy;var numberOfMid=Std.int((m.height-4)/2.0);
                        var groupBackWallProps2: StaticGeometryGroup = this.groupBackWallProps;
                        super.addTile(groupBackWallProps2, "colonneTop", cx, cy, 0.0, 0.0, 0.0, 0.0, 262144, 0, null, TileFlipMode.None, null, null);
                        var numberOfMid2: Int = numberOfMid;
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
        var compare: Compare;
        var n: Null<Int>;
        var rectangles: Array<Rectangle>;
        var n2: Int;
        var rectangle: Rectangle;
        var n3: Int;
        var n4: Int;
        var rand: Rand;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        var n5: Int;
        var n6: Int;
        var frame: Int;
        var groupBackWalls: StaticGeometryGroup;
        var ref: hl.Ref<Int>;
        var bytes: hl.Bytes;
        var value8: String;
        var n7: Int;
        var value9: Null<Float>;
        var value10: Null<Float>;
        var value11: Null<Float>;
        var value12: Null<Float>;
        var n8: Null<Int>;
        var n9: Null<Int>;
        var addTile: h2d.Tile;
        var ref2: hl.Ref<Int>;
        var bytes2: hl.Bytes;
        var value13: String;
        var n10: Int;
        var beGlow: HSpriteBE;
        var value14: Float;
        var value15: Float;
        var ref3: hl.Ref<Int>;
        var bytes3: hl.Bytes;
        var value16: String;
        var n11: Int;
        var beRay: HSpriteBE;
        var value17: Float;
        var value18: Float;
        var value19: Float;
        var value20: Float;
        { var r: Rectangle;
            if (this.lmap == null || this.lmap.rooms[0] == null || this.lmap.rooms[0].genData.specificBiome == null || this.lmap.rooms[0].genData.specificBiome != "TumulusInt") {
                var ncolSelector = new Selector(8, 268697626, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
                var rects = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Horizontal);
                rects=rects.filter(function(obj) return obj.hei>3 && obj.wid>3);
                var flipMode=TileFlipMode.None;
                for(r in rects){var rng=this.rng;var s=(rng.seed*16807.0)%2147483647.0; rng.seed=s; var frame=(Std.int(s)&1073741823)%4;
                    if(r.wid>5 && r.hei>5){
                        var groupBackWalls = this.groupBackWalls;
                        var value8 = "ouverture" + frame;
                        var addTile = super.addTile(groupBackWalls, value8, r.x, r.y, 0.0, 0.0, 0.0, 0.0, 786448, 262144, null, flipMode, null, null);
                        if (addTile != null) {
                            var value13 = "tmOuvertureGlow" + frame;
                            var beGlow=super.addFX(value13,r.x,r.y,0.0,0.0); beGlow.x=r.x*24; beGlow.y=r.y*24; beGlow.a=0.25;
                            var value16 = "tmOuvertureRay" + frame;
                            var beRay=super.addFX(value16,r.x,r.x,0.0,0.0); beRay.x=r.x*24; beRay.y=r.y*24; beRay.a=0.15;
                            super.addDecoLight((r.x+5.5)*24.0,(r.y+5.5)*24.0,"TumulusCandle");
                        }
                    }
                }
            } }
        var ncolSelector = new Selector(4194304, 272650250, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
        var rects = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Horizontal);
        for(rect in rects){
            for (i in 0...rect.wid) {
                var rng5: Rand = this.rng;
                var seed3: Float = rng5.seed;
                var seed4: Float = (seed3 * 16807.0) % 2147483647.0;
                rng5.seed = seed4;
                if(((Std.int(seed4)&1073741823)%10007)/10007.0>0.9){
                    var y2 = rect.y;
                    var groundY: Int = this.lmap.getGroundY(rect.x + i, y2);
                    var dy: Int = groundY - y2;
                    if (dy < 4) {
                        continue;
                    }
                    var rectX3: Int = rect.x;
                    var cx: Int = rectX3 + i;
                    var rectY3: Int = rect.y;
                    this.addHangedDeadBody(cx, rectY3 + 2);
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
            var rng: Rand = this.rng;
            var prevIntegerDeckCount: Int = integerDeck.length - 1;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            lastPickedInteger = integerDeck[((Std.int(seed) & 1073741823) : Int) % ((prevIntegerDeckCount + 1) : Int)];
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
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            var currentPart: Int = 1 + ((Std.int(seed) & 1073741823) : Int) % ((maxPart - 1 + 1) : Int);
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
                var lmap: LevelMap;
                lmap = this.lmap;
                var n: Int;
                n = r.x + cx;
                var n2: Int;
                n2 = r.y + r.hei - 1;
                var decoGrid: Int = (n >= 0 && n < lmap.wid && n2 >= 0 && n2 < lmap.hei ? lmap.decoGrid[n + n2 * lmap.wid] : 0);
                if (decoGrid & 512 == 0) {
                    isOnGround = false;
                    break;
                }
            }
            if (isOnGround) {
                var spriteOffset: Int;
                spriteOffset = 0;
                if (spriteWidth < r.wid) {
                    var rng: Rand;
                    rng = this.rng;
                    var diff: Int;
                    diff = r.wid - spriteWidth;
                    var seed: Float;
                    seed = (rng.seed * 16807.0) % 2147483647.0;
                    rng.seed = seed;
                    spriteOffset = ((Std.int(seed) & 1073741823) : Int) % ((diff + 1) : Int);
                }
                super.addTile(this.groupBackWallProps, spriteName, r.x + spriteOffset, r.y + r.hei, 0.0, cast 1, 0.0, cast 1, 262152, null, null, null, null, null);
            }
        }
    }

    public function addTumulusCandle(px: Float, py: Float, variant: String): Void {
        if (variant == null) {
            var variants: Array<String> = ["A", "B"];
            var rng: Rand = this.rng;
            var variantsLength: Int = variants.length;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            variant = variants[((Std.int(seed) & 1073741823) : Int) % variantsLength];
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
        var animManager: AnimManager = fx._animManager;
        if (!animManager.destroyed && animManager.stack.length > 0) {
            animManager.stack[animManager.stack.length - 1].speed = 0.25;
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
                var animManager: AnimManager = fx._animManager;
                if (!animManager.destroyed && animManager.stack.length > 0) {
                    animManager.stack[animManager.stack.length - 1].speed = 0.25;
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
                var animManager2: AnimManager = fx._animManager;
                if (!animManager2.destroyed && animManager2.stack.length > 0) {
                    animManager2.stack[animManager2.stack.length - 1].speed = 0.25;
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
                    var animManager3: AnimManager;
                    animManager3 = fx._animManager;
                    if (!animManager3.destroyed && animManager3.stack.length > 0) {
                        animManager3.stack[animManager3.stack.length - 1].speed = 0.25;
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
                    var animManager4: AnimManager;
                    animManager4 = fx._animManager;
                    if (!animManager4.destroyed && animManager4.stack.length > 0) {
                        animManager4.stack[animManager4.stack.length - 1].speed = 0.25;
                    }
                    super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height, "TumulusCandle");
                    super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height / 2.0, "TumulusCandle");
                }
        }
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        super.renderFrontCorner(type, cx, cy, wid, hei, stonePF);
    }

    public override function renderParallax(infos: Data.Level_parallax, parallaxName: String): Void {
        if (!(infos.name != Data.Level_parallaxKind.TU_Godrays && parallaxName != "TU_Godrays")) {
            if (infos.visible) {
                this.level.scroller.addChildAt(this.godrayLayer, Const.DP_BACKGROUND);
                this.addGodRays(-17.0, -67.0, 17.0, 150.0, infos);
            }
        } else {
            if (!(infos.name != Data.Level_parallaxKind.TU_FrontClouds && parallaxName != "TU_FrontClouds")) {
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
                        var n: Int;
                        n = -16777216 | cast(infos.color, Int);
                        pColor.x = (n >> 16 & 255) / 255.0;
                        pColor.y = (n >> 8 & 255) / 255.0;
                        pColor.z = (n & 255) / 255.0;
                        pColor.w = (n >>> 24) / 255.0;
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
                    var xMax: Float;
                    xMax = lmapBounds.xMax - lmapBounds.xMin;
                    var lmapBounds2: h2d.col.Bounds;
                    lmapBounds2 = this.lmap.bounds;
                    var yMax: Float;
                    yMax = lmapBounds2.yMax - lmapBounds2.yMin;
                    bounds = new h2d.col.Bounds();
                    bounds.xMin = 0.0;
                    bounds.yMin = 0.0;
                    bounds.xMax = xMax;
                    bounds.yMax = yMax;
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
                        var decoGrid3: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
                        var flag: Bool;
                        if (decoGrid3 & 512 != 0) {
                            var lmap3: LevelMap;
                            lmap3 = this.lmap;
                            var decoGrid4: Int = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                            flag = decoGrid4 & 2 == 0;
                        } else {
                            flag = false;
                        }
                        if (flag && Math.random() < 0.5) {
                            this.addTumulusCandle((cx + 0.5) * 24.0, (cy + 1) * 24, null);
                            var lmap4: LevelMap;
                            lmap4 = this.lmap;
                            var cellIdx: Int;
                            cellIdx = cx + cy * lmap4.wid;
                            var decoGrid: Array<Int>;
                            decoGrid = lmap4.decoGrid;
                            var varrmw: Int;
                            varrmw = decoGrid[cellIdx];
                            decoGrid[cellIdx] = varrmw | 4;
                        }
                    }
                }
            case "TU_BasicEntrance":
                var ms: Array<Marker> = r.getMarkersOfType("CustomDeco");
                var n2: Int = 0;
                while (true) {
                    if (n2 >= ms.length) {
                        break;
                    }
                    var m: Marker;
                    m = ms[n2];
                    n2++;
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
        var rects2: Array<Rectangle> = ([] : Array<Rectangle>);
        for (rect in rects) {
            if (rect.wid > 1) {
                rects2.push(rect);
            }
        }
        var rectangles: Array<Rectangle> = ([] : Array<Rectangle>);
        for (rect2 in rects2) {
            roomAt = self.lmap.getRoomAt(rect2.x, rect2.y);
            if (roomAt != null && roomAt.rGroup == 94) {
                rectangles.push(rect2);
            }
        }
        rects = rectangles;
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
                var flag: Bool = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.collisions[cx + cy * lmap2.wid] & 225 == 1 : true);
                if (flag) {
                    continue;
                }
                var lmap3: LevelMap = this.lmap;
                var decoGrid: Int = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                if (decoGrid & 8 != 0) {
                    continue;
                }
                var lmap4: LevelMap = this.lmap;
                var rpPos = cx - 1;
                var flag2: Bool = (rpPos >= 0 && rpPos < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.collisions[rpPos + cy * lmap4.wid] & 225 == 1 : true);
                var flag3: Bool;
                if (!flag2) {
                    var lmap5: LevelMap = this.lmap;
                    var rpPos = cx - 1;
                    var decoGrid2: Int = (rpPos >= 0 && rpPos < lmap5.wid && cy >= 0 && cy < lmap5.hei ? lmap5.decoGrid[rpPos + cy * lmap5.wid] : 0);
                    flag3 = decoGrid2 & 131072 != 0;
                } else {
                    flag3 = true;
                }
                var flag4: Bool;
                if (!flag3) {
                    var lmap8: LevelMap = this.lmap;
                    var rpPos = cx - 1;
                    var decoGrid3: Int = (rpPos >= 0 && rpPos < lmap8.wid && cy >= 0 && cy < lmap8.hei ? lmap8.decoGrid[rpPos + cy * lmap8.wid] : 0);
                    flag4 = decoGrid3 & 256 != 0;
                } else {
                    flag4 = true;
                }
                var flag5: Bool;
                if (!flag4) {
                    var lmap9: LevelMap = this.lmap;
                    var rpPos = cx - 1;
                    flag5 = rpPos >= 0 && rpPos < lmap9.wid && cy >= 0 && cy < lmap9.hei && lmap9.collisions[rpPos + cy * lmap9.wid] & 64 != 0;
                } else {
                    flag5 = true;
                }
                var flag6: Bool;
                if (flag5) {
                    var lmap10: LevelMap = this.lmap;
                    var rpPos = cy + 1;
                    if (cx >= 0 && cx < lmap10.wid && rpPos >= 0 && rpPos < lmap10.hei) {
                        flag6 = lmap10.collisions[cx + (rpPos) * lmap10.wid] & 225 == 1;
                    } else {
                        flag6 = true;
                    }
                } else {
                    flag6 = false;
                }
                var flag7: Bool;
                if (flag6) {
                    var lmap11: LevelMap = this.lmap;
                    var belowCy: Int = cy + 1;
                    var flag8: Bool;
                    if (cx >= 0 && cx < lmap11.wid && belowCy >= 0 && belowCy < lmap11.hei) {
                        if (lmap11.collisions[cx + belowCy * lmap11.wid] & 8 != 0) {
                            if (lmap11.hasColl(cx, belowCy + 1)) {
                                var rpAbove = belowCy - 1;
                                flag8 = cx >= 0 && cx < lmap11.wid && rpAbove >= 0 && rpAbove < lmap11.hei && lmap11.collisions[cx + rpAbove * lmap11.wid] & 512 != 0;
                            } else {
                                flag8 = true;
                            }
                        } else {
                            flag8 = false;
                        }
                    } else {
                        flag8 = false;
                    }
                    flag7 = !flag8;
                } else {
                    flag7 = false;
                }
                var value: Int;
                var value2: Int;
                var n2: Int;
                if (flag7) {
                    type = CornerType.BotLeft;
                } else {
                    var lmap12: LevelMap = this.lmap;
                    var rpPos = cx + 1;
                    var flag9: Bool = (rpPos >= 0 && rpPos < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.collisions[rpPos + cy * lmap12.wid] & 225 == 1 : true);
                    var flag10: Bool;
                    if (!flag9) {
                        var lmap6: LevelMap = this.lmap;
                        var rpPos = cx + 1;
                        flag10 = (rpPos >= 0 && rpPos < lmap6.wid && cy >= 0 && cy < lmap6.hei ? lmap6.decoGrid[rpPos + cy * lmap6.wid] : 0) & 131072 != 0;
                    } else {
                        flag10 = true;
                    }
                    var flag11: Bool;
                    if (!flag10) {
                        var lmap13: LevelMap = this.lmap;
                        var rpPos = cx + 1;
                        flag11 = (rpPos >= 0 && rpPos < lmap13.wid && cy >= 0 && cy < lmap13.hei ? lmap13.decoGrid[rpPos + cy * lmap13.wid] : 0) & 256 != 0;
                    } else {
                        flag11 = true;
                    }
                    var flag12: Bool;
                    if (!flag11) {
                        var lmap14: LevelMap = this.lmap;
                        var rpPos = cx + 1;
                        flag12 = rpPos >= 0 && rpPos < lmap14.wid && cy >= 0 && cy < lmap14.hei && lmap14.collisions[rpPos + cy * lmap14.wid] & 64 != 0;
                    } else {
                        flag12 = true;
                    }
                    var flag13: Bool;
                    if (flag12) {
                        var lmap15: LevelMap = this.lmap;
                        var rpPos = cy + 1;
                        if (cx >= 0 && cx < lmap15.wid && rpPos >= 0 && rpPos < lmap15.hei) {
                            flag13 = lmap15.collisions[cx + (rpPos) * lmap15.wid] & 225 == 1;
                        } else {
                            flag13 = true;
                        }
                    } else {
                        flag13 = false;
                    }
                    var flag14: Bool;
                    if (flag13) {
                        var lmap16: LevelMap = this.lmap;
                        var belowCy: Int = cy + 1;
                        var flag15: Bool;
                        if (cx >= 0 && cx < lmap16.wid && belowCy >= 0 && belowCy < lmap16.hei) {
                            if (lmap16.collisions[cx + belowCy * lmap16.wid] & 8 != 0) {
                                if (lmap16.hasColl(cx, belowCy + 1)) {
                                    var rpAbove = belowCy - 1;
                                    flag15 = cx >= 0 && cx < lmap16.wid && rpAbove >= 0 && rpAbove < lmap16.hei && lmap16.collisions[cx + rpAbove * lmap16.wid] & 512 != 0;
                                } else {
                                    flag15 = true;
                                }
                            } else {
                                flag15 = false;
                            }
                        } else {
                            flag15 = false;
                        }
                        flag14 = !flag15;
                    } else {
                        flag14 = false;
                    }
                    if (flag14) {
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
                    var flag16: Bool;
                    if (tx >= 0 && tx < lmap17.wid && cy >= 0 && cy < lmap17.hei) {
                        flag16 = lmap17.collisions[tx + cy*lmap17.wid] & 225 == 1;
                    } else {
                        flag16 = true;
                    }
                    var flag17: Bool;
                    if (!flag16) {
                        var lmap18: LevelMap = this.lmap;
                        var diff = cy - dy;
                        if (tx >= 0 && tx < lmap18.wid && diff >= 0 && diff < lmap18.hei) {
                            flag17 = lmap18.collisions[tx + diff*lmap18.wid] & 225 == 1;
                        } else {
                            flag17 = true;
                        }
                        valid = flag17;
                    } else {
                        flag17 = false;
                        valid = flag17;
                    }
                    if (!flag17) {
                        currentWidth--;
                    }
                }
                var currentHeight: Int = 0;
                var valid = true;
                while (valid && currentHeight < 12) {
                    currentHeight++;
                    var ty: Int = cy + currentHeight * dy;
                    var lmap19: LevelMap = this.lmap;
                    var flag18: Bool;
                    if (cx >= 0 && cx < lmap19.wid && ty >= 0 && ty < lmap19.hei) {
                        flag18 = lmap19.collisions[cx + ty*lmap19.wid] & 225 == 1;
                    } else {
                        flag18 = true;
                    }
                    var flag19:Bool;
                    if (flag18) {
                        var lmap20: LevelMap = this.lmap;
                        if (cx >= 0 && cx < lmap20.wid && ty >= 0 && ty < lmap20.hei) {
                            if (lmap20.collisions[cx + ty * lmap20.wid] & 8 != 0) {
                                if (lmap20.hasColl(cx, ty + 1)) {
                                    var rpAbove = ty - 1;
                                    flag19 = cx >= 0 && cx < lmap20.wid && rpAbove >= 0 && rpAbove < lmap20.hei && lmap20.collisions[cx + rpAbove * lmap20.wid] & 512 != 0;
                                } else {
                                    flag19 = true;
                                }
                            } else {
                                flag19 = false;
                            }
                        } else {
                            flag19 = false;
                        }
                    } else {
                        flag19 = true;
                    }
                    if (flag19) {
                        var lmap21: LevelMap = this.lmap;
                        var flag20: Bool;
                        var rpPos = cx - dx;
                        if (rpPos >= 0 && rpPos < lmap21.wid && ty >= 0 && ty < lmap21.hei) {
                            flag20 = lmap21.collisions[rpPos + ty*lmap21.wid] & 225 == 1;
                        } else {
                            flag20 = true;
                        }
                        var flag21: Bool;
                        if (!flag20) {
                            var lmap7: LevelMap = this.lmap;
                            var diff = cx - dx;
                            flag21 = (diff >= 0 && diff < lmap7.wid && ty >= 0 && ty < lmap7.hei ? lmap7.decoGrid[diff + ty * lmap7.wid] : 0) & 131072 != 0;
                        } else {
                            flag21 = true;
                        }
                        var flag22: Bool;
                        if (!flag21) {
                            var lmap22: LevelMap = this.lmap;
                            var diff = cx - dx;
                            flag22 = (diff >= 0 && diff < lmap22.wid && ty >= 0 && ty < lmap22.hei ? lmap22.decoGrid[diff + ty * lmap22.wid] : 0) & 256 != 0;
                        } else {
                            flag22 = true;
                        }
                        if (!flag22) {
                            var lmap23: LevelMap = this.lmap;
                            var diff = cx - dx;
                            valid = diff >= 0 && diff < lmap23.wid && ty >= 0 && ty < lmap23.hei && lmap23.collisions[diff + ty * lmap23.wid] & 64 != 0;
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
        for (rect in topExtCornerRect) {
            rectCandidates.push(rect);
        }
        for (rect in bottomIntCornerRect) {
            rectCandidates.push(rect);
        }
        for (rect in horizontalDirtExtRect) {
            rectCandidates.push(rect);
        }
        return rectCandidates;
    }

    public function renderDirtExtRectangle(rectCanditates: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>): Void {
        var type: CornerType;
        var rect: Rectangle;
        var flipMode: TileFlipMode;
        var enumIndex: Int;
        var candidate: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; } = null;
        for (candidate in rectCanditates) {
            type = candidate.cornerType;
            rect = candidate.rectangle;
            if (type == CornerType.BotLeft) {
                flipMode = TileFlipMode.FlipX;
            } else {
                flipMode = TileFlipMode.None;
            }
            enumIndex = Type.enumIndex(candidate.type);
            var rectX: Int;
            var rectY: Int;
            switch (enumIndex) {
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
            var prevRoomHei: Int = room.hei - 1;
            for (i in 0...prevRoomHei) {
                var ry: Int;
                ry = room.hei - 1 - i;
                ry += room.y;
                cy = ry;
                var lmap: LevelMap;
                lmap = this.lmap;
                var n2: Int;
                n2 = (cast(room.genData.shouldBeFlipped, Bool) ? -1 : 1);
                var n3: Int;
                n3 = cx + n2;
                var decoGrid: Int = (cx + n2 >= 0 && cx + n2 < lmap.wid && ry >= 0 && ry < lmap.hei ? lmap.decoGrid[n3 + ry * lmap.wid] : 0);
                if (decoGrid & 4194304 != 0) {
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
                var cloudColor: h3d.Vector;
                cloudColor = this.cloudColor;
                cbColor.x = cloudColor.x;
                cbColor.y = cloudColor.y;
                cbColor.z = cloudColor.z;
                cbColor.w = cloudColor.w;
            }
        }
    }
}

// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoZone;
import level.DynamicBiomeDisp;
import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.ScrollerMovementDirection;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.HParticle.Emitter;
import libs.MLib;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.heaps.slib.TileFlipMode;
import libs.misc.Color;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.tilemap.Compare;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.SplitMode;
import light.PointLight;
import light.TopFx;
import shader.GlowKey;
import shader.NormalMap;
import shader.RedirectToDisplace;

class Cliff extends DynamicBiomeDisp {
    public var biome: String;
    public var biome_outside: String;
    public var glowShader: GlowKey;
    public var ladderGlowShader: GlowKey;
    public var groupAlpha: StaticGeometryGroup;
    public var groupAdd: StaticGeometryGroup;
    public var groupMainAlpha: StaticGeometryGroup;
    public var sbFxBack: HSpriteBatch;
    public var sbDisplaceBack: HSpriteBatch;
    public var sbAddWalls: HSpriteBatch;
    public var rainLayer: h2d.Object;
    public var rainLayerSb: HSpriteBatch;
    public var placedBrokenCuves: Array<{ var curIntensity: Float; var fxAsset: h2d.Tile; var id: Int; var light: PointLight; var px: Float; var py: Float; }>;
    public var thunderSoundsDeck: Array<hxd.res.Sound>;
    public var cliffXperY: Array<Float>;
    public var insideAmbiantChannel: hxd.snd.Channel;
    public var outsideAmbiantChannel: hxd.snd.Channel;
    public var placedScroller: Array<{ var cx: Int; var cy: Int; }>;
    public var minScrollerDistCase: Float;
    public var lightningParallaxes: Array<{ var curAlpha: Float; var isBackgroundLayer: Bool; var parallaxes: Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>; }>;
    public var lightningFxInf: Array<{ var inf: Rows.LevelParallaxRow; var spriteBatch: HSpriteBatch; }>;
    public var frontLightningParallaxes: Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>;
    public var frontLightningFxInf: { var inf: Rows.LevelParallaxRow; var spriteBatch: HSpriteBatch; };
    public var lightningFlashPower: Float;
    public var countLightningFlash: Int;
    public var countParallaxFlash: Array<Int>;
    public var water: h2d.col.Bounds;
    public var mainY: Float;
    public var frontY: Float;
    public var horizonY: Float;
    public var sbWaterFx: HSpriteBatch;

    public function new(p: pr.Level, map: LevelMap, biome: String, biome_outside: String) {
        this.countParallaxFlash = [];
        this.countLightningFlash = 0;
        this.lightningFlashPower = 0.0;
        this.frontLightningParallaxes = ([] : Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>);
        this.minScrollerDistCase = (cast 15 : Float) * (cast 15 : Float);
        this.placedScroller = ([] : Array<{ var cx: Int; var cy: Int; }>);
        this.biome = biome;
        this.biome_outside = biome_outside;
        var blendConf: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; } = { blendLights: false, blendCamDust: true, blendCamFog: true, blendAmbientFog: true, blendAmbient: true, blendGroundSmoke: true, blendShadows: false };
        super(p, map, biome, biome_outside, blendConf, (cast Data.level.byId.get("Cliff") : Rows.LevelRow2).parallax);
        this.groupAdd = new StaticGeometryGroup([this.level.slib], null);
        this.groupAdd.setBlendMode(h2d.BlendMode.Add);
        super.addGroupToScroller(this.groupAdd, Const.DP_ROOM_BACK);
        super.moveGroupInScroller(this.groupAdd, ScrollerMovementDirection.Under);
        this.groupAlpha = new StaticGeometryGroup([this.level.slib], null);
        this.groupAlpha.setBlendMode(h2d.BlendMode.Alpha);
        super.addGroupToScroller(this.groupAlpha, Const.DP_ROOM_BACK);
        super.moveGroupInScroller(this.groupAlpha, ScrollerMovementDirection.Under);
        super.moveGroupInScroller(this.groupBackProps, ScrollerMovementDirection.Under);
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: cast(this.lmap.infos.props.propsInnerGlow, Int), outer: this.lmap.infos.props.propsInnerGlow }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        this.glowShader = new GlowKey(colorsData);
        this.groupBackProps.addShader(this.glowShader);
        this.groupMainAlpha = new StaticGeometryGroup([this.level.slib], null);
        this.groupMainAlpha.setBlendMode(h2d.BlendMode.Alpha);
        super.addGroupToScroller(this.groupMainAlpha, Const.DP_ROOM_BACK);
        super.moveGroupInScroller(this.groupBackProps, ScrollerMovementDirection.Under);
        var assetsFxDisplace: SpriteLib = Assets.fxDisplace;
        if (assetsFxDisplace.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbDisplaceBack = new HSpriteBatch(assetsFxDisplace.pages[0], null);
        this.sbDisplaceBack.smooth = true;
        this.sbDisplaceBack.hasRotationScale = true;
        (cast this.sbDisplaceBack.addShader(new RedirectToDisplace()) : RedirectToDisplace);
        this.level.scroller.addChildAt(this.sbDisplaceBack, Const.DP_ROOM_BACK);
        this.level.scroller.under(this.sbDisplaceBack);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbFxBack = new HSpriteBatch(assetsFx.pages[0], null);
        this.sbFxBack.hasRotationScale = true;
        this.level.scroller.addChildAt(this.sbFxBack, Const.DP_ROOM_BACK);
        this.level.scroller.under(this.sbFxBack);
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbAddWalls = new HSpriteBatch(fxLevelCandle.pages[0], null);
        this.sbAddWalls.blendMode = h2d.BlendMode.Add;
        this.sbAddWalls.hasRotationScale = true;
        this.level.scroller.addChildAt(this.sbAddWalls, Const.DP_ROOM_WALLS_FX);
        this.rainLayer = new h2d.Object(null);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.rainLayerSb = new HSpriteBatch(assetsFx2.pages[0], this.rainLayer);
        this.rainLayerSb.blendMode = h2d.BlendMode.Add;
        this.rainLayerSb.hasRotationScale = true;
        this.level.scroller.addChildAt(this.rainLayer, Const.DP_ROOM_WALLS);
        this.level.scroller.under(this.rainLayer);
        var glowAnimationMask: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        var scale: Null<Float> = this.lmap.infos.props.glowTextureScale;
        colorsData = ([{ inner: cast(this.lmap.infos.props.propsOuterGlow, Int), outer: this.lmap.infos.props.propsOuterGlow, animationTextureMask: glowAnimationMask, animationSpeed: this.lmap.infos.props.glowTextureSpeed, animationScale: new h3d.Vector(cast(scale, Float) / glowAnimationMask.width, cast(scale, Float) / glowAnimationMask.height) }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        this.ladderGlowShader = new GlowKey(colorsData);
        this.groupGameplayProps.addShader(this.ladderGlowShader);
        this.customFxRunSmoke = (x, y, dir, c) -> this.level.fx.waterSmallHit(x, y, false);
        this.customFxLandSmoke = function(x: Float, y: Float, n: Int) {
        var trueN: Int;
        var value: Float = n / 10.0;
        if (value > 0.0) {
            var n2: Int = Std.int(value + 0.5);
            trueN = (n2 < value ? n2 + 1 : n2);
        } else {
            if (value < 0.0) {
                var n3: Int = Std.int(value - 0.5);
                trueN = (n3 < value ? n3 + 1 : n3);
            } else {
                trueN = 0;
            }
        }
        for (i in 0...trueN) {
            var spread: Float = (i + 1) * 5;
            this.level.fx.waterSmallHit(x + Math.random() * spread * (Std.random(2) * 2 - 1), y, false);
        }
    };
        var lightningFxInf: Array<{ var inf: Rows.LevelParallaxRow; var spriteBatch: HSpriteBatch; }> = ([] : Array<{ var inf: Rows.LevelParallaxRow; var spriteBatch: HSpriteBatch; }>);
        lightningFxInf[2] = (null : Dynamic);
        this.lightningFxInf = lightningFxInf;
        var lightningParallaxes: Array<{ var curAlpha: Float; var isBackgroundLayer: Bool; var parallaxes: Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>; }> = ([] : Array<{ var curAlpha: Float; var isBackgroundLayer: Bool; var parallaxes: Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>; }>);
        lightningParallaxes[3] = (null : Dynamic);
        this.lightningParallaxes = lightningParallaxes;
        this.thunderSoundsDeck = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        if (this.lmap.id == "T_Castle") {
            this.waterLayer = Const.DP_FOREGROUND_FX;
            var levelMap: LevelMap = this.level.map;
            var bounds: h2d.col.Bounds = new h2d.col.Bounds();
            var flag: Bool = true;
            for (room in levelMap.rooms) {
                for (marker in (cast room.markers : Array<Marker>)) {
                    if (marker.kind == "ReflectWater") {
                        var xMin: Int = room.x + marker.cx;
                        var yMin: Int = room.y + marker.cy;
                        if (flag || xMin < bounds.xMin) {
                            bounds.xMin = xMin;
                        }
                        if (flag || yMin < bounds.yMin) {
                            bounds.yMin = yMin;
                        }
                        if (flag || xMin + marker.width > bounds.xMax) {
                            bounds.xMax = xMin + marker.width;
                        }
                        if (flag || yMin + marker.height > bounds.yMax) {
                            bounds.yMax = yMin + marker.height;
                        }
                        flag = false;
                    }
                }
            }
            this.water = bounds;
            this.horizonY = this.water.yMin * 24.0;
            this.mainY = this.horizonY + 24.0 + 2.0;
            this.frontY = this.water.yMax * 24.0;
            var s: TopFx = new TopFx(null);
            this.level.scroller.addChildAt(s, Const.DP_ROOM_MAIN_FX);
            var assetsFx3: SpriteLib = Assets.fx;
            if (assetsFx3.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbWaterFx = new HSpriteBatch(assetsFx3.pages[0], s);
            this.sbWaterFx.hasRotationScale = true;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.groupAlpha.dispose();
        this.groupAdd.dispose();
        var sbFxBack: HSpriteBatch = this.sbFxBack;
        if (sbFxBack != null && sbFxBack.parent != null) {
            sbFxBack.parent.removeChild(sbFxBack);
        }
        var sbDisplaceBack: HSpriteBatch = this.sbDisplaceBack;
        if (sbDisplaceBack != null && sbDisplaceBack.parent != null) {
            sbDisplaceBack.parent.removeChild(sbDisplaceBack);
        }
        var sbAddWalls: HSpriteBatch = this.sbAddWalls;
        if (sbAddWalls != null && sbAddWalls.parent != null) {
            sbAddWalls.parent.removeChild(sbAddWalls);
        }
        var rainLayer: h2d.Object = this.rainLayer;
        if (rainLayer != null && rainLayer.parent != null) {
            rainLayer.parent.removeChild(rainLayer);
        }
        var rainLayerSb: HSpriteBatch = this.rainLayerSb;
        if (rainLayerSb != null && rainLayerSb.parent != null) {
            rainLayerSb.parent.removeChild(rainLayerSb);
        }
        if (this.frontLightningFxInf != null) {
            var frontLightningFxInfSpriteBatch: HSpriteBatch = this.frontLightningFxInf.spriteBatch;
            if (frontLightningFxInfSpriteBatch != null && frontLightningFxInfSpriteBatch.parent != null) {
                frontLightningFxInfSpriteBatch.parent.removeChild(frontLightningFxInfSpriteBatch);
            }
        }
        for (i in this.lightningFxInf) {
            if (i != null && i.spriteBatch != null) {
                var iSpriteBatch: HSpriteBatch;
                iSpriteBatch = i.spriteBatch;
                if (iSpriteBatch != null && iSpriteBatch.parent != null) {
                    iSpriteBatch.parent.removeChild(iSpriteBatch);
                }
            }
        }
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
    }

    public override function render(): Void {
        Boot.tryRender();
        this.lmap.initDecoFlags();
        Boot.tryRender();
        this.computeCliffXperY();
        super.render();
        var lightningParallaxesLength: Int = this.lightningParallaxes.length;
        for (i in 0...lightningParallaxesLength) {
            if (this.lightningParallaxes[i] == null) {
                this.lightningParallaxes[i] = { parallaxes: ([] : Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>), curAlpha: cast 0, isBackgroundLayer: i == 3 };
            }
            if (!this.lightningParallaxes[i].isBackgroundLayer) {
                continue;
            }
            this.countParallaxFlash[i] = 0;
        }
        if (Main.ME.options.lightFlashes) {
            var rng: Rand = this.rng;
            var n: Int = this.lightningParallaxes.length - 1;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            this.parallaxFlash(((Std.int(seed) & 1073741823) : Int) % ((n + 1) : Int));
        }
        if (this.lmap.id == "T_Castle") {
            this.level.lAudio.addAmbientLoop(tool.MusicManager.get("cave_loop", null), null);
        } else {
            this.insideAmbiantChannel = this.level.lAudio.addAmbientLoop(tool.MusicManager.get("cliff_ambiant_inside", null), 1.0);
            this.outsideAmbiantChannel = this.level.lAudio.addAmbientLoop(tool.MusicManager.get("cliff_ambiant_outside", null), 0.0);
        }
        if (this.lmap.id == "T_Castle" || this.lmap.id == "GardenerStage") {
            this.addWater();
            this.renderFrontRocks();
        }
    }

    public function computeCliffXperY(): Void {
        this.cliffXperY = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        var lmapHei: Int = this.lmap.hei;
        for (y in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (x in 0...lmapWid) {
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var decoGrid: Int = (x >= 0 && x < lmap3.wid && y >= 0 && y < lmap3.hei ? lmap3.decoGrid[x + y * lmap3.wid] : 0);
                var flag: Bool;
                if (decoGrid & 8 == 0) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var decoGrid2: Int = (x >= 0 && x < lmap2.wid && y >= 0 && y < lmap2.hei ? lmap2.decoGrid[x + y * lmap2.wid] : 0);
                    flag = decoGrid2 & 64 == 0;
                } else {
                    flag = false;
                }
                if (flag) {
                    this.cliffXperY.push(x);
                    break;
                }
            }
        }
        var i: Int = 0;
        while (i < 10) {
            i++;
            var cliffXperYLength: Int = this.cliffXperY.length;
            for (y in 1...cliffXperYLength) {
                this.cliffXperY[y] = (this.cliffXperY[y] + this.cliffXperY[y - 1] + this.cliffXperY[y + 1]) / 3.0;
            }
        }
    }

    public override function decorateLevel(): Void {
        var self=this;{    super.decorateLevel();
            var perlin: hxd.Perlin = new hxd.Perlin();
            var scale: Float = 0.8;
            var threshold: Float = 0.55;
            var flags: Int = 16777216;
            for (y in 0...this.lmap.hei>>1) {
                for (x in 0...this.lmap.wid >> 1) {
                    var cx = x << 1;
                    var cy: Int = y << 1;
                    var v:Float=1.0-Math.pow((this.lmap.blurredCols[cx+cy*this.lmap.wid]-0.5)*2.0,1.5);
                    if (v <= 0.1) {
                        continue;
                    }
                    var xmin={var map=this.lmap;if(cx>=0 && cx<map.wid && cy>=0 && cy<map.hei)map.collisions[cx+cy*map.wid]&225==1 else true;};var p0=xmin&&!{var map=this.lmap;if(cx>=0 && cx<map.wid && cy>=0 && cy<map.hei)map.collisions[cx+cy*map.wid]&64!=0 else false;};
                    var xmax=p0&&{var map=this.lmap;var xx=cx+1;if(xx>=0 && xx<map.wid && cy>=0 && cy<map.hei)map.collisions[xx+cy*map.wid]&225==1 else true;};var p1=xmax&&!{var map=this.lmap;var xx=cx+1;if(xx>=0 && xx<map.wid && cy>=0 && cy<map.hei)map.collisions[xx+cy*map.wid]&64!=0 else false;};
                    var ymin2=p1&&{var map=this.lmap;var yy=cy+1;if(cx>=0 && cx<map.wid && yy>=0 && yy<map.hei)map.collisions[cx+yy*map.wid]&225==1 else true;};var p2=ymin2&&!{var map=this.lmap;var yy=cy+1;if(cx>=0 && cx<map.wid && yy>=0 && yy<map.hei)map.collisions[cx+yy*map.wid]&64!=0 else false;};
                    var ymax=p2&&{var map=this.lmap;var xx=cx+1;var yy=cy+1;if(xx>=0 && xx<map.wid && yy>=0 && yy<map.hei)map.collisions[xx+yy*map.wid]&225==1 else true;};var p3=ymax&&!{var map=this.lmap;var xx=cx+1;var yy=cy+1;if(xx>=0 && xx<map.wid && yy>=0 && yy<map.hei)map.collisions[xx+yy*map.wid]&64!=0 else false;};
                    if(p3){var p=(perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.4;if(threshold<p){
                            var t: h2d.Tile = this.level.slib.getTileRandom("stoneStamp", cast 0, cast 0, this.rng.random, null);
                            super.addPixelTile(this.groupFrontWallProps, t, cx * 24, cy * 24, flags, flags, null, null, null, null);
                        }}
                }
            }}
        var selector: Selector = new Selector(8, 262170, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(selector, SplitMode.MinRects);
        for(r in rects){var z=new DecoZone(null,null,null,null);z.xmin=r.x;z.xmax=r.x+r.wid;z.ymin=r.y;z.ymax=r.y+r.hei;z.init(this.lmap);
            this.addScroller(z);
        }
        var selector2: Selector = new Selector(8, 311450, Compare.Equal, 0, null);
        var rects = this.lmap.parser.getCoveringRectangles(selector2, SplitMode.MinRects);
        var bigCuveWidth: Int = 4;
        var bigCuveHeight: Int = 9;
        var globalBigCuveId: Int = 0;
        var placedCuves: Array<{ var px: Float; var py: Float; }> = ([] : Array<{ var px: Float; var py: Float; }>);var scene=self;
        for(r in rects){
            if(r.wid<bigCuveWidth || r.hei<bigCuveHeight)continue;{
                var placementZones: Array<{ var cxMax: Int; var cxMin: Int; var roof: Bool; }>;
                placementZones = ([] : Array<{ var cxMax: Int; var cxMin: Int; var roof: Bool; }>);
                var rX2: Int = r.x;
                var lx: Int = rX2 + 1;
                var rx=r.x+r.wid-1;
                var curZone: { var cxMax: Int; var cxMin: Int; var roof: Bool; };
                curZone = null;
                for (cx in lx...rx) {
                    var lmap14: LevelMap = this.lmap;
                    var rY2: Int = r.y;
                    var n2: Int = rY2 - 1;
                    var flag: Bool;
                    if (cx >= 0 && cx < lmap14.wid && n2 >= 0 && n2 < lmap14.hei) {
                        flag = lmap14.collisions[cx + n2 * lmap14.wid] & 1 != 0;
                    } else {
                        flag = true;
                    }
                    var flag2: Bool;
                    if (flag) {
                        var lmap15: LevelMap = this.lmap;
                        var rY3: Int = r.y;
                        var n3: Int = rY3 - 1;
                        var decoGrid: Int;
                        if (cx >= 0 && cx < lmap15.wid && n3 >= 0 && n3 < lmap15.hei) {
                            decoGrid = lmap15.decoGrid[cx + n3 * lmap15.wid];
                        } else {
                            decoGrid = 0;
                        }
                        flag2 = decoGrid & 128 == 0;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        if (curZone == null) {
                            curZone = { cxMin: cx, cxMax: cx, roof: true };
                        } else {
                            curZone.cxMax = cx;
                        }
                    } else {
                        if (curZone != null && curZone.cxMax - curZone.cxMin >= 1) {
                            placementZones.push(curZone);
                        }
                        curZone = null;
                    }
                }
                if (curZone != null && curZone.cxMax - curZone.cxMin >= 1) {
                    placementZones.push(curZone);
                }
                curZone = null;
                for (cx in lx...rx) {
                    var lmap16: LevelMap = this.lmap;
                    var value2=r.y+r.hei-1;
                    var decoGrid2: Int;
                    if (cx >= 0 && cx < lmap16.wid && value2 >= 0 && value2 < lmap16.hei) {
                        decoGrid2 = lmap16.decoGrid[cx + value2 * lmap16.wid];
                    } else {
                        decoGrid2 = 0;
                    }
                    if (decoGrid2 & 512 != 0) {
                        if (curZone == null) {
                            curZone = { cxMin: cx, cxMax: cx, roof: false };
                        } else {
                            curZone.cxMax = cx;
                        }
                    } else {
                        if (curZone != null && curZone.cxMax - curZone.cxMin >= 1) {
                            placementZones.push(curZone);
                        }
                        curZone = null;
                    }
                }
                if (curZone != null && curZone.cxMax - curZone.cxMin >= 1) {
                    placementZones.push(curZone);
                }
                if (placementZones.length == 0) {
                    continue;
                }
                var picker: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast placementZones : Array<Dynamic>));
                for (i2 in 0...picker.elementsCount) {
                    if (!picker.all[i2].out) {
                        var all: tool.DecisionHelper.DecisionElement<Dynamic> = picker.all[i2];
                        var item3:{var cxMin:Int;var cxMax:Int;var roof:Bool;}=all.item;var cxMin2:Float=item3.cxMax-item3.cxMin;
                        var all2: tool.DecisionHelper.DecisionElement<Dynamic> = picker.all[i2];
                        all2.score += -(cxMin2 < 0.0 ? -cxMin2 : cxMin2);
                    }
                }
                for (i3 in 0...picker.elementsCount) {
                    if (!picker.all[i3].out) {
                        var all3: tool.DecisionHelper.DecisionElement<Dynamic> = picker.all[i3];
                        var all4: tool.DecisionHelper.DecisionElement<Dynamic> = picker.all[i3];
                        var item4:{var cxMin:Int;var cxMax:Int;var roof:Bool;}=all4.item;
                        item4;
                        var rng3: Rand = self.rng;
                        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = seed2;
                        all3.score += ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0;
                    }
                }
                var zone: { var cxMax: Int; var cxMin: Int; var roof: Bool; };
                zone = picker.getBest();
                var zoneCxMax: Int = zone.cxMax;
                var n4: Int = zoneCxMax + 1;
                var zoneCxMin: Int = zone.cxMin;
                var px: Float = (n4 + zoneCxMin) / 2.0 * 24.0;
                var py=(zone.roof?r.y-0.5:r.y+r.hei-bigCuveHeight)*24.0;
                var abort: Bool = false;
                for (c in placedCuves) {
                    var value7: Float = px - c.px;
                    var value8: Float = py - c.py;
                    var value4: Float = Math.sqrt(value7 * value7 + value8 * value8);
                    var value9:Float=(cast 20:Float)*24.0;
                    if (value9 >= value4) {
                        abort = true;
                    }
                }
                var spriteName: String = "cuves/" + (zone.roof ? "roof" : "wall") + "CuveBig";
                var broken: Bool;
                if (placedCuves.length >= Std.int(cast 3)) {
                    {                var rng4: Rand = this.rng;
                        var seed3: Float = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = seed3;
                        broken = ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
                    }
                } else {
                    broken = false;
                }
                if (broken) {
                    spriteName = spriteName + "Broken";
                }
                if (!abort) {
                    this.addCompositeTile(spriteName, px, py, null, null, null, 0.5, 0.0, 786432, null, null,function(xmin:Int,xmax:Int,ymin2:Int,ymax:Int,pxmin:Float,pxmax:Float,pymin:Float,pymax:Float):Void{        var xmid: Float = (xmax + xmin) / 2.0;
                        var ymid: Float = (ymax + ymin2) / 2.0;
                        var cxmid: Float = (pxmax + pxmin) / 2.0;
                        var cymid: Float = (pymax + pymin) / 2.0;
                        placedCuves.push({ px: px, py: py });
                        if (!broken) {
                            scene.addDecoLight(xmid * 24.0, ymid * 24.0, "CliffBigCuve");
                            var levelFx: Fx = scene.level.fx;
                            var ex:Null<Float>=null;var ey:Null<Float>=null;var tick:Null<Float>=null;var e: Emitter = new Emitter("bigCliffCuve", 60);
                            if (ex != null) {
                                e.x = cast(ex,Float);
                            }
                            if (ey != null) {
                                e.y = cast(ey,Float);
                            }
                            if (tick != null) {
                                e.tickS = cast(tick,Float);
                            }
                            e.padding = 100;
                            levelFx.emitters.push(e);
                            e.activeCond = () -> {
                                var value3: Float;
                                var hei: Float;
                                var viewport: Viewport = levelFx.viewport;
                                var x2: Float = e.x;
                                var y2: Float = e.y;
                                var padding: Int = e.padding;
                                if(viewport.x+(viewport.wid>>1)+padding<x2 || viewport.x-(viewport.wid>>1)-padding>x2+e.wid)return false;
                                if(viewport.y+(viewport.hei>>1)+padding<y2 || viewport.y-(viewport.hei>>1)-padding>y2+e.hei)return false;return true;};
                            var w:Null<Float>=null;var h:Null<Float>=null;e.x = xmid * 24.0;
                            e.y = ymid * 24.0;
                            if (w != null) {
                                e.wid = cast(w,Float);
                            }
                            if (h != null) {
                                e.hei = cast(h,Float);
                            }
                            if (h==null && w != null) {
                                e.hei = cast(w,Float);
                            }
                            e.wid=pxmax-pxmin;e.hei=pymax-pymin;
                            e.padding = 50;
                            var cuveId: Int = globalBigCuveId++;
                            var glassX: Int = (zone.roof ? 19 : 19);
                            var glassY: Int = (zone.roof ? 67 : 67);
                            var glassWid: Int = 64;
                            var glassHei: Int = 103;
                            scene.level.lAudio.addAmbientPoint((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_big_cuve_bubble.wav", hxd.res.Sound); }) : hxd.res.Sound), cxmid, cymid, 0.5);
                            e.onUpdate = () -> {
                                var flag3: Bool;
                                var cd2: Cooldown = scene.cd;
                                var n5: Int = 440401920 | (cuveId & 4194303);
                                var value: Float = 0.03 * scene.cd.baseFps;
                                if (cd2.fastCheck.exists(n5)) {
                                    flag3 = true;
                                } else {
                                    cd2._setF(n5, value, true, null);
                                    flag3 = false;
                                }
                                if (!flag3) {
                                    scene.level.fx.cliffCuveBubble(pxmin + glassX, pymin + glassY, glassWid, glassHei, true, scene.sbFxBack, scene.sbDisplaceBack);
                                }
                                return;
                            };
                        }});
                }
            }
        }
        var selector3: Selector = new Selector(4194304, 4198464, Compare.Equal, 0, null);
        var rects = this.lmap.parser.getCoveringRectangles(selector3, SplitMode.Horizontal);
        var zones: Array<DecoZone> = ([] : Array<DecoZone>);
        for (item in (cast rects:Array<Rectangle>)) {
            var decoZone: DecoZone = new DecoZone(null, null, null, null);
            var x2: Int = item.x;
            decoZone.xmin = x2;
            decoZone.xmax=item.x+item.wid;
            var y2: Int = item.y;
            decoZone.ymin = y2;
            decoZone.ymax = item.y + Std.int(cast 4);
            var lmap17: LevelMap = self.lmap;
            decoZone.init(lmap17);
            zones.push(decoZone);
        }
        var decoZones: Array<DecoZone> = ([] : Array<DecoZone>);
        for (item2 in (cast zones:Array<DecoZone>)) {
            if (item2.flags & 64 == 0 && item2.xmax - item2.xmin >= Std.int(cast 6) && item2.ymax - item2.ymin >= Std.int(cast 4)) {
                decoZones.push(item2);
            }
        }
        var zones2: Array<DecoZone> = decoZones;
        if (this.needToPlaceEnigma()) {
            var soluce: en.inter.zdoor.CliffRuneCombo = this.level.getCliffEnigmaAnswer();
            var tileName1: String = "roofFabric_rune" + (soluce == en.inter.zdoor.CliffRuneCombo.BC ? "2" : "1");
            var tileName2: String = "roofFabric_rune" + (soluce == en.inter.zdoor.CliffRuneCombo.AB ? "2" : "3");
            var zoneFlagHint1: DecoZone = this.rng.arraySplice(cast decoZones);
            var zoneFlagHint2: DecoZone = this.rng.arraySplice(cast decoZones);
            this.addFabric(zoneFlagHint1, false, tileName1);
            this.addFabric(zoneFlagHint2, false, tileName2);
        }
        for (z in zones2) {
            this.addFabric(z, false, null);
        }
        var selector = new Selector(4198400, 4198464, Compare.Equal, 0, null);
        var rects = this.lmap.parser.getCoveringRectangles(selector, SplitMode.Horizontal);
        for (r in rects) {
            var z: DecoZone = new DecoZone(null, null, null, null);
            var rX3: Int = r.x;
            z.xmin = rX3;
            z.xmax=r.x+r.wid;
            var rY5: Int = r.y;
            z.ymin = rY5;
            z.ymax = r.y + Std.int(cast 4);
            var lmap18: LevelMap = this.lmap;
            z.init(lmap18);
            if(z.flags & 64 !=0 || z.xmax-z.xmin<Std.int(cast 6)||z.ymax-z.ymin<Std.int(cast 4))continue;{
                this.addFabric(z, true, null);
            }
        }
        var globalCuveId: Int = 0;
        var placedLightedCuves: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
        var globalBrokenCuveId: Int = 0;
        this.placedBrokenCuves = ([] : Array<{ var curIntensity: Float; var fxAsset: h2d.Tile; var id: Int; var light: PointLight; var px: Float; var py: Float; }>);
        var nearBorderRatioMax: Float = 0.9;
        var minNbCuves: Int = Std.int(cast 2);
        var maxNbCuves: Int = Std.int(cast 7);
        var cuveWidth: Float = cast 80;
        var lightedCuvesDensity: Float = 0.4;
        for (pf in this.lmap.platforms) {
            var pfWid: Int = pf.wid;
            var value10: Float = ((pfWid : Int) - 2) * 24 / cuveWidth;
            var value11: Int;
            if (value10 >= 0.0) {
                value11 = Std.int(value10);
            } else {
                var value12: Int = Std.int(value10);
                value11 = (value10 == value12 ? value12 : value12 - 1);
            }
            var maxPossibleCuves: Int = (maxNbCuves < value11 ? maxNbCuves : value11);
            if (maxPossibleCuves < minNbCuves) {
                continue;
            }
            var possiblePlaces: Array<{ var cx: Int; var nbCuves: Int; }>;
            possiblePlaces = ([] : Array<{ var cx: Int; var nbCuves: Int; }>);
            var pfWalkY: Int = pf.walkY;
            var cy: Int = (pfWalkY : Int) - 4;
            for(cx in pf.left+1...pf.left+pf.wid-1-1){
                for (i in minNbCuves...maxPossibleCuves+1) {
                    var value13: Float = i * cuveWidth / 24.0;
                    var zoneWidth: Int;
                    if (value13 > 0.0) {
                        var n6: Int = Std.int(value13 + 0.5);
                        zoneWidth = (n6 < value13 ? n6 + 1 : n6);
                    } else {
                        if (value13 < 0.0) {
                            var n7: Int = Std.int(value13 - 0.5);
                            zoneWidth = (n7 < value13 ? n7 + 1 : n7);
                        } else {
                            zoneWidth = 0;
                        }
                    }
                    var z: DecoZone = new DecoZone(null, null, null, null);
                    z.xmin = cx;
                    var actualCx: Int = cx + zoneWidth;
                    z.xmax = actualCx;
                    z.ymin = cy;
                    var pfWalkY2: Int = pf.walkY;
                    z.ymax = pfWalkY2 + 1;
                    var lmap19: LevelMap = this.lmap;
                    z.init(lmap19);
                    var lmap20: LevelMap = this.lmap;
                    var room: Room = lmap20.getRoomAt(actualCx, cy);
                    if(actualCx >= pf.left + pf.wid - 1 || room == null || room.rType == "Entrance" || z.flags & 2932946 !=0 || nearBorderRatioMax<this.getNearBorderRatioAtPos(actualCx*24,cy*24))continue;{
                        possiblePlaces.push({ cx: cx, nbCuves: i });
                    }
                }
            }
            var chosenPlace: { var cx: Int; var nbCuves: Int; };
            chosenPlace = this.rng.arrayPick(cast possiblePlaces);
            if (chosenPlace == null) {
                continue;
            }
            var rng5: Rand = this.rng;
            var seed: Float = rng5.seed;
            var seed5: Float = (seed * 16807.0) % 2147483647.0;
            rng5.seed = seed5;
            var roundFn: ((Float) -> Int);
            roundFn = (((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 < 0.5 ? MLib.ceil : MLib.floor);
            var nbLightedExpected: Int = roundFn(chosenPlace.nbCuves * lightedCuvesDensity);
            var idealMobTier: Int = Const.getIdealMobTier(nbLightedExpected);
            nbLightedExpected = idealMobTier;
            var lighted:Array<Bool>=[];
            for (i in 0...chosenPlace.nbCuves) {
                lighted.push(i < nbLightedExpected);
            }
            var chosenPlaceCx: Int = chosenPlace.cx;
            var startPx: Float = chosenPlaceCx * 24 + cuveWidth / 2.0;
            for (i in 0...chosenPlace.nbCuves) {
                var px = startPx + i * cuveWidth;
                var py = (cy + 0.3) * 24.0;
                var cx = Std.int(px / 24.0);
                var lmap21: LevelMap = this.lmap;
                var flag4: Bool;
                if (cx >= 0 && cx < lmap21.wid && cy >= 0 && cy < lmap21.hei) {
                    flag4 = lmap21.collisions[cx + cy * lmap21.wid] & 1 != 0;
                } else {
                    flag4 = true;
                }
                var hasCeiling: Bool;
                if (flag4) {
                    var lmap22: LevelMap = this.lmap;
                    var decoGrid3: Int;
                    if (cx >= 0 && cx < lmap22.wid && cy >= 0 && cy < lmap22.hei) {
                        decoGrid3 = lmap22.decoGrid[cx + cy * lmap22.wid];
                    } else {
                        decoGrid3 = 0;
                    }
                    hasCeiling = decoGrid3 & 128 == 0;
                } else {
                    hasCeiling = false;
                }
                var taken:Null<Bool>=this.rng.arraySplice((cast lighted:Array<Dynamic>));var isBroken=!cast(taken,Bool);
                var prefix: String = (hasCeiling ? "roof" : "wall");
                var suffix: String = (!hasCeiling && isBroken ? "Broken" : "");
                this.addCompositeTile('cuves/${prefix}CuveSmall$suffix', px, py, null, null, null, 0.5, 0.0, 262144, null, null,function(xmin:Int,xmax:Int,ymin2:Int,ymax:Int,pxmin:Float,pxmax:Float,pymin:Float,pymax:Float):Void{        var cxmid: Float = (xmax + xmin) / 2.0;
                    var cymid: Float = (ymax + ymin2) / 2.0;
                    var xmid: Float = cxmid * 24.0;
                    var ymid: Float = cymid * 24.0;
                    if (!isBroken) {
                        placedLightedCuves.push({ x: cx, y: cy });
                        self.addDecoLight(xmid, ymid, "CliffCuve");
                        var levelFx: Fx = self.level.fx;
                        var ex:Null<Float>=null;var ey:Null<Float>=null;var tick:Null<Float>=null;var e: Emitter = new Emitter("smolCliffCuve", 60);
                        if (ex != null) {
                            e.x = cast(ex,Float);
                        }
                        if (ey != null) {
                            e.y = cast(ey,Float);
                        }
                        if (tick != null) {
                            e.tickS = cast(tick,Float);
                        }
                        e.padding = 100;
                        levelFx.emitters.push(e);
                        e.activeCond = () -> {
                            var value3: Float;
                            var hei: Float;
                            var viewport: Viewport = levelFx.viewport;
                            var x2: Float = e.x;
                            var y2: Float = e.y;
                            var padding: Int = e.padding;
                            if(viewport.x+(viewport.wid>>1)+padding<x2 || viewport.x-(viewport.wid>>1)-padding>x2+e.wid)return false;
                            if(viewport.y+(viewport.hei>>1)+padding<y2 || viewport.y-(viewport.hei>>1)-padding>y2+e.hei)return false;return true;};
                        var w:Null<Float>=null;var h:Null<Float>=null;e.x = xmid;
                        e.y = ymid;
                        if (w != null) {
                            e.wid = cast(w,Float);
                        }
                        if (h != null) {
                            e.hei = cast(h,Float);
                        }
                        if (h==null && w != null) {
                            e.hei = cast(w,Float);
                        }
                        e.wid=pxmax-pxmin;e.hei=pymax-pymin;
                        e.padding = 50;
                        var cuveId: Int = globalCuveId++;
                        var dimensions: Array<Float>;
                        if (hasCeiling) {
                            var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffCuveGlassDimension"));
                            if (info == null) {
                                dimensions = null;
                            } else {
                                dimensions = info.value0;
                            }
                        } else {
                            var info2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffCuveGlassDimension"));
                            if (info2 == null) {
                                dimensions = null;
                            } else {
                                dimensions = info2.value1;
                            }
                        }
                        var glassX: Float = dimensions[0];
                        var glassY: Float = dimensions[1];
                        var glassWid: Float = dimensions[2] - dimensions[0];
                        var glassHei: Float = dimensions[3] - dimensions[1];
                        self.level.lAudio.addAmbientPoint((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_small_cuve_bubble.wav", hxd.res.Sound); }) : hxd.res.Sound), xmid, ymid, 0.3);
                        e.onUpdate = () -> {
                            var flag3: Bool;
                            var cd2: Cooldown = self.cd;
                            var n5: Int = 444596224 | (cuveId & 4194303);
                            var value: Float = 0.03 * self.cd.baseFps;
                            if (cd2.fastCheck.exists(n5)) {
                                flag3 = true;
                            } else {
                                cd2._setF(n5, value, true, null);
                                flag3 = false;
                            }
                            if (!flag3) {
                                self.level.fx.cliffCuveBubble(pxmin + glassX, pymin + glassY, glassWid, glassHei, false, self.sbFxBack, self.sbDisplaceBack);
                            }
                            return;
                        };
                    }});
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        if (z.gFlags & 8 == 0 || z.flags & 16 != 0) {
            return;
        }
        this.addScroller(z);
        if (z.hasGround && z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5 && z.flags & 2359296 == 0) {
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
                this.addAlcoves(z);
            } else {
                this.addDesk(z);
            }
        }
    }

    public function addDesk(z: DecoZone): Void {
        var px: Float = (z.xmin + z.xmax) / 2.0 * 24.0;
        var py: Int = z.ymax * 24;
        super.addRandomPixelTile(this.groupBackWallProps, "autopsyDesk", px, py, 0.5, 1.0, 786432, null, (function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float): PointLight {
            this.lightPoints.push(new tool.CPoint(Std.int(px), py));
            var flameX: Float = pxmin + 97.0;
            var flameY: Float = pymax - 48.0;
            var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
            var sbAddWalls: HSpriteBatch = this.sbAddWalls;
            if (sbAddWalls.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                sbAddWalls.tile.setTexture(fxLevelCandle.pages[0].innerTex);
            }
            var light: HSpriteBE = new HSpriteBE(sbAddWalls, fxLevelCandle, "fxCliffCandle_0/fxCliffCandle_0", 0);
            var light_Pivot: SpritePivot = light.pivot;
            light_Pivot.centerFactorX = 0.0;
            light_Pivot.centerFactorY = 0.0;
            light_Pivot.usingFactor = true;
            light_Pivot.isUndefined = false;
            light.updateTile();
            if (light._animManager == null) {
                light._animManager = new AnimManager(light);
                if (light.batch != null) {
                    light.batch.hasUpdate = true;
                }
                if (light.onAnimManAlloc != null) {
                    light.onAnimManAlloc(light._animManager);
                }
            }
            light._animManager.play("fxCliffCandle_0/fxCliffCandle_0", 99999, null);
            this.lightFX.push(light);
            var light_Pivot2: SpritePivot = light.pivot;
            light_Pivot2.centerFactorX = 0.5;
            light_Pivot2.centerFactorY = 0.5;
            light_Pivot2.usingFactor = true;
            light_Pivot2.isUndefined = false;
            light.updateTile();
            light.x = flameX;
            light.y = flameY;
            if (light._animManager == null) {
                light._animManager = new AnimManager(light);
                if (light.batch != null) {
                    light.batch.hasUpdate = true;
                }
                if (light.onAnimManAlloc != null) {
                    light.onAnimManAlloc(light._animManager);
                }
            }
            var animManager: AnimManager = light._animManager;
            if (!animManager.destroyed && animManager.stack.length > 0) {
                animManager.stack[animManager.stack.length - 1].speed = 0.5;
            }
            light.a = 0.5;
            if (light._animManager == null) {
                light._animManager = new AnimManager(light);
                if (light.batch != null) {
                    light.batch.hasUpdate = true;
                }
                if (light.onAnimManAlloc != null) {
                    light.onAnimManAlloc(light._animManager);
                }
            }
            light._animManager.unsync();
            return this.addDecoLight(flameX, flameY, "CliffDeskCandle");
        }), null, null, null, null);
    }

    public function needToPlaceEnigma(): Bool {
        if (this.level.map.id == "Cliff") {
            if (this.lmap != null) {
                if (this.lmap.rooms[0] != null) {
                    if (!this.lmap.rooms[0].isInZBranch() && this.level.game != null && this.level.game.user != null) {
                        return !this.level.game.user.itemMeta.hasRevealedItem("BubbleShieldPower");
                    }
                } else {
                    if (this.level.game != null && this.level.game.user != null) {
                        return !this.level.game.user.itemMeta.hasRevealedItem("BubbleShieldPower");
                    }
                }
            } else {
                if (this.level.game != null && this.level.game.user != null) {
                    return !this.level.game.user.itemMeta.hasRevealedItem("BubbleShieldPower");
                }
            }
        }
        return false;
    }

    public function placeRuneFabric(tileName: String, px: Float, py: Float): Void {
        var levelSlib: SpriteLib = this.level.slib;
        var randFn: Null<Int->Int> = null;
        var parent: Null<h2d.Object> = null;
        var frameMin: Int = 0;
        if (tileName == null || frameMin < 0 || !levelSlib.groups.exists(tileName) || (levelSlib.groups.get(tileName) : LibGroup).frames.length <= frameMin) {
            throw "Unknown group " + tileName;
        }
        var currentGroup: LibGroup = (tileName == null ? levelSlib.currentGroup : levelSlib.groups.get(tileName));
        var pick: Int->Int = (randFn == null ? Std.random : randFn);
        var pick2: Null<Int> = pick(currentGroup.frames.length);
        var smooth: Null<Bool> = null;
        if (pick2 == null) {
            pick2 = 0;
        }
        var spriteFabric: HSprite = new HSprite(levelSlib, tileName, pick2, null);
        if (parent != null) {
            parent.addChild(spriteFabric);
        }
        var spriteFabricPivot: SpritePivot = spriteFabric.pivot;
        spriteFabricPivot.centerFactorX = 0.0;
        spriteFabricPivot.centerFactorY = 0.0;
        spriteFabricPivot.usingFactor = true;
        spriteFabricPivot.isUndefined = false;
        if (smooth != null) {
            spriteFabric.smooth = smooth;
        }
        this.level.scroller.addChildAt(spriteFabric, Const.DP_ROOM_MAIN_BACK);
        super.applyLayerConf(spriteFabric, "MainProps");
        var shaderNorm: NormalMap = new NormalMap(this.level.norm);
        (cast spriteFabric.addShader(shaderNorm) : NormalMap);
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        nativeArray[0] = cast { inner: 12278476, outer: (6036618 : Null<Int>), animationTextureMask: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture() };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        var glow: GlowKey = new GlowKey(colorsData);
        (cast spriteFabric.addShader(glow) : GlowKey);
        spriteFabric.x = px;
        spriteFabric.y = py;
    }

    public function addFabric(z: DecoZone, oneWay: Bool, hintFabricTileName: String): Void {
        var roofY: Float = (z.ymin - (oneWay ? 0.5 : 0.0)) * 24.0;
        var leftCornerTile: h2d.Tile = this.level.slib.getTileRandom("cornerFabric", 0.0, 0.0, this.rng.random, null);
        var value: Float = leftCornerTile.width / 24.0;
        var leftCornerCWid: Int;
        if (value > 0.0) {
            var n: Int = Std.int(value + 0.5);
            leftCornerCWid = (n < value ? n + 1 : n);
        } else {
            if (value < 0.0) {
                var n2: Int;
                n2 = Std.int(value - 0.5);
                leftCornerCWid = (n2 < value ? n2 + 1 : n2);
            } else {
                leftCornerCWid = 0;
            }
        }
        var flag: Bool;
        if (hintFabricTileName == null) {
            var lmap2: LevelMap = this.lmap;
            var n3: Int = z.xmin - 1;
            var zYmin: Int = z.ymin;
            if (n3 >= 0 && n3 < lmap2.wid && zYmin >= 0 && zYmin < lmap2.hei) {
                flag = lmap2.collisions[n3 + zYmin * lmap2.wid] & 1 != 0;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var lmap3: LevelMap = this.lmap;
            var n4: Int = z.xmin - 1;
            var n5: Int = z.ymin + 1;
            if (n4 >= 0 && n4 < lmap3.wid && n5 >= 0 && n5 < lmap3.hei) {
                flag2 = lmap3.collisions[n4 + n5 * lmap3.wid] & 1 != 0;
            } else {
                flag2 = true;
            }
        } else {
            flag2 = false;
        }
        var hasLeftCorner: Bool;
        if (flag2 && z.xmax - z.xmin >= leftCornerCWid) {
            var rng2: Rand = this.rng;
            var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed;
            hasLeftCorner = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < (cast 1);
        } else {
            hasLeftCorner = false;
        }
        var rightCornerTile: h2d.Tile = this.level.slib.getTileRandom("cornerFabric", 1.0, 0.0, this.rng.random, TileFlipMode.FlipX);
        var value2: Float = rightCornerTile.width / 24.0;
        var rightCornerCWid: Int;
        if (value2 > 0.0) {
            var n6: Int = Std.int(value2 + 0.5);
            rightCornerCWid = (n6 < value2 ? n6 + 1 : n6);
        } else {
            if (value2 < 0.0) {
                var n7: Int;
                n7 = Std.int(value2 - 0.5);
                rightCornerCWid = (n7 < value2 ? n7 + 1 : n7);
            } else {
                rightCornerCWid = 0;
            }
        }
        var hasColl: Bool;
        if (hintFabricTileName == null) {
            var lmap4: LevelMap = this.lmap;
            var zXmax: Int = z.xmax;
            var zYmin2: Int = z.ymin;
            hasColl = lmap4.hasColl(zXmax, zYmin2);
        } else {
            hasColl = false;
        }
        var hasColl2: Bool;
        if (hasColl) {
            var lmap5: LevelMap = this.lmap;
            var zXmax2: Int = z.xmax;
            var n8: Int = z.ymin + 1;
            hasColl2 = lmap5.hasColl(zXmax2, n8);
        } else {
            hasColl2 = false;
        }
        var hasRightCorner2: Bool;
        var hasRightCorner: Bool;
        if (hasColl2 && z.xmax - z.xmin >= rightCornerCWid) {
            var rng3: Rand = this.rng;
            var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = seed2;
            hasRightCorner2 = ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < (cast 1);
            hasRightCorner = hasRightCorner2;
        } else {
            hasRightCorner2 = false;
            hasRightCorner = false;
        }
        var rightCornerFirst2: Bool;
        var rightCornerFirst: Bool;
        if (hasRightCorner2) {
            if (hasLeftCorner) {
                var rng4: Rand;
                rng4 = this.rng;
                var seed3: Float;
                seed3 = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = seed3;
                rightCornerFirst2 = ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
                rightCornerFirst = rightCornerFirst2;
            } else {
                rightCornerFirst2 = true;
                rightCornerFirst = true;
            }
        } else {
            rightCornerFirst2 = false;
            rightCornerFirst = false;
        }
        if (rightCornerFirst2) {
            z.xmax -= rightCornerCWid;
        }
        if (hasLeftCorner && z.xmax - z.xmin >= leftCornerCWid && super.addPixelTile(this.groupMainProps, leftCornerTile, z.xmin * 24, roofY, null, null, null, null, null, null) != null) {
            z.xmin += leftCornerCWid;
        }
        if (hasRightCorner && z.xmax - z.xmin >= rightCornerCWid) {
            var cx: Int = z.xmax + (rightCornerFirst ? rightCornerCWid : 0);
            var t: h2d.Tile = super.addPixelTile(this.groupMainProps, rightCornerTile, cx * 24, roofY, null, null, null, null, null, null);
            if (t != null && !rightCornerFirst) {
                z.xmax -= rightCornerCWid;
            }
        }
        var size: Int = Std.int(cast 6);
        var nFabric: Int = Std.int((z.xmax - z.xmin) / size);
        if (nFabric == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("roofFabric", 0.5, 0.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nFabric * tile.width) / (nFabric + 1);
        var indexHint: Int;
        if (hintFabricTileName != null) {
            var rng5: Rand = this.rng;
            var seed4: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = seed4;
            indexHint = ((Std.int(seed4) & 1073741823) : Int) % ((nFabric - 1 + 1) : Int);
        } else {
            indexHint = -1;
        }
        for (i in 0...nFabric) {
            var tile: h2d.Tile;
            tile = this.level.slib.getTileRandom("roofFabric", 0.0, 0.0, this.rng.random, null);
            var value3: Float;
            value3 = z.xmin * 24;
            var tileWidth: Int;
            tileWidth = tile.width;
            var px: Int;
            px = Std.int(value3 + (margin + tile.width) * i);
            if (i == indexHint) {
                this.placeRuneFabric(hintFabricTileName, px, roofY);
            } else {
                super.addPixelTile(this.groupMainProps, tile, px, roofY, null, null, null, null, null, null);
            }
        }
    }

    public function addAlcoves(z: DecoZone): Void {
        var size: Int = 7;
        var nalcoves: Int = Std.int((z.xmax - z.xmin) / size);
        if (nalcoves == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nalcoves * tile.width) / (nalcoves + 1);
        var floorY: Int = z.ymax * 24;
        for (i in 0...nalcoves) {
            var levelSlib: SpriteLib = this.level.slib;
            var rngRandom: ((Int) -> Int) = this.rng.random;
            var j: Int = 0;
            if (j < 0 || !levelSlib.groups.exists("alcove") || (levelSlib.groups.get("alcove") : LibGroup).frames.length <= j) {
                throw "Unknown group " + "alcove";
            }
            var frame: Int = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("alcove") : LibGroup).frames.length);
            tile = this.level.slib.getTile("alcove", frame, 0.5, 1.0, null);
            var px: Int = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            var cxMin: Int;
            var v: Float = (px - tile.width * 0.5) / 24.0;
            if (v >= 0.0) {
                cxMin = Std.int(v);
            } else {
                var vv: Int = Std.int(v);
                cxMin = (v == vv ? vv : vv - 1);
            }
            var cxMax: Int;
            var v2: Float = (px + tile.width * 0.5) / 24.0;
            if (v2 > 0.0) {
                var vv2: Int = Std.int(v2 + 0.5);
                cxMax = (vv2 < v2 ? vv2 + 1 : vv2);
            } else {
                if (v2 < 0.0) {
                    var vv3: Int = Std.int(v2 - 0.5);
                    cxMax = (vv3 < v2 ? vv3 + 1 : vv3);
                } else {
                    cxMax = 0;
                }
            }
            var underZone: DecoZone = new DecoZone(cxMin, z.ymax, cxMax, z.ymax + 1);
            underZone.init(this.lmap);
            if (underZone.flags & 128 != 0 || super.addPixelTile(this.groupBackWallProps, tile, px, floorY, 786432, null, null, null, null, null) == null) {
                continue;
            }
            var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
            var sbAddWalls: HSpriteBatch = this.sbAddWalls;
            if (sbAddWalls.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                sbAddWalls.tile.setTexture(fxLevelCandle.pages[0].innerTex);
            }
            var fx: HSpriteBE = new HSpriteBE(sbAddWalls, fxLevelCandle, "fxCliffAlcoveFlame/fxCliffAlcoveFlame", 0);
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
            fx._animManager.play("fxCliffAlcoveFlame/fxCliffAlcoveFlame", 99999, null);
            var fxPivot2: SpritePivot = fx.pivot;
            fxPivot2.centerFactorX = 0.5;
            fxPivot2.centerFactorY = 1.0;
            fxPivot2.usingFactor = true;
            fxPivot2.isUndefined = false;
            fx.updateTile();
            fx.x = px;
            fx.y = floorY;
            if (fx._animManager == null) {
                fx._animManager = new AnimManager(fx);
                if (fx.batch != null) {
                    fx.batch.hasUpdate = true;
                }
                if (fx.onAnimManAlloc != null) {
                    fx.onAnimManAlloc(fx._animManager);
                }
            }
            var anim: AnimManager = fx._animManager;
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = 0.5;
            }
            super.addDecoLight(px, floorY - 24, "CliffAlcove");
        }
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int = r.x + m.cx;
            var mcy: Int = r.y + m.cy;
            var mCustomId: String = m.customId;
            if (mCustomId != null) {
                switch (mCustomId) {
                    case "crane":
                        var isCabled: Bool = Std.random(2) * 2 - 1 == 1;
                        var dir: Int = (m.dir == 0 ? 1 : m.dir);
                        var n: Int = (m.dir == 1 ? 1 : 0);
                        var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffCrane"));
                        var value: Float = (mcx + n) * 24;
                        var dir2: Float = dir;
                        var values: Array<Float> = (info == null ? null : info.value0);
                        var px: Float = value - dir2 * values[0];
                        var info2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffCrane"));
                        var value2: Float = (mcy + 1) * 24;
                        var values2: Array<Float> = (info2 == null ? null : info2.value0);
                        var py: Float = value2 - values2[1];
                        var groupBackProps: StaticGeometryGroup = this.groupBackProps;
                        var str: String = "crane" + (isCabled ? "Cable" : "");
                        var value3: Null<Float>;
                        if (dir == 1) {
                            value3 = 0.0;
                        } else {
                            value3 = 1.0;
                        }
                        var value4: Null<Float> = 0.0;
                        var fn: ((Int, Int, Int, Int, Float, Float, Float, Float) -> en.deco.CliffCraneCage) = function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float): en.deco.CliffCraneCage {
                            var a5: Float = (dir == 1 ? pxmax : pxmin);
                            var info3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffCrane"));
                            var dir3: Float = dir;
                            var values3: Array<Float> = (info3 == null ? null : info3.value1);
                            var chainPx: Float = a5 - dir3 * values3[0];
                            var info4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffCrane"));
                            var values4: Array<Float> = (info4 == null ? null : info4.value1);
                            var chainPy: Float = pymin + values4[1];
                            var level2: pr.Level = this.level;
                            var n3: Int = 4 + Std.random(3);
                            var cliffCraneCage: en.deco.CliffCraneCage = new en.deco.CliffCraneCage(level2, chainPx, chainPy, isCabled, n3 * 24);
                            cliffCraneCage.init();
                            return cliffCraneCage;
                        };
                        var fn2: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void) = fn;
                        var none: TileFlipMode;
                        if (dir == 1) {
                            none = TileFlipMode.None;
                        } else {
                            none = TileFlipMode.FlipX;
                        }
                        super.addRandomPixelTile(groupBackProps, str, px, py, value3, value4, null, null, fn2, none, null, null, null);
                    case "scroller":
                        var z: DecoZone = new DecoZone(null, null, null, null);
                        z.xmin = mcx;
                        z.xmax = mcx + m.width;
                        z.ymin = mcy;
                        z.ymax = mcy + m.height;
                        z.init(this.lmap);
                        this.addScroller(z);
                }
            }
        }
    }

    public function addScroller(z: DecoZone): Void {
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5);
        var cy: Int = z.ymax - 1;
        if (this.getNearBorderRatioAtPos(cx * 24, cy * 24) > 0.4) {
            return;
        }
        for (scroller in this.placedScroller) {
            var value: Float;
            value = cx - (scroller.cx : Int);
            var value2: Float;
            value2 = cy - (scroller.cy : Int);
            if (value * value + value2 * value2 < this.minScrollerDistCase) {
                return;
            }
        }
        var spriteName: String = "cavity";
        var onGround: Bool = true;
        for (x in z.xmin...z.xmax) {
            var decoGrid: Int;
            var lmap: LevelMap;
            lmap = this.lmap;
            if (x >= 0 && x < lmap.wid && cy >= 0 && cy < lmap.hei) {
                decoGrid = lmap.decoGrid[x + cy * lmap.wid];
            } else {
                decoGrid = 0;
            }
            if (decoGrid & 512 == 0) {
                onGround = false;
                break;
            }
        }
        spriteName = spriteName + (onGround ? "Ground" : "Wall");
        if (z.xmax - z.xmin >= 17 && z.ymax - z.ymin >= 11) {
            spriteName = spriteName + "Big";
        } else if (z.xmax - z.xmin >= 11 && z.ymax - z.ymin >= 8) {
            spriteName = spriteName + "Medium";
        } else if (z.xmax - z.xmin >= 9 && z.ymax - z.ymin >= 6) {
            spriteName = spriteName + "Small";
        } else {
            return;
        }
        super.addTile(this.groupBackWallProps, spriteName, cx, cy, 0.5, 1.0, 0.5, 1.0, 262160, null, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float): Void {
            this.placedScroller.push({ cx: cx, cy: cy });
            var lightPx: Float = (xmin + xmax) / 2.0 * 24.0;
            var lightPy: Float = (ymin + ymax) / 2.0 * 24.0;
            this.addDecoLight(lightPx, lightPy, "CliffScroller");
            if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller9")) {
                var toTile2: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cliff/scrollerBg_0.png", hxd.res.Image); }) : hxd.res.Image).toTile();
                this.addBgScroller(xmin, xmax, ymin, ymax, toTile2, 1.0, null, true, null, null);
            }
            if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller8")) {
                var toTile3: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cliff/glow2.png", hxd.res.Image); }) : hxd.res.Image).toTile();
                this.addBgScroller(xmin, xmax, ymin, ymax, toTile3, 1.0, null, true, null, h2d.BlendMode.Add);
            }
            if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller7")) {
                var toTile4: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cliff/godray_2.png", hxd.res.Image); }) : hxd.res.Image).toTile();
                this.addBgScroller(xmin, xmax, ymin, ymax, toTile4, 1.0, null, true, null, h2d.BlendMode.Add);
            }
            if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller6")) {
                var toTile5: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cliff/scrollerLayer2_0.png", hxd.res.Image); }) : hxd.res.Image).toTile();
                this.addBgScroller(xmin, xmax, ymin, ymax, toTile5, 0.99, null, true, null, null);
            }
            if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller5")) {
                var toTile6: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cliff/godray_1.png", hxd.res.Image); }) : hxd.res.Image).toTile();
                this.addBgScroller(xmin, xmax, ymin, ymax, toTile6, 1.0, null, true, null, h2d.BlendMode.Add);
            }
            if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller4")) {
                var toTile7: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cliff/godray_0.png", hxd.res.Image); }) : hxd.res.Image).toTile();
                this.addBgScroller(xmin, xmax, ymin, ymax, toTile7, 1.0, null, true, null, h2d.BlendMode.Add);
            }
            if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller3")) {
                var toTile8: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cliff/glow1.png", hxd.res.Image); }) : hxd.res.Image).toTile();
                this.addBgScroller(xmin, xmax, ymin, ymax, toTile8, 1.0, null, true, null, h2d.BlendMode.Add);
            }
            if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller2")) {
                var toTile9: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cliff/scrollerLayer1_0.png", hxd.res.Image); }) : hxd.res.Image).toTile();
                this.addBgScroller(xmin, xmax, ymin, ymax, toTile9, 0.98, null, true, null, null);
            }
            if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller1")) {
                var toTile10: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cliff/glow0.png", hxd.res.Image); }) : hxd.res.Image).toTile();
                this.addBgScroller(xmin, xmax, ymin, ymax, toTile10, 1.0, null, true, null, h2d.BlendMode.Add);
            }
        }, null, null, null);
    }

    public override function renderOneWay(cx: Int, cy: Int, leftCorner: Bool, rightCorner: Bool, isLadder: Bool): Void {
        var hasCollEq: Bool;
        if (!isLadder && leftCorner) {
            var lmap2: LevelMap = this.lmap;
            var n: Int = cx - 1;
            hasCollEq = lmap2.hasCollEq(n, cy + 1, 225, 1);
        } else {
            hasCollEq = false;
        }
        var flag: Bool;
        if (hasCollEq) {
            var lmap5: LevelMap = this.lmap;
            var n2: Int = cx - 1;
            var n3: Int = cy + 1;
            var flag2: Bool;
            if (n2 >= 0 && n2 < lmap5.wid && cy + 1 >= 0 && cy + 1 < lmap5.hei) {
                if (lmap5.collisions[n2 + n3 * lmap5.wid] & 8 != 0) {
                    if (lmap5.hasColl(n2, n3 + 1)) {
                        flag2 = n2 >= 0 && n2 < lmap5.wid && n3 - 1 >= 0 && n3 - 1 < lmap5.hei && lmap5.collisions[n2 + (n3 - 1) * lmap5.wid] & 512 != 0;
                    } else {
                        flag2 = true;
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        var flag3: Bool;
        if (flag) {
            var lmap6: LevelMap = this.lmap;
            var n4: Int = cx + 1;
            if (cx + 1 >= 0 && cx + 1 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                if (lmap6.collisions[n4 + cy * lmap6.wid] & 8 != 0) {
                    if (lmap6.hasColl(n4, cy + 1)) {
                        flag3 = n4 >= 0 && n4 < lmap6.wid && cy - 1 >= 0 && cy - 1 < lmap6.hei && lmap6.collisions[n4 + (cy - 1) * lmap6.wid] & 512 != 0;
                    } else {
                        flag3 = true;
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = false;
            }
        } else {
            flag3 = false;
        }
        var flag4: Bool;
        if (flag3) {
            var lmap7: LevelMap = this.lmap;
            var n5: Int = cx + 2;
            if (cx + 2 >= 0 && cx + 2 < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                if (lmap7.collisions[n5 + cy * lmap7.wid] & 8 != 0) {
                    if (lmap7.hasColl(n5, cy + 1)) {
                        flag4 = n5 >= 0 && n5 < lmap7.wid && cy - 1 >= 0 && cy - 1 < lmap7.hei && lmap7.collisions[n5 + (cy - 1) * lmap7.wid] & 512 != 0;
                    } else {
                        flag4 = true;
                    }
                } else {
                    flag4 = false;
                }
            } else {
                flag4 = false;
            }
        } else {
            flag4 = false;
        }
        if (flag4) {
            super.addTile(this.groupGameplayProps, "woodenCornerLeft", cx - 1, cy, null, null, null, null, null, null, null, null, null, null);
        } else {
            var lmap8: LevelMap = this.lmap;
            var decoGrid: Int = (cx + 1 >= 0 && cx + 1 < lmap8.wid && cy >= 0 && cy < lmap8.hei ? lmap8.decoGrid[cx + 1 + cy * lmap8.wid] : 0);
            var hasCollEq2: Bool;
            if (decoGrid & 16384 == 0) {
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                hasCollEq2 = lmap3.hasCollEq(cx + 2, cy, 225, 1);
            } else {
                hasCollEq2 = false;
            }
            var flag5: Bool;
            if (hasCollEq2) {
                var lmap9: LevelMap;
                lmap9 = this.lmap;
                var n6: Int;
                n6 = cx + 2;
                var flag6: Bool;
                if (cx + 2 >= 0 && cx + 2 < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                    if (lmap9.collisions[n6 + cy * lmap9.wid] & 8 != 0) {
                        if (lmap9.hasColl(n6, cy + 1)) {
                            flag6 = n6 >= 0 && n6 < lmap9.wid && cy - 1 >= 0 && cy - 1 < lmap9.hei && lmap9.collisions[n6 + (cy - 1) * lmap9.wid] & 512 != 0;
                        } else {
                            flag6 = true;
                        }
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = false;
                }
                flag5 = !flag6;
            } else {
                flag5 = false;
            }
            var hasCollEq3: Bool;
            if (flag5) {
                var lmap10: LevelMap;
                lmap10 = this.lmap;
                var n7: Int;
                n7 = cx + 2;
                hasCollEq3 = lmap10.hasCollEq(n7, cy + 1, 225, 1);
            } else {
                hasCollEq3 = false;
            }
            var flag7: Bool;
            if (hasCollEq3) {
                var lmap11: LevelMap;
                lmap11 = this.lmap;
                var n8: Int;
                n8 = cx + 2;
                var n9: Int;
                n9 = cy + 1;
                var flag8: Bool;
                if (n8 >= 0 && n8 < lmap11.wid && cy + 1 >= 0 && cy + 1 < lmap11.hei) {
                    if (lmap11.collisions[n8 + n9 * lmap11.wid] & 8 != 0) {
                        if (lmap11.hasColl(n8, n9 + 1)) {
                            flag8 = n8 >= 0 && n8 < lmap11.wid && n9 - 1 >= 0 && n9 - 1 < lmap11.hei && lmap11.collisions[n8 + (n9 - 1) * lmap11.wid] & 512 != 0;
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
            var flag9: Bool;
            if (flag7) {
                var lmap12: LevelMap;
                lmap12 = this.lmap;
                var n10: Int;
                n10 = cx + 1;
                if (cx + 1 >= 0 && cx + 1 < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                    if (lmap12.collisions[n10 + cy * lmap12.wid] & 8 != 0) {
                        if (lmap12.hasColl(n10, cy + 1)) {
                            flag9 = n10 >= 0 && n10 < lmap12.wid && cy - 1 >= 0 && cy - 1 < lmap12.hei && lmap12.collisions[n10 + (cy - 1) * lmap12.wid] & 512 != 0;
                        } else {
                            flag9 = true;
                        }
                    } else {
                        flag9 = false;
                    }
                } else {
                    flag9 = false;
                }
            } else {
                flag9 = false;
            }
            var flag10: Bool;
            if (flag9) {
                var lmap13: LevelMap;
                lmap13 = this.lmap;
                var n11: Int;
                n11 = cx - 1;
                if (cx - 1 >= 0 && cx - 1 < lmap13.wid && cy >= 0 && cy < lmap13.hei) {
                    if (lmap13.collisions[n11 + cy * lmap13.wid] & 8 != 0) {
                        if (lmap13.hasColl(n11, cy + 1)) {
                            flag10 = n11 >= 0 && n11 < lmap13.wid && cy - 1 >= 0 && cy - 1 < lmap13.hei && lmap13.collisions[n11 + (cy - 1) * lmap13.wid] & 512 != 0;
                        } else {
                            flag10 = true;
                        }
                    } else {
                        flag10 = false;
                    }
                } else {
                    flag10 = false;
                }
            } else {
                flag10 = false;
            }
            if (flag10) {
                super.addTile(this.groupGameplayProps, "woodenCornerRight", cx, cy, null, null, null, null, null, null, null, null, null, null);
            }
        }
        var t: String = "woodenPlatform";
        var lmap14: LevelMap = this.lmap;
        var flag11: Bool;
        if (lmap14.hasCollEq(cx - 1, cy, 225, 1)) {
            var lmap15: LevelMap = this.lmap;
            flag11 = !(lmap15.hasCollEq(cx + 1, cy, 225, 1));
        } else {
            flag11 = true;
        }
        var flag12: Bool;
        if (flag11) {
            var lmap16: LevelMap = this.lmap;
            var decoGrid2: Int = (cx >= 0 && cx < lmap16.wid && cy >= 0 && cy < lmap16.hei ? lmap16.decoGrid[cx + cy * lmap16.wid] : 0);
            flag12 = decoGrid2 & 24 != 8;
        } else {
            flag12 = false;
        }
        if (flag12) {
            t = t + "Anchor";
        }
        if (isLadder) {
            t = "ladderPlatform";
        } else {
            var lmap17: LevelMap = this.lmap;
            if (!(lmap17.hasCollEq(cx - 1, cy, 225, 1))) {
                t = t + "_left";
            } else {
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                if (!(lmap4.hasCollEq(cx + 1, cy, 225, 1))) {
                    t = t + "_right";
                }
            }
        }
        this.addCompositeTile(t, cx * 24, cy * 24, this.groupGameplayProps, this.groupMainAlpha, null, 0.0, 0.5, null, null, null, null);
    }

    public override function renderLadders(): Void {
        var flag: Bool;
        for (cy in 0...this.lmap.hei) {
            for (cx in 0...this.lmap.wid) {
                var lmap3: LevelMap = this.lmap;
                var df: Int = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                var px: Float = (cx + 0.5) * 24.0;
                var py: Int = cy * 24;
                if (df & 16384 != 0) {
                    var lmap2: LevelMap = this.lmap;
                    var y2: Int = cy + 1;
                    var decoGrid: Int = (cx >= 0 && cx < lmap2.wid && y2 >= 0 && y2 < lmap2.hei ? lmap2.decoGrid[cx + y2 * lmap2.wid] : 0);
                    flag = decoGrid & 16384 == 0;
                } else {
                    flag = false;
                }
                if (flag) {
                    this.addCompositeTile("chainDown", px, py, this.groupGameplayProps, this.groupMainAlpha, null, 0.5, (null : Null<Float>), null, null, null, null);
                } else {
                    if (df & 16384 != 0 && df & 128 == 0) {
                        this.addCompositeTile("chain", px, py, this.groupGameplayProps, this.groupMainAlpha, null, 0.5, (null : Null<Float>), null, null, null, null);
                    } else {
                        if (df & 32768 != 0) {
                            if (df & 24 == 8) {
                                this.addCompositeTile("chainUp", px, py + 24, this.groupGameplayProps, this.groupMainAlpha, null, 0.5, cast 1, null, null, null, null);
                            } else {
                                this.addCompositeTile("chainAnchor", px, py + 24, this.groupGameplayProps, this.groupMainAlpha, null, 0.5, cast 1, null, null, null, null);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function renderWallTransitions(): Void {
        var n: Int = this.lmap.wid * this.lmap.hei;
        var hg: Array<Bool> = [];
        if (n > 0) {
            hg[n - 1] = cast(null, Bool);
        }
        for (y in 0...this.lmap.hei) {
            for (x in 0...this.lmap.wid) {
                var lmap4: LevelMap = this.lmap;
                var decoGrid: Int;
                if (x >= 0 && x < lmap4.wid && y >= 0 && y < lmap4.hei) {
                    decoGrid = lmap4.decoGrid[x + y * lmap4.wid];
                } else {
                    decoGrid = 0;
                }
                var flag: Bool;
                if (decoGrid & 8 == 0) {
                    var lmap2: LevelMap = this.lmap;
                    var decoGrid2: Int;
                    if (x >= 0 && x < lmap2.wid && y >= 0 && y < lmap2.hei) {
                        decoGrid2 = lmap2.decoGrid[x + y * lmap2.wid];
                    } else {
                        decoGrid2 = 0;
                    }
                    if (decoGrid2 & 64 != 0) {
                        var lmap3: LevelMap = this.lmap;
                        var decoGrid3: Int;
                        if (x >= 0 && x < lmap3.wid && y >= 0 && y < lmap3.hei) {
                            decoGrid3 = lmap3.decoGrid[x + y * lmap3.wid];
                        } else {
                            decoGrid3 = 0;
                        }
                        flag = decoGrid3 & 128 != 0;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
                hg[x + y * this.lmap.wid] = flag;
            }
        }
        var isHole: ((Int, Int, Array<Bool>) -> Bool) = function(cx: Int, cy: Int, holeGrid: Array<Bool>): Bool {
            if (cx < 0 || cx >= this.lmap.wid || cy < 0 || cy >= this.lmap.hei) {
                return false;
            }
            return holeGrid[cx + cy * this.lmap.wid];
        };
        for (cy in 0...this.lmap.hei) {
            for (cx in 0...this.lmap.wid) {
                var sample: Int = 0;
                sample = sample | (isHole(cx - 1, cy - 1, hg) ? 1 : 0);
                sample = sample | (isHole(cx, cy - 1, hg) ? 1 : 0) << 1;
                sample = sample | (isHole(cx - 1, cy, hg) ? 1 : 0) << 2;
                sample = sample | (isHole(cx, cy, hg) ? 1 : 0) << 3;
                var t: h2d.Tile = null;
                var a: Float = 0.0;
                switch (sample) {
                    case 1:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        a = -Math.PI * 0.5;
                    case 2:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        a = 0.0;
                    case 3:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        a = -Math.PI * 0.5;
                    case 4:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        a = Math.PI;
                    case 5:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        a = Math.PI;
                    case 7:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = -Math.PI * 0.5;
                    case 8:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        a = Math.PI * 0.5;
                    case 10:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        a = 0.0;
                    case 11:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = 0.0;
                    case 12:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        a = Math.PI * 0.5;
                    case 13:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = Math.PI;
                    case 14:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = Math.PI * 0.5;
                    default:
                        continue;
                }
                var groupBackWallProps: StaticGeometryGroup = this.groupBackWallProps;
                if (t == null) {
                    tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
                } else {
                    var objectFromTile: h2d.TileGroup = groupBackWallProps.getObjectFromTile(t);
                    if (objectFromTile != null) {
                        objectFromTile.content.addTransform(cx * 24, cy * 24, 1.0, 1.0, a, objectFromTile.curColor, t);
                    }
                }
            }
        }
    }

    public override function renderParallax(inf: Rows.LevelParallaxRow, parallaxName: String): Void {
        var none: h2d.BlendMode;
        var infName: String;
        var index: Int;
        if (this.lmap != null) {
            if (this.lmap.rooms[0] != null) {
                if (this.lmap.rooms[0].isInZBranch() && cast(inf.props.disableInZDoor, Bool)) {
                    return;
                }
            }
        }
        if (inf.name != "CL_Cloud0_FX" && inf.name != "CL_Cloud0_FX_" && inf.name != "CL_Cloud1_FX" && inf.name != "CL_Cloud1_FX_" && inf.name != "CL_Cloud2_FX" && inf.name != "CL_Cloud2_FX_" && inf.name != "CL_Cloud3_FX" && inf.name != "CL_Cloud3_FX_") {
            super.renderParallax(inf, parallaxName);
        } else {
            var p: Parallax = super.createParallax(Const.DP_BACKGROUND, inf.scrollX, inf.scrollY);
            var levelSlib: SpriteLib = this.level.slib;
            if (levelSlib.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var spriteBatch: HSpriteBatch = new HSpriteBatch(levelSlib.pages[0], p);
            var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
            var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
            spriteBatch.x = (lmapBounds.xMax - lmapBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
            spriteBatch.y = (lmapBounds2.yMax - lmapBounds2.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int);
            spriteBatch.hasRotationScale = true;
            var infBlendMode: Int = inf.blendMode;
            switch ((infBlendMode : SwitchCases.BlendModeCase)) {
                case 0:
                    none = h2d.BlendMode.None;
                case 1:
                    none = h2d.BlendMode.Alpha;
                case 2:
                    none = h2d.BlendMode.Add;
                case 3:
                    none = h2d.BlendMode.AlphaAdd;
                case 4:
                    none = h2d.BlendMode.SoftAdd;
                case 5:
                    none = h2d.BlendMode.Multiply;
                case 6:
                    none = h2d.BlendMode.Erase;
                case 7:
                    none = h2d.BlendMode.Screen;
                case 8:
                    none = h2d.BlendMode.Sub;
                case 9:
                    none = h2d.BlendMode.Max;
                case 10:
                    none = h2d.BlendMode.Min;
            }
            spriteBatch.blendMode = none;
            if (!(inf.name != "CL_Cloud0_FX" && inf.name != "CL_Cloud0_FX_")) {
                this.frontLightningFxInf = { spriteBatch: spriteBatch, inf: inf };
            } else {
                infName = inf.name;
                switch (infName) {
                    case "CL_Cloud1_FX", "CL_Cloud1_FX_":
                        index = 2;
                    case "CL_Cloud2_FX", "CL_Cloud2_FX_":
                        index = 1;
                    case "CL_Cloud3_FX", "CL_Cloud3_FX_":
                        index = 0;
                    default:
                        throw "Shouldn't be happening";
                }
                this.lightningFxInf[index] = { spriteBatch: spriteBatch, inf: inf };
            }
        }
    }

    public override function onAddParallax(inf: Rows.LevelParallaxRow, p: Parallax, pg: ParallaxGroup): Void {
        if (inf.name != "CL_Cloud1_Lighted" && inf.name != "CL_Cloud1_Lighted_" && inf.name != "CL_LighthouseSea1_LightedB" && inf.name != "CL_LighthouseSea1_LightedB_" && inf.name != "CL_Cloud2_Lighted" && inf.name != "CL_Cloud2_Lighted_" && inf.name != "CL_Cloud3_Lighted" && inf.name != "CL_Cloud3_Lighted_") {
            if (inf.name == "CL_Cloud0_Lighted" || inf.name == "CL_Cloud0_Lighted_" || inf.name == "CL_BoatsSea0_Lighted" || inf.name == "CL_BoatsSea0_Lighted_" || inf.name == "CL_BoatsSea1_Lighted" || inf.name == "CL_BoatsSea1_Lighted_" || inf.name == "CL_LighthouseSea1_LightedF" || inf.name == "CL_LighthouseSea1_LightedF_" || inf.name == "CL_LightningGradient" || inf.name == "CL_LightningGradient_") {
                if (this.lightningParallaxes[3] == null) {
                    this.lightningParallaxes[3] = { parallaxes: ([] : Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>), curAlpha: 0.0, isBackgroundLayer: false };
                }
                var data: { @:optional var maxAlpha: Null<Float>; @:optional var parallax: Parallax; @:optional var parallaxGroup: ParallaxGroup; };
                data = { parallax: p, parallaxGroup: pg, maxAlpha: inf.props.alpha };
                if (inf.name != "CL_LightningGradient" && inf.name != "CL_LightningGradient_") {
                    this.lightningParallaxes[3].parallaxes.push(data);
                }
                this.frontLightningParallaxes.push(data);
            }
        } else {
            var infName: String = inf.name;
            var index: Int;
            switch (infName) {
                case "CL_Cloud2_Lighted", "CL_Cloud2_Lighted_":
                    index = 1;
                case "CL_Cloud3_Lighted", "CL_Cloud3_Lighted_":
                    index = 0;
                case "CL_Cloud1_Lighted", "CL_Cloud1_Lighted_", "CL_LighthouseSea1_LightedB", "CL_LighthouseSea1_LightedB_":
                    index = 2;
                default:
                    throw "Shouldn't be happening";
            }
            if (this.lightningParallaxes[index] == null) {
                this.lightningParallaxes[index] = { parallaxes: ([] : Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>), curAlpha: 0.0, isBackgroundLayer: true };
            }
            this.lightningParallaxes[index].parallaxes.push({ parallax: p, parallaxGroup: pg, maxAlpha: inf.props.alpha });
        }
    }

    public function lightningFlash(): Void {
        if (!Main.ME.options.lightFlashes) {
            this.lightningFlashPower = 0.0;
            return;
        }
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        this.lightningFlashPower = 0.5 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.5;
        var rng3: Rand = this.rng;
        var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffLightningFlashes"));
        var values: Array<Float> = (info == null ? null : info.value1);
        var value: Float = values[0];
        var info2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffLightningFlashes"));
        var values2: Array<Float> = (info2 == null ? null : info2.value1);
        var value2: Float = values2[1];
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        var duration: Float = (value + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (value2 - value)) * this.lightningFlashPower;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.lightningFlashPower; }, function(_setV: Dynamic): Void { this.lightningFlashPower = cast(_setV, Float); }, null, 0.0, TType.TBurnOut, duration * 1000.0);
        var flashPosX: Float = this.level.viewport.x + this.level.viewport.wid * 2;
        var rng4: Rand = this.rng;
        var seed3: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = seed3;
        var flashPosY: Float = this.level.viewport.realY - (5.0 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 10.0) * 24.0;
        var radius: Int = this.level.viewport.wid * 3;
        var intensity: Float = this.getLightningFlashPower() * 10.0;
        if (intensity > 0.0) {
            FlashLight.create(this.level, flashPosX, flashPosY, (cast Data.biome.byId.get("Cliff") : { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; }).ambient, radius, intensity, duration, 0.2);
        }
        if (this.countLightningFlash == 0) {
            this.thunder(0, false);
        }
        this.countLightningFlash++;
        var rng5: Rand = this.rng;
        var seed4: Float = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = seed4;
        var value3: Float = ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0;
        var countLightningFlash: Int = this.countLightningFlash;
        var info3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffLightningFlashes"));
        var countLightningFlash3: Float = countLightningFlash;
        var values3: Array<Float> = (info3 == null ? null : info3.value0);
        var value4: Float = countLightningFlash3 - values3[0];
        var info4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffLightningFlashes"));
        var values4: Array<Float> = (info4 == null ? null : info4.value0);
        var value5: Float = values4[1];
        var info5: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffLightningFlashes"));
        var values5: Array<Float> = (info5 == null ? null : info5.value0);
        var value6: Float = value4 / (value5 - values5[0]);
        var longPause: Bool = value3 < (value6 < 0.0 ? 0.0 : (value6 > 1.0 ? 1.0 : value6));
        if (longPause) {
            this.countLightningFlash = 0;
        }
        var time: Float;
        if (longPause) {
            var rng6: Rand = this.rng;
            var info6: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffLightningDelay"));
            var values6: Array<Float> = (info6 == null ? null : info6.value0);
            var value7: Float = values6[0];
            var info7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffLightningDelay"));
            var values7: Array<Float> = (info7 == null ? null : info7.value0);
            var value8: Float = values7[1];
            var seed5: Float = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = seed5;
            time = value7 + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * (value8 - value7);
        } else {
            var rng7: Rand = this.rng;
            var info8: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffLightningDelay"));
            var values8: Array<Float> = (info8 == null ? null : info8.value1);
            var value9: Float = values8[0];
            var info9: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffLightningDelay"));
            var values9: Array<Float> = (info9 == null ? null : info9.value1);
            var value10: Float = values9[1];
            var seed6: Float = (rng7.seed * 16807.0) % 2147483647.0;
            rng7.seed = seed6;
            time = value9 + ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 * (value10 - value9);
        }
        var fxInf: { var inf: Rows.LevelParallaxRow; var spriteBatch: HSpriteBatch; } = this.frontLightningFxInf;
        var flag: Bool;
        if (fxInf != null) {
            var rng8: Rand = this.rng;
            var seed7: Float = (rng8.seed * 16807.0) % 2147483647.0;
            rng8.seed = seed7;
            flag = ((Std.int(seed7) & 1073741823) : Int) % 10007 / 10007.0 < cast(fxInf.inf.props.prct, Float);
        } else {
            flag = false;
        }
        if (flag) {
            this.lightningFx(fxInf.spriteBatch, fxInf.inf);
        }
        if (longPause) {
            var cd2: Cooldown = this.cd;
            var value11: Float = time * this.cd.baseFps;
            var parallaxFlash: ((Int) -> Void) = this.parallaxFlash;
            var rng9: Rand = this.rng;
            var n: Int = this.lightningParallaxes.length - 1;
            var seed8: Float = (rng9.seed * 16807.0) % 2147483647.0;
            rng9.seed = seed8;
            var bind: (Void -> Void) = parallaxFlash.bind(((Std.int(seed8) & 1073741823) : Int) % ((n + 1) : Int));
            var frames: Float = Math.ffloor(value11 * 1000.0) / 1000.0;
            var getCdObject: CdInst = cd2._getCdObject(432013312);
            if (getCdObject == null || !(frames < getCdObject.frames) || !false) {
                if (frames <= 0.0) {
                    if (getCdObject != null) {
                        cd2.cdList.remove(getCdObject);
                        getCdObject.frames = 0.0;
                        getCdObject.cb = null;
                        cd2.fastCheck.remove(getCdObject.k);
                    }
                } else {
                    cd2.fastCheck.set(432013312, true);
                    if (getCdObject != null) {
                        getCdObject.frames = frames;
                    } else {
                        cd2.cdList.push(new CdInst(432013312, frames));
                    }
                }
                if (bind != null) {
                    if (frames <= 0.0) {
                        bind();
                    } else {
                        var getCdObject2: CdInst;
                        getCdObject2 = cd2._getCdObject(432013312);
                        if (getCdObject2 == null) {
                            throw 'cannot bind onComplete(${432013312}): cooldown ${432013312} isn\'t running';
                        }
                        getCdObject2.cb = bind;
                    }
                }
            }
        } else {
            var cd3: Cooldown = this.cd;
            var value12: Float = time * this.cd.baseFps;
            var lightningFlash2: (Void -> Void) = this.lightningFlash;
            var frames2: Float = Math.ffloor(value12 * 1000.0) / 1000.0;
            var getCdObject3: CdInst = cd3._getCdObject(436207616);
            if (getCdObject3 == null || !(frames2 < getCdObject3.frames) || !false) {
                if (frames2 <= 0.0) {
                    if (getCdObject3 != null) {
                        cd3.cdList.remove(getCdObject3);
                        getCdObject3.frames = 0.0;
                        getCdObject3.cb = null;
                        cd3.fastCheck.remove(getCdObject3.k);
                    }
                } else {
                    cd3.fastCheck.set(436207616, true);
                    if (getCdObject3 != null) {
                        getCdObject3.frames = frames2;
                    } else {
                        cd3.cdList.push(new CdInst(436207616, frames2));
                    }
                }
                if (lightningFlash2 != null) {
                    if (frames2 <= 0.0) {
                        lightningFlash2();
                    } else {
                        var getCdObject4: CdInst;
                        getCdObject4 = cd3._getCdObject(436207616);
                        if (getCdObject4 == null) {
                            throw 'cannot bind onComplete(${436207616}): cooldown ${436207616} isn\'t running';
                        }
                        getCdObject4.cb = lightningFlash2;
                    }
                }
            }
        }
    }

    public function thunder(index: Int, lowPitch: Bool): Void {
    this.cd._setF(427819008 | (index & 4194303), (index + 1) * 0.33 * this.cd.baseFps, true, () -> {
        var ratio: Float = this.getCurrentNearBorderRatio();
        var volume: Float = ratio * (1.0 - index * 0.1);
        if (volume > 0.0) {
            var sound: hxd.res.Sound = this.rng.arrayPick(cast this.thunderSoundsDeck);
            var event: Event = this.level.lAudio.playEvent(sound, volume, null, null);
            var inf: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffParallaxThunderLowPass"));
            var arr: Array<Float> = (inf == null ? null : inf.value0);
            var lowPassGain: Float = arr[index];
            event.lowPass = lowPassGain;
        }
    });
}

    public function parallaxFlash(index: Int): Void {
        for (parallax_ in this.lightningParallaxes) {
            parallax_.curAlpha = 0.0;
        }
        if (this.lmap != null) {
            if (this.lmap.rooms[0] != null && this.lmap.rooms[0].isInZBranch()) {
                if (this.level.map.rooms[1].flags.toInt() & 8 == 0) {
                    return;
                }
            }
        }
        if (!Main.ME.options.lightFlashes) {
            return;
        }
        if (!this.lightningParallaxes[index].isBackgroundLayer) {
            this.lightningFlash();
            return;
        }
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        this.lightningParallaxes[index].curAlpha = 0.4 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.6;
        var tw2: Tweenie = this.tw;
        var rng3: Rand = this.rng;
        var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffParallaxLightningFlashes"));
        var values: Array<Float> = (info == null ? null : info.value1);
        var value: Float = values[0];
        var info2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffParallaxLightningFlashes"));
        var values2: Array<Float> = (info2 == null ? null : info2.value1);
        var value2: Float = values2[1];
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.lightningParallaxes[index].curAlpha; }, function(this_: Dynamic): Void { this.lightningParallaxes[index].curAlpha = cast(this_, Float); }, null, 0.0, TType.TBurnOut, (value + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (value2 - value)) * 1000.0);
        this.countParallaxFlash[index]++;
        var rng5: Rand = this.rng;
        var seed3: Float = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = seed3;
        var value3: Float = ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0;
        var countParallaxFlash: Int = this.countParallaxFlash[index];
        var info3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffParallaxLightningFlashes"));
        var countParallaxFlash2: Float = countParallaxFlash;
        var values3: Array<Float> = (info3 == null ? null : info3.value0);
        var value4: Float = countParallaxFlash2 - values3[0];
        var info4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffParallaxLightningFlashes"));
        var values4: Array<Float> = (info4 == null ? null : info4.value0);
        var value5: Float = values4[1];
        var info5: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffParallaxLightningFlashes"));
        var values5: Array<Float> = (info5 == null ? null : info5.value0);
        var value6: Float = value4 / (value5 - values5[0]);
        var longPause: Bool = value3 < (value6 < 0.0 ? 0.0 : (value6 > 1.0 ? 1.0 : value6));
        if (longPause) {
            this.countParallaxFlash[index] = 0;
        }
        var time: Float;
        if (longPause) {
            var rng4: Rand = this.rng;
            var info6: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffParallaxLightningDelay"));
            var values6: Array<Float> = (info6 == null ? null : info6.value0);
            var value7: Float = values6[0];
            var info7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffParallaxLightningDelay"));
            var values7: Array<Float> = (info7 == null ? null : info7.value0);
            var value8: Float = values7[1];
            var seed4: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = seed4;
            time = value7 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (value8 - value7);
        } else {
            var rng6: Rand = this.rng;
            var info8: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffParallaxLightningDelay"));
            var values8: Array<Float> = (info8 == null ? null : info8.value1);
            var value9: Float = values8[0];
            var info9: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("CliffParallaxLightningDelay"));
            var values9: Array<Float> = (info9 == null ? null : info9.value1);
            var value10: Float = values9[1];
            var seed5: Float = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = seed5;
            time = value9 + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * (value10 - value9);
        }
        var fxInf: { var inf: Rows.LevelParallaxRow; var spriteBatch: HSpriteBatch; } = this.lightningFxInf[index];
        var lowPitch: Bool = true;
        var flag: Bool;
        if (fxInf != null) {
            var rng7: Rand = this.rng;
            var seed6: Float = (rng7.seed * 16807.0) % 2147483647.0;
            rng7.seed = seed6;
            flag = ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 < cast(fxInf.inf.props.prct, Float);
        } else {
            flag = false;
        }
        if (flag) {
            this.lightningFx(fxInf.spriteBatch, fxInf.inf);
            lowPitch = false;
        }
        this.thunder(index, lowPitch);
        var nextIndex: Int;
        if (longPause) {
            var rng8: Rand = this.rng;
            var n: Int = this.lightningParallaxes.length - 1;
            var seed7: Float = (rng8.seed * 16807.0) % 2147483647.0;
            rng8.seed = seed7;
            nextIndex = ((Std.int(seed7) & 1073741823) : Int) % ((n + 1) : Int);
        } else {
            nextIndex = index;
        }
        var cd2: Cooldown = this.cd;
        var value11: Float = time * this.cd.baseFps;
        var bind: (Void -> Void) = this.parallaxFlash.bind(nextIndex);
        var frames: Float = Math.ffloor(value11 * 1000.0) / 1000.0;
        var getCdObject: CdInst = cd2._getCdObject(432013312);
        if (getCdObject == null || !(frames < getCdObject.frames) || !false) {
            if (frames <= 0.0) {
                if (getCdObject != null) {
                    cd2.cdList.remove(getCdObject);
                    getCdObject.frames = 0.0;
                    getCdObject.cb = null;
                    cd2.fastCheck.remove(getCdObject.k);
                }
            } else {
                cd2.fastCheck.set(432013312, true);
                if (getCdObject != null) {
                    getCdObject.frames = frames;
                } else {
                    cd2.cdList.push(new CdInst(432013312, frames));
                }
            }
            if (bind != null) {
                if (frames <= 0.0) {
                    bind();
                } else {
                    var getCdObject2: CdInst;
                    getCdObject2 = cd2._getCdObject(432013312);
                    if (getCdObject2 == null) {
                        throw 'cannot bind onComplete(${432013312}): cooldown ${432013312} isn\'t running';
                    }
                    getCdObject2.cb = bind;
                }
            }
        }
    }

    public function lightningFx(spriteBatch: HSpriteBatch, inf: Rows.LevelParallaxRow): Void {
        var rng2: Rand = this.rng;
        var n: Int = Std.int(cast 3) - 1;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        var i: Int = ((Std.int(seed) & 1073741823) : Int) % ((n + 1) : Int);
        var levelSlib: SpriteLib = this.level.slib;
        var str: String = "fxCliffLightning_" + i;
        if (spriteBatch.tile.isDisposed() && levelSlib.pages.length == 1) {
            spriteBatch.tile.setTexture(levelSlib.pages[0].innerTex);
        }
        var fx: HSpriteBE = new HSpriteBE(spriteBatch, levelSlib, str, 0);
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
        fx._animManager.play(str, 1, null);
        var fxPivot2: SpritePivot = fx.pivot;
        fxPivot2.centerFactorX = inf.pivotX;
        fxPivot2.centerFactorY = inf.pivotY;
        fxPivot2.usingFactor = true;
        fxPivot2.isUndefined = false;
        fx.updateTile();
        var rng3: Rand = this.rng;
        var value: Float = this.level.viewport.wid - 10;
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        var pos: Float = 10.0 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (value - 10.0);
        fx.x = pos;
        fx.y = 0.0;
        fx.scaleX = cast(inf.scaling.scaleX, Float) * (Std.random(2) * 2 - 1);
        var scalingScaleY: Null<Float> = inf.scaling.scaleY;
        fx.scaleY = cast(scalingScaleY, Float);
        var rng4: Rand = this.rng;
        var propsMidDensity: Float = cast(inf.props.midDensity, Float);
        var propsTopDensity: Float = cast(inf.props.topDensity, Float);
        var seed3: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = seed3;
        var speed: Float = propsMidDensity + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * (propsTopDensity - propsMidDensity);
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
            animManager.stack[animManager.stack.length - 1].speed = speed;
        }
        fx.a = cast(inf.props.alpha, Float);
    }

    public override function getViewportBlendRatio(): Float {
        return this.getCurrentNearBorderRatio();
    }

    public override function getBlendRatioAt(px: Float, py: Float): Float {
        return this.getNearBorderRatioAtPos(px, py);
    }

    public function getCurrentNearBorderRatio(clamped: Bool = true): Float {
        var ret: Float = 0.0;
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + (cast -120), clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + (cast -96), clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + (cast -72), clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + (cast -48), clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + (cast -24), clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y, clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + 24.0, clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + 48.0, clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + 72.0, clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + 96.0, clamped);
        ret *= 0.1;
        return ret;
    }

    public function getNearBorderRatioAtPos(px: Float, py: Float, clamped: Bool = true): Float {
        if (this.level.map.id == "Cliff") {
            var camY: Int;
            var camRy: Float;
            var cliffXperY: Float;
            var cliffX: Float;
            var cliffXperY2: Float;
            var camFogBufferZone: Float;
            var ret: Float;
            if (this.lmap == null || this.lmap.rooms[0] == null || !this.lmap.rooms[0].isInZBranch() || this.level.map.rooms[1].flags.toInt() & 8 != 0) {
                camY = Std.int(py * 0.041666666666666664);
                camRy = py % 24.0 * 0.041666666666666664 * 2.0;
                if (camRy > 0.0) {
                    cliffXperY = this.cliffXperY[camY - 1];
                    cliffX = cliffXperY + (this.cliffXperY[camY] - cliffXperY) * (camRy - 1.0);
                } else {
                    cliffXperY2 = this.cliffXperY[camY + 1];
                    cliffX = cliffXperY2 + (this.cliffXperY[camY] - cliffXperY2) * (camRy + 1.0);
                }
                cliffX *= 24.0;
                camFogBufferZone = cast(this.lmap.biome.camEffects.ambianceChangeBufferSize, Float) * 24.0;
                ret = (px - cliffX + camFogBufferZone) / camFogBufferZone;
                if (clamped) {
                    if (ret < 0.0) {
                        return 0.0;
                    }
                    return (ret > 1.0 ? 1.0 : ret);
                }
                return ret;
            }
        }
        return 0.0;
    }

    public function getLightningFlashPower(): Float {
        var value: Float = this.lightningFlashPower * (this.getCurrentNearBorderRatio(false) + 0.5);
        if (value < 0.0) {
            return 0.0;
        }
        return (value > 1.0 ? 1.0 : value);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var hero: en.Hero = pr.Game.ME.hero;
        var flag: Bool;
        if (hero != null) {
            var flag2: Bool;
            flag2 = hero._level != null && (hero._level == null ? null : hero._level.map) != null && ((hero._level == null ? null : hero._level.map).hasColl(hero.cx, hero.cy + 1) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0 || !hero.ignoreSlopes && Math.abs(hero.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero._level == null ? null : hero._level.map); var slopeX: Int = hero.cx; var slopeY: Int = hero.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var ctlWidth = this.level.viewport.wid / 24.0;
            var ctlCell = hero.cx;
            if (this.lmap.wid - Std.int(ctlWidth) < ctlCell && !hero.cd.fastCheck.exists(264241152)) {
                    var stillInTheMap: Bool = false;
                for (i in 1...20) {
                    var lmap: LevelMap;
                    lmap = this.lmap;
                    var heroCx: Int;
                    heroCx = hero.cx;
                    var n: Int;
                    n = hero.cy + i;
                    if (lmap.hasColl(heroCx, n)) {
                        stillInTheMap = true;
                        break;
                    }
                }
                if (!stillInTheMap) {
                    hero.onFatalFallStart();
                }
            }
        }
        super.updateAmbianceBlends();
        var nearBorderBlend: Float = this.getCurrentNearBorderRatio();
        if (this.lmap.id != "T_Castle") {
            this.insideAmbiantChannel.set_volume(1.0 - nearBorderBlend);
            this.outsideAmbiantChannel.set_volume(nearBorderBlend);
        }
        var lightningFlashPower: Float = this.getLightningFlashPower();
        for (p in this.frontLightningParallaxes) {
            if (p.parallax != null) {
                p.parallax.alpha = lightningFlashPower * p.maxAlpha;
            }
            if (p.parallaxGroup != null) {
                p.parallaxGroup.alpha = lightningFlashPower * p.maxAlpha;
            }
        }
        var lightningParallaxesLength: Int = this.lightningParallaxes.length;
        for (i in 0...lightningParallaxesLength) {
            var ratio: Float;
            ratio = 0.15 - 0.05 * i;
            var minAlpha: Float;
            minAlpha = lightningFlashPower * ratio;
            var lightningParallaxesLength2: Int;
            lightningParallaxesLength2 = this.lightningParallaxes.length;
            for (j in 0...lightningParallaxesLength2) {
                var value: Float;
                value = i - j;
                ratio = 0.15 - 0.05 * (value < 0.0 ? -value : value);
                var value2: Float;
                value2 = this.lightningParallaxes[j].curAlpha * ratio;
                var value3: Float = (minAlpha < value2 ? value2 : minAlpha);
                minAlpha = value3;
            }
            var cur: { var curAlpha: Float; var isBackgroundLayer: Bool; var parallaxes: Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>; };
            cur = this.lightningParallaxes[i];
            for (parallax_ in cur.parallaxes) {
                if (parallax_.parallaxGroup != null) {
                    if (cur.isBackgroundLayer) {
                        var curCurAlpha: Float;
                        curCurAlpha = cur.curAlpha;
                        var parallax_ParallaxGroup: ParallaxGroup;
                        parallax_ParallaxGroup = parallax_.parallaxGroup;
                        parallax_ParallaxGroup.alpha = (minAlpha < curCurAlpha ? curCurAlpha : minAlpha) * parallax_.maxAlpha;
                    } else {
                        var parallaxGroupAlpha: Float;
                        parallaxGroupAlpha = parallax_.parallaxGroup.alpha;
                        var value4: Float;
                        value4 = minAlpha * parallax_.maxAlpha;
                        var parallax_ParallaxGroup2: ParallaxGroup;
                        parallax_ParallaxGroup2 = parallax_.parallaxGroup;
                        parallax_ParallaxGroup2.alpha = (value4 < parallaxGroupAlpha ? parallaxGroupAlpha : value4);
                    }
                }
                if (parallax_.parallax != null) {
                    if (cur.isBackgroundLayer) {
                        var curCurAlpha2: Float;
                        curCurAlpha2 = cur.curAlpha;
                        var parallax_Parallax: Parallax;
                        parallax_Parallax = parallax_.parallax;
                        parallax_Parallax.alpha = (minAlpha < curCurAlpha2 ? curCurAlpha2 : minAlpha) * parallax_.maxAlpha;
                    } else {
                        var parallaxAlpha: Float;
                        parallaxAlpha = parallax_.parallax.alpha;
                        var value5: Float;
                        value5 = minAlpha * parallax_.maxAlpha;
                        var parallax_Parallax2: Parallax;
                        parallax_Parallax2 = parallax_.parallax;
                        parallax_Parallax2.alpha = (value5 < parallaxAlpha ? parallaxAlpha : value5);
                    }
                }
            }
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        var ratio: Float = this.getViewportBlendRatio();
        if (ratio > 0.0) {
            this.level.fx.biomeCliff(this.rainLayerSb, cast(this.lmap.biome.waterLight == null ? Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25) : this.lmap.biome.waterLight, Int), null, ratio, this.sbFxBack);
        }
    }

    public function addCompositeTile(spriteName: String, pixelPosX: Float, pixelPosY: Float, groupMain: StaticGeometryGroup, groupAlpha: StaticGeometryGroup, groupAdd: StaticGeometryGroup, pivotX: Float = 0.0, pivotY: Float = 0.0, setFlags: Null<Int>, abortFlags: Null<Int>, flipMode: TileFlipMode, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void)): Void {
        if (flipMode == null) {
            flipMode = TileFlipMode.None;
        }
        if (groupMain == null) {
            groupMain = this.groupBackProps;
        }
        if (groupAlpha == null) {
            groupAlpha = this.groupAlpha;
        }
        if (groupAdd == null) {
            groupAdd = this.groupAdd;
        }
        var levelSlib: SpriteLib = this.level.slib;
        var rngRandom: ((Int) -> Int) = this.rng.random;
        var zero: Int = 0;
        if (spriteName == null || zero < 0 || !levelSlib.groups.exists(spriteName) || (levelSlib.groups.get(spriteName) : LibGroup).frames.length <= zero) {
            throw "Unknown group " + spriteName;
        }
        var currentGroup: LibGroup = (spriteName == null ? levelSlib.currentGroup : levelSlib.groups.get(spriteName));
        var idFrame: Int = (rngRandom == null ? Std.random : rngRandom)(currentGroup.frames.length);
        var opaqueTile: h2d.Tile = this.level.slib.getTile(spriteName, idFrame, pivotX, pivotY, flipMode);
        var alphaTile: h2d.Tile = null;
        var levelSlib2: SpriteLib = this.level.slib;
        var str: String = spriteName + "_alpha";
        var currentGroup2: LibGroup = (str == null ? levelSlib2.currentGroup : levelSlib2.groups.get(str));
        var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[idFrame]);
        if (frame != null) {
            alphaTile = this.level.slib.getTile(spriteName + "_alpha", idFrame, pivotX, pivotY, flipMode);
        }
        var addTile: h2d.Tile = null;
        var levelSlib3: SpriteLib = this.level.slib;
        var str2: String = spriteName + "_add";
        var currentGroup3: LibGroup = (str2 == null ? levelSlib3.currentGroup : levelSlib3.groups.get(str2));
        var frame2: FrameData = (currentGroup3 == null ? null : currentGroup3.frames[idFrame]);
        if (frame2 != null) {
            addTile = this.level.slib.getTile(spriteName + "_add", idFrame, pivotX, pivotY, flipMode);
        }
        super.addPixelTile(groupMain, opaqueTile, pixelPosX, pixelPosY, setFlags, abortFlags, null, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float): Void {
            if (alphaTile != null) {
                addPixelTile(groupAlpha, alphaTile, pixelPosX, pixelPosY, null, null, null, null, null, null);
            }
            if (addTile != null) {
                addPixelTile(groupAdd, addTile, pixelPosX, pixelPosY, null, null, null, null, null, null);
            }
            if (onBounds != null) {
                onBounds(xmin, xmax, ymin, ymax, pxmin, pxmax, pymin, pymax);
            }
        }, null, null);
    }

    public function addWater(): Void {
        var _capturedThis: level.disp.Cliff = this;
        var w: light.Water = new light.Water(null);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Data.Wrap.Repeat);
        w.shader.normal = t;
        var tileBackStretch: h2d.Tile = this.level.slib.getTile("backWater").clone();
        var gStretch: h2d.Bitmap = new h2d.Bitmap(tileBackStretch, w);
        gStretch.x = 0.0;
        gStretch.y = this.horizonY + 24.0 + 2.0;
        gStretch.scaleY = (this.frontY - this.horizonY) / tileBackStretch.height;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var scaleX: Int = Math.ceil(lmapBounds.xMax - lmapBounds.xMin);
        gStretch.scaleX = scaleX;
        gStretch.x = 0.0;
        gStretch.set_tileWrap(true);
        gStretch.blendMode = h2d.BlendMode.None;
        var tile: h2d.Tile = this.level.slib.getTile("bridgeWaterGradient").clone();
        var g: h2d.Bitmap = new h2d.Bitmap(tile, w);
        g.x = 0.0;
        g.y = this.horizonY + 24.0 + 2.0;
        g.scaleY = (this.frontY - this.horizonY) / tile.height;
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        var scaleX2: Int = Math.ceil(lmapBounds2.xMax - lmapBounds2.xMin);
        g.scaleX = scaleX2;
        g.x = 0.0;
        g.set_tileWrap(true);
        g.blendMode = h2d.BlendMode.None;
        (cast ((g : h2d.Drawable).addShader(w.shader)) : shader.SSReflection);
        this.level.scroller.hasReflectBg = true;
        this.level.scroller.reflectFarY = this.horizonY;
        this.level.scroller.reflectNearY = this.frontY;
        this.level.scroller.reflectedDefaultY = this.mainY;
        this.level.scroller.addChildAt(w, Const.DP_FOREGROUND);
        var levelFx: Fx = this.level.fx;
        var x3: Null<Float> = null;
        var y5: Null<Float> = null;
        var tickS: Null<Float> = null;
        var e: libs.heaps.HParticle.Emitter = new libs.heaps.HParticle.Emitter("waterWave", 60);
        if (x3 != null) {
            e.x = cast(x3, Float);
        }
        if (y5 != null) {
            e.y = cast(y5, Float);
        }
        if (tickS != null) {
            e.tickS = cast(tickS, Float);
        }
        e.padding = 100;
        levelFx.emitters.push(e);
        e.activeCond = () -> {
        var viewport: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding: Int = e.padding;
        if (!(viewport.x + (viewport.wid >> 1) + padding < x2)) {
            var value: Float = viewport.x - (viewport.wid >> 1) - padding;
            var wid2: Float = e.wid;
            if (!(x2 + wid2 < value)) {
                if (!(viewport.y + (viewport.hei >> 1) + padding < y2)) {
                    var tickS2: Float;
                    tickS2 = viewport.y - (viewport.hei >> 1) - padding;
                    var hei2: Float;
                    hei2 = e.hei;
                    if (!(y2 + hei2 < tickS2)) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        var wid: Null<Float> = lmapBounds3.xMax - lmapBounds3.xMin;
        var hei: Null<Float> = this.frontY - this.horizonY;
        e.x = 0.0;
        e.y = this.horizonY + 24.0;
        if (wid != null) {
            e.wid = cast(wid, Float);
        }
        if (hei != null) {
            e.hei = cast(hei, Float);
        }
        if (hei == null && wid != null) {
            e.hei = cast(wid, Float);
        }
        e.tickS = 0.25;
        e.onUpdate = () -> {
        var i: Int = 0;
        while (i < 8) {
            i++;
            var this2: level.disp.Cliff = this;
            var level2: pr.Level = this2.level;
            var levelViewport: Viewport = this2.level.viewport;
            var wid2: Int = levelViewport.wid;
            var value2: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var this3: level.disp.Cliff = this;
            var level3: pr.Level = this3.level;
            var levelViewport2: Viewport = this3.level.viewport;
            var realX2: Float = levelViewport2.realX;
            var wid3: Int = levelViewport2.wid;
            var wid4: Float = levelViewport2.wid;
            var y5: Float = Math.random() * (realX2 + wid4 * 0.5 + 100.0 - value2);
            var x: Float = value2 + y5;
            var y2: Float = e.y;
            var y3: Float = e.y;
            var emitter: libs.heaps.HParticle.Emitter = e;
            var hei2: Float = emitter.hei;
            var levelFx2: Float = y3 + emitter.hei;
            var hei: Float = Math.random() * (levelFx2 - 1.0 - y2);
            var y: Float = y2 + hei;
            var emitter2: libs.heaps.HParticle.Emitter = e;
            var y4: Float = emitter2.y;
            var value3: Float = y - emitter2.y;
            var emitter3: libs.heaps.HParticle.Emitter = e;
            var hei3: Float = emitter3.hei;
            var z: Float = value3 / emitter3.hei;
            var this4: level.disp.Cliff = this;
            var level4: pr.Level = this4.level;
            this4.level.fx.waterWave(this.sbWaterFx, x, y, z);
        }
    };
        var levelFx2: Fx = this.level.fx;
        var x4: Null<Float> = null;
        var y6: Null<Float> = null;
        var tickS2: Null<Float> = null;
        var e2: libs.heaps.HParticle.Emitter = new libs.heaps.HParticle.Emitter("waterHalo", 60);
        if (x4 != null) {
            e2.x = cast(x4, Float);
        }
        if (y6 != null) {
            e2.y = cast(y6, Float);
        }
        if (tickS2 != null) {
            e2.tickS = cast(tickS2, Float);
        }
        e2.padding = 100;
        levelFx2.emitters.push(e2);
        e2.activeCond = () -> {
        var viewport: Viewport = levelFx2.viewport;
        var x2: Float = e2.x;
        var y2: Float = e2.y;
        var padding: Int = e2.padding;
        if (!(viewport.x + (viewport.wid >> 1) + padding < x2)) {
            var value: Float = viewport.x - (viewport.wid >> 1) - padding;
            var wid2: Float = e2.wid;
            if (!(x2 + wid2 < value)) {
                if (!(viewport.y + (viewport.hei >> 1) + padding < y2)) {
                    var tickS2: Float;
                    tickS2 = viewport.y - (viewport.hei >> 1) - padding;
                    var hei2: Float;
                    hei2 = e2.hei;
                    if (!(y2 + hei2 < tickS2)) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        var wid5: Null<Float> = lmapBounds4.xMax - lmapBounds4.xMin;
        var this4: Null<Float> = this.frontY - this.horizonY;
        e2.x = 0.0;
        e2.y = this.horizonY + 24.0;
        if (wid5 != null) {
            e2.wid = cast(wid5, Float);
        }
        if (this4 != null) {
            e2.hei = cast(this4, Float);
        }
        if (this4 == null && wid5 != null) {
            e2.hei = cast(wid5, Float);
        }
        e2.tickS = 0.25;
        e2.onUpdate = () -> {
        var levelViewport: Viewport = _capturedThis.level.viewport;
        var value4: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
        var levelViewport2: Viewport = _capturedThis.level.viewport;
        var value5: Float = levelViewport2.realX + levelViewport2.wid * 0.5 + 100.0;
        var x: Float = value4 + Math.random() * (value5 - value4);
        var y2: Float = e2.y;
        var emitter: Float = e2.y + e2.hei;
        var y: Float = y2 + Math.random() * (emitter - 1.0 - y2);
        var z: Float = (y - e2.y) / e2.hei;
        _capturedThis.level.fx.waterHalo(_capturedThis.sbWaterFx, x, y, z, null);
    };
    }

    public function renderFrontRocks(): Void {
        var levelSlib: SpriteLib = this.level.slib;
        var rtStartFrame:Int = 0;
        if (rtStartFrame < 0 || !levelSlib.groups.exists("rockGard") || (levelSlib.groups.get("rockGard") : LibGroup).frames.length <= rtStartFrame) {
            throw "Unknown group " + "rockGard";
        }
        var frames: Int = (levelSlib.groups.get("rockGard") : LibGroup).frames.length;
        var n: Int = 55;
        var pos: Array<Array<Float>> = ([] : Array<Array<Float>>);
        for (i in 0...n) {
            var lmapBounds: h2d.col.Bounds;
            lmapBounds = this.lmap.bounds;
            var value = (lmapBounds.xMax - lmapBounds.xMin) * (i / n);
            var rng2: Rand;
            rng2 = this.rng;
            var lmapBounds2: h2d.col.Bounds;
            lmapBounds2 = this.lmap.bounds;
            var value2 = (lmapBounds2.xMax - lmapBounds2.xMin) * 0.6 / n;
            var flag: Null<Bool>;
            flag = true;
            if (flag == null) {
                flag = false;
            }
            var seed = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed;
            var rtMod = ((Std.int(seed) & 1073741823) : Int) % 10007;
            var value3:Float = rtMod / 10007.0 * value2;
            var n2: Int;
            if (cast(flag, Bool)) {
                var seed2 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = seed2;
                var value4 = ((Std.int(seed2) & 1073741823) % 2) * 2 - 1;
                n2 = value4;
            } else {
                n2 = 1;
            }
            var rng3: Rand;
            rng3 = this.rng;
            var water: h2d.col.Bounds;
            water = this.water;
            var value4 = Std.int(water.yMax - water.yMin + 2.0);
            var seed3 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = seed3;
            pos.push(([value + value3 * n2, 2 + ((Std.int(seed3) & 1073741823) : Int) % ((value4 - 2 + 1) : Int)] : Array<Float>));
        }
        pos.sort(function(a:Array<Float>,b:Array<Float>):Int {
            if (a[1] < b[1]) {
                return -1;
            }
            return (a[1] > b[1] ? 1 : 0);
        });
        for (i in 0...pos.length) {
            var frame: Int;
            frame = i % frames;
            if (frame == 1) {
                continue;
            }
            var t: h2d.Tile;
            t = this.level.slib.getTile("rockGard", frame, 0.5, 1.0, null);
            var dpForegroundFx: Int;
            dpForegroundFx = Const.DP_FOREGROUND_FX;
            var p: Parallax;
            p = super.createParallax(dpForegroundFx, 1.0 + pos[i][1] * 0.08, cast 1);
            {
                var seed = this.horizonY + pos[i][1] * 24.0 + 3.0;
                p.x = pos[i][0];
                p.y = seed;
            }
            var bmp: h2d.Bitmap;
            bmp = new h2d.Bitmap(t, p);
            bmp.color = new h3d.Vector(0.5, 0.5, 0.8, 1.0);
            bmp.blendMode = h2d.BlendMode.None;
            super.applyLayerConf(bmp, "MainFrontWalls");
        }
    }
}

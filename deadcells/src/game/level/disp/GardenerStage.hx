// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.disp.Cliff;
import libs.heaps.HParticle.Emitter;
import libs.Rand;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.TopFx;

class GardenerStage extends Cliff {
    public var speedMult: Float;
    public var oldSpeedMult: Float;
    public var sbFront: HSpriteBatch;
    public var sbBrumeFront: HSpriteBatch;
    public var sbRoses: HSpriteBatch;
    public var tileRoses: Array<HSpriteBE>;
    public var outsideRatio: Float;
    public var transitionTime: Float;
    public var rosePerCase: Int;
    public var customParallaxBounds: h2d.col.Bounds;
    public var vitrauxPos: h2d.col.Point;

    public function new(p: pr.Level, map: LevelMap, biome: String, biome_outside: String) {
        this.rosePerCase = 3;
        this.transitionTime = 2.0;
        this.outsideRatio = 1.0;
        super(p, map, biome, biome_outside);
        var levelData = Data.level.byId.get("GardenerStage");
        this.parallaxInfo = levelData.parallax;
        this.speedMult = 1.0;
        this.oldSpeedMult = 1.0;
        var tw: Tweenie = new Tweenie(60.0);
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbFront = new HSpriteBatch(levelSlib.pages[0], null);
        var levelSlib2: SpriteLib = this.level.slib;
        if (levelSlib2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbBrumeFront = new HSpriteBatch(levelSlib2.pages[0], null);
        var levelMap: LevelMap = this.level.map;
        var bounds2: h2d.col.Bounds = new h2d.col.Bounds();
        var flag: Bool = true;
        for (room in levelMap.rooms) {
            for (marker in (cast room.markers : Array<Marker>)) {
                if (marker.kind == "ReflectWater") {
                    var xMin: Int;
                    xMin = room.x + marker.cx;
                    var yMin: Int;
                    yMin = room.y + marker.cy;
                    if (flag || xMin < bounds2.xMin) {
                        bounds2.xMin = xMin;
                    }
                    if (flag || yMin < bounds2.yMin) {
                        bounds2.yMin = yMin;
                    }
                    if (flag || xMin + marker.width > bounds2.xMax) {
                        bounds2.xMax = xMin + marker.width;
                    }
                    if (flag || yMin + marker.height > bounds2.yMax) {
                        bounds2.yMax = yMin + marker.height;
                    }
                    flag = false;
                }
            }
        }
        this.water = bounds2;
        this.horizonY = this.water.yMin * 24.0;
        this.mainY = this.horizonY + 24.0 + 2.0;
        this.frontY = this.water.yMax * 24.0;
        this.level.map.viewportRect.yMax = 65;
        this.tileRoses = ([] : Array<HSpriteBE>);
        var s: TopFx = new TopFx(null);
        this.level.scroller.addChildAt(s, Const.DP_ROOM_MAIN_FX);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbWaterFx = new HSpriteBatch(assetsFx.pages[0], s);
        this.sbWaterFx.hasRotationScale = true;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var bounds3: h2d.col.Bounds = new h2d.col.Bounds();
        bounds3.xMin = lmapBounds.xMin;
        bounds3.yMin = lmapBounds.yMin;
        bounds3.xMax = lmapBounds.xMax;
        bounds3.yMax = lmapBounds.yMax;
        this.customParallaxBounds = bounds3;
        this.customParallaxBounds.yMax = this.horizonY + 120.0;
    }

    public override function addWater(): Void {
        var _capturedThis: level.disp.GardenerStage = this;
        var w: light.Water = new light.Water(null);
        var t: h3d.mat.Texture = hxd.Res.rgbCloud.toTexture();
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
            var this2: level.disp.GardenerStage = this;
            var level2: pr.Level = this2.level;
            var levelViewport: Viewport = this2.level.viewport;
            var wid2: Int = levelViewport.wid;
            var value2: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var this3: level.disp.GardenerStage = this;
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
            var dy: Float = y - emitter2.y;
            var emitter3: libs.heaps.HParticle.Emitter = e;
            var hei3: Float = emitter3.hei;
            var z: Float = dy / emitter3.hei;
            var this4: level.disp.GardenerStage = this;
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

    public override function render(): Void {
        super.render();
        this.addWater();
        this.renderFrontRocks();
    }

    public override function addScroller(z: DecoZone): Void {
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int;
            mcx = r.x + m.cx;
            var mcy: Int;
            mcy = r.y + m.cy;
            var px: Int;
            px = mcx * 24;
            var py: Int;
            py = mcy * 24;
            var width: Int;
            width = m.width * 24;
            var height: Int;
            height = m.height * 24;
            var mCustomId: String;
            mCustomId = m.customId;
            var beGlow: HSpriteBE;
            switch (mCustomId) {
                case "arbre":
                    super.addTile(this.groupBackWallProps2, m.customId, mcx - 1, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeBrokenLeft":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeBrokenRight":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeCollumn1":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeCollumn2":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeLeft":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeMiddle":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeRight":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "brumeBack":
                    this.level.fx.addBrumeEmitter(px, py, width, height, false);
                case "brumeFront":
                    this.level.fx.addBrumeEmitter(px, py, width, height, true);
                case "domeEXT":
                    super.addTile(this.groupFrontWalls, m.customId, mcx - 1, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "domebackwall":
                    super.addTile(this.groupBackWalls, m.customId, mcx - 2, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "fiolle":
                    super.addTile(this.groupAlpha, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "peinturevitraux":
                    super.addTile(this.groupBackWallProps, m.customId, mcx - 7, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "roses":
                    this.addRoses(m.width, mcx - 1, mcy, m.xr, m.yr, false);
                case "rosesArena":
                    this.addRoses(m.width, mcx - 1, mcy, m.xr, m.yr, true);
                case "vitrauxRAYS":
                    beGlow = super.addFX("vitrauxRAYS", mcx - 7, mcy - 4, m.xr, m.yr);
                    this.vitrauxPos = new h2d.col.Point((mcx - 7) * 24 + 5, (mcy - 4) * 24);
                    beGlow.x = this.vitrauxPos.x;
                    beGlow.y = this.vitrauxPos.y;
                default:
                    continue;
            }
        }
    }

    public function addRoses(width: Int, _cx: Int, _cy: Int, _xr: Float, _yr: Float, arena: Bool = false): Void {
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbRoses = new HSpriteBatch(levelSlib.pages[0], null);
        this.sbRoses.hasRotationScale = true;
        if (arena) {
            this.rosePerCase = 4;
        }
        for (i in 0...width) {
            if (!arena) {
                this.rosePerCase = Std.random(3);
            }
            var j: Int;
            j = 0;
            var rosePerCase: Int;
            rosePerCase = this.rosePerCase;
            while (j < rosePerCase) {
                j++;
                var randString: String;
                randString = Std.string(Std.random(5));
                var levelSlib2: SpriteLib;
                levelSlib2 = this.level.slib;
                var sbRoses: HSpriteBatch;
                sbRoses = this.sbRoses;
                var string: String;
                string = Std.string(randString);
                var str: String;
                str = "Rose" + string;
                var n: Null<Int>;
                n = 0;
                var centerFactorX: Null<Float>;
                centerFactorX = 0.5;
                var centerFactorY: Null<Float>;
                centerFactorY = 1.0;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (n == null) {
                    n = 0;
                }
                var tile: h2d.Tile;
                tile = sbRoses.tile;
                var isDisposed: Bool;
                isDisposed = sbRoses.tile.isDisposed();
                if (isDisposed && levelSlib2.pages.length == 1) {
                    sbRoses.tile.setTexture(levelSlib2.pages[0].innerTex);
                }
                var spRose: HSpriteBE;
                spRose = new HSpriteBE(sbRoses, levelSlib2, str, n);
                var pivot: SpritePivot;
                pivot = spRose.pivot;
                pivot.centerFactorX = cast(centerFactorX, Float);
                pivot.centerFactorY = cast(centerFactorY, Float);
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                spRose.updateTile();
                var posX: Float;
                posX = (_cx + i + 1) * 24 + (_xr + (-0.5 + Math.random())) * 24.0;
                var posY: Float;
                posY = _cy * 24 + (_yr + 0.8 + Math.random() * 0.3) * 24.0;
                spRose.x = posX;
                spRose.y = posY;
                this.tileRoses.push(spRose);
            }
        }
        this.level.scroller.addChildAt(this.sbRoses, Const.DP_FOREGROUND);
        this.level.scroller.under(this.sbRoses);
    }

    public override function getCurrentNearBorderRatio(clamped: Bool = true): Float {
        return this.outsideRatio;
    }

    public override function getNearBorderRatioAtPos(px: Float, py: Float, clamped: Bool = true): Float {
        return this.getCurrentNearBorderRatio();
    }

    public override function getParallaxBounds(inf: Data.Level_parallax): h2d.col.Bounds {
        if (StringTools.startsWith(inf.name.toString(), "GS_Cloud")) {
            return this.lmap.bounds;
        }
        return this.customParallaxBounds;
    }

    public override function renderParallax(inf: Data.Level_parallax, parallaxName: String): Void {
        var none: h2d.BlendMode;
        var infName: String;
        var index: Int;
        if (!(inf.name != Data.Level_parallaxKind.GS_Cloud0_FX && inf.name != Data.Level_parallaxKind.GS_Cloud1_FX && inf.name != Data.Level_parallaxKind.GS_Cloud2_FX && inf.name != Data.Level_parallaxKind.GS_Cloud3_FX)) {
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
            var infBlendMode: Int = inf.blendMode.toInt();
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
            if (inf.name == Data.Level_parallaxKind.GS_Cloud0_FX) {
                this.frontLightningFxInf = { spriteBatch: spriteBatch, inf: inf };
            } else {
                infName = inf.name.toString();
                switch (infName) {
                    case "GS_Cloud1_FX":
                        index = 2;
                    case "GS_Cloud2_FX":
                        index = 1;
                    case "GS_Cloud3_FX":
                        index = 0;
                    default:
                        throw "Shouldn't be happening";
                }
                this.lightningFxInf[index] = { spriteBatch: spriteBatch, inf: inf };
            }
        } else {
            super.renderParallax(inf, parallaxName);
        }
    }

    public override function onAddParallax(inf: Data.Level_parallax, p: Parallax, pg: ParallaxGroup): Void {
        if (inf.name != Data.Level_parallaxKind.GS_Cloud1_Lighted && inf.name != Data.Level_parallaxKind.GS_LighthouseSea1_LightedB && inf.name != Data.Level_parallaxKind.GS_Cloud2_Lighted && inf.name != Data.Level_parallaxKind.GS_Cloud3_Lighted) {
            if (inf.name == Data.Level_parallaxKind.GS_Cloud0_Lighted || inf.name == Data.Level_parallaxKind.GS_BoatsSea0_Lighted || inf.name == Data.Level_parallaxKind.GS_BoatsSea1_Lighted || inf.name == Data.Level_parallaxKind.GS_LighthouseSea1_LightedF || inf.name == Data.Level_parallaxKind.GS_LightningGradient) {
                if (this.lightningParallaxes[3] == null) {
                    this.lightningParallaxes[3] = { parallaxes: ([] : Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>), curAlpha: 0.0, isBackgroundLayer: false };
                }
                var data: { @:optional var maxAlpha: Null<Float>; @:optional var parallax: Parallax; @:optional var parallaxGroup: ParallaxGroup; };
                data = { parallax: p, parallaxGroup: pg, maxAlpha: inf.props.alpha };
                if (inf.name != Data.Level_parallaxKind.GS_LightningGradient) {
                    this.lightningParallaxes[3].parallaxes.push(data);
                }
                this.frontLightningParallaxes.push(data);
            }
        } else {
            var infName: String = inf.name.toString();
            var index: Int;
            switch (infName) {
                case "GS_Cloud2_Lighted":
                    index = 1;
                case "GS_Cloud3_Lighted":
                    index = 0;
                case "GS_Cloud1_Lighted", "GS_LighthouseSea1_LightedB":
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

    public override function renderFrontRocks(): Void {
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
            var dpForeground: Int;
            dpForeground = Const.DP_FOREGROUND;
            var p: Parallax;
            p = super.createParallax(dpForeground, 1.0 + pos[i][1] * 0.08, cast 1);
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

    public override function updateBiomeFx(): Void {
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero == null) {
            return;
        }
        if (hero.cd == null) {
            return;
        }
        if (hero.cd.has("fatalFalling")) {
            return;
        }
        var cx: Int;
        var cy: Int;
        if (hero.cy > 58 && !hero.cd.has("fatalFalling")) {
            hero.onFatalFallStart();
            this.level.fx.waterHeavyHit((hero.cx + hero.xr) * 24.0, (this.water.yMin + 1.0) * 24.0);
            return;
        }
        var tileRoses: Array<HSpriteBE>;
        tileRoses = cast this.tileRoses;
        var i: Int;
        for (e in tileRoses) {
            var heroX: Float;
            heroX = (hero.cx + hero.xr) * 24.0;
            var heroY: Float;
            heroY = (hero.cy + hero.yr) * 24.0;
            var eX: Float;
            eX = e.x;
            var value3: Float;
            value3 = e.y + 10.0;
            var dist: Float;
            dist = Math.sqrt((heroX - eX) * (heroX - eX) + (heroY - value3) * (heroY - value3));
            if (dist > 16.0) {
                continue;
            }
            var flag: Bool;
            if (dist <= 16.0 && Math.abs(hero.dx) > 0.0) {
                if (hero._level != null) {
                    var levelMap: LevelMap = (hero._level == null ? null : hero._level.map);
                    if (levelMap != null) {
                        var levelMap2: LevelMap = (hero._level == null ? null : hero._level.map);
                        var heroCx: Int;
                        heroCx = hero.cx;
                        var belowHeroCy: Int;
                        belowHeroCy = hero.cy + 1;
                        var levelMap3: LevelMap;
                        var cx2: Int;
                        var cy2: Int;
                        if ((levelMap2.hasColl(heroCx, belowHeroCy)) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0) {
                            flag = true;
                        } else {
                            if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                                if (hero._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = hero._level.map;
                                }
                                cx2 = hero.cx;
                                cy2 = hero.cy;
                                if (cx2 >= 0 && cx2 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei) {
                                    flag = levelMap3.collisions[cx2 + cy2 * levelMap3.wid] & 512 != 0;
                                } else {
                                    flag = false;
                                }
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag) {
                var r: Float;
                r = 0.2 + Math.random() * 0.45;
                var fakeDx: Float;
                fakeDx = 0.2 + Math.random() * 0.45;
                if (e.rotation == 0.0) {
                    var levelTw: Tweenie;
                    levelTw = this.level.tw;

                    levelTw.createMs(e.rotation, Math.PI / 2.75 * (-1 + Std.random(3)), TType.TElasticEnd, 400.0);
                }
                i = 0;
                var random2: Int;
                random2 = Std.random(2);
                while (i < random2) {
                    i++;
                    this.level.fx.swampRosesPetals((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, 8661076, -2.5);
                }
            }
        }
        var roomAt: Room;
        if (hero._level == null) {
            roomAt = null;
        } else {
            var levelMap4: LevelMap = (hero._level == null ? null : hero._level.map);
            roomAt = levelMap4.getRoomAt(hero.cx, hero.cy);
        }
        if (roomAt == null) {
            return;
        }
        var roomAt2: Room;
        if (hero._level == null) {
            roomAt2 = null;
        } else {
            var levelMap5: LevelMap = (hero._level == null ? null : hero._level.map);
            roomAt2 = levelMap5.getRoomAt(hero.cx, hero.cy);
        }
        var isInside: Bool = roomAt2.hasMarker("BossSpot", null);
        var roomAt3: Room;
        if (hero._level == null) {
            roomAt3 = null;
        } else {
            var levelMap6: LevelMap = (hero._level == null ? null : hero._level.map);
            roomAt3 = levelMap6.getRoomAt(hero.cx, hero.cy);
        }
        if (roomAt3.hasMarker("HiddenTrigger", null)) {
            isInside = true;
        }
        var speed: Float = this.tmod / this.transitionTime / 10.0;
        this.outsideRatio += (isInside ? -1 : 1) * speed;
        this.outsideRatio = Math.max(0.0, this.outsideRatio);
        this.outsideRatio = Math.min(1.0, this.outsideRatio);
        if (!isInside) {
            var ConstGRID: Int = 24;
            var nbGouttes: Int = 10 + Std.random(11);
            var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
            var indexX: Int = Std.int((lmapBounds.xMax - lmapBounds.xMin) / 24.0);
            i = 0;
            while (i < nbGouttes) {
                i++;
                cx = Std.random(indexX + 1);
                var nextYMin: Int;
                nextYMin = Std.int(this.water.yMin + 1.0);
                var random3: Int;
                random3 = Std.random(Std.int(this.water.yMax) - nextYMin + 1);
                cy = nextYMin + random3;
                this.level.fx.waterSmallHit(cx * 24, cy * 24, false);
            }
        }
        super.updateBiomeFx();
    }

    public override function decorateLevel(): Void {
    }
}

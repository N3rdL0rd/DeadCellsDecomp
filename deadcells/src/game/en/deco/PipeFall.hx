// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class PipeFall extends en.Deco {
    public static var __eclids: Array<Int> = [33483, 56110, 38538];

    public var cont: h2d.Object;
    public var water: h2d.Bitmap;
    public var top: HSprite;
    public var spec: HSprite;
    @:s public var heiWater: Int;
    @:s public var widWater: Int;
    @:s public var speedWater: Float;
    @:s public var waterSurfaceY: Float;
    public var forCastle: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, h: Int, _bForCastle: Bool = false) {
        super(lvl, x, y);
        if (!_bForCastle) {
            this.hei = 24 * (h + 4);
            this.heiWater = Std.int(24.0 * (1.0 + Math.random() * (h - 3 - 1.0)));
        } else {
            this.heiWater = h * 24;
            this.forCastle = true;
        }
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        this.waterSurfaceY = levelMap.getWaterSurfaceY(this.cx, this.cy);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var slib: SpriteLib = this._level.slib;
        var xr: Null<Float> = 0.5;
        var yr: Null<Float> = (this.forCastle ? 0.5 : cast 1);
        super.initSprite(slib, "pipeFront", xr, yr, Const.DP_ROOM_WALLS, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var tileWater: h2d.Tile = hxd.Res.pipeFrontWater.toTile().clone();
        this.widWater = tileWater.width;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var color: Int = levelMap.biome.water;
        this.cont = new h2d.Object(null);
        var cont2: h2d.Object = this.cont;
        cont2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        cont2.y = this.waterSurfaceY - this.heiWater;
        var cont3: h2d.Object = this.cont;
        var scaleX: Float = 0.6 + Math.random() * 0.20000000000000007;
        cont3.scaleX = scaleX;
        this._level.scroller.addChildAt(this.cont, Const.DP_ROOM_BACK_DECO);
        tileWater.setSize(this.widWater, this.heiWater);
        this.water = new h2d.Bitmap(tileWater, this.cont);
        this.water.set_tileWrap(true);
        var alpha: Float = 0.5 + Math.random() * 0.19999999999999996;
        this.water.alpha = alpha;
        var water: h2d.Bitmap = this.water;
        water.x = -32.0;
        var waterColor: h3d.Vector = this.water.color;
        var level2: pr.Level = this._level;
        var color2: Int = Std.int(255.0) << 24 | color;
        waterColor.x = (color2 >> 16 & 255) / 255.0;
        waterColor.y = (color2 >> 8 & 255) / 255.0;
        waterColor.z = (color2 & 255) / 255.0;
        waterColor.w = (color2 >>> 24) / 255.0;
        this._level.lDisp.applyLayerConf(this.water, "MainBackWalls", true);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "pipeWaterTop", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.top = hSprite;
        var top2: HSprite = this.top;
        top2.x = this.cont.x;
        top2.y = this.cont.y;
        var top3: HSprite = this.top;
        top3.scaleX = this.cont.scaleX;
        this.top.alpha = this.water.alpha;
        var topColor: h3d.Vector = this.top.color;
        var value3: Null<Float> = 1.0;
        if (value3 == null) {
            value3 = 1.0;
        }
        var color3: Int = Std.int(cast(value3, Float) * 255.0) << 24 | color;
        topColor.x = (color3 >> 16 & 255) / 255.0;
        topColor.y = (color3 >> 8 & 255) / 255.0;
        topColor.z = (color3 & 255) / 255.0;
        topColor.w = (color3 >>> 24) / 255.0;
        this._level.scroller.addChildAt(this.top, Const.DP_ROOM_BACK_DECO);
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.fx, "pipeWaterSpec", 0, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.spec = hSprite2;
        this.spec.get_anim().play("pipeWaterSpec", null, null).loop(null);
        this.spec.get_anim().genSpeed = 0.2;
        var spec2: HSprite = this.spec;
        spec2.x = this.cont.x + 3.0;
        spec2.y = this.cont.y + 8.0;
        var spec3: HSprite = this.spec;
        spec3.scaleX = this.cont.scaleX;
        var specColor: h3d.Vector = this.spec.color;
        var value4: Null<Float> = 1.0;
        if (value4 == null) {
            value4 = 1.0;
        }
        var color4: Int = Std.int(cast(value4, Float) * 255.0) << 24 | color;
        specColor.x = (color4 >> 16 & 255) / 255.0;
        specColor.y = (color4 >> 8 & 255) / 255.0;
        specColor.z = (color4 & 255) / 255.0;
        specColor.w = (color4 >>> 24) / 255.0;
        this._level.scroller.addChildAt(this.spec, Const.DP_ROOM_BACK_DECO);
        this.speedWater = 3.0 + Math.random() * 2.0;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.top != null) {
            this.top.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.spec != null) {
            this.spec.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.water != null) {
            this.water.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.cont != null) {
            this.cont.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.y = this.cont.y + 31.0;
        this.water.tile.setPosition(0, Std.int(pr.Game.ME.ftime * -this.speedWater));
        if (!this.cd.hasSetF("wfx", 0.15 * this.cd.baseFps, false)) {
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.35 + 0.0 * (this.widWater / 3.0), this.waterSurfaceY);
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.35 + this.widWater / 3.0, this.waterSurfaceY);
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.35 + 2.0 * (this.widWater / 3.0), this.waterSurfaceY);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.PipeFall.__eclids;
    }
}

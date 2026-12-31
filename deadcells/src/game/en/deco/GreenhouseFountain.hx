// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class GreenhouseFountain extends en.Deco {
    public static var __eclids: Array<Int> = [1039, 56110, 38538];

    public var cont: h2d.Object;
    public var water: h2d.Bitmap;
    public var smallWater: h2d.Bitmap;
    public var top: HSprite;
    public var spec: HSprite;
    @:s public var heiWater: Int;
    @:s public var widWater: Int;
    @:s public var speedWater: Float;
    @:s public var waterSurfaceY: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, h: Int) {
        super(lvl, x, y);
        super.setPosCase(x, y, 0.0, 0.0);
        this.hei = 24 * (h + 4);
        this.heiWater = 34;
        this.waterSurfaceY = 24.0 * (this.cy + 4.3);
        this.onScreenPadding = 144;
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.addAmbientPoint((cast loader.loadCache("sfx/env/garden_fountain.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.2);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var slib2: SpriteLib = this._level.slib;
        var var4: Int = Const.DP_ROOM_WALLS;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(slib2, "fountainWall", 0.5, 0.0, var4, null, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/greenhouse_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var tileWater: h2d.Tile = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        var smallTileWater: h2d.Tile = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        this.widWater = tileWater.width;
        var var30: LevelMap = (this._level == null ? null : this._level.map);
        var color: Int = var30.biome.water;
        this.cont = new h2d.Object(null);
        var cont2: h2d.Object = this.cont;
        cont2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        cont2.y = this.waterSurfaceY - this.heiWater;
        var cont3: h2d.Object = this.cont;
        var var83: Float = 0.4 + Math.random() * 0.19999999999999996;
        cont3.scaleX = var83;
        this._level.scroller.addChildAt(this.cont, Const.DP_ROOM_BACK_DECO);
        tileWater.setSize(this.widWater, this.heiWater);
        this.water = new h2d.Bitmap(tileWater, this.cont);
        this.water.set_tileWrap(true);
        var var93: Float = 0.5 + Math.random() * 0.19999999999999996;
        this.water.alpha = var93;
        var water2: h2d.Bitmap = this.water;
        water2.x = -25.0;
        var waterColor: h3d.Vector = this.water.color;
        var var98: pr.Level = this._level;
        var var34: Int = Std.int(255.0) << 24 | color;
        waterColor.x = (var34 >> 16 & 255) / 255.0;
        waterColor.y = (var34 >> 8 & 255) / 255.0;
        waterColor.z = (var34 & 255) / 255.0;
        waterColor.w = (var34 >>> 24) / 255.0;
        this._level.lDisp.applyLayerConf(this.water, "MainBackWalls", true);
        smallTileWater.setSize(6, 12);
        this.smallWater = new h2d.Bitmap(smallTileWater, this.cont);
        this.smallWater.set_tileWrap(true);
        var var137: Float = 0.5 + Math.random() * 0.19999999999999996;
        this.smallWater.alpha = var137;
        var smallWater2: h2d.Bitmap = this.smallWater;
        smallWater2.y = -12.0;
        var smallWaterColor: h3d.Vector = this.smallWater.color;
        var var143: pr.Level = this._level;
        var34 = Std.int(255.0) << 24 | color;
        smallWaterColor.x = (var34 >> 16 & 255) / 255.0;
        smallWaterColor.y = (var34 >> 8 & 255) / 255.0;
        smallWaterColor.z = (var34 & 255) / 255.0;
        smallWaterColor.w = (var34 >>> 24) / 255.0;
        this._level.lDisp.applyLayerConf(this.smallWater, "MainBackWalls", true);
        var var177: Null<Float> = 0.5;
        var var179: Null<Float> = 0.5;
        if (var179 == null) {
            var179 = 0.0;
        }
        if (var177 == null) {
            var177 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "pipeWaterSpec", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var177, Float);
        pivot2.centerFactorY = cast(var179, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.spec = hSprite;
        this.spec.get_anim().play("pipeWaterSpec", null, null).loop(null);
        this.spec.get_anim().genSpeed = 0.2;
        var spec2: HSprite = this.spec;
        spec2.x = this.cont.x + 6.0;
        spec2.y = this.cont.y + 7.0;
        var spec3: HSprite = this.spec;
        spec3.scaleX = this.cont.scaleX + 0.1;
        var specColor: h3d.Vector = this.spec.color;
        var var220: Null<Float> = 1.0;
        if (var220 == null) {
            var220 = 1.0;
        }
        var var228: Int = Std.int(cast(var220, Float) * 255.0) << 24 | color;
        specColor.x = (var228 >> 16 & 255) / 255.0;
        specColor.y = (var228 >> 8 & 255) / 255.0;
        specColor.z = (var228 & 255) / 255.0;
        specColor.w = (var228 >>> 24) / 255.0;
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
        this.water.tile.setPosition(0, Std.int(pr.Game.ME.ftime * -this.speedWater));
        this.smallWater.tile.setPosition(0, Std.int(pr.Game.ME.ftime * -this.speedWater));
        if (!this.cd._hasSetF(411041792, 0.15 * this.cd.baseFps, false)) {
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.3 + 0.0 * (this.widWater * 0.25), this.waterSurfaceY);
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.3 + this.widWater * 0.25, this.waterSurfaceY);
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.3 + 2.0 * (this.widWater * 0.25), this.waterSurfaceY);
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.3 + 3.0 * (this.widWater * 0.25), this.waterSurfaceY);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.GreenhouseFountain.__eclids;
    }
}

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
        var slib: SpriteLib = this._level.slib;
        var dpRoomWalls: Int = Const.DP_ROOM_WALLS;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(slib, "fountainWall", 0.5, 0.0, dpRoomWalls, null, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/greenhouse_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var tileWater: h2d.Tile = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        var smallTileWater: h2d.Tile = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        this.widWater = tileWater.width;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var color: Int = levelMap.biome.water;
        this.cont = new h2d.Object(null);
        var cont2: h2d.Object = this.cont;
        cont2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        cont2.y = this.waterSurfaceY - this.heiWater;
        var cont3: h2d.Object = this.cont;
        var scaleX: Float = 0.4 + Math.random() * 0.19999999999999996;
        cont3.scaleX = scaleX;
        this._level.scroller.addChildAt(this.cont, Const.DP_ROOM_BACK_DECO);
        tileWater.setSize(this.widWater, this.heiWater);
        this.water = new h2d.Bitmap(tileWater, this.cont);
        this.water.set_tileWrap(true);
        var alpha: Float = 0.5 + Math.random() * 0.19999999999999996;
        this.water.alpha = alpha;
        var water: h2d.Bitmap = this.water;
        water.x = -25.0;
        var waterColor: h3d.Vector = this.water.color;
        var level2: pr.Level = this._level;
        var n: Int = Std.int(255.0) << 24 | color;
        waterColor.x = (n >> 16 & 255) / 255.0;
        waterColor.y = (n >> 8 & 255) / 255.0;
        waterColor.z = (n & 255) / 255.0;
        waterColor.w = (n >>> 24) / 255.0;
        this._level.lDisp.applyLayerConf(this.water, "MainBackWalls", true);
        smallTileWater.setSize(6, 12);
        this.smallWater = new h2d.Bitmap(smallTileWater, this.cont);
        this.smallWater.set_tileWrap(true);
        var alpha2: Float = 0.5 + Math.random() * 0.19999999999999996;
        this.smallWater.alpha = alpha2;
        var smallWater: h2d.Bitmap = this.smallWater;
        smallWater.y = -12.0;
        var smallWaterColor: h3d.Vector = this.smallWater.color;
        var level3: pr.Level = this._level;
        n = Std.int(255.0) << 24 | color;
        smallWaterColor.x = (n >> 16 & 255) / 255.0;
        smallWaterColor.y = (n >> 8 & 255) / 255.0;
        smallWaterColor.z = (n & 255) / 255.0;
        smallWaterColor.w = (n >>> 24) / 255.0;
        this._level.lDisp.applyLayerConf(this.smallWater, "MainBackWalls", true);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "pipeWaterSpec", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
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
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n2: Int = Std.int(cast(value, Float) * 255.0) << 24 | color;
        specColor.x = (n2 >> 16 & 255) / 255.0;
        specColor.y = (n2 >> 8 & 255) / 255.0;
        specColor.z = (n2 & 255) / 255.0;
        specColor.w = (n2 >>> 24) / 255.0;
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

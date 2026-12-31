// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class GodRay extends en.Deco {
    public static var __eclids: Array<Int> = [41179, 56110, 38538];

    public var godRays: HSpriteBE;
    @:s public var baseAlpha: Float;
    @:s public var offsetAlpha: Float;
    @:s public var speedAlpha: Float;
    @:s public var dust: en.deco.Dust;
    @:s public var dustColor: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, baseAlpha: Float, offsetAlpha: Float, speedAlpha: Float, dust: en.deco.Dust, dustColor: Int) {
        super(lvl, x, y);
        this.speedAlpha = speedAlpha;
        this.offsetAlpha = offsetAlpha;
        this.baseAlpha = baseAlpha;
        this.dust = dust;
        this.dustColor = dustColor;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 0;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        if (fxMidAddSb.tile.isDisposed() && assetsFx.pages.length == 1) {
            fxMidAddSb.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(fxMidAddSb, assetsFx, "treasureGodRay", n);
        var pivot: SpritePivot = hSpriteBE.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        hSpriteBE.updateTile();
        this.godRays = hSpriteBE;
        this.godRays.x = (this.cx + this.xr) * 24.0;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var value: Float = levelMap.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = value * 24.0;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.godRays != null) {
            this.godRays.visible = !this.isOutOfGame && this.visible;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var gr: libs.heaps.slib.HSpriteBE = this.godRays;
        gr.a = this.baseAlpha + this.offsetAlpha * Math.cos(pr.Game.ME.ftime * this.speedAlpha);
        var enumIndex: Int = Type.enumIndex(this.dust);
        switch (enumIndex) {
            case 0:
                this._level.fx.bigChestDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, this.dustColor);
            case 1:
                this._level.fx.collectorDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dustColor);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.GodRay.__eclids;
    }
}

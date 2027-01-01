// This file has been completely decompiled.
package en.inter.exit;

import cine.ExitLevelWalk;
import level.LevelMap;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class DookuCastleExit extends en.inter.Exit {
    @:generated public static var __eclids: Array<Int> = [57465, 52268, 47977, 38538];

    public var tipOffX: Float = 0.0;
    public var tipOffY: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String) {
        super(lvl, x, y, destLevel, null, null);
        this.tipOffX = -12.0;
        this.tipOffY = -48.0;
        this.hei = 120.0;
    }

    public override function get_globalUiX(): Float {
        var value: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        return (value + this.tipOffX) * this._level.scroller.scaleX + this._level.scroller.x;
    }

    public override function get_globalUiY(): Float {
        var value: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        return (value + this.tipOffY) * this._level.scroller.scaleY + this._level.scroller.y;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var layer: Int = Const.DP_ROOM_WALLS;
        if (Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0) {
            layer = Const.DP_ROOM_BACK;
        }
        super.initSprite(this._level.slib, "exitBillboard", 0.5, cast 1, layer, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        var light: tool.EntityLight = super.createConfLight("Exit");
        if (this.destColor != null) {
            var destColor2: Int = cast(this.destColor, Int);
            light.invalidateDebug = true;
            light.l.setColor(destColor2);
            var assetsFx: SpriteLib = Assets.fx;
            var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
            var gadd: HSpriteBE = assetsFx.hbe_get(lDispSbAddProps, "exitGroundGlow", 0, (this.dir > 0 ? cast 1 : cast 0), 1.0);
            gadd.scaleX = this.dir;
            var px: Int = (this.dir > 0 ? this._level.map.viewportRect.xMax * 24 : this._level.map.viewportRect.xMin * 24);
            gadd.x = px;
            gadd.y = (this.cy + this.yr) * 24.0;
            var destColor3: Int = cast(this.destColor, Int);
            gadd.colorize(destColor3);
            gadd.a = 1.0;
        }
    }

    public override function onApplyOptions(): Void {
        super.onApplyOptions();
        super.disposeGfx();
        this.initGfx();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (by.isOnGround()) {
            return super.canBeActivated(by);
        }
        return false;
    }

    public override function startExitCinematic(hero: en.Hero): Void {
        new ExitLevelWalk(this._level.game, hero, this, this.destLevel);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.DookuCastleExit.__eclids;
    }
}

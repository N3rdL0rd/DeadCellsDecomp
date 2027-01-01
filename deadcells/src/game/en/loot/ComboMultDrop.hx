// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import ui.ScoreTip;
import libs.heaps.slib.SpritePivot;
import ui.icon.Icon;

class ComboMultDrop extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int): en.loot.ComboMultDrop {
        var e: en.loot.ComboMultDrop = new en.loot.ComboMultDrop(lvl, x, y);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [46918, 35645, 38538];

    public var col: Int = Const.color("ScoreColorDark");
    public var icon: Icon;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.tailColor = 7412989;
        this.needSightToMagnet = true;
        if (this.spr != null) {
            this.spr.setCenterRatio(0.5, 1.0);
        }
        @:bypassAccessor this.floating = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", null, null, null, null, null, null);
        this.icon = Icon.createItemIcon("ComboMultDrop", null);
        this.icon.setCenterRatio(0.5, cast 1);
        this._level.scroller.addChildAt(this.icon, this.curLayer);
        super.createLight(11106046, 1.4, cast 5, 0.8);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.icon != null) {
            this.icon.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        h.setAffectS(103, cast Const.value0("ScoreBonusDuration"), cast 0, null);
        this._level.fx.pickUpUpgrade(h, this.col, null);
        h.setHeadMode(tool.HeadMode.Electric(this.col, this.col), 0.5, null);
        this._level.fx.flashMask(this.col, 0.2);
        FlashLight.create(this._level, (h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, this.col, 192.0, cast 2, cast 2, null);
        this._level.fx.heroHeadPopFinal(h, this.col, null, null);
        this._level.viewport.shakeS(0.2, 0.8, 1.0);
        this._level.fx.dispShockWave((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, 10.0, null, null);
        new ScoreTip(h, null, null, true);
        Audio.ME.playUIEvent(hxd.Res.sfx.gpfeedback.daily_pickbonus, null);
    }

    public override function dispose(): Void {
        super.dispose();
        var icon: Icon = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var icon: Icon = this.icon;
        icon.x = this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0;
        icon.y = this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0;
        if (this.isOnGround() && !this.cd.hasSetS("shine", 0.1, false) && this.visible) {
            var fx: Fx = this._level.fx;
            fx.blueprintShine(this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 10.0, this.col);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.ComboMultDrop.__eclids;
    }
}

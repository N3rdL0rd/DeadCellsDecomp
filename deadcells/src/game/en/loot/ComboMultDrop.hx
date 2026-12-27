// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import ui.ScoreTip;
import libs.heaps.slib.SpritePivot;
import ui.icon.Icon;
class ComboMultDrop extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int): en.loot.ComboMultDrop {
        var e: en.loot.ComboMultDrop = new en.loot.ComboMultDrop(lvl, x, y);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [46918, 35645, 38538];

    public var col: Int;
    public var icon: Icon;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.col = 895743;
        super(lvl, x, y);
        this.tailColor = 7412989;
        this.needSightToMagnet = true;
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 1.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        this.floating = false;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.loot.ComboMultDrop);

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
        h.setAffectS(103, cast 15, cast 0, null);
        this._level.fx.pickUpUpgrade(h, this.col, null);
        h.setHeadMode(tool.HeadMode.Electric(this.col, this.col), 0.5, null);
        var var13: Null<Float> = 0.2;
        if (var13 == null) {
            var13 = 0.35;
        }
        this._level.fx.customMask(this.col, cast(var13, Float), 0.04, 0.1, 0.15000000000000002, null);
        FlashLight.create(this._level, (h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, this.col, 192.0, cast 2, cast 2, null);
        this._level.fx.heroHeadPopFinal(h, this.col, null, null);
        this._level.viewport.shakeS(0.2, 0.8, 1.0);
        this._level.fx.dispShockWave((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, 10.0, null, null);
        new ScoreTip(h, null, null, true);
        var audioRecv = Audio.ME;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playUIEvent((cast loader.loadCache("sfx/gpfeedback/daily_pickbonus.wav", hxd.res.Sound) : hxd.res.Sound), null);
    }

    public override function dispose(): Void {
        super.dispose();
        var icon2: Icon = this.icon;
        if (icon2 != null && icon2.parent != null) {
            icon2.parent.removeChild(icon2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var icon: Icon = this.icon;
        icon.posChanged = true;
        icon.x = this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0;
        icon.posChanged = true;
        icon.y = this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0;
        var onSlope: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        onSlope = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var m1: LevelMap = (this._level == null ? null : this._level.map);
                        onSlope = this.cx >= 0 && this.cx < m1.wid && this.cy >= 0 && this.cy < m1.hei && m1.collisions[this.cx + this.cy * m1.wid] & 512 != 0;
                    } else {
                        onSlope = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var m2: LevelMap = (this._level == null ? null : this._level.map);
                    onSlope = this.cx >= 0 && this.cx < m2.wid && this.cy >= 0 && this.cy < m2.hei && m2.collisions[this.cx + this.cy * m2.wid] & 512 != 0;
                } else {
                    onSlope = false;
                }
            } else {
                onSlope = false;
            }
        } else {
            onSlope = false;
        }
        if (onSlope && !this.cd._hasSetF(146800640, 0.1 * this.cd.baseFps, false) && this.visible) {
            var fx: Fx = this._level.fx;
            fx.blueprintShine(this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 10.0, this.col);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.ComboMultDrop.__eclids;
    }

    public override function getCLID(): Int {
        return en.loot.ComboMultDrop.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.col = 895743;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}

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
        var var4: Float;
        var var42: Float;
        var var9: LevelMap;
        var var49: LevelMap;
        var cx2: Int;
        var var52: Int;
        var yr2: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var77: LevelMap;
        var var79: Int;
        var var80: Int;
        var var27: Bool;
        var var102: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var118: Bool;
        var var124: Float;
        var var132: Float;
        super.postUpdate();
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        icon2.x = var4;
        icon2.posChanged = true;
        if (this.spr != null) {
            var42 = this.spr.y;
        } else {
            var42 = (this.cy + this.yr) * 24.0;
        }
        icon2.y = var42;
        if (this._level != null) {
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            if (var9 != null) {
                if (this._level == null) {
                    var49 = null;
                } else {
                    var49 = this._level.map;
                }
                cx2 = this.cx;
                var52 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var49.wid || var52 < 0 || var52 >= var49.hei || var49.collisions[cx2 + var52 * var49.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var13 = null;
                    } else {
                        var13 = this._level.map;
                    }
                    groundYr = var13.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var21 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var77 = null;
                            } else {
                                var77 = this._level.map;
                            }
                            var79 = this.cx;
                            var80 = this.cy;
                            var21 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var77 = null;
                        } else {
                            var77 = this._level.map;
                        }
                        var79 = this.cx;
                        var80 = this.cy;
                        var21 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
                    } else {
                        var21 = false;
                    }
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (var21) {
            var cd2: tool.Cooldown = this.cd;
            var var97: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(146800640)) {
                var27 = true;
            } else {
                var102 = Math.ffloor(var97 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(146800640);
                if (get2 == null || !(var102 < get2.frames) || !false) {
                    if (var102 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var102;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(146800640, var102);
                            cd2.fastCheck.set(146800640, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var27 = false;
            }
            var118 = !var27;
        } else {
            var118 = false;
        }
        if (var118 && this.visible) {
            var fx2: Fx = this._level.fx;
            if (this.spr != null) {
                var124 = this.spr.x;
            } else {
                var124 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var132 = this.spr.y;
            } else {
                var132 = (this.cy + this.yr) * 24.0;
            }
            fx2.blueprintShine(var124, var132 - 10.0, this.col);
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

// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;

class Gift extends en.Interactive {
    public static var __eclids: Array<Int> = [26054, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Gift);

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = 0.2 + Math.random() * 0.6000000000000001;
        this.frict = 0.7;
        this.hei = 60.0;
        this.radius = 36.0;
        this.baseWeight = 6.0;
        super.initLife(Std.int(cast 250), null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.dontStopBullets = true;
        this.onScreenPadding = 200;
        this.bumpResistance = 0.8;
        this.frict = 0.6;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var6: LevelMap;
        var var24: LevelMap;
        var cx2: Int;
        var var28: Int;
        var yr2: Float;
        var var9: LevelMap;
        var var52: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var var63: Int;
        if (this.life > 0 && !this.destroyed) {
            if (this._level != null) {
                if (this._level == null) {
                    var6 = null;
                } else {
                    var6 = this._level.map;
                }
                if (var6 != null) {
                    if (this._level == null) {
                        var24 = null;
                    } else {
                        var24 = this._level.map;
                    }
                    cx2 = this.cx;
                    var28 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var24.wid || var28 < 0 || var28 >= var24.hei || var24.collisions[cx2 + var28 * var24.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var9 = null;
                        } else {
                            var9 = this._level.map;
                        }
                        if (yr2 >= var9.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            return true;
                        }
                    }
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var52 = null;
                        } else {
                            var52 = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    cx3 = this.cx;
                    cy2 = this.cy;
                    if (cx3 >= 0 && cx3 < var52.wid && cy2 >= 0 && cy2 < var52.hei) {
                        var63 = var52.collisions[cx3 + cy2 * var52.wid];
                    } else {
                        return false;
                    }
                    return var63 & 512 != 0;
                }
            }
            return false;
        }
        return false;
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "christmasGift", 0.5, cast 1, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainAction");
        super.enableBar(12857172, false);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        super.colorBlink(16708028, cast 1, 0.25);
        var var22: Bool;
        if (this._level != null) {
            var var9: LevelMap;
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            if (var9 != null) {
                var var32: LevelMap;
                if (this._level == null) {
                    var32 = null;
                } else {
                    var32 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var36: Int;
                var36 = this.cy + 1;
                var var60: LevelMap;
                var var62: Int;
                var var63: Int;
                if (cx2 < 0 || cx2 >= var32.wid || var36 < 0 || var36 >= var32.hei || var32.collisions[cx2 + var36 * var32.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var13: LevelMap;
                    if (this._level == null) {
                        var13 = null;
                    } else {
                        var13 = this._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var13.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var22 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var60 = null;
                            } else {
                                var60 = this._level.map;
                            }
                            var62 = this.cx;
                            var63 = this.cy;
                            var22 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var60 = null;
                        } else {
                            var60 = this._level.map;
                        }
                        var62 = this.cx;
                        var63 = this.cy;
                        var22 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
                    } else {
                        var22 = false;
                    }
                }
            } else {
                var22 = false;
            }
        } else {
            var22 = false;
        }
        if (var22) {
            super.bump(-(Math.random() * 0.1) * a.dirSourceToTarget(), -(0.1 + Math.random() * 0.1), null);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Secouer", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.dx = Math.random() * 0.05 * (Std.random(2) * 2 - 1);
        this.dy = -(0.05 + Math.random() * 0.05);
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5 + Math.random() * 0.09999999999999998, null, null);
        this._level.viewport.bumpAng(-1.57, 0.4 + Math.random() * 0.29999999999999993);
    }

    public override function onDie(): Void {
        this._level.game.hero.curse(Std.int(cast 5), null);
        var e: en.inter.GiftSub = new en.inter.GiftSub(this._level, this.cx, this.cy);
        e.init();
        e.xr = this.xr;
        e.yr = this.yr;
        e.dy = -0.3;
        var var38: Int;
        if (this.lastAtkData != null) {
            var38 = this.lastAtkData.dirSourceToTarget();
        } else {
            var38 = Std.random(2) * 2 - 1;
        }
        var var45: Float = Math.random() * 0.2;
        e.dx = var38 * (0.2 + var45);
        var fx2: Fx = this._level.fx;
        var var52: Float = this.cx + this.xr;
        var var65: Float = (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0);
        var var18: Null<Int>;
        if (this.lastAtkData != null) {
            var18 = this.lastAtkData.dirSourceToTarget();
        } else {
            var18 = 0;
        }
        fx2.giftExplosion(var52 * 24.0, var65, 15523809, 13640757, var18);
        var var20: Null<Float> = 0.15;
        var var21: Null<Float> = 0.3;
        if (var21 == null) {
            var21 = 0.1;
        }
        if (var20 == null) {
            var20 = 0.35;
        }
        this._level.fx.customMask(5154541, cast(var20, Float), 0.04, cast(var21, Float), cast(var21, Float) * 1.5, null);
        this._level.viewport.shakeS(0.1, 0.3, 0.4);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/item_break4.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
        super.onDie();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Gift.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Gift.__clid;
    }
}

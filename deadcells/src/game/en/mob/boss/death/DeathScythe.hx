// This file has been completely decompiled.
package en.mob.boss.death;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class DeathScythe extends Entity {
    @:generated public static var __eclids: Array<Int> = [45691, 38538];

    @:s public var move: tool.mv.MvFly;
    @:s public var target: tool.FPoint;
    @:s public var baseSpeed: Float = 1.2;
    @:s public var power: Dynamic;
    public var dmgArea: tool.Area;
    public var scytheFx: HSprite;

    public function new(lvl: pr.Level, x: Float, y: Float, parent: en.Mob, target: tool.FPoint, power: Dynamic, speedMul: Float) {
        super(lvl, 0, 0);
        this.target = target;
        this.parent = parent;
        this.power = power;
        this.radius = 120.0;
        this.hei = 96.0;
        super.set_team(parent._team);
        super.disableAllPhysics(true);
        super.setPosPixel(x, y);
        this.frict = 1.0;
        this.colLayer = 32;
        this.move = new tool.mv.MvFly(this);
        this.move.speed = this.baseSpeed * speedMul;
        this.move.onTargetReached = function() {
        this.move.stop();
        this.dx = 0.0;
        this.dy = 0.0;
    };
    }

    public override function init(): Void {
        super.init();
        this.move.gotoPixel(this.target.x, this.target.y, true);
        this.dmgArea = new tool.Area(this.radius * 2.0, this.hei);
        this.dmgArea.setRelativePos(this, 0.0, 0.0);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/AdeleSythe.atlas");
        var dpForeground: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "lanceFaux", 0.5, 0.625, dpForeground, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/AdeleSythe0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().play("lanceFaux", null, null).loop(null);
        this.scytheFx = new HSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath), "FXAtkCharge_Faux");
        this._level.scroller.addChildAt(this.scytheFx, Const.DP_ROOM_BACK_FX);
        var scytheFxPivot: SpritePivot = this.scytheFx.pivot;
        scytheFxPivot.centerFactorX = 0.5;
        scytheFxPivot.centerFactorY = 0.55;
        scytheFxPivot.usingFactor = true;
        scytheFxPivot.isUndefined = false;
        this.scytheFx.get_anim().play("FXAtkCharge_Faux", null, null).loop(null);
        var scytheFx: HSprite = this.scytheFx;
        scytheFx.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        scytheFx.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var deathInf: Rows.MobRow = Data.mob.byId.get("Death");
        super.setGlowColor(cast(deathInf.glowInnerColor, Int), deathInf.glowOuterColor, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.parent == null || this.parent.life <= 0) {
            super.destroy();
        }
        if (this.move.hasTarget()) {
            this.move.update();
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var flag: Bool;
            if (e1._targetable && this.canHit(e1)) {
                var cd2: tool.Cooldown = this.cd;
                var n: Int = 402653184 | (e1.__uid & 2097151);
                var cdBaseFps: Float = this.cd.baseFps;
                var flag2: Bool;
                if (cd2.fastCheck.exists(n)) {
                    flag2 = true;
                } else {
                    cd2._setF(n, cdBaseFps, false);
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            if (flag) {
                var power: Dynamic = this.power;
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, levelMap.mobDmgTier);
                atk.addTag(7);
                tool.atk.AttackUtils.hit(atk, e1);
                this.onHit(e1, atk);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var scytheFx2: HSprite = this.scytheFx;
        scytheFx2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        scytheFx2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var scytheFx3: HSprite = this.scytheFx;
        scytheFx3.scaleX = this.spr.scaleX;
        var scytheFx4: HSprite = this.scytheFx;
        scytheFx4.scaleY = this.spr.scaleY;
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.scytheFx != null) {
            var scytheFx: HSprite = this.scytheFx;
            if (scytheFx != null && scytheFx.parent != null) {
                scytheFx.parent.removeChild(scytheFx);
            }
        }
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function canHit(e: Entity): Bool {
        var flag: Bool;
        if (!this.destroyed && e.canBeHitBy(this) && this.parent != null) {
            var parent: Entity = this.parent;
            flag = parent.life > 0 && !parent.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            var dmgArea: tool.Area = this.dmgArea;
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (dmgArea.isCircle) {
                        var value: Float;
                        if (dmgArea.relativeTo == null) {
                            value = dmgArea.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = dmgArea.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + dmgArea.x * dmgArea.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (e.cx + e.xr) * 24.0 - e.radius - dmgArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (dmgArea.relativeTo == null) {
                                value2 = dmgArea.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = dmgArea.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + dmgArea.x * dmgArea.relativeTo.dir;
                            }
                            flag2 = value2 < (e.cx + e.xr) * 24.0 + e.radius + dmgArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value3: Float;
                            if (dmgArea.relativeTo == null) {
                                value3 = dmgArea.y;
                            } else {
                                if (dmgArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = dmgArea.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - dmgArea.relativeTo.hei * 0.5 + dmgArea.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = dmgArea.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + dmgArea.y;
                                }
                            }
                            flag3 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - dmgArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        var value4: Float;
                        if (flag3) {
                            if (dmgArea.relativeTo == null) {
                                value4 = dmgArea.y;
                            } else {
                                if (dmgArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = dmgArea.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - dmgArea.relativeTo.hei * 0.5 + dmgArea.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = dmgArea.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + dmgArea.y;
                                }
                            }
                        } else {
                            return false;
                        }
                        return value4 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + dmgArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    }
                    var value5: Float;
                    if (dmgArea.relativeTo == null) {
                        value5 = dmgArea.x;
                    } else {
                        var relativeTo8: Entity;
                        relativeTo8 = dmgArea.relativeTo;
                        value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + dmgArea.x * dmgArea.relativeTo.dir;
                    }
                    var flag4: Bool;
                    if (value5 >= (e.cx + e.xr) * 24.0 - e.radius - dmgArea.widPx * 0.5) {
                        var value6: Float;
                        if (dmgArea.relativeTo == null) {
                            value6 = dmgArea.x;
                        } else {
                            var relativeTo9: Entity;
                            relativeTo9 = dmgArea.relativeTo;
                            value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + dmgArea.x * dmgArea.relativeTo.dir;
                        }
                        flag4 = value6 < (e.cx + e.xr) * 24.0 + e.radius + dmgArea.widPx * 0.5;
                    } else {
                        flag4 = false;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var value7: Float;
                        if (dmgArea.relativeTo == null) {
                            value7 = dmgArea.y;
                        } else {
                            if (dmgArea.relativeTo.affects[0].length > 0) {
                                var relativeTo10: Entity;
                                relativeTo10 = dmgArea.relativeTo;
                                value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - dmgArea.relativeTo.hei * 0.5 + dmgArea.y;
                            } else {
                                var relativeTo11: Entity;
                                relativeTo11 = dmgArea.relativeTo;
                                value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + dmgArea.y;
                            }
                        }
                        flag5 = value7 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - dmgArea.heiPx * 0.5;
                    } else {
                        flag5 = false;
                    }
                    var value8: Float;
                    if (flag5) {
                        if (dmgArea.relativeTo == null) {
                            value8 = dmgArea.y;
                        } else {
                            if (dmgArea.relativeTo.affects[0].length > 0) {
                                var relativeTo12: Entity;
                                relativeTo12 = dmgArea.relativeTo;
                                value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - dmgArea.relativeTo.hei * 0.5 + dmgArea.y;
                            } else {
                                var relativeTo13: Entity;
                                relativeTo13 = dmgArea.relativeTo;
                                value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + dmgArea.y;
                            }
                        }
                    } else {
                        return false;
                    }
                    return value8 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + dmgArea.heiPx * 0.5;
                }
                if (dmgArea.isCircle) {
                    var value9: Float;
                    if (dmgArea.relativeTo == null) {
                        value9 = dmgArea.x;
                    } else {
                        var relativeTo14: Entity;
                        relativeTo14 = dmgArea.relativeTo;
                        value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + dmgArea.x * dmgArea.relativeTo.dir;
                    }
                    var value10: Float;
                    if (dmgArea.relativeTo == null) {
                        value10 = dmgArea.y;
                    } else {
                        if (dmgArea.relativeTo.affects[0].length > 0) {
                            var relativeTo15: Entity;
                            relativeTo15 = dmgArea.relativeTo;
                            value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - dmgArea.relativeTo.hei * 0.5 + dmgArea.y;
                        } else {
                            var relativeTo16: Entity;
                            relativeTo16 = dmgArea.relativeTo;
                            value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + dmgArea.y;
                        }
                    }
                    var value11: Float;
                    value11 = (e.cx + e.xr) * 24.0;
                    var value12: Float;
                    value12 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    return (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (dmgArea.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (dmgArea.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                }
                var value13: Float;
                if (dmgArea.relativeTo == null) {
                    value13 = dmgArea.x;
                } else {
                    var relativeTo17: Entity;
                    relativeTo17 = dmgArea.relativeTo;
                    value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + dmgArea.x * dmgArea.relativeTo.dir;
                }
                var flag6: Bool;
                if ((e.cx + e.xr) * 24.0 >= value13 - dmgArea.widPx * 0.5 - e.radius * 0.75) {
                    var value14: Float;
                    if (dmgArea.relativeTo == null) {
                        value14 = dmgArea.x;
                    } else {
                        var relativeTo18: Entity;
                        relativeTo18 = dmgArea.relativeTo;
                        value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + dmgArea.x * dmgArea.relativeTo.dir;
                    }
                    flag6 = (e.cx + e.xr) * 24.0 < value14 + dmgArea.widPx * 0.5 + e.radius * 0.75;
                } else {
                    flag6 = false;
                }
                var flag7: Bool;
                if (flag6) {
                    var value15: Float;
                    if (dmgArea.relativeTo == null) {
                        value15 = dmgArea.y;
                    } else {
                        if (dmgArea.relativeTo.affects[0].length > 0) {
                            var relativeTo19: Entity;
                            relativeTo19 = dmgArea.relativeTo;
                            value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - dmgArea.relativeTo.hei * 0.5 + dmgArea.y;
                        } else {
                            var relativeTo20: Entity;
                            relativeTo20 = dmgArea.relativeTo;
                            value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + dmgArea.y;
                        }
                    }
                    flag7 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - dmgArea.heiPx * 0.5 - e.radius * 0.75;
                } else {
                    flag7 = false;
                }
                var value16: Float;
                if (flag7) {
                    if (dmgArea.relativeTo == null) {
                        value16 = dmgArea.y;
                    } else {
                        if (dmgArea.relativeTo.affects[0].length > 0) {
                            var relativeTo21: Entity;
                            relativeTo21 = dmgArea.relativeTo;
                            value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - dmgArea.relativeTo.hei * 0.5 + dmgArea.y;
                        } else {
                            var relativeTo22: Entity;
                            relativeTo22 = dmgArea.relativeTo;
                            value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + dmgArea.y;
                        }
                    }
                } else {
                    return false;
                }
                return (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + dmgArea.heiPx * 0.5 + e.radius * 0.75;
            }
            return false;
        } else {
            return false;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.death.DeathScythe.__eclids;
    }

    public dynamic function onHit(e: Entity, a: tool.atk.AttackData): Void {
    }
}

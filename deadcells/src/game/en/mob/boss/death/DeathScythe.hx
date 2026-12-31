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
        var var6: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "lanceFaux", 0.5, 0.625, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/AdeleSythe0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().play("lanceFaux", null, null).loop(null);
        this.scytheFx = new HSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath), "FXAtkCharge_Faux");
        this._level.scroller.addChildAt(this.scytheFx, Const.DP_ROOM_BACK_FX);
        var scytheFxPivot: SpritePivot = this.scytheFx.pivot;
        scytheFxPivot.centerFactorX = 0.5;
        scytheFxPivot.centerFactorY = 0.55;
        scytheFxPivot.usingFactor = true;
        scytheFxPivot.isUndefined = false;
        this.scytheFx.get_anim().play("FXAtkCharge_Faux", null, null).loop(null);
        var scytheFx2: HSprite = this.scytheFx;
        scytheFx2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        scytheFx2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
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
            var var30: tool.Team = this._team;
            e = var30.opponentsIterator.reset(var30);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var var56: Bool;
            if (e1._targetable && this.canHit(e1)) {
                var cd2: tool.Cooldown = this.cd;
                var var39: Int = 402653184 | (e1.__uid & 2097151);
                var cdBaseFps: Float = this.cd.baseFps;
                var var15: Bool;
                if (cd2.fastCheck.exists(var39)) {
                    var15 = true;
                } else {
                    cd2._setF(var39, cdBaseFps, false);
                    var15 = false;
                }
                var56 = !var15;
            } else {
                var56 = false;
            }
            if (var56) {
                var power2: Dynamic = this.power;
                var var24: LevelMap = (this._level == null ? null : this._level.map);
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power2, var24.mobDmgTier);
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
            var scytheFx2: HSprite = this.scytheFx;
            if (scytheFx2 != null && scytheFx2.parent != null) {
                scytheFx2.parent.removeChild(scytheFx2);
            }
        }
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function canHit(e: Entity): Bool {
        var var24: Bool;
        if (!this.destroyed && e.canBeHitBy(this) && this.parent != null) {
            var parent2: Entity = this.parent;
            var24 = parent2.life > 0 && !parent2.destroyed;
        } else {
            var24 = false;
        }
        if (var24) {
            var dmgArea2: tool.Area = this.dmgArea;
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (dmgArea2.isCircle) {
                        var var11: Float;
                        if (dmgArea2.relativeTo == null) {
                            var11 = dmgArea2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = dmgArea2.relativeTo;
                            var11 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                        }
                        var var15: Bool;
                        if (var11 >= (e.cx + e.xr) * 24.0 - e.radius - dmgArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var59: Float;
                            if (dmgArea2.relativeTo == null) {
                                var59 = dmgArea2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = dmgArea2.relativeTo;
                                var59 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                            }
                            var15 = var59 < (e.cx + e.xr) * 24.0 + e.radius + dmgArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var15 = false;
                        }
                        var var19: Bool;
                        if (var15) {
                            var var90: Float;
                            if (dmgArea2.relativeTo == null) {
                                var90 = dmgArea2.y;
                            } else {
                                if (dmgArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = dmgArea2.relativeTo;
                                    var90 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = dmgArea2.relativeTo;
                                    var90 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + dmgArea2.y;
                                }
                            }
                            var19 = var90 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - dmgArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        var var147: Float;
                        if (var19) {
                            if (dmgArea2.relativeTo == null) {
                                var147 = dmgArea2.y;
                            } else {
                                if (dmgArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = dmgArea2.relativeTo;
                                    var147 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = dmgArea2.relativeTo;
                                    var147 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + dmgArea2.y;
                                }
                            }
                        } else {
                            return false;
                        }
                        return var147 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + dmgArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    }
                    var var209: Float;
                    if (dmgArea2.relativeTo == null) {
                        var209 = dmgArea2.x;
                    } else {
                        var relativeTo8: Entity;
                        relativeTo8 = dmgArea2.relativeTo;
                        var209 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                    }
                    var var260: Bool;
                    if (var209 >= (e.cx + e.xr) * 24.0 - e.radius - dmgArea2.widPx * 0.5) {
                        var var235: Float;
                        if (dmgArea2.relativeTo == null) {
                            var235 = dmgArea2.x;
                        } else {
                            var relativeTo9: Entity;
                            relativeTo9 = dmgArea2.relativeTo;
                            var235 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                        }
                        var260 = var235 < (e.cx + e.xr) * 24.0 + e.radius + dmgArea2.widPx * 0.5;
                    } else {
                        var260 = false;
                    }
                    var var315: Bool;
                    if (var260) {
                        var var262: Float;
                        if (dmgArea2.relativeTo == null) {
                            var262 = dmgArea2.y;
                        } else {
                            if (dmgArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo10: Entity;
                                relativeTo10 = dmgArea2.relativeTo;
                                var262 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                            } else {
                                var relativeTo11: Entity;
                                relativeTo11 = dmgArea2.relativeTo;
                                var262 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + dmgArea2.y;
                            }
                        }
                        var315 = var262 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - dmgArea2.heiPx * 0.5;
                    } else {
                        var315 = false;
                    }
                    var var317: Float;
                    if (var315) {
                        if (dmgArea2.relativeTo == null) {
                            var317 = dmgArea2.y;
                        } else {
                            if (dmgArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo12: Entity;
                                relativeTo12 = dmgArea2.relativeTo;
                                var317 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                            } else {
                                var relativeTo13: Entity;
                                relativeTo13 = dmgArea2.relativeTo;
                                var317 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + dmgArea2.y;
                            }
                        }
                    } else {
                        return false;
                    }
                    return var317 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + dmgArea2.heiPx * 0.5;
                }
                if (dmgArea2.isCircle) {
                    var var10: Float;
                    if (dmgArea2.relativeTo == null) {
                        var10 = dmgArea2.x;
                    } else {
                        var relativeTo14: Entity;
                        relativeTo14 = dmgArea2.relativeTo;
                        var10 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                    }
                    var var390: Float;
                    if (dmgArea2.relativeTo == null) {
                        var390 = dmgArea2.y;
                    } else {
                        if (dmgArea2.relativeTo.affects[0].length > 0) {
                            var relativeTo15: Entity;
                            relativeTo15 = dmgArea2.relativeTo;
                            var390 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                        } else {
                            var relativeTo16: Entity;
                            relativeTo16 = dmgArea2.relativeTo;
                            var390 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + dmgArea2.y;
                        }
                    }
                    var var432: Float;
                    var432 = (e.cx + e.xr) * 24.0;
                    var var442: Float;
                    var442 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    return (var10 - var432) * (var10 - var432) + (var390 - var442) * (var390 - var442) <= (dmgArea2.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (dmgArea2.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                }
                var var470: Float;
                if (dmgArea2.relativeTo == null) {
                    var470 = dmgArea2.x;
                } else {
                    var relativeTo17: Entity;
                    relativeTo17 = dmgArea2.relativeTo;
                    var470 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                }
                var var528: Bool;
                if ((e.cx + e.xr) * 24.0 >= var470 - dmgArea2.widPx * 0.5 - e.radius * 0.75) {
                    var var500: Float;
                    if (dmgArea2.relativeTo == null) {
                        var500 = dmgArea2.x;
                    } else {
                        var relativeTo18: Entity;
                        relativeTo18 = dmgArea2.relativeTo;
                        var500 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                    }
                    var528 = (e.cx + e.xr) * 24.0 < var500 + dmgArea2.widPx * 0.5 + e.radius * 0.75;
                } else {
                    var528 = false;
                }
                var var586: Bool;
                if (var528) {
                    var var531: Float;
                    if (dmgArea2.relativeTo == null) {
                        var531 = dmgArea2.y;
                    } else {
                        if (dmgArea2.relativeTo.affects[0].length > 0) {
                            var relativeTo19: Entity;
                            relativeTo19 = dmgArea2.relativeTo;
                            var531 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                        } else {
                            var relativeTo20: Entity;
                            relativeTo20 = dmgArea2.relativeTo;
                            var531 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + dmgArea2.y;
                        }
                    }
                    var586 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var531 - dmgArea2.heiPx * 0.5 - e.radius * 0.75;
                } else {
                    var586 = false;
                }
                var var589: Float;
                if (var586) {
                    if (dmgArea2.relativeTo == null) {
                        var589 = dmgArea2.y;
                    } else {
                        if (dmgArea2.relativeTo.affects[0].length > 0) {
                            var relativeTo21: Entity;
                            relativeTo21 = dmgArea2.relativeTo;
                            var589 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                        } else {
                            var relativeTo22: Entity;
                            relativeTo22 = dmgArea2.relativeTo;
                            var589 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + dmgArea2.y;
                        }
                    }
                } else {
                    return false;
                }
                return (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var589 + dmgArea2.heiPx * 0.5 + e.radius * 0.75;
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

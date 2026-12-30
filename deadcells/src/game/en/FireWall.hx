// This file has been completely decompiled.
package en;

import level.LevelAudio.Event;
import level.LevelMap;

class FireWall extends Entity {
    @:generated public static var __eclids: Array<Int> = [15413, 38538];

    @:s public var mob: en.Mob;
    public var area: tool.Area;
    @:s public var speed: Float;
    @:s public var curHei: Float;
    @:s public var skillName: String;
    public var skillInfos: Rows.MobSkillRow;
    public var destroyOnTouch: Bool = true;
    public var destroyOnBlock: Bool = true;

    public function new(mob: en.Mob, skillName: String, cx: Int, cy: Int, height: Int, radius: Float, speed: Float = 0.0) {
        super(mob._level, cx, cy);
        this.xr = 0.0;
        this.mob = mob;
        this.skillName = skillName;
        this.curHei = 0.0;
        this.hei = height * 24;
        var var31: Int = ((speed > 0.0 ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var31) {
            this.onDirChange(var31);
        }
        @:bypassAccessor this.dir = var31;
        this.radius = radius;
        this.speed = speed;
        super.disableAllPhysics();
        this.isAlwaysUpdated = true;
    }

    public override function init(): Void {
        super.init();
        this.skillInfos = this.mob.getOldSkillInfos(this.skillName);
        this.area = new tool.Area(24.0 * this.radius * 2.0, this.hei);
        this.area.setRelativePos(this, 0.0, 0.0);
        var e: Event = this._level.lAudio.playEventOn(this.getSfxLoop(), this, 0.5, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        super.set_easeSpritePos(true);
    }

    public override function fixedUpdate(): Void {
        this.curHei += 20.0;
        if (this.hei < this.curHei) {
            this.curHei = this.hei;
        }
        this.dx += this.speed;
        super.fixedUpdate();
        var var8: Bool;
        if (this.speed != 0.0) {
            var var4: LevelMap = (this._level == null ? null : this._level.map);
            var var25: Int = this.cx + this.dir;
            var cy2: Int = this.cy;
            var8 = var4.hasColl(var25, cy2);
        } else {
            var8 = false;
        }
        if (var8) {
            super.destroy();
            return;
        }
        this.onFixedUpdate();
        this.checkTouchOpponents();
    }

    public function checkTouchOpponents(): Void {
        var mob2: en.Mob = this.mob;
        var o: tool.Team.TeamIterator;
        if (mob2._team == null) {
            o = null;
        } else {
            var var43: tool.Team = mob2._team;
            o = var43.opponentsIterator.reset(var43);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var area2: tool.Area = this.area;
            var var47: Bool;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (area2.isCircle) {
                        var var14: Float;
                        if (area2.relativeTo == null) {
                            var14 = area2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = area2.relativeTo;
                            var14 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var19: Bool;
                        if (var14 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var77: Float;
                            if (area2.relativeTo == null) {
                                var77 = area2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area2.relativeTo;
                                var77 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var19 = var77 < (o1.cx + o1.xr) * 24.0 + o1.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        var var24: Bool;
                        if (var19) {
                            var var108: Float;
                            if (area2.relativeTo == null) {
                                var108 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = area2.relativeTo;
                                    var108 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = area2.relativeTo;
                                    var108 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                }
                            }
                            var24 = var108 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var24 = false;
                        }
                        if (var24) {
                            var var165: Float;
                            if (area2.relativeTo == null) {
                                var165 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = area2.relativeTo;
                                    var165 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area2.relativeTo;
                                    var165 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                }
                            }
                            var47 = var165 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var47 = false;
                        }
                    } else {
                        var var227: Float;
                        if (area2.relativeTo == null) {
                            var227 = area2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = area2.relativeTo;
                            var227 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var278: Bool;
                        if (var227 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area2.widPx * 0.5) {
                            var var253: Float;
                            if (area2.relativeTo == null) {
                                var253 = area2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area2.relativeTo;
                                var253 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var278 = var253 < (o1.cx + o1.xr) * 24.0 + o1.radius + area2.widPx * 0.5;
                        } else {
                            var278 = false;
                        }
                        var var333: Bool;
                        if (var278) {
                            var var280: Float;
                            if (area2.relativeTo == null) {
                                var280 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = area2.relativeTo;
                                    var280 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area2.relativeTo;
                                    var280 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                }
                            }
                            var333 = var280 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            var333 = false;
                        }
                        if (var333) {
                            var var335: Float;
                            if (area2.relativeTo == null) {
                                var335 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = area2.relativeTo;
                                    var335 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area2.relativeTo;
                                    var335 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                                }
                            }
                            var47 = var335 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area2.heiPx * 0.5;
                        } else {
                            var47 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        var var13: Float;
                        if (area2.relativeTo == null) {
                            var13 = area2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = area2.relativeTo;
                            var13 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var408: Float;
                        if (area2.relativeTo == null) {
                            var408 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = area2.relativeTo;
                                var408 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area2.relativeTo;
                                var408 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                            }
                        }
                        var var450: Float;
                        var450 = (o1.cx + o1.xr) * 24.0;
                        var var460: Float;
                        var460 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var47 = (var13 - var450) * (var13 - var450) + (var408 - var460) * (var408 - var460) <= (area2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var var488: Float;
                        if (area2.relativeTo == null) {
                            var488 = area2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = area2.relativeTo;
                            var488 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var546: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= var488 - area2.widPx * 0.5 - o1.radius * 0.75) {
                            var var518: Float;
                            if (area2.relativeTo == null) {
                                var518 = area2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area2.relativeTo;
                                var518 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var546 = (o1.cx + o1.xr) * 24.0 < var518 + area2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var546 = false;
                        }
                        var var604: Bool;
                        if (var546) {
                            var var549: Float;
                            if (area2.relativeTo == null) {
                                var549 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area2.relativeTo;
                                    var549 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = area2.relativeTo;
                                    var549 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                }
                            }
                            var604 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var549 - area2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var604 = false;
                        }
                        if (var604) {
                            var var607: Float;
                            if (area2.relativeTo == null) {
                                var607 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area2.relativeTo;
                                    var607 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = area2.relativeTo;
                                    var607 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                                }
                            }
                            var47 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var607 + area2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var47 = false;
                        }
                    }
                }
            } else {
                var47 = false;
            }
            if (var47 && !o1.cd._hasSetF(-1591738368, cast(this.skillInfos.props.tick, Float) * o1.cd.baseFps, false)) {
                var ad: tool.atk.AttackData = this.createTouchAttack();
                tool.atk.AttackUtils.hit(ad, o1);
                if (this.destroyOnTouch && ad.isSuccess() && o1 == this._level.game.hero) {
                    super.destroy();
                } else {
                    if (this.destroyOnBlock && ad.hitResult == HitResult.Block) {
                        o1.bump(this.dir, -0.5, null);
                        super.destroy();
                        return;
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.playFx();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.FireWall.__eclids;
    }

    public dynamic function getSfxLoop(): hxd.res.Sound {
        return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_collector_flame_loop.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public dynamic function onFixedUpdate(): Void {
    }

    public dynamic function createTouchAttack(): tool.atk.AttackData {
        var ad: tool.atk.AttackData = (Std.is(this.mob, en.mob.boss.Collector) ? tool.atk.AttackUtils.createFromCollector((cast this.mob : en.mob.boss.Collector), this.skillInfos.power, null) : tool.atk.AttackUtils.createFromMob(this.mob, this.skillInfos.power, null));
        ad.addTag(14);
        return ad;
    }

    public dynamic function playFx(): Void {
        if (!this.cd._hasSetF(-1589641216, 0.05 * this.cd.baseFps, false)) {
            this._level.fx.fireWallRock(this, this.radius * 24.0 * 1.1, this.hei);
            this._level.fx.fireWall(this, this.radius * 24.0 * 1.1, this.hei);
        }
    }
}

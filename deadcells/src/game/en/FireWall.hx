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
        var dir: Int = ((speed > 0.0 ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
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
        var hasColl: Bool;
        if (this.speed != 0.0) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var n: Int = this.cx + this.dir;
            var cy2: Int = this.cy;
            hasColl = levelMap.hasColl(n, cy2);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            super.destroy();
            return;
        }
        this.onFixedUpdate();
        this.checkTouchOpponents();
    }

    public function checkTouchOpponents(): Void {
        var mob: en.Mob = this.mob;
        var o: tool.Team.TeamIterator;
        if (mob._team == null) {
            o = null;
        } else {
            var team: tool.Team = mob._team;
            o = team.opponentsIterator.reset(team);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var area: tool.Area = this.area;
            var flag: Bool;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (area.isCircle) {
                        var value: Float;
                        if (area.relativeTo == null) {
                            value = area.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = area.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (o1.cx + o1.xr) * 24.0 - o1.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag2 = value2 < (o1.cx + o1.xr) * 24.0 + o1.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value3: Float;
                            if (area.relativeTo == null) {
                                value3 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = area.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = area.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area.y;
                                }
                            }
                            flag3 = value3 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value4: Float;
                            if (area.relativeTo == null) {
                                value4 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = area.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area.y;
                                }
                            }
                            flag = value4 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value5: Float;
                        if (area.relativeTo == null) {
                            value5 = area.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = area.relativeTo;
                            value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value5 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area.widPx * 0.5) {
                            var value6: Float;
                            if (area.relativeTo == null) {
                                value6 = area.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag4 = value6 < (o1.cx + o1.xr) * 24.0 + o1.radius + area.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = area.relativeTo;
                                    value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area.relativeTo;
                                    value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area.y;
                                }
                            }
                            flag5 = value7 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value8: Float;
                            if (area.relativeTo == null) {
                                value8 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = area.relativeTo;
                                    value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area.relativeTo;
                                    value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area.y;
                                }
                            }
                            flag = value8 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value9: Float;
                        if (area.relativeTo == null) {
                            value9 = area.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = area.relativeTo;
                            value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = area.relativeTo;
                                value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area.relativeTo;
                                value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area.y;
                            }
                        }
                        var value11: Float;
                        value11 = (o1.cx + o1.xr) * 24.0;
                        var value12: Float;
                        value12 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (area.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var value13: Float;
                        if (area.relativeTo == null) {
                            value13 = area.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = area.relativeTo;
                            value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= value13 - area.widPx * 0.5 - o1.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag6 = (o1.cx + o1.xr) * 24.0 < value14 + area.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area.relativeTo;
                                    value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = area.relativeTo;
                                    value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            flag7 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value15 - area.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value16: Float;
                            if (area.relativeTo == null) {
                                value16 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area.relativeTo;
                                    value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = area.relativeTo;
                                    value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area.y;
                                }
                            }
                            flag = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value16 + area.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag && !o1.cd._hasSetF(-1591738368, cast(this.skillInfos.props.tick, Float) * o1.cd.baseFps, false)) {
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

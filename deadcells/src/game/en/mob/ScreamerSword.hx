// This file has been completely decompiled.
package en.mob;

import libs.heaps.slib.HSprite;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class ScreamerSword extends Entity {
    @:generated public static var __eclids: Array<Int> = [49729, 38538];

    @:s public var inf: CdbRow<Rows.MobSkillRow2>;
    @:s public var scr: en.mob.Screamer;
    public var area: tool.Area;
    @:s public var isActivated: Bool;

    public function new(scr: en.mob.Screamer, inf: Rows.MobSkillRow) {
        super(scr._level, 0, scr.cy);
        this.isActivated = false;
        this.scr = scr;
        this.inf = inf;
        super.disableAllPhysics(true);
        this.baseWeight = 0.0;
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.set_team(this._level.teamMob);
        this.isAlwaysUpdated = true;
    }

    public override function init(): Void {
        super.init();
        this.area = new tool.Area(24.0, cast(this.inf.props.height, Float) * 24.0);
        this.area.setRelativePos(this, 0.0, 0.0);
    }

    public function prepare(xp: Float): Void {
        this.cy = this.scr.cy;
        this.yr = this.scr.yr;
        super.setPosPixel(xp, (this.cy + this.yr) * 24.0);
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
            return this.sprScaleY;
        }, function(_setV: Dynamic): Void {
            this.sprScaleY = cast(_setV, Float);
        }, null, 1.0, cast(this.inf.props.duration, Float) * 1000.0);
        var t: Tween = _tween;
        _tween.onUpdate = function(): Void { this.area.heiPx = this.sprScaleY * cast(this.inf.props.height, Float) * 24.0; };
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(652214272, (cast(this.inf.props.duration, Float) + cast(this.inf.props.stayDuration, Float)) * this.cd.baseFps, false);
        this.isActivated = true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "screamerSword", 0.5, cast 1, Const.DP_ROOM_MAIN_BACK, null, null, null);
        this.sprScaleY = 0.0;
        var spr: HSprite = this.spr;
        spr.scaleY = this.sprScaleY;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "goBackIn") {
            var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                return this.sprScaleY;
            }, function(_setV: Dynamic): Void {
                this.sprScaleY = cast(_setV, Float);
            }, null, 0.0, cast(this.inf.props.duration, Float) * 1000.0);
            var t: Tween = _tween;
            _tween.onUpdate = function(): Void { this.area.heiPx = this.sprScaleY * cast(this.inf.props.height, Float) * 24.0; };
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(658505728, (cast(this.inf.props.duration, Float) + 0.1) * this.cd.baseFps, false);
        }
        if (k == "disable") {
            this.isActivated = false;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.isActivated) {
            return;
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var area: tool.Area = this.area;
            var flag: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.useRectHitbox) {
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
                        if (value >= (e1.cx + e1.xr) * 24.0 - e1.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag2 = value2 < (e1.cx + e1.xr) * 24.0 + e1.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            flag3 = value3 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            flag = value4 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                        if (value5 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area.widPx * 0.5) {
                            var value6: Float;
                            if (area.relativeTo == null) {
                                value6 = area.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag4 = value6 < (e1.cx + e1.xr) * 24.0 + e1.radius + area.widPx * 0.5;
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
                            flag5 = value7 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area.heiPx * 0.5;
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
                            flag = value8 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area.heiPx * 0.5;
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
                        value11 = (e1.cx + e1.xr) * 24.0;
                        var value12: Float;
                        value12 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                        flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (area.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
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
                        if ((e1.cx + e1.xr) * 24.0 >= value13 - area.widPx * 0.5 - e1.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag6 = (e1.cx + e1.xr) * 24.0 < value14 + area.widPx * 0.5 + e1.radius * 0.75;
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
                            flag7 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= value15 - area.heiPx * 0.5 - e1.radius * 0.75;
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
                            flag = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < value16 + area.heiPx * 0.5 + e1.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag && !e1.cd._hasSetF(660602880, 0.5 * e1.cd.baseFps, false)) {
                var scr: en.mob.Screamer = this.scr;
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this.scr, this.inf.power, Std.int((scr.brutalityTier + scr.survivalTier + scr.tacticTier) / 3.0));
                ad.addTag(7);
                ad.addTag(9);
                ad.addTag(14);
                tool.atk.AttackUtils.hit(ad, e1);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ScreamerSword.__eclids;
    }
}

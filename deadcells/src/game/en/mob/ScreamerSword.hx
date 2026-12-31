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
        var spr2: HSprite = this.spr;
        spr2.scaleY = this.sprScaleY;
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
            var var36: tool.Team = this._team;
            e = var36.opponentsIterator.reset(var36);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var area2: tool.Area = this.area;
            var var41: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.useRectHitbox) {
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
                        if (var14 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var71: Float;
                            if (area2.relativeTo == null) {
                                var71 = area2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area2.relativeTo;
                                var71 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var19 = var71 < (e1.cx + e1.xr) * 24.0 + e1.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        var var23: Bool;
                        if (var19) {
                            var var102: Float;
                            if (area2.relativeTo == null) {
                                var102 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = area2.relativeTo;
                                    var102 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = area2.relativeTo;
                                    var102 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                }
                            }
                            var23 = var102 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var23 = false;
                        }
                        if (var23) {
                            var var159: Float;
                            if (area2.relativeTo == null) {
                                var159 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = area2.relativeTo;
                                    var159 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area2.relativeTo;
                                    var159 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                }
                            }
                            var41 = var159 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var41 = false;
                        }
                    } else {
                        var var221: Float;
                        if (area2.relativeTo == null) {
                            var221 = area2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = area2.relativeTo;
                            var221 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var272: Bool;
                        if (var221 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area2.widPx * 0.5) {
                            var var247: Float;
                            if (area2.relativeTo == null) {
                                var247 = area2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area2.relativeTo;
                                var247 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var272 = var247 < (e1.cx + e1.xr) * 24.0 + e1.radius + area2.widPx * 0.5;
                        } else {
                            var272 = false;
                        }
                        var var327: Bool;
                        if (var272) {
                            var var274: Float;
                            if (area2.relativeTo == null) {
                                var274 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = area2.relativeTo;
                                    var274 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area2.relativeTo;
                                    var274 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                }
                            }
                            var327 = var274 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            var327 = false;
                        }
                        if (var327) {
                            var var329: Float;
                            if (area2.relativeTo == null) {
                                var329 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = area2.relativeTo;
                                    var329 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area2.relativeTo;
                                    var329 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                                }
                            }
                            var41 = var329 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area2.heiPx * 0.5;
                        } else {
                            var41 = false;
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
                        var var402: Float;
                        if (area2.relativeTo == null) {
                            var402 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = area2.relativeTo;
                                var402 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area2.relativeTo;
                                var402 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                            }
                        }
                        var var444: Float;
                        var444 = (e1.cx + e1.xr) * 24.0;
                        var var454: Float;
                        var454 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                        var41 = (var13 - var444) * (var13 - var444) + (var402 - var454) * (var402 - var454) <= (area2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                    } else {
                        var var482: Float;
                        if (area2.relativeTo == null) {
                            var482 = area2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = area2.relativeTo;
                            var482 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var540: Bool;
                        if ((e1.cx + e1.xr) * 24.0 >= var482 - area2.widPx * 0.5 - e1.radius * 0.75) {
                            var var512: Float;
                            if (area2.relativeTo == null) {
                                var512 = area2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area2.relativeTo;
                                var512 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var540 = (e1.cx + e1.xr) * 24.0 < var512 + area2.widPx * 0.5 + e1.radius * 0.75;
                        } else {
                            var540 = false;
                        }
                        var var598: Bool;
                        if (var540) {
                            var var543: Float;
                            if (area2.relativeTo == null) {
                                var543 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area2.relativeTo;
                                    var543 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = area2.relativeTo;
                                    var543 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                }
                            }
                            var598 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var543 - area2.heiPx * 0.5 - e1.radius * 0.75;
                        } else {
                            var598 = false;
                        }
                        if (var598) {
                            var var601: Float;
                            if (area2.relativeTo == null) {
                                var601 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area2.relativeTo;
                                    var601 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = area2.relativeTo;
                                    var601 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                                }
                            }
                            var41 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var601 + area2.heiPx * 0.5 + e1.radius * 0.75;
                        } else {
                            var41 = false;
                        }
                    }
                }
            } else {
                var41 = false;
            }
            if (var41 && !e1.cd._hasSetF(660602880, 0.5 * e1.cd.baseFps, false)) {
                var scr2: en.mob.Screamer = this.scr;
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this.scr, this.inf.power, Std.int((scr2.brutalityTier + scr2.survivalTier + scr2.tacticTier) / 3.0));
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

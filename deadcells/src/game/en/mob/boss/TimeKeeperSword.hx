// This file has been completely decompiled.
package en.mob.boss;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class TimeKeeperSword extends Entity {
    @:generated public static var __eclids: Array<Int> = [40487, 38538];

    @:s public var heiC: Int;
    @:s public var be: en.mob.boss.TimeKeeper;
    public var area: tool.Area;
    @:s public var ceilY: Int;
    public var ots: Array<HSprite>;

    public function new(be: en.mob.boss.TimeKeeper, lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.be = be;
        super.set_team(this._level.teamMob);
        this.baseWeight = 0.0;
        this.bumpResistance = 1.0;
        this.isAlwaysUpdated = true;
        this.xr = 0.5;
        super.disableAllPhysics();
        this.gravity *= 2.0;
        this.ceilY = this._level.map.getCeilY(this.cx, this.cy, null, null);
        this.radius = 6.0;
        this.heiC = 2;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        cd2._setF(1778384896, cast(be.getOldSkillInfos("swordRain").props.duration, Float) * cd3.baseFps, false);
        this.hei = this.heiC * 24;
    }

    public override function init(): Void {
        super.init();
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
            return this.sprAlpha;
        }, function(_setV: Dynamic): Void {
            this.set_sprAlpha(cast(_setV, Float));
        }, cast 0, 1.0, 250.0);
        this.area = new tool.Area(this.radius * 2.0, this.hei);
        this.area.setRelativePos(this, 0.0, 0.0);
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        switch (x) {
            case 8, 23:
            default:
                super.setAffectS(x, sec, val, ignoreResist);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "hugeSword", 0.5, cast 0, null, null, null, null);
        var spr: HSprite = this.spr;
        spr.rotation = 3.1415;
        this.spr.alpha = 0.0;
        super.set_easeSpritePos(true);
        this.ots = ([] : Array<HSprite>);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "suspension") {
            this.hasGravity = true;
        }
        if (k == "willDisappear") {
            this.disappear();
        }
        if (k == "disappear") {
            super.destroy();
        }
    }

    public function disappear(): Void {
        var t: Float = 0.1;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1780482048, t * this.cd.baseFps, false);
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
            return this.sprAlpha;
        }, function(_setV: Dynamic): Void {
            this.set_sprAlpha(cast(_setV, Float));
        }, null, 0.0, t * 1000.0);
    }

    public override function dispose(): Void {
        super.dispose();
        for (o in this.ots) {
            if (o != null && o.parent != null) {
                o.parent.removeChild(o);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var o: tool.Team.TeamIterator;
        if (this._team == null) {
            o = null;
        } else {
            var team: tool.Team = this._team;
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
            var flag8: Bool;
            if (flag && !this.cd.fastCheck.exists(1780482048)) {
                var o1Cd: tool.Cooldown = o1.cd;
                var value17: Float = 0.5 * o1.cd.baseFps;
                var flag9: Bool;
                if (o1Cd.fastCheck.exists(1782579200)) {
                    flag9 = true;
                } else {
                    var frames: Float;
                    frames = Math.ffloor(value17 * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.ToolCdInst;
                    get2 = o1Cd.fastCheck.get(1782579200);
                    if (get2 == null || !(frames < get2.frames) || !false) {
                        if (frames <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                o1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                o1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = frames;
                            } else {
                                var cdInst: tool.Cooldown.ToolCdInst;
                                cdInst = new tool.Cooldown.ToolCdInst(1782579200, frames);
                                o1Cd.fastCheck.set(1782579200, cdInst);
                                o1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    flag9 = false;
                }
                flag8 = !flag9;
            } else {
                flag8 = false;
            }
            if (flag8) {
                var power: Dynamic = this.be.getOldSkillInfos("swordRain").power;
                var rand: libs.Rand = null;
                var flag10: Bool = false;
                var power3: Float;
                if (power == null) {
                    power3 = 0.0;
                } else {
                    var typeof: Type.ValueType;
                    typeof = Type.typeof(power);
                    switch (typeof) {
                        case TInt, TFloat:
                            power3 = cast(power, Float);
                        case TBool:
                            power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var power4: Array<Float>;
                            power4 = power;
                            if (power4.length == 1) {
                                if (flag10 || Cdb.NO_RANDOM) {
                                    power3 = power4[0];
                                } else {
                                    var power5: Float;
                                    power5 = power4[0];
                                    var value18: Float;
                                    if (rand == null) {
                                        value18 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float;
                                        seed = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed;
                                        value18 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value19: Float;
                                    value19 = power5 * value18;
                                    power3 = (Type.typeof(power4[0]) == Type.ValueType.TInt ? Std.int((value19 > 0.0 ? value19 + 0.5 : (value19 < 0.0 ? value19 - 0.5 : 0.0))) : value19);
                                }
                            } else {
                                if (flag10) {
                                    power3 = (power4[0] + power4[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var power6: Float;
                                        power6 = power4[0];
                                        var power7: Float;
                                        power7 = power4[1];
                                        power3 = power6 + Math.random() * (power7 - power6);
                                    } else {
                                        var power8: Float;
                                        power8 = power4[0];
                                        var seed2: Float;
                                        seed2 = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed2;
                                        power3 = power8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (power4[1] - power8);
                                    }
                                }
                            }
                        case TClass(String):
                            power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                        default:
                            power3 = 0.0;
                    }
                }
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power3, this.be.brutalityTier);
                ad.addTag(9);
                tool.atk.AttackUtils.hit(ad, o1);
                this.disappear();
            }
        }
        if (this.be.cy < this.cy && !this.cd.fastCheck.exists(1784676352)) {
            this._level.viewport.shakeS(0.0, 1.0, 0.5);
            var cd2: tool.Cooldown = this.cd;
            var frames2: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1784676352);
            if (get3 == null || !(frames2 < get3.frames) || !false) {
                if (frames2 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = frames2;
                    } else {
                        var cdInst2: tool.Cooldown.ToolCdInst;
                        cdInst2 = new tool.Cooldown.ToolCdInst(1784676352, frames2);
                        cd2.fastCheck.set(1784676352, cdInst2);
                        cd2.cdList.push(cdInst2);
                    }
                }
            }
            this.dy -= this.gravity;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.05 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(1769996288)) {
            flag = true;
        } else {
            cd2._setF(1769996288, value, false);
            flag = false;
        }
        if (!flag && !this.cd.fastCheck.exists(1778384896)) {
            var sp: HSprite = null;
            for (o in this.ots) {
                if (o.alpha <= 0.0) {
                    sp = o;
                    break;
                }
            }
            if (sp == null) {
                sp = new HSprite(this.spr.lib, this.spr.groupName, this.spr.frame);
                var spPivot: SpritePivot;
                spPivot = sp.pivot;
                spPivot.centerFactorX = 0.5;
                spPivot.centerFactorY = 0.0;
                spPivot.usingFactor = true;
                spPivot.isUndefined = false;
                var be2: en.mob.boss.TimeKeeper;
                be2 = this.be;
                var be3: en.mob.boss.TimeKeeper;
                be3 = this.be;
                if (be3._infos == null) {
                    be3._infos = Data.mob.byId.get(be3.type);
                }
                var glowInnerColor: Null<Int>;
                glowInnerColor = be3._infos.glowInnerColor;
                var be4: en.mob.boss.TimeKeeper;
                be4 = this.be;
                if (be4._infos == null) {
                    be4._infos = Data.mob.byId.get(be4.type);
                }
                be2.setGlowColor(cast(glowInnerColor, Int), be4._infos.glowOuterColor, null, sp);
                this._level.scroller.addChildAt(sp, Const.DP_ROOM_BACK - 1);
                this.ots.push(sp);
            }
            sp.x = this.spr.x;
            sp.y = this.spr.y;
            sp.alpha = 0.4;
            sp.rotation = this.spr.rotation;
        }
        for (o1 in this.ots) {
            o1.alpha -= 0.02 * this.be.get_tmod();
            if (o1.alpha < 0.0) {
                o1.alpha = 0.0;
            }
        }
        if (this.cd.fastCheck.exists(1778384896)) {
            this._level.fx.warnTimeKeeperSword(this.cd._getRatio(1778384896), (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), (((this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) + 1) * 24), 5636087);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.TimeKeeperSword.__eclids;
    }
}

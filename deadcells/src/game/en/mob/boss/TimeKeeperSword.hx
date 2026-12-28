// This file has been completely decompiled.
package en.mob.boss;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class TimeKeeperSword extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.TimeKeeperSword);
    public static var __eclids: Array<Int> = [40487, 38538];

    public var heiC: Int;
    public var be: en.mob.boss.TimeKeeper;
    public var area: tool.Area;
    public var ceilY: Int;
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
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = 3.1415;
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
            var var51: tool.Team = this._team;
            o = var51.opponentsIterator.reset(var51);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var area2: tool.Area = this.area;
            var var55: Bool;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (area2.isCircle) {
                        var var13: Float;
                        if (area2.relativeTo == null) {
                            var13 = area2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = area2.relativeTo;
                            var13 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var18: Bool;
                        if (var13 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var85: Float;
                            if (area2.relativeTo == null) {
                                var85 = area2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area2.relativeTo;
                                var85 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var18 = var85 < (o1.cx + o1.xr) * 24.0 + o1.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var18 = false;
                        }
                        var var23: Bool;
                        if (var18) {
                            var var116: Float;
                            if (area2.relativeTo == null) {
                                var116 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = area2.relativeTo;
                                    var116 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = area2.relativeTo;
                                    var116 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                }
                            }
                            var23 = var116 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var23 = false;
                        }
                        if (var23) {
                            var var173: Float;
                            if (area2.relativeTo == null) {
                                var173 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = area2.relativeTo;
                                    var173 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area2.relativeTo;
                                    var173 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                }
                            }
                            var55 = var173 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var55 = false;
                        }
                    } else {
                        var var235: Float;
                        if (area2.relativeTo == null) {
                            var235 = area2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = area2.relativeTo;
                            var235 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var286: Bool;
                        if (var235 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area2.widPx * 0.5) {
                            var var261: Float;
                            if (area2.relativeTo == null) {
                                var261 = area2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area2.relativeTo;
                                var261 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var286 = var261 < (o1.cx + o1.xr) * 24.0 + o1.radius + area2.widPx * 0.5;
                        } else {
                            var286 = false;
                        }
                        var var341: Bool;
                        if (var286) {
                            var var288: Float;
                            if (area2.relativeTo == null) {
                                var288 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = area2.relativeTo;
                                    var288 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area2.relativeTo;
                                    var288 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                }
                            }
                            var341 = var288 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            var341 = false;
                        }
                        if (var341) {
                            var var343: Float;
                            if (area2.relativeTo == null) {
                                var343 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = area2.relativeTo;
                                    var343 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area2.relativeTo;
                                    var343 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                                }
                            }
                            var55 = var343 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area2.heiPx * 0.5;
                        } else {
                            var55 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        var var12: Float;
                        if (area2.relativeTo == null) {
                            var12 = area2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = area2.relativeTo;
                            var12 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var416: Float;
                        if (area2.relativeTo == null) {
                            var416 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = area2.relativeTo;
                                var416 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area2.relativeTo;
                                var416 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                            }
                        }
                        var var458: Float;
                        var458 = (o1.cx + o1.xr) * 24.0;
                        var var468: Float;
                        var468 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var55 = (var12 - var458) * (var12 - var458) + (var416 - var468) * (var416 - var468) <= (area2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var var496: Float;
                        if (area2.relativeTo == null) {
                            var496 = area2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = area2.relativeTo;
                            var496 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var554: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= var496 - area2.widPx * 0.5 - o1.radius * 0.75) {
                            var var526: Float;
                            if (area2.relativeTo == null) {
                                var526 = area2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area2.relativeTo;
                                var526 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var554 = (o1.cx + o1.xr) * 24.0 < var526 + area2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var554 = false;
                        }
                        var var612: Bool;
                        if (var554) {
                            var var557: Float;
                            if (area2.relativeTo == null) {
                                var557 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area2.relativeTo;
                                    var557 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = area2.relativeTo;
                                    var557 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                }
                            }
                            var612 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var557 - area2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var612 = false;
                        }
                        if (var612) {
                            var var615: Float;
                            if (area2.relativeTo == null) {
                                var615 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area2.relativeTo;
                                    var615 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = area2.relativeTo;
                                    var615 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                                }
                            }
                            var55 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var615 + area2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var55 = false;
                        }
                    }
                }
            } else {
                var55 = false;
            }
            var var705: Bool;
            if (var55 && !this.cd.fastCheck.exists(1780482048)) {
                var o1Cd: tool.Cooldown = o1.cd;
                var var677: Float = 0.5 * o1.cd.baseFps;
                var var681: Bool;
                if (o1Cd.fastCheck.exists(1782579200)) {
                    var681 = true;
                } else {
                    var var686: Float;
                    var686 = Math.ffloor(var677 * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.CdInst;
                    get2 = o1Cd.fastCheck.get(1782579200);
                    if (get2 == null || !(var686 < get2.frames) || !false) {
                        if (var686 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                o1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                o1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var686;
                            } else {
                                var cdInst: tool.Cooldown.CdInst;
                                cdInst = new tool.Cooldown.CdInst(1782579200, var686);
                                o1Cd.fastCheck.set(1782579200, cdInst);
                                o1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var681 = false;
                }
                var705 = !var681;
            } else {
                var705 = false;
            }
            if (var705) {
                var power2: Dynamic = this.be.getOldSkillInfos("swordRain").power;
                var var34: libs.Rand = null;
                var var708: Bool = false;
                var var710: Float;
                if (power2 == null) {
                    var710 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(power2);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var710 = cast(power2, Float);
                        case TBool:
                            var710 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var var42: Array<Float>;
                            var42 = power2;
                            if (var42.length == 1) {
                                if (var708 || Cdb.NO_RANDOM) {
                                    var710 = var42[0];
                                } else {
                                    var var727: Float;
                                    var727 = var42[0];
                                    var var736: Float;
                                    if (var34 == null) {
                                        var736 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var741: Float;
                                        var741 = (var34.seed * 16807.0) % 2147483647.0;
                                        var34.seed = var741;
                                        var736 = 0.9 + ((Std.int(var741) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var754: Float;
                                    var754 = var727 * var736;
                                    var710 = (Type.typeof(var42[0]) == Type.ValueType.TInt ? Std.int((var754 > 0.0 ? var754 + 0.5 : (var754 < 0.0 ? var754 - 0.5 : 0.0))) : var754);
                                }
                            } else {
                                if (var708) {
                                    var710 = (var42[0] + var42[1]) * 0.5;
                                } else {
                                    if (var34 == null) {
                                        var var785: Float;
                                        var785 = var42[0];
                                        var var791: Float;
                                        var791 = var42[1];
                                        var710 = var785 + Math.random() * (var791 - var785);
                                    } else {
                                        var var801: Float;
                                        var801 = var42[0];
                                        var var809: Float;
                                        var809 = (var34.seed * 16807.0) % 2147483647.0;
                                        var34.seed = var809;
                                        var710 = var801 + ((Std.int(var809) & 1073741823) : Int) % 10007 / 10007.0 * (var42[1] - var801);
                                    }
                                }
                            }
                        case TClass(String):
                            var710 = cast(Std.parseInt("0x" + (power2 == null ? null : Std.string(power2)).substr(1, 999)), Int);
                        default:
                            var710 = 0.0;
                    }
                }
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var710, this.be.brutalityTier);
                ad.addTag(9);
                tool.atk.AttackUtils.hit(ad, o1);
                this.disappear();
            }
        }
        if (this.be.cy < this.cy && !this.cd.fastCheck.exists(1784676352)) {
            this._level.viewport.shakeS(0.0, 1.0, 0.5);
            var cd2: tool.Cooldown = this.cd;
            var var859: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(1784676352);
            if (get3 == null || !(var859 < get3.frames) || !false) {
                if (var859 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var859;
                    } else {
                        var cdInst2: tool.Cooldown.CdInst;
                        cdInst2 = new tool.Cooldown.CdInst(1784676352, var859);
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
        var var44: Float = 0.05 * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(1769996288)) {
            var9 = true;
        } else {
            cd2._setF(1769996288, var44, false);
            var9 = false;
        }
        if (!var9 && !this.cd.fastCheck.exists(1778384896)) {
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
                var glowInnerColor2: Null<Int>;
                glowInnerColor2 = be3._infos.glowInnerColor;
                var be4: en.mob.boss.TimeKeeper;
                be4 = this.be;
                if (be4._infos == null) {
                    be4._infos = Data.mob.byId.get(be4.type);
                }
                be2.setGlowColor(cast(glowInnerColor2, Int), be4._infos.glowOuterColor, null, sp);
                this._level.scroller.addChildAt(sp, Const.DP_ROOM_BACK - 1);
                this.ots.push(sp);
            }
            sp.posChanged = true;
            sp.x = this.spr.x;
            sp.posChanged = true;
            sp.y = this.spr.y;
            sp.alpha = 0.4;
            sp.posChanged = true;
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

    public override function getCLID(): Int {
        return en.mob.boss.TimeKeeperSword.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var heiC2: Int = this.heiC;
        if (heiC2 >= 0 && heiC2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = heiC2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), heiC2);
            @:privateAccess out4.pos += 4;
        }
        __ctx.addKnownRef(this.be);
        var ceilY2: Int = this.ceilY;
        if (ceilY2 >= 0 && ceilY2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = ceilY2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), ceilY2);
            @:privateAccess out7.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("heiC");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("be");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.TimeKeeper"));
        schema.fieldsNames.push("ceilY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.TimeKeeperSword.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var13: Int = __ctx.input.get(__ctx.inPos++);
        if (var13 == 128) {
            var13 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.heiC = var13;
        this.be = (cast __ctx.getRef(en.mob.boss.TimeKeeper, en.mob.boss.TimeKeeper.__clid) : en.mob.boss.TimeKeeper);
        var var25: Int = __ctx.input.get(__ctx.inPos++);
        if (var25 == 128) {
            var25 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.ceilY = var25;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.TimeKeeperSword.__eclids;
    }
}

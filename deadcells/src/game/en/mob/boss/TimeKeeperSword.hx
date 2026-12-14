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
        var cdInst: tool.Cooldown.CdInst;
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
        var var44: Float = Math.ffloor(cast(be.getOldSkillInfos("swordRain").props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1778384896);
        if (get2 == null || var44 >= get2.frames || !false) {
            if (var44 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var44;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1778384896, var44);
                    cd2.fastCheck.set(1778384896, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.hei = this.heiC * 24;
    }

    public override function init(): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        super.init();
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (_setV) -> this.set_sprAlpha(cast(_setV, Float));
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, cast 0, 1.0, 250.0);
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
        var cdInst: tool.Cooldown.CdInst;
        var var18: (Void -> Float);
        var var20: ((Float) -> Void);
        var t: Float = 0.1;
        var cd2: tool.Cooldown = this.cd;
        var var28: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1780482048);
        if (get2 == null || var28 >= get2.frames || !false) {
            if (var28 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var28;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1780482048, var28);
                    cd2.fastCheck.set(1780482048, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var tw2: Tweenie = this.tw;
        var var17: (Void -> Dynamic) = () -> this.sprAlpha;
        if (var17 == null) {
            var18 = null;
        } else {
            var18 = () -> cast(var17(), Float);
        }
        var var19: ((Dynamic) -> Void) = (_setV) -> this.set_sprAlpha(cast(_setV, Float));
        var20 = var19;
        var _tween: Tween = Tweenie.inlineL357(tw2, var18, var20, null, 0.0, t * 1000.0);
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
        var o: tool.Team.TeamIterator;
        var var13: Float;
        var relativeTo2: Entity;
        var var85: Float;
        var relativeTo3: Entity;
        var var18: Bool;
        var var116: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var23: Bool;
        var var173: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var55: Bool;
        var var235: Float;
        var relativeTo8: Entity;
        var var261: Float;
        var relativeTo9: Entity;
        var var286: Bool;
        var var288: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var341: Bool;
        var var343: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var12: Float;
        var relativeTo14: Entity;
        var var416: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var458: Float;
        var var468: Float;
        var var496: Float;
        var relativeTo17: Entity;
        var var526: Float;
        var relativeTo18: Entity;
        var var554: Bool;
        var var557: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var612: Bool;
        var var615: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var681: Bool;
        var var686: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var705: Bool;
        var var710: Float;
        var typeof2: Type.ValueType;
        var var47: String;
        var var42: Array<Float>;
        var var727: Float;
        var var736: Float;
        var var741: Float;
        var var754: Float;
        var var767: Float;
        var var785: Float;
        var var801: Float;
        var var809: Float;
        var cdInst2: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this._team == null) {
            o = null;
        } else {
            var var51: tool.Team = this._team;
            o = var51.opponentsIterator.reset(var51);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var area2: tool.Area = this.area;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (area2.isCircle) {
                        if (area2.relativeTo == null) {
                            var13 = area2.x;
                        } else {
                            relativeTo2 = area2.relativeTo;
                            var13 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (var13 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (area2.relativeTo == null) {
                                var85 = area2.x;
                            } else {
                                relativeTo3 = area2.relativeTo;
                                var85 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var18 = var85 < (o1.cx + o1.xr) * 24.0 + o1.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var18 = false;
                        }
                        if (var18) {
                            if (area2.relativeTo == null) {
                                var116 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = area2.relativeTo;
                                    var116 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo5 = area2.relativeTo;
                                    var116 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                }
                            }
                            var23 = var116 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var23 = false;
                        }
                        if (var23) {
                            if (area2.relativeTo == null) {
                                var173 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = area2.relativeTo;
                                    var173 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo7 = area2.relativeTo;
                                    var173 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                }
                            }
                            var55 = var173 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var55 = false;
                        }
                    } else {
                        if (area2.relativeTo == null) {
                            var235 = area2.x;
                        } else {
                            relativeTo8 = area2.relativeTo;
                            var235 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (var235 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area2.widPx * 0.5) {
                            if (area2.relativeTo == null) {
                                var261 = area2.x;
                            } else {
                                relativeTo9 = area2.relativeTo;
                                var261 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var286 = var261 < (o1.cx + o1.xr) * 24.0 + o1.radius + area2.widPx * 0.5;
                        } else {
                            var286 = false;
                        }
                        if (var286) {
                            if (area2.relativeTo == null) {
                                var288 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = area2.relativeTo;
                                    var288 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo11 = area2.relativeTo;
                                    var288 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                }
                            }
                            var341 = var288 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            var341 = false;
                        }
                        if (var341) {
                            if (area2.relativeTo == null) {
                                var343 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = area2.relativeTo;
                                    var343 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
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
                        if (area2.relativeTo == null) {
                            var12 = area2.x;
                        } else {
                            relativeTo14 = area2.relativeTo;
                            var12 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (area2.relativeTo == null) {
                            var416 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = area2.relativeTo;
                                var416 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                relativeTo16 = area2.relativeTo;
                                var416 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                            }
                        }
                        var458 = (o1.cx + o1.xr) * 24.0;
                        var468 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var55 = (var12 - var458) * (var12 - var458) + (var416 - var468) * (var416 - var468) <= (area2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (area2.relativeTo == null) {
                            var496 = area2.x;
                        } else {
                            relativeTo17 = area2.relativeTo;
                            var496 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var496 - area2.widPx * 0.5 - o1.radius * 0.75) {
                            if (area2.relativeTo == null) {
                                var526 = area2.x;
                            } else {
                                relativeTo18 = area2.relativeTo;
                                var526 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var554 = (o1.cx + o1.xr) * 24.0 < var526 + area2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var554 = false;
                        }
                        if (var554) {
                            if (area2.relativeTo == null) {
                                var557 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = area2.relativeTo;
                                    var557 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo20 = area2.relativeTo;
                                    var557 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                }
                            }
                            var612 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var557 - area2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var612 = false;
                        }
                        if (var612) {
                            if (area2.relativeTo == null) {
                                var615 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = area2.relativeTo;
                                    var615 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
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
            if (var55 && !this.cd.fastCheck.exists(1780482048)) {
                var o1Cd: tool.Cooldown = o1.cd;
                var var677: Float = 0.5 * o1.cd.baseFps;
                if (o1Cd.fastCheck.exists(1782579200)) {
                    var681 = true;
                } else {
                    var686 = Math.ffloor(var677 * 1000.0) / 1000.0;
                    get2 = o1Cd.fastCheck.get(1782579200);
                    if (get2 == null || var686 >= get2.frames || !false) {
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
                if (power2 == null) {
                    var710 = 0.0;
                } else {
                    typeof2 = Type.typeof(power2);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var710 = cast(power2, Float);
                        case TBool:
                            var710 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                        case TClass(var39):
                            if (var39 != hl.types.ArrayBase) {
                                if (var39 != String) {
                                    var710 = 0.0;
                                } else {
                                    if (power2 == null) {
                                        var47 = null;
                                    } else {
                                        var47 = Std.string(power2);
                                    }
                                    var710 = cast(Std.parseInt("0x" + var47.substr(1, 999)), Int);
                                }
                            } else {
                                var42 = power2;
                                if (var42.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var727 = var42[0];
                                        if (null == null) {
                                            var736 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var741 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var741;
                                            var736 = 0.9 + ((Std.int(var741) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var754 = var727 * var736;
                                        if (Type.typeof(var42[0]) == Type.ValueType.TInt) {
                                            var767 = Std.int((var754 > 0.0 ? var754 + 0.5 : (var754 < 0.0 ? var754 - 0.5 : 0.0)));
                                        } else {
                                            var767 = var754;
                                        }
                                        var710 = var767;
                                    } else {
                                        var710 = var42[0];
                                    }
                                } else {
                                    if (false) {
                                        var710 = (var42[0] + var42[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var785 = var42[0];
                                            var710 = var785 + Math.random() * (var42[1] - var785);
                                        } else {
                                            var801 = var42[0];
                                            var809 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var809;
                                            var710 = var801 + ((Std.int(var809) & 1073741823) : Int) % 10007 / 10007.0 * (var42[1] - var801);
                                        }
                                    }
                                }
                            }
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
            if (get3 == null || var859 >= get3.frames || !false) {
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
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var spPivot: SpritePivot;
        var be2: en.mob.boss.TimeKeeper;
        var be3: en.mob.boss.TimeKeeper;
        var glowInnerColor2: Null<Int>;
        var be4: en.mob.boss.TimeKeeper;
        var var122: Float;
        var var130: Float;
        var var43: LevelMap;
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var44: Float = 0.05 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1769996288)) {
            var9 = true;
        } else {
            var var47: Float = Math.ffloor(var44 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1769996288);
            if (get2 == null || var47 >= get2.frames || !false) {
                if (var47 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var47;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1769996288, var47);
                        cd2.fastCheck.set(1769996288, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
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
                sp = new HSprite(this.spr.lib, this.spr.groupName, this.spr.frame, null);
                spPivot = sp.pivot;
                spPivot.centerFactorX = 0.5;
                spPivot.centerFactorY = 0.0;
                spPivot.usingFactor = true;
                spPivot.isUndefined = false;
                be2 = this.be;
                be3 = this.be;
                if (be3._infos == null) {
                    be3._infos = Data.mob.byId.get(be3.type);
                }
                glowInnerColor2 = be3._infos.glowInnerColor;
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
            var fx2: Fx = this._level.fx;
            var var120: Float = this.cd._getRatio(1778384896);
            if (this.spr != null) {
                var122 = this.spr.x;
            } else {
                var122 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var130 = this.spr.y;
            } else {
                var130 = (this.cy + this.yr) * 24.0;
            }
            if (this._level == null) {
                var43 = null;
            } else {
                var43 = this._level.map;
            }
            fx2.warnTimeKeeperSword(var120, var122, var130, (var43.getGroundY(this.cx, this.cy) + 1) * 24, 5636087);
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var13: Int = input2.get(inPos2);
        if (var13 == 128) {
            var13 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.heiC = var13;
        this.be = (cast __ctx.getRef(en.mob.boss.TimeKeeper, en.mob.boss.TimeKeeper.__clid) : en.mob.boss.TimeKeeper);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var23: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var25: Int = input3.get(inPos3);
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

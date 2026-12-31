// This file has been completely decompiled.
package en.ltrap;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.HSprite;

class PullBomb extends en.LevelTrap {
    public static var __eclids: Array<Int> = [49418, 41441, 38538];

    public var skill: OldSkill;
    @:s public var warnLevel: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = this.yr = 0.5;
        this.radius = 24.0 * (cast 4);
        this.hei = 24.0;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "trapRound", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        super.setGlowColor(9236735, null, null, null);
    }

    public override function init(): Void {
        super.init();
        this.skill = new OldSkill("shoot", this, null);
        this.skill.setTimers(1.15, cast 12, null);
        this.skill.dynOnChargeStart = function() {
        this._level.fx.pullTrapTrigger((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 4308567);
        this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/trap_pull_charge.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    };
        this.skill.dynOnCharging = function(r): Void { this._level.fx.pullTrapCharge((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, r, 4308567); };
        this.skill.dynOnExecute = function(_arg: Float) {
        var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var values: Array<Float>;
        var a: tool.atk.AttackData;
        this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/trap_pull_explode.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var value: Null<Float> = 0.2;
        var value2: Null<Float> = 0.5;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(16763904, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        this._level.fx.pullTrapDeflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 16757504);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
            if (this.tryToApplyForce(e, -0.85)) {
                if (this.isOpponent(e)) {
                    if (Data.truelle == null) {
                        info = null;
                    } else {
                        info = Data.truelle.byId.get("PullBombHeroDmg");
                    }
                    if (info == null) {
                        values = null;
                    } else {
                        values = info.value0;
                    }
                    a = tool.atk.AttackUtils.createFromMob(this, values, null);
                } else {
                    if (Data.truelle == null) {
                        info = null;
                    } else {
                        info = Data.truelle.byId.get("PullBombMobDmg");
                    }
                    if (info == null) {
                        values = null;
                    } else {
                        values = info.value0;
                    }
                    a = tool.atk.AttackUtils.createFromMob(this, values, null);
                }
                a.addTag(19);
                a.dmgMultiplier *= 0.1 + 0.9 * this.getDistIntensity(e);
                a.addTag(7);
                a.addTag(9);
                a.dmgType = DamageType.Electricity;
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    e.setAffectS(8, this.isOpponent(e) ? 0.5 : 1.5);
                }
            }
        }
    };
    }

    public function tryToApplyForce(e: Entity, pow_: Float): Bool {
        if (!Std.is(e, en.Mob) && (!e._targetable || !super.isOpponent(e))) {
            return false;
        }
        if (e.life <= 0 || e.destroyed || this.getDistIntensity(e) <= 0.0 || !e.canBeHitBy(this)) {
            return false;
        }
        var dr: Float = 0.4 + 0.6 * this.getDistIntensity(e);
        if (e.affects[3].length > 0) {
            dr *= 0.2;
        }
        if (e.affects[11].length > 0) {
            dr *= 0.1;
        }
        var a: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((e.cy + e.yr) * 24.0 - e.hei * 0.5), (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0);
        var py: Float = Math.sin(a) * pow_ * dr;
        if (!e.cd._hasSetF(790626304, 3.0 * e.cd.baseFps, false)) {
            var f: Float = 0.2;
            e.dx *= f;
            e.dy *= f;
            e.bdx *= f;
            e.bdy *= f;
        }
        var value: Float = Math.cos(a) * pow_ * dr;
        var flag: Bool;
        if (e._level != null) {
            if ((e._level == null ? null : e._level.map) != null) {
                if ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0) {
                    flag = true;
                } else {
                    if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                        var levelMap: LevelMap;
                        if (e._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = e._level.map;
                        }
                        var cx: Int = e.cx;
                        var cy: Int = e.cy;
                        flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        e.bump(value, (flag ? ((py < 0.0 ? -py : py) <= 0.05 ? 0.0 : py) : py), null);
        e.setAffectS(68, 0.1);
        if (!e.cd._hasSetF(792723456, 0.06 * e.cd.baseFps, false)) {
            var n: Int = (this.getDistIntensity(e) >= 0.5 ? 16754176 : 3057105);
            e.colorBlink(n, dr, 0.15);
        }
        return true;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.y -= this.hei * 0.5;
        if (this.warnLevel > 0.0 && !this.cd._hasSetF(962592768, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.pullTrapRadius((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, this.warnLevel, 16711680);
        }
        var cd3: tool.Cooldown = this.cd;
        var value: Float = 0.03 * this.cd.baseFps;
        var flag: Bool;
        if (cd3.fastCheck.exists(964689920)) {
            flag = true;
        } else {
            cd3._setF(964689920, value, false);
            flag = false;
        }
        if (!flag && this.skill.isReady()) {
            this._level.fx.pullTrapReady((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4308567);
        }
    }

    public function getDistIntensity(e: Entity): Float {
        var r: Float = (Std.is(e, en.Mob) ? this.radius + 72.0 : this.radius);
        var value: Float;
        if (e == null) {
            value = 99999.0;
        } else {
            var value2: Float = (this.cx + this.xr) * 24.0;
            var value3: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value4: Float = (e.cx + e.xr) * 24.0;
            var value5: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            value = Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5));
        }
        var value6: Float = 1.0 - value / (r + e.radius);
        if (value6 < 0.0) {
            return 0.0;
        }
        return (value6 > 1.0 ? 1.0 : value6);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.warnLevel = 0.0;
        var e1: Entity;
        if (this.skill.isReady()) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                e1 = e.next();
                var flag: Bool;
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                    if (e1.affects[48].length <= 0) {
                        var ray0Var397_2: Bool;
                        var ray0Var165: LevelMap;
                        var ray0Var27: LevelMap;
                        var ray0Var251: LevelMap;
                        var ray0Var267: LevelMap;
                        var ray0Var40: LevelMap;
                        var ray0Var358: LevelMap;
                        var ray0Var390: Int;
                        var ray0Var651: Int;
                        var ray0RtFlag0:Bool = false;
                        var ray0RtLimit0:Null<Int> = null;
                        var ray0RtOwner0:Entity = this;
                        var ray0Var24: Bool;
                        if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                            var ray0Var22: LevelMap = (this._level == null ? null : this._level.map);
                            var ray0HCx: Int = e1.cx;
                            var ray0HCy: Int = e1.cy;
                            ray0Var24 = ray0Var22.hasColl(ray0HCx, ray0HCy);
                        } else {
                            ray0Var24 = false;
                        }
                        if (ray0Var24) {
                            ray0Var397_2 = super.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || super.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                        } else {
                            var ray0Var132: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var ray0Var140: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var ray0Var149: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                            var ray0Var162: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                            if (ray0RtLimit0 != null) {
                                var ray0Var163: Int = ray0Var132;
                                var ray0Var34: Int = ray0Var140;
                                var ray0Var35: Int = ray0Var149;
                                var ray0Var36: Int = ray0Var162;
                                if ((this : Entity)._level == null) {
                                    ray0Var165 = null;
                                } else {
                                    ray0Var165 = (this : Entity)._level.map;
                                }
                                var ray0Var42: Bool;
                                if (!(ray0Var132 >= 0 && ray0Var132 < ray0Var165.wid && ray0Var140 >= 0 && ray0Var140 < ray0Var165.hei) || ray0Var165.hasColl(ray0Var132, ray0Var140) && ray0Var165.collisions[ray0Var132 + ray0Var140 * ray0Var165.wid] & 4 == 0) {
                                    if (ray0RtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            ray0Var27 = null;
                                        } else {
                                            ray0Var27 = (this : Entity)._level.map;
                                        }
                                        if (ray0Var132 >= 0 && ray0Var132 < ray0Var27.wid && ray0Var140 >= 0 && ray0Var140 < ray0Var27.hei) {
                                            if (ray0Var27.collisions[ray0Var132 + ray0Var140 * ray0Var27.wid] & 8 != 0) {
                                                if (ray0Var27.hasColl(ray0Var132, ray0Var140 + 1)) {
                                                    var ray0RtIndex = ray0Var140 - 1;
                                                    ray0Var42 = ray0Var132 >= 0 && ray0Var132 < ray0Var27.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var27.hei && ray0Var27.collisions[ray0Var132 + (ray0RtIndex) * ray0Var27.wid] & 512 != 0;
                                                } else {
                                                    ray0Var42 = true;
                                                }
                                            } else {
                                                ray0Var42 = false;
                                            }
                                        } else {
                                            ray0Var42 = false;
                                        }
                                    } else {
                                        ray0Var42 = false;
                                    }
                                } else {
                                    ray0Var42 = true;
                                }
                                var ray0Var45: Bool;
                                if (!ray0Var42) {
                                    if ((this : Entity)._level == null) {
                                        ray0Var251 = null;
                                    } else {
                                        ray0Var251 = (this : Entity)._level.map;
                                    }
                                    var ray0Var253: Int = cast(ray0RtLimit0, Int);
                                    var ray0Var256: Int = ray0Var132 + ray0Var140 * ray0Var251.wid;
                                    if (ray0Var256 >= ray0Var251.fastSpots.length) {
                                        ray0Var45 = false;
                                    } else {
                                        var ray0Var46: SpotFlags = ray0Var251.fastSpots[ray0Var256];
                                        if (ray0Var46 != null && (ray0Var253 > 31 ? ray0Var46.high : ray0Var46.low) & 1 << ray0Var253 != 0) { ray0Var45 = true; } else { ray0Var45 = false; }
                                    }
                                } else {
                                    ray0Var45 = true;
                                }
                                var ray0Var377: Bool;
                                if (ray0Var45) {
                                    if ((this : Entity)._level == null) {
                                        ray0Var267 = null;
                                    } else {
                                        ray0Var267 = (this : Entity)._level.map;
                                    }
                                    var ray0Var49: Bool;
                                    if (!(ray0Var149 >= 0 && ray0Var149 < ray0Var267.wid && ray0Var162 >= 0 && ray0Var162 < ray0Var267.hei) || ray0Var267.hasColl(ray0Var149, ray0Var162) && ray0Var267.collisions[ray0Var149 + ray0Var162 * ray0Var267.wid] & 4 == 0) {
                                        if (ray0RtFlag0) {
                                            if ((this : Entity)._level == null) {
                                                ray0Var40 = null;
                                            } else {
                                                ray0Var40 = (this : Entity)._level.map;
                                            }
                                            if (ray0Var149 >= 0 && ray0Var149 < ray0Var40.wid && ray0Var162 >= 0 && ray0Var162 < ray0Var40.hei) {
                                                if (ray0Var40.collisions[ray0Var149 + ray0Var162 * ray0Var40.wid] & 8 != 0) {
                                                    if (ray0Var40.hasColl(ray0Var149, ray0Var162 + 1)) {
                                                        var ray0RtIndex = ray0Var162 - 1;
                                                        ray0Var49 = ray0Var149 >= 0 && ray0Var149 < ray0Var40.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var40.hei && ray0Var40.collisions[ray0Var149 + (ray0RtIndex) * ray0Var40.wid] & 512 != 0;
                                                    } else {
                                                        ray0Var49 = true;
                                                    }
                                                } else {
                                                    ray0Var49 = false;
                                                }
                                            } else {
                                                ray0Var49 = false;
                                            }
                                        } else {
                                            ray0Var49 = false;
                                        }
                                    } else {
                                        ray0Var49 = true;
                                    }
                                    var ray0Var50: Bool;
                                    if (!ray0Var49) {
                                        if ((this : Entity)._level == null) {
                                            ray0Var358 = null;
                                        } else {
                                            ray0Var358 = (this : Entity)._level.map;
                                        }
                                        var ray0Var360: Int = cast(ray0RtLimit0, Int);
                                        var ray0Var363: Int = ray0Var149 + ray0Var162 * ray0Var358.wid;
                                        if (ray0Var363 >= ray0Var358.fastSpots.length) {
                                            ray0Var50 = false;
                                        } else {
                                            var ray0Var368: SpotFlags = ray0Var358.fastSpots[ray0Var363];
                                            if (ray0Var368 != null && (ray0Var360 > 31 ? ray0Var368.high : ray0Var368.low) & 1 << ray0Var360 != 0) { ray0Var50 = true; } else { ray0Var50 = false; }
                                        }
                                    } else {
                                        ray0Var50 = true;
                                    }
                                    ray0Var377 = !ray0Var50;
                                } else {
                                    ray0Var377 = true;
                                }
                                if (ray0Var377) {
                                    ray0Var397_2 = false;
                                } else {
                                    var ray0Var380: Int = ray0Var162 - ray0Var140;
                                    var ray0Var381: Int = ray0Var149 - ray0Var132;
                                    var ray0Var383: Int = (ray0Var380 < 0 ? -ray0Var380 : ray0Var380);
                                    var ray0Var385: Int = (ray0Var381 < 0 ? -ray0Var381 : ray0Var381);
                                    var ray0Var386: Bool = ray0Var383 > ray0Var385;
                                    if (ray0Var386) {
                                        ray0Var163 = ray0Var140;
                                        ray0Var34 = ray0Var132;
                                        ray0Var35 = ray0Var162;
                                        ray0Var36 = ray0Var149;
                                    }
                                    if (ray0Var35 < ray0Var163) {
                                        var ray0Var387: Int = ray0Var163;
                                        ray0Var163 = ray0Var35;
                                        ray0Var35 = ray0Var387;
                                        var ray0Var388: Int = ray0Var34;
                                        ray0Var34 = ray0Var36;
                                        ray0Var36 = ray0Var388;
                                    }
                                    var ray0Var389: Int = ray0Var35 - ray0Var163;
                                    var ray0Var390: Int = ray0Var36 - ray0Var34;
                                    var ray0Var392T: Int = (ray0Var390 < 0 ? -ray0Var390 : ray0Var390);
                                    var ray0Var392: Int = Math.floor(ray0Var392T);
                                    var ray0Var396: Int = Math.floor(ray0Var389 / 2.0);
                                    var ray0Var54: Int = ray0Var34;
                                    var ray0Var55: Int = (ray0Var34 < ray0Var36 ? 1 : -1);
                                    var ray0Var397: Bool = true;
                                    if (ray0Var386) {
                                        for (ray0Var398 in ray0Var163...(ray0Var35 + 1)) {
                                            var ray0Var400: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                            var ray0Var63: Bool;
                                            if (!(ray0Var54 >= 0 && ray0Var54 < ray0Var400.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var400.hei) || (ray0Var54 >= 0 && ray0Var54 < ray0Var400.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var400.hei ? ray0Var400.collisions[ray0Var54 + ray0Var398 * ray0Var400.wid] & 1 != 0 : true) && ray0Var400.collisions[ray0Var54 + ray0Var398 * ray0Var400.wid] & 4 == 0) {
                                                if (ray0RtFlag0) {
                                                    var ray0Var433: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                                    if (ray0Var54 >= 0 && ray0Var54 < ray0Var433.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var433.hei) {
                                                        if (ray0Var433.collisions[ray0Var54 + ray0Var398 * ray0Var433.wid] & 8 != 0) {
                                                            if (ray0Var433.hasColl(ray0Var54, ray0Var398 + 1)) {
                                                                var ray0RtIndex = ray0Var398 - 1;
                                                                ray0Var63 = ray0Var54 >= 0 && ray0Var54 < ray0Var433.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var433.hei && ray0Var433.collisions[ray0Var54 + (ray0RtIndex) * ray0Var433.wid] & 512 != 0;
                                                            } else {
                                                                ray0Var63 = true;
                                                            }
                                                        } else {
                                                            ray0Var63 = false;
                                                        }
                                                    } else {
                                                        ray0Var63 = false;
                                                    }
                                                } else {
                                                    ray0Var63 = false;
                                                }
                                            } else {
                                                ray0Var63 = true;
                                            }
                                            var ray0Var65: Bool;
                                            if (!ray0Var63) {
                                                var ray0Var487: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                                var ray0Var489: Int = cast(ray0RtLimit0, Int);
                                                var ray0Var492: Int = ray0Var54 + ray0Var398 * ray0Var487.wid;
                                                if (ray0Var492 >= ray0Var487.fastSpots.length) {
                                                    ray0Var65 = false;
                                                } else {
                                                    var ray0Var497: SpotFlags = ray0Var487.fastSpots[ray0Var492];
                                                    if (ray0Var497 != null && (ray0Var489 > 31 ? ray0Var497.high : ray0Var497.low) & 1 << ray0Var489 != 0) { ray0Var65 = true; } else { ray0Var65 = false; }
                                                }
                                            } else {
                                                ray0Var65 = true;
                                            }
                                            if (!ray0Var65) {
                                                ray0Var397 = false;
                                                break;
                                            }
                                            ray0Var396 -= ray0Var392;
                                            if (ray0Var396 < 0) {
                                                ray0Var54 += ray0Var55;
                                                ray0Var396 += ray0Var389;
                                            }
                                        }
                                    } else {
                                        for (ray0Var514 in ray0Var163...(ray0Var35 + 1)) {
                                            var ray0Var516: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                            var ray0Var607: Bool;
                                            if (!(ray0Var514 >= 0 && ray0Var514 < ray0Var516.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var516.hei) || (ray0Var514 >= 0 && ray0Var514 < ray0Var516.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var516.hei ? ray0Var516.collisions[ray0Var514 + ray0Var54 * ray0Var516.wid] & 1 != 0 : true) && ray0Var516.collisions[ray0Var514 + ray0Var54 * ray0Var516.wid] & 4 == 0) {
                                                if (ray0RtFlag0) {
                                                    var ray0Var552: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                                    if (ray0Var514 >= 0 && ray0Var514 < ray0Var552.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var552.hei) {
                                                        if (ray0Var552.collisions[ray0Var514 + ray0Var54 * ray0Var552.wid] & 8 != 0) {
                                                            if (ray0Var552.hasColl(ray0Var514, ray0Var54 + 1)) {
                                                                var ray0RtIndex = ray0Var54 - 1;
                                                                ray0Var607 = ray0Var514 >= 0 && ray0Var514 < ray0Var552.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var552.hei && ray0Var552.collisions[ray0Var514 + (ray0RtIndex) * ray0Var552.wid] & 512 != 0;
                                                            } else {
                                                                ray0Var607 = true;
                                                            }
                                                        } else {
                                                            ray0Var607 = false;
                                                        }
                                                    } else {
                                                        ray0Var607 = false;
                                                    }
                                                } else {
                                                    ray0Var607 = false;
                                                }
                                            } else {
                                                ray0Var607 = true;
                                            }
                                            var ray0Var617: Bool;
                                            if (!ray0Var607) {
                                                var ray0Var609: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                                var ray0Var611: Int = cast(ray0RtLimit0, Int);
                                                var ray0Var614: Int = ray0Var514 + ray0Var54 * ray0Var609.wid;
                                                if (ray0Var614 >= ray0Var609.fastSpots.length) {
                                                    ray0Var617 = false;
                                                } else {
                                                    var ray0Var620: SpotFlags = ray0Var609.fastSpots[ray0Var614];
                                                    if (ray0Var620 != null && (ray0Var611 > 31 ? ray0Var620.high : ray0Var620.low) & 1 << ray0Var611 != 0) { ray0Var617 = true; } else { ray0Var617 = false; }
                                                }
                                            } else {
                                                ray0Var617 = true;
                                            }
                                            if (!ray0Var617) {
                                                ray0Var397 = false;
                                                break;
                                            }
                                            ray0Var396 -= ray0Var392;
                                            if (ray0Var396 < 0) {
                                                ray0Var54 += ray0Var55;
                                                ray0Var396 += ray0Var389;
                                            }
                                        }
                                    }
                                    ray0Var397_2 = ray0Var397;
                                }
                            } else {
                                var ray0Var634: Int = ray0Var132;
                                var ray0Var635: Int = ray0Var140;
                                var ray0Var636: Int = ray0Var149;
                                var ray0Var637: Int = ray0Var162;
                                var ray0Var66: ((Int, Int) -> Bool) = (ray0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(ray0Var66(ray0Var132, ray0Var140) && ray0Var66(ray0Var149, ray0Var162))) {
                                    ray0Var397_2 = false;
                                } else {
                                    var ray0Var641: Int = ray0Var162 - ray0Var140;
                                    var ray0Var642: Int = ray0Var149 - ray0Var132;
                                    var ray0Var644: Int = (ray0Var641 < 0 ? -ray0Var641 : ray0Var641);
                                    var ray0Var646: Int = (ray0Var642 < 0 ? -ray0Var642 : ray0Var642);
                                    var ray0Var647: Bool = ray0Var644 > ray0Var646;
                                    if (ray0Var647) {
                                        ray0Var634 = ray0Var140;
                                        ray0Var635 = ray0Var132;
                                        ray0Var636 = ray0Var162;
                                        ray0Var637 = ray0Var149;
                                    }
                                    if (ray0Var636 < ray0Var634) {
                                        var ray0Var648: Int = ray0Var634;
                                        ray0Var634 = ray0Var636;
                                        ray0Var636 = ray0Var648;
                                        var ray0Var649: Int = ray0Var635;
                                        ray0Var635 = ray0Var637;
                                        ray0Var637 = ray0Var649;
                                    }
                                    var ray0Var650: Int = ray0Var636 - ray0Var634;
                                    var ray0Var651: Int = ray0Var637 - ray0Var635;
                                    var ray0Var655T: Int = (ray0Var651 < 0 ? -ray0Var651 : ray0Var651);
                                    var ray0Var655: Int = Math.floor(ray0Var655T);
                                    var ray0Var659: Int = Math.floor(ray0Var650 / 2.0);
                                    var ray0Var660: Int = ray0Var635;
                                    var ray0Var661: Int = (ray0Var635 < ray0Var637 ? 1 : -1);
                                    var ray0Var662: Bool = true;
                                    if (ray0Var647) {
                                        for (ray0Var666 in ray0Var634...(ray0Var636 + 1)) {
                                            if (!ray0Var66(ray0Var660, ray0Var666)) {
                                                ray0Var662 = false;
                                                break;
                                            }
                                            ray0Var659 -= ray0Var655;
                                            if (ray0Var659 < 0) {
                                                ray0Var660 += ray0Var661;
                                                ray0Var659 += ray0Var650;
                                            }
                                        }
                                    } else {
                                        for (ray0Var676 in ray0Var634...(ray0Var636 + 1)) {
                                            if (!ray0Var66(ray0Var676, ray0Var660)) {
                                                ray0Var662 = false;
                                                break;
                                            }
                                            ray0Var659 -= ray0Var655;
                                            if (ray0Var659 < 0) {
                                                ray0Var660 += ray0Var661;
                                                ray0Var659 += ray0Var650;
                                            }
                                        }
                                    }
                                    ray0Var397_2 = ray0Var662;
                                }
                            }
                        }
                        flag = !ray0Var397_2;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = true;
                }
                if (flag) {
                    continue;
                }
                if (this.getDistIntensity(e1) > 0.0) {
                    var skill: OldSkill;
                    skill = this.skill;
                    this.skill.prepare(null);
                    break;
                }
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var cx4: Int;
                    cx4 = this.cx;
                    var cx5: Float;
                    cx5 = this.cx;
                    var xr3: Float;
                    xr3 = this.xr;
                    var value2: Float;
                    value2 = (cx5 + this.xr) * 24.0;
                    var cy4: Int;
                    cy4 = this.cy;
                    var cy5: Float;
                    cy5 = this.cy;
                    var yr3: Float;
                    yr3 = this.yr;
                    var value3: Float;
                    value3 = (cy5 + this.yr) * 24.0;
                    var hei4: Float;
                    hei4 = this.hei;
                    var value4: Float;
                    value4 = value3 - this.hei * 0.5;
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var value5: Float;
                    value5 = (e1Cx6 + e1.xr) * 24.0;
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var value6: Float;
                    value6 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei3: Float;
                    e1Hei3 = e1.hei;
                    var value7: Float;
                    value7 = value6 - e1.hei * 0.5;
                    value = Math.sqrt((value2 - value5) * (value2 - value5) + (value4 - value7) * (value4 - value7));
                }
                if (24.0 * (cast 10) + e1.radius >= value) {
                    var warnLevel: Float;
                    warnLevel = this.warnLevel;
                    var value8: Float;
                    if (e1 == null) {
                        value8 = 99999.0;
                    } else {
                        var value9: Float;
                        if (e1 == null) {
                            value9 = 99999.0;
                        } else {
                            var cx6: Int;
                            cx6 = this.cx;
                            var cx7: Float;
                            cx7 = this.cx;
                            var xr4: Float;
                            xr4 = this.xr;
                            var value10: Float;
                            value10 = cx7 + this.xr;
                            var e1Cx7: Int;
                            e1Cx7 = e1.cx;
                            var e1Cx8: Float;
                            e1Cx8 = e1.cx;
                            var e1Xr3: Float;
                            e1Xr3 = e1.xr;
                            var value11: Float;
                            value11 = value10 - (e1Cx8 + e1.xr);
                            var cy6: Int;
                            cy6 = this.cy;
                            var cy7: Float;
                            cy7 = this.cy;
                            var yr4: Float;
                            yr4 = this.yr;
                            var value12: Float;
                            value12 = cy7 + this.yr;
                            var hei2: Float;
                            hei2 = this.hei;
                            var value13: Float;
                            value13 = value12 - 0.020833333333333332 * this.hei;
                            var e1Cy7: Int;
                            e1Cy7 = e1.cy;
                            var e1Cy8: Float;
                            e1Cy8 = e1.cy;
                            var e1Yr3: Float;
                            e1Yr3 = e1.yr;
                            var value14: Float;
                            value14 = e1Cy8 + e1.yr;
                            var e1Hei: Float;
                            e1Hei = e1.hei;
                            var value15: Float;
                            value15 = value13 - (value14 - 0.020833333333333332 * e1.hei);
                            value9 = value11 * value11 + value15 * value15;
                        }
                        value8 = Math.sqrt(value9);
                    }
                    var value16: Float;
                    value16 = 1.0 - (value8 - (cast 4)) / ((cast 10) - (cast 4));
                    var warnLevel3: Float = (value16 < warnLevel ? warnLevel : value16);
                    this.warnLevel = warnLevel3;
                }
            }
        }
        if (this.skill.chargeF > 0.0) {
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
                this.tryToApplyForce(e1, 0.13);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.PullBomb.__eclids;
    }
}

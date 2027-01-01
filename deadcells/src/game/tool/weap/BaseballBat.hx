// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;

class BaseballBat extends tool.Weapon {
    public var legStun: Float;
    public var legRadius: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.legStun = cast(Data.affix.byId.get("GraphicViolence").props.duration, Float);
        this.legRadius = cast(Data.affix.byId.get("GraphicViolence").props.radius, Float);
    }

    public override function onBeforeCurSkillPrepare(): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        super.onBeforeCurSkillPrepare();
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var e1CanBeHitBy: Bool = e.canBeHitBy(this.owner);
            var flag: Bool;
            if (e1CanBeHitBy) {
                var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (area.isCircle) {
                            var value: Float;
                            if (area.relativeTo == null) {
                                value = area.x;
                            } else {
                                var relativeTo3: Entity = area.relativeTo;
                                var cx3: Float = relativeTo3.cx;
                                var value2: Float = (cx3 + relativeTo3.xr) * 24.0;
                                value = value2 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx2: Float = e.cx;
                            var value3: Float = (e1Cx2 + e.xr) * 24.0;
                            var diff: Float = value3 - e.radius;
                            var flag2: Bool;
                            if (value >= diff - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value5: Float;
                                if (area.relativeTo == null) {
                                    value5 = area.x;
                                } else {
                                    var relativeTo4: Entity = area.relativeTo;
                                    var cx5: Float = relativeTo4.cx;
                                    var value6: Float = (cx5 + relativeTo4.xr) * 24.0;
                                    value5 = value6 + area.x * area.relativeTo.dir;
                                }
                                var e1Cx4: Float = e.cx;
                                var value7: Float = (e1Cx4 + e.xr) * 24.0;
                                var value8: Float = value7 + e.radius;
                                flag2 = value5 < value8 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value9: Float;
                                if (area.relativeTo == null) {
                                    value9 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo7: Entity = area.relativeTo;
                                        var cy3: Float = relativeTo7.cy;
                                        var value10: Float = (cy3 + relativeTo7.yr) * 24.0;
                                        value9 = value10 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo9: Entity = area.relativeTo;
                                        var cy5: Float = relativeTo9.cy;
                                        var value11: Float = (cy5 + relativeTo9.yr) * 24.0;
                                        value9 = value11 - relativeTo9.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cy2: Float = e.cy;
                                var value13: Float = (e1Cy2 + e.yr) * 24.0;
                                var value14: Float = value13 - e.hei * 0.5;
                                var value15: Float = value14 - e.hei * 0.5;
                                flag3 = value9 >= value15 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value16: Float;
                                if (area.relativeTo == null) {
                                    value16 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo11: Entity = area.relativeTo;
                                        var cy7: Float = relativeTo11.cy;
                                        var value17: Float = (cy7 + relativeTo11.yr) * 24.0;
                                        value16 = value17 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo13: Entity = area.relativeTo;
                                        var cy9: Float = relativeTo13.cy;
                                        var value18: Float = (cy9 + relativeTo13.yr) * 24.0;
                                        value16 = value18 - relativeTo13.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cy4: Float = e.cy;
                                var value19: Float = (e1Cy4 + e.yr) * 24.0;
                                var value20: Float = value19 - e.hei * 0.5;
                                var value21: Float = value20 + e.hei * 0.5;
                                flag = value16 < value21 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value22: Float;
                            if (area.relativeTo == null) {
                                value22 = area.x;
                            } else {
                                var relativeTo14: Entity = area.relativeTo;
                                var cx7: Float = relativeTo14.cx;
                                var value23: Float = (cx7 + relativeTo14.xr) * 24.0;
                                value22 = value23 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx6: Float = e.cx;
                            var value24: Float = (e1Cx6 + e.xr) * 24.0;
                            var diff: Float = value24 - e.radius;
                            var flag4: Bool;
                            if (value22 >= diff - area.widPx * 0.5) {
                                var value26: Float;
                                if (area.relativeTo == null) {
                                    value26 = area.x;
                                } else {
                                    var relativeTo16: Entity = area.relativeTo;
                                    var cx9: Float = relativeTo16.cx;
                                    var value27: Float = (cx9 + relativeTo16.xr) * 24.0;
                                    value26 = value27 + area.x * area.relativeTo.dir;
                                }
                                var e1Cx8: Float = e.cx;
                                var value28: Float = (e1Cx8 + e.xr) * 24.0;
                                var value29: Float = value28 + e.radius;
                                flag4 = value26 < value29 + area.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value30: Float;
                                if (area.relativeTo == null) {
                                    value30 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = area.relativeTo;
                                        var cy11: Float = relativeTo19.cy;
                                        var value31: Float = (cy11 + relativeTo19.yr) * 24.0;
                                        value30 = value31 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo21: Entity = area.relativeTo;
                                        var cy13: Float = relativeTo21.cy;
                                        var value32: Float = (cy13 + relativeTo21.yr) * 24.0;
                                        value30 = value32 - relativeTo21.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cy6: Float = e.cy;
                                var value33: Float = (e1Cy6 + e.yr) * 24.0;
                                var value34: Float = value33 - e.hei * 0.5;
                                var value35: Float = value34 - e.hei * 0.5;
                                flag5 = value30 >= value35 - area.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value36: Float;
                                if (area.relativeTo == null) {
                                    value36 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo23: Entity = area.relativeTo;
                                        var cy15: Float = relativeTo23.cy;
                                        var value37: Float = (cy15 + relativeTo23.yr) * 24.0;
                                        value36 = value37 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo25: Entity = area.relativeTo;
                                        var cy17: Float = relativeTo25.cy;
                                        var value38: Float = (cy17 + relativeTo25.yr) * 24.0;
                                        value36 = value38 - relativeTo25.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cy8: Float = e.cy;
                                var value39: Float = (e1Cy8 + e.yr) * 24.0;
                                var value40: Float = value39 - e.hei * 0.5;
                                var value41: Float = value40 + e.hei * 0.5;
                                flag = value36 < value41 + area.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var value12: Float;
                            if (area.relativeTo == null) {
                                value12 = area.x;
                            } else {
                                var relativeTo26: Entity = area.relativeTo;
                                var cx11: Float = relativeTo26.cx;
                                var value42: Float = cx11 + relativeTo26.xr;
                                value12 = value42 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var value43: Float;
                            if (area.relativeTo == null) {
                                value43 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo29: Entity = area.relativeTo;
                                    var cy19: Float = relativeTo29.cy;
                                    var value44: Float = cy19 + relativeTo29.yr;
                                    value43 = value44 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo31: Entity = area.relativeTo;
                                    var cy21: Float = relativeTo31.cy;
                                    var value45: Float = cy21 + relativeTo31.yr;
                                    value43 = value45 * 24.0 - relativeTo31.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cx10: Float = e.cx;
                            var value46: Float = (e1Cx10 + e.xr) * 24.0;
                            var e1Cy10: Float = e.cy;
                            var value47: Float = (e1Cy10 + e.yr) * 24.0;
                            var value48: Float = value47 - e.hei * 0.5;
                            var value49: Float = area.widPx / 24.0 * 24.0 * 0.5;
                            var value50: Float = value49 + e.radius;
                            var wid: Float = area.widPx / 24.0;
                            flag = (value12 - value46) * (value12 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + e.radius);
                        } else {
                            var value52: Float;
                            if (area.relativeTo == null) {
                                value52 = area.x;
                            } else {
                                var relativeTo32: Entity = area.relativeTo;
                                var cx13: Float = relativeTo32.cx;
                                var value53: Float = cx13 + relativeTo32.xr;
                                value52 = value53 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx12: Float = e.cx;
                            var value54: Float = (e1Cx12 + e.xr) * 24.0;
                            var value55: Float = value52 - area.widPx * 0.5;
                            var flag9: Bool;
                            if (value54 >= value55 - e.radius * 0.75) {
                                var value56: Float;
                                if (area.relativeTo == null) {
                                    value56 = area.x;
                                } else {
                                    var relativeTo34: Entity = area.relativeTo;
                                    var cx15: Float = relativeTo34.cx;
                                    var value57: Float = cx15 + relativeTo34.xr;
                                    value56 = value57 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var e1Cx14: Float = e.cx;
                                var value58: Float = e1Cx14 + e.xr;
                                var value59: Float = value56 + area.widPx * 0.5;
                                flag9 = value58 * 24.0 < value59 + e.radius * 0.75;
                            } else {
                                flag9 = false;
                            }
                            var flag11: Bool;
                            if (flag9) {
                                var value60: Float;
                                if (area.relativeTo == null) {
                                    value60 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo37: Entity = area.relativeTo;
                                        var cy23: Float = relativeTo37.cy;
                                        var value61: Float = cy23 + relativeTo37.yr;
                                        value60 = value61 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo39: Entity = area.relativeTo;
                                        var cy25: Float = relativeTo39.cy;
                                        var value62: Float = cy25 + relativeTo39.yr;
                                        value60 = value62 * 24.0 - relativeTo39.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cy12: Float = e.cy;
                                var value63: Float = (e1Cy12 + e.yr) * 24.0;
                                var value64: Float = value63 - e.hei * 0.5;
                                var value65: Float = value60 - area.heiPx * 0.5;
                                flag11 = value64 >= value65 - e.radius * 0.75;
                            } else {
                                flag11 = false;
                            }
                            if (flag11) {
                                var value66: Float;
                                if (area.relativeTo == null) {
                                    value66 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo41: Entity = area.relativeTo;
                                        var cy27: Float = relativeTo41.cy;
                                        var value67: Float = cy27 + relativeTo41.yr;
                                        value66 = value67 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo43: Entity = area.relativeTo;
                                        var cy29: Float = relativeTo43.cy;
                                        var value68: Float = cy29 + relativeTo43.yr;
                                        value66 = value68 * 24.0 - relativeTo43.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cy14: Float = e.cy;
                                var value69: Float = (e1Cy14 + e.yr) * 24.0;
                                var value70: Float = value69 - e.hei * 0.5;
                                var value71: Float = value66 + area.heiPx * 0.5;
                                flag = value70 < value71 + e.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var flag13: Bool;
            if (flag) {
                flag13 = this.owner.sightCheck(e, pickFlag);
            } else {
                flag13 = false;
            }
            if (flag13) {
                if (e.affects[8].length <= 0) {
                    if (e.affects[15].length <= 0) {
                        continue;
                    }
                }
                super.set_cycle(this.skills.length - 1);
            }
        }
    }

    public override function incrementCycle(): Void {
        var cycle: Float = super.get_cycle();
        var value: Float = (this.skills == null ? 0.0 : this.skills.length - 2);
        if (cycle >= value) {
            super.set_cycle(0);
        } else {
            var weapon = this;
            weapon.set_cycle(weapon.get_cycle() + 1);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (super.canHit(e, null)) {
                this.hitFromWeapon(e);
                anyHit = true;
            }
        }
        var value6: Float = (this.skills == null ? 0.0 : this.skills.length - 2);
        if (value6 == super.get_cycle()) {
            this.owner.tryToKickGrenades(this.areas != null ? this.areas[super.get_cycle()] : null, this.item, (0.85 + Math.random() * 0.29999999999999993) * cast(this.itemInf.props.speed, Float), this.owner.getRelevantTierFor(this.item), null, function():Void {
                this.owner._level.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_bumphield_block, null, null, null);
            });
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var shouldCrit: Bool = (!super.isLastCycle() ? e.affects[8].length > 0 || e.affects[15].length > 0 : true);
        atk.setTag(2, shouldCrit);
        tool.atk.AttackUtils.hit(atk, e);
        var value: Float = (this.skills == null ? 0.0 : this.skills.length - 2);
        if (value == super.get_cycle()) {
            var owner2: en.Hero = this.owner;
            e.bump((e == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * cast(super.get_curSkillInf().props.scale, Float), 0.0, null);
        }
        if (shouldCrit && atk.isSuccess() && Std.is(e, en.Mob)) {
            if ((e.life <= 0 || e.destroyed) && this.item.hasAffix("GraphicViolence")) {
                if ((cast e : en.Mob).disableDeathSplatter == false) {
                    var i: Int = 0;
                    var rand: Int = 2 + Std.random(3);
                    while (i < rand) {
                        i++;
                        Splatter.singleHeavy(e);
                    }
                    Splatter.explosion(e);
                }
                this.owner._level.fx.radiusExplosion((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, this.legRadius, 4849664, 0.9);
                for (mob in this.owner._level.getEntities(en.Mob)) {
                    var owner3: en.Hero = this.owner;
                    var dist: Float;
                    if (owner3 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (owner3 == null) {
                            distSq = 99999.0;
                        } else {
                            var dx: Float = mob.cx + mob.xr - (owner3.cx + owner3.xr);
                            var mobCenterY: Float = mob.cy + mob.yr - 0.020833333333333332 * mob.hei - (owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei);
                            distSq = dx * dx + mobCenterY * mobCenterY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    if (dist < this.legRadius && mob.canBeHitBy(this.owner) && this.owner._team != mob._team) {
                        mob.setAffectS(8, this.legStun);
                    }
                }
            }
            if ((cast e : en.Mob).disableDeathSplatter == false) {
                Splatter.singleHeavy(e);
                Splatter.explosion(e);
            }
        }
    }
}

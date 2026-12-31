// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;

class Comb extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var anyHit: Bool = false;
        var owner: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        if (anyHit && super.get_cycle() == 0) {
            this.owner._level.viewport.bumpAng(0.5 * Math.PI, 1.0);
            this.owner._level.viewport.shakeS(0.5, 0.5, 0.2);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var flag: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        atk.setTag(2, !flag);
        atk.setTag(15, true);
        e.setAffectS(63, 3.0);
        var flag2: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        atk.setTag(2, !flag2);
        if (this.item.hasAffix("DevilMayComb")) {
            var owner2: en.Hero = this.owner;
            var flag3: Bool = owner2._level != null && (owner2._level == null ? null : owner2._level.map) != null && ((owner2._level == null ? null : owner2._level.map).hasColl(owner2.cx, owner2.cy + 1) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0 || !owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner2._level == null ? null : owner2._level.map); var slopeX: Int = owner2.cx; var slopeY: Int = owner2.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var flag4: Bool;
            if (!flag3) {
                var flag5: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                flag4 = !flag5;
            } else {
                flag4 = false;
            }
            if (flag4) {
                var atkDmgMultiplier: Float = atk.dmgMultiplier;
                var propsPrct2: Dynamic = (cast Data.affix.byId.get("DevilMayComb") : Rows.AffixRow).props.prct2;
                var propsPrct3: Float;
                var rand: libs.Rand = null;
                var flag6: Bool = false;
                if (propsPrct2 == null) {
                    propsPrct3 = 0.0;
                } else {
                    var typeof2A: Type.ValueType = Type.typeof(propsPrct2);
                    switch (typeof2A) {
                        case TInt, TFloat:
                            propsPrct3 = cast(propsPrct2, Float);
                        case TBool:
                            propsPrct3 = (cast(propsPrct2, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var propsPrct4: Array<Float>;
                            propsPrct4 = propsPrct2;
                            if (propsPrct4.length == 1) {
                                if (flag6 || Cdb.NO_RANDOM) {
                                    propsPrct3 = propsPrct4[0];
                                } else {
                                    var propsPrct5: Float = propsPrct4[0];
                                    var value: Float;
                                    if (rand == null) {
                                        value = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed;
                                        value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value2: Float = propsPrct5 * value;
                                    propsPrct3 = (Type.typeof(propsPrct4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                }
                            } else {
                                if (flag6) {
                                    propsPrct3 = (propsPrct4[0] + propsPrct4[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsPrct7: Float = propsPrct4[0];
                                        var propsPrct8: Float = propsPrct4[1];
                                        propsPrct3 = propsPrct7 + Math.random() * (propsPrct8 - propsPrct7);
                                    } else {
                                        var propsPrct9: Float = propsPrct4[0];
                                        var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed2;
                                        propsPrct3 = propsPrct9 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct4[1] - propsPrct9);
                                    }
                                }
                            }
                        case TClass(String):
                            propsPrct3 = cast(Std.parseInt("0x" + (propsPrct2 == null ? null : Std.string(propsPrct2)).substr(1, 999)), Int);
                        default:
                            propsPrct3 = 0.0;
                    }
                }
                atk.dmgMultiplier = atkDmgMultiplier + propsPrct3;
            } else {
                var owner3: en.Hero = this.owner;
                var flag7: Bool = owner3._level != null && (owner3._level == null ? null : owner3._level.map) != null && ((owner3._level == null ? null : owner3._level.map).hasColl(owner3.cx, owner3.cy + 1) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0 || !owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner3._level == null ? null : owner3._level.map); var slopeX: Int = owner3.cx; var slopeY: Int = owner3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (!flag7) {
                    var flag8: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    if (flag8) {
                        atk.setTag(2, true);
                        atk.critMul = 1.0;
                    }
                    var atkDmgMultiplier2: Float = atk.dmgMultiplier;
                    var propsPrct: Dynamic = (cast Data.affix.byId.get("DevilMayComb") : Rows.AffixRow).props.prct;
                    var propsPrct6: Float;
                    var rand2: libs.Rand = null;
                    var flag9: Bool = false;
                    if (propsPrct == null) {
                        propsPrct6 = 0.0;
                    } else {
                        var typeof2B: Type.ValueType = Type.typeof(propsPrct);
                        switch (typeof2B) {
                            case TInt, TFloat:
                                propsPrct6 = cast(propsPrct, Float);
                            case TBool:
                                propsPrct6 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var propsPrct10: Array<Float>;
                                propsPrct10 = propsPrct;
                                if (propsPrct10.length == 1) {
                                    if (flag9 || Cdb.NO_RANDOM) {
                                        propsPrct6 = propsPrct10[0];
                                    } else {
                                        var propsPrct11: Float = propsPrct10[0];
                                        var value3: Float;
                                        if (rand2 == null) {
                                            value3 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed3: Float = (rand2.seed * 16807.0) % 2147483647.0;
                                            rand2.seed = seed3;
                                            value3 = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value4: Float = propsPrct11 * value3;
                                        propsPrct6 = (Type.typeof(propsPrct10[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
                                    }
                                } else {
                                    if (flag9) {
                                        propsPrct6 = (propsPrct10[0] + propsPrct10[1]) * 0.5;
                                    } else {
                                        if (rand2 == null) {
                                            var propsPrct12: Float = propsPrct10[0];
                                            var propsPrct13: Float = propsPrct10[1];
                                            propsPrct6 = propsPrct12 + Math.random() * (propsPrct13 - propsPrct12);
                                        } else {
                                            var propsPrct14: Float = propsPrct10[0];
                                            var seed4: Float = (rand2.seed * 16807.0) % 2147483647.0;
                                            rand2.seed = seed4;
                                            propsPrct6 = propsPrct14 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct10[1] - propsPrct14);
                                        }
                                    }
                                }
                            case TClass(String):
                                propsPrct6 = cast(Std.parseInt("0x" + (propsPrct == null ? null : Std.string(propsPrct)).substr(1, 999)), Int);
                            default:
                                propsPrct6 = 0.0;
                        }
                    }
                    atk.dmgMultiplier = atkDmgMultiplier2 + propsPrct6;
                }
            }
        }
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            if (super.get_cycle() == 0) {
                var flag10: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                e.bump(0.0, flag10 ? cast(super.get_curSkillInf().props.bump, Float) : cast(super.get_curSkillInf().props.bump2, Float), null);
            } else {
                var flag11: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (!flag11) {
                    var propsBump2: Null<Float> = super.get_curSkillInf().props.bump2;
                    var owner4: en.Hero = this.owner;
                    var propsBump3: Float = cast(propsBump2, Float);
                    var dir: Int = (e == null ? owner4.dir : ((owner4.cx + owner4.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
                    var value5: Float = propsBump3 * dir;
                    var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
                    e.bump(value5, propsBump, null);
                }
            }
            this.owner.disableRepellingForS(0.5, null);
        }
    }
}

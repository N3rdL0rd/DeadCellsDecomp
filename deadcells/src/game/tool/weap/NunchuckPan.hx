// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.Delayer;

class NunchuckPan extends tool.Cooldown.Weapon {
    public var oneCrit: Bool;
    public var areaBis: Array<tool.Area>;
    public var areaBisMulthit: Array<tool.Area>;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.areaBisMulthit = ([] : Array<tool.Area>);
        this.areaBis = ([] : Array<tool.Area>);
        this.oneCrit = false;
        super(o, i);
        var a1: tool.Area = new tool.Area(84.0, cast 48);
        a1.setRelativePos(this.owner, -36.0, 0.0);
        this.areaBis = [a1];
        var am1: tool.Area = new tool.Area(108.0, 55.199999999999996);
        am1.setRelativePos(this.owner, -18.0, -36.0);
        var am2: tool.Area = new tool.Area(72.0, 84.0);
        am2.setRelativePos(this.owner, -36.0, -12.0);
        var am3: tool.Area = new tool.Area(72.0, 84.0);
        am3.setRelativePos(this.owner, 48.0, -12.0);
        var am4: tool.Area = new tool.Area(48.0, null);
        am4.setRelativePos(this.owner, 48.0, -12.0);
        this.areaBisMulthit = [am1, am2, am3, am4];
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        super.dynOnAttackAnim(s, cinf);
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (super.isLastCycle()) {
            this.owner._level.viewport.bumpDir(this.owner.dir, 1.5);
        } else {
            this.owner._level.viewport.bumpDir(this.owner.dir, 0.8);
        }
        var owner2: en.Hero = this.owner;
        var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var value3: Float;
            if (owner2.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        this.oneCrit = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var f: ((Entity, Int, Null<Int>, ?Bool) -> Void) = this.checkAreahit;
            var e: Entity = e.next();
            if (super.get_cycle() == 7) {
                var n2: Int = cast(super.get_curSkillInf().props.count, Int) + 1;
                for (i in 1...n2) {
                    var delayer2: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    var str: String = "nunchuck_atk" + i;
                    delayer2.addF(str, () -> f(e, previousCycle, 3, true), i * cast(super.get_curSkillInf().props.tick, Float));
                }
            } else if (super.get_cycle() == 8) {
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk1", () -> f(e, previousCycle, 0), 2.0);
                }
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk2", () -> f(e, previousCycle, 1), 6.0);
                }
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk3", () -> f(e, previousCycle, 2), 11.0);
                }
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk4", () -> f(e, previousCycle, 0), 15.0);
                }
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk5", () -> f(e, previousCycle, 1), 18.0);
                }
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk6", () -> f(e, previousCycle, 2), 21.0);
                }
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk7", () -> f(e, previousCycle, 0), 25.0);
                }
            } else {
                if (super.get_curSkillInf().props.tick != null && cast(super.get_curSkillInf().props.tick, Float) > 0.0) {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_delayedhit", () -> f(e, previousCycle, null), cast(super.get_curSkillInf().props.tick, Float));
                }
            }
            if (super.canHit(e, null)) {
                this.hitFromWeapon(e);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public function checkAreahit(e: Entity, previousCycle: Int, multipleHitAreaIdx: Null<Int>, kickGrenades: Bool = false): Void {
        if (this.destroyed || this.owner == null || this.owner.destroyed || this.owner.isUnconscious() || pr.Game.ME.hasCinematic()) {
            return;
        }
        var area: tool.Area = null;
        if (multipleHitAreaIdx == null) {
            if (previousCycle == 1) {
                area = this.areaBis[0];
            }
        } else {
            area = this.areaBisMulthit[cast(multipleHitAreaIdx, Int)];
        }
        if (area == null) {
            return;
        }
        if (kickGrenades) {
            this.owner.tryToKickGrenades(area, this.item, 1.4 + Math.random() * 0.6000000000000001, this.owner.getRelevantTierFor(this.item), null, null);
        }
            var areaHits: Bool;
        if (e.life <= 0 || e.destroyed) {
            areaHits = false;
        } else {
            if (e.useRectHitbox) {
                if (area.isCircle) {
                    var value: Float;
                    if (area.relativeTo == null) {
                        value = area.x;
                    } else {
                        var areaRelativeTo: Entity;
                        areaRelativeTo = area.relativeTo;
                        value = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var flag: Bool;
                    if (value >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var value2: Float;
                        if (area.relativeTo == null) {
                            value2 = area.x;
                        } else {
                            var areaRelativeTo2: Entity;
                            areaRelativeTo2 = area.relativeTo;
                            value2 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        flag = value2 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag = false;
                    }
                    var flag2: Bool;
                    if (flag) {
                        var value3: Float;
                        if (area.relativeTo == null) {
                            value3 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo3: Entity;
                                areaRelativeTo3 = area.relativeTo;
                                value3 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo4: Entity;
                                areaRelativeTo4 = area.relativeTo;
                                value3 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                            }
                        }
                        flag2 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        var value4: Float;
                        if (area.relativeTo == null) {
                            value4 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo5: Entity;
                                areaRelativeTo5 = area.relativeTo;
                                value4 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo6: Entity;
                                areaRelativeTo6 = area.relativeTo;
                                value4 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                            }
                        }
                        areaHits = value4 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        areaHits = false;
                    }
                } else {
                    var value5: Float;
                    if (area.relativeTo == null) {
                        value5 = area.x;
                    } else {
                        var areaRelativeTo7: Entity;
                        areaRelativeTo7 = area.relativeTo;
                        value5 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var flag3: Bool;
                    if (value5 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                        var value6: Float;
                        if (area.relativeTo == null) {
                            value6 = area.x;
                        } else {
                            var areaRelativeTo8: Entity;
                            areaRelativeTo8 = area.relativeTo;
                            value6 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        flag3 = value6 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                    } else {
                        flag3 = false;
                    }
                    var flag4: Bool;
                    if (flag3) {
                        var value7: Float;
                        if (area.relativeTo == null) {
                            value7 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo9: Entity;
                                areaRelativeTo9 = area.relativeTo;
                                value7 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo10: Entity;
                                areaRelativeTo10 = area.relativeTo;
                                value7 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                            }
                        }
                        flag4 = value7 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                    } else {
                        flag4 = false;
                    }
                    if (flag4) {
                        var value8: Float;
                        if (area.relativeTo == null) {
                            value8 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo11: Entity;
                                areaRelativeTo11 = area.relativeTo;
                                value8 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo12: Entity;
                                areaRelativeTo12 = area.relativeTo;
                                value8 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                            }
                        }
                        areaHits = value8 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                    } else {
                        areaHits = false;
                    }
                }
            } else {
                if (area.isCircle) {
                    var value9: Float;
                    if (area.relativeTo == null) {
                        value9 = area.x;
                    } else {
                        var areaRelativeTo13: Entity;
                        areaRelativeTo13 = area.relativeTo;
                        value9 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var value10: Float;
                    if (area.relativeTo == null) {
                        value10 = area.y;
                    } else {
                        if (area.relativeTo.affects[0].length > 0) {
                            var areaRelativeTo14: Entity;
                            areaRelativeTo14 = area.relativeTo;
                            value10 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                        } else {
                            var areaRelativeTo15: Entity;
                            areaRelativeTo15 = area.relativeTo;
                            value10 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                        }
                    }
                    var value11: Float;
                    value11 = (e.cx + e.xr) * 24.0;
                    var value12: Float;
                    value12 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    areaHits = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                } else {
                    var value13: Float;
                    if (area.relativeTo == null) {
                        value13 = area.x;
                    } else {
                        var areaRelativeTo16: Entity;
                        areaRelativeTo16 = area.relativeTo;
                        value13 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var flag5: Bool;
                    if ((e.cx + e.xr) * 24.0 >= value13 - area.widPx * 0.5 - e.radius * 0.75) {
                        var value14: Float;
                        if (area.relativeTo == null) {
                            value14 = area.x;
                        } else {
                            var areaRelativeTo17: Entity;
                            areaRelativeTo17 = area.relativeTo;
                            value14 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        flag5 = (e.cx + e.xr) * 24.0 < value14 + area.widPx * 0.5 + e.radius * 0.75;
                    } else {
                        flag5 = false;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var value15: Float;
                        if (area.relativeTo == null) {
                            value15 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo18: Entity;
                                areaRelativeTo18 = area.relativeTo;
                                value15 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo19: Entity;
                                areaRelativeTo19 = area.relativeTo;
                                value15 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                            }
                        }
                        flag6 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - area.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        flag6 = false;
                    }
                    if (flag6) {
                        var value16: Float;
                        if (area.relativeTo == null) {
                            value16 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo20: Entity;
                                areaRelativeTo20 = area.relativeTo;
                                value16 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo21: Entity;
                                areaRelativeTo21 = area.relativeTo;
                                value16 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                            }
                        }
                        areaHits = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + area.heiPx * 0.5 + e.radius * 0.75;
                    } else {
                        areaHits = false;
                    }
                }
            }
        }
        super.setCycleLossCD();
        if (ui.Console.ME.flags.exists("area")) {
            this.owner._level.fx.debugArea(area, null);
        }
            var flag7: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed) {
            var owner2: en.Hero = this.owner;
            flag7 = owner2.life > 0 && !owner2.destroyed;
        } else {
            flag7 = false;
        }
            var flag8: Bool;
        if (flag7 && areaHits && e.canBeHit()) {
            var map: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            if (!(map.hasColl(eCx, eCy))) {
                var owner3: en.Hero;
                owner3 = this.owner;
                var hasColl: Bool;
                var rtFlag:Bool = false;
                var rtLimit:Null<Int> = null;
                var rtOwner:Entity = owner3;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var eCx2: Int;
                    eCx2 = e.cx;
                    var eCy2: Int;
                    eCy2 = e.cy;
                    hasColl = levelMap.hasColl(eCx2, eCy2);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    flag8 = owner3.sightCheckCase(e.cx - 1, e.cy, (null:Null<Int>)) || owner3.sightCheckCase(e.cx + 1, e.cy, (null:Null<Int>));
                } else {
                    var n2: Int;
                    n2 = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                    var n3: Int;
                    n3 = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                    var n4: Int;
                    n4 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var n5: Int;
                    n5 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (rtLimit != null) {
                        var n6: Int;
                        n6 = n2;
                        var n: Int;
                        n = n3;
                        var n7: Int;
                        n7 = n4;
                        var n8: Int;
                        n8 = n5;
                        var levelMap2: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var levelMap3: LevelMap;
                        var flag10: Bool;
                        if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                            if (rtFlag) {
                                if (owner3._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = owner3._level.map;
                                }
                                if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                    if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(n2, n3 + 1)) {
                                            var rtIndex = n3 - 1;
                                            flag10 = n2 >= 0 && n2 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n2 + (rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag10 = true;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = false;
                            }
                        } else {
                            flag10 = true;
                        }
                        var flag11: Bool;
                        if (!flag10) {
                            var levelMap4: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var rtLimit2: Int;
                            rtLimit2 = cast(rtLimit, Int);
                            var n9: Int;
                            n9 = n2 + n3 * levelMap4.wid;
                            if (n9 >= levelMap4.fastSpots.length) {
                                flag11 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[n9];
                                if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag11 = true; } else { flag11 = false; }
                            }
                        } else {
                            flag11 = true;
                        }
                        var flag12: Bool;
                        if (flag11) {
                            var levelMap5: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var levelMap6: LevelMap;
                            var flag13: Bool;
                            if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                                if (rtFlag) {
                                    if (owner3._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = owner3._level.map;
                                    }
                                    if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                        if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(n4, n5 + 1)) {
                                                var rtIndex = n5 - 1;
                                                flag13 = n4 >= 0 && n4 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n4 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag13 = true;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = false;
                                }
                            } else {
                                flag13 = true;
                            }
                            var flag14: Bool;
                            if (!flag13) {
                                var levelMap7: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                var rtLimit3: Int;
                                rtLimit3 = cast(rtLimit, Int);
                                var n10: Int;
                                n10 = n4 + n5 * levelMap7.wid;
                                if (n10 >= levelMap7.fastSpots.length) {
                                    flag14 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[n10];
                                    if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag14 = true; } else { flag14 = false; }
                                }
                            } else {
                                flag14 = true;
                            }
                            flag12 = !flag14;
                        } else {
                            flag12 = true;
                        }
                        if (flag12) {
                            flag8 = false;
                        } else {
                            var n11: Int;
                            n11 = n5 - n3;
                            var n12: Int;
                            n12 = n4 - n2;
                            var n13: Int;
                            n13 = (n11 < 0 ? -n11 : n11);
                            var n14: Int;
                            n14 = (n12 < 0 ? -n12 : n12);
                            var flag15: Bool;
                            flag15 = n13 > n14;
                            if (flag15) {
                                n6 = n3;
                                n = n2;
                                n7 = n5;
                                n8 = n4;
                            }
                            if (n7 < n6) {
                                var n15: Int;
                                n15 = n6;
                                n6 = n7;
                                n7 = n15;
                                var n16: Int;
                                n16 = n;
                                n = n8;
                                n8 = n16;
                            }
                            var n17: Int;
                            n17 = n7 - n6;
                            var n18: Int;
                            n18 = n8 - n;
                            var n19: Int;
                            var n20: Int = (n18 < 0 ? -n18 : n18);
                            n19 = Math.floor(n20);
                            var n21: Int;
                            n21 = Math.floor(n17 / 2.0);
                            var n22: Int;
                            n22 = n;
                            var n23: Int;
                            n23 = (n < n8 ? 1 : -1);
                            var flag16: Bool;
                            flag16 = true;
                            if (flag15) {
                                var n24: Int;
                                for (i in n6...(n7 + 1)) {
                                    var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var levelMap9: LevelMap;
                                    var list: Array<Int>;
                                    var n25: Int;
                                    var n26: Int;
                                    var collision: Int;
                                    var flag9: Bool;
                                    if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = rtOwner._level.map;
                                            }
                                            if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                collision = levelMap9.collisions[n22 + i * levelMap9.wid];
                                                if (collision & 8 != 0) {
                                                    if (levelMap9.hasColl(n22, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag9 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag9 = true;
                                                    }
                                                } else {
                                                    flag9 = false;
                                                }
                                            } else {
                                                flag9 = false;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = true;
                                    }
                                    var flag17: Bool;
                                    if (!flag9) {
                                        var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit4: Int;
                                        rtLimit4 = cast(rtLimit, Int);
                                        var wid4: Int;
                                        var n27: Int;
                                        n27 = n22 + i * levelMap10.wid;
                                        if (n27 >= levelMap10.fastSpots.length) {
                                            flag17 = false;
                                        } else {
                                            var fastSpots2: Array<SpotFlags>;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[n27];
                                            if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag17 = true; } else { flag17 = false; }
                                        }
                                    } else {
                                        flag17 = true;
                                    }
                                    if (!flag17) {
                                        flag16 = false;
                                        break;
                                    }
                                    var n28: Int;
                                    n28 = n21 - n19;
                                    n21 = n28;
                                    if (n28 < 0) {
                                        n22 += n23;
                                        n21 += n17;
                                    }
                                }
                            } else {
                                var n29: Int;
                                for (i2 in n6...(n7 + 1)) {
                                    var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var levelMap12: LevelMap;
                                    var list2: Array<Int>;
                                    var n30: Int;
                                    var n31: Int;
                                    var collision2: Int;
                                    var flag18: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = rtOwner._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                                collision2 = levelMap12.collisions[i2 + n22 * levelMap12.wid];
                                                if (collision2 & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n22 + 1)) {
                                                        var rtIndex = n22 - 1;
                                                        flag18 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag18 = true;
                                                    }
                                                } else {
                                                    flag18 = false;
                                                }
                                            } else {
                                                flag18 = false;
                                            }
                                        } else {
                                            flag18 = false;
                                        }
                                    } else {
                                        flag18 = true;
                                    }
                                    var flag19: Bool;
                                    if (!flag18) {
                                        var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit5: Int;
                                        rtLimit5 = cast(rtLimit, Int);
                                        var wid7: Int;
                                        var n32: Int;
                                        n32 = i2 + n22 * levelMap13.wid;
                                        if (n32 >= levelMap13.fastSpots.length) {
                                            flag19 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[n32];
                                            if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag19 = true; } else { flag19 = false; }
                                        }
                                    } else {
                                        flag19 = true;
                                    }
                                    if (!flag19) {
                                        flag16 = false;
                                        break;
                                    }
                                    var n33: Int;
                                    n33 = n21 - n19;
                                    n21 = n33;
                                    if (n33 < 0) {
                                        n22 += n23;
                                        n21 += n17;
                                    }
                                }
                            }
                            flag8 = flag16;
                        }
                    } else {
                        var n34: Int;
                        n34 = n2;
                        var n35: Int;
                        n35 = n3;
                        var n36: Int;
                        n36 = n4;
                        var n37: Int;
                        n37 = n5;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                            flag8 = false;
                        } else {
                            var n38: Int;
                            n38 = n5 - n3;
                            var n39: Int;
                            n39 = n4 - n2;
                            var n40: Int;
                            n40 = (n38 < 0 ? -n38 : n38);
                            var n41: Int;
                            n41 = (n39 < 0 ? -n39 : n39);
                            var flag20: Bool;
                            flag20 = n40 > n41;
                            if (flag20) {
                                n34 = n3;
                                n35 = n2;
                                n36 = n5;
                                n37 = n4;
                            }
                            if (n36 < n34) {
                                var n42: Int;
                                n42 = n34;
                                n34 = n36;
                                n36 = n42;
                                var n43: Int;
                                n43 = n35;
                                n35 = n37;
                                n37 = n43;
                            }
                            var n44: Int;
                            n44 = n36 - n34;
                            var n45: Int;
                            n45 = n37 - n35;
                            var n46: Int;
                            var n47: Int = (n45 < 0 ? -n45 : n45);
                            n46 = Math.floor(n47);
                            var n48: Int;
                            n48 = Math.floor(n44 / 2.0);
                            var n49: Int;
                            n49 = n35;
                            var n50: Int;
                            n50 = (n35 < n37 ? 1 : -1);
                            var flag21: Bool;
                            flag21 = true;
                            if (flag20) {
                                var n51: Int;
                                for (i3 in n34...(n36 + 1)) {
                                    var flag22: Bool;
                                    flag22 = isPositionEmptyWithoutOneWay(n49, i3);
                                    if (!flag22) {
                                        flag21 = false;
                                        break;
                                    }
                                    var n52: Int;
                                    n52 = n48 - n46;
                                    n48 = n52;
                                    if (n52 < 0) {
                                        n49 += n50;
                                        n48 += n44;
                                    }
                                }
                            } else {
                                var n53: Int;
                                for (i4 in n34...(n36 + 1)) {
                                    var flag23: Bool;
                                    flag23 = isPositionEmptyWithoutOneWay(i4, n49);
                                    if (!flag23) {
                                        flag21 = false;
                                        break;
                                    }
                                    var n54: Int;
                                    n54 = n48 - n46;
                                    n48 = n54;
                                    if (n54 < 0) {
                                        n49 += n50;
                                        n48 += n44;
                                    }
                                }
                            }
                            flag8 = flag21;
                        }
                    }
                }
            } else {
                flag8 = true;
            }
        } else {
            flag8 = false;
        }
        if (flag8) {
            this.hitFromWeapon(e, previousCycle);
        }
    }

    public override function dispose(): Void {
        this.removeDelayedhit();
        super.dispose();
    }

    public override function interrupt(): Void {
        super.interrupt();
        this.removeDelayedhit();
    }

    public function removeDelayedhit(): Void {
        if (this.owner != null && this.owner._level != null && this.owner._level.delayer != null && this.owner._level.delayer.delays != null) {
            for (i in 0...8) {
                if (this.owner._level.delayer.hasId("nunchuck_atk" + i)) {
                    this.owner._level.delayer.cancelById("nunchuck_atk" + i);
                }
            }
            if (this.owner._level.delayer.hasId("nunchuck_delayedhit")) {
                this.owner._level.delayer.cancelById("nunchuck_delayedhit");
            }
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, Std.is(e, en.Mob) && !this.owner.isBehind(e) && (cast e : en.Mob).canBeBackStabbed());
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && Std.is(e, en.Mob)) {
            if (super.get_cycle() == 7 || super.get_cycle() == 8) {
                e.setAffectS(8, 0.1);
            } else if (super.isLastCycle()) {
                var item: tool.InventItem;
                item = this.item;
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind: tool.InventItemKind;
                    kind = item.kind;
                    var enumParam: String;
                    switch (kind) {
                        case Weapon(enumParam85):
                            enumParam = enumParam85;
                        case Active(enumParam86):
                            enumParam = enumParam86;
                        case Talisman(enumParam87):
                            enumParam = enumParam87;
                        case BagItem(enumParam88):
                            enumParam = enumParam88;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam89):
                            enumParam = enumParam89;
                        case PreciousLoot(enumParam90):
                            enumParam = enumParam90;
                        case Meta(enumParam91):
                            enumParam = enumParam91;
                        case Perk(enumParam92):
                            enumParam = enumParam92;
                        case Skin(enumParam93):
                            enumParam = enumParam93;
                        case Head(enumParam94):
                            enumParam = enumParam94;
                        case Aspect(enumParam95):
                            enumParam = enumParam95;
                        case BossRushStatueUnlock(enumParam96):
                            enumParam = enumParam96;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                e.setAffectS(105, 0.66, Const.scaleHeroValueToTier(item._itemData.props.power2, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), null);
                e.bump(cast(super.get_curSkillInf().props.bump2, Float) * this.owner.dir, -0.37, null);
            }
        }
        this.oneCrit = this.oneCrit || atk.hasTag(2);
        if (_cycle != -1) {
            super.set_cycle(_cycle + 1);
        }
    }
}

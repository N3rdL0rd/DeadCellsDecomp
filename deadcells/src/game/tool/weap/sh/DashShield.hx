// This file has been completely decompiled.
package tool.weap.sh;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;

class DashShield extends tool.weap.BaseShield {
    public var dashingF: Float;
    public var frontArea: tool.Area;
    public var dashMul: Float;
    public var hasDashCharged: Bool;
    public var fxColor: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.fxColor = 5202096;
        this.hasDashCharged = false;
        this.dashMul = 1.0;
        super(o, i);
        this.holdAnimId = "blockDashShield";
        this.parryAnimId = "blockEndDashShield";
        this.dashingF = 0.0;
        this.frontArea = new tool.Area(26.400000000000002, null);
        this.frontArea.setRelativePos(this.owner, this.frontArea.widPx / 24.0 * 24.0 * 0.5, 0.0);
    }

    public override function onShieldStartParry(): Void {
        super.onShieldStartParry();
        this.owner.spr.get_anim().play(this.holdAnimId, null, null).stopOnLastFrame();
        this.owner.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float) * this.dashMul, 0.0, null);
        this.owner.ignoreGround = null;
        this.owner.unlockControls();
        this.owner.lockControlsS(0.3);
        this.dashingF = this.owner.moveBlocked() ? 0.0 : 60.0 * cast(super.get_curSkillInf().props.duration, Float);
        this.owner._level.fx.dash(this.owner, this.owner.dir, this.fxColor);
        this.dashMul = 1.0;
        this.hasDashCharged = false;
        this.fxColor = 5202096;
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry && sourceAtk != null && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29))) {
            this.push(sourceAtk.source);
        }
    }

    public function push(e: Entity): Void {
        e.setAffectS(17, 3.0);
        e.cancelVelocities();
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        e.bump(ownerDir * propsBump * 0.7, 0.0, null);
    }

    public function cancelDash(): Void {
        this.dashingF = 0.0;
        this.owner.removeAllAffects(96);
    }

    public override function fixedUpdate(): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        super.fixedUpdate();
        if (pr.Game.ME != null && pr.Game.ME.hasCinematic()) {
            this.cancelDash();
        }
        if (this.owner.cd.has("cliffClimbing")) {
            this.cancelDash();
        }
        if (this.dashingF > 0.0) {
            if (!this.owner.isChargingSkill()) {
                this.owner.spr.get_anim().play(this.holdAnimId, null, null).stopOnLastFrame();
            }
            for (e in this.owner._level.getEntities(en.Grenade)) {
                if (!e.destroyed && e.parent != null && this.owner.isOpponent(e)) {
                    var frontArea2: tool.Area = this.frontArea;
                    var flag: Bool;
                    if (e.life > 0 && !e.destroyed) {
                        if (e.useRectHitbox) {
                            if (frontArea2.isCircle) {
                                var value: Float;
                                if (frontArea2.relativeTo == null) {
                                    value = frontArea2.x;
                                } else {
                                    var relativeTo4: Entity = frontArea2.relativeTo;
                                    var cx3: Float = relativeTo4.cx;
                                    var value2: Float = (cx3 + relativeTo4.xr) * 24.0;
                                    value = value2 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var eCx2: Float = e.cx;
                                var value3: Float = (eCx2 + e.xr) * 24.0;
                                var diff: Float = value3 - e.radius;
                                var flag2: Bool;
                                if (value >= diff - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value5: Float;
                                    if (frontArea2.relativeTo == null) {
                                        value5 = frontArea2.x;
                                    } else {
                                        var relativeTo5: Entity = frontArea2.relativeTo;
                                        var cx5: Float = relativeTo5.cx;
                                        var value6: Float = (cx5 + relativeTo5.xr) * 24.0;
                                        value5 = value6 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var eCx4: Float = e.cx;
                                    var value7: Float = (eCx4 + e.xr) * 24.0;
                                    var value8: Float = value7 + e.radius;
                                    flag2 = value5 < value8 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value9: Float;
                                    if (frontArea2.relativeTo == null) {
                                        value9 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo8: Entity = frontArea2.relativeTo;
                                            var cy3: Float = relativeTo8.cy;
                                            var value10: Float = (cy3 + relativeTo8.yr) * 24.0;
                                            value9 = value10 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo10: Entity = frontArea2.relativeTo;
                                            var cy5: Float = relativeTo10.cy;
                                            var value11: Float = (cy5 + relativeTo10.yr) * 24.0;
                                            value9 = value11 - relativeTo10.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy2: Float = e.cy;
                                    var value12: Float = (eCy2 + e.yr) * 24.0;
                                    var value13: Float = value12 - e.hei * 0.5;
                                    var value14: Float = value13 - e.hei * 0.5;
                                    flag3 = value9 >= value14 - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value15: Float;
                                    if (frontArea2.relativeTo == null) {
                                        value15 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity = frontArea2.relativeTo;
                                            var cy7: Float = relativeTo12.cy;
                                            var value16: Float = (cy7 + relativeTo12.yr) * 24.0;
                                            value15 = value16 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo14: Entity = frontArea2.relativeTo;
                                            var cy9: Float = relativeTo14.cy;
                                            var value17: Float = (cy9 + relativeTo14.yr) * 24.0;
                                            value15 = value17 - relativeTo14.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy4: Float = e.cy;
                                    var value18: Float = (eCy4 + e.yr) * 24.0;
                                    var value19: Float = value18 - e.hei * 0.5;
                                    var value20: Float = value19 + e.hei * 0.5;
                                    flag = value15 < value20 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value21: Float;
                                if (frontArea2.relativeTo == null) {
                                    value21 = frontArea2.x;
                                } else {
                                    var relativeTo15: Entity = frontArea2.relativeTo;
                                    var cx7: Float = relativeTo15.cx;
                                    var value22: Float = (cx7 + relativeTo15.xr) * 24.0;
                                    value21 = value22 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var eCx6: Float = e.cx;
                                var value23: Float = (eCx6 + e.xr) * 24.0;
                                var diff: Float = value23 - e.radius;
                                var flag4: Bool;
                                if (value21 >= diff - frontArea2.widPx * 0.5) {
                                    var value25: Float;
                                    if (frontArea2.relativeTo == null) {
                                        value25 = frontArea2.x;
                                    } else {
                                        var relativeTo17: Entity = frontArea2.relativeTo;
                                        var cx9: Float = relativeTo17.cx;
                                        var value26: Float = (cx9 + relativeTo17.xr) * 24.0;
                                        value25 = value26 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var eCx8: Float = e.cx;
                                    var value27: Float = (eCx8 + e.xr) * 24.0;
                                    var value28: Float = value27 + e.radius;
                                    flag4 = value25 < value28 + frontArea2.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value29: Float;
                                    if (frontArea2.relativeTo == null) {
                                        value29 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo20: Entity = frontArea2.relativeTo;
                                            var cy11: Float = relativeTo20.cy;
                                            var value30: Float = (cy11 + relativeTo20.yr) * 24.0;
                                            value29 = value30 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo22: Entity = frontArea2.relativeTo;
                                            var cy13: Float = relativeTo22.cy;
                                            var value31: Float = (cy13 + relativeTo22.yr) * 24.0;
                                            value29 = value31 - relativeTo22.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy6: Float = e.cy;
                                    var value32: Float = (eCy6 + e.yr) * 24.0;
                                    var value33: Float = value32 - e.hei * 0.5;
                                    var value34: Float = value33 - e.hei * 0.5;
                                    flag5 = value29 >= value34 - frontArea2.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value35: Float;
                                    if (frontArea2.relativeTo == null) {
                                        value35 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo24: Entity = frontArea2.relativeTo;
                                            var cy15: Float = relativeTo24.cy;
                                            var value36: Float = (cy15 + relativeTo24.yr) * 24.0;
                                            value35 = value36 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo26: Entity = frontArea2.relativeTo;
                                            var cy17: Float = relativeTo26.cy;
                                            var value37: Float = (cy17 + relativeTo26.yr) * 24.0;
                                            value35 = value37 - relativeTo26.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy8: Float = e.cy;
                                    var value38: Float = (eCy8 + e.yr) * 24.0;
                                    var value39: Float = value38 - e.hei * 0.5;
                                    var value40: Float = value39 + e.hei * 0.5;
                                    flag = value35 < value40 + frontArea2.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (frontArea2.isCircle) {
                                var value41: Float;
                                if (frontArea2.relativeTo == null) {
                                    value41 = frontArea2.x;
                                } else {
                                    var relativeTo27: Entity = frontArea2.relativeTo;
                                    var cx11: Float = relativeTo27.cx;
                                    var value42: Float = cx11 + relativeTo27.xr;
                                    value41 = value42 * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var value43: Float;
                                if (frontArea2.relativeTo == null) {
                                    value43 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo30: Entity = frontArea2.relativeTo;
                                        var cy19: Float = relativeTo30.cy;
                                        var value44: Float = cy19 + relativeTo30.yr;
                                        value43 = value44 * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        var relativeTo32: Entity = frontArea2.relativeTo;
                                        var cy21: Float = relativeTo32.cy;
                                        var value45: Float = cy21 + relativeTo32.yr;
                                        value43 = value45 * 24.0 - relativeTo32.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var eCx10: Float = e.cx;
                                var value46: Float = (eCx10 + e.xr) * 24.0;
                                var eCy10: Float = e.cy;
                                var value47: Float = (eCy10 + e.yr) * 24.0;
                                var value48: Float = value47 - e.hei * 0.5;
                                var value49: Float = frontArea2.widPx / 24.0 * 24.0 * 0.5;
                                var value50: Float = value49 + e.radius;
                                var wid: Float = frontArea2.widPx / 24.0;
                                flag = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + e.radius);
                            } else {
                                var value52: Float;
                                if (frontArea2.relativeTo == null) {
                                    value52 = frontArea2.x;
                                } else {
                                    var relativeTo33: Entity = frontArea2.relativeTo;
                                    var cx13: Float = relativeTo33.cx;
                                    var value53: Float = cx13 + relativeTo33.xr;
                                    value52 = value53 * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var eCx12: Float = e.cx;
                                var value54: Float = (eCx12 + e.xr) * 24.0;
                                var value55: Float = value52 - frontArea2.widPx * 0.5;
                                var flag7: Bool;
                                if (value54 >= value55 - e.radius * 0.75) {
                                    var value56: Float;
                                    if (frontArea2.relativeTo == null) {
                                        value56 = frontArea2.x;
                                    } else {
                                        var relativeTo35: Entity = frontArea2.relativeTo;
                                        var cx15: Float = relativeTo35.cx;
                                        var value57: Float = cx15 + relativeTo35.xr;
                                        value56 = value57 * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var eCx14: Float = e.cx;
                                    var value58: Float = eCx14 + e.xr;
                                    var value59: Float = value56 + frontArea2.widPx * 0.5;
                                    flag7 = value58 * 24.0 < value59 + e.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                var flag8: Bool;
                                if (flag7) {
                                    var value60: Float;
                                    if (frontArea2.relativeTo == null) {
                                        value60 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo38: Entity = frontArea2.relativeTo;
                                            var cy23: Float = relativeTo38.cy;
                                            var value61: Float = cy23 + relativeTo38.yr;
                                            value60 = value61 * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo40: Entity = frontArea2.relativeTo;
                                            var cy25: Float = relativeTo40.cy;
                                            var value62: Float = cy25 + relativeTo40.yr;
                                            value60 = value62 * 24.0 - relativeTo40.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy12: Float = e.cy;
                                    var value63: Float = (eCy12 + e.yr) * 24.0;
                                    var value64: Float = value63 - e.hei * 0.5;
                                    var value65: Float = value60 - frontArea2.heiPx * 0.5;
                                    flag8 = value64 >= value65 - e.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                                if (flag8) {
                                    var value66: Float;
                                    if (frontArea2.relativeTo == null) {
                                        value66 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo42: Entity = frontArea2.relativeTo;
                                            var cy27: Float = relativeTo42.cy;
                                            var value67: Float = cy27 + relativeTo42.yr;
                                            value66 = value67 * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo44: Entity = frontArea2.relativeTo;
                                            var cy29: Float = relativeTo44.cy;
                                            var value68: Float = cy29 + relativeTo44.yr;
                                            value66 = value68 * 24.0 - relativeTo44.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy14: Float = e.cy;
                                    var value69: Float = (eCy14 + e.yr) * 24.0;
                                    var value70: Float = value69 - e.hei * 0.5;
                                    var value71: Float = value66 + frontArea2.heiPx * 0.5;
                                    flag = value70 < value71 + e.radius * 0.75;
                                } else {
                                    flag = false;
                                }
                            }
                        }
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        var item: tool.InventItem;
                        item = this.item;
                        var relevantTierFor: Int = this.owner.getRelevantTierFor(this.item);
                        e.counter(item, relevantTierFor);
                    }
                }
            }
            var owner4: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner4._team == null) {
                e = null;
            } else {
                var team: tool.Team = owner4._team;
                e = team.opponentsIterator.reset(team);
            }
            var a: tool.atk.AttackData;
            while (e.hasNext()) {
                var e2: Entity = e.next();
                var e2CanBeHit: Bool = e2.canBeHit();
                var flag13: Bool;
                if (e2CanBeHit) {
                    var owner2: en.Hero = this.owner;
                    var dir: Int;
                    if (e2 == null) {
                        dir = owner2.dir;
                    } else {
                        var cx17: Float = owner2.cx;
                        var value72: Float = cx17 + owner2.xr;
                        var e2Cx2: Float = e2.cx;
                        if ((e2Cx2 + e2.xr) * 24.0 < value72 * 24.0) {
                            dir = -1;
                        } else {
                            dir = 1;
                        }
                    }
                    flag13 = dir == this.owner.dir;
                } else {
                    flag13 = false;
                }
                var flag14: Bool;
                if (flag13) {
                    var owner5: en.Hero = this.owner;
                    if (e2 == null) {
                        flag14 = false;
                    } else {
                        var distSq: Float;
                        if (e2 == null) {
                            distSq = 99999.0;
                        } else {
                            var cx19: Float = owner5.cx;
                            var value74: Float = (cx19 + owner5.xr) * 24.0;
                            var cy31: Float = owner5.cy;
                            var value75: Float = (cy31 + owner5.yr) * 24.0;
                            var value76: Float = value75 - owner5.hei * 0.5;
                            var e2Cx4: Float = e2.cx;
                            var value77: Float = (e2Cx4 + e2.xr) * 24.0;
                            var e2Cy2: Float = e2.cy;
                            var value78: Float = (e2Cy2 + e2.yr) * 24.0;
                            var value79: Float = e2.hei * 0.5;
                            distSq = (value74 - value77) * (value74 - value77) + (value76 - (value78 - value79)) * (value76 - (value78 - value79));
                        }
                        var value80: Float = owner5.radius + e2.radius;
                        flag14 = distSq <= value80 * (owner5.radius + e2.radius);
                    }
                } else {
                    flag14 = false;
                }
                var flag15: Bool;
                if (flag14) {
                    if (e2.affects[96].length > 0) {
                        var owner6: en.Hero = this.owner;
                        var e2Dir: Int = e2.dir;
                        var dir2: Int;
                        if (owner6 == null) {
                            dir2 = e2.dir;
                        } else {
                            var e2Cx6: Float = e2.cx;
                            var value81: Float = e2Cx6 + e2.xr;
                            var cx21: Float = owner6.cx;
                            if ((cx21 + owner6.xr) * 24.0 < value81 * 24.0) {
                                dir2 = -1;
                            } else {
                                dir2 = 1;
                            }
                        }
                        flag15 = e2Dir != dir2;
                    } else {
                        flag15 = true;
                    }
                } else {
                    flag15 = false;
                }
                var flag18: Bool;
                if (flag15) {
                    flag18 = this.owner.sightCheck(e2, pickFlag);
                } else {
                    flag18 = false;
                }
                if (flag18) {
                    this.push(e2);
                    var ownerCd: tool.Cooldown = this.owner.cd;
                    var n56: Int = 1505755136 | (e2.__uid & 2097151);
                    var value84: Float = 0.6 * this.owner.cd.baseFps;
                    var exists: Bool = ownerCd.has("dashShieldHit" + e2.__uid);
                    var exists2: Bool;
                    if (exists) {
                        exists2 = true;
                    } else {
                        ownerCd._setF(n56, value84, false);
                        exists2 = false;
                    }
                    if (!exists2) {
                        a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                        tool.atk.AttackUtils.hit(a, e2);
                        if (!Std.is(e2, en.inter.BreakableProp)) {
                            var lAudio: LevelAudio;
                            lAudio = this.owner._level.lAudio;
                            lAudio.playEventOn(hxd.Res.sfx.weapon.weapon_shovel_hit, this.owner, 0.4, null, null);
                            var owner11: en.Hero = this.owner;
                            var owner12: en.Hero = this.owner;
                            var fx2: Fx = this.owner._level.fx;
                            var cx25: Float = owner11.cx;
                            var value85: Float = cx25 + owner11.xr;
                            var cy35: Float = owner12.cy;
                            var value86: Float = cy35 + owner12.yr;
                            var value87: Float = owner12.hei * 0.5;
                            fx2.hitLines(value85 * 24.0, value86 * 24.0 - value87, this.owner.dir, 8283087, null);
                            var diminishingFactor: Float = e2.getDiminishingFactor(45, 3, 10, null);
                            e2.setAffectS(8, 0.1 * diminishingFactor);
                            this.dashingF *= 0.7;
                            this.owner.bdx *= 0.7;
                        }
                    }
                }
            }
            var flag33: Bool;
            if (this.owner._level != null) {
                var genBit: Null<Int> = null;
                var lootBit: Null<Int> = null;
                var n57: Null<Int> = 5;
                var metaBit: Null<Int> = null;
                var visualBit: Null<Int> = null;
                var infosFlagsProps: Data.Level_flagsProps = this.owner._level.map.infos.flagsProps;
                flag33 = genBit != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(genBit, Int) != 0 : lootBit != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(lootBit, Int) != 0 : n57 != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n57, Int) != 0 : metaBit != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(metaBit, Int) != 0 : visualBit == null
                    || infosFlagsProps.visualFlags.toInt() & 1 << cast(visualBit, Int) != 0;
            } else {
                flag33 = false;
            }
            if (flag33) {
                for (entity in this.owner._level.listCurrentQuadElements) {
                    var frontArea3: tool.Area = this.frontArea;
                    var flag34: Bool;
                    if (entity.life > 0 && !entity.destroyed) {
                        if (entity.useRectHitbox) {
                            if (frontArea3.isCircle) {
                                var value88: Float;
                                if (frontArea3.relativeTo == null) {
                                    value88 = frontArea3.x;
                                } else {
                                    var relativeTo45: Entity = frontArea3.relativeTo;
                                    var cx27: Float = relativeTo45.cx;
                                    var value89: Float = (cx27 + relativeTo45.xr) * 24.0;
                                    value88 = value89 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                var entityCx2: Float = entity.cx;
                                var value90: Float = (entityCx2 + entity.xr) * 24.0;
                                var diff: Float = value90 - entity.radius;
                                var flag35: Bool;
                                if (value88 >= diff - frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value92: Float;
                                    if (frontArea3.relativeTo == null) {
                                        value92 = frontArea3.x;
                                    } else {
                                        var relativeTo46: Entity = frontArea3.relativeTo;
                                        var cx29: Float = relativeTo46.cx;
                                        var value93: Float = (cx29 + relativeTo46.xr) * 24.0;
                                        value92 = value93 + frontArea3.x * frontArea3.relativeTo.dir;
                                    }
                                    var entityCx4: Float = entity.cx;
                                    var value94: Float = (entityCx4 + entity.xr) * 24.0;
                                    var value95: Float = value94 + entity.radius;
                                    flag35 = value92 < value95 + frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag35 = false;
                                }
                                var flag36: Bool;
                                if (flag35) {
                                    var value96: Float;
                                    if (frontArea3.relativeTo == null) {
                                        value96 = frontArea3.y;
                                    } else {
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            var relativeTo49: Entity = frontArea3.relativeTo;
                                            var cy37: Float = relativeTo49.cy;
                                            var value97: Float = (cy37 + relativeTo49.yr) * 24.0;
                                            value96 = value97 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo51: Entity = frontArea3.relativeTo;
                                            var cy39: Float = relativeTo51.cy;
                                            var value98: Float = (cy39 + relativeTo51.yr) * 24.0;
                                            value96 = value98 - relativeTo51.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy2: Float = entity.cy;
                                    var value99: Float = (entityCy2 + entity.yr) * 24.0;
                                    var value100: Float = value99 - entity.hei * 0.5;
                                    var value101: Float = value100 - entity.hei * 0.5;
                                    flag36 = value96 >= value101 - frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag36 = false;
                                }
                                if (flag36) {
                                    var value102: Float;
                                    if (frontArea3.relativeTo == null) {
                                        value102 = frontArea3.y;
                                    } else {
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            var relativeTo53: Entity = frontArea3.relativeTo;
                                            var cy41: Float = relativeTo53.cy;
                                            var value103: Float = (cy41 + relativeTo53.yr) * 24.0;
                                            value102 = value103 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo55: Entity = frontArea3.relativeTo;
                                            var cy43: Float = relativeTo55.cy;
                                            var value104: Float = (cy43 + relativeTo55.yr) * 24.0;
                                            value102 = value104 - relativeTo55.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy4: Float = entity.cy;
                                    var value105: Float = (entityCy4 + entity.yr) * 24.0;
                                    var value106: Float = value105 - entity.hei * 0.5;
                                    var value107: Float = value106 + entity.hei * 0.5;
                                    flag34 = value102 < value107 + frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag34 = false;
                                }
                            } else {
                                var value108: Float;
                                if (frontArea3.relativeTo == null) {
                                    value108 = frontArea3.x;
                                } else {
                                    var relativeTo56: Entity = frontArea3.relativeTo;
                                    var cx31: Float = relativeTo56.cx;
                                    var value109: Float = (cx31 + relativeTo56.xr) * 24.0;
                                    value108 = value109 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                var entityCx6: Float = entity.cx;
                                var value110: Float = (entityCx6 + entity.xr) * 24.0;
                                var diff: Float = value110 - entity.radius;
                                var flag37: Bool;
                                if (value108 >= diff - frontArea3.widPx * 0.5) {
                                    var value112: Float;
                                    if (frontArea3.relativeTo == null) {
                                        value112 = frontArea3.x;
                                    } else {
                                        var relativeTo58: Entity = frontArea3.relativeTo;
                                        var cx33: Float = relativeTo58.cx;
                                        var value113: Float = (cx33 + relativeTo58.xr) * 24.0;
                                        value112 = value113 + frontArea3.x * frontArea3.relativeTo.dir;
                                    }
                                    var entityCx8: Float = entity.cx;
                                    var value114: Float = (entityCx8 + entity.xr) * 24.0;
                                    var value115: Float = value114 + entity.radius;
                                    flag37 = value112 < value115 + frontArea3.widPx * 0.5;
                                } else {
                                    flag37 = false;
                                }
                                var flag38: Bool;
                                if (flag37) {
                                    var value116: Float;
                                    if (frontArea3.relativeTo == null) {
                                        value116 = frontArea3.y;
                                    } else {
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            var relativeTo61: Entity = frontArea3.relativeTo;
                                            var cy45: Float = relativeTo61.cy;
                                            var value117: Float = (cy45 + relativeTo61.yr) * 24.0;
                                            value116 = value117 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo63: Entity = frontArea3.relativeTo;
                                            var cy47: Float = relativeTo63.cy;
                                            var value118: Float = (cy47 + relativeTo63.yr) * 24.0;
                                            value116 = value118 - relativeTo63.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy6: Float = entity.cy;
                                    var value119: Float = (entityCy6 + entity.yr) * 24.0;
                                    var value120: Float = value119 - entity.hei * 0.5;
                                    var value121: Float = value120 - entity.hei * 0.5;
                                    flag38 = value116 >= value121 - frontArea3.heiPx * 0.5;
                                } else {
                                    flag38 = false;
                                }
                                if (flag38) {
                                    var value122: Float;
                                    if (frontArea3.relativeTo == null) {
                                        value122 = frontArea3.y;
                                    } else {
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            var relativeTo65: Entity = frontArea3.relativeTo;
                                            var cy49: Float = relativeTo65.cy;
                                            var value123: Float = (cy49 + relativeTo65.yr) * 24.0;
                                            value122 = value123 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo67: Entity = frontArea3.relativeTo;
                                            var cy51: Float = relativeTo67.cy;
                                            var value124: Float = (cy51 + relativeTo67.yr) * 24.0;
                                            value122 = value124 - relativeTo67.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy8: Float = entity.cy;
                                    var value125: Float = (entityCy8 + entity.yr) * 24.0;
                                    var value126: Float = value125 - entity.hei * 0.5;
                                    var value127: Float = value126 + entity.hei * 0.5;
                                    flag34 = value122 < value127 + frontArea3.heiPx * 0.5;
                                } else {
                                    flag34 = false;
                                }
                            }
                        } else {
                            if (frontArea3.isCircle) {
                                var value128: Float;
                                if (frontArea3.relativeTo == null) {
                                    value128 = frontArea3.x;
                                } else {
                                    var relativeTo68: Entity = frontArea3.relativeTo;
                                    var cx35: Float = relativeTo68.cx;
                                    var value129: Float = cx35 + relativeTo68.xr;
                                    value128 = value129 * 24.0 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                var value130: Float;
                                if (frontArea3.relativeTo == null) {
                                    value130 = frontArea3.y;
                                } else {
                                    if (frontArea3.relativeTo.affects[0].length > 0) {
                                        var relativeTo71: Entity = frontArea3.relativeTo;
                                        var cy53: Float = relativeTo71.cy;
                                        var value131: Float = cy53 + relativeTo71.yr;
                                        value130 = value131 * 24.0 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                    } else {
                                        var relativeTo73: Entity = frontArea3.relativeTo;
                                        var cy55: Float = relativeTo73.cy;
                                        var value132: Float = cy55 + relativeTo73.yr;
                                        value130 = value132 * 24.0 - relativeTo73.hei * 0.5 + frontArea3.y;
                                    }
                                }
                                var entityCx10: Float = entity.cx;
                                var value133: Float = (entityCx10 + entity.xr) * 24.0;
                                var entityCy10: Float = entity.cy;
                                var value134: Float = (entityCy10 + entity.yr) * 24.0;
                                var value135: Float = value134 - entity.hei * 0.5;
                                var value136: Float = frontArea3.widPx / 24.0 * 24.0 * 0.5;
                                var value137: Float = value136 + entity.radius;
                                var wid: Float = frontArea3.widPx / 24.0;
                                flag34 = (value128 - value133) * (value128 - value133) + (value130 - value135) * (value130 - value135) <= value137 * (wid * 24.0 * 0.5 + entity.radius);
                            } else {
                                var value139: Float;
                                if (frontArea3.relativeTo == null) {
                                    value139 = frontArea3.x;
                                } else {
                                    var relativeTo74: Entity = frontArea3.relativeTo;
                                    var cx37: Float = relativeTo74.cx;
                                    var value140: Float = cx37 + relativeTo74.xr;
                                    value139 = value140 * 24.0 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                var entityCx12: Float = entity.cx;
                                var value141: Float = (entityCx12 + entity.xr) * 24.0;
                                var value142: Float = value139 - frontArea3.widPx * 0.5;
                                var flag39: Bool;
                                if (value141 >= value142 - entity.radius * 0.75) {
                                    var value143: Float;
                                    if (frontArea3.relativeTo == null) {
                                        value143 = frontArea3.x;
                                    } else {
                                        var relativeTo76: Entity = frontArea3.relativeTo;
                                        var cx39: Float = relativeTo76.cx;
                                        var value144: Float = cx39 + relativeTo76.xr;
                                        value143 = value144 * 24.0 + frontArea3.x * frontArea3.relativeTo.dir;
                                    }
                                    var entityCx14: Float = entity.cx;
                                    var value145: Float = entityCx14 + entity.xr;
                                    var value146: Float = value143 + frontArea3.widPx * 0.5;
                                    flag39 = value145 * 24.0 < value146 + entity.radius * 0.75;
                                } else {
                                    flag39 = false;
                                }
                                var flag40: Bool;
                                if (flag39) {
                                    var value147: Float;
                                    if (frontArea3.relativeTo == null) {
                                        value147 = frontArea3.y;
                                    } else {
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            var relativeTo79: Entity = frontArea3.relativeTo;
                                            var cy57: Float = relativeTo79.cy;
                                            var value148: Float = cy57 + relativeTo79.yr;
                                            value147 = value148 * 24.0 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo81: Entity = frontArea3.relativeTo;
                                            var cy59: Float = relativeTo81.cy;
                                            var value149: Float = cy59 + relativeTo81.yr;
                                            value147 = value149 * 24.0 - relativeTo81.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy12: Float = entity.cy;
                                    var value150: Float = (entityCy12 + entity.yr) * 24.0;
                                    var value151: Float = value150 - entity.hei * 0.5;
                                    var value152: Float = value147 - frontArea3.heiPx * 0.5;
                                    flag40 = value151 >= value152 - entity.radius * 0.75;
                                } else {
                                    flag40 = false;
                                }
                                if (flag40) {
                                    var value153: Float;
                                    if (frontArea3.relativeTo == null) {
                                        value153 = frontArea3.y;
                                    } else {
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            var relativeTo83: Entity = frontArea3.relativeTo;
                                            var cy61: Float = relativeTo83.cy;
                                            var value154: Float = cy61 + relativeTo83.yr;
                                            value153 = value154 * 24.0 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo85: Entity = frontArea3.relativeTo;
                                            var cy63: Float = relativeTo85.cy;
                                            var value155: Float = cy63 + relativeTo85.yr;
                                            value153 = value155 * 24.0 - relativeTo85.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy14: Float = entity.cy;
                                    var value156: Float = (entityCy14 + entity.yr) * 24.0;
                                    var value157: Float = value156 - entity.hei * 0.5;
                                    var value158: Float = value153 + frontArea3.heiPx * 0.5;
                                    flag34 = value157 < value158 + entity.radius * 0.75;
                                } else {
                                    flag34 = false;
                                }
                            }
                        }
                    } else {
                        flag34 = false;
                    }
                    if (flag34) {
                        a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                        tool.atk.AttackUtils.hit(a, entity);
                    }
                }
            }
            this.dashingF -= 1.0;
            if (this.owner.moveBlocked()) {
                this.cancelDash();
            }
            if (this.dashingF <= 0.0) {
                this.cancelDash();
                if (!this.owner.isChargingSkill()) {
                    this.owner.spr.get_anim().stopWithStateAnims();
                }
            }
        }
    }

    public override function onShieldHolding(ratio: Float): Void {
        if (this.item.hasAffix("ChargedDash") && !this.hasDashCharged) {
            this.owner._level.fx.chargeCaster(this.owner, ratio, 16411901);
            if (ratio >= 1.0) {
                this.hasDashCharged = true;
                this.dashMul = cast(Data.affix.byId.get("ChargedDash").props.multiplier, Float);
                this.fxColor = 16411901;
                var owner3: en.Hero;
                var owner3 = this.owner;
                var owner2: en.Hero;
                var owner2 = this.owner;
                this.owner._level.fx.radiusFlask((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 16411901);
            }
        }
    }

    public override function onShieldReleased(): Void {
        if (this.hasDashCharged) {
            super.startParry();
        }
    }
}

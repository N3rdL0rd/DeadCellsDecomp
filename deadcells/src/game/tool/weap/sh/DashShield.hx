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
            for (e in (cast this.owner._level.entitiesByClass.get(27931) : Array<en.Grenade>)) {
                if (!e.destroyed && e.parent != null && this.owner.isOpponent(e)) {
                    var frontArea2: tool.Area;
                    frontArea2 = this.frontArea;
                    var flag: Bool;
                    if (e.life > 0 && !e.destroyed) {
                        if (e.useRectHitbox) {
                            if (frontArea2.isCircle) {
                                var value: Float;
                                if (frontArea2.relativeTo == null) {
                                    value = frontArea2.x;
                                } else {
                                    var relativeTo4: Entity;
                                    relativeTo4 = frontArea2.relativeTo;
                                    var cx3: Float;
                                    cx3 = relativeTo4.cx;
                                    var value2: Float;
                                    value2 = (cx3 + relativeTo4.xr) * 24.0;
                                    value = value2 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var eCx2: Float;
                                eCx2 = e.cx;
                                var value3: Float;
                                value3 = (eCx2 + e.xr) * 24.0;
                                var diff: Float;
                                diff = value3 - e.radius;
                                var flag2: Bool;
                                if (value >= diff - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value5: Float;
                                    if (frontArea2.relativeTo == null) {
                                        value5 = frontArea2.x;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = frontArea2.relativeTo;
                                        var cx5: Float;
                                        cx5 = relativeTo5.cx;
                                        var value6: Float;
                                        value6 = (cx5 + relativeTo5.xr) * 24.0;
                                        value5 = value6 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var eCx4: Float;
                                    eCx4 = e.cx;
                                    var value7: Float;
                                    value7 = (eCx4 + e.xr) * 24.0;
                                    var value8: Float;
                                    value8 = value7 + e.radius;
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
                                            var relativeTo8: Entity;
                                            relativeTo8 = frontArea2.relativeTo;
                                            var cy3: Float;
                                            cy3 = relativeTo8.cy;
                                            var value10: Float;
                                            value10 = (cy3 + relativeTo8.yr) * 24.0;
                                            value9 = value10 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo10: Entity;
                                            relativeTo10 = frontArea2.relativeTo;
                                            var cy5: Float;
                                            cy5 = relativeTo10.cy;
                                            var value11: Float;
                                            value11 = (cy5 + relativeTo10.yr) * 24.0;
                                            value9 = value11 - relativeTo10.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy2: Float;
                                    eCy2 = e.cy;
                                    var value12: Float;
                                    value12 = (eCy2 + e.yr) * 24.0;
                                    var value13: Float;
                                    value13 = value12 - e.hei * 0.5;
                                    var value14: Float;
                                    value14 = value13 - e.hei * 0.5;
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
                                            var relativeTo12: Entity;
                                            relativeTo12 = frontArea2.relativeTo;
                                            var cy7: Float;
                                            cy7 = relativeTo12.cy;
                                            var value16: Float;
                                            value16 = (cy7 + relativeTo12.yr) * 24.0;
                                            value15 = value16 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo14: Entity;
                                            relativeTo14 = frontArea2.relativeTo;
                                            var cy9: Float;
                                            cy9 = relativeTo14.cy;
                                            var value17: Float;
                                            value17 = (cy9 + relativeTo14.yr) * 24.0;
                                            value15 = value17 - relativeTo14.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy4: Float;
                                    eCy4 = e.cy;
                                    var value18: Float;
                                    value18 = (eCy4 + e.yr) * 24.0;
                                    var value19: Float;
                                    value19 = value18 - e.hei * 0.5;
                                    var value20: Float;
                                    value20 = value19 + e.hei * 0.5;
                                    flag = value15 < value20 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value21: Float;
                                if (frontArea2.relativeTo == null) {
                                    value21 = frontArea2.x;
                                } else {
                                    var relativeTo15: Entity;
                                    relativeTo15 = frontArea2.relativeTo;
                                    var cx7: Float;
                                    cx7 = relativeTo15.cx;
                                    var value22: Float;
                                    value22 = (cx7 + relativeTo15.xr) * 24.0;
                                    value21 = value22 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var eCx6: Float;
                                eCx6 = e.cx;
                                var value23: Float;
                                value23 = (eCx6 + e.xr) * 24.0;
                                var diff: Float;
                                diff = value23 - e.radius;
                                var flag4: Bool;
                                if (value21 >= diff - frontArea2.widPx * 0.5) {
                                    var value25: Float;
                                    if (frontArea2.relativeTo == null) {
                                        value25 = frontArea2.x;
                                    } else {
                                        var relativeTo17: Entity;
                                        relativeTo17 = frontArea2.relativeTo;
                                        var cx9: Float;
                                        cx9 = relativeTo17.cx;
                                        var value26: Float;
                                        value26 = (cx9 + relativeTo17.xr) * 24.0;
                                        value25 = value26 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var eCx8: Float;
                                    eCx8 = e.cx;
                                    var value27: Float;
                                    value27 = (eCx8 + e.xr) * 24.0;
                                    var value28: Float;
                                    value28 = value27 + e.radius;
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
                                            var relativeTo20: Entity;
                                            relativeTo20 = frontArea2.relativeTo;
                                            var cy11: Float;
                                            cy11 = relativeTo20.cy;
                                            var value30: Float;
                                            value30 = (cy11 + relativeTo20.yr) * 24.0;
                                            value29 = value30 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = frontArea2.relativeTo;
                                            var cy13: Float;
                                            cy13 = relativeTo22.cy;
                                            var value31: Float;
                                            value31 = (cy13 + relativeTo22.yr) * 24.0;
                                            value29 = value31 - relativeTo22.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy6: Float;
                                    eCy6 = e.cy;
                                    var value32: Float;
                                    value32 = (eCy6 + e.yr) * 24.0;
                                    var value33: Float;
                                    value33 = value32 - e.hei * 0.5;
                                    var value34: Float;
                                    value34 = value33 - e.hei * 0.5;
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
                                            var relativeTo24: Entity;
                                            relativeTo24 = frontArea2.relativeTo;
                                            var cy15: Float;
                                            cy15 = relativeTo24.cy;
                                            var value36: Float;
                                            value36 = (cy15 + relativeTo24.yr) * 24.0;
                                            value35 = value36 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo26: Entity;
                                            relativeTo26 = frontArea2.relativeTo;
                                            var cy17: Float;
                                            cy17 = relativeTo26.cy;
                                            var value37: Float;
                                            value37 = (cy17 + relativeTo26.yr) * 24.0;
                                            value35 = value37 - relativeTo26.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy8: Float;
                                    eCy8 = e.cy;
                                    var value38: Float;
                                    value38 = (eCy8 + e.yr) * 24.0;
                                    var value39: Float;
                                    value39 = value38 - e.hei * 0.5;
                                    var value40: Float;
                                    value40 = value39 + e.hei * 0.5;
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
                                    var relativeTo27: Entity;
                                    relativeTo27 = frontArea2.relativeTo;
                                    var cx11: Float;
                                    cx11 = relativeTo27.cx;
                                    var value42: Float;
                                    value42 = cx11 + relativeTo27.xr;
                                    value41 = value42 * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var value43: Float;
                                if (frontArea2.relativeTo == null) {
                                    value43 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo30: Entity;
                                        relativeTo30 = frontArea2.relativeTo;
                                        var cy19: Float;
                                        cy19 = relativeTo30.cy;
                                        var value44: Float;
                                        value44 = cy19 + relativeTo30.yr;
                                        value43 = value44 * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        var relativeTo32: Entity;
                                        relativeTo32 = frontArea2.relativeTo;
                                        var cy21: Float;
                                        cy21 = relativeTo32.cy;
                                        var value45: Float;
                                        value45 = cy21 + relativeTo32.yr;
                                        value43 = value45 * 24.0 - relativeTo32.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var eCx10: Float;
                                eCx10 = e.cx;
                                var value46: Float;
                                value46 = (eCx10 + e.xr) * 24.0;
                                var eCy10: Float;
                                eCy10 = e.cy;
                                var value47: Float;
                                value47 = (eCy10 + e.yr) * 24.0;
                                var value48: Float;
                                value48 = value47 - e.hei * 0.5;
                                var value49: Float;
                                value49 = frontArea2.widPx / 24.0 * 24.0 * 0.5;
                                var value50: Float;
                                value50 = value49 + e.radius;
                                var wid: Float;
                                wid = frontArea2.widPx / 24.0;
                                flag = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + e.radius);
                            } else {
                                var value52: Float;
                                if (frontArea2.relativeTo == null) {
                                    value52 = frontArea2.x;
                                } else {
                                    var relativeTo33: Entity;
                                    relativeTo33 = frontArea2.relativeTo;
                                    var cx13: Float;
                                    cx13 = relativeTo33.cx;
                                    var value53: Float;
                                    value53 = cx13 + relativeTo33.xr;
                                    value52 = value53 * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var eCx12: Float;
                                eCx12 = e.cx;
                                var value54: Float;
                                value54 = (eCx12 + e.xr) * 24.0;
                                var value55: Float;
                                value55 = value52 - frontArea2.widPx * 0.5;
                                var flag7: Bool;
                                if (value54 >= value55 - e.radius * 0.75) {
                                    var value56: Float;
                                    if (frontArea2.relativeTo == null) {
                                        value56 = frontArea2.x;
                                    } else {
                                        var relativeTo35: Entity;
                                        relativeTo35 = frontArea2.relativeTo;
                                        var cx15: Float;
                                        cx15 = relativeTo35.cx;
                                        var value57: Float;
                                        value57 = cx15 + relativeTo35.xr;
                                        value56 = value57 * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var eCx14: Float;
                                    eCx14 = e.cx;
                                    var value58: Float;
                                    value58 = eCx14 + e.xr;
                                    var value59: Float;
                                    value59 = value56 + frontArea2.widPx * 0.5;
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
                                            var relativeTo38: Entity;
                                            relativeTo38 = frontArea2.relativeTo;
                                            var cy23: Float;
                                            cy23 = relativeTo38.cy;
                                            var value61: Float;
                                            value61 = cy23 + relativeTo38.yr;
                                            value60 = value61 * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo40: Entity;
                                            relativeTo40 = frontArea2.relativeTo;
                                            var cy25: Float;
                                            cy25 = relativeTo40.cy;
                                            var value62: Float;
                                            value62 = cy25 + relativeTo40.yr;
                                            value60 = value62 * 24.0 - relativeTo40.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy12: Float;
                                    eCy12 = e.cy;
                                    var value63: Float;
                                    value63 = (eCy12 + e.yr) * 24.0;
                                    var value64: Float;
                                    value64 = value63 - e.hei * 0.5;
                                    var value65: Float;
                                    value65 = value60 - frontArea2.heiPx * 0.5;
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
                                            var relativeTo42: Entity;
                                            relativeTo42 = frontArea2.relativeTo;
                                            var cy27: Float;
                                            cy27 = relativeTo42.cy;
                                            var value67: Float;
                                            value67 = cy27 + relativeTo42.yr;
                                            value66 = value67 * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo44: Entity;
                                            relativeTo44 = frontArea2.relativeTo;
                                            var cy29: Float;
                                            cy29 = relativeTo44.cy;
                                            var value68: Float;
                                            value68 = cy29 + relativeTo44.yr;
                                            value66 = value68 * 24.0 - relativeTo44.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy14: Float;
                                    eCy14 = e.cy;
                                    var value69: Float;
                                    value69 = (eCy14 + e.yr) * 24.0;
                                    var value70: Float;
                                    value70 = value69 - e.hei * 0.5;
                                    var value71: Float;
                                    value71 = value66 + frontArea2.heiPx * 0.5;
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
                        var relevantTierFor: Int;
                        relevantTierFor = this.owner.getRelevantTierFor(this.item);
                        e.counter(item, relevantTierFor);
                    }
                }
            }
            var owner4: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner4._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = owner4._team;
                e = team.opponentsIterator.reset(team);
            }
            var a: tool.atk.AttackData;
            while (e.hasNext()) {
                var e2: Entity;
                e2 = e.next();
                var e2CanBeHit: Bool;
                e2CanBeHit = e2.canBeHit();
                var flag13: Bool;
                if (e2CanBeHit) {
                    var owner2: en.Hero;
                    owner2 = this.owner;
                    var dir: Int;
                    if (e2 == null) {
                        dir = owner2.dir;
                    } else {
                        var cx17: Float;
                        cx17 = owner2.cx;
                        var value72: Float;
                        value72 = cx17 + owner2.xr;
                        var e2Cx2: Float;
                        e2Cx2 = e2.cx;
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
                    var owner5: en.Hero;
                    owner5 = this.owner;
                    if (e2 == null) {
                        flag14 = false;
                    } else {
                        var distSq: Float;
                        if (e2 == null) {
                            distSq = 99999.0;
                        } else {
                            var cx19: Float;
                            cx19 = owner5.cx;
                            var value74: Float;
                            value74 = (cx19 + owner5.xr) * 24.0;
                            var cy31: Float;
                            cy31 = owner5.cy;
                            var value75: Float;
                            value75 = (cy31 + owner5.yr) * 24.0;
                            var value76: Float;
                            value76 = value75 - owner5.hei * 0.5;
                            var e2Cx4: Float;
                            e2Cx4 = e2.cx;
                            var value77: Float;
                            value77 = (e2Cx4 + e2.xr) * 24.0;
                            var e2Cy2: Float;
                            e2Cy2 = e2.cy;
                            var value78: Float;
                            value78 = (e2Cy2 + e2.yr) * 24.0;
                            var value79: Float;
                            value79 = e2.hei * 0.5;
                            distSq = (value74 - value77) * (value74 - value77) + (value76 - (value78 - value79)) * (value76 - (value78 - value79));
                        }
                        var value80: Float;
                        value80 = owner5.radius + e2.radius;
                        flag14 = distSq <= value80 * (owner5.radius + e2.radius);
                    }
                } else {
                    flag14 = false;
                }
                var flag15: Bool;
                if (flag14) {
                    if (e2.affects[96].length > 0) {
                        var owner6: en.Hero;
                        owner6 = this.owner;
                        var e2Dir: Int;
                        e2Dir = e2.dir;
                        var dir2: Int;
                        if (owner6 == null) {
                            dir2 = e2.dir;
                        } else {
                            var e2Cx6: Float;
                            e2Cx6 = e2.cx;
                            var value81: Float;
                            value81 = e2Cx6 + e2.xr;
                            var cx21: Float;
                            cx21 = owner6.cx;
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
                    var owner7: en.Hero;
                    owner7 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e2, en.inter.Door);
                    var flag6: Bool;
                    if (!is2 && !Std.is(e2, en.active.EtheralDoorSocle)) {
                        flag6 = false;
                    } else {
                        var levelMap: LevelMap = (owner7._level == null ? null : owner7._level.map);
                        var e2Cx7: Int;
                        e2Cx7 = e2.cx;
                        var e2Cy3: Int;
                        e2Cy3 = e2.cy;
                        if (e2Cx7 >= 0 && e2Cx7 < levelMap.wid && e2Cy3 >= 0 && e2Cy3 < levelMap.hei) {
                            flag6 = levelMap.collisions[e2Cx7 + e2Cy3 * levelMap.wid] & 1 != 0;
                        } else {
                            flag6 = true;
                        }
                    }
                    if (flag6) {
                        var leftECx: Int;
                        leftECx = e2.cx - 1;
                        flag18 = owner7.sightCheckCase(leftECx, e2.cy, (null : Null<Int>)) || owner7.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                    } else {
                        var cx23: Float;
                        cx23 = owner7.cx;
                        var cx: Int;
                        cx = Std.int((cx23 + owner7.xr) * 24.0 / 24.0);
                        var cy33: Float;
                        cy33 = owner7.cy;
                        var value82: Float;
                        value82 = (cy33 + owner7.yr) * 24.0;
                        var n9: Int;
                        n9 = Std.int((value82 - owner7.hei * 0.5) / 24.0);
                        var e2Cx10: Float;
                        e2Cx10 = e2.cx;
                        var cx2: Int;
                        cx2 = Std.int((e2Cx10 + e2.xr) * 24.0 / 24.0);
                        var e2Cy6: Float;
                        e2Cy6 = e2.cy;
                        var value83: Float;
                        value83 = (e2Cy6 + e2.yr) * 24.0;
                        var n11: Int;
                        n11 = Std.int((value83 - e2.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var n12: Int;
                            n12 = cx;
                            var n: Int;
                            n = n9;
                            var n2: Int;
                            n2 = cx2;
                            var n3: Int;
                            n3 = n11;
                            var levelMap4: LevelMap = (owner7._level == null ? null : owner7._level.map);
                            var levelMap2: LevelMap;
                            var collisions: Array<Int>;
                            var wid: Int;
                            var n13: Int;
                            var collision: Int;
                            var flag10: Bool;
                            if (cx >= 0 && cx < levelMap4.wid && n9 >= 0 && n9 < levelMap4.hei) {
                                var flag19: Bool;
                                if (cx >= 0 && cx < levelMap4.wid && n9 >= 0 && n9 < levelMap4.hei) {
                                    flag19 = levelMap4.collisions[cx + n9 * levelMap4.wid] & 1 != 0;
                                } else {
                                    flag19 = true;
                                }
                                if (flag19) {
                                    if (levelMap4.collisions[cx + n9 * levelMap4.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (owner7._level == null) {
                                                levelMap2 = null;
                                            } else {
                                                levelMap2 = owner7._level.map;
                                            }
                                            if (cx >= 0 && cx < levelMap2.wid && n9 >= 0 && n9 < levelMap2.hei) {
                                                collisions = cast levelMap2.collisions;
                                                wid = levelMap2.wid;
                                                n13 = cx + n9 * wid;
                                                collision = collisions[n13];
                                                if (collision & 8 != 0) {
                                                    if (levelMap2.hasColl(cx, n9 + 1)) {
                                                        flag10 = cx >= 0 && cx < levelMap2.wid && n9 - 1 >= 0 && n9 - 1 < levelMap2.hei && levelMap2.collisions[cx + (n9 - 1) * levelMap2.wid] & 512 != 0;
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
                                } else {
                                    flag10 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    if (owner7._level == null) {
                                        levelMap2 = null;
                                    } else {
                                        levelMap2 = owner7._level.map;
                                    }
                                    if (cx >= 0 && cx < levelMap2.wid && n9 >= 0 && n9 < levelMap2.hei) {
                                        collisions = cast levelMap2.collisions;
                                        wid = levelMap2.wid;
                                        n13 = cx + n9 * wid;
                                        collision = collisions[n13];
                                        if (collision & 8 != 0) {
                                            if (levelMap2.hasColl(cx, n9 + 1)) {
                                                flag10 = cx >= 0 && cx < levelMap2.wid && n9 - 1 >= 0 && n9 - 1 < levelMap2.hei && levelMap2.collisions[cx + (n9 - 1) * levelMap2.wid] & 512 != 0;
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
                            }
                            var flag11: Bool;
                            if (!flag10) {
                                var levelMap5: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                var pickLimit2: Int;
                                pickLimit2 = cast(pickLimit, Int);
                                var cellIdx: Int;
                                cellIdx = cx + n9 * levelMap5.wid;
                                if (cellIdx >= levelMap5.fastSpots.length) {
                                    flag11 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast levelMap5.fastSpots;
                                    var fastSpot: SpotFlags;
                                    fastSpot = levelMap5.fastSpots[cellIdx];
                                    if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag11 = true; } else { flag11 = false; }
                                }
                            } else {
                                flag11 = true;
                            }
                            var flag20: Bool;
                            if (flag11) {
                                var levelMap6: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                var levelMap3: LevelMap;
                                var collisions2: Array<Int>;
                                var wid2: Int;
                                var n15: Int;
                                var collision2: Int;
                                var flag9: Bool;
                                if (cx2 >= 0 && cx2 < levelMap6.wid && n11 >= 0 && n11 < levelMap6.hei) {
                                    var flag21: Bool;
                                    if (cx2 >= 0 && cx2 < levelMap6.wid && n11 >= 0 && n11 < levelMap6.hei) {
                                        flag21 = levelMap6.collisions[cx2 + n11 * levelMap6.wid] & 1 != 0;
                                    } else {
                                        flag21 = true;
                                    }
                                    if (flag21) {
                                        if (levelMap6.collisions[cx2 + n11 * levelMap6.wid] & 4 == 0) {
                                            if (pickFlag) {
                                                if (owner7._level == null) {
                                                    levelMap3 = null;
                                                } else {
                                                    levelMap3 = owner7._level.map;
                                                }
                                                if (cx2 >= 0 && cx2 < levelMap3.wid && n11 >= 0 && n11 < levelMap3.hei) {
                                                    collisions2 = cast levelMap3.collisions;
                                                    wid2 = levelMap3.wid;
                                                    n15 = cx2 + n11 * wid2;
                                                    collision2 = collisions2[n15];
                                                    if (collision2 & 8 != 0) {
                                                        if (levelMap3.hasColl(cx2, n11 + 1)) {
                                                            flag9 = cx2 >= 0 && cx2 < levelMap3.wid && n11 - 1 >= 0 && n11 - 1 < levelMap3.hei && levelMap3.collisions[cx2 + (n11 - 1) * levelMap3.wid] & 512 != 0;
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
                                    } else {
                                        flag9 = true;
                                    }
                                } else {
                                    if (pickFlag) {
                                        if (owner7._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = owner7._level.map;
                                        }
                                        if (cx2 >= 0 && cx2 < levelMap3.wid && n11 >= 0 && n11 < levelMap3.hei) {
                                            collisions2 = cast levelMap3.collisions;
                                            wid2 = levelMap3.wid;
                                            n15 = cx2 + n11 * wid2;
                                            collision2 = collisions2[n15];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap3.hasColl(cx2, n11 + 1)) {
                                                    flag9 = cx2 >= 0 && cx2 < levelMap3.wid && n11 - 1 >= 0 && n11 - 1 < levelMap3.hei && levelMap3.collisions[cx2 + (n11 - 1) * levelMap3.wid] & 512 != 0;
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
                                }
                                var flag12: Bool;
                                if (!flag9) {
                                    var levelMap7: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                    var pickLimit3: Int;
                                    pickLimit3 = cast(pickLimit, Int);
                                    var cellIdx: Int;
                                    cellIdx = cx2 + n11 * levelMap7.wid;
                                    if (cellIdx >= levelMap7.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast levelMap7.fastSpots;
                                        var fastSpot2: SpotFlags;
                                        fastSpot2 = levelMap7.fastSpots[cellIdx];
                                        if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                flag20 = !flag12;
                            } else {
                                flag20 = true;
                            }
                            if (flag20) {
                                flag18 = false;
                            } else {
                                var diff: Int;
                                diff = n11 - n9;
                                var dx: Int;
                                dx = cx2 - cx;
                                var absDiff: Int;
                                absDiff = (diff < 0 ? -diff : diff);
                                var absDx: Int;
                                absDx = (dx < 0 ? -dx : dx);
                                var flag22: Bool;
                                flag22 = absDiff > absDx;
                                if (flag22) {
                                    n12 = n9;
                                    n = cx;
                                    n2 = n11;
                                    n3 = cx2;
                                }
                                if (n2 < n12) {
                                    var n21: Int;
                                    n21 = n12;
                                    n12 = n2;
                                    n2 = n21;
                                    var n22: Int;
                                    n22 = n;
                                    n = n3;
                                    n3 = n22;
                                }
                                var diff2: Int;
                                diff2 = n2 - n12;
                                var diff3: Int;
                                diff3 = n3 - n;
                                var absDiff3: Int;
                                var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                absDiff3 = Math.floor(absDiff2);
                                var n27: Int;
                                n27 = Math.floor(diff2 / 2.0);
                                var n4: Int;
                                n4 = n;
                                var n5: Int;
                                n5 = (n < n3 ? 1 : -1);
                                var flag23: Bool;
                                flag23 = true;
                                if (flag22) {
                                    var n6: Int;
                                    n6 = n2 + 1;
                                    for (i in n12...n6) {
                                        var levelMap8: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                        var levelMap9: LevelMap;
                                        var collisions3: Array<Int>;
                                        var wid3: Int;
                                        var n28: Int;
                                        var collision3: Int;
                                        var flag17: Bool;
                                        if (n4 >= 0 && n4 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var flag24: Bool;
                                            if (n4 >= 0 && n4 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                                flag24 = levelMap8.collisions[n4 + i * levelMap8.wid] & 1 != 0;
                                            } else {
                                                flag24 = true;
                                            }
                                            if (flag24) {
                                                if (levelMap8.collisions[n4 + i * levelMap8.wid] & 4 == 0) {
                                                    if (pickFlag) {
                                                        if (owner7._level == null) {
                                                            levelMap9 = null;
                                                        } else {
                                                            levelMap9 = owner7._level.map;
                                                        }
                                                        if (n4 >= 0 && n4 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                            collisions3 = cast levelMap9.collisions;
                                                            wid3 = levelMap9.wid;
                                                            n28 = n4 + i * wid3;
                                                            collision3 = collisions3[n28];
                                                            if (collision3 & 8 != 0) {
                                                                if (levelMap9.hasColl(n4, i + 1)) {
                                                                    flag17 = n4 >= 0 && n4 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n4 + (i - 1) * levelMap9.wid] & 512 != 0;
                                                                } else {
                                                                    flag17 = true;
                                                                }
                                                            } else {
                                                                flag17 = false;
                                                            }
                                                        } else {
                                                            flag17 = false;
                                                        }
                                                    } else {
                                                        flag17 = false;
                                                    }
                                                } else {
                                                    flag17 = true;
                                                }
                                            } else {
                                                flag17 = true;
                                            }
                                        } else {
                                            if (pickFlag) {
                                                if (owner7._level == null) {
                                                    levelMap9 = null;
                                                } else {
                                                    levelMap9 = owner7._level.map;
                                                }
                                                if (n4 >= 0 && n4 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                    collisions3 = cast levelMap9.collisions;
                                                    wid3 = levelMap9.wid;
                                                    n28 = n4 + i * wid3;
                                                    collision3 = collisions3[n28];
                                                    if (collision3 & 8 != 0) {
                                                        if (levelMap9.hasColl(n4, i + 1)) {
                                                            flag17 = n4 >= 0 && n4 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n4 + (i - 1) * levelMap9.wid] & 512 != 0;
                                                        } else {
                                                            flag17 = true;
                                                        }
                                                    } else {
                                                        flag17 = false;
                                                    }
                                                } else {
                                                    flag17 = false;
                                                }
                                            } else {
                                                flag17 = false;
                                            }
                                        }
                                        var flag16: Bool;
                                        if (!flag17) {
                                            var levelMap10: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                            var pickLimit4: Int;
                                            pickLimit4 = cast(pickLimit, Int);
                                            var cellIdx: Int;
                                            cellIdx = n4 + i * levelMap10.wid;
                                            if (cellIdx >= levelMap10.fastSpots.length) {
                                                flag16 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast levelMap10.fastSpots;
                                                var fastSpot3: SpotFlags;
                                                fastSpot3 = levelMap10.fastSpots[cellIdx];
                                                if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag16 = true; } else { flag16 = false; }
                                            }
                                        } else {
                                            flag16 = true;
                                        }
                                        if (!flag16) {
                                            flag23 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n27 - absDiff3;
                                        n27 = diff;
                                        if (diff < 0) {
                                            n4 += n5;
                                            n27 += diff2;
                                        }
                                    }
                                } else {
                                    var n31: Int;
                                    n31 = n2 + 1;
                                    for (i2 in n12...n31) {
                                        var levelMap11: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                        var levelMap12: LevelMap;
                                        var collisions4: Array<Int>;
                                        var wid4: Int;
                                        var n32: Int;
                                        var collision4: Int;
                                        var flag25: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n4 >= 0 && n4 < levelMap11.hei) {
                                            var flag26: Bool;
                                            if (i2 >= 0 && i2 < levelMap11.wid && n4 >= 0 && n4 < levelMap11.hei) {
                                                flag26 = levelMap11.collisions[i2 + n4 * levelMap11.wid] & 1 != 0;
                                            } else {
                                                flag26 = true;
                                            }
                                            if (flag26) {
                                                if (levelMap11.collisions[i2 + n4 * levelMap11.wid] & 4 == 0) {
                                                    if (pickFlag) {
                                                        if (owner7._level == null) {
                                                            levelMap12 = null;
                                                        } else {
                                                            levelMap12 = owner7._level.map;
                                                        }
                                                        if (i2 >= 0 && i2 < levelMap12.wid && n4 >= 0 && n4 < levelMap12.hei) {
                                                            collisions4 = cast levelMap12.collisions;
                                                            wid4 = levelMap12.wid;
                                                            n32 = i2 + n4 * wid4;
                                                            collision4 = collisions4[n32];
                                                            if (collision4 & 8 != 0) {
                                                                if (levelMap12.hasColl(i2, n4 + 1)) {
                                                                    flag25 = i2 >= 0 && i2 < levelMap12.wid && n4 - 1 >= 0 && n4 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n4 - 1) * levelMap12.wid] & 512 != 0;
                                                                } else {
                                                                    flag25 = true;
                                                                }
                                                            } else {
                                                                flag25 = false;
                                                            }
                                                        } else {
                                                            flag25 = false;
                                                        }
                                                    } else {
                                                        flag25 = false;
                                                    }
                                                } else {
                                                    flag25 = true;
                                                }
                                            } else {
                                                flag25 = true;
                                            }
                                        } else {
                                            if (pickFlag) {
                                                if (owner7._level == null) {
                                                    levelMap12 = null;
                                                } else {
                                                    levelMap12 = owner7._level.map;
                                                }
                                                if (i2 >= 0 && i2 < levelMap12.wid && n4 >= 0 && n4 < levelMap12.hei) {
                                                    collisions4 = cast levelMap12.collisions;
                                                    wid4 = levelMap12.wid;
                                                    n32 = i2 + n4 * wid4;
                                                    collision4 = collisions4[n32];
                                                    if (collision4 & 8 != 0) {
                                                        if (levelMap12.hasColl(i2, n4 + 1)) {
                                                            flag25 = i2 >= 0 && i2 < levelMap12.wid && n4 - 1 >= 0 && n4 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n4 - 1) * levelMap12.wid] & 512 != 0;
                                                        } else {
                                                            flag25 = true;
                                                        }
                                                    } else {
                                                        flag25 = false;
                                                    }
                                                } else {
                                                    flag25 = false;
                                                }
                                            } else {
                                                flag25 = false;
                                            }
                                        }
                                        var flag27: Bool;
                                        if (!flag25) {
                                            var levelMap13: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                            var pickLimit5: Int;
                                            pickLimit5 = cast(pickLimit, Int);
                                            var cellIdx: Int;
                                            cellIdx = i2 + n4 * levelMap13.wid;
                                            if (cellIdx >= levelMap13.fastSpots.length) {
                                                flag27 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast levelMap13.fastSpots;
                                                var fastSpot4: SpotFlags;
                                                fastSpot4 = levelMap13.fastSpots[cellIdx];
                                                if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag27 = true; } else { flag27 = false; }
                                            }
                                        } else {
                                            flag27 = true;
                                        }
                                        if (!flag27) {
                                            flag23 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n27 - absDiff3;
                                        n27 = diff;
                                        if (diff < 0) {
                                            n4 += n5;
                                            n27 += diff2;
                                        }
                                    }
                                }
                                flag18 = flag23;
                            }
                        } else {
                            var n35: Int;
                            n35 = cx;
                            var n36: Int;
                            n36 = n9;
                            var n37: Int;
                            n37 = cx2;
                            var n38: Int;
                            n38 = n11;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner7.isPositionEmptyWithoutOneWay : owner7.isPositionEmpty);
                            if (isPositionEmptyWithoutOneWay(cx, n9) && isPositionEmptyWithoutOneWay(cx2, n11)) {
                                var diff: Int;
                                diff = n11 - n9;
                                var dx: Int;
                                dx = cx2 - cx;
                                var absDiff: Int;
                                absDiff = (diff < 0 ? -diff : diff);
                                var absDx: Int;
                                absDx = (dx < 0 ? -dx : dx);
                                var flag28: Bool;
                                flag28 = absDiff > absDx;
                                if (flag28) {
                                    n35 = n9;
                                    n36 = cx;
                                    n37 = n11;
                                    n38 = cx2;
                                }
                                if (n37 < n35) {
                                    var n43: Int;
                                    n43 = n35;
                                    n35 = n37;
                                    n37 = n43;
                                    var n44: Int;
                                    n44 = n36;
                                    n36 = n38;
                                    n38 = n44;
                                }
                                var diff2: Int;
                                diff2 = n37 - n35;
                                var diff3: Int;
                                diff3 = n38 - n36;
                                var absDiff3: Int;
                                var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                absDiff3 = Math.floor(absDiff2);
                                var n49: Int;
                                n49 = Math.floor(diff2 / 2.0);
                                var n50: Int;
                                n50 = n36;
                                var n51: Int;
                                n51 = (n36 < n38 ? 1 : -1);
                                var flag29: Bool;
                                flag29 = true;
                                if (flag28) {
                                    var n52: Int;
                                    n52 = n37 + 1;
                                    for (i3 in n35...n52) {
                                        var isPositionEmptyWithoutOneWay2: Bool;
                                        isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n50, i3);
                                        if (!isPositionEmptyWithoutOneWay2) {
                                            flag29 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n49 - absDiff3;
                                        n49 = diff;
                                        if (diff < 0) {
                                            n50 += n51;
                                            n49 += diff2;
                                        }
                                    }
                                } else {
                                    var n54: Int;
                                    n54 = n37 + 1;
                                    for (i4 in n35...n54) {
                                        var isPositionEmptyWithoutOneWay2: Bool;
                                        isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n50);
                                        if (!isPositionEmptyWithoutOneWay2) {
                                            flag29 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n49 - absDiff3;
                                        n49 = diff;
                                        if (diff < 0) {
                                            n50 += n51;
                                            n49 += diff2;
                                        }
                                    }
                                }
                                flag18 = flag29;
                            } else {
                                flag18 = false;
                            }
                        }
                    }
                } else {
                    flag18 = false;
                }
                if (flag18) {
                    this.push(e2);
                    var ownerCd: tool.Cooldown;
                    ownerCd = this.owner.cd;
                    var n56: Int;
                    n56 = 1505755136 | (e2.__uid & 2097151);
                    var value84: Float;
                    value84 = 0.6 * this.owner.cd.baseFps;
                    var exists: Bool;
                    exists = ownerCd.fastCheck.exists(n56);
                    var exists2: Bool;
                    if (exists) {
                        exists2 = true;
                    } else {
                        var ffloor: Float;
                        ffloor = Math.ffloor(value84 * 1000.0);
                        var frames: Float;
                        frames = ffloor / 1000.0;
                        var get2: Dynamic;
                        get2 = ownerCd.fastCheck.get(n56);
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = get2;
                        if (toolCdInst == null || !(frames < toolCdInst.frames) || !false) {
                            if (frames <= 0.0 && toolCdInst != null) {
                                if (toolCdInst != null) {
                                    var cdList: Array<tool.Cooldown.ToolCdInst>;
                                    cdList = cast ownerCd.cdList;
                                    ownerCd.cdList.remove(toolCdInst);
                                    toolCdInst.frames = 0.0;
                                    ownerCd.fastCheck.remove(toolCdInst.k);
                                }
                            } else {
                                if (toolCdInst != null) {
                                    toolCdInst.frames = frames;
                                } else {
                                    var cdInst: tool.Cooldown.ToolCdInst;
                                    cdInst = new tool.Cooldown.ToolCdInst(n56, frames);
                                    ownerCd.fastCheck.set(n56, cdInst);
                                    ownerCd.cdList.push(cdInst);
                                }
                            }
                        }
                        exists2 = false;
                    }
                    if (!exists2) {
                        a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                        tool.atk.AttackUtils.hit(a, e2);
                        if (!Std.is(e2, en.inter.BreakableProp)) {
                            var lAudio: LevelAudio;
                            lAudio = this.owner._level.lAudio;
                            lAudio.playEventOn(hxd.Res.sfx.weapon.weapon_shovel_hit, this.owner, 0.4, null, null);
                            var owner11: en.Hero;
                            owner11 = this.owner;
                            var owner12: en.Hero;
                            owner12 = this.owner;
                            var fx2: Fx;
                            fx2 = this.owner._level.fx;
                            var cx25: Float;
                            cx25 = owner11.cx;
                            var value85: Float;
                            value85 = cx25 + owner11.xr;
                            var cy35: Float;
                            cy35 = owner12.cy;
                            var value86: Float;
                            value86 = cy35 + owner12.yr;
                            var value87: Float;
                            value87 = owner12.hei * 0.5;
                            fx2.hitLines(value85 * 24.0, value86 * 24.0 - value87, this.owner.dir, 8283087, null);
                            var diminishingFactor: Float;
                            diminishingFactor = e2.getDiminishingFactor(45, 3, 10, null);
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
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                infosFlagsProps = this.owner._level.map.infos.flagsProps;
                if (genBit != null) {
                    flag33 = infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0;
                } else {
                    if (lootBit != null) {
                        flag33 = infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0;
                    } else {
                        if (n57 != null) {
                            flag33 = infosFlagsProps.gameplayFlags & 1 << cast(n57, Int) != 0;
                        } else {
                            if (metaBit != null) {
                                flag33 = infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0;
                            } else {
                                flag33 = visualBit == null || infosFlagsProps.visualFlags & 1 << cast(visualBit, Int) != 0;
                            }
                        }
                    }
                }
            } else {
                flag33 = false;
            }
            if (flag33) {
                for (entity in this.owner._level.listCurrentQuadElements) {
                    var frontArea3: tool.Area;
                    frontArea3 = this.frontArea;
                    var flag34: Bool;
                    if (entity.life > 0 && !entity.destroyed) {
                        if (entity.useRectHitbox) {
                            if (frontArea3.isCircle) {
                                var value88: Float;
                                if (frontArea3.relativeTo == null) {
                                    value88 = frontArea3.x;
                                } else {
                                    var relativeTo45: Entity;
                                    relativeTo45 = frontArea3.relativeTo;
                                    var cx27: Float;
                                    cx27 = relativeTo45.cx;
                                    var value89: Float;
                                    value89 = (cx27 + relativeTo45.xr) * 24.0;
                                    value88 = value89 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                var entityCx2: Float;
                                entityCx2 = entity.cx;
                                var value90: Float;
                                value90 = (entityCx2 + entity.xr) * 24.0;
                                var diff: Float;
                                diff = value90 - entity.radius;
                                var flag35: Bool;
                                if (value88 >= diff - frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value92: Float;
                                    if (frontArea3.relativeTo == null) {
                                        value92 = frontArea3.x;
                                    } else {
                                        var relativeTo46: Entity;
                                        relativeTo46 = frontArea3.relativeTo;
                                        var cx29: Float;
                                        cx29 = relativeTo46.cx;
                                        var value93: Float;
                                        value93 = (cx29 + relativeTo46.xr) * 24.0;
                                        value92 = value93 + frontArea3.x * frontArea3.relativeTo.dir;
                                    }
                                    var entityCx4: Float;
                                    entityCx4 = entity.cx;
                                    var value94: Float;
                                    value94 = (entityCx4 + entity.xr) * 24.0;
                                    var value95: Float;
                                    value95 = value94 + entity.radius;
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
                                            var relativeTo49: Entity;
                                            relativeTo49 = frontArea3.relativeTo;
                                            var cy37: Float;
                                            cy37 = relativeTo49.cy;
                                            var value97: Float;
                                            value97 = (cy37 + relativeTo49.yr) * 24.0;
                                            value96 = value97 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo51: Entity;
                                            relativeTo51 = frontArea3.relativeTo;
                                            var cy39: Float;
                                            cy39 = relativeTo51.cy;
                                            var value98: Float;
                                            value98 = (cy39 + relativeTo51.yr) * 24.0;
                                            value96 = value98 - relativeTo51.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy2: Float;
                                    entityCy2 = entity.cy;
                                    var value99: Float;
                                    value99 = (entityCy2 + entity.yr) * 24.0;
                                    var value100: Float;
                                    value100 = value99 - entity.hei * 0.5;
                                    var value101: Float;
                                    value101 = value100 - entity.hei * 0.5;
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
                                            var relativeTo53: Entity;
                                            relativeTo53 = frontArea3.relativeTo;
                                            var cy41: Float;
                                            cy41 = relativeTo53.cy;
                                            var value103: Float;
                                            value103 = (cy41 + relativeTo53.yr) * 24.0;
                                            value102 = value103 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo55: Entity;
                                            relativeTo55 = frontArea3.relativeTo;
                                            var cy43: Float;
                                            cy43 = relativeTo55.cy;
                                            var value104: Float;
                                            value104 = (cy43 + relativeTo55.yr) * 24.0;
                                            value102 = value104 - relativeTo55.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy4: Float;
                                    entityCy4 = entity.cy;
                                    var value105: Float;
                                    value105 = (entityCy4 + entity.yr) * 24.0;
                                    var value106: Float;
                                    value106 = value105 - entity.hei * 0.5;
                                    var value107: Float;
                                    value107 = value106 + entity.hei * 0.5;
                                    flag34 = value102 < value107 + frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag34 = false;
                                }
                            } else {
                                var value108: Float;
                                if (frontArea3.relativeTo == null) {
                                    value108 = frontArea3.x;
                                } else {
                                    var relativeTo56: Entity;
                                    relativeTo56 = frontArea3.relativeTo;
                                    var cx31: Float;
                                    cx31 = relativeTo56.cx;
                                    var value109: Float;
                                    value109 = (cx31 + relativeTo56.xr) * 24.0;
                                    value108 = value109 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                var entityCx6: Float;
                                entityCx6 = entity.cx;
                                var value110: Float;
                                value110 = (entityCx6 + entity.xr) * 24.0;
                                var diff: Float;
                                diff = value110 - entity.radius;
                                var flag37: Bool;
                                if (value108 >= diff - frontArea3.widPx * 0.5) {
                                    var value112: Float;
                                    if (frontArea3.relativeTo == null) {
                                        value112 = frontArea3.x;
                                    } else {
                                        var relativeTo58: Entity;
                                        relativeTo58 = frontArea3.relativeTo;
                                        var cx33: Float;
                                        cx33 = relativeTo58.cx;
                                        var value113: Float;
                                        value113 = (cx33 + relativeTo58.xr) * 24.0;
                                        value112 = value113 + frontArea3.x * frontArea3.relativeTo.dir;
                                    }
                                    var entityCx8: Float;
                                    entityCx8 = entity.cx;
                                    var value114: Float;
                                    value114 = (entityCx8 + entity.xr) * 24.0;
                                    var value115: Float;
                                    value115 = value114 + entity.radius;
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
                                            var relativeTo61: Entity;
                                            relativeTo61 = frontArea3.relativeTo;
                                            var cy45: Float;
                                            cy45 = relativeTo61.cy;
                                            var value117: Float;
                                            value117 = (cy45 + relativeTo61.yr) * 24.0;
                                            value116 = value117 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo63: Entity;
                                            relativeTo63 = frontArea3.relativeTo;
                                            var cy47: Float;
                                            cy47 = relativeTo63.cy;
                                            var value118: Float;
                                            value118 = (cy47 + relativeTo63.yr) * 24.0;
                                            value116 = value118 - relativeTo63.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy6: Float;
                                    entityCy6 = entity.cy;
                                    var value119: Float;
                                    value119 = (entityCy6 + entity.yr) * 24.0;
                                    var value120: Float;
                                    value120 = value119 - entity.hei * 0.5;
                                    var value121: Float;
                                    value121 = value120 - entity.hei * 0.5;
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
                                            var relativeTo65: Entity;
                                            relativeTo65 = frontArea3.relativeTo;
                                            var cy49: Float;
                                            cy49 = relativeTo65.cy;
                                            var value123: Float;
                                            value123 = (cy49 + relativeTo65.yr) * 24.0;
                                            value122 = value123 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo67: Entity;
                                            relativeTo67 = frontArea3.relativeTo;
                                            var cy51: Float;
                                            cy51 = relativeTo67.cy;
                                            var value124: Float;
                                            value124 = (cy51 + relativeTo67.yr) * 24.0;
                                            value122 = value124 - relativeTo67.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy8: Float;
                                    entityCy8 = entity.cy;
                                    var value125: Float;
                                    value125 = (entityCy8 + entity.yr) * 24.0;
                                    var value126: Float;
                                    value126 = value125 - entity.hei * 0.5;
                                    var value127: Float;
                                    value127 = value126 + entity.hei * 0.5;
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
                                    var relativeTo68: Entity;
                                    relativeTo68 = frontArea3.relativeTo;
                                    var cx35: Float;
                                    cx35 = relativeTo68.cx;
                                    var value129: Float;
                                    value129 = cx35 + relativeTo68.xr;
                                    value128 = value129 * 24.0 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                var value130: Float;
                                if (frontArea3.relativeTo == null) {
                                    value130 = frontArea3.y;
                                } else {
                                    if (frontArea3.relativeTo.affects[0].length > 0) {
                                        var relativeTo71: Entity;
                                        relativeTo71 = frontArea3.relativeTo;
                                        var cy53: Float;
                                        cy53 = relativeTo71.cy;
                                        var value131: Float;
                                        value131 = cy53 + relativeTo71.yr;
                                        value130 = value131 * 24.0 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                    } else {
                                        var relativeTo73: Entity;
                                        relativeTo73 = frontArea3.relativeTo;
                                        var cy55: Float;
                                        cy55 = relativeTo73.cy;
                                        var value132: Float;
                                        value132 = cy55 + relativeTo73.yr;
                                        value130 = value132 * 24.0 - relativeTo73.hei * 0.5 + frontArea3.y;
                                    }
                                }
                                var entityCx10: Float;
                                entityCx10 = entity.cx;
                                var value133: Float;
                                value133 = (entityCx10 + entity.xr) * 24.0;
                                var entityCy10: Float;
                                entityCy10 = entity.cy;
                                var value134: Float;
                                value134 = (entityCy10 + entity.yr) * 24.0;
                                var value135: Float;
                                value135 = value134 - entity.hei * 0.5;
                                var value136: Float;
                                value136 = frontArea3.widPx / 24.0 * 24.0 * 0.5;
                                var value137: Float;
                                value137 = value136 + entity.radius;
                                var wid: Float;
                                wid = frontArea3.widPx / 24.0;
                                flag34 = (value128 - value133) * (value128 - value133) + (value130 - value135) * (value130 - value135) <= value137 * (wid * 24.0 * 0.5 + entity.radius);
                            } else {
                                var value139: Float;
                                if (frontArea3.relativeTo == null) {
                                    value139 = frontArea3.x;
                                } else {
                                    var relativeTo74: Entity;
                                    relativeTo74 = frontArea3.relativeTo;
                                    var cx37: Float;
                                    cx37 = relativeTo74.cx;
                                    var value140: Float;
                                    value140 = cx37 + relativeTo74.xr;
                                    value139 = value140 * 24.0 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                var entityCx12: Float;
                                entityCx12 = entity.cx;
                                var value141: Float;
                                value141 = (entityCx12 + entity.xr) * 24.0;
                                var value142: Float;
                                value142 = value139 - frontArea3.widPx * 0.5;
                                var flag39: Bool;
                                if (value141 >= value142 - entity.radius * 0.75) {
                                    var value143: Float;
                                    if (frontArea3.relativeTo == null) {
                                        value143 = frontArea3.x;
                                    } else {
                                        var relativeTo76: Entity;
                                        relativeTo76 = frontArea3.relativeTo;
                                        var cx39: Float;
                                        cx39 = relativeTo76.cx;
                                        var value144: Float;
                                        value144 = cx39 + relativeTo76.xr;
                                        value143 = value144 * 24.0 + frontArea3.x * frontArea3.relativeTo.dir;
                                    }
                                    var entityCx14: Float;
                                    entityCx14 = entity.cx;
                                    var value145: Float;
                                    value145 = entityCx14 + entity.xr;
                                    var value146: Float;
                                    value146 = value143 + frontArea3.widPx * 0.5;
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
                                            var relativeTo79: Entity;
                                            relativeTo79 = frontArea3.relativeTo;
                                            var cy57: Float;
                                            cy57 = relativeTo79.cy;
                                            var value148: Float;
                                            value148 = cy57 + relativeTo79.yr;
                                            value147 = value148 * 24.0 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo81: Entity;
                                            relativeTo81 = frontArea3.relativeTo;
                                            var cy59: Float;
                                            cy59 = relativeTo81.cy;
                                            var value149: Float;
                                            value149 = cy59 + relativeTo81.yr;
                                            value147 = value149 * 24.0 - relativeTo81.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy12: Float;
                                    entityCy12 = entity.cy;
                                    var value150: Float;
                                    value150 = (entityCy12 + entity.yr) * 24.0;
                                    var value151: Float;
                                    value151 = value150 - entity.hei * 0.5;
                                    var value152: Float;
                                    value152 = value147 - frontArea3.heiPx * 0.5;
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
                                            var relativeTo83: Entity;
                                            relativeTo83 = frontArea3.relativeTo;
                                            var cy61: Float;
                                            cy61 = relativeTo83.cy;
                                            var value154: Float;
                                            value154 = cy61 + relativeTo83.yr;
                                            value153 = value154 * 24.0 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo85: Entity;
                                            relativeTo85 = frontArea3.relativeTo;
                                            var cy63: Float;
                                            cy63 = relativeTo85.cy;
                                            var value155: Float;
                                            value155 = cy63 + relativeTo85.yr;
                                            value153 = value155 * 24.0 - relativeTo85.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy14: Float;
                                    entityCy14 = entity.cy;
                                    var value156: Float;
                                    value156 = (entityCy14 + entity.yr) * 24.0;
                                    var value157: Float;
                                    value157 = value156 - entity.hei * 0.5;
                                    var value158: Float;
                                    value158 = value153 + frontArea3.heiPx * 0.5;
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
                this.dashMul = cast((cast Data.affix.byId.get("ChargedDash") : Rows.AffixRow).props.multiplier, Float);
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

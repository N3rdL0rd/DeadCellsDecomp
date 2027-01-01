// This file has been completely decompiled.
package tool.skill;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;

class OldMobSkill extends OldSkill {
    public var infos: Data.Mob_skill;
    public var areas: Array<tool.Area>;
    public var chargeArea: tool.Area;
    public var manual: Bool;
    public var canTriggerThroughWall: Bool;
    public var ignoreGlobalCD: Bool;
    public var allowSameSkillNearby: Bool;
    public var allowInAir: Bool;
    public var canCancelOtherSkills: Bool;
    public var announced: Bool;
    public var hasAnnounceFx: Bool;
    public var interruptIfCannotUseAnymore: Bool;
    public var index: Int;

    public dynamic function canUse(): Bool {
        return true;
    }

    public dynamic function canUseOn(e: Entity): Bool {
        return true;
    }

    public dynamic function getSameSkillLockDuration(chargeF: Float, cooldownF: Float): Float {
        return (chargeF + cooldownF) * 0.6;
    }

    public var applyOnTouchOtherMobsMethod: Bool;

    public dynamic function dynOnBeforePrepare(): Void {
    }

    public dynamic function dynNeedFacing(): Bool {
        return true;
    }

    public dynamic function dynOnAnnounce(): Void {
    }

    public dynamic function dynOnChargingArea(area: tool.Area, ratio: Float): Void {
    }

    public dynamic function dynOnTouchEntity(e: Entity): Void {
    }

    public dynamic function dynOnTouchOtherMobs(e: Entity): Void {
    }

    public var interruptOnNoTarget: Bool;

    public function new(id: String, from: en.Mob) {
        this.interruptOnNoTarget = true;
        this.applyOnTouchOtherMobsMethod = false;
        this.interruptIfCannotUseAnymore = false;
        this.hasAnnounceFx = true;
        this.announced = false;
        this.canCancelOtherSkills = false;
        this.allowInAir = false;
        this.allowSameSkillNearby = false;
        this.ignoreGlobalCD = false;
        this.canTriggerThroughWall = false;
        this.manual = false;
        this.areas = ([] : Array<tool.Area>);
        super(id, from, null);
        this.owner = from;
        this.index = 0;
        while (true) {
            var index: Int = this.index;
            if (from._infos == null) {
                from._infos = Data.mob.byId.get(from.type);
            }
            if (index >= from._infos.skill.length) {
                break;
            }
            if (from._infos == null) {
                from._infos = Data.mob.byId.get(from.type);
            }
            if (from._infos.skill[this.index].id == id) {
                break;
            }
            this.index++;
        }
    }

    public function _canUse(): Bool {
        return this.canUse();
    }

    public function _canUseOn(e: Entity): Bool {
        return this.canUseOn(e);
    }

    public function initWithInfo(inf: Data.Mob_skill): Void {
        this.infos = inf;
    }

    public override function useMobSkillInfos(inf: Data.Mob_skill, speedMul: Float): Void {
        super.useMobSkillInfos(inf, speedMul);
        this.allowSameSkillNearby = inf.allowSameSkillNearby;
        this.ignoreGlobalCD = inf.ignoreGlobalCD;
        this.allowInAir = inf.allowInAir;
        var propsCanCancelOtherSkills: Null<Bool> = inf.props.canCancelOtherSkills;
        this.canCancelOtherSkills = cast(propsCanCancelOtherSkills, Bool);
        this.hasAnnounceFx = !inf.disableAnnounceFx;
        this.manual = inf.manual;
        if (inf.props.canTriggerThroughWall != null) {
            var propsCanTriggerThroughWall: Null<Bool> = inf.props.canTriggerThroughWall;
            this.canTriggerThroughWall = cast(propsCanTriggerThroughWall, Bool);
        }
        super.useSoundsFromMob(inf);
    }

    public function addFrontCircle(radiusCase: Float, symetrical: Null<Bool> = true, distCase: Null<Float> = 0.0): Void {
        var r: Float = radiusCase * 24.0;
        var dist: Float = cast(distCase, Float) * 24.0;
        var a: tool.Area = new tool.Area(r, null);
        a.setRelativePos(this.owner, r + dist, 0.0);
        this.areas.push(a);
        if (cast(symetrical, Bool)) {
            a = new tool.Area(r, null);
            a.setRelativePos(this.owner, -r - dist, 0.0);
            this.areas.push(a);
        }
    }

    public function addSurroundingCircle(radiusCase: Float, rx: Float = 0.0, ry: Float = 0.0): Void {
        var a: tool.Area = new tool.Area(radiusCase * 24.0, null);
        a.setRelativePos(this.owner, rx, ry);
        this.areas.push(a);
    }

    public function addFrontRect(widCase: Float, heiCase: Float, distCase: Null<Float> = 0.0, heightDistCase: Null<Float> = 0.0, symetrical: Null<Bool> = false): Void {
        var w: Float = widCase * 24.0;
        var h: Float = heiCase * 24.0;
        var dist: Float = cast(distCase, Float) * 24.0;
        var heightDist: Float = cast(heightDistCase, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos(this.owner, w * 0.5 + dist, heightDist);
        this.areas.push(a);
        if (cast(symetrical, Bool)) {
            a = new tool.Area(w, h);
            a.setRelativePos(this.owner, -w * 0.5 - dist, heightDist);
            this.areas.push(a);
        }
    }

    public function addAboveRect(widCase: Float, heiCase: Float, distCase: Null<Float> = 0.0, symetrical: Null<Bool> = false): Void {
        var w: Float = widCase * 24.0;
        var h: Float = heiCase * 24.0;
        var dist: Float = cast(distCase, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos(this.owner, 0.0, -h * 0.5 + dist);
        this.areas.push(a);
        if (cast(symetrical, Bool)) {
            a = new tool.Area(w, h);
            a.setRelativePos(this.owner, 0.0, h * 0.5 - dist);
            this.areas.push(a);
        }
    }

    public function addBelowRect(widCase: Float, heiCase: Float, distCaseX: Null<Float> = 0.0, distCaseY: Null<Float> = 0.0, symetrical: Null<Bool> = false): Void {
        var w: Float = widCase * 24.0;
        var h: Float = heiCase * 24.0;
        var distY: Float = cast(distCaseY, Float) * 24.0;
        var distX: Float = cast(distCaseX, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos(this.owner, distX, h * 0.5 + distY);
        this.areas.push(a);
        if (cast(symetrical, Bool)) {
            a = new tool.Area(w, h);
            a.setRelativePos(this.owner, distX, -h * 0.5 - distY);
            this.areas.push(a);
        }
    }

    public function removeAllAreas(): Void {
        this.areas = ([] : Array<tool.Area>);
    }

    public function getArea(index: Int): tool.Area {
        return this.areas[index];
    }

    public function getTouchingAreaFor(e: Entity): tool.Area {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        var flag: Bool;
        if (this.owner != null) {
            var owner3: Entity = this.owner;
            flag = !(owner3.life > 0 && !owner3.destroyed);
        } else {
            flag = true;
        }
        if (flag || e == null || e.life <= 0 || e.destroyed) {
            return null;
        }
        var flag2: Bool;
        if (!this.canTriggerThroughWall) {
            var owner4: Entity = this.owner;
            var hasColl: Bool;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                hasColl = false;
            } else {
                var levelMap: LevelMap = (owner4._level == null ? null : owner4._level.map);
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            }
            var flag3: Bool;
            if (hasColl) {
                flag3 = owner4.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || owner4.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var ownerCx: Int = Std.int((owner4.cx + owner4.xr) * 24.0 / 24.0);
                var ownerCenterCy: Int = Std.int(((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5) / 24.0);
                var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (pickLimit != null) {
                    var n5: Int = ownerCx;
                    var n6: Int = ownerCenterCy;
                    var n7: Int = eCx;
                    var n8: Int = eCenterCy;
                    var levelMap2: LevelMap = (owner4._level == null ? null : owner4._level.map);
                    var levelMap3: LevelMap;
                    var flag4: Bool;
                    if ((ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) && (!(levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0))) {
                        flag4 = true;
                    } else {
                        if (pickFlag) {
                            if (owner4._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = owner4._level.map;
                            }
                            if ((ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) && (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0)) {
                                if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                                    flag4 = ({ var probeY: Int = ownerCenterCy - 1; ownerCx >= 0 && ownerCx < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[ownerCx + probeY * levelMap3.wid] & 512 != 0; });
                                } else {
                                    flag4 = true;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    }
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap4: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var pickLimit2: Int = cast(pickLimit, Int);
                        var cellIdx: Int = ownerCx + ownerCenterCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                            flag5 = fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0;
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap5: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var levelMap6: LevelMap;
                        var flag7: Bool;
                        if ((eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) && (!(levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0))) {
                            flag7 = true;
                        } else {
                            if (pickFlag) {
                                if (owner4._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = owner4._level.map;
                                }
                                if ((eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) && (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0)) {
                                    if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                        flag7 = ({ var probeY: Int = eCenterCy - 1; eCx >= 0 && eCx < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[eCx + probeY * levelMap6.wid] & 512 != 0; });
                                    } else {
                                        flag7 = true;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap7: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var pickLimit3: Int = cast(pickLimit, Int);
                            var cellIdx: Int = eCx + eCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                flag8 = fastSpot2 != null
                                    && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0;
                            }
                        } else {
                            flag8 = true;
                        }
                        flag6 = !flag8;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        flag3 = false;
                    } else {
                        var diff: Int = eCenterCy - ownerCenterCy;
                        var diff2: Int = eCx - ownerCx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag9: Bool = absDiff > absDiff2;
                        if (flag9) {
                            n5 = ownerCenterCy;
                            n6 = ownerCx;
                            n7 = eCenterCy;
                            n8 = eCx;
                        }
                        if (n7 < n5) {
                            var n15: Int = n5;
                            n5 = n7;
                            n7 = n15;
                            var n16: Int = n6;
                            n6 = n8;
                            n8 = n16;
                        }
                        var diff3: Int = n7 - n5;
                        var diff4: Int = n8 - n6;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n21: Int = Math.floor(diff3 / 2.0);
                        var n22: Int = n6;
                        var n23: Int = (n6 < n8 ? 1 : -1);
                        var flag10: Bool = true;
                        if (flag9) {
                            var n24: Int = n7 + 1;
                            for (i in n5...n24) {
                                var levelMap8: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var levelMap9: LevelMap;
                                var collisions: Array<Int>;
                                var wid: Int;
                                var n25: Int;
                                var collision: Int;
                                var flag11: Bool;
                                if (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                    var flag12: Bool;
                                    if (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var wid2: Int = levelMap8.wid;
                                        flag12 = levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0;
                                    } else {
                                        flag12 = true;
                                    }
                                    if (flag12) {
                                        var wid3: Int = levelMap8.wid;
                                        if (levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                            if (pickFlag) {
                                                if (owner4._level == null) {
                                                    levelMap9 = null;
                                                } else {
                                                    levelMap9 = owner4._level.map;
                                                }
                                                if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                    collisions = cast levelMap9.collisions;
                                                    wid = levelMap9.wid;
                                                    n25 = n22 + i * wid;
                                                    collision = collisions[n25];
                                                    if (collision & 8 != 0) {
                                                        if (levelMap9.hasColl(n22, i + 1)) {
                                                            flag11 = ({ var probeY: Int = i - 1; n22 >= 0 && n22 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n22 + probeY * levelMap9.wid] & 512 != 0; });
                                                        } else {
                                                            flag11 = true;
                                                        }
                                                    } else {
                                                        flag11 = false;
                                                    }
                                                } else {
                                                    flag11 = false;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = true;
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                } else {
                                    if (pickFlag) {
                                        if (owner4._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = owner4._level.map;
                                        }
                                        if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            collisions = cast levelMap9.collisions;
                                            wid = levelMap9.wid;
                                            n25 = n22 + i * wid;
                                            collision = collisions[n25];
                                            if (collision & 8 != 0) {
                                                if (levelMap9.hasColl(n22, i + 1)) {
                                                    flag11 = ({ var probeY: Int = i - 1; n22 >= 0 && n22 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n22 + probeY * levelMap9.wid] & 512 != 0; });
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                }
                                var flag13: Bool;
                                if (!flag11) {
                                    var levelMap10: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var pickLimit4: Int = cast(pickLimit, Int);
                                    var wid4: Int = levelMap10.wid;
                                    var cellIdx: Int = n22 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags> = cast levelMap10.fastSpots;
                                        var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                        flag13 = fastSpot3 != null
                                            && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag10 = false;
                                    break;
                                }
                                var diff: Int = n21 - absDiff4;
                                n21 = diff;
                                if (diff < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        } else {
                            var n28: Int = n7 + 1;
                            for (i2 in n5...n28) {
                                var levelMap11: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var levelMap12: LevelMap;
                                var collisions2: Array<Int>;
                                var wid8: Int;
                                var n29: Int;
                                var collision2: Int;
                                var flag14: Bool;
                                if (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) {
                                    var flag15: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) {
                                        var wid5: Int = levelMap11.wid;
                                        flag15 = levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0;
                                    } else {
                                        flag15 = true;
                                    }
                                    if (flag15) {
                                        var wid6: Int = levelMap11.wid;
                                        if (levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                            if (pickFlag) {
                                                if (owner4._level == null) {
                                                    levelMap12 = null;
                                                } else {
                                                    levelMap12 = owner4._level.map;
                                                }
                                                if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                                    collisions2 = cast levelMap12.collisions;
                                                    wid8 = levelMap12.wid;
                                                    n29 = i2 + n22 * wid8;
                                                    collision2 = collisions2[n29];
                                                    if (collision2 & 8 != 0) {
                                                        if (levelMap12.hasColl(i2, n22 + 1)) {
                                                            flag14 = ({ var probeY: Int = n22 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                        } else {
                                                            flag14 = true;
                                                        }
                                                    } else {
                                                        flag14 = false;
                                                    }
                                                } else {
                                                    flag14 = false;
                                                }
                                            } else {
                                                flag14 = false;
                                            }
                                        } else {
                                            flag14 = true;
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                } else {
                                    if (pickFlag) {
                                        if (owner4._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = owner4._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                            collisions2 = cast levelMap12.collisions;
                                            wid8 = levelMap12.wid;
                                            n29 = i2 + n22 * wid8;
                                            collision2 = collisions2[n29];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n22 + 1)) {
                                                    flag14 = ({ var probeY: Int = n22 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                } else {
                                                    flag14 = true;
                                                }
                                            } else {
                                                flag14 = false;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = false;
                                    }
                                }
                                var flag16: Bool;
                                if (!flag14) {
                                    var levelMap13: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var pickLimit5: Int = cast(pickLimit, Int);
                                    var wid7: Int = levelMap13.wid;
                                    var cellIdx: Int = i2 + n22 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag16 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags> = cast levelMap13.fastSpots;
                                        var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                        flag16 = fastSpot4 != null
                                            && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0;
                                    }
                                } else {
                                    flag16 = true;
                                }
                                if (!flag16) {
                                    flag10 = false;
                                    break;
                                }
                                var diff: Int = n21 - absDiff4;
                                n21 = diff;
                                if (diff < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        }
                        flag3 = flag10;
                    }
                } else {
                    var n32: Int = ownerCx;
                    var n33: Int = ownerCenterCy;
                    var n34: Int = eCx;
                    var n35: Int = eCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
                    if (isPositionEmptyWithoutOneWay(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy)) {
                        var diff: Int = eCenterCy - ownerCenterCy;
                        var diff2: Int = eCx - ownerCx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag17: Bool = absDiff > absDiff2;
                        if (flag17) {
                            n32 = ownerCenterCy;
                            n33 = ownerCx;
                            n34 = eCenterCy;
                            n35 = eCx;
                        }
                        if (n34 < n32) {
                            var n40: Int = n32;
                            n32 = n34;
                            n34 = n40;
                            var n41: Int = n33;
                            n33 = n35;
                            n35 = n41;
                        }
                        var diff3: Int = n34 - n32;
                        var diff4: Int = n35 - n33;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n46: Int = Math.floor(diff3 / 2.0);
                        var n47: Int = n33;
                        var n48: Int = (n33 < n35 ? 1 : -1);
                        var flag18: Bool = true;
                        if (flag17) {
                            var n49: Int = n34 + 1;
                            for (i3 in n32...n49) {
                                var isPositionEmptyWithoutOneWay2: Bool = isPositionEmptyWithoutOneWay(n47, i3);
                                if (!isPositionEmptyWithoutOneWay2) {
                                    flag18 = false;
                                    break;
                                }
                                var diff: Int = n46 - absDiff4;
                                n46 = diff;
                                if (diff < 0) {
                                    n47 += n48;
                                    n46 += diff3;
                                }
                            }
                        } else {
                            var n51: Int = n34 + 1;
                            for (i4 in n32...n51) {
                                var isPositionEmptyWithoutOneWay2: Bool = isPositionEmptyWithoutOneWay(i4, n47);
                                if (!isPositionEmptyWithoutOneWay2) {
                                    flag18 = false;
                                    break;
                                }
                                var diff: Int = n46 - absDiff4;
                                n46 = diff;
                                if (diff < 0) {
                                    n47 += n48;
                                    n46 += diff3;
                                }
                            }
                        }
                        flag3 = flag18;
                    } else {
                        flag3 = false;
                    }
                }
            }
            flag2 = !flag3;
        } else {
            flag2 = false;
        }
        if (flag2) {
            return null;
        }
        for (a in this.areas) {
            var flag21: Bool;
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (a.isCircle) {
                        var value: Float;
                        if (a.relativeTo == null) {
                            value = a.x;
                        } else {
                            var aRelativeTo: Entity = a.relativeTo;
                            var cx2: Int = aRelativeTo.cx;
                            var cx3: Float = aRelativeTo.cx;
                            var xr2: Float = aRelativeTo.xr;
                            var value2: Float = (cx3 + aRelativeTo.xr) * 24.0;
                            var aRelativeTo2: Entity = a.relativeTo;
                            value = value2 + a.x * a.relativeTo.dir;
                        }
                        var eCx2: Int = e.cx;
                        var eCx3: Float = e.cx;
                        var eXr: Float = e.xr;
                        var value3: Float = (eCx3 + e.xr) * 24.0;
                        var eRadius: Float = e.radius;
                        var diff: Float = value3 - e.radius;
                        var aWidPx: Float = a.widPx;
                        var flag22: Bool;
                        if (value >= diff - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value5: Float;
                            if (a.relativeTo == null) {
                                value5 = a.x;
                            } else {
                                var aRelativeTo3: Entity = a.relativeTo;
                                var cx4: Int = aRelativeTo3.cx;
                                var cx5: Float = aRelativeTo3.cx;
                                var xr3: Float = aRelativeTo3.xr;
                                var value6: Float = (cx5 + aRelativeTo3.xr) * 24.0;
                                var aRelativeTo4: Entity = a.relativeTo;
                                value5 = value6 + a.x * a.relativeTo.dir;
                            }
                            var eCx4: Int = e.cx;
                            var eCx5: Float = e.cx;
                            var eXr2: Float = e.xr;
                            var value7: Float = (eCx5 + e.xr) * 24.0;
                            var eRadius2: Float = e.radius;
                            var value8: Float = value7 + e.radius;
                            var aWidPx2: Float = a.widPx;
                            flag22 = value5 < value8 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag22 = false;
                        }
                        var flag23: Bool;
                        if (flag22) {
                            var value9: Float;
                            if (a.relativeTo == null) {
                                value9 = a.y;
                            } else {
                                var aRelativeTo5: Entity = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo6: Entity = a.relativeTo;
                                    var cy2: Int = aRelativeTo6.cy;
                                    var cy3: Float = aRelativeTo6.cy;
                                    var yr2: Float = aRelativeTo6.yr;
                                    var value10: Float = (cy3 + aRelativeTo6.yr) * 24.0;
                                    var aRelativeTo7: Entity = a.relativeTo;
                                    value9 = value10 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo8: Entity = a.relativeTo;
                                    var cy4: Int = aRelativeTo8.cy;
                                    var cy5: Float = aRelativeTo8.cy;
                                    var yr3: Float = aRelativeTo8.yr;
                                    var value11: Float = (cy5 + aRelativeTo8.yr) * 24.0;
                                    var hei2: Float = aRelativeTo8.hei;
                                    value9 = value11 - aRelativeTo8.hei * 0.5 + a.y;
                                }
                            }
                            var eCy2: Int = e.cy;
                            var eCy3: Float = e.cy;
                            var eYr: Float = e.yr;
                            var value12: Float = (eCy3 + e.yr) * 24.0;
                            var eHei: Float = e.hei;
                            var value13: Float = value12 - e.hei * 0.5;
                            var eHei2: Float = e.hei;
                            var value14: Float = value13 - e.hei * 0.5;
                            var aWidPx3: Float = a.widPx;
                            flag23 = value9 >= value14 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag23 = false;
                        }
                        if (flag23) {
                            var value15: Float;
                            if (a.relativeTo == null) {
                                value15 = a.y;
                            } else {
                                var aRelativeTo9: Entity = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo10: Entity = a.relativeTo;
                                    var cy6: Int = aRelativeTo10.cy;
                                    var cy7: Float = aRelativeTo10.cy;
                                    var yr4: Float = aRelativeTo10.yr;
                                    var value16: Float = (cy7 + aRelativeTo10.yr) * 24.0;
                                    var aRelativeTo11: Entity = a.relativeTo;
                                    value15 = value16 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo12: Entity = a.relativeTo;
                                    var cy8: Int = aRelativeTo12.cy;
                                    var cy9: Float = aRelativeTo12.cy;
                                    var yr5: Float = aRelativeTo12.yr;
                                    var value17: Float = (cy9 + aRelativeTo12.yr) * 24.0;
                                    var hei3: Float = aRelativeTo12.hei;
                                    value15 = value17 - aRelativeTo12.hei * 0.5 + a.y;
                                }
                            }
                            var eCy4: Int = e.cy;
                            var eCy5: Float = e.cy;
                            var eYr2: Float = e.yr;
                            var value18: Float = (eCy5 + e.yr) * 24.0;
                            var eHei3: Float = e.hei;
                            var value19: Float = value18 - e.hei * 0.5;
                            var eHei4: Float = e.hei;
                            var value20: Float = value19 + e.hei * 0.5;
                            var aWidPx4: Float = a.widPx;
                            flag21 = value15 < value20 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag21 = false;
                        }
                    } else {
                        var value21: Float;
                        if (a.relativeTo == null) {
                            value21 = a.x;
                        } else {
                            var aRelativeTo13: Entity = a.relativeTo;
                            var cx6: Int = aRelativeTo13.cx;
                            var cx7: Float = aRelativeTo13.cx;
                            var xr4: Float = aRelativeTo13.xr;
                            var value22: Float = (cx7 + aRelativeTo13.xr) * 24.0;
                            var aRelativeTo14: Entity = a.relativeTo;
                            value21 = value22 + a.x * a.relativeTo.dir;
                        }
                        var eCx6: Int = e.cx;
                        var eCx7: Float = e.cx;
                        var eXr3: Float = e.xr;
                        var value23: Float = (eCx7 + e.xr) * 24.0;
                        var eRadius3: Float = e.radius;
                        var diff: Float = value23 - e.radius;
                        var aWidPx5: Float = a.widPx;
                        var flag24: Bool;
                        if (value21 >= diff - a.widPx * 0.5) {
                            var value25: Float;
                            if (a.relativeTo == null) {
                                value25 = a.x;
                            } else {
                                var aRelativeTo15: Entity = a.relativeTo;
                                var cx8: Int = aRelativeTo15.cx;
                                var cx9: Float = aRelativeTo15.cx;
                                var xr5: Float = aRelativeTo15.xr;
                                var value26: Float = (cx9 + aRelativeTo15.xr) * 24.0;
                                var aRelativeTo16: Entity = a.relativeTo;
                                value25 = value26 + a.x * a.relativeTo.dir;
                            }
                            var eCx8: Int = e.cx;
                            var eCx9: Float = e.cx;
                            var eXr4: Float = e.xr;
                            var value27: Float = (eCx9 + e.xr) * 24.0;
                            var eRadius4: Float = e.radius;
                            var value28: Float = value27 + e.radius;
                            var aWidPx6: Float = a.widPx;
                            flag24 = value25 < value28 + a.widPx * 0.5;
                        } else {
                            flag24 = false;
                        }
                        var flag25: Bool;
                        if (flag24) {
                            var value29: Float;
                            if (a.relativeTo == null) {
                                value29 = a.y;
                            } else {
                                var aRelativeTo17: Entity = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo18: Entity = a.relativeTo;
                                    var cy10: Int = aRelativeTo18.cy;
                                    var cy11: Float = aRelativeTo18.cy;
                                    var yr6: Float = aRelativeTo18.yr;
                                    var value30: Float = (cy11 + aRelativeTo18.yr) * 24.0;
                                    var aRelativeTo19: Entity = a.relativeTo;
                                    value29 = value30 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo20: Entity = a.relativeTo;
                                    var cy12: Int = aRelativeTo20.cy;
                                    var cy13: Float = aRelativeTo20.cy;
                                    var yr7: Float = aRelativeTo20.yr;
                                    var value31: Float = (cy13 + aRelativeTo20.yr) * 24.0;
                                    var hei4: Float = aRelativeTo20.hei;
                                    value29 = value31 - aRelativeTo20.hei * 0.5 + a.y;
                                }
                            }
                            var eCy6: Int = e.cy;
                            var eCy7: Float = e.cy;
                            var eYr3: Float = e.yr;
                            var value32: Float = (eCy7 + e.yr) * 24.0;
                            var eHei5: Float = e.hei;
                            var value33: Float = value32 - e.hei * 0.5;
                            var eHei6: Float = e.hei;
                            var value34: Float = value33 - e.hei * 0.5;
                            var aHeiPx: Float = a.heiPx;
                            flag25 = value29 >= value34 - a.heiPx * 0.5;
                        } else {
                            flag25 = false;
                        }
                        if (flag25) {
                            var value35: Float;
                            if (a.relativeTo == null) {
                                value35 = a.y;
                            } else {
                                var aRelativeTo21: Entity = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo22: Entity = a.relativeTo;
                                    var cy14: Int = aRelativeTo22.cy;
                                    var cy15: Float = aRelativeTo22.cy;
                                    var yr8: Float = aRelativeTo22.yr;
                                    var value36: Float = (cy15 + aRelativeTo22.yr) * 24.0;
                                    var aRelativeTo23: Entity = a.relativeTo;
                                    value35 = value36 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo24: Entity = a.relativeTo;
                                    var cy16: Int = aRelativeTo24.cy;
                                    var cy17: Float = aRelativeTo24.cy;
                                    var yr9: Float = aRelativeTo24.yr;
                                    var value37: Float = (cy17 + aRelativeTo24.yr) * 24.0;
                                    var hei5: Float = aRelativeTo24.hei;
                                    value35 = value37 - aRelativeTo24.hei * 0.5 + a.y;
                                }
                            }
                            var eCy8: Int = e.cy;
                            var eCy9: Float = e.cy;
                            var eYr4: Float = e.yr;
                            var value38: Float = (eCy9 + e.yr) * 24.0;
                            var eHei7: Float = e.hei;
                            var value39: Float = value38 - e.hei * 0.5;
                            var eHei8: Float = e.hei;
                            var value40: Float = value39 + e.hei * 0.5;
                            var aHeiPx2: Float = a.heiPx;
                            flag21 = value35 < value40 + a.heiPx * 0.5;
                        } else {
                            flag21 = false;
                        }
                    }
                } else {
                    if (a.isCircle) {
                        var value41: Float;
                        if (a.relativeTo == null) {
                            value41 = a.x;
                        } else {
                            var aRelativeTo25: Entity = a.relativeTo;
                            var cx10: Int = aRelativeTo25.cx;
                            var cx11: Float = aRelativeTo25.cx;
                            var xr6: Float = aRelativeTo25.xr;
                            var value42: Float = cx11 + aRelativeTo25.xr;
                            var aRelativeTo26: Entity = a.relativeTo;
                            value41 = value42 * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var value43: Float;
                        if (a.relativeTo == null) {
                            value43 = a.y;
                        } else {
                            var aRelativeTo27: Entity = a.relativeTo;
                            if (a.relativeTo.affects[0].length > 0) {
                                var aRelativeTo28: Entity = a.relativeTo;
                                var cy18: Int = aRelativeTo28.cy;
                                var cy19: Float = aRelativeTo28.cy;
                                var yr10: Float = aRelativeTo28.yr;
                                var value44: Float = cy19 + aRelativeTo28.yr;
                                var aRelativeTo29: Entity = a.relativeTo;
                                value43 = value44 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                            } else {
                                var aRelativeTo30: Entity = a.relativeTo;
                                var cy20: Int = aRelativeTo30.cy;
                                var cy21: Float = aRelativeTo30.cy;
                                var yr11: Float = aRelativeTo30.yr;
                                var value45: Float = cy21 + aRelativeTo30.yr;
                                var hei6: Float = aRelativeTo30.hei;
                                value43 = value45 * 24.0 - aRelativeTo30.hei * 0.5 + a.y;
                            }
                        }
                        var eCx10: Int = e.cx;
                        var eCx11: Float = e.cx;
                        var eXr5: Float = e.xr;
                        var value46: Float = (eCx11 + e.xr) * 24.0;
                        var eCy10: Int = e.cy;
                        var eCy11: Float = e.cy;
                        var eYr5: Float = e.yr;
                        var value47: Float = (eCy11 + e.yr) * 24.0;
                        var eHei9: Float = e.hei;
                        var value48: Float = value47 - e.hei * 0.5;
                        var aWidPx7: Float = a.widPx;
                        var value49: Float = a.widPx / 24.0 * 24.0 * 0.5;
                        var eRadius5: Float = e.radius;
                        var value50: Float = value49 + e.radius;
                        var aWidPx8: Float = a.widPx;
                        var wid: Float = a.widPx / 24.0;
                        var eRadius6: Float = e.radius;
                        flag21 = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + e.radius);
                    } else {
                        var value52: Float;
                        if (a.relativeTo == null) {
                            value52 = a.x;
                        } else {
                            var aRelativeTo31: Entity = a.relativeTo;
                            var cx12: Int = aRelativeTo31.cx;
                            var cx13: Float = aRelativeTo31.cx;
                            var xr7: Float = aRelativeTo31.xr;
                            var value53: Float = cx13 + aRelativeTo31.xr;
                            var aRelativeTo32: Entity = a.relativeTo;
                            value52 = value53 * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var eCx12: Int = e.cx;
                        var eCx13: Float = e.cx;
                        var eXr6: Float = e.xr;
                        var value54: Float = (eCx13 + e.xr) * 24.0;
                        var aWidPx9: Float = a.widPx;
                        var value55: Float = value52 - a.widPx * 0.5;
                        var eRadius7: Float = e.radius;
                        var flag26: Bool;
                        if (value54 >= value55 - e.radius * 0.75) {
                            var value56: Float;
                            if (a.relativeTo == null) {
                                value56 = a.x;
                            } else {
                                var aRelativeTo33: Entity = a.relativeTo;
                                var cx14: Int = aRelativeTo33.cx;
                                var cx15: Float = aRelativeTo33.cx;
                                var xr8: Float = aRelativeTo33.xr;
                                var value57: Float = cx15 + aRelativeTo33.xr;
                                var aRelativeTo34: Entity = a.relativeTo;
                                value56 = value57 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var eCx14: Int = e.cx;
                            var eCx15: Float = e.cx;
                            var eXr7: Float = e.xr;
                            var value58: Float = eCx15 + e.xr;
                            var aWidPx10: Float = a.widPx;
                            var value59: Float = value56 + a.widPx * 0.5;
                            var eRadius8: Float = e.radius;
                            flag26 = value58 * 24.0 < value59 + e.radius * 0.75;
                        } else {
                            flag26 = false;
                        }
                        var flag27: Bool;
                        if (flag26) {
                            var value60: Float;
                            if (a.relativeTo == null) {
                                value60 = a.y;
                            } else {
                                var aRelativeTo35: Entity = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo36: Entity = a.relativeTo;
                                    var cy22: Int = aRelativeTo36.cy;
                                    var cy23: Float = aRelativeTo36.cy;
                                    var yr12: Float = aRelativeTo36.yr;
                                    var value61: Float = cy23 + aRelativeTo36.yr;
                                    var aRelativeTo37: Entity = a.relativeTo;
                                    value60 = value61 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo38: Entity = a.relativeTo;
                                    var cy24: Int = aRelativeTo38.cy;
                                    var cy25: Float = aRelativeTo38.cy;
                                    var yr13: Float = aRelativeTo38.yr;
                                    var value62: Float = cy25 + aRelativeTo38.yr;
                                    var hei7: Float = aRelativeTo38.hei;
                                    value60 = value62 * 24.0 - aRelativeTo38.hei * 0.5 + a.y;
                                }
                            }
                            var eCy12: Int = e.cy;
                            var eCy13: Float = e.cy;
                            var eYr6: Float = e.yr;
                            var value63: Float = (eCy13 + e.yr) * 24.0;
                            var eHei10: Float = e.hei;
                            var value64: Float = value63 - e.hei * 0.5;
                            var aHeiPx3: Float = a.heiPx;
                            var value65: Float = value60 - a.heiPx * 0.5;
                            var eRadius9: Float = e.radius;
                            flag27 = value64 >= value65 - e.radius * 0.75;
                        } else {
                            flag27 = false;
                        }
                        if (flag27) {
                            var value66: Float;
                            if (a.relativeTo == null) {
                                value66 = a.y;
                            } else {
                                var aRelativeTo39: Entity = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo40: Entity = a.relativeTo;
                                    var cy26: Int = aRelativeTo40.cy;
                                    var cy27: Float = aRelativeTo40.cy;
                                    var yr14: Float = aRelativeTo40.yr;
                                    var value67: Float = cy27 + aRelativeTo40.yr;
                                    var aRelativeTo41: Entity = a.relativeTo;
                                    value66 = value67 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo42: Entity = a.relativeTo;
                                    var cy28: Int = aRelativeTo42.cy;
                                    var cy29: Float = aRelativeTo42.cy;
                                    var yr15: Float = aRelativeTo42.yr;
                                    var value68: Float = cy29 + aRelativeTo42.yr;
                                    var hei8: Float = aRelativeTo42.hei;
                                    value66 = value68 * 24.0 - aRelativeTo42.hei * 0.5 + a.y;
                                }
                            }
                            var eCy14: Int = e.cy;
                            var eCy15: Float = e.cy;
                            var eYr7: Float = e.yr;
                            var value69: Float = (eCy15 + e.yr) * 24.0;
                            var eHei11: Float = e.hei;
                            var value70: Float = value69 - e.hei * 0.5;
                            var aHeiPx4: Float = a.heiPx;
                            var value71: Float = value66 + a.heiPx * 0.5;
                            var eRadius10: Float = e.radius;
                            flag21 = value70 < value71 + e.radius * 0.75;
                        } else {
                            flag21 = false;
                        }
                    }
                }
            } else {
                flag21 = false;
            }
            var flag28: Bool;
            if (flag21) {
                if (e.affects[48].length > 0 && !e.invisibilitySuspended()) {
                    var owner5: Entity = this.owner;
                    if (Std.is(this.owner, en.Mob)) {
                        var owner6: Entity = this.owner;
                        var owner2: en.Mob = (cast this.owner : en.Mob);
                        if (owner2._infos == null) {
                            var mobById: haxe.ds.StringMap<Dynamic> = Data.mob.byId;
                            var type: String;
                            type = owner2.type;
                            owner2._infos = mobById.get(owner2.type);
                        }
                        var infos: Data.Mob = owner2._infos;
                        flag28 = owner2._infos.genTags.has(Data.Mob_genTags.WorldBoss);
                    } else {
                        flag28 = false;
                    }
                } else {
                    flag28 = true;
                }
            } else {
                flag28 = false;
            }
            if (flag28) {
                return a;
            }
        }
        return null;
    }

    public override function prepare(d: Null<Int>): Bool {
        this.announced = false;
        return super.prepare(d);
    }

    public function prepareOnOwnerTarget(forceArea: Null<Bool> = false, data: Null<Int>): Bool {
        var flag: Bool;
        if ((cast this.owner : en.Mob) != null) {
            var owner2: en.Mob = (cast this.owner : en.Mob);
            flag = !(owner2.life > 0 && !owner2.destroyed);
        } else {
            flag = true;
        }
        if (flag || (cast this.owner : en.Mob).aTarget == null) {
            return false;
        }
        this.onBeforePrepare();
        if (this.canCancelOtherSkills && (cast this.owner : en.Mob).hasSkillCharging()) {
            (cast this.owner : en.Mob).interruptSkills();
        }
        if (!this.allowSameSkillNearby) {
            for (e in this.owner._team.asMobs) {
                var flag2: Bool;
                if (e != this.owner && e.type == (cast this.owner : en.Mob).type && e.life > 0) {
                    var owner3: Entity = this.owner;
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float = owner3.cx + owner3.xr - (e.cx + e.xr);
                        var ownerCenterY: Float = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        distSq = dx * dx + ownerCenterY * ownerCenterY;
                    }
                    flag2 = distSq <= 25.0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    for (a in (cast e.oldSkills : Array<OldSkill>)) {
                        if (a.id == this.id && !(0.0 < a.chargeF)) {
                            a.coolDownF = this.getSameSkillLockDuration(a.chargeMaxF, a.coolDownMaxF);
                        }
                    }
                }
            }
        }
        var owner4: en.Mob = (cast this.owner : en.Mob);
        if (owner4.delayedVolte != null) {
            owner4.onDelayedVolteCancel();
            owner4.delayedVolte = null;
        }
        this.chargeArea = this.getTouchingAreaFor((cast this.owner : en.Mob).aTarget);
        if (this.chargeArea == null && cast(forceArea, Bool)) {
            this.chargeArea = this.areas[0];
        }
        if (ui.Console.ME.flags.exists("area")) {
            for (a in this.areas) {
                var flag3: Bool;
                if (a != this.chargeArea) {
                    var aTarget: Entity;
                    aTarget = (cast this.owner : en.Mob).aTarget;
                    if (aTarget.life > 0 && !aTarget.destroyed) {
                        if (aTarget.useRectHitbox) {
                            if (a.isCircle) {
                                var value4: Float;
                                if (a.relativeTo == null) {
                                    value4 = a.x;
                                } else {
                                    var a1RelativeTo: Entity = a.relativeTo;
                                    value4 = (a1RelativeTo.cx + a1RelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var flag4: Bool;
                                if (value4 >= (aTarget.cx + aTarget.xr) * 24.0 - aTarget.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value5: Float;
                                    if (a.relativeTo == null) {
                                        value5 = a.x;
                                    } else {
                                        var a1RelativeTo2: Entity = a.relativeTo;
                                        value5 = (a1RelativeTo2.cx + a1RelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    flag4 = value5 < (aTarget.cx + aTarget.xr) * 24.0 + aTarget.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value6: Float;
                                    if (a.relativeTo == null) {
                                        value6 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var a1RelativeTo3: Entity = a.relativeTo;
                                            value6 = (a1RelativeTo3.cy + a1RelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var a1RelativeTo4: Entity = a.relativeTo;
                                            value6 = (a1RelativeTo4.cy + a1RelativeTo4.yr) * 24.0 - a1RelativeTo4.hei * 0.5 + a.y;
                                        }
                                    }
                                    flag5 = value6 >= (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 - aTarget.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value7: Float;
                                    if (a.relativeTo == null) {
                                        value7 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var a1RelativeTo5: Entity = a.relativeTo;
                                            value7 = (a1RelativeTo5.cy + a1RelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var a1RelativeTo6: Entity = a.relativeTo;
                                            value7 = (a1RelativeTo6.cy + a1RelativeTo6.yr) * 24.0 - a1RelativeTo6.hei * 0.5 + a.y;
                                        }
                                    }
                                    flag3 = value7 < (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 + aTarget.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                var value8: Float;
                                if (a.relativeTo == null) {
                                    value8 = a.x;
                                } else {
                                    var a1RelativeTo7: Entity = a.relativeTo;
                                    value8 = (a1RelativeTo7.cx + a1RelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var flag6: Bool;
                                if (value8 >= (aTarget.cx + aTarget.xr) * 24.0 - aTarget.radius - a.widPx * 0.5) {
                                    var value9: Float;
                                    if (a.relativeTo == null) {
                                        value9 = a.x;
                                    } else {
                                        var a1RelativeTo8: Entity = a.relativeTo;
                                        value9 = (a1RelativeTo8.cx + a1RelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    flag6 = value9 < (aTarget.cx + aTarget.xr) * 24.0 + aTarget.radius + a.widPx * 0.5;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value10: Float;
                                    if (a.relativeTo == null) {
                                        value10 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var a1RelativeTo9: Entity = a.relativeTo;
                                            value10 = (a1RelativeTo9.cy + a1RelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var a1RelativeTo10: Entity = a.relativeTo;
                                            value10 = (a1RelativeTo10.cy + a1RelativeTo10.yr) * 24.0 - a1RelativeTo10.hei * 0.5 + a.y;
                                        }
                                    }
                                    flag7 = value10 >= (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 - aTarget.hei * 0.5 - a.heiPx * 0.5;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value11: Float;
                                    if (a.relativeTo == null) {
                                        value11 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var a1RelativeTo11: Entity = a.relativeTo;
                                            value11 = (a1RelativeTo11.cy + a1RelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var a1RelativeTo12: Entity = a.relativeTo;
                                            value11 = (a1RelativeTo12.cy + a1RelativeTo12.yr) * 24.0 - a1RelativeTo12.hei * 0.5 + a.y;
                                        }
                                    }
                                    flag3 = value11 < (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 + aTarget.hei * 0.5 + a.heiPx * 0.5;
                                } else {
                                    flag3 = false;
                                }
                            }
                        } else {
                            if (a.isCircle) {
                                var value12: Float;
                                if (a.relativeTo == null) {
                                    value12 = a.x;
                                } else {
                                    var a1RelativeTo13: Entity = a.relativeTo;
                                    value12 = (a1RelativeTo13.cx + a1RelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var value13: Float;
                                if (a.relativeTo == null) {
                                    value13 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var a1RelativeTo14: Entity = a.relativeTo;
                                        value13 = (a1RelativeTo14.cy + a1RelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var a1RelativeTo15: Entity = a.relativeTo;
                                        value13 = (a1RelativeTo15.cy + a1RelativeTo15.yr) * 24.0 - a1RelativeTo15.hei * 0.5 + a.y;
                                    }
                                }
                                var aTargetX: Float = (aTarget.cx + aTarget.xr) * 24.0;
                                var aTargetCenterY: Float = (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5;
                                flag3 = (value12 - aTargetX) * (value12 - aTargetX) + (value13 - aTargetCenterY) * (value13 - aTargetCenterY) <= (a.widPx / 24.0 * 24.0 * 0.5 + aTarget.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + aTarget.radius);
                            } else {
                                var value16: Float;
                                if (a.relativeTo == null) {
                                    value16 = a.x;
                                } else {
                                    var a1RelativeTo16: Entity = a.relativeTo;
                                    value16 = (a1RelativeTo16.cx + a1RelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var flag8: Bool;
                                if ((aTarget.cx + aTarget.xr) * 24.0 >= value16 - a.widPx * 0.5 - aTarget.radius * 0.75) {
                                    var value17: Float;
                                    if (a.relativeTo == null) {
                                        value17 = a.x;
                                    } else {
                                        var a1RelativeTo17: Entity = a.relativeTo;
                                        value17 = (a1RelativeTo17.cx + a1RelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    flag8 = (aTarget.cx + aTarget.xr) * 24.0 < value17 + a.widPx * 0.5 + aTarget.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                                var flag9: Bool;
                                if (flag8) {
                                    var value18: Float;
                                    if (a.relativeTo == null) {
                                        value18 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var a1RelativeTo18: Entity = a.relativeTo;
                                            value18 = (a1RelativeTo18.cy + a1RelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var a1RelativeTo19: Entity = a.relativeTo;
                                            value18 = (a1RelativeTo19.cy + a1RelativeTo19.yr) * 24.0 - a1RelativeTo19.hei * 0.5 + a.y;
                                        }
                                    }
                                    flag9 = (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 >= value18 - a.heiPx * 0.5 - aTarget.radius * 0.75;
                                } else {
                                    flag9 = false;
                                }
                                if (flag9) {
                                    var value19: Float;
                                    if (a.relativeTo == null) {
                                        value19 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var a1RelativeTo20: Entity = a.relativeTo;
                                            value19 = (a1RelativeTo20.cy + a1RelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var a1RelativeTo21: Entity = a.relativeTo;
                                            value19 = (a1RelativeTo21.cy + a1RelativeTo21.yr) * 24.0 - a1RelativeTo21.hei * 0.5 + a.y;
                                        }
                                    }
                                    flag3 = (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 < value19 + a.heiPx * 0.5 + aTarget.radius * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            }
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = true;
                }
                pr.Game.ME.curLevel.fx.debugArea(a, (flag3 ? 65280 : 16711680));
            }
        }
        if (this.chargeMaxF <= 0.0) {
            if (data != null) {
                this.data = data;
            }
        } else {
            return this.prepare(data);
        }
        this.execute(null);
        return true;
    }

    public override function resetCharge(): Void {
        super.resetCharge();
        this.chargeArea = null;
    }

    public function executeOnArea(a: tool.Area): Void {
        if (!this.attackAnimDone) {
            this.attackAnimDone = true;
            this.dynOnAttackAnim();
        }
        this.resetCharge();
        if (ui.Console.ME.flags.exists("area") && pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            pr.Game.ME.curLevel.fx.debugArea(a, 16742656);
        }
        var owner2: en.Mob = (cast this.owner : en.Mob);
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        var e2: Entity;
        while (e.hasNext()) {
            e2 = e.next();
            var flag: Bool;
            if (e2 != this.owner && e2.life > 0 && a != null) {
                if (e2.life > 0 && !e2.destroyed) {
                    if (e2.useRectHitbox) {
                        if (a.isCircle) {
                            var value: Float;
                            if (a.relativeTo == null) {
                                value = a.x;
                            } else {
                                var aRelativeTo: Entity = a.relativeTo;
                                var cx2: Int = aRelativeTo.cx;
                                var cx3: Float = aRelativeTo.cx;
                                var xr2: Float = aRelativeTo.xr;
                                var value2: Float = (cx3 + aRelativeTo.xr) * 24.0;
                                var aRelativeTo2: Entity = a.relativeTo;
                                value = value2 + a.x * a.relativeTo.dir;
                            }
                            var e1Cx: Int = e2.cx;
                            var e1Cx2: Float = e2.cx;
                            var e1Xr: Float = e2.xr;
                            var value3: Float = (e1Cx2 + e2.xr) * 24.0;
                            var e1Radius: Float = e2.radius;
                            var diff: Float = value3 - e2.radius;
                            var aWidPx: Float = a.widPx;
                            var flag2: Bool;
                            if (value >= diff - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value5: Float;
                                if (a.relativeTo == null) {
                                    value5 = a.x;
                                } else {
                                    var aRelativeTo3: Entity = a.relativeTo;
                                    var cx4: Int = aRelativeTo3.cx;
                                    var cx5: Float = aRelativeTo3.cx;
                                    var xr3: Float = aRelativeTo3.xr;
                                    var value6: Float = (cx5 + aRelativeTo3.xr) * 24.0;
                                    var aRelativeTo4: Entity = a.relativeTo;
                                    value5 = value6 + a.x * a.relativeTo.dir;
                                }
                                var e1Cx3: Int = e2.cx;
                                var e1Cx4: Float = e2.cx;
                                var e1Xr2: Float = e2.xr;
                                var value7: Float = (e1Cx4 + e2.xr) * 24.0;
                                var e1Radius2: Float = e2.radius;
                                var value8: Float = value7 + e2.radius;
                                var aWidPx2: Float = a.widPx;
                                flag2 = value5 < value8 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value9: Float;
                                if (a.relativeTo == null) {
                                    value9 = a.y;
                                } else {
                                    var aRelativeTo5: Entity = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo6: Entity = a.relativeTo;
                                        var cy2: Int = aRelativeTo6.cy;
                                        var cy3: Float = aRelativeTo6.cy;
                                        var yr2: Float = aRelativeTo6.yr;
                                        var value10: Float = (cy3 + aRelativeTo6.yr) * 24.0;
                                        var aRelativeTo7: Entity = a.relativeTo;
                                        value9 = value10 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo8: Entity = a.relativeTo;
                                        var cy4: Int = aRelativeTo8.cy;
                                        var cy5: Float = aRelativeTo8.cy;
                                        var yr3: Float = aRelativeTo8.yr;
                                        var value11: Float = (cy5 + aRelativeTo8.yr) * 24.0;
                                        var hei2: Float = aRelativeTo8.hei;
                                        value9 = value11 - aRelativeTo8.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy: Int = e2.cy;
                                var e1Cy2: Float = e2.cy;
                                var e1Yr: Float = e2.yr;
                                var value12: Float = (e1Cy2 + e2.yr) * 24.0;
                                var e1Hei: Float = e2.hei;
                                var value13: Float = value12 - e2.hei * 0.5;
                                var e1Hei2: Float = e2.hei;
                                var value14: Float = value13 - e2.hei * 0.5;
                                var aWidPx3: Float = a.widPx;
                                flag3 = value9 >= value14 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value15: Float;
                                if (a.relativeTo == null) {
                                    value15 = a.y;
                                } else {
                                    var aRelativeTo9: Entity = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo10: Entity = a.relativeTo;
                                        var cy6: Int = aRelativeTo10.cy;
                                        var cy7: Float = aRelativeTo10.cy;
                                        var yr4: Float = aRelativeTo10.yr;
                                        var value16: Float = (cy7 + aRelativeTo10.yr) * 24.0;
                                        var aRelativeTo11: Entity = a.relativeTo;
                                        value15 = value16 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo12: Entity = a.relativeTo;
                                        var cy8: Int = aRelativeTo12.cy;
                                        var cy9: Float = aRelativeTo12.cy;
                                        var yr5: Float = aRelativeTo12.yr;
                                        var value17: Float = (cy9 + aRelativeTo12.yr) * 24.0;
                                        var hei3: Float = aRelativeTo12.hei;
                                        value15 = value17 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy3: Int = e2.cy;
                                var e1Cy4: Float = e2.cy;
                                var e1Yr2: Float = e2.yr;
                                var value18: Float = (e1Cy4 + e2.yr) * 24.0;
                                var e1Hei3: Float = e2.hei;
                                var value19: Float = value18 - e2.hei * 0.5;
                                var e1Hei4: Float = e2.hei;
                                var value20: Float = value19 + e2.hei * 0.5;
                                var aWidPx4: Float = a.widPx;
                                flag = value15 < value20 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value21: Float;
                            if (a.relativeTo == null) {
                                value21 = a.x;
                            } else {
                                var aRelativeTo13: Entity = a.relativeTo;
                                var cx6: Int = aRelativeTo13.cx;
                                var cx7: Float = aRelativeTo13.cx;
                                var xr4: Float = aRelativeTo13.xr;
                                var value23: Float = (cx7 + aRelativeTo13.xr) * 24.0;
                                var aRelativeTo14: Entity = a.relativeTo;
                                value21 = value23 + a.x * a.relativeTo.dir;
                            }
                            var e1Cx5: Int = e2.cx;
                            var e1Cx6: Float = e2.cx;
                            var e1Xr3: Float = e2.xr;
                            var value24: Float = (e1Cx6 + e2.xr) * 24.0;
                            var e1Radius3: Float = e2.radius;
                            var diff: Float = value24 - e2.radius;
                            var aWidPx5: Float = a.widPx;
                            var flag4: Bool;
                            if (value21 >= diff - a.widPx * 0.5) {
                                var value26: Float;
                                if (a.relativeTo == null) {
                                    value26 = a.x;
                                } else {
                                    var aRelativeTo15: Entity = a.relativeTo;
                                    var cx8: Int = aRelativeTo15.cx;
                                    var cx9: Float = aRelativeTo15.cx;
                                    var xr5: Float = aRelativeTo15.xr;
                                    var value27: Float = (cx9 + aRelativeTo15.xr) * 24.0;
                                    var aRelativeTo16: Entity = a.relativeTo;
                                    value26 = value27 + a.x * a.relativeTo.dir;
                                }
                                var e1Cx7: Int = e2.cx;
                                var e1Cx8: Float = e2.cx;
                                var e1Xr4: Float = e2.xr;
                                var value28: Float = (e1Cx8 + e2.xr) * 24.0;
                                var e1Radius4: Float = e2.radius;
                                var value29: Float = value28 + e2.radius;
                                var aWidPx6: Float = a.widPx;
                                flag4 = value26 < value29 + a.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value30: Float;
                                if (a.relativeTo == null) {
                                    value30 = a.y;
                                } else {
                                    var aRelativeTo17: Entity = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo18: Entity = a.relativeTo;
                                        var cy10: Int = aRelativeTo18.cy;
                                        var cy11: Float = aRelativeTo18.cy;
                                        var yr6: Float = aRelativeTo18.yr;
                                        var value31: Float = (cy11 + aRelativeTo18.yr) * 24.0;
                                        var aRelativeTo19: Entity = a.relativeTo;
                                        value30 = value31 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo20: Entity = a.relativeTo;
                                        var cy12: Int = aRelativeTo20.cy;
                                        var cy13: Float = aRelativeTo20.cy;
                                        var yr7: Float = aRelativeTo20.yr;
                                        var value32: Float = (cy13 + aRelativeTo20.yr) * 24.0;
                                        var hei4: Float = aRelativeTo20.hei;
                                        value30 = value32 - aRelativeTo20.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy5: Int = e2.cy;
                                var e1Cy6: Float = e2.cy;
                                var e1Yr3: Float = e2.yr;
                                var value33: Float = (e1Cy6 + e2.yr) * 24.0;
                                var e1Hei5: Float = e2.hei;
                                var value34: Float = value33 - e2.hei * 0.5;
                                var e1Hei6: Float = e2.hei;
                                var value35: Float = value34 - e2.hei * 0.5;
                                var aHeiPx: Float = a.heiPx;
                                flag5 = value30 >= value35 - a.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value36: Float;
                                if (a.relativeTo == null) {
                                    value36 = a.y;
                                } else {
                                    var aRelativeTo21: Entity = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo22: Entity = a.relativeTo;
                                        var cy14: Int = aRelativeTo22.cy;
                                        var cy15: Float = aRelativeTo22.cy;
                                        var yr8: Float = aRelativeTo22.yr;
                                        var value37: Float = (cy15 + aRelativeTo22.yr) * 24.0;
                                        var aRelativeTo23: Entity = a.relativeTo;
                                        value36 = value37 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo24: Entity = a.relativeTo;
                                        var cy16: Int = aRelativeTo24.cy;
                                        var cy17: Float = aRelativeTo24.cy;
                                        var yr9: Float = aRelativeTo24.yr;
                                        var value38: Float = (cy17 + aRelativeTo24.yr) * 24.0;
                                        var hei5: Float = aRelativeTo24.hei;
                                        value36 = value38 - aRelativeTo24.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy7: Int = e2.cy;
                                var e1Cy8: Float = e2.cy;
                                var e1Yr4: Float = e2.yr;
                                var value39: Float = (e1Cy8 + e2.yr) * 24.0;
                                var e1Hei7: Float = e2.hei;
                                var value40: Float = value39 - e2.hei * 0.5;
                                var e1Hei8: Float = e2.hei;
                                var value41: Float = value40 + e2.hei * 0.5;
                                var aHeiPx2: Float = a.heiPx;
                                flag = value36 < value41 + a.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            var value22: Float;
                            if (a.relativeTo == null) {
                                value22 = a.x;
                            } else {
                                var aRelativeTo25: Entity = a.relativeTo;
                                var cx10: Int = aRelativeTo25.cx;
                                var cx11: Float = aRelativeTo25.cx;
                                var xr6: Float = aRelativeTo25.xr;
                                var value42: Float = cx11 + aRelativeTo25.xr;
                                var aRelativeTo26: Entity = a.relativeTo;
                                value22 = value42 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var value43: Float;
                            if (a.relativeTo == null) {
                                value43 = a.y;
                            } else {
                                var aRelativeTo27: Entity = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo28: Entity = a.relativeTo;
                                    var cy18: Int = aRelativeTo28.cy;
                                    var cy19: Float = aRelativeTo28.cy;
                                    var yr10: Float = aRelativeTo28.yr;
                                    var value44: Float = cy19 + aRelativeTo28.yr;
                                    var aRelativeTo29: Entity = a.relativeTo;
                                    value43 = value44 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo30: Entity = a.relativeTo;
                                    var cy20: Int = aRelativeTo30.cy;
                                    var cy21: Float = aRelativeTo30.cy;
                                    var yr11: Float = aRelativeTo30.yr;
                                    var value45: Float = cy21 + aRelativeTo30.yr;
                                    var hei6: Float = aRelativeTo30.hei;
                                    value43 = value45 * 24.0 - aRelativeTo30.hei * 0.5 + a.y;
                                }
                            }
                            var e1Cx9: Int = e2.cx;
                            var e1Cx10: Float = e2.cx;
                            var e1Xr5: Float = e2.xr;
                            var value46: Float = (e1Cx10 + e2.xr) * 24.0;
                            var e1Cy9: Int = e2.cy;
                            var e1Cy10: Float = e2.cy;
                            var e1Yr5: Float = e2.yr;
                            var value47: Float = (e1Cy10 + e2.yr) * 24.0;
                            var e1Hei9: Float = e2.hei;
                            var value48: Float = value47 - e2.hei * 0.5;
                            var aWidPx7: Float = a.widPx;
                            var value49: Float = a.widPx / 24.0 * 24.0 * 0.5;
                            var e1Radius5: Float = e2.radius;
                            var value50: Float = value49 + e2.radius;
                            var aWidPx8: Float = a.widPx;
                            var wid: Float = a.widPx / 24.0;
                            var e1Radius6: Float = e2.radius;
                            flag = (value22 - value46) * (value22 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + e2.radius);
                        } else {
                            var value52: Float;
                            if (a.relativeTo == null) {
                                value52 = a.x;
                            } else {
                                var aRelativeTo31: Entity = a.relativeTo;
                                var cx12: Int = aRelativeTo31.cx;
                                var cx13: Float = aRelativeTo31.cx;
                                var xr7: Float = aRelativeTo31.xr;
                                var value53: Float = cx13 + aRelativeTo31.xr;
                                var aRelativeTo32: Entity = a.relativeTo;
                                value52 = value53 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var e1Cx11: Int = e2.cx;
                            var e1Cx12: Float = e2.cx;
                            var e1Xr6: Float = e2.xr;
                            var value54: Float = (e1Cx12 + e2.xr) * 24.0;
                            var aWidPx9: Float = a.widPx;
                            var value55: Float = value52 - a.widPx * 0.5;
                            var e1Radius7: Float = e2.radius;
                            var flag6: Bool;
                            if (value54 >= value55 - e2.radius * 0.75) {
                                var value56: Float;
                                if (a.relativeTo == null) {
                                    value56 = a.x;
                                } else {
                                    var aRelativeTo33: Entity = a.relativeTo;
                                    var cx14: Int = aRelativeTo33.cx;
                                    var cx15: Float = aRelativeTo33.cx;
                                    var xr8: Float = aRelativeTo33.xr;
                                    var value57: Float = cx15 + aRelativeTo33.xr;
                                    var aRelativeTo34: Entity = a.relativeTo;
                                    value56 = value57 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var e1Cx13: Int = e2.cx;
                                var e1Cx14: Float = e2.cx;
                                var e1Xr7: Float = e2.xr;
                                var value58: Float = e1Cx14 + e2.xr;
                                var aWidPx10: Float = a.widPx;
                                var value59: Float = value56 + a.widPx * 0.5;
                                var e1Radius8: Float = e2.radius;
                                flag6 = value58 * 24.0 < value59 + e2.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value60: Float;
                                if (a.relativeTo == null) {
                                    value60 = a.y;
                                } else {
                                    var aRelativeTo35: Entity = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo36: Entity = a.relativeTo;
                                        var cy22: Int = aRelativeTo36.cy;
                                        var cy23: Float = aRelativeTo36.cy;
                                        var yr12: Float = aRelativeTo36.yr;
                                        var value61: Float = cy23 + aRelativeTo36.yr;
                                        var aRelativeTo37: Entity = a.relativeTo;
                                        value60 = value61 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo38: Entity = a.relativeTo;
                                        var cy24: Int = aRelativeTo38.cy;
                                        var cy25: Float = aRelativeTo38.cy;
                                        var yr13: Float = aRelativeTo38.yr;
                                        var value62: Float = cy25 + aRelativeTo38.yr;
                                        var hei7: Float = aRelativeTo38.hei;
                                        value60 = value62 * 24.0 - aRelativeTo38.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy11: Int = e2.cy;
                                var e1Cy12: Float = e2.cy;
                                var e1Yr6: Float = e2.yr;
                                var value63: Float = (e1Cy12 + e2.yr) * 24.0;
                                var e1Hei10: Float = e2.hei;
                                var value64: Float = value63 - e2.hei * 0.5;
                                var aHeiPx3: Float = a.heiPx;
                                var value65: Float = value60 - a.heiPx * 0.5;
                                var e1Radius9: Float = e2.radius;
                                flag7 = value64 >= value65 - e2.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value66: Float;
                                if (a.relativeTo == null) {
                                    value66 = a.y;
                                } else {
                                    var aRelativeTo39: Entity = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo40: Entity = a.relativeTo;
                                        var cy26: Int = aRelativeTo40.cy;
                                        var cy27: Float = aRelativeTo40.cy;
                                        var yr14: Float = aRelativeTo40.yr;
                                        var value67: Float = cy27 + aRelativeTo40.yr;
                                        var aRelativeTo41: Entity = a.relativeTo;
                                        value66 = value67 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo42: Entity = a.relativeTo;
                                        var cy28: Int = aRelativeTo42.cy;
                                        var cy29: Float = aRelativeTo42.cy;
                                        var yr15: Float = aRelativeTo42.yr;
                                        var value68: Float = cy29 + aRelativeTo42.yr;
                                        var hei8: Float = aRelativeTo42.hei;
                                        value66 = value68 * 24.0 - aRelativeTo42.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy13: Int = e2.cy;
                                var e1Cy14: Float = e2.cy;
                                var e1Yr7: Float = e2.yr;
                                var value69: Float = (e1Cy14 + e2.yr) * 24.0;
                                var e1Hei11: Float = e2.hei;
                                var value70: Float = value69 - e2.hei * 0.5;
                                var aHeiPx4: Float = a.heiPx;
                                var value71: Float = value66 + a.heiPx * 0.5;
                                var e1Radius10: Float = e2.radius;
                                flag = value70 < value71 + e2.radius * 0.75;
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
            if (flag) {
                this.onTouchEntity(e2);
            }
        }
        var n: Null<Int> = 5;
        var infosFlagsProps: Data.Level_flagsProps = this.owner._level.map.infos.flagsProps;
        var hasFlag: Bool = null != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0 : null != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : null != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0 : null == null
            || infosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
        if (hasFlag) {
            var ownerMob: en.Mob = (cast this.owner : en.Mob);
            for (entity in ownerMob._level.listCurrentQuadElements) {
                var flag9: Bool;
                if (entity != this.owner && entity.life > 0 && a != null) {
                    if (entity.life > 0 && !entity.destroyed) {
                        if (entity.useRectHitbox) {
                            if (a.isCircle) {
                                var value72: Float;
                                if (a.relativeTo == null) {
                                    value72 = a.x;
                                } else {
                                    var aRelativeTo43: Entity = a.relativeTo;
                                    var cx16: Int = aRelativeTo43.cx;
                                    var cx17: Float = aRelativeTo43.cx;
                                    var xr9: Float = aRelativeTo43.xr;
                                    var value73: Float = (cx17 + aRelativeTo43.xr) * 24.0;
                                    var aRelativeTo44: Entity = a.relativeTo;
                                    value72 = value73 + a.x * a.relativeTo.dir;
                                }
                                var entityCx: Int = entity.cx;
                                var entityCx2: Float = entity.cx;
                                var entityXr: Float = entity.xr;
                                var value74: Float = (entityCx2 + entity.xr) * 24.0;
                                var entityRadius: Float = entity.radius;
                                var diff: Float = value74 - entity.radius;
                                var aWidPx11: Float = a.widPx;
                                var flag10: Bool;
                                if (value72 >= diff - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value76: Float;
                                    if (a.relativeTo == null) {
                                        value76 = a.x;
                                    } else {
                                        var aRelativeTo45: Entity = a.relativeTo;
                                        var cx18: Int = aRelativeTo45.cx;
                                        var cx19: Float = aRelativeTo45.cx;
                                        var xr10: Float = aRelativeTo45.xr;
                                        var value77: Float = (cx19 + aRelativeTo45.xr) * 24.0;
                                        var aRelativeTo46: Entity = a.relativeTo;
                                        value76 = value77 + a.x * a.relativeTo.dir;
                                    }
                                    var entityCx3: Int = entity.cx;
                                    var entityCx4: Float = entity.cx;
                                    var entityXr2: Float = entity.xr;
                                    var value78: Float = (entityCx4 + entity.xr) * 24.0;
                                    var entityRadius2: Float = entity.radius;
                                    var value79: Float = value78 + entity.radius;
                                    var aWidPx12: Float = a.widPx;
                                    flag10 = value76 < value79 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag10 = false;
                                }
                                var flag11: Bool;
                                if (flag10) {
                                    var value80: Float;
                                    if (a.relativeTo == null) {
                                        value80 = a.y;
                                    } else {
                                        var aRelativeTo47: Entity = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo48: Entity = a.relativeTo;
                                            var cy30: Int = aRelativeTo48.cy;
                                            var cy31: Float = aRelativeTo48.cy;
                                            var yr16: Float = aRelativeTo48.yr;
                                            var value81: Float = (cy31 + aRelativeTo48.yr) * 24.0;
                                            var aRelativeTo49: Entity = a.relativeTo;
                                            value80 = value81 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo50: Entity = a.relativeTo;
                                            var cy32: Int = aRelativeTo50.cy;
                                            var cy33: Float = aRelativeTo50.cy;
                                            var yr17: Float = aRelativeTo50.yr;
                                            var value82: Float = (cy33 + aRelativeTo50.yr) * 24.0;
                                            var hei9: Float = aRelativeTo50.hei;
                                            value80 = value82 - aRelativeTo50.hei * 0.5 + a.y;
                                        }
                                    }
                                    var entityCy: Int = entity.cy;
                                    var entityCy2: Float = entity.cy;
                                    var entityYr: Float = entity.yr;
                                    var value83: Float = (entityCy2 + entity.yr) * 24.0;
                                    var entityHei: Float = entity.hei;
                                    var value84: Float = value83 - entity.hei * 0.5;
                                    var entityHei2: Float = entity.hei;
                                    var value85: Float = value84 - entity.hei * 0.5;
                                    var aWidPx13: Float = a.widPx;
                                    flag11 = value80 >= value85 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag11 = false;
                                }
                                if (flag11) {
                                    var value86: Float;
                                    if (a.relativeTo == null) {
                                        value86 = a.y;
                                    } else {
                                        var aRelativeTo51: Entity = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo52: Entity = a.relativeTo;
                                            var cy34: Int = aRelativeTo52.cy;
                                            var cy35: Float = aRelativeTo52.cy;
                                            var yr18: Float = aRelativeTo52.yr;
                                            var value87: Float = (cy35 + aRelativeTo52.yr) * 24.0;
                                            var aRelativeTo53: Entity = a.relativeTo;
                                            value86 = value87 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo54: Entity = a.relativeTo;
                                            var cy36: Int = aRelativeTo54.cy;
                                            var cy37: Float = aRelativeTo54.cy;
                                            var yr19: Float = aRelativeTo54.yr;
                                            var value88: Float = (cy37 + aRelativeTo54.yr) * 24.0;
                                            var hei10: Float = aRelativeTo54.hei;
                                            value86 = value88 - aRelativeTo54.hei * 0.5 + a.y;
                                        }
                                    }
                                    var entityCy3: Int = entity.cy;
                                    var entityCy4: Float = entity.cy;
                                    var entityYr2: Float = entity.yr;
                                    var value89: Float = (entityCy4 + entity.yr) * 24.0;
                                    var entityHei3: Float = entity.hei;
                                    var value90: Float = value89 - entity.hei * 0.5;
                                    var entityHei4: Float = entity.hei;
                                    var value91: Float = value90 + entity.hei * 0.5;
                                    var aWidPx14: Float = a.widPx;
                                    flag9 = value86 < value91 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                var value92: Float;
                                if (a.relativeTo == null) {
                                    value92 = a.x;
                                } else {
                                    var aRelativeTo55: Entity = a.relativeTo;
                                    var cx20: Int = aRelativeTo55.cx;
                                    var cx21: Float = aRelativeTo55.cx;
                                    var xr11: Float = aRelativeTo55.xr;
                                    var value93: Float = (cx21 + aRelativeTo55.xr) * 24.0;
                                    var aRelativeTo56: Entity = a.relativeTo;
                                    value92 = value93 + a.x * a.relativeTo.dir;
                                }
                                var entityCx5: Int = entity.cx;
                                var entityCx6: Float = entity.cx;
                                var entityXr3: Float = entity.xr;
                                var value94: Float = (entityCx6 + entity.xr) * 24.0;
                                var entityRadius3: Float = entity.radius;
                                var diff: Float = value94 - entity.radius;
                                var aWidPx15: Float = a.widPx;
                                var flag12: Bool;
                                if (value92 >= diff - a.widPx * 0.5) {
                                    var value96: Float;
                                    if (a.relativeTo == null) {
                                        value96 = a.x;
                                    } else {
                                        var aRelativeTo57: Entity = a.relativeTo;
                                        var cx22: Int = aRelativeTo57.cx;
                                        var cx23: Float = aRelativeTo57.cx;
                                        var xr12: Float = aRelativeTo57.xr;
                                        var value97: Float = (cx23 + aRelativeTo57.xr) * 24.0;
                                        var aRelativeTo58: Entity = a.relativeTo;
                                        value96 = value97 + a.x * a.relativeTo.dir;
                                    }
                                    var entityCx7: Int = entity.cx;
                                    var entityCx8: Float = entity.cx;
                                    var entityXr4: Float = entity.xr;
                                    var value98: Float = (entityCx8 + entity.xr) * 24.0;
                                    var entityRadius4: Float = entity.radius;
                                    var value99: Float = value98 + entity.radius;
                                    var aWidPx16: Float = a.widPx;
                                    flag12 = value96 < value99 + a.widPx * 0.5;
                                } else {
                                    flag12 = false;
                                }
                                var flag13: Bool;
                                if (flag12) {
                                    var value100: Float;
                                    if (a.relativeTo == null) {
                                        value100 = a.y;
                                    } else {
                                        var aRelativeTo59: Entity = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo60: Entity = a.relativeTo;
                                            var cy38: Int = aRelativeTo60.cy;
                                            var cy39: Float = aRelativeTo60.cy;
                                            var yr20: Float = aRelativeTo60.yr;
                                            var value101: Float = (cy39 + aRelativeTo60.yr) * 24.0;
                                            var aRelativeTo61: Entity = a.relativeTo;
                                            value100 = value101 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo62: Entity = a.relativeTo;
                                            var cy40: Int = aRelativeTo62.cy;
                                            var cy41: Float = aRelativeTo62.cy;
                                            var yr21: Float = aRelativeTo62.yr;
                                            var value102: Float = (cy41 + aRelativeTo62.yr) * 24.0;
                                            var hei11: Float = aRelativeTo62.hei;
                                            value100 = value102 - aRelativeTo62.hei * 0.5 + a.y;
                                        }
                                    }
                                    var entityCy5: Int = entity.cy;
                                    var entityCy6: Float = entity.cy;
                                    var entityYr3: Float = entity.yr;
                                    var value103: Float = (entityCy6 + entity.yr) * 24.0;
                                    var entityHei5: Float = entity.hei;
                                    var value104: Float = value103 - entity.hei * 0.5;
                                    var entityHei6: Float = entity.hei;
                                    var value105: Float = value104 - entity.hei * 0.5;
                                    var aHeiPx5: Float = a.heiPx;
                                    flag13 = value100 >= value105 - a.heiPx * 0.5;
                                } else {
                                    flag13 = false;
                                }
                                if (flag13) {
                                    var value106: Float;
                                    if (a.relativeTo == null) {
                                        value106 = a.y;
                                    } else {
                                        var aRelativeTo63: Entity = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo64: Entity = a.relativeTo;
                                            var cy42: Int = aRelativeTo64.cy;
                                            var cy43: Float = aRelativeTo64.cy;
                                            var yr22: Float = aRelativeTo64.yr;
                                            var value107: Float = (cy43 + aRelativeTo64.yr) * 24.0;
                                            var aRelativeTo65: Entity = a.relativeTo;
                                            value106 = value107 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo66: Entity = a.relativeTo;
                                            var cy44: Int = aRelativeTo66.cy;
                                            var cy45: Float = aRelativeTo66.cy;
                                            var yr23: Float = aRelativeTo66.yr;
                                            var value108: Float = (cy45 + aRelativeTo66.yr) * 24.0;
                                            var hei12: Float = aRelativeTo66.hei;
                                            value106 = value108 - aRelativeTo66.hei * 0.5 + a.y;
                                        }
                                    }
                                    var entityCy7: Int = entity.cy;
                                    var entityCy8: Float = entity.cy;
                                    var entityYr4: Float = entity.yr;
                                    var value109: Float = (entityCy8 + entity.yr) * 24.0;
                                    var entityHei7: Float = entity.hei;
                                    var value110: Float = value109 - entity.hei * 0.5;
                                    var entityHei8: Float = entity.hei;
                                    var value111: Float = value110 + entity.hei * 0.5;
                                    var aHeiPx6: Float = a.heiPx;
                                    flag9 = value106 < value111 + a.heiPx * 0.5;
                                } else {
                                    flag9 = false;
                                }
                            }
                        } else {
                            if (a.isCircle) {
                                var value112: Float;
                                if (a.relativeTo == null) {
                                    value112 = a.x;
                                } else {
                                    var aRelativeTo67: Entity = a.relativeTo;
                                    var cx24: Int = aRelativeTo67.cx;
                                    var cx25: Float = aRelativeTo67.cx;
                                    var xr13: Float = aRelativeTo67.xr;
                                    var value113: Float = cx25 + aRelativeTo67.xr;
                                    var aRelativeTo68: Entity = a.relativeTo;
                                    value112 = value113 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var value114: Float;
                                if (a.relativeTo == null) {
                                    value114 = a.y;
                                } else {
                                    var aRelativeTo69: Entity = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo70: Entity = a.relativeTo;
                                        var cy46: Int = aRelativeTo70.cy;
                                        var cy47: Float = aRelativeTo70.cy;
                                        var yr24: Float = aRelativeTo70.yr;
                                        var value115: Float = cy47 + aRelativeTo70.yr;
                                        var aRelativeTo71: Entity = a.relativeTo;
                                        value114 = value115 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo72: Entity = a.relativeTo;
                                        var cy48: Int = aRelativeTo72.cy;
                                        var cy49: Float = aRelativeTo72.cy;
                                        var yr25: Float = aRelativeTo72.yr;
                                        var value116: Float = cy49 + aRelativeTo72.yr;
                                        var hei13: Float = aRelativeTo72.hei;
                                        value114 = value116 * 24.0 - aRelativeTo72.hei * 0.5 + a.y;
                                    }
                                }
                                var entityCx9: Int = entity.cx;
                                var entityCx10: Float = entity.cx;
                                var entityXr5: Float = entity.xr;
                                var value117: Float = (entityCx10 + entity.xr) * 24.0;
                                var entityCy9: Int = entity.cy;
                                var entityCy10: Float = entity.cy;
                                var entityYr5: Float = entity.yr;
                                var value118: Float = (entityCy10 + entity.yr) * 24.0;
                                var entityHei9: Float = entity.hei;
                                var value119: Float = value118 - entity.hei * 0.5;
                                var aWidPx17: Float = a.widPx;
                                var value120: Float = a.widPx / 24.0 * 24.0 * 0.5;
                                var entityRadius5: Float = entity.radius;
                                var value121: Float = value120 + entity.radius;
                                var aWidPx18: Float = a.widPx;
                                var wid: Float = a.widPx / 24.0;
                                var entityRadius6: Float = entity.radius;
                                flag9 = (value112 - value117) * (value112 - value117) + (value114 - value119) * (value114 - value119) <= value121 * (wid * 24.0 * 0.5 + entity.radius);
                            } else {
                                var value123: Float;
                                if (a.relativeTo == null) {
                                    value123 = a.x;
                                } else {
                                    var aRelativeTo73: Entity = a.relativeTo;
                                    var cx26: Int = aRelativeTo73.cx;
                                    var cx27: Float = aRelativeTo73.cx;
                                    var xr14: Float = aRelativeTo73.xr;
                                    var value124: Float = cx27 + aRelativeTo73.xr;
                                    var aRelativeTo74: Entity = a.relativeTo;
                                    value123 = value124 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var entityCx11: Int = entity.cx;
                                var entityCx12: Float = entity.cx;
                                var entityXr6: Float = entity.xr;
                                var value125: Float = (entityCx12 + entity.xr) * 24.0;
                                var aWidPx19: Float = a.widPx;
                                var value126: Float = value123 - a.widPx * 0.5;
                                var entityRadius7: Float = entity.radius;
                                var flag14: Bool;
                                if (value125 >= value126 - entity.radius * 0.75) {
                                    var value127: Float;
                                    if (a.relativeTo == null) {
                                        value127 = a.x;
                                    } else {
                                        var aRelativeTo75: Entity = a.relativeTo;
                                        var cx28: Int = aRelativeTo75.cx;
                                        var cx29: Float = aRelativeTo75.cx;
                                        var xr15: Float = aRelativeTo75.xr;
                                        var value128: Float = cx29 + aRelativeTo75.xr;
                                        var aRelativeTo76: Entity = a.relativeTo;
                                        value127 = value128 * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var entityCx13: Int = entity.cx;
                                    var entityCx14: Float = entity.cx;
                                    var entityXr7: Float = entity.xr;
                                    var value129: Float = entityCx14 + entity.xr;
                                    var aWidPx20: Float = a.widPx;
                                    var value130: Float = value127 + a.widPx * 0.5;
                                    var entityRadius8: Float = entity.radius;
                                    flag14 = value129 * 24.0 < value130 + entity.radius * 0.75;
                                } else {
                                    flag14 = false;
                                }
                                var flag15: Bool;
                                if (flag14) {
                                    var value131: Float;
                                    if (a.relativeTo == null) {
                                        value131 = a.y;
                                    } else {
                                        var aRelativeTo77: Entity = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo78: Entity = a.relativeTo;
                                            var cy50: Int = aRelativeTo78.cy;
                                            var cy51: Float = aRelativeTo78.cy;
                                            var yr26: Float = aRelativeTo78.yr;
                                            var value132: Float = cy51 + aRelativeTo78.yr;
                                            var aRelativeTo79: Entity = a.relativeTo;
                                            value131 = value132 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo80: Entity = a.relativeTo;
                                            var cy52: Int = aRelativeTo80.cy;
                                            var cy53: Float = aRelativeTo80.cy;
                                            var yr27: Float = aRelativeTo80.yr;
                                            var value133: Float = cy53 + aRelativeTo80.yr;
                                            var hei14: Float = aRelativeTo80.hei;
                                            value131 = value133 * 24.0 - aRelativeTo80.hei * 0.5 + a.y;
                                        }
                                    }
                                    var entityCy11: Int = entity.cy;
                                    var entityCy12: Float = entity.cy;
                                    var entityYr6: Float = entity.yr;
                                    var value134: Float = (entityCy12 + entity.yr) * 24.0;
                                    var entityHei10: Float = entity.hei;
                                    var value135: Float = value134 - entity.hei * 0.5;
                                    var aHeiPx7: Float = a.heiPx;
                                    var value136: Float = value131 - a.heiPx * 0.5;
                                    var entityRadius9: Float = entity.radius;
                                    flag15 = value135 >= value136 - entity.radius * 0.75;
                                } else {
                                    flag15 = false;
                                }
                                if (flag15) {
                                    var value137: Float;
                                    if (a.relativeTo == null) {
                                        value137 = a.y;
                                    } else {
                                        var aRelativeTo81: Entity = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo82: Entity = a.relativeTo;
                                            var cy54: Int = aRelativeTo82.cy;
                                            var cy55: Float = aRelativeTo82.cy;
                                            var yr28: Float = aRelativeTo82.yr;
                                            var value138: Float = cy55 + aRelativeTo82.yr;
                                            var aRelativeTo83: Entity = a.relativeTo;
                                            value137 = value138 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo84: Entity = a.relativeTo;
                                            var cy56: Int = aRelativeTo84.cy;
                                            var cy57: Float = aRelativeTo84.cy;
                                            var yr29: Float = aRelativeTo84.yr;
                                            var value139: Float = cy57 + aRelativeTo84.yr;
                                            var hei15: Float = aRelativeTo84.hei;
                                            value137 = value139 * 24.0 - aRelativeTo84.hei * 0.5 + a.y;
                                        }
                                    }
                                    var entityCy13: Int = entity.cy;
                                    var entityCy14: Float = entity.cy;
                                    var entityYr7: Float = entity.yr;
                                    var value140: Float = (entityCy14 + entity.yr) * 24.0;
                                    var entityHei11: Float = entity.hei;
                                    var value141: Float = value140 - entity.hei * 0.5;
                                    var aHeiPx8: Float = a.heiPx;
                                    var value142: Float = value137 + a.heiPx * 0.5;
                                    var entityRadius10: Float = entity.radius;
                                    flag9 = value141 < value142 + entity.radius * 0.75;
                                } else {
                                    flag9 = false;
                                }
                            }
                        }
                    } else {
                        flag9 = false;
                    }
                } else {
                    flag9 = false;
                }
                if (flag9) {
                    this.onTouchEntity(entity);
                }
            }
        }
        if (this.applyOnTouchOtherMobsMethod) {
            for (e2 in pr.Game.ME.curLevel.teamMob.members) {
                var owner3: Entity = this.owner;
                if (e2 != (cast this.owner : en.Mob)) {
                    var flag16: Bool;
                    if (e2 != this.owner && e2.life > 0 && a != null) {
                        if (e2.life > 0 && !e2.destroyed) {
                            if (e2.useRectHitbox) {
                                if (a.isCircle) {
                                    var value143: Float;
                                    if (a.relativeTo == null) {
                                        value143 = a.x;
                                    } else {
                                        var aRelativeTo85: Entity = a.relativeTo;
                                        var cx30: Int = aRelativeTo85.cx;
                                        var cx31: Float = aRelativeTo85.cx;
                                        var xr16: Float = aRelativeTo85.xr;
                                        var value144: Float = (cx31 + aRelativeTo85.xr) * 24.0;
                                        var aRelativeTo86: Entity = a.relativeTo;
                                        value143 = value144 + a.x * a.relativeTo.dir;
                                    }
                                    var e1Cx15: Int = e2.cx;
                                    var e1Cx16: Float = e2.cx;
                                    var e1Xr8: Float = e2.xr;
                                    var value145: Float = (e1Cx16 + e2.xr) * 24.0;
                                    var e1Radius11: Float = e2.radius;
                                    var diff: Float = value145 - e2.radius;
                                    var aWidPx21: Float = a.widPx;
                                    var flag17: Bool;
                                    if (value143 >= diff - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var value147: Float;
                                        if (a.relativeTo == null) {
                                            value147 = a.x;
                                        } else {
                                            var aRelativeTo87: Entity = a.relativeTo;
                                            var cx32: Int = aRelativeTo87.cx;
                                            var cx33: Float = aRelativeTo87.cx;
                                            var xr17: Float = aRelativeTo87.xr;
                                            var value148: Float = (cx33 + aRelativeTo87.xr) * 24.0;
                                            var aRelativeTo88: Entity = a.relativeTo;
                                            value147 = value148 + a.x * a.relativeTo.dir;
                                        }
                                        var e1Cx17: Int = e2.cx;
                                        var e1Cx18: Float = e2.cx;
                                        var e1Xr9: Float = e2.xr;
                                        var value149: Float = (e1Cx18 + e2.xr) * 24.0;
                                        var e1Radius12: Float = e2.radius;
                                        var value150: Float = value149 + e2.radius;
                                        var aWidPx22: Float = a.widPx;
                                        flag17 = value147 < value150 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag17 = false;
                                    }
                                    var flag18: Bool;
                                    if (flag17) {
                                        var value151: Float;
                                        if (a.relativeTo == null) {
                                            value151 = a.y;
                                        } else {
                                            var aRelativeTo89: Entity = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var aRelativeTo90: Entity = a.relativeTo;
                                                var cy58: Int = aRelativeTo90.cy;
                                                var cy59: Float = aRelativeTo90.cy;
                                                var yr30: Float = aRelativeTo90.yr;
                                                var value152: Float = (cy59 + aRelativeTo90.yr) * 24.0;
                                                var aRelativeTo91: Entity = a.relativeTo;
                                                value151 = value152 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var aRelativeTo92: Entity = a.relativeTo;
                                                var cy60: Int = aRelativeTo92.cy;
                                                var cy61: Float = aRelativeTo92.cy;
                                                var yr31: Float = aRelativeTo92.yr;
                                                var value153: Float = (cy61 + aRelativeTo92.yr) * 24.0;
                                                var hei16: Float = aRelativeTo92.hei;
                                                value151 = value153 - aRelativeTo92.hei * 0.5 + a.y;
                                            }
                                        }
                                        var e1Cy15: Int = e2.cy;
                                        var e1Cy16: Float = e2.cy;
                                        var e1Yr8: Float = e2.yr;
                                        var value154: Float = (e1Cy16 + e2.yr) * 24.0;
                                        var e1Hei12: Float = e2.hei;
                                        var value155: Float = value154 - e2.hei * 0.5;
                                        var e1Hei13: Float = e2.hei;
                                        var value156: Float = value155 - e2.hei * 0.5;
                                        var aWidPx23: Float = a.widPx;
                                        flag18 = value151 >= value156 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag18 = false;
                                    }
                                    if (flag18) {
                                        var value157: Float;
                                        if (a.relativeTo == null) {
                                            value157 = a.y;
                                        } else {
                                            var aRelativeTo93: Entity = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var aRelativeTo94: Entity = a.relativeTo;
                                                var cy62: Int = aRelativeTo94.cy;
                                                var cy63: Float = aRelativeTo94.cy;
                                                var yr32: Float = aRelativeTo94.yr;
                                                var value158: Float = (cy63 + aRelativeTo94.yr) * 24.0;
                                                var aRelativeTo95: Entity = a.relativeTo;
                                                value157 = value158 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var aRelativeTo96: Entity = a.relativeTo;
                                                var cy64: Int = aRelativeTo96.cy;
                                                var cy65: Float = aRelativeTo96.cy;
                                                var yr33: Float = aRelativeTo96.yr;
                                                var value159: Float = (cy65 + aRelativeTo96.yr) * 24.0;
                                                var hei17: Float = aRelativeTo96.hei;
                                                value157 = value159 - aRelativeTo96.hei * 0.5 + a.y;
                                            }
                                        }
                                        var e1Cy17: Int = e2.cy;
                                        var e1Cy18: Float = e2.cy;
                                        var e1Yr9: Float = e2.yr;
                                        var value160: Float = (e1Cy18 + e2.yr) * 24.0;
                                        var e1Hei14: Float = e2.hei;
                                        var value161: Float = value160 - e2.hei * 0.5;
                                        var e1Hei15: Float = e2.hei;
                                        var value162: Float = value161 + e2.hei * 0.5;
                                        var aWidPx24: Float = a.widPx;
                                        flag16 = value157 < value162 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag16 = false;
                                    }
                                } else {
                                    var value163: Float;
                                    if (a.relativeTo == null) {
                                        value163 = a.x;
                                    } else {
                                        var aRelativeTo97: Entity = a.relativeTo;
                                        var cx34: Int = aRelativeTo97.cx;
                                        var cx35: Float = aRelativeTo97.cx;
                                        var xr18: Float = aRelativeTo97.xr;
                                        var value164: Float = (cx35 + aRelativeTo97.xr) * 24.0;
                                        var aRelativeTo98: Entity = a.relativeTo;
                                        value163 = value164 + a.x * a.relativeTo.dir;
                                    }
                                    var e1Cx19: Int = e2.cx;
                                    var e1Cx20: Float = e2.cx;
                                    var e1Xr10: Float = e2.xr;
                                    var value165: Float = (e1Cx20 + e2.xr) * 24.0;
                                    var e1Radius13: Float = e2.radius;
                                    var diff: Float = value165 - e2.radius;
                                    var aWidPx25: Float = a.widPx;
                                    var flag19: Bool;
                                    if (value163 >= diff - a.widPx * 0.5) {
                                        var value167: Float;
                                        if (a.relativeTo == null) {
                                            value167 = a.x;
                                        } else {
                                            var aRelativeTo99: Entity = a.relativeTo;
                                            var cx36: Int = aRelativeTo99.cx;
                                            var cx37: Float = aRelativeTo99.cx;
                                            var xr19: Float = aRelativeTo99.xr;
                                            var value168: Float = (cx37 + aRelativeTo99.xr) * 24.0;
                                            var aRelativeTo100: Entity = a.relativeTo;
                                            value167 = value168 + a.x * a.relativeTo.dir;
                                        }
                                        var e1Cx21: Int = e2.cx;
                                        var e1Cx22: Float = e2.cx;
                                        var e1Xr11: Float = e2.xr;
                                        var value169: Float = (e1Cx22 + e2.xr) * 24.0;
                                        var e1Radius14: Float = e2.radius;
                                        var value170: Float = value169 + e2.radius;
                                        var aWidPx26: Float = a.widPx;
                                        flag19 = value167 < value170 + a.widPx * 0.5;
                                    } else {
                                        flag19 = false;
                                    }
                                    var flag20: Bool;
                                    if (flag19) {
                                        var value171: Float;
                                        if (a.relativeTo == null) {
                                            value171 = a.y;
                                        } else {
                                            var aRelativeTo101: Entity = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var aRelativeTo102: Entity = a.relativeTo;
                                                var cy66: Int = aRelativeTo102.cy;
                                                var cy67: Float = aRelativeTo102.cy;
                                                var yr34: Float = aRelativeTo102.yr;
                                                var value172: Float = (cy67 + aRelativeTo102.yr) * 24.0;
                                                var aRelativeTo103: Entity = a.relativeTo;
                                                value171 = value172 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var aRelativeTo104: Entity = a.relativeTo;
                                                var cy68: Int = aRelativeTo104.cy;
                                                var cy69: Float = aRelativeTo104.cy;
                                                var yr35: Float = aRelativeTo104.yr;
                                                var value173: Float = (cy69 + aRelativeTo104.yr) * 24.0;
                                                var hei18: Float = aRelativeTo104.hei;
                                                value171 = value173 - aRelativeTo104.hei * 0.5 + a.y;
                                            }
                                        }
                                        var e1Cy19: Int = e2.cy;
                                        var e1Cy20: Float = e2.cy;
                                        var e1Yr10: Float = e2.yr;
                                        var value174: Float = (e1Cy20 + e2.yr) * 24.0;
                                        var e1Hei16: Float = e2.hei;
                                        var value175: Float = value174 - e2.hei * 0.5;
                                        var e1Hei17: Float = e2.hei;
                                        var value176: Float = value175 - e2.hei * 0.5;
                                        var aHeiPx9: Float = a.heiPx;
                                        flag20 = value171 >= value176 - a.heiPx * 0.5;
                                    } else {
                                        flag20 = false;
                                    }
                                    if (flag20) {
                                        var value177: Float;
                                        if (a.relativeTo == null) {
                                            value177 = a.y;
                                        } else {
                                            var aRelativeTo105: Entity = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var aRelativeTo106: Entity = a.relativeTo;
                                                var cy70: Int = aRelativeTo106.cy;
                                                var cy71: Float = aRelativeTo106.cy;
                                                var yr36: Float = aRelativeTo106.yr;
                                                var value178: Float = (cy71 + aRelativeTo106.yr) * 24.0;
                                                var aRelativeTo107: Entity = a.relativeTo;
                                                value177 = value178 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var aRelativeTo108: Entity = a.relativeTo;
                                                var cy72: Int = aRelativeTo108.cy;
                                                var cy73: Float = aRelativeTo108.cy;
                                                var yr37: Float = aRelativeTo108.yr;
                                                var value179: Float = (cy73 + aRelativeTo108.yr) * 24.0;
                                                var hei19: Float = aRelativeTo108.hei;
                                                value177 = value179 - aRelativeTo108.hei * 0.5 + a.y;
                                            }
                                        }
                                        var e1Cy21: Int = e2.cy;
                                        var e1Cy22: Float = e2.cy;
                                        var e1Yr11: Float = e2.yr;
                                        var value180: Float = (e1Cy22 + e2.yr) * 24.0;
                                        var e1Hei18: Float = e2.hei;
                                        var value181: Float = value180 - e2.hei * 0.5;
                                        var e1Hei19: Float = e2.hei;
                                        var value182: Float = value181 + e2.hei * 0.5;
                                        var aHeiPx10: Float = a.heiPx;
                                        flag16 = value177 < value182 + a.heiPx * 0.5;
                                    } else {
                                        flag16 = false;
                                    }
                                }
                            } else {
                                if (a.isCircle) {
                                    var value183: Float;
                                    if (a.relativeTo == null) {
                                        value183 = a.x;
                                    } else {
                                        var aRelativeTo109: Entity = a.relativeTo;
                                        var cx38: Int = aRelativeTo109.cx;
                                        var cx39: Float = aRelativeTo109.cx;
                                        var xr20: Float = aRelativeTo109.xr;
                                        var value184: Float = cx39 + aRelativeTo109.xr;
                                        var aRelativeTo110: Entity = a.relativeTo;
                                        value183 = value184 * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var value185: Float;
                                    if (a.relativeTo == null) {
                                        value185 = a.y;
                                    } else {
                                        var aRelativeTo111: Entity = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo112: Entity = a.relativeTo;
                                            var cy74: Int = aRelativeTo112.cy;
                                            var cy75: Float = aRelativeTo112.cy;
                                            var yr38: Float = aRelativeTo112.yr;
                                            var value186: Float = cy75 + aRelativeTo112.yr;
                                            var aRelativeTo113: Entity = a.relativeTo;
                                            value185 = value186 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo114: Entity = a.relativeTo;
                                            var cy76: Int = aRelativeTo114.cy;
                                            var cy77: Float = aRelativeTo114.cy;
                                            var yr39: Float = aRelativeTo114.yr;
                                            var value187: Float = cy77 + aRelativeTo114.yr;
                                            var hei20: Float = aRelativeTo114.hei;
                                            value185 = value187 * 24.0 - aRelativeTo114.hei * 0.5 + a.y;
                                        }
                                    }
                                    var e1Cx23: Int = e2.cx;
                                    var e1Cx24: Float = e2.cx;
                                    var e1Xr12: Float = e2.xr;
                                    var value188: Float = (e1Cx24 + e2.xr) * 24.0;
                                    var e1Cy23: Int = e2.cy;
                                    var e1Cy24: Float = e2.cy;
                                    var e1Yr12: Float = e2.yr;
                                    var value189: Float = (e1Cy24 + e2.yr) * 24.0;
                                    var e1Hei20: Float = e2.hei;
                                    var value190: Float = value189 - e2.hei * 0.5;
                                    var aWidPx27: Float = a.widPx;
                                    var value191: Float = a.widPx / 24.0 * 24.0 * 0.5;
                                    var e1Radius15: Float = e2.radius;
                                    var value192: Float = value191 + e2.radius;
                                    var aWidPx28: Float = a.widPx;
                                    var wid: Float = a.widPx / 24.0;
                                    var e1Radius16: Float = e2.radius;
                                    flag16 = (value183 - value188) * (value183 - value188) + (value185 - value190) * (value185 - value190) <= value192 * (wid * 24.0 * 0.5 + e2.radius);
                                } else {
                                    var value194: Float;
                                    if (a.relativeTo == null) {
                                        value194 = a.x;
                                    } else {
                                        var aRelativeTo115: Entity = a.relativeTo;
                                        var cx40: Int = aRelativeTo115.cx;
                                        var cx41: Float = aRelativeTo115.cx;
                                        var xr21: Float = aRelativeTo115.xr;
                                        var value195: Float = cx41 + aRelativeTo115.xr;
                                        var aRelativeTo116: Entity = a.relativeTo;
                                        value194 = value195 * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var e1Cx25: Int = e2.cx;
                                    var e1Cx26: Float = e2.cx;
                                    var e1Xr13: Float = e2.xr;
                                    var value196: Float = (e1Cx26 + e2.xr) * 24.0;
                                    var aWidPx29: Float = a.widPx;
                                    var value197: Float = value194 - a.widPx * 0.5;
                                    var e1Radius17: Float = e2.radius;
                                    var flag21: Bool;
                                    if (value196 >= value197 - e2.radius * 0.75) {
                                        var value198: Float;
                                        if (a.relativeTo == null) {
                                            value198 = a.x;
                                        } else {
                                            var aRelativeTo117: Entity = a.relativeTo;
                                            var cx42: Int = aRelativeTo117.cx;
                                            var cx43: Float = aRelativeTo117.cx;
                                            var xr22: Float = aRelativeTo117.xr;
                                            var value199: Float = cx43 + aRelativeTo117.xr;
                                            var aRelativeTo118: Entity = a.relativeTo;
                                            value198 = value199 * 24.0 + a.x * a.relativeTo.dir;
                                        }
                                        var e1Cx27: Int = e2.cx;
                                        var e1Cx28: Float = e2.cx;
                                        var e1Xr14: Float = e2.xr;
                                        var value200: Float = e1Cx28 + e2.xr;
                                        var aWidPx30: Float = a.widPx;
                                        var value201: Float = value198 + a.widPx * 0.5;
                                        var e1Radius18: Float = e2.radius;
                                        flag21 = value200 * 24.0 < value201 + e2.radius * 0.75;
                                    } else {
                                        flag21 = false;
                                    }
                                    var flag22: Bool;
                                    if (flag21) {
                                        var value202: Float;
                                        if (a.relativeTo == null) {
                                            value202 = a.y;
                                        } else {
                                            var aRelativeTo119: Entity = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var aRelativeTo120: Entity = a.relativeTo;
                                                var cy78: Int = aRelativeTo120.cy;
                                                var cy79: Float = aRelativeTo120.cy;
                                                var yr40: Float = aRelativeTo120.yr;
                                                var value203: Float = cy79 + aRelativeTo120.yr;
                                                var aRelativeTo121: Entity = a.relativeTo;
                                                value202 = value203 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var aRelativeTo122: Entity = a.relativeTo;
                                                var cy80: Int = aRelativeTo122.cy;
                                                var cy81: Float = aRelativeTo122.cy;
                                                var yr41: Float = aRelativeTo122.yr;
                                                var value204: Float = cy81 + aRelativeTo122.yr;
                                                var hei21: Float = aRelativeTo122.hei;
                                                value202 = value204 * 24.0 - aRelativeTo122.hei * 0.5 + a.y;
                                            }
                                        }
                                        var e1Cy25: Int = e2.cy;
                                        var e1Cy26: Float = e2.cy;
                                        var e1Yr13: Float = e2.yr;
                                        var value205: Float = (e1Cy26 + e2.yr) * 24.0;
                                        var e1Hei21: Float = e2.hei;
                                        var value206: Float = value205 - e2.hei * 0.5;
                                        var aHeiPx11: Float = a.heiPx;
                                        var value207: Float = value202 - a.heiPx * 0.5;
                                        var e1Radius19: Float = e2.radius;
                                        flag22 = value206 >= value207 - e2.radius * 0.75;
                                    } else {
                                        flag22 = false;
                                    }
                                    if (flag22) {
                                        var value208: Float;
                                        if (a.relativeTo == null) {
                                            value208 = a.y;
                                        } else {
                                            var aRelativeTo123: Entity = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var aRelativeTo124: Entity = a.relativeTo;
                                                var cy82: Int = aRelativeTo124.cy;
                                                var cy83: Float = aRelativeTo124.cy;
                                                var yr42: Float = aRelativeTo124.yr;
                                                var value209: Float = cy83 + aRelativeTo124.yr;
                                                var aRelativeTo125: Entity = a.relativeTo;
                                                value208 = value209 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var aRelativeTo126: Entity = a.relativeTo;
                                                var cy84: Int = aRelativeTo126.cy;
                                                var cy85: Float = aRelativeTo126.cy;
                                                var yr43: Float = aRelativeTo126.yr;
                                                var value210: Float = cy85 + aRelativeTo126.yr;
                                                var hei22: Float = aRelativeTo126.hei;
                                                value208 = value210 * 24.0 - aRelativeTo126.hei * 0.5 + a.y;
                                            }
                                        }
                                        var e1Cy27: Int = e2.cy;
                                        var e1Cy28: Float = e2.cy;
                                        var e1Yr14: Float = e2.yr;
                                        var value211: Float = (e1Cy28 + e2.yr) * 24.0;
                                        var e1Hei22: Float = e2.hei;
                                        var value212: Float = value211 - e2.hei * 0.5;
                                        var aHeiPx12: Float = a.heiPx;
                                        var value213: Float = value208 + a.heiPx * 0.5;
                                        var e1Radius20: Float = e2.radius;
                                        flag16 = value212 < value213 + e2.radius * 0.75;
                                    } else {
                                        flag16 = false;
                                    }
                                }
                            }
                        } else {
                            flag16 = false;
                        }
                    } else {
                        flag16 = false;
                    }
                    if (flag16) {
                        this.onTouchOtherMobs(e2);
                    }
                }
            }
        }
    }

    public override function execute(ratio: Null<Float> = 1.0): Void {
        if (this.interruptIfCannotUseAnymore && (!this._canUse() || !this._canUseOn((cast this.owner : en.Mob).aTarget))) {
            return;
        }
        var a: tool.Area = this.chargeArea;
        super.execute(ratio);
        this.announced = false;
        this.onChargingArea(a, 1.0);
        this.executeOnArea(a);
        if (!this.ignoreGlobalCD) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.setF("globalSkillCD", (cast 1) * (cast this.owner : en.Mob).multGlobalCD * this.owner.cd.baseFps, false);
        }
    }

    public function announce(): Void {
        this.announced = true;
        if (this.hasAnnounceFx) {
            var flag: Bool;
            if (this.owner._level.viewport != null) {
                var viewport: Viewport;
                viewport = this.owner._level.viewport;
                var headX: Float = this.owner.get_headX();
                var headY: Float = this.owner.get_headY();
                var dx: Float = headX - viewport.x;
                if (((viewport.wid >> 1) + -25 : Float) >= (dx < 0.0 ? -dx : dx)) {
                    var dy: Float = headY - viewport.y;
                    flag = (dy < 0.0 ? -dy : dy) <= ((viewport.hei >> 1) + -25 : Float);
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
            if (flag) {
                this.owner._level.fx.attackAnnounce(this.owner);
            } else {
                this.owner._level.fx.attackAnnounceOutOfScreen(this.owner, null, null, this.owner._level.viewport);
            }
        }
        this.onAnnounce();
    }

    public function onBeforePrepare(): Void {
        this.dynOnBeforePrepare();
    }

    public function needFacing(): Bool {
        return this.dynNeedFacing();
    }

    public function onAnnounce(): Void {
        this.dynOnAnnounce();
    }

    public function onChargingArea(area: tool.Area, ratio: Float): Void {
        this.dynOnChargingArea(area, ratio);
    }

    public function onTouchEntity(e: Entity): Void {
        this.dynOnTouchEntity(e);
    }

    public function onTouchOtherMobs(e: Entity): Void {
        this.dynOnTouchOtherMobs(e);
    }

    public override function update(): Void {
        if (this.owner.life <= 0) {
            return;
        }
        if (this.chargeF > 0.0 && this.interruptOnNoTarget && (cast this.owner : en.Mob).aTarget == null) {
            super.interrupt();
        }
        if (this.chargeF > 0.0 && !this.allowInAir && !this.owner.cd.has("onGroundRecent")) {
            super.interrupt();
        }
        if (this.chargeF > 0.0 && !this.owner.canUpdate()) {
            super.interrupt();
        }
        super.update();
        if (super.isReady() && !this.manual && this.owner.canUpdate() && (this.allowInAir || this.owner.cd.has("onGroundRecent")) && !this.owner.cd.has("walkBounceJumping") && (cast this.owner : en.Mob).aTarget != null && !(cast this.owner : en.Mob).aTarget.destroyed && (cast this.owner : en.Mob).queuedOldSkill == null && this._canUse() && (!(cast this.owner : en.Mob).hasSkillCharging() || this.canCancelOtherSkills) && (!(cast this.owner : en.Mob).aiLocked() || (cast this.owner : en.Mob).hasSkillCharging() && this.canCancelOtherSkills) && (!this.owner.cd.has("globalSkillCD") || this.ignoreGlobalCD) && !this.owner.isUnconscious()) {
            if (this.owner.affects[23].length <= 0) {
                if (this.owner.affects[9].length <= 0 && this.getTouchingAreaFor((cast this.owner : en.Mob).aTarget) != null && this._canUseOn((cast this.owner : en.Mob).aTarget) && !this.hasSanctuaryProtection((cast this.owner : en.Mob).aTarget)) {
                    var flag: Bool;
                    if (this.needFacing()) {
                        var owner: Entity;
                        owner = this.owner;
                        var aTarget: Entity;
                        aTarget = (cast this.owner : en.Mob).aTarget;
                        var dir: Int;
                        dir = owner.dir;
                        var dir3: Int = (aTarget == null ? owner.dir : ((aTarget.cx + aTarget.xr) * 24.0 < (owner.cx + owner.xr) * 24.0 ? -1 : 1));
                        flag = dir != dir3;
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        (cast this.owner : en.Mob).lookAtDelayed((cast this.owner : en.Mob).aTarget);
                    } else {
                        this.prepareOnOwnerTarget(null, null);
                    }
                }
            }
        }
        if (this.chargeF > 0.0) {
            if (!this.announced) {
                var framesToSec: Float = (this.chargeF > 0.0 ? super.framesToSec(this.chargeF) : 0.0);
                if (Const.value0("MobAttackAnnounce") * super.getCastSpeed() >= framesToSec) {
                    this.announce();
                }
            }
            var framesToSec2: Float = (this.chargeF > 0.0 ? super.framesToSec(this.chargeF) : 0.0);
            if (Const.value0("MobAttackAnnounce") + 0.2 >= framesToSec2) {
                var ownerCd2: tool.Cooldown = this.owner.cd;
                var ownerCd: tool.Cooldown = this.owner.cd;
                var framesToSec3: Float = (this.chargeF > 0.0 ? super.framesToSec(this.chargeF) : 0.0);
                ownerCd2.setF("imminentAtk", (framesToSec3 + 0.2) * ownerCd.baseFps, false);
            }
            var value: Float;
            if (this.chargeF <= 0.01) {
                value = 1.0;
            } else {
                var value2: Float = 1.0 - this.chargeF / (this.chargeMaxF * this.chargeMul);
                value = (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2));
            }
            this.onChargingArea(this.chargeArea, value);
        }
    }

    public function hasSanctuaryProtection(e: Entity): Bool {
        var roomAt: Room;
        if (e.inSanctuaryRoom((cast this.owner : en.Mob))) {
            var owner: en.Mob = (cast this.owner : en.Mob);
            if (owner._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (owner._level == null ? null : owner._level.map);
                roomAt = levelMap.getRoomAt(owner.cx, owner.cy);
            }
        } else {
            return false;
        }
        var roomAt2: Room;
        if (e._level == null) {
            roomAt2 = null;
        } else {
            var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
            roomAt2 = levelMap2.getRoomAt(e.cx, e.cy);
        }
        return roomAt != roomAt2;
    }
}

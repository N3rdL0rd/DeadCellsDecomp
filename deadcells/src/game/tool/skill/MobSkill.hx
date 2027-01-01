// This file has been completely decompiled.
package tool.skill;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;

class MobSkill extends tool.skill.Skill {
    public var infos: { var area: Array<Rows.MobRowNewSkillArea>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<Rows.MobRowNewSkillCommonEffects>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<Rows.MobNewSkillFxRow>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<Rows.MobRowNewSkillProjectile>; var props: Rows.MobSkillRowProps; var sfx: Array<Rows.MobRowNewSkillSfx>; var triggerFlags: Int; };
    public var index: Int;
    public var hasAnnounceFx: Bool;
    public var announced: Bool;
    public var manual: Bool;
    public var allowInAir: Bool;
    public var allowSameSkillNearby: Bool;
    public var ignoreGlobalCD: Bool;
    public var canCancelOtherSkills: Bool;
    public var canTriggerThroughWalls: Bool;
    public var interruptIfCannotUseAnymore: Bool;
    public var PREVENT_SAME_SKILL_RANGE: Int;

    public dynamic function getSameSkillLockDuration(chargeF: Float, cooldownF: Float): Float {
        return (chargeF + cooldownF) * 0.6;
    }

    public var interruptOnNoTarget: Bool;

    public function new(id: String, ownerMob: en.Mob, autoGetInf: Bool = true) {
        this.interruptOnNoTarget = true;
        this.PREVENT_SAME_SKILL_RANGE = 5;
        this.interruptIfCannotUseAnymore = false;
        this.canTriggerThroughWalls = false;
        this.canCancelOtherSkills = false;
        this.ignoreGlobalCD = false;
        this.allowSameSkillNearby = false;
        this.allowInAir = false;
        this.manual = false;
        this.announced = false;
        this.hasAnnounceFx = true;
        super(id, ownerMob);
        this.index = 0;
        while (true) {
            var index: Int = this.index;
            if (ownerMob._infos == null) {
                ownerMob._infos = Data.mob.byId.get(ownerMob.type);
            }
            if (index >= ownerMob._infos.newSkill.length) {
                break;
            }
            if (ownerMob._infos == null) {
                ownerMob._infos = Data.mob.byId.get(ownerMob.type);
            }
            if (ownerMob._infos.newSkill[this.index].id == id) {
                break;
            }
            this.index++;
        }
        if (autoGetInf) {
            this.infos = ownerMob.getSkillInfos(id);
            this.useMobSkillInfos(this.infos);
            ownerMob.skills.push(this);
        }
    }

    public override function createAttackData(): tool.atk.AttackData {
        return tool.atk.AttackUtils.createFromMob(this.owner, this.damage, null);
    }

    public function canUse(): Bool {
        return true;
    }

    public function canUseOn(e: Entity): Bool {
        return this.canUse();
    }

    public override function useMobSkillInfos(inf: { var area: Array<Rows.MobRowNewSkillArea>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<Rows.MobRowNewSkillCommonEffects>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<Rows.MobNewSkillFxRow>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<Rows.MobRowNewSkillProjectile>; var props: Rows.MobSkillRowProps; var sfx: Array<Rows.MobRowNewSkillSfx>; var triggerFlags: Int; }): Void {
        super.useMobSkillInfos(inf);
        this.hasAnnounceFx = inf.triggerFlags & ((cast 1 : Int) << 0) == 0;
        this.manual = inf.triggerFlags & ((cast 1 : Int) << 1) != 0;
        this.allowInAir = inf.triggerFlags & ((cast 1 : Int) << 2) != 0;
        this.allowSameSkillNearby = inf.triggerFlags & ((cast 1 : Int) << 3) != 0;
        this.ignoreGlobalCD = inf.triggerFlags & ((cast 1 : Int) << 4) != 0;
        this.canCancelOtherSkills = inf.triggerFlags & ((cast 1 : Int) << 5) != 0;
        this.canTriggerThroughWalls = inf.triggerFlags & ((cast 1 : Int) << 6) != 0;
    }

    public function getTouchingAreaFor(e: Entity, ignoreNoTrigger: Bool = false): tool.skill.SkillArea {
        var flag: Bool;
        var flag2: Bool;
        var mobById: haxe.ds.StringMap<Dynamic>;
        if (this.owner != null) {
            var owner3: Entity = this.owner;
            flag = !(owner3.life > 0 && !owner3.destroyed);
        } else {
            flag = true;
        }
        if (flag || e == null || e.life <= 0 || e.destroyed) {
            return null;
        }
        if (!this.canTriggerThroughWalls) {
            var owner4: Entity = this.owner;
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = owner4;
            var hasColl: Bool;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (owner4._level == null ? null : owner4._level.map);
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
            var flag3: Bool;
            if (hasColl) {
                flag3 = (cast owner4 : Entity).sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || (cast owner4 : Entity).sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var ownerCx: Int = Std.int((owner4.cx + owner4.xr) * 24.0 / 24.0);
                var ownerCenterCy: Int = Std.int(((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5) / 24.0);
                var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n5: Int = ownerCx;
                    var n6: Int = ownerCenterCy;
                    var n7: Int = eCx;
                    var n8: Int = eCenterCy;
                    var levelMap2: LevelMap = (owner4._level == null ? null : owner4._level.map);
                    var flag4: Bool;
                    if (!(ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) || levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                        if (rtFlag) {
                            var levelMap3: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            if (ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) {
                                if (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                                        var rtIndex = ownerCenterCy - 1;
                                        flag4 = ownerCx >= 0 && ownerCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap4: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var rtLimit2: Int = cast(rtLimit, Int);
                        var cellIdx: Int = ownerCx + ownerCenterCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap5: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var flag7: Bool;
                        if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                var levelMap6: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                            var rtIndex = eCenterCy - 1;
                                            flag7 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap7: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var rtLimit3: Int = cast(rtLimit, Int);
                            var cellIdx: Int = eCx + eCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag8 = true; } else { flag8 = false; }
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
                        var absY: Int = diff4 < 0 ? -diff4 : diff4;
                        var absY2: Int = Math.floor(absY);
                        var n19: Int = Math.floor(diff3 / 2.0);
                        var n20: Int = n6;
                        var n21: Int = (n6 < n8 ? 1 : -1);
                        var flag10: Bool = true;
                        if (flag9) {
                            for (i in n5...(n7 + 1)) {
                                var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var flag11: Bool;
                                if (!(n20 >= 0 && n20 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n20 >= 0 && n20 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n20 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n20 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        var levelMap9: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        if (n20 >= 0 && n20 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n20 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n20, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag11 = n20 >= 0 && n20 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n20 + (rtIndex) * levelMap9.wid] & 512 != 0;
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
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit4: Int = cast(rtLimit, Int);
                                    var cellIdx: Int = n20 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
                                    break;
                                }
                                n19 -= absY2;
                                if (n19 < 0) {
                                    n20 += n21;
                                    n19 += diff3;
                                }
                            }
                        } else {
                            for (i2 in n5...(n7 + 1)) {
                                var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n20 >= 0 && n20 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n20 >= 0 && n20 < levelMap11.hei ? levelMap11.collisions[i2 + n20 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n20 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        var levelMap12: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        if (i2 >= 0 && i2 < levelMap12.wid && n20 >= 0 && n20 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n20 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n20 + 1)) {
                                                    var rtIndex = n20 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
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
                                    var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit5: Int = cast(rtLimit, Int);
                                    var cellIdx: Int = i2 + n20 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
                                    break;
                                }
                                n19 -= absY2;
                                if (n19 < 0) {
                                    n20 += n21;
                                    n19 += diff3;
                                }
                            }
                        }
                        flag3 = flag10;
                    }
                } else {
                    var n24: Int = ownerCx;
                    var n25: Int = ownerCenterCy;
                    var n26: Int = eCx;
                    var n27: Int = eCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                        flag3 = false;
                    } else {
                        var diff: Int = eCenterCy - ownerCenterCy;
                        var diff2: Int = eCx - ownerCx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool = absDiff > absDiff2;
                        if (flag15) {
                            n24 = ownerCenterCy;
                            n25 = ownerCx;
                            n26 = eCenterCy;
                            n27 = eCx;
                        }
                        if (n26 < n24) {
                            var n32: Int = n24;
                            n24 = n26;
                            n26 = n32;
                            var n33: Int = n25;
                            n25 = n27;
                            n27 = n33;
                        }
                        var diff3: Int = n26 - n24;
                        var diff4: Int = n27 - n25;
                        var absX: Int = diff4 < 0 ? -diff4 : diff4;
                        var absX2: Int = Math.floor(absX);
                        var n36: Int = Math.floor(diff3 / 2.0);
                        var n37: Int = n25;
                        var n38: Int = (n25 < n27 ? 1 : -1);
                        var flag16: Bool = true;
                        if (flag15) {
                            for (i3 in n24...(n26 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n37, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                n36 -= absX2;
                                if (n36 < 0) {
                                    n37 += n38;
                                    n36 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n24...(n26 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n37)) {
                                    flag16 = false;
                                    break;
                                }
                                n36 -= absX2;
                                if (n36 < 0) {
                                    n37 += n38;
                                    n36 += diff3;
                                }
                            }
                        }
                        flag3 = flag16;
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
        for (area in this.areas) {
            if (ignoreNoTrigger && area.noTrigger) {
                continue;
            }
            var flag17: Bool;
            if (area.touches(e)) {
                if (e.affects[48].length > 0 && !e.invisibilitySuspended()) {
                    if (Std.is(this.owner, en.Mob)) {
                        var owner2: en.Mob = (cast this.owner : en.Mob);
                        if (owner2._infos == null) {
                            mobById = Data.mob.byId;
                            owner2._infos = mobById.get(owner2.type);
                        }
                        flag17 = owner2._infos.genTags & 1 << (2 : Int) != 0;
                    } else {
                        flag17 = false;
                    }
                } else {
                    flag17 = true;
                }
            } else {
                flag17 = false;
            }
            if (flag17) {
                return area;
            }
        }
        return null;
    }

    public override function prepare(data: Null<Int>): Bool {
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
                    var owner3: Entity;
                    owner3 = this.owner;
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float;
                        dx = owner3.cx + owner3.xr - (e.cx + e.xr);
                        var ownerCenterY: Float;
                        ownerCenterY = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        distSq = dx * dx + ownerCenterY * ownerCenterY;
                    }
                    flag2 = distSq <= this.PREVENT_SAME_SKILL_RANGE * this.PREVENT_SAME_SKILL_RANGE;
                } else {
                    flag2 = true;
                }
                if (flag2) {
                    continue;
                }
                var otherSkill: tool.skill.Skill;
                otherSkill = e.getSkill(this.id);
                if (otherSkill.chargeF > 0.0) {
                    continue;
                }
                var sameSkillLock: Float;
                sameSkillLock = this.getSameSkillLockDuration(otherSkill.chargeMaxF, otherSkill.cooldownMaxF);
                otherSkill.cooldownF = sameSkillLock;
            }
        }
        var owner4: en.Mob = (cast this.owner : en.Mob);
        if (owner4.delayedVolte != null) {
            owner4.onDelayedVolteCancel();
            owner4.delayedVolte = null;
        }
        if (ui.Console.ME.flags.exists("area")) {
            this.debugAreas();
        }
        this.announced = false;
        return super.prepare(data);
    }

    public function debugAreas(): Void {
        for (a in this.areas) {
            pr.Game.ME.curLevel.fx.debugArea(a.area, a.touches((cast this.owner : en.Mob).aTarget) ? 0x00ff00 : 0xff0000);
        }
    }

    public override function onTouchAllies(skillArea: tool.skill.SkillArea, allies: Array<Entity>): Void {
        for (ally in allies) {
            this.onTouchOtherMob(ally);
        }
    }

    public function onTouchOtherMob(mob: Entity): Void {
    }

    public override function execute(ratio: Null<Float> = 1.0): Void {
        if (this.interruptIfCannotUseAnymore && !this.canUseOn((cast this.owner : en.Mob).aTarget)) {
            return;
        }
        super.execute(ratio);
        this.announced = false;
        if (!this.ignoreGlobalCD) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.setF("globalSkillCD", (cast 1) * (cast this.owner : en.Mob).multGlobalCD * this.owner.cd.baseFps, false);
        }
    }

    public override function executeAreas(): Void {
        super.executeAreas();
        if (ui.Console.ME.flags.exists("area")) {
            this.debugAreas();
        }
    }

    public function announce(): Void {
        this.announced = true;
        if (this.hasAnnounceFx) {
            var flag: Bool;
            if (this.owner._level.viewport != null) {
                var viewport: Viewport;
                viewport = this.owner._level.viewport;
                var headX: Float;
                headX = this.owner.get_headX();
                var headY: Float;
                headY = this.owner.get_headY();
                var dx: Float;
                dx = headX - viewport.x;
                if (((viewport.wid >> 1) + -25 : Float) >= (dx < 0.0 ? -dx : dx)) {
                    var dy: Float;
                    dy = headY - viewport.y;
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
    }

    public function needFacing(): Bool {
        return true;
    }

    public function onAnnounce(): Void {
    }

    public override function update(): Void {
        if (this.owner.life <= 0) {
            return;
        }
        var ownerAsMob: en.Mob = (cast this.owner : en.Mob);
        if (this.chargeF > 0.0) {
            var noTargetInterrupt: Bool = this.interruptOnNoTarget && ownerAsMob.aTarget == null;
            var inAirInterrupt: Bool = !this.allowInAir && !this.owner.cd.has("onGroundRecent");
            var cantUpdate: Bool = !this.owner.canUpdate();
            if (noTargetInterrupt || inAirInterrupt || cantUpdate) {
                super.interrupt();
            }
        }
        super.update();
        this.checkForPrepare();
    }

    public function checkForPrepare(): Void {
        var ownerAsMob: en.Mob = (cast this.owner : en.Mob);
        var isReady: Bool = !this.manual && super.isReady() && this.owner.canUpdate();
        if (!isReady) {
            return;
        }
        var hasTarget: Bool = ownerAsMob.aTarget != null && !ownerAsMob.aTarget.destroyed;
        if (!hasTarget) {
            return;
        }
        var hasQueuedSkill: Bool = ownerAsMob.queuedSkill != null;
        if (hasQueuedSkill) {
            return;
        }
        var hasOtherSkillCharging: Bool = ownerAsMob.hasSkillCharging() && !this.canCancelOtherSkills;
        if (hasOtherSkillCharging) {
            return;
        }
        var isAiLocked: Bool = ownerAsMob.aiLocked() && (!ownerAsMob.hasSkillCharging() || !this.canCancelOtherSkills);
        if (isAiLocked) {
            return;
        }
        var isInGlobalCD: Bool = this.owner.cd.has("globalSkillCD") && !this.ignoreGlobalCD;
        if (isInGlobalCD) {
            return;
        }
        var hasRestrictingStatusEffect: Bool = (!this.owner.isUnconscious() ? this.owner.affects[23].length > 0 || this.owner.affects[9].length > 0 : true);
        if (hasRestrictingStatusEffect) {
            return;
        }
        var isWalkBounceJumping: Bool = this.owner.cd.has("walkBounceJumping") && !this.allowInAir && !this.owner.cd.has("onGroundRecent");
        if (isWalkBounceJumping) {
            return;
        }
        var targetHasSanctuaryProtection: Bool = this.hasSanctuaryProtection(ownerAsMob.aTarget);
        if (targetHasSanctuaryProtection) {
            return;
        }
        var canUseOnTarget: Bool = this.getTouchingAreaFor(ownerAsMob.aTarget, true) != null && this.canUseOn(ownerAsMob.aTarget);
        if (!canUseOnTarget) {
            return;
        }
        var flag: Bool;
        if (this.needFacing()) {
            var owner: Entity = this.owner;
            var ownerAsMobATarget: Entity = ownerAsMob.aTarget;
            var dir: Int = owner.dir;
            var dir3: Int = (ownerAsMobATarget == null ? owner.dir : ((ownerAsMobATarget.cx + ownerAsMobATarget.xr) * 24.0 < (owner.cx + owner.xr) * 24.0 ? -1 : 1));
            flag = dir != dir3;
        } else {
            flag = false;
        }
        if (flag) {
            ownerAsMob.lookAtDelayed(ownerAsMob.aTarget);
        } else {
            this.prepare(null);
        }
    }

    public override function chargeUpdate(): Void {
        super.chargeUpdate();
        if (this.chargeF < 0.0) {
            return;
        }
        if (!this.announced) {
            var framesToSec: Float = (this.chargeF > 0.0 ? super.framesToSec(this.chargeF) : 0.0);
            if (Const.value0("MobAttackAnnounce") * super.getCastSpeed() >= framesToSec) {
                this.announce();
            }
        }
        var framesToSec2: Float = (this.chargeF > 0.0 ? super.framesToSec(this.chargeF) : 0.0);
        if (Const.value0("MobAttackAnnounce") + 0.2 >= framesToSec2) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var framesToSec3: Float = (this.chargeF > 0.0 ? super.framesToSec(this.chargeF) : 0.0);
            ownerCd.setF("imminentAtk", (framesToSec3 + 0.2) * ownerCd2.baseFps, false);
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

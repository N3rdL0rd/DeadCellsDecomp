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
                var n: Int = Std.int((owner4.cx + owner4.xr) * 24.0 / 24.0);
                var n2: Int = Std.int(((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5) / 24.0);
                var n3: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var n4: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n5: Int = n;
                    var n6: Int = n2;
                    var n7: Int = n3;
                    var n8: Int = n4;
                    var levelMap2: LevelMap = (owner4._level == null ? null : owner4._level.map);
                    var flag4: Bool;
                    if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
                        if (rtFlag) {
                            var levelMap3: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                                if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n, n2 + 1)) {
                                        var rtIndex = n2 - 1;
                                        flag4 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                        var n9: Int = n + n2 * levelMap4.wid;
                        if (n9 >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap4.fastSpots[n9];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap5: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var flag7: Bool;
                        if (!(n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) || levelMap5.hasColl(n3, n4) && levelMap5.collisions[n3 + n4 * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                var levelMap6: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                                    if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n3, n4 + 1)) {
                                            var rtIndex = n4 - 1;
                                            flag7 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                            var n10: Int = n3 + n4 * levelMap7.wid;
                            if (n10 >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags = levelMap7.fastSpots[n10];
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
                        var n11: Int = n4 - n2;
                        var n12: Int = n3 - n;
                        var n13: Int = (n11 < 0 ? -n11 : n11);
                        var n14: Int = (n12 < 0 ? -n12 : n12);
                        var flag9: Bool = n13 > n14;
                        if (flag9) {
                            n5 = n2;
                            n6 = n;
                            n7 = n4;
                            n8 = n3;
                        }
                        if (n7 < n5) {
                            var n15: Int = n5;
                            n5 = n7;
                            n7 = n15;
                            var n16: Int = n6;
                            n6 = n8;
                            n8 = n16;
                        }
                        var n17: Int = n7 - n5;
                        var n18: Int = n8 - n6;
                        var absY: Int = n18 < 0 ? -n18 : n18;
                        var absY2: Int = Math.floor(absY);
                        var n19: Int = Math.floor(n17 / 2.0);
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
                                    var n22: Int = n20 + i * levelMap10.wid;
                                    if (n22 >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags = levelMap10.fastSpots[n22];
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
                                    n19 += n17;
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
                                    var n23: Int = i2 + n20 * levelMap13.wid;
                                    if (n23 >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags = levelMap13.fastSpots[n23];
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
                                    n19 += n17;
                                }
                            }
                        }
                        flag3 = flag10;
                    }
                } else {
                    var n24: Int = n;
                    var n25: Int = n2;
                    var n26: Int = n3;
                    var n27: Int = n4;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                        flag3 = false;
                    } else {
                        var n28: Int = n4 - n2;
                        var n29: Int = n3 - n;
                        var n30: Int = (n28 < 0 ? -n28 : n28);
                        var n31: Int = (n29 < 0 ? -n29 : n29);
                        var flag15: Bool = n30 > n31;
                        if (flag15) {
                            n24 = n2;
                            n25 = n;
                            n26 = n4;
                            n27 = n3;
                        }
                        if (n26 < n24) {
                            var n32: Int = n24;
                            n24 = n26;
                            n26 = n32;
                            var n33: Int = n25;
                            n25 = n27;
                            n27 = n33;
                        }
                        var n34: Int = n26 - n24;
                        var n35: Int = n27 - n25;
                        var absX: Int = n35 < 0 ? -n35 : n35;
                        var absX2: Int = Math.floor(absX);
                        var n36: Int = Math.floor(n34 / 2.0);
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
                                    n36 += n34;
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
                                    n36 += n34;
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
                    var value: Float;
                    if (e == null) {
                        value = 99999.0;
                    } else {
                        var value2: Float;
                        value2 = owner3.cx + owner3.xr - (e.cx + e.xr);
                        var value3: Float;
                        value3 = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        value = value2 * value2 + value3 * value3;
                    }
                    flag2 = value <= this.PREVENT_SAME_SKILL_RANGE * this.PREVENT_SAME_SKILL_RANGE;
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
            ownerCd._setF(329252864, (cast 1) * (cast this.owner : en.Mob).multGlobalCD * this.owner.cd.baseFps, false);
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
                var value: Float;
                value = headX - viewport.x;
                if (((viewport.wid >> 1) + -25 : Float) >= (value < 0.0 ? -value : value)) {
                    var value2: Float;
                    value2 = headY - viewport.y;
                    flag = (value2 < 0.0 ? -value2 : value2) <= ((viewport.hei >> 1) + -25 : Float);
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
            var inAirInterrupt: Bool = !this.allowInAir && !this.owner.cd.fastCheck.exists(39845888);
            var ownerCannotUpdate: Bool = !this.owner.canUpdate();
            if (noTargetInterrupt || inAirInterrupt || ownerCannotUpdate) {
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
        var isInGlobalCD: Bool = this.owner.cd.fastCheck.exists(329252864) && !this.ignoreGlobalCD;
        if (isInGlobalCD) {
            return;
        }
        var hasRestrictingStatusEffect: Bool = (!this.owner.isUnconscious() ? this.owner.affects[23].length > 0 || this.owner.affects[9].length > 0 : true);
        if (hasRestrictingStatusEffect) {
            return;
        }
        var isWalkBounceJumping: Bool = this.owner.cd.fastCheck.exists(715128832) && !this.allowInAir && !this.owner.cd.fastCheck.exists(39845888);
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
            if (0.32 * super.getCastSpeed() >= framesToSec) {
                this.announce();
            }
        }
        var framesToSec2: Float = (this.chargeF > 0.0 ? super.framesToSec(this.chargeF) : 0.0);
        if (0.32 + 0.2 >= framesToSec2) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var framesToSec3: Float = (this.chargeF > 0.0 ? super.framesToSec(this.chargeF) : 0.0);
            ownerCd._setF(580911104, (framesToSec3 + 0.2) * ownerCd2.baseFps, false);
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

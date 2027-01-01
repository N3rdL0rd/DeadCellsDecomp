// This file has been completely decompiled.
package tool.skill;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;

class MobSkill extends tool.skill.Skill {
    public var infos: Data.Mob_newSkill;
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
            if (index >= ownerMob.infos.newSkill.length) {
                break;
            }
            if (ownerMob.infos.newSkill[this.index].id == id) {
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

    public override function useMobSkillInfos(inf: Data.Mob_newSkill): Void {
        super.useMobSkillInfos(inf);
        this.hasAnnounceFx = !inf.triggerFlags.has(Data.Mob_newSkill_triggerFlags.DisableAnnounce);
        this.manual = inf.triggerFlags.has(Data.Mob_newSkill_triggerFlags.Manual);
        this.allowInAir = inf.triggerFlags.has(Data.Mob_newSkill_triggerFlags.AllowInAir);
        this.allowSameSkillNearby = inf.triggerFlags.has(Data.Mob_newSkill_triggerFlags.AllowSameSkillNearby);
        this.ignoreGlobalCD = inf.triggerFlags.has(Data.Mob_newSkill_triggerFlags.IgnoreGlobalCD);
        this.canCancelOtherSkills = inf.triggerFlags.has(Data.Mob_newSkill_triggerFlags.CanCancelOtherSkills);
        this.canTriggerThroughWalls = inf.triggerFlags.has(Data.Mob_newSkill_triggerFlags.CanTriggerThroughWalls);
    }

    public function getTouchingAreaFor(e: Entity, ignoreNoTrigger: Bool = false): tool.skill.SkillArea {
        var mobById: haxe.ds.StringMap<Dynamic>;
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
        if (!this.canTriggerThroughWalls) {
            var flag3: Bool;
            flag3 = this.owner.sightCheck(e);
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
                        flag17 = owner2._infos.genTags.has(Data.Mob_genTags.WorldBoss);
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
                    var owner3: Entity = this.owner;
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float = owner3.cx + owner3.xr - (e.cx + e.xr);
                        var ownerCenterY: Float = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        distSq = dx * dx + ownerCenterY * ownerCenterY;
                    }
                    flag2 = distSq <= this.PREVENT_SAME_SKILL_RANGE * this.PREVENT_SAME_SKILL_RANGE;
                } else {
                    flag2 = true;
                }
                if (flag2) {
                    continue;
                }
                var otherSkill: tool.skill.Skill = e.getSkill(this.id);
                if (otherSkill.chargeF > 0.0) {
                    continue;
                }
                var sameSkillLock: Float = this.getSameSkillLockDuration(otherSkill.chargeMaxF, otherSkill.cooldownMaxF);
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
            ownerCd.setF("globalSkillCD", (cast Const.value0("GlobalMobAttackCD")) * (cast this.owner : en.Mob).multGlobalCD * this.owner.cd.baseFps, false);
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
                var levelMap: LevelMap = owner.getLevelMap();
                roomAt = levelMap.getRoomAt(owner.cx, owner.cy);
            }
        } else {
            return false;
        }
        var roomAt2: Room;
        if (e._level == null) {
            roomAt2 = null;
        } else {
            var levelMap2: LevelMap = e.getLevelMap();
            roomAt2 = levelMap2.getRoomAt(e.cx, e.cy);
        }
        return roomAt != roomAt2;
    }
}

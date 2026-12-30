// This file has been completely decompiled.
package tool.hero;

class HeroMainSkillsManager extends tool.HeroManager {
    @:s public var skills: Array<tool.Cooldown.HeroMainSkill>;
    @:s public var blackBoards: Array<tool.mainSkills.blackboards.MainSkillBlackBoard>;

    public function new(h: en.Hero, game: pr.Game) {
        super(h);
        this.skills = ([] : Array<tool.Cooldown.HeroMainSkill>);
        this.blackBoards = ([] : Array<tool.mainSkills.blackboards.MainSkillBlackBoard>);
        var skills: Array<Data.Hero_skills> = cast this.hero.get_infos().skills;
        var i: Int = 0;
        while (i < skills.length) {
            var skillData: Data.Hero_skills = skills[i++];
            var skill: tool.Cooldown.HeroMainSkill = tool.Cooldown.HeroMainSkill.create(h, game, skillData);
            this.skills.push(skill);
        }
    }

    public function getBlackBoard<T:tool.mainSkills.blackboards.MainSkillBlackBoard>(type: Class<T>): T {
        for (bb in this.blackBoards) {
            if (Std.is(bb, type)) {
                return (cast bb : T);
            }
        }
        var bb: T = (cast Type.createInstance(type, []) : T);
        this.blackBoards.push(bb);
        return bb;
    }

    public override function init(): Void {
        super.init();
        for (skill in this.skills) {
            skill.init();
        }
    }

    public override function preUpdate(): Void {
        var skill: tool.Cooldown.HeroMainSkill = null;
        for (skill_it in this.skills) {
            skill = skill_it;
            skill.preUpdate();
        }
        for (skill in this.skills) {
            if (skill.isUsingInputs() && skill.prepare()) {
                break;
            }
        }
    }

    public override function fixedUpdate(): Void {
        for (skill in this.skills) {
            skill.fixedUpdate();
        }
    }

    public override function postUpdate(): Void {
        for (skill in this.skills) {
            skill.postUpdate();
        }
    }

    public override function dispose(): Void {
        var skills2: Array<tool.Cooldown.HeroMainSkill> = cast this.skills;
        skills2.splice(0, skills2.length);
    }

    public override function onOwnerCooldownEnd(k: String, subIndex: Int): Void {
        super.onOwnerCooldownEnd(k, subIndex);
        for (skill in this.skills) {
            skill.onOwnerCooldownEnd(k, subIndex);
        }
    }

    public function registerCustomSkill(skill: tool.Cooldown.HeroMainSkill): Void {
        this.skills.push(skill);
        skill.init();
    }

    public function unregisterSkill(skill: tool.Cooldown.HeroMainSkill): Void {
        this.skills.remove(skill);
    }

    public function onAffectChange(x: Int, isActive: Bool): Void {
        for (skill in this.skills) {
            skill.onAffectChange(x, isActive);
        }
    }

    public function onEquippedItemsUpdated(duringHeroInit: Bool = false): Void {
        for (skill in this.skills) {
            skill.onEquippedItemsUpdated(duringHeroInit);
        }
    }

    public function onPickItem(from: Entity, i: tool.InventItem): Void {
        for (skill in this.skills) {
            skill.onPickItem(from, i);
        }
    }

    public function onUnlockItem(kind: String): Void {
        for (skill in this.skills) {
            skill.onUnlockItem(kind);
        }
    }

    public function onMobDeath(mob: en.Mob): Void {
        for (skill in this.skills) {
            skill.onMobDeath(mob);
        }
    }

    public function onUse(inter: en.Interactive): Void {
        for (skill in this.skills) {
            skill.onUse(inter);
        }
    }

    public function getMainSkill<T:tool.Cooldown.HeroMainSkill>(type: Class<T>): T {
        for (skill in this.skills) {
            if (Std.is(skill, type)) {
                return (cast skill : T);
            }
        }
        return null;
    }

    public function getEnabledMainSkill<T:tool.Cooldown.HeroMainSkill>(type: Class<T>): T {
        for (skill in this.skills) {
            if (Std.is(skill, type) && skill.isEnabled()) {
                return (cast skill : T);
            }
        }
        return null;
    }

    public function cancelMainSkills(type: Class<Dynamic>): Void {
        for (skill in this.skills) {
            if (type != null && !Std.is(skill, type)) {
                continue;
            }
            skill.cancel();
        }
    }

    public function tryInterruptBy(heroSkill: tool.Cooldown.HeroMainSkill): Bool {
        for (skill in this.skills) {
            if (skill.isActive()) {
                return skill.tryInterruptBy(heroSkill);
            }
        }
        return false;
    }

    public function shouldHaveSmallHitbox(): Bool {
        for (skill in this.skills) {
            if (skill.shouldHaveSmallHitbox()) {
                return true;
            }
        }
        return false;
    }

    public function canWallGrab(): Bool {
        for (skill in this.skills) {
            if (!skill.canWallGrab()) {
                return false;
            }
        }
        return true;
    }

    public function canJumpThroughUp(): Bool {
        for (skill in this.skills) {
            if (!skill.canJumpThroughUp()) {
                return false;
            }
        }
        return true;
    }

    public function canPreventStuckInWall(cx: Int, cy: Int): Bool {
        for (skill in this.skills) {
            if (skill.canPreventStuckInWall(cx, cy)) {
                return true;
            }
        }
        return false;
    }

    public function canBreakDoors(): Bool {
        for (skill in this.skills) {
            if (skill.canBreakDoors()) {
                return true;
            }
        }
        return false;
    }

    public function canBreakTiles(): Bool {
        for (skill in this.skills) {
            if (skill.canBreakTiles()) {
                return true;
            }
        }
        return false;
    }

    public function canUseInteractive(inter: en.Interactive): Bool {
        for (skill in this.skills) {
            if (!skill.canUseInteractive(inter)) {
                return false;
            }
        }
        return true;
    }

    public function isItemUseful(item: tool.InventItem): Bool {
        for (skill in this.skills) {
            if (!skill.isItemUseful(item)) {
                return false;
            }
        }
        return true;
    }

    public function startDoubleJumpTutorial(): Void {
        for (skill in this.skills) {
            if (Std.is(skill, tool.mainSkills.AirJump)) {
                var jmpSkill: tool.mainSkills.AirJump;
                jmpSkill = (cast skill : tool.mainSkills.AirJump);
                jmpSkill.startDoubleJumpTutorial();
                return;
            }
        }
    }

    public function updateHealingTimers(): Void {
        for (skill in this.skills) {
            if (!Std.is(skill, tool.mainSkills.Heal)) {
                continue;
            }
            var healSkill: tool.mainSkills.Heal;
            healSkill = (cast skill : tool.mainSkills.Heal);
            healSkill.updateHealingTimers();
        }
    }

}

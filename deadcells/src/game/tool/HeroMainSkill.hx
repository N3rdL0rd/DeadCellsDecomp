// This file has been completely decompiled.
package tool;


class HeroMainSkill implements hxbit.Serializable {
    public static function create(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow): tool.HeroMainSkill {
        var skillInfosSkill: String = skillInfos.skill;
        switch (skillInfosSkill) {
            case "AirJumpBackflip":
                return new tool.mainSkills.AirJumpBackflip(hero, game, skillInfos);
            case "AirJumpBeheaded":
                return new tool.mainSkills.AirJumpBeheaded(hero, game, skillInfos);
            case "AirJumpUppercut":
                return new tool.mainSkills.AirJumpUppercut(hero, game, skillInfos);
            case "CollectorFlask":
                return new tool.mainSkills.CollectorFlask(hero, game, skillInfos);
            case "DiveAttack":
                return new tool.mainSkills.DiveAttack(hero, game, skillInfos);
            case "DodgeRoll":
                return new tool.mainSkills.DodgeRoll(hero, game, skillInfos);
            case "HealCaptainChicken":
                return new tool.mainSkills.HealCaptainChicken(hero, game, skillInfos);
            case "HealFlask":
                return new tool.mainSkills.HealFlask(hero, game, skillInfos);
            case "Homunculus":
                return new tool.mainSkills.Homunculus(hero, game, skillInfos);
            case "JumpBeheaded":
                return new tool.mainSkills.JumpBeheaded(hero, game, skillInfos);
            case "JumpCastlevania":
                return new tool.mainSkills.JumpCastlevania(hero, game, skillInfos);
            case "JumpDown":
                return new tool.mainSkills.JumpDown(hero, game, skillInfos);
            case "RichterDodge":
                return new tool.mainSkills.RichterDodge(hero, game, skillInfos);
        }
        throw "Unknown main skill:" + skillInfos.skill;
    }

    @:s public var hero: en.Hero;
    @:s public var skillInfos: CdbRow<{ var cooldown: Float; var duration: Float; var flags: Null<Int>; var forbiddenItem: String; var props: { var affect: Null<Float>; var alpha: Null<Float>; var buff: Null<Float>; var buff2: Null<Float>; var color: Null<Int>; var color2: Null<Int>; var color3: Null<Int>; var count: Null<Int>; var duration2: Null<Float>; var duration3: Null<Float>; var pct: Null<Float>; var pct2: Null<Float>; var pct3: Null<Float>; var power: Null<Float>; var power2: Null<Float>; var power3: Null<Float>; var radius: Null<Float>; var radius2: Null<Float>; var speed: Null<Float>; var threshold: Null<Float>; }; var requiredItem: String; var skill: String; }>;
    public var hold: Bool = false;
    @:s public var cd: tool.Cooldown;
    @:s public var duration: Float = 1.0;
    @:s public var cooldown: Float = 1.0;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        this.hero = hero;
        this.skillInfos = skillInfos;
        this.cd = new tool.Cooldown(60.0, this.onCooldownEnd);
    }

    public function secToFrames(v: Float): Float {
        return v * hxd.Timer.wantedFPS;
    }

    public function isEnabled(): Bool {
        if ((cast this.skillInfos : Data.Hero_skills).requiredItem != null && !this.hero.inventory.hasItem(this.skillInfos.requiredItem)) {
            return false;
        }
        return (cast this.skillInfos : Data.Hero_skills).forbiddenItem == null || !this.hero.inventory.hasItem(this.skillInfos.forbiddenItem);
    }

    public function init(): Void {
        this.cd.init(this.onCooldownEnd);
        var duration: Float = (this.skillInfos.duration >= 0.0 ? this.skillInfos.duration : Math.POSITIVE_INFINITY);
        this.duration = duration;
        var cooldown: Float = (this.skillInfos.cooldown >= 0.0 ? this.skillInfos.cooldown : Math.POSITIVE_INFINITY);
        this.cooldown = cooldown;
    }

    public function preUpdate(): Void {
        if (!this.isEnabled()) {
            return;
        }
        var hero: en.Hero = this.hero;
        if (hero.life <= 0 || hero.destroyed) {
            this.onOwnerDeath();
        }
        this.cd.update(pr.Game.ME.tmod * (this.hero.affects[24].length > 0 ? 0.05 : 1.0));
        if (this.isActive()) {
            if (this.hold && !this.isUsingInputs()) {
                this.cancel();
            } else {
                this.activePreUpdate();
            }
        } else {
            this.passivePreUpdate();
        }
    }

    public function activePreUpdate(): Void {
    }

    public function passivePreUpdate(): Void {
    }

    public function fixedUpdate(): Void {
        if (!this.isEnabled()) {
            return;
        }
        if (this.isActive()) {
            this.activeFixedUpdate();
        } else {
            this.passiveFixedUpdate();
        }
    }

    public function activeFixedUpdate(): Void {
    }

    public function passiveFixedUpdate(): Void {
    }

    public function postUpdate(): Void {
        if (!this.isEnabled()) {
            return;
        }
        if (this.isActive()) {
            this.activePostUpdate();
        } else {
            this.passivePostUpdate();
        }
    }

    public function activePostUpdate(): Void {
    }

    public function passivePostUpdate(): Void {
    }

    public function prepare(): Bool {
        if (!this.canUse()) {
            return false;
        }
        if (this.hero.cd.has("mainSkillLock") && !this.hero.mainSkillsManager.tryInterruptBy(this)) {
            return false;
        }
        this.start();
        return true;
    }

    public function tryInterruptBy(heroSkill: tool.HeroMainSkill): Bool {
        if (!this.canBeInterruptedBy(heroSkill)) {
            return false;
        }
        this.cancel();
        heroSkill.onCancelOtherSkill(this);
        return true;
    }

    public function cancel(): Void {
        if (!this.isActive()) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("active");
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd.unset("mainSkillLock");
        var cd3: tool.Cooldown = this.cd;
        cd3.setF("cooldown", this.cooldown * this.cd.baseFps, false);
        this.onCancel();
    }

    public function start(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("active", this.duration * this.cd.baseFps, false);
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd.setF("mainSkillLock", this.duration * this.hero.cd.baseFps, false);
        this.onStart();
    }

    public function end(): Void {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd.unset("mainSkillLock");
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("active");
        var cd3: tool.Cooldown = this.cd;
        cd3.setF("cooldown", this.cooldown * this.cd.baseFps, false);
        this.onEnd();
    }

    public function onStart(): Void {
    }

    public function onEnd(): Void {
    }

    public function onCancel(): Void {
    }

    public function onCancelOtherSkill(heroSkill: tool.HeroMainSkill): Void {
    }

    public function onReady(): Void {
    }

    public function isUsingInputs(): Bool {
        return true;
    }

    public function canUse(): Bool {
        if (!this.cd.has("cooldown")) {
            return !this.isActive();
        }
        return false;
    }

    public function isActive(): Bool {
        return this.cd.has("active");
    }

    public function canBeInterruptedBy(heroSkill: tool.HeroMainSkill): Bool {
        return true;
    }

    public function destroy(): Void {
        this.hero.mainSkillsManager.unregisterSkill(this);
    }

    public function onOwnerCooldownEnd(k: String, subIndex: Int): Void {
    }

    public function onCooldownEnd(k: String, subIndex: Int): Void {
        switch (k) {
            case "active":
                this.end();
            case "cooldown":
                this.onReady();
        }
    }

    public function onAffectChange(x: Int, isActive: Bool): Void {
    }

    public function onEquippedItemsUpdated(duringHeroInit: Bool = false): Void {
    }

    public function onPickItem(from: Entity, i: tool.InventItem): Void {
    }

    public function onUnlockItem(kind: String): Void {
    }

    public function onMobDeath(mob: en.Mob): Void {
    }

    public function onUse(inter: en.Interactive): Void {
    }

    public function shouldHaveSmallHitbox(): Bool {
        return false;
    }

    public function canWallGrab(): Bool {
        return true;
    }

    public function canJumpThroughUp(): Bool {
        return true;
    }

    public function canPreventStuckInWall(cx: Int, cy: Int): Bool {
        return false;
    }

    public function canBreakDoors(): Bool {
        return false;
    }

    public function canBreakTiles(): Bool {
        return false;
    }

    public function canUseInteractive(inter: en.Interactive): Bool {
        return true;
    }

    public function isItemUseful(item: tool.InventItem): Bool {
        return true;
    }

    public function onOwnerDeath(): Void {
    }
}

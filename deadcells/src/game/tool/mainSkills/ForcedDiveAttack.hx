// This file has been completely decompiled.
package tool.mainSkills;

class ForcedDiveAttack extends tool.mainSkills.DiveAttack {
    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow, enableSfx: Bool = true) {
        super(hero, game, skillInfos);
        hero.mainSkillsManager.registerCustomSkill(this);
        this.sfxEnabled = enableSfx;
    }

    public override function isEnabled(): Bool {
        return false;
    }

    public override function canUse(): Bool {
        return true;
    }

    public override function onEnd(): Void {
        super.destroy();
    }
}

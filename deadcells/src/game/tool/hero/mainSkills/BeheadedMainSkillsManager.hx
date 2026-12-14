// This file has been completely decompiled.
package tool.hero.mainSkills;

class BeheadedMainSkillsManager extends tool.hero.HeroMainSkillsManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.hero.mainSkills.BeheadedMainSkillsManager);

    public function new(h: en.Hero, game: pr.Game) {
        super(h, game);
    }

    public override function getCLID(): Int {
        return tool.hero.mainSkills.BeheadedMainSkillsManager.__clid;
    }
}

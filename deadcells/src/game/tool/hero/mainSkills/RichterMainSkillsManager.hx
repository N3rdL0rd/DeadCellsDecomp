// This file has been completely decompiled.
package tool.hero.mainSkills;

class RichterMainSkillsManager extends tool.hero.HeroMainSkillsManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.hero.mainSkills.RichterMainSkillsManager);

    public function new(h: en.Hero, game: pr.Game) {
        super(h, game);
    }

    public override function getCLID(): Int {
        return tool.hero.mainSkills.RichterMainSkillsManager.__clid;
    }
}

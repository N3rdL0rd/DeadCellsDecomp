// This file has been completely decompiled.
package tool.mainSkills.blackboards;

class HealBlackBoard extends tool.mainSkills.blackboards.MainSkillBlackBoard {
    @:s public var healings: Int;

    public function new() {
        super();
        this.healings = super.get_game().data.healings;
    }

    public function get_maxHealings(): Int {
        var data2: tool.GameData = super.get_game().data;
        if (data2.cgData != null && super.get_game().data.cgData.numMaxPotions >= 0) {
            return super.get_game().data.cgData.numMaxPotions;
        }
        return super.get_user().itemMeta.getHealingsCount();
    }

}

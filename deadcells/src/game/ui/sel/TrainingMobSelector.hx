// This file has been completely decompiled.
package ui.sel;

import ui.sel.MobSelector;

class TrainingMobSelector extends MobSelector {
    public function new(groups: Array<Int>, validateCb: ((String) -> Void)) {
        super(groups, validateCb);
    }

    public override function mobIsFiltered(mob: Data.Mob): Bool {
        return super.mobIsFiltered(mob) && !mob.genTags.has(Data.Mob_genTags.NoTraining) && !mob.genTags.has(Data.Mob_genTags.WorldBoss) && !mob.genTags.has(Data.Mob_genTags.WorldBossSideKick);
    }
}

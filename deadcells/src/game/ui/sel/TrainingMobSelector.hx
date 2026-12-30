// This file has been completely decompiled.
package ui.sel;

import ui.sel.MobSelector;

class TrainingMobSelector extends MobSelector {
    public function new(groups: Array<Int>, validateCb: ((String) -> Void)) {
        super(groups, validateCb);
    }

    public override function mobIsFiltered(mob: Rows.MobRow): Bool {
        return super.mobIsFiltered(mob) && mob.genTags & 1 << 10 == 0 && mob.genTags & 1 << 2 == 0 && mob.genTags & 1 << 6 == 0;
    }
}

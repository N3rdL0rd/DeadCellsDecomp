// This file has been completely decompiled.
package ui.sel;

import ui.sel.ItemSelector;

class TieredItemSelector extends ItemSelector {
    public var tier: String;

    public function new(groups: Array<Int>, validateCb: ((String) -> Void), tier: String) {
        this.tier = tier;
        super(groups, validateCb);
    }

    public override function itemIsFiltered(item: Rows.ItemRow2): Bool {
        return super.itemIsFiltered(item) && ((cast item : Data.Item).tier1 != null && (cast item : Data.Item).tier1.id == this.tier || (cast item : Data.Item).tier2 != null && (cast item : Data.Item).tier2.id == this.tier || (cast item : Data.Item).tier1 == null && (cast item : Data.Item).tier2 == null);
    }

    public override function getTitleText(): String {
        return Lang.getTierName(this.tier);
    }
}

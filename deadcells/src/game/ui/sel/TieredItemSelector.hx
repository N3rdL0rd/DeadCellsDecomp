// This file has been completely decompiled.
package ui.sel;

import ui.sel.ItemSelector;

class TieredItemSelector extends ItemSelector {
    public var tier: String;

    public function new(groups: Array<Int>, validateCb: ((String) -> Void), tier: String) {
        this.tier = tier;
        super(groups, validateCb);
    }

    public override function itemIsFiltered(item: Data.Item): Bool {
        return super.itemIsFiltered(item) && (item.tier1 != null && item.tier1.id.toString() == this.tier || item.tier2 != null && item.tier2.id.toString() == this.tier || item.tier1 == null && item.tier2 == null);
    }

    public override function getTitleText(): String {
        return Lang.getTierName(this.tier);
    }
}

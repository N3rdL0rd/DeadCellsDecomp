// This file has been completely decompiled.
package ui;

class SynergyUIHandler {
    public static var includedItems: Array<tool.InventItem> = [];
    public static var excludedItems: Array<tool.InventItem> = [];

    public static function countSynergy(synergy: String, trigger: Bool): Int {
        var c: Int = 0;
        if (ui.SynergyUIHandler.includedItems == null) {
            ui.SynergyUIHandler.includedItems = ([] : Array<tool.InventItem>);
        }
        for (item in ui.SynergyUIHandler.includedItems) {
            c += item.countSynergy(synergy, trigger);
        }
        if (pr.Game.ME == null || pr.Game.ME.hero == null || pr.Game.ME.hero.inventory == null || pr.Game.ME.hero.inventory.items == null) {
            return c;
        }
        var inventoryItems: Array<tool.InventItem> = cast pr.Game.ME.hero.inventory.items;
        for (i in inventoryItems) {
            var var22: Bool;
            if (i.canHaveSynergy()) {
                var var52: Int;
                var52 = -1;
                var var53: Int;
                var53 = -1;
                for (var13 in ui.SynergyUIHandler.excludedItems) {
                    var53++;
                    if (var13 == i) {
                        var52 = var53;
                        break;
                    }
                }
                var22 = var52 >= 0;
            } else {
                var22 = true;
            }
            if (var22) {
                continue;
            }
            c += i.countSynergy(synergy, trigger);
        }
        return c;
    }

    public static function hasSynergy(synergy: String, trigger: Bool): Bool {
        return ui.SynergyUIHandler.countSynergy(synergy, trigger) > 0;
    }

    public static function hasSynergyCombo(synergy: String, i: tool.InventItem): Bool {
        var var12: Bool;
        if (i != null) {
            var var5: Int = -1;
            var var6: Int = -1;
            for (var2 in ui.SynergyUIHandler.excludedItems) {
                var6++;
                if (var2 == i) {
                    var5 = var6;
                    break;
                }
            }
            var12 = var5 >= 0;
        } else {
            var12 = false;
        }
        if (var12) {
            return false;
        }
        var sTrigger: Bool = ui.SynergyUIHandler.hasSynergy(synergy, true);
        var sReact: Bool = ui.SynergyUIHandler.hasSynergy(synergy, false);
        var sCombo: Bool = sTrigger && sReact;
        switch (synergy) {
            case "BlueFire":
                if (!sCombo && sReact && ui.SynergyUIHandler.hasSynergy("Fire", true) && ui.SynergyUIHandler.hasSynergy("Oil", true)) {
                    sCombo = true;
                }
            case "Fire":
                if (!sCombo && sTrigger && ui.SynergyUIHandler.hasSynergy("Oil", true)) {
                    sCombo = true;
                }
            case "Ice":
                if (!sCombo && sTrigger && ui.SynergyUIHandler.hasSynergy("Slow", false)) {
                    sCombo = true;
                }
            case "Oil":
                if (!sCombo && sTrigger && ui.SynergyUIHandler.hasSynergy("Fire", true)) {
                    sCombo = true;
                }
            case "Slow":
                if (!sCombo && sReact && ui.SynergyUIHandler.hasSynergy("Ice", true)) {
                    sCombo = true;
                }
        }
        return sCombo;
    }

    public static function getSynergyIcon(synergy: String, i: tool.InventItem): String {
        var combo: Bool = ui.SynergyUIHandler.hasSynergyCombo(synergy, i);
        var t: String = "{";
        var var4: String = synergy;
        switch (synergy) {
            case "Bleed":
                var4 = "iconSynergyBleed";
            case "BlueFire":
                var4 = "iconSynergyBlueFire";
            case "Electric":
                var4 = "iconSynergyElectric";
            case "Fire":
                var4 = "iconSynergyFire";
            case "Ice":
                var4 = "iconSynergyIce";
            case "Oil":
                var4 = "iconSynergyOil";
            case "Poison":
                var4 = "iconSynergyPoison";
            case "Root":
                var4 = "iconSynergyRoot";
            case "Slow":
                var4 = "iconSynergySlow";
            case "Stun":
                var4 = "iconSynergyStun";
        }
        t = t + var4;
        if (combo) {
            t = t + "On";
        }
        t = t + "@img}";
        return t;
    }

    public static function resetIncludedAndExcluded(): Void {
        ui.SynergyUIHandler.resetIncludedItems();
        ui.SynergyUIHandler.resetExcludedItems();
    }

    public static function resetIncludedItems(): Void {
        ui.SynergyUIHandler.includedItems = ([] : Array<tool.InventItem>);
    }

    public static function addIncludedItem(item: tool.InventItem): Void {
        ui.SynergyUIHandler.removeExcludedItem(item);
        var var5: Int = -1;
        var var6: Int = -1;
        for (var2 in ui.SynergyUIHandler.includedItems) {
            var6++;
            if (var2 == item) {
                var5 = var6;
                break;
            }
        }
        if (var5 >= 0) {
            return;
        }
        ui.SynergyUIHandler.includedItems.push(item);
    }

    public static function setExcludedItems(items: Array<tool.InventItem>): Void {
        ui.SynergyUIHandler.excludedItems = items;
    }

    public static function resetExcludedItems(): Void {
        ui.SynergyUIHandler.excludedItems = ([] : Array<tool.InventItem>);
    }

    public static function removeExcludedItem(item: tool.InventItem): Void {
        ui.SynergyUIHandler.excludedItems.remove(item);
    }
}

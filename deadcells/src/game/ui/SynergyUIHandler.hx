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
            var flag: Bool;
            if (i.canHaveSynergy()) {
                var n: Int;
                n = -1;
                var n2: Int;
                n2 = -1;
                for (excludedItem in ui.SynergyUIHandler.excludedItems) {
                    n2++;
                    if (excludedItem == i) {
                        n = n2;
                        break;
                    }
                }
                flag = n >= 0;
            } else {
                flag = true;
            }
            if (flag) {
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
        var flag: Bool;
        if (i != null) {
            var n: Int = -1;
            var n2: Int = -1;
            for (excludedItem in ui.SynergyUIHandler.excludedItems) {
                n2++;
                if (excludedItem == i) {
                    n = n2;
                    break;
                }
            }
            flag = n >= 0;
        } else {
            flag = false;
        }
        if (flag) {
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
        var synergy2: String = synergy;
        switch (synergy) {
            case "Bleed":
                synergy2 = "iconSynergyBleed";
            case "BlueFire":
                synergy2 = "iconSynergyBlueFire";
            case "Electric":
                synergy2 = "iconSynergyElectric";
            case "Fire":
                synergy2 = "iconSynergyFire";
            case "Ice":
                synergy2 = "iconSynergyIce";
            case "Oil":
                synergy2 = "iconSynergyOil";
            case "Poison":
                synergy2 = "iconSynergyPoison";
            case "Root":
                synergy2 = "iconSynergyRoot";
            case "Slow":
                synergy2 = "iconSynergySlow";
            case "Stun":
                synergy2 = "iconSynergyStun";
        }
        t = t + synergy2;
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
        var n: Int = -1;
        var n2: Int = -1;
        for (includedItem in ui.SynergyUIHandler.includedItems) {
            n2++;
            if (includedItem == item) {
                n = n2;
                break;
            }
        }
        if (n >= 0) {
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

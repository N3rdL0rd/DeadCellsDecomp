// This file has been completely decompiled.
package ui;

class SynergyUIHandler {
    public static var includedItems: Array<tool.InventItem> = [];
    public static var excludedItems: Array<tool.InventItem> = [];

    public static function countSynergy(synergy: String, trigger: Bool): Int {
        var c: Int = 0;
        if (includedItems == null) {
            includedItems = ([] : Array<tool.InventItem>);
        }
        for (item in includedItems) {
            c += item.countSynergy(synergy, trigger);
        }
        if (pr.Game.ME == null || pr.Game.ME.hero == null || pr.Game.ME.hero.inventory == null || pr.Game.ME.hero.inventory.items == null) {
            return c;
        }
        var inventoryItems: Array<tool.InventItem> = cast pr.Game.ME.hero.inventory.items;
        for (i in inventoryItems) {
            var flag: Bool;
            if (i.canHaveSynergy()) {
                var n: Int = -1;
                var n2: Int = -1;
                for (excludedItem in excludedItems) {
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
        return countSynergy(synergy, trigger) > 0;
    }

    public static function hasSynergyCombo(synergy: String, i: tool.InventItem): Bool {
        var flag: Bool;
        if (i != null) {
            var n: Int = -1;
            var n2: Int = -1;
            for (excludedItem in excludedItems) {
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
        var sTrigger: Bool = hasSynergy(synergy, true);
        var sReact: Bool = hasSynergy(synergy, false);
        var sCombo: Bool = sTrigger && sReact;
        switch (synergy) {
            case "BlueFire":
                if (!sCombo && sReact && hasSynergy("Fire", true) && hasSynergy("Oil", true)) {
                    sCombo = true;
                }
            case "Fire":
                if (!sCombo && sTrigger && hasSynergy("Oil", true)) {
                    sCombo = true;
                }
            case "Ice":
                if (!sCombo && sTrigger && hasSynergy("Slow", false)) {
                    sCombo = true;
                }
            case "Oil":
                if (!sCombo && sTrigger && hasSynergy("Fire", true)) {
                    sCombo = true;
                }
            case "Slow":
                if (!sCombo && sReact && hasSynergy("Ice", true)) {
                    sCombo = true;
                }
        }
        return sCombo;
    }

    public static function getSynergyIcon(synergy: String, i: tool.InventItem): String {
        var combo: Bool = hasSynergyCombo(synergy, i);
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
        resetIncludedItems();
        resetExcludedItems();
    }

    public static function resetIncludedItems(): Void {
        includedItems = ([] : Array<tool.InventItem>);
    }

    public static function addIncludedItem(item: tool.InventItem): Void {
        removeExcludedItem(item);
        var n: Int = -1;
        var n2: Int = -1;
        for (includedItem in includedItems) {
            n2++;
            if (includedItem == item) {
                n = n2;
                break;
            }
        }
        if (n >= 0) {
            return;
        }
        includedItems.push(item);
    }

    public static function setExcludedItems(items: Array<tool.InventItem>): Void {
        excludedItems = items;
    }

    public static function resetExcludedItems(): Void {
        excludedItems = ([] : Array<tool.InventItem>);
    }

    public static function removeExcludedItem(item: tool.InventItem): Void {
        excludedItems.remove(item);
    }
}

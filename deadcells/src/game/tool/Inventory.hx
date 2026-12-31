// This file has been completely decompiled.
package tool;

class Inventory implements hxbit.Serializable {
    @:s public var items: Array<tool.InventItem>;
    public var nbWeapons: Int = 99999;
    public var nbActives: Int = 99999;

    public function new() {
        this.items = ([] : Array<tool.InventItem>);
    }

    public function clone(): tool.Inventory {
        var inv: tool.Inventory = new tool.Inventory();
        var pairedItemIds: Array<Int> = ([] : Array<Int>);
        var it: tool.InventItem;
        var it: tool.InventItem;
        for (it2 in this.items) {
            it = it2;
            if (it.get_pairedItem() != null) {
                pairedItemIds.push(it.permanentId);
            }
            inv.items.push(it.clone(true, null));
        }
        while (pairedItemIds.length > 0) {
            var id: Int = pairedItemIds[0];
            it = this.getByPermanentId(id);
            var pairedId: Int = it.get_pairedItem().permanentId;
            var clonedIt: tool.InventItem = inv.getByPermanentId(id);
            var clonedPairedIt: tool.InventItem = inv.getByPermanentId(pairedId);
            clonedIt.setPairedItem(clonedPairedIt);
            clonedPairedIt.setPairedItem(clonedIt);
            pairedItemIds.shift();
            pairedItemIds.remove(pairedId);
        }
        return inv;
    }

    public function add(i: tool.InventItem): tool.InventItem {
        if (i.getItemData().group == 7 && this.hasTalisman()) {
            throw "Already have a talisman!";
        }
        i.posID = -1;
        this.items.push(i);
        this.equip(i);
        return i;
    }

    public function putInBackpack(i: tool.InventItem): tool.InventItem {
        var itemData: Rows.ItemRow2 = i.getItemData();
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            throw "Items in backpack must be weapons.";
        }
        if (this.hasWeaponInBackpack()) {
            throw "You can't stock Weapon : " + i.getKindId() + " in full backpack.";
        }
        i.posID = 2;
        this.items.push(i);
        return i;
    }

    public function hasTalisman(): Bool {
        for (i in this.items) {
            if (i.getItemData().group == 7) {
                return true;
            }
        }
        return false;
    }

    public function getTalisman(): tool.InventItem {
        for (i in this.items) {
            if (i.getItemData().group == 7) {
                return i;
            }
        }
        return null;
    }

    public function remove(ii: tool.InventItem): Void {
        ii.posID = -1;
        this.items.remove(ii);
    }

    public function replace(old: tool.InventItem, by: tool.InventItem): Void {
        var itemData = old.getItemData();
        var flag: Bool = itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3;
        var byData = by.getItemData();
        var flag2: Bool;
        if (flag == (byData.group == 0 || byData.group == 1 || byData.group == 2 || byData.group == 3)) {
            var itemData2 = old.getItemData();
            var flag3: Bool = itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6;
            var byData2 = by.getItemData();
            flag2 = flag3 != (byData2.group == 4 || byData2.group == 5 || byData2.group == 6);
        } else {
            flag2 = true;
        }
        if (flag2) {
            throw 'Cannot replace ${Std.string(old)} by ${Std.string(by)}';
        }
        var oldPos: Int = old.posID;
        this.remove(old);
        if (oldPos != 2) {
            this.add(by);
            by.posID = oldPos;
        } else {
            this.putInBackpack(by);
        }
    }

    public function removeAll(k: String): Void {
        var i: Int = 0;
        while (i < this.items.length) {
            var kind: tool.InventItemKind = this.items[i].kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam33):
                    enumParam = enumParam33;
                case Active(enumParam34):
                    enumParam = enumParam34;
                case Talisman(enumParam35):
                    enumParam = enumParam35;
                case BagItem(enumParam36):
                    enumParam = enumParam36;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam37):
                    enumParam = enumParam37;
                case PreciousLoot(enumParam38):
                    enumParam = enumParam38;
                case Meta(enumParam39):
                    enumParam = enumParam39;
                case Perk(enumParam40):
                    enumParam = enumParam40;
                case Skin(enumParam41):
                    enumParam = enumParam41;
                case Head(enumParam42):
                    enumParam = enumParam42;
                case Aspect(enumParam43):
                    enumParam = enumParam43;
                case BossRushStatueUnlock(enumParam44):
                    enumParam = enumParam44;
            }
            if (enumParam == k) {
                this.remove(this.items[i]);
            } else {
                i++;
            }
        }
    }

    public function hasPerk(): Bool {
        for (i in this.items) {
            if (i.getItemData().group == 12) {
                return true;
            }
        }
        return false;
    }

    public function removeAllPerks(): Void {
        for (i in this.items.copy()) {
            if (i.getItemData().group == 12) {
                this.items.remove(i);
            }
        }
    }

    public function getAllPerks(): Array<tool.InventItem> {
        var out: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (i in this.items.copy()) {
            if (i.getItemData().group == 12) {
                out.push(i);
            }
        }
        return out;
    }

    public function hasAspect(): Bool {
        for (i in this.items) {
            if (i.getItemData().group == 15) {
                return true;
            }
        }
        return false;
    }

    public function removeAllAspects(): Void {
        for (i in this.items.copy()) {
            if (i.getItemData().group == 15) {
                this.items.remove(i);
            }
        }
    }

    public function removeOne(k: String): Bool {
        for (i in this.items) {
            var iKind: tool.InventItemKind;
            iKind = i.kind;
            var enumParam: String;
            switch (iKind) {
                case Weapon(enumParam29):
                    enumParam = enumParam29;
                case Active(enumParam30):
                    enumParam = enumParam30;
                case Talisman(enumParam31):
                    enumParam = enumParam31;
                case BagItem(enumParam32):
                    enumParam = enumParam32;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam33):
                    enumParam = enumParam33;
                case PreciousLoot(enumParam34):
                    enumParam = enumParam34;
                case Meta(enumParam35):
                    enumParam = enumParam35;
                case Perk(enumParam36):
                    enumParam = enumParam36;
                case Skin(enumParam37):
                    enumParam = enumParam37;
                case Head(enumParam38):
                    enumParam = enumParam38;
                case Aspect(enumParam39):
                    enumParam = enumParam39;
                case BossRushStatueUnlock(enumParam40):
                    enumParam = enumParam40;
            }
            if (enumParam == k) {
                this.remove(i);
                return true;
            }
        }
        return false;
    }

    public function equip(gi: tool.InventItem): Bool {
        var giKind: tool.InventItemKind = gi.kind;
        var logMessage: String;
        switch (giKind) {
            case Weapon(_):
                var itemData: Rows.ItemRow2 = gi.getItemData();
                if (itemData.group == 4 || itemData.group == 5 || itemData.group == 6) {
                    for (i in 0...this.nbWeapons) {
                        if (this.getEquippedWeaponOn(i) == null) {
                            gi.posID = i;
                            return true;
                        }
                    }
                    logMessage = "Weapons full: {" + Std.string(this.getEquippedWeaponOn(0));
                    for (i in 1...this.nbWeapons) {
                        logMessage = logMessage + " - " + Std.string(this.getEquippedWeaponOn(i));
                    }
                    tool.log.LogUtils.logFatal(logMessage + "}", cast { fileName: "src/tool/Inventory.hx", lineNumber: 206, className: "tool.Inventory", methodName: "equip" });
                    var giKind3: tool.InventItemKind = gi.kind;
                    var enumParam2: String;
                    switch (giKind3) {
                        case Weapon(enumParam122): enumParam2 = enumParam122;
                        case Active(enumParam123): enumParam2 = enumParam123;
                        case Talisman(enumParam124): enumParam2 = enumParam124;
                        case BagItem(enumParam125): enumParam2 = enumParam125;
                        case __D_Passive: enumParam2 = null;
                        case Consumable(enumParam126): enumParam2 = enumParam126;
                        case PreciousLoot(enumParam127): enumParam2 = enumParam127;
                        case Meta(enumParam128): enumParam2 = enumParam128;
                        case Perk(enumParam129): enumParam2 = enumParam129;
                        case Skin(enumParam130): enumParam2 = enumParam130;
                        case Head(enumParam131): enumParam2 = enumParam131;
                        case Aspect(enumParam132): enumParam2 = enumParam132;
                        case BossRushStatueUnlock(enumParam133): enumParam2 = enumParam133;
                    }
                    throw "You can't stock Weapon : " + enumParam2 + " - Use ReplaceItem UI";
                }
            case Active(_):
                for (i in 0...this.nbActives) {
                    if (this.getActiveOn(i) == null) {
                        gi.posID = i;
                        return true;
                    }
                }
                logMessage = "Actives full: {" + Std.string(this.getActiveOn(0));
                for (i in 1...this.nbActives) {
                    logMessage = logMessage + " - " + Std.string(this.getActiveOn(i));
                }
                tool.log.LogUtils.logFatal(logMessage + "}", cast { fileName: "src/tool/Inventory.hx", lineNumber: 225, className: "tool.Inventory", methodName: "equip" });
                var giKind4: tool.InventItemKind = gi.kind;
                var enumParam3: String;
                switch (giKind4) {
                    case Weapon(enumParam134): enumParam3 = enumParam134;
                    case Active(enumParam135): enumParam3 = enumParam135;
                    case Talisman(enumParam136): enumParam3 = enumParam136;
                    case BagItem(enumParam137): enumParam3 = enumParam137;
                    case __D_Passive: enumParam3 = null;
                    case Consumable(enumParam138): enumParam3 = enumParam138;
                    case PreciousLoot(enumParam139): enumParam3 = enumParam139;
                    case Meta(enumParam140): enumParam3 = enumParam140;
                    case Perk(enumParam141): enumParam3 = enumParam141;
                    case Skin(enumParam142): enumParam3 = enumParam142;
                    case Head(enumParam143): enumParam3 = enumParam143;
                    case Aspect(enumParam144): enumParam3 = enumParam144;
                    case BossRushStatueUnlock(enumParam145): enumParam3 = enumParam145;
                }
                throw "You can't stock Actives : " + enumParam3 + " - Use ReplaceItem UI";
            case Talisman(_):
            case BagItem(_):
            case __D_Passive:
                throw "Deprecated!";
            case Consumable(_):
                throw Std.string(gi.kind) + " should never go to inventory!";
            case PreciousLoot(_):
                throw Std.string(gi.kind) + " should never go to inventory!";
            case Meta(_):
            case Perk(_):
            case Skin(_):
                throw Std.string(gi.kind) + " should never go to inventory!";
            case Head(_):
                throw Std.string(gi.kind) + " should never go to inventory!";
            case Aspect(_):
            case BossRushStatueUnlock(_):
        }
        return true;
    }

    public function getEquippedWeaponOn(posId: Int): tool.InventItem {
        for (i in this.items) {
            var itemData = i.getItemData();
            if ((itemData.group == 4 || itemData.group == 5 || itemData.group == 6) && i.posID == posId) {
                return i;
            }
        }
        return null;
    }

    public function swapWeapons(): Void {
        this.swapItems(true);
    }

    public function swapSkills(): Void {
        this.swapItems(false);
    }

    public function swapItems(shouldSwapWeapons: Bool): Void {
        var itemLeft: tool.InventItem = (shouldSwapWeapons ? this.getEquippedWeaponOn(0) : this.getActiveOn(0));
        var itemRight: tool.InventItem = (shouldSwapWeapons ? this.getEquippedWeaponOn(1) : this.getActiveOn(1));
        if (itemLeft == null && itemRight == null) {
            return;
        }
        if (itemLeft != null) {
            itemLeft.posID = 1;
        }
        if (itemRight != null) {
            itemRight.posID = 0;
        }
    }

    public function getBackpackWeapon(): tool.InventItem {
        return this.getEquippedWeaponOn(this.nbWeapons);
    }

    public function hasEmptyWeaponSlot(): Bool {
        var nbWeapons: Int = this.nbWeapons;
        for (i in 0...nbWeapons) {
            if (this.getEquippedWeaponOn(i) == null) {
                return true;
            }
        }
        return false;
    }

    public function hasNoWeaponEquipped(): Bool {
        var nbWeapons: Int = this.nbWeapons;
        for (i in 0...nbWeapons) {
            if (this.getEquippedWeaponOn(i) != null) {
                return false;
            }
        }
        return true;
    }

    public function hasDualWeapon(): Bool {
        var nbWeapons: Int = this.nbWeapons;
        for (i in 0...nbWeapons) {
            var flag: Bool;
            if (this.getEquippedWeaponOn(i) != null) {
                var equippedWeaponOn: tool.InventItem;
                equippedWeaponOn = this.getEquippedWeaponOn(i);
                equippedWeaponOn.getItemData();
                var itemData: Rows.ItemRow2;
                itemData = equippedWeaponOn._itemData;
                flag = (itemData.group == 4 || itemData.group == 5 || itemData.group == 6) && (equippedWeaponOn.hasTag("DualWeaponBase") || equippedWeaponOn.hasTag("DualWeaponOffhand"));
            } else {
                flag = false;
            }
            if (flag) {
                return true;
            }
        }
        return false;
    }

    public function hasBackpackSlot(): Bool {
        return pr.Game.ME.user.itemMeta.hasUnlockedItem("BackpackUnlock") && pr.Game.ME.hero != null && pr.Game.ME.hero.weaponsManager.backpackWeapons.length > 0;
    }

    public function hasWeaponInBackpack(): Bool {
        return this.getEquippedWeaponOn(this.nbWeapons) != null;
    }

    public function canPutInBackpack(i: tool.InventItem): Bool {
        var flag: Bool;
        if (this.hasBackpackSlot()) {
            var itemData: Rows.ItemRow2 = i.getItemData();
            flag = itemData.group == 4 || itemData.group == 5 || itemData.group == 6;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var itemData2: Rows.ItemRow2 = i.getItemData();
            flag2 = !((itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6) && (i.hasTag("DualWeaponBase") || i.hasTag("DualWeaponOffhand")));
        } else {
            flag2 = false;
        }
        if (flag2) {
            return !i.hasAffix("CantPutInBackpack");
        }
        return false;
    }

    public function isEquiped(item: tool.InventItem): Bool {
        var nbWeapons: Int = this.nbWeapons;
        for (i in 0...nbWeapons) {
            if (this.getEquippedWeaponOn(i) == item) {
                return true;
            }
        }
        if (this.getBackpackWeapon() == item) {
            return true;
        }
        var nbActives: Int = this.nbActives;
        for (i in 0...nbActives) {
            if (this.getActiveOn(i) == item) {
                return true;
            }
        }
        return false;
    }

    public function countItemKind(ik: String): Int {
        var n: Int = 0;
        for (i in this.items) {
            var iKind: tool.InventItemKind;
            iKind = i.kind;
            var enumParam: String;
            switch (iKind) {
                case Weapon(enumParam26):
                    enumParam = enumParam26;
                case Active(enumParam27):
                    enumParam = enumParam27;
                case Talisman(enumParam28):
                    enumParam = enumParam28;
                case BagItem(enumParam29):
                    enumParam = enumParam29;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam30):
                    enumParam = enumParam30;
                case PreciousLoot(enumParam31):
                    enumParam = enumParam31;
                case Meta(enumParam32):
                    enumParam = enumParam32;
                case Perk(enumParam33):
                    enumParam = enumParam33;
                case Skin(enumParam34):
                    enumParam = enumParam34;
                case Head(enumParam35):
                    enumParam = enumParam35;
                case Aspect(enumParam36):
                    enumParam = enumParam36;
                case BossRushStatueUnlock(enumParam37):
                    enumParam = enumParam37;
            }
            if (enumParam == ik) {
                n++;
            }
        }
        return n;
    }

    public function removeAllEquipments(): Void {
        if (this.hasTalisman()) {
            this.remove(this.getTalisman());
        }
        var nbWeapons: Int = this.nbWeapons;
        for (i in 0...nbWeapons) {
            if (this.getEquippedWeaponOn(i) != null) {
                this.remove(this.getEquippedWeaponOn(i));
            }
        }
        var nbActives: Int = this.nbActives;
        for (i in 0...nbActives) {
            if (this.getActiveOn(i) != null) {
                this.remove(this.getActiveOn(i));
            }
        }
        this.removeAll("SurvivalUp");
        this.removeAll("BrutalityUp");
        this.removeAll("TacticUp");
        this.removeAllPerks();
    }

    public function countItemGroup(g: Int): Int {
        var n: Int = 0;
        for (i in this.items) {
            var iKind: tool.InventItemKind;
            iKind = i.kind;
            var ik: String;
            switch (iKind) {
                case Weapon(enumParam32):
                    ik = enumParam32;
                case Active(enumParam33):
                    ik = enumParam33;
                case Talisman(enumParam34):
                    ik = enumParam34;
                case BagItem(enumParam35):
                    ik = enumParam35;
                case __D_Passive:
                    ik = null;
                case Consumable(enumParam36):
                    ik = enumParam36;
                case PreciousLoot(enumParam37):
                    ik = enumParam37;
                case Meta(enumParam38):
                    ik = enumParam38;
                case Perk(enumParam39):
                    ik = enumParam39;
                case Skin(enumParam40):
                    ik = enumParam40;
                case Head(enumParam41):
                    ik = enumParam41;
                case Aspect(enumParam42):
                    ik = enumParam42;
                case BossRushStatueUnlock(enumParam43):
                    ik = enumParam43;
            }
            if (ik != null && (cast Data.item.byId.get(ik) : Rows.ItemRow2).group == g) {
                n++;
            }
        }
        return n;
    }

    public function getItemGroup(g: Int): Array<tool.InventItem> {
        var out: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (i in this.items) {
            var iKind: tool.InventItemKind;
            iKind = i.kind;
            var ik: String;
            switch (iKind) {
                case Weapon(enumParam36):
                    ik = enumParam36;
                case Active(enumParam37):
                    ik = enumParam37;
                case Talisman(enumParam38):
                    ik = enumParam38;
                case BagItem(enumParam39):
                    ik = enumParam39;
                case __D_Passive:
                    ik = null;
                case Consumable(enumParam40):
                    ik = enumParam40;
                case PreciousLoot(enumParam41):
                    ik = enumParam41;
                case Meta(enumParam42):
                    ik = enumParam42;
                case Perk(enumParam43):
                    ik = enumParam43;
                case Skin(enumParam44):
                    ik = enumParam44;
                case Head(enumParam45):
                    ik = enumParam45;
                case Aspect(enumParam46):
                    ik = enumParam46;
                case BossRushStatueUnlock(enumParam47):
                    ik = enumParam47;
            }
            if (ik != null && (cast Data.item.byId.get(ik) : Rows.ItemRow2).group == g) {
                out.push(i);
            }
        }
        return out;
    }

    public function countTacticUp(withAffix: Bool = true): Int {
        var ret: Int = this.countItemKind("TacticUp");
        if (withAffix) {
            var n: Int = 0;
            var nbWeapons2: Int = this.nbWeapons;
            for (i in 0...nbWeapons2) {
                if (this.getEquippedWeaponOn(i) != null) {
                    var equippedWeaponOn: tool.InventItem;
                    equippedWeaponOn = this.getEquippedWeaponOn(i);
                    var n2: Int;
                    n2 = 0;
                    var affixesLength: Int;
                    affixesLength = equippedWeaponOn.affixes.length;
                    for (i2 in 0...affixesLength) {
                        if (equippedWeaponOn.affixes[i2] == "TacticUp") {
                            n2++;
                        }
                    }
                    n += n2;
                }
            }
            var nbActives2: Int = this.nbActives;
            for (i3 in 0...nbActives2) {
                if (this.getActiveOn(i3) != null) {
                    var activeOn: tool.InventItem;
                    activeOn = this.getActiveOn(i3);
                    var n3: Int;
                    n3 = 0;
                    var affixesLength3: Int;
                    affixesLength3 = activeOn.affixes.length;
                    for (i4 in 0...affixesLength3) {
                        if (activeOn.affixes[i4] == "TacticUp") {
                            n3++;
                        }
                    }
                    n += n3;
                }
            }
            var n4: Int;
            if (this.hasTalisman()) {
                var talisman: tool.InventItem;
                talisman = this.getTalisman();
                var n5: Int;
                n5 = 0;
                var affixesLength4: Int;
                affixesLength4 = talisman.affixes.length;
                for (i5 in 0...affixesLength4) {
                    if (talisman.affixes[i5] == "TacticUp") {
                        n5++;
                    }
                }
                n4 = n5;
            } else {
                n4 = 0;
            }
            ret += n + n4;
            if (this.getMainTier(false) == "Tactic") {
                var n6: Int;
                n6 = 0;
                var nbWeapons3: Int;
                nbWeapons3 = this.nbWeapons;
                for (i6 in 0...nbWeapons3) {
                    if (this.getEquippedWeaponOn(i6) != null) {
                        var equippedWeaponOn2: tool.InventItem;
                        equippedWeaponOn2 = this.getEquippedWeaponOn(i6);
                        var n7: Int;
                        n7 = 0;
                        var affixesLength2: Int;
                        affixesLength2 = equippedWeaponOn2.affixes.length;
                        for (i7 in 0...affixesLength2) {
                            if (equippedWeaponOn2.affixes[i7] == "ColorlessUp") {
                                n7++;
                            }
                        }
                        n6 += n7;
                    }
                }
                var nbActives3: Int;
                nbActives3 = this.nbActives;
                for (i8 in 0...nbActives3) {
                    if (this.getActiveOn(i8) != null) {
                        var activeOn2: tool.InventItem;
                        activeOn2 = this.getActiveOn(i8);
                        var n8: Int;
                        n8 = 0;
                        var affixesLength5: Int;
                        affixesLength5 = activeOn2.affixes.length;
                        for (i9 in 0...affixesLength5) {
                            if (activeOn2.affixes[i9] == "ColorlessUp") {
                                n8++;
                            }
                        }
                        n6 += n8;
                    }
                }
                var n9: Int;
                if (this.hasTalisman()) {
                    var talisman2: tool.InventItem;
                    talisman2 = this.getTalisman();
                    var n10: Int;
                    n10 = 0;
                    var affixesLength6: Int;
                    affixesLength6 = talisman2.affixes.length;
                    for (i10 in 0...affixesLength6) {
                        if (talisman2.affixes[i10] == "ColorlessUp") {
                            n10++;
                        }
                    }
                    n9 = n10;
                } else {
                    n9 = 0;
                }
                ret += n6 + n9;
            }
        }
        return ret;
    }

    public function countSurvivalUp(withAffix: Bool = true): Int {
        var ret: Int = this.countItemKind("SurvivalUp");
        if (withAffix) {
            var n: Int = 0;
            var nbWeapons2: Int = this.nbWeapons;
            for (i in 0...nbWeapons2) {
                if (this.getEquippedWeaponOn(i) != null) {
                    var equippedWeaponOn: tool.InventItem;
                    equippedWeaponOn = this.getEquippedWeaponOn(i);
                    var n2: Int;
                    n2 = 0;
                    var affixesLength: Int;
                    affixesLength = equippedWeaponOn.affixes.length;
                    for (i2 in 0...affixesLength) {
                        if (equippedWeaponOn.affixes[i2] == "SurvivalUp") {
                            n2++;
                        }
                    }
                    n += n2;
                }
            }
            var nbActives2: Int = this.nbActives;
            for (i3 in 0...nbActives2) {
                if (this.getActiveOn(i3) != null) {
                    var activeOn: tool.InventItem;
                    activeOn = this.getActiveOn(i3);
                    var n3: Int;
                    n3 = 0;
                    var affixesLength3: Int;
                    affixesLength3 = activeOn.affixes.length;
                    for (i4 in 0...affixesLength3) {
                        if (activeOn.affixes[i4] == "SurvivalUp") {
                            n3++;
                        }
                    }
                    n += n3;
                }
            }
            var n4: Int;
            if (this.hasTalisman()) {
                var talisman: tool.InventItem;
                talisman = this.getTalisman();
                var n5: Int;
                n5 = 0;
                var affixesLength4: Int;
                affixesLength4 = talisman.affixes.length;
                for (i5 in 0...affixesLength4) {
                    if (talisman.affixes[i5] == "SurvivalUp") {
                        n5++;
                    }
                }
                n4 = n5;
            } else {
                n4 = 0;
            }
            ret += n + n4;
            if (this.getMainTier(false) == "Survival") {
                var n6: Int;
                n6 = 0;
                var nbWeapons3: Int;
                nbWeapons3 = this.nbWeapons;
                for (i6 in 0...nbWeapons3) {
                    if (this.getEquippedWeaponOn(i6) != null) {
                        var equippedWeaponOn2: tool.InventItem;
                        equippedWeaponOn2 = this.getEquippedWeaponOn(i6);
                        var n7: Int;
                        n7 = 0;
                        var affixesLength2: Int;
                        affixesLength2 = equippedWeaponOn2.affixes.length;
                        for (i7 in 0...affixesLength2) {
                            if (equippedWeaponOn2.affixes[i7] == "ColorlessUp") {
                                n7++;
                            }
                        }
                        n6 += n7;
                    }
                }
                var nbActives3: Int;
                nbActives3 = this.nbActives;
                for (i8 in 0...nbActives3) {
                    if (this.getActiveOn(i8) != null) {
                        var activeOn2: tool.InventItem;
                        activeOn2 = this.getActiveOn(i8);
                        var n8: Int;
                        n8 = 0;
                        var affixesLength5: Int;
                        affixesLength5 = activeOn2.affixes.length;
                        for (i9 in 0...affixesLength5) {
                            if (activeOn2.affixes[i9] == "ColorlessUp") {
                                n8++;
                            }
                        }
                        n6 += n8;
                    }
                }
                var n9: Int;
                if (this.hasTalisman()) {
                    var talisman2: tool.InventItem;
                    talisman2 = this.getTalisman();
                    var n10: Int;
                    n10 = 0;
                    var affixesLength6: Int;
                    affixesLength6 = talisman2.affixes.length;
                    for (i10 in 0...affixesLength6) {
                        if (talisman2.affixes[i10] == "ColorlessUp") {
                            n10++;
                        }
                    }
                    n9 = n10;
                } else {
                    n9 = 0;
                }
                ret += n6 + n9;
            }
        }
        return ret;
    }

    public function countBrutalityUp(withAffix: Bool = true): Int {
        var ret: Int = this.countItemKind("BrutalityUp");
        if (withAffix) {
            var n: Int = 0;
            var nbWeapons2: Int = this.nbWeapons;
            for (i in 0...nbWeapons2) {
                if (this.getEquippedWeaponOn(i) != null) {
                    var equippedWeaponOn: tool.InventItem;
                    equippedWeaponOn = this.getEquippedWeaponOn(i);
                    var n2: Int;
                    n2 = 0;
                    var affixesLength: Int;
                    affixesLength = equippedWeaponOn.affixes.length;
                    for (i2 in 0...affixesLength) {
                        if (equippedWeaponOn.affixes[i2] == "BrutalityUp") {
                            n2++;
                        }
                    }
                    n += n2;
                }
            }
            var nbActives2: Int = this.nbActives;
            for (i3 in 0...nbActives2) {
                if (this.getActiveOn(i3) != null) {
                    var activeOn: tool.InventItem;
                    activeOn = this.getActiveOn(i3);
                    var n3: Int;
                    n3 = 0;
                    var affixesLength3: Int;
                    affixesLength3 = activeOn.affixes.length;
                    for (i4 in 0...affixesLength3) {
                        if (activeOn.affixes[i4] == "BrutalityUp") {
                            n3++;
                        }
                    }
                    n += n3;
                }
            }
            var n4: Int;
            if (this.hasTalisman()) {
                var talisman: tool.InventItem;
                talisman = this.getTalisman();
                var n5: Int;
                n5 = 0;
                var affixesLength4: Int;
                affixesLength4 = talisman.affixes.length;
                for (i5 in 0...affixesLength4) {
                    if (talisman.affixes[i5] == "BrutalityUp") {
                        n5++;
                    }
                }
                n4 = n5;
            } else {
                n4 = 0;
            }
            ret += n + n4;
            if (this.getMainTier(false) == "Brutality") {
                var n6: Int;
                n6 = 0;
                var nbWeapons3: Int;
                nbWeapons3 = this.nbWeapons;
                for (i6 in 0...nbWeapons3) {
                    if (this.getEquippedWeaponOn(i6) != null) {
                        var equippedWeaponOn2: tool.InventItem;
                        equippedWeaponOn2 = this.getEquippedWeaponOn(i6);
                        var n7: Int;
                        n7 = 0;
                        var affixesLength2: Int;
                        affixesLength2 = equippedWeaponOn2.affixes.length;
                        for (i7 in 0...affixesLength2) {
                            if (equippedWeaponOn2.affixes[i7] == "ColorlessUp") {
                                n7++;
                            }
                        }
                        n6 += n7;
                    }
                }
                var nbActives3: Int;
                nbActives3 = this.nbActives;
                for (i8 in 0...nbActives3) {
                    if (this.getActiveOn(i8) != null) {
                        var activeOn2: tool.InventItem;
                        activeOn2 = this.getActiveOn(i8);
                        var n8: Int;
                        n8 = 0;
                        var affixesLength5: Int;
                        affixesLength5 = activeOn2.affixes.length;
                        for (i9 in 0...affixesLength5) {
                            if (activeOn2.affixes[i9] == "ColorlessUp") {
                                n8++;
                            }
                        }
                        n6 += n8;
                    }
                }
                var n9: Int;
                if (this.hasTalisman()) {
                    var talisman2: tool.InventItem;
                    talisman2 = this.getTalisman();
                    var n10: Int;
                    n10 = 0;
                    var affixesLength6: Int;
                    affixesLength6 = talisman2.affixes.length;
                    for (i10 in 0...affixesLength6) {
                        if (talisman2.affixes[i10] == "ColorlessUp") {
                            n10++;
                        }
                    }
                    n9 = n10;
                } else {
                    n9 = 0;
                }
                ret += n6 + n9;
            }
        }
        return ret;
    }

    public function getMainTier(withAffix: Bool): String {
        var brutalityCount: Int = this.countBrutalityUp(withAffix);
        var tacticCount: Int = this.countTacticUp(withAffix);
        var survivalCount: Int = this.countSurvivalUp(withAffix);
        if (brutalityCount >= survivalCount && brutalityCount >= tacticCount) {
            return "Brutality";
        }
        return (tacticCount >= survivalCount ? "Tactic" : "Survival");
    }

    public function getDamageReduction(): Float {
        var r: Float = 0.0;
        for (i in this.items) {
            r += i.getDamageReduction();
        }
        return r;
    }

    public function hasEquipedTag(t: String): Bool {
        var nbWeapons: Int = this.nbWeapons;
        for (i in 0...nbWeapons) {
            if (this.getEquippedWeaponOn(i) != null && this.getEquippedWeaponOn(i).hasTag(t)) {
                return true;
            }
        }
        var nbActives: Int = this.nbActives;
        for (i in 0...nbActives) {
            if (this.getActiveOn(i) != null && this.getActiveOn(i).hasTag(t)) {
                return true;
            }
        }
        if (this.hasTalisman() && this.getTalisman().hasTag(t)) {
            return true;
        }
        return false;
    }

    public function hasEquipedAffix(k: String): Bool {
        var nbWeapons: Int = this.nbWeapons;
        for (i in 0...nbWeapons) {
            if (this.getEquippedWeaponOn(i) != null && this.getEquippedWeaponOn(i).hasAffix(k)) {
                return true;
            }
        }
        var nbActives: Int = this.nbActives;
        for (i in 0...nbActives) {
            if (this.getActiveOn(i) != null && this.getActiveOn(i).hasAffix(k)) {
                return true;
            }
        }
        if (this.hasTalisman() && this.getTalisman().hasAffix(k)) {
            return true;
        }
        return false;
    }

    public function hasItemKindOrTransformed(k: String, ignoreLegendary: Null<Bool> = false): Bool {
        return this.findItemKindOrTransformed(k, ignoreLegendary) != null;
    }

    public function hasItem(k: String): Bool {
        for (i in this.items) {
            var iKind: tool.InventItemKind;
            iKind = i.kind;
            var enumParam: String;
            switch (iKind) {
                case Weapon(enumParam27):
                    enumParam = enumParam27;
                case Active(enumParam28):
                    enumParam = enumParam28;
                case Talisman(enumParam29):
                    enumParam = enumParam29;
                case BagItem(enumParam30):
                    enumParam = enumParam30;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam31):
                    enumParam = enumParam31;
                case PreciousLoot(enumParam32):
                    enumParam = enumParam32;
                case Meta(enumParam33):
                    enumParam = enumParam33;
                case Perk(enumParam34):
                    enumParam = enumParam34;
                case Skin(enumParam35):
                    enumParam = enumParam35;
                case Head(enumParam36):
                    enumParam = enumParam36;
                case Aspect(enumParam37):
                    enumParam = enumParam37;
                case BossRushStatueUnlock(enumParam38):
                    enumParam = enumParam38;
            }
            if (enumParam == k) {
                return true;
            }
        }
        return false;
    }

    public function findItemKindOrTransformed(k: String, ignoreLegendary: Null<Bool> = false): tool.InventItem {
        var item: Rows.ItemRow2 = Data.item.byId.get(k);
        var list: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (tag2 in item.tags) {
            if (tag2.tag == "Unique") {
                list.push(tag2);
            }
        }
        if (list.length > 0) {
            ignoreLegendary = false;
        }
        var i: tool.InventItem = null;
        var enumParam: String;
        var altItem: Rows.ItemRow2;
        for (i2 in this.items) {
            i = i2;
            if (cast(ignoreLegendary, Bool) && i.hasAffix("Legendary")) {
                continue;
            }
            enumParam = i.getKindId();
            var str: String;
            str = k;
            var flag: Bool;
            if (enumParam != k) {
                altItem = (i.getItemData().commonProps : Data.Item_commonProps).item;
                flag = altItem != null && altItem.id == k;
            } else {
                flag = true;
            }
            if (flag) {
                return i;
            }
        }
        var linkedItems: Array<{ var item: String; }> = cast item.commonProps.linkedItems;
        if (linkedItems != null) {
            for (links in linkedItems) {
                for (i in this.items) {
                    if (cast(ignoreLegendary, Bool) && i.hasAffix("Legendary")) {
                        continue;
                    }
                    enumParam = i.getKindId();
                    var item2: String;
                    item2 = links.item;
                    var flag2: Bool;
                    if (enumParam != item2) {
                        altItem = (i.getItemData().commonProps : Data.Item_commonProps).item;
                        flag2 = altItem != null && altItem.id == links.item;
                    } else {
                        flag2 = true;
                    }
                    if (flag2) {
                        return i;
                    }
                }
            }
        }
        return null;
    }

    public function getActiveOn(posID: Int): tool.InventItem {
        for (i in this.items) {
            var itemData = i.getItemData();
            if ((itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3) && i.posID == posID) {
                return i;
            }
        }
        return null;
    }

    public function getByPermanentId(permanentID: Int): tool.InventItem {
        for (i in this.items) {
            if (i.permanentId == permanentID) {
                return i;
            }
        }
        return null;
    }

    public function hasEmptyActiveSlot(): Bool {
        var nbActives: Int = this.nbActives;
        for (i in 0...nbActives) {
            if (this.getActiveOn(i) == null) {
                return true;
            }
        }
        return false;
    }

    public function needPlayerDecision(item: tool.InventItem): Bool {
        var doubleOk: Bool = item.authorizeDoublons();
        var itemKind: tool.InventItemKind = item.kind;
        var enumParam: String;
        var str: String;
        switch (itemKind) {
            case Weapon(var7):
                enumParam = var7;
                str = var7;
            case Active(var23):
                enumParam = var23;
                str = var23;
            case Talisman(var24):
                enumParam = var24;
                str = var24;
            case BagItem(var25):
                enumParam = var25;
                str = var25;
            case __D_Passive:
                str = null;
            case Consumable(var27):
                enumParam = var27;
                str = var27;
            case PreciousLoot(var28):
                enumParam = var28;
                str = var28;
            case Meta(var29):
                enumParam = var29;
                str = var29;
            case Perk(var30):
                enumParam = var30;
                str = var30;
            case Skin(var31):
                enumParam = var31;
                str = var31;
            case Head(var32):
                enumParam = var32;
                str = var32;
            case Aspect(var33):
                enumParam = var33;
                str = var33;
            case BossRushStatueUnlock(var34):
                enumParam = var34;
                str = var34;
        }
        var hasItem: Bool = this.hasItemKindOrTransformed(str, true);
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind2: tool.InventItemKind = item.kind;
            switch (itemKind2) {
                case Weapon(enumParam165):
                    enumParam = enumParam165;
                case Active(enumParam166):
                    enumParam = enumParam166;
                case Talisman(enumParam167):
                    enumParam = enumParam167;
                case BagItem(enumParam168):
                    enumParam = enumParam168;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam169):
                    enumParam = enumParam169;
                case PreciousLoot(enumParam170):
                    enumParam = enumParam170;
                case Meta(enumParam171):
                    enumParam = enumParam171;
                case Perk(enumParam172):
                    enumParam = enumParam172;
                case Skin(enumParam173):
                    enumParam = enumParam173;
                case Head(enumParam174):
                    enumParam = enumParam174;
                case Aspect(enumParam175):
                    enumParam = enumParam175;
                case BossRushStatueUnlock(enumParam176):
                    enumParam = enumParam176;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var flag: Bool;
        if (item._itemData.group == 7 && this.hasTalisman()) {
            var kind: tool.InventItemKind = this.getTalisman().kind;
            switch (kind) {
                case Weapon(enumParam177):
                    enumParam = enumParam177;
                case Active(enumParam178):
                    enumParam = enumParam178;
                case Talisman(enumParam179):
                    enumParam = enumParam179;
                case BagItem(enumParam180):
                    enumParam = enumParam180;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam181):
                    enumParam = enumParam181;
                case PreciousLoot(enumParam182):
                    enumParam = enumParam182;
                case Meta(enumParam183):
                    enumParam = enumParam183;
                case Perk(enumParam184):
                    enumParam = enumParam184;
                case Skin(enumParam185):
                    enumParam = enumParam185;
                case Head(enumParam186):
                    enumParam = enumParam186;
                case Aspect(enumParam187):
                    enumParam = enumParam187;
                case BossRushStatueUnlock(enumParam188):
                    enumParam = enumParam188;
            }
            flag = enumParam != "PrisonerCloth";
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (!flag) {
            if (item._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var itemKind3: tool.InventItemKind;
                itemKind3 = item.kind;
                switch (itemKind3) {
                    case Weapon(enumParam189):
                        enumParam = enumParam189;
                    case Active(enumParam190):
                        enumParam = enumParam190;
                    case Talisman(enumParam191):
                        enumParam = enumParam191;
                    case BagItem(enumParam192):
                        enumParam = enumParam192;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam193):
                        enumParam = enumParam193;
                    case PreciousLoot(enumParam194):
                        enumParam = enumParam194;
                    case Meta(enumParam195):
                        enumParam = enumParam195;
                    case Perk(enumParam196):
                        enumParam = enumParam196;
                    case Skin(enumParam197):
                        enumParam = enumParam197;
                    case Head(enumParam198):
                        enumParam = enumParam198;
                    case Aspect(enumParam199):
                        enumParam = enumParam199;
                    case BossRushStatueUnlock(enumParam200):
                        enumParam = enumParam200;
                }
                item._itemData = dataItem2.byId.get(enumParam);
            }
            var itemData: Rows.ItemRow2 = item._itemData;
            flag2 = (itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3) && (!this.hasEmptyActiveSlot() || !doubleOk && hasItem);
        } else {
            flag2 = true;
        }
        var flag3: Bool;
        if (!flag2) {
            if (item._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var itemKind4: tool.InventItemKind;
                itemKind4 = item.kind;
                switch (itemKind4) {
                    case Weapon(enumParam201):
                        enumParam = enumParam201;
                    case Active(enumParam202):
                        enumParam = enumParam202;
                    case Talisman(enumParam203):
                        enumParam = enumParam203;
                    case BagItem(enumParam204):
                        enumParam = enumParam204;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam205):
                        enumParam = enumParam205;
                    case PreciousLoot(enumParam206):
                        enumParam = enumParam206;
                    case Meta(enumParam207):
                        enumParam = enumParam207;
                    case Perk(enumParam208):
                        enumParam = enumParam208;
                    case Skin(enumParam209):
                        enumParam = enumParam209;
                    case Head(enumParam210):
                        enumParam = enumParam210;
                    case Aspect(enumParam211):
                        enumParam = enumParam211;
                    case BossRushStatueUnlock(enumParam212):
                        enumParam = enumParam212;
                }
                item._itemData = dataItem3.byId.get(enumParam);
            }
            var itemData2: Rows.ItemRow2 = item._itemData;
            flag3 = (itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6) && (item.hasTag("DualWeaponBase") || item.hasTag("DualWeaponOffhand")) && !this.hasNoWeaponEquipped();
        } else {
            flag3 = true;
        }
        if (!flag3) {
            if (item._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var itemKind5: tool.InventItemKind;
                itemKind5 = item.kind;
                switch (itemKind5) {
                    case Weapon(enumParam213):
                        enumParam = enumParam213;
                    case Active(enumParam214):
                        enumParam = enumParam214;
                    case Talisman(enumParam215):
                        enumParam = enumParam215;
                    case BagItem(enumParam216):
                        enumParam = enumParam216;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam217):
                        enumParam = enumParam217;
                    case PreciousLoot(enumParam218):
                        enumParam = enumParam218;
                    case Meta(enumParam219):
                        enumParam = enumParam219;
                    case Perk(enumParam220):
                        enumParam = enumParam220;
                    case Skin(enumParam221):
                        enumParam = enumParam221;
                    case Head(enumParam222):
                        enumParam = enumParam222;
                    case Aspect(enumParam223):
                        enumParam = enumParam223;
                    case BossRushStatueUnlock(enumParam224):
                        enumParam = enumParam224;
                }
                item._itemData = dataItem4.byId.get(enumParam);
            }
        } else {
            return true;
        }
        var itemData3: Rows.ItemRow2 = item._itemData;
        if (itemData3.group != 4 && itemData3.group != 5 && itemData3.group != 6) {
            return false;
        }
        if (this.hasEmptyWeaponSlot()) {
            return (!doubleOk ? hasItem : false);
        }
        return true;
    }

    public function onReload(): Void {
        var i: Int;
        if (pr.Game.ME != null) {
            i = 0;
            while (i < this.items.length) {
                var curItem: tool.InventItem;
                curItem = this.items[i];
                var curId: Int;
                curId = curItem.permanentId;
                var j: Int;
                j = i + 1;
                while (j < this.items.length) {
                    var otherItem: tool.InventItem;
                    otherItem = this.items[j];
                    var otherId: Int;
                    otherId = otherItem.permanentId;
                    if (curId == otherId) {
                        otherItem.permanentId = pr.Game.ME.data.getNextItemPermanentId();
                        var curPermId: Int;
                        curPermId = otherItem.permanentId;
                    }
                    j++;
                }
                i++;
            }
        }
        i = 0;
        while (i < this.items.length) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataItem = Data.item;
            var kind: tool.InventItemKind = this.items[i].kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam76):
                    enumParam = enumParam76;
                case Active(enumParam77):
                    enumParam = enumParam77;
                case Talisman(enumParam78):
                    enumParam = enumParam78;
                case BagItem(enumParam79):
                    enumParam = enumParam79;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam80):
                    enumParam = enumParam80;
                case PreciousLoot(enumParam81):
                    enumParam = enumParam81;
                case Meta(enumParam82):
                    enumParam = enumParam82;
                case Perk(enumParam83):
                    enumParam = enumParam83;
                case Skin(enumParam84):
                    enumParam = enumParam84;
                case Head(enumParam85):
                    enumParam = enumParam85;
                case Aspect(enumParam86):
                    enumParam = enumParam86;
                case BossRushStatueUnlock(enumParam87):
                    enumParam = enumParam87;
            }
            var dataItemData: Rows.ItemRow2 = (cast dataItem.byId.get(enumParam) : Rows.ItemRow2);
            if (dataItemData != null) {
                var item: tool.InventItem = this.items[i];
                if (!item.hasTag("Deprecated")) {
                    i++;
                    continue;
                }
            }
            this.remove(this.items[i]);
        }
        for (i in this.items) {
            i.onReload();
        }
    }
}

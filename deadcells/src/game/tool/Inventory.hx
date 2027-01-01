// This file has been completely decompiled.
package tool;

import tool.Weapon;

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
        if (i.getItemData().group == Data.Item_group.Talisman && this.hasTalisman()) {
            throw "Already have a talisman!";
        }
        i.posID = -1;
        this.items.push(i);
        this.equip(i);
        return i;
    }

    public function putInBackpack(i: tool.InventItem): tool.InventItem {
        var itemData: Data.Item = i.getItemData();
        if (itemData.group != Data.Item_group.Melee && itemData.group != Data.Item_group.Ranged && itemData.group != Data.Item_group.Shield) {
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
            if (i.getItemData().group == Data.Item_group.Talisman) {
                return true;
            }
        }
        return false;
    }

    public function getTalisman(): tool.InventItem {
        for (i in this.items) {
            if (i.getItemData().group == Data.Item_group.Talisman) {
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
        var flag: Bool = itemData.group == Data.Item_group.DeployedTrap || itemData.group == Data.Item_group.Grenade || itemData.group == Data.Item_group.SideKick || itemData.group == Data.Item_group.Power;
        var byData = by.getItemData();
        var flag2: Bool;
        if (flag == (byData.group == Data.Item_group.DeployedTrap || byData.group == Data.Item_group.Grenade || byData.group == Data.Item_group.SideKick || byData.group == Data.Item_group.Power)) {
            var itemData2 = old.getItemData();
            var flag3: Bool = itemData2.group == Data.Item_group.Melee || itemData2.group == Data.Item_group.Ranged || itemData2.group == Data.Item_group.Shield;
            var byData2 = by.getItemData();
            flag2 = flag3 != (byData2.group == Data.Item_group.Melee || byData2.group == Data.Item_group.Ranged || byData2.group == Data.Item_group.Shield);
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
            var kindId: String;
            switch (kind) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            if (kindId == k) {
                this.remove(this.items[i]);
            } else {
                i++;
            }
        }
    }

    public function hasPerk(): Bool {
        for (i in this.items) {
            if (i.getItemData().group == Data.Item_group.Perk) {
                return true;
            }
        }
        return false;
    }

    public function removeAllPerks(): Void {
        for (i in this.items.copy()) {
            if (i.getItemData().group == Data.Item_group.Perk) {
                this.items.remove(i);
            }
        }
    }

    public function getAllPerks(): Array<tool.InventItem> {
        var out: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (i in this.items.copy()) {
            if (i.getItemData().group == Data.Item_group.Perk) {
                out.push(i);
            }
        }
        return out;
    }

    public function hasAspect(): Bool {
        for (i in this.items) {
            if (i.getItemData().group == Data.Item_group.Aspect) {
                return true;
            }
        }
        return false;
    }

    public function removeAllAspects(): Void {
        for (i in this.items.copy()) {
            if (i.getItemData().group == Data.Item_group.Aspect) {
                this.items.remove(i);
            }
        }
    }

    public function removeOne(k: String): Bool {
        for (i in this.items) {
            var iKind: tool.InventItemKind;
            iKind = i.kind;
            var kindId: String;
            switch (iKind) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            if (kindId == k) {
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
                var itemData: Data.Item = gi.getItemData();
                if (itemData.group == Data.Item_group.Melee || itemData.group == Data.Item_group.Ranged || itemData.group == Data.Item_group.Shield) {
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
                    var kindId: String;
                    switch (giKind3) {
                        case Weapon(id): kindId = id;
                        case Active(id): kindId = id;
                        case Talisman(id): kindId = id;
                        case BagItem(id): kindId = id;
                        case __D_Passive: kindId = null;
                        case Consumable(id): kindId = id;
                        case PreciousLoot(id): kindId = id;
                        case Meta(id): kindId = id;
                        case Perk(id): kindId = id;
                        case Skin(id): kindId = id;
                        case Head(id): kindId = id;
                        case Aspect(id): kindId = id;
                        case BossRushStatueUnlock(id): kindId = id;
                    }
                    throw "You can't stock Weapon : " + kindId + " - Use ReplaceItem UI";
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
                var kindId: String;
                switch (giKind4) {
                    case Weapon(id): kindId = id;
                    case Active(id): kindId = id;
                    case Talisman(id): kindId = id;
                    case BagItem(id): kindId = id;
                    case __D_Passive: kindId = null;
                    case Consumable(id): kindId = id;
                    case PreciousLoot(id): kindId = id;
                    case Meta(id): kindId = id;
                    case Perk(id): kindId = id;
                    case Skin(id): kindId = id;
                    case Head(id): kindId = id;
                    case Aspect(id): kindId = id;
                    case BossRushStatueUnlock(id): kindId = id;
                }
                throw "You can't stock Actives : " + kindId + " - Use ReplaceItem UI";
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
            if ((itemData.group == Data.Item_group.Melee || itemData.group == Data.Item_group.Ranged || itemData.group == Data.Item_group.Shield) && i.posID == posId) {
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
                var itemData: Data.Item;
                itemData = equippedWeaponOn._itemData;
                flag = (itemData.group == Data.Item_group.Melee || itemData.group == Data.Item_group.Ranged || itemData.group == Data.Item_group.Shield) && (equippedWeaponOn.hasTag("DualWeaponBase") || equippedWeaponOn.hasTag("DualWeaponOffhand"));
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
            var itemData: Data.Item = i.getItemData();
            flag = itemData.group == Data.Item_group.Melee || itemData.group == Data.Item_group.Ranged || itemData.group == Data.Item_group.Shield;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var itemData2: Data.Item = i.getItemData();
            flag2 = !((itemData2.group == Data.Item_group.Melee || itemData2.group == Data.Item_group.Ranged || itemData2.group == Data.Item_group.Shield) && (i.hasTag("DualWeaponBase") || i.hasTag("DualWeaponOffhand")));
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
            var kindId: String;
            switch (iKind) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            if (kindId == ik) {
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
                case Weapon(id):
                    ik = id;
                case Active(id):
                    ik = id;
                case Talisman(id):
                    ik = id;
                case BagItem(id):
                    ik = id;
                case __D_Passive:
                    ik = null;
                case Consumable(id):
                    ik = id;
                case PreciousLoot(id):
                    ik = id;
                case Meta(id):
                    ik = id;
                case Perk(id):
                    ik = id;
                case Skin(id):
                    ik = id;
                case Head(id):
                    ik = id;
                case Aspect(id):
                    ik = id;
                case BossRushStatueUnlock(id):
                    ik = id;
            }
            if (ik != null && Data.item.byId.get(ik).group.toInt() == g) {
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
                case Weapon(id):
                    ik = id;
                case Active(id):
                    ik = id;
                case Talisman(id):
                    ik = id;
                case BagItem(id):
                    ik = id;
                case __D_Passive:
                    ik = null;
                case Consumable(id):
                    ik = id;
                case PreciousLoot(id):
                    ik = id;
                case Meta(id):
                    ik = id;
                case Perk(id):
                    ik = id;
                case Skin(id):
                    ik = id;
                case Head(id):
                    ik = id;
                case Aspect(id):
                    ik = id;
                case BossRushStatueUnlock(id):
                    ik = id;
            }
            if (ik != null && Data.item.byId.get(ik).group.toInt() == g) {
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
            var kindId: String;
            switch (iKind) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            if (kindId == k) {
                return true;
            }
        }
        return false;
    }

    public function findItemKindOrTransformed(k: String, ignoreLegendary: Null<Bool> = false): tool.InventItem {
        var item = Data.item.byId.get(k);
        var list: Array<Data.Item_tags> = ([] : Array<Data.Item_tags>);
        for (tag2 in item.tags.castArray()) {
            if (tag2.tagId == Data.ItemTagKind.Unique) {
                list.push(tag2);
            }
        }
        if (list.length > 0) {
            ignoreLegendary = false;
        }
        var i: tool.InventItem = null;
        var kindId: String;
        var altItem: Data.Item;
        for (i2 in this.items) {
            i = i2;
            if (cast(ignoreLegendary, Bool) && i.hasAffix("Legendary")) {
                continue;
            }
            kindId = i.getKindId();
            var str: String;
            str = k;
            var flag: Bool;
            if (kindId != k) {
                altItem = (i.getItemData().commonProps : Data.Item_commonProps).item;
                flag = altItem != null && altItem.id.toString() == k;
            } else {
                flag = true;
            }
            if (flag) {
                return i;
            }
        }
        var linkedItems: Array<Data.Item_commonProps_linkedItems> = item.commonProps.linkedItems;
        if (linkedItems != null) {
            for (links in linkedItems) {
                for (i in this.items) {
                    if (cast(ignoreLegendary, Bool) && i.hasAffix("Legendary")) {
                        continue;
                    }
                    kindId = i.getKindId();
                    var item2: String;
                    item2 = links.itemId.toString();
                    var flag2: Bool;
                    if (kindId != item2) {
                        altItem = (i.getItemData().commonProps : Data.Item_commonProps).item;
                        flag2 = altItem != null && altItem.id.toString() == links.itemId.toString();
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
            if ((itemData.group == Data.Item_group.DeployedTrap || itemData.group == Data.Item_group.Grenade || itemData.group == Data.Item_group.SideKick || itemData.group == Data.Item_group.Power) && i.posID == posID) {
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
                case Weapon(id):
                    enumParam = id;
                case Active(id):
                    enumParam = id;
                case Talisman(id):
                    enumParam = id;
                case BagItem(id):
                    enumParam = id;
                case __D_Passive:
                    enumParam = null;
                case Consumable(id):
                    enumParam = id;
                case PreciousLoot(id):
                    enumParam = id;
                case Meta(id):
                    enumParam = id;
                case Perk(id):
                    enumParam = id;
                case Skin(id):
                    enumParam = id;
                case Head(id):
                    enumParam = id;
                case Aspect(id):
                    enumParam = id;
                case BossRushStatueUnlock(id):
                    enumParam = id;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var flag: Bool;
        if (item._itemData.group == Data.Item_group.Talisman && this.hasTalisman()) {
            var kind: tool.InventItemKind = this.getTalisman().kind;
            switch (kind) {
                case Weapon(id):
                    enumParam = id;
                case Active(id):
                    enumParam = id;
                case Talisman(id):
                    enumParam = id;
                case BagItem(id):
                    enumParam = id;
                case __D_Passive:
                    enumParam = null;
                case Consumable(id):
                    enumParam = id;
                case PreciousLoot(id):
                    enumParam = id;
                case Meta(id):
                    enumParam = id;
                case Perk(id):
                    enumParam = id;
                case Skin(id):
                    enumParam = id;
                case Head(id):
                    enumParam = id;
                case Aspect(id):
                    enumParam = id;
                case BossRushStatueUnlock(id):
                    enumParam = id;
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
                    case Weapon(id):
                        enumParam = id;
                    case Active(id):
                        enumParam = id;
                    case Talisman(id):
                        enumParam = id;
                    case BagItem(id):
                        enumParam = id;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(id):
                        enumParam = id;
                    case PreciousLoot(id):
                        enumParam = id;
                    case Meta(id):
                        enumParam = id;
                    case Perk(id):
                        enumParam = id;
                    case Skin(id):
                        enumParam = id;
                    case Head(id):
                        enumParam = id;
                    case Aspect(id):
                        enumParam = id;
                    case BossRushStatueUnlock(id):
                        enumParam = id;
                }
                item._itemData = dataItem2.byId.get(enumParam);
            }
            var itemData: Data.Item = item._itemData;
            flag2 = (itemData.group == Data.Item_group.DeployedTrap || itemData.group == Data.Item_group.Grenade || itemData.group == Data.Item_group.SideKick || itemData.group == Data.Item_group.Power) && (!this.hasEmptyActiveSlot() || !doubleOk && hasItem);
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
                    case Weapon(id):
                        enumParam = id;
                    case Active(id):
                        enumParam = id;
                    case Talisman(id):
                        enumParam = id;
                    case BagItem(id):
                        enumParam = id;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(id):
                        enumParam = id;
                    case PreciousLoot(id):
                        enumParam = id;
                    case Meta(id):
                        enumParam = id;
                    case Perk(id):
                        enumParam = id;
                    case Skin(id):
                        enumParam = id;
                    case Head(id):
                        enumParam = id;
                    case Aspect(id):
                        enumParam = id;
                    case BossRushStatueUnlock(id):
                        enumParam = id;
                }
                item._itemData = dataItem3.byId.get(enumParam);
            }
            var itemData2: Data.Item = item._itemData;
            flag3 = (itemData2.group == Data.Item_group.Melee || itemData2.group == Data.Item_group.Ranged || itemData2.group == Data.Item_group.Shield) && (item.hasTag("DualWeaponBase") || item.hasTag("DualWeaponOffhand")) && !this.hasNoWeaponEquipped();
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
                    case Weapon(id):
                        enumParam = id;
                    case Active(id):
                        enumParam = id;
                    case Talisman(id):
                        enumParam = id;
                    case BagItem(id):
                        enumParam = id;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(id):
                        enumParam = id;
                    case PreciousLoot(id):
                        enumParam = id;
                    case Meta(id):
                        enumParam = id;
                    case Perk(id):
                        enumParam = id;
                    case Skin(id):
                        enumParam = id;
                    case Head(id):
                        enumParam = id;
                    case Aspect(id):
                        enumParam = id;
                    case BossRushStatueUnlock(id):
                        enumParam = id;
                }
                item._itemData = dataItem4.byId.get(enumParam);
            }
        } else {
            return true;
        }
        var itemData3: Data.Item = item._itemData;
        if (itemData3.group != Data.Item_group.Melee && itemData3.group != Data.Item_group.Ranged && itemData3.group != Data.Item_group.Shield) {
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
            var kindId: String;
            switch (kind) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            var dataItemData: Data.Item = dataItem.byId.get(kindId);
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

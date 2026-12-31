// This file has been completely decompiled.
package tool.mod.script;

import steam.Api;

class Meta {
    public static inline function isItemUnlocked(_itemName: String): Bool {
        return Main.ME.user.itemMeta.hasUnlockedItem(_itemName);
    }

    public static function getAllLockedItemNames(): Array<String> {
        var allLockedItems: Array<String> = Main.ME.user.itemMeta.getAllLockedItems();
        var result: Array<String> = new Array();
        for (item in allLockedItems) {
            result.push(item);
        }
        return result;
    }

    public static function getAllUnlockedItemNames(): Array<String> {
        var res: Array<String> = new Array();
        res.concat(tool.mod.script.Meta.getAllUnlockedWeaponNames());
        res.concat(tool.mod.script.Meta.getAllUnlockedSkillNames());
        res.concat(tool.mod.script.Meta.getAllUnlockedMetaNames());
        return res;
    }

    public static function getAllUnlockedWeaponNames(): Array<String> {
        var unlockedWeapons: Array<String> = Main.ME.user.itemMeta.getAllLockedItems();
        var result: Array<String> = new Array();
        for (item in unlockedWeapons) {
            result.push(item);
        }
        return result;
    }

    public static function getAllUnlockedSkillNames(): Array<String> {
        var unlockedSkills: Array<String> = Main.ME.user.itemMeta.getAllLockedItems();
        var result: Array<String> = new Array();
        for (item in unlockedSkills) {
            result.push(item);
        }
        return result;
    }

    public static function getAllUnlockedMetaNames(): Array<String> {
        var unlockedMeta: Array<String> = Main.ME.user.itemMeta.getAllMetaUnlocked();
        var result: Array<String> = new Array();
        for (item in unlockedMeta) {
            result.push(item);
        }
        return result;
    }

    public static inline function hasMetaRune(_runeName: String): Bool {
        return Main.ME.user.itemMeta.hasPermanentItem(_runeName);
    }

    public static function hasDlc(cdbId: String): Bool {
        var dlcKind: String = CdbKindsByName.getDlcKind(cdbId);
        var enumFromCdbId: tool.DLCId;
        if (dlcKind != null) {
            enumFromCdbId = tool.DLC.getEnumFromCdbId(dlcKind);
            if (tool.DLC.installMaskCacheDirty) {
                var installMask: Int;
                installMask = 0;
                var n: Int;
                n = 1;
                for (allEnum in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                        installMask = installMask | n;
                    }
                    n = n << 1;
                }
                tool.DLC.installMask = installMask;
                tool.DLC.installMaskCacheDirty = false;
            }
        } else {
            return true;
        }
        switch (enumFromCdbId) {
            case RiseOfTheGiant:
                return tool.DLC.installMask & 1 != 0;
            case BadSeed:
                return tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                return tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                return tool.DLC.installMask & 8 != 0;
            case Purple:
                return tool.DLC.installMask & 16 != 0;
            default:
                return false;
        }
    }

    public static function changeAssistModeValue(_enemyDamage: Float = 1.0, _enemyHealth: Float = 1.0, _trapDamage: Float = 1.0, _lock: Bool = false): Void {
        Main.ME.options.assistMode.enemyDamage = _enemyDamage;
        Main.ME.options.assistMode.enemyHealth = _enemyHealth;
        Main.ME.options.assistMode.trapDamage = _trapDamage;
        pr.Game.ME.lockAssistModeValues = _lock;
    }

    public static function setSaveKey(saveKey: String, data: Dynamic): Bool {
        if (pr.Game.ME.keyModdedSave.exists(saveKey)) {
            return false;
        }
        pr.Game.ME.keyModdedSave.set(saveKey, data);
        return true;
    }

    public static function getSaveKey(saveKey: String): Dynamic {
        if (!pr.Game.ME.keyModdedSave.exists(saveKey)) {
            return null;
        }
        return pr.Game.ME.keyModdedSave.get(saveKey);
    }

    public static inline function removeSaveKey(saveKey: String): Bool {
        return pr.Game.ME.keyModdedSave.remove(saveKey);
    }
}

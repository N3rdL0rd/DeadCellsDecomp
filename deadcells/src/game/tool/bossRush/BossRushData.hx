// This file has been completely decompiled.
package tool.bossRush;

import steam.Api;

class BossRushData implements hxbit.Serializable {
    public static var CUSTOM_BR_IDX: Int = 4;

    @:s public var unlockedGameMode: Array<{ var idx: Int; var unlock: Bool; }>;
    @:s public var newGameMode: Null<Int>;
    @:s public var unlockCustomMode: Bool;
    @:s @range(4) public var basement: Int;
    @:s @range(4) public var cap: Int;
    @:s @range(3) public var pant: Int;
    @:s @range(4) public var skirt: Int;
    @:s @range(4) public var skull: Int;
    @:s @range(4) public var top: Int;
    @:s @range(4) public var weapon: Int;
    @:s @range(4) public var material: Int;
    @:s public var basementUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    @:s public var capUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    @:s public var pantUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    @:s public var skirtUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    @:s public var skullUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    @:s public var topUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    @:s public var weaponUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    @:s public var materialUnlock: Array<{ var idx: Int; var unlock: Bool; }>;

    public function new() {
        this.unlockedGameMode = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.unlockedGameMode.push({ idx: 0, unlock: true });
        this.unlockedGameMode.push({ idx: 1, unlock: false });
        this.unlockedGameMode.push({ idx: 2, unlock: false });
        this.unlockedGameMode.push({ idx: 3, unlock: false });
        this.unlockedGameMode.push({ idx: 4, unlock: false });
        this.unlockCustomMode = false;
        this.basement = 0;
        this.cap = 0;
        this.pant = 0;
        this.skirt = 0;
        this.skull = 0;
        this.top = 0;
        this.weapon = 0;
        this.material = 0;
        this.basementUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.capUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.pantUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.skirtUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.skullUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.topUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.weaponUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.materialUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        var dyn: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).basement : Dynamic).range[0], Float));
        for (i in 0...dyn) {
            this.basementUnlock.push({ idx: i, unlock: i == 0 });
        }
        var dyn2: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).cap : Dynamic).range[0], Float));
        for (i in 0...dyn2) {
            this.capUnlock.push({ idx: i, unlock: i == 0 });
        }
        var dyn3: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).pant : Dynamic).range[0], Float));
        for (i in 0...dyn3) {
            this.pantUnlock.push({ idx: i, unlock: i == 0 });
        }
        var dyn4: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).skirt : Dynamic).range[0], Float));
        for (i in 0...dyn4) {
            this.skirtUnlock.push({ idx: i, unlock: i == 0 });
        }
        var dyn5: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).skull : Dynamic).range[0], Float));
        for (i in 0...dyn5) {
            this.skullUnlock.push({ idx: i, unlock: i == 0 });
        }
        var dyn6: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).top : Dynamic).range[0], Float));
        for (i in 0...dyn6) {
            this.topUnlock.push({ idx: i, unlock: i == 0 });
        }
        var dyn7: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).weapon : Dynamic).range[0], Float));
        for (i in 0...dyn7) {
            this.weaponUnlock.push({ idx: i, unlock: i == 0 });
        }
        var dyn8: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).material : Dynamic).range[0], Float));
        for (i in 0...dyn8) {
            this.materialUnlock.push({ idx: i, unlock: i == 0 });
        }
    }

    public function unlockGameMode(idx: Int = 0): Void {
        if (idx >= this.unlockedGameMode.length) {
            this.unlockedGameMode.push({ idx: idx, unlock: true });
            return;
        }
        if (!this.unlockedGameMode[idx].unlock) {
            if (idx == tool.bossRush.BossRushData.CUSTOM_BR_IDX) {
                this.unlockCustomMode = true;
            } else {
                this.newGameMode = idx;
            }
            this.unlockedGameMode[idx].unlock = true;
        }
    }

    public function isAvailable(idx: Int): Bool {
        if (idx >= this.unlockedGameMode.length) {
            this.unlockedGameMode.push({ idx: idx, unlock: false });
            return false;
        }
        var isShort: Bool;
        if (this.unlockedGameMode[idx].unlock) {
            isShort = idx < 2;
        } else {
            return false;
        }
        return this.hasSeenEnoughBoss(isShort);
    }

    public function hasUnlockPart(kind: String, step: Int): Bool {
        switch (kind) {
            case "BRS_Basement":
                return this.basementUnlock[step].unlock;
            case "BRS_Cap":
                return this.capUnlock[step].unlock;
            case "BRS_Material":
                return this.materialUnlock[step].unlock;
            case "BRS_Pant":
                return this.pantUnlock[step].unlock;
            case "BRS_Skirt":
                return this.skirtUnlock[step].unlock;
            case "BRS_Skull":
                return this.skullUnlock[step].unlock;
            case "BRS_Top":
                return this.topUnlock[step].unlock;
            case "BRS_Weapon":
                return this.weaponUnlock[step].unlock;
            default:
                return false;
        }
    }

    public function getMaterial(): String {
        var material: Int = this.material;
        switch (material) {
            case 0:
                return "Stone";
            case 1:
                return "Copper";
            case 2:
                return "Gold";
            case 3:
                return "Shiny";
            default:
                return "Stone";
        }
    }

    public function getPantSpriteName(): String {
        return 'statueBRPant${this.getMaterial()}${this.pant}';
    }

    public function getTopSpriteName(): String {
        return 'statueBRTop${this.getMaterial()}${this.top}';
    }

    public function hasSeenEnoughBoss(isShort: Bool): Bool {
        var rtIterator57Rows = (cast (cast (Data.bossRush.all)) : Array<Rows.LevelRow3>);
        var rtIterator57Index: Int = 0;
        while (rtIterator57Index < rtIterator57Rows.length) {
            var brData = rtIterator57Rows[rtIterator57Index++];
            var count: Int;
            count = 0;
            var length: Int = (isShort ? 1 : brData.longModeLength);
            var rtIterator345Rows = (cast brData.bosses : Array<Rows.BossRushBossesRow>);
            var rtIterator345Index: Int = 0;
            while (rtIterator345Index < rtIterator345Rows.length) {
                var stage = rtIterator345Rows[rtIterator345Index++];
                var dlc2: String;
                dlc2 = (stage : Data.BossRush_bosses).boss.dlc;
                var installMaskCacheDirty: Bool;
                if (dlc2 != null) {
                    var enumFromCdbId: tool.DLCId;
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(dlc2);
                    installMaskCacheDirty = tool.DLC.installMaskCacheDirty;
                    if (installMaskCacheDirty) {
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
                        installMaskCacheDirty = false;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    installMaskCacheDirty = true;
                }
                var installMaskCacheDirty2: Bool;
                if (installMaskCacheDirty) {
                    var dlc3: String;
                    dlc3 = (stage : Data.BossRush_bosses).level.dlc;
                    if (dlc3 != null) {
                        var enumFromCdbId2: tool.DLCId;
                        enumFromCdbId2 = tool.DLC.getEnumFromCdbId(dlc3);
                        installMaskCacheDirty2 = tool.DLC.installMaskCacheDirty;
                        if (installMaskCacheDirty2) {
                            var installMask2: Int;
                            installMask2 = 0;
                            var n2: Int;
                            n2 = 1;
                            for (allEnum2 in Type.allEnums(tool.DLCId)) {
                                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum2))) {
                                    installMask2 = installMask2 | n2;
                                }
                                n2 = n2 << 1;
                            }
                            tool.DLC.installMask = installMask2;
                            installMaskCacheDirty2 = false;
                            tool.DLC.installMaskCacheDirty = false;
                        }
                        switch (enumFromCdbId2) {
                            case RiseOfTheGiant:
                                installMaskCacheDirty2 = tool.DLC.installMask & 1 != 0;
                            case BadSeed:
                                installMaskCacheDirty2 = tool.DLC.installMask & 2 != 0;
                            case FatalFalls:
                                installMaskCacheDirty2 = tool.DLC.installMask & 4 != 0;
                            case TheQueenAndTheSea:
                                installMaskCacheDirty2 = tool.DLC.installMask & 8 != 0;
                            case Purple:
                                installMaskCacheDirty2 = tool.DLC.installMask & 16 != 0;
                        }
                    } else {
                        installMaskCacheDirty2 = true;
                    }
                } else {
                    installMaskCacheDirty2 = false;
                }
                if (!installMaskCacheDirty2 || pr.Game.ME.user.userStats.getReachedBiomeCount(stage.level) <= 0) {
                    continue;
                }
                count++;
                if (count >= length) {
                    break;
                }
            }
            if (count < length) {
                return false;
            }
        }
        return true;
    }

    public function giveMissingBlueprints(hero: en.Hero, itemMeta: tool.ItemMetaManager): Void {
        if (this.skullUnlock[3].unlock && !itemMeta.hasRevealedItemOrInCollector("Mentor3")) {
            hero.pickBlueprint("Mentor3");
        }
        if (this.topUnlock[2].unlock && !itemMeta.hasRevealedItemOrInCollector("Mentor2")) {
            hero.pickBlueprint("Mentor2");
        }
        if (this.topUnlock[3].unlock && !itemMeta.hasRevealedItemOrInCollector("Mentor")) {
            hero.pickBlueprint("Mentor");
        }
        if (this.skirtUnlock[2].unlock && !itemMeta.hasRevealedItemOrInCollector("Mentor1")) {
            hero.pickBlueprint("Mentor1");
        }
        if (this.materialUnlock[3].unlock && !itemMeta.hasRevealedItemOrInCollector("VictoriusBeheaded2")) {
            hero.pickBlueprint("VictoriusBeheaded2");
        }
        if (this.capUnlock[3].unlock && !itemMeta.hasRevealedItemOrInCollector("VictoriusBeheaded3")) {
            hero.pickBlueprint("VictoriusBeheaded3");
        }
        if (this.weaponUnlock[2].unlock && !itemMeta.hasRevealedItemOrInCollector("VictoriusBeheaded1")) {
            hero.pickBlueprint("VictoriusBeheaded1");
        }
        if (this.weaponUnlock[1].unlock && !itemMeta.hasRevealedItemOrInCollector("VictoriusBeheaded")) {
            hero.pickBlueprint("VictoriusBeheaded");
        }
    }
}

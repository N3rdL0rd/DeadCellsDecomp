// This file has been completely decompiled.
import level.GameplayMod;

class CustomGameData implements hxbit.Serializable {
    @:s public var customName: String = null;
    @:s public var numMaxPotions: Int = -1;
    @:s public var numSaveMoney: Int = -1;
    @:s public var numRecycling: Int = -1;
    @:s public var numForgeRefine: Int = -1;
    @:s @noAchiev public var cursedChestNumCurse: Int = -1;
    @:s public var numBossCells: Int = -1;
    @:s @noAchiev public var startingMoney: Int = -1;
    @:s @noAchiev public var mutationLimit: Int = -1;
    @:s @noAchiev public var colorless: Bool = false;
    @:s @noAchiev public var legendary: Bool = false;
    @:s @noAchiev public var unlimitedAmmo: Bool = false;
    @:s public var legendariesDisabled: Bool = false;
    @:s public var forgeUndergroundDisabled: Bool = false;
    @:s public var perkDisabled: Bool = false;
    @:s public var chargedObjectDisabled: Bool = false;
    @:s public var freeObjectDisabled: Bool = false;
    @:s public var oneShotProtectionDisabled: Bool = false;
    @:s public var affixesDisabled: Bool = false;
    @:s @noAchiev public var authorizeDoublons: Bool = false;
    @:s @noAchiev public var unlockFountain: Bool = false;
    @:s public var oldShopCategories: Bool = false;
    @:s @noAchiev public var curseHitOnePercent: Bool = false;
    @:s public var prctForge: Array<Float> = [-1.0, -1.0, -1.0];
    @:s public var timerPermanent: Int = 0;
    @:s @noAchiev public var carriedInfection: Int = -1;
    @:s @noAchiev public var hasInfection: Bool = true;
    @:s public var hasInfectionForEasyDifficulties: Bool = false;
    @:s @noAchiev public var potionHealInfectionDisabled: Bool = false;
    @:s @noAchiev public var prctOfInfectedFood: Float = -1.0;
    @:s public var itemsLocked: Array<String>;
    @:s public var gpEnabled: Array<Int>;
    @:s public var randomSkin: Bool = false;
    @:s public var randomSkinEveryLevel: Bool = false;
    @:s public var skinsLocked: Array<String>;
    @:s public var preset: Int = -1;
    @:s public var fixedSeed: Int = -1;
    @:s @noAchiev public var forcedLeftWeapon: { var forgeLevel: Int; var id: String; };
    @:s @noAchiev public var forcedRightWeapon: { var forgeLevel: Int; var id: String; };
    @:s @noAchiev public var forcedLeftSkill: { var forgeLevel: Int; var id: String; };
    @:s @noAchiev public var forcedRightSkill: { var forgeLevel: Int; var id: String; };
    @:s @noAchiev public var useCustomBindings: Bool = false;
    @:s public var hasLockedTooManyItems: Bool;
    @:s public var randomHead: Bool = false;
    @:s public var randomHeadEveryLevel: Bool = false;
    @:s public var headsLocked: Array<String>;
    public function new() {
    }

    public static function gpCanBeUsedInStream(id: GameplayMod): Bool {
        var meta: Dynamic = haxe.rtti.Meta.getFields(GameplayMod);
        for (k in Reflect.fields(meta)) {
            if (id == (cast Type.createEnum(GameplayMod, k, null) : GameplayMod) && Reflect.hasField(Reflect.field(meta, k), "noStream")) {
                return false;
            }
        }
        return true;
    }

    public static function gpCanBeUsedInCustom(id: GameplayMod): Bool {
        var meta: Dynamic = haxe.rtti.Meta.getFields(GameplayMod);
        for (k in Reflect.fields(meta)) {
            if (id == (cast Type.createEnum(GameplayMod, k, null) : GameplayMod) && Reflect.hasField(Reflect.field(meta, k), "noCustom")) {
                return false;
            }
        }
        return true;
    }

    public static function load(forceNew: Bool = false, slot: Null<Int>): CustomGameData {
        var var40: String;
        var var10: Bool;
        var var61: String;
        var var17: Dynamic;
        var var13: Dynamic;
        var cgdata: CustomGameData = new CustomGameData();
        var d: Dynamic;
        if (!forceNew) {
            var var5: Null<Int> = (Main.ME.options == null ? 0 : Main.ME.options.curSlot);
            if (slot == null) {
                var40 = "customGameData_" + ((var5 == null ? null : Std.string(var5))) + ".json";
            } else {
                var40 = (("customGameData_" + ((var5 == null ? null : Std.string(var5))) + "_customPreset_") + ((slot == null ? null : Std.string(slot)))) + ".json";
            }
            var10 = tool.File.exists(var40);
        } else {
            var10 = false;
        }
        if (var10) {
            try {
                var var53: Null<Int> = (Main.ME.options == null ? 0 : Main.ME.options.curSlot);
                d = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(tool.File.getBytes(slot == null ? "customGameData_" + ((var53 == null ? null : Std.string(var53))) + ".json" : (("customGameData_" + ((var53 == null ? null : Std.string(var53))) + "_customPreset_") + ((slot == null ? null : Std.string(slot)))) + ".json").toString())).doParse());
            } catch (var13:Dynamic) {
                d = null;
            }
            if (d != null) {
                for (f in Reflect.fields(d)) {
                    if (f == "__uid" || f == "") {
                        continue;
                    }
                    if (Reflect.hasField(cgdata, f)) {
                        try {
                            var17 = Reflect.field(d, f);
                            Reflect.setField(cgdata, f, var17);
                        } catch (var17:Dynamic) {
                        }
                    }
                }
            }
        } else {
            cgdata.save(slot);
        }
        var13 = cgdata.numMaxPotions;
        if (var13 == null) {
            cgdata.numMaxPotions = -1;
        }
        var13 = cgdata.numSaveMoney;
        if (var13 == null) {
            cgdata.numSaveMoney = -1;
        }
        var13 = cgdata.numRecycling;
        if (var13 == null) {
            cgdata.numRecycling = -1;
        }
        var13 = cgdata.numForgeRefine;
        if (var13 == null) {
            cgdata.numForgeRefine = -1;
        }
        var13 = cgdata.unlimitedAmmo;
        if (var13 == null) {
            cgdata.unlimitedAmmo = false;
        }
        var13 = cgdata.legendariesDisabled;
        if (var13 == null) {
            cgdata.legendariesDisabled = false;
        }
        var13 = cgdata.cursedChestNumCurse;
        if (var13 == null) {
            cgdata.cursedChestNumCurse = -1;
        }
        var13 = cgdata.numBossCells;
        if (var13 == null) {
            cgdata.numBossCells = -1;
        }
        var13 = cgdata.startingMoney;
        if (var13 == null) {
            cgdata.startingMoney = -1;
        }
        var13 = cgdata.forgeUndergroundDisabled;
        if (var13 == null) {
            cgdata.forgeUndergroundDisabled = false;
        }
        var13 = cgdata.perkDisabled;
        if (var13 == null) {
            cgdata.perkDisabled = false;
        }
        var13 = cgdata.chargedObjectDisabled;
        if (var13 == null) {
            cgdata.chargedObjectDisabled = false;
        }
        var13 = cgdata.freeObjectDisabled;
        if (var13 == null) {
            cgdata.freeObjectDisabled = false;
        }
        var13 = cgdata.oneShotProtectionDisabled;
        if (var13 == null) {
            cgdata.oneShotProtectionDisabled = false;
        }
        var13 = cgdata.affixesDisabled;
        if (var13 == null) {
            cgdata.affixesDisabled = false;
        }
        var13 = cgdata.unlockFountain;
        if (var13 == null) {
            cgdata.unlockFountain = false;
        }
        var13 = cgdata.mutationLimit;
        if (var13 == null) {
            cgdata.mutationLimit = -1;
        }
        var13 = cgdata.colorless;
        if (var13 == null) {
            cgdata.colorless = false;
        }
        var13 = cgdata.legendary;
        if (var13 == null) {
            cgdata.legendary = false;
        }
        var13 = cgdata.authorizeDoublons;
        if (var13 == null) {
            cgdata.authorizeDoublons = false;
        }
        var13 = cgdata.oldShopCategories;
        if (var13 == null) {
            cgdata.oldShopCategories = false;
        }
        var13 = cgdata.timerPermanent;
        if (var13 == null) {
            cgdata.timerPermanent = 0;
        }
        var13 = cgdata.curseHitOnePercent;
        if (var13 == null) {
            cgdata.curseHitOnePercent = false;
        }
        var13 = cgdata.carriedInfection;
        if (var13 == null) {
            cgdata.carriedInfection = 0;
        }
        var13 = cgdata.hasInfection;
        if (var13 == null) {
            cgdata.hasInfection = true;
        }
        var13 = cgdata.hasInfectionForEasyDifficulties;
        if (var13 == null) {
            cgdata.hasInfectionForEasyDifficulties = false;
        }
        var13 = cgdata.potionHealInfectionDisabled;
        if (var13 == null) {
            cgdata.potionHealInfectionDisabled = false;
        }
        var13 = cgdata.prctOfInfectedFood;
        if (var13 == null) {
            cgdata.prctOfInfectedFood = -1.0;
        }
        if (cgdata.prctForge == null) {
            cgdata.prctForge = [-1.0, -1.0, -1.0];
        }
        if (cgdata.itemsLocked == null) {
            cgdata.itemsLocked = ([] : Array<String>);
        } else {
            for (i in cgdata.itemsLocked.copy()) {
                if ((Data.item.byId.get(i) : Data.Item) == null) {
                    cgdata.itemsLocked.remove(i);
                }
            }
        }
        var13 = cgdata.randomSkin;
        if (var13 == null) {
            cgdata.randomSkin = false;
        }
        var13 = cgdata.randomSkinEveryLevel;
        if (var13 == null) {
            cgdata.randomSkinEveryLevel = false;
        }
        if (cgdata.skinsLocked == null) {
            cgdata.skinsLocked = ([] : Array<String>);
        } else {
            for (i in cgdata.skinsLocked.copy()) {
                if ((Data.item.byId.get(i) : Data.Item) == null) {
                    cgdata.skinsLocked.remove(i);
                }
            }
        }
        if (cgdata.gpEnabled == null) {
            cgdata.gpEnabled = [];
        }
        var13 = cgdata.preset;
        if (var13 == null) {
            cgdata.preset = -1;
        }
        var13 = cgdata.fixedSeed;
        if (var13 == null) {
            cgdata.fixedSeed = -1;
        }
        if (cgdata.forcedLeftWeapon == null || (Data.item.byId.get(cgdata.forcedLeftWeapon.id) : Data.Item) == null) {
            cgdata.forcedLeftWeapon = null;
        }
        if (cgdata.forcedRightWeapon == null || (Data.item.byId.get(cgdata.forcedRightWeapon.id) : Data.Item) == null) {
            cgdata.forcedRightWeapon = null;
        }
        if (cgdata.forcedLeftSkill == null || (Data.item.byId.get(cgdata.forcedLeftSkill.id) : Data.Item) == null) {
            cgdata.forcedLeftSkill = null;
        }
        if (cgdata.forcedRightSkill == null || (Data.item.byId.get(cgdata.forcedRightSkill.id) : Data.Item) == null) {
            cgdata.forcedRightSkill = null;
        }
        var13 = cgdata.useCustomBindings;
        if (var13 == null) {
            cgdata.useCustomBindings = false;
        }
        var13 = cgdata.hasLockedTooManyItems;
        if (var13 == null) {
            cgdata.hasLockedTooManyItems = false;
        }
        var13 = cgdata.randomHead;
        if (var13 == null) {
            cgdata.randomHead = false;
        }
        var13 = cgdata.randomHeadEveryLevel;
        if (var13 == null) {
            cgdata.randomHeadEveryLevel = false;
        }
        if (cgdata.headsLocked == null) {
            cgdata.headsLocked = ([] : Array<String>);
        } else {
            for (i in cgdata.headsLocked.copy()) {
                if ((Data.item.byId.get(i) : Data.Item) == null) {
                    cgdata.headsLocked.remove(i);
                }
            }
        }
        if (Main.ME.user != null) {
            cgdata.checkIntegrity(Main.ME.user);
        }
        return cgdata;
    }

    public function save(slot: Null<Int>): Void {
        var json: String = haxe.format.JsonPrinter.print(this, null, "\t");
        var bytes: haxe.io.Bytes = haxe.io.Bytes.ofString(json, null);
        var curSlot: Null<Int> = (Main.ME.options == null ? 0 : Main.ME.options.curSlot);
        tool.File.saveBytes(
            slot == null
                ? "customGameData_" + (curSlot == null ? null : Std.string(curSlot)) + ".json"
                : "customGameData_" + (curSlot == null ? null : Std.string(curSlot)) + "_customPreset_" + (slot == null ? null : Std.string(slot)) + ".json",
            bytes
        );
    }

    public function checkIntegrity(user: User): Void {
        if (this.numMaxPotions > user.itemMeta.getHealingsCount()) {
            this.numMaxPotions = user.itemMeta.getHealingsCount();
        }
        if (this.numSaveMoney > user.itemMeta.getMetaMoneyCount()) {
            this.numSaveMoney = user.itemMeta.getMetaMoneyCount();
        }
        if (this.numRecycling > user.itemMeta.getRecycleCount()) {
            this.numRecycling = user.itemMeta.getRecycleCount();
        }
        if (this.numForgeRefine > user.itemMeta.getForgeRefineProgress()) {
            this.numForgeRefine = user.itemMeta.getForgeRefineProgress();
        }
        if (this.cursedChestNumCurse > 999) {
            this.cursedChestNumCurse = 999;
        }
        if (this.numBossCells > user.br_numGot()) {
            this.numBossCells = user.br_numGot();
        }
        if (this.startingMoney > 50000) {
            this.startingMoney = 50000;
        }
        if (this.timerPermanent > 2) {
            this.timerPermanent = 0;
        }
        if (this.fixedSeed > 999999) {
            this.fixedSeed = -1;
        }
        for (i1 in 0...this.prctForge.length) {
            var var10: Float = this.prctForge[i1];
            if (user.itemMeta.f_getMaxLootRatio(i1 + 1) < var10) {
                this.prctForge[i1] = user.itemMeta.f_getMaxLootRatio(i1 + 1);
            }
            var var77: Float = this.prctForge[i1];
            if (user.itemMeta.f_getIngameLootRatio(i1 + 1) < var77) {
                this.prctForge[i1] = user.itemMeta.f_getIngameLootRatio(i1 + 1);
            }
            if (this.prctForge[i1] < 0.0) {
                this.prctForge[i1] = -1.0;
            }
        }
        if (user.br_numGot() < 1) {
            this.legendariesDisabled = false;
            this.forgeUndergroundDisabled = false;
            this.unlockFountain = false;
        }
        if (user.br_numGot() < 2) {
            this.unlimitedAmmo = false;
            this.chargedObjectDisabled = false;
            this.curseHitOnePercent = false;
            this.freeObjectDisabled = false;
        }
        if (user.br_numGot() < 3) {
            this.perkDisabled = false;
            this.oneShotProtectionDisabled = false;
            this.affixesDisabled = false;
        }
        for (i in this.itemsLocked.copy()) {
            if ((cast Data.item.byId.get(i) : Rows.ItemRow2) != null && user.itemMeta.hasUnlockedItem(i) && ((cast Data.item.byId.get(i) : Rows.ItemRow2).group == 9 || (cast Data.item.byId.get(i) : Rows.ItemRow2).droppable)) {
                continue;
            }
            this.itemsLocked.remove(i);
        }
        if (this.getPreset() == CGPreset.SpeedRun && !this.canUseSpeedRunPreset(user) || this.getPreset() == CGPreset.GlassNinja && !this.canUseGlassNinjaPreset(user) || this.getPreset() == CGPreset.FireAndFlame && !this.canUseFireAndFlame(user)) {
            this.setPreset(null);
        }
        var weaponIsValid2: Bool = this.weaponIsValid(user, this.forcedLeftWeapon, this.forcedRightWeapon);
        if (!weaponIsValid2) {
            this.forcedLeftWeapon = null;
        }
        var weaponIsValid3: Bool = this.weaponIsValid(user, this.forcedRightWeapon, this.forcedLeftWeapon);
        if (!weaponIsValid3) {
            this.forcedRightWeapon = null;
        }
        if (this.forcedLeftSkill != null && ((cast Data.item.byId.get(this.forcedLeftSkill.id) : Rows.ItemRow2) == null || !user.itemMeta.hasUnlockedItem(this.forcedLeftSkill.id) || !(cast Data.item.byId.get(this.forcedLeftSkill.id) : Rows.ItemRow2).droppable)) {
            this.forcedLeftSkill = null;
        }
        if (this.forcedRightSkill != null && ((cast Data.item.byId.get(this.forcedRightSkill.id) : Rows.ItemRow2) == null || !user.itemMeta.hasUnlockedItem(this.forcedRightSkill.id) || !(cast Data.item.byId.get(this.forcedRightSkill.id) : Rows.ItemRow2).droppable)) {
            this.forcedRightSkill = null;
        }
    }

    public function weaponIsValid(user: User, weapon: { var forgeLevel: Int; var id: String; }, otherWeapon: { var forgeLevel: Int; var id: String; }): Bool {
    var isDual: ((Rows.ItemRow2) -> Bool) = function(i) {
        var var1: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (var8 in i.tags) {
            if (var8.tag == "DualWeaponBase" || var8.tag == "DualWeaponOffhand") {
                var1.push(var8);
            }
        }
        return var1.length > 0;
    };
    var isMain: ((Rows.ItemRow2) -> Bool) = function(i) {
        var var1: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (var8 in i.tags) {
            if (var8.tag == "DualWeaponBase") {
                var1.push(var8);
            }
        }
        return var1.length > 0;
    };
    var isOffHand: ((Rows.ItemRow2) -> Bool) = function(i) {
        var var1: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (var8 in i.tags) {
            if (var8.tag == "DualWeaponOffhand") {
                var1.push(var8);
            }
        }
        return var1.length > 0;
    };
    if (weapon == null || (cast Data.item.byId.get(weapon.id) : Rows.ItemRow2) == null || !user.itemMeta.hasUnlockedItem(weapon.id)) {
        return false;
    }
    var inf: Rows.ItemRow2 = Data.item.byId.get(weapon.id);
    if (!isOffHand(inf) && !(cast Data.item.byId.get(weapon.id) : Rows.ItemRow2).droppable) {
        return false;
    }
    if (!isDual(inf)) {
        return true;
    }
    if (otherWeapon == null || (cast Data.item.byId.get(otherWeapon.id) : Rows.ItemRow2) == null || !user.itemMeta.hasUnlockedItem(otherWeapon.id)) {
        return false;
    }
    var otherInf: Rows.ItemRow2 = Data.item.byId.get(otherWeapon.id);
    return isDual(otherInf) && (isMain(inf) && isOffHand(otherInf) || isMain(otherInf) && isOffHand(inf)) && inf.commonProps.item == otherWeapon.id && otherInf.commonProps.item == weapon.id;
}

    public function disablingFieldAchievements(): Array<String> {
        var cgDataVanilla: CustomGameData = new CustomGameData();
        var out: Array<String> = ([] : Array<String>);
        var all: Array<String> = Reflect.fields(haxe.rtti.Meta.getFields(CustomGameData));
        var cmp: (String, String) -> Int = (a, b) -> Reflect.compare(a.toLowerCase(), b.toLowerCase());
        all.sort((cast cmp : ((Dynamic, Dynamic) -> Int)));
        for (s in all) {
            if (Reflect.hasField(Reflect.field(haxe.rtti.Meta.getFields(CustomGameData), s), "noAchiev") && Reflect.field(this, s) != Reflect.field(cgDataVanilla, s)) {
                out.push(s);
            }
        }
        return out;
    }

    public function computeLockedItemsStatus(user: User): Void {
        var usr: User = (user == null ? Main.ME.user : user);
        if (usr == null) {
            return;
        }
        var unlockedItemKinds: Array<String> = ([] : Array<String>);
        for (i in usr.itemMeta.getAllUnlockedWeapons()) {
            unlockedItemKinds.push(i);
        }
        for (i in usr.itemMeta.getAllUnlockedSkills()) {
            unlockedItemKinds.push(i);
        }
        var varArr: Array<Rows.ItemRow2> = cast (cast (Data.item.all));
        var varI: Int = 0;
        while (true) {
            if (varI >= varArr.length) break;
            var i = varArr[varI++];
            if (unlockedItemKinds.indexOf(i.id, null) != -1 && !i.droppable) {
                unlockedItemKinds.splice(unlockedItemKinds.indexOf(i.id, null), 1);
            }
        }
        var lockedItemsAndSkills: Array<String> = ([] : Array<String>);
        for (var56 in this.itemsLocked) {
            if (unlockedItemKinds.indexOf(var56, null) >= 0) {
                lockedItemsAndSkills.push(var56);
            }
        }
        var unlockedItemKindsLength: Int = unlockedItemKinds.length;
        var minItemAchievementCount: Int = (unlockedItemKindsLength < 20 ? unlockedItemKindsLength : 20);
        var unlockItemsCount: Int = unlockedItemKinds.length - lockedItemsAndSkills.length;
        this.hasLockedTooManyItems = unlockItemsCount < minItemAchievementCount;
    }

    public function allowAchievements(user: User): Bool {
        if (!this.hasGPModsEnabled() && this.disablingFieldAchievements().length == 0) {
            return !this.hasLockedTooManyItems;
        }
        return false;
    }

    public function gpIsEnabled(id: GameplayMod): Bool {
        for (gp in this.gpEnabled) {
            if (gp == Type.enumIndex(id)) {
                return true;
            }
        }
        return false;
    }

    public function enableGP(id: GameplayMod): Void {
        if (this.gpIsEnabled(id)) {
            return;
        }
        this.gpEnabled.push(Type.enumIndex(id));
    }

    public function disableGP(id: GameplayMod): Void {
        this.gpEnabled.remove(Type.enumIndex(id));
    }

    public function getGameplayMods(): Array<GameplayMod> {
        var out: Array<GameplayMod> = ([] : Array<GameplayMod>);
        for (gp in this.gpEnabled) {
            out.push(Type.createEnumIndex(GameplayMod, gp, null));
        }
        return out;
    }

    public function hasGPModsEnabled(): Bool {
        return this.getGameplayMods().length > 0;
    }

    public function setPreset(id: CGPreset): Void {
        var var2: Int = (id == null ? -1 : Type.enumIndex(id));
        this.preset = var2;
    }

    public function getPreset(): CGPreset {
        if (this.preset == -1) {
            return null;
        }
        return Type.createEnumIndex(CGPreset, this.preset, null);
    }

    public function canUseSpeedRunPreset(user: User): Bool {
        var items: Array<String> = ["RandomCC", "RandomBow", "RandomShield", "ShopRerolls", "ShopCategories"];
        for (i in items) {
            if (!user.itemMeta.hasUnlockedItem(i)) {
                return false;
            }
        }
        return true;
    }

    public function canUseGlassNinjaPreset(user: User): Bool {
        var items: Array<String> = ["EvilSword", "BackBlink", "Hook", "P_Bleed", "P_CDR_Kill", "P_DmgKill", "P_ManyMobsAround", "P_DeathBomb", "P_SpeedBuff"];
        for (i in items) {
            if (!user.itemMeta.hasUnlockedItem(i)) {
                return false;
            }
        }
        return true;
    }

    public function canUseFireAndFlame(user: User): Bool {
        var items: Array<String> = ["FireTurret", "FireBomb", "OilBomb", "Burner", "ThrowingTorch", "FireBall", "FlameThrower", "BackBlink", "Hook", "HolyWater"];
        for (i in items) {
            if (!user.itemMeta.hasUnlockedItem(i)) {
                return false;
            }
        }
        return true;
    }

    public function canRandomizeSkin(user: User): Bool {
        return user.itemMeta.listSkinAvailable().length > 1;
    }

    public function canRandomizeHead(user: User): Bool {
        return true;
    }

    public function unlockItem(id: String): Void {
        var group2: Int = (cast Data.item.byId.get(id) : Rows.ItemRow2).group;
        if (group2 == 13) {
            this.skinsLocked.remove(id);
        } else {
            var group3: Int = (cast Data.item.byId.get(id) : Rows.ItemRow2).group;
            if (group3 == 14) {
                this.headsLocked.remove(id);
            } else {
                this.itemsLocked.remove(id);
            }
        }
    }

    public function lockItem(id: String): Void {
        if (this.itemIsLocked(id)) {
            return;
        }
        var group2: Int = (cast Data.item.byId.get(id) : Rows.ItemRow2).group;
        if (group2 == 13) {
            this.skinsLocked.push(id);
        } else {
            var group3: Int = (cast Data.item.byId.get(id) : Rows.ItemRow2).group;
            if (group3 == 14) {
                this.headsLocked.push(id);
            } else {
                this.itemsLocked.push(id);
            }
        }
    }

    public function itemIsLocked(id: String): Bool {
        var lockedArray: Array<String>;
        var group2: Int = (cast Data.item.byId.get(id) : Rows.ItemRow2).group;
        if (group2 == 13) {
            lockedArray = this.skinsLocked;
        } else {
            var group3: Int = (cast Data.item.byId.get(id) : Rows.ItemRow2).group;
            if (group3 == 14) {
                lockedArray = this.headsLocked;
            } else {
                lockedArray = this.itemsLocked;
            }
        }
        var i: Int = 0;
        while (i < lockedArray.length) {
            var idd: String = lockedArray[i];
            i++;
            if (idd == id) {
                return true;
            }
        }
        return false;
    }

    public function hasCustomStartEquipment(): Bool {
        return this.forcedLeftWeapon != null || this.forcedRightWeapon != null || this.forcedLeftSkill != null || this.forcedRightSkill != null;
    }

    public function hasCustomForgePrct(): Bool {
        if (!(this.prctForge[0] >= 0.0)) {
            if (!(this.prctForge[1] >= 0.0)) {
                return this.prctForge[2] >= 0.0;
            }
        }
        return true;
    }

    public static function __anon_6719(i: Rows.ItemRow2): Bool {
        var var1: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (var8 in i.tags) {
            if (var8.tag != "DualWeaponBase" && var8.tag != "DualWeaponOffhand") {
                continue;
            }
            var1.push(var8);
        }
        return var1.length > 0;
    }

    public static function __anon_6720(i: Rows.ItemRow2): Bool {
        var var1: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (var8 in i.tags) {
            if (var8.tag == "DualWeaponBase") {
                var1.push(var8);
            }
        }
        return var1.length > 0;
    }

    public static function __anon_6721(i: Rows.ItemRow2): Bool {
        var var1: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (var8 in i.tags) {
            if (var8.tag == "DualWeaponOffhand") {
                var1.push(var8);
            }
        }
        return var1.length > 0;
    }

    public static function __anon_6724(var0: ((String, String) -> Int), var1: Dynamic, var2: Dynamic): Int {
        var var3: String = (var1 == null ? null : Std.string(var1));
        var var4: String = (var2 == null ? null : Std.string(var2));
        return var0(var3, var4);
    }
}

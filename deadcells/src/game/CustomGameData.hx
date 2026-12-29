// This file has been completely decompiled.
import level.GameplayMod;

class CustomGameData implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(CustomGameData);

    public var customName: String;
    public var numMaxPotions: Int;
    public var numSaveMoney: Int;
    public var numRecycling: Int;
    public var numForgeRefine: Int;
    @noAchiev public var cursedChestNumCurse: Int;
    public var numBossCells: Int;
    @noAchiev public var startingMoney: Int;
    @noAchiev public var mutationLimit: Int;
    @noAchiev public var colorless: Bool;
    @noAchiev public var legendary: Bool;
    @noAchiev public var unlimitedAmmo: Bool;
    public var legendariesDisabled: Bool;
    public var forgeUndergroundDisabled: Bool;
    public var perkDisabled: Bool;
    public var chargedObjectDisabled: Bool;
    public var freeObjectDisabled: Bool;
    public var oneShotProtectionDisabled: Bool;
    public var affixesDisabled: Bool;
    @noAchiev public var authorizeDoublons: Bool;
    @noAchiev public var unlockFountain: Bool;
    public var oldShopCategories: Bool;
    @noAchiev public var curseHitOnePercent: Bool;
    public var prctForge: Array<Float>;
    public var timerPermanent: Int;
    @noAchiev public var carriedInfection: Int;
    @noAchiev public var hasInfection: Bool;
    public var hasInfectionForEasyDifficulties: Bool;
    @noAchiev public var potionHealInfectionDisabled: Bool;
    @noAchiev public var prctOfInfectedFood: Float;
    public var itemsLocked: Array<String>;
    public var gpEnabled: Array<Int>;
    public var randomSkin: Bool;
    public var randomSkinEveryLevel: Bool;
    public var skinsLocked: Array<String>;
    public var preset: Int;
    public var fixedSeed: Int;
    @noAchiev public var forcedLeftWeapon: { var forgeLevel: Int; var id: String; };
    @noAchiev public var forcedRightWeapon: { var forgeLevel: Int; var id: String; };
    @noAchiev public var forcedLeftSkill: { var forgeLevel: Int; var id: String; };
    @noAchiev public var forcedRightSkill: { var forgeLevel: Int; var id: String; };
    @noAchiev public var useCustomBindings: Bool;
    public var hasLockedTooManyItems: Bool;
    public var randomHead: Bool;
    public var randomHeadEveryLevel: Bool;
    public var headsLocked: Array<String>;
    public var __uid: Int;

    public function new() {
        var var10: Int = hxbit.Serializer.SEQ << 24;
        var var13: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var13;
        this.__uid = var10 | var13;
        this.randomHeadEveryLevel = false;
        this.randomHead = false;
        this.useCustomBindings = false;
        this.fixedSeed = -1;
        this.preset = -1;
        this.randomSkinEveryLevel = false;
        this.randomSkin = false;
        this.prctOfInfectedFood = -1.0;
        this.potionHealInfectionDisabled = false;
        this.hasInfectionForEasyDifficulties = false;
        this.hasInfection = true;
        this.carriedInfection = -1;
        this.timerPermanent = 0;
        this.prctForge = [-1.0, -1.0, -1.0];
        this.curseHitOnePercent = false;
        this.oldShopCategories = false;
        this.unlockFountain = false;
        this.authorizeDoublons = false;
        this.affixesDisabled = false;
        this.oneShotProtectionDisabled = false;
        this.freeObjectDisabled = false;
        this.chargedObjectDisabled = false;
        this.perkDisabled = false;
        this.forgeUndergroundDisabled = false;
        this.legendariesDisabled = false;
        this.unlimitedAmmo = false;
        this.legendary = false;
        this.colorless = false;
        this.mutationLimit = -1;
        this.startingMoney = -1;
        this.numBossCells = -1;
        this.cursedChestNumCurse = -1;
        this.numForgeRefine = -1;
        this.numRecycling = -1;
        this.numSaveMoney = -1;
        this.numMaxPotions = -1;
        this.customName = null;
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
        var var5: Null<Int>;
        var var12: String;
        var var40: String;
        var var42: String;
        var var45: String;
        var var46: String;
        var var47: String;
        var var10: Bool;
        var var53: Null<Int>;
        var var58: String;
        var var61: String;
        var var63: String;
        var var66: String;
        var var67: String;
        var var68: String;
        var d: Dynamic = null;
        var var17: Dynamic;
        var var13: Dynamic;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var cgdata: CustomGameData = new CustomGameData();
        if (!forceNew) {
            if (Main.ME.options == null) {
                var5 = 0;
            } else {
                var5 = Main.ME.options.curSlot;
            }
            if (slot == null) {
                if (var5 == null) {
                    var12 = null;
                } else {
                    var12 = Std.string(var5);
                }
                var40 = "customGameData_" + var12 + ".json";
            } else {
                if (var5 == null) {
                    var42 = null;
                } else {
                    var42 = Std.string(var5);
                }
                var45 = "customGameData_" + var42 + "_customPreset_";
                if (slot == null) {
                    var46 = null;
                } else {
                    var46 = Std.string(slot);
                }
                var47 = var45 + var46;
                var40 = var47 + ".json";
            }
            var10 = tool.File.exists(var40);
        } else {
            var10 = false;
        }
        if (var10) {
            try {
                if (Main.ME.options == null) {
                    var53 = 0;
                } else {
                    var53 = Main.ME.options.curSlot;
                }
                if (slot == null) {
                    if (var53 == null) {
                        var58 = null;
                    } else {
                        var58 = Std.string(var53);
                    }
                    var61 = "customGameData_" + var58 + ".json";
                } else {
                    if (var53 == null) {
                        var63 = null;
                    } else {
                        var63 = Std.string(var53);
                    }
                    var66 = "customGameData_" + var63 + "_customPreset_";
                    if (slot == null) {
                        var67 = null;
                    } else {
                        var67 = Std.string(slot);
                    }
                    var68 = var66 + var67;
                    var61 = var68 + ".json";
                }
                d = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(tool.File.getBytes(var61).toString())).doParse());
            } catch (var13:Dynamic) {
                var17 = null;
                d = null;
            }
            if (d != null) {
                for (f in Reflect.fields(d)) {
                    if (f != "__uid" && f != "" && Reflect.hasField(cgdata, f)) {
                        try {
                            var17 = Reflect.field(d, f);
                            Reflect.setField(cgdata, f, var17);
                            continue;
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
                dataItem = Data.item;
                byId2 = dataItem.byId;
                if (dataItem.byId.get(i) == null) {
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
                dataItem2 = Data.item;
                byId3 = dataItem2.byId;
                if (dataItem2.byId.get(i) == null) {
                    cgdata.skinsLocked.remove(i);
                }
            }
        }
        if (cgdata.gpEnabled == null) {
            cgdata.gpEnabled = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        }
        var13 = cgdata.preset;
        if (var13 == null) {
            cgdata.preset = -1;
        }
        var13 = cgdata.fixedSeed;
        if (var13 == null) {
            cgdata.fixedSeed = -1;
        }
        if (cgdata.forcedLeftWeapon == null || Data.item.byId.get(cgdata.forcedLeftWeapon.id) == null) {
            cgdata.forcedLeftWeapon = null;
        }
        if (cgdata.forcedRightWeapon == null || Data.item.byId.get(cgdata.forcedRightWeapon.id) == null) {
            cgdata.forcedRightWeapon = null;
        }
        if (cgdata.forcedLeftSkill == null || Data.item.byId.get(cgdata.forcedLeftSkill.id) == null) {
            cgdata.forcedLeftSkill = null;
        }
        if (cgdata.forcedRightSkill == null || Data.item.byId.get(cgdata.forcedRightSkill.id) == null) {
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
                dataItem3 = Data.item;
                byId4 = dataItem3.byId;
                if (dataItem3.byId.get(i) == null) {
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
            if ((cast Data.item.byId.get(i) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) != null && user.itemMeta.hasUnlockedItem(i) && ((cast Data.item.byId.get(i) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 9 || (cast Data.item.byId.get(i) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).droppable)) {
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
        if (this.forcedLeftSkill != null && ((cast Data.item.byId.get(this.forcedLeftSkill.id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) == null || !user.itemMeta.hasUnlockedItem(this.forcedLeftSkill.id) || !(cast Data.item.byId.get(this.forcedLeftSkill.id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).droppable)) {
            this.forcedLeftSkill = null;
        }
        if (this.forcedRightSkill != null && ((cast Data.item.byId.get(this.forcedRightSkill.id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) == null || !user.itemMeta.hasUnlockedItem(this.forcedRightSkill.id) || !(cast Data.item.byId.get(this.forcedRightSkill.id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).droppable)) {
            this.forcedRightSkill = null;
        }
    }

    public function weaponIsValid(user: User, weapon: { var forgeLevel: Int; var id: String; }, otherWeapon: { var forgeLevel: Int; var id: String; }): Bool {
    var isDual: (({ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) -> Bool) = function(i) {
        var var1: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (var8 in i.tags) {
            if (var8.tag == "DualWeaponBase" || var8.tag == "DualWeaponOffhand") {
                var1.push(var8);
            }
        }
        return var1.length > 0;
    };
    var isMain: (({ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) -> Bool) = function(i) {
        var var1: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (var8 in i.tags) {
            if (var8.tag == "DualWeaponBase") {
                var1.push(var8);
            }
        }
        return var1.length > 0;
    };
    var isOffHand: (({ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) -> Bool) = function(i) {
        var var1: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (var8 in i.tags) {
            if (var8.tag == "DualWeaponOffhand") {
                var1.push(var8);
            }
        }
        return var1.length > 0;
    };
    if (weapon == null || (cast Data.item.byId.get(weapon.id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) == null || !user.itemMeta.hasUnlockedItem(weapon.id)) {
        return false;
    }
    var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get(weapon.id);
    if (!isOffHand(inf) && !(cast Data.item.byId.get(weapon.id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).droppable) {
        return false;
    }
    if (!isDual(inf)) {
        return true;
    }
    if (otherWeapon == null || (cast Data.item.byId.get(otherWeapon.id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) == null || !user.itemMeta.hasUnlockedItem(otherWeapon.id)) {
        return false;
    }
    var otherInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get(otherWeapon.id);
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
        var varArr: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = cast (cast (Data.item.all));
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
        var group2: Int = (cast Data.item.byId.get(id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
        if (group2 == 13) {
            this.skinsLocked.remove(id);
        } else {
            var group3: Int = (cast Data.item.byId.get(id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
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
        var group2: Int = (cast Data.item.byId.get(id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
        if (group2 == 13) {
            this.skinsLocked.push(id);
        } else {
            var group3: Int = (cast Data.item.byId.get(id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
            if (group3 == 14) {
                this.headsLocked.push(id);
            } else {
                this.itemsLocked.push(id);
            }
        }
    }

    public function itemIsLocked(id: String): Bool {
        var lockedArray: Array<String>;
        var group2: Int = (cast Data.item.byId.get(id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
        if (group2 == 13) {
            lockedArray = this.skinsLocked;
        } else {
            var group3: Int = (cast Data.item.byId.get(id) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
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

    public function getCLID(): Int {
        return CustomGameData.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var customName2: String = this.customName;
        if (customName2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(customName2, null);
            var var30: Int = ofString2.length + 1;
            if (var30 >= 0 && var30 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var30;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var30);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var numMaxPotions2: Int = this.numMaxPotions;
        if (numMaxPotions2 >= 0 && numMaxPotions2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = numMaxPotions2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), numMaxPotions2);
            @:privateAccess out8.pos += 4;
        }
        var numSaveMoney2: Int = this.numSaveMoney;
        if (numSaveMoney2 >= 0 && numSaveMoney2 < 128) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = numSaveMoney2;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = 128;
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), numSaveMoney2);
            @:privateAccess out11.pos += 4;
        }
        var numRecycling2: Int = this.numRecycling;
        if (numRecycling2 >= 0 && numRecycling2 < 128) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out12.b);
            var pos9: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos9 + 1;
            b9[pos9] = numRecycling2;
        } else {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out13.b);
            var pos10: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos10 + 1;
            b10[pos10] = 128;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), numRecycling2);
            @:privateAccess out14.pos += 4;
        }
        var numForgeRefine2: Int = this.numForgeRefine;
        if (numForgeRefine2 >= 0 && numForgeRefine2 < 128) {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out15.b);
            var pos11: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos11 + 1;
            b11[pos11] = numForgeRefine2;
        } else {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out16.b);
            var pos12: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos12 + 1;
            b12[pos12] = 128;
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                (@:privateAccess out17.__expand(0));
            }
            (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), numForgeRefine2);
            @:privateAccess out17.pos += 4;
        }
        var cursedChestNumCurse2: Int = this.cursedChestNumCurse;
        if (cursedChestNumCurse2 >= 0 && cursedChestNumCurse2 < 128) {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out18.b);
            var pos13: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos13 + 1;
            b13[pos13] = cursedChestNumCurse2;
        } else {
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                (@:privateAccess out19.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out19.b);
            var pos14: Int = (@:privateAccess out19.pos);
            @:privateAccess out19.pos = pos14 + 1;
            b14[pos14] = 128;
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
                (@:privateAccess out20.__expand(0));
            }
            (@:privateAccess out20.b).setI32((@:privateAccess out20.pos), cursedChestNumCurse2);
            @:privateAccess out20.pos += 4;
        }
        var numBossCells2: Int = this.numBossCells;
        if (numBossCells2 >= 0 && numBossCells2 < 128) {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out21.b);
            var pos15: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos15 + 1;
            b15[pos15] = numBossCells2;
        } else {
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                (@:privateAccess out22.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out22.b);
            var pos16: Int = (@:privateAccess out22.pos);
            @:privateAccess out22.pos = pos16 + 1;
            b16[pos16] = 128;
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.size) < (@:privateAccess out23.pos) + 4) {
                (@:privateAccess out23.__expand(0));
            }
            (@:privateAccess out23.b).setI32((@:privateAccess out23.pos), numBossCells2);
            @:privateAccess out23.pos += 4;
        }
        var startingMoney2: Int = this.startingMoney;
        if (startingMoney2 >= 0 && startingMoney2 < 128) {
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out24.b);
            var pos17: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos17 + 1;
            b17[pos17] = startingMoney2;
        } else {
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                (@:privateAccess out25.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out25.b);
            var pos18: Int = (@:privateAccess out25.pos);
            @:privateAccess out25.pos = pos18 + 1;
            b18[pos18] = 128;
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
                (@:privateAccess out26.__expand(0));
            }
            (@:privateAccess out26.b).setI32((@:privateAccess out26.pos), startingMoney2);
            @:privateAccess out26.pos += 4;
        }
        var mutationLimit2: Int = this.mutationLimit;
        if (mutationLimit2 >= 0 && mutationLimit2 < 128) {
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                (@:privateAccess out27.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out27.b);
            var pos19: Int = (@:privateAccess out27.pos);
            @:privateAccess out27.pos = pos19 + 1;
            b19[pos19] = mutationLimit2;
        } else {
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                (@:privateAccess out28.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out28.b);
            var pos20: Int = (@:privateAccess out28.pos);
            @:privateAccess out28.pos = pos20 + 1;
            b20[pos20] = 128;
            var out29: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
                (@:privateAccess out29.__expand(0));
            }
            (@:privateAccess out29.b).setI32((@:privateAccess out29.pos), mutationLimit2);
            @:privateAccess out29.pos += 4;
        }
        var var312: Int = (this.colorless ? 1 : 0);
        var out30: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
            (@:privateAccess out30.__expand(0));
        }
        var b21: hl.Bytes = (@:privateAccess out30.b);
        var pos21: Int = (@:privateAccess out30.pos);
        @:privateAccess out30.pos = pos21 + 1;
        b21[pos21] = var312;
        var var322: Int = (this.legendary ? 1 : 0);
        var out31: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
            (@:privateAccess out31.__expand(0));
        }
        var b22: hl.Bytes = (@:privateAccess out31.b);
        var pos22: Int = (@:privateAccess out31.pos);
        @:privateAccess out31.pos = pos22 + 1;
        b22[pos22] = var322;
        var var332: Int = (this.unlimitedAmmo ? 1 : 0);
        var out32: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
            (@:privateAccess out32.__expand(0));
        }
        var b23: hl.Bytes = (@:privateAccess out32.b);
        var pos23: Int = (@:privateAccess out32.pos);
        @:privateAccess out32.pos = pos23 + 1;
        b23[pos23] = var332;
        var var342: Int = (this.legendariesDisabled ? 1 : 0);
        var out33: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
            (@:privateAccess out33.__expand(0));
        }
        var b24: hl.Bytes = (@:privateAccess out33.b);
        var pos24: Int = (@:privateAccess out33.pos);
        @:privateAccess out33.pos = pos24 + 1;
        b24[pos24] = var342;
        var var352: Int = (this.forgeUndergroundDisabled ? 1 : 0);
        var out34: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
            (@:privateAccess out34.__expand(0));
        }
        var b25: hl.Bytes = (@:privateAccess out34.b);
        var pos25: Int = (@:privateAccess out34.pos);
        @:privateAccess out34.pos = pos25 + 1;
        b25[pos25] = var352;
        var var362: Int = (this.perkDisabled ? 1 : 0);
        var out35: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
            (@:privateAccess out35.__expand(0));
        }
        var b26: hl.Bytes = (@:privateAccess out35.b);
        var pos26: Int = (@:privateAccess out35.pos);
        @:privateAccess out35.pos = pos26 + 1;
        b26[pos26] = var362;
        var var372: Int = (this.chargedObjectDisabled ? 1 : 0);
        var out36: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
            (@:privateAccess out36.__expand(0));
        }
        var b27: hl.Bytes = (@:privateAccess out36.b);
        var pos27: Int = (@:privateAccess out36.pos);
        @:privateAccess out36.pos = pos27 + 1;
        b27[pos27] = var372;
        var var382: Int = (this.freeObjectDisabled ? 1 : 0);
        var out37: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
            (@:privateAccess out37.__expand(0));
        }
        var b28: hl.Bytes = (@:privateAccess out37.b);
        var pos28: Int = (@:privateAccess out37.pos);
        @:privateAccess out37.pos = pos28 + 1;
        b28[pos28] = var382;
        var var392: Int = (this.oneShotProtectionDisabled ? 1 : 0);
        var out38: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
            (@:privateAccess out38.__expand(0));
        }
        var b29: hl.Bytes = (@:privateAccess out38.b);
        var pos29: Int = (@:privateAccess out38.pos);
        @:privateAccess out38.pos = pos29 + 1;
        b29[pos29] = var392;
        var var402: Int = (this.affixesDisabled ? 1 : 0);
        var out39: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
            (@:privateAccess out39.__expand(0));
        }
        var b30: hl.Bytes = (@:privateAccess out39.b);
        var pos30: Int = (@:privateAccess out39.pos);
        @:privateAccess out39.pos = pos30 + 1;
        b30[pos30] = var402;
        var var412: Int = (this.authorizeDoublons ? 1 : 0);
        var out40: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
            (@:privateAccess out40.__expand(0));
        }
        var b31: hl.Bytes = (@:privateAccess out40.b);
        var pos31: Int = (@:privateAccess out40.pos);
        @:privateAccess out40.pos = pos31 + 1;
        b31[pos31] = var412;
        var var422: Int = (this.unlockFountain ? 1 : 0);
        var out41: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
            (@:privateAccess out41.__expand(0));
        }
        var b32: hl.Bytes = (@:privateAccess out41.b);
        var pos32: Int = (@:privateAccess out41.pos);
        @:privateAccess out41.pos = pos32 + 1;
        b32[pos32] = var422;
        var var432: Int = (this.oldShopCategories ? 1 : 0);
        var out42: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
            (@:privateAccess out42.__expand(0));
        }
        var b33: hl.Bytes = (@:privateAccess out42.b);
        var pos33: Int = (@:privateAccess out42.pos);
        @:privateAccess out42.pos = pos33 + 1;
        b33[pos33] = var432;
        var var442: Int = (this.curseHitOnePercent ? 1 : 0);
        var out43: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
            (@:privateAccess out43.__expand(0));
        }
        var b34: hl.Bytes = (@:privateAccess out43.b);
        var pos34: Int = (@:privateAccess out43.pos);
        @:privateAccess out43.pos = pos34 + 1;
        b34[pos34] = var442;
        var prctForge2: Array<Float> = this.prctForge;
        if (prctForge2 == null) {
            var out44: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                (@:privateAccess out44.__expand(0));
            }
            var b35: hl.Bytes = (@:privateAccess out44.b);
            var pos35: Int = (@:privateAccess out44.pos);
            @:privateAccess out44.pos = pos35 + 1;
            b35[pos35] = 0;
        } else {
            var var462: Int = prctForge2.length + 1;
            if (var462 >= 0 && var462 < 128) {
                var out45: haxe.io.BytesBuffer;
                out45 = __ctx.out;
                if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                    (@:privateAccess out45.__expand(0));
                }
                var b36: hl.Bytes;
                b36 = (@:privateAccess out45.b);
                var pos36: Int;
                pos36 = (@:privateAccess out45.pos);
                @:privateAccess out45.pos = pos36 + 1;
                b36[pos36] = var462;
            } else {
                var out46: haxe.io.BytesBuffer;
                out46 = __ctx.out;
                if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                    (@:privateAccess out46.__expand(0));
                }
                var b37: hl.Bytes;
                b37 = (@:privateAccess out46.b);
                var pos37: Int;
                pos37 = (@:privateAccess out46.pos);
                @:privateAccess out46.pos = pos37 + 1;
                b37[pos37] = 128;
                var out47: haxe.io.BytesBuffer;
                out47 = __ctx.out;
                if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                    (@:privateAccess out47.__expand(0));
                }
                (@:privateAccess out47.b).setI32((@:privateAccess out47.pos), var462);
                @:privateAccess out47.pos += 4;
            }
            for (var15 in prctForge2) {
                var out48: haxe.io.BytesBuffer;
                out48 = __ctx.out;
                var pos38: Int;
                pos38 = (@:privateAccess out48.pos);
                if ((@:privateAccess out48.size) < (@:privateAccess out48.pos) + 4) {
                    (@:privateAccess out48.__expand(0));
                }
                var pos39: Int;
                pos39 = (@:privateAccess out48.pos);
                if ((@:privateAccess out48.pos) & 3 == 0) {
                    (@:privateAccess out48.b).setF32((@:privateAccess out48.pos), var15);
                } else {
                    var bytesAlignBuffer: hl.Bytes;
                    bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                    var var513: Single;
                    var513 = var15;
                    bytesAlignBuffer.setF32(0, var513);
                    ((@:privateAccess out48.b)).blit((@:privateAccess out48.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                }
                var pos40: Int;
                pos40 = (@:privateAccess out48.pos);
                @:privateAccess out48.pos += 4;
            }
        }
        var timerPermanent2: Int = this.timerPermanent;
        if (timerPermanent2 >= 0 && timerPermanent2 < 128) {
            var out49: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                (@:privateAccess out49.__expand(0));
            }
            var b38: hl.Bytes = (@:privateAccess out49.b);
            var pos41: Int = (@:privateAccess out49.pos);
            @:privateAccess out49.pos = pos41 + 1;
            b38[pos41] = timerPermanent2;
        } else {
            var out50: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                (@:privateAccess out50.__expand(0));
            }
            var b39: hl.Bytes = (@:privateAccess out50.b);
            var pos42: Int = (@:privateAccess out50.pos);
            @:privateAccess out50.pos = pos42 + 1;
            b39[pos42] = 128;
            var out51: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out51.size) < (@:privateAccess out51.pos) + 4) {
                (@:privateAccess out51.__expand(0));
            }
            (@:privateAccess out51.b).setI32((@:privateAccess out51.pos), timerPermanent2);
            @:privateAccess out51.pos += 4;
        }
        var carriedInfection2: Int = this.carriedInfection;
        if (carriedInfection2 >= 0 && carriedInfection2 < 128) {
            var out52: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                (@:privateAccess out52.__expand(0));
            }
            var b40: hl.Bytes = (@:privateAccess out52.b);
            var pos43: Int = (@:privateAccess out52.pos);
            @:privateAccess out52.pos = pos43 + 1;
            b40[pos43] = carriedInfection2;
        } else {
            var out53: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                (@:privateAccess out53.__expand(0));
            }
            var b41: hl.Bytes = (@:privateAccess out53.b);
            var pos44: Int = (@:privateAccess out53.pos);
            @:privateAccess out53.pos = pos44 + 1;
            b41[pos44] = 128;
            var out54: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out54.size) < (@:privateAccess out54.pos) + 4) {
                (@:privateAccess out54.__expand(0));
            }
            (@:privateAccess out54.b).setI32((@:privateAccess out54.pos), carriedInfection2);
            @:privateAccess out54.pos += 4;
        }
        var var585: Int = (this.hasInfection ? 1 : 0);
        var out55: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
            (@:privateAccess out55.__expand(0));
        }
        var b42: hl.Bytes = (@:privateAccess out55.b);
        var pos45: Int = (@:privateAccess out55.pos);
        @:privateAccess out55.pos = pos45 + 1;
        b42[pos45] = var585;
        var var595: Int = (this.hasInfectionForEasyDifficulties ? 1 : 0);
        var out56: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
            (@:privateAccess out56.__expand(0));
        }
        var b43: hl.Bytes = (@:privateAccess out56.b);
        var pos46: Int = (@:privateAccess out56.pos);
        @:privateAccess out56.pos = pos46 + 1;
        b43[pos46] = var595;
        var var605: Int = (this.potionHealInfectionDisabled ? 1 : 0);
        var out57: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
            (@:privateAccess out57.__expand(0));
        }
        var b44: hl.Bytes = (@:privateAccess out57.b);
        var pos47: Int = (@:privateAccess out57.pos);
        @:privateAccess out57.pos = pos47 + 1;
        b44[pos47] = var605;
        var prctOfInfectedFood2: Float = this.prctOfInfectedFood;
        var out58: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out58.size) < (@:privateAccess out58.pos) + 4) {
            (@:privateAccess out58.__expand(0));
        }
        if ((@:privateAccess out58.pos) & 3 == 0) {
            (@:privateAccess out58.b).setF32((@:privateAccess out58.pos), prctOfInfectedFood2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, prctOfInfectedFood2);
            ((@:privateAccess out58.b)).blit((@:privateAccess out58.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out58.pos += 4;
        var itemsLocked2: Array<String> = cast this.itemsLocked;
        if (itemsLocked2 == null) {
            var out59: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                (@:privateAccess out59.__expand(0));
            }
            var b45: hl.Bytes = (@:privateAccess out59.b);
            var pos48: Int = (@:privateAccess out59.pos);
            @:privateAccess out59.pos = pos48 + 1;
            b45[pos48] = 0;
        } else {
            var var652: Int = itemsLocked2.length + 1;
            if (var652 >= 0 && var652 < 128) {
                var out60: haxe.io.BytesBuffer;
                out60 = __ctx.out;
                if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                    (@:privateAccess out60.__expand(0));
                }
                var b46: hl.Bytes;
                b46 = (@:privateAccess out60.b);
                var pos49: Int;
                pos49 = (@:privateAccess out60.pos);
                @:privateAccess out60.pos = pos49 + 1;
                b46[pos49] = var652;
            } else {
                var out61: haxe.io.BytesBuffer;
                out61 = __ctx.out;
                if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                    (@:privateAccess out61.__expand(0));
                }
                var b47: hl.Bytes;
                b47 = (@:privateAccess out61.b);
                var pos50: Int;
                pos50 = (@:privateAccess out61.pos);
                @:privateAccess out61.pos = pos50 + 1;
                b47[pos50] = 128;
                var out62: haxe.io.BytesBuffer;
                out62 = __ctx.out;
                if ((@:privateAccess out62.size) < (@:privateAccess out62.pos) + 4) {
                    (@:privateAccess out62.__expand(0));
                }
                (@:privateAccess out62.b).setI32((@:privateAccess out62.pos), var652);
                @:privateAccess out62.pos += 4;
            }
            for (var686 in itemsLocked2) {
                if (var686 == null) {
                    var out63: haxe.io.BytesBuffer;
                    out63 = __ctx.out;
                    if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                        (@:privateAccess out63.__expand(0));
                    }
                    var b48: hl.Bytes;
                    b48 = (@:privateAccess out63.b);
                    var pos51: Int;
                    pos51 = (@:privateAccess out63.pos);
                    @:privateAccess out63.pos = pos51 + 1;
                    b48[pos51] = 0;
                } else {
                    var ofString3: haxe.io.Bytes;
                    ofString3 = haxe.io.Bytes.ofString(var686, null);
                    var length2: Int;
                    length2 = ofString3.length;
                    var var700: Int;
                    var700 = ofString3.length + 1;
                    if (var700 >= 0 && var700 < 128) {
                        var out64: haxe.io.BytesBuffer;
                        out64 = __ctx.out;
                        if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                            (@:privateAccess out64.__expand(0));
                        }
                        var b49: hl.Bytes;
                        b49 = (@:privateAccess out64.b);
                        var pos52: Int;
                        pos52 = (@:privateAccess out64.pos);
                        @:privateAccess out64.pos = pos52 + 1;
                        b49[pos52] = var700;
                    } else {
                        var out65: haxe.io.BytesBuffer;
                        out65 = __ctx.out;
                        if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                            (@:privateAccess out65.__expand(0));
                        }
                        var b50: hl.Bytes;
                        b50 = (@:privateAccess out65.b);
                        var pos53: Int;
                        pos53 = (@:privateAccess out65.pos);
                        @:privateAccess out65.pos = pos53 + 1;
                        b50[pos53] = 128;
                        var out66: haxe.io.BytesBuffer;
                        out66 = __ctx.out;
                        var pos54: Int;
                        pos54 = (@:privateAccess out66.pos);
                        if ((@:privateAccess out66.size) < (@:privateAccess out66.pos) + 4) {
                            (@:privateAccess out66.__expand(0));
                        }
                        var b51: hl.Bytes;
                        b51 = (@:privateAccess out66.b);
                        var pos55: Int;
                        pos55 = (@:privateAccess out66.pos);
                        b51.setI32((@:privateAccess out66.pos), var700);
                        var pos56: Int;
                        pos56 = (@:privateAccess out66.pos);
                        @:privateAccess out66.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                }
            }
        }
        var gpEnabled2: Array<Int> = this.gpEnabled;
        if (gpEnabled2 == null) {
            var out67: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                (@:privateAccess out67.__expand(0));
            }
            var b52: hl.Bytes = (@:privateAccess out67.b);
            var pos57: Int = (@:privateAccess out67.pos);
            @:privateAccess out67.pos = pos57 + 1;
            b52[pos57] = 0;
        } else {
            var var745: Int = gpEnabled2.length + 1;
            if (var745 >= 0 && var745 < 128) {
                var out68: haxe.io.BytesBuffer;
                out68 = __ctx.out;
                if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                    (@:privateAccess out68.__expand(0));
                }
                var b53: hl.Bytes;
                b53 = (@:privateAccess out68.b);
                var pos58: Int;
                pos58 = (@:privateAccess out68.pos);
                @:privateAccess out68.pos = pos58 + 1;
                b53[pos58] = var745;
            } else {
                var out69: haxe.io.BytesBuffer;
                out69 = __ctx.out;
                if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                    (@:privateAccess out69.__expand(0));
                }
                var b54: hl.Bytes;
                b54 = (@:privateAccess out69.b);
                var pos59: Int;
                pos59 = (@:privateAccess out69.pos);
                @:privateAccess out69.pos = pos59 + 1;
                b54[pos59] = 128;
                var out70: haxe.io.BytesBuffer;
                out70 = __ctx.out;
                if ((@:privateAccess out70.size) < (@:privateAccess out70.pos) + 4) {
                    (@:privateAccess out70.__expand(0));
                }
                (@:privateAccess out70.b).setI32((@:privateAccess out70.pos), var745);
                @:privateAccess out70.pos += 4;
            }
            for (var779 in gpEnabled2) {
                if (var779 >= 0 && var779 < 128) {
                    var out71: haxe.io.BytesBuffer;
                    out71 = __ctx.out;
                    if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                        (@:privateAccess out71.__expand(0));
                    }
                    var b55: hl.Bytes;
                    b55 = (@:privateAccess out71.b);
                    var pos60: Int;
                    pos60 = (@:privateAccess out71.pos);
                    @:privateAccess out71.pos = pos60 + 1;
                    b55[pos60] = var779;
                } else {
                    var out72: haxe.io.BytesBuffer;
                    out72 = __ctx.out;
                    if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                        (@:privateAccess out72.__expand(0));
                    }
                    var b56: hl.Bytes;
                    b56 = (@:privateAccess out72.b);
                    var pos61: Int;
                    pos61 = (@:privateAccess out72.pos);
                    @:privateAccess out72.pos = pos61 + 1;
                    b56[pos61] = 128;
                    var out73: haxe.io.BytesBuffer;
                    out73 = __ctx.out;
                    var pos62: Int;
                    pos62 = (@:privateAccess out73.pos);
                    if ((@:privateAccess out73.size) < (@:privateAccess out73.pos) + 4) {
                        (@:privateAccess out73.__expand(0));
                    }
                    var b57: hl.Bytes;
                    b57 = (@:privateAccess out73.b);
                    var pos63: Int;
                    pos63 = (@:privateAccess out73.pos);
                    b57.setI32((@:privateAccess out73.pos), var779);
                    var pos64: Int;
                    pos64 = (@:privateAccess out73.pos);
                    @:privateAccess out73.pos += 4;
                }
            }
        }
        var var814: Int = (this.randomSkin ? 1 : 0);
        var out74: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
            (@:privateAccess out74.__expand(0));
        }
        var b58: hl.Bytes = (@:privateAccess out74.b);
        var pos65: Int = (@:privateAccess out74.pos);
        @:privateAccess out74.pos = pos65 + 1;
        b58[pos65] = var814;
        var var824: Int = (this.randomSkinEveryLevel ? 1 : 0);
        var out75: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
            (@:privateAccess out75.__expand(0));
        }
        var b59: hl.Bytes = (@:privateAccess out75.b);
        var pos66: Int = (@:privateAccess out75.pos);
        @:privateAccess out75.pos = pos66 + 1;
        b59[pos66] = var824;
        var skinsLocked2: Array<String> = cast this.skinsLocked;
        if (skinsLocked2 == null) {
            var out76: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                (@:privateAccess out76.__expand(0));
            }
            var b60: hl.Bytes = (@:privateAccess out76.b);
            var pos67: Int = (@:privateAccess out76.pos);
            @:privateAccess out76.pos = pos67 + 1;
            b60[pos67] = 0;
        } else {
            var var845: Int = skinsLocked2.length + 1;
            if (var845 >= 0 && var845 < 128) {
                var out77: haxe.io.BytesBuffer;
                out77 = __ctx.out;
                if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                    (@:privateAccess out77.__expand(0));
                }
                var b61: hl.Bytes;
                b61 = (@:privateAccess out77.b);
                var pos68: Int;
                pos68 = (@:privateAccess out77.pos);
                @:privateAccess out77.pos = pos68 + 1;
                b61[pos68] = var845;
            } else {
                var out78: haxe.io.BytesBuffer;
                out78 = __ctx.out;
                if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
                    (@:privateAccess out78.__expand(0));
                }
                var b62: hl.Bytes;
                b62 = (@:privateAccess out78.b);
                var pos69: Int;
                pos69 = (@:privateAccess out78.pos);
                @:privateAccess out78.pos = pos69 + 1;
                b62[pos69] = 128;
                var out79: haxe.io.BytesBuffer;
                out79 = __ctx.out;
                if ((@:privateAccess out79.size) < (@:privateAccess out79.pos) + 4) {
                    (@:privateAccess out79.__expand(0));
                }
                (@:privateAccess out79.b).setI32((@:privateAccess out79.pos), var845);
                @:privateAccess out79.pos += 4;
            }
            for (var879 in skinsLocked2) {
                if (var879 == null) {
                    var out80: haxe.io.BytesBuffer;
                    out80 = __ctx.out;
                    if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                        (@:privateAccess out80.__expand(0));
                    }
                    var b63: hl.Bytes;
                    b63 = (@:privateAccess out80.b);
                    var pos70: Int;
                    pos70 = (@:privateAccess out80.pos);
                    @:privateAccess out80.pos = pos70 + 1;
                    b63[pos70] = 0;
                } else {
                    var ofString4: haxe.io.Bytes;
                    ofString4 = haxe.io.Bytes.ofString(var879, null);
                    var length3: Int;
                    length3 = ofString4.length;
                    var var895: Int;
                    var895 = ofString4.length + 1;
                    if (var895 >= 0 && var895 < 128) {
                        var out81: haxe.io.BytesBuffer;
                        out81 = __ctx.out;
                        if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                            (@:privateAccess out81.__expand(0));
                        }
                        var b64: hl.Bytes;
                        b64 = (@:privateAccess out81.b);
                        var pos71: Int;
                        pos71 = (@:privateAccess out81.pos);
                        @:privateAccess out81.pos = pos71 + 1;
                        b64[pos71] = var895;
                    } else {
                        var out82: haxe.io.BytesBuffer;
                        out82 = __ctx.out;
                        if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                            (@:privateAccess out82.__expand(0));
                        }
                        var b65: hl.Bytes;
                        b65 = (@:privateAccess out82.b);
                        var pos72: Int;
                        pos72 = (@:privateAccess out82.pos);
                        @:privateAccess out82.pos = pos72 + 1;
                        b65[pos72] = 128;
                        var out83: haxe.io.BytesBuffer;
                        out83 = __ctx.out;
                        var pos73: Int;
                        pos73 = (@:privateAccess out83.pos);
                        if ((@:privateAccess out83.size) < (@:privateAccess out83.pos) + 4) {
                            (@:privateAccess out83.__expand(0));
                        }
                        var b66: hl.Bytes;
                        b66 = (@:privateAccess out83.b);
                        var pos74: Int;
                        pos74 = (@:privateAccess out83.pos);
                        b66.setI32((@:privateAccess out83.pos), var895);
                        var pos75: Int;
                        pos75 = (@:privateAccess out83.pos);
                        @:privateAccess out83.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                }
            }
        }
        var preset2: Int = this.preset;
        if (preset2 >= 0 && preset2 < 128) {
            var out84: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                (@:privateAccess out84.__expand(0));
            }
            var b67: hl.Bytes = (@:privateAccess out84.b);
            var pos76: Int = (@:privateAccess out84.pos);
            @:privateAccess out84.pos = pos76 + 1;
            b67[pos76] = preset2;
        } else {
            var out85: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                (@:privateAccess out85.__expand(0));
            }
            var b68: hl.Bytes = (@:privateAccess out85.b);
            var pos77: Int = (@:privateAccess out85.pos);
            @:privateAccess out85.pos = pos77 + 1;
            b68[pos77] = 128;
            var out86: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out86.size) < (@:privateAccess out86.pos) + 4) {
                (@:privateAccess out86.__expand(0));
            }
            (@:privateAccess out86.b).setI32((@:privateAccess out86.pos), preset2);
            @:privateAccess out86.pos += 4;
        }
        var fixedSeed2: Int = this.fixedSeed;
        if (fixedSeed2 >= 0 && fixedSeed2 < 128) {
            var out87: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out87.pos) == (@:privateAccess out87.size)) {
                (@:privateAccess out87.__expand(0));
            }
            var b69: hl.Bytes = (@:privateAccess out87.b);
            var pos78: Int = (@:privateAccess out87.pos);
            @:privateAccess out87.pos = pos78 + 1;
            b69[pos78] = fixedSeed2;
        } else {
            var out88: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out88.pos) == (@:privateAccess out88.size)) {
                (@:privateAccess out88.__expand(0));
            }
            var b70: hl.Bytes = (@:privateAccess out88.b);
            var pos79: Int = (@:privateAccess out88.pos);
            @:privateAccess out88.pos = pos79 + 1;
            b70[pos79] = 128;
            var out89: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out89.size) < (@:privateAccess out89.pos) + 4) {
                (@:privateAccess out89.__expand(0));
            }
            (@:privateAccess out89.b).setI32((@:privateAccess out89.pos), fixedSeed2);
            @:privateAccess out89.pos += 4;
        }
        var v: { var forgeLevel: Int; var id: String; } = this.forcedLeftWeapon;
        var fbits: Int;
        if (v == null) {
            var out90: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                (@:privateAccess out90.__expand(0));
            }
            var b71: hl.Bytes = (@:privateAccess out90.b);
            var pos80: Int = (@:privateAccess out90.pos);
            @:privateAccess out90.pos = pos80 + 1;
            b71[pos80] = 0;
        } else {
            fbits = 0;
            if (v.id != null) {
                fbits = fbits | 1;
            }
            var var1005: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out91: haxe.io.BytesBuffer;
                out91 = __ctx.out;
                if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                    (@:privateAccess out91.__expand(0));
                }
                var b72: hl.Bytes;
                b72 = (@:privateAccess out91.b);
                var pos81: Int;
                pos81 = (@:privateAccess out91.pos);
                @:privateAccess out91.pos = pos81 + 1;
                b72[pos81] = var1005;
            } else {
                var out92: haxe.io.BytesBuffer;
                out92 = __ctx.out;
                if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                    (@:privateAccess out92.__expand(0));
                }
                var b73: hl.Bytes;
                b73 = (@:privateAccess out92.b);
                var pos82: Int;
                pos82 = (@:privateAccess out92.pos);
                @:privateAccess out92.pos = pos82 + 1;
                b73[pos82] = 128;
                var out93: haxe.io.BytesBuffer;
                out93 = __ctx.out;
                if ((@:privateAccess out93.size) < (@:privateAccess out93.pos) + 4) {
                    (@:privateAccess out93.__expand(0));
                }
                (@:privateAccess out93.b).setI32((@:privateAccess out93.pos), var1005);
                @:privateAccess out93.pos += 4;
            }
            var vForgeLevel: Int = v.forgeLevel;
            if (vForgeLevel >= 0 && vForgeLevel < 128) {
                var out94: haxe.io.BytesBuffer;
                out94 = __ctx.out;
                if ((@:privateAccess out94.pos) == (@:privateAccess out94.size)) {
                    (@:privateAccess out94.__expand(0));
                }
                var b74: hl.Bytes;
                b74 = (@:privateAccess out94.b);
                var pos83: Int;
                pos83 = (@:privateAccess out94.pos);
                @:privateAccess out94.pos = pos83 + 1;
                b74[pos83] = vForgeLevel;
            } else {
                var out95: haxe.io.BytesBuffer;
                out95 = __ctx.out;
                if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                    (@:privateAccess out95.__expand(0));
                }
                var b75: hl.Bytes;
                b75 = (@:privateAccess out95.b);
                var pos84: Int;
                pos84 = (@:privateAccess out95.pos);
                @:privateAccess out95.pos = pos84 + 1;
                b75[pos84] = 128;
                var out96: haxe.io.BytesBuffer;
                out96 = __ctx.out;
                if ((@:privateAccess out96.size) < (@:privateAccess out96.pos) + 4) {
                    (@:privateAccess out96.__expand(0));
                }
                (@:privateAccess out96.b).setI32((@:privateAccess out96.pos), vForgeLevel);
                @:privateAccess out96.pos += 4;
            }
            if (fbits & 1 != 0) {
                var vId: String;
                vId = v.id;
                if (vId == null) {
                    var out97: haxe.io.BytesBuffer;
                    out97 = __ctx.out;
                    if ((@:privateAccess out97.pos) == (@:privateAccess out97.size)) {
                        (@:privateAccess out97.__expand(0));
                    }
                    var b76: hl.Bytes;
                    b76 = (@:privateAccess out97.b);
                    var pos85: Int;
                    pos85 = (@:privateAccess out97.pos);
                    @:privateAccess out97.pos = pos85 + 1;
                    b76[pos85] = 0;
                } else {
                    var ofString5: haxe.io.Bytes;
                    ofString5 = haxe.io.Bytes.ofString(vId, null);
                    var var1084: Int;
                    var1084 = ofString5.length + 1;
                    if (var1084 >= 0 && var1084 < 128) {
                        var out98: haxe.io.BytesBuffer;
                        out98 = __ctx.out;
                        if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                            (@:privateAccess out98.__expand(0));
                        }
                        var b77: hl.Bytes;
                        b77 = (@:privateAccess out98.b);
                        var pos86: Int;
                        pos86 = (@:privateAccess out98.pos);
                        @:privateAccess out98.pos = pos86 + 1;
                        b77[pos86] = var1084;
                    } else {
                        var out99: haxe.io.BytesBuffer;
                        out99 = __ctx.out;
                        if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                            (@:privateAccess out99.__expand(0));
                        }
                        var b78: hl.Bytes;
                        b78 = (@:privateAccess out99.b);
                        var pos87: Int;
                        pos87 = (@:privateAccess out99.pos);
                        @:privateAccess out99.pos = pos87 + 1;
                        b78[pos87] = 128;
                        var out100: haxe.io.BytesBuffer;
                        out100 = __ctx.out;
                        if ((@:privateAccess out100.size) < (@:privateAccess out100.pos) + 4) {
                            (@:privateAccess out100.__expand(0));
                        }
                        (@:privateAccess out100.b).setI32((@:privateAccess out100.pos), var1084);
                        @:privateAccess out100.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                }
            }
        }
        v = this.forcedRightWeapon;
        if (v == null) {
            var out101: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                (@:privateAccess out101.__expand(0));
            }
            var b79: hl.Bytes = (@:privateAccess out101.b);
            var pos88: Int = (@:privateAccess out101.pos);
            @:privateAccess out101.pos = pos88 + 1;
            b79[pos88] = 0;
        } else {
            fbits = 0;
            if (v.id != null) {
                fbits = fbits | 1;
            }
            var var1132: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out102: haxe.io.BytesBuffer;
                out102 = __ctx.out;
                if ((@:privateAccess out102.pos) == (@:privateAccess out102.size)) {
                    (@:privateAccess out102.__expand(0));
                }
                var b80: hl.Bytes;
                b80 = (@:privateAccess out102.b);
                var pos89: Int;
                pos89 = (@:privateAccess out102.pos);
                @:privateAccess out102.pos = pos89 + 1;
                b80[pos89] = var1132;
            } else {
                var out103: haxe.io.BytesBuffer;
                out103 = __ctx.out;
                if ((@:privateAccess out103.pos) == (@:privateAccess out103.size)) {
                    (@:privateAccess out103.__expand(0));
                }
                var b81: hl.Bytes;
                b81 = (@:privateAccess out103.b);
                var pos90: Int;
                pos90 = (@:privateAccess out103.pos);
                @:privateAccess out103.pos = pos90 + 1;
                b81[pos90] = 128;
                var out104: haxe.io.BytesBuffer;
                out104 = __ctx.out;
                if ((@:privateAccess out104.size) < (@:privateAccess out104.pos) + 4) {
                    (@:privateAccess out104.__expand(0));
                }
                (@:privateAccess out104.b).setI32((@:privateAccess out104.pos), var1132);
                @:privateAccess out104.pos += 4;
            }
            var vForgeLevel2: Int = v.forgeLevel;
            if (vForgeLevel2 >= 0 && vForgeLevel2 < 128) {
                var out105: haxe.io.BytesBuffer;
                out105 = __ctx.out;
                if ((@:privateAccess out105.pos) == (@:privateAccess out105.size)) {
                    (@:privateAccess out105.__expand(0));
                }
                var b82: hl.Bytes;
                b82 = (@:privateAccess out105.b);
                var pos91: Int;
                pos91 = (@:privateAccess out105.pos);
                @:privateAccess out105.pos = pos91 + 1;
                b82[pos91] = vForgeLevel2;
            } else {
                var out106: haxe.io.BytesBuffer;
                out106 = __ctx.out;
                if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
                    (@:privateAccess out106.__expand(0));
                }
                var b83: hl.Bytes;
                b83 = (@:privateAccess out106.b);
                var pos92: Int;
                pos92 = (@:privateAccess out106.pos);
                @:privateAccess out106.pos = pos92 + 1;
                b83[pos92] = 128;
                var out107: haxe.io.BytesBuffer;
                out107 = __ctx.out;
                if ((@:privateAccess out107.size) < (@:privateAccess out107.pos) + 4) {
                    (@:privateAccess out107.__expand(0));
                }
                (@:privateAccess out107.b).setI32((@:privateAccess out107.pos), vForgeLevel2);
                @:privateAccess out107.pos += 4;
            }
            if (fbits & 1 != 0) {
                var vId2: String;
                vId2 = v.id;
                if (vId2 == null) {
                    var out108: haxe.io.BytesBuffer;
                    out108 = __ctx.out;
                    if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                        (@:privateAccess out108.__expand(0));
                    }
                    var b84: hl.Bytes;
                    b84 = (@:privateAccess out108.b);
                    var pos93: Int;
                    pos93 = (@:privateAccess out108.pos);
                    @:privateAccess out108.pos = pos93 + 1;
                    b84[pos93] = 0;
                } else {
                    var ofString6: haxe.io.Bytes;
                    ofString6 = haxe.io.Bytes.ofString(vId2, null);
                    var var1211: Int;
                    var1211 = ofString6.length + 1;
                    if (var1211 >= 0 && var1211 < 128) {
                        var out109: haxe.io.BytesBuffer;
                        out109 = __ctx.out;
                        if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                            (@:privateAccess out109.__expand(0));
                        }
                        var b85: hl.Bytes;
                        b85 = (@:privateAccess out109.b);
                        var pos94: Int;
                        pos94 = (@:privateAccess out109.pos);
                        @:privateAccess out109.pos = pos94 + 1;
                        b85[pos94] = var1211;
                    } else {
                        var out110: haxe.io.BytesBuffer;
                        out110 = __ctx.out;
                        if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                            (@:privateAccess out110.__expand(0));
                        }
                        var b86: hl.Bytes;
                        b86 = (@:privateAccess out110.b);
                        var pos95: Int;
                        pos95 = (@:privateAccess out110.pos);
                        @:privateAccess out110.pos = pos95 + 1;
                        b86[pos95] = 128;
                        var out111: haxe.io.BytesBuffer;
                        out111 = __ctx.out;
                        if ((@:privateAccess out111.size) < (@:privateAccess out111.pos) + 4) {
                            (@:privateAccess out111.__expand(0));
                        }
                        (@:privateAccess out111.b).setI32((@:privateAccess out111.pos), var1211);
                        @:privateAccess out111.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                }
            }
        }
        v = this.forcedLeftSkill;
        if (v == null) {
            var out112: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                (@:privateAccess out112.__expand(0));
            }
            var b87: hl.Bytes = (@:privateAccess out112.b);
            var pos96: Int = (@:privateAccess out112.pos);
            @:privateAccess out112.pos = pos96 + 1;
            b87[pos96] = 0;
        } else {
            fbits = 0;
            if (v.id != null) {
                fbits = fbits | 1;
            }
            var var1259: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out113: haxe.io.BytesBuffer;
                out113 = __ctx.out;
                if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                    (@:privateAccess out113.__expand(0));
                }
                var b88: hl.Bytes;
                b88 = (@:privateAccess out113.b);
                var pos97: Int;
                pos97 = (@:privateAccess out113.pos);
                @:privateAccess out113.pos = pos97 + 1;
                b88[pos97] = var1259;
            } else {
                var out114: haxe.io.BytesBuffer;
                out114 = __ctx.out;
                if ((@:privateAccess out114.pos) == (@:privateAccess out114.size)) {
                    (@:privateAccess out114.__expand(0));
                }
                var b89: hl.Bytes;
                b89 = (@:privateAccess out114.b);
                var pos98: Int;
                pos98 = (@:privateAccess out114.pos);
                @:privateAccess out114.pos = pos98 + 1;
                b89[pos98] = 128;
                var out115: haxe.io.BytesBuffer;
                out115 = __ctx.out;
                if ((@:privateAccess out115.size) < (@:privateAccess out115.pos) + 4) {
                    (@:privateAccess out115.__expand(0));
                }
                (@:privateAccess out115.b).setI32((@:privateAccess out115.pos), var1259);
                @:privateAccess out115.pos += 4;
            }
            var vForgeLevel3: Int = v.forgeLevel;
            if (vForgeLevel3 >= 0 && vForgeLevel3 < 128) {
                var out116: haxe.io.BytesBuffer;
                out116 = __ctx.out;
                if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                    (@:privateAccess out116.__expand(0));
                }
                var b90: hl.Bytes;
                b90 = (@:privateAccess out116.b);
                var pos99: Int;
                pos99 = (@:privateAccess out116.pos);
                @:privateAccess out116.pos = pos99 + 1;
                b90[pos99] = vForgeLevel3;
            } else {
                var out117: haxe.io.BytesBuffer;
                out117 = __ctx.out;
                if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                    (@:privateAccess out117.__expand(0));
                }
                var b91: hl.Bytes;
                b91 = (@:privateAccess out117.b);
                var pos100: Int;
                pos100 = (@:privateAccess out117.pos);
                @:privateAccess out117.pos = pos100 + 1;
                b91[pos100] = 128;
                var out118: haxe.io.BytesBuffer;
                out118 = __ctx.out;
                if ((@:privateAccess out118.size) < (@:privateAccess out118.pos) + 4) {
                    (@:privateAccess out118.__expand(0));
                }
                (@:privateAccess out118.b).setI32((@:privateAccess out118.pos), vForgeLevel3);
                @:privateAccess out118.pos += 4;
            }
            if (fbits & 1 != 0) {
                var vId3: String;
                vId3 = v.id;
                if (vId3 == null) {
                    var out119: haxe.io.BytesBuffer;
                    out119 = __ctx.out;
                    if ((@:privateAccess out119.pos) == (@:privateAccess out119.size)) {
                        (@:privateAccess out119.__expand(0));
                    }
                    var b92: hl.Bytes;
                    b92 = (@:privateAccess out119.b);
                    var pos101: Int;
                    pos101 = (@:privateAccess out119.pos);
                    @:privateAccess out119.pos = pos101 + 1;
                    b92[pos101] = 0;
                } else {
                    var ofString7: haxe.io.Bytes;
                    ofString7 = haxe.io.Bytes.ofString(vId3, null);
                    var var1338: Int;
                    var1338 = ofString7.length + 1;
                    if (var1338 >= 0 && var1338 < 128) {
                        var out120: haxe.io.BytesBuffer;
                        out120 = __ctx.out;
                        if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                            (@:privateAccess out120.__expand(0));
                        }
                        var b93: hl.Bytes;
                        b93 = (@:privateAccess out120.b);
                        var pos102: Int;
                        pos102 = (@:privateAccess out120.pos);
                        @:privateAccess out120.pos = pos102 + 1;
                        b93[pos102] = var1338;
                    } else {
                        var out121: haxe.io.BytesBuffer;
                        out121 = __ctx.out;
                        if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                            (@:privateAccess out121.__expand(0));
                        }
                        var b94: hl.Bytes;
                        b94 = (@:privateAccess out121.b);
                        var pos103: Int;
                        pos103 = (@:privateAccess out121.pos);
                        @:privateAccess out121.pos = pos103 + 1;
                        b94[pos103] = 128;
                        var out122: haxe.io.BytesBuffer;
                        out122 = __ctx.out;
                        if ((@:privateAccess out122.size) < (@:privateAccess out122.pos) + 4) {
                            (@:privateAccess out122.__expand(0));
                        }
                        (@:privateAccess out122.b).setI32((@:privateAccess out122.pos), var1338);
                        @:privateAccess out122.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                }
            }
        }
        v = this.forcedRightSkill;
        if (v == null) {
            var out123: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out123.pos) == (@:privateAccess out123.size)) {
                (@:privateAccess out123.__expand(0));
            }
            var b95: hl.Bytes = (@:privateAccess out123.b);
            var pos104: Int = (@:privateAccess out123.pos);
            @:privateAccess out123.pos = pos104 + 1;
            b95[pos104] = 0;
        } else {
            fbits = 0;
            if (v.id != null) {
                fbits = fbits | 1;
            }
            var var1386: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out124: haxe.io.BytesBuffer;
                out124 = __ctx.out;
                if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
                    (@:privateAccess out124.__expand(0));
                }
                var b96: hl.Bytes;
                b96 = (@:privateAccess out124.b);
                var pos105: Int;
                pos105 = (@:privateAccess out124.pos);
                @:privateAccess out124.pos = pos105 + 1;
                b96[pos105] = var1386;
            } else {
                var out125: haxe.io.BytesBuffer;
                out125 = __ctx.out;
                if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                    (@:privateAccess out125.__expand(0));
                }
                var b97: hl.Bytes;
                b97 = (@:privateAccess out125.b);
                var pos106: Int;
                pos106 = (@:privateAccess out125.pos);
                @:privateAccess out125.pos = pos106 + 1;
                b97[pos106] = 128;
                var out126: haxe.io.BytesBuffer;
                out126 = __ctx.out;
                if ((@:privateAccess out126.size) < (@:privateAccess out126.pos) + 4) {
                    (@:privateAccess out126.__expand(0));
                }
                (@:privateAccess out126.b).setI32((@:privateAccess out126.pos), var1386);
                @:privateAccess out126.pos += 4;
            }
            var vForgeLevel4: Int = v.forgeLevel;
            if (vForgeLevel4 >= 0 && vForgeLevel4 < 128) {
                var out127: haxe.io.BytesBuffer;
                out127 = __ctx.out;
                if ((@:privateAccess out127.pos) == (@:privateAccess out127.size)) {
                    (@:privateAccess out127.__expand(0));
                }
                var b98: hl.Bytes;
                b98 = (@:privateAccess out127.b);
                var pos107: Int;
                pos107 = (@:privateAccess out127.pos);
                @:privateAccess out127.pos = pos107 + 1;
                b98[pos107] = vForgeLevel4;
            } else {
                var out128: haxe.io.BytesBuffer;
                out128 = __ctx.out;
                if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                    (@:privateAccess out128.__expand(0));
                }
                var b99: hl.Bytes;
                b99 = (@:privateAccess out128.b);
                var pos108: Int;
                pos108 = (@:privateAccess out128.pos);
                @:privateAccess out128.pos = pos108 + 1;
                b99[pos108] = 128;
                var out129: haxe.io.BytesBuffer;
                out129 = __ctx.out;
                if ((@:privateAccess out129.size) < (@:privateAccess out129.pos) + 4) {
                    (@:privateAccess out129.__expand(0));
                }
                (@:privateAccess out129.b).setI32((@:privateAccess out129.pos), vForgeLevel4);
                @:privateAccess out129.pos += 4;
            }
            if (fbits & 1 != 0) {
                var vId4: String;
                vId4 = v.id;
                if (vId4 == null) {
                    var out130: haxe.io.BytesBuffer;
                    out130 = __ctx.out;
                    if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                        (@:privateAccess out130.__expand(0));
                    }
                    var b100: hl.Bytes;
                    b100 = (@:privateAccess out130.b);
                    var pos109: Int;
                    pos109 = (@:privateAccess out130.pos);
                    @:privateAccess out130.pos = pos109 + 1;
                    b100[pos109] = 0;
                } else {
                    var ofString8: haxe.io.Bytes;
                    ofString8 = haxe.io.Bytes.ofString(vId4, null);
                    var var1465: Int;
                    var1465 = ofString8.length + 1;
                    if (var1465 >= 0 && var1465 < 128) {
                        var out131: haxe.io.BytesBuffer;
                        out131 = __ctx.out;
                        if ((@:privateAccess out131.pos) == (@:privateAccess out131.size)) {
                            (@:privateAccess out131.__expand(0));
                        }
                        var b101: hl.Bytes;
                        b101 = (@:privateAccess out131.b);
                        var pos110: Int;
                        pos110 = (@:privateAccess out131.pos);
                        @:privateAccess out131.pos = pos110 + 1;
                        b101[pos110] = var1465;
                    } else {
                        var out132: haxe.io.BytesBuffer;
                        out132 = __ctx.out;
                        if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                            (@:privateAccess out132.__expand(0));
                        }
                        var b102: hl.Bytes;
                        b102 = (@:privateAccess out132.b);
                        var pos111: Int;
                        pos111 = (@:privateAccess out132.pos);
                        @:privateAccess out132.pos = pos111 + 1;
                        b102[pos111] = 128;
                        var out133: haxe.io.BytesBuffer;
                        out133 = __ctx.out;
                        if ((@:privateAccess out133.size) < (@:privateAccess out133.pos) + 4) {
                            (@:privateAccess out133.__expand(0));
                        }
                        (@:privateAccess out133.b).setI32((@:privateAccess out133.pos), var1465);
                        @:privateAccess out133.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
                }
            }
        }
        var var1501: Int = (this.useCustomBindings ? 1 : 0);
        var out134: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
            (@:privateAccess out134.__expand(0));
        }
        var b103: hl.Bytes = (@:privateAccess out134.b);
        var pos112: Int = (@:privateAccess out134.pos);
        @:privateAccess out134.pos = pos112 + 1;
        b103[pos112] = var1501;
        var var1511: Int = (this.hasLockedTooManyItems ? 1 : 0);
        var out135: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out135.pos) == (@:privateAccess out135.size)) {
            (@:privateAccess out135.__expand(0));
        }
        var b104: hl.Bytes = (@:privateAccess out135.b);
        var pos113: Int = (@:privateAccess out135.pos);
        @:privateAccess out135.pos = pos113 + 1;
        b104[pos113] = var1511;
        var var1521: Int = (this.randomHead ? 1 : 0);
        var out136: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
            (@:privateAccess out136.__expand(0));
        }
        var b105: hl.Bytes = (@:privateAccess out136.b);
        var pos114: Int = (@:privateAccess out136.pos);
        @:privateAccess out136.pos = pos114 + 1;
        b105[pos114] = var1521;
        var var1531: Int = (this.randomHeadEveryLevel ? 1 : 0);
        var out137: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out137.pos) == (@:privateAccess out137.size)) {
            (@:privateAccess out137.__expand(0));
        }
        var b106: hl.Bytes = (@:privateAccess out137.b);
        var pos115: Int = (@:privateAccess out137.pos);
        @:privateAccess out137.pos = pos115 + 1;
        b106[pos115] = var1531;
        var headsLocked2: Array<String> = cast this.headsLocked;
        if (headsLocked2 == null) {
            var out138: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out138.pos) == (@:privateAccess out138.size)) {
                (@:privateAccess out138.__expand(0));
            }
            var b107: hl.Bytes = (@:privateAccess out138.b);
            var pos116: Int = (@:privateAccess out138.pos);
            @:privateAccess out138.pos = pos116 + 1;
            b107[pos116] = 0;
        } else {
            var var1552: Int = headsLocked2.length + 1;
            if (var1552 >= 0 && var1552 < 128) {
                var out139: haxe.io.BytesBuffer;
                out139 = __ctx.out;
                if ((@:privateAccess out139.pos) == (@:privateAccess out139.size)) {
                    (@:privateAccess out139.__expand(0));
                }
                var b108: hl.Bytes;
                b108 = (@:privateAccess out139.b);
                var pos117: Int;
                pos117 = (@:privateAccess out139.pos);
                @:privateAccess out139.pos = pos117 + 1;
                b108[pos117] = var1552;
            } else {
                var out140: haxe.io.BytesBuffer;
                out140 = __ctx.out;
                if ((@:privateAccess out140.pos) == (@:privateAccess out140.size)) {
                    (@:privateAccess out140.__expand(0));
                }
                var b109: hl.Bytes;
                b109 = (@:privateAccess out140.b);
                var pos118: Int;
                pos118 = (@:privateAccess out140.pos);
                @:privateAccess out140.pos = pos118 + 1;
                b109[pos118] = 128;
                var out141: haxe.io.BytesBuffer;
                out141 = __ctx.out;
                if ((@:privateAccess out141.size) < (@:privateAccess out141.pos) + 4) {
                    (@:privateAccess out141.__expand(0));
                }
                (@:privateAccess out141.b).setI32((@:privateAccess out141.pos), var1552);
                @:privateAccess out141.pos += 4;
            }
            for (var1586 in headsLocked2) {
                if (var1586 == null) {
                    var out142: haxe.io.BytesBuffer;
                    out142 = __ctx.out;
                    if ((@:privateAccess out142.pos) == (@:privateAccess out142.size)) {
                        (@:privateAccess out142.__expand(0));
                    }
                    var b110: hl.Bytes;
                    b110 = (@:privateAccess out142.b);
                    var pos119: Int;
                    pos119 = (@:privateAccess out142.pos);
                    @:privateAccess out142.pos = pos119 + 1;
                    b110[pos119] = 0;
                } else {
                    var ofString9: haxe.io.Bytes;
                    ofString9 = haxe.io.Bytes.ofString(var1586, null);
                    var length4: Int;
                    length4 = ofString9.length;
                    var var1602: Int;
                    var1602 = ofString9.length + 1;
                    if (var1602 >= 0 && var1602 < 128) {
                        var out143: haxe.io.BytesBuffer;
                        out143 = __ctx.out;
                        if ((@:privateAccess out143.pos) == (@:privateAccess out143.size)) {
                            (@:privateAccess out143.__expand(0));
                        }
                        var b111: hl.Bytes;
                        b111 = (@:privateAccess out143.b);
                        var pos120: Int;
                        pos120 = (@:privateAccess out143.pos);
                        @:privateAccess out143.pos = pos120 + 1;
                        b111[pos120] = var1602;
                    } else {
                        var out144: haxe.io.BytesBuffer;
                        out144 = __ctx.out;
                        if ((@:privateAccess out144.pos) == (@:privateAccess out144.size)) {
                            (@:privateAccess out144.__expand(0));
                        }
                        var b112: hl.Bytes;
                        b112 = (@:privateAccess out144.b);
                        var pos121: Int;
                        pos121 = (@:privateAccess out144.pos);
                        @:privateAccess out144.pos = pos121 + 1;
                        b112[pos121] = 128;
                        var out145: haxe.io.BytesBuffer;
                        out145 = __ctx.out;
                        var pos122: Int;
                        pos122 = (@:privateAccess out145.pos);
                        if ((@:privateAccess out145.size) < (@:privateAccess out145.pos) + 4) {
                            (@:privateAccess out145.__expand(0));
                        }
                        var b113: hl.Bytes;
                        b113 = (@:privateAccess out145.b);
                        var pos123: Int;
                        pos123 = (@:privateAccess out145.pos);
                        b113.setI32((@:privateAccess out145.pos), var1602);
                        var pos124: Int;
                        pos124 = (@:privateAccess out145.pos);
                        @:privateAccess out145.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
                }
            }
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("customName");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("numMaxPotions");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("numSaveMoney");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("numRecycling");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("numForgeRefine");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cursedChestNumCurse");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("numBossCells");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("startingMoney");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("mutationLimit");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("colorless");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("legendary");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("unlimitedAmmo");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("legendariesDisabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("forgeUndergroundDisabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("perkDisabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("chargedObjectDisabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("freeObjectDisabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("oneShotProtectionDisabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("affixesDisabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("authorizeDoublons");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("unlockFountain");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("oldShopCategories");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("curseHitOnePercent");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("prctForge");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("timerPermanent");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("carriedInfection");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hasInfection");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("hasInfectionForEasyDifficulties");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("potionHealInfectionDisabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("prctOfInfectedFood");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("itemsLocked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("gpEnabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("randomSkin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("randomSkinEveryLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("skinsLocked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("preset");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("fixedSeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("forcedLeftWeapon");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj([{ name: "forgeLevel", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "id", opt: false, type: hxbit.PropTypeDesc.PString }]));
        schema.fieldsNames.push("forcedRightWeapon");
        var schemaFieldsTypes2: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        schemaFieldsTypes2.push(hxbit.PropTypeDesc.PObj([{ name: "forgeLevel", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "id", opt: false, type: hxbit.PropTypeDesc.PString }]));
        schema.fieldsNames.push("forcedLeftSkill");
        var schemaFieldsTypes3: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        schemaFieldsTypes3.push(hxbit.PropTypeDesc.PObj([{ name: "forgeLevel", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "id", opt: false, type: hxbit.PropTypeDesc.PString }]));
        schema.fieldsNames.push("forcedRightSkill");
        var schemaFieldsTypes4: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        schemaFieldsTypes4.push(hxbit.PropTypeDesc.PObj([{ name: "forgeLevel", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "id", opt: false, type: hxbit.PropTypeDesc.PString }]));
        schema.fieldsNames.push("useCustomBindings");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("hasLockedTooManyItems");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("randomHead");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("randomHeadEveryLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("headsLocked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(CustomGameData.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.customName = null;
        this.numMaxPotions = -1;
        this.numSaveMoney = -1;
        this.numRecycling = -1;
        this.numForgeRefine = -1;
        this.cursedChestNumCurse = -1;
        this.numBossCells = -1;
        this.startingMoney = -1;
        this.mutationLimit = -1;
        this.colorless = false;
        this.legendary = false;
        this.unlimitedAmmo = false;
        this.legendariesDisabled = false;
        this.forgeUndergroundDisabled = false;
        this.perkDisabled = false;
        this.chargedObjectDisabled = false;
        this.freeObjectDisabled = false;
        this.oneShotProtectionDisabled = false;
        this.affixesDisabled = false;
        this.authorizeDoublons = false;
        this.unlockFountain = false;
        this.oldShopCategories = false;
        this.curseHitOnePercent = false;
        this.prctForge = [-1.0, -1.0, -1.0];
        this.timerPermanent = 0;
        this.carriedInfection = -1;
        this.hasInfection = true;
        this.hasInfectionForEasyDifficulties = false;
        this.potionHealInfectionDisabled = false;
        this.prctOfInfectedFood = -1.0;
        this.randomSkin = false;
        this.randomSkinEveryLevel = false;
        this.preset = -1;
        this.fixedSeed = -1;
        this.useCustomBindings = false;
        this.randomHead = false;
        this.randomHeadEveryLevel = false;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var input2: haxe.io.Bytes = __ctx.input;
        var var41: Int = input2.get(__ctx.inPos++);
        if (var41 == 128) {
            var41 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var8: String;
        var len_var41: Int = var41;
        if (var41 == 0) {
            var8 = null;
        } else {
            len_var41--;
            var8 = __ctx.input.getString(__ctx.inPos, len_var41, null);
            __ctx.inPos += len_var41;
        }
        this.customName = var8;
        var input3: haxe.io.Bytes = __ctx.input;
        var var58: Int = input3.get(__ctx.inPos++);
        if (var58 == 128) {
            var58 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.numMaxPotions = var58;
        var input4: haxe.io.Bytes = __ctx.input;
        var var69: Int = input4.get(__ctx.inPos++);
        if (var69 == 128) {
            var69 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.numSaveMoney = var69;
        var input5: haxe.io.Bytes = __ctx.input;
        var var80: Int = input5.get(__ctx.inPos++);
        if (var80 == 128) {
            var80 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.numRecycling = var80;
        var input6: haxe.io.Bytes = __ctx.input;
        var var91: Int = input6.get(__ctx.inPos++);
        if (var91 == 128) {
            var91 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.numForgeRefine = var91;
        var input7: haxe.io.Bytes = __ctx.input;
        var var102: Int = input7.get(__ctx.inPos++);
        if (var102 == 128) {
            var102 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cursedChestNumCurse = var102;
        var input8: haxe.io.Bytes = __ctx.input;
        var var113: Int = input8.get(__ctx.inPos++);
        if (var113 == 128) {
            var113 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.numBossCells = var113;
        var input9: haxe.io.Bytes = __ctx.input;
        var var124: Int = input9.get(__ctx.inPos++);
        if (var124 == 128) {
            var124 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.startingMoney = var124;
        var input10: haxe.io.Bytes = __ctx.input;
        var var135: Int = input10.get(__ctx.inPos++);
        if (var135 == 128) {
            var135 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.mutationLimit = var135;
        var input11: haxe.io.Bytes = __ctx.input;
        this.colorless = input11.get(__ctx.inPos++) != 0;
        var input12: haxe.io.Bytes = __ctx.input;
        this.legendary = input12.get(__ctx.inPos++) != 0;
        var input13: haxe.io.Bytes = __ctx.input;
        this.unlimitedAmmo = input13.get(__ctx.inPos++) != 0;
        var input14: haxe.io.Bytes = __ctx.input;
        this.legendariesDisabled = input14.get(__ctx.inPos++) != 0;
        var input15: haxe.io.Bytes = __ctx.input;
        this.forgeUndergroundDisabled = input15.get(__ctx.inPos++) != 0;
        var input16: haxe.io.Bytes = __ctx.input;
        this.perkDisabled = input16.get(__ctx.inPos++) != 0;
        var input17: haxe.io.Bytes = __ctx.input;
        this.chargedObjectDisabled = input17.get(__ctx.inPos++) != 0;
        var input18: haxe.io.Bytes = __ctx.input;
        this.freeObjectDisabled = input18.get(__ctx.inPos++) != 0;
        var input19: haxe.io.Bytes = __ctx.input;
        this.oneShotProtectionDisabled = input19.get(__ctx.inPos++) != 0;
        var input20: haxe.io.Bytes = __ctx.input;
        this.affixesDisabled = input20.get(__ctx.inPos++) != 0;
        var input21: haxe.io.Bytes = __ctx.input;
        this.authorizeDoublons = input21.get(__ctx.inPos++) != 0;
        var input22: haxe.io.Bytes = __ctx.input;
        this.unlockFountain = input22.get(__ctx.inPos++) != 0;
        var input23: haxe.io.Bytes = __ctx.input;
        this.oldShopCategories = input23.get(__ctx.inPos++) != 0;
        var input24: haxe.io.Bytes = __ctx.input;
        this.curseHitOnePercent = input24.get(__ctx.inPos++) != 0;
        var input25: haxe.io.Bytes = __ctx.input;
        var var243: Int = input25.get(__ctx.inPos++);
        if (var243 == 128) {
            var243 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var len_var243: Int = var243;
        this.prctForge = if (var243 == 0) null else {
            len_var243--;
            var var22: Array<Float> = [];
            for (var24 in 0...len_var243) {
                var e02: Float;
                e02 = __ctx.input.getFloat(__ctx.inPos);
                __ctx.inPos += 4;
                var22[var24] = e02;
            }
        var22;
        };
        var input26: haxe.io.Bytes = __ctx.input;
        var var268: Int = input26.get(__ctx.inPos++);
        if (var268 == 128) {
            var268 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.timerPermanent = var268;
        var input27: haxe.io.Bytes = __ctx.input;
        var var280: Int = input27.get(__ctx.inPos++);
        if (var280 == 128) {
            var280 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.carriedInfection = var280;
        var input28: haxe.io.Bytes = __ctx.input;
        this.hasInfection = input28.get(__ctx.inPos++) != 0;
        var input29: haxe.io.Bytes = __ctx.input;
        this.hasInfectionForEasyDifficulties = input29.get(__ctx.inPos++) != 0;
        var input30: haxe.io.Bytes = __ctx.input;
        this.potionHealInfectionDisabled = input30.get(__ctx.inPos++) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.prctOfInfectedFood = float;
        var input31: haxe.io.Bytes = __ctx.input;
        var var318: Int = input31.get(__ctx.inPos++);
        if (var318 == 128) {
            var318 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var28: Array<String>;
        var e0: String;
        var len_var318: Int = var318;
        if (var318 == 0) {
            var28 = null;
        } else {
            len_var318--;
            var28 = ([] : Array<String>);
            for (var332 in 0...len_var318) {
                var input32: haxe.io.Bytes;
                input32 = __ctx.input;
                var var335: Int;
                var335 = input32.get(__ctx.inPos++);
                if (var335 == 128) {
                    var335 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var len_var335: Int = var335;
        if (var335 == 0) {
            e0 = null;
        } else {
            len_var335--;
            e0 = __ctx.input.getString(__ctx.inPos, len_var335, null);
            __ctx.inPos += len_var335;
        }
                var28[var332] = e0;
            }
        }
        this.itemsLocked = var28;
        var input33: haxe.io.Bytes = __ctx.input;
        var var355: Int = input33.get(__ctx.inPos++);
        if (var355 == 128) {
            var355 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var len_var355: Int = var355;
        this.gpEnabled = if (var355 == 0) null else {
            len_var355--;
            var var36: Array<Int> = [];
            for (var372 in 0...len_var355) {
                var input34: haxe.io.Bytes;
                input34 = __ctx.input;
                var e01: Int;
                e01 = input34.get(__ctx.inPos++);
                if (e01 == 128) {
                    e01 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var36[var372] = e01;
            }
        var36;
        };
        var input35: haxe.io.Bytes = __ctx.input;
        this.randomSkin = input35.get(__ctx.inPos++) != 0;
        var input36: haxe.io.Bytes = __ctx.input;
        this.randomSkinEveryLevel = input36.get(__ctx.inPos++) != 0;
        var input37: haxe.io.Bytes = __ctx.input;
        var var405: Int = input37.get(__ctx.inPos++);
        if (var405 == 128) {
            var405 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var len_var405: Int = var405;
        this.skinsLocked = if (var405 == 0) null else {
            len_var405--;
            var var415: Array<String> = [];
            for (var422 in 0...len_var405) {
                var input38: haxe.io.Bytes;
                input38 = __ctx.input;
                var var427: Int;
                var427 = input38.get(__ctx.inPos++);
                if (var427 == 128) {
                    var427 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var len_var427: Int = var427;
        if (var427 == 0) {
            e0 = null;
        } else {
            len_var427--;
            e0 = __ctx.input.getString(__ctx.inPos, len_var427, null);
            __ctx.inPos += len_var427;
        }
                var415[var422] = e0;
            }
        var415;
        };
        var input39: haxe.io.Bytes = __ctx.input;
        var var449: Int = input39.get(__ctx.inPos++);
        if (var449 == 128) {
            var449 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.preset = var449;
        var input40: haxe.io.Bytes = __ctx.input;
        var var461: Int = input40.get(__ctx.inPos++);
        if (var461 == 128) {
            var461 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.fixedSeed = var461;
        var input41: haxe.io.Bytes = __ctx.input;
        var var473: Int = input41.get(__ctx.inPos++);
        if (var473 == 128) {
            var473 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var473;
        var forgeLevel: Int;
        if (var473 == 0) {
            this.forcedLeftWeapon = null;
        } else {
            fbits--;
            var id: String = null;
            var input42: haxe.io.Bytes = __ctx.input;
            forgeLevel = input42.get(__ctx.inPos++);
            if (forgeLevel == 128) {
                forgeLevel = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            if (fbits & 1 != 0) {
                var v1: String;
                var input43: haxe.io.Bytes;
                input43 = __ctx.input;
                var var500: Int;
                var500 = input43.get(__ctx.inPos++);
                if (var500 == 128) {
                    var500 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var len_var500: Int = var500;
        if (var500 == 0) {
            v1 = null;
        } else {
            len_var500--;
            v1 = __ctx.input.getString(__ctx.inPos, len_var500, null);
            __ctx.inPos += len_var500;
        }
                id = v1;
            }
            this.forcedLeftWeapon = { forgeLevel: forgeLevel, id: id };
        }
        var input44: haxe.io.Bytes = __ctx.input;
        var var521: Int = input44.get(__ctx.inPos++);
        if (var521 == 128) {
            var521 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        fbits = var521;
        if (var521 == 0) {
            this.forcedRightWeapon = null;
        } else {
            fbits--;
            var id: String = null;
            var input45: haxe.io.Bytes = __ctx.input;
            forgeLevel = input45.get(__ctx.inPos++);
            if (forgeLevel == 128) {
                forgeLevel = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            if (fbits & 1 != 0) {
                var v1: String;
                var input46: haxe.io.Bytes;
                input46 = __ctx.input;
                var var549: Int;
                var549 = input46.get(__ctx.inPos++);
                if (var549 == 128) {
                    var549 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var len_var549: Int = var549;
        if (var549 == 0) {
            v1 = null;
        } else {
            len_var549--;
            v1 = __ctx.input.getString(__ctx.inPos, len_var549, null);
            __ctx.inPos += len_var549;
        }
                id = v1;
            }
            this.forcedRightWeapon = { forgeLevel: forgeLevel, id: id };
        }
        var input47: haxe.io.Bytes = __ctx.input;
        var var570: Int = input47.get(__ctx.inPos++);
        if (var570 == 128) {
            var570 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        fbits = var570;
        if (var570 == 0) {
            this.forcedLeftSkill = null;
        } else {
            fbits--;
            var id: String = null;
            var input48: haxe.io.Bytes = __ctx.input;
            forgeLevel = input48.get(__ctx.inPos++);
            if (forgeLevel == 128) {
                forgeLevel = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            if (fbits & 1 != 0) {
                var v1: String;
                var input49: haxe.io.Bytes;
                input49 = __ctx.input;
                var var598: Int;
                var598 = input49.get(__ctx.inPos++);
                if (var598 == 128) {
                    var598 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var len_var598: Int = var598;
        if (var598 == 0) {
            v1 = null;
        } else {
            len_var598--;
            v1 = __ctx.input.getString(__ctx.inPos, len_var598, null);
            __ctx.inPos += len_var598;
        }
                id = v1;
            }
            this.forcedLeftSkill = { forgeLevel: forgeLevel, id: id };
        }
        var input50: haxe.io.Bytes = __ctx.input;
        var var619: Int = input50.get(__ctx.inPos++);
        if (var619 == 128) {
            var619 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        fbits = var619;
        if (var619 == 0) {
            this.forcedRightSkill = null;
        } else {
            fbits--;
            var id: String = null;
            var input51: haxe.io.Bytes = __ctx.input;
            forgeLevel = input51.get(__ctx.inPos++);
            if (forgeLevel == 128) {
                forgeLevel = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            if (fbits & 1 != 0) {
                var v1: String;
                var input52: haxe.io.Bytes;
                input52 = __ctx.input;
                var var647: Int;
                var647 = input52.get(__ctx.inPos++);
                if (var647 == 128) {
                    var647 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var len_var647: Int = var647;
        if (var647 == 0) {
            v1 = null;
        } else {
            len_var647--;
            v1 = __ctx.input.getString(__ctx.inPos, len_var647, null);
            __ctx.inPos += len_var647;
        }
                id = v1;
            }
            this.forcedRightSkill = { forgeLevel: forgeLevel, id: id };
        }
        var input53: haxe.io.Bytes = __ctx.input;
        this.useCustomBindings = input53.get(__ctx.inPos++) != 0;
        var input54: haxe.io.Bytes = __ctx.input;
        this.hasLockedTooManyItems = input54.get(__ctx.inPos++) != 0;
        var input55: haxe.io.Bytes = __ctx.input;
        this.randomHead = input55.get(__ctx.inPos++) != 0;
        var input56: haxe.io.Bytes = __ctx.input;
        this.randomHeadEveryLevel = input56.get(__ctx.inPos++) != 0;
        var input57: haxe.io.Bytes = __ctx.input;
        var var696: Int = input57.get(__ctx.inPos++);
        if (var696 == 128) {
            var696 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var len_var696: Int = var696;
        this.headsLocked = if (var696 == 0) null else {
            len_var696--;
            var var706: Array<String> = [];
            for (var713 in 0...len_var696) {
                var input58: haxe.io.Bytes;
                input58 = __ctx.input;
                var var718: Int;
                var718 = input58.get(__ctx.inPos++);
                if (var718 == 128) {
                    var718 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var len_var718: Int = var718;
        if (var718 == 0) {
            e0 = null;
        } else {
            len_var718--;
            e0 = __ctx.input.getString(__ctx.inPos, len_var718, null);
            __ctx.inPos += len_var718;
        }
                var706[var713] = e0;
            }
        var706;
        };
    }

    public static function __anon_6719(i: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
        var var1: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (var8 in i.tags) {
            if (var8.tag != "DualWeaponBase" && var8.tag != "DualWeaponOffhand") {
                continue;
            }
            var1.push(var8);
        }
        return var1.length > 0;
    }

    public static function __anon_6720(i: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
        var var1: Array<{ var tag: String; }> = ([] : Array<{ var tag: String; }>);
        for (var8 in i.tags) {
            if (var8.tag == "DualWeaponBase") {
                var1.push(var8);
            }
        }
        return var1.length > 0;
    }

    public static function __anon_6721(i: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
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

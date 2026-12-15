// This file has been completely decompiled.
package tool;

class HeadCheckHelper {

    public static function checkUnlocked(itemKind: String): Bool {
        var var1: User;
        var var10: User;
        if (pr.Game.ME == null) {
            var1 = null;
        } else {
            var1 = pr.Game.ME.user;
        }
        if (var1 == null) {
            return true;
        }
        if (pr.Game.ME == null) {
            var10 = null;
        } else {
            var10 = pr.Game.ME.user;
        }
        return var10.itemMeta.hasUnlockedItem(itemKind);
    }

    public static function checkItemsUnlockedHeads(array: Array<String>): Bool {
        var var6: User;
        var var24: User;
        if (tool.HeadCheckHelper.checkUnlocked("BlackHoleGreen")) {
            return false;
        }
        if (pr.Game.ME == null) {
            var6 = null;
        } else {
            var6 = pr.Game.ME.user;
        }
        var unlockedItemsCount: Int = var6.itemMeta.countUnlockedItems();
        var requiredCount: Null<Int> = (cast Data.item.byId.get("BlackHoleGreen") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.count;
        if (unlockedItemsCount < cast(requiredCount, Int)) {
            return false;
        }
        if (pr.Game.ME == null) {
            var24 = null;
        } else {
            var24 = pr.Game.ME.user;
        }
        var24.itemMeta.unlockItem("BlackHoleGreen");
        if (array != null) {
            array.push("BlackHoleGreen");
        }
        return true;
    }

    public static function checkMetaItemsUnlockedHeads(array: Array<String>): Bool {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var20: User;
        var var47: User;
        var var55: User;
        if (tool.HeadCheckHelper.checkUnlocked("BlackHoleBlue")) {
            return false;
        }
        var var4: Array<String> = ([] : Array<String>);
        for (var16 in (cast (cast Data.item.byId.get("BlackHoleBlue") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).commonProps.linkedItems : Array<{ var item: String; }>)) {
            var4.push(var16.item);
        }
        var allUpgradesArray: Array<String> = var4;
        for (upgradeItem in allUpgradesArray) {
            dataItem = Data.item;
            byId2 = dataItem.byId;
            if (Cdb.itemHasTag(dataItem.byId.get(upgradeItem), Cdb.META_KEY)) {
                if (pr.Game.ME == null) {
                    var20 = null;
                } else {
                    var20 = pr.Game.ME.user;
                }
                if (!var20.itemMeta.hasPermanentItem(upgradeItem)) {
                    return false;
                }
            } else {
                if (pr.Game.ME == null) {
                    var47 = null;
                } else {
                    var47 = pr.Game.ME.user;
                }
                if (!var47.itemMeta.hasUnlockedItem(upgradeItem)) {
                    return false;
                }
            }
        }
        if (pr.Game.ME == null) {
            var55 = null;
        } else {
            var55 = pr.Game.ME.user;
        }
        var55.itemMeta.unlockItem("BlackHoleBlue");
        if (array != null) {
            array.push("BlackHoleBlue");
        }
        return true;
    }

    public static var guillainHeadFlagName: String = "meetAllGuillains";

    public static function checkGuillainMeetHeads(array: Array<String>): Bool {
        var var6: User;
        var guillainFlag: Null<Int>;
        var var25: User;
        if (tool.HeadCheckHelper.checkUnlocked("Guillain")) {
            return false;
        }
        var expectedFlag: Int = 63;
        if (pr.Game.ME == null) {
            var6 = null;
        } else {
            var6 = pr.Game.ME.user;
        }
        var story2: tool.StoryManager = var6.story;
        var headCheckHelperGuillainHeadFlagName: String = tool.HeadCheckHelper.guillainHeadFlagName;
        if (story2.counters.exists(headCheckHelperGuillainHeadFlagName)) {
            guillainFlag = story2.counters.get(headCheckHelperGuillainHeadFlagName);
        } else {
            guillainFlag = 0;
        }
        if (guillainFlag != expectedFlag) {
            return false;
        }
        if (pr.Game.ME == null) {
            var25 = null;
        } else {
            var25 = pr.Game.ME.user;
        }
        var25.itemMeta.unlockItem("Guillain");
        if (array != null) {
            array.push("Guillain");
        }
        return true;
    }

    public static function checkPierHead(array: Array<String>): Bool {
        var var5: User;
        var var16: User;
        if (tool.HeadCheckHelper.checkUnlocked("Pecheur")) {
            return false;
        }
        if (pr.Game.ME == null) {
            var5 = null;
        } else {
            var5 = pr.Game.ME.user;
        }
        var reachedBiomeCount: Int = var5.userStats.getReachedBiomeCount("BoatDock");
        if (reachedBiomeCount > 0) {
            if (pr.Game.ME == null) {
                var16 = null;
            } else {
                var16 = pr.Game.ME.user;
            }
        } else {
            return false;
        }
        var16.itemMeta.unlockItem("Pecheur");
        if (array != null) {
            array.push("Pecheur");
        }
        return true;
    }

    public static var flawlessHeadFlagName: String = "flawlessAllBosses";

    public static var bossOrderArray: Array<String> = ["Behemoth", "Beholder", "MamaTick", "TimeKeeper", "GardenerBoss", "Giant", "KingsHand", "AmazonBrutal", "Queen"];

    public static function getBossFlawlessFlagIndex(boss: String): Int {
        if (boss != "AmazonSurvival" && boss != "AmazonTactic") {
            return tool.HeadCheckHelper.bossOrderArray.indexOf(boss, null);
        }
        return tool.HeadCheckHelper.bossOrderArray.indexOf("AmazonBrutal", null);
    }

    public static function checkFlawless(array: Array<String>): Bool {
        var var11: User;
        var var33: String;
        var var18: String;
        var var20: User;
        var var106: User;
        var flag: Null<Int>;
        var var26: Null<Float>;
        var var121: User;
        if (tool.HeadCheckHelper.checkUnlocked("Flawless")) {
            return false;
        }
        var bossOrderArrayLength: Int = tool.HeadCheckHelper.bossOrderArray.length;
        for (i in 0...bossOrderArrayLength) {
            if (pr.Game.ME == null) {
                var11 = null;
            } else {
                var11 = pr.Game.ME.user;
            }
            var33 = tool.HeadCheckHelper.bossOrderArray[i];
            var18 = switch (var33) {
                case "AmazonBrutal": "FlawlessServante";
                case "Behemoth": "FlawlessBehemoth";
                case "Beholder": "FlawlessBeholder";
                case "Collector": "KingWhite";
                case "GardenerBoss": "FlawlessGardener";
                case "Giant": "FlawlessGiant";
                case "KingsHand": "FlawlessHotk";
                case "MamaTick": "FlawlessTick";
                case "Queen": "FlawlessQueen";
                case "TimeKeeper": "FlawlessAssassin";
                default: null;
            }
            if (!var11.itemMeta.hasRevealedItem(var18)) {
                continue;
            }
            if (pr.Game.ME == null) {
                var20 = null;
            } else {
                var20 = pr.Game.ME.user;
            }
            var20.story.setBitFlag(tool.HeadCheckHelper.flawlessHeadFlagName, i, true);
        }
        var expectedFlag: Float = Math.pow(2.0, tool.HeadCheckHelper.bossOrderArray.length) - 1.0;
        if (pr.Game.ME == null) {
            var106 = null;
        } else {
            var106 = pr.Game.ME.user;
        }
        var story2: tool.StoryManager = var106.story;
        var headCheckHelperFlawlessHeadFlagName: String = tool.HeadCheckHelper.flawlessHeadFlagName;
        if (story2.counters.exists(headCheckHelperFlawlessHeadFlagName)) {
            flag = story2.counters.get(headCheckHelperFlawlessHeadFlagName);
        } else {
            flag = 0;
        }
        if (flag != null) {
            var26 = (cast(flag, Int) : Float);
        } else {
            var26 = null;
        }
        if (var26 != expectedFlag) {
            return false;
        }
        if (pr.Game.ME == null) {
            var121 = null;
        } else {
            var121 = pr.Game.ME.user;
        }
        var121.itemMeta.unlockItem("Flawless");
        if (array != null) {
            array.push("Flawless");
        }
        return true;
    }

    public static function checkAmount(count: Int, item: String): Bool {
        var var12: User;
        if (tool.HeadCheckHelper.checkUnlocked(item)) {
            return false;
        }
        var requiredCount: Null<Int> = (cast Data.item.byId.get(item) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.count;
        if (count < cast(requiredCount, Int)) {
            return false;
        }
        if (pr.Game.ME == null) {
            var12 = null;
        } else {
            var12 = pr.Game.ME.user;
        }
        var12.itemMeta.unlockItem(item);
        return true;
    }

    public static function unlockHead(head: String): Bool {
        var var3: User;
        if (tool.HeadCheckHelper.checkUnlocked(head)) {
            return false;
        }
        if (pr.Game.ME == null) {
            var3 = null;
        } else {
            var3 = pr.Game.ME.user;
        }
        var3.itemMeta.unlockItem(head);
        return true;
    }

    public static var blobbyGumHeadFlagName: String = "blobbyGumHeadCounter";

    public static function checkBlobbyGum(): Bool {
        var nBitters: Null<Int>;
        var var18: User;
        if (tool.HeadCheckHelper.checkUnlocked("BlobbyFlameGum")) {
            return false;
        }
        var data2: tool.GameData = pr.Game.ME.data;
        var headCheckHelperBlobbyGumHeadFlagName: String = tool.HeadCheckHelper.blobbyGumHeadFlagName;
        if (data2.gameFlags.exists(headCheckHelperBlobbyGumHeadFlagName)) {
            nBitters = data2.gameFlags.get(headCheckHelperBlobbyGumHeadFlagName);
        } else {
            nBitters = 0;
        }
        var requiredCount: Null<Int> = (cast Data.item.byId.get("BlobbyFlameGum") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.count;
        if (cast(nBitters, Int) < cast(requiredCount, Int)) {
            return false;
        }
        if (pr.Game.ME == null) {
            var18 = null;
        } else {
            var18 = pr.Game.ME.user;
        }
        var18.itemMeta.unlockItem("BlobbyFlameGum");
        return true;
    }

    public static function checkTrueEnding(array: Array<String>): Bool {
        var var5: User;
        var var8: Null<Int>;
        var var25: User;
        var var33: Null<Int>;
        var var37: Bool;
        var var41: User;
        if (tool.HeadCheckHelper.checkUnlocked("GlitchyHead")) {
            return false;
        }
        if (pr.Game.ME == null) {
            var5 = null;
        } else {
            var5 = pr.Game.ME.user;
        }
        var story2: tool.StoryManager = var5.story;
        if (story2.counters.exists("kickedBackByBerserk")) {
            var8 = story2.counters.get("kickedBackByBerserk");
        } else {
            var8 = 0;
        }
        if (var8 != 1) {
            if (pr.Game.ME == null) {
                var25 = null;
            } else {
                var25 = pr.Game.ME.user;
            }
            var story3: tool.StoryManager = var25.story;
            if (story3.counters.exists("collectorKilled")) {
                var33 = story3.counters.get("collectorKilled");
            } else {
                var33 = 0;
            }
            var37 = var33 != 1;
        } else {
            var37 = true;
        }
        if (var37) {
            return false;
        }
        if (pr.Game.ME == null) {
            var41 = null;
        } else {
            var41 = pr.Game.ME.user;
        }
        var41.itemMeta.unlockItem("GlitchyHead");
        if (array != null) {
            array.push("GlitchyHead");
        }
        return true;
    }

    public static function getBossHead(boss: String): String {
        switch (boss) {
            case "AmazonBrutal", "AmazonSurvival", "AmazonTactic":
                return "ServantsMask";
            case "Behemoth":
                return "ConciergeFlame";
            case "Beholder":
                return "ConjunctiviusHead";
            case "Collector":
                return "CollectorHood";
            case "GardenerBoss":
                return "ScarecrowHat";
            case "Giant":
                return "GiantFlame";
            case "KingsHand":
                return "HandOfTheKingFlame";
            case "MamaTick":
                return "MamaTickEye";
            case "Queen":
                return "QueenFlame";
            case "TimeKeeper":
                return "TimeKeeperHat";
            default:
                return null;
        }
    }

    public static function checkBoss(boss: String, array: Array<String>): Bool {
        var var14: User;
        var var29: User;
        if (boss != "AmazonBrutal" && boss != "AmazonTactic" && boss != "AmazonSurvival") {
            var headKind: String = tool.HeadCheckHelper.getBossHead(boss);
            if (headKind == null || tool.HeadCheckHelper.checkUnlocked(headKind)) {
                return false;
            }
            var requiredKills: Null<Int> = (cast Data.item.byId.get(headKind) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.count;
            if (pr.Game.ME == null) {
                var14 = null;
            } else {
                var14 = pr.Game.ME.user;
            }
            var killCount: Int = var14.userStats.getKilledMobCount(boss);
            if (killCount < cast(requiredKills, Int)) {
                return false;
            }
            if (pr.Game.ME == null) {
                var29 = null;
            } else {
                var29 = pr.Game.ME.user;
            }
            var29.itemMeta.unlockItem(headKind);
            if (array != null) {
                array.push(headKind);
            }
            return true;
        }
        return tool.HeadCheckHelper.checkServants();
    }

    public static function checkAllBosses(array: Array<String>): Bool {
        var hasNewHead: Bool = false;
        var var3: Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }> = ([] : Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>);
        for (var13 in (cast (cast (Data.mob.all)) : Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>)) {
            if (var13.group == 5) {
                var3.push(var13);
            }
        }
        for (boss in var3) {
            hasNewHead = tool.HeadCheckHelper.checkBoss(boss.id, array) || hasNewHead;
        }
        return hasNewHead;
    }

    public static function checkServants(): Bool {
        var var12: User;
        var var26: User;
        var var33: User;
        var var17: Int;
        var minKillCount: Int;
        var var41: User;
        var headKind: String = "ServantsMask";
        if (tool.HeadCheckHelper.checkUnlocked(headKind)) {
            return false;
        }
        var requiredKills: Null<Int> = (cast Data.item.byId.get(headKind) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.count;
        if (pr.Game.ME == null) {
            var12 = null;
        } else {
            var12 = pr.Game.ME.user;
        }
        var brutalKillCount: Int = var12.userStats.getKilledMobCount("AmazonBrutal");
        if (pr.Game.ME == null) {
            var26 = null;
        } else {
            var26 = pr.Game.ME.user;
        }
        var tacticKillCount: Int = var26.userStats.getKilledMobCount("AmazonTactic");
        if (pr.Game.ME == null) {
            var33 = null;
        } else {
            var33 = pr.Game.ME.user;
        }
        var survivalKillCount: Int = var33.userStats.getKilledMobCount("AmazonSurvival");
        if (brutalKillCount < tacticKillCount) {
            var17 = brutalKillCount;
        } else {
            var17 = tacticKillCount;
        }
        if (var17 < survivalKillCount) {
            minKillCount = var17;
        } else {
            minKillCount = survivalKillCount;
        }
        if (minKillCount < cast(requiredKills, Int)) {
            return false;
        }
        if (pr.Game.ME == null) {
            var41 = null;
        } else {
            var41 = pr.Game.ME.user;
        }
        var41.itemMeta.unlockItem(headKind);
        return true;
    }

    public static function checkBossCells(array: Array<String>): Bool {
        var var4: User;
        var var16: User;
        if (tool.HeadCheckHelper.checkUnlocked("BossCellHead")) {
            return false;
        }
        if (pr.Game.ME == null) {
            var4 = null;
        } else {
            var4 = pr.Game.ME.user;
        }
        if (!var4.itemMeta.hasPermanentItem("BossRune5")) {
            return false;
        }
        if (pr.Game.ME == null) {
            var16 = null;
        } else {
            var16 = pr.Game.ME.user;
        }
        var16.itemMeta.unlockItem("BossCellHead");
        if (array != null) {
            array.push("BossCellHead");
        }
        return true;
    }

    public static function checkGlitch(array: Array<String>): Bool {
        var var4: User;
        var var16: User;
        if (tool.HeadCheckHelper.checkUnlocked("GlitchyHead")) {
            return false;
        }
        if (pr.Game.ME == null) {
            var4 = null;
        } else {
            var4 = pr.Game.ME.user;
        }
        if (!var4.itemMeta.hasUnlockedItem("KingDefault")) {
            return false;
        }
        if (pr.Game.ME == null) {
            var16 = null;
        } else {
            var16 = pr.Game.ME.user;
        }
        var16.itemMeta.unlockItem("GlitchyHead");
        if (array != null) {
            array.push("GlitchyHead");
        }
        return true;
    }

}

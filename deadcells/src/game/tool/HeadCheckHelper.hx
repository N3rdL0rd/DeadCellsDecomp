// This file has been completely decompiled.
package tool;

class HeadCheckHelper {

    public static function checkUnlocked(itemKind: String): Bool {
        var var1: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        if (var1 == null) {
            return true;
        }
        var var10: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        return var10.itemMeta.hasUnlockedItem(itemKind);
    }

    public static function checkItemsUnlockedHeads(array: Array<String>): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("BlackHoleGreen")) {
            return false;
        }
        var var6: User;
        if (pr.Game.ME == null) {
            var6 = null;
        } else {
            var6 = pr.Game.ME.user;
        }
        var unlockedItemsCount: Int = var6.itemMeta.countUnlockedItems();
        var requiredCount: Null<Int> = (cast Data.item.byId.get("BlackHoleGreen") : Rows.ItemRow2).props.count;
        if (unlockedItemsCount < cast(requiredCount, Int)) {
            return false;
        }
        var var24: User;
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
        if (tool.HeadCheckHelper.checkUnlocked("BlackHoleBlue")) {
            return false;
        }
        var var4: Array<String> = ([] : Array<String>);
        var varItem: Rows.ItemRow2 = cast Data.item.byId.get("BlackHoleBlue");
        for (var16 in (cast varItem.commonProps.linkedItems : Array<{ var item: String; }>)) {
            var4.push(var16.item);
        }
        var allUpgradesArray: Array<String> = var4;
        for (upgradeItem in allUpgradesArray) {
            if (Cdb.itemHasTag(Data.item.byId.get(upgradeItem), Cdb.META_KEY)) {
                var var20: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
                if (!var20.itemMeta.hasPermanentItem(upgradeItem)) {
                    return false;
                }
            } else {
                var var47: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
                if (!var47.itemMeta.hasUnlockedItem(upgradeItem)) {
                    return false;
                }
            }
        }
        var var55: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var55.itemMeta.unlockItem("BlackHoleBlue");
        if (array != null) {
            array.push("BlackHoleBlue");
        }
        return true;
    }

    public static var guillainHeadFlagName: String = "meetAllGuillains";

    public static function checkGuillainMeetHeads(array: Array<String>): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("Guillain")) {
            return false;
        }
        var expectedFlag: Int = 63;
        var var6: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var story2: tool.StoryManager = var6.story;
        var headCheckHelperGuillainHeadFlagName: String = tool.HeadCheckHelper.guillainHeadFlagName;
        var guillainFlag: Null<Int> = (story2.counters.exists(headCheckHelperGuillainHeadFlagName) ? story2.counters.get(headCheckHelperGuillainHeadFlagName) : 0);
        if (guillainFlag != expectedFlag) {
            return false;
        }
        var var25: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var25.itemMeta.unlockItem("Guillain");
        if (array != null) {
            array.push("Guillain");
        }
        return true;
    }

    public static function checkPierHead(array: Array<String>): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("Pecheur")) {
            return false;
        }
        var var5: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var reachedBiomeCount: Int = var5.userStats.getReachedBiomeCount("BoatDock");
        var var16: User;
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
        if (tool.HeadCheckHelper.checkUnlocked("Flawless")) {
            return false;
        }
        var bossOrderArrayLength: Int = tool.HeadCheckHelper.bossOrderArray.length;
        for (i in 0...bossOrderArrayLength) {
            var var11: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
            var var33: String;
            var33 = tool.HeadCheckHelper.bossOrderArray[i];
            var var18: String;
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
            var var20: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
            var20.story.setBitFlag(tool.HeadCheckHelper.flawlessHeadFlagName, i, true);
        }
        var expectedFlag: Float = Math.pow(2.0, tool.HeadCheckHelper.bossOrderArray.length) - 1.0;
        var var106: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var story2: tool.StoryManager = var106.story;
        var headCheckHelperFlawlessHeadFlagName: String = tool.HeadCheckHelper.flawlessHeadFlagName;
        var flag: Null<Int> = (story2.counters.exists(headCheckHelperFlawlessHeadFlagName) ? story2.counters.get(headCheckHelperFlawlessHeadFlagName) : 0);
        var var26: Null<Float> = (flag != null ? (cast(flag, Int) : Float) : null);
        if (var26 != expectedFlag) {
            return false;
        }
        var var121: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var121.itemMeta.unlockItem("Flawless");
        if (array != null) {
            array.push("Flawless");
        }
        return true;
    }

    public static function checkAmount(count: Int, item: String): Bool {
        if (tool.HeadCheckHelper.checkUnlocked(item)) {
            return false;
        }
        var requiredCount: Null<Int> = (cast Data.item.byId.get(item) : Rows.ItemRow2).props.count;
        if (count < cast(requiredCount, Int)) {
            return false;
        }
        var var12: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var12.itemMeta.unlockItem(item);
        return true;
    }

    public static function unlockHead(head: String): Bool {
        if (tool.HeadCheckHelper.checkUnlocked(head)) {
            return false;
        }
        var var3: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var3.itemMeta.unlockItem(head);
        return true;
    }

    public static var blobbyGumHeadFlagName: String = "blobbyGumHeadCounter";

    public static function checkBlobbyGum(): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("BlobbyFlameGum")) {
            return false;
        }
        var data2: tool.GameData = pr.Game.ME.data;
        var headCheckHelperBlobbyGumHeadFlagName: String = tool.HeadCheckHelper.blobbyGumHeadFlagName;
        var nBitters: Null<Int>;
        nBitters = data2.gameFlags.exists(headCheckHelperBlobbyGumHeadFlagName) ? data2.gameFlags.get(headCheckHelperBlobbyGumHeadFlagName) : cast 0;
        var requiredCount: Null<Int> = (cast Data.item.byId.get("BlobbyFlameGum") : Rows.ItemRow2).props.count;
        if (cast(nBitters, Int) < cast(requiredCount, Int)) {
            return false;
        }
        var var18: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var18.itemMeta.unlockItem("BlobbyFlameGum");
        return true;
    }

    public static function checkTrueEnding(array: Array<String>): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("GlitchyHead")) {
            return false;
        }
        var var5: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var story2: tool.StoryManager = var5.story;
        var var8: Null<Int> = (story2.counters.exists("kickedBackByBerserk") ? story2.counters.get("kickedBackByBerserk") : 0);
        var var37: Bool;
        if (var8 != 1) {
            var var25: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
            var story3: tool.StoryManager = var25.story;
            var var33: Null<Int> = (story3.counters.exists("collectorKilled") ? story3.counters.get("collectorKilled") : 0);
            var37 = var33 != 1;
        } else {
            var37 = true;
        }
        if (var37) {
            return false;
        }
        var var41: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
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
        if (boss == "AmazonBrutal" || boss == "AmazonTactic" || boss == "AmazonSurvival") {
            return tool.HeadCheckHelper.checkServants();
        }
        var headKind: String = tool.HeadCheckHelper.getBossHead(boss);
        if (headKind == null || tool.HeadCheckHelper.checkUnlocked(headKind)) {
            return false;
        }
        var requiredKills: Null<Int> = (cast Data.item.byId.get(headKind) : Rows.ItemRow2).props.count;
        var var14: User;
        if (pr.Game.ME == null) {
            var14 = null;
        } else {
            var14 = pr.Game.ME.user;
        }
        var killCount: Int = var14.userStats.getKilledMobCount(boss);
        if (killCount < cast(requiredKills, Int)) {
            return false;
        }
        var var29: User;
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

    public static function checkAllBosses(array: Array<String>): Bool {
        var hasNewHead: Bool = false;
        var var3: Array<Rows.MobRow> = ([] : Array<Rows.MobRow>);
        for (var13 in (cast (cast (Data.mob.all)) : Array<Rows.MobRow>)) {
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
        var headKind: String = "ServantsMask";
        if (tool.HeadCheckHelper.checkUnlocked(headKind)) {
            return false;
        }
        var requiredKills: Null<Int> = (cast Data.item.byId.get(headKind) : Rows.ItemRow2).props.count;
        var var12: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var brutalKillCount: Int = var12.userStats.getKilledMobCount("AmazonBrutal");
        var var26: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var tacticKillCount: Int = var26.userStats.getKilledMobCount("AmazonTactic");
        var var33: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var survivalKillCount: Int = var33.userStats.getKilledMobCount("AmazonSurvival");
        var var17: Int = (brutalKillCount < tacticKillCount ? brutalKillCount : tacticKillCount);
        var minKillCount: Int = (var17 < survivalKillCount ? var17 : survivalKillCount);
        if (minKillCount < cast(requiredKills, Int)) {
            return false;
        }
        var var41: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var41.itemMeta.unlockItem(headKind);
        return true;
    }

    public static function checkBossCells(array: Array<String>): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("BossCellHead")) {
            return false;
        }
        var var4: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        if (!var4.itemMeta.hasPermanentItem("BossRune5")) {
            return false;
        }
        var var16: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var16.itemMeta.unlockItem("BossCellHead");
        if (array != null) {
            array.push("BossCellHead");
        }
        return true;
    }

    public static function checkGlitch(array: Array<String>): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("GlitchyHead")) {
            return false;
        }
        var var4: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        if (!var4.itemMeta.hasUnlockedItem("KingDefault")) {
            return false;
        }
        var var16: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var16.itemMeta.unlockItem("GlitchyHead");
        if (array != null) {
            array.push("GlitchyHead");
        }
        return true;
    }

}

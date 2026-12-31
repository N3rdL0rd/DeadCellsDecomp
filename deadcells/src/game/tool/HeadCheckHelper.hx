// This file has been completely decompiled.
package tool;

class HeadCheckHelper {
    public static function checkUnlocked(itemKind: String): Bool {
        var user: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        if (user == null) {
            return true;
        }
        var user2: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        return user2.itemMeta.hasUnlockedItem(itemKind);
    }

    public static function checkItemsUnlockedHeads(array: Array<String>): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("BlackHoleGreen")) {
            return false;
        }
        var user: User;
        if (pr.Game.ME == null) {
            user = null;
        } else {
            user = pr.Game.ME.user;
        }
        var unlockedItemsCount: Int = user.itemMeta.countUnlockedItems();
        var requiredCount: Null<Int> = (cast Data.item.byId.get("BlackHoleGreen") : Rows.ItemRow2).props.count;
        if (unlockedItemsCount < cast(requiredCount, Int)) {
            return false;
        }
        var user2: User;
        if (pr.Game.ME == null) {
            user2 = null;
        } else {
            user2 = pr.Game.ME.user;
        }
        user2.itemMeta.unlockItem("BlackHoleGreen");
        if (array != null) {
            array.push("BlackHoleGreen");
        }
        return true;
    }

    public static function checkMetaItemsUnlockedHeads(array: Array<String>): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("BlackHoleBlue")) {
            return false;
        }
        var allUpgradesArray2: Array<String> = ([] : Array<String>);
        var varItem: Rows.ItemRow2 = cast Data.item.byId.get("BlackHoleBlue");
        for (linkedItem in (cast varItem.commonProps.linkedItems : Array<{ var item: String; }>)) {
            allUpgradesArray2.push(linkedItem.item);
        }
        var allUpgradesArray: Array<String> = allUpgradesArray2;
        for (upgradeItem in allUpgradesArray) {
            if (Cdb.itemHasTag(Data.item.byId.get(upgradeItem), Cdb.META_KEY)) {
                var user: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
                if (!user.itemMeta.hasPermanentItem(upgradeItem)) {
                    return false;
                }
            } else {
                var user2: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
                if (!user2.itemMeta.hasUnlockedItem(upgradeItem)) {
                    return false;
                }
            }
        }
        var user3: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        user3.itemMeta.unlockItem("BlackHoleBlue");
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
        var user: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var story: tool.StoryManager = user.story;
        var headCheckHelperGuillainHeadFlagName: String = tool.HeadCheckHelper.guillainHeadFlagName;
        var guillainFlag: Null<Int> = (story.counters.exists(headCheckHelperGuillainHeadFlagName) ? story.counters.get(headCheckHelperGuillainHeadFlagName) : 0);
        if (guillainFlag != expectedFlag) {
            return false;
        }
        var user2: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        user2.itemMeta.unlockItem("Guillain");
        if (array != null) {
            array.push("Guillain");
        }
        return true;
    }

    public static function checkPierHead(array: Array<String>): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("Pecheur")) {
            return false;
        }
        var user: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var reachedBiomeCount: Int = user.userStats.getReachedBiomeCount("BoatDock");
        var user2: User;
        if (reachedBiomeCount > 0) {
            if (pr.Game.ME == null) {
                user2 = null;
            } else {
                user2 = pr.Game.ME.user;
            }
        } else {
            return false;
        }
        user2.itemMeta.unlockItem("Pecheur");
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
            var user: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
            var bossOrderArray: String;
            bossOrderArray = tool.HeadCheckHelper.bossOrderArray[i];
            var str: String;
            str = switch (bossOrderArray) {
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
            if (!user.itemMeta.hasRevealedItem(str)) {
                continue;
            }
            var user2: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
            user2.story.setBitFlag(tool.HeadCheckHelper.flawlessHeadFlagName, i, true);
        }
        var expectedFlag: Float = Math.pow(2.0, tool.HeadCheckHelper.bossOrderArray.length) - 1.0;
        var user3: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var story: tool.StoryManager = user3.story;
        var headCheckHelperFlawlessHeadFlagName: String = tool.HeadCheckHelper.flawlessHeadFlagName;
        var flag: Null<Int> = (story.counters.exists(headCheckHelperFlawlessHeadFlagName) ? story.counters.get(headCheckHelperFlawlessHeadFlagName) : 0);
        var flag2: Null<Float> = (flag != null ? (cast(flag, Int) : Float) : null);
        if (flag2 != expectedFlag) {
            return false;
        }
        var user4: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        user4.itemMeta.unlockItem("Flawless");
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
        var user: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        user.itemMeta.unlockItem(item);
        return true;
    }

    public static function unlockHead(head: String): Bool {
        if (tool.HeadCheckHelper.checkUnlocked(head)) {
            return false;
        }
        var user: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        user.itemMeta.unlockItem(head);
        return true;
    }

    public static var blobbyGumHeadFlagName: String = "blobbyGumHeadCounter";

    public static function checkBlobbyGum(): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("BlobbyFlameGum")) {
            return false;
        }
        var data: tool.GameData = pr.Game.ME.data;
        var headCheckHelperBlobbyGumHeadFlagName: String = tool.HeadCheckHelper.blobbyGumHeadFlagName;
        var nBitters: Null<Int>;
        nBitters = data.gameFlags.exists(headCheckHelperBlobbyGumHeadFlagName) ? data.gameFlags.get(headCheckHelperBlobbyGumHeadFlagName) : cast 0;
        var requiredCount: Null<Int> = (cast Data.item.byId.get("BlobbyFlameGum") : Rows.ItemRow2).props.count;
        if (cast(nBitters, Int) < cast(requiredCount, Int)) {
            return false;
        }
        var user: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        user.itemMeta.unlockItem("BlobbyFlameGum");
        return true;
    }

    public static function checkTrueEnding(array: Array<String>): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("GlitchyHead")) {
            return false;
        }
        var user: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var story2: tool.StoryManager = user.story;
        var counter: Null<Int> = (story2.counters.exists("kickedBackByBerserk") ? story2.counters.get("kickedBackByBerserk") : 0);
        var flag: Bool;
        if (counter != 1) {
            var user2: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
            var story3: tool.StoryManager = user2.story;
            var counter2: Null<Int> = (story3.counters.exists("collectorKilled") ? story3.counters.get("collectorKilled") : 0);
            flag = counter2 != 1;
        } else {
            flag = true;
        }
        if (flag) {
            return false;
        }
        var user3: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        user3.itemMeta.unlockItem("GlitchyHead");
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
        var user: User;
        if (pr.Game.ME == null) {
            user = null;
        } else {
            user = pr.Game.ME.user;
        }
        var killCount: Int = user.userStats.getKilledMobCount(boss);
        if (killCount < cast(requiredKills, Int)) {
            return false;
        }
        var user2: User;
        if (pr.Game.ME == null) {
            user2 = null;
        } else {
            user2 = pr.Game.ME.user;
        }
        user2.itemMeta.unlockItem(headKind);
        if (array != null) {
            array.push(headKind);
        }
        return true;
    }

    public static function checkAllBosses(array: Array<String>): Bool {
        var hasNewHead: Bool = false;
        var mobs: Array<Rows.MobRow> = ([] : Array<Rows.MobRow>);
        for (item in (cast (cast (Data.mob.all)) : Array<Rows.MobRow>)) {
            if (item.group == 5) {
                mobs.push(item);
            }
        }
        for (boss in mobs) {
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
        var user: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var brutalKillCount: Int = user.userStats.getKilledMobCount("AmazonBrutal");
        var user2: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var tacticKillCount: Int = user2.userStats.getKilledMobCount("AmazonTactic");
        var user3: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        var survivalKillCount: Int = user3.userStats.getKilledMobCount("AmazonSurvival");
        var brutalKillCount2: Int = (brutalKillCount < tacticKillCount ? brutalKillCount : tacticKillCount);
        var minKillCount: Int = (brutalKillCount2 < survivalKillCount ? brutalKillCount2 : survivalKillCount);
        if (minKillCount < cast(requiredKills, Int)) {
            return false;
        }
        var user4: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        user4.itemMeta.unlockItem(headKind);
        return true;
    }

    public static function checkBossCells(array: Array<String>): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("BossCellHead")) {
            return false;
        }
        var user: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        if (!user.itemMeta.hasPermanentItem("BossRune5")) {
            return false;
        }
        var user2: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        user2.itemMeta.unlockItem("BossCellHead");
        if (array != null) {
            array.push("BossCellHead");
        }
        return true;
    }

    public static function checkGlitch(array: Array<String>): Bool {
        if (tool.HeadCheckHelper.checkUnlocked("GlitchyHead")) {
            return false;
        }
        var user: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        if (!user.itemMeta.hasUnlockedItem("KingDefault")) {
            return false;
        }
        var user2: User = (pr.Game.ME == null ? null : pr.Game.ME.user);
        user2.itemMeta.unlockItem("GlitchyHead");
        if (array != null) {
            array.push("GlitchyHead");
        }
        return true;
    }
}

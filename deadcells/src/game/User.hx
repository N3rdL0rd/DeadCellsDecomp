// This file has been completely decompiled.
import achievements.EAchievement;
import libs.Process;
import steam.Api;

class User implements hxbit.Serializable {
    @:s public var flags: hxbit.EnumFlagsProxy<UserFlag>;
    @:s public var userId: Int;
    @:s public var deathMoney: Int;
    @:s public var deathCells: Int;
    @:s public var bossRuneActivated: Int;
    @:s public var tutorial: tool.Tutorial;
    @:s public var counters: haxe.ds.StringMap<Int>;
    @:s public var story: tool.StoryManager;
    @:s public var itemMeta: tool.ItemMetaManager;
    @:s public var userStats: UserStats;
    @:s public var activeMods: Array<haxe.Int64>;
    @:s public var heroSkin(default, set): String;

    @:extern inline function set_heroSkin(v: String): String {
        var heroSkin: String = v;
                if (v == null) {
                    heroSkin = "PrisonerDefault";
                }
                try {
                    var row: Data.Item = Data.item.byId.get(heroSkin);
                    if (row == null) {
                        heroSkin = "PrisonerDefault";
                    }
                } catch (var13:Dynamic) {
                    heroSkin = "PrisonerDefault";
                }
                                if (Data.item.byId.get(heroSkin).group != Data.Item_group.Skin) {
                    throw heroSkin + " is not a Skin ID !";
                }
        return this.heroSkin = heroSkin;
    }

    @:s public var localAchievements: Array<EAchievement>;
    public var game: pr.Game;
    public var mainGame: pr.Game;
    public var mainGameData: tool.GameData;
    @:s public var meta: Array<MetaProgress>;
    @:s public var metaItems: Array<String>;
    @:s public var npcs: Map<NpcId, Int>;
    @:s public var achievements: Array<Achievement_ID>;
    @:s public var deathItem: String;
    @:s public var heroHeadSkin(default, set): String;

    @:extern inline function set_heroHeadSkin(v: String): String {
        var heroHeadSkin: String = v;
                if (v == null) {
                    heroHeadSkin = "BaseFlame";
                }
                try {
                    var row: Data.Item = Data.item.byId.get(heroHeadSkin);
                    if (row == null) {
                        heroHeadSkin = "BaseFlame";
                    }
                } catch (var13:Dynamic) {
                    heroHeadSkin = "BaseFlame";
                }
                                if (Data.item.byId.get(heroHeadSkin).group != Data.Item_group.Head) {
                    throw heroHeadSkin + " is not a Skin ID !";
                }
        return this.heroHeadSkin = heroHeadSkin;
    }

    public var userSignals: tool.signals.UserSignals;
    @:s public var consecutiveCompletedRuns: Int;

    public function new() {
        this.userId = Std.random(99999);
        this.tutorial = new tool.Tutorial();
        this.deathMoney = 0;
        this.deathCells = 0;
        this.deathItem = null;
        this.story = new tool.StoryManager();
        this.itemMeta = new tool.ItemMetaManager(this);
        {
            var heroSkin: String = cast "PrisonerDefault";
            if (heroSkin == null) {
                heroSkin = "PrisonerDefault";
            }
            try {
                var item: Data.Item = Data.item.byId.get(heroSkin);
                if (item == null) {
                    heroSkin = "PrisonerDefault";
                }
            } catch (item:Dynamic) {
                heroSkin = "PrisonerDefault";
            }
            var group2: Int = Data.item.byId.get(heroSkin).group.toInt();
            if (group2 != 13) {
                throw heroSkin + " is not a Skin ID !";
            }
            @:bypassAccessor this.heroSkin = heroSkin;
        }
        this.flags = new hxbit.EnumFlagsProxy(0);
        this.userStats = new UserStats();
        this.consecutiveCompletedRuns = 0;
        this.localAchievements = ([] : Array<EAchievement>);
        this.bossRuneActivated = 0;
        {
            var heroHeadSkin: String = cast null;
            if (heroHeadSkin == null) {
                heroHeadSkin = "BaseFlame";
            }
            try {
                var item: Data.Item = Data.item.byId.get(heroHeadSkin);
                if (item == null) {
                    heroHeadSkin = "BaseFlame";
                }
            } catch (item:Dynamic) {
                heroHeadSkin = "BaseFlame";
            }
            var group3: Int = Data.item.byId.get(heroHeadSkin).group.toInt();
            if (group3 != 14) {
                throw heroHeadSkin + " is not a Skin ID !";
            }
            @:bypassAccessor this.heroHeadSkin = heroHeadSkin;
        }
        this.itemMeta.revealAllBaseItems();
        this.init();
    }

    public function getHeroSkinInfos(): Data.Skin {
        var varArr0_92 = Data.skin.all;
        var varI0_92: Int = 0;
        while (true) {
            if (varI0_92 >= varArr0_92.length) break;
            var s = varArr0_92[varI0_92++];
            if (s.group == Data.Skin_group.PlayableCharacters && s.itemId.toString() == this.heroSkin) {
                return s;
            }
        }
        throw "There is no Playable Characters skin data for " + this.heroSkin;
    }

    public function getHeroHeadSkinInfos(): Data.CustomHead {
        var varArr1_101 = Data.customHead.all;
        var varI1_101: Int = 0;
        while (true) {
            if (varI1_101 >= varArr1_101.length) break;
            var head = varArr1_101[varI1_101++];
            if (head.itemId.toString() == this.heroHeadSkin) {
                return head;
            }
        }
        throw "There is no head data for " + this.heroHeadSkin;
    }

    public function init(): Void {
        this.userSignals = new tool.signals.UserSignals();
        if (this.achievements != null && this.achievements.length > 0) {
            for (item in this.achievements) {
                this.localAchievements.push(Type.createEnum(EAchievement, Type.enumConstructor(item), null));
            }
        }
        var uniqueLocalAchievement: Array<EAchievement> = ([] : Array<EAchievement>);
        for (achievement in this.localAchievements) {
            if (uniqueLocalAchievement.indexOf(achievement, null) == -1) {
                uniqueLocalAchievement.push(achievement);
            }
        }
        var localAchievementsLength: Int = this.localAchievements.length;
        if (localAchievementsLength != uniqueLocalAchievement.length) {
            this.localAchievements = uniqueLocalAchievement.copy();
        }
        if (this.userStats != null && this.userStats.bossRushData == null) {
            this.userStats.bossRushData = new tool.bossRush.BossRushData();
        }
        if (this.userStats != null) {
            this.userStats.init();
        }
    }

    public function toString(): String {
        return 'User death=${this.deathMoney}g|${this.deathCells}c\n';
    }

    public function pickDeathMoney(): Int {
        var v: Int = this.deathMoney;
        this.deathMoney = 0;
        return v;
    }

    public function pickDeathCells(): Int {
        var v: Int = this.deathCells;
        this.deathCells = 0;
        return v;
    }

    public function pickDeathItem(): String {
        var v: String = this.deathItem;
        this.deathItem = null;
        return v;
    }

    public function getDailyRewards(): Array<String> {
        var out: Array<String> = ([] : Array<String>);
        var copy: Array<Data.DailyReward> = Data.dailyReward.all.toArrayCopy();
        var fn: (Data.DailyReward, Data.DailyReward) -> Int = (a, b) -> a.step - b.step;
        copy.sort(fn);
        for (dr in copy) {
            if (this.itemMeta.hasUnlockedItem(dr.itemId.toString()) || this.userStats.dailyRunWon + 1 < dr.step) {
                continue;
            }
            out.push(dr.itemId.toString());
        }
        return out;
    }

    public function getNextStepDailyReward(): Null<Int> {
        var copy: Array<Data.DailyReward> = Data.dailyReward.all.toArrayCopy();
        var fn: ((Dynamic, Dynamic) -> Int) = (var0: Data.DailyReward, var1: Data.DailyReward) -> var0.step - var1.step;
        copy.sort(fn);
        for (dr in copy) {
            if (this.itemMeta.hasRevealedItem(dr.itemId.toString())) {
                continue;
            }
            return dr.step;
        }
        return null;
    }

    public function howManyDaysBeforeDailyRun(): Null<Int> {
        var step: Null<Int> = this.getNextStepDailyReward();
        if (step == null) {
            return null;
        }
        return cast(step, Int) - this.userStats.dailyRunWon;
    }

    public function canPlayCustomGame(): Bool {
        return this.itemMeta.hasPermanentItem("CustomKey");
    }

    public function br_enableOne(): Void {
        this.bossRuneActivated++;
        var bossRuneActivated: Int = this.bossRuneActivated;
        if (bossRuneActivated >= Data.difficulty.all.length) {
            this.bossRuneActivated = Data.difficulty.all.length - 1;
        }
    }

    public function br_disableOne(): Void {
        this.bossRuneActivated--;
        if (this.bossRuneActivated < 0) {
            this.bossRuneActivated = 0;
        }
    }

    public function br_setActivated(v: Int): Void {
        this.bossRuneActivated = v;
        if (this.bossRuneActivated < 0) {
            this.bossRuneActivated = 0;
        }
        var bossRuneActivated: Int = this.bossRuneActivated;
        if (bossRuneActivated >= Data.difficulty.all.length) {
            this.bossRuneActivated = Data.difficulty.all.length - 1;
        }
    }

    public function br_hasAny(): Bool {
        for (i in this.itemMeta.permanentItems) {
            if (Cdb.itemHasTag(Data.item.byId.get(i), Cdb.BOSS_RUNE)) {
                return true;
            }
        }
        return false;
    }

    public function br_hasAnyActivated(): Bool {
        return this.br_numActivated() > 0;
    }

    public function br_numGot(): Int {
        var out: Int = 0;
        for (i in this.itemMeta.permanentItems) {
            if (Cdb.itemHasTag(Data.item.byId.get(i), Cdb.BOSS_RUNE)) {
                out++;
            }
        }
        return out;
    }

    public function br_numActivated(): Int {
        if (this.game != null && this.game.data.cgData != null && this.game.data.cgData.numBossCells >= 0) {
            return this.game.data.cgData.numBossCells;
        }
        if (this.game != null && this.game.isScoring()) {
            return 0;
        }
        return this.bossRuneActivated;
    }

    public function br_getDifficulty(): Int {
        return Data.difficulty.all[this.br_numActivated()].difficultyLevel;
    }

    public function br_getDifficultyData(): Data.Difficulty {
        return ((Data.difficulty.all))[this.br_numActivated()];
    }

    public function br_getGoldRatio(): Float {
        return Data.difficulty.all[this.br_numActivated()].goldRatio;
    }

    public function br_getBossExtraLife(): Float {
        return Data.difficulty.all[this.br_numActivated()].bossExtraLife;
    }

    public function br_getEliteExtraLife(): Float {
        return Data.difficulty.all[this.br_numActivated()].eliteExtraLife;
    }

    public function br_getMaxUpLevelForStartItems(): Int {
        return Data.difficulty.all[this.br_numActivated()].maxUpLevelForStartItems;
    }

    public function br_getExtraElites(): Int {
        return Data.difficulty.all[this.br_numActivated()].extraElitesPerLevel;
    }

    public function br_exitsLocked(): Bool {
        return Data.difficulty.all[this.br_numActivated()].exitsLocked && (cast 0) != 0.0;
    }

    public function br_getForgeCappedRatio(upLevel: Int): Float {
        var a: Array<Float> = Data.difficulty.all[this.br_numActivated()].forgeCaps;
        if (upLevel - 1 >= a.length) {
            return 0.0;
        }
        return a[upLevel - 1];
    }

    public function br_hasInfection(): Bool {
        if (this.game != null && this.game.hero != null && Std.is(this.game.hero, en.hero.Richter)) {
            return false;
        }
        var shouldHaveInfection: Bool = Data.difficulty.all[this.br_numActivated()].carriedInfection;
        if (this.game != null && this.game.data.cgData != null) {
            if (!shouldHaveInfection) {
                return this.game.data.cgData.hasInfectionForEasyDifficulties;
            }
            return this.game.data.cgData.hasInfection;
        }
        return shouldHaveInfection;
    }

    public function br_getExtraMobDensity(): Float {
        return Data.difficulty.all[this.br_numActivated()].extraMobDensity;
    }

    public function br_getExtraLootLevel(): Int {
        return Data.difficulty.all[this.br_numActivated()].extraLootLevel;
    }

    public function br_getCellMultiplier(): Int {
        return Data.difficulty.all[this.br_numActivated()].cellDropMultiplier;
    }

    public function br_getMaxLevelsWithCursedMobs(): Int {
        return Data.difficulty.all[this.br_numActivated()].levelsWithCursedMobsCap;
    }

    public function br_hasAggressiveMobs(): Bool {
        return Data.difficulty.all[this.br_numActivated()].aggressiveMobs;
    }

    public function br_healFountainLockLevel(): Int {
        if (this.game != null && this.game.data.cgData != null && this.game.data.cgData.unlockFountain) {
            return 0;
        }
        return Data.difficulty.all[this.br_numActivated()].fountainLockLevel;
    }

    public function br_hasDifficultyBonus(): Bool {
        return this.br_numActivated() >= 3;
    }

    public function br_minAmuletLevel(): Null<Int> {
        return Data.difficulty.all[this.br_numActivated()].minAmuletLevel;
    }

    public function getPokebombBlueprintFor(k: String, invBlueprints: Array<String>): String {
        var user = this;
        var inInvMap: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        for (k in invBlueprints) {
            inInvMap.set(k, true);
        }
        var inf = Data.mob.byId.get(k);
        var all: Array<Data.Mob_blueprints> = ([] : Array<Data.Mob_blueprints>);
        for (b in inf.blueprints.castArray()) {
            if (!user.itemMeta.hasUnlockedItem(b.itemId.toString()) && !user.itemMeta.hasRevealedItemOrInCollector(b.itemId.toString()) && !inInvMap.exists(b.itemId.toString()) && user.br_getDifficulty() >= b.minDifficulty && !tool.DLC.itemIsPressHidden(b.itemId.toString())) {
                all.push(b);
            }
        }
        if (all.length == 0) {
            return null;
        }
        all.sort((a: Data.Mob_blueprints, b: Data.Mob_blueprints) -> -Reflect.compare((a : Data.Mob_blueprints).rarity.chance, (b : Data.Mob_blueprints).rarity.chance));
        return all[0].itemId.toString();
    }

    public function listLootableMonstersOnDifficulty(diff: Int, invBlueprints: Array<String>): Array<String> {
        var out: Array<String> = ([] : Array<String>);
        var inInvMap: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        for (k in invBlueprints) {
            inInvMap.set(k, true);
        }
        var all = Data.mob.all;
        var i = 0;
        while (i < all.length) {
            var m = all[i++];
            var installMaskCacheDirty: Bool;
            if (m.blueprints.length > 0 && m.active && this.userStats.hasSeenMob(m.id.toString())) {
                var mDlc: String;
                mDlc = m.dlcId.toString();
                if (mDlc != null) {
                    var enumFromCdbId: tool.DLCId;
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(mDlc);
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
            } else {
                installMaskCacheDirty = false;
            }
            if (installMaskCacheDirty) {
                var bps = m.blueprints;
                var j = 0;
                while (j < bps.length) {
                    var b = bps[j++];
                    if (!this.itemMeta.hasUnlockedItem(b.itemId.toString()) && !this.itemMeta.hasRevealedItemOrInCollector(b.itemId.toString()) && !inInvMap.exists(b.itemId.toString()) && b.minDifficulty <= this.br_numActivated() && !tool.DLC.itemIsPressHidden(b.itemId.toString())) {
                        out.push(m.id.toString());
                    }
                }
            }
        }
        return out;
    }

    public function countUnlockedSkin(): Int {
        var skins: Array<Data.Skin> = ([] : Array<Data.Skin>);
        for (item in Data.skin.all.castArray()) {
            if (item.group == Data.Skin_group.PlayableCharacters && !ItemTools.hasTag(((item.item)), "NotRealItem")) {
                skins.push(item);
            }
        }
        var availableSkins: Array<Data.Skin> = skins;
        var count: Int = 0;
        for (s in availableSkins) {
            if (this.itemMeta.hasUnlockedItem(s.itemId.toString())) {
                count++;
            }
        }
        return count;
    }

    public function newGame(seed: Int, lvl: Data.Level, isTwitch: Bool, isCustom: Bool, mode: LaunchMode): Void {
        var str: String = 'New game with seed : $seed in level ${lvl.id.toString()}, twitch : ${Std.string(isTwitch)}, custom mode : ';
        var isCustom2: Dynamic = isCustom;
        var str2: String = str + Std.string(isCustom2);
        var str3: String = str2 + ", mode : ";
        var str4: String = str3 + Std.string(mode);
        var pos = {fileName: "src/User.hx", lineNumber: 510, className: "User", methodName: "newGame"};
        tool.log.LogUtils.logInformation(str4, pos);
        if (this.activeMods == null) {
            this.activeMods = ([] : Array<haxe.Int64>);
        }
        while (this.activeMods.pop() != null) {
        }
        tool.mod.ModManager.instance.retrieveActivatedModsIDs(cast this.activeMods);
        switch (mode) {
            case NewScoringGame:
                var userStats2: UserStats = this.userStats;
                userStats2.scoringRuns++;
            default:
                var flag: Bool;
                switch (mode) {
                    case NewTrainingGame(_):
                        flag = true;
                    default:
                        flag = false;
                }
                var flag2: Bool;
                if (!flag) {
                    var flag3: Bool;
                    switch (mode) {
                        case NewBossRushGame(_, _, _, _):
                            flag3 = true;
                        default:
                            flag3 = false;
                    }
                    flag2 = !flag3;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var userStats3: UserStats = this.userStats;
                    userStats3.set_runs(userStats3.runs + 1);
                }
        }
        if (this.heroSkin == "KingDefault" && !this.itemMeta.hasUnlockedItem("KingDefault")) {
            var heroSkin: String = "PrisonerDefault";
            if (heroSkin == null) {
                heroSkin = "PrisonerDefault";
            }
            try {
                var ctlSkin = Data.item.byId.get(heroSkin);
                if (ctlSkin == null) {
                    heroSkin = "PrisonerDefault";
                }
            } catch (isCustom2:Dynamic) {
                heroSkin = "PrisonerDefault";
            }
            var group: Int = Data.item.byId.get(heroSkin).group.toInt();
            if (group != 13) {
                throw heroSkin + " is not a Skin ID !";
            }
            @:bypassAccessor this.heroSkin = heroSkin;
        }
        var gdata: tool.GameData = new tool.GameData(this, seed, lvl, isTwitch, isCustom);
        var flag4: Bool;
        if (!mode.match(LaunchMode.NewScoringGame)) {
            var flag5: Bool;
            switch (mode) {
                case NewTrainingGame(_):
                    flag5 = true;
                default:
                    flag5 = false;
            }
            flag4 = !flag5;
        } else {
            flag4 = false;
        }
        var flag6: Bool;
        if (flag4) {
            var flag7: Bool;
            switch (mode) {
                case NewBossRushGame(_, _, _, _):
                    flag7 = true;
                default:
                    flag7 = false;
            }
            flag6 = !flag7;
        } else {
            flag6 = false;
        }
        if (flag6) {
            if (this.mainGame != null && this.mainGame.serverStats != null) {
                this.mainGame.updateServerStatsHistory();
                this.mainGame.serverStats.endKind = "Abandon";
                tool.ServerApi.sendStats(this, this.mainGame.serverStats);
            }
            var d: Null<Int> = null;
            if (this.mainGame != null) {
                if (this.mainGame.data.money > 0) {
                    d = this.mainGame.data.money;
                }
            } else {
                if (this.mainGameData != null && this.mainGameData.money > 0) {
                    d = this.mainGameData.money;
                }
            }
            if (d != null) {
                if (gdata.isCustom && gdata.cgData.numSaveMoney >= 0) {
                    var group: Int = this.itemMeta.getDeathMoneyRetrieval(gdata.cgData.numSaveMoney);
                    var group3: Int = cast(d, Int);
                    var group2: Int;
                    if (group < group3) {
                        group2 = group;
                    } else {
                        group2 = group3;
                    }
                    this.deathMoney = group2;
                } else {
                    var deathMoneyRetrieval: Int = this.itemMeta.getDeathMoneyRetrieval();
                    var deathMoneyRetrieval3: Int = cast(d, Int);
                    var deathMoneyRetrieval2: Int;
                    if (deathMoneyRetrieval < deathMoneyRetrieval3) {
                        deathMoneyRetrieval2 = deathMoneyRetrieval;
                    } else {
                        deathMoneyRetrieval2 = deathMoneyRetrieval3;
                    }
                    this.deathMoney = deathMoneyRetrieval2;
                }
            }
        }
        this.story.onNewGame(seed);
        var game: pr.Game = new pr.Game(this, gdata);
        switch (mode) {
            case NewBossRushGame(_, length, difficulty, customRoute):
                game.bossRush.init(length, difficulty, cast customRoute);
            default:
        }
        if (this.userStats != null && this.userStats.speedrunData != null) {
            var flag8: Bool;
            if (!mode.match(LaunchMode.NewScoringGame)) {
                switch (mode) {
                    case NewTrainingGame(_):
                        flag8 = true;
                    default:
                        flag8 = false;
                }
            } else {
                flag8 = true;
            }
            var newSubModeGame: Bool;
            if (!flag8) {
                switch (mode) {
                    case NewBossRushGame(_, _, _, _):
                        newSubModeGame = true;
                    default:
                        newSubModeGame = false;
                }
            } else {
                newSubModeGame = true;
            }
            this.userStats.speedrunData.newGame(newSubModeGame);
        }
        game.transitionToLevel();
    }

    public function endMainGame(): Void {
        if (this.mainGame == null) {
            this.mainGameData = null;
            return;
        }
        if (this.mainGame.data.money > 0) {
            if (this.mainGame.data.isCustom && this.mainGame.data.cgData != null && this.mainGame.data.cgData.numSaveMoney >= 0) {
                var retrieval: Int = this.itemMeta.getDeathMoneyRetrieval(this.mainGame.data.cgData.numSaveMoney);
                var m1: Int = this.mainGame.data.money;
                this.deathMoney = (retrieval < m1 ? retrieval : m1);
            } else {
                var retrieval2: Int = this.itemMeta.getDeathMoneyRetrieval();
                var m2: Int = this.mainGame.data.money;
                this.deathMoney = (retrieval2 < m2 ? retrieval2 : m2);
            }
        }
        if (this.userStats != null && this.userStats.speedrunData != null) {
            this.userStats.speedrunData.newGame();
        }
        this.mainGame = null;
        this.mainGameData = null;
    }

    public function prepareSave(): Bool {
        if (this.mainGame != null && this.mainGame == this.game && !this.mainGame.prepareSave()) {
            return false;
        }
        if (!this.tutorial.prepareSave()) {
            return false;
        }
        var hash: String = Cdb.getCdbHashAtRuntime();
        if (!this.userStats.invalidCdb && hash != "eab97bde2ab12e22be5c09c8ee7a91d7edd15eb01a800ce345973f62bac582ba") {
            this.userStats.invalidCdb = true;
        }
        return true;
    }

    public function onReload(): Void {
    this.init();
    if (this.meta != null) {
        for (e in this.meta) {
            if (Math.isNaN(e.metaLevel)) {
                e.metaLevel = 0;
            }
            if (e.done && e.metaLevel == 0) {
                e.metaLevel = 1;
            }
            if (e.metaLevel >= 1) {
                e.unlocked = true;
            }
            if (e.unlocked && e.metaLevel < 1) {
                e.metaLevel = 1;
            }
            if (!e.unlocked && e.n > 0 && e.investedCells == 0) {
                var eN: Int = e.n;
                var cellCost: Int;
                if (!e.unlocked) {
                    cellCost = Data.item.byId.get(e.itemId).cellCost;
                } else {
                    cellCost = 999;
                }
                var prevCellCost: Int = cellCost - 1;
                var investedCells: Int;
                if (prevCellCost < eN) {
                    investedCells = prevCellCost;
                } else {
                    investedCells = eN;
                }
                e.investedCells = investedCells;
                e.n = 0;
            }
        }
    }
    if (this.heroSkin == null) {
        var heroSkin: String = "PrisonerDefault";
        if (heroSkin == null) {
            heroSkin = "PrisonerDefault";
        }
        try {
            if (Data.item.byId.get(heroSkin) == null) {
                heroSkin = "PrisonerDefault";
            }
        } catch (var7: Dynamic) {
            heroSkin = "PrisonerDefault";
        }
        var group: Int = Data.item.byId.get(heroSkin).group.toInt();
        if (group != 13) {
            throw heroSkin + " is not a Skin ID !";
        }
        @:bypassAccessor this.heroSkin = heroSkin;
    }
    if (this.story == null) {
        this.story = new tool.StoryManager();
        var k: { function hasNext(): Bool; function next(): String; } = this.counters.keys();
        while (k.hasNext()) {
            var k: String = k.next();
            this.story.counters.set(k, cast(this.counters.get(k), Int));
        }
        var k2: { function hasNext(): Bool; function next(): NpcId; } = this.npcs.keys();
        while (k2.hasNext()) {
            var k2: NpcId = k2.next();
            this.story.npcProgresses.set(k2, cast(this.npcs.get(k2), Int));
        }
    }
    this.story.onReload();
    if (this.itemMeta == null) {
        this.itemMeta = new tool.ItemMetaManager(this);
        this.itemMeta.onReload();
        this.itemMeta.importOldUser(this);
    } else {
        if (this.itemMeta._user == null) {
            this.itemMeta._user = this;
        }
        this.itemMeta.onReload();
    }
    if (this.bossRuneActivated >= Data.difficulty.all.length) {
        this.bossRuneActivated = Data.difficulty.all.length - 1;
    }
    if (this.userStats == null) {
        this.userStats = new UserStats();
    }
    if (this.mainGameData != null) {
        this.mainGameData.onReload();
    }
    this.itemMeta.revealAllBaseItems();
    this.itemMeta.cleanDuplicatedItemProgress();
    this.tutorial.onReload();
}

    public function hasMainGame(): Bool {
        return this.mainGame != null || this.mainGameData != null;
    }

    public function activateMainGame(): Void {
        var game: pr.Game;
        if (this.game != null) {
            throw "game is not disposed";
        }
        if (this.mainGame != null) {
            this.game = this.mainGame;
            Process.ROOTS.push(this.game);
            this.game.onReload();
        } else {
            if (this.mainGameData != null) {
                var gd: tool.GameData;
                gd = this.mainGameData;
                gd.sUser = null;
                game = new pr.Game(this, gd);
                game.transitionToLevel();
            } else {
                throw "No data available";
            }
        }
    }

    public function global_incNpcProgress(npcId: NpcId): Void {
        this.story.incNpcProgress(npcId);
        if (this.game != this.mainGame && this.mainGameData != null && this.mainGameData.sUser != null) {
            this.mainGameData.sUser.story.incNpcProgress(npcId);
        }
    }
}

class MetaProgress implements hxbit.Serializable {
    @:s public var itemId: String;
    @:s public var investedCells: Int;
    @:s public var isNew: Bool;
    @:s public var unlocked: Bool;
    @:s public var upgradeLevel: Null<Int>;
    @:s public var n: Int;
    @:s public var done: Bool;
    @:s public var metaLevel: Int;

    public function new(i: String) {
        this.itemId = i;
        this.n = 0;
        this.investedCells = 0;
        this.metaLevel = 0;
        this.upgradeLevel = 0;
        this.unlocked = false;
        this.isNew = false;
    }
}

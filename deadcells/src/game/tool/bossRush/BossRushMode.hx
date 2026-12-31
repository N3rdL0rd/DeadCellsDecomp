// This file has been completely decompiled.
package tool.bossRush;

import ui.HUD;
import libs.Rand;
import steam.Api;
import ui.hud.LifeBarColorMode;

class BossRushMode {
    public static var LAST_STAGE: Int = 2;

    public var game: pr.Game;
    public var currentBossArray: Array<en.interfaces.BossRushEntity>;
    public var currentStageBosses: Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }>;
    public var currentBossRushData: { var bossData: Rows.BossRushBossesRow; var state: Int; };
    public var nextBossRushData: { var bossData: Rows.BossRushBossesRow; var state: Int; };
    public var length: tool.bossRush.BossRushModeLength;
    public var rseed: Rand;
    public var endLoots: Array<LootType>;
    public var flawless: Bool;
    public var currentStage: Int;
    public var mainTier: String;
    public var difficulty: tool.bossRush.BossRushModeDifficulty;
    public var disabledItems: Array<String>;
    public var customRoute: Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; var tier: Int; }>;
    public var skippedStage: Int;

    public function new(_game: pr.Game) {
        this.skippedStage = 0;
        this.disabledItems = ([] : Array<String>);
        this.flawless = true;
        this.game = _game;
        this.currentStage = 0;
        this.currentBossArray = ([] : Array<en.interfaces.BossRushEntity>);
        this.currentStageBosses = null;
        this.endLoots = ([] : Array<LootType>);
        this.length = tool.bossRush.BossRushModeLength.Short;
        this.difficulty = tool.bossRush.BossRushModeDifficulty.Simple;
        this.rseed = new Rand(this.game.data.gameSeed);
        tool.log.LogUtils.logInformation("New BossRushMode", cast { fileName: "src/tool/bossRush/BossRushMode.hx", lineNumber: 74, className: "tool.bossRush.BossRushMode", methodName: "new" });
    }

    public static function getBossLifePrctModifier(): Float {
        var bc: Int = pr.Game.ME.user.br_numActivated();
        switch (bc) {
            case 0, 1:
            case 2:
                return 0.95;
            case 3:
                return 0.9;
            case 4:
                return 0.85;
            case 5:
                return 0.8;
            default:
                return 1.0;
        }
        return 1.0;
    }

    public function get_isCustomRoute(): Bool {
        return this.customRoute != null;
    }

    public function get_isActualBossModified(): Bool {
        if (this.difficulty != tool.bossRush.BossRushModeDifficulty.Hard) {
            return this.currentBossRushData != null && this.currentBossRushData.state == 2;
        }
        return true;
    }

    public function init(length: tool.bossRush.BossRushModeLength, difficulty: tool.bossRush.BossRushModeDifficulty, customRoute: Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; var tier: Int; }>): Void {
        this.length = length;
        this.difficulty = difficulty;
        this.customRoute = customRoute;
        if (this.get_isActualBossModified()) {
            HUD.ME.bossLifebar.setColorMode(LifeBarColorMode.ModifiedBoss);
        } else {
            HUD.ME.bossLifebar.setColorMode(LifeBarColorMode.Boss);
        }
        this.initDisabledItems();
    }

    public function initDisabledItems(): Void {
        this.disabledItems = ([] : Array<String>);
        this.disabledItems.push("P_Wishes");
        this.disabledItems.push("GiantKiller");
        this.disabledItems.push("CollectorSpin");
        this.disabledItems.push("P_Food");
        this.disabledItems.push("P_Curse");
        this.disabledItems.push("P_U28_PerkGoldPerDamage");
        this.disabledItems.push("P_U28_PerkGoldSpeed");
        this.disabledItems.push("P_EasierCurse");
    }

    public function isItemDisabled(i: String): Bool {
        var n: Int = -1;
        var n2: Int = -1;
        for (disabledItem in this.disabledItems) {
            n2++;
            if (disabledItem == i) {
                n = n2;
                break;
            }
        }
        return n >= 0;
    }

    public function incrementStage(): Void {
        this.currentStage++;
        this.currentStageBosses = null;
        this.currentBossRushData = null;
        this.game.data.perkResetCount = 0;
        if (this.isOver()) {
            Main.ME.writeSave();
        }
        tool.log.LogUtils.logDebug("Increment boss rush stage", cast { fileName: "src/tool/bossRush/BossRushMode.hx", lineNumber: 117, className: "tool.bossRush.BossRushMode", methodName: "incrementStage" });
    }

    public function registerBoss(mob: en.interfaces.BossRushEntity): Void {
        this.currentBossArray.push(mob);
        if (this.get_isActualBossModified()) {
            mob.applyBossRushModifier(this.currentBossRushData.bossData.props);
            HUD.ME.bossLifebar.setColorMode(LifeBarColorMode.ModifiedBoss);
        } else {
            HUD.ME.bossLifebar.setColorMode(LifeBarColorMode.Boss);
        }
    }

    public function bossHitHero(): Bool {
        this.flawless = false;
        return false;
    }

    public function getLength(): tool.bossRush.BossRushModeLength {
        return this.length;
    }

    public function getDifficulty(): tool.bossRush.BossRushModeDifficulty {
        return this.difficulty;
    }

    public function onBossDeath(boss: en.interfaces.BossRushEntity, canBeLastBoss: Bool = true): Void {
        tool.log.LogUtils.logInformation("Boss " + boss.type + " died", cast { fileName: "src/tool/bossRush/BossRushMode.hx", lineNumber: 155, className: "tool.bossRush.BossRushMode", methodName: "onBossDeath" });
        if (!this.hasBossRemaining(boss) && canBeLastBoss) {
            tool.log.LogUtils.logInformation("All bosses dead, open doors", cast { fileName: "src/tool/bossRush/BossRushMode.hx", lineNumber: 158, className: "tool.bossRush.BossRushMode", methodName: "onBossDeath" });
            this.currentBossRushData = this.nextBossRushData;
            for (door in (cast pr.Level.inlineL41(this.game.curLevel.entitiesByClass, 59846) : Array<en.inter.zdoor.TeleportZDoor>)) {
                door.visible = true;
            }
            for (door1 in (cast pr.Level.inlineL41(this.game.curLevel.entitiesByClass, 32011) : Array<en.inter.exit.TeleportExit>)) {
                if (door1.destLevel != null) {
                    door1.visible = true;
                }
            }
            if (this.isLastBossOfStage()) {
                tool.log.LogUtils.logInformation("Stage completed, increment stage", cast { fileName: "src/tool/bossRush/BossRushMode.hx", lineNumber: 172, className: "tool.bossRush.BossRushMode", methodName: "onBossDeath" });
                this.incrementStage();
                var currentBossArray: Array<en.interfaces.BossRushEntity>;
                currentBossArray = cast this.currentBossArray;
                currentBossArray.splice(0, currentBossArray.length);
            }
        }
        var mob: en.Mob = (cast boss : en.Mob);
        if (mob != null && this.customRoute == null) {
            this.extractLootsFromMob(mob);
        }
    }

    public function extractLootsFromMob(mob: en.Mob): Void {
        var isLastBoss: Bool = this.isOver();
        var i: Int = 0;
        var loot: LootType;
        while (i < mob.loots.length) {
            loot = mob.loots[i];
            var doDrop: Bool;
            doDrop = false;
            var keep: Bool = false;
            var flag: Bool;
            switch (loot) {
                case MoneyGold(_):
                    flag = true;
                case MoneyGem(_):
                    flag = true;
                case InvItem(_):
                    flag = true;
                default:
                    flag = false;
            }
            if (flag) {
                doDrop = !isLastBoss;
            } else {
                switch (loot) {
                    case GenericCell:
                        keep = true;
                        doDrop = isLastBoss;
                    default:
                }
            }
            if (doDrop) {
                i++;
            } else {
                if (keep) {
                    this.endLoots.push(loot);
                }
                mob.loots.splice(i, 1);
            }
        }
        if (isLastBoss) {
            for (loot in this.endLoots) {
                mob.addToLoot(loot);
            }
        }
    }

    public function isLastBossOfStage(): Bool {
        for (m in this.currentBossArray) {
            if (this.nextBossRushData.bossData.boss == m.type) {
                return true;
            }
        }
        return false;
    }

    public function hasBossRemaining(ignoreBoss: en.interfaces.BossRushEntity): Bool {
        if (this.currentBossArray == null || this.currentBossArray.length == 0) {
            return false;
        }
        var currentBossArray: Array<en.interfaces.BossRushEntity> = cast this.currentBossArray;
        for (m in currentBossArray) {
            if (m != null && m != ignoreBoss && m.isAlive()) {
                return true;
            }
        }
        return false;
    }

    public function isOver(): Bool {
        if (this.currentStage >= 0 && tool.bossRush.BossRushMode.LAST_STAGE >= this.currentStage) {
            return this.get_isCustomRoute() && this.customRoute.length <= 0 && (this.currentStageBosses == null || this.currentStageBosses.length == 0) && this.currentStage > 0;
        }
        return true;
    }

    public function getCdbStageData(stage: Null<Int>): Rows.LevelRow3 {
        if (stage == null) {
            stage = this.currentStage;
        }
        var stages: Array<Rows.LevelRow3> = cast Data.bossRush.all;
        var index:Int = stage;
        if (index >= stages.length) {
            throw "BossRush unexpected stage " + stage;
        }
        return stages[index];
    }

    public function getAvailableBosses(): Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }> {
        var length: Int;
        var list: Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; var tier: Int; }>;
        var result: Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }>;
        if (this.isOver()) {
            return ([] : Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }>);
        }
        var array: Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }> = ([] : Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }>);
        var data: Rows.LevelRow3 = this.getCdbStageData(null);
        var i: Int;
        if (this.get_isCustomRoute()) {
            if (this.customRoute.length > 0) {
                var currentTierBosses: Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; var tier: Int; }> = ([] : Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; var tier: Int; }>);
                for (i in this.skippedStage + this.currentStage...(cast Data.bossRush.all : Array<{ var id: String; }>).length) {
                    list = ([] : Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; var tier: Int; }>);
                    for (item in this.customRoute) {
                        if (item.tier == i) {
                            list.push(item);
                        }
                    }
                    currentTierBosses = list;
                    if (currentTierBosses.length > 0) {
                        break;
                    }
                    this.skippedStage++;
                }
                if (currentTierBosses.length <= 0) {
                    array = ([] : Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }>);
                } else {
                    for (dat in currentTierBosses) {
                        array.push({ state: dat.state, bossData: dat.bossData });
                        this.customRoute.remove(dat);
                    }
                }
            } else {
                array = ([] : Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }>);
            }
        } else {
            var ctlBosses = (cast data.bosses : Array<Rows.BossRushBossesRow>);
            var ctlI = 0;
            while (ctlI < ctlBosses.length) {
                var ctlPos = ctlI++;
                var b = ctlBosses[ctlPos];
                array.push({ state: 1, bossData: b });
            }
        }
        if (array == null || array.length == 0) {
            return ([] : Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }>);
        }
        var list2: Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }> = ([] : Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }>);
        var array2: Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }> = array;
        var ctlIdx = 0;
        var ctlFilter = array;
        while (ctlIdx < ctlFilter.length) {
            var ctlFilter2 = ctlFilter[ctlIdx];
            ctlIdx++;
            var dlc2: String = (ctlFilter2.bossData : Data.BossRush_bosses).boss.dlc;
            var installMaskCacheDirty: Bool;
            if (dlc2 != null) {
                var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlc2);
                installMaskCacheDirty = tool.DLC.installMaskCacheDirty;
                if (installMaskCacheDirty) {
                    var installMask: Int = 0;
                    var n: Int = 1;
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
                var dlc3: String = (ctlFilter2.bossData : Data.BossRush_bosses).level.dlc;
                if (dlc3 != null) {
                    var enumFromCdbId2: tool.DLCId = tool.DLC.getEnumFromCdbId(dlc3);
                    installMaskCacheDirty2 = tool.DLC.installMaskCacheDirty;
                    if (installMaskCacheDirty2) {
                        var installMask2: Int = 0;
                        var n2: Int = 1;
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
            if (installMaskCacheDirty2 && (this : tool.bossRush.BossRushMode).game.user.userStats.getReachedBiomeCount(ctlFilter2.bossData.level) > 0) {
                list2.push(ctlFilter2);
            }
        }
        array = list2;
        if (array.length == 0 || (this.length != tool.bossRush.BossRushModeLength.Short && array.length < data.longModeLength)) {
            tool.log.LogUtils.logError("No available bosses at stage " + this.currentStage, cast { fileName: "src/tool/bossRush/BossRushMode.hx", lineNumber: 306, className: "tool.bossRush.BossRushMode", methodName: "getAvailableBosses" });
            return ([] : Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }>);
        }
        result = ([] : Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; }>);
        if (this.get_isCustomRoute()) {
            result = list2;
        } else {
            if (this.length == tool.bossRush.BossRushModeLength.Short) {
                result.push(this.rseed.arrayPick((cast list2 : Array<Dynamic>)));
            } else {
                if (this.length == tool.bossRush.BossRushModeLength.Long) {
                    for (i in 0...data.longModeLength) {
                        result.push(this.rseed.arraySplice((cast array : Array<Dynamic>)));
                    }
                }
            }
        }
        tool.log.LogUtils.logInformation("Generated boss array : " + result.join(", "), cast { fileName: "src/tool/bossRush/BossRushMode.hx", lineNumber: 321, className: "tool.bossRush.BossRushMode", methodName: "getAvailableBosses" });
        return result;
    }

    public function getNextLevelId(): String {
        if (this.currentStageBosses == null) {
            this.currentStageBosses = this.getAvailableBosses();
        }
        if (this.currentStageBosses.length == 0) {
            return "BossRushHUB";
        }
        if (!this.get_isCustomRoute()) {
            this.nextBossRushData = this.rseed.arraySplice((cast this.currentStageBosses : Array<Dynamic>));
        } else {
            this.nextBossRushData = this.currentStageBosses.shift();
        }
        if (this.currentBossRushData == null) {
            this.currentBossRushData = this.nextBossRushData;
        }
        if (this.nextBossRushData == null) {
            tool.log.LogUtils.logError("Not suitable boss found.", cast { fileName: "src/tool/bossRush/BossRushMode.hx", lineNumber: 345, className: "tool.bossRush.BossRushMode", methodName: "getNextLevelId" });
            return "BossRushHUB";
        }
        return this.nextBossRushData.bossData.level;
    }

    public function getEstimatedScrollUpsAtStage(stage: Int): Int {
        var user: User = pr.Game.ME.user;
        var mobTier: Int = switch (stage) {
            case 0: Cdb.getMobTier("Bridge", 0);
            case 1: Cdb.getMobTier("TopClockTower", 0);
            case 2: Cdb.getMobTier("Throne", 0);
            case 3: Cdb.getMobTier("Astrolab", 0);
            default: 0;
        }
        var estimate = (mobTier : Float) * user.br_getDifficultyData().approxUpMobTierRatio;
        return Std.int(estimate > 0.0 ? estimate + 0.5 : estimate < 0.0 ? estimate - 0.5 : 0.0);
    }

    public function getScrollRepartition(): haxe.Constraints.IMap<Dynamic, Dynamic> {
        var currentRepartition: haxe.Constraints.IMap<String, Int> = new haxe.ds.StringMap<Int>();
        var countBrutalityUp: Int = this.game.hero.inventory.countBrutalityUp(false);
        currentRepartition.set("Brutality", countBrutalityUp);
        var countTactic: Int = this.game.hero.inventory.countTacticUp(false);
        currentRepartition.set("Tactic", countTactic);
        var countSurvival: Int = this.game.hero.inventory.countSurvivalUp(false);
        currentRepartition.set("Survival", countSurvival);
        var currentStage: Int = this.currentStage;
        var skippedStage: Int;
        skippedStage = (this.get_isCustomRoute() ? this.skippedStage : 0);
        var targetTotalScrolls: Int = this.getEstimatedScrollUpsAtStage(currentStage + skippedStage);
        var mainTierRatio: Float = 0.75;
        if (this.mainTier == null) {
            this.mainTier = this.game.hero.inventory.getMainTier(false);
        }
        var allTiers: Array<String> = ["Brutality", "Tactic", "Survival"];
        var sideTiers: Array<String> = cast allTiers.copy();
        sideTiers.remove(this.mainTier);
        var targetRepartition: haxe.Constraints.IMap<String, Int> = new haxe.ds.StringMap<Int>();
        var mainTier2: String = this.mainTier;
        var value: Float = targetTotalScrolls * mainTierRatio;
        var n: Int;
        if (value > 0.0) {
            var n2: Int = Std.int(value + 0.5);
            n = (n2 < value ? n2 + 1 : n2);
        } else {
            if (value < 0.0) {
                var n3: Int;
                n3 = Std.int(value - 0.5);
                n = (n3 < value ? n3 + 1 : n3);
            } else {
                n = 0;
            }
        }
        targetRepartition.set(mainTier2, n);
        var sideTierValue: Int = targetTotalScrolls - targetRepartition.get(this.mainTier);
        if (sideTierValue % 2 != 0) {
            sideTierValue--;
            var mainTier3: String = this.mainTier;
            var n4: Int = targetRepartition.get(mainTier3) + 1;
            targetRepartition.set(mainTier3, n4);
        }
        for (tier in sideTiers) {
            var half: Int = sideTierValue >> 1;
            targetRepartition.set(tier, half);
        }
        var diffRepartition: haxe.Constraints.IMap<String, Int> = new haxe.ds.StringMap<Int>();
        for (tier in allTiers) {
            var n5: Int;
            n5 = targetRepartition.get(tier) - currentRepartition.get(tier);
            var diff: Int = (n5 < 0 ? 0 : n5);
            diffRepartition.set(tier, diff);
        }
        return cast diffRepartition;
    }

    public function onUpgradePick(item: tool.InventItem): Void {
        if (this.mainTier == null) {
            return;
        }
        var tierUpgradeDoor: en.inter.door.TriggeredDoor = this.getTierDoor();
        if (tierUpgradeDoor != null) {
            tierUpgradeDoor.open(1, null, null);
        }
        var randomWeaponSpawners: Array<en.inter.RandomWeaponSpawner> = pr.Level.inlineL41(this.game.curLevel.entitiesByClass, 63211);
        if (randomWeaponSpawners != null) {
            var fic: haxe.ds.IntMap<Int> = pr.Game.ME.user.itemMeta.forgeInvestedCells;
            var qualityProbabilities: Array<Float> = ([] : Array<Float>);
            qualityProbabilities.push(fic.get(1) / pr.Game.ME.user.itemMeta.f_getMaxCells(1));
            qualityProbabilities.push(fic.get(2) / pr.Game.ME.user.itemMeta.f_getMaxCells(2));
            qualityProbabilities.push(fic.get(3) / pr.Game.ME.user.itemMeta.f_getMaxCells(3));
            for (rws in randomWeaponSpawners) {
                rws.setTier(this.mainTier.toLowerCase());
                rws.setQualityProbabilities(qualityProbabilities);
            }
        }
    }

    public function canGenerateArmory(): Bool {
        return this.mainTier != null;
    }

    public function getTierDoor(): en.inter.door.TriggeredDoor {
        var bossDoors: Array<en.inter.door.TriggeredDoor> = pr.Level.inlineL41(this.game.curLevel.entitiesByClass, 64804);
        if (bossDoors == null || bossDoors.length == 0) {
            return null;
        }
        return bossDoors[0];
    }

    public function onLevelActivated(): Void {
        if (this.game.hero != null) {
            this.game.hero.interruptHeroSkills();
            this.game.hero.reduceAllActiveCooldowns(99999.0);
            var inventItems: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
            for (item2 in this.game.hero.inventory.items) {
                if (item2._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind: tool.InventItemKind;
                    kind = item2.kind;
                    var enumParam: String;
                    switch (kind) {
                        case Weapon(enumParam78):
                            enumParam = enumParam78;
                        case Active(enumParam79):
                            enumParam = enumParam79;
                        case Talisman(enumParam80):
                            enumParam = enumParam80;
                        case BagItem(enumParam81):
                            enumParam = enumParam81;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam82):
                            enumParam = enumParam82;
                        case PreciousLoot(enumParam83):
                            enumParam = enumParam83;
                        case Meta(enumParam84):
                            enumParam = enumParam84;
                        case Perk(enumParam85):
                            enumParam = enumParam85;
                        case Skin(enumParam86):
                            enumParam = enumParam86;
                        case Head(enumParam87):
                            enumParam = enumParam87;
                        case Aspect(enumParam88):
                            enumParam = enumParam88;
                        case BossRushStatueUnlock(enumParam89):
                            enumParam = enumParam89;
                    }
                    item2._itemData = dataItem.byId.get(enumParam);
                }
                if (item2._itemData.group == 12) {
                    inventItems.push(item2);
                }
            }
            var perks: Array<tool.InventItem> = inventItems;
            for (item in perks) {
                if (this.game.hero.hasPerkCooldownFor(item, null)) {
                    this.game.hero.setPerkCooldownS(item, null, 0.0);
                }
            }
        }
        for (rws in (cast pr.Level.inlineL41(this.game.curLevel.entitiesByClass, 63211) : Array<en.inter.RandomWeaponSpawner>)) {
            rws.allowSameItemKind = false;
        }
    }

    public function onLevelStructEnd(shouldHaveInterBoss: Bool): Void {
        if (shouldHaveInterBoss) {
            this.game.data.maxKillCount = 0;
        }
    }

    public function getItemLevel(): Int {
        var stage = this.currentStage + this.skippedStage;
        var lastStage = LAST_STAGE;
        var index:Int = stage < 0 ? 0 : lastStage < stage ? lastStage : stage;
        var cdbData = this.getCdbStageData(index);
        return cdbData.baseLootLevel + this.game.user.br_getExtraLootLevel();
    }

    public function shouldPerkResetBeFree(): Bool {
        return this.game.data.perkResetCount <= 0 || this.currentStage <= 0;
    }

    public function shouldHaveLegMultiTreasure(): Bool {
        return this.difficulty == tool.bossRush.BossRushModeDifficulty.Hard && this.currentStage > 0 && this.game.data.maxKillCount >= 0;
    }

    public function shouldHaveZDoorAfterBoss(): Bool {
        return (this.length == tool.bossRush.BossRushModeLength.Long || this.get_isCustomRoute()) && this.currentStageBosses.length > 0;
    }

    public function getRewardLoots(): Array<tool.InventItem> {
        return ([] : Array<tool.InventItem>);
    }
}

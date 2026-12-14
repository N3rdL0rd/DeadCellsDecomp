// This file has been completely decompiled.
package tool.bossRush;

import ui.HUD;
import libs.Rand;
import steam.Api;
import ui.hud.LifeBarColorMode;

class BossRushMode {
    public static var LAST_STAGE: Int = 2;

    public var game: pr.Game;
    public var currentBossArray: Array<{ var type: String; function isAlive(): Bool; function applyBossRushModifier(a0: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void; }>;
    public var currentStageBosses: Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }>;
    public var currentBossRushData: { var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; };
    public var nextBossRushData: { var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; };
    public var length: tool.bossRush.BossRushModeLength;
    public var rseed: Rand;
    public var endLoots: Array<LootType>;
    public var flawless: Bool;
    public var currentStage: Int;
    public var mainTier: String;
    public var difficulty: tool.bossRush.BossRushModeDifficulty;
    public var disabledItems: Array<String>;
    public var customRoute: Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; var tier: Int; }>;
    public var skippedStage: Int;

    public function new(_game: pr.Game) {
        this.skippedStage = 0;
        this.disabledItems = ([] : Array<String>);
        this.flawless = true;
        this.game = _game;
        this.currentStage = 0;
        this.currentBossArray = ([] : Array<{ var type: String; function isAlive(): Bool; function applyBossRushModifier(a0: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void; }>);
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

    public function init(length: tool.bossRush.BossRushModeLength, difficulty: tool.bossRush.BossRushModeDifficulty, customRoute: Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; var tier: Int; }>): Void {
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
        var var3: Int = -1;
        var var4: Int = -1;
        for (var8 in this.disabledItems) {
            var4++;
            if (var8 == i) {
                var3 = var4;
                break;
            }
        }
        return var3 >= 0;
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
        var currentBossArray2: Array<{ var type: String; function isAlive(): Bool; function applyBossRushModifier(a0: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void; }>;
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
                currentBossArray2 = cast this.currentBossArray;
                currentBossArray2.splice(0, currentBossArray2.length);
            }
        }
        var mob: en.Mob = (cast boss : en.Mob);
        if (mob != null && this.customRoute == null) {
            this.extractLootsFromMob(mob);
        }
    }

    public function extractLootsFromMob(mob: en.Mob): Void {
        var loot: LootType;
        var doDrop: Bool;
        var var13: Bool;
        var isLastBoss: Bool = this.isOver();
        var i: Int = 0;
        while (i < mob.loots.length) {
            loot = mob.loots[i];
            doDrop = false;
            var keep: Bool = false;
            switch (loot) {
                case MoneyGold(_):
                    var13 = true;
                case MoneyGem(_):
                    var13 = true;
                case InvItem(_):
                    var13 = true;
                default:
                    var13 = false;
            }
            if (var13) {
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
        var currentBossArray2: Array<{ var type: String; function isAlive(): Bool; function applyBossRushModifier(a0: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void; }> = cast this.currentBossArray;
        for (m in currentBossArray2) {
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

    public function getCdbStageData(stage: Null<Int>): { var baseLootLevel: Int; var bosses: Array<Dynamic>; var id: String; var longModeLength: Int; var name: String; } {
        var var10: String;
        if (stage == null) {
            stage = this.currentStage;
        }
        var stages: Array<Dynamic> = (cast (Data.bossRush.all));
        if (cast(stage, Int) >= stages.length) {
            if (stage == null) {
                var10 = null;
            } else {
                var10 = Std.string(stage);
            }
            throw "BossRush unexpected stage " + var10;
        }
        return stages[cast(stage, Int)];
    }

    public function getAvailableBosses(): Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }> {
        var currentTierBosses: Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; var tier: Int; }>;
        var length2: Int;
        var i: Int;
        var var59: Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; var tier: Int; }>;
        var dlc2: String;
        var enumFromCdbId: tool.DLCId;
        var var114: Bool;
        var var115: Int;
        var var116: Int;
        var dlc3: String;
        var enumFromCdbId2: tool.DLCId;
        var var165: Bool;
        var var166: Int;
        var var167: Int;
        var result: Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }>;
        var dataLongModeLength: Int;
        if (this.isOver()) {
            return ([] : Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }>);
        }
        var array: Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }> = ([] : Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }>);
        var data: { var baseLootLevel: Int; var bosses: Array<Dynamic>; var id: String; var longModeLength: Int; var name: String; } = this.getCdbStageData(null);
        if (this.get_isCustomRoute()) {
            if (this.customRoute.length > 0) {
                currentTierBosses = ([] : Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; var tier: Int; }>);
                length2 = (cast (Data.bossRush.all)).length;
                for (i in this.skippedStage + this.currentStage...length2) {
                    var59 = ([] : Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; var tier: Int; }>);
                    for (var22 in this.customRoute) {
                        if (var22.tier == i) {
                            var59.push(var22);
                        }
                    }
                    currentTierBosses = var59;
                    if (currentTierBosses.length > 0) {
                        break;
                    }
                    this.skippedStage++;
                }
                if (currentTierBosses.length <= 0) {
                    array = ([] : Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }>);
                } else {
                    for (dat in currentTierBosses) {
                        array.push({ state: dat.state, bossData: dat.bossData });
                        this.customRoute.remove(dat);
                    }
                }
            } else {
                array = ([] : Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }>);
            }
        } else {
            for (b in data.bosses) {
                array.push({ state: 1, bossData: b });
            }
        }
        if (array == null || array.length == 0) {
            return ([] : Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }>);
        }
        var var105: Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }> = ([] : Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }>);
        var var107: Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }> = array;
        for (var110 in array) {
            dlc2 = (var110.bossData : Data.BossRush_bosses).boss.dlc;
            if (dlc2 != null) {
                enumFromCdbId = tool.DLC.getEnumFromCdbId(dlc2);
                var114 = tool.DLC.installMaskCacheDirty;
                if (var114) {
                    var115 = 0;
                    var116 = 1;
                    for (var31 in Type.allEnums(tool.DLCId)) {
                        if (Api.isDlcInstalled(tool.DLC.getSteamId(var31))) {
                            var115 = var115 | var116;
                        }
                        var116 = var116 << 1;
                    }
                    tool.DLC.installMask = var115;
                    var114 = false;
                    tool.DLC.installMaskCacheDirty = false;
                }
                switch (enumFromCdbId) {
                    case RiseOfTheGiant:
                        var114 = tool.DLC.installMask & 1 != 0;
                    case BadSeed:
                        var114 = tool.DLC.installMask & 2 != 0;
                    case FatalFalls:
                        var114 = tool.DLC.installMask & 4 != 0;
                    case TheQueenAndTheSea:
                        var114 = tool.DLC.installMask & 8 != 0;
                    case Purple:
                        var114 = tool.DLC.installMask & 16 != 0;
                }
            } else {
                var114 = true;
            }
            if (var114) {
                dlc3 = (var110.bossData : Data.BossRush_bosses).level.dlc;
                if (dlc3 != null) {
                    enumFromCdbId2 = tool.DLC.getEnumFromCdbId(dlc3);
                    var165 = tool.DLC.installMaskCacheDirty;
                    if (var165) {
                        var166 = 0;
                        var167 = 1;
                        for (var174 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var174))) {
                                var166 = var166 | var167;
                            }
                            var167 = var167 << 1;
                        }
                        tool.DLC.installMask = var166;
                        var165 = false;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId2) {
                        case RiseOfTheGiant:
                            var165 = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            var165 = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            var165 = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            var165 = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            var165 = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    var165 = true;
                }
            } else {
                var165 = false;
            }
            if (var165 && this.game.user.userStats.getReachedBiomeCount(var110.bossData.level) > 0) {
                var105.push(var110);
            }
        }
        array = var105;
        if (array.length != 0 && (this.length == tool.bossRush.BossRushModeLength.Short || array.length >= data.longModeLength)) {
            result = ([] : Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }>);
            if (this.get_isCustomRoute()) {
                result = var105;
            } else {
                if (this.length == tool.bossRush.BossRushModeLength.Short) {
                    result.push(this.rseed.arrayPick((cast var105 : Array<Dynamic>)));
                } else {
                    if (this.length == tool.bossRush.BossRushModeLength.Long) {
                        i = 0;
                        dataLongModeLength = data.longModeLength;
                        while (i < dataLongModeLength) {
                            i++;
                            result.push(this.rseed.arraySplice((cast array : Array<Dynamic>)));
                        }
                    }
                }
            }
        } else {
            tool.log.LogUtils.logError("No available bosses at stage " + this.currentStage, cast { fileName: "src/tool/bossRush/BossRushMode.hx", lineNumber: 306, className: "tool.bossRush.BossRushMode", methodName: "getAvailableBosses" });
            return ([] : Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; }>);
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
        var br_getDifficultyData2: { var aggressiveMobs: Bool; var approxUpMobTierRatio: Float; var bossExtraLife: Float; var carriedInfection: Bool; var cellDropMultiplier: Int; var difficultyLevel: Int; var eliteExtraLife: Float; var exitsLocked: Bool; var extraElitesPerLevel: Int; var extraLootLevel: Int; var extraMobDensity: Float; @:optional var forgeCaps: Dynamic; var fountainLockLevel: Int; var goldRatio: Float; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; @:optional var levelSettings: Array<Dynamic>; var levelsWithCursedMobsCap: Int; var maxUpLevelForStartItems: Int; @:optional var minAmuletLevel: Null<Int>; @:optional var name: String; } = user.br_getDifficultyData();
        var var21: Float = mobTier * br_getDifficultyData2.approxUpMobTierRatio;
        return Std.int((var21 > 0.0 ? var21 + 0.5 : (var21 < 0.0 ? var21 - 0.5 : 0.0)));
    }

    public function getScrollRepartition(): haxe.Constraints.IMap<Dynamic, Dynamic> {
        var var12: Int;
        var var25: Int;
        var var70: Int;
        var var109: Int;
        var currentRepartition: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        var countBrutalityUp2: Int = this.game.hero.inventory.countBrutalityUp(false);
        currentRepartition.set("Brutality", countBrutalityUp2);
        currentRepartition.set("Tactic", this.game.hero.inventory.countTacticUp(false));
        currentRepartition.set("Survival", this.game.hero.inventory.countSurvivalUp(false));
        var currentStage2: Int = this.currentStage;
        if (this.get_isCustomRoute()) {
            var12 = this.skippedStage;
        } else {
            var12 = 0;
        }
        var targetTotalScrolls: Int = this.getEstimatedScrollUpsAtStage(currentStage2 + var12);
        var mainTierRatio: Float = 0.75;
        if (this.mainTier == null) {
            this.mainTier = this.game.hero.inventory.getMainTier(false);
        }
        var allTiers: Array<String> = ["Brutality", "Tactic", "Survival"];
        var sideTiers: Array<String> = cast allTiers.copy();
        sideTiers.remove(this.mainTier);
        var targetRepartition: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        var mainTier2: String = this.mainTier;
        var var63: Float = targetTotalScrolls * mainTierRatio;
        if (var63 > 0.0) {
            var var65: Int = Std.int(var63 + 0.5);
            var25 = (var65 < var63 ? var65 + 1 : var65);
        } else {
            if (var63 < 0.0) {
                var70 = Std.int(var63 - 0.5);
                var25 = (var70 < var63 ? var70 + 1 : var70);
            } else {
                var25 = 0;
            }
        }
        targetRepartition.set(mainTier2, var25);
        var sideTierValue: Int = targetTotalScrolls - (cast(targetRepartition.get(this.mainTier), Int) : Int);
        if (sideTierValue % 2 != 0) {
            sideTierValue--;
            var mainTier3: String = this.mainTier;
            var var87: Int = cast(targetRepartition.get(mainTier3), Int) + 1;
            targetRepartition.set(mainTier3, var87);
        }
        var tier: String = null;
        for (tier_it in sideTiers) {
            tier = tier_it;
            targetRepartition.set(tier, sideTierValue >> 1);
        }
        var diffRepartition: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        for (tier in allTiers) {
            var109 = (cast(targetRepartition.get(tier), Int) : Int) - (cast(currentRepartition.get(tier), Int) : Int);
            diffRepartition.set(tier, (var109 < 0 ? 0 : var109));
        }
        return diffRepartition;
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
            var fic: haxe.ds.IntMap<Dynamic> = pr.Game.ME.user.itemMeta.forgeInvestedCells;
            var qualityProbabilities: Array<Float> = ([] : Array<Float>);
            var get2: Int = cast(fic.get(1), Int);
            var f_getMaxCells2: Float = pr.Game.ME.user.itemMeta.f_getMaxCells(1);
            qualityProbabilities.push(get2 / f_getMaxCells2);
            var get3: Int = cast(fic.get(2), Int);
            var f_getMaxCells3: Float = pr.Game.ME.user.itemMeta.f_getMaxCells(2);
            qualityProbabilities.push(get3 / f_getMaxCells3);
            var get4: Int = cast(fic.get(3), Int);
            var f_getMaxCells4: Float = pr.Game.ME.user.itemMeta.f_getMaxCells(3);
            qualityProbabilities.push(get4 / f_getMaxCells4);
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
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var20: String = "";
        if (this.game.hero != null) {
            this.game.hero.interruptHeroSkills();
            this.game.hero.reduceAllActiveCooldowns(99999.0);
            var var5: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
            for (var13 in this.game.hero.inventory.items) {
                if (var13._itemData == null) {
                    dataItem = Data.item;
                    kind2 = var13.kind;
                    switch (kind2) {
                        case Weapon(enumParam78):
                            var20 = enumParam78;
                        case Active(enumParam79):
                            var20 = enumParam79;
                        case Talisman(enumParam80):
                            var20 = enumParam80;
                        case BagItem(enumParam81):
                            var20 = enumParam81;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam82):
                            var20 = enumParam82;
                        case PreciousLoot(enumParam83):
                            var20 = enumParam83;
                        case Meta(enumParam84):
                            var20 = enumParam84;
                        case Perk(enumParam85):
                            var20 = enumParam85;
                        case Skin(enumParam86):
                            var20 = enumParam86;
                        case Head(enumParam87):
                            var20 = enumParam87;
                        case Aspect(enumParam88):
                            var20 = enumParam88;
                        case BossRushStatueUnlock(enumParam89):
                            var20 = enumParam89;
                    }
                    var13._itemData = dataItem.byId.get(var20);
                }
                if (var13._itemData.group == 12) {
                    var5.push(var13);
                }
            }
            var perks: Array<tool.InventItem> = var5;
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
        var var5: Int;
        var var10: Int = this.currentStage + this.skippedStage;
        var var11: Int = tool.bossRush.BossRushMode.LAST_STAGE;
        if (var10 < 0) {
            var5 = 0;
        } else {
            if (var11 < var10) {
                var5 = var11;
            } else {
                var5 = var10;
            }
        }
        var cdbData: { var baseLootLevel: Int; var bosses: Array<Dynamic>; var id: String; var longModeLength: Int; var name: String; } = this.getCdbStageData(var5);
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

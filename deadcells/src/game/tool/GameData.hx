// This file has been completely decompiled.
package tool;

class GameData implements hxbit.Serializable {
    @:s public var gameSeed: Int;
    @:s public var mainLevel: String;
    @:s public var uniq: Int = 0;
    @:s public var curRunId: Int;
    @:s public var itemPermaId: Int;
    @:s public var tierDistribution: tool.TierDistribution;
    @:s public var stopGameTime: Bool;
    @:s public var gameTimeS: Float;
    @:s public var gameTimePerLevel: Array<{ var id: String; var t: Float; }>;
    @:s public var money: Int;
    @:s public var heroInfection: Float;
    @:s public var infectionTier: Int;
    @:s public var legendaryMobBonus: Float;
    @:s public var legendaryAltarBonus: Float;
    @:s public var trapHitCount: Int;
    @:s public var killCount: Int;
    @:s public var maxKillCount: Int;
    @:s public var corruptedHealingKillCount: Int;
    @:s public var twitchNewVoteSystem: Bool;
    @:s public var twitchBans: haxe.ds.StringMap<Bool>;
    @:s public var twitchBossUser: String;
    @:s public var twitchBossDisplayName: String;
    @:s public var twitchChicken: Bool;
    @:s public var twitchLevelsMods: Bool;
    @:s public var twitchCommunityScroll: Bool;
    @:s public var twitchChest: Bool;
    @:s public var twitchTalismanAffix: Bool;
    @:s public var twitchBoss: Bool;
    @:s public var _twitchMode: Bool;
    @:s public var isCustom: Bool;
    @:s public var cgData: CustomGameData;
    @:s public var inventory: tool.Inventory;
    @:s public var blueprints: Array<String> = ([] : Array<String>);
    @:s public var cells: Int = 0;
    @:s public var healings: Int = 0;
    @:s public var life: Int = 1;
    @:s public var maxLife: Int = 1;
    @:s public var tacticTier: Int = 1;
    @:s public var brutalityTier: Int = 1;
    @:s public var survivalTier: Int = 1;
    @:s public var curseCounter: Int = 0;
    @:s public var debt: Int;
    @:s public var hasBankAppeared: Bool;
    @:s public var bankEntranceLevel: String;
    @:s public var bankReplacedLevel: String;
    @:s public var continueCount: Int;
    @:s public var perkResetCount: Int = 0;
    @:s public var gameFlags: haxe.ds.StringMap<Int>;
    @:s public var currentIncentivizedLevel: String;
    @:s public var currentCursedLevel: String;
    public var sUser: User;

    public function new(user: User, seed: Int, lvl: Rows.LevelRow2, isTwitch: Bool, isCustom: Bool) {
        this.gameSeed = seed;
        this.mainLevel = lvl.id;
        this.curRunId = user.userStats.runs;
        this.itemPermaId = 0;
        this.legendaryMobBonus = 0.0;
        this.legendaryAltarBonus = 0.0;
        this.trapHitCount = 0;
        this.tierDistribution = new tool.TierDistribution();
        this.money = 0;
        this.heroInfection = 0.0;
        this.infectionTier = 0;
        this.killCount = 0;
        this.maxKillCount = 0;
        this.corruptedHealingKillCount = 0;
        this.trapHitCount = 0;
        this.isCustom = isCustom;
        if (isCustom) {
            var nb:Null<Bool> = null;
            this.cgData = CustomGameData.load(nb, null);
            this.cgData.checkIntegrity(user);
            if (this.cgData.fixedSeed > -1) {
                this.gameSeed = this.cgData.fixedSeed;
            }
            if (this.cgData.startingMoney >= 0) {
                this.money = this.cgData.startingMoney;
            }
        }
        this._twitchMode = isTwitch;
        this.twitchNewVoteSystem = Main.ME.options.twitchNewVoteSystem;
        this.twitchChicken = Main.ME.options.twitchChicken;
        this.twitchBans = new haxe.ds.StringMap<Bool>();
        this.twitchLevelsMods = Main.ME.options.twitchLevelsMods;
        this.twitchCommunityScroll = Main.ME.options.twitchCommunityScroll;
        this.twitchChest = Main.ME.options.twitchChest;
        this.twitchTalismanAffix = Main.ME.options.twitchTalismanAffix;
        this.twitchBoss = Main.ME.options.twitchBoss;
        this.gameTimeS = 0.0;
        this.gameTimePerLevel = ([] : Array<{ var id: String; var t: Float; }>);
        this.gameFlags = new haxe.ds.StringMap<Int>();
        this.inventory = new tool.Inventory();
        this.inventory.add(tool.InventItem.fromItem((this._twitchMode && Std.int(cast 0) > 0 && this.twitchTalismanAffix ? "TwitchTalisman" : "PrisonerCloth"), null).addAffix("StartItem"));
        if (Main.ME.options.debug == null || lvl.group == 4 || this.cgData != null && this.cgData.hasCustomStartEquipment()) {
            if (lvl.group == 4 || this.cgData == null && !user.itemMeta.hasUnlockedItem("RandomCC") || this.cgData != null && !this.cgData.hasCustomStartEquipment() && (!user.itemMeta.hasUnlockedItem("RandomCC") || this.cgData.itemIsLocked("RandomCC"))) {
                var ii: tool.InventItem;
                ii = tool.InventItem.fromItem("StartSword", null);
                ii.addAffix("StartItem");
                this.inventory.add(ii);
            }
            if (lvl.group == 4) {
            }
        }
        for (k in user.itemMeta.permanentItems) {
            this.inventory.add(tool.InventItem.fromItem(k, null));
        }
        var numMaxPotions: Int = (isCustom && this.cgData.numMaxPotions >= 0 ? this.cgData.numMaxPotions : user.itemMeta.getHealingsCount());
        this.healings = numMaxPotions;
    }

    public function getNextItemPermanentId(): Int {
        return this.itemPermaId++;
    }

    public function saveLevelGameTime(id: String): Void {
        for (l in this.gameTimePerLevel) {
            if (id == l.id) {
                l.t = this.gameTimeS;
                return;
            }
        }
        this.gameTimePerLevel.push({ id: id, t: this.gameTimeS });
    }

    public function onReload(): Void {
        tool.log.LogUtils.logInformation('Loaded game data, seed : ${this.gameSeed}, main level : ${this.mainLevel}', cast { fileName: "src/tool/GameData.hx", lineNumber: 282, className: "tool.GameData", methodName: "onReload" });
        this.inventory.onReload();
        if (this.sUser != null) {
            this.sUser.onReload();
        }
    }

    public function sync(game: pr.Game, lvl: String): Void {
        this.mainLevel = lvl;
        var heroBlueprints: Array<String> = cast game.hero.blueprints;
        this.blueprints = heroBlueprints.copy();
        var heroInventory: tool.Inventory = game.hero.inventory;
        this.inventory = heroInventory.clone();
        this.cells = game.hero.cells;
        var healBB: tool.mainSkills.blackboards.HealBlackBoard = (cast game.hero.mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.HealBlackBoard) : tool.mainSkills.blackboards.HealBlackBoard);
        this.healings = healBB.healings;
        this.life = game.hero.life;
        this.maxLife = game.hero.maxLife;
        this.tacticTier = game.hero.tacticTier;
        this.brutalityTier = game.hero.brutalityTier;
        this.survivalTier = game.hero.survivalTier;
        this.curseCounter = game.hero.curseCounter;
    }

    public function isLevelIncentivized(id: String): Bool {
        return this.currentIncentivizedLevel == id;
    }

    @:extern public static inline function inlineL300(v0: Int): Int {
        return v0 + 1;
    }
}

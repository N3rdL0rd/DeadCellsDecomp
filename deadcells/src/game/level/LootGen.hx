// This file has been completely decompiled.
package level;

import level.ItemGen;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.MerchantData;
import level.LevelTypes.Mob;
import level.LevelTypes.SpotFlags;
import level.MerchantType;
import level.Platform;
import level.Room;
import level.RoomLoot;
import level.ZDoorType;
import libs.Rand;
import libs.RandList;
import libs.StdUtils.ArrayStd;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Lib;
import steam.Api;
import tool.DecisionHelper.__ClosureCtx_18028;
import tool.DecisionHelper.__ClosureCtx_18033;
import tool.DecisionHelper.__ClosureCtx_18048;
import tool.DecisionHelper.__ClosureCtx_18053;
import tool.DecisionHelper.__ClosureCtx_18056;
import tool.DecisionHelper.__ClosureCtx_18058;
import tool.DecisionHelper.__ClosureCtx_18103;
import tool.DecisionHelper.__ClosureCtx_18106;
class LootGen {
    public static var LAST_LOG: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = [];
    public static var trueFoodKinds: Array<FoodKind> = [FoodKind.Carnivorous, FoodKind.Vegetarian, FoodKind.Monstrous, FoodKind.Frugivore, FoodKind.Castlevanious, FoodKind.Baguette, FoodKind.HalfLife, FoodKind.Cheese];

    public var user: User;
    public var maps: Array<LevelMap>;
    public var rooms: Array<Room>;
    public var platforms: Array<Platform>;
    public var lInfos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
    public var baseSeed: Int;
    public var rseed: Rand;
    public var tierDistrib: tool.TierDistribution;
    public var hero: en.Hero;
    public var itemGen: ItemGen;
    public var hasExplorationBonusIncentive: Bool;
    public var brutalityPool: tool.ItemPool;
    public var finessePool: tool.ItemPool;
    public var survivalPool: tool.ItemPool;
    public var activePool: tool.ItemPool;
    public var activeGroups: Array<Int>;
    public var weaponPool: tool.ItemPool;
    public var weaponGroups: Array<Int>;
    public var talismanPool: tool.ItemPool;
    public var allGems: RandList;
    public var allCells: Array<{ var n: Int; var source: String; }>;
    public var regLoots: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
    public var occupiedCells: haxe.ds.ObjectMap<Dynamic,haxe.ds.IntMap<Dynamic>>;
    public var occupiedRooms: haxe.ds.ObjectMap<Dynamic,Int>;
    public var hiddenBlockSpots: Array<{ var pf: Platform; var pt: tool.CPoint; }>;
    public var lootLevel: Int;
    public var mobTier: Int;
    public var shops: Array<{ var m: MerchantData; var r: Room; }>;
    public var mobs: Array<{ var m: Mob; var r: Room; }>;
    public var armory: Bool;
    public var lFlags: Int;
    public var isBank: Bool;
    public var isBankTransition: Bool;
    public var legendItems: RandList;

    public function new(user: User, maps: Array<LevelMap>, seed: Int, tierDistrib: tool.TierDistribution, hero: en.Hero, _hasExplorationBonusIncentive: Bool = false, forceNoGenerate: Bool = false) {
        var var107: CustomGameData;
        this.isBankTransition = false;
        this.isBank = false;
        this.armory = false;
        this.hiddenBlockSpots = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
        this.occupiedRooms = new haxe.ds.ObjectMap<Dynamic,Int>();
        this.occupiedCells = new haxe.ds.ObjectMap<Dynamic,haxe.ds.IntMap<Dynamic>>();
        this.tierDistrib = tierDistrib;
        this.maps = maps;
        this.user = user;
        this.hero = hero;
        this.hasExplorationBonusIncentive = _hasExplorationBonusIncentive;
        this.baseSeed = seed;
        this.lInfos = maps[0].infos;
        this.mobTier = maps[0].mobDmgTier;
        this.lootLevel = maps[0].lootLevel;
        level.LootGen.LAST_LOG = ([] : Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>);
        this.rooms = ([] : Array<Room>);
        this.platforms = ([] : Array<Platform>);
        for (map in maps) {
            for (pf in map.platforms) {
                this.platforms.push(pf);
            }
            for (r in map.rooms) {
                this.rooms.push(r);
            }
            this.occupiedCells.set(map, new haxe.ds.IntMap<Dynamic>());
        }
        if (this.lInfos.id == "Bank") {
            this.prepareLootGenForBank();
        } else {
            this.isBank = false;
        }
        this.isBankTransition = this.lInfos.id == "T_Bank";
        if (this.lInfos.id == "PrisonStart" && user.itemMeta.hasUnlockedItem("ArmoryUnlock")) {
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    var107 = pr.Game.ME.data.cgData;
                } else {
                    var107 = null;
                }
                if (var107.itemIsLocked("ArmoryUnlock")) {
                    if (this.lInfos.id != "TrainingDojo") {
                        this.armory = false;
                        this.itemGen = new ItemGen(this.baseSeed, this.lInfos.group == 4);
                        this.shops = ([] : Array<{ var m: MerchantData; var r: Room; }>);
                        this.allCells = ([] : Array<{ var n: Int; var source: String; }>);
                        this.regLoots = ([] : Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>);
                        this.rseed = new Rand(this.baseSeed);
                        if (!forceNoGenerate) {
                            this.generate();
                        }
                        return;
                    }
                }
            }
        } else {
            if (this.lInfos.id != "TrainingDojo") {
                this.armory = false;
                this.itemGen = new ItemGen(this.baseSeed, this.lInfos.group == 4);
                this.shops = ([] : Array<{ var m: MerchantData; var r: Room; }>);
                this.allCells = ([] : Array<{ var n: Int; var source: String; }>);
                this.regLoots = ([] : Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>);
                this.rseed = new Rand(this.baseSeed);
                if (!forceNoGenerate) {
                    this.generate();
                }
                return;
            }
        }
        this.armory = true;
        this.itemGen = new ItemGen(this.baseSeed, this.lInfos.group == 4);
        this.shops = ([] : Array<{ var m: MerchantData; var r: Room; }>);
        this.allCells = ([] : Array<{ var n: Int; var source: String; }>);
        this.regLoots = ([] : Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>);
        this.rseed = new Rand(this.baseSeed);
        if (!forceNoGenerate) {
            this.generate();
        }
    }

    public static function getLargeHealingKind(): String {
        var kind: FoodKind;
        if (Main.ME == null) {
            return "LargeVeggie";
        }
        if (Main.ME.options.get_foodKindEnum() == FoodKind.Random) {
            kind = level.LootGen.trueFoodKinds[Std.random(level.LootGen.trueFoodKinds.length)];
        } else {
            kind = Main.ME.options.get_foodKindEnum();
        }
        switch (kind) {
            case Random:
                throw "Random is not a true kind of food.";
            case Carnivorous:
            case Vegetarian:
                return "LargeVeggie";
            case Monstrous:
                return "LargeMonster";
            case Frugivore:
                return "LargeFruit";
            case Castlevanious:
                return "LargeCastlevania";
            case Baguette:
                return "LargeBaguette";
            case HalfLife:
                return "LargeHalfLife";
            case Cheese:
                return "LargeCheese";
            default:
                return null;
        }
        return "LargeMeat";
    }

    public static function isDualWeapon(item: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }): Bool {
        for (tag in item.tags) {
            if (tag.tag != "DualWeaponBase" && tag.tag != "DualWeaponOffhand") {
                continue;
            }
            return true;
        }
        return false;
    }

    public static function getSmallHealingKind(): String {
        var kind: FoodKind;
        if (Main.ME == null) {
            return "SmallVeggie";
        }
        if (Main.ME.options.get_foodKindEnum() == FoodKind.Random) {
            kind = level.LootGen.trueFoodKinds[Std.random(level.LootGen.trueFoodKinds.length)];
        } else {
            kind = Main.ME.options.get_foodKindEnum();
        }
        switch (kind) {
            case Random:
                throw "Random is not a true kind of food.";
            case Carnivorous:
            case Vegetarian:
                return "SmallVeggie";
            case Monstrous:
                return "SmallMonster";
            case Frugivore:
                return "SmallFruit";
            case Castlevanious:
                return "SmallCastlevania";
            case Baguette:
                return "SmallBaguette";
            case HalfLife:
                return "SmallHalfLife";
            case Cheese:
                return "SmallCheese";
            default:
                return null;
        }
        return "SmallMeat";
    }

    public function getLevelInfos(): { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } {
        return this.lInfos;
    }

    public function isUnique(i: tool.InventItem): Bool {
        for (l in this.regLoots) {
            if (l.i.isSame(i)) {
                return false;
            }
        }
        if (this.hero != null) {
            for (ii in this.hero.inventory.items) {
                if (ii.isSame(i)) {
                    return false;
                }
            }
        }
        return true;
    }

    public function dropInScore(e: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }): Bool {
        if (this.lInfos.group != 4) {
            return false;
        }
        for (t in e.tags) {
            if (t.tag == "DontDropInDailies") {
                return false;
            }
        }
        if (tool.DLC.itemIsPressHidden(e.id)) {
            return false;
        }
        return true;
    }

    public function prepareLootGenForBank(): Void {
        if (this.user.game.data.bankReplacedLevel != null) {
            this.lInfos = Data.level.byId.get(this.user.game.data.bankReplacedLevel);
            this.isBank = true;
        }
    }

    public function initItemPool(cond: (({ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }) -> Bool), checkCustom: Bool = true): tool.ItemPool {
        var filter: (({ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }) -> Bool) = (__anon_32419).bind(__ClosureCtx_18028.Ctx(cast cond, checkCustom, this), _);
        var var7: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>);
        for (var17 in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>)) {
            if (filter(var17)) {
                var7.push(var17);
            }
        }
        return new tool.ItemPool(var7, this.rseed);
    }

    public function initPools(): Void {
        this.brutalityPool = this.initItemPool((__anon_32420).bind("Brutality", _));
        this.finessePool = this.initItemPool((__anon_32421).bind("Tactic", _));
        this.survivalPool = this.initItemPool((__anon_32422).bind("Survival", _));
        this.activeGroups = [0, 1, 3];
        this.activePool = this.initItemPool((__anon_32423).bind(this.activeGroups, _));
        this.weaponGroups = [4, 5, 6];
        this.weaponPool = this.initItemPool((__anon_32424).bind(this.weaponGroups, _));
        this.talismanPool = this.initItemPool((e) -> e.group == 7, false);
    }

    public function canPlaceHiddenWallBlock(pf: Platform, dir: Int): Bool {
        var var29: Bool;
        var cx: Int;
        if (dir == -1) {
            var pfLMap: LevelMap = pf.lMap;
            var var16: Int = pf.left - 1;
            var pfWalkY: Int = pf.walkY;
            var29 = !(var16 < 0 || var16 >= pfLMap.wid || pfWalkY < 0 || pfWalkY >= pfLMap.hei || pfLMap.collisions[var16 + pfWalkY * pfLMap.wid] & 1 != 0);
        } else {
            var pfLMap2: LevelMap = pf.lMap;
            var var37: Int = pf.left + pf.wid - 1 + 1;
            var pfWalkY2: Int = pf.walkY;
            var29 = !(var37 < 0 || var37 >= pfLMap2.wid || pfWalkY2 < 0 || pfWalkY2 >= pfLMap2.hei || pfLMap2.collisions[var37 + pfWalkY2 * pfLMap2.wid] & 1 != 0);
        }
        if (var29) {
            return false;
        }
        var map: LevelMap = pf.lMap;
        if (dir == -1) {
            cx = pf.left;
        } else {
            cx = pf.left + pf.wid - 1;
        }
        if (!map.checkCollRect(cx + dir, pf.walkY - 1, 1, 2, true)) {
            return false;
        }
        if (map.getRoomAt(cx, pf.walkY) != null && !this.isTrapRoom(map, cx, pf.walkY)) {
            var hasSpot: ((Int, Int) -> Bool) = (__anon_32426).bind(__ClosureCtx_18033.Ctx(map, cx), _, _);
            if (!hasSpot(17, pf.walkY) && !hasSpot(22, pf.collY) && !hasSpot(25, pf.walkY)) {
                return !hasSpot(27, pf.walkY);
            }
            return false;
        }
        return false;
    }

    public function initHiddenBlocks(): Void {
        var pfLMap: LevelMap;
        var var61: Int;
        var pfWalkY: Int;
        var pfLMap2: LevelMap;
        var var80: Int;
        var pfWalkY2: Int;
        var var18: Bool;
        var var96: Bool;
        var pfLMap6: LevelMap;
        var wid2: Int;
        var var106: Int;
        var var23: Bool;
        var var24: SpotFlags;
        var var113: Int;
        var pfLMap3: LevelMap;
        var var124: Int;
        var var27: Bool;
        var var129: SpotFlags;
        var var133: Int;
        var pfLMap7: LevelMap;
        var var148: Int;
        var var29: Bool;
        var var153: SpotFlags;
        var var157: Int;
        var pfLMap8: LevelMap;
        var var174: Int;
        var var30: Bool;
        var var179: SpotFlags;
        var var183: Int;
        var cx: { function hasNext(): Bool; function next(): Int; };
        var cx1: Int;
        var rseed2: Rand;
        var var228: Float;
        var var38: Bool;
        var ceilY: Int;
        var pfLMap9: LevelMap;
        var var249: Int;
        var var43: Bool;
        var var254: SpotFlags;
        var var258: Int;
        var pfLMap4: LevelMap;
        var var265: Int;
        var var47: Bool;
        var var270: SpotFlags;
        var var274: Int;
        var pfLMap10: LevelMap;
        var var284: Int;
        var var49: Bool;
        var var289: SpotFlags;
        var var293: Int;
        var pfLMap11: LevelMap;
        var var300: Int;
        var var50: Bool;
        var pfLMap5: LevelMap;
        var var353: Int;
        var var355: Int;
        var var54: Bool;
        var pfLMap12: LevelMap;
        var var409: Int;
        var var411: Int;
        var var56: Bool;
        var pfLMap13: LevelMap;
        var pfWalkY3: Int;
        var var52: LevelMap;
        var var484: Int;
        var var485: Int;
        var var57: Bool;
        var pfLMap14: LevelMap;
        var var504: Int;
        var pfWalkY4: Int;
        var var58: Bool;
        for (pf in this.platforms) {
            pfLMap = pf.lMap;
            var61 = (pf.left : Int) - 1;
            pfWalkY = pf.walkY;
            if (!(var61 < 0 || var61 >= pfLMap.wid || pfWalkY < 0 || pfWalkY >= pfLMap.hei || pfLMap.collisions[var61 + pfWalkY * pfLMap.wid] & 1 != 0)) {
                pfLMap2 = pf.lMap;
                var80 = pf.left + pf.wid - 1 + 1;
                pfWalkY2 = pf.walkY;
                if (var80 >= 0 && var80 < pfLMap2.wid && pfWalkY2 >= 0 && pfWalkY2 < pfLMap2.hei) {
                    var18 = pfLMap2.collisions[var80 + pfWalkY2 * pfLMap2.wid] & 1 != 0;
                } else {
                    var18 = true;
                }
                var96 = !var18;
            } else {
                var96 = false;
            }
            if (var96 || !pf.hasRoomType("Combat") && !pf.hasRoomType("Corridor")) {
                continue;
            }
            pfLMap6 = pf.lMap;
            wid2 = pfLMap6.wid;
            var106 = pf.left + (pf.walkY : Int) * pfLMap6.wid;
            if (var106 >= pfLMap6.fastSpots.length) {
                var23 = false;
            } else {
                var24 = pfLMap6.fastSpots[var106];
                if (var24 != null) {
                    if (31 < 5) {
                        var113 = var24.high;
                    } else {
                        var113 = var24.low;
                    }
                    var23 = var113 & 1 << 5 != 0;
                } else {
                    var23 = false;
                }
            }
            if (!var23) {
                pfLMap3 = pf.lMap;
                var124 = (pf.left : Int) - 2 + (pf.walkY : Int) * pfLMap3.wid;
                if (var124 >= pfLMap3.fastSpots.length) {
                    var27 = false;
                } else {
                    var129 = pfLMap3.fastSpots[var124];
                    if (var129 != null) {
                        if (31 < 5) {
                            var133 = var129.high;
                        } else {
                            var133 = var129.low;
                        }
                        var27 = var133 & 1 << 5 != 0;
                    } else {
                        var27 = false;
                    }
                }
            } else {
                var27 = true;
            }
            if (!var27) {
                pfLMap7 = pf.lMap;
                var148 = pf.left + pf.wid - 1 + (pf.walkY : Int) * pfLMap7.wid;
                if (var148 >= pfLMap7.fastSpots.length) {
                    var29 = false;
                } else {
                    var153 = pfLMap7.fastSpots[var148];
                    if (var153 != null) {
                        if (31 < 5) {
                            var157 = var153.high;
                        } else {
                            var157 = var153.low;
                        }
                        var29 = var157 & 1 << 5 != 0;
                    } else {
                        var29 = false;
                    }
                }
            } else {
                var29 = true;
            }
            if (!var29) {
                pfLMap8 = pf.lMap;
                var174 = pf.left + pf.wid - 1 + 2 + (pf.walkY : Int) * pfLMap8.wid;
                if (var174 >= pfLMap8.fastSpots.length) {
                    var30 = false;
                } else {
                    var179 = pfLMap8.fastSpots[var174];
                    if (var179 != null) {
                        if (31 < 5) {
                            var183 = var179.high;
                        } else {
                            var183 = var179.low;
                        }
                        var30 = var183 & 1 << 5 != 0;
                    } else {
                        var30 = false;
                    }
                }
            } else {
                var30 = true;
            }
            if (var30) {
                continue;
            }
            if (this.canPlaceHiddenWallBlock(pf, -1)) {
                this.hiddenBlockSpots.push(cast { pf: pf, pt: new tool.CPoint((pf.left : Int) - 1, pf.walkY) });
            }
            if (this.canPlaceHiddenWallBlock(pf, 1)) {
                this.hiddenBlockSpots.push(cast { pf: pf, pt: new tool.CPoint(pf.left + pf.wid - 1 + 1, pf.walkY) });
            }
            cx = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (cx.hasNext()) {
                cx1 = cx.next();
                if (pf.lMap.checkCollRect(cx1 - 1, pf.collY, 3, 2, true)) {
                    rseed2 = this.rseed;
                    var228 = (rseed2.seed * 16807.0) % 2147483647.0;
                    rseed2.seed = var228;
                    var38 = ((Std.int(var228) & 1073741823) : Int) % 10007 / 10007.0 < 0.33;
                } else {
                    var38 = false;
                }
                if (var38) {
                    ceilY = pf.lMap.getCeilY(cx1, pf.walkY, null, null);
                    if ((pf.collY : Int) - ceilY >= 4 && (pf.collY : Int) - ceilY <= 6) {
                        pfLMap9 = pf.lMap;
                        var249 = cx1 + (pf.walkY : Int) * pfLMap9.wid;
                        if (var249 >= pfLMap9.fastSpots.length) {
                            var43 = false;
                        } else {
                            var254 = pfLMap9.fastSpots[var249];
                            if (var254 != null) {
                                if (31 < 25) {
                                    var258 = var254.high;
                                } else {
                                    var258 = var254.low;
                                }
                                var43 = var258 & 1 << 25 != 0;
                            } else {
                                var43 = false;
                            }
                        }
                        if (!var43) {
                            pfLMap4 = pf.lMap;
                            var265 = cx1 + (pf.walkY : Int) * pfLMap4.wid;
                            if (var265 >= pfLMap4.fastSpots.length) {
                                var47 = false;
                            } else {
                                var270 = pfLMap4.fastSpots[var265];
                                if (var270 != null) {
                                    if (31 < 17) {
                                        var274 = var270.high;
                                    } else {
                                        var274 = var270.low;
                                    }
                                    var47 = var274 & 1 << 17 != 0;
                                } else {
                                    var47 = false;
                                }
                            }
                        } else {
                            var47 = true;
                        }
                        if (!var47) {
                            pfLMap10 = pf.lMap;
                            var284 = cx1 + (pf.walkY : Int) * pfLMap10.wid;
                            if (var284 >= pfLMap10.fastSpots.length) {
                                var49 = false;
                            } else {
                                var289 = pfLMap10.fastSpots[var284];
                                if (var289 != null) {
                                    if (31 < 27) {
                                        var293 = var289.high;
                                    } else {
                                        var293 = var289.low;
                                    }
                                    var49 = var293 & 1 << 27 != 0;
                                } else {
                                    var49 = false;
                                }
                            }
                        } else {
                            var49 = true;
                        }
                        if (var49) {
                            continue;
                        }
                        pfLMap11 = pf.lMap;
                        var300 = ceilY - 1;
                        if (cx1 >= 0 && cx1 < pfLMap11.wid && ceilY - 1 >= 0 && ceilY - 1 < pfLMap11.hei) {
                            if (pfLMap11.collisions[cx1 + var300 * pfLMap11.wid] & 8 != 0) {
                                if (cx1 < 0 || cx1 >= pfLMap11.wid || var300 + 1 < 0 || var300 + 1 >= pfLMap11.hei || pfLMap11.collisions[cx1 + (var300 + 1) * pfLMap11.wid] & 1 != 0) {
                                    var50 = cx1 >= 0 && cx1 < pfLMap11.wid && var300 - 1 >= 0 && var300 - 1 < pfLMap11.hei && pfLMap11.collisions[cx1 + (var300 - 1) * pfLMap11.wid] & 512 != 0;
                                } else {
                                    var50 = true;
                                }
                            } else {
                                var50 = false;
                            }
                        } else {
                            var50 = false;
                        }
                        if (!var50) {
                            pfLMap5 = pf.lMap;
                            var353 = cx1 - 1;
                            var355 = ceilY - 1;
                            if (var353 >= 0 && var353 < pfLMap5.wid && ceilY - 1 >= 0 && ceilY - 1 < pfLMap5.hei) {
                                if (pfLMap5.collisions[var353 + var355 * pfLMap5.wid] & 8 != 0) {
                                    if (var353 < 0 || var353 >= pfLMap5.wid || var355 + 1 < 0 || var355 + 1 >= pfLMap5.hei || pfLMap5.collisions[var353 + (var355 + 1) * pfLMap5.wid] & 1 != 0) {
                                        var54 = var353 >= 0 && var353 < pfLMap5.wid && var355 - 1 >= 0 && var355 - 1 < pfLMap5.hei && pfLMap5.collisions[var353 + (var355 - 1) * pfLMap5.wid] & 512 != 0;
                                    } else {
                                        var54 = true;
                                    }
                                } else {
                                    var54 = false;
                                }
                            } else {
                                var54 = false;
                            }
                        } else {
                            var54 = true;
                        }
                        if (!var54) {
                            pfLMap12 = pf.lMap;
                            var409 = cx1 + 1;
                            var411 = ceilY - 1;
                            if (var409 >= 0 && var409 < pfLMap12.wid && ceilY - 1 >= 0 && ceilY - 1 < pfLMap12.hei) {
                                if (pfLMap12.collisions[var409 + var411 * pfLMap12.wid] & 8 != 0) {
                                    if (var409 < 0 || var409 >= pfLMap12.wid || var411 + 1 < 0 || var411 + 1 >= pfLMap12.hei || pfLMap12.collisions[var409 + (var411 + 1) * pfLMap12.wid] & 1 != 0) {
                                        var56 = var409 >= 0 && var409 < pfLMap12.wid && var411 - 1 >= 0 && var411 - 1 < pfLMap12.hei && pfLMap12.collisions[var409 + (var411 - 1) * pfLMap12.wid] & 512 != 0;
                                    } else {
                                        var56 = true;
                                    }
                                } else {
                                    var56 = false;
                                }
                            } else {
                                var56 = false;
                            }
                        } else {
                            var56 = true;
                        }
                        if (var56) {
                            continue;
                        }
                        pfLMap13 = pf.lMap;
                        pfWalkY3 = pf.walkY;
                        if (cx1 >= 0 && cx1 < pfLMap13.wid && pfWalkY3 >= 0 && pfWalkY3 < pfLMap13.hei) {
                            if (pfLMap13.collisions[cx1 + pfWalkY3 * pfLMap13.wid] & 16 == 0) {
                                var52 = pf.lMap;
                                var484 = cx1 - 1;
                                var485 = pf.walkY;
                                var57 = var484 >= 0 && var484 < var52.wid && var485 >= 0 && var485 < var52.hei && var52.collisions[var484 + var485 * var52.wid] & 16 != 0;
                            } else {
                                var57 = true;
                            }
                        } else {
                            var52 = pf.lMap;
                            var484 = cx1 - 1;
                            var485 = pf.walkY;
                            var57 = var484 >= 0 && var484 < var52.wid && var485 >= 0 && var485 < var52.hei && var52.collisions[var484 + var485 * var52.wid] & 16 != 0;
                        }
                        if (!var57) {
                            pfLMap14 = pf.lMap;
                            var504 = cx1 + 1;
                            pfWalkY4 = pf.walkY;
                            var58 = var504 >= 0 && var504 < pfLMap14.wid && pfWalkY4 >= 0 && pfWalkY4 < pfLMap14.hei && pfLMap14.collisions[var504 + pfWalkY4 * pfLMap14.wid] & 16 != 0;
                        } else {
                            var58 = true;
                        }
                        if (var58) {
                            continue;
                        }
                        this.hiddenBlockSpots.push(cast { pf: pf, pt: new tool.CPoint(cx1, pf.collY) });
                    }
                }
            }
        }
    }

    public function initDoubleUps(): Array<tool.InventItem> {
        var var18: Int;
        var var19: Int;
        var var24: Int;
        var var25: Int;
        var var29: Int;
        var var30: Int;
        var scroll: String;
        var rseed2: Rand;
        var var111: Float;
        var pickGood: Bool;
        var BT: String = (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchBTUp" : "BTUp");
        var BS: String = (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchBSUp" : "BSUp");
        var TS: String = (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchTSUp" : "TSUp");
        var goodUps: Array<String> = [BT, BS, TS];
        var badUps: Array<String> = ([] : Array<String>);
        if (this.hero != null) {
            var hero2: en.Hero = this.hero;
            var brutalityTier2: Int = hero2.brutalityTier;
            var survivalTier2: Int = hero2.survivalTier;
            var tacticTier2: Int = hero2.tacticTier;
            if (tacticTier2 < survivalTier2) {
                var18 = survivalTier2;
            } else {
                var18 = tacticTier2;
            }
            if (var18 < brutalityTier2) {
                var19 = brutalityTier2;
            } else {
                var19 = var18;
            }
            if (var19 == this.hero.brutalityTier) {
                badUps.push(TS);
            }
            var hero3: en.Hero = this.hero;
            var brutalityTier3: Int = hero3.brutalityTier;
            var survivalTier3: Int = hero3.survivalTier;
            var tacticTier3: Int = hero3.tacticTier;
            if (tacticTier3 < survivalTier3) {
                var24 = survivalTier3;
            } else {
                var24 = tacticTier3;
            }
            if (var24 < brutalityTier3) {
                var25 = brutalityTier3;
            } else {
                var25 = var24;
            }
            if (var25 == this.hero.tacticTier) {
                badUps.push(BS);
            }
            var hero4: en.Hero = this.hero;
            var brutalityTier4: Int = hero4.brutalityTier;
            var survivalTier4: Int = hero4.survivalTier;
            var tacticTier4: Int = hero4.tacticTier;
            if (tacticTier4 < survivalTier4) {
                var29 = survivalTier4;
            } else {
                var29 = tacticTier4;
            }
            if (var29 < brutalityTier4) {
                var30 = brutalityTier4;
            } else {
                var30 = var29;
            }
            if (var30 == this.hero.survivalTier) {
                badUps.push(BT);
            }
            for (s in badUps) {
                goodUps.remove(s);
            }
        }
        var goodChance: Int = 10;
        var badChance: Int = 100;
        var add: Int = 40;
        var mul: Int = 3;
        var ups: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        var i: Int = 0;
        var lInfosDoubleUps: Int = this.lInfos.doubleUps;
        while (i < lInfosDoubleUps) {
            i++;
            if (goodUps.length == 0) {
                scroll = this.rseed.arrayPick((cast badUps : Array<Dynamic>));
            } else {
                if (badUps.length == 0) {
                    scroll = this.rseed.arrayPick((cast goodUps : Array<Dynamic>));
                } else {
                    rseed2 = this.rseed;
                    var111 = (rseed2.seed * 16807.0) % 2147483647.0;
                    rseed2.seed = var111;
                    pickGood = ((Std.int(var111) & 1073741823) : Int) % ((goodChance + badChance) : Int) < goodChance;
                    if (pickGood) {
                        scroll = this.rseed.arrayPick((cast goodUps : Array<Dynamic>));
                        badChance *= mul;
                    } else {
                        scroll = this.rseed.arrayPick((cast badUps : Array<Dynamic>));
                        goodChance += add;
                    }
                }
            }
            ups.push(tool.InventItem.fromItem(scroll, null));
        }
        return ups;
    }

    public function initUps(): Array<tool.InventItem> {
        var tripleUpsCnt: Int;
        var var13: String;
        var var67: String;
        var var83: Bool;
        var var120: Bool;
        var ups: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        if (this.isBank) {
            var var33: Int = this.lInfos.tripleUps - 1;
            tripleUpsCnt = (var33 < 0 ? 0 : (var33 > 99999 ? 99999 : var33));
        } else {
            tripleUpsCnt = this.lInfos.tripleUps;
        }
        var i: Int = 0;
        while (i < tripleUpsCnt) {
            i++;
            if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll) {
                var13 = "TwitchAnyUp";
            } else {
                var13 = (this.lInfos.group == 4 ? "AllUp" : "AnyUp");
            }
            ups.push(tool.InventItem.fromItem(var13, null));
        }
        if ((this.lInfos : Data.Level).bonusTripleScrollAfterBC != null && this.user != null && this.user.br_numActivated() >= (this.lInfos : Data.Level).bonusTripleScrollAfterBC.difficultyLevel) {
            if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll) {
                var67 = "TwitchAnyUp";
            } else {
                var67 = (this.lInfos.group == 4 ? "AllUp" : "AnyUp");
            }
            ups.push(tool.InventItem.fromItem(var67, null));
        }
        var concat2: Array<tool.InventItem> = cast ups.concat(this.initDoubleUps());
        ups = concat2;
        var var75: Null<Int> = 13;
        var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
        if (var75 != null) {
            var83 = lInfosFlagsProps.genFlags & 1 << cast(var75, Int) != 0;
        } else {
            if (null != null) {
                var83 = lInfosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var83 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var83 = lInfosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var83 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var83) {
            return concat2;
        }
        var var112: Int = this.lInfos.quarterUpsBC3 + this.lInfos.quarterUpsBC4;
        if (pr.Game.ME != null) {
            var var116: pr.Game = pr.Game.ME;
            var120 = var116.bonusQuarterScrollLevels != null && cast(var116.bonusQuarterScrollLevels.get(this.lInfos.id), Bool);
        } else {
            var120 = false;
        }
        if (var120) {
            var112++;
        }
        i = 0;
        while (i < var112) {
            i++;
            ups.push(tool.InventItem.fromItem("QuarterUp", null));
        }
        return ups;
    }

    public function generateEliteLoot(elites: Array<{ var m: Mob; var r: Room; }>): Void {
        var mLoots: Array<LootType>;
        var length2: Int;
        var hasLoot: Bool;
        var var15: Null<Int>;
        var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var21: Bool;
        var var83: Bool;
        var count: Null<Int>;
        var i: Int;
        var item: tool.InventItem;
        var var20: Bool;
        this.rseed = new Rand(this.baseSeed + 1);
        if (elites.length == 0) {
            return;
        }
        for (elite in elites) {
            mLoots = cast elite.m.loots;
            length2 = mLoots.length;
            hasLoot = mLoots.length > 0;
            if (this.lInfos.group != 4) {
                var15 = 3;
                lInfosFlagsProps = this.lInfos.flagsProps;
                if (null != null) {
                    var21 = lInfosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var15 != null) {
                        var21 = lInfosFlagsProps.lootFlags & 1 << cast(var15, Int) != 0;
                    } else {
                        if (null != null) {
                            var21 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var21 = lInfosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var21 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                var83 = !var21;
            } else {
                var83 = false;
            }
            if (var83) {
                count = (cast Data.mob.byId.get("GenericEliteInfos") : { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).props.cellLoot;
                i = 0;
                while (i < cast(count, Int)) {
                    i++;
                    elite.m.loots.push(LootType.GenericCell);
                }
                this._registerCells(count, "elite");
            }
            if (!hasLoot) {
                if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix) {
                    item = this.pickAny(1, 0, 0);
                } else {
                    item = this.pickAny(1, 0, 10);
                }
                if (item == null) {
                    item = this.pickAny(0, 0, 1);
                }
                this.finalizeItem(item, 2, elite.r, ["mob", "elite"]);
                elite.m.loots.push(LootType.InvItem(item));
            }
        }
        if (this.lFlags & 1 << 0 == 0 && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.legendariesDisabled)) {
            var rseed2: Rand = this.rseed;
            var var148: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var148;
            var20 = ((Std.int(var148) & 1073741823) : Int) % 10007 / 10007.0 < 0.06;
        } else {
            var20 = false;
        }
        if (var20) {
            var mob: { var m: Mob; var r: Room; } = this.rseed.arrayPick((cast elites : Array<Dynamic>));
            item = this.createLegendaryItem(null);
            mob.m.loots.push(LootType.InvItem(item));
        }
    }

    public function generateBossLoot(boss: { var m: Mob; var r: Room; }): Void {
        var nbScrolls: Int;
        var i: Int;
        if (this.lInfos.group == 4) {
            if (this.user != null) {
                for (reward in this.user.getDailyRewards()) {
                    boss.m.loots.push(LootType.Blueprint(reward));
                }
            }
            return;
        }
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            var spawnCond: ((tool.InventItem) -> Bool) = __anon_32427;
            var pool: tool.ItemPool = null;
            var bossRushMainTier: String = pr.Game.ME.bossRush.mainTier;
            pool = switch (bossRushMainTier) {
                case "Survival": this.survivalPool;
                case "Tactic": this.finessePool;
                default: this.brutalityPool;
            }
            var weaponLoot: tool.InventItem = pool.drawCond(function(i: tool.InventItem): Bool {
        var var6: Bool;
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case Weapon(_):
                var6 = true;
            default:
                var6 = false;
        }
        if (var6) {
            return spawnCond(i);
        }
        return false;
    });
            var activeLoot: tool.InventItem = pool.drawCond(function(i: tool.InventItem): Bool {
        var var6: Bool;
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case Active(_):
                var6 = true;
            default:
                var6 = false;
        }
        if (var6) {
            return spawnCond(i);
        }
        return false;
    });
            if (weaponLoot != null) {
                this.finalizeItem(weaponLoot, Std.int(cast 1), boss.r, ["boss"]);
                boss.m.loots.push(LootType.InvItem(weaponLoot));
            }
            if (activeLoot != null) {
                this.finalizeItem(activeLoot, Std.int(cast 1), boss.r, ["boss"]);
                boss.m.loots.push(LootType.InvItem(activeLoot));
            }
            return;
        }
        if (this.lInfos.id != "Observatory" && this.lInfos.id != "QueenArena") {
            if (this.user.br_getDifficulty() >= 3) {
                nbScrolls = this.lInfos.quarterUpsBC3;
                if (this.user.br_getDifficulty() >= 4) {
                    nbScrolls += this.lInfos.quarterUpsBC4;
                }
                i = 0;
                while (i < nbScrolls) {
                    i++;
                    boss.m.loots.push(LootType.InvItem(tool.InventItem.fromItem("QuarterUp", null)));
                }
            }
        } else {
            return;
        }
        if (this.lInfos.id == "Throne") {
            return;
        }
        var loots: Array<tool.InventItem> = [this.pickAny(1, 0, 0), this.pickAny(0, 1, 0)];
        for (item in loots) {
            if (item == null) {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "No item available on boss rewards", c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                }
            } else {
                this.finalizeItem(item, Std.int(cast 1), boss.r, ["boss"]);
                boss.m.loots.push(LootType.InvItem(item));
            }
        }
    }

    public function generateLootOnMobs(): Void {
        var mob1001: Mob;
        var mobEntry: { var m: Mob; var r: Room; };
        var mobs2: Array<{ var m: Mob; var r: Room; }>;
        var mob1001Kind: String;
        var var122: Array<{ var m: Mob; var r: Room; }>;
        var mob1001Kind2: String;
        var var33: Bool;
        var var173: Bool;
        var i: Int;
        var mobPool: Array<{ var m: Mob; var r: Room; }>;
        var total: Float;
        var mob1: { var m: Mob; var r: Room; };
        var mobById: haxe.ds.StringMap<Dynamic>;
        var mob1M: Mob;
        var get2: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var props2: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
        var cellCount: Null<Float>;
        var var42: Null<Float>;
        var rseed2: Rand;
        var var44: Null<Bool>;
        var seed2: Float;
        var var194: Float;
        var var201: Float;
        var seed3: Float;
        var var208: Float;
        var var217: Int;
        var total11: Float;
        var lInfos2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var230: Int;
        var mob1M2: Mob;
        var kind1: String;
        var dataMob: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var data: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var user2: User;
        var userItemMeta: tool.ItemMetaManager;
        var metaItemItem: String;
        var metaItemItem2: String;
        var item: tool.InventItem;
        var var67: Bool;
        var var365: Bool;
        var var69: Bool;
        var var408: Bool;
        var mobById2: haxe.ds.StringMap<Dynamic>;
        var mob1M3: Mob;
        var inf: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var infProps: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
        var total1: Int;
        var var36: Float;
        var user3: User;
        var mob1M4: Mob;
        var mob1M5: Mob;
        var mLoots: Array<LootType>;
        var mobById3: haxe.ds.StringMap<Dynamic>;
        var mob1M6: Mob;
        var get3: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var props3: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
        var var502: Array<Room>;
        var var70: Bool;
        var rseed4: Rand;
        var var520: Array<{ var m: Mob; var r: Room; }>;
        var mob: { var m: Mob; var r: Room; };
        var mobM: Mob;
        var rseed5: Rand;
        var var624: Array<{ var m: Mob; var r: Room; }>;
        var arrayPick2: Dynamic;
        var mobM2: Mob;
        var var777: Bool;
        var rseed8: Rand;
        var seed4: Float;
        var var891: Float;
        var mobEntryM: Mob;
        var rseed9: Rand;
        var seed5: Float;
        var var910: Float;
        this.mobs = ([] : Array<{ var m: Mob; var r: Room; }>);
        var elites: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        var normies: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        var mobByKind: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        var bosses: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        for (room in this.rooms) {
            for (mob1001 in (cast room.mobs : Array<Mob>)) {
                mobEntry = { m: mob1001, r: room };
                mobs2 = cast this.mobs;
                this.mobs.push(mobEntry);
                if (mob1001.kind == "BlackBoilerRoom") {
                    continue;
                }
                if (mob1001.boss) {
                    bosses.push(mobEntry);
                } else {
                    if (mob1001.elite) {
                        elites.push(mobEntry);
                    } else {
                        normies.push(mobEntry);
                    }
                }
                if (!room.isInZBranch() && ((cast Data.mob.byId.get(mob1001.kind) : { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).metaItems.length > 0 || (cast Data.mob.byId.get(mob1001.kind) : { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).blueprints.length > 0 || mob1001.kind == "Earthquaker")) {
                    mob1001Kind = mob1001.kind;
                    if (!mobByKind.exists(mob1001.kind)) {
                        var122 = ([] : Array<{ var m: Mob; var r: Room; }>);
                        mobByKind.set(mob1001.kind, var122);
                    }
                    mob1001Kind2 = mob1001.kind;
                    (mobByKind.get(mob1001.kind) : Array<Dynamic>).push(mobEntry);
                }
            }
        }
        this.generateEliteLoot(elites);
        if (this.lInfos.group == 4 && bosses.length == 0) {
            throw "there is no boss in this Daily Run!";
        }
        for (boss in bosses) {
            this.generateBossLoot(boss);
        }
        if (this.lInfos.group != 4) {
            var var28: Null<Int> = 3;
            var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
            if (null != null) {
                var33 = lInfosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var28 != null) {
                    var33 = lInfosFlagsProps.lootFlags & 1 << cast(var28, Int) != 0;
                } else {
                    if (null != null) {
                        var33 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var33 = lInfosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var33 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            var173 = !var33;
        } else {
            var173 = false;
        }
        if (var173) {
            this.rseed = new Rand(this.baseSeed);
            i = 0;
            var br_getCellMultiplier2: Int = this.user.br_getCellMultiplier();
            while (i < br_getCellMultiplier2) {
                i++;
                mobPool = cast normies.copy();
                total = 0.0;
                var mob1: { var m: Mob; var r: Room; } = null;
                for (mob1_it in mobPool) {
                    mob1 = mob1_it;
                    mobById = Data.mob.byId;
                    mob1M = mob1.m;
                    get2 = mobById.get(mob1.m.kind);
                    props2 = get2.props;
                    cellCount = get2.props.cellRatioCount;
                    if (cellCount == null) {
                        var42 = cast 1;
                    } else {
                        var42 = cellCount;
                    }
                    total += cast(var42, Float);
                }
                rseed2 = this.rseed;
                var44 = true;
                if (var44 == null) {
                    var44 = false;
                }
                seed2 = rseed2.seed;
                var194 = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var194;
                var201 = ((Std.int(var194) & 1073741823) : Int) % 10007 / 10007.0;
                if (cast(var44, Bool)) {
                    seed3 = rseed2.seed;
                    var208 = (rseed2.seed * 16807.0) % 2147483647.0;
                    rseed2.seed = var208;
                    var217 = ((Std.int(var208) & 1073741823) : Int) % 2 * 2 - 1;
                } else {
                    var217 = 1;
                }
                total11 = total * (1.0 + var201 * 0.2 * var217);
                lInfos2 = this.lInfos;
                total11 *= 1.0 + this.lInfos.cellBonus;
                total11 *= 0.25;
                var230 = Std.int((total11 > 0.0 ? total11 + 0.5 : (total11 < 0.0 ? total11 - 0.5 : 0.0)));
                total = var230;
                while (total > 0.0) {
                    if (mobPool.length <= 0) {
                        break;
                    }
                    mob1 = this.rseed.arraySplice((cast mobPool : Array<Dynamic>));
                    this._registerCells(null, "mobs");
                    mob1M2 = mob1.m;
                    mob1.m.loots.push(LootType.GenericCell);
                    total -= 1.0;
                }
                if (total > 0.0) {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string("Couldn't place " + total + " cells"), c: 16711680 });
                    if (null == null) {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    }
                }
            }
        }
        if (this.user != null && this.lInfos.group != 4 && (pr.Game.ME == null || !pr.Game.ME.isBossRush())) {
            var kind: { function hasNext(): Bool; function next(): String; } = mobByKind.keys();
            while (kind.hasNext()) {
                kind1 = kind.next();
                dataMob = Data.mob;
                byId2 = dataMob.byId;
                data = dataMob.byId.get(kind1);
                for (metaItem in data.metaItems) {
                    user2 = this.user;
                    userItemMeta = this.user.itemMeta;
                    metaItemItem = metaItem.item;
                    if (!userItemMeta.hasPermanentItem(metaItem.item) && this.user.br_getDifficulty() >= metaItem.minDifficulty) {
                        metaItemItem2 = metaItem.item;
                        item = tool.InventItem.fromItem(metaItem.item, null);
                        mob1001 = (cast this.rseed.arrayPick((cast mobByKind.get(kind1) : Array<Dynamic>)) : { var m: Mob; var r: Room; }).m;
                        mob1001.loots.push(LootType.InvItem(item));
                    }
                }
            }
        }
        if (this.user != null && this.lInfos.group != 4 && (pr.Game.ME == null || !pr.Game.ME.isBossRush())) {
            var var329: Null<Int> = 7;
            var lInfosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
            if (null != null) {
                var67 = lInfosFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var329 != null) {
                    var67 = lInfosFlagsProps2.lootFlags & 1 << cast(var329, Int) != 0;
                } else {
                    if (null != null) {
                        var67 = lInfosFlagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var67 = lInfosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var67 = null == null || lInfosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            var365 = !var67;
        } else {
            var365 = false;
        }
        if (var365) {
            this.addBlueprintOnBoss(bosses);
            this.addBlueprintOnMobs(mobByKind, (itemKind) -> (cast Data.item.byId.get(itemKind) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group == 13);
            this.addBlueprintOnMobs(mobByKind, (itemKind) -> (cast Data.item.byId.get(itemKind) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group != 13);
        }
        if (this.lInfos.group != 4) {
            var var372: Null<Int> = 3;
            var lInfosFlagsProps3: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
            if (null != null) {
                var69 = lInfosFlagsProps3.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var372 != null) {
                    var69 = lInfosFlagsProps3.lootFlags & 1 << cast(var372, Int) != 0;
                } else {
                    if (null != null) {
                        var69 = lInfosFlagsProps3.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var69 = lInfosFlagsProps3.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var69 = null == null || lInfosFlagsProps3.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            var408 = !var69;
        } else {
            var408 = false;
        }
        if (var408) {
            this.rseed = new Rand(this.baseSeed + 6);
            for (mob1 in this.mobs) {
                mobById2 = Data.mob.byId;
                mob1M3 = mob1.m;
                inf = mobById2.get(mob1.m.kind);
                if (inf.props.cellLoot != null) {
                    infProps = inf.props;
                    total1 = cast(inf.props.cellLoot, Int);
                    if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
                        var36 = total1;
                        user3 = this.user;
                        total1 += Std.int(var36 * (1.0 + this.user.br_numActivated() / 10.0));
                    }
                    i = 0;
                    while (i < total1) {
                        i++;
                        mob1M4 = mob1.m;
                        mob1.m.loots.push(LootType.GenericCell);
                    }
                    this._registerCells(total1, "specificMobs");
                }
            }
        }
        if (mobByKind.exists("Earthquaker")) {
            for (mob1 in (cast mobByKind.get("Earthquaker") : Array<{ var m: Mob; var r: Room; }>)) {
                mob1M5 = mob1.m;
                mLoots = cast mob1.m.loots;
                mobById3 = Data.mob.byId;
                mob1M6 = mob1.m;
                get3 = mobById3.get(mob1.m.kind);
                props3 = get3.props;
                mLoots.push(LootType.HealDrop(cast(get3.props.prct, Float)));
            }
        }
        if (this.lFlags & 1 << 1 == 0) {
            this.rseed = new Rand(this.baseSeed + 7);
            var count: Int = 1;
            var rseed3: Rand = this.rseed;
            var var489: Float = (rseed3.seed * 16807.0) % 2147483647.0;
            rseed3.seed = var489;
            if (((Std.int(var489) & 1073741823) : Int) % 10007 / 10007.0 < 0.05) {
                var502 = ([] : Array<Room>);
                for (var14 in this.rooms) {
                    if (var14.rTemplate == "SwampPantry") {
                        var502.push(var14);
                    }
                }
                var70 = var502.length == 0;
            } else {
                var70 = false;
            }
            if (var70) {
                count++;
            }
            for (i in 0...count) {
                rseed4 = this.rseed;
                var520 = ([] : Array<{ var m: Mob; var r: Room; }>);
                for (var524 in normies) {
                    if (!var524.m.inShrine && var524.m.loots.length == 0 && !var524.r.isInZBranch()) {
                        var520.push(var524);
                    }
                }
                mob = rseed4.arrayPick((cast var520 : Array<Dynamic>));
                if (mob != null) {
                    item = this.pickHealing(100, 30, i > 0);
                    this.finalizeItem(item, null, mob.r, ["mob"]);
                    mobM = mob.m;
                    mob.m.loots.push(LootType.InvItem(item));
                } else {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "No mob for healing", c: 16711680 });
                    if (null == null) {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    }
                }
            }
        }
        if (this.lFlags & 1 << 0 == 0) {
            var extra: RandList = new RandList(this.rseed.random, cast null);
            extra.add(0, 200);
            extra.add(1, 15);
            extra.add(2, 3);
            i = 0;
            var draw2: Null<Int> = extra.draw(null);
            while (i < cast(draw2, Int)) {
                i++;
                rseed5 = this.rseed;
                var624 = ([] : Array<{ var m: Mob; var r: Room; }>);
                for (var629 in normies) {
                    if (!var629.m.inShrine && var629.m.loots.length == 0) {
                        var624.push(var629);
                    }
                }
                arrayPick2 = rseed5.arrayPick((cast var624 : Array<Dynamic>));
                mob = arrayPick2;
                if (mob == null) {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "No mob for random item", c: 16711680 });
                    if (null == null) {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    }
                    break;
                }
                item = this.pickAny(20, 20, (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix ? 0 : 1));
                if (item != null) {
                    this.finalizeItem(item, null, mob.r, ["mob"]);
                    mobM2 = mob.m;
                    mob.m.loots.push(LootType.InvItem(item));
                } else {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "No item available on random mob", c: 16711680 });
                    if (null == null) {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    }
                }
            }
        }
        if (this.lFlags & 1 << 0 == 0) {
            var rseed6: Rand = this.rseed;
            var var767: Float = (rseed6.seed * 16807.0) % 2147483647.0;
            rseed6.seed = var767;
            var777 = ((Std.int(var767) & 1073741823) : Int) % 10007 / 10007.0 <= 0.03;
        } else {
            var777 = false;
        }
        if (var777 && this.lInfos.group != 4) {
            var rseed7: Rand = this.rseed;
            var var785: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
            for (var790 in normies) {
                if (!var790.m.inShrine && var790.m.loots.length == 0 && var790.r.spawnDistance <= 4) {
                    var785.push(var790);
                }
            }
            mob = rseed7.arrayPick((cast var785 : Array<Dynamic>));
            if (mob != null) {
                item = tool.InventItem.fromItem("CellBonus", null);
                this.finalizeItem(item, null, mob.r, ["mob"]);
                mob.m.loots.push(LootType.InvItem(item));
            } else {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "No mob for random item", c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                }
            }
        }
        if (!this.isBank) {
            this.addLevelDesignedLootOnMobs();
        }
        if (this.hasExplorationBonusIncentive) {
            var gems: RandList = new RandList(this.rseed.random, cast null);
            gems.add("BigGem", 1);
            gems.add("MediumGem", 10);
            gems.add("SmallGem", 4);
            for (mobEntry in this.mobs) {
                rseed8 = this.rseed;
                seed4 = rseed8.seed;
                var891 = (rseed8.seed * 16807.0) % 2147483647.0;
                rseed8.seed = var891;
                if (((Std.int(var891) & 1073741823) : Int) % 10007 / 10007.0 < 0.25) {
                    mobEntryM = mobEntry.m;
                    mobEntry.m.loots.push(LootType.GenericCellBonus);
                }
                rseed9 = this.rseed;
                seed5 = rseed9.seed;
                var910 = (rseed9.seed * 16807.0) % 2147483647.0;
                rseed9.seed = var910;
                if (((Std.int(var910) & 1073741823) : Int) % 10007 / 10007.0 < 0.1) {
                    this.addGemToMob(mobEntry, gems.draw(null));
                }
            }
        }
    }

    public function addBlueprintOnBoss(bosses: Array<{ var m: Mob; var r: Room; }>): Void {
        var dataMob: cdb.Types.IndexId<Dynamic, Dynamic>;
        var id2: String;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var data: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var dataGenTags: Int;
        var blueprintAddedCount: Int;
        var dlc2: String;
        var enumFromCdbId: tool.DLCId;
        var var25: Bool;
        var var53: Int;
        var var54: Int;
        var var251: Bool;
        var hasDlc: Bool;
        var var252: Bool;
        var id3: String;
        for (boss in bosses) {
            dataMob = Data.mob;
            id2 = (cast Data.mob.byId.get(boss.m.kind) : { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
            byId2 = dataMob.byId;
            data = dataMob.byId.get(id2);
            dataGenTags = data.genTags;
            if (data.genTags & 1 << 2 == 0) {
                continue;
            }
            blueprintAddedCount = 0;
            for (blueprint in data.blueprints) {
                dlc2 = (blueprint : Data.Mob_blueprints).item.dlc;
                if (dlc2 != null) {
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(dlc2);
                    var25 = tool.DLC.installMaskCacheDirty;
                    if (var25) {
                        var53 = 0;
                        var54 = 1;
                        for (var32 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var32))) {
                                var53 = var53 | var54;
                            }
                            var54 = var54 << 1;
                        }
                        tool.DLC.installMask = var53;
                        var25 = false;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            hasDlc = tool.DLC.installMask & 1 != 0;
                            var251 = hasDlc;
                        case BadSeed:
                            hasDlc = tool.DLC.installMask & 2 != 0;
                            var251 = hasDlc;
                        case FatalFalls:
                            hasDlc = tool.DLC.installMask & 4 != 0;
                            var251 = hasDlc;
                        case TheQueenAndTheSea:
                            hasDlc = tool.DLC.installMask & 8 != 0;
                            var251 = hasDlc;
                        case Purple:
                            hasDlc = tool.DLC.installMask & 16 != 0;
                            var251 = hasDlc;
                        default:
                            var251 = var25;
                    }
                    var252 = var251;
                } else {
                    hasDlc = true;
                    var252 = hasDlc;
                }
                if (var252 && !this.user.itemMeta.hasRevealedItem(blueprint.item) && this.user.br_getDifficulty() >= blueprint.minDifficulty) {
                    id3 = (blueprint : Data.Mob_blueprints).rarity.id;
                    if (id3 == "OverrideLimit") {
                        this.pushBlueprintInLists(boss, blueprint.item);
                    } else {
                        if (blueprintAddedCount == 0) {
                            this.pushBlueprintInLists(boss, blueprint.item);
                            blueprintAddedCount++;
                        }
                    }
                }
            }
        }
    }

    public function addBlueprintOnMobs(mobByKind: haxe.Constraints.IMap<Dynamic, Dynamic>, canDrop: ((String) -> Bool)): Void {
        var data: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var dlc2: String;
        var enumFromCdbId: tool.DLCId;
        var var14: Bool;
        var var57: Int;
        var var58: Int;
        var var1410: Bool;
        var hasDlc: Bool;
        var var1411: Bool;
        var mobEntry: { var m: Mob; var r: Room; };
        var chance2: Float;
        var chance: Float;
        var bpRandList: RandList = new RandList(this.rseed.random, cast null);
        var chanceOfNothing: Float = 1.0;
        var hasAlways: Bool = false;
        var kind: { function hasNext(): Bool; function next(): String; } = mobByKind.keys();
        while (kind.hasNext()) {
            var kind1: String = kind.next();
            data = Data.mob.byId.get(kind1);
            if (data.genTags & 1 << 2 != 0) {
                continue;
            }
            for (blueprint in data.blueprints) {
                dlc2 = (blueprint : Data.Mob_blueprints).item.dlc;
                if (dlc2 != null) {
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(dlc2);
                    var14 = tool.DLC.installMaskCacheDirty;
                    if (var14) {
                        var57 = 0;
                        var58 = 1;
                        for (var35 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var35))) {
                                var57 = var57 | var58;
                            }
                            var58 = var58 << 1;
                        }
                        tool.DLC.installMask = var57;
                        var14 = false;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            hasDlc = tool.DLC.installMask & 1 != 0;
                            var1410 = hasDlc;
                        case BadSeed:
                            hasDlc = tool.DLC.installMask & 2 != 0;
                            var1410 = hasDlc;
                        case FatalFalls:
                            hasDlc = tool.DLC.installMask & 4 != 0;
                            var1410 = hasDlc;
                        case TheQueenAndTheSea:
                            hasDlc = tool.DLC.installMask & 8 != 0;
                            var1410 = hasDlc;
                        case Purple:
                            hasDlc = tool.DLC.installMask & 16 != 0;
                            var1410 = hasDlc;
                        default:
                            var1410 = var14;
                    }
                    var1411 = var1410;
                } else {
                    hasDlc = true;
                    var1411 = hasDlc;
                }
                if (var1411 && !this.user.itemMeta.hasRevealedItem(blueprint.item) && this.user.br_getDifficulty() >= blueprint.minDifficulty && canDrop(blueprint.item)) {
                    if (var1411 && !this.user.itemMeta.hasRevealedItem(blueprint.item) && this.user.br_getDifficulty() >= blueprint.minDifficulty && (blueprint : Data.Mob_blueprints).rarity.id == "OverrideLimit") {
                        for (mobEntry in (cast mobByKind.get(kind1) : Array<{ var m: Mob; var r: Room; }>)) {
                            this.pushBlueprintInLists(mobEntry, blueprint.item);
                        }
                    }
                    chance2 = (blueprint : Data.Mob_blueprints).rarity.chance;
                    if (chance2 >= 1.0) {
                        if (!hasAlways) {
                            bpRandList.clear();
                        }
                        hasAlways = true;
                        bpRandList.add({ mobKind: kind1, itemKind: blueprint.item }, 1);
                    } else {
                        if (!hasAlways) {
                            chance = 1.0 - Math.pow(1.0 - (blueprint : Data.Mob_blueprints).rarity.chance, (mobByKind.get(kind1) : Array<Dynamic>).length);
                            chanceOfNothing -= chance;
                            bpRandList.add({ mobKind: kind1, itemKind: blueprint.item }, Math.round(chance * 100.0));
                        }
                    }
                }
            }
        }
        if (!hasAlways && chanceOfNothing > 0.0) {
            bpRandList.add(null, Math.ceil(chanceOfNothing * 100.0));
        }
        var pickedBp: { var itemKind: String; var mobKind: String; } = bpRandList.draw(null);
        if (pickedBp != null) {
            mobEntry = this.rseed.arraySplice((cast mobByKind.get(pickedBp.mobKind) : Array<Dynamic>));
            if (mobEntry != null) {
                this.pushBlueprintInLists(mobEntry, pickedBp.itemKind);
            }
        }
    }

    public function pushBlueprintInLists(mobEntry: { var m: Mob; var r: Room; }, blueprintKind: String): Void {
        if (Cdb.itemHasTag(Data.item.byId.get(blueprintKind), "FlawlessBlueprint")) {
            mobEntry.m.flawlessLoots.push(LootType.Blueprint(blueprintKind));
        } else {
            mobEntry.m.loots.push(LootType.Blueprint(blueprintKind));
        }
    }

    public function addLevelDesignedLootOnMobs(): Void {
        var dh: tool.DecisionHelper;
        var item3: { var m: Mob; var r: Room; };
        var var58: Bool;
        var var76: tool.DecisionHelper.DecisionElement;
        var rseed2: Rand;
        var var88: Float;
        var var107: tool.DecisionHelper.DecisionElement;
        var mob: { var m: Mob; var r: Room; };
        var item: tool.InventItem;
        var dh1: tool.DecisionHelper;
        var item4: { var m: Mob; var r: Room; };
        var var158: Bool;
        var var176: tool.DecisionHelper.DecisionElement;
        var rseed3: Rand;
        var var191: Float;
        var var213: tool.DecisionHelper.DecisionElement;
        var dh1ElementsCount4: Int;
        var item5: { var m: Mob; var r: Room; };
        var var280: Bool;
        var var298: tool.DecisionHelper.DecisionElement;
        var rseed4: Rand;
        var var313: Float;
        var var335: tool.DecisionHelper.DecisionElement;
        var dh11ElementsCount4: Int;
        var item6: { var m: Mob; var r: Room; };
        var var403: Bool;
        var var421: tool.DecisionHelper.DecisionElement;
        var rseed5: Rand;
        var var436: Float;
        var var458: tool.DecisionHelper.DecisionElement;
        var dhElementsCount7: Int;
        var item7: { var m: Mob; var r: Room; };
        var var542: Bool;
        var var560: tool.DecisionHelper.DecisionElement;
        var rseed6: Rand;
        var var575: Float;
        var var597: tool.DecisionHelper.DecisionElement;
        var selectedMob: { var m: Mob; var r: Room; };
        var dh1ElementsCount8: Int;
        if (this.lInfos.id == "PrisonDepths" || this.lInfos.id == "PrisonCorrupt") {
            this.rseed = new Rand(this.baseSeed + 7);
            dh = new tool.DecisionHelper((cast this.mobs : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var12 in 0...dhElementsCount) {
                if (!dh.all[var12].out) {
                    item3 = dh.all[var12].item;
                    var58 = item3.r.isInZBranch() || item3.m.kind == "BatKamikaze";
                } else {
                    var58 = false;
                }
                if (var58) {
                    dh.all[var12].out = true;
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var67 in 0...dhElementsCount2) {
                if (!dh.all[var67].out) {
                    var76 = dh.all[var67];
                    dh.all[var67].item;
                    rseed2 = this.rseed;
                    var88 = (rseed2.seed * 16807.0) % 2147483647.0;
                    rseed2.seed = var88;
                    var76.score += ((Std.int(var88) & 1073741823) : Int) % 10007 / 10007.0;
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var98 in 0...dhElementsCount3) {
                if (!dh.all[var98].out) {
                    var107 = dh.all[var98];
                    var107.score += ((cast dh.all[var98].item : { var m: Mob; var r: Room; }).r.spawnDistance >= 2 ? 10.0 : 0.0);
                }
            }
            mob = dh.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("PrisonDepthsKey1", null);
                mob.m.loots.push(LootType.InvItem(item));
            }
        }
        if (this.lInfos.id == "SewerDepths") {
            this.rseed = new Rand(this.baseSeed + 7);
            dh1 = new tool.DecisionHelper((cast this.mobs : Array<Dynamic>));
            var dh1ElementsCount: Int = dh1.elementsCount;
            for (var139 in 0...dh1ElementsCount) {
                if (!dh1.all[var139].out) {
                    item4 = dh1.all[var139].item;
                    var158 = item4.r.isInZBranch() || item4.m.kind == "BatKamikaze";
                } else {
                    var158 = false;
                }
                if (var158) {
                    dh1.all[var139].out = true;
                }
            }
            var dh1ElementsCount2: Int = dh1.elementsCount;
            for (var167 in 0...dh1ElementsCount2) {
                if (!dh1.all[var167].out) {
                    var176 = dh1.all[var167];
                    dh1.all[var167].item;
                    rseed3 = this.rseed;
                    var191 = (rseed3.seed * 16807.0) % 2147483647.0;
                    rseed3.seed = var191;
                    var176.score += ((Std.int(var191) & 1073741823) : Int) % 10007 / 10007.0;
                }
            }
            var dh1ElementsCount3: Int = dh1.elementsCount;
            for (var204 in 0...dh1ElementsCount3) {
                if (!dh1.all[var204].out) {
                    var213 = dh1.all[var204];
                    var213.score += ((cast dh1.all[var204].item : { var m: Mob; var r: Room; }).r.spawnDistance >= 2 ? 10.0 : 0.0);
                }
            }
            mob = dh1.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("SewerDepthsKey", null);
                mob.m.loots.push(LootType.InvItem(item));
                dh1ElementsCount4 = dh1.elementsCount;
                for (var238 in 0...dh1ElementsCount4) {
                    if (!dh1.all[var238].out) {
                        if (dh1.all[var238].item == mob) {
                            dh1.all[var238].out = true;
                        }
                    }
                }
            }
            var dh11: tool.DecisionHelper = new tool.DecisionHelper((cast this.mobs : Array<Dynamic>));
            var dh11ElementsCount: Int = dh11.elementsCount;
            for (var261 in 0...dh11ElementsCount) {
                if (!dh11.all[var261].out) {
                    item5 = dh11.all[var261].item;
                    var280 = item5.r.isInZBranch() || item5.m.kind == "BatKamikaze";
                } else {
                    var280 = false;
                }
                if (var280) {
                    dh11.all[var261].out = true;
                }
            }
            var dh11ElementsCount2: Int = dh11.elementsCount;
            for (var289 in 0...dh11ElementsCount2) {
                if (!dh11.all[var289].out) {
                    var298 = dh11.all[var289];
                    dh11.all[var289].item;
                    rseed4 = this.rseed;
                    var313 = (rseed4.seed * 16807.0) % 2147483647.0;
                    rseed4.seed = var313;
                    var298.score += ((Std.int(var313) & 1073741823) : Int) % 10007 / 10007.0;
                }
            }
            var dh11ElementsCount3: Int = dh11.elementsCount;
            for (var326 in 0...dh11ElementsCount3) {
                if (!dh11.all[var326].out) {
                    var335 = dh11.all[var326];
                    var335.score += ((cast dh11.all[var326].item : { var m: Mob; var r: Room; }).r.spawnDistance >= 2 ? 10.0 : 0.0);
                }
            }
            mob = dh11.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("SewerDepthsKey", null);
                mob.m.loots.push(LootType.InvItem(item));
                dh11ElementsCount4 = dh11.elementsCount;
                for (var360 in 0...dh11ElementsCount4) {
                    if (!dh11.all[var360].out) {
                        if (dh11.all[var360].item == mob) {
                            dh11.all[var360].out = true;
                        }
                    }
                }
            }
            dh = new tool.DecisionHelper((cast this.mobs : Array<Dynamic>));
            var dhElementsCount4: Int = dh.elementsCount;
            for (var384 in 0...dhElementsCount4) {
                if (!dh.all[var384].out) {
                    item6 = dh.all[var384].item;
                    var403 = item6.r.isInZBranch() || item6.m.kind == "BatKamikaze";
                } else {
                    var403 = false;
                }
                if (var403) {
                    dh.all[var384].out = true;
                }
            }
            var dhElementsCount5: Int = dh.elementsCount;
            for (var412 in 0...dhElementsCount5) {
                if (!dh.all[var412].out) {
                    var421 = dh.all[var412];
                    dh.all[var412].item;
                    rseed5 = this.rseed;
                    var436 = (rseed5.seed * 16807.0) % 2147483647.0;
                    rseed5.seed = var436;
                    var421.score += ((Std.int(var436) & 1073741823) : Int) % 10007 / 10007.0;
                }
            }
            var dhElementsCount6: Int = dh.elementsCount;
            for (var449 in 0...dhElementsCount6) {
                if (!dh.all[var449].out) {
                    var458 = dh.all[var449];
                    var458.score += ((cast dh.all[var449].item : { var m: Mob; var r: Room; }).r.spawnDistance >= 2 ? 10.0 : 0.0);
                }
            }
            mob = dh.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("SewerDepthsKey", null);
                mob.m.loots.push(LootType.InvItem(item));
                dhElementsCount7 = dh.elementsCount;
                for (var483 in 0...dhElementsCount7) {
                    if (!dh.all[var483].out) {
                        if (dh.all[var483].item == mob) {
                            dh.all[var483].out = true;
                        }
                    }
                }
            }
        }
        if (this.lInfos.id == "Shipwreck" && !this.user.itemMeta.hasUnlockedItem("Trident")) {
            this.rseed = new Rand(this.baseSeed + 7);
            dh1 = new tool.DecisionHelper((cast this.mobs : Array<Dynamic>));
            var dh1ElementsCount5: Int = dh1.elementsCount;
            for (var516 in 0...dh1ElementsCount5) {
                if (!dh1.all[var516].out) {
                    item7 = dh1.all[var516].item;
                    var542 = item7.m.kind == "BatKamikaze" || item7.m.kind == "Rat" || item7.m.kind == "BoilerRoom" || item7.m.kind == "BlackBoilerRoom";
                } else {
                    var542 = false;
                }
                if (var542) {
                    dh1.all[var516].out = true;
                }
            }
            var dh1ElementsCount6: Int = dh1.elementsCount;
            for (var551 in 0...dh1ElementsCount6) {
                if (!dh1.all[var551].out) {
                    var560 = dh1.all[var551];
                    dh1.all[var551].item;
                    rseed6 = this.rseed;
                    var575 = (rseed6.seed * 16807.0) % 2147483647.0;
                    rseed6.seed = var575;
                    var560.score += ((Std.int(var575) & 1073741823) : Int) % 10007 / 10007.0;
                }
            }
            var dh1ElementsCount7: Int = dh1.elementsCount;
            for (var588 in 0...dh1ElementsCount7) {
                if (!dh1.all[var588].out) {
                    var597 = dh1.all[var588];
                    var597.score += ((cast dh1.all[var588].item : { var m: Mob; var r: Room; }).r.spawnDistance >= 2 ? 10.0 : 0.0);
                }
            }
            var i: Int = 0;
            var propsCount: Null<Int> = (cast Data.item.byId.get("TridentMap") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.count;
            var propsBonus: Float = cast((cast Data.item.byId.get("TridentMap") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.bonus, Float);
            var var626: Int = cast(propsCount, Int) + Std.int(propsBonus);
            while (i < var626) {
                i++;
                selectedMob = dh1.getBest();
                if (selectedMob != null) {
                    item = tool.InventItem.fromItem("TridentMapQuarter", null);
                    selectedMob.m.loots.push(LootType.InvItem(item));
                }
                dh1ElementsCount8 = dh1.elementsCount;
                for (var41 in 0...dh1ElementsCount8) {
                    if (!dh1.all[var41].out) {
                        if (dh1.all[var41].item == selectedMob) {
                            dh1.all[var41].out = true;
                        }
                    }
                }
            }
        }
    }

    public function generate(): Void {
        var var20: String = "";
        var var22: ((Dynamic, Dynamic) -> Int);
        var var26: Bool;
        var dhAll: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
        var var199: tool.DecisionHelper.DecisionElement;
        var item7: Dynamic;
        var item8: Room;
        var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
        var var220: tool.DecisionHelper.DecisionElement;
        var item9: Dynamic;
        var item10: Room;
        var var36: Bool;
        var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
        var var229: tool.DecisionHelper.DecisionElement;
        var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
        var var242: tool.DecisionHelper.DecisionElement;
        var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
        var var37: tool.DecisionHelper.DecisionElement;
        var item11: Dynamic;
        var rseed3: Rand;
        var seed2: Float;
        var var256: Float;
        var room: Room;
        var item: tool.InventItem = cast null;
        var rect: tool.CRect;
        var gems: { var gems: Array<tool.InventItem>; var realVal: Int; };
        var xOff: Int;
        var var47: Array<String>;
        var rectCx: Int;
        var rectCx2: Float;
        var rectWid: Int;
        var var336: Int;
        var var337: Int;
        var var338: Int;
        var rectCy: Int;
        var var49: Int;
        var var340: Int;
        var var341: Int;
        var var39: tool.InventItem = cast null;
        var roomRType: String;
        var var391: CustomGameData;
        var var407: CustomGameData;
        var var423: CustomGameData;
        var var55: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var var424: Null<Bool>;
        var var57: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var rawBonuses: Array<Float>;
        var var62: User;
        var var430: Int;
        var var432: Int;
        var var436: Float;
        var itemUpgradeBonus: Int;
        var var446: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var63: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var var447: Null<Int>;
        var var448: Int;
        var hasScroll: Bool;
        var items: Array<tool.InventItem>;
        var var458: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var459: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var var460: Null<Int>;
        var var461: Int;
        var var473: String;
        var var484: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var485: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var hasBlueprint: Bool;
        var ox: Int;
        var var498: Int;
        var var502: Float;
        var var536: Float;
        var var542: Int;
        var var543: Float;
        var var544: Int;
        var var545: Float;
        var var549: Int;
        var var66: Int;
        var var552: Int;
        var var553: Int;
        var var554: Float;
        var var555: Int;
        var var556: Float;
        var var67: LevelMap;
        var var560: Int;
        var var562: Int;
        var var563: Int;
        var var564: Int;
        var var568: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var var569: Null<Bool>;
        var var573: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var580: User;
        var var581: Int;
        var var583: Int;
        var var587: Float;
        var var597: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var598: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var var599: Null<Int>;
        var var600: Int;
        var var605: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var606: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var var607: Null<Bool>;
        var var631: Int;
        var var635: Float;
        var wid: Float;
        var j: Int;
        var var637: Int;
        var bonusItemLevelBank: Int;
        var var653: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var654: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var var655: Null<Bool>;
        var var656: Float;
        var var657: Null<Int>;
        var var661: Float;
        var var662: Float;
        var var663: Null<Int>;
        var var666: hl.NativeArray<String>;
        var var672: Float;
        var var673: Null<Int>;
        var var676: hl.NativeArray<String>;
        var var682: Float;
        var var688: Float;
        var var689: Float;
        var var692: Float;
        var var695: Float;
        var var73: Float;
        var var72: Float;
        var var697: Float;
        var var698: Float;
        var var74: Int;
        var var39102: tool.InventItem;
        var var715: Int;
        var var717: Array<tool.CRect>;
        var var728: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var var729: Null<Bool>;
        var var735: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var var736: Null<Bool>;
        var var742: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var var743: Null<Bool>;
        var var747: Int;
        var var748: Int;
        var var750: Float;
        var var752: Int;
        var var755: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var var756: Null<Bool>;
        var var757: Bool;
        var var786: Bool;
        var var790: Int;
        var var791: Float;
        var var792: Int;
        var var793: Float;
        var var797: Int;
        var var798: Float;
        var var802: Int;
        var var803: Int;
        var var804: Float;
        var var805: Float;
        var var806: Float;
        var var808: Float;
        var var809: Float;
        var var811: Int;
        var var39101: tool.InventItem;
        var var814: Bool;
        var var815: Int;
        var var817: Array<tool.CRect>;
        var iLeft: tool.InventItem = cast null;
        var iRight: tool.InventItem;
        var var859: Array<String>;
        var var861: Int;
        var var862: Float;
        var var863: Int;
        var var864: Float;
        var var868: Int;
        var var871: Int;
        var var872: Int;
        var var884: Array<String>;
        var rectCx3: Float;
        var rectWid2: Int;
        var var902: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var910: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var911: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var916: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var923: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var932: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var933: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var39100: tool.InventItem;
        var dataTruelle: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var user2: User;
        var itemsArray: hl.NativeArray<Dynamic>;
        var lInfos2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var dataTruelle2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var user3: User;
        var itemsArray2: hl.NativeArray<Dynamic>;
        var levelById: haxe.ds.StringMap<Dynamic>;
        var user4: User;
        var userGame: pr.Game;
        var data2: tool.GameData;
        var itemsArray3: hl.NativeArray<Dynamic>;
        var var39106: tool.InventItem;
        var var39105: tool.InventItem;
        var rseed4: Rand;
        var var943: Float;
        var seed3: Float;
        var var948: Float;
        var total: Int;
        var marker: Marker;
        var markerCy: Int;
        var var963: Int;
        var markerHeight: Int;
        var var967: Int;
        var markerCx: Int;
        var xMin: Int;
        var roomX: Int;
        var var971: Int;
        var var972: Int;
        var var973: Int;
        var var974: Float;
        var pack: { var gems: Array<tool.InventItem>; var realVal: Int; };
        var var977: hl.BytesAccess<Int>;
        var xs: Array<Int>;
        var packGems: Array<tool.InventItem>;
        var array2: hl.NativeArray<Dynamic>;
        var var980: Dynamic;
        var var981: hl.BytesAccess<Int>;
        var allocI322: Array<Int>;
        var cx: Null<Int>;
        var var985: hl.NativeArray<String>;
        var var987: Array<String>;
        var arraySplice2: Dynamic;
        var lInfos3: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var roomMap: LevelMap;
        var arraySplice3: Dynamic;
        var lInfos4: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var lInfos5: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var lInfosProps: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var timedScrolls2: Null<Int>;
        var i1001: Int;
        var lInfos6: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var lInfosProps2: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var timedScrolls3: Null<Int>;
        var var1023: String;
        var lInfos7: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var arraySplice4: Dynamic;
        var var1045: Array<String>;
        var var1064: CustomGameData;
        var roomRTemplate: String;
        var data: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<Dynamic>; @:optional var fxEmitters: Array<Dynamic>; @:optional var levels: Array<Dynamic>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<Dynamic>; var status: Int; var structMode: Int; };
        var var1083: CustomGameData;
        var eCustomItemDrop: String;
        var var1101: Array<String>;
        var eId: String;
        var getInfectedFood: ((Bool) -> tool.InventItem);
        var dataRoomLoot: Null<Int>;
        var dataRoomLoot2: Int;
        var weaponPool2: tool.ItemPool;
        var activePool2: tool.ItemPool;
        var var1137: tool.InventItem;
        var weaponPool3: tool.ItemPool;
        var weaponPool4: tool.ItemPool;
        var var1160: Array<String>;
        var dataRoomLoot3: Null<Int>;
        var var1167: String;
        var var1168: String;
        var var1170: String;
        var string2: String;
        var var1172: String;
        var var1185: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var1186: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var1208: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var1209: { var c: Int; var icon: h2d.Tile; var str: String; };
        var markers: Array<Marker>;
        var roomGenData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var markersLength: Int;
        var weaponPool5: tool.ItemPool;
        var var39111: tool.InventItem;
        var roomGenData2: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var markersLength2: Int;
        var weaponPool6: tool.ItemPool;
        var var39112: tool.InventItem;
        var roomGenData3: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var markersLength3: Int;
        var weaponPool7: tool.ItemPool;
        var var39113: tool.InventItem;
        var roomGenData4: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var markersLength4: Int;
        var activePool3: tool.ItemPool;
        var var39114: tool.InventItem;
        var roomGenData5: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var markersLength5: Int;
        var activePool4: tool.ItemPool;
        var roomGenData6: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var markersLength6: Int;
        var activePool5: tool.ItemPool;
        var roomGenData7: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var markersLength7: Int;
        var talismanPool2: tool.ItemPool;
        var rseed5: Rand;
        var rseedRandom: ((Int) -> Int);
        var var1291: Array<Dynamic>;
        var rlist: RandList;
        var var100: __ClosureCtx_18048;
        var var99: (Void -> Void);
        var arraySplice5: Dynamic;
        var markerCx2: Int;
        var var1318: Int;
        var markerCy2: Int;
        var r1: Room;
        var r1GenData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var i: tool.InventItem = cast null;
        var var1341: String;
        var var1342: Dynamic;
        var var1345: Null<Int>;
        var var1349: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var iKind: tool.InventItemKind;
        var var102: h2d.Tile = cast null;
        var isSpotValid: (({ var pf: Platform; var pt: tool.CPoint; }) -> Bool);
        var var1395: Array<{ var pf: Platform; var pt: tool.CPoint; }>;
        var filteredSpots: Array<{ var pf: Platform; var pt: tool.CPoint; }>;
        var rlist1: RandList;
        var draw2: Null<Int>;
        var shopCount: Array<Room>;
        var type: MerchantType;
        var shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>;
        var var1535: CustomGameData;
        var rerolls: Int;
        var var1560: CustomGameData;
        var hasCats: Bool;
        var user5: User;
        var itemMeta2: tool.ItemMetaManager;
        var isActiveType: Bool;
        var roomGenData8: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var genDataForcedMerchantType: MerchantType;
        var roomGenData9: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var string3: String;
        var var1579: String;
        var var1622: MerchantType;
        var roomGenData10: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var string4: String;
        var var1630: String;
        var var1673: MerchantType;
        var var1676: MerchantType;
        var activeGroups2: Array<Int>;
        var var1679: MerchantType;
        var var1680: MerchantType;
        var rseed6: Rand;
        var seed4: Float;
        var var1688: Float;
        var var1696: Float;
        var var1699: pr.Game;
        var shopTypeChance2: Int;
        var shopTypeChance3: Float;
        var var1705: MerchantType;
        var weaponGroups2: Array<Int>;
        var var1709: pr.Game;
        var var1712: MerchantType;
        var activeGroups3: Array<Int>;
        var var1716: pr.Game;
        var merchantKey: tool.InventItem;
        var var1757: CustomGameData;
        var var1759: Array<Int>;
        var categorie: String;
        var shuffle2: Array<Dynamic>;
        var var39119: tool.InventItem = cast null;
        var var1779: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var1780: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var39120: tool.InventItem;
        var var1819: Array<Room>;
        var dh1: tool.DecisionHelper;
        var dh1ElementsCount: Int;
        var dh1All: Array<tool.DecisionHelper.DecisionElement>;
        var var1824: tool.DecisionHelper.DecisionElement;
        var array3: hl.NativeArray<Dynamic>;
        var dh1All2: Array<tool.DecisionHelper.DecisionElement>;
        var var1829: tool.DecisionHelper.DecisionElement;
        var array4: hl.NativeArray<Dynamic>;
        var item12: Dynamic;
        var item13: Room;
        var spawnDistance2: Int;
        var var1840: Bool;
        var dh1All3: Array<tool.DecisionHelper.DecisionElement>;
        var var1842: tool.DecisionHelper.DecisionElement;
        var array5: hl.NativeArray<Dynamic>;
        var dh1ElementsCount2: Int;
        var dh1All4: Array<tool.DecisionHelper.DecisionElement>;
        var var1850: tool.DecisionHelper.DecisionElement;
        var array6: hl.NativeArray<Dynamic>;
        var dh1All5: Array<tool.DecisionHelper.DecisionElement>;
        var var1855: tool.DecisionHelper.DecisionElement;
        var array7: hl.NativeArray<Dynamic>;
        var item14: Dynamic;
        var item15: Room;
        var dh1All6: Array<tool.DecisionHelper.DecisionElement>;
        var var1861: tool.DecisionHelper.DecisionElement;
        var array8: hl.NativeArray<Dynamic>;
        var score2: Float;
        var occupiedRooms2: haxe.ds.ObjectMap<Dynamic,Int>;
        var exists2: Bool;
        var occupiedRooms3: haxe.ds.ObjectMap<Dynamic,Int>;
        var var1868: Null<Int>;
        var var1871: Int;
        var var1872: Int;
        var dh1ElementsCount3: Int;
        var dh1All7: Array<tool.DecisionHelper.DecisionElement>;
        var var1879: tool.DecisionHelper.DecisionElement;
        var array9: hl.NativeArray<Dynamic>;
        var dh1All8: Array<tool.DecisionHelper.DecisionElement>;
        var var1884: tool.DecisionHelper.DecisionElement;
        var array10: hl.NativeArray<Dynamic>;
        var dh1All9: Array<tool.DecisionHelper.DecisionElement>;
        var var1888: tool.DecisionHelper.DecisionElement;
        var array11: hl.NativeArray<Dynamic>;
        var item16: Dynamic;
        var rseed7: Rand;
        var seed5: Float;
        var var1898: Float;
        var score3: Float;
        var var1900: Int;
        var var1901: Int;
        var var1902: Int;
        var best: Dynamic;
        var lKind: Null<Int>;
        var var1910: String;
        var var1911: Dynamic;
        var var1914: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var kind2: tool.InventItemKind;
        var lKind2: Null<Int>;
        var lKind3: Int;
        var var39121: tool.InventItem;
        var weaponPool8: tool.ItemPool;
        var draw3: tool.InventItem;
        var activePool6: tool.ItemPool;
        var draw4: tool.InventItem;
        var var1967: CustomGameData;
        var var1970: Rand;
        var var1971: Float;
        var var1973: Float;
        var var1975: Float;
        var var1976: Int;
        var var1978: Int;
        var var1980: Int;
        var var1983: tool.InventItem;
        var var2005: tool.InventItem;
        var var2007: Int;
        var iKind2: tool.InventItemKind;
        var var2039: String;
        var lInfos8: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var2056: String;
        var lInfos9: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var fromItem2: tool.InventItem;
        var var2068: Array<Dynamic>;
        var lKind4: Null<Int>;
        var var2075: String;
        var var2077: String;
        var var2078: String;
        var var2079: Dynamic;
        var var2082: Null<Int>;
        var var2086: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var kind3: tool.InventItemKind;
        var var2120: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var2121: { var c: Int; var icon: h2d.Tile; var str: String; };
        var lKind5: Null<Int>;
        var var2126: String;
        var var2127: String;
        var string5: String;
        var var2129: String;
        var var2134: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var2135: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var2157: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var2158: { var c: Int; var icon: h2d.Tile; var str: String; };
        var kind4: tool.InventItemKind;
        var var2236: Array<Room>;
        var dh11: tool.DecisionHelper;
        var dh11ElementsCount: Int;
        var dh11All2: Array<tool.DecisionHelper.DecisionElement>;
        var dh11All3: Array<tool.DecisionHelper.DecisionElement>;
        var var2246: tool.DecisionHelper.DecisionElement;
        var item17: Dynamic;
        var dh11All4: Array<tool.DecisionHelper.DecisionElement>;
        var dh11ElementsCount2: Int;
        var dh11All5: Array<tool.DecisionHelper.DecisionElement>;
        var dh11All6: Array<tool.DecisionHelper.DecisionElement>;
        var var2267: tool.DecisionHelper.DecisionElement;
        var item18: Dynamic;
        var item19: Room;
        var dh11All7: Array<tool.DecisionHelper.DecisionElement>;
        var var2273: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var occupiedRooms4: haxe.ds.ObjectMap<Dynamic,Int>;
        var exists3: Bool;
        var occupiedRooms5: haxe.ds.ObjectMap<Dynamic,Int>;
        var var2281: Null<Int>;
        var var2282: Float;
        var dh11ElementsCount3: Int;
        var dh11All8: Array<tool.DecisionHelper.DecisionElement>;
        var dh11All9: Array<tool.DecisionHelper.DecisionElement>;
        var var2293: tool.DecisionHelper.DecisionElement;
        var dh11All10: Array<tool.DecisionHelper.DecisionElement>;
        var var2297: tool.DecisionHelper.DecisionElement;
        var item20: Dynamic;
        var rseed8: Rand;
        var seed6: Float;
        var var2307: Float;
        var score5: Float;
        var var2309: Float;
        var best2: Dynamic;
        var var2316: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var kind5: tool.InventItemKind;
        var i1: tool.InventItem;
        var string6: String;
        var var2357: String;
        var var2359: String;
        var string7: String;
        var var2361: String;
        var var2362: Dynamic;
        var var2365: Null<Int>;
        var var2369: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var i1Kind: tool.InventItemKind;
        var mobById: haxe.ds.StringMap<Dynamic>;
        var m2: Mob;
        var tries: Int;
        var lFlags2: Int;
        var arraySplice6: Dynamic;
        var m: { var m: Mob; var r: Room; };
        var mM: Mob;
        var mLoots: Array<LootType>;
        var var125: LootType;
        var string8: String;
        var var2489: String;
        var var2491: String;
        var string9: String;
        var var2493: String;
        var var2494: Dynamic;
        var var2498: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var kind6: tool.InventItemKind;
        var rseed9: Rand;
        var rseedRandom2: ((Int) -> Int);
        var var2533: Array<Dynamic>;
        var var128: __ClosureCtx_18053;
        var var127: (Void -> Bool);
        var var129: __ClosureCtx_18056;
        var var2539: (Void -> Bool);
        var var2548: Null<Int>;
        var var2563: Int;
        var armoryCheck: Bool;
        var markerCx3: Int;
        var var2606: Int;
        var roomY: Int;
        var var2608: Int;
        var markerKind: String;
        var rseed10: Rand;
        var var2639: Float;
        var var2640: Float;
        var seed7: Float;
        var var2645: Float;
        var var2647: Int;
        var var2648: Int;
        var var2651: Int;
        var lootLevel2: Int;
        var ncells: Int;
        var rseed11: Rand;
        var var2655: Float;
        var var2656: Float;
        var seed8: Float;
        var var2661: Float;
        var var2664: Int;
        var var2665: Int;
        var var2669: Int;
        var rseed12: Rand;
        var var2671: Float;
        var var2672: Float;
        var seed9: Float;
        var var2677: Float;
        var var2680: Int;
        var var2681: Int;
        var var2685: Int;
        var lootLevel3: Int;
        var var2689: Float;
        var var2693: Int;
        var var2696: Int;
        var var2700: Int;
        var var2707: Float;
        var markerCustomId: String;
        var parseInt2: Null<Int>;
        var var2712: Null<Int>;
        var roomRType2: String;
        var roomLoots: Array<RoomLoot>;
        var var2714: RoomLoot;
        var roomMap2: LevelMap;
        var markerItemId: String;
        var var2725: Bool;
        var markerCustomId2: String;
        var var112: Bool;
        var markerItemId2: String;
        var i2: tool.InventItem;
        var affixes: Array<String>;
        var affixName: String;
        var affixesArray: hl.NativeArray<Dynamic>;
        var var2741: Dynamic;
        var wasFound: Bool;
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var all3: Array<Dynamic>;
        var all2: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }>;
        var a: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var canReceiveAffix2: Bool;
        var markerItemId3: String;
        var user6: User;
        var userItemMeta: tool.ItemMetaManager;
        var var2789: CustomGameData;
        var user7: User;
        var userItemMeta2: tool.ItemMetaManager;
        var var2810: CustomGameData;
        var user8: User;
        var userItemMeta3: tool.ItemMetaManager;
        var var2831: CustomGameData;
        var markerItemId4: String;
        var i3: tool.InventItem;
        var var2856: CustomGameData;
        var item1: tool.InventItem;
        var var2859: hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>;
        var all: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var all4: Array<Dynamic>;
        var all5: Array<Dynamic>;
        var var2864: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var array12: hl.NativeArray<Dynamic>;
        var var2866: Dynamic;
        var var2883: CustomGameData;
        var id2: String;
        var var2891: hl.NativeArray<RoomLoot>;
        var var135: Array<RoomLoot>;
        var var139: Array<RoomLoot>;
        var var2894: RoomLoot;
        var var2917: Bool;
        var var2899: tool.InventItem;
        var var2900: Int;
        var var2901: tool.InventItemKind;
        var var2919: Bool;
        var var2921: hl.NativeArray<tool.InventItem>;
        var allItems: Array<tool.InventItem>;
        var var2923: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var allArray: hl.NativeArray<Dynamic>;
        var var2925: Dynamic;
        var id3: String;
        var var2929: Array<tool.InventItem>;
        var dh11All: Array<tool.DecisionHelper.DecisionElement>;
        var var2931: tool.DecisionHelper.DecisionElement;
        var dh11All11: Array<tool.DecisionHelper.DecisionElement>;
        var var2937: tool.DecisionHelper.DecisionElement;
        var score6: Float;
        var dh11All12: Array<tool.DecisionHelper.DecisionElement>;
        var var2943: tool.DecisionHelper.DecisionElement;
        var item21: Dynamic;
        var dh11All13: Array<tool.DecisionHelper.DecisionElement>;
        var var2953: tool.DecisionHelper.DecisionElement;
        var dh11All14: Array<tool.DecisionHelper.DecisionElement>;
        var var2959: tool.DecisionHelper.DecisionElement;
        var dh11All15: Array<tool.DecisionHelper.DecisionElement>;
        var var2964: tool.DecisionHelper.DecisionElement;
        var item22: Dynamic;
        var rseed13: Rand;
        var seed10: Float;
        var var2974: Float;
        var var3005: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3006: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3022: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3023: { var c: Int; var icon: h2d.Tile; var str: String; };
        var i4: tool.InventItem;
        var item2: tool.InventItem;
        var iLevelBonus: Null<Int>;
        var var3053: CustomGameData;
        var var3063: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3064: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var142: hl.Ref<Int>;
        var var3068: hl.Bytes;
        var var3070: String;
        var var3072: String;
        var var3073: hl.Ref<Int>;
        var var3074: hl.Bytes;
        var var3076: String;
        var string10: String;
        var var3078: String;
        var var3081: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3082: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3098: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3099: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3057: hl.NativeArray<String>;
        var var3059: Array<String>;
        var var3116: CustomGameData;
        var var3120: hl.NativeArray<String>;
        var var3126: hl.NativeArray<String>;
        var var3135: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3136: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3140: hl.Ref<Int>;
        var var3141: hl.Bytes;
        var var3143: String;
        var var3145: String;
        var var3146: hl.Ref<Int>;
        var var3147: hl.Bytes;
        var var3149: String;
        var string11: String;
        var var3151: String;
        var var3154: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3155: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3171: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3172: { var c: Int; var icon: h2d.Tile; var str: String; };
        var rseed14: Rand;
        var seed11: Float;
        var var3180: Float;
        var var3181: Float;
        var gem1: tool.InventItem;
        var var3190: hl.NativeArray<String>;
        var var3192: Array<String>;
        var rseed15: Rand;
        var seed12: Float;
        var var3201: Float;
        var var3202: Float;
        var item3: tool.InventItem;
        var var3213: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3214: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3218: hl.Ref<Int>;
        var var3219: hl.Bytes;
        var var3221: String;
        var var3223: String;
        var var3224: hl.Ref<Int>;
        var var3225: hl.Bytes;
        var var3227: String;
        var string12: String;
        var var3229: String;
        var var3232: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3233: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3249: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3250: { var c: Int; var icon: h2d.Tile; var str: String; };
        var rseed16: Rand;
        var seed13: Float;
        var var3257: Float;
        var var3258: Float;
        var gem2: tool.InventItem;
        var var3267: hl.NativeArray<String>;
        var var3269: Array<String>;
        var user9: User;
        var var3288: CustomGameData;
        var item4: tool.InventItem;
        var var3293: hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var all6: Array<Dynamic>;
        var all7: Array<Dynamic>;
        var var3298: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var array13: hl.NativeArray<Dynamic>;
        var var3300: Dynamic;
        var var3308: hl.NativeArray<tool.InventItem>;
        var var3310: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var allArray2: hl.NativeArray<Dynamic>;
        var var3312: Dynamic;
        var id4: String;
        var var3316: Array<tool.InventItem>;
        var dh11All16: Array<tool.DecisionHelper.DecisionElement>;
        var var3319: tool.DecisionHelper.DecisionElement;
        var dh11All17: Array<tool.DecisionHelper.DecisionElement>;
        var var3325: tool.DecisionHelper.DecisionElement;
        var score7: Float;
        var dh11All18: Array<tool.DecisionHelper.DecisionElement>;
        var var3331: tool.DecisionHelper.DecisionElement;
        var item23: Dynamic;
        var dh11All19: Array<tool.DecisionHelper.DecisionElement>;
        var var3341: tool.DecisionHelper.DecisionElement;
        var dh11All20: Array<tool.DecisionHelper.DecisionElement>;
        var var3347: tool.DecisionHelper.DecisionElement;
        var dh11All21: Array<tool.DecisionHelper.DecisionElement>;
        var var3352: tool.DecisionHelper.DecisionElement;
        var item24: Dynamic;
        var rseed17: Rand;
        var seed14: Float;
        var var3362: Float;
        var armory2: Bool;
        var var3394: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3395: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3411: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3412: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3429: CustomGameData;
        var item5: tool.InventItem;
        var var3448: CustomGameData;
        var itemIsLocked2: Bool;
        var var3456: hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>;
        var var3458: cdb.Types.IndexId<Dynamic, Dynamic>;
        var var3459: Array<Dynamic>;
        var var3460: Array<Dynamic>;
        var var3461: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var3462: hl.NativeArray<Dynamic>;
        var var3463: Dynamic;
        var var3480: CustomGameData;
        var var3498: hl.NativeArray<tool.InventItem>;
        var var3500: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var3501: hl.NativeArray<Dynamic>;
        var var3502: Dynamic;
        var var3506: Array<tool.InventItem>;
        var var3507: Array<tool.DecisionHelper.DecisionElement>;
        var var3509: tool.DecisionHelper.DecisionElement;
        var var3513: Array<tool.DecisionHelper.DecisionElement>;
        var var3515: tool.DecisionHelper.DecisionElement;
        var var3518: Float;
        var var3519: Array<tool.DecisionHelper.DecisionElement>;
        var var3521: tool.DecisionHelper.DecisionElement;
        var var3524: Dynamic;
        var var3525: tool.InventItem;
        var var3529: Array<tool.DecisionHelper.DecisionElement>;
        var var3531: tool.DecisionHelper.DecisionElement;
        var var3535: Array<tool.DecisionHelper.DecisionElement>;
        var var3537: tool.DecisionHelper.DecisionElement;
        var var3540: Array<tool.DecisionHelper.DecisionElement>;
        var var3542: tool.DecisionHelper.DecisionElement;
        var var3545: Dynamic;
        var var3547: Rand;
        var var3548: Float;
        var var3550: Float;
        var var3552: Float;
        var var3478: pr.Game;
        var id5: String;
        var var3586: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3587: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3603: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3604: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3622: CustomGameData;
        var user10: User;
        var hasUnlockedItem2: Bool;
        var var3645: CustomGameData;
        var var3649: hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var all8: Array<Dynamic>;
        var all9: Array<Dynamic>;
        var var3654: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var array14: hl.NativeArray<Dynamic>;
        var var3656: Dynamic;
        var var3673: CustomGameData;
        var id6: String;
        var var3693: hl.NativeArray<tool.InventItem>;
        var var3695: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var allArray3: hl.NativeArray<Dynamic>;
        var var3697: Dynamic;
        var id7: String;
        var var3700: Array<tool.InventItem>;
        var dh11All22: Array<tool.DecisionHelper.DecisionElement>;
        var var3703: tool.DecisionHelper.DecisionElement;
        var dh11All23: Array<tool.DecisionHelper.DecisionElement>;
        var var3709: tool.DecisionHelper.DecisionElement;
        var score8: Float;
        var dh11All24: Array<tool.DecisionHelper.DecisionElement>;
        var var3715: tool.DecisionHelper.DecisionElement;
        var item25: Dynamic;
        var dh11All25: Array<tool.DecisionHelper.DecisionElement>;
        var var3724: tool.DecisionHelper.DecisionElement;
        var dh11All26: Array<tool.DecisionHelper.DecisionElement>;
        var var3730: tool.DecisionHelper.DecisionElement;
        var dh11All27: Array<tool.DecisionHelper.DecisionElement>;
        var var3735: tool.DecisionHelper.DecisionElement;
        var item26: Dynamic;
        var rseed18: Rand;
        var seed15: Float;
        var var3744: Float;
        var best3: Dynamic;
        var var3774: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3775: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3791: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3792: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3809: CustomGameData;
        var item6: tool.InventItem;
        var var3828: CustomGameData;
        var itemIsLocked3: Bool;
        var var3835: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var3845: CustomGameData;
        var var3846: CGPreset;
        var var3849: hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>;
        var var3851: cdb.Types.IndexId<Dynamic, Dynamic>;
        var var3852: Array<Dynamic>;
        var var3853: Array<Dynamic>;
        var var3854: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var3855: hl.NativeArray<Dynamic>;
        var var3856: Dynamic;
        var var3873: CustomGameData;
        var var3891: hl.NativeArray<tool.InventItem>;
        var var3893: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var3894: hl.NativeArray<Dynamic>;
        var var3895: Dynamic;
        var var3899: Array<tool.InventItem>;
        var var3900: Array<tool.DecisionHelper.DecisionElement>;
        var var3902: tool.DecisionHelper.DecisionElement;
        var var3906: Array<tool.DecisionHelper.DecisionElement>;
        var var3908: tool.DecisionHelper.DecisionElement;
        var var3911: Float;
        var var3912: Array<tool.DecisionHelper.DecisionElement>;
        var var3914: tool.DecisionHelper.DecisionElement;
        var var3917: Dynamic;
        var var3918: tool.InventItem;
        var var3922: Array<tool.DecisionHelper.DecisionElement>;
        var var3924: tool.DecisionHelper.DecisionElement;
        var var3928: Array<tool.DecisionHelper.DecisionElement>;
        var var3930: tool.DecisionHelper.DecisionElement;
        var var3933: Array<tool.DecisionHelper.DecisionElement>;
        var var3935: tool.DecisionHelper.DecisionElement;
        var var3938: Dynamic;
        var var3940: Rand;
        var var3941: Float;
        var var3943: Float;
        var var3945: Float;
        var var3843: pr.Game;
        var var3871: pr.Game;
        var id8: String;
        var var3979: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3980: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3996: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3997: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var4045: CustomGameData;
        var hasCustomForgePrct2: Bool;
        var maxUpLevelOnStartItems: Int;
        var var4054: Int;
        var var4070: CustomGameData;
        var var61: Array<Float>;
        var var4071: Float;
        var var4083: CustomGameData;
        var var4084: Array<Float>;
        var r: Float;
        var var4091: hl.NativeArray<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var var4092: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var var4093: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var var144: { var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; };
        var var4094: hl.NativeArray<Dynamic>;
        var var4095: Dynamic;
        var upLoots: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var var4108: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var var4109: Rand;
        var var4110: ((Int) -> Int);
        var var4111: Float;
        var n: Int;
        var var4114: hl.Ref<Int>;
        var var4115: hl.Bytes;
        var var4117: String;
        var var4119: String;
        var var4121: String;
        var var4122: String;
        var var4124: String;
        var var4125: hl.Ref<Int>;
        var var4126: hl.Bytes;
        var var4128: String;
        var var4130: String;
        var var4131: hl.Ref<Int>;
        var var4132: hl.Bytes;
        var var4134: String;
        var var4136: String;
        var var4138: Float;
        var var4139: Null<Int>;
        var var4140: Null<Int>;
        var var4144: Float;
        var var4147: Float;
        var var4148: Float;
        var var4150: Float;
        var var4151: Float;
        var var4152: Float;
        var var4155: Float;
        var var4158: Float;
        var var4160: hl.Ref<Int>;
        var var4161: hl.Bytes;
        var var4163: String;
        var var4165: String;
        var var4166: Dynamic;
        var var145: SpriteLib;
        var var4170: h2d.Tile;
        var var4172: Null<Int>;
        var var4175: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var4176: tool.InventItemKind;
        var var4209: Rand;
        var var4210: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var var4211: Dynamic;
        var l1: { var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; };
        var var4213: Array<{ var m: MerchantData; var r: Room; }>;
        var s: { var m: MerchantData; var r: Room; };
        var var152: MerchantData;
        var old: Int;
        var var4068: pr.Game;
        var var4081: pr.Game;
        var user11: User;
        var var4261: Bool;
        this.rseed = new Rand(this.baseSeed);
        this.lFlags = this.lInfos.flagsProps.lootFlags;
        var upgrades: Int = 0;
        var alreadyPlacedGold: Float = 0.0;
        this.initPools();
        this.initLegendayPool();
        this.initAllGems();
        var var8: Array<Room> = ([] : Array<Room>);
        for (var16 in this.rooms) {
            var20 = "Combat";
            if (var16.rType != "Combat" && var16.rType != "Corridor") {
                continue;
            }
            var8.push(var16);
        }
        var lootRooms: Array<Room> = var8;
        if (((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance)) == null) {
            var22 = null;
        } else {
            var22 = (a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance);
        }
        lootRooms.sort(var22);
        this.initHiddenBlocks();
        var ups: Array<tool.InventItem> = this.initUps();
        this.generateLootOnMobs();
        this.rseed = new Rand(this.baseSeed + 12);
        if (this.lFlags & 1 << 0 == 0) {
            var rseed2: Rand = this.rseed;
            var var174: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var174;
            var26 = ((Std.int(var174) & 1073741823) : Int) % 10007 / 10007.0 < 0.2;
        } else {
            var26 = false;
        }
        if (var26 && this.lInfos.group != 3 && this.lInfos.group != 4 && (pr.Game.ME == null || !pr.Game.ME.isBossRush())) {
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.rooms : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var193 in 0...dhElementsCount) {
                dhAll = cast dh.all;
                var26 = dh.all[var193].out;
                if (!var26) {
                    dhAll2 = cast dh.all;
                    var199 = dh.all[var193];
                    item7 = var199.item;
                    item8 = var199.item;
                    if (item8.spawnDistance <= 1) {
                        dhAll3 = cast dh.all;
                        dh.all[var193].out = true;
                    }
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var212 in 0...dhElementsCount2) {
                dhAll4 = cast dh.all;
                if (!dh.all[var212].out) {
                    dhAll5 = cast dh.all;
                    var220 = dh.all[var212];
                    item9 = var220.item;
                    item10 = var220.item;
                    var20 = "Combat";
                    var36 = item10.rType == "Combat" || item10.rType == "Corridor";
                    var36 = !var36;
                } else {
                    var36 = false;
                }
                if (var36) {
                    dhAll6 = cast dh.all;
                    var229 = dh.all[var212];
                    var36 = true;
                    var229.out = true;
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var234 in 0...dhElementsCount3) {
                dhAll7 = cast dh.all;
                if (!dh.all[var234].out) {
                    dhAll8 = cast dh.all;
                    var242 = dh.all[var234];
                    dhAll9 = cast dh.all;
                    var37 = dh.all[var234];
                    item11 = var37.item;
                    var37.item;
                    rseed3 = this.rseed;
                    seed2 = rseed3.seed;
                    var256 = (rseed3.seed * 16807.0) % 2147483647.0;
                    rseed3.seed = var256;
                    var242.score += ((Std.int(var256) & 1073741823) : Int) % 10007 / 10007.0 * 3.0;
                }
            }
            room = dh.getBest();
            if (room != null) {
                if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix) {
                    item = this.pickAny(1, 0, 0);
                } else {
                    item = null;
                }
                if (item == null) {
                    item = this.pickAny(0, 0, 1);
                }
                this.finalizeItem(item, 2, room, ["portal"]);
                room.secretLevels.push(item);
            }
        }
        this.rseed = new Rand(this.baseSeed + 2);
        var room: Room = null;
        for (room_it in this.rooms) {
            room = room_it;
            var20 = "BaseZChallengeTreasure";
            if (room.rTemplate == "BaseZChallengeTreasure") {
                var20 = null;
                rect = room.getMarkerRect("SpecialEquipment", null);
                gems = this.createGemPack(Std.int(cast 1000), 5);
                xOff = -2;
                var gem: tool.InventItem = null;
                for (gem_it in gems.gems) {
                    gem = gem_it;
                    var47 = ["zChallenge"];
                    item = this.finalizeItem(gem, null, room, var47);
                    rectCx = rect.cx;
                    rectCx2 = rect.cx;
                    rectWid = rect.wid;
                    var336 = Std.int(rectCx2 + rect.wid * 0.5);
                    var337 = xOff;
                    xOff++;
                    var338 = var336 + var337;
                    rectCy = rect.cy;
                    var49 = rect.hei;
                    var340 = rectCy + var49;
                    var49 = 1;
                    var341 = var340 - var49;
                    this.addFreeItemAt(room, var338, var341, item, null);
                }
                var39 = gem;
            } else {
                var39 = item;
            }
            roomRType = room.rType;
            switch (roomRType) {
                case "CursedTreasure":
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var391 = pr.Game.ME.data.cgData;
                        } else {
                            var391 = null;
                        }
                        if (!var391.freeObjectDisabled) {
                            this.fillRoomLootsWithCursedChestContent(room);
                        }
                    } else {
                        this.fillRoomLootsWithCursedChestContent(room);
                    }
                case "Lore":
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var407 = pr.Game.ME.data.cgData;
                        } else {
                            var407 = null;
                        }
                        if (!var407.freeObjectDisabled) {
                            this.fillSpecificLoreRoomTemplateWithLoots(room);
                        }
                    } else {
                        this.fillSpecificLoreRoomTemplateWithLoots(room);
                    }
                    this.fillMandatoryLootsInLoreRooms(room);
                case "MultiTreasure":
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var423 = pr.Game.ME.data.cgData;
                        } else {
                            var423 = null;
                        }
                        var26 = var423.freeObjectDisabled;
                        if (!var26) {
                            var55 = room.genData;
                            var424 = var55.timedMultiTreasure;
                            if (var424 == true) {
                                if (Data.truelle == null) {
                                    var57 = null;
                                } else {
                                    var57 = Data.truelle.byId.get("TimedDoorItemUpgradeBonus");
                                }
                                if (var57 == null) {
                                    rawBonuses = null;
                                } else {
                                    rawBonuses = var57.value0;
                                }
                                var62 = this.user;
                                var430 = var62.br_getDifficulty();
                                if (var430 >= rawBonuses.length) {
                                    var432 = rawBonuses.length;
                                    var436 = rawBonuses[rawBonuses.length - 1];
                                } else {
                                    var436 = rawBonuses[this.user.br_getDifficulty()];
                                }
                                itemUpgradeBonus = Std.int(var436);
                                var446 = this.lInfos;
                                var63 = var446.props;
                                var447 = var63.timedScrolls;
                                var448 = cast(var447, Int);
                                hasScroll = var448 > 0;
                                items = ([] : Array<tool.InventItem>);
                                var39 = this.pickAny(1, 0, 0);
                                items.push(var39);
                                var458 = this.lInfos;
                                var459 = var458.props;
                                var460 = var459.timedScrolls;
                                var461 = cast(var460, Int);
                                if (var461 > 0) {
                                    if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll) {
                                        var473 = "TwitchAnyUp";
                                    } else {
                                        var473 = (this.lInfos.group == 4 ? "AllUp" : "AnyUp");
                                    }
                                    var39 = tool.InventItem.fromItem(var473, null);
                                    items.push(var39);
                                } else {
                                    var39 = this.pickAny(0, 0, 1);
                                    items.push(var39);
                                }
                                var484 = this.lInfos;
                                var485 = var484.props;
                                hasBlueprint = var485.timedBlueprint != null && !this.user.itemMeta.hasRevealedItem(this.lInfos.props.timedBlueprint);
                                if (!hasBlueprint) {
                                    var39 = this.pickAny(0, 1, 0);
                                    items.push(var39);
                                }
                                var20 = null;
                                rect = room.getMarkerRect("SpecialEquipment", null);
                                ox = -4;
                                var498 = 0;
                                while (true) {
                                    var49 = items.length;
                                    if (var498 >= var49) {
                                        break;
                                    }
                                    var49 = items.length;
                                    if ((var498 : UInt) >= (var49 : UInt)) {
                                        item = null;
                                    } else {
                                        item = items[var498];
                                    }
                                    var498++;
                                    if (item == null) {
                                        continue;
                                    }
                                    var502 = cast 0;
                                    if (var502 != 0.0) {
                                        this.finalizeItem(item, Std.int(cast 2), room, ["multiTreas", "timed", "colorless"]);
                                    } else {
                                        this.finalizeItem(item, Std.int(cast 2), room, ["multiTreas", "timed"]);
                                    }
                                    var49 = 0;
                                    if (var49 < itemUpgradeBonus && item.canBeForged()) {
                                        this.upgradeAndRerollItem(item, itemUpgradeBonus);
                                    }
                                    var536 = cast 0;
                                    if (var536 != 0.0 && item.canReceiveAffix("Colorless")) {
                                        item.addAffix("Colorless");
                                    }
                                    var542 = rect.cx;
                                    var543 = var542;
                                    var544 = rect.wid;
                                    var545 = var544;
                                    var549 = Std.int(var543 + var545 * 0.5);
                                    var49 = rect.cy;
                                    var66 = rect.hei;
                                    var49 += var66;
                                    var66 = 1;
                                    var49 -= var66;
                                    this.addFreeItemAt(room, var549 + ox, var49, item, null);
                                    var49 = 4;
                                    var552 = ox + var49;
                                    ox = var552;
                                }
                                if (hasBlueprint) {
                                    var553 = rect.cx;
                                    var554 = var553;
                                    var555 = rect.wid;
                                    var556 = var555;
                                    var67 = room.map;
                                    var560 = Std.int(var554 + var556 * 0.5);
                                    var562 = rect.cy;
                                    var49 = rect.hei;
                                    var563 = var562 + var49;
                                    var49 = 1;
                                    var564 = var563 - var49;
                                    this.addBlueprintAt(var67, var560 + ox, var564, this.lInfos.props.timedBlueprint, false, false);
                                }
                            } else {
                                var568 = room.genData;
                                var569 = var568.killsMultiTreasure;
                                if (var569 == true) {
                                    if (Data.truelle == null) {
                                        var573 = null;
                                    } else {
                                        var573 = Data.truelle.byId.get("TimedDoorItemUpgradeBonus");
                                    }
                                    if (var573 == null) {
                                        rawBonuses = null;
                                    } else {
                                        rawBonuses = var573.value0;
                                    }
                                    var580 = this.user;
                                    var581 = var580.br_getDifficulty();
                                    if (var581 >= rawBonuses.length) {
                                        var583 = rawBonuses.length;
                                        var587 = rawBonuses[rawBonuses.length - 1];
                                    } else {
                                        var587 = rawBonuses[this.user.br_getDifficulty()];
                                    }
                                    itemUpgradeBonus = Std.int(var587);
                                    var597 = this.lInfos;
                                    var598 = var597.props;
                                    var599 = var598.timedScrolls;
                                    var600 = cast(var599, Int);
                                    hasScroll = var600 > 0;
                                    items = ([] : Array<tool.InventItem>);
                                    var605 = this.lInfos;
                                    var606 = var605.props;
                                    var607 = var606.perfectKillsBetterReward;
                                    var36 = cast(var607, Bool);
                                    if (var36) {
                                        var39 = this.pickAny(4, 5, 0);
                                        items.push(var39);
                                    } else {
                                        var39 = this.pickAny(1, 0, 0);
                                        items.push(var39);
                                        var39 = this.pickAny(1, 1, 1);
                                        items.push(var39);
                                        var39 = this.pickAny(0, 1, 0);
                                        items.push(var39);
                                    }
                                    var20 = null;
                                    rect = room.getMarkerRect("SpecialEquipment", null);
                                    var631 = items.length;
                                    var635 = 6 * (items.length - 1);
                                    wid = (var635 < 12.0 ? var635 : 12.0);
                                    j = 0;
                                    var637 = 0;
                                    while (true) {
                                        var49 = items.length;
                                        if (var637 >= var49) {
                                            break;
                                        }
                                        var49 = items.length;
                                        if ((var637 : UInt) >= (var49 : UInt)) {
                                            item = null;
                                        } else {
                                            item = items[var637];
                                        }
                                        var637++;
                                        if (item == null) {
                                            continue;
                                        }
                                        if (this.isBankTransition && this.user.game.data.bankReplacedLevel != null) {
                                            bonusItemLevelBank = (cast Data.level.byId.get(this.user.game.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).baseLootLevel;
                                        } else {
                                            bonusItemLevelBank = 0;
                                        }
                                        var653 = this.lInfos;
                                        var654 = var653.props;
                                        var655 = var654.perfectKillsBetterReward;
                                        var36 = cast(var655, Bool);
                                        if (var36) {
                                            var49 = 2;
                                            var656 = var49;
                                            var49 = Std.int(var656);
                                            var657 = var49;
                                            this.finalizeLegendaryItem(item, var657, false, null, null);
                                        } else {
                                            var49 = 0;
                                            var661 = var49;
                                            if (var661 != 0.0) {
                                                var49 = 2;
                                                var662 = var49;
                                                var49 = Std.int(var662);
                                                var49 += bonusItemLevelBank;
                                                var663 = var49;
                                                var49 = 3;
                                                var666 = new hl.NativeArray<String>(var49);
                                                var49 = 0;
                                                var666[var49] = "multiTreas";
                                                var49 = 1;
                                                var666[var49] = "kills";
                                                var49 = 2;
                                                var666[var49] = "colorless";
                                                this.finalizeItem(item, var663, room, cast hl.types.ArrayObj.alloc(var666));
                                            } else {
                                                var49 = 2;
                                                var672 = var49;
                                                var49 = Std.int(var672);
                                                var49 += bonusItemLevelBank;
                                                var673 = var49;
                                                var49 = 2;
                                                var676 = new hl.NativeArray<String>(var49);
                                                var49 = 0;
                                                var676[var49] = "multiTreas";
                                                var49 = 1;
                                                var676[var49] = "kills";
                                                this.finalizeItem(item, var673, room, cast hl.types.ArrayObj.alloc(var676));
                                            }
                                            var66 = 0;
                                            if (var66 < itemUpgradeBonus && item.canBeForged()) {
                                                this.upgradeAndRerollItem(item, itemUpgradeBonus);
                                            }
                                            var49 = 0;
                                            var682 = var49;
                                            if (var682 != 0.0 && item.canReceiveAffix("Colorless")) {
                                                item.addAffix("Colorless");
                                            }
                                        }
                                        var49 = rect.cx;
                                        var688 = var49;
                                        var49 = rect.wid;
                                        var689 = var49;
                                        var49 = Std.int(var688 + var689 * 0.5);
                                        var692 = var49;
                                        var49 = items.length;
                                        var66 = 1;
                                        var49 -= var66;
                                        var695 = var49;
                                        var73 = j;
                                        var72 = wid * var73;
                                        var697 = (var695 < 1.0 ? 1.0 : var695);
                                        var698 = var72 / var697;
                                        var49 = Std.int(var692 - wid * 0.5 + var698);
                                        var66 = rect.cy;
                                        var74 = rect.hei;
                                        var66 += var74;
                                        var74 = 1;
                                        var66 -= var74;
                                        this.addFreeItemAt(room, var49, var66, item, null);
                                        j++;
                                    }
                                    var39102 = item;
                                } else {
                                    if (pr.Game.ME != null && pr.Game.ME.isBossRush() && this.user.game.bossRush.currentStage == 0 || room.genData.brLegendaryMultiTreasure == true) {
                                        rect = room.getMarkerRect("SpecialEquipment", null);
                                        var715 = 0;
                                        var20 = null;
                                        var717 = room.getMarkerRects("SpecialEquipment", null);
                                        while (true) {
                                            if (var715 >= var717.length) {
                                                break;
                                            }
                                            rect = var717[var715];
                                            var715++;
                                            items = ([] : Array<tool.InventItem>);
                                            var728 = room.genData;
                                            var729 = var728.brLegendaryMultiTreasure;
                                            var39 = this.pickAny(1, 0, 0, var729);
                                            items.push(var39);
                                            var735 = room.genData;
                                            var736 = var735.brLegendaryMultiTreasure;
                                            var39 = this.pickAny(1, 1, 0, var736);
                                            items.push(var39);
                                            var742 = room.genData;
                                            var743 = var742.brLegendaryMultiTreasure;
                                            var39 = this.pickAny(0, 1, 0, var743);
                                            items.push(var39);
                                            j = 0;
                                            var747 = items.length;
                                            var49 = 1;
                                            var748 = var747 - var49;
                                            var750 = 6 * var748;
                                            wid = (var750 < 12.0 ? var750 : 12.0);
                                            var752 = 0;
                                            while (true) {
                                                var49 = items.length;
                                                if (var752 >= var49) {
                                                    break;
                                                }
                                                var49 = items.length;
                                                if ((var752 : UInt) >= (var49 : UInt)) {
                                                    item = null;
                                                } else {
                                                    item = items[var752];
                                                }
                                                var752++;
                                                if (item == null) {
                                                    continue;
                                                }
                                                var755 = room.genData;
                                                var756 = var755.brLegendaryMultiTreasure;
                                                var757 = cast(var756, Bool);
                                                if (var757) {
                                                    this.finalizeLegendaryItem(item, 1, room, ["multiTreas", "kills", "colorless"]);
                                                } else {
                                                    this.finalizeItem(item, 1, room, ["multiTreas", "kills", "colorless"]);
                                                }
                                                var786 = item.canReceiveAffix("Colorless");
                                                if (var786) {
                                                    item.addAffix("Colorless");
                                                }
                                                var790 = rect.cx;
                                                var791 = var790;
                                                var792 = rect.wid;
                                                var793 = var792;
                                                var797 = Std.int(var791 + var793 * 0.5);
                                                var798 = var797;
                                                var802 = items.length;
                                                var49 = 1;
                                                var803 = var802 - var49;
                                                var804 = var803;
                                                var805 = j;
                                                var806 = wid * var805;
                                                var808 = (var804 < 1.0 ? 1.0 : var804);
                                                var809 = var806 / var808;
                                                var811 = Std.int(var798 - wid * 0.5 + var809);
                                                var49 = rect.cy;
                                                var66 = rect.hei;
                                                var49 += var66;
                                                var66 = 1;
                                                var49 -= var66;
                                                this.addFreeItemAt(room, var811, var49, item, null);
                                                j++;
                                            }
                                        }
                                        var39101 = item;
                                    } else {
                                        var20 = null;
                                        var814 = room.hasMarker("FixedLoot", null);
                                        if (!var814) {
                                            var815 = 0;
                                            var20 = null;
                                            var817 = room.getMarkerRects("SpecialEquipment", null);
                                            while (true) {
                                                if (var815 >= var817.length) {
                                                    break;
                                                }
                                                rect = var817[var815];
                                                var815++;
                                                iLeft = this.pickAny(1, 0, 0);
                                                iRight = null;
                                                if (this.user.game != null && this.user.game.canSpawnEvents() && !this.user.itemMeta.hasRevealedItem("SlayTheSpire") && !this.user.game.hero.hasBlueprint("SlayTheSpire") && this.user.game.hero.inventory.countItemKind("STSAltarKey") <= 0) {
                                                    iRight = tool.InventItem.fromItem("STSAltarKey", null);
                                                } else {
                                                    iRight = this.pickAny(0, 1, 0);
                                                }
                                                if (iLeft != null && iRight != null) {
                                                    var859 = ["multiTreas"];
                                                    this.finalizeItem(iLeft, null, room, var859);
                                                    var861 = rect.cx;
                                                    var862 = var861;
                                                    var863 = rect.wid;
                                                    var864 = var863;
                                                    var868 = Std.int(var862 + var864 * 0.5);
                                                    var871 = rect.cy;
                                                    var872 = rect.hei;
                                                    this.addFreeItemAt(room, var868 - 3, var871 + var872 - 1, iLeft, null);
                                                    var884 = ["multiTreas"];
                                                    this.finalizeItem(iRight, null, room, var884);
                                                    rectCx3 = rect.cx;
                                                    rectWid2 = rect.wid;
                                                    this.addFreeItemAt(room, Std.int(rectCx3 + rect.wid * 0.5) + 3, rect.cy + rect.hei - 1, iRight, null);
                                                } else {
                                                    var902 = cast level.LootGen.LAST_LOG;
                                                    var902.push({ icon: null, str: " >>> ERROR: " + "No Weapon or tool.skill.OldSkill available for this MultiTreasure chest", c: 16711680 });
                                                    if (null == null) {
                                                        var910 = cast level.LootGen.LAST_LOG;
                                                        var911 = cast {};
                                                        var911.icon = null;
                                                        var20 = "------------------------------------------------------";
                                                        var911.str = "------------------------------------------------------";
                                                        var911.c = 4935796;
                                                        var910.push(var911);
                                                    } else {
                                                        var916 = cast level.LootGen.LAST_LOG;
                                                        var916.push({ icon: null, str: " ", c: 16777215 });
                                                        var923 = cast level.LootGen.LAST_LOG;
                                                        var923.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                                                        var932 = cast level.LootGen.LAST_LOG;
                                                        var933 = cast {};
                                                        var933.icon = null;
                                                        var20 = " ";
                                                        var933.str = " ";
                                                        var933.c = 16777215;
                                                        var932.push(var933);
                                                    }
                                                }
                                            }
                                            var39100 = iLeft;
                                        } else {
                                            var39100 = var39;
                                        }
                                        var39101 = var39100;
                                    }
                                    var39102 = var39101;
                                }
                            }
                        }
                    } else {
                        var55 = room.genData;
                        var424 = var55.timedMultiTreasure;
                        if (var424 == true) {
                            if (Data.truelle == null) {
                                var57 = null;
                            } else {
                                dataTruelle = Data.truelle;
                                byId2 = dataTruelle.byId;
                                var57 = dataTruelle.byId.get("TimedDoorItemUpgradeBonus");
                            }
                            if (var57 == null) {
                                rawBonuses = null;
                            } else {
                                rawBonuses = var57.value0;
                            }
                            var62 = this.user;
                            var430 = var62.br_getDifficulty();
                            if (var430 >= rawBonuses.length) {
                                var432 = rawBonuses.length;
                                var436 = rawBonuses[rawBonuses.length - 1];
                            } else {
                                user2 = this.user;
                                var436 = rawBonuses[this.user.br_getDifficulty()];
                            }
                            itemUpgradeBonus = Std.int(var436);
                            var446 = this.lInfos;
                            var63 = var446.props;
                            var447 = var63.timedScrolls;
                            var448 = cast(var447, Int);
                            hasScroll = var448 > 0;
                            items = ([] : Array<tool.InventItem>);
                            var39 = this.pickAny(1, 0, 0);
                            items.push(var39);
                            var458 = this.lInfos;
                            var459 = var458.props;
                            var460 = var459.timedScrolls;
                            var461 = cast(var460, Int);
                            if (var461 > 0) {
                                if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll) {
                                    var473 = "TwitchAnyUp";
                                } else {
                                    var473 = (this.lInfos.group == 4 ? "AllUp" : "AnyUp");
                                }
                                var39 = tool.InventItem.fromItem(var473, null);
                                items.push(var39);
                            } else {
                                var39 = this.pickAny(0, 0, 1);
                                items.push(var39);
                            }
                            var484 = this.lInfos;
                            var485 = var484.props;
                            hasBlueprint = var485.timedBlueprint != null && !this.user.itemMeta.hasRevealedItem(this.lInfos.props.timedBlueprint);
                            if (!hasBlueprint) {
                                var39 = this.pickAny(0, 1, 0);
                                items.push(var39);
                            }
                            var20 = null;
                            rect = room.getMarkerRect("SpecialEquipment", null);
                            ox = -4;
                            var498 = 0;
                            while (true) {
                                var49 = items.length;
                                if (var498 >= var49) {
                                    break;
                                }
                                var49 = items.length;
                                if ((var498 : UInt) >= (var49 : UInt)) {
                                    item = null;
                                } else {
                                    itemsArray = (@:privateAccess (cast items : hl.types.ArrayObj<Dynamic>).array);
                                    item = items[var498];
                                }
                                var498++;
                                if (item == null) {
                                    continue;
                                }
                                var502 = cast 0;
                                if (var502 != 0.0) {
                                    this.finalizeItem(item, Std.int(cast 2), room, ["multiTreas", "timed", "colorless"]);
                                } else {
                                    this.finalizeItem(item, Std.int(cast 2), room, ["multiTreas", "timed"]);
                                }
                                var49 = 0;
                                if (var49 < itemUpgradeBonus && item.canBeForged()) {
                                    this.upgradeAndRerollItem(item, itemUpgradeBonus);
                                }
                                var536 = cast 0;
                                if (var536 != 0.0 && item.canReceiveAffix("Colorless")) {
                                    item.addAffix("Colorless");
                                }
                                var542 = rect.cx;
                                var543 = var542;
                                var544 = rect.wid;
                                var545 = var544;
                                var549 = Std.int(var543 + var545 * 0.5);
                                var49 = rect.cy;
                                var66 = rect.hei;
                                var49 += var66;
                                var66 = 1;
                                var49 -= var66;
                                this.addFreeItemAt(room, var549 + ox, var49, item, null);
                                var49 = 4;
                                var552 = ox + var49;
                                ox = var552;
                            }
                            if (hasBlueprint) {
                                var553 = rect.cx;
                                var554 = var553;
                                var555 = rect.wid;
                                var556 = var555;
                                var67 = room.map;
                                var560 = Std.int(var554 + var556 * 0.5);
                                var562 = rect.cy;
                                var49 = rect.hei;
                                var563 = var562 + var49;
                                var49 = 1;
                                var564 = var563 - var49;
                                lInfos2 = this.lInfos;
                                this.addBlueprintAt(var67, var560 + ox, var564, this.lInfos.props.timedBlueprint, false, false);
                            }
                        } else {
                            var568 = room.genData;
                            var569 = var568.killsMultiTreasure;
                            if (var569 == true) {
                                if (Data.truelle == null) {
                                    var573 = null;
                                } else {
                                    dataTruelle2 = Data.truelle;
                                    byId3 = dataTruelle2.byId;
                                    var573 = dataTruelle2.byId.get("TimedDoorItemUpgradeBonus");
                                }
                                if (var573 == null) {
                                    rawBonuses = null;
                                } else {
                                    rawBonuses = var573.value0;
                                }
                                var580 = this.user;
                                var581 = var580.br_getDifficulty();
                                if (var581 >= rawBonuses.length) {
                                    var583 = rawBonuses.length;
                                    var587 = rawBonuses[rawBonuses.length - 1];
                                } else {
                                    user3 = this.user;
                                    var587 = rawBonuses[this.user.br_getDifficulty()];
                                }
                                itemUpgradeBonus = Std.int(var587);
                                var597 = this.lInfos;
                                var598 = var597.props;
                                var599 = var598.timedScrolls;
                                var600 = cast(var599, Int);
                                hasScroll = var600 > 0;
                                items = ([] : Array<tool.InventItem>);
                                var605 = this.lInfos;
                                var606 = var605.props;
                                var607 = var606.perfectKillsBetterReward;
                                var36 = cast(var607, Bool);
                                if (var36) {
                                    var39 = this.pickAny(4, 5, 0);
                                    items.push(var39);
                                } else {
                                    var39 = this.pickAny(1, 0, 0);
                                    items.push(var39);
                                    var39 = this.pickAny(1, 1, 1);
                                    items.push(var39);
                                    var39 = this.pickAny(0, 1, 0);
                                    items.push(var39);
                                }
                                var20 = null;
                                rect = room.getMarkerRect("SpecialEquipment", null);
                                var631 = items.length;
                                var635 = 6 * (items.length - 1);
                                wid = (var635 < 12.0 ? var635 : 12.0);
                                j = 0;
                                var637 = 0;
                                while (true) {
                                    var49 = items.length;
                                    if (var637 >= var49) {
                                        break;
                                    }
                                    var49 = items.length;
                                    if ((var637 : UInt) >= (var49 : UInt)) {
                                        item = null;
                                    } else {
                                        itemsArray2 = (@:privateAccess (cast items : hl.types.ArrayObj<Dynamic>).array);
                                        item = items[var637];
                                    }
                                    var637++;
                                    if (item == null) {
                                        continue;
                                    }
                                    if (this.isBankTransition && this.user.game.data.bankReplacedLevel != null) {
                                        levelById = Data.level.byId;
                                        user4 = this.user;
                                        userGame = this.user.game;
                                        data2 = userGame.data;
                                        bonusItemLevelBank = (cast levelById.get(userGame.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).baseLootLevel;
                                    } else {
                                        bonusItemLevelBank = 0;
                                    }
                                    var653 = this.lInfos;
                                    var654 = var653.props;
                                    var655 = var654.perfectKillsBetterReward;
                                    var36 = cast(var655, Bool);
                                    if (var36) {
                                        var49 = 2;
                                        var656 = var49;
                                        var49 = Std.int(var656);
                                        var657 = var49;
                                        this.finalizeLegendaryItem(item, var657, false, null, null);
                                    } else {
                                        var49 = 0;
                                        var661 = var49;
                                        if (var661 != 0.0) {
                                            var49 = 2;
                                            var662 = var49;
                                            var49 = Std.int(var662);
                                            var49 += bonusItemLevelBank;
                                            var663 = var49;
                                            var49 = 3;
                                            var666 = new hl.NativeArray<String>(var49);
                                            var49 = 0;
                                            var666[var49] = "multiTreas";
                                            var49 = 1;
                                            var666[var49] = "kills";
                                            var49 = 2;
                                            var666[var49] = "colorless";
                                            this.finalizeItem(item, var663, room, cast hl.types.ArrayObj.alloc(var666));
                                        } else {
                                            var49 = 2;
                                            var672 = var49;
                                            var49 = Std.int(var672);
                                            var49 += bonusItemLevelBank;
                                            var673 = var49;
                                            var49 = 2;
                                            var676 = new hl.NativeArray<String>(var49);
                                            var49 = 0;
                                            var676[var49] = "multiTreas";
                                            var49 = 1;
                                            var676[var49] = "kills";
                                            this.finalizeItem(item, var673, room, cast hl.types.ArrayObj.alloc(var676));
                                        }
                                        var66 = 0;
                                        if (var66 < itemUpgradeBonus && item.canBeForged()) {
                                            this.upgradeAndRerollItem(item, itemUpgradeBonus);
                                        }
                                        var49 = 0;
                                        var682 = var49;
                                        if (var682 != 0.0 && item.canReceiveAffix("Colorless")) {
                                            item.addAffix("Colorless");
                                        }
                                    }
                                    var49 = rect.cx;
                                    var688 = var49;
                                    var49 = rect.wid;
                                    var689 = var49;
                                    var49 = Std.int(var688 + var689 * 0.5);
                                    var692 = var49;
                                    var49 = items.length;
                                    var66 = 1;
                                    var49 -= var66;
                                    var695 = var49;
                                    var73 = j;
                                    var72 = wid * var73;
                                    var697 = (var695 < 1.0 ? 1.0 : var695);
                                    var698 = var72 / var697;
                                    var49 = Std.int(var692 - wid * 0.5 + var698);
                                    var66 = rect.cy;
                                    var74 = rect.hei;
                                    var66 += var74;
                                    var74 = 1;
                                    var66 -= var74;
                                    this.addFreeItemAt(room, var49, var66, item, null);
                                    j++;
                                }
                            } else {
                                if (pr.Game.ME != null && pr.Game.ME.isBossRush() && this.user.game.bossRush.currentStage == 0 || room.genData.brLegendaryMultiTreasure == true) {
                                    rect = room.getMarkerRect("SpecialEquipment", null);
                                    var715 = 0;
                                    var20 = null;
                                    var717 = room.getMarkerRects("SpecialEquipment", null);
                                    while (true) {
                                        if (var715 >= var717.length) {
                                            break;
                                        }
                                        rect = var717[var715];
                                        var715++;
                                        items = ([] : Array<tool.InventItem>);
                                        var728 = room.genData;
                                        var729 = var728.brLegendaryMultiTreasure;
                                        var39 = this.pickAny(1, 0, 0, var729);
                                        items.push(var39);
                                        var735 = room.genData;
                                        var736 = var735.brLegendaryMultiTreasure;
                                        var39 = this.pickAny(1, 1, 0, var736);
                                        items.push(var39);
                                        var742 = room.genData;
                                        var743 = var742.brLegendaryMultiTreasure;
                                        var39 = this.pickAny(0, 1, 0, var743);
                                        items.push(var39);
                                        j = 0;
                                        var747 = items.length;
                                        var49 = 1;
                                        var748 = var747 - var49;
                                        var750 = 6 * var748;
                                        wid = (var750 < 12.0 ? var750 : 12.0);
                                        var752 = 0;
                                        while (true) {
                                            var49 = items.length;
                                            if (var752 >= var49) {
                                                break;
                                            }
                                            var49 = items.length;
                                            if ((var752 : UInt) >= (var49 : UInt)) {
                                                item = null;
                                            } else {
                                                itemsArray3 = (@:privateAccess (cast items : hl.types.ArrayObj<Dynamic>).array);
                                                item = items[var752];
                                            }
                                            var752++;
                                            if (item == null) {
                                                continue;
                                            }
                                            var755 = room.genData;
                                            var756 = var755.brLegendaryMultiTreasure;
                                            var757 = cast(var756, Bool);
                                            if (var757) {
                                                this.finalizeLegendaryItem(item, 1, room, ["multiTreas", "kills", "colorless"]);
                                            } else {
                                                this.finalizeItem(item, 1, room, ["multiTreas", "kills", "colorless"]);
                                            }
                                            var786 = item.canReceiveAffix("Colorless");
                                            if (var786) {
                                                item.addAffix("Colorless");
                                            }
                                            var790 = rect.cx;
                                            var791 = var790;
                                            var792 = rect.wid;
                                            var793 = var792;
                                            var797 = Std.int(var791 + var793 * 0.5);
                                            var798 = var797;
                                            var802 = items.length;
                                            var49 = 1;
                                            var803 = var802 - var49;
                                            var804 = var803;
                                            var805 = j;
                                            var806 = wid * var805;
                                            var808 = (var804 < 1.0 ? 1.0 : var804);
                                            var809 = var806 / var808;
                                            var811 = Std.int(var798 - wid * 0.5 + var809);
                                            var49 = rect.cy;
                                            var66 = rect.hei;
                                            var49 += var66;
                                            var66 = 1;
                                            var49 -= var66;
                                            this.addFreeItemAt(room, var811, var49, item, null);
                                            j++;
                                        }
                                    }
                                    var39106 = item;
                                } else {
                                    var20 = null;
                                    var814 = room.hasMarker("FixedLoot", null);
                                    if (!var814) {
                                        var815 = 0;
                                        var20 = null;
                                        var817 = room.getMarkerRects("SpecialEquipment", null);
                                        while (true) {
                                            if (var815 >= var817.length) {
                                                break;
                                            }
                                            rect = var817[var815];
                                            var815++;
                                            iLeft = this.pickAny(1, 0, 0);
                                            iRight = null;
                                            if (this.user.game != null && this.user.game.canSpawnEvents() && !this.user.itemMeta.hasRevealedItem("SlayTheSpire") && !this.user.game.hero.hasBlueprint("SlayTheSpire") && this.user.game.hero.inventory.countItemKind("STSAltarKey") <= 0) {
                                                iRight = tool.InventItem.fromItem("STSAltarKey", null);
                                            } else {
                                                iRight = this.pickAny(0, 1, 0);
                                            }
                                            if (iLeft != null && iRight != null) {
                                                var859 = ["multiTreas"];
                                                this.finalizeItem(iLeft, null, room, var859);
                                                var861 = rect.cx;
                                                var862 = var861;
                                                var863 = rect.wid;
                                                var864 = var863;
                                                var868 = Std.int(var862 + var864 * 0.5);
                                                var871 = rect.cy;
                                                var872 = rect.hei;
                                                this.addFreeItemAt(room, var868 - 3, var871 + var872 - 1, iLeft, null);
                                                var884 = ["multiTreas"];
                                                this.finalizeItem(iRight, null, room, var884);
                                                this.addFreeItemAt(room, Std.int(rect.cx + rect.wid * 0.5) + 3, rect.cy + rect.hei - 1, iRight, null);
                                            } else {
                                                var902 = cast level.LootGen.LAST_LOG;
                                                var902.push({ icon: null, str: " >>> ERROR: " + "No Weapon or tool.skill.OldSkill available for this MultiTreasure chest", c: 16711680 });
                                                if (null == null) {
                                                    var910 = cast level.LootGen.LAST_LOG;
                                                    var911 = cast {};
                                                    var911.icon = null;
                                                    var20 = "------------------------------------------------------";
                                                    var911.str = "------------------------------------------------------";
                                                    var911.c = 4935796;
                                                    var910.push(var911);
                                                } else {
                                                    var916 = cast level.LootGen.LAST_LOG;
                                                    var916.push({ icon: null, str: " ", c: 16777215 });
                                                    var923 = cast level.LootGen.LAST_LOG;
                                                    var923.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                                                    var932 = cast level.LootGen.LAST_LOG;
                                                    var933 = cast {};
                                                    var933.icon = null;
                                                    var20 = " ";
                                                    var933.str = " ";
                                                    var933.c = 16777215;
                                                    var932.push(var933);
                                                }
                                            }
                                        }
                                        var39105 = iLeft;
                                    } else {
                                        var39105 = var39;
                                    }
                                    var39106 = var39105;
                                }
                            }
                        }
                    }
                case "SubLevelTreasure":
                case "TimedTreasure":
                    rseed4 = this.rseed;
                    if (rseed4 == null) {
                        var943 = 1100.0 + Math.random() * (1400.0 - 1100.0);
                    } else {
                        seed3 = rseed4.seed;
                        var948 = (rseed4.seed * 16807.0) % 2147483647.0;
                        rseed4.seed = var948;
                        var943 = 1100.0 + ((Std.int(var948) & 1073741823) : Int) % 10007 / 10007.0 * (1400.0 - 1100.0);
                    }
                    total = Std.int(var943);
                    var20 = null;
                    marker = room.getMarker("SpecialEquipment", null);
                    markerCy = marker.cy;
                    var963 = room.y + marker.cy;
                    markerHeight = marker.height;
                    var967 = var963 + marker.height - 1;
                    markerCx = marker.cx;
                    xMin = room.x + marker.cx;
                    roomX = room.x;
                    var49 = marker.cx;
                    var971 = roomX + var49;
                    var49 = marker.width;
                    var972 = var971 + var49;
                    var49 = 1;
                    var973 = var972 - var49;
                    var66 = var973 - xMin;
                    var74 = 1;
                    var66 += var74;
                    var974 = var66;
                    var66 = Std.int(var974 * 0.5);
                    pack = this.createGemPack(total, var66);
                    var49 = 0;
                    var977 = new hl.Bytes(var49);
                    var49 = 0;
                    var49 = 0;
                    xs = cast hl.types.ArrayBase.allocI32(var977, var49);
                    var49 = 0;
                    packGems = cast pack.gems;
                    while (true) {
                        var74 = packGems.length;
                        if (var49 >= var74) {
                            break;
                        }
                        var74 = packGems.length;
                        if ((var49 : UInt) >= (var74 : UInt)) {
                            item = null;
                        } else {
                            array2 = (@:privateAccess (cast packGems : hl.types.ArrayObj<Dynamic>).array);
                            var980 = packGems[var49];
                            item = var980;
                        }
                        var49++;
                        var66 = xs.length;
                        var74 = 0;
                        if (var66 == var74) {
                            var66 = 0;
                            var981 = new hl.Bytes(var66);
                            var66 = 0;
                            var66 = 0;
                            allocI322 = cast hl.types.ArrayBase.allocI32(var981, var66);
                            var74 = var973 + 1;
                            for (cx in xMin...var74) {
                                allocI322.push(cx);
                            }
                            xs = allocI322;
                        }
                        var66 = 1;
                        var985 = new hl.NativeArray<String>(var66);
                        var66 = 0;
                        var985[var66] = "timed";
                        var987 = cast hl.types.ArrayObj.alloc(var985);
                        this.finalizeItem(item, null, room, var987);
                        arraySplice2 = this.rseed.arraySplice((cast xs : Array<Dynamic>));
                        var66 = cast(arraySplice2, Int);
                        this.addFreeItemAt(room, var66, var967, item, null);
                    }
                    lInfos3 = this.lInfos;
                    if (this.lInfos.props.timedBlueprint != null) {
                        roomMap = room.map;
                        arraySplice3 = this.rseed.arraySplice((cast xs : Array<Dynamic>));
                        var49 = cast(arraySplice3, Int);
                        lInfos4 = this.lInfos;
                        this.addBlueprintAt(roomMap, var49, var967, this.lInfos.props.timedBlueprint, false, false);
                    }
                    lInfos5 = this.lInfos;
                    lInfosProps = this.lInfos.props;
                    timedScrolls2 = lInfosProps.timedScrolls;
                    var49 = cast(lInfosProps.timedScrolls, Int);
                    var66 = 1;
                    if (var66 < var49) {
                        i1001 = 0;
                        lInfos6 = this.lInfos;
                        lInfosProps2 = this.lInfos.props;
                        timedScrolls3 = lInfosProps2.timedScrolls;
                        var66 = cast(lInfosProps2.timedScrolls, Int);
                        var74 = 1;
                        var66 -= var74;
                        while (i1001 < var66) {
                            i1001++;
                            if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll) {
                                var1023 = "TwitchAnyUp";
                            } else {
                                lInfos7 = this.lInfos;
                                var1023 = (this.lInfos.group == 4 ? "AllUp" : "AnyUp");
                            }
                            item = tool.InventItem.fromItem(var1023, null);
                            arraySplice4 = this.rseed.arraySplice((cast xs : Array<Dynamic>));
                            cx = arraySplice4;
                            xs.remove(cast(cx, Int) - 1);
                            xs.remove(cast(cx, Int) + 1);
                            var1045 = ["timed"];
                            this.finalizeItem(item, null, room, var1045);
                            this.addFreeItemAt(room, cast(cx, Int), var967, item, null);
                        }
                    }
                case "Treasure":
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var1064 = pr.Game.ME.data.cgData;
                        } else {
                            var1064 = null;
                        }
                        if (!var1064.freeObjectDisabled) {
                            this.fillRoomLootsWithTreasureChestContent(room, null);
                        }
                    } else {
                        this.fillRoomLootsWithTreasureChestContent(room, null);
                    }
            }
            roomRTemplate = room.rTemplate;
            data = Cdb.getLoreRoomData(room.rTemplate);
            if (data != null) {
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        var1083 = pr.Game.ME.data.cgData;
                    } else {
                        var1083 = null;
                    }
                    if (var1083.freeObjectDisabled) {
                        continue;
                    }
                }
                for (e in data.examinables) {
                    if ((e : Data.LoreRoom_examinables).customItemDrop != null) {
                        eCustomItemDrop = e.customItemDrop;
                        item = tool.InventItem.fromItem(e.customItemDrop, null);
                        var1101 = ["lore"];
                        this.finalizeItem(item, null, room, var1101);
                        eId = e.id;
                        room.loots.push(RoomLoot.LoreEventExaminableDrop(item, e.id));
                    }
                }
                if (data.roomLoot != null) {
                    getInfectedFood = __anon_32434;
                    dataRoomLoot = data.roomLoot;
                    dataRoomLoot2 = cast(data.roomLoot, Int);
                    switch (dataRoomLoot2) {
                        case 0:
                            weaponPool2 = this.weaponPool;
                            item = this.weaponPool.draw();
                        case 1:
                            activePool2 = this.activePool;
                            item = this.activePool.draw();
                        case 2:
                            item = this.pickAny(1, 1, 0);
                        case 3:
                            if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix) {
                                var1137 = this.pickAny(1, 1, 0);
                            } else {
                                var1137 = this.talismanPool.draw();
                            }
                            item = var1137;
                        case 4:
                            item = this.pickHealing(0, 1, true);
                        case 5:
                            weaponPool3 = this.weaponPool;
                            item = this.weaponPool.drawGroup(4);
                        case 6:
                            weaponPool4 = this.weaponPool;
                            item = this.weaponPool.drawGroup(5);
                        case 7:
                            item = getInfectedFood(false);
                        case 8:
                            item = getInfectedFood(true);
                    }
                    if (item != null) {
                        var1160 = ["lore"];
                        this.finalizeItem(item, null, room, var1160);
                        room.loots.push(RoomLoot.LoreEventGlobalDrop(item));
                    } else {
                        dataRoomLoot3 = data.roomLoot;
                        if (dataRoomLoot3 == null) {
                            var1167 = null;
                        } else {
                            var1167 = Std.string(dataRoomLoot3);
                        }
                        var1168 = "Cannot draw " + var1167;
                        var1170 = var1168 + " as loreEvent item in ";
                        string2 = Std.string(room);
                        var1172 = var1170 + string2;
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string(var1172), c: 16711680 });
                        if (null == null) {
                            var1185 = cast level.LootGen.LAST_LOG;
                            var1186 = cast {};
                            var1186.icon = null;
                            var20 = "------------------------------------------------------";
                            var1186.str = "------------------------------------------------------";
                            var1186.c = 4935796;
                            var1185.push(var1186);
                        } else {
                            level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                            level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                            var1208 = cast level.LootGen.LAST_LOG;
                            var1209 = cast {};
                            var1209.icon = null;
                            var20 = " ";
                            var1209.str = " ";
                            var1209.c = 16777215;
                            var1208.push(var1209);
                        }
                    }
                }
            }
        }
        this.rseed = new Rand(this.baseSeed + 65);
        var room: Room = null;
        for (room_it in this.rooms) {
            room = room_it;
            var20 = "ScoringTreasure";
            if (room.rType != "ScoringTreasure" && !(room.rType == "Entrance" && this.lInfos.group == 4)) {
                continue;
            }
            markers = room.getMarkersOfType("ScoringTreasure");
            items = ([] : Array<tool.InventItem>);
            if (room.genData.altarItemGroup != null) {
                roomGenData = room.genData;
                if (room.genData.altarItemGroup == 4) {
                    i1001 = 0;
                    markersLength = markers.length;
                    while (i1001 < markersLength) {
                        i1001++;
                        weaponPool5 = this.weaponPool;
                        var39 = this.weaponPool.drawGroup(4);
                        items.push(var39);
                    }
                    var39111 = var39;
                } else {
                    var39111 = item;
                }
                roomGenData2 = room.genData;
                if (room.genData.altarItemGroup == 5) {
                    i1001 = 0;
                    markersLength2 = markers.length;
                    while (i1001 < markersLength2) {
                        i1001++;
                        weaponPool6 = this.weaponPool;
                        var39 = this.weaponPool.drawGroup(5);
                        items.push(var39);
                    }
                    var39112 = var39;
                } else {
                    var39112 = var39111;
                }
                roomGenData3 = room.genData;
                if (room.genData.altarItemGroup == 6) {
                    i1001 = 0;
                    markersLength3 = markers.length;
                    while (i1001 < markersLength3) {
                        i1001++;
                        weaponPool7 = this.weaponPool;
                        var39 = this.weaponPool.drawGroup(6);
                        items.push(var39);
                    }
                    var39113 = var39;
                } else {
                    var39113 = var39112;
                }
                roomGenData4 = room.genData;
                if (room.genData.altarItemGroup == 3) {
                    i1001 = 0;
                    markersLength4 = markers.length;
                    while (i1001 < markersLength4) {
                        i1001++;
                        activePool3 = this.activePool;
                        var39 = this.activePool.drawGroup(3);
                        items.push(var39);
                    }
                    var39114 = var39;
                } else {
                    var39114 = var39113;
                }
                roomGenData5 = room.genData;
                if (room.genData.altarItemGroup == 1) {
                    i1001 = 0;
                    markersLength5 = markers.length;
                    while (i1001 < markersLength5) {
                        i1001++;
                        activePool4 = this.activePool;
                        var39 = this.activePool.drawGroup(1);
                        items.push(var39);
                    }
                }
                roomGenData6 = room.genData;
                if (room.genData.altarItemGroup == 0) {
                    i1001 = 0;
                    markersLength6 = markers.length;
                    while (i1001 < markersLength6) {
                        i1001++;
                        activePool5 = this.activePool;
                        var39 = this.activePool.drawGroup(0);
                        items.push(var39);
                    }
                }
                roomGenData7 = room.genData;
                if (room.genData.altarItemGroup == 7) {
                    i1001 = 0;
                    markersLength7 = markers.length;
                    while (i1001 < markersLength7) {
                        i1001++;
                        talismanPool2 = this.talismanPool;
                        var39 = this.talismanPool.draw();
                        items.push(var39);
                    }
                }
            } else {
                rseed5 = this.rseed;
                rseedRandom = this.rseed.random;
                var1291 = cast null;
                rlist = new RandList(rseedRandom, cast var1291);
                var100 = __ClosureCtx_18048.Ctx(this, items);
                var99 = (__anon_32435).bind(var100);
                rlist.add(var99, 1);
                if (room.rType != "Entrance") {
                    rlist.add((__anon_32436).bind(__ClosureCtx_18048.Ctx(this, items)), 1);
                }
                rlist.draw(null)();
            }
            for (item in items) {
                this.finalizeItem(item, null, false, null, null);
                arraySplice5 = this.rseed.arraySplice((cast markers : Array<Dynamic>));
                marker = arraySplice5;
                markerCx2 = marker.cx;
                var1318 = room.x + marker.cx;
                markerCy2 = marker.cy;
                this.addFreeItemAt(room, var1318, room.y + marker.cy, item, null);
            }
        }
        var r1: Room = null;
        for (r1_it in this.rooms) {
            r1 = r1_it;
            if (r1.genData == null || r1.genData.itemInWall == null) {
                continue;
            }
            r1GenData = r1.genData;
            i = tool.InventItem.fromItem(r1.genData.itemInWall, null);
            this.finalizeItem(i, null, false, null, null);
            var20 = Std.string(i);
            var1341 = "GenData: ItemInWall: " + var20;
            var1342 = var1341;
            var1345 = 12308703;
            if (var1345 == null) {
                var1345 = 16777215;
            }
            var1349 = cast level.LootGen.LAST_LOG;
            if (i != null) {
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(var1351):
                        var20 = var1351;
                        var102 = Assets.getItem(var1351);
                    case Active(var1352):
                        var20 = var1352;
                        var102 = Assets.getItem(var1352);
                    case Talisman(var1354):
                        var20 = var1354;
                        var102 = Assets.getItem(var1354);
                    case BagItem(var1356):
                        var20 = var1356;
                        var102 = Assets.getItem(var1356);
                    case __D_Passive:
                        var102 = null;
                    case Consumable(var1359):
                        var20 = var1359;
                        var102 = Assets.getItem(var1359);
                    case PreciousLoot(var1361):
                        var20 = var1361;
                        var102 = Assets.getItem(var1361);
                    case Meta(var1363):
                        var20 = var1363;
                        var102 = Assets.getItem(var1363);
                    case Perk(var1365):
                        var20 = var1365;
                        var102 = Assets.getItem(var1365);
                    case Skin(var1367):
                        var20 = var1367;
                        var102 = Assets.getItem(var1367);
                    case Head(var1369):
                        var20 = var1369;
                        var102 = Assets.getItem(var1369);
                    case Aspect(var1371):
                        var20 = var1371;
                        var102 = Assets.getItem(var1371);
                    case BossRushStatueUnlock(var1373):
                        var20 = var1373;
                        var102 = Assets.getItem(var1373);
                }
            } else {
                var102 = null;
            }
            var1349.push({ icon: var102, str: Std.string(var1342), c: cast(var1345, Int) });
            this.addItemInHiddenBlockInRoom(i, r1);
        }
        if (this.lFlags & 1 << 0 == 0) {
            if (this.lFlags & 1 << 1 == 0) {
                isSpotValid = __anon_32437;
                var1395 = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
                for (var105 in this.hiddenBlockSpots) {
                    if (isSpotValid(var105)) {
                        var1395.push(var105);
                    }
                }
                filteredSpots = var1395;
                this.rseed = new Rand(this.baseSeed + 9);
                rlist1 = new RandList(this.rseed.random, cast null);
                rlist1.add(1, 200);
                rlist1.add(2, 20);
                rlist1.add(3, 1);
                j = 0;
                draw2 = rlist1.draw(null);
                while (true) {
                    if (j >= cast(draw2, Int)) {
                        break;
                    }
                    j++;
                    i = this.pickHealing(100, 8, true);
                    r1 = this.addItemInHiddenBlock(i, filteredSpots);
                    if (r1 != null) {
                        this.finalizeItem(i, null, r1, ["hidden"]);
                    }
                }
            }
            this.rseed = new Rand(this.baseSeed + 4);
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
            var var1454: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.LootGen.LAST_LOG;
            var var1455: { var c: Int; var icon: h2d.Tile; var str: String; } = cast {};
            var1455.icon = null;
            var var1459: String = "====== " + "SHOPS";
            var20 = " ============================================================";
            var1455.str = var1459 + " ============================================================";
            var1455.c = 16777215;
            var1454.push(var1455);
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
            var shopMimicPickedShop: Room = null;
            if (this.user != null && this.user.userStats.hasSeenMob("ShopMimic") && this.user.game.spawnMimicInNextLevel && !this.user.game.get_isInSubMode() && !Main.ME.options.assistMode.lockMimicSpawn && !this.isBank) {
                shopCount = ([] : Array<Room>);
                for (var1489 in this.rooms) {
                    var20 = "Shop";
                    if (var1489.rType != "Shop" && var1489.rType != "ShopMimic") {
                        continue;
                    }
                    if (!var1489.isInZBranch()) {
                        shopCount.push(var1489);
                    }
                }
                if (shopCount.length > 0) {
                    shopMimicPickedShop = (cast (ArrayStd.shuffle((cast shopCount : Array<Dynamic>), null))).pop();
                    this.user.game.spawnMimicInNextLevel = false;
                }
            }
            var stsKeyMake: Bool = false;
            for (room in this.rooms) {
                if (room.rType != "Shop" && room.rType != "ShopMimic") {
                    continue;
                }
                type = null;
                shopItems = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                if (this.user != null) {
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var1535 = pr.Game.ME.data.cgData;
                        } else {
                            var1535 = null;
                        }
                        if (!var1535.itemIsLocked("ShopRerolls")) {
                            if (this.user.itemMeta.hasUnlockedItem("ShopRerolls")) {
                                rerolls = Std.int(cast 4);
                            } else {
                                rerolls = 0;
                            }
                        } else {
                            rerolls = 0;
                        }
                    } else {
                        if (this.user.itemMeta.hasUnlockedItem("ShopRerolls")) {
                            rerolls = Std.int(cast 4);
                        } else {
                            rerolls = 0;
                        }
                    }
                } else {
                    rerolls = 0;
                }
                if (this.user != null) {
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var1560 = pr.Game.ME.data.cgData;
                        } else {
                            var1560 = null;
                        }
                        hasCats = !var1560.itemIsLocked("ShopCategories") && this.user.itemMeta.hasUnlockedItem("ShopCategories") && (pr.Game.ME == null || !pr.Game.ME.isBossRush());
                    } else {
                        user5 = this.user;
                        itemMeta2 = user5.itemMeta;
                        hasCats = user5.itemMeta.hasUnlockedItem("ShopCategories") && (pr.Game.ME == null || !pr.Game.ME.isBossRush());
                    }
                } else {
                    hasCats = false;
                }
                isActiveType = false;
                if (room.genData != null && room.genData.forcedMerchantType != null) {
                    roomGenData8 = room.genData;
                    genDataForcedMerchantType = room.genData.forcedMerchantType;
                    if (genDataForcedMerchantType == null) {
                        roomGenData9 = room.genData;
                        string3 = Std.string(room.genData.forcedMerchantType);
                        var1579 = "Invalid forced shop: " + string3;
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string(var1579), c: 16711680 });
                        if (null == null) {
                            level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                        } else {
                            level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                            level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                            level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                        }
                        var1622 = MerchantType.Weapons;
                        type = var1622;
                        this.makeGearShop(this.weaponPool, hasCats, rerolls, shopItems, this.weaponGroups);
                    } else {
                        switch (genDataForcedMerchantType) {
                            case Actives:
                                var1676 = MerchantType.Actives;
                                type = var1676;
                                activeGroups2 = this.activeGroups;
                                this.makeGearShop(this.activePool, hasCats, rerolls, shopItems, this.activeGroups);
                                isActiveType = true;
                            case Heals:
                                var1679 = MerchantType.Heals;
                                type = var1679;
                                this.makeKitchenShop(shopItems);
                            case Weapons:
                                var1680 = MerchantType.Weapons;
                                type = var1680;
                                this.makeGearShop(this.weaponPool, hasCats, rerolls, shopItems, this.weaponGroups);
                            default:
                                roomGenData10 = room.genData;
                                string4 = Std.string(room.genData.forcedMerchantType);
                                var1630 = "Invalid forced shop: " + string4;
                                level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string(var1630), c: 16711680 });
                                if (null == null) {
                                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                                } else {
                                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                                }
                                var1673 = MerchantType.Weapons;
                                type = var1673;
                                this.makeGearShop(this.weaponPool, hasCats, rerolls, shopItems, this.weaponGroups);
                        }
                    }
                } else {
                    rseed6 = this.rseed;
                    seed4 = rseed6.seed;
                    var1688 = (rseed6.seed * 16807.0) % 2147483647.0;
                    rseed6.seed = var1688;
                    var1696 = ((Std.int(var1688) & 1073741823) : Int) % 10007 / 10007.0;
                    var1699 = pr.Game.ME;
                    shopTypeChance2 = var1699.shopTypeChance;
                    shopTypeChance3 = var1699.shopTypeChance;
                    if (var1696 < 0.5 + shopTypeChance3 * 0.25) {
                        var1705 = MerchantType.Weapons;
                        type = var1705;
                        weaponGroups2 = this.weaponGroups;
                        this.makeGearShop(this.weaponPool, hasCats, rerolls, shopItems, this.weaponGroups);
                        var1709 = pr.Game.ME;
                        var1709.shopTypeChance--;
                    } else {
                        var1712 = MerchantType.Actives;
                        type = var1712;
                        activeGroups3 = this.activeGroups;
                        this.makeGearShop(this.activePool, hasCats, rerolls, shopItems, this.activeGroups);
                        isActiveType = true;
                        var1716 = pr.Game.ME;
                        var1716.shopTypeChance++;
                    }
                }
                if (!stsKeyMake && this.user != null && this.user.game != null && this.user.game.canSpawnEvents() && room.rType != "ShopMimic" && !this.user.itemMeta.hasRevealedItem("SlayTheSpire") && !this.user.game.hero.hasBlueprint("SlayTheSpire") && this.user.game.hero.inventory.countItemKind("STSMerchantKey") <= 0) {
                    merchantKey = tool.InventItem.fromItem("STSMerchantKey", null);
                    if (hasCats) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                var1757 = pr.Game.ME.data.cgData;
                            } else {
                                var1757 = null;
                            }
                            if (var1757.oldShopCategories) {
                                if (isActiveType) {
                                    var1759 = this.activeGroups;
                                } else {
                                    var1759 = this.weaponGroups;
                                }
                                for (group in var1759) {
                                    this._addToShop(shopItems, merchantKey, null, group);
                                }
                            } else {
                                categorie = "Brutality";
                                this._addToShop(shopItems, merchantKey, categorie, null);
                                categorie = "Tactic";
                                this._addToShop(shopItems, merchantKey, categorie, null);
                                categorie = "Survival";
                                this._addToShop(shopItems, merchantKey, categorie, null);
                            }
                        } else {
                            categorie = "Brutality";
                            this._addToShop(shopItems, merchantKey, categorie, null);
                            categorie = "Tactic";
                            this._addToShop(shopItems, merchantKey, categorie, null);
                            categorie = "Survival";
                            this._addToShop(shopItems, merchantKey, categorie, null);
                        }
                    } else {
                        this._addToShop(shopItems, merchantKey, null, null);
                    }
                    shuffle2 = ArrayStd.shuffle((cast shopItems : Array<Dynamic>), null);
                    (cast (shuffle2));
                    stsKeyMake = true;
                    var39119 = merchantKey;
                } else {
                    var39119 = i;
                }
                this.finalizeShop(type, shopItems, room, shopMimicPickedShop != null && shopMimicPickedShop == room);
                if (null == null) {
                    var1779 = cast level.LootGen.LAST_LOG;
                    var1780 = cast {};
                    var1780.icon = null;
                    var20 = "------------------------------------------------------";
                    var1780.str = "------------------------------------------------------";
                    var1780.c = 4935796;
                    var1779.push(var1780);
                } else {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                }
            }
            var39120 = var39119;
        } else {
            var39120 = i;
        }
        this.rseed = new Rand(this.baseSeed + 18);
        for (l in this.lInfos.specificLoots) {
            var1819 = lootRooms;
            dh1 = new tool.DecisionHelper(var1819);
            dh1ElementsCount = dh1.elementsCount;
            for (var1822 in 0...dh1ElementsCount) {
                dh1All = cast dh1.all;
                var49 = dh1All.length;
                if ((var1822 : UInt) >= (var49 : UInt)) {
                    var1824 = null;
                } else {
                    array3 = (@:privateAccess (cast dh1All : hl.types.ArrayObj<Dynamic>).array);
                    var1824 = dh1All[var1822];
                }
                if (!var1824.out) {
                    dh1All2 = cast dh1.all;
                    var49 = dh1All2.length;
                    if ((var1822 : UInt) >= (var49 : UInt)) {
                        var1829 = null;
                    } else {
                        array4 = (@:privateAccess (cast dh1All2 : hl.types.ArrayObj<Dynamic>).array);
                        var1829 = dh1All2[var1822];
                    }
                    item12 = var1829.item;
                    item13 = var1829.item;
                    spawnDistance2 = item13.spawnDistance;
                    var49 = l.minDistToSpawn;
                    var1840 = spawnDistance2 < var49 || l.maxDistToSpawn != null && cast(l.maxDistToSpawn, Int) < item13.spawnDistance || item13.flags.value & 2048 != 0;
                } else {
                    var1840 = false;
                }
                if (var1840) {
                    dh1All3 = cast dh1.all;
                    var49 = dh1All3.length;
                    if ((var1822 : UInt) >= (var49 : UInt)) {
                        var1842 = null;
                    } else {
                        array5 = (@:privateAccess (cast dh1All3 : hl.types.ArrayObj<Dynamic>).array);
                        var1842 = dh1All3[var1822];
                    }
                    var1842.out = true;
                }
            }
            dh1ElementsCount2 = dh1.elementsCount;
            for (var1848 in 0...dh1ElementsCount2) {
                dh1All4 = cast dh1.all;
                var49 = dh1All4.length;
                if ((var1848 : UInt) >= (var49 : UInt)) {
                    var1850 = null;
                } else {
                    array6 = (@:privateAccess (cast dh1All4 : hl.types.ArrayObj<Dynamic>).array);
                    var1850 = dh1All4[var1848];
                }
                if (!var1850.out) {
                    dh1All5 = cast dh1.all;
                    var49 = dh1All5.length;
                    if ((var1848 : UInt) >= (var49 : UInt)) {
                        var1855 = null;
                    } else {
                        array7 = (@:privateAccess (cast dh1All5 : hl.types.ArrayObj<Dynamic>).array);
                        var1855 = dh1All5[var1848];
                    }
                    item14 = var1855.item;
                    item15 = var1855.item;
                    dh1All6 = cast dh1.all;
                    var49 = dh1All6.length;
                    if ((var1848 : UInt) >= (var49 : UInt)) {
                        var1861 = null;
                    } else {
                        array8 = (@:privateAccess (cast dh1All6 : hl.types.ArrayObj<Dynamic>).array);
                        var1861 = dh1All6[var1848];
                    }
                    score2 = var1861.score;
                    occupiedRooms2 = this.occupiedRooms;
                    exists2 = this.occupiedRooms.exists(item15);
                    if (exists2) {
                        occupiedRooms3 = this.occupiedRooms;
                        var1868 = this.occupiedRooms.get(item15);
                    } else {
                        var1868 = 0;
                    }
                    var1871 = -cast(var1868, Int);
                    var49 = 2;
                    var1872 = var1871 * var49;
                    var1861.score = score2 + var1872;
                }
            }
            dh1ElementsCount3 = dh1.elementsCount;
            for (var1877 in 0...dh1ElementsCount3) {
                dh1All7 = cast dh1.all;
                var49 = dh1All7.length;
                if ((var1877 : UInt) >= (var49 : UInt)) {
                    var1879 = null;
                } else {
                    array9 = (@:privateAccess (cast dh1All7 : hl.types.ArrayObj<Dynamic>).array);
                    var1879 = dh1All7[var1877];
                }
                if (!var1879.out) {
                    dh1All8 = cast dh1.all;
                    var49 = dh1All8.length;
                    if ((var1877 : UInt) >= (var49 : UInt)) {
                        var1884 = null;
                    } else {
                        array10 = (@:privateAccess (cast dh1All8 : hl.types.ArrayObj<Dynamic>).array);
                        var1884 = dh1All8[var1877];
                    }
                    dh1All9 = cast dh1.all;
                    var49 = dh1All9.length;
                    if ((var1877 : UInt) >= (var49 : UInt)) {
                        var1888 = null;
                    } else {
                        array11 = (@:privateAccess (cast dh1All9 : hl.types.ArrayObj<Dynamic>).array);
                        var1888 = dh1All9[var1877];
                    }
                    item16 = var1888.item;
                    var1888.item;
                    rseed7 = this.rseed;
                    seed5 = rseed7.seed;
                    var1898 = (rseed7.seed * 16807.0) % 2147483647.0;
                    rseed7.seed = var1898;
                    score3 = var1884.score;
                    var1900 = Std.int(var1898);
                    var49 = 1073741823;
                    var1901 = var1900 & var49;
                    var49 = 10007;
                    var1902 = var1901 % var49;
                    var1884.score = score3 + var1902 / 10007.0;
                }
            }
            best = dh1.getBest();
            r1 = best;
            if (r1 == null) {
                lKind = l.kind;
                if (lKind == null) {
                    var20 = null;
                } else {
                    var20 = Std.string(lKind);
                }
                var1910 = "No room for specific loot " + var20;
                var1911 = var1910;
                var1914 = cast level.LootGen.LAST_LOG;
                if (null != null) {
                    kind2 = null.kind;
                    switch (kind2) {
                        case Weapon(var1917):
                            var20 = var1917;
                            var102 = Assets.getItem(var1917);
                        case Active(var1919):
                            var20 = var1919;
                            var102 = Assets.getItem(var1919);
                        case Talisman(var1921):
                            var20 = var1921;
                            var102 = Assets.getItem(var1921);
                        case BagItem(var1923):
                            var20 = var1923;
                            var102 = Assets.getItem(var1923);
                        case __D_Passive:
                            var102 = null;
                        case Consumable(var1926):
                            var20 = var1926;
                            var102 = Assets.getItem(var1926);
                        case PreciousLoot(var1928):
                            var20 = var1928;
                            var102 = Assets.getItem(var1928);
                        case Meta(var1930):
                            var20 = var1930;
                            var102 = Assets.getItem(var1930);
                        case Perk(var1932):
                            var20 = var1932;
                            var102 = Assets.getItem(var1932);
                        case Skin(var1934):
                            var20 = var1934;
                            var102 = Assets.getItem(var1934);
                        case Head(var1936):
                            var20 = var1936;
                            var102 = Assets.getItem(var1936);
                        case Aspect(var1938):
                            var20 = var1938;
                            var102 = Assets.getItem(var1938);
                        case BossRushStatueUnlock(var1940):
                            var20 = var1940;
                            var102 = Assets.getItem(var1940);
                    }
                } else {
                    var102 = null;
                }
                var1914.push({ icon: var102, str: Std.string(var1911), c: 16777215 });
            } else {
                lKind2 = l.kind;
                lKind3 = cast(l.kind, Int);
                switch (lKind3) {
                    case 0:
                        weaponPool8 = this.weaponPool;
                        draw3 = this.weaponPool.draw();
                        i = draw3;
                        var39121 = i;
                    case 1:
                        activePool6 = this.activePool;
                        draw4 = this.activePool.draw();
                        i = draw4;
                        var39121 = i;
                    case 2:
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                var1967 = pr.Game.ME.data.cgData;
                            } else {
                                var1967 = null;
                            }
                            if (var1967.freeObjectDisabled) {
                                i = null;
                            } else {
                                var1970 = this.rseed;
                                var1971 = var1970.seed;
                                var1973 = var1970.seed * 16807.0;
                                var1975 = var1973 % 2147483647.0;
                                var1970.seed = var1975;
                                var1976 = Std.int(var1975);
                                var1978 = var1976 & 1073741823;
                                var1980 = var1978 % 2;
                                if (var1980 == 0) {
                                    var1983 = this.weaponPool.draw();
                                } else {
                                    var1983 = this.activePool.draw();
                                }
                                i = var1983;
                            }
                        } else {
                            var1970 = this.rseed;
                            var1971 = var1970.seed;
                            var1973 = var1970.seed * 16807.0;
                            var1975 = var1973 % 2147483647.0;
                            var1970.seed = var1975;
                            var1976 = Std.int(var1975);
                            var1978 = var1976 & 1073741823;
                            var1980 = var1978 % 2;
                            if (var1980 == 0) {
                                var1983 = this.weaponPool.draw();
                            } else {
                                var1983 = this.activePool.draw();
                            }
                            i = var1983;
                        }
                        var39121 = i;
                    case 3:
                        if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix) {
                            var2005 = this.pickAny(1, 1, 0);
                        } else {
                            var2005 = this.talismanPool.draw();
                        }
                        i = var2005;
                        var39121 = i;
                    case 4:
                        var2007 = 0;
                        while (true) {
                            if (var2007 >= ups.length) {
                                break;
                            }
                            i = ups[var2007];
                            var2007++;
                            iKind2 = i.kind;
                            switch (iKind2) {
                                case Weapon(enumParam4313):
                                    var20 = enumParam4313;
                                case Active(enumParam4314):
                                    var20 = enumParam4314;
                                case Talisman(enumParam4315):
                                    var20 = enumParam4315;
                                case BagItem(enumParam4316):
                                    var20 = enumParam4316;
                                case __D_Passive:
                                    var20 = null;
                                case Consumable(enumParam4317):
                                    var20 = enumParam4317;
                                case PreciousLoot(enumParam4318):
                                    var20 = enumParam4318;
                                case Meta(enumParam4319):
                                    var20 = enumParam4319;
                                case Perk(enumParam4320):
                                    var20 = enumParam4320;
                                case Skin(enumParam4321):
                                    var20 = enumParam4321;
                                case Head(enumParam4322):
                                    var20 = enumParam4322;
                                case Aspect(enumParam4323):
                                    var20 = enumParam4323;
                                case BossRushStatueUnlock(enumParam4324):
                                    var20 = enumParam4324;
                            }
                            if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll) {
                                var2039 = "TwitchAnyUp";
                            } else {
                                lInfos8 = this.lInfos;
                                var2039 = (this.lInfos.group == 4 ? "AllUp" : "AnyUp");
                            }
                            if (var20 == var2039) {
                                ups.remove(i);
                                break;
                            }
                        }
                        if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll) {
                            var2056 = "TwitchAnyUp";
                        } else {
                            lInfos9 = this.lInfos;
                            var2056 = (this.lInfos.group == 4 ? "AllUp" : "AnyUp");
                        }
                        fromItem2 = tool.InventItem.fromItem(var2056, null);
                        i = fromItem2;
                        var39121 = i;
                    default:
                        var39121 = var39120;
                }
                if (var39121 != null) {
                    this.finalizeItem(var39121, null, false, null, null);
                    var2068 = Data.Level_specificLoots_kind.NAMES;
                    lKind4 = l.kind;
                    var2075 = "Level forced [" + var2068[cast(l.kind, Int)];
                    var2077 = var2075 + "] added in ";
                    var20 = Std.string(r1);
                    var2078 = var2077 + var20;
                    var2079 = var2078;
                    var2082 = 65535;
                    if (var2082 == null) {
                        var2082 = 16777215;
                    }
                    var2086 = cast level.LootGen.LAST_LOG;
                    if (var39121 != null) {
                        kind3 = var39121.kind;
                        switch (kind3) {
                            case Weapon(var2089):
                                var20 = var2089;
                                var102 = Assets.getItem(var2089);
                            case Active(var2091):
                                var20 = var2091;
                                var102 = Assets.getItem(var2091);
                            case Talisman(var2093):
                                var20 = var2093;
                                var102 = Assets.getItem(var2093);
                            case BagItem(var2095):
                                var20 = var2095;
                                var102 = Assets.getItem(var2095);
                            case __D_Passive:
                                var102 = null;
                            case Consumable(var2098):
                                var20 = var2098;
                                var102 = Assets.getItem(var2098);
                            case PreciousLoot(var2100):
                                var20 = var2100;
                                var102 = Assets.getItem(var2100);
                            case Meta(var2102):
                                var20 = var2102;
                                var102 = Assets.getItem(var2102);
                            case Perk(var2104):
                                var20 = var2104;
                                var102 = Assets.getItem(var2104);
                            case Skin(var2106):
                                var20 = var2106;
                                var102 = Assets.getItem(var2106);
                            case Head(var2108):
                                var20 = var2108;
                                var102 = Assets.getItem(var2108);
                            case Aspect(var2110):
                                var20 = var2110;
                                var102 = Assets.getItem(var2110);
                            case BossRushStatueUnlock(var2112):
                                var20 = var2112;
                                var102 = Assets.getItem(var2112);
                        }
                    } else {
                        var102 = null;
                    }
                    var2086.push({ icon: var102, str: Std.string(var2079), c: cast(var2082, Int) });
                    this.addFreeItemIn(r1, var39121);
                } else {
                    var2120 = cast level.LootGen.LAST_LOG;
                    var2121 = cast {};
                    var2121.icon = null;
                    lKind5 = l.kind;
                    if (lKind5 == null) {
                        var2126 = null;
                    } else {
                        var2126 = Std.string(lKind5);
                    }
                    var2127 = "Cannot force item " + var2126;
                    string5 = Std.string(var2127);
                    var2129 = " >>> ERROR: " + string5;
                    var2121.str = var2129;
                    var2121.c = 16711680;
                    var2120.push(var2121);
                    if (null == null) {
                        var2134 = cast level.LootGen.LAST_LOG;
                        var2135 = cast {};
                        var2135.icon = null;
                        var20 = "------------------------------------------------------";
                        var2135.str = "------------------------------------------------------";
                        var2135.c = 4935796;
                        var2134.push(var2135);
                    } else {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                        var2157 = cast level.LootGen.LAST_LOG;
                        var2158 = cast {};
                        var2158.icon = null;
                        var20 = " ";
                        var2158.str = " ";
                        var2158.c = 16777215;
                        var2157.push(var2158);
                    }
                }
            }
        }
        if (this.lInfos.group == 4) {
            if (null == null) {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
            }
            var var2199: Null<Int> = 35583;
            if (var2199 == null) {
                var2199 = 16777215;
            }
            var var2203: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.LootGen.LAST_LOG;
            if (null != null) {
                kind4 = null.kind;
                switch (kind4) {
                    case Weapon(enumParam4325):
                        var102 = Assets.getItem(enumParam4325);
                    case Active(enumParam4326):
                        var102 = Assets.getItem(enumParam4326);
                    case Talisman(enumParam4327):
                        var102 = Assets.getItem(enumParam4327);
                    case BagItem(enumParam4328):
                        var102 = Assets.getItem(enumParam4328);
                    case __D_Passive:
                        var102 = null;
                    case Consumable(enumParam4329):
                        var102 = Assets.getItem(enumParam4329);
                    case PreciousLoot(enumParam4330):
                        var102 = Assets.getItem(enumParam4330);
                    case Meta(enumParam4331):
                        var102 = Assets.getItem(enumParam4331);
                    case Perk(enumParam4332):
                        var102 = Assets.getItem(enumParam4332);
                    case Skin(enumParam4333):
                        var102 = Assets.getItem(enumParam4333);
                    case Head(enumParam4334):
                        var102 = Assets.getItem(enumParam4334);
                    case Aspect(enumParam4335):
                        var102 = Assets.getItem(enumParam4335);
                    case BossRushStatueUnlock(enumParam4336):
                        var102 = Assets.getItem(enumParam4336);
                }
            } else {
                var102 = null;
            }
            var2203.push({ icon: var102, str: "ScoreMultiplier DROPPED:", c: cast(var2199, Int) });
            i1001 = 0;
            while (i1001 < 8) {
                i1001++;
                var2236 = lootRooms;
                dh11 = new tool.DecisionHelper(var2236);
                dh11ElementsCount = dh11.elementsCount;
                for (var2239 in 0...dh11ElementsCount) {
                    dh11All2 = cast dh11.all;
                    var66 = dh11All2.length;
                    if (!dh11All2[var2239].out) {
                        dh11All3 = cast dh11.all;
                        var66 = dh11All3.length;
                        var2246 = dh11All3[var2239];
                        item17 = var2246.item;
                        if ((var2246.item : Room).rType != "Combat") {
                            dh11All4 = cast dh11.all;
                            dh11.all[var2239].out = true;
                        }
                    }
                }
                dh11ElementsCount2 = dh11.elementsCount;
                for (var2260 in 0...dh11ElementsCount2) {
                    dh11All5 = cast dh11.all;
                    var66 = dh11All5.length;
                    if (!dh11All5[var2260].out) {
                        dh11All6 = cast dh11.all;
                        var2267 = dh11.all[var2260];
                        item18 = var2267.item;
                        item19 = var2267.item;
                        dh11All7 = cast dh11.all;
                        var2273 = dh11.all[var2260];
                        score4 = var2273.score;
                        occupiedRooms4 = this.occupiedRooms;
                        exists3 = this.occupiedRooms.exists(item19);
                        if (exists3) {
                            occupiedRooms5 = this.occupiedRooms;
                            var2281 = this.occupiedRooms.get(item19);
                        } else {
                            var49 = 0;
                            var2281 = var49;
                        }
                        var49 = cast(var2281, Int);
                        var49 = -var49;
                        var66 = 2;
                        var49 *= var66;
                        var2282 = var49;
                        var2273.score = score4 + var2282;
                    }
                }
                dh11ElementsCount3 = dh11.elementsCount;
                for (var2286 in 0...dh11ElementsCount3) {
                    dh11All8 = cast dh11.all;
                    var66 = dh11All8.length;
                    if (!dh11All8[var2286].out) {
                        dh11All9 = cast dh11.all;
                        var2293 = dh11.all[var2286];
                        dh11All10 = cast dh11.all;
                        var2297 = dh11.all[var2286];
                        item20 = var2297.item;
                        var2297.item;
                        rseed8 = this.rseed;
                        seed6 = rseed8.seed;
                        var2307 = (rseed8.seed * 16807.0) % 2147483647.0;
                        rseed8.seed = var2307;
                        score5 = var2293.score;
                        var49 = Std.int(var2307);
                        var66 = 1073741823;
                        var49 = var49 & var66;
                        var66 = 10007;
                        var49 = var49 % var66;
                        var2309 = var49;
                        var2293.score = score5 + var2309 / 10007.0;
                    }
                }
                best2 = dh11.getBest();
                r1 = best2;
                if (r1 == null) {
                    var2316 = cast level.LootGen.LAST_LOG;
                    if (null != null) {
                        kind5 = null.kind;
                        switch (kind5) {
                            case Weapon(enumParam4337):
                                var102 = Assets.getItem(enumParam4337);
                            case Active(enumParam4338):
                                var102 = Assets.getItem(enumParam4338);
                            case Talisman(enumParam4339):
                                var102 = Assets.getItem(enumParam4339);
                            case BagItem(enumParam4340):
                                var102 = Assets.getItem(enumParam4340);
                            case __D_Passive:
                                var102 = null;
                            case Consumable(enumParam4341):
                                var102 = Assets.getItem(enumParam4341);
                            case PreciousLoot(enumParam4342):
                                var102 = Assets.getItem(enumParam4342);
                            case Meta(enumParam4343):
                                var102 = Assets.getItem(enumParam4343);
                            case Perk(enumParam4344):
                                var102 = Assets.getItem(enumParam4344);
                            case Skin(enumParam4345):
                                var102 = Assets.getItem(enumParam4345);
                            case Head(enumParam4346):
                                var102 = Assets.getItem(enumParam4346);
                            case Aspect(enumParam4347):
                                var102 = Assets.getItem(enumParam4347);
                            case BossRushStatueUnlock(enumParam4348):
                                var102 = Assets.getItem(enumParam4348);
                        }
                    } else {
                        var102 = null;
                    }
                    var2316.push({ icon: var102, str: "No room for specific loot ComboMultDrop", c: 16777215 });
                } else {
                    i1 = tool.InventItem.fromItem("ComboMultDrop", null);
                    this.finalizeItem(i1, null, false, null, null);
                    string6 = Std.string(i1);
                    var2357 = "Specific loot " + string6;
                    var2359 = var2357 + " forced in ";
                    string7 = Std.string(r1);
                    var2361 = var2359 + string7;
                    var2362 = var2361;
                    var2365 = 65535;
                    if (var2365 == null) {
                        var2365 = 16777215;
                    }
                    var2369 = cast level.LootGen.LAST_LOG;
                    if (i1 != null) {
                        i1Kind = i1.kind;
                        switch (i1Kind) {
                            case Weapon(enumParam4349):
                                var102 = Assets.getItem(enumParam4349);
                            case Active(enumParam4350):
                                var102 = Assets.getItem(enumParam4350);
                            case Talisman(enumParam4351):
                                var102 = Assets.getItem(enumParam4351);
                            case BagItem(enumParam4352):
                                var102 = Assets.getItem(enumParam4352);
                            case __D_Passive:
                                var102 = null;
                            case Consumable(enumParam4353):
                                var102 = Assets.getItem(enumParam4353);
                            case PreciousLoot(enumParam4354):
                                var102 = Assets.getItem(enumParam4354);
                            case Meta(enumParam4355):
                                var102 = Assets.getItem(enumParam4355);
                            case Perk(enumParam4356):
                                var102 = Assets.getItem(enumParam4356);
                            case Skin(enumParam4357):
                                var102 = Assets.getItem(enumParam4357);
                            case Head(enumParam4358):
                                var102 = Assets.getItem(enumParam4358);
                            case Aspect(enumParam4359):
                                var102 = Assets.getItem(enumParam4359);
                            case BossRushStatueUnlock(enumParam4360):
                                var102 = Assets.getItem(enumParam4360);
                        }
                    } else {
                        var102 = null;
                    }
                    var2369.push({ icon: var102, str: Std.string(var2362), c: cast(var2365, Int) });
                    this.addFreeItemIn(r1, i1);
                }
            }
        }
        this.rseed = new Rand(this.baseSeed + 42);
        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
        level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + "SCROLLS" + " ============================================================", c: 16777215 });
        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
        var existingScrollRooms: Array<Dynamic> = new Array();
        var canHostScroll: ((Room) -> Bool) = function(r: Room): Bool {
        if (r.spawnDistance >= 2 && r.rGroup != 6 && r.rGroup != 7 && r.rGroup != 9 && r.rGroup != 10 && r.rGroup != 8 && r.rGroup != 11 && (this.lInfos.id == "PrisonCourtyard" || !r.hasParents("LadderGate", true)) && (this.lInfos.id == "Crypt" || !r.hasParents("TeleportGate", true)) && !r.hasParents("WallJumpGate", true) && (this.lInfos.id == "SewerDepths" || !r.hasParents("BreakableGroundGate", true)) && !r.hasParents("TimedDoor", true) && (this.isBank && !r.hasParents("NoScrollsParent", true) && r.rGroup != 111 || !this.isBank)) {
            return !r.isInZBranch();
        }
        return false;
    };
        var scrollMobs: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        var var2437: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        for (var122 in this.mobs) {
            mobById = Data.mob.byId;
            m2 = var122.m;
            if ((cast mobById.get(var122.m.kind) : { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).canBeElite && !var122.m.inShrine && !var122.m.inEgg && !var122.m.inStone && !var122.m.boss && canHostScroll(var122.r)) {
                var2437.push(var122);
            }
        }
        scrollMobs = var2437;
        var scrollMobsCount: Array<Int> = [0];
        for (i in ups) {
            tries = 100;
            while (true) {
                lFlags2 = this.lFlags;
                var49 = 5;
                if (lFlags2 & 1 << 5 != 0 && scrollMobs.length > 0) {
                    arraySplice6 = this.rseed.arraySplice((cast scrollMobs : Array<Dynamic>));
                    m = arraySplice6;
                    mM = m.m;
                    mLoots = cast m.m.loots;
                    var125 = LootType.InvItem(i);
                    mLoots.push(var125);
                    string8 = Std.string(i);
                    var2489 = "Added scroll " + string8;
                    var2491 = var2489 + " on mob ";
                    string9 = Std.string(m);
                    var2493 = var2491 + string9;
                    var2494 = var2493;
                    var2498 = cast level.LootGen.LAST_LOG;
                    if (null != null) {
                        kind6 = null.kind;
                        switch (kind6) {
                            case Weapon(enumParam4361):
                                var102 = Assets.getItem(enumParam4361);
                            case Active(enumParam4362):
                                var102 = Assets.getItem(enumParam4362);
                            case Talisman(enumParam4363):
                                var102 = Assets.getItem(enumParam4363);
                            case BagItem(enumParam4364):
                                var102 = Assets.getItem(enumParam4364);
                            case __D_Passive:
                                var102 = null;
                            case Consumable(enumParam4365):
                                var102 = Assets.getItem(enumParam4365);
                            case PreciousLoot(enumParam4366):
                                var102 = Assets.getItem(enumParam4366);
                            case Meta(enumParam4367):
                                var102 = Assets.getItem(enumParam4367);
                            case Perk(enumParam4368):
                                var102 = Assets.getItem(enumParam4368);
                            case Skin(enumParam4369):
                                var102 = Assets.getItem(enumParam4369);
                            case Head(enumParam4370):
                                var102 = Assets.getItem(enumParam4370);
                            case Aspect(enumParam4371):
                                var102 = Assets.getItem(enumParam4371);
                            case BossRushStatueUnlock(enumParam4372):
                                var102 = Assets.getItem(enumParam4372);
                        }
                    } else {
                        var102 = null;
                    }
                    var2498.push({ icon: var102, str: Std.string(var2494), c: 16777215 });
                    break;
                }
                rseed9 = this.rseed;
                rseedRandom2 = this.rseed.random;
                var2533 = cast null;
                rlist1 = new RandList(rseedRandom2, cast var2533);
                var128 = __ClosureCtx_18053.Ctx(lootRooms, this, existingScrollRooms, canHostScroll, i);
                var127 = (__anon_32439).bind(var128);
                rlist1.add(var127, 60);
                if (scrollMobs.length > 0) {
                    var129 = __ClosureCtx_18056.Ctx(this, existingScrollRooms, scrollMobs, scrollMobsCount, i);
                    var2539 = (__anon_32441).bind(var129);
                    if (scrollMobsCount[0] == 0) {
                        var2548 = 5;
                    } else {
                        if (scrollMobsCount[0] == 1) {
                            var2548 = 1;
                        } else {
                            var2548 = 0;
                        }
                    }
                    rlist1.add(var2539, var2548);
                }
                if (rlist1.draw(null)()) {
                    break;
                }
                var2563 = tries;
                tries--;
                if (var2563 <= 0) {
                    break;
                }
            }
            upgrades++;
        }
        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
        var var2573: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.LootGen.LAST_LOG;
        var var2574: { var c: Int; var icon: h2d.Tile; var str: String; } = cast {};
        var2574.icon = null;
        var var2578: String = "====== " + "MARKER RELATED LOOTS";
        var var2579: String = " ============================================================";
        var2574.str = var2578 + " ============================================================";
        var2574.c = 16777215;
        var2573.push(var2574);
        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
        for (room in this.rooms) {
            if (this.armory) {
                var2579 = "PrisonArmory";
                armoryCheck = room.rTemplate == "PrisonArmory" || room.rTemplate == "TrainingArmory";
            } else {
                armoryCheck = true;
            }
            for (marker in (cast room.markers : Array<Marker>)) {
                markerCx3 = marker.cx;
                var2606 = room.x + marker.cx;
                roomY = room.y;
                var49 = marker.cy;
                var2608 = roomY + var49;
                markerKind = marker.kind;
                switch (markerKind) {
                    case "CellShrine":
                        if (room.rType == "TimedTreasure") {
                            rseed10 = this.rseed;
                            var49 = 5;
                            var2639 = var49;
                            var49 = Std.int(var2639);
                            var66 = 7;
                            var2640 = var66;
                            var66 = Std.int(var2640);
                            seed7 = rseed10.seed;
                            var2645 = (rseed10.seed * 16807.0) % 2147483647.0;
                            rseed10.seed = var2645;
                            var2647 = Std.int(var2645) & 1073741823;
                            var2648 = var66 - var49;
                            var2651 = var49 + var2647 % ((var2648 + 1) : Int);
                            lootLevel2 = this.lootLevel;
                            ncells = var2651 * this.lootLevel;
                        } else {
                            var49 = room.rGroup;
                            var66 = 49;
                            if (var49 == var66) {
                                rseed11 = this.rseed;
                                var49 = 5;
                                var2655 = var49;
                                var49 = Std.int(var2655);
                                var66 = 7;
                                var2656 = var66;
                                var66 = Std.int(var2656);
                                seed8 = rseed11.seed;
                                var2661 = (rseed11.seed * 16807.0) % 2147483647.0;
                                rseed11.seed = var2661;
                                var2664 = Std.int(var2661) & 1073741823;
                                var2665 = var66 - var49;
                                var2669 = var49 + var2664 % ((var2665 + 1) : Int);
                                ncells = var2669;
                            } else {
                                rseed12 = this.rseed;
                                var49 = 5;
                                var2671 = var49;
                                var49 = Std.int(var2671);
                                var66 = 7;
                                var2672 = var66;
                                var66 = Std.int(var2672);
                                seed9 = rseed12.seed;
                                var2677 = (rseed12.seed * 16807.0) % 2147483647.0;
                                rseed12.seed = var2677;
                                var2680 = Std.int(var2677) & 1073741823;
                                var2681 = var66 - var49;
                                var2685 = var49 + var2680 % ((var2681 + 1) : Int);
                                lootLevel3 = this.lootLevel;
                                var2689 = this.lootLevel * 0.5;
                                if (var2689 > 0.0) {
                                    var2693 = Std.int(var2689 + 0.5);
                                    var2696 = (var2693 < var2689 ? var2693 + 1 : var2693);
                                } else {
                                    if (var2689 < 0.0) {
                                        var2700 = Std.int(var2689 - 0.5);
                                        var2696 = (var2700 < var2689 ? var2700 + 1 : var2700);
                                    } else {
                                        var2696 = 0;
                                    }
                                }
                                ncells = var2685 * var2696;
                            }
                        }
                        var2579 = "BaseZChallengeTreasure";
                        if (room.rTemplate == "BaseZChallengeTreasure") {
                            var49 = 20;
                            var2707 = var49;
                            var49 = Std.int(var2707);
                            ncells = var49;
                        }
                        if (marker.customId != null && marker.customId != "") {
                            markerCustomId = marker.customId;
                            parseInt2 = Std.parseInt(marker.customId);
                            var49 = cast(parseInt2, Int);
                            ncells = var49;
                        }
                        var2712 = ncells;
                        roomRType2 = room.rType;
                        this._registerCells(var2712, room.rType);
                        roomLoots = cast room.loots;
                        var2714 = RoomLoot.Cells(ncells);
                        var49 = roomLoots.push(var2714);
                    case "FixedBlueprint":
                        if (marker.itemId == null) {
                            throw "Missing FixedBlueprint itemId in room " + Std.string(room);
                        }
                        roomMap2 = room.map;
                        markerItemId = marker.itemId;
                        var2725 = marker.customId == null || marker.customId.toLowerCase() != "noitem";
                        if (marker.customId != null) {
                            markerCustomId2 = marker.customId;
                            var112 = marker.customId.toLowerCase() == "noreplacement";
                        } else {
                            var112 = false;
                        }
                        this.addBlueprintAt(roomMap2, var2606, var2608, markerItemId, var2725, var112);
                    case "FixedLoot":
                        if (marker.itemId == null) {
                            throw "Missing FreeLoot itemId in room " + Std.string(room);
                        }
                        markerItemId2 = marker.itemId;
                        i2 = tool.InventItem.fromItem(marker.itemId, null);
                        this.finalizeItem(i2, null, false, null, null);
                        if (marker.customId != null) {
                            var2579 = ",";
                            affixes = marker.customId.split(",");
                            var49 = 0;
                            while (true) {
                                var74 = affixes.length;
                                if (var49 >= var74) {
                                    break;
                                }
                                var74 = affixes.length;
                                if ((var49 : UInt) >= (var74 : UInt)) {
                                    affixName = null;
                                } else {
                                    affixesArray = (@:privateAccess (cast affixes : hl.types.ArrayObj<Dynamic>).array);
                                    var2741 = affixes[var49];
                                    affixName = var2741;
                                }
                                var49++;
                                wasFound = false;
                                dataAffix = Data.affix;
                                all3 = dataAffix.all;
                                all2 = (cast (dataAffix.all));
                                var66 = 0;
                                while (true) {
                                    if (var66 >= all2.length) {
                                        break;
                                    }
                                    var74 = var66;
                                    var66++;
                                    a = all2[var74];
                                    var2579 = a.id;
                                    if (var2579 == affixName) {
                                        var2579 = a.id;
                                        canReceiveAffix2 = i2.canReceiveAffix(var2579);
                                        if (canReceiveAffix2) {
                                            i2.addAffix(a.id);
                                        }
                                        wasFound = true;
                                        break;
                                    }
                                }
                                if (!wasFound) {
                                    throw 'Unknown affix $affixName in FixedLoot marker in room ${Std.string(room)}';
                                }
                            }
                        }
                        this.addFreeItemAt(room, var2606, var2608, i2, null);
                    case "FixedWallLoot":
                        if (marker.itemId == null) {
                            throw "Missing FreeLoot itemId in room " + Std.string(room);
                        }
                        markerItemId3 = marker.itemId;
                        var2579 = markerItemId3;
                        if (markerItemId3 != null) {
                            var2579 = markerItemId3;
                            switch (markerItemId3) {
                                case "StartBow":
                                    if (this.user != null) {
                                        user6 = this.user;
                                        userItemMeta = this.user.itemMeta;
                                        var2579 = "RandomBow";
                                        if (!userItemMeta.hasUnlockedItem("RandomBow")) {
                                            continue;
                                        }
                                    }
                                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                            var2789 = pr.Game.ME.data.cgData;
                                        } else {
                                            var2789 = null;
                                        }
                                        var2579 = "RandomBow";
                                        if (var2789.itemIsLocked("RandomBow")) {
                                            continue;
                                        }
                                    }
                                case "StartShield":
                                    if (this.user != null) {
                                        user7 = this.user;
                                        userItemMeta2 = this.user.itemMeta;
                                        var2579 = "RandomShield";
                                        if (!userItemMeta2.hasUnlockedItem("RandomShield")) {
                                            continue;
                                        }
                                    }
                                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                            var2810 = pr.Game.ME.data.cgData;
                                        } else {
                                            var2810 = null;
                                        }
                                        var2579 = "RandomShield";
                                        if (var2810.itemIsLocked("RandomShield")) {
                                            continue;
                                        }
                                    }
                                case "StartSword":
                                    if (this.user != null) {
                                        user8 = this.user;
                                        userItemMeta3 = this.user.itemMeta;
                                        var2579 = "RandomCC";
                                        if (!userItemMeta3.hasUnlockedItem("RandomCC")) {
                                            continue;
                                        }
                                    }
                                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                            var2831 = pr.Game.ME.data.cgData;
                                        } else {
                                            var2831 = null;
                                        }
                                        var2579 = "RandomCC";
                                        if (var2831.itemIsLocked("RandomCC")) {
                                            continue;
                                        }
                                    }
                            }
                        }
                        markerItemId4 = marker.itemId;
                        i3 = tool.InventItem.fromItem(marker.itemId, null);
                        this.finalizeItem(i3, null, false, null, null);
                        this.addItemInHiddenBlockAt(room.map, i3, var2606, var2608);
                    case "RandomActivable":
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                var2856 = pr.Game.ME.data.cgData;
                            } else {
                                var2856 = null;
                            }
                            if (var2856.getPreset() == CGPreset.GlassNinja) {
                                continue;
                            }
                        }
                        item1 = null;
                        if (this.user != null) {
                            var49 = 0;
                            var2859 = new hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>(var49);
                            all = cast hl.types.ArrayObj.alloc(var2859);
                            var49 = 0;
                            dataItem = Data.item;
                            all4 = dataItem.all;
                            all5 = (cast (dataItem.all));
                            while (true) {
                                var74 = all5.length;
                                if (var49 >= var74) {
                                    break;
                                }
                                var74 = all5.length;
                                if ((var49 : UInt) >= (var74 : UInt)) {
                                    var2864 = null;
                                } else {
                                    array12 = (@:privateAccess (cast all5 : hl.types.ArrayObj<Dynamic>).array);
                                    var2866 = all5[var49];
                                    var2864 = var2866;
                                }
                                var49++;
                                if (var2864.droppable) {
                                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                            var2883 = pr.Game.ME.data.cgData;
                                        } else {
                                            var2883 = null;
                                        }
                                        id2 = var2864.id;
                                        if (!var2883.itemIsLocked(var2864.id)) {
                                            if (this.user.itemMeta.hasUnlockedItem(var2864.id) && (var2864.group == 1 || var2864.group == 3 || var2864.group == 0)) {
                                                var66 = 0;
                                                var2891 = new hl.NativeArray<RoomLoot>(var66);
                                                var135 = cast hl.types.ArrayObj.alloc(var2891);
                                                var66 = 0;
                                                var139 = cast room.loots;
                                                while (true) {
                                                    if (var66 >= var139.length) {
                                                        break;
                                                    }
                                                    var2894 = var139[var66];
                                                    var66++;
                                                    switch (var2894) {
                                                        case FreeItem(enumParam4375, enumParam4374, enumParam4373, _):
                                                            var2899 = enumParam4373;
                                                            var74 = enumParam4374;
                                                            var2900 = enumParam4375;
                                                            var2901 = var2899.kind;
                                                            switch (var2901) {
                                                                case Weapon(enumParam4376):
                                                                    var2579 = enumParam4376;
                                                                case Active(enumParam4377):
                                                                    var2579 = enumParam4377;
                                                                case Talisman(enumParam4378):
                                                                    var2579 = enumParam4378;
                                                                case BagItem(enumParam4379):
                                                                    var2579 = enumParam4379;
                                                                case __D_Passive:
                                                                    var2579 = null;
                                                                case Consumable(enumParam4380):
                                                                    var2579 = enumParam4380;
                                                                case PreciousLoot(enumParam4381):
                                                                    var2579 = enumParam4381;
                                                                case Meta(enumParam4382):
                                                                    var2579 = enumParam4382;
                                                                case Perk(enumParam4383):
                                                                    var2579 = enumParam4383;
                                                                case Skin(enumParam4384):
                                                                    var2579 = enumParam4384;
                                                                case Head(enumParam4385):
                                                                    var2579 = enumParam4385;
                                                                case Aspect(enumParam4386):
                                                                    var2579 = enumParam4386;
                                                                case BossRushStatueUnlock(enumParam4387):
                                                                    var2579 = enumParam4387;
                                                            }
                                                            var2917 = var2579 == var2864.id && var2606 == enumParam4375;
                                                        default:
                                                            var2917 = false;
                                                    }
                                                    if (var2917) {
                                                        var74 = var135.push(var2894);
                                                    }
                                                }
                                                var66 = var135.length;
                                                var74 = 0;
                                                var2919 = var66 == var74;
                                            } else {
                                                var2919 = false;
                                            }
                                        } else {
                                            var2919 = false;
                                        }
                                    } else {
                                        if (this.user.itemMeta.hasUnlockedItem(var2864.id) && (var2864.group == 1 || var2864.group == 3 || var2864.group == 0)) {
                                            var66 = 0;
                                            var2891 = new hl.NativeArray<RoomLoot>(var66);
                                            var135 = cast hl.types.ArrayObj.alloc(var2891);
                                            var66 = 0;
                                            var139 = cast room.loots;
                                            while (true) {
                                                if (var66 >= var139.length) {
                                                    break;
                                                }
                                                var2894 = var139[var66];
                                                var66++;
                                                switch (var2894) {
                                                    case FreeItem(enumParam4390, enumParam4389, enumParam4388, _):
                                                        var2899 = enumParam4388;
                                                        var74 = enumParam4389;
                                                        var2900 = enumParam4390;
                                                        var2901 = var2899.kind;
                                                        switch (var2901) {
                                                            case Weapon(enumParam4391):
                                                                var2579 = enumParam4391;
                                                            case Active(enumParam4392):
                                                                var2579 = enumParam4392;
                                                            case Talisman(enumParam4393):
                                                                var2579 = enumParam4393;
                                                            case BagItem(enumParam4394):
                                                                var2579 = enumParam4394;
                                                            case __D_Passive:
                                                                var2579 = null;
                                                            case Consumable(enumParam4395):
                                                                var2579 = enumParam4395;
                                                            case PreciousLoot(enumParam4396):
                                                                var2579 = enumParam4396;
                                                            case Meta(enumParam4397):
                                                                var2579 = enumParam4397;
                                                            case Perk(enumParam4398):
                                                                var2579 = enumParam4398;
                                                            case Skin(enumParam4399):
                                                                var2579 = enumParam4399;
                                                            case Head(enumParam4400):
                                                                var2579 = enumParam4400;
                                                            case Aspect(enumParam4401):
                                                                var2579 = enumParam4401;
                                                            case BossRushStatueUnlock(enumParam4402):
                                                                var2579 = enumParam4402;
                                                        }
                                                        var2917 = var2579 == var2864.id && var2606 == enumParam4390;
                                                    default:
                                                        var2917 = false;
                                                }
                                                if (var2917) {
                                                    var74 = var135.push(var2894);
                                                }
                                            }
                                            var66 = var135.length;
                                            var74 = 0;
                                            var2919 = var66 == var74;
                                        } else {
                                            var2919 = false;
                                        }
                                    }
                                } else {
                                    var2919 = false;
                                }
                                if (var2919) {
                                    var66 = all.push(var2864);
                                }
                            }
                            var49 = 0;
                            var2921 = new hl.NativeArray<tool.InventItem>(var49);
                            allItems = cast hl.types.ArrayObj.alloc(var2921);
                            var49 = 0;
                            while (true) {
                                var74 = all.length;
                                if (var49 >= var74) {
                                    break;
                                }
                                var74 = all.length;
                                if ((var49 : UInt) >= (var74 : UInt)) {
                                    var2923 = null;
                                } else {
                                    allArray = (@:privateAccess (cast all : hl.types.ArrayObj<Dynamic>).array);
                                    var2925 = all[var49];
                                    var2923 = var2925;
                                }
                                var49++;
                                id3 = var2923.id;
                                var66 = allItems.push(tool.InventItem.fromItem(var2923.id, null));
                            }
                            var2929 = allItems;
                            dh11 = new tool.DecisionHelper(var2929);
                            var66 = dh11.elementsCount;
                            for (var74 in 0...var66) {
                                dh11All = cast dh11.all;
                                var2931 = dh11.all[var74];
                                if (!var2931.out) {
                                    dh11All11 = cast dh11.all;
                                    var2937 = dh11.all[var74];
                                    score6 = var2937.score;
                                    dh11All12 = cast dh11.all;
                                    var2943 = dh11.all[var74];
                                    item21 = var2943.item;
                                    var2937.score = score6 + (!this.isUnique(var2943.item) ? -10.0 : 0.0);
                                }
                            }
                            var66 = dh11.elementsCount;
                            for (var74 in 0...var66) {
                                dh11All13 = cast dh11.all;
                                var2953 = dh11.all[var74];
                                if (!var2953.out) {
                                    dh11All14 = cast dh11.all;
                                    var2959 = dh11.all[var74];
                                    dh11All15 = cast dh11.all;
                                    var2964 = dh11.all[var74];
                                    item22 = var2964.item;
                                    var2964.item;
                                    rseed13 = this.rseed;
                                    seed10 = rseed13.seed;
                                    var2974 = (rseed13.seed * 16807.0) % 2147483647.0;
                                    rseed13.seed = var2974;
                                    var2959.score += ((Std.int(var2974) & 1073741823) : Int) % 10007 / 10007.0;
                                }
                            }
                            item1 = dh11.getBest();
                        }
                        if (item1 != null) {
                            this.finalizeItem(item1, null, false, null, null);
                            item1.addAffix("StartItem");
                            this.addFreeItemAt(room, var2606, var2608, item1, null);
                        } else {
                            var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "Cannot add the start random shield", c: 16711680 });
                            if (null == null) {
                                var3005 = cast level.LootGen.LAST_LOG;
                                var3006 = cast {};
                                var3006.icon = null;
                                var2579 = "------------------------------------------------------";
                                var3006.str = "------------------------------------------------------";
                                var49 = 4935796;
                                var3006.c = var49;
                                var49 = var3005.push(var3006);
                            } else {
                                var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                                var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                                var3022 = cast level.LootGen.LAST_LOG;
                                var3023 = cast {};
                                var3023.icon = null;
                                var2579 = " ";
                                var3023.str = " ";
                                var49 = 16777215;
                                var3023.c = var49;
                                var49 = var3022.push(var3023);
                            }
                        }
                    case "RandomHeal":
                        var49 = 100;
                        var66 = 15;
                        i4 = this.pickHealing(var49, var66, true);
                        this.finalizeItem(i4, null, false, null, null);
                        this.addFreeItemAt(room, var2606, var2608, i4, null);
                    case "RandomLoot":
                        if (this.hasItemAt(room, var2606, var2608)) {
                            continue;
                        }
                        var49 = 2;
                        var66 = 3;
                        var74 = 0;
                        item2 = this.pickAny(var49, var66, var74);
                        if (item2 != null) {
                            if (room.genData.itemLevelBonus != null) {
                                iLevelBonus = room.genData.itemLevelBonus;
                            } else {
                                var49 = 0;
                                iLevelBonus = var49;
                            }
                            var2579 = "BuyableTreasure";
                            if (room.rType == "BuyableTreasure") {
                                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                        var3053 = pr.Game.ME.data.cgData;
                                    } else {
                                        var3053 = null;
                                    }
                                    if (var3053.chargedObjectDisabled) {
                                        var3063 = cast level.LootGen.LAST_LOG;
                                        var3064 = cast {};
                                        var3064.icon = null;
                                        var49 = var2606;
                                        var142 = new hl.Ref(var49);
                                        var3068 = Native.n6267_itos(var49, var142);
                                        var3070 = "Cannot add buyable loot at " + (@:privateAccess String.__alloc__(var3068, var49));
                                        var3072 = var3070 + " - ";
                                        var49 = var2608;
                                        var3073 = new hl.Ref(var49);
                                        var3074 = Native.n6267_itos(var49, var3073);
                                        var3076 = var3072 + (@:privateAccess String.__alloc__(var3074, var49));
                                        string10 = Std.string(var3076);
                                        var3078 = " >>> ERROR: " + string10;
                                        var3064.str = var3078;
                                        var49 = 16711680;
                                        var3064.c = var49;
                                        var49 = var3063.push(var3064);
                                        if (null == null) {
                                            var3081 = cast level.LootGen.LAST_LOG;
                                            var3082 = cast {};
                                            var3082.icon = null;
                                            var3082.str = "------------------------------------------------------";
                                            var49 = 4935796;
                                            var3082.c = var49;
                                            var49 = var3081.push(var3082);
                                            continue;
                                        }
                                        var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                                        var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                                        var3098 = cast level.LootGen.LAST_LOG;
                                        var3099 = cast {};
                                        var3099.icon = null;
                                        var2579 = " ";
                                        var3099.str = " ";
                                        var49 = 16777215;
                                        var3099.c = var49;
                                        var49 = var3098.push(var3099);
                                        continue;
                                    }
                                }
                                var49 = 1;
                                var3057 = new hl.NativeArray<String>(var49);
                                var49 = 0;
                                var3057[var49] = "moneyDoor";
                                var3059 = cast hl.types.ArrayObj.alloc(var3057);
                                this.finalizeItem(item2, iLevelBonus, false, room, var3059);
                                this.addFreeItemAt(room, var2606, var2608, item2, null);
                            } else {
                                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                        var3116 = pr.Game.ME.data.cgData;
                                    } else {
                                        var3116 = null;
                                    }
                                    if (var3116.freeObjectDisabled) {
                                        continue;
                                    }
                                }
                                var49 = room.rGroup;
                                var66 = 6;
                                if (var49 == var66) {
                                    var49 = 1;
                                    var3120 = new hl.NativeArray<String>(var49);
                                    var49 = 0;
                                    var3120[var49] = "needLadder";
                                    this.finalizeItem(item2, iLevelBonus, false, room, cast hl.types.ArrayObj.alloc(var3120));
                                } else {
                                    var49 = room.rGroup;
                                    var66 = 7;
                                    if (var49 == var66) {
                                        var49 = 1;
                                        var3126 = new hl.NativeArray<String>(var49);
                                        var49 = 0;
                                        var3126[var49] = "needTeleport";
                                        this.finalizeItem(item2, iLevelBonus, false, room, cast hl.types.ArrayObj.alloc(var3126));
                                    } else {
                                        this.finalizeItem(item2, iLevelBonus, false, room, null);
                                    }
                                }
                                this.addFreeItemAt(room, var2606, var2608, item2, null);
                            }
                        } else {
                            var3135 = cast level.LootGen.LAST_LOG;
                            var3136 = cast {};
                            var3136.icon = null;
                            var49 = var2606;
                            var3140 = new hl.Ref(var49);
                            var3141 = Native.n6267_itos(var49, var3140);
                            var3143 = "Cannot add random loot at " + (@:privateAccess String.__alloc__(var3141, var49));
                            var3145 = var3143 + " - ";
                            var49 = var2608;
                            var3146 = new hl.Ref(var49);
                            var3147 = Native.n6267_itos(var49, var3146);
                            var3149 = var3145 + (@:privateAccess String.__alloc__(var3147, var49));
                            string11 = Std.string(var3149);
                            var3151 = " >>> ERROR: " + string11;
                            var3136.str = var3151;
                            var49 = 16711680;
                            var3136.c = var49;
                            var49 = var3135.push(var3136);
                            if (null == null) {
                                var3154 = cast level.LootGen.LAST_LOG;
                                var3155 = cast {};
                                var3155.icon = null;
                                var2579 = "------------------------------------------------------";
                                var3155.str = "------------------------------------------------------";
                                var49 = 4935796;
                                var3155.c = var49;
                                var49 = var3154.push(var3155);
                            } else {
                                var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                                var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                                var3171 = cast level.LootGen.LAST_LOG;
                                var3172 = cast {};
                                var3172.icon = null;
                                var2579 = " ";
                                var3172.str = " ";
                                var49 = 16777215;
                                var3172.c = var49;
                                var49 = var3171.push(var3172);
                            }
                        }
                    case "RandomMinorGem":
                        if (this.hasItemAt(room, var2606, var2608)) {
                            continue;
                        }
                        rseed14 = this.rseed;
                        seed11 = rseed14.seed;
                        var3180 = (rseed14.seed * 16807.0) % 2147483647.0;
                        rseed14.seed = var3180;
                        var49 = Std.int(var3180);
                        var66 = 1073741823;
                        var49 = var49 & var66;
                        var66 = 10007;
                        var49 = var49 % var66;
                        var3181 = var49;
                        gem1 = tool.InventItem.fromItem((var3181 / 10007.0 < 0.5 ? "SmallGem" : "MinorGem"), null);
                        var49 = 1;
                        var3190 = new hl.NativeArray<String>(var49);
                        var49 = 0;
                        var3190[var49] = "LdMinor";
                        var3192 = cast hl.types.ArrayObj.alloc(var3190);
                        this.finalizeItem(gem1, null, false, room, var3192);
                        this.addFreeItemAt(room, var2606, var2608, gem1, null);
                    case "RandomMinorLoot":
                        if (this.hasItemAt(room, var2606, var2608)) {
                            continue;
                        }
                        rseed15 = this.rseed;
                        seed12 = rseed15.seed;
                        var3201 = (rseed15.seed * 16807.0) % 2147483647.0;
                        rseed15.seed = var3201;
                        var49 = Std.int(var3201);
                        var66 = 1073741823;
                        var49 = var49 & var66;
                        var66 = 10007;
                        var49 = var49 % var66;
                        var3202 = var49;
                        if (var3202 / 10007.0 < 0.3) {
                            var49 = 2;
                            var66 = 2;
                            var74 = 0;
                            item3 = this.pickAny(var49, var66, var74);
                            if (item3 != null) {
                                this.finalizeItem(item3, null, false, room, null);
                                this.addFreeItemAt(room, var2606, var2608, item3, null);
                            } else {
                                var3213 = cast level.LootGen.LAST_LOG;
                                var3214 = cast {};
                                var3214.icon = null;
                                var49 = var2606;
                                var3218 = new hl.Ref(var49);
                                var3219 = Native.n6267_itos(var49, var3218);
                                var3221 = "Cannot add random minor loot at " + (@:privateAccess String.__alloc__(var3219, var49));
                                var3223 = var3221 + " - ";
                                var49 = var2608;
                                var3224 = new hl.Ref(var49);
                                var3225 = Native.n6267_itos(var49, var3224);
                                var3227 = var3223 + (@:privateAccess String.__alloc__(var3225, var49));
                                string12 = Std.string(var3227);
                                var3229 = " >>> ERROR: " + string12;
                                var3214.str = var3229;
                                var49 = 16711680;
                                var3214.c = var49;
                                var49 = var3213.push(var3214);
                                if (null == null) {
                                    var3232 = cast level.LootGen.LAST_LOG;
                                    var3233 = cast {};
                                    var3233.icon = null;
                                    var2579 = "------------------------------------------------------";
                                    var3233.str = "------------------------------------------------------";
                                    var49 = 4935796;
                                    var3233.c = var49;
                                    var49 = var3232.push(var3233);
                                } else {
                                    var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                                    var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                                    var3249 = cast level.LootGen.LAST_LOG;
                                    var3250 = cast {};
                                    var3250.icon = null;
                                    var2579 = " ";
                                    var3250.str = " ";
                                    var49 = 16777215;
                                    var3250.c = var49;
                                    var49 = var3249.push(var3250);
                                }
                            }
                        } else {
                            rseed16 = this.rseed;
                            seed13 = rseed16.seed;
                            var3257 = (rseed16.seed * 16807.0) % 2147483647.0;
                            rseed16.seed = var3257;
                            var49 = Std.int(var3257);
                            var66 = 1073741823;
                            var49 = var49 & var66;
                            var66 = 10007;
                            var49 = var49 % var66;
                            var3258 = var49;
                            gem2 = tool.InventItem.fromItem((var3258 / 10007.0 < 0.1 ? "BigGem" : "MediumGem"), null);
                            var49 = 1;
                            var3267 = new hl.NativeArray<String>(var49);
                            var49 = 0;
                            var3267[var49] = "LdMinor";
                            var3269 = cast hl.types.ArrayObj.alloc(var3267);
                            this.finalizeItem(gem2, null, false, room, var3269);
                            this.addFreeItemAt(room, var2606, var2608, gem2, null);
                        }
                    case "StartAmulet":
                        user9 = this.user;
                        var49 = this.user.br_numActivated();
                        var66 = 0;
                        if (var66 >= var49) {
                            continue;
                        }
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                var3288 = pr.Game.ME.data.cgData;
                            } else {
                                var3288 = null;
                            }
                            if (var3288.getPreset() == CGPreset.GlassNinja) {
                                continue;
                            }
                        }
                        item4 = null;
                        if (this.user != null) {
                            var49 = 0;
                            var3293 = new hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>(var49);
                            all = cast hl.types.ArrayObj.alloc(var3293);
                            var49 = 0;
                            dataItem2 = Data.item;
                            all6 = dataItem2.all;
                            all7 = (cast (dataItem2.all));
                            while (true) {
                                var74 = all7.length;
                                if (var49 >= var74) {
                                    break;
                                }
                                var74 = all7.length;
                                if ((var49 : UInt) >= (var74 : UInt)) {
                                    var3298 = null;
                                } else {
                                    array13 = (@:privateAccess (cast all7 : hl.types.ArrayObj<Dynamic>).array);
                                    var3300 = all7[var49];
                                    var3298 = var3300;
                                }
                                var49++;
                                if (var3298.droppable && var3298.group == 7 && (this.user.itemMeta.hasUnlockedItem(var3298.id) || this.lInfos.group == 4)) {
                                    var66 = all.push(var3298);
                                }
                            }
                            var49 = 0;
                            var3308 = new hl.NativeArray<tool.InventItem>(var49);
                            allItems = cast hl.types.ArrayObj.alloc(var3308);
                            var49 = 0;
                            while (true) {
                                var74 = all.length;
                                if (var49 >= var74) {
                                    break;
                                }
                                var74 = all.length;
                                if ((var49 : UInt) >= (var74 : UInt)) {
                                    var3310 = null;
                                } else {
                                    allArray2 = (@:privateAccess (cast all : hl.types.ArrayObj<Dynamic>).array);
                                    var3312 = all[var49];
                                    var3310 = var3312;
                                }
                                var49++;
                                id4 = var3310.id;
                                var66 = allItems.push(tool.InventItem.fromItem(var3310.id, null));
                            }
                            var3316 = allItems;
                            dh11 = new tool.DecisionHelper(var3316);
                            var66 = dh11.elementsCount;
                            for (var74 in 0...var66) {
                                dh11All16 = cast dh11.all;
                                var3319 = dh11.all[var74];
                                if (!var3319.out) {
                                    dh11All17 = cast dh11.all;
                                    var3325 = dh11.all[var74];
                                    score7 = var3325.score;
                                    dh11All18 = cast dh11.all;
                                    var3331 = dh11.all[var74];
                                    item23 = var3331.item;
                                    var3325.score = score7 + (!this.isUnique(var3331.item) ? -10.0 : 0.0);
                                }
                            }
                            var66 = dh11.elementsCount;
                            for (var74 in 0...var66) {
                                dh11All19 = cast dh11.all;
                                var3341 = dh11.all[var74];
                                if (!var3341.out) {
                                    dh11All20 = cast dh11.all;
                                    var3347 = dh11.all[var74];
                                    dh11All21 = cast dh11.all;
                                    var3352 = dh11.all[var74];
                                    item24 = var3352.item;
                                    var3352.item;
                                    rseed17 = this.rseed;
                                    seed14 = rseed17.seed;
                                    var3362 = (rseed17.seed * 16807.0) % 2147483647.0;
                                    rseed17.seed = var3362;
                                    var3347.score += ((Std.int(var3362) & 1073741823) : Int) % 10007 / 10007.0;
                                }
                            }
                            item4 = dh11.getBest();
                        }
                        if (item4 != null) {
                            this.finalizeItem(item4, null, false, null, null);
                            item4.addAffix("StartItem");
                            armory2 = this.armory;
                            this.addFreeItemAt(room, var2606, var2608, item4, this.armory);
                        } else {
                            var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "Cannot add the start random amulet", c: 16711680 });
                            if (null == null) {
                                var3394 = cast level.LootGen.LAST_LOG;
                                var3395 = cast {};
                                var3395.icon = null;
                                var2579 = "------------------------------------------------------";
                                var3395.str = "------------------------------------------------------";
                                var49 = 4935796;
                                var3395.c = var49;
                                var49 = var3394.push(var3395);
                            } else {
                                var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                                var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                                var3411 = cast level.LootGen.LAST_LOG;
                                var3412 = cast {};
                                var3412.icon = null;
                                var2579 = " ";
                                var3412.str = " ";
                                var49 = 16777215;
                                var3412.c = var49;
                                var49 = var3411.push(var3412);
                            }
                        }
                    case "StartBow":
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                var3429 = pr.Game.ME.data.cgData;
                            } else {
                                var3429 = null;
                            }
                            if (var3429.getPreset() == CGPreset.GlassNinja) {
                                continue;
                            }
                        }
                        item5 = null;
                        if (this.user != null) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                    var3448 = pr.Game.ME.data.cgData;
                                } else {
                                    var3448 = null;
                                }
                                itemIsLocked2 = var3448.itemIsLocked("RandomBow");
                                if (!itemIsLocked2) {
                                    if (this.user.itemMeta.hasUnlockedItem("RandomBow") && armoryCheck) {
                                        var49 = 0;
                                        var3456 = new hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>(var49);
                                        all = cast hl.types.ArrayObj.alloc(var3456);
                                        var49 = 0;
                                        var3458 = Data.item;
                                        var3459 = var3458.all;
                                        var3460 = (cast (var3459));
                                        while (true) {
                                            var74 = var3460.length;
                                            if (var49 >= var74) {
                                                break;
                                            }
                                            var74 = var3460.length;
                                            if ((var49 : UInt) >= (var74 : UInt)) {
                                                var3461 = null;
                                            } else {
                                                var3462 = (@:privateAccess (cast var3460 : hl.types.ArrayObj<Dynamic>).array);
                                                var3463 = var3462[var49];
                                                var3461 = var3463;
                                            }
                                            var49++;
                                            if (var3461.droppable && var3461.group == 5) {
                                                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                        var3480 = pr.Game.ME.data.cgData;
                                                    } else {
                                                        var3480 = null;
                                                    }
                                                    if (var3480.itemIsLocked(var3461.id)) {
                                                        continue;
                                                    }
                                                }
                                                if (!this.armory && level.LootGen.isDualWeapon(var3461) && (pr.Game.ME == null || pr.Game.ME.data.cgData == null) || this.user != null && !this.user.itemMeta.hasUnlockedItem(var3461.id) && this.lInfos.group != 4) {
                                                    continue;
                                                }
                                                var66 = all.push(var3461);
                                            }
                                        }
                                        var49 = 0;
                                        var3498 = new hl.NativeArray<tool.InventItem>(var49);
                                        allItems = cast hl.types.ArrayObj.alloc(var3498);
                                        var49 = 0;
                                        while (true) {
                                            var74 = all.length;
                                            if (var49 >= var74) {
                                                break;
                                            }
                                            var74 = all.length;
                                            if ((var49 : UInt) >= (var74 : UInt)) {
                                                var3500 = null;
                                            } else {
                                                var3501 = (@:privateAccess (cast all : hl.types.ArrayObj<Dynamic>).array);
                                                var3502 = var3501[var49];
                                                var3500 = var3502;
                                            }
                                            var49++;
                                            var66 = allItems.push(tool.InventItem.fromItem(var3500.id, null));
                                        }
                                        var3506 = allItems;
                                        dh11 = new tool.DecisionHelper(var3506);
                                        var66 = dh11.elementsCount;
                                        for (var74 in 0...var66) {
                                            var3507 = cast dh11.all;
                                            var3509 = var3507[var74];
                                            if (!var3509.out) {
                                                var3513 = cast dh11.all;
                                                var3515 = var3513[var74];
                                                var3518 = var3515.score;
                                                var3519 = cast dh11.all;
                                                var3521 = var3519[var74];
                                                var3524 = var3521.item;
                                                var3525 = var3524;
                                                var3515.score = var3518 + (!this.isUnique(var3525) ? -10.0 : 0.0);
                                            }
                                        }
                                        var66 = dh11.elementsCount;
                                        for (var74 in 0...var66) {
                                            var3529 = cast dh11.all;
                                            var3531 = var3529[var74];
                                            if (!var3531.out) {
                                                var3535 = cast dh11.all;
                                                var3537 = var3535[var74];
                                                var3540 = cast dh11.all;
                                                var3542 = var3540[var74];
                                                var3545 = var3542.item;
                                                var3545;
                                                var3547 = this.rseed;
                                                var3548 = var3547.seed;
                                                var3550 = var3547.seed * 16807.0;
                                                var3552 = var3550 % 2147483647.0;
                                                var3547.seed = var3552;
                                                var3537.score += ((Std.int(var3552) & 1073741823) : Int) % 10007 / 10007.0;
                                            }
                                        }
                                        item5 = dh11.getBest();
                                    } else {
                                        if (armoryCheck) {
                                            item5 = tool.InventItem.fromItem("StartBow", null);
                                        }
                                    }
                                } else {
                                    if (armoryCheck) {
                                        item5 = tool.InventItem.fromItem("StartBow", null);
                                    }
                                }
                            } else {
                                if (this.user.itemMeta.hasUnlockedItem("RandomBow") && armoryCheck) {
                                    var49 = 0;
                                    var3456 = new hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>(var49);
                                    all = cast hl.types.ArrayObj.alloc(var3456);
                                    var49 = 0;
                                    var3458 = Data.item;
                                    var3459 = var3458.all;
                                    var3460 = (cast (var3459));
                                    while (true) {
                                        var74 = var3460.length;
                                        if (var49 >= var74) {
                                            break;
                                        }
                                        var74 = var3460.length;
                                        if ((var49 : UInt) >= (var74 : UInt)) {
                                            var3461 = null;
                                        } else {
                                            var3462 = (@:privateAccess (cast var3460 : hl.types.ArrayObj<Dynamic>).array);
                                            var3463 = var3462[var49];
                                            var3461 = var3463;
                                        }
                                        var49++;
                                        if (var3461.droppable && var3461.group == 5) {
                                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                    var3478 = pr.Game.ME;
                                                    var3480 = pr.Game.ME.data.cgData;
                                                } else {
                                                    var3480 = null;
                                                }
                                                if (var3480.itemIsLocked(var3461.id)) {
                                                    continue;
                                                }
                                            }
                                            if (!this.armory && level.LootGen.isDualWeapon(var3461) && (pr.Game.ME == null || pr.Game.ME.data.cgData == null) || this.user != null && !this.user.itemMeta.hasUnlockedItem(var3461.id) && this.lInfos.group != 4) {
                                                continue;
                                            }
                                            var66 = all.push(var3461);
                                        }
                                    }
                                    var49 = 0;
                                    var3498 = new hl.NativeArray<tool.InventItem>(var49);
                                    allItems = cast hl.types.ArrayObj.alloc(var3498);
                                    var49 = 0;
                                    while (true) {
                                        var74 = all.length;
                                        if (var49 >= var74) {
                                            break;
                                        }
                                        var74 = all.length;
                                        if ((var49 : UInt) >= (var74 : UInt)) {
                                            var3500 = null;
                                        } else {
                                            var3501 = (@:privateAccess (cast all : hl.types.ArrayObj<Dynamic>).array);
                                            var3502 = var3501[var49];
                                            var3500 = var3502;
                                        }
                                        var49++;
                                        id5 = var3500.id;
                                        var66 = allItems.push(tool.InventItem.fromItem(var3500.id, null));
                                    }
                                    var3506 = allItems;
                                    dh11 = new tool.DecisionHelper(var3506);
                                    var66 = dh11.elementsCount;
                                    for (var74 in 0...var66) {
                                        var3507 = cast dh11.all;
                                        var3509 = var3507[var74];
                                        if (!var3509.out) {
                                            var3513 = cast dh11.all;
                                            var3515 = var3513[var74];
                                            var3518 = var3515.score;
                                            var3519 = cast dh11.all;
                                            var3521 = var3519[var74];
                                            var3524 = var3521.item;
                                            var3525 = var3524;
                                            var3515.score = var3518 + (!this.isUnique(var3525) ? -10.0 : 0.0);
                                        }
                                    }
                                    var66 = dh11.elementsCount;
                                    for (var74 in 0...var66) {
                                        var3529 = cast dh11.all;
                                        var3531 = var3529[var74];
                                        if (!var3531.out) {
                                            var3535 = cast dh11.all;
                                            var3537 = var3535[var74];
                                            var3540 = cast dh11.all;
                                            var3542 = var3540[var74];
                                            var3545 = var3542.item;
                                            var3545;
                                            var3547 = this.rseed;
                                            var3548 = var3547.seed;
                                            var3550 = var3547.seed * 16807.0;
                                            var3552 = var3550 % 2147483647.0;
                                            var3547.seed = var3552;
                                            var3537.score += ((Std.int(var3552) & 1073741823) : Int) % 10007 / 10007.0;
                                        }
                                    }
                                    item5 = dh11.getBest();
                                } else {
                                    if (armoryCheck) {
                                        item5 = tool.InventItem.fromItem("StartBow", null);
                                    }
                                }
                            }
                        } else {
                            if (armoryCheck) {
                                item5 = tool.InventItem.fromItem("StartBow", null);
                            }
                        }
                        if (item5 != null) {
                            this.finalizeItem(item5, null, false, null, null);
                            item5.addAffix("StartItem");
                            this.addFreeItemAt(room, var2606, var2608, item5, null);
                        } else {
                            var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "Cannot add the start random bow", c: 16711680 });
                            if (null == null) {
                                var3586 = cast level.LootGen.LAST_LOG;
                                var3587 = cast {};
                                var3587.icon = null;
                                var2579 = "------------------------------------------------------";
                                var3587.str = "------------------------------------------------------";
                                var49 = 4935796;
                                var3587.c = var49;
                                var49 = var3586.push(var3587);
                            } else {
                                var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                                var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                                var3603 = cast level.LootGen.LAST_LOG;
                                var3604 = cast {};
                                var3604.icon = null;
                                var2579 = " ";
                                var3604.str = " ";
                                var49 = 16777215;
                                var3604.c = var49;
                                var49 = var3603.push(var3604);
                            }
                        }
                    case "StartCC":
                        if (this.user == null) {
                            continue;
                        }
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                var3622 = pr.Game.ME.data.cgData;
                            } else {
                                var3622 = null;
                            }
                            if (var3622.itemIsLocked("RandomCC")) {
                                continue;
                            }
                        }
                        user10 = this.user;
                        hasUnlockedItem2 = this.user.itemMeta.hasUnlockedItem("RandomCC");
                        if (!hasUnlockedItem2 && this.lInfos.group != 4) {
                            continue;
                        }
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                var3645 = pr.Game.ME.data.cgData;
                            } else {
                                var3645 = null;
                            }
                            if (var3645.getPreset() == CGPreset.GlassNinja) {
                                continue;
                            }
                        }
                        if (armoryCheck) {
                            var49 = 0;
                            var3649 = new hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>(var49);
                            all = cast hl.types.ArrayObj.alloc(var3649);
                            var49 = 0;
                            dataItem3 = Data.item;
                            all8 = dataItem3.all;
                            all9 = (cast (dataItem3.all));
                            while (true) {
                                var74 = all9.length;
                                if (var49 >= var74) {
                                    break;
                                }
                                var74 = all9.length;
                                if ((var49 : UInt) >= (var74 : UInt)) {
                                    var3654 = null;
                                } else {
                                    array14 = (@:privateAccess (cast all9 : hl.types.ArrayObj<Dynamic>).array);
                                    var3656 = all9[var49];
                                    var3654 = var3656;
                                }
                                var49++;
                                if (var3654.droppable && var3654.group == 4) {
                                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                            var3673 = pr.Game.ME.data.cgData;
                                        } else {
                                            var3673 = null;
                                        }
                                        id6 = var3654.id;
                                        if (var3673.itemIsLocked(var3654.id)) {
                                            continue;
                                        }
                                    }
                                    if (!this.armory && level.LootGen.isDualWeapon(var3654) && (pr.Game.ME == null || pr.Game.ME.data.cgData == null) || this.user != null && !this.user.itemMeta.hasUnlockedItem(var3654.id) && this.lInfos.group != 4) {
                                        continue;
                                    }
                                    if ((__anon_32442).bind(__ClosureCtx_18058.Ctx(this, var3654))()) {
                                        var66 = all.push(var3654);
                                    }
                                }
                            }
                            var49 = 0;
                            var3693 = new hl.NativeArray<tool.InventItem>(var49);
                            allItems = cast hl.types.ArrayObj.alloc(var3693);
                            var49 = 0;
                            while (true) {
                                var74 = all.length;
                                if (var49 >= var74) {
                                    break;
                                }
                                var74 = all.length;
                                if ((var49 : UInt) >= (var74 : UInt)) {
                                    var3695 = null;
                                } else {
                                    allArray3 = (@:privateAccess (cast all : hl.types.ArrayObj<Dynamic>).array);
                                    var3697 = all[var49];
                                    var3695 = var3697;
                                }
                                var49++;
                                id7 = var3695.id;
                                var66 = allItems.push(tool.InventItem.fromItem(var3695.id, null));
                            }
                            var3700 = allItems;
                            dh11 = new tool.DecisionHelper(var3700);
                            var66 = dh11.elementsCount;
                            for (var74 in 0...var66) {
                                dh11All22 = cast dh11.all;
                                var3703 = dh11.all[var74];
                                if (!var3703.out) {
                                    dh11All23 = cast dh11.all;
                                    var3709 = dh11.all[var74];
                                    score8 = var3709.score;
                                    dh11All24 = cast dh11.all;
                                    var3715 = dh11.all[var74];
                                    item25 = var3715.item;
                                    var39 = var3715.item;
                                    var3709.score = score8 + (!this.isUnique(var39) ? -10.0 : 0.0);
                                }
                            }
                            var66 = dh11.elementsCount;
                            for (var74 in 0...var66) {
                                dh11All25 = cast dh11.all;
                                var3724 = dh11.all[var74];
                                if (!var3724.out) {
                                    dh11All26 = cast dh11.all;
                                    var3730 = dh11.all[var74];
                                    dh11All27 = cast dh11.all;
                                    var3735 = dh11.all[var74];
                                    item26 = var3735.item;
                                    var3735.item;
                                    rseed18 = this.rseed;
                                    seed15 = rseed18.seed;
                                    var3744 = (rseed18.seed * 16807.0) % 2147483647.0;
                                    rseed18.seed = var3744;
                                    var3730.score += ((Std.int(var3744) & 1073741823) : Int) % 10007 / 10007.0;
                                }
                            }
                            best3 = dh11.getBest();
                            item = best3;
                            if (item != null) {
                                this.finalizeItem(item, null, false, null, null);
                                item.addAffix("StartItem");
                                this.addFreeItemAt(room, var2606, var2608, item, null);
                            } else {
                                var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "Cannot add the start random sword", c: 16711680 });
                                if (null == null) {
                                    var3774 = cast level.LootGen.LAST_LOG;
                                    var3775 = cast {};
                                    var3775.icon = null;
                                    var2579 = "------------------------------------------------------";
                                    var3775.str = "------------------------------------------------------";
                                    var49 = 4935796;
                                    var3775.c = var49;
                                    var49 = var3774.push(var3775);
                                } else {
                                    var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                                    var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                                    var3791 = cast level.LootGen.LAST_LOG;
                                    var3792 = cast {};
                                    var3792.icon = null;
                                    var2579 = " ";
                                    var3792.str = " ";
                                    var49 = 16777215;
                                    var3792.c = var49;
                                    var49 = var3791.push(var3792);
                                }
                            }
                        } else {
                            continue;
                        }
                    case "StartShield":
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                var3809 = pr.Game.ME.data.cgData;
                            } else {
                                var3809 = null;
                            }
                            if (var3809.getPreset() == CGPreset.GlassNinja) {
                                continue;
                            }
                        }
                        item6 = null;
                        if (this.user != null) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                    var3828 = pr.Game.ME.data.cgData;
                                } else {
                                    var3828 = null;
                                }
                                itemIsLocked3 = var3828.itemIsLocked("RandomShield");
                                if (!itemIsLocked3) {
                                    if (this.user.itemMeta.hasUnlockedItem("RandomShield")) {
                                        var3835 = this.lInfos;
                                        var49 = var3835.group;
                                        var66 = 4;
                                        if (var49 == var66) {
                                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                var3845 = pr.Game.ME.data.cgData;
                                            } else {
                                                var3845 = null;
                                            }
                                            var3846 = var3845.getPreset();
                                            if (var3846 != CGPreset.GlassNinja) {
                                                if (armoryCheck) {
                                                    var49 = 0;
                                                    var3849 = new hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>(var49);
                                                    all = cast hl.types.ArrayObj.alloc(var3849);
                                                    var49 = 0;
                                                    var3851 = Data.item;
                                                    var3852 = var3851.all;
                                                    var3853 = (cast (var3852));
                                                    while (true) {
                                                        var74 = var3853.length;
                                                        if (var49 >= var74) {
                                                            break;
                                                        }
                                                        var74 = var3853.length;
                                                        if ((var49 : UInt) >= (var74 : UInt)) {
                                                            var3854 = null;
                                                        } else {
                                                            var3855 = (@:privateAccess (cast var3853 : hl.types.ArrayObj<Dynamic>).array);
                                                            var3856 = var3855[var49];
                                                            var3854 = var3856;
                                                        }
                                                        var49++;
                                                        if (var3854.droppable && var3854.group == 6) {
                                                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                                    var3873 = pr.Game.ME.data.cgData;
                                                                } else {
                                                                    var3873 = null;
                                                                }
                                                                if (var3873.itemIsLocked(var3854.id)) {
                                                                    continue;
                                                                }
                                                            }
                                                            if (!this.armory && level.LootGen.isDualWeapon(var3854) && (pr.Game.ME == null || pr.Game.ME.data.cgData == null) || this.user != null && !this.user.itemMeta.hasUnlockedItem(var3854.id) && this.lInfos.group != 4) {
                                                                continue;
                                                            }
                                                            var66 = all.push(var3854);
                                                        }
                                                    }
                                                    var49 = 0;
                                                    var3891 = new hl.NativeArray<tool.InventItem>(var49);
                                                    allItems = cast hl.types.ArrayObj.alloc(var3891);
                                                    var49 = 0;
                                                    while (true) {
                                                        var74 = all.length;
                                                        if (var49 >= var74) {
                                                            break;
                                                        }
                                                        var74 = all.length;
                                                        if ((var49 : UInt) >= (var74 : UInt)) {
                                                            var3893 = null;
                                                        } else {
                                                            var3894 = (@:privateAccess (cast all : hl.types.ArrayObj<Dynamic>).array);
                                                            var3895 = var3894[var49];
                                                            var3893 = var3895;
                                                        }
                                                        var49++;
                                                        var66 = allItems.push(tool.InventItem.fromItem(var3893.id, null));
                                                    }
                                                    var3899 = allItems;
                                                    dh11 = new tool.DecisionHelper(var3899);
                                                    var66 = dh11.elementsCount;
                                                    for (var74 in 0...var66) {
                                                        var3900 = cast dh11.all;
                                                        var3902 = var3900[var74];
                                                        if (!var3902.out) {
                                                            var3906 = cast dh11.all;
                                                            var3908 = var3906[var74];
                                                            var3911 = var3908.score;
                                                            var3912 = cast dh11.all;
                                                            var3914 = var3912[var74];
                                                            var3917 = var3914.item;
                                                            var3918 = var3917;
                                                            var3908.score = var3911 + (!this.isUnique(var3918) ? -10.0 : 0.0);
                                                        }
                                                    }
                                                    var66 = dh11.elementsCount;
                                                    for (var74 in 0...var66) {
                                                        var3922 = cast dh11.all;
                                                        var3924 = var3922[var74];
                                                        if (!var3924.out) {
                                                            var3928 = cast dh11.all;
                                                            var3930 = var3928[var74];
                                                            var3933 = cast dh11.all;
                                                            var3935 = var3933[var74];
                                                            var3938 = var3935.item;
                                                            var3938;
                                                            var3940 = this.rseed;
                                                            var3941 = var3940.seed;
                                                            var3943 = var3940.seed * 16807.0;
                                                            var3945 = var3943 % 2147483647.0;
                                                            var3940.seed = var3945;
                                                            var3930.score += ((Std.int(var3945) & 1073741823) : Int) % 10007 / 10007.0;
                                                        }
                                                    }
                                                    item6 = dh11.getBest();
                                                } else {
                                                    if (armoryCheck) {
                                                        item6 = tool.InventItem.fromItem("StartShield", null);
                                                    }
                                                }
                                            } else {
                                                if (armoryCheck) {
                                                    item6 = tool.InventItem.fromItem("StartShield", null);
                                                }
                                            }
                                        } else {
                                            if (armoryCheck) {
                                                var49 = 0;
                                                var3849 = new hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>(var49);
                                                all = cast hl.types.ArrayObj.alloc(var3849);
                                                var49 = 0;
                                                var3851 = Data.item;
                                                var3852 = var3851.all;
                                                var3853 = (cast (var3852));
                                                while (true) {
                                                    var74 = var3853.length;
                                                    if (var49 >= var74) {
                                                        break;
                                                    }
                                                    var74 = var3853.length;
                                                    if ((var49 : UInt) >= (var74 : UInt)) {
                                                        var3854 = null;
                                                    } else {
                                                        var3855 = (@:privateAccess (cast var3853 : hl.types.ArrayObj<Dynamic>).array);
                                                        var3856 = var3855[var49];
                                                        var3854 = var3856;
                                                    }
                                                    var49++;
                                                    if (var3854.droppable && var3854.group == 6) {
                                                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                                var3873 = pr.Game.ME.data.cgData;
                                                            } else {
                                                                var3873 = null;
                                                            }
                                                            if (var3873.itemIsLocked(var3854.id)) {
                                                                continue;
                                                            }
                                                        }
                                                        if (!this.armory && level.LootGen.isDualWeapon(var3854) && (pr.Game.ME == null || pr.Game.ME.data.cgData == null) || this.user != null && !this.user.itemMeta.hasUnlockedItem(var3854.id) && this.lInfos.group != 4) {
                                                            continue;
                                                        }
                                                        var66 = all.push(var3854);
                                                    }
                                                }
                                                var49 = 0;
                                                var3891 = new hl.NativeArray<tool.InventItem>(var49);
                                                allItems = cast hl.types.ArrayObj.alloc(var3891);
                                                var49 = 0;
                                                while (true) {
                                                    var74 = all.length;
                                                    if (var49 >= var74) {
                                                        break;
                                                    }
                                                    var74 = all.length;
                                                    if ((var49 : UInt) >= (var74 : UInt)) {
                                                        var3893 = null;
                                                    } else {
                                                        var3894 = (@:privateAccess (cast all : hl.types.ArrayObj<Dynamic>).array);
                                                        var3895 = var3894[var49];
                                                        var3893 = var3895;
                                                    }
                                                    var49++;
                                                    var66 = allItems.push(tool.InventItem.fromItem(var3893.id, null));
                                                }
                                                var3899 = allItems;
                                                dh11 = new tool.DecisionHelper(var3899);
                                                var66 = dh11.elementsCount;
                                                for (var74 in 0...var66) {
                                                    var3900 = cast dh11.all;
                                                    var3902 = var3900[var74];
                                                    if (!var3902.out) {
                                                        var3906 = cast dh11.all;
                                                        var3908 = var3906[var74];
                                                        var3911 = var3908.score;
                                                        var3912 = cast dh11.all;
                                                        var3914 = var3912[var74];
                                                        var3917 = var3914.item;
                                                        var3918 = var3917;
                                                        var3908.score = var3911 + (!this.isUnique(var3918) ? -10.0 : 0.0);
                                                    }
                                                }
                                                var66 = dh11.elementsCount;
                                                for (var74 in 0...var66) {
                                                    var3922 = cast dh11.all;
                                                    var3924 = var3922[var74];
                                                    if (!var3924.out) {
                                                        var3928 = cast dh11.all;
                                                        var3930 = var3928[var74];
                                                        var3933 = cast dh11.all;
                                                        var3935 = var3933[var74];
                                                        var3938 = var3935.item;
                                                        var3938;
                                                        var3940 = this.rseed;
                                                        var3941 = var3940.seed;
                                                        var3943 = var3940.seed * 16807.0;
                                                        var3945 = var3943 % 2147483647.0;
                                                        var3940.seed = var3945;
                                                        var3930.score += ((Std.int(var3945) & 1073741823) : Int) % 10007 / 10007.0;
                                                    }
                                                }
                                                item6 = dh11.getBest();
                                            } else {
                                                if (armoryCheck) {
                                                    item6 = tool.InventItem.fromItem("StartShield", null);
                                                }
                                            }
                                        }
                                    } else {
                                        if (armoryCheck) {
                                            item6 = tool.InventItem.fromItem("StartShield", null);
                                        }
                                    }
                                } else {
                                    if (armoryCheck) {
                                        item6 = tool.InventItem.fromItem("StartShield", null);
                                    }
                                }
                            } else {
                                if (this.user.itemMeta.hasUnlockedItem("RandomShield")) {
                                    var3835 = this.lInfos;
                                    var49 = var3835.group;
                                    var66 = 4;
                                    if (var49 == var66) {
                                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                            var3843 = pr.Game.ME;
                                            var3845 = pr.Game.ME.data.cgData;
                                        } else {
                                            var3845 = null;
                                        }
                                        var3846 = var3845.getPreset();
                                        if (var3846 != CGPreset.GlassNinja) {
                                            if (armoryCheck) {
                                                var49 = 0;
                                                var3849 = new hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>(var49);
                                                all = cast hl.types.ArrayObj.alloc(var3849);
                                                var49 = 0;
                                                var3851 = Data.item;
                                                var3852 = var3851.all;
                                                var3853 = (cast (var3852));
                                                while (true) {
                                                    var74 = var3853.length;
                                                    if (var49 >= var74) {
                                                        break;
                                                    }
                                                    var74 = var3853.length;
                                                    if ((var49 : UInt) >= (var74 : UInt)) {
                                                        var3854 = null;
                                                    } else {
                                                        var3855 = (@:privateAccess (cast var3853 : hl.types.ArrayObj<Dynamic>).array);
                                                        var3856 = var3855[var49];
                                                        var3854 = var3856;
                                                    }
                                                    var49++;
                                                    if (var3854.droppable && var3854.group == 6) {
                                                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                                var3873 = pr.Game.ME.data.cgData;
                                                            } else {
                                                                var3873 = null;
                                                            }
                                                            if (var3873.itemIsLocked(var3854.id)) {
                                                                continue;
                                                            }
                                                        }
                                                        if (!this.armory && level.LootGen.isDualWeapon(var3854) && (pr.Game.ME == null || pr.Game.ME.data.cgData == null) || this.user != null && !this.user.itemMeta.hasUnlockedItem(var3854.id) && this.lInfos.group != 4) {
                                                            continue;
                                                        }
                                                        var66 = all.push(var3854);
                                                    }
                                                }
                                                var49 = 0;
                                                var3891 = new hl.NativeArray<tool.InventItem>(var49);
                                                allItems = cast hl.types.ArrayObj.alloc(var3891);
                                                var49 = 0;
                                                while (true) {
                                                    var74 = all.length;
                                                    if (var49 >= var74) {
                                                        break;
                                                    }
                                                    var74 = all.length;
                                                    if ((var49 : UInt) >= (var74 : UInt)) {
                                                        var3893 = null;
                                                    } else {
                                                        var3894 = (@:privateAccess (cast all : hl.types.ArrayObj<Dynamic>).array);
                                                        var3895 = var3894[var49];
                                                        var3893 = var3895;
                                                    }
                                                    var49++;
                                                    var66 = allItems.push(tool.InventItem.fromItem(var3893.id, null));
                                                }
                                                var3899 = allItems;
                                                dh11 = new tool.DecisionHelper(var3899);
                                                var66 = dh11.elementsCount;
                                                for (var74 in 0...var66) {
                                                    var3900 = cast dh11.all;
                                                    var3902 = var3900[var74];
                                                    if (!var3902.out) {
                                                        var3906 = cast dh11.all;
                                                        var3908 = var3906[var74];
                                                        var3911 = var3908.score;
                                                        var3912 = cast dh11.all;
                                                        var3914 = var3912[var74];
                                                        var3917 = var3914.item;
                                                        var3918 = var3917;
                                                        var3908.score = var3911 + (!this.isUnique(var3918) ? -10.0 : 0.0);
                                                    }
                                                }
                                                var66 = dh11.elementsCount;
                                                for (var74 in 0...var66) {
                                                    var3922 = cast dh11.all;
                                                    var3924 = var3922[var74];
                                                    if (!var3924.out) {
                                                        var3928 = cast dh11.all;
                                                        var3930 = var3928[var74];
                                                        var3933 = cast dh11.all;
                                                        var3935 = var3933[var74];
                                                        var3938 = var3935.item;
                                                        var3938;
                                                        var3940 = this.rseed;
                                                        var3941 = var3940.seed;
                                                        var3943 = var3940.seed * 16807.0;
                                                        var3945 = var3943 % 2147483647.0;
                                                        var3940.seed = var3945;
                                                        var3930.score += ((Std.int(var3945) & 1073741823) : Int) % 10007 / 10007.0;
                                                    }
                                                }
                                                item6 = dh11.getBest();
                                            } else {
                                                if (armoryCheck) {
                                                    item6 = tool.InventItem.fromItem("StartShield", null);
                                                }
                                            }
                                        } else {
                                            if (armoryCheck) {
                                                item6 = tool.InventItem.fromItem("StartShield", null);
                                            }
                                        }
                                    } else {
                                        if (armoryCheck) {
                                            var49 = 0;
                                            var3849 = new hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>(var49);
                                            all = cast hl.types.ArrayObj.alloc(var3849);
                                            var49 = 0;
                                            var3851 = Data.item;
                                            var3852 = var3851.all;
                                            var3853 = (cast (var3852));
                                            while (true) {
                                                var74 = var3853.length;
                                                if (var49 >= var74) {
                                                    break;
                                                }
                                                var74 = var3853.length;
                                                if ((var49 : UInt) >= (var74 : UInt)) {
                                                    var3854 = null;
                                                } else {
                                                    var3855 = (@:privateAccess (cast var3853 : hl.types.ArrayObj<Dynamic>).array);
                                                    var3856 = var3855[var49];
                                                    var3854 = var3856;
                                                }
                                                var49++;
                                                if (var3854.droppable && var3854.group == 6) {
                                                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                                            var3871 = pr.Game.ME;
                                                            var3873 = pr.Game.ME.data.cgData;
                                                        } else {
                                                            var3873 = null;
                                                        }
                                                        if (var3873.itemIsLocked(var3854.id)) {
                                                            continue;
                                                        }
                                                    }
                                                    if (!this.armory && level.LootGen.isDualWeapon(var3854) && (pr.Game.ME == null || pr.Game.ME.data.cgData == null) || this.user != null && !this.user.itemMeta.hasUnlockedItem(var3854.id) && this.lInfos.group != 4) {
                                                        continue;
                                                    }
                                                    var66 = all.push(var3854);
                                                }
                                            }
                                            var49 = 0;
                                            var3891 = new hl.NativeArray<tool.InventItem>(var49);
                                            allItems = cast hl.types.ArrayObj.alloc(var3891);
                                            var49 = 0;
                                            while (true) {
                                                var74 = all.length;
                                                if (var49 >= var74) {
                                                    break;
                                                }
                                                var74 = all.length;
                                                if ((var49 : UInt) >= (var74 : UInt)) {
                                                    var3893 = null;
                                                } else {
                                                    var3894 = (@:privateAccess (cast all : hl.types.ArrayObj<Dynamic>).array);
                                                    var3895 = var3894[var49];
                                                    var3893 = var3895;
                                                }
                                                var49++;
                                                id8 = var3893.id;
                                                var66 = allItems.push(tool.InventItem.fromItem(var3893.id, null));
                                            }
                                            var3899 = allItems;
                                            dh11 = new tool.DecisionHelper(var3899);
                                            var66 = dh11.elementsCount;
                                            for (var74 in 0...var66) {
                                                var3900 = cast dh11.all;
                                                var3902 = var3900[var74];
                                                if (!var3902.out) {
                                                    var3906 = cast dh11.all;
                                                    var3908 = var3906[var74];
                                                    var3911 = var3908.score;
                                                    var3912 = cast dh11.all;
                                                    var3914 = var3912[var74];
                                                    var3917 = var3914.item;
                                                    var3918 = var3917;
                                                    var3908.score = var3911 + (!this.isUnique(var3918) ? -10.0 : 0.0);
                                                }
                                            }
                                            var66 = dh11.elementsCount;
                                            for (var74 in 0...var66) {
                                                var3922 = cast dh11.all;
                                                var3924 = var3922[var74];
                                                if (!var3924.out) {
                                                    var3928 = cast dh11.all;
                                                    var3930 = var3928[var74];
                                                    var3933 = cast dh11.all;
                                                    var3935 = var3933[var74];
                                                    var3938 = var3935.item;
                                                    var3938;
                                                    var3940 = this.rseed;
                                                    var3941 = var3940.seed;
                                                    var3943 = var3940.seed * 16807.0;
                                                    var3945 = var3943 % 2147483647.0;
                                                    var3940.seed = var3945;
                                                    var3930.score += ((Std.int(var3945) & 1073741823) : Int) % 10007 / 10007.0;
                                                }
                                            }
                                            item6 = dh11.getBest();
                                        } else {
                                            if (armoryCheck) {
                                                item6 = tool.InventItem.fromItem("StartShield", null);
                                            }
                                        }
                                    }
                                } else {
                                    if (armoryCheck) {
                                        item6 = tool.InventItem.fromItem("StartShield", null);
                                    }
                                }
                            }
                        } else {
                            if (armoryCheck) {
                                item6 = tool.InventItem.fromItem("StartShield", null);
                            }
                        }
                        if (item6 != null) {
                            this.finalizeItem(item6, null, false, null, null);
                            item6.addAffix("StartItem");
                            this.addFreeItemAt(room, var2606, var2608, item6, null);
                        } else {
                            var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "Cannot add the start random shield", c: 16711680 });
                            if (null == null) {
                                var3979 = cast level.LootGen.LAST_LOG;
                                var3980 = cast {};
                                var3980.icon = null;
                                var2579 = "------------------------------------------------------";
                                var3980.str = "------------------------------------------------------";
                                var49 = 4935796;
                                var3980.c = var49;
                                var49 = var3979.push(var3980);
                            } else {
                                var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                                var49 = level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                                var3996 = cast level.LootGen.LAST_LOG;
                                var3997 = cast {};
                                var3997.icon = null;
                                var2579 = " ";
                                var3997.str = " ";
                                var49 = 16777215;
                                var3997.c = var49;
                                var49 = var3996.push(var3997);
                            }
                        }
                    default:
                        continue;
                }
            }
        }
        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
        level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + "FORGE UPGRADES & LEGENDARIES" + " ============================================================", c: 16777215 });
        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
        if (this.user != null) {
            if (!(0.0 < this.user.itemMeta.f_getIngameLootRatio(1))) {
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        var4045 = pr.Game.ME.data.cgData;
                    } else {
                        var4045 = null;
                    }
                    hasCustomForgePrct2 = var4045.hasCustomForgePrct();
                    if (hasCustomForgePrct2) {
                        if (this.user == null) {
                            maxUpLevelOnStartItems = 1;
                        } else {
                            maxUpLevelOnStartItems = this.user.br_getMaxUpLevelForStartItems();
                        }
                        var4054 = this.user.itemMeta.f_getMaxUpgradeLevel() + 1;
                        for (up in 1...var4054) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                    var4070 = pr.Game.ME.data.cgData;
                                } else {
                                    var4070 = null;
                                }
                                var61 = var4070.prctForge;
                                var66 = 1;
                                var49 = up - var66;
                                var66 = var61.length;
                                var4071 = var61[var49];
                                if (var4071 >= 0.0) {
                                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                        var4083 = pr.Game.ME.data.cgData;
                                    } else {
                                        var4083 = null;
                                    }
                                    var4084 = var4083.prctForge;
                                    var66 = 1;
                                    var49 = up - var66;
                                    r = var4084[var49];
                                } else {
                                    if (this.user != null) {
                                        r = this.user.itemMeta.f_getIngameLootRatio(up);
                                    } else {
                                        r = 0.0;
                                    }
                                }
                            } else {
                                if (this.user != null) {
                                    r = this.user.itemMeta.f_getIngameLootRatio(up);
                                } else {
                                    r = 0.0;
                                }
                            }
                            if (r <= 0.0) {
                                continue;
                            }
                            var49 = 0;
                            var4091 = new hl.NativeArray<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>(var49);
                            var4092 = cast hl.types.ArrayObj.alloc(var4091);
                            var49 = 0;
                            var4093 = cast this.regLoots;
                            while (true) {
                                var74 = var4093.length;
                                if (var49 >= var74) {
                                    break;
                                }
                                var74 = var4093.length;
                                if ((var49 : UInt) >= (var74 : UInt)) {
                                    var144 = null;
                                } else {
                                    var4094 = (@:privateAccess (cast var4093 : hl.types.ArrayObj<Dynamic>).array);
                                    var4095 = var4094[var49];
                                    var144 = var4095;
                                }
                                var49++;
                                var39 = var144.i;
                                var66 = var39.getUpgradeLevel();
                                if (up >= var66 && var144.i.canReceiveAffix("QualityUp") && !var144.i.hasAffix("Legendary") && !var144.i.hasAffix("Cursed") && !var144.i.hasTag("RustyItem") && !var144.i.hasTag("DualWeaponOffhand") && (maxUpLevelOnStartItems >= up || !var144.i.hasAffix("StartItem"))) {
                                    var66 = var4092.push(var144);
                                }
                            }
                            upLoots = var4092;
                            var4108 = upLoots;
                            var4109 = this.rseed;
                            var4110 = var4109.random;
                            Lib.shuffleArray(var4108, var4110);
                            var49 = upLoots.length;
                            var4111 = var49;
                            n = Std.int(r * var4111);
                            var66 = up;
                            var4114 = new hl.Ref(var66);
                            var4115 = Native.n6267_itos(var66, var4114);
                            var4117 = "Applying upgrade " + (@:privateAccess String.__alloc__(var4115, var66));
                            var4119 = var4117 + " (";
                            var4121 = Lang.getRawItemUpgradeSuffix(up, false);
                            var4122 = var4119 + var4121;
                            var4124 = var4122 + ") to ";
                            var66 = n;
                            var4125 = new hl.Ref(var66);
                            var4126 = Native.n6267_itos(var66, var4125);
                            var4128 = var4124 + (@:privateAccess String.__alloc__(var4126, var66));
                            var4130 = var4128 + "/";
                            var66 = upLoots.length;
                            var4131 = new hl.Ref(var66);
                            var4132 = Native.n6267_itos(var66, var4131);
                            var4134 = var4130 + (@:privateAccess String.__alloc__(var4132, var66));
                            var4136 = var4134 + " items (";
                            var4138 = r * 100.0;
                            var66 = 1;
                            var4139 = var66;
                            if (var4139 == null) {
                                var66 = 2;
                                var4140 = var66;
                                var4139 = var4140;
                            }
                            var66 = cast(var4139, Int);
                            if (var66 <= 0) {
                                var4144 = (var4138 > 0.0 ? var4138 + 0.5 : (var4138 < 0.0 ? var4138 - 0.5 : 0.0));
                                var74 = Std.int(var4144);
                                var4147 = var74;
                                var4148 = var4147;
                            } else {
                                var4150 = var66;
                                var4151 = Math.pow(10.0, var4150);
                                var4152 = var4138 * var4151;
                                var4155 = (var4138 * var4151 > 0.0 ? var4152 + 0.5 : (var4152 < 0.0 ? var4152 - 0.5 : 0.0));
                                var74 = Std.int(var4155);
                                var4158 = var74;
                                var4148 = var4158 / var4151;
                            }
                            var4160 = new hl.Ref(var74);
                            var4161 = Native.n19131_ftos(var4148, var4160);
                            var4163 = var4136 + (@:privateAccess String.__alloc__(var4161, var74));
                            var4165 = var4163 + "%)";
                            var4166 = var4165;
                            var145 = Assets.gameElements;
                            var74 = up - 1;
                            var4170 = var145.getTile("itemUpgrade", var74, (null : libs.heaps.slib.TileFlipMode));
                            var4172 = 16773905;
                            if (var4172 == null) {
                                var4172 = 16777215;
                            }
                            var4175 = cast level.LootGen.LAST_LOG;
                            if (null != null) {
                                var4176 = null.kind;
                                switch (var4176) {
                                    case Weapon(enumParam4403):
                                        var102 = Assets.getItem(enumParam4403);
                                    case Active(enumParam4404):
                                        var102 = Assets.getItem(enumParam4404);
                                    case Talisman(enumParam4405):
                                        var102 = Assets.getItem(enumParam4405);
                                    case BagItem(enumParam4406):
                                        var102 = Assets.getItem(enumParam4406);
                                    case __D_Passive:
                                        var102 = null;
                                    case Consumable(enumParam4407):
                                        var102 = Assets.getItem(enumParam4407);
                                    case PreciousLoot(enumParam4408):
                                        var102 = Assets.getItem(enumParam4408);
                                    case Meta(enumParam4409):
                                        var102 = Assets.getItem(enumParam4409);
                                    case Perk(enumParam4410):
                                        var102 = Assets.getItem(enumParam4410);
                                    case Skin(enumParam4411):
                                        var102 = Assets.getItem(enumParam4411);
                                    case Head(enumParam4412):
                                        var102 = Assets.getItem(enumParam4412);
                                    case Aspect(enumParam4413):
                                        var102 = Assets.getItem(enumParam4413);
                                    case BossRushStatueUnlock(enumParam4414):
                                        var102 = Assets.getItem(enumParam4414);
                                }
                            } else {
                                var102 = var4170;
                            }
                            var4175.push({ icon: var102, str: Std.string(var4166), c: cast(var4172, Int) });
                            while (n > 0) {
                                var66 = upLoots.length;
                                if (var66 <= 0) {
                                    break;
                                }
                                var4209 = this.rseed;
                                var4210 = upLoots;
                                var4211 = var4209.arraySplice(var4210);
                                l1 = var4211;
                                var39 = l1.i;
                                this.upgradeAndRerollItem(var39, up);
                                var66 = 0;
                                var4213 = cast this.shops;
                                while (true) {
                                    if (var66 >= var4213.length) {
                                        break;
                                    }
                                    s = var4213[var66];
                                    var66++;
                                    var152 = s.m;
                                    for (mi in var152.items) {
                                        if (mi.i == l1.i) {
                                            old = mi.p;
                                            mi.p = mi.i.getDefaultPriceWithAffixes();
                                        }
                                    }
                                }
                                n--;
                            }
                        }
                    }
                }
            } else {
                if (this.user == null) {
                    maxUpLevelOnStartItems = 1;
                } else {
                    maxUpLevelOnStartItems = this.user.br_getMaxUpLevelForStartItems();
                }
                var4054 = this.user.itemMeta.f_getMaxUpgradeLevel() + 1;
                for (up in 1...var4054) {
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var4068 = pr.Game.ME;
                            var4070 = pr.Game.ME.data.cgData;
                        } else {
                            var4070 = null;
                        }
                        var61 = var4070.prctForge;
                        var66 = 1;
                        var49 = up - var66;
                        var66 = var61.length;
                        var4071 = var61[var49];
                        if (var4071 >= 0.0) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                var4081 = pr.Game.ME;
                                var4083 = pr.Game.ME.data.cgData;
                            } else {
                                var4083 = null;
                            }
                            var4084 = var4083.prctForge;
                            var66 = 1;
                            var49 = up - var66;
                            r = var4084[var49];
                        } else {
                            if (this.user != null) {
                                r = this.user.itemMeta.f_getIngameLootRatio(up);
                            } else {
                                r = 0.0;
                            }
                        }
                    } else {
                        if (this.user != null) {
                            user11 = this.user;
                            r = this.user.itemMeta.f_getIngameLootRatio(up);
                        } else {
                            r = 0.0;
                        }
                    }
                    if (r <= 0.0) {
                        continue;
                    }
                    var49 = 0;
                    var4091 = new hl.NativeArray<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>(var49);
                    var4092 = cast hl.types.ArrayObj.alloc(var4091);
                    var49 = 0;
                    var4093 = cast this.regLoots;
                    while (true) {
                        var74 = var4093.length;
                        if (var49 >= var74) {
                            break;
                        }
                        var74 = var4093.length;
                        if ((var49 : UInt) >= (var74 : UInt)) {
                            var144 = null;
                        } else {
                            var4094 = (@:privateAccess (cast var4093 : hl.types.ArrayObj<Dynamic>).array);
                            var4095 = var4094[var49];
                            var144 = var4095;
                        }
                        var49++;
                        var39 = var144.i;
                        var66 = var39.getUpgradeLevel();
                        if (up >= var66 && var144.i.canReceiveAffix("QualityUp") && !var144.i.hasAffix("Legendary") && !var144.i.hasAffix("Cursed") && !var144.i.hasTag("RustyItem") && !var144.i.hasTag("DualWeaponOffhand") && (maxUpLevelOnStartItems >= up || !var144.i.hasAffix("StartItem"))) {
                            var66 = var4092.push(var144);
                        }
                    }
                    upLoots = var4092;
                    var4108 = upLoots;
                    var4109 = this.rseed;
                    var4110 = var4109.random;
                    Lib.shuffleArray(var4108, var4110);
                    var49 = upLoots.length;
                    var4111 = var49;
                    n = Std.int(r * var4111);
                    var66 = up;
                    var4114 = new hl.Ref(var66);
                    var4115 = Native.n6267_itos(var66, var4114);
                    var4117 = "Applying upgrade " + (@:privateAccess String.__alloc__(var4115, var66));
                    var4119 = var4117 + " (";
                    var4121 = Lang.getRawItemUpgradeSuffix(up, false);
                    var4122 = var4119 + var4121;
                    var4124 = var4122 + ") to ";
                    var66 = n;
                    var4125 = new hl.Ref(var66);
                    var4126 = Native.n6267_itos(var66, var4125);
                    var4128 = var4124 + (@:privateAccess String.__alloc__(var4126, var66));
                    var4130 = var4128 + "/";
                    var66 = upLoots.length;
                    var4131 = new hl.Ref(var66);
                    var4132 = Native.n6267_itos(var66, var4131);
                    var4134 = var4130 + (@:privateAccess String.__alloc__(var4132, var66));
                    var4136 = var4134 + " items (";
                    var4138 = r * 100.0;
                    var66 = 1;
                    var4139 = var66;
                    if (var4139 == null) {
                        var66 = 2;
                        var4140 = var66;
                        var4139 = var4140;
                    }
                    var66 = cast(var4139, Int);
                    if (var66 <= 0) {
                        var4144 = (var4138 > 0.0 ? var4138 + 0.5 : (var4138 < 0.0 ? var4138 - 0.5 : 0.0));
                        var74 = Std.int(var4144);
                        var4147 = var74;
                        var4148 = var4147;
                    } else {
                        var4150 = var66;
                        var4151 = Math.pow(10.0, var4150);
                        var4152 = var4138 * var4151;
                        var4155 = (var4138 * var4151 > 0.0 ? var4152 + 0.5 : (var4152 < 0.0 ? var4152 - 0.5 : 0.0));
                        var74 = Std.int(var4155);
                        var4158 = var74;
                        var4148 = var4158 / var4151;
                    }
                    var4160 = new hl.Ref(var74);
                    var4161 = Native.n19131_ftos(var4148, var4160);
                    var4163 = var4136 + (@:privateAccess String.__alloc__(var4161, var74));
                    var4165 = var4163 + "%)";
                    var4166 = var4165;
                    var145 = Assets.gameElements;
                    var74 = up - 1;
                    var4170 = var145.getTile("itemUpgrade", var74, (null : libs.heaps.slib.TileFlipMode));
                    var4172 = 16773905;
                    if (var4172 == null) {
                        var4172 = 16777215;
                    }
                    var4175 = cast level.LootGen.LAST_LOG;
                    if (null != null) {
                        var4176 = null.kind;
                        switch (var4176) {
                            case Weapon(enumParam4415):
                                var102 = Assets.getItem(enumParam4415);
                            case Active(enumParam4416):
                                var102 = Assets.getItem(enumParam4416);
                            case Talisman(enumParam4417):
                                var102 = Assets.getItem(enumParam4417);
                            case BagItem(enumParam4418):
                                var102 = Assets.getItem(enumParam4418);
                            case __D_Passive:
                                var102 = null;
                            case Consumable(enumParam4419):
                                var102 = Assets.getItem(enumParam4419);
                            case PreciousLoot(enumParam4420):
                                var102 = Assets.getItem(enumParam4420);
                            case Meta(enumParam4421):
                                var102 = Assets.getItem(enumParam4421);
                            case Perk(enumParam4422):
                                var102 = Assets.getItem(enumParam4422);
                            case Skin(enumParam4423):
                                var102 = Assets.getItem(enumParam4423);
                            case Head(enumParam4424):
                                var102 = Assets.getItem(enumParam4424);
                            case Aspect(enumParam4425):
                                var102 = Assets.getItem(enumParam4425);
                            case BossRushStatueUnlock(enumParam4426):
                                var102 = Assets.getItem(enumParam4426);
                        }
                    } else {
                        var102 = var4170;
                    }
                    var4175.push({ icon: var102, str: Std.string(var4166), c: cast(var4172, Int) });
                    while (n > 0) {
                        var66 = upLoots.length;
                        if (var66 <= 0) {
                            break;
                        }
                        var4209 = this.rseed;
                        var4210 = upLoots;
                        var4211 = var4209.arraySplice(var4210);
                        l1 = var4211;
                        var39 = l1.i;
                        this.upgradeAndRerollItem(var39, up);
                        var66 = 0;
                        var4213 = cast this.shops;
                        while (true) {
                            if (var66 >= var4213.length) {
                                break;
                            }
                            s = var4213[var66];
                            var66++;
                            var152 = s.m;
                            for (mi in var152.items) {
                                if (mi.i == l1.i) {
                                    old = mi.p;
                                    mi.p = mi.i.getDefaultPriceWithAffixes();
                                }
                            }
                        }
                        n--;
                    }
                }
            }
        }
        if (this.lFlags & 1 << 0 == 0 && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.legendariesDisabled)) {
            this.generateLegendaries();
        }
        if (this.lFlags & 1 << 4 == 0) {
            var var154: Null<Int> = 0;
            var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
            if (null != null) {
                var4261 = lInfosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var4261 = lInfosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var4261 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var154 != null) {
                            var4261 = lInfosFlagsProps.metaFlags & 1 << cast(var154, Int) != 0;
                        } else {
                            var4261 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var4261) {
                this.initBossLevelGold();
            } else {
                this.initGold(lootRooms);
            }
        }
    }

    public function fillRoomLootsWithCursedChestContent(room: Room): Void {
        var var57: Int;
        var var107: String;
        var content: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        var item: tool.InventItem = this.pickAny(3, 2, 0);
        if (item != null) {
            this.finalizeItem(item, Std.int(cast 1), room, ["cursed", "colorless"]);
            if (item.canReceiveAffix("Colorless")) {
                item.addAffix("Colorless");
            }
            if (item.canReceiveAffix("Cursed")) {
                item.addAffix("Cursed");
            }
            if (item.canReceiveAffix("QualityUp")) {
                if (this.user.br_hasDifficultyBonus()) {
                    var57 = Std.int(cast 3);
                } else {
                    var57 = Std.int(cast 2);
                }
                this.upgradeAndRerollItem(item, var57);
            }
            content.push(item);
        } else {
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "No item available for this cursed chest", c: 16711680 });
            if (null == null) {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
            }
        }
        if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll) {
            var107 = "TwitchAnyUp";
        } else {
            var107 = (this.lInfos.group == 4 ? "AllUp" : "AnyUp");
        }
        var scroll: tool.InventItem = tool.InventItem.fromItem(var107, null);
        this.finalizeItem(scroll, null, room, ["cursed"]);
        content.push(scroll);
        if (this.lInfos.group != 4) {
            var rseed2: Rand = this.rseed;
            var var126: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var126;
            if (((Std.int(var126) & 1073741823) : Int) % 10007 / 10007.0 < 0.25) {
                item = tool.InventItem.fromItem((this.lInfos.group == 4 ? "BigGemScore" : "HugeGem"), this.lootLevel);
                content.push(item);
                this.finalizeItem(item, null, room, ["cursed"]);
            } else {
                item = tool.InventItem.fromItem((this.lInfos.group == 4 ? "MediumGemScore" : "BigGem"), this.lootLevel);
                content.push(item);
                this.finalizeItem(item, null, room, ["cursed"]);
            }
        }
        room.loots.push(RoomLoot.Chest(content, false));
    }

    public function fillSpecificLoreRoomTemplateWithLoots(room: Room): Void {
        var item: tool.InventItem;
        var var77: Float;
        var var83: Float;
        var roomRTemplate: String = room.rTemplate;
        switch (roomRTemplate) {
            case "TumulusSalleTresor":
                this.fillRoomLootsWithTreasureChestContent(room, null);
            case "TumulusSalleTresorLoot":
                var items: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
                items.push(this.pickAny(1, 0, 0));
                items.push(this.pickAny(1, 1, 0));
                items.push(this.pickAny(0, 1, 0));
                var rect: tool.CRect = room.getMarkerRect("SpecialEquipment", null);
                var var18: Float = 6 * (items.length - 1);
                var wid: Float = (var18 < 12.0 ? var18 : 12.0);
                var j: Int = 0;
                var var64: Int = 0;
                while (true) {
                    if (var64 >= items.length) {
                        break;
                    }
                    item = items[var64];
                    var64++;
                    if (item == null) {
                        continue;
                    }
                    this.finalizeLegendaryItem(item, Std.int(cast 2), false, null, null);
                    var77 = Std.int(rect.cx + rect.wid * 0.5);
                    var83 = items.length - 1;
                    this.addFreeItemAt(room, Std.int(var77 - wid * 0.5 + wid * j / (var83 < 1.0 ? 1.0 : var83)), rect.cy + rect.hei - 1, item, true);
                    j++;
                }
        }
    }

    public function fillMandatoryLootsInLoreRooms(room: Room): Void {
        var var29: CustomGameData;
        if (room.rTemplate == "DookuCastleMedusaTreasure") {
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    var29 = pr.Game.ME.data.cgData;
                } else {
                    var29 = null;
                }
                if (var29.freeObjectDisabled) {
                    room.loots.push(RoomLoot.Chest([tool.InventItem.fromItem("PetrifiedKey", null)], false));
                } else {
                    this.fillRoomLootsWithTreasureChestContent(room, [tool.InventItem.fromItem("PetrifiedKey", null)]);
                }
            } else {
                this.fillRoomLootsWithTreasureChestContent(room, [tool.InventItem.fromItem("PetrifiedKey", null)]);
            }
        }
    }

    public function fillRoomLootsWithTreasureChestContent(room: Room, bonusItems: Array<tool.InventItem>): Void {
        var items: Array<tool.InventItem>;
        var n: Int;
        var i: Int;
        var item: tool.InventItem;
        var rseed3: Rand;
        var var219: Float;
        var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var237: Float;
        var cValue1: Dynamic;
        var typeof2: Type.ValueType;
        var var337: String;
        var var47: Array<Float>;
        var var256: Float;
        var var50: Float;
        var var266: Float;
        var var278: Float;
        var var291: Float;
        var var294: Float;
        var var310: Float;
        var var318: Float;
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            var loots: Array<tool.InventItem> = pr.Game.ME.bossRush.getRewardLoots();
            room.loots.push(RoomLoot.Chest(loots, false));
        } else {
            var rseed2: Rand = this.rseed;
            var var63: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var63;
            if (((Std.int(var63) & 1073741823) : Int) % 10007 / 10007.0 < 0.04 && this.lInfos.group != 4 && !this.isBank) {
                items = ([] : Array<tool.InventItem>);
                n = Std.int(cast 8);
                i = 0;
                while (i < n) {
                    i++;
                    items.push(tool.InventItem.fromItem("Cell", null));
                }
                if (bonusItems != null) {
                    items = cast items.concat(bonusItems);
                }
                room.loots.push(RoomLoot.Chest(items, true));
            } else {
                items = ([] : Array<tool.InventItem>);
                item = this.pickAny(1, 1, 0);
                if (item == null && bonusItems == null) {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "No item available for this chest", c: 16711680 });
                    if (null == null) {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    }
                    return;
                }
                if (this.isBank) {
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("SpawnerGem", null));
                    items.push(tool.InventItem.fromItem("HugeGem", null));
                    if (item != null) {
                        this.finalizeItem(item, 2, room, ["treasure"]);
                        if (item.canReceiveAffix("Colorless")) {
                            item.addAffix("Colorless");
                        }
                    }
                } else {
                    if (item != null) {
                        this.finalizeItem(item, 1, room, ["treasure"]);
                    }
                }
                if (item != null) {
                    items.push(item);
                }
                if (bonusItems != null) {
                    items = cast items.concat(bonusItems);
                }
                rseed3 = this.rseed;
                var219 = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = var219;
                if (((Std.int(var219) & 1073741823) : Int) % 10007 / 10007.0 < 0.15 && this.lInfos.group != 4 || this.isBank) {
                    if (this.isBank) {
                        if (Data.truelle == null) {
                            c = null;
                        } else {
                            c = Data.truelle.byId.get("U28_BankTreasureChest");
                        }
                        if (c == null) {
                            var237 = 0.0;
                        } else {
                            cValue1 = c.value1;
                            if (cValue1 == null) {
                                var237 = 0.0;
                            } else {
                                typeof2 = Type.typeof(cValue1);
                                switch (typeof2) {
                                    case TInt, TFloat:
                                        var237 = cast(cValue1, Float);
                                    case TBool:
                                        var237 = (cast(cValue1, Bool) == true ? 1.0 : 0.0);
                                    case TClass(var44):
                                        if (var44 != hl.types.ArrayBase) {
                                            if (var44 != String) {
                                                var237 = 0.0;
                                            } else {
                                                if (cValue1 == null) {
                                                    var337 = null;
                                                } else {
                                                    var337 = Std.string(cValue1);
                                                }
                                                var237 = cast(Std.parseInt("0x" + var337.substr(1, 999)), Int);
                                            }
                                        } else {
                                            var47 = cValue1;
                                            if (var47.length == 1) {
                                                if (Cdb.NO_RANDOM) {
                                                    var237 = var47[0];
                                                } else {
                                                    var256 = var47[0];
                                                    if (null == null) {
                                                        var50 = 0.9 + Math.random() * 0.20000000000000007;
                                                    } else {
                                                        var266 = (null.seed * 16807.0) % 2147483647.0;
                                                        null.seed = var266;
                                                        var50 = 0.9 + ((Std.int(var266) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                    }
                                                    var278 = var256 * var50;
                                                    if (Type.typeof(var47[0]) == Type.ValueType.TInt) {
                                                        var291 = Std.int((var278 > 0.0 ? var278 + 0.5 : (var278 < 0.0 ? var278 - 0.5 : 0.0)));
                                                    } else {
                                                        var291 = var278;
                                                    }
                                                    var237 = var291;
                                                }
                                            } else {
                                                if (null == null) {
                                                    var294 = var47[0];
                                                    var237 = var294 + Math.random() * (var47[1] - var294);
                                                } else {
                                                    var310 = var47[0];
                                                    var318 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var318;
                                                    var237 = var310 + ((Std.int(var318) & 1073741823) : Int) % 10007 / 10007.0 * (var47[1] - var310);
                                                }
                                            }
                                        }
                                    default:
                                        var237 = 0.0;
                                }
                            }
                        }
                        n = Std.int(var237);
                    } else {
                        n = Std.int(cast 5);
                    }
                    i = 0;
                    while (i < n) {
                        i++;
                        items.push(tool.InventItem.fromItem("Cell", null));
                    }
                }
                room.loots.push(RoomLoot.Chest(items, false));
            }
        }
    }

    public function upgradeAndRerollItem(i: tool.InventItem, upLevel: Int, upgradePaired: Bool = true): Void {
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var old: Int;
        if (upLevel <= 0 || i.hasAffix("Legendary")) {
            return;
        }
        var keptAffixes: Array<String> = ([] : Array<String>);
        var iAffixes: Array<String> = cast i.affixes;
        for (k in iAffixes) {
            dataAffix = Data.affix;
            byId2 = dataAffix.byId;
            if ((cast dataAffix.byId.get(k) : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).keepOnReroll) {
                keptAffixes.push(k);
            }
        }
        this.itemGen.generateStats(i, this.user, upLevel, false, i.hasAffix("Colorless"), false, keptAffixes);
        for (a in keptAffixes) {
            if (a == "CantPutInBackpack") {
                i.addAffix(a, true);
            } else {
                i.addAffix(a);
            }
        }
        if (upgradePaired && i.get_pairedItem() != null) {
            this.upgradeAndRerollItem(i.get_pairedItem(), upLevel, false);
        }
        for (s in this.shops) {
            for (mi in (cast s.m.items : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>)) {
                if (mi.i == i) {
                    old = mi.p;
                    mi.p = mi.i.getDefaultPriceWithAffixes();
                }
            }
        }
    }

    public function initMoneyDoor(r: Room, i: tool.InventItem, gold: Float, curse: Int, compensate: Null<Float> = 0.0): Float {
        var p: Int = Const.prettifyPrice(gold);
        r.genData.doorCost = p;
        r.genData.doorCurse = curse;
        var var15: Float = cast(compensate, Float);
        compensate = (var15 < 0.0 ? 0.0 : (var15 > 1.0 ? 1.0 : var15));
        return p * cast(compensate, Float);
    }

    public function getFirstFreeItemDataIn(r: Room): tool.InventItem {
        var y: Int;
        var x: Int;
        for (l in r.loots) {
            switch ((l : RoomLoot)) {
                case FreeItem(enumParam20, enumParam19, i, _):
                    y = enumParam19;
                    x = enumParam20;
                    return i;
                case FreeBlueprint(enumParam22, enumParam21, k, _):
                    y = enumParam21;
                    x = enumParam22;
                    return tool.InventItem.fromItem(k, null);
                default:
            }
        }
        return null;
    }

    public function pickHealing(chanceSmall: Int, chanceLarge: Int, canBeInfected: Bool): tool.InventItem {
        var var58: CustomGameData;
        var rseed2: Rand;
        var var64: Float;
        var var70: Float;
        var var80: CustomGameData;
        var var24: Bool;
        var propsPrct: Float;
        var var91: Rand;
        var var96: Float;
        var r: Float;
        var var122: Float;
        var rlist: RandList = new RandList(this.rseed.random, cast null);
        rlist.add(tool.InventItem.fromItem(level.LootGen.getSmallHealingKind(), 1), chanceSmall);
        rlist.add(tool.InventItem.fromItem(level.LootGen.getLargeHealingKind(), 1), chanceLarge);
        var i: tool.InventItem = rlist.draw(null);
        if (this.user.br_hasInfection()) {
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    var58 = pr.Game.ME.data.cgData;
                } else {
                    var58 = null;
                }
                if (var58.prctOfInfectedFood >= 0.0) {
                    if (canBeInfected) {
                        rseed2 = this.rseed;
                        var64 = (rseed2.seed * 16807.0) % 2147483647.0;
                        rseed2.seed = var64;
                        var70 = ((Std.int(var64) & 1073741823) : Int) % 10007 / 10007.0;
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var80 = pr.Game.ME.data.cgData;
                        } else {
                            var80 = null;
                        }
                        var24 = var70 < var80.prctOfInfectedFood;
                    } else {
                        var24 = false;
                    }
                    if (var24) {
                        i.addAffix("InfectedFood", true);
                    } else {
                        propsPrct = cast((cast Data.affix.byId.get("CleanFood") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float);
                        if (propsPrct > 0.0) {
                            i.addAffix("CleanFood", true);
                        }
                    }
                } else {
                    var91 = this.rseed;
                    var96 = (var91.seed * 16807.0) % 2147483647.0;
                    var91.seed = var96;
                    r = ((Std.int(var96) & 1073741823) : Int) % 10007 / 10007.0;
                    if (canBeInfected && r < cast((cast Data.truelle.byId.get("InfectedFoodChance") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float)) {
                        i.addAffix("InfectedFood", true);
                    } else {
                        var122 = cast((cast Data.affix.byId.get("CleanFood") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float);
                        if (var122 > 0.0) {
                            i.addAffix("CleanFood", true);
                        }
                    }
                }
            } else {
                var91 = this.rseed;
                var96 = (var91.seed * 16807.0) % 2147483647.0;
                var91.seed = var96;
                r = ((Std.int(var96) & 1073741823) : Int) % 10007 / 10007.0;
                if (canBeInfected && r < cast((cast Data.truelle.byId.get("InfectedFoodChance") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float)) {
                    i.addAffix("InfectedFood", true);
                } else {
                    var122 = cast((cast Data.affix.byId.get("CleanFood") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float);
                    if (var122 > 0.0) {
                        i.addAffix("CleanFood", true);
                    }
                }
            }
        }
        return i;
    }

    public function isTrapRoom(map: LevelMap, cx: Int, cy: Int): Bool {
        var r: Room = map.getRoomAt(cx, cy);
        if (r == null) {
            throw 'No room at $cx,$cy';
        }
        return r.rType == "Trap_1" || r.rType == "Trap_2" || r.rType == "Trap_3";
    }

    public function getNewRandItemInGroup(prevIi: tool.InventItem, mainTier: String): tool.InventItem {
        var group2: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var prevIiKind: tool.InventItemKind;
        var var23: String = "";
        var var25: Bool;
        var prevIiKind2: tool.InventItemKind;
        var var27: Bool;
        var var101: CustomGameData;
        var var131: tool.DecisionHelper.DecisionElement;
        var var153: tool.DecisionHelper.DecisionElement;
        var rseed2: Rand;
        var var167: Float;
        var var200: CustomGameData;
        var hasCustomForgePrct2: Bool;
        var maxUpLevelOnStartItems: Int;
        var var221: CustomGameData;
        var var224: Float;
        var var237: CustomGameData;
        var r: Float;
        var all: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>);
        for (var16 in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>)) {
            if (var16.droppable) {
                group2 = var16.group;
                if (prevIi._itemData == null) {
                    dataItem = Data.item;
                    prevIiKind = prevIi.kind;
                    switch (prevIiKind) {
                        case Weapon(enumParam259):
                            var23 = enumParam259;
                        case Active(enumParam260):
                            var23 = enumParam260;
                        case Talisman(enumParam261):
                            var23 = enumParam261;
                        case BagItem(enumParam262):
                            var23 = enumParam262;
                        case __D_Passive:
                            var23 = null;
                        case Consumable(enumParam263):
                            var23 = enumParam263;
                        case PreciousLoot(enumParam264):
                            var23 = enumParam264;
                        case Meta(enumParam265):
                            var23 = enumParam265;
                        case Perk(enumParam266):
                            var23 = enumParam266;
                        case Skin(enumParam267):
                            var23 = enumParam267;
                        case Head(enumParam268):
                            var23 = enumParam268;
                        case Aspect(enumParam269):
                            var23 = enumParam269;
                        case BossRushStatueUnlock(enumParam270):
                            var23 = enumParam270;
                    }
                    prevIi._itemData = dataItem.byId.get(var23);
                }
                var25 = group2 == prevIi._itemData.group;
            } else {
                var25 = false;
            }
            if (var25) {
                prevIiKind2 = prevIi.kind;
                switch (prevIiKind2) {
                    case Weapon(enumParam271):
                        var23 = enumParam271;
                    case Active(enumParam272):
                        var23 = enumParam272;
                    case Talisman(enumParam273):
                        var23 = enumParam273;
                    case BagItem(enumParam274):
                        var23 = enumParam274;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam275):
                        var23 = enumParam275;
                    case PreciousLoot(enumParam276):
                        var23 = enumParam276;
                    case Meta(enumParam277):
                        var23 = enumParam277;
                    case Perk(enumParam278):
                        var23 = enumParam278;
                    case Skin(enumParam279):
                        var23 = enumParam279;
                    case Head(enumParam280):
                        var23 = enumParam280;
                    case Aspect(enumParam281):
                        var23 = enumParam281;
                    case BossRushStatueUnlock(enumParam282):
                        var23 = enumParam282;
                }
                var27 = var16.id != var23;
            } else {
                var27 = false;
            }
            if (var27) {
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        var101 = pr.Game.ME.data.cgData;
                    } else {
                        var101 = null;
                    }
                    if (var101.itemIsLocked(var16.id)) {
                        continue;
                    }
                }
                var23 = mainTier;
                if (var16.tier1 != mainTier) {
                    var23 = mainTier;
                    if (var16.tier2 != mainTier) {
                        continue;
                    }
                }
                if (!this.user.itemMeta.hasUnlockedItem(var16.id) && this.lInfos.group != 4) {
                    continue;
                }
                all.push(var16);
            }
        }
        var allItems: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (var117 in all) {
            allItems.push(tool.InventItem.fromItem(var117.id, null));
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast allItems : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var125 in 0...dhElementsCount) {
            if (!dh.all[var125].out) {
                var131 = dh.all[var125];
                var131.score += (!this.isUnique(dh.all[var125].item) ? -10.0 : 0.0);
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var144 in 0...dhElementsCount2) {
            if (!dh.all[var144].out) {
                var153 = dh.all[var144];
                dh.all[var144].item;
                rseed2 = this.rseed;
                var167 = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var167;
                var153.score += ((Std.int(var167) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        var item: tool.InventItem = dh.getBest();
        if (item != null) {
            this.finalizeItem(item, null, false, null, null);
            if (this.user != null) {
                if (!(0.0 < this.user.itemMeta.f_getIngameLootRatio(1))) {
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var200 = pr.Game.ME.data.cgData;
                        } else {
                            var200 = null;
                        }
                        hasCustomForgePrct2 = var200.hasCustomForgePrct();
                        if (hasCustomForgePrct2) {
                            if (this.user == null) {
                                maxUpLevelOnStartItems = 1;
                            } else {
                                maxUpLevelOnStartItems = this.user.br_getMaxUpLevelForStartItems();
                            }
                            for (up in 1...4) {
                                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                        var221 = pr.Game.ME.data.cgData;
                                    } else {
                                        var221 = null;
                                    }
                                    var224 = var221.prctForge[up - 1];
                                    if (var224 >= 0.0) {
                                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                            var237 = pr.Game.ME.data.cgData;
                                        } else {
                                            var237 = null;
                                        }
                                        r = var237.prctForge[up - 1];
                                    } else {
                                        if (this.user != null) {
                                            r = this.user.itemMeta.f_getIngameLootRatio(up);
                                        } else {
                                            r = 0.0;
                                        }
                                    }
                                } else {
                                    if (this.user != null) {
                                        r = this.user.itemMeta.f_getIngameLootRatio(up);
                                    } else {
                                        r = 0.0;
                                    }
                                }
                                if (r < Math.random()) {
                                    this.upgradeAndRerollItem(item, up);
                                    break;
                                }
                            }
                        }
                    }
                } else {
                    if (this.user == null) {
                        maxUpLevelOnStartItems = 1;
                    } else {
                        maxUpLevelOnStartItems = this.user.br_getMaxUpLevelForStartItems();
                    }
                    for (up in 1...4) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                var221 = pr.Game.ME.data.cgData;
                            } else {
                                var221 = null;
                            }
                            var224 = var221.prctForge[up - 1];
                            if (var224 >= 0.0) {
                                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                    var237 = pr.Game.ME.data.cgData;
                                } else {
                                    var237 = null;
                                }
                                r = var237.prctForge[up - 1];
                            } else {
                                if (this.user != null) {
                                    r = this.user.itemMeta.f_getIngameLootRatio(up);
                                } else {
                                    r = 0.0;
                                }
                            }
                        } else {
                            if (this.user != null) {
                                r = this.user.itemMeta.f_getIngameLootRatio(up);
                            } else {
                                r = 0.0;
                            }
                        }
                        if (r < Math.random()) {
                            this.upgradeAndRerollItem(item, up);
                            break;
                        }
                    }
                }
            }
        } else {
            return null;
        }
        item.addAffix("StartItem");
        return item;
    }

    public function updateGlassNinjaItem(prevIi: tool.InventItem, mainTier: String): tool.InventItem {
        var var8: String = "";
        var var57: CustomGameData;
        var hasCustomForgePrct2: Bool;
        var maxUpLevelOnStartItems: Int;
        var var75: CustomGameData;
        var var77: Float;
        var var90: CustomGameData;
        var r: Float;
        var prevIiKind: tool.InventItemKind = prevIi.kind;
        switch (prevIiKind) {
            case Weapon(enumParam109):
                var8 = enumParam109;
            case Active(enumParam110):
                var8 = enumParam110;
            case Talisman(enumParam111):
                var8 = enumParam111;
            case BagItem(enumParam112):
                var8 = enumParam112;
            case __D_Passive:
                var8 = null;
            case Consumable(enumParam113):
                var8 = enumParam113;
            case PreciousLoot(enumParam114):
                var8 = enumParam114;
            case Meta(enumParam115):
                var8 = enumParam115;
            case Perk(enumParam116):
                var8 = enumParam116;
            case Skin(enumParam117):
                var8 = enumParam117;
            case Head(enumParam118):
                var8 = enumParam118;
            case Aspect(enumParam119):
                var8 = enumParam119;
            case BossRushStatueUnlock(enumParam120):
                var8 = enumParam120;
        }
        var item: tool.InventItem = tool.InventItem.fromItem(var8, null);
        if (item != null) {
            this.finalizeItem(item, null, false, null, null);
            if (this.user != null) {
                if (!(0.0 < this.user.itemMeta.f_getIngameLootRatio(1))) {
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var57 = pr.Game.ME.data.cgData;
                        } else {
                            var57 = null;
                        }
                        hasCustomForgePrct2 = var57.hasCustomForgePrct();
                        if (hasCustomForgePrct2) {
                            if (this.user == null) {
                                maxUpLevelOnStartItems = 1;
                            } else {
                                maxUpLevelOnStartItems = this.user.br_getMaxUpLevelForStartItems();
                            }
                            for (up in 1...4) {
                                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                        var75 = pr.Game.ME.data.cgData;
                                    } else {
                                        var75 = null;
                                    }
                                    var77 = var75.prctForge[up - 1];
                                    if (var77 >= 0.0) {
                                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                            var90 = pr.Game.ME.data.cgData;
                                        } else {
                                            var90 = null;
                                        }
                                        r = var90.prctForge[up - 1];
                                    } else {
                                        if (this.user != null) {
                                            r = this.user.itemMeta.f_getIngameLootRatio(up);
                                        } else {
                                            r = 0.0;
                                        }
                                    }
                                } else {
                                    if (this.user != null) {
                                        r = this.user.itemMeta.f_getIngameLootRatio(up);
                                    } else {
                                        r = 0.0;
                                    }
                                }
                                if (r < Math.random()) {
                                    this.upgradeAndRerollItem(item, up);
                                    break;
                                }
                            }
                        }
                    }
                } else {
                    if (this.user == null) {
                        maxUpLevelOnStartItems = 1;
                    } else {
                        maxUpLevelOnStartItems = this.user.br_getMaxUpLevelForStartItems();
                    }
                    for (up in 1...4) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                var75 = pr.Game.ME.data.cgData;
                            } else {
                                var75 = null;
                            }
                            var77 = var75.prctForge[up - 1];
                            if (var77 >= 0.0) {
                                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                                    var90 = pr.Game.ME.data.cgData;
                                } else {
                                    var90 = null;
                                }
                                r = var90.prctForge[up - 1];
                            } else {
                                if (this.user != null) {
                                    r = this.user.itemMeta.f_getIngameLootRatio(up);
                                } else {
                                    r = 0.0;
                                }
                            }
                        } else {
                            if (this.user != null) {
                                r = this.user.itemMeta.f_getIngameLootRatio(up);
                            } else {
                                r = 0.0;
                            }
                        }
                        if (r < Math.random()) {
                            this.upgradeAndRerollItem(item, up);
                            break;
                        }
                    }
                }
            }
        } else {
            return null;
        }
        item.addAffix("StartItem");
        return item;
    }

    public function customStartEquipment(id: String, upLevel: Int, dualWeaponBase: tool.InventItem): tool.InventItem {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind: tool.InventItemKind;
        var var14: String = "";
        var item: tool.InventItem = tool.InventItem.fromItem(id, null);
        item.setItemLevel(this.lootLevel);
        if (item.hasTag("DualWeaponBase")) {
            if (item._itemData == null) {
                dataItem = Data.item;
                itemKind = item.kind;
                switch (itemKind) {
                    case Weapon(enumParam48):
                        var14 = enumParam48;
                    case Active(enumParam49):
                        var14 = enumParam49;
                    case Talisman(enumParam50):
                        var14 = enumParam50;
                    case BagItem(enumParam51):
                        var14 = enumParam51;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam52):
                        var14 = enumParam52;
                    case PreciousLoot(enumParam53):
                        var14 = enumParam53;
                    case Meta(enumParam54):
                        var14 = enumParam54;
                    case Perk(enumParam55):
                        var14 = enumParam55;
                    case Skin(enumParam56):
                        var14 = enumParam56;
                    case Head(enumParam57):
                        var14 = enumParam57;
                    case Aspect(enumParam58):
                        var14 = enumParam58;
                    case BossRushStatueUnlock(enumParam59):
                        var14 = enumParam59;
                }
                item._itemData = dataItem.byId.get(var14);
            }
            var otherItem: tool.InventItem = this.customStartEquipment(item._itemData.commonProps.item, upLevel, item);
            item.setPairedItem(otherItem);
        } else {
            if (dualWeaponBase != null) {
                item.setPairedItem(dualWeaponBase);
            }
        }
        this.itemGen.generateStats(item, this.user, upLevel, false, false, false, 0, null);
        item.addAffix("StartItem");
        return item;
    }

    public function addGoldChestIn(r: Room, gold: Int): Bool {
        var var14: Dynamic;
        if (r != null && gold > 0) {
            var pt: tool.CPoint = this.pickLootPointIn(r);
            if (pt == null) {
                var14 = "Failed to add gold nugget in " + Std.string(r);
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string(var14), c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                }
                return false;
            }
            r.loots.push(RoomLoot.GoldNugget(pt.cx, pt.cy, gold));
            if (!this.occupiedRooms.exists(r)) {
                this.occupiedRooms.set(r, 1);
            } else {
                this.occupiedRooms.set(r, cast(this.occupiedRooms.get(r), Int) + 1);
            }
            return true;
        }
        level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "Tried to add gold nugget in null room", c: 16711680 });
        if (null == null) {
            level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
        } else {
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
            level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
        }
        return false;
    }

    public function addItemInHiddenBlockInRoom(i: tool.InventItem, r: Room): Bool {
        var pfLMap: LevelMap;
        var ptCx: Int;
        var ptCy: Int;
        var var33: Int;
        var rBlockSpots: Array<{ var pf: Platform; var pt: tool.CPoint; }> = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
        for (var10 in this.hiddenBlockSpots) {
            pfLMap = var10.pf.lMap;
            ptCx = var10.pt.cx;
            ptCy = var10.pt.cy;
            if (ptCx >= 0 && ptCx < pfLMap.wid && ptCy >= 0 && ptCy < pfLMap.hei) {
                var33 = pfLMap.cellToRoom[ptCx + ptCy * pfLMap.wid];
            } else {
                var33 = -1;
            }
            if (var33 == r.id) {
                rBlockSpots.push(var10);
            }
        }
        return this.addItemInHiddenBlock(i, rBlockSpots) != null;
    }

    public function addItemInHiddenBlock(i: tool.InventItem, filteredSpots: Array<{ var pf: Platform; var pt: tool.CPoint; }>): Room {
        var r: Room;
        var var118: Bool;
        var pfLMap2: LevelMap;
        var var123: Int;
        var ptCy2: Int;
        var inGround: Bool;
        var dir: Int;
        var sPf3: Platform;
        var rseed2: Rand;
        var var162: Float;
        var var174: Bool;
        var pt2: tool.CPoint;
        var ptCx: Null<Float>;
        var cx2: Float;
        var cy3: Float;
        var cx3: Float;
        var cy2: Float;
        var var209: Float;
        var cx4: Float;
        var cy4: Float;
        var var214: Float;
        var var215: Float;
        var var59: Bool;
        var pt3: tool.CPoint;
        var ptCx3: Null<Float>;
        var cx5: Float;
        var cy5: Float;
        var cx6: Float;
        var cy6: Float;
        var var257: Float;
        var cx7: Float;
        var cy7: Float;
        var var262: Float;
        var var263: Float;
        var var272: Bool;
        var hasForcedSubset: Bool = filteredSpots != null;
        if (filteredSpots == null) {
            filteredSpots = cast this.hiddenBlockSpots;
        }
        while (filteredSpots.length > 0) {
            var s: { var pf: Platform; var pt: tool.CPoint; } = this.rseed.arraySplice((cast filteredSpots : Array<Dynamic>));
            var lMap: LevelMap = s.pf.lMap;
            var sPf2: Platform = s.pf;
            var ptCx2: Int = s.pt.cx;
            var sPf: Platform = s.pf;
            var var70: Int = (s.pt.cx < Std.int(sPf.left + sPf.wid * 0.5) ? 1 : -1);
            if (sPf2.occupations != null && sPf2.occupations.exists(ptCx2 + var70 - sPf2.left)) {
                continue;
            }
            r = lMap.getRoomAt(s.pt.cx, s.pt.cy);
            if (r == null) {
                var var93: Dynamic = 'invalid hiddenBlock spot ${s.pt.cx},${s.pt.cy} for ${Std.string(i)}';
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> WARNING: " + Std.string(var93), c: 12658701 });
            } else {
                var pfLMap: LevelMap = s.pf.lMap;
                var var103: Int = s.pt.cx - 1;
                var ptCy: Int = s.pt.cy;
                if (var103 >= 0 && var103 < pfLMap.wid && ptCy >= 0 && ptCy < pfLMap.hei) {
                    var118 = pfLMap.collisions[var103 + ptCy * pfLMap.wid] & 1 != 0;
                } else {
                    var118 = true;
                }
                if (var118) {
                    pfLMap2 = s.pf.lMap;
                    var123 = s.pt.cx + 1;
                    ptCy2 = s.pt.cy;
                    inGround = var123 < 0 || var123 >= pfLMap2.wid || ptCy2 < 0 || ptCy2 >= pfLMap2.hei || pfLMap2.collisions[var123 + ptCy2 * pfLMap2.wid] & 1 != 0;
                } else {
                    inGround = false;
                }
                if (inGround) {
                    dir = 0;
                } else {
                    sPf3 = s.pf;
                    dir = (s.pt.cx < Std.int(sPf3.left + sPf3.wid * 0.5) ? 1 : -1);
                }
                var x: Int = s.pt.cx;
                var y: Int = s.pt.cy;
                var occupCells: haxe.ds.IntMap<Bool> = cast this.occupiedCells.get(lMap);
                if (!inGround) {
                    if (!occupCells.exists(x + y * lMap.wid)) {
                        rseed2 = this.rseed;
                        var162 = (rseed2.seed * 16807.0) % 2147483647.0;
                        rseed2.seed = var162;
                        var174 = ((Std.int(var162) & 1073741823) : Int) % 2 == 0 && !occupCells.exists(x + (y - 1) * lMap.wid);
                    } else {
                        var174 = true;
                    }
                } else {
                    var174 = false;
                }
                if (var174) {
                    y--;
                }
                occupCells.set(x + y * lMap.wid, true);
                s.pf.addOccupation(s.pt.cx + dir, null);
                r.loots.push(RoomLoot.HiddenBlock(s.pt.cx, y, dir, i));
                var tmp: Array<{ var pf: Platform; var pt: tool.CPoint; }> = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
                for (var15 in this.hiddenBlockSpots) {
                    if (var15 != s) {
                        pt2 = var15.pt;
                        ptCx = (s.pt.cx : Float);
                        if (null != null) {
                            cx2 = pt2.cx;
                            cy3 = pt2.cy;
                            cx3 = null.cx;
                            cy2 = null.cy;
                            var209 = Math.sqrt((cx2 - cx3) * (cx2 - cx3) + (cy3 - cy2) * (cy3 - cy2));
                        } else {
                            cx4 = pt2.cx;
                            cy4 = pt2.cy;
                            var214 = cast(ptCx, Float);
                            var215 = y;
                            var209 = Math.sqrt((cx4 - var214) * (cx4 - var214) + (cy4 - var215) * (cy4 - var215));
                        }
                        var59 = var209 > 7.0;
                    } else {
                        var59 = false;
                    }
                    if (var59) {
                        tmp.push(var15);
                    }
                }
                if (tmp.length >= 10) {
                    this.hiddenBlockSpots = tmp;
                } else {
                    tmp = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
                    for (var233 in this.hiddenBlockSpots) {
                        if (var233 != s) {
                            pt3 = var233.pt;
                            ptCx3 = (s.pt.cx : Float);
                            if (null != null) {
                                cx5 = pt3.cx;
                                cy5 = pt3.cy;
                                cx6 = null.cx;
                                cy6 = null.cy;
                                var257 = Math.sqrt((cx5 - cx6) * (cx5 - cx6) + (cy5 - cy6) * (cy5 - cy6));
                            } else {
                                cx7 = pt3.cx;
                                cy7 = pt3.cy;
                                var262 = cast(ptCx3, Float);
                                var263 = y;
                                var257 = Math.sqrt((cx7 - var262) * (cx7 - var262) + (cy7 - var263) * (cy7 - var263));
                            }
                            var272 = var257 > 3.0;
                        } else {
                            var272 = false;
                        }
                        if (var272) {
                            tmp.push(var233);
                        }
                    }
                    if (tmp.length >= 10) {
                        this.hiddenBlockSpots = tmp;
                    }
                }
                return r;
            }
        }
        var var277: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.LootGen.LAST_LOG;
        var var278: { var c: Int; var icon: h2d.Tile; var str: String; } = cast {};
        var278.icon = null;
        var278.str = " >>> WARNING: " + Std.string("no more hiddenBlockSpot available" + (hasForcedSubset ? " (using forced spot subset)" : ""));
        var278.c = 12658701;
        var277.push(var278);
        level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "ERROR: no room for it anywhere :(", c: 16711680 });
        if (null == null) {
            level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
        } else {
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
            level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
        }
        return null;
    }

    public function addItemInHiddenBlockAt(map: LevelMap, i: tool.InventItem, cx: Int, cy: Int): Void {
        var var17: Bool;
        var r: Room = map.getRoomAt(cx, cy);
        var dir: Int = (cx + 1 < 0 || cx + 1 >= map.wid || cy < 0 || cy >= map.hei || map.collisions[cx + 1 + cy * map.wid] & 1 != 0 ? -1 : 1);
        var var35: Int = cx - 1;
        if (!(var35 < 0 || var35 >= map.wid || cy + 1 < 0 || cy + 1 >= map.hei || map.collisions[var35 + (cy + 1) * map.wid] & 1 != 0)) {
            var var53: Int = cx - 1;
            var17 = var53 < 0 || var53 >= map.wid || cy + 2 < 0 || cy + 2 >= map.hei || map.collisions[var53 + (cy + 2) * map.wid] & 1 != 0;
        } else {
            var17 = true;
        }
        if (var17) {
            dir = -1;
        }
        r.loots.push(RoomLoot.HiddenBlock(cx, cy, dir, i));
    }

    public function addBlueprintAt(map: LevelMap, cx: Int, cy: Int, k: String, freeItemAsAlt: Bool, noAlt: Bool): Void {
        var var13: tool.InventItem;
        var gems: RandList;
        var var34: h2d.Tile = cast null;
        var r: Room = map.getRoomAt(cx, cy);
        var alt: tool.InventItem = null;
        if (!noAlt) {
            if (freeItemAsAlt) {
                var13 = this.pickAny(3, 4, 0);
                alt = var13;
            } else {
                gems = new RandList(this.rseed.random, cast null);
                gems.add("SmallGem", 5);
                gems.add("MediumGem", 10);
                var13 = tool.InventItem.fromItem(gems.draw(null), null);
                alt = var13;
            }
            if (alt == null) {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string("No alt item for blueprint " + k), c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                }
                return;
            }
            this.finalizeItem(var13, null, r, ["LdMinor"]);
        }
        map.addPlatformOccupation(cx, cy, null);
        var var102: Dynamic = 'Free blueprint: $k (altItem=${Std.string(freeItemAsAlt && !noAlt)}) alt=${Std.string(alt)}';
        var var105: Null<Int> = 5329407;
        if (var105 == null) {
            var105 = 16777215;
        }
        var var108: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.LootGen.LAST_LOG;
        if (alt != null) {
            var altKind: tool.InventItemKind = alt.kind;
            switch (altKind) {
                case Weapon(enumParam143):
                    var34 = Assets.getItem(enumParam143);
                case Active(enumParam144):
                    var34 = Assets.getItem(enumParam144);
                case Talisman(enumParam145):
                    var34 = Assets.getItem(enumParam145);
                case BagItem(enumParam146):
                    var34 = Assets.getItem(enumParam146);
                case __D_Passive:
                    var34 = null;
                case Consumable(enumParam147):
                    var34 = Assets.getItem(enumParam147);
                case PreciousLoot(enumParam148):
                    var34 = Assets.getItem(enumParam148);
                case Meta(enumParam149):
                    var34 = Assets.getItem(enumParam149);
                case Perk(enumParam150):
                    var34 = Assets.getItem(enumParam150);
                case Skin(enumParam151):
                    var34 = Assets.getItem(enumParam151);
                case Head(enumParam152):
                    var34 = Assets.getItem(enumParam152);
                case Aspect(enumParam153):
                    var34 = Assets.getItem(enumParam153);
                case BossRushStatueUnlock(enumParam154):
                    var34 = Assets.getItem(enumParam154);
            }
        } else {
            var34 = null;
        }
        var108.push({ icon: var34, str: Std.string(var102), c: cast(var105, Int) });
        map.addPlatformOccupation(cx, cy, 1);
        r.loots.push(RoomLoot.FreeBlueprint(cx, cy, k, alt));
    }

    public function hasItemAt(r: Room, ccx: Int, ccy: Int): Bool {
        var cy: Int;
        var cx: Int;
        for (e in r.loots) {
            switch ((e : RoomLoot)) {
                case GoldNugget(enumParam36, enumParam35, _):
                    cy = enumParam35;
                    cx = enumParam36;
                    if (enumParam36 == ccx && enumParam35 == ccy) {
                        return true;
                    }
                    continue;
                case FreeItem(enumParam38, enumParam37, _, _):
                    cy = enumParam37;
                    cx = enumParam38;
                    if (enumParam38 == ccx && enumParam37 == ccy) {
                        return true;
                    }
                    continue;
                case FreeBlueprint(enumParam40, enumParam39, _, _):
                    cy = enumParam39;
                    cx = enumParam40;
                    if (enumParam40 == ccx && enumParam39 == ccy) {
                        return true;
                    }
                    continue;
                case Chest(_, _):
                case LoreEventGlobalDrop(_):
                case LoreEventExaminableDrop(_, _):
                case HiddenBlock(enumParam42, enumParam41, _, _):
                    cy = enumParam41;
                    cx = enumParam42;
                    if (enumParam42 == ccx && enumParam41 == ccy) {
                        return true;
                    }
                    continue;
                case Cells(_):
                case LegendaryAltar(_, _, _):
            }
        }
        return false;
    }

    public function addFreeItemAt(r: Room, cx: Int, cy: Int, i: tool.InventItem, onAltar: Null<Bool> = false): Void {
        var var12: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var29: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var var21: Int;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var tier12: { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; };
        var var31: Options;
        var var232: Options;
        var var34: Null<Int>;
        var var35: h2d.Tile = cast null;
        if (r == null) {
            var var13: Dynamic = 'Null room at $cx,$cy for ${Std.string(i)}';
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string(var13), c: 16711680 });
            if (null == null) {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
            }
            return;
        }
        r.map.addPlatformOccupation(cx, cy, 2);
        if (this.hasItemAt(r, cx, cy)) {
            var var97: Dynamic = 'Already have an item in ${Std.string(r)} (tried adding ${Std.string(i)})';
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string(var97), c: 16711680 });
            if (null == null) {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
            }
        }
        r.map.addPlatformOccupation(cx, cy, 1);
        var var141: Dynamic = i.toString();
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam275):
                    var12 = enumParam275;
                case Active(enumParam276):
                    var12 = enumParam276;
                case Talisman(enumParam277):
                    var12 = enumParam277;
                case BagItem(enumParam278):
                    var12 = enumParam278;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam279):
                    var12 = enumParam279;
                case PreciousLoot(enumParam280):
                    var12 = enumParam280;
                case Meta(enumParam281):
                    var12 = enumParam281;
                case Perk(enumParam282):
                    var12 = enumParam282;
                case Skin(enumParam283):
                    var12 = enumParam283;
                case Head(enumParam284):
                    var12 = enumParam284;
                case Aspect(enumParam285):
                    var12 = enumParam285;
                case BossRushStatueUnlock(enumParam286):
                    var12 = enumParam286;
            }
            i._itemData = dataItem.byId.get(var12);
        }
        if (i._itemData.tier1 == null) {
            if (i._itemData == null) {
                dataItem2 = Data.item;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(enumParam287):
                        var12 = enumParam287;
                    case Active(enumParam288):
                        var12 = enumParam288;
                    case Talisman(enumParam289):
                        var12 = enumParam289;
                    case BagItem(enumParam290):
                        var12 = enumParam290;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam291):
                        var12 = enumParam291;
                    case PreciousLoot(enumParam292):
                        var12 = enumParam292;
                    case Meta(enumParam293):
                        var12 = enumParam293;
                    case Perk(enumParam294):
                        var12 = enumParam294;
                    case Skin(enumParam295):
                        var12 = enumParam295;
                    case Head(enumParam296):
                        var12 = enumParam296;
                    case Aspect(enumParam297):
                        var12 = enumParam297;
                    case BossRushStatueUnlock(enumParam298):
                        var12 = enumParam298;
                }
                i._itemData = dataItem2.byId.get(var12);
            }
            var29 = i._itemData.tier2 != null;
        } else {
            var29 = true;
        }
        if (var29) {
            if (i._itemData == null) {
                dataItem3 = Data.item;
                iKind3 = i.kind;
                switch (iKind3) {
                    case Weapon(enumParam299):
                        var12 = enumParam299;
                    case Active(enumParam300):
                        var12 = enumParam300;
                    case Talisman(enumParam301):
                        var12 = enumParam301;
                    case BagItem(enumParam302):
                        var12 = enumParam302;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam303):
                        var12 = enumParam303;
                    case PreciousLoot(enumParam304):
                        var12 = enumParam304;
                    case Meta(enumParam305):
                        var12 = enumParam305;
                    case Perk(enumParam306):
                        var12 = enumParam306;
                    case Skin(enumParam307):
                        var12 = enumParam307;
                    case Head(enumParam308):
                        var12 = enumParam308;
                    case Aspect(enumParam309):
                        var12 = enumParam309;
                    case BossRushStatueUnlock(enumParam310):
                        var12 = enumParam310;
                }
                i._itemData = dataItem3.byId.get(var12);
            }
            if (i._itemData.tier1 == null) {
                var21 = 11648214;
            } else {
                if (i._itemData == null) {
                    dataItem4 = Data.item;
                    iKind4 = i.kind;
                    switch (iKind4) {
                        case Weapon(enumParam311):
                            var12 = enumParam311;
                        case Active(enumParam312):
                            var12 = enumParam312;
                        case Talisman(enumParam313):
                            var12 = enumParam313;
                        case BagItem(enumParam314):
                            var12 = enumParam314;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam315):
                            var12 = enumParam315;
                        case PreciousLoot(enumParam316):
                            var12 = enumParam316;
                        case Meta(enumParam317):
                            var12 = enumParam317;
                        case Perk(enumParam318):
                            var12 = enumParam318;
                        case Skin(enumParam319):
                            var12 = enumParam319;
                        case Head(enumParam320):
                            var12 = enumParam320;
                        case Aspect(enumParam321):
                            var12 = enumParam321;
                        case BossRushStatueUnlock(enumParam322):
                            var12 = enumParam322;
                    }
                    i._itemData = dataItem4.byId.get(var12);
                }
                tier12 = (i._itemData : Data.Item).tier1;
                if (Main.ME == null) {
                    var31 = null;
                } else {
                    var31 = Main.ME.options;
                }
                if (var31 != null) {
                    if (Main.ME == null) {
                        var232 = null;
                    } else {
                        var232 = Main.ME.options;
                    }
                    var21 = var232.getTierColor(tier12.id);
                } else {
                    var21 = tier12.color;
                }
            }
            var34 = var21;
        } else {
            var34 = 16777215;
        }
        if (var34 == null) {
            var34 = 16777215;
        }
        var var239: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.LootGen.LAST_LOG;
        if (i != null) {
            var iKind5: tool.InventItemKind = i.kind;
            switch (iKind5) {
                case Weapon(enumParam323):
                    var35 = Assets.getItem(enumParam323);
                case Active(enumParam324):
                    var35 = Assets.getItem(enumParam324);
                case Talisman(enumParam325):
                    var35 = Assets.getItem(enumParam325);
                case BagItem(enumParam326):
                    var35 = Assets.getItem(enumParam326);
                case __D_Passive:
                    var35 = null;
                case Consumable(enumParam327):
                    var35 = Assets.getItem(enumParam327);
                case PreciousLoot(enumParam328):
                    var35 = Assets.getItem(enumParam328);
                case Meta(enumParam329):
                    var35 = Assets.getItem(enumParam329);
                case Perk(enumParam330):
                    var35 = Assets.getItem(enumParam330);
                case Skin(enumParam331):
                    var35 = Assets.getItem(enumParam331);
                case Head(enumParam332):
                    var35 = Assets.getItem(enumParam332);
                case Aspect(enumParam333):
                    var35 = Assets.getItem(enumParam333);
                case BossRushStatueUnlock(enumParam334):
                    var35 = Assets.getItem(enumParam334);
            }
        } else {
            var35 = null;
        }
        var239.push({ icon: var35, str: Std.string(var141), c: cast(var34, Int) });
        r.loots.push(RoomLoot.FreeItem(cx, cy, i, cast(onAltar, Bool)));
    }

    public function addFreeItemIn(r: Room, i: tool.InventItem): Bool {
        if (i == null) {
            return false;
        }
        var pt: tool.CPoint = this.pickLootPointIn(r);
        if (pt == null) {
            var var5: Dynamic = 'Failed to add ${Std.string(i)} in ${Std.string(r)}';
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string(var5), c: 16711680 });
            if (null == null) {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
            }
            return false;
        }
        this.addFreeItemAt(r, pt.cx, pt.cy, i, null);
        if (!this.occupiedRooms.exists(r)) {
            this.occupiedRooms.set(r, 1);
        } else {
            this.occupiedRooms.set(r, cast(this.occupiedRooms.get(r), Int) + 1);
        }
        return true;
    }

    public function pickLootPointIn(r: Room): tool.CPoint {
        var var64: Int;
        var var16: Bool;
        var xs: Array<Int>;
        var rMap6: LevelMap;
        var wid2: Int;
        var var22: Int;
        var var26: Bool;
        var var27: SpotFlags;
        var var84: Int;
        var rMap: LevelMap;
        var wid3: Int;
        var var91: Int;
        var var31: Bool;
        var var96: SpotFlags;
        var var100: Int;
        var rMap2: LevelMap;
        var var107: Int;
        var var35: Bool;
        var var112: SpotFlags;
        var var116: Int;
        var rMap7: LevelMap;
        var var126: Int;
        var var37: Bool;
        var var131: SpotFlags;
        var var135: Int;
        var rMap3: LevelMap;
        var var142: Int;
        var var40: Bool;
        var var147: SpotFlags;
        var var151: Int;
        var rMap4: LevelMap;
        var var158: Int;
        var var44: Bool;
        var var163: SpotFlags;
        var var167: Int;
        var rMap8: LevelMap;
        var var177: Int;
        var var46: Bool;
        var var182: SpotFlags;
        var var186: Int;
        var rMap5: LevelMap;
        var var193: Int;
        var var48: Bool;
        var var198: SpotFlags;
        var var202: Int;
        var item2: { var pf: Platform; var pt: tool.CPoint; };
        var rMap9: LevelMap;
        var ptCx: Int;
        var ptCy: Int;
        var var231: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var var242: Int;
        var var259: tool.DecisionHelper.DecisionElement;
        var var286: tool.DecisionHelper.DecisionElement;
        var var313: tool.DecisionHelper.DecisionElement;
        var var340: tool.DecisionHelper.DecisionElement;
        var pfs: Array<Platform> = r.map.getRoomPlatforms(r.id, false);
        var pts: Array<{ var pf: Platform; var pt: tool.CPoint; }> = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
        for (pf in pfs) {
            if (pf.wid >= 2) {
                var64 = pf.wid - pf.occupiedCount;
                var16 = (var64 < 0 ? 0 : var64) < 2;
            } else {
                var16 = true;
            }
            if (var16) {
                continue;
            }
            xs = pf.listFreeXs(1, null, null);
            if (xs.length == 0) {
                continue;
            }
            for (cx in xs) {
                rMap6 = r.map;
                wid2 = rMap6.wid;
                var22 = cx + pf.walkY * rMap6.wid;
                if (var22 >= rMap6.fastSpots.length) {
                    var26 = false;
                } else {
                    var27 = rMap6.fastSpots[var22];
                    if (var27 != null) {
                        if (31 < 17) {
                            var84 = var27.high;
                        } else {
                            var84 = var27.low;
                        }
                        var26 = var84 & 1 << 17 != 0;
                    } else {
                        var26 = false;
                    }
                }
                if (var26) {
                    continue;
                }
                rMap = r.map;
                wid3 = rMap.wid;
                var91 = cx + pf.walkY * rMap.wid;
                if (var91 >= rMap.fastSpots.length) {
                    var31 = false;
                } else {
                    var96 = rMap.fastSpots[var91];
                    if (var96 != null) {
                        if (31 < 23) {
                            var100 = var96.high;
                        } else {
                            var100 = var96.low;
                        }
                        var31 = var100 & 1 << 23 != 0;
                    } else {
                        var31 = false;
                    }
                }
                if (!var31) {
                    rMap2 = r.map;
                    var107 = cx + pf.collY * rMap2.wid;
                    if (var107 >= rMap2.fastSpots.length) {
                        var35 = false;
                    } else {
                        var112 = rMap2.fastSpots[var107];
                        if (var112 != null) {
                            if (31 < 23) {
                                var116 = var112.high;
                            } else {
                                var116 = var112.low;
                            }
                            var35 = var116 & 1 << 23 != 0;
                        } else {
                            var35 = false;
                        }
                    }
                } else {
                    var35 = true;
                }
                if (var35) {
                    continue;
                }
                rMap7 = r.map;
                var126 = cx + pf.collY * rMap7.wid;
                if (var126 >= rMap7.fastSpots.length) {
                    var37 = false;
                } else {
                    var131 = rMap7.fastSpots[var126];
                    if (var131 != null) {
                        if (31 < 22) {
                            var135 = var131.high;
                        } else {
                            var135 = var131.low;
                        }
                        var37 = var135 & 1 << 22 != 0;
                    } else {
                        var37 = false;
                    }
                }
                if (var37) {
                    continue;
                }
                rMap3 = r.map;
                var142 = cx + pf.walkY * rMap3.wid;
                if (var142 >= rMap3.fastSpots.length) {
                    var40 = false;
                } else {
                    var147 = rMap3.fastSpots[var142];
                    if (var147 != null) {
                        if (31 < 25) {
                            var151 = var147.high;
                        } else {
                            var151 = var147.low;
                        }
                        var40 = var151 & 1 << 25 != 0;
                    } else {
                        var40 = false;
                    }
                }
                if (!var40) {
                    rMap4 = r.map;
                    var158 = cx + pf.collY * rMap4.wid;
                    if (var158 >= rMap4.fastSpots.length) {
                        var44 = false;
                    } else {
                        var163 = rMap4.fastSpots[var158];
                        if (var163 != null) {
                            if (31 < 25) {
                                var167 = var163.high;
                            } else {
                                var167 = var163.low;
                            }
                            var44 = var167 & 1 << 25 != 0;
                        } else {
                            var44 = false;
                        }
                    }
                } else {
                    var44 = true;
                }
                if (var44) {
                    continue;
                }
                rMap8 = r.map;
                var177 = cx + pf.walkY * rMap8.wid;
                if (var177 >= rMap8.fastSpots.length) {
                    var46 = false;
                } else {
                    var182 = rMap8.fastSpots[var177];
                    if (var182 != null) {
                        if (31 < 2) {
                            var186 = var182.high;
                        } else {
                            var186 = var182.low;
                        }
                        var46 = var186 & 1 << 2 != 0;
                    } else {
                        var46 = false;
                    }
                }
                if (!var46) {
                    rMap5 = r.map;
                    var193 = cx + pf.walkY * rMap5.wid;
                    if (var193 >= rMap5.fastSpots.length) {
                        var48 = false;
                    } else {
                        var198 = rMap5.fastSpots[var193];
                        if (var198 != null) {
                            if (31 < 1) {
                                var202 = var198.high;
                            } else {
                                var202 = var198.low;
                            }
                            var48 = var202 & 1 << 1 != 0;
                        } else {
                            var48 = false;
                        }
                    }
                } else {
                    var48 = true;
                }
                if (var48) {
                    continue;
                }
                pts.push({ pf: pf, pt: new tool.CPoint(cx, pf.walkY) });
            }
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pts : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var211 in 0...dhElementsCount) {
            if (!dh.all[var211].out) {
                item2 = dh.all[var211].item;
                rMap9 = r.map;
                ptCx = item2.pt.cx;
                ptCy = item2.pt.cy;
                var231 = dh.all[var211];
                score2 = var231.score;
                if (ptCx >= 0 && ptCx < rMap9.wid && ptCy >= 0 && ptCy < rMap9.hei) {
                    var242 = rMap9.cellToRoom[ptCx + ptCy * rMap9.wid];
                } else {
                    var242 = -1;
                }
                var231.score = score2 + (var242 == r.id ? 100.0 : 0.0);
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var250 in 0...dhElementsCount2) {
            if (!dh.all[var250].out) {
                var259 = dh.all[var250];
                var259.score += -(cast dh.all[var250].item : { var pf: Platform; var pt: tool.CPoint; }).pf.occupiedCount * 10;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var277 in 0...dhElementsCount3) {
            if (!dh.all[var277].out) {
                var286 = dh.all[var277];
                var286.score += ((cast dh.all[var277].item : { var pf: Platform; var pt: tool.CPoint; }).pf.wid <= 3 ? 1.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var304 in 0...dhElementsCount4) {
            if (!dh.all[var304].out) {
                var313 = dh.all[var304];
                var313.score += ((cast dh.all[var304].item : { var pf: Platform; var pt: tool.CPoint; }).pf.wid <= 4 ? 1.0 : 0.0);
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var331 in 0...dhElementsCount5) {
            if (!dh.all[var331].out) {
                var340 = dh.all[var331];
                var340.score += ((cast dh.all[var331].item : { var pf: Platform; var pt: tool.CPoint; }).pf.wid <= 6 ? 1.0 : 0.0);
            }
        }
        var pt: { var pf: Platform; var pt: tool.CPoint; } = dh.getBest();
        if (pt == null) {
            return null;
        }
        pt.pf.addOccupation(pt.pt.cx, null);
        return pt.pt;
    }

    public function _registerCells(n: Null<Int> = 1, source: String = "unknown"): Void {
        this.allCells.push(cast { n: n, source: source });
    }

    public function finalizeLegendaryItem(i: tool.InventItem, iLevelBonus: Null<Int> = 0, overrideBaseLevel: Bool = false, r: Room, tags: Array<String>): tool.InventItem {
        var curLootLevel: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var23: String = "";
        var br_minAmuletLevel2: Int;
        var var68: Int;
        var var113: Int;
        if (overrideBaseLevel) {
            curLootLevel = 1;
        } else {
            curLootLevel = this.lootLevel;
        }
        var itemLevel: Int = curLootLevel + cast(iLevelBonus, Int);
        if (this.user != null) {
            if (this.user.game != null && this.user.game.isBossRush()) {
                itemLevel = this.user.game.bossRush.getItemLevel() + cast(iLevelBonus, Int);
            }
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam149):
                        var23 = enumParam149;
                    case Active(enumParam150):
                        var23 = enumParam150;
                    case Talisman(enumParam151):
                        var23 = enumParam151;
                    case BagItem(enumParam152):
                        var23 = enumParam152;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam153):
                        var23 = enumParam153;
                    case PreciousLoot(enumParam154):
                        var23 = enumParam154;
                    case Meta(enumParam155):
                        var23 = enumParam155;
                    case Perk(enumParam156):
                        var23 = enumParam156;
                    case Skin(enumParam157):
                        var23 = enumParam157;
                    case Head(enumParam158):
                        var23 = enumParam158;
                    case Aspect(enumParam159):
                        var23 = enumParam159;
                    case BossRushStatueUnlock(enumParam160):
                        var23 = enumParam160;
                }
                i._itemData = dataItem.byId.get(var23);
            }
            if (i._itemData.group == 7 && this.user.br_minAmuletLevel() != null) {
                br_minAmuletLevel2 = cast(this.user.br_minAmuletLevel(), Int);
                if (br_minAmuletLevel2 < itemLevel) {
                    var68 = itemLevel;
                } else {
                    var68 = br_minAmuletLevel2;
                }
                itemLevel = var68;
            }
        }
        i.setItemLevel(itemLevel);
        var tries: Int = 50;
        while (true) {
            if (!this.itemGen.generateStats(i, this.user, 0, true, false, false, 0, null)) {
                var var76: Dynamic = "Failed to generate affixes for legendary " + Std.string(i) + "!";
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string(var76), c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                }
            }
            var113 = tries;
            tries--;
            if (var113 > 0 && !this.isUnique(i)) {
                continue;
            }
            break;
        }
        this.itemGen.finalizeLegendary(i);
        if (!this.isUnique(i)) {
            var var122: Dynamic = "failed to make legendary " + Std.string(i) + " unique!";
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> WARNING: " + Std.string(var122), c: 12658701 });
        }
        var tMap: haxe.ds.StringMap<Bool> = new haxe.ds.StringMap<Bool>();
        if (tags != null) {
            for (k in tags) {
                tMap.set(k, true);
            }
        }
        this.regLoots.push(cast { i: i, r: r, tags: tMap });
        if (i.hasTag("DualWeaponBase")) {
            var otherItem: tool.InventItem = i.createPairedItem();
            this.finalizeLegendaryItem(otherItem, iLevelBonus, r, tags);
        }
        return i;
    }

    public function finalizeItem(i: tool.InventItem, iLevelBonus: Null<Int> = 0, overrideBaseLevel: Bool = false, r: Room, tags: Array<String>): tool.InventItem {
        var curLootLevel: Int;
        var var24: String = "";
        var var85: Int;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var130: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var var153: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var forceAdvanced: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind5: tool.InventItemKind;
        var var182: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind6: tool.InventItemKind;
        var var206: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var colorless: Bool;
        var itemGen2: ItemGen;
        var user2: User;
        var var36: Bool;
        var var225: Dynamic;
        var var234: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var235: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var261: Int;
        var var269: Dynamic;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind8: tool.InventItemKind;
        var var351: Bool;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind9: tool.InventItemKind;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind10: tool.InventItemKind;
        var var403: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var410: Bool;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind11: tool.InventItemKind;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind12: tool.InventItemKind;
        var var468: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var56: Bool;
        if (overrideBaseLevel) {
            curLootLevel = 1;
        } else {
            curLootLevel = this.lootLevel;
        }
        var itemLevel: Int = curLootLevel + cast(iLevelBonus, Int);
        if (this.user != null && this.user.game != null && this.user.game.isBossRush()) {
            itemLevel = this.user.game.bossRush.getItemLevel() + cast(iLevelBonus, Int);
        }
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam501):
                    var24 = enumParam501;
                case Active(enumParam502):
                    var24 = enumParam502;
                case Talisman(enumParam503):
                    var24 = enumParam503;
                case BagItem(enumParam504):
                    var24 = enumParam504;
                case __D_Passive:
                    var24 = null;
                case Consumable(enumParam505):
                    var24 = enumParam505;
                case PreciousLoot(enumParam506):
                    var24 = enumParam506;
                case Meta(enumParam507):
                    var24 = enumParam507;
                case Perk(enumParam508):
                    var24 = enumParam508;
                case Skin(enumParam509):
                    var24 = enumParam509;
                case Head(enumParam510):
                    var24 = enumParam510;
                case Aspect(enumParam511):
                    var24 = enumParam511;
                case BossRushStatueUnlock(enumParam512):
                    var24 = enumParam512;
            }
            i._itemData = dataItem.byId.get(var24);
        }
        if (i._itemData.group == 7 && this.user.br_minAmuletLevel() != null) {
            var br_minAmuletLevel2: Int = cast(this.user.br_minAmuletLevel(), Int);
            if (br_minAmuletLevel2 < itemLevel) {
                var85 = itemLevel;
            } else {
                var85 = br_minAmuletLevel2;
            }
            itemLevel = var85;
        }
        i.setItemLevel(itemLevel);
        var iKind3: tool.InventItemKind = i.kind;
        switch (iKind3) {
            case Weapon(enumParam489):
                var24 = enumParam489;
            case Active(enumParam490):
                var24 = enumParam490;
            case Talisman(enumParam491):
                var24 = enumParam491;
            case BagItem(enumParam492):
                var24 = enumParam492;
            case __D_Passive:
                var24 = null;
            case Consumable(enumParam493):
                var24 = enumParam493;
            case PreciousLoot(enumParam494):
                var24 = enumParam494;
            case Meta(enumParam495):
                var24 = enumParam495;
            case Perk(enumParam496):
                var24 = enumParam496;
            case Skin(enumParam497):
                var24 = enumParam497;
            case Head(enumParam498):
                var24 = enumParam498;
            case Aspect(enumParam499):
                var24 = enumParam499;
            case BossRushStatueUnlock(enumParam500):
                var24 = enumParam500;
        }
        var var25: String = "Pokebomb";
        if (var24 == "Pokebomb") {
            i.addAffix("QualityUp", true);
            i.addAffix("QualityUp", true);
            i.addAffix("QualityUp", true);
            i.addAffix("Legendary", true);
        }
        var hasTag: ((String) -> Bool) = (tag) -> tags != null && tags.indexOf(tag, null) >= 0;
        if (i.canReceiveAffixes()) {
            var tries: Int = 50;
            if (hasTag("elite")) {
                if (i._itemData == null) {
                    dataItem2 = Data.item;
                    iKind2 = i.kind;
                    switch (iKind2) {
                        case Weapon(enumParam513):
                            var25 = enumParam513;
                        case Active(enumParam514):
                            var25 = enumParam514;
                        case Talisman(enumParam515):
                            var25 = enumParam515;
                        case BagItem(enumParam516):
                            var25 = enumParam516;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam517):
                            var25 = enumParam517;
                        case PreciousLoot(enumParam518):
                            var25 = enumParam518;
                        case Meta(enumParam519):
                            var25 = enumParam519;
                        case Perk(enumParam520):
                            var25 = enumParam520;
                        case Skin(enumParam521):
                            var25 = enumParam521;
                        case Head(enumParam522):
                            var25 = enumParam522;
                        case Aspect(enumParam523):
                            var25 = enumParam523;
                        case BossRushStatueUnlock(enumParam524):
                            var25 = enumParam524;
                    }
                    i._itemData = dataItem2.byId.get(var25);
                }
                var130 = i._itemData;
                if (var130.group != 4 && var130.group != 5 && var130.group != 6) {
                    if (i._itemData == null) {
                        dataItem3 = Data.item;
                        iKind4 = i.kind;
                        switch (iKind4) {
                            case Weapon(enumParam525):
                                var25 = enumParam525;
                            case Active(enumParam526):
                                var25 = enumParam526;
                            case Talisman(enumParam527):
                                var25 = enumParam527;
                            case BagItem(enumParam528):
                                var25 = enumParam528;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam529):
                                var25 = enumParam529;
                            case PreciousLoot(enumParam530):
                                var25 = enumParam530;
                            case Meta(enumParam531):
                                var25 = enumParam531;
                            case Perk(enumParam532):
                                var25 = enumParam532;
                            case Skin(enumParam533):
                                var25 = enumParam533;
                            case Head(enumParam534):
                                var25 = enumParam534;
                            case Aspect(enumParam535):
                                var25 = enumParam535;
                            case BossRushStatueUnlock(enumParam536):
                                var25 = enumParam536;
                        }
                        i._itemData = dataItem3.byId.get(var25);
                    }
                    var153 = i._itemData;
                    forceAdvanced = var153.group == 0 || var153.group == 1 || var153.group == 2 || var153.group == 3;
                } else {
                    forceAdvanced = true;
                }
            } else {
                forceAdvanced = false;
            }
            if (hasTag("colorless")) {
                if (i._itemData == null) {
                    dataItem4 = Data.item;
                    iKind5 = i.kind;
                    switch (iKind5) {
                        case Weapon(enumParam537):
                            var25 = enumParam537;
                        case Active(enumParam538):
                            var25 = enumParam538;
                        case Talisman(enumParam539):
                            var25 = enumParam539;
                        case BagItem(enumParam540):
                            var25 = enumParam540;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam541):
                            var25 = enumParam541;
                        case PreciousLoot(enumParam542):
                            var25 = enumParam542;
                        case Meta(enumParam543):
                            var25 = enumParam543;
                        case Perk(enumParam544):
                            var25 = enumParam544;
                        case Skin(enumParam545):
                            var25 = enumParam545;
                        case Head(enumParam546):
                            var25 = enumParam546;
                        case Aspect(enumParam547):
                            var25 = enumParam547;
                        case BossRushStatueUnlock(enumParam548):
                            var25 = enumParam548;
                    }
                    i._itemData = dataItem4.byId.get(var25);
                }
                var182 = i._itemData;
                if (var182.group != 4 && var182.group != 5 && var182.group != 6) {
                    if (i._itemData == null) {
                        dataItem5 = Data.item;
                        iKind6 = i.kind;
                        switch (iKind6) {
                            case Weapon(enumParam549):
                                var25 = enumParam549;
                            case Active(enumParam550):
                                var25 = enumParam550;
                            case Talisman(enumParam551):
                                var25 = enumParam551;
                            case BagItem(enumParam552):
                                var25 = enumParam552;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam553):
                                var25 = enumParam553;
                            case PreciousLoot(enumParam554):
                                var25 = enumParam554;
                            case Meta(enumParam555):
                                var25 = enumParam555;
                            case Perk(enumParam556):
                                var25 = enumParam556;
                            case Skin(enumParam557):
                                var25 = enumParam557;
                            case Head(enumParam558):
                                var25 = enumParam558;
                            case Aspect(enumParam559):
                                var25 = enumParam559;
                            case BossRushStatueUnlock(enumParam560):
                                var25 = enumParam560;
                        }
                        i._itemData = dataItem5.byId.get(var25);
                    }
                    var206 = i._itemData;
                    colorless = var206.group == 0 || var206.group == 1 || var206.group == 2 || var206.group == 3;
                } else {
                    colorless = true;
                }
            } else {
                colorless = false;
            }
            while (true) {
                itemGen2 = this.itemGen;
                user2 = this.user;
                var36 = pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.legendary && i.canReceiveAffix("Legendary");
                var36 = itemGen2.generateStats(i, user2, 0, var36, colorless, forceAdvanced, 0, null);
                if (!var36) {
                    var225 = "Failed to generate affixes for " + Std.string(i) + "!";
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string(var225), c: 16711680 });
                    if (null == null) {
                        var234 = cast level.LootGen.LAST_LOG;
                        var235 = cast {};
                        var235.icon = null;
                        var25 = "------------------------------------------------------";
                        var235.str = "------------------------------------------------------";
                        var235.c = 4935796;
                        var234.push(var235);
                    } else {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    }
                }
                var261 = tries;
                tries--;
                if (var261 > 0 && !this.isUnique(i)) {
                    continue;
                }
                break;
            }
            if (!this.isUnique(i)) {
                var269 = "failed to make " + Std.string(i) + " unique!";
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> WARNING: " + Std.string(var269), c: 12658701 });
            }
        }
        var tMap: haxe.ds.StringMap<Bool> = new haxe.ds.StringMap<Bool>();
        if (tags != null) {
            for (k in tags) {
                var25 = k;
                tMap.set(k, true);
            }
        }
        this.regLoots.push(cast { i: i, r: r, tags: tMap });
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME.data.cgData.colorless || pr.Game.ME.data.cgData.legendary) && i.canReceiveAffix("Colorless")) {
            i.addAffix("Colorless");
        }
        if (i._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind7: tool.InventItemKind = i.kind;
            switch (iKind7) {
                case Weapon(enumParam561):
                    var25 = enumParam561;
                case Active(enumParam562):
                    var25 = enumParam562;
                case Talisman(enumParam563):
                    var25 = enumParam563;
                case BagItem(enumParam564):
                    var25 = enumParam564;
                case __D_Passive:
                    var25 = null;
                case Consumable(enumParam565):
                    var25 = enumParam565;
                case PreciousLoot(enumParam566):
                    var25 = enumParam566;
                case Meta(enumParam567):
                    var25 = enumParam567;
                case Perk(enumParam568):
                    var25 = enumParam568;
                case Skin(enumParam569):
                    var25 = enumParam569;
                case Head(enumParam570):
                    var25 = enumParam570;
                case Aspect(enumParam571):
                    var25 = enumParam571;
                case BossRushStatueUnlock(enumParam572):
                    var25 = enumParam572;
            }
            i._itemData = dataItem6.byId.get(var25);
        }
        if (i._itemData.tier1 == null) {
            if (i._itemData == null) {
                dataItem7 = Data.item;
                iKind8 = i.kind;
                switch (iKind8) {
                    case Weapon(enumParam573):
                        var25 = enumParam573;
                    case Active(enumParam574):
                        var25 = enumParam574;
                    case Talisman(enumParam575):
                        var25 = enumParam575;
                    case BagItem(enumParam576):
                        var25 = enumParam576;
                    case __D_Passive:
                        var25 = null;
                    case Consumable(enumParam577):
                        var25 = enumParam577;
                    case PreciousLoot(enumParam578):
                        var25 = enumParam578;
                    case Meta(enumParam579):
                        var25 = enumParam579;
                    case Perk(enumParam580):
                        var25 = enumParam580;
                    case Skin(enumParam581):
                        var25 = enumParam581;
                    case Head(enumParam582):
                        var25 = enumParam582;
                    case Aspect(enumParam583):
                        var25 = enumParam583;
                    case BossRushStatueUnlock(enumParam584):
                        var25 = enumParam584;
                }
                i._itemData = dataItem7.byId.get(var25);
            }
            var351 = i._itemData.tier2 != null;
        } else {
            var351 = true;
        }
        if (!var351) {
            if (i._itemData == null) {
                dataItem8 = Data.item;
                iKind9 = i.kind;
                switch (iKind9) {
                    case Weapon(enumParam585):
                        var25 = enumParam585;
                    case Active(enumParam586):
                        var25 = enumParam586;
                    case Talisman(enumParam587):
                        var25 = enumParam587;
                    case BagItem(enumParam588):
                        var25 = enumParam588;
                    case __D_Passive:
                        var25 = null;
                    case Consumable(enumParam589):
                        var25 = enumParam589;
                    case PreciousLoot(enumParam590):
                        var25 = enumParam590;
                    case Meta(enumParam591):
                        var25 = enumParam591;
                    case Perk(enumParam592):
                        var25 = enumParam592;
                    case Skin(enumParam593):
                        var25 = enumParam593;
                    case Head(enumParam594):
                        var25 = enumParam594;
                    case Aspect(enumParam595):
                        var25 = enumParam595;
                    case BossRushStatueUnlock(enumParam596):
                        var25 = enumParam596;
                }
                i._itemData = dataItem8.byId.get(var25);
            }
            var var373: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = i._itemData;
            if (var373.group != 0 && var373.group != 1 && var373.group != 2 && var373.group != 3) {
                if (i._itemData == null) {
                    dataItem9 = Data.item;
                    iKind10 = i.kind;
                    switch (iKind10) {
                        case Weapon(enumParam597):
                            var25 = enumParam597;
                        case Active(enumParam598):
                            var25 = enumParam598;
                        case Talisman(enumParam599):
                            var25 = enumParam599;
                        case BagItem(enumParam600):
                            var25 = enumParam600;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam601):
                            var25 = enumParam601;
                        case PreciousLoot(enumParam602):
                            var25 = enumParam602;
                        case Meta(enumParam603):
                            var25 = enumParam603;
                        case Perk(enumParam604):
                            var25 = enumParam604;
                        case Skin(enumParam605):
                            var25 = enumParam605;
                        case Head(enumParam606):
                            var25 = enumParam606;
                        case Aspect(enumParam607):
                            var25 = enumParam607;
                        case BossRushStatueUnlock(enumParam608):
                            var25 = enumParam608;
                    }
                    i._itemData = dataItem9.byId.get(var25);
                }
                var403 = i._itemData;
                var410 = var403.group == 4 || var403.group == 5 || var403.group == 6;
            } else {
                var410 = true;
            }
        } else {
            var410 = false;
        }
        if (var410 && i.canReceiveAffix("Colorless")) {
            i.addAffix("Colorless");
        }
        if (i.hasTag("Unique")) {
            if (i._itemData == null) {
                dataItem10 = Data.item;
                iKind11 = i.kind;
                switch (iKind11) {
                    case Weapon(enumParam609):
                        var25 = enumParam609;
                    case Active(enumParam610):
                        var25 = enumParam610;
                    case Talisman(enumParam611):
                        var25 = enumParam611;
                    case BagItem(enumParam612):
                        var25 = enumParam612;
                    case __D_Passive:
                        var25 = null;
                    case Consumable(enumParam613):
                        var25 = enumParam613;
                    case PreciousLoot(enumParam614):
                        var25 = enumParam614;
                    case Meta(enumParam615):
                        var25 = enumParam615;
                    case Perk(enumParam616):
                        var25 = enumParam616;
                    case Skin(enumParam617):
                        var25 = enumParam617;
                    case Head(enumParam618):
                        var25 = enumParam618;
                    case Aspect(enumParam619):
                        var25 = enumParam619;
                    case BossRushStatueUnlock(enumParam620):
                        var25 = enumParam620;
                }
                i._itemData = dataItem10.byId.get(var25);
            }
            var var438: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = i._itemData;
            if (var438.group != 0 && var438.group != 1 && var438.group != 2 && var438.group != 3) {
                if (i._itemData == null) {
                    dataItem11 = Data.item;
                    iKind12 = i.kind;
                    switch (iKind12) {
                        case Weapon(enumParam621):
                            var25 = enumParam621;
                        case Active(enumParam622):
                            var25 = enumParam622;
                        case Talisman(enumParam623):
                            var25 = enumParam623;
                        case BagItem(enumParam624):
                            var25 = enumParam624;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam625):
                            var25 = enumParam625;
                        case PreciousLoot(enumParam626):
                            var25 = enumParam626;
                        case Meta(enumParam627):
                            var25 = enumParam627;
                        case Perk(enumParam628):
                            var25 = enumParam628;
                        case Skin(enumParam629):
                            var25 = enumParam629;
                        case Head(enumParam630):
                            var25 = enumParam630;
                        case Aspect(enumParam631):
                            var25 = enumParam631;
                        case BossRushStatueUnlock(enumParam632):
                            var25 = enumParam632;
                    }
                    i._itemData = dataItem11.byId.get(var25);
                }
                var468 = i._itemData;
                var56 = var468.group == 4 || var468.group == 5 || var468.group == 6;
            } else {
                var56 = true;
            }
        } else {
            var56 = false;
        }
        if (var56 && i.canReceiveAffix("Unique")) {
            i.addAffix("Unique");
        }
        if (i.hasTag("DualWeaponBase")) {
            var otherItem: tool.InventItem = i.createPairedItem();
            this.finalizeItem(otherItem, iLevelBonus, overrideBaseLevel, r, tags);
        }
        return i;
    }

    public function pickAny(weaponWeight: Int, activeWeight: Int, armorWeight: Int, noFilterFunc: Bool = false): tool.InventItem {
        var rlist: RandList = new RandList(this.rseed.random, cast null);
        var currentFilterFunction: ((tool.InventItem) -> Bool) = (i) -> true;
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            currentFilterFunction = (i) -> {
        var bossRushMainTier: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var14: String = "";
        var var13: String = "";
        var var38: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var17: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var var18: Bool;
        var stay: Bool = true;
        if (!noFilterFunc && pr.Game.ME.bossRush.mainTier != null) {
            if (stay) {
                bossRushMainTier = pr.Game.ME.bossRush.mainTier;
                if (i._itemData == null) {
                    dataItem = Data.item;
                    iKind = i.kind;
                    switch (iKind) {
                        case Weapon(enumParam128):
                            var14 = enumParam128;
                        case Active(enumParam129):
                            var14 = enumParam129;
                        case Talisman(enumParam130):
                            var14 = enumParam130;
                        case BagItem(enumParam131):
                            var14 = enumParam131;
                        case __D_Passive:
                            var14 = null;
                        case Consumable(enumParam132):
                            var14 = enumParam132;
                        case PreciousLoot(enumParam133):
                            var14 = enumParam133;
                        case Meta(enumParam134):
                            var14 = enumParam134;
                        case Perk(enumParam135):
                            var14 = enumParam135;
                        case Skin(enumParam136):
                            var14 = enumParam136;
                        case Head(enumParam137):
                            var14 = enumParam137;
                        case Aspect(enumParam138):
                            var14 = enumParam138;
                        case BossRushStatueUnlock(enumParam139):
                            var14 = enumParam139;
                    }
                    i._itemData = dataItem.byId.get(var14);
                }
                var13 = i._itemData.tier1;
                var38 = bossRushMainTier;
                if (var13 != bossRushMainTier) {
                    if (i._itemData == null) {
                        dataItem2 = Data.item;
                        iKind2 = i.kind;
                        switch (iKind2) {
                            case Weapon(enumParam140):
                                var38 = enumParam140;
                            case Active(enumParam141):
                                var38 = enumParam141;
                            case Talisman(enumParam142):
                                var38 = enumParam142;
                            case BagItem(enumParam143):
                                var38 = enumParam143;
                            case __D_Passive:
                                var38 = null;
                            case Consumable(enumParam144):
                                var38 = enumParam144;
                            case PreciousLoot(enumParam145):
                                var38 = enumParam145;
                            case Meta(enumParam146):
                                var38 = enumParam146;
                            case Perk(enumParam147):
                                var38 = enumParam147;
                            case Skin(enumParam148):
                                var38 = enumParam148;
                            case Head(enumParam149):
                                var38 = enumParam149;
                            case Aspect(enumParam150):
                                var38 = enumParam150;
                            case BossRushStatueUnlock(enumParam151):
                                var38 = enumParam151;
                        }
                        i._itemData = dataItem2.byId.get(var38);
                    }
                    var13 = i._itemData.tier2;
                    var38 = bossRushMainTier;
                    var17 = var13 == bossRushMainTier;
                } else {
                    var17 = true;
                }
                if (!var17) {
                    if (i._itemData == null) {
                        dataItem3 = Data.item;
                        iKind3 = i.kind;
                        switch (iKind3) {
                            case Weapon(enumParam152):
                                var38 = enumParam152;
                            case Active(enumParam153):
                                var38 = enumParam153;
                            case Talisman(enumParam154):
                                var38 = enumParam154;
                            case BagItem(enumParam155):
                                var38 = enumParam155;
                            case __D_Passive:
                                var38 = null;
                            case Consumable(enumParam156):
                                var38 = enumParam156;
                            case PreciousLoot(enumParam157):
                                var38 = enumParam157;
                            case Meta(enumParam158):
                                var38 = enumParam158;
                            case Perk(enumParam159):
                                var38 = enumParam159;
                            case Skin(enumParam160):
                                var38 = enumParam160;
                            case Head(enumParam161):
                                var38 = enumParam161;
                            case Aspect(enumParam162):
                                var38 = enumParam162;
                            case BossRushStatueUnlock(enumParam163):
                                var38 = enumParam163;
                        }
                        i._itemData = dataItem3.byId.get(var38);
                    }
                    var13 = i._itemData.tier1;
                    if (var13 == null) {
                        if (i._itemData == null) {
                            dataItem4 = Data.item;
                            iKind4 = i.kind;
                            switch (iKind4) {
                                case Weapon(enumParam164):
                                    var38 = enumParam164;
                                case Active(enumParam165):
                                    var38 = enumParam165;
                                case Talisman(enumParam166):
                                    var38 = enumParam166;
                                case BagItem(enumParam167):
                                    var38 = enumParam167;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam168):
                                    var38 = enumParam168;
                                case PreciousLoot(enumParam169):
                                    var38 = enumParam169;
                                case Meta(enumParam170):
                                    var38 = enumParam170;
                                case Perk(enumParam171):
                                    var38 = enumParam171;
                                case Skin(enumParam172):
                                    var38 = enumParam172;
                                case Head(enumParam173):
                                    var38 = enumParam173;
                                case Aspect(enumParam174):
                                    var38 = enumParam174;
                                case BossRushStatueUnlock(enumParam175):
                                    var38 = enumParam175;
                            }
                            i._itemData = dataItem4.byId.get(var38);
                        }
                        var13 = i._itemData.tier2;
                        var18 = var13 != null;
                    } else {
                        var18 = true;
                    }
                    stay = !var18;
                } else {
                    stay = true;
                }
            } else {
                stay = false;
            }
        }
        if (stay) {
            var iKind5: tool.InventItemKind = i.kind;
            switch (iKind5) {
                case Weapon(enumParam176):
                    var13 = enumParam176;
                case Active(enumParam177):
                    var13 = enumParam177;
                case Talisman(enumParam178):
                    var13 = enumParam178;
                case BagItem(enumParam179):
                    var13 = enumParam179;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam180):
                    var13 = enumParam180;
                case PreciousLoot(enumParam181):
                    var13 = enumParam181;
                case Meta(enumParam182):
                    var13 = enumParam182;
                case Perk(enumParam183):
                    var13 = enumParam183;
                case Skin(enumParam184):
                    var13 = enumParam184;
                case Head(enumParam185):
                    var13 = enumParam185;
                case Aspect(enumParam186):
                    var13 = enumParam186;
                case BossRushStatueUnlock(enumParam187):
                    var13 = enumParam187;
            }
            stay = !pr.Game.ME.bossRush.isItemDisabled(var13);
        } else {
            stay = false;
        }
        return stay;
    };
        }
        if (this.activePool.all.length > 0) {
            rlist.add(this.activePool.drawCond.bind(currentFilterFunction), activeWeight);
        }
        if (this.weaponPool.all.length > 0) {
            rlist.add(this.weaponPool.drawCond.bind(currentFilterFunction), weaponWeight);
        }
        if (this.talismanPool.all.length > 0) {
            rlist.add(this.talismanPool.drawCond.bind(currentFilterFunction), armorWeight);
        }
        if (rlist.drawList.length == 0) {
            return null;
        }
        return rlist.draw(null)();
    }

    public function createGemPack(maxValue: Int, maxSlots: Int): { var gems: Array<tool.InventItem>; var realVal: Int; } {
        var v: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var19: String = "";
        var pack: { var gems: Array<tool.InventItem>; var realVal: Int; } = { realVal: 0, gems: ([] : Array<tool.InventItem>) };
        var remain: Int = maxValue;
        var remainSlots: Int = maxSlots;
        while (remain > 0) {
            var i: tool.InventItem = this._pickGemForPack(remain);
            if (i == null) {
                break;
            }
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case PreciousLoot(_):
                    if (i._itemData == null) {
                        dataItem = Data.item;
                        iKind2 = i.kind;
                        switch (iKind2) {
                            case Weapon(enumParam52):
                                var19 = enumParam52;
                            case Active(enumParam53):
                                var19 = enumParam53;
                            case Talisman(enumParam54):
                                var19 = enumParam54;
                            case BagItem(enumParam55):
                                var19 = enumParam55;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam56):
                                var19 = enumParam56;
                            case PreciousLoot(enumParam57):
                                var19 = enumParam57;
                            case Meta(enumParam58):
                                var19 = enumParam58;
                            case Perk(enumParam59):
                                var19 = enumParam59;
                            case Skin(enumParam60):
                                var19 = enumParam60;
                            case Head(enumParam61):
                                var19 = enumParam61;
                            case Aspect(enumParam62):
                                var19 = enumParam62;
                            case BossRushStatueUnlock(enumParam63):
                                var19 = enumParam63;
                        }
                        i._itemData = dataItem.byId.get(var19);
                    }
                    v = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                default:
                    v = 0;
            }
            pack.realVal += v;
            pack.gems.push(i);
            remain -= v;
            remainSlots--;
            if (remainSlots == 0) {
                break;
            }
        }
        return pack;
    }

    public function _pickGemForPack(maxValue: Int): tool.InventItem {
        var iKind: tool.InventItemKind;
        var var61: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var23: String = "";
        var iKind6: tool.InventItemKind;
        var var92: Int;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var iKind7: tool.InventItemKind;
        var var124: Int;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var iKind8: tool.InventItemKind;
        var var158: Int;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind5: tool.InventItemKind;
        var var4: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (var12 in this.allGems.drawList) {
            var4.push(var12.value);
        }
        for (i in var4) {
            iKind = i.kind;
            switch (iKind) {
                case PreciousLoot(_):
                    if (i._itemData == null) {
                        dataItem = Data.item;
                        iKind2 = i.kind;
                        switch (iKind2) {
                            case Weapon(enumParam172):
                                var23 = enumParam172;
                            case Active(enumParam173):
                                var23 = enumParam173;
                            case Talisman(enumParam174):
                                var23 = enumParam174;
                            case BagItem(enumParam175):
                                var23 = enumParam175;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam176):
                                var23 = enumParam176;
                            case PreciousLoot(enumParam177):
                                var23 = enumParam177;
                            case Meta(enumParam178):
                                var23 = enumParam178;
                            case Perk(enumParam179):
                                var23 = enumParam179;
                            case Skin(enumParam180):
                                var23 = enumParam180;
                            case Head(enumParam181):
                                var23 = enumParam181;
                            case Aspect(enumParam182):
                                var23 = enumParam182;
                            case BossRushStatueUnlock(enumParam183):
                                var23 = enumParam183;
                        }
                        i._itemData = dataItem.byId.get(var23);
                    }
                    var61 = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                default:
                    var61 = 0;
            }
            if (var61 >= maxValue) {
                this.allGems.setProba(i, 0);
            } else {
                iKind6 = i.kind;
                switch (iKind6) {
                    case PreciousLoot(_):
                        if (i._itemData == null) {
                            dataItem2 = Data.item;
                            iKind3 = i.kind;
                            switch (iKind3) {
                                case Weapon(enumParam184):
                                    var23 = enumParam184;
                                case Active(enumParam185):
                                    var23 = enumParam185;
                                case Talisman(enumParam186):
                                    var23 = enumParam186;
                                case BagItem(enumParam187):
                                    var23 = enumParam187;
                                case __D_Passive:
                                    var23 = null;
                                case Consumable(enumParam188):
                                    var23 = enumParam188;
                                case PreciousLoot(enumParam189):
                                    var23 = enumParam189;
                                case Meta(enumParam190):
                                    var23 = enumParam190;
                                case Perk(enumParam191):
                                    var23 = enumParam191;
                                case Skin(enumParam192):
                                    var23 = enumParam192;
                                case Head(enumParam193):
                                    var23 = enumParam193;
                                case Aspect(enumParam194):
                                    var23 = enumParam194;
                                case BossRushStatueUnlock(enumParam195):
                                    var23 = enumParam195;
                            }
                            i._itemData = dataItem2.byId.get(var23);
                        }
                        var92 = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                    default:
                        var92 = 0;
                }
                if (var92 >= maxValue * 0.5) {
                    this.allGems.setProba(i, 2);
                } else {
                    iKind7 = i.kind;
                    switch (iKind7) {
                        case PreciousLoot(_):
                            if (i._itemData == null) {
                                dataItem3 = Data.item;
                                iKind4 = i.kind;
                                switch (iKind4) {
                                    case Weapon(enumParam196):
                                        var23 = enumParam196;
                                    case Active(enumParam197):
                                        var23 = enumParam197;
                                    case Talisman(enumParam198):
                                        var23 = enumParam198;
                                    case BagItem(enumParam199):
                                        var23 = enumParam199;
                                    case __D_Passive:
                                        var23 = null;
                                    case Consumable(enumParam200):
                                        var23 = enumParam200;
                                    case PreciousLoot(enumParam201):
                                        var23 = enumParam201;
                                    case Meta(enumParam202):
                                        var23 = enumParam202;
                                    case Perk(enumParam203):
                                        var23 = enumParam203;
                                    case Skin(enumParam204):
                                        var23 = enumParam204;
                                    case Head(enumParam205):
                                        var23 = enumParam205;
                                    case Aspect(enumParam206):
                                        var23 = enumParam206;
                                    case BossRushStatueUnlock(enumParam207):
                                        var23 = enumParam207;
                                }
                                i._itemData = dataItem3.byId.get(var23);
                            }
                            var124 = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                        default:
                            var124 = 0;
                    }
                    if (var124 >= maxValue * 0.33) {
                        this.allGems.setProba(i, 8);
                    } else {
                        iKind8 = i.kind;
                        switch (iKind8) {
                            case PreciousLoot(_):
                                if (i._itemData == null) {
                                    dataItem4 = Data.item;
                                    iKind5 = i.kind;
                                    switch (iKind5) {
                                        case Weapon(enumParam208):
                                            var23 = enumParam208;
                                        case Active(enumParam209):
                                            var23 = enumParam209;
                                        case Talisman(enumParam210):
                                            var23 = enumParam210;
                                        case BagItem(enumParam211):
                                            var23 = enumParam211;
                                        case __D_Passive:
                                            var23 = null;
                                        case Consumable(enumParam212):
                                            var23 = enumParam212;
                                        case PreciousLoot(enumParam213):
                                            var23 = enumParam213;
                                        case Meta(enumParam214):
                                            var23 = enumParam214;
                                        case Perk(enumParam215):
                                            var23 = enumParam215;
                                        case Skin(enumParam216):
                                            var23 = enumParam216;
                                        case Head(enumParam217):
                                            var23 = enumParam217;
                                        case Aspect(enumParam218):
                                            var23 = enumParam218;
                                        case BossRushStatueUnlock(enumParam219):
                                            var23 = enumParam219;
                                    }
                                    i._itemData = dataItem4.byId.get(var23);
                                }
                                var158 = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                            default:
                                var158 = 0;
                        }
                        if (var158 >= maxValue * 0.15) {
                            this.allGems.setProba(i, 30);
                        } else {
                            this.allGems.setProba(i, 4);
                        }
                    }
                }
            }
        }
        return this.allGems.draw(null);
    }

    public function randomSpread(total: Int, nbStacks: Int, rseed: Rand): Array<Int> {
        var var14: h2d.Tile = cast null;
        var i1: Int;
        var var105: Int;
        var avg: Int;
        var var112: Int;
        var var119: Int;
        var var123: Int;
        var var130: Float;
        var var140: Int;
        var n: Int;
        var stacksLength2: Int;
        var var145: Float;
        var var149: Int;
        var var171: Int;
        var var175: Int;
        var var180: Float;
        var stacksLength4: Int;
        var var200: Float;
        var var204: Int;
        var var8: Null<Int> = 12632256;
        if (var8 == null) {
            var8 = 16777215;
        }
        var var10: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.LootGen.LAST_LOG;
        if (null != null) {
            var kind2: tool.InventItemKind = null.kind;
            switch (kind2) {
                case Weapon(enumParam219):
                    var14 = Assets.getItem(enumParam219);
                case Active(enumParam220):
                    var14 = Assets.getItem(enumParam220);
                case Talisman(enumParam221):
                    var14 = Assets.getItem(enumParam221);
                case BagItem(enumParam222):
                    var14 = Assets.getItem(enumParam222);
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam223):
                    var14 = Assets.getItem(enumParam223);
                case PreciousLoot(enumParam224):
                    var14 = Assets.getItem(enumParam224);
                case Meta(enumParam225):
                    var14 = Assets.getItem(enumParam225);
                case Perk(enumParam226):
                    var14 = Assets.getItem(enumParam226);
                case Skin(enumParam227):
                    var14 = Assets.getItem(enumParam227);
                case Head(enumParam228):
                    var14 = Assets.getItem(enumParam228);
                case Aspect(enumParam229):
                    var14 = Assets.getItem(enumParam229);
                case BossRushStatueUnlock(enumParam230):
                    var14 = Assets.getItem(enumParam230);
            }
        } else {
            var14 = null;
        }
        var10.push({ icon: var14, str: Std.string(' -> Random spread: total=$total stacks=$nbStacks'), c: cast(var8, Int) });
        var var20: Array<Int> = ([] : Array<Int>);
        if (nbStacks > 0) {
            var20[nbStacks - 1] = cast(null, Int);
        }
        var stacks: Array<Int> = var20;
        for (i in 0...nbStacks) {
            stacks[i] = 0;
        }
        if (total > 0 && nbStacks > 0) {
            if (total < stacks.length) {
                i1 = 0;
                while (total > 0) {
                    stacks[i1] = 1;
                    total--;
                }
                Lib.shuffleVector((cast stacks : Array<Dynamic>), rseed.random);
                return stacks;
            }
            var var102: Float = total / stacks.length;
            if (var102 > 0.0) {
                var105 = Std.int(var102 + 0.5);
                avg = (var105 < var102 ? var105 + 1 : var105);
            } else {
                if (var102 < 0.0) {
                    var112 = Std.int(var102 - 0.5);
                    avg = (var112 < var102 ? var112 + 1 : var112);
                } else {
                    avg = 0;
                }
            }
            var stacksLength: Int = stacks.length;
            for (i in 0...stacksLength) {
                if (avg < total) {
                    var119 = avg;
                } else {
                    var119 = total;
                }
                stacks[i] = var119;
                if (avg < total) {
                    var123 = avg;
                } else {
                    var123 = total;
                }
                total -= var123;
            }
            while (total > 0) {
                var130 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var130;
                var140 = 1 + ((Std.int(var130) & 1073741823) : Int) % ((avg - 1 + 1) : Int);
                if (total < var140) {
                    n = total;
                } else {
                    n = var140;
                }
                stacksLength2 = stacks.length;
                var145 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var145;
                var149 = ((Std.int(var145) & 1073741823) : Int) % stacksLength2;
                stacks[var149] = stacks[var149] + n;
                total -= n;
            }
            var stacksLength3: Int = stacks.length;
            for (i in 0...stacksLength3) {
                if (stacks[i] <= 1) {
                    continue;
                }
                var171 = Std.int(avg * 0.2);
                var175 = Std.int(avg * 0.6);
                var180 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var180;
                n = var171 + ((Std.int(var180) & 1073741823) : Int) % ((var175 - var171 + 1) : Int);
                stacks[i] = stacks[i] - n;
                stacksLength4 = stacks.length;
                var200 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var200;
                var204 = ((Std.int(var200) & 1073741823) : Int) % stacksLength4;
                stacks[var204] = stacks[var204] + n;
            }
            return stacks;
        }
        return stacks;
    }

    public function initAllGems(): Void {
        this.allGems = new RandList(this.rseed.random, cast null);
        this.allGems.add(tool.InventItem.fromItem("HugeGem", this.lootLevel), 1);
        this.allGems.add(tool.InventItem.fromItem("BigGem", this.lootLevel), 1);
        this.allGems.add(tool.InventItem.fromItem("MediumGem", this.lootLevel), 1);
        this.allGems.add(tool.InventItem.fromItem("SmallGem", this.lootLevel), 1);
        this.allGems.add(tool.InventItem.fromItem("MinorGem", this.lootLevel), 1);
    }

    public function addGemToMob(mob: { var m: Mob; var r: Room; }, kind: String): tool.InventItem {
        var item: tool.InventItem = tool.InventItem.fromItem(kind, null);
        this.finalizeItem(item, null, mob.r, ["mob"]);
        mob.m.loots.push(LootType.InvItem(item));
        return item;
    }

    public function specificGemOnMobs(): Int {
        var inf: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var propsGemDropSize: Null<Int>;
        var gemKind: String;
        var var32: Int;
        var propsGemDropSize2: Null<Int>;
        var var35: Int;
        var i: tool.InventItem;
        var iKind: tool.InventItemKind;
        var var59: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var24: String = "";
        var totalValue: Int = 0;
        for (e in this.mobs) {
            inf = Data.mob.byId.get(e.m.kind);
            if (inf.props.gemDropSize != null) {
                if (this.lInfos.group == 4) {
                    propsGemDropSize = inf.props.gemDropSize;
                    if (propsGemDropSize == null) {
                        gemKind = "SmallGemScore";
                    } else {
                        var32 = cast(propsGemDropSize, Int);
                        gemKind = switch (var32) {
                            case 1: "MediumGemScore";
                            case 2: "BigGemScore";
                            default: "SmallGemScore";
                        }
                    }
                } else {
                    propsGemDropSize2 = inf.props.gemDropSize;
                    if (propsGemDropSize2 == null) {
                        gemKind = "SmallGem";
                    } else {
                        var35 = cast(propsGemDropSize2, Int);
                        gemKind = switch (var35) {
                            case 1: "MediumGem";
                            case 2: "BigGem";
                            default: "SmallGem";
                        }
                    }
                }
                i = this.addGemToMob(e, gemKind);
                iKind = i.kind;
                switch (iKind) {
                    case PreciousLoot(_):
                        if (i._itemData == null) {
                            dataItem = Data.item;
                            iKind2 = i.kind;
                            switch (iKind2) {
                                case Weapon(enumParam63):
                                    var24 = enumParam63;
                                case Active(enumParam64):
                                    var24 = enumParam64;
                                case Talisman(enumParam65):
                                    var24 = enumParam65;
                                case BagItem(enumParam66):
                                    var24 = enumParam66;
                                case __D_Passive:
                                    var24 = null;
                                case Consumable(enumParam67):
                                    var24 = enumParam67;
                                case PreciousLoot(enumParam68):
                                    var24 = enumParam68;
                                case Meta(enumParam69):
                                    var24 = enumParam69;
                                case Perk(enumParam70):
                                    var24 = enumParam70;
                                case Skin(enumParam71):
                                    var24 = enumParam71;
                                case Head(enumParam72):
                                    var24 = enumParam72;
                                case Aspect(enumParam73):
                                    var24 = enumParam73;
                                case BossRushStatueUnlock(enumParam74):
                                    var24 = enumParam74;
                            }
                            i._itemData = dataItem.byId.get(var24);
                        }
                        var59 = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                    default:
                        var59 = 0;
                }
                totalValue += var59;
            }
        }
        return totalValue;
    }

    public function randomGemOnMobs(): Int {
        var e: { var m: Mob; var r: Room; };
        var var130: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var36: String = "";
        var var155: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var156: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var159: String;
        this.rseed = new Rand(this.baseSeed + 1);
        var rlist: RandList = new RandList(this.rseed.random, cast null);
        rlist.add(1, 200);
        rlist.add(2, 100);
        rlist.add(3, 20);
        rlist.add(4, 4);
        rlist.add(5, 1);
        var totalValue: Int = 0;
        var n: Null<Int> = rlist.draw(null);
        var i1: Int = 0;
        while (i1 < cast(n, Int)) {
            i1++;
            var rseed2: Rand = this.rseed;
            var var15: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
            for (var22 in this.mobs) {
                if (!var22.m.inShrine && var22.m.loots.length == 0) {
                    var15.push(var22);
                }
            }
            var arrayPick2: Dynamic = rseed2.arrayPick((cast var15 : Array<Dynamic>));
            e = arrayPick2;
            if (e != null) {
                var gems: RandList = new RandList(this.rseed.random, cast null);
                if (this.lInfos.group == 4) {
                    gems.add("BigGemScore", 1);
                    gems.add("MediumGemScore", 10);
                    gems.add("SmallGemScore", 4);
                } else {
                    gems.add("BigGem", 1);
                    gems.add("MediumGem", 10);
                    gems.add("SmallGem", 4);
                }
                var i: tool.InventItem = this.addGemToMob(e, gems.draw(null));
                var iKind: tool.InventItemKind = i.kind;
                switch (iKind) {
                    case PreciousLoot(_):
                        if (i._itemData == null) {
                            dataItem = Data.item;
                            iKind2 = i.kind;
                            switch (iKind2) {
                                case Weapon(enumParam176):
                                    var36 = enumParam176;
                                case Active(enumParam177):
                                    var36 = enumParam177;
                                case Talisman(enumParam178):
                                    var36 = enumParam178;
                                case BagItem(enumParam179):
                                    var36 = enumParam179;
                                case __D_Passive:
                                    var36 = null;
                                case Consumable(enumParam180):
                                    var36 = enumParam180;
                                case PreciousLoot(enumParam181):
                                    var36 = enumParam181;
                                case Meta(enumParam182):
                                    var36 = enumParam182;
                                case Perk(enumParam183):
                                    var36 = enumParam183;
                                case Skin(enumParam184):
                                    var36 = enumParam184;
                                case Head(enumParam185):
                                    var36 = enumParam185;
                                case Aspect(enumParam186):
                                    var36 = enumParam186;
                                case BossRushStatueUnlock(enumParam187):
                                    var36 = enumParam187;
                            }
                            i._itemData = dataItem.byId.get(var36);
                        }
                        var130 = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                    default:
                        var130 = 0;
                }
                totalValue += var130;
            } else {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "No mob for random gem", c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    var155 = cast level.LootGen.LAST_LOG;
                    var156 = cast {};
                    var156.icon = null;
                    var159 = "====== " + null;
                    var36 = " ============================================================";
                    var156.str = var159 + " ============================================================";
                    var156.c = 16777215;
                    var155.push(var156);
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                }
            }
        }
        return totalValue;
    }

    public function rareCursedGemOnMobs(): Void {
        this.rseed = new Rand(this.baseSeed + 666);
        var rseed3: Rand = this.rseed;
        var var31: Float = (rseed3.seed * 16807.0) % 2147483647.0;
        rseed3.seed = var31;
        if (((Std.int(var31) & 1073741823) : Int) % 10007 / 10007.0 <= 0.01) {
            var rseed2: Rand = this.rseed;
            var var9: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
            for (var15 in this.mobs) {
                if (!var15.m.elite && !var15.m.boss && !var15.m.inShrine && var15.m.loots.length == 0) {
                    var9.push(var15);
                }
            }
            var e: { var m: Mob; var r: Room; } = rseed2.arrayPick((cast var9 : Array<Dynamic>));
            if (e != null) {
                this.addGemToMob(e, "CursedGem");
            } else {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + "No mob for cursed gem", c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                }
            }
        }
    }

    public function addLegendaryGems(): Void {
        var rseed2: Rand = this.rseed;
        var var28: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var28;
        if (((Std.int(var28) & 1073741823) : Int) % 10007 / 10007.0 >= 0.002) {
            return;
        }
        var legendMobs: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        for (var16 in this.mobs) {
            if (var16.m.loots.length == 0 && !var16.m.boss && !var16.m.inEgg && !var16.m.inStone) {
                legendMobs.push(var16);
            }
        }
        var mob: { var m: Mob; var r: Room; } = this.rseed.arrayPick((cast legendMobs : Array<Dynamic>));
        if (mob != null) {
            var i: tool.InventItem = tool.InventItem.fromItem("LegendGem", null);
            i.addAffix("Legendary", true);
            mob.m.loots.push(LootType.InvItem(i));
        }
    }

    public function generateMoneyDoor(): Float {
        var roomRType: String;
        var var65: CustomGameData;
        var i: tool.InventItem;
        var var23: cdb.Types.IndexId<Dynamic, Dynamic>;
        var var25: tool.InventItemKind;
        var var26: String = "";
        var var30: Bool;
        var compensate: Float;
        var var83: Float;
        var roomRTemplate: String;
        var var151: Float;
        var var177: Float;
        var var207: CustomGameData;
        var var232: CustomGameData;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var259: Float;
        var moneyDoorCosts: Float = 0.0;
        for (room in this.rooms) {
            roomRType = room.rType;
            switch (roomRType) {
                case "BuyableCellBonus":
                    moneyDoorCosts += this.initMoneyDoor(room, null, Std.int(cast 2500), Std.int(cast 25), null);
                case "BuyableTreasure":
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var65 = pr.Game.ME.data.cgData;
                        } else {
                            var65 = null;
                        }
                        if (!var65.chargedObjectDisabled) {
                            i = this.getFirstFreeItemDataIn(room);
                            if (i != null) {
                                if (i._itemData == null) {
                                    var23 = Data.item;
                                    var25 = i.kind;
                                    switch (var25) {
                                        case Weapon(enumParam218):
                                            var26 = enumParam218;
                                        case Active(enumParam219):
                                            var26 = enumParam219;
                                        case Talisman(enumParam220):
                                            var26 = enumParam220;
                                        case BagItem(enumParam221):
                                            var26 = enumParam221;
                                        case __D_Passive:
                                            var26 = null;
                                        case Consumable(enumParam222):
                                            var26 = enumParam222;
                                        case PreciousLoot(enumParam223):
                                            var26 = enumParam223;
                                        case Meta(enumParam224):
                                            var26 = enumParam224;
                                        case Perk(enumParam225):
                                            var26 = enumParam225;
                                        case Skin(enumParam226):
                                            var26 = enumParam226;
                                        case Head(enumParam227):
                                            var26 = enumParam227;
                                        case Aspect(enumParam228):
                                            var26 = enumParam228;
                                        case BossRushStatueUnlock(enumParam229):
                                            var26 = enumParam229;
                                    }
                                    i._itemData = var23.byId.get(var26);
                                }
                                var30 = cast(i._itemData.commonProps.neverCompensateCost, Bool);
                            } else {
                                var30 = true;
                            }
                            compensate = (var30 ? 0.0 : 0.66);
                            if (i == null) {
                                var83 = 0.0;
                            } else {
                                var83 = i.getDefaultPriceWithAffixes() * 0.66;
                            }
                            moneyDoorCosts += this.initMoneyDoor(room, i, var83, Std.int(cast 10), compensate);
                        }
                    } else {
                        i = this.getFirstFreeItemDataIn(room);
                        if (i != null) {
                            if (i._itemData == null) {
                                var23 = Data.item;
                                var25 = i.kind;
                                switch (var25) {
                                    case Weapon(enumParam230):
                                        var26 = enumParam230;
                                    case Active(enumParam231):
                                        var26 = enumParam231;
                                    case Talisman(enumParam232):
                                        var26 = enumParam232;
                                    case BagItem(enumParam233):
                                        var26 = enumParam233;
                                    case __D_Passive:
                                        var26 = null;
                                    case Consumable(enumParam234):
                                        var26 = enumParam234;
                                    case PreciousLoot(enumParam235):
                                        var26 = enumParam235;
                                    case Meta(enumParam236):
                                        var26 = enumParam236;
                                    case Perk(enumParam237):
                                        var26 = enumParam237;
                                    case Skin(enumParam238):
                                        var26 = enumParam238;
                                    case Head(enumParam239):
                                        var26 = enumParam239;
                                    case Aspect(enumParam240):
                                        var26 = enumParam240;
                                    case BossRushStatueUnlock(enumParam241):
                                        var26 = enumParam241;
                                }
                                i._itemData = var23.byId.get(var26);
                            }
                            var30 = cast(i._itemData.commonProps.neverCompensateCost, Bool);
                        } else {
                            var30 = true;
                        }
                        compensate = (var30 ? 0.0 : 0.66);
                        if (i == null) {
                            var83 = 0.0;
                        } else {
                            var83 = i.getDefaultPriceWithAffixes() * 0.66;
                        }
                        moneyDoorCosts += this.initMoneyDoor(room, i, var83, Std.int(cast 10), compensate);
                    }
                case "ImmortalityShrine":
                    moneyDoorCosts += this.initMoneyDoor(room, null, Std.int(cast 3000), Std.int(cast 40), null);
            }
            roomRTemplate = room.rTemplate;
            switch (roomRTemplate) {
                case "BankMoneyDoor_Floor4":
                    var151 = Std.int(cast 2000) + (cast 100) * (this.lootLevel - 1);
                    moneyDoorCosts += this.initMoneyDoor(room, null, Std.int((var151 > 0.0 ? var151 + 0.5 : (var151 < 0.0 ? var151 - 0.5 : 0.0))), Std.int(cast 15), null);
                case "BankSpecial4":
                    var177 = Std.int(cast 500) + (cast 100) * (this.lootLevel - 1);
                    moneyDoorCosts += this.initMoneyDoor(room, null, Std.int((var177 > 0.0 ? var177 + 0.5 : (var177 < 0.0 ? var177 - 0.5 : 0.0))), Std.int(cast 5), null);
                case "CryptEntrance":
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var207 = pr.Game.ME.data.cgData;
                        } else {
                            var207 = null;
                        }
                        if (var207.chargedObjectDisabled) {
                            continue;
                        }
                    }
                    i = this.getFirstFreeItemDataIn(room);
                    moneyDoorCosts += this.initMoneyDoor(room, i, i.getDefaultPriceWithAffixes(), Std.int(cast 30), null);
                case "SpecializedShopMap", "SpecializedShopPoke", "SpecializedShopSkin":
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var232 = pr.Game.ME.data.cgData;
                        } else {
                            var232 = null;
                        }
                        if (var232.chargedObjectDisabled) {
                            continue;
                        }
                    }
                    i = this.getFirstFreeItemDataIn(room);
                    if (i == null) {
                        continue;
                    }
                    if (i._itemData == null) {
                        dataItem = Data.item;
                        iKind = i.kind;
                        switch (iKind) {
                            case Weapon(enumParam242):
                                var26 = enumParam242;
                            case Active(enumParam243):
                                var26 = enumParam243;
                            case Talisman(enumParam244):
                                var26 = enumParam244;
                            case BagItem(enumParam245):
                                var26 = enumParam245;
                            case __D_Passive:
                                var26 = null;
                            case Consumable(enumParam246):
                                var26 = enumParam246;
                            case PreciousLoot(enumParam247):
                                var26 = enumParam247;
                            case Meta(enumParam248):
                                var26 = enumParam248;
                            case Perk(enumParam249):
                                var26 = enumParam249;
                            case Skin(enumParam250):
                                var26 = enumParam250;
                            case Head(enumParam251):
                                var26 = enumParam251;
                            case Aspect(enumParam252):
                                var26 = enumParam252;
                            case BossRushStatueUnlock(enumParam253):
                                var26 = enumParam253;
                        }
                        i._itemData = dataItem.byId.get(var26);
                    }
                    compensate = (cast(i._itemData.commonProps.neverCompensateCost, Bool) ? 0.0 : 0.66);
                    if (i == null) {
                        var259 = 0.0;
                    } else {
                        var259 = i.getDefaultPriceWithoutAffixes();
                    }
                    moneyDoorCosts += this.initMoneyDoor(room, i, var259, Std.int(cast 50), compensate);
                default:
                    continue;
            }
        }
        return moneyDoorCosts;
    }

    public function getMinimumGoldAmount(): Int {
        var difficultyRatio: Float = 1.0;
        if (this.user != null) {
            difficultyRatio = this.user.br_getGoldRatio();
        }
        if (this.isBank) {
            return Math.ceil((cast Data.level.byId.get("Bank") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).minGold * difficultyRatio);
        }
        return Math.ceil(this.lInfos.minGold * difficultyRatio);
    }

    public function getLDPlacedGemsValue(): Int {
        var lootI: tool.InventItem;
        var kind2: tool.InventItemKind;
        var var44: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var19: String = "";
        var total: Int = 0;
        for (loot in this.regLoots) {
            if (loot.tags.exists("LdMinor")) {
                lootI = loot.i;
                kind2 = lootI.kind;
                switch (kind2) {
                    case PreciousLoot(_):
                        if (lootI._itemData == null) {
                            dataItem = Data.item;
                            kind3 = lootI.kind;
                            switch (kind3) {
                                case Weapon(enumParam47):
                                    var19 = enumParam47;
                                case Active(enumParam48):
                                    var19 = enumParam48;
                                case Talisman(enumParam49):
                                    var19 = enumParam49;
                                case BagItem(enumParam50):
                                    var19 = enumParam50;
                                case __D_Passive:
                                    var19 = null;
                                case Consumable(enumParam51):
                                    var19 = enumParam51;
                                case PreciousLoot(enumParam52):
                                    var19 = enumParam52;
                                case Meta(enumParam53):
                                    var19 = enumParam53;
                                case Perk(enumParam54):
                                    var19 = enumParam54;
                                case Skin(enumParam55):
                                    var19 = enumParam55;
                                case Head(enumParam56):
                                    var19 = enumParam56;
                                case Aspect(enumParam57):
                                    var19 = enumParam57;
                                case BossRushStatueUnlock(enumParam58):
                                    var19 = enumParam58;
                            }
                            lootI._itemData = dataItem.byId.get(var19);
                        }
                        var44 = Const.prettifyPrice(cast(lootI._itemData.props.power, Float));
                    default:
                        var44 = 0;
                }
                total += var44;
            }
        }
        return total;
    }

    public function generateHiddenGems(gemType: String): Void {
        var gem: tool.InventItem = tool.InventItem.fromItem(gemType, this.lootLevel);
        var room: Room = this.addItemInHiddenBlock(gem, null);
        if (room != null) {
            this.finalizeItem(gem, null, room, ["hidden"]);
        } else {
            var var14: Dynamic = "not enough hidden block spot for " + Std.string(gem);
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> WARNING: " + Std.string(var14), c: 12658701 });
        }
    }

    public function initBossLevelGold(): Void {
        var fromItem2: tool.InventItem;
        var kind2: tool.InventItemKind;
        var value: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var27: String = "";
        var maxCount: Int;
        if (this.lInfos.group == 4) {
            return;
        }
        var gems: Array<String> = ["BigGem", "MediumGem", "SmallGem", "GreedGem"];
        var totalGold: Int = this.getMinimumGoldAmount();
        var var10: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        for (var14 in this.mobs) {
            if (var14.m.boss) {
                var10.push(var14);
            }
        }
        var boss: { var m: Mob; var r: Room; } = var10[0];
        for (gemKind in gems) {
            fromItem2 = tool.InventItem.fromItem(gemKind, this.lootLevel);
            kind2 = fromItem2.kind;
            switch (kind2) {
                case PreciousLoot(_):
                    if (fromItem2._itemData == null) {
                        dataItem = Data.item;
                        kind3 = fromItem2.kind;
                        switch (kind3) {
                            case Weapon(enumParam94):
                                var27 = enumParam94;
                            case Active(enumParam95):
                                var27 = enumParam95;
                            case Talisman(enumParam96):
                                var27 = enumParam96;
                            case BagItem(enumParam97):
                                var27 = enumParam97;
                            case __D_Passive:
                                var27 = null;
                            case Consumable(enumParam98):
                                var27 = enumParam98;
                            case PreciousLoot(enumParam99):
                                var27 = enumParam99;
                            case Meta(enumParam100):
                                var27 = enumParam100;
                            case Perk(enumParam101):
                                var27 = enumParam101;
                            case Skin(enumParam102):
                                var27 = enumParam102;
                            case Head(enumParam103):
                                var27 = enumParam103;
                            case Aspect(enumParam104):
                                var27 = enumParam104;
                            case BossRushStatueUnlock(enumParam105):
                                var27 = enumParam105;
                        }
                        fromItem2._itemData = dataItem.byId.get(var27);
                    }
                    value = Const.prettifyPrice(cast(fromItem2._itemData.props.power, Float));
                default:
                    value = 0;
            }
            maxCount = Math.floor(totalGold / (3 * value));
            while (totalGold >= value) {
                if (maxCount <= 0 && gemKind != "GreedGem") {
                    break;
                }
                this.addGemToMob(boss, gemKind);
                totalGold -= value;
                maxCount--;
            }
        }
        if (totalGold > 0) {
            boss.m.loots.push(LootType.MoneyGem(totalGold));
        }
    }

    public function initGold(lootRooms: Array<Room>): Void {
        var mobM: Mob;
        var var29: Array<Float>;
        var rseed4: Rand;
        var var123: Float;
        var var126: Float;
        var var31: Float;
        var var136: Float;
        var var148: Float;
        var var162: Float;
        var var165: Float;
        var var181: Float;
        var var189: Float;
        var var249: Int;
        var mobM2: Mob;
        var rseed3: Rand;
        var var274: Float;
        var var288: Float;
        var var319: Float;
        var var322: Float;
        var var330: Float;
        var var335: Float;
        var var347: Float;
        var var363: Float;
        var var366: Float;
        var var382: Float;
        var var390: Float;
        var room: Room;
        this.generateMoneyDoor();
        var minimumGold: Int = this.getMinimumGoldAmount();
        this.generateHiddenGems("SmallGem");
        var rseed2: Rand = this.rseed;
        var var56: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var56;
        this.generateHiddenGems((((Std.int(var56) & 1073741823) : Int) % 10007 / 10007.0 < 0.3 ? "MediumGem" : "SmallGem"));
        minimumGold = minimumGold - this.specificGemOnMobs();
        minimumGold = minimumGold - this.randomGemOnMobs();
        this.rareCursedGemOnMobs();
        minimumGold = minimumGold - this.getLDPlacedGemsValue();
        var addMoneyToMob: ((Mob, Int) -> Void) = function(mob: Mob, value: Int) {
        mob.loots.push(LootType.MoneyGem(value));
        minimumGold = minimumGold - value;
    };
        this.rseed = new Rand(this.baseSeed + 6);
        var mob: { var m: Mob; var r: Room; } = null;
        for (mob_it in this.mobs) {
            mob = mob_it;
            if (mob.m.elite && (cast Data.mob.byId.get(mob.m.kind) : { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).genTags & 1 << 11 == 0) {
                mobM = mob.m;
                var29 = [500.0];
                rseed4 = this.rseed;
                if (var29.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        var123 = var29[0];
                    } else {
                        var126 = var29[0];
                        if (rseed4 == null) {
                            var31 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var136 = (rseed4.seed * 16807.0) % 2147483647.0;
                            rseed4.seed = var136;
                            var31 = 0.9 + ((Std.int(var136) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var148 = var126 * var31;
                        if (Type.typeof(var29[0]) == Type.ValueType.TInt) {
                            var162 = Std.int((var148 > 0.0 ? var148 + 0.5 : (var148 < 0.0 ? var148 - 0.5 : 0.0)));
                        } else {
                            var162 = var148;
                        }
                        var123 = var162;
                    }
                } else {
                    if (rseed4 == null) {
                        var165 = var29[0];
                        var123 = var165 + Math.random() * (var29[1] - var165);
                    } else {
                        var181 = var29[0];
                        var189 = (rseed4.seed * 16807.0) % 2147483647.0;
                        rseed4.seed = var189;
                        var123 = var181 + ((Std.int(var189) & 1073741823) : Int) % 10007 / 10007.0 * (var29[1] - var181);
                    }
                }
                addMoneyToMob(mobM, Std.int(var123));
            }
        }
        this.rseed = new Rand(this.baseSeed + 7);
        var rseed5: Rand = this.rseed;
        var var217: Float = (rseed5.seed * 16807.0) % 2147483647.0;
        rseed5.seed = var217;
        var var241: Float = (0.5 + ((Std.int(var217) & 1073741823) : Int) % 10007 / 10007.0 * 0.09999999999999998) * minimumGold / this.mobs.length;
        var avg: Int = Std.int((var241 > 0.0 ? var241 + 0.5 : (var241 < 0.0 ? var241 - 0.5 : 0.0)));
        var minAvg: Int = Std.int(cast 20);
        if (minAvg < avg) {
            var249 = avg;
        } else {
            var249 = minAvg;
        }
        avg = var249;
        for (mob in this.mobs) {
            if (!mob.m.elite && (cast Data.mob.byId.get(mob.m.kind) : { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).genTags & 1 << 11 == 0) {
                mobM2 = mob.m;
                rseed3 = this.rseed;
                var274 = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = var274;
                var288 = avg * (0.95 + ((Std.int(var274) & 1073741823) : Int) % 10007 / 10007.0 * 0.10000000000000009);
                addMoneyToMob(mobM2, Std.int((var288 > 0.0 ? var288 + 0.5 : (var288 < 0.0 ? var288 - 0.5 : 0.0))));
            }
        }
        this.rseed = new Rand(this.baseSeed + 8);
        var var307: Array<Float> = [350.0];
        var rseed6: Rand = this.rseed;
        if (var307.length == 1) {
            if (Cdb.NO_RANDOM) {
                var319 = var307[0];
            } else {
                var322 = var307[0];
                if (rseed6 == null) {
                    var330 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var335 = (rseed6.seed * 16807.0) % 2147483647.0;
                    rseed6.seed = var335;
                    var330 = 0.9 + ((Std.int(var335) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var347 = var322 * var330;
                if (Type.typeof(var307[0]) == Type.ValueType.TInt) {
                    var363 = Std.int((var347 > 0.0 ? var347 + 0.5 : (var347 < 0.0 ? var347 - 0.5 : 0.0)));
                } else {
                    var363 = var347;
                }
                var319 = var363;
            }
        } else {
            if (rseed6 == null) {
                var366 = var307[0];
                var319 = var366 + Math.random() * (var307[1] - var366);
            } else {
                var382 = var307[0];
                var390 = (rseed6.seed * 16807.0) % 2147483647.0;
                rseed6.seed = var390;
                var319 = var382 + ((Std.int(var390) & 1073741823) : Int) % 10007 / 10007.0 * (var307[1] - var382);
            }
        }
        avg = Std.int(var319);
        var var416: Float = minimumGold / avg;
        var nbStacks: Int = Const.getIdealMobTier(Std.int((var416 > 0.0 ? var416 + 0.5 : (var416 < 0.0 ? var416 - 0.5 : 0.0))));
        if (minimumGold > 0) {
            var stacks: Array<Int> = this.randomSpread(minimumGold, nbStacks, this.rseed);
            var crooms: Array<Room> = cast lootRooms.copy();
            for (value in stacks) {
                room = this.rseed.arraySplice((cast crooms : Array<Dynamic>));
                if (this.addGoldChestIn(room, value)) {
                    minimumGold = minimumGold - value;
                }
                if (crooms.length == 0) {
                    crooms = cast lootRooms.copy();
                }
            }
        }
    }

    public function initLegendayPool(): Void {
        var kindGroup: Int;
        var proba: Int;
        var item: tool.InventItem;
        this.legendItems = new RandList(this.rseed.random, cast null);
        for (kind in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>)) {
            if (!kind.droppable) {
                continue;
            }
            kindGroup = kind.group;
            switch (kindGroup) {
                case 0, 1, 2, 3:
                case 4, 5, 6:
                    if (this.user != null && this.user.itemMeta.hasUnlockedItem(kind.id)) {
                        proba = Std.int(cast 40);
                    } else {
                        proba = Std.int(cast 3);
                    }
                    if (proba == 0) {
                        continue;
                    }
                    item = tool.InventItem.fromItem(kind.id, null);
                    if (!item.canReceiveAffix("Legendary") || item.hasTag("NeedUnlockToDropAsLegendary") && (this.user == null || !this.user.itemMeta.hasUnlockedItem(kind.id)) || tool.DLC.itemIsPressHidden(kind.id)) {
                        continue;
                    }
                    this.legendItems.add(item, proba);
                    continue;
                default:
                    proba = 0;
                    if (proba == 0) {
                        continue;
                    }
                    item = tool.InventItem.fromItem(kind.id, null);
                    if (!item.canReceiveAffix("Legendary") || item.hasTag("NeedUnlockToDropAsLegendary") && (this.user == null || !this.user.itemMeta.hasUnlockedItem(kind.id)) || tool.DLC.itemIsPressHidden(kind.id)) {
                        continue;
                    }
                    this.legendItems.add(item, proba);
                    continue;
            }
            if (this.user != null && this.user.itemMeta.hasUnlockedItem(kind.id)) {
                proba = Std.int(cast 15);
            } else {
                proba = Std.int(cast 2);
            }
            if (proba == 0) {
                continue;
            }
            item = tool.InventItem.fromItem(kind.id, null);
            if (!item.canReceiveAffix("Legendary") || item.hasTag("NeedUnlockToDropAsLegendary") && (this.user == null || !this.user.itemMeta.hasUnlockedItem(kind.id)) || tool.DLC.itemIsPressHidden(kind.id)) {
                continue;
            }
            this.legendItems.add(item, proba);
        }
    }

    public function createLegendaryItem(levelBonus: Null<Int> = 0): tool.InventItem {
        var item: tool.InventItem = this.legendItems.draw(null);
        this.legendItems.remove(item);
        this.finalizeLegendaryItem(item, levelBonus, false, null, null);
        return item;
    }

    public function generateLegendaries(): Void {
        var var3: Float;
        var item2: Room;
        var var95: tool.DecisionHelper.DecisionElement;
        var item3: Room;
        var var122: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var var35: Null<Int>;
        var var147: tool.DecisionHelper.DecisionElement;
        var rseed3: Rand;
        var var160: Float;
        var var169: Int;
        var dhElementsCount4: Int;
        var var42: Bool;
        var room: Room;
        var bonus1: Int;
        var item: tool.InventItem;
        var pfs: Array<Platform>;
        var pts: Array<{ var pf: Platform; var x: Int; }>;
        var x: { function hasNext(): Bool; function next(): Int; };
        var x1: Int;
        var var206: Int;
        var var212: Int;
        var var213: Int;
        var pfLMap: LevelMap;
        var var244: Int;
        var var53: Bool;
        var var54: SpotFlags;
        var var251: Int;
        var dh1: tool.DecisionHelper;
        var dh1ElementsCount: Int;
        var item4: { var pf: Platform; var x: Int; };
        var var278: tool.DecisionHelper.DecisionElement;
        var dh1ElementsCount2: Int;
        var item5: { var pf: Platform; var x: Int; };
        var pf2: Platform;
        var x2: Int;
        var var308: Int;
        var var314: Int;
        var var317: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var var321: Int;
        var dh1ElementsCount3: Int;
        var var336: tool.DecisionHelper.DecisionElement;
        var rseed4: Rand;
        var var351: Float;
        var pt: { var pf: Platform; var x: Int; };
        var dhElementsCount5: Int;
        var data2: tool.GameData;
        var var406: Float;
        var mob: { var m: Mob; var r: Room; };
        var var451: Null<Int>;
        var data3: tool.GameData;
        if (pr.Game.ME == null) {
            var3 = 0.0;
        } else {
            var3 = pr.Game.ME.data.legendaryAltarBonus;
        }
        var bonus: Float = var3 * 0.15;
        var chance: Float = 0.02 + bonus;
        var rseed2: Rand = this.rseed;
        var var66: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var66;
        if (((Std.int(var66) & 1073741823) : Int) % 10007 / 10007.0 < chance) {
            var altarRooms: Array<Room> = ([] : Array<Room>);
            for (var22 in this.rooms) {
                if (var22.rType == "Combat" && var22.map.countRoomPlatforms(var22.id, true) > 0) {
                    altarRooms.push(var22);
                }
            }
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast altarRooms : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var82 in 0...dhElementsCount) {
                if (!dh.all[var82].out) {
                    item2 = dh.all[var82].item;
                    var95 = dh.all[var82];
                    var95.score += (item2.spawnDistance <= 3 ? -5.0 : (item2.spawnDistance <= 4 ? -1.0 : 0.0));
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var106 in 0...dhElementsCount2) {
                if (!dh.all[var106].out) {
                    item3 = dh.all[var106].item;
                    var122 = dh.all[var106];
                    score2 = var122.score;
                    if (this.occupiedRooms.exists(item3)) {
                        var35 = this.occupiedRooms.get(item3);
                    } else {
                        var35 = 0;
                    }
                    var122.score = score2 + -cast(var35, Int) * 2;
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var138 in 0...dhElementsCount3) {
                if (!dh.all[var138].out) {
                    var147 = dh.all[var138];
                    dh.all[var138].item;
                    rseed3 = this.rseed;
                    var160 = (rseed3.seed * 16807.0) % 2147483647.0;
                    rseed3.seed = var160;
                    var147.score += ((Std.int(var160) & 1073741823) : Int) % 10007 / 10007.0;
                }
            }
            var altarPlaced: Bool = false;
            while (true) {
                if (!altarPlaced) {
                    var169 = 0;
                    dhElementsCount4 = dh.elementsCount;
                    for (var172 in 0...dhElementsCount4) {
                        if (!dh.all[var172].out) {
                            var169++;
                        }
                    }
                    var42 = var169 != 0;
                } else {
                    var42 = false;
                }
                if (!var42) {
                    break;
                }
                room = dh.getBest();
                bonus1 = Math.round(cast 1);
                item = this.createLegendaryItem(bonus1);
                pfs = room.map.getRoomPlatforms(room.id, true);
                pts = ([] : Array<{ var pf: Platform; var x: Int; }>);
                for (pf in pfs) {
                    if (pf.wid < 3) {
                        continue;
                    }
                    x = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
                    while (x.hasNext()) {
                        x1 = x.next();
                        var206 = x1 - pf.left;
                        var212 = pf.left + pf.wid - 1 - x1;
                        if (var206 < var212) {
                            var213 = var206;
                        } else {
                            var213 = var212;
                        }
                        if (var213 <= 1 || pf.occupations != null && pf.occupations.exists(x1 - 1 - pf.left) || pf.occupations != null && pf.occupations.exists(x1 - pf.left) || pf.occupations != null && pf.occupations.exists(x1 + 1 - pf.left)) {
                            continue;
                        }
                        if (!room.hasMarkerAt("SubTeleport", x1, pf.walkY) && !room.hasMarkerAt("RedTeleporter", x1, pf.walkY) && !room.hasMarkerAt("ZDoor", x1, pf.walkY)) {
                            pfLMap = pf.lMap;
                            var244 = x1 + pf.walkY * pfLMap.wid;
                            if (var244 >= pfLMap.fastSpots.length) {
                                var53 = false;
                            } else {
                                var54 = pfLMap.fastSpots[var244];
                                if (var54 != null) {
                                    if (31 < 25) {
                                        var251 = var54.high;
                                    } else {
                                        var251 = var54.low;
                                    }
                                    var53 = var251 & 1 << 25 != 0;
                                } else {
                                    var53 = false;
                                }
                            }
                        } else {
                            var53 = true;
                        }
                        if (var53) {
                            continue;
                        }
                        pts.push({ x: x1, pf: pf });
                    }
                }
                if (pts.length > 0) {
                    dh1 = new tool.DecisionHelper((cast pts : Array<Dynamic>));
                    dh1ElementsCount = dh1.elementsCount;
                    for (var262 in 0...dh1ElementsCount) {
                        if (!dh1.all[var262].out) {
                            item4 = dh1.all[var262].item;
                            var278 = dh1.all[var262];
                            var278.score += (item4.pf.wid >= 6 && item4.pf.wid <= 15 ? 5.0 : 0.0);
                        }
                    }
                    dh1ElementsCount2 = dh1.elementsCount;
                    for (var291 in 0...dh1ElementsCount2) {
                        if (!dh1.all[var291].out) {
                            item5 = dh1.all[var291].item;
                            pf2 = item5.pf;
                            x2 = item5.x;
                            var308 = x2 - pf2.left;
                            var314 = pf2.left + pf2.wid - 1 - x2;
                            var317 = dh1.all[var291];
                            score3 = var317.score;
                            if (var308 < var314) {
                                var321 = var308;
                            } else {
                                var321 = var314;
                            }
                            var317.score = score3 + (var321 >= 3 ? 1.0 : 0.0);
                        }
                    }
                    dh1ElementsCount3 = dh1.elementsCount;
                    for (var327 in 0...dh1ElementsCount3) {
                        if (!dh1.all[var327].out) {
                            var336 = dh1.all[var327];
                            dh1.all[var327].item;
                            rseed4 = this.rseed;
                            var351 = (rseed4.seed * 16807.0) % 2147483647.0;
                            rseed4.seed = var351;
                            var336.score += ((Std.int(var351) & 1073741823) : Int) % 10007 / 10007.0;
                        }
                    }
                    pt = dh1.getBest();
                    room.loots.push(RoomLoot.LegendaryAltar(item, pt.x, pt.pf.walkY));
                    altarPlaced = true;
                    if (pr.Game.ME != null) {
                        pr.Game.ME.data.legendaryAltarBonus = -999.0;
                    }
                } else {
                    dhElementsCount5 = dh.elementsCount;
                    for (var377 in 0...dhElementsCount5) {
                        if (!dh.all[var377].out) {
                            if (dh.all[var377].item == room) {
                                dh.all[var377].out = true;
                            }
                        }
                    }
                }
            }
        } else {
            if (pr.Game.ME != null) {
                data2 = pr.Game.ME.data;
                data2.legendaryAltarBonus += 1.0;
            }
        }
        if (pr.Game.ME == null) {
            var406 = 0.0;
        } else {
            var406 = pr.Game.ME.data.legendaryMobBonus;
        }
        bonus = var406 * 0.02;
        chance = 0.01 + bonus;
        var rseed5: Rand = this.rseed;
        var var417: Float = (rseed5.seed * 16807.0) % 2147483647.0;
        rseed5.seed = var417;
        if (((Std.int(var417) & 1073741823) : Int) % 10007 / 10007.0 < chance) {
            var legendMobs: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
            for (var58 in this.mobs) {
                if (var58.m.loots.length == 0 && !var58.m.boss && !var58.m.inEgg && !var58.m.inStone) {
                    legendMobs.push(var58);
                }
            }
            if (legendMobs.length > 0) {
                mob = this.rseed.arraySplice((cast legendMobs : Array<Dynamic>));
                if (mob.m.elite) {
                    var451 = 2;
                } else {
                    var451 = 0;
                }
                item = this.createLegendaryItem(var451);
                mob.m.loots.push(LootType.InvItem(item));
                if (pr.Game.ME != null) {
                    pr.Game.ME.data.legendaryMobBonus = -1.0;
                }
            }
        } else {
            if (pr.Game.ME != null) {
                data3 = pr.Game.ME.data;
                data3.legendaryMobBonus += 1.0;
            }
        }
        if (this.lFlags & 1 << 4 == 0) {
            this.addLegendaryGems();
        }
    }

    public function _addToShop(shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, item: tool.InventItem, cat: String, oldCat: Null<Int>): Void {
        if (item != null) {
            shopItems.push({ i: item, p: 0, cat: cat, oldCat: oldCat });
        }
    }

    public function makeGearShop(pool: tool.ItemPool, hasCats: Bool, rerolls: Int, shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, itemGroups: Array<Int>): Void {
        var var48: CustomGameData;
        var itemCounts: Int;
        var var66: CustomGameData;
        var t: String;
        var r: Int;
        var var16: Int;
        var i: Int;
        var var69: Int;
        var var22: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>;
        var item: tool.InventItem;
        var t1: String;
        var var74: Int;
        var var77: Int;
        var var81: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>;
        var t2: String;
        var var94: Int;
        var var97: Int;
        var var101: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>;
        var var18: Int;
        var var121: Int;
        var t3: String;
        var t4: String;
        var var125: Int;
        var var128: Int;
        var t5: String;
        var t6: String;
        var t7: String;
        var t8: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                var48 = pr.Game.ME.data.cgData;
            } else {
                var48 = null;
            }
            if (!var48.chargedObjectDisabled) {
                itemCounts = (rerolls + 1) * Std.int(cast 3);
                if (hasCats) {
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                            var66 = pr.Game.ME.data.cgData;
                        } else {
                            var66 = null;
                        }
                        if (!var66.oldShopCategories) {
                            t = "Brutality";
                            r = 0;
                            var16 = rerolls + 1;
                            while (r < var16) {
                                r++;
                                i = 0;
                                var69 = Std.int(cast 3);
                                while (i < var69) {
                                    i++;
                                    if (itemGroups != null) {
                                        var22 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                                        for (var28 in shopItems) {
                                            if (var28.cat == t) {
                                                var22.push(var28);
                                            }
                                        }
                                        item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, var22, t);
                                    } else {
                                        item = pool.drawCond((__anon_32450).bind(t, _));
                                    }
                                    this._addToShop(shopItems, item, t, null);
                                }
                            }
                            t1 = "Tactic";
                            r = 0;
                            var74 = rerolls + 1;
                            while (r < var74) {
                                r++;
                                i = 0;
                                var77 = Std.int(cast 3);
                                while (i < var77) {
                                    i++;
                                    if (itemGroups != null) {
                                        var81 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                                        for (var86 in shopItems) {
                                            if (var86.cat == t1) {
                                                var81.push(var86);
                                            }
                                        }
                                        item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, var81, t1);
                                    } else {
                                        item = pool.drawCond((__anon_32451).bind(t1, _));
                                    }
                                    this._addToShop(shopItems, item, t1, null);
                                }
                            }
                            t2 = "Survival";
                            r = 0;
                            var94 = rerolls + 1;
                            while (r < var94) {
                                r++;
                                i = 0;
                                var97 = Std.int(cast 3);
                                while (i < var97) {
                                    i++;
                                    if (itemGroups != null) {
                                        var101 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                                        for (var106 in shopItems) {
                                            if (var106.cat == t2) {
                                                var101.push(var106);
                                            }
                                        }
                                        item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, var101, t2);
                                    } else {
                                        item = pool.drawCond((__anon_32452).bind(t2, _));
                                    }
                                    this._addToShop(shopItems, item, t2, null);
                                }
                            }
                        } else {
                            for (group in itemGroups) {
                                r = 0;
                                var18 = rerolls + 1;
                                while (r < var18) {
                                    r++;
                                    i = 0;
                                    var121 = Std.int(cast 3);
                                    while (i < var121) {
                                        i++;
                                        item = pool.drawCond((i) -> i.isGroup(group));
                                        this._addToShop(shopItems, item, null, group);
                                    }
                                }
                            }
                        }
                    } else {
                        t = "Brutality";
                        r = 0;
                        var16 = rerolls + 1;
                        while (r < var16) {
                            r++;
                            i = 0;
                            var69 = Std.int(cast 3);
                            while (i < var69) {
                                i++;
                                if (itemGroups != null) {
                                    var22 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                                    for (var28 in shopItems) {
                                        if (var28.cat == t) {
                                            var22.push(var28);
                                        }
                                    }
                                    item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, var22, t);
                                } else {
                                    item = pool.drawCond((__anon_32450).bind(t, _));
                                }
                                this._addToShop(shopItems, item, t, null);
                            }
                        }
                        t3 = "Tactic";
                        r = 0;
                        var74 = rerolls + 1;
                        while (r < var74) {
                            r++;
                            i = 0;
                            var77 = Std.int(cast 3);
                            while (i < var77) {
                                i++;
                                if (itemGroups != null) {
                                    var81 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                                    for (var86 in shopItems) {
                                        if (var86.cat == t3) {
                                            var81.push(var86);
                                        }
                                    }
                                    item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, var81, t3);
                                } else {
                                    item = pool.drawCond((__anon_32451).bind(t3, _));
                                }
                                this._addToShop(shopItems, item, t3, null);
                            }
                        }
                        t4 = "Survival";
                        r = 0;
                        var94 = rerolls + 1;
                        while (r < var94) {
                            r++;
                            i = 0;
                            var97 = Std.int(cast 3);
                            while (i < var97) {
                                i++;
                                if (itemGroups != null) {
                                    var101 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                                    for (var106 in shopItems) {
                                        if (var106.cat == t4) {
                                            var101.push(var106);
                                        }
                                    }
                                    item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, var101, t4);
                                } else {
                                    item = pool.drawCond((__anon_32452).bind(t4, _));
                                }
                                this._addToShop(shopItems, item, t4, null);
                            }
                        }
                    }
                } else {
                    r = 0;
                    var125 = rerolls + 1;
                    while (r < var125) {
                        r++;
                        i = 0;
                        var128 = Std.int(cast 3);
                        while (i < var128) {
                            i++;
                            if (itemGroups != null) {
                                item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, shopItems, null);
                            } else {
                                item = pool.draw();
                            }
                            this._addToShop(shopItems, item, null, null);
                        }
                    }
                }
                if (shopItems.length < rerolls * Std.int(cast 3) * (hasCats ? 3 : 1)) {
                }
            }
        } else {
            itemCounts = (rerolls + 1) * Std.int(cast 3);
            if (hasCats) {
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                        var66 = pr.Game.ME.data.cgData;
                    } else {
                        var66 = null;
                    }
                    if (!var66.oldShopCategories) {
                        t = "Brutality";
                        r = 0;
                        var16 = rerolls + 1;
                        while (r < var16) {
                            r++;
                            i = 0;
                            var69 = Std.int(cast 3);
                            while (i < var69) {
                                i++;
                                if (itemGroups != null) {
                                    var22 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                                    for (var28 in shopItems) {
                                        if (var28.cat == t) {
                                            var22.push(var28);
                                        }
                                    }
                                    item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, var22, t);
                                } else {
                                    item = pool.drawCond((__anon_32450).bind(t, _));
                                }
                                this._addToShop(shopItems, item, t, null);
                            }
                        }
                        t5 = "Tactic";
                        r = 0;
                        var74 = rerolls + 1;
                        while (r < var74) {
                            r++;
                            i = 0;
                            var77 = Std.int(cast 3);
                            while (i < var77) {
                                i++;
                                if (itemGroups != null) {
                                    var81 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                                    for (var86 in shopItems) {
                                        if (var86.cat == t5) {
                                            var81.push(var86);
                                        }
                                    }
                                    item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, var81, t5);
                                } else {
                                    item = pool.drawCond((__anon_32451).bind(t5, _));
                                }
                                this._addToShop(shopItems, item, t5, null);
                            }
                        }
                        t6 = "Survival";
                        r = 0;
                        var94 = rerolls + 1;
                        while (r < var94) {
                            r++;
                            i = 0;
                            var97 = Std.int(cast 3);
                            while (i < var97) {
                                i++;
                                if (itemGroups != null) {
                                    var101 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                                    for (var106 in shopItems) {
                                        if (var106.cat == t6) {
                                            var101.push(var106);
                                        }
                                    }
                                    item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, var101, t6);
                                } else {
                                    item = pool.drawCond((__anon_32452).bind(t6, _));
                                }
                                this._addToShop(shopItems, item, t6, null);
                            }
                        }
                    } else {
                        for (group in itemGroups) {
                            r = 0;
                            var18 = rerolls + 1;
                            while (r < var18) {
                                r++;
                                i = 0;
                                var121 = Std.int(cast 3);
                                while (i < var121) {
                                    i++;
                                    item = pool.drawCond((i) -> i.isGroup(group));
                                    this._addToShop(shopItems, item, null, group);
                                }
                            }
                        }
                    }
                } else {
                    t = "Brutality";
                    r = 0;
                    var16 = rerolls + 1;
                    while (r < var16) {
                        r++;
                        i = 0;
                        var69 = Std.int(cast 3);
                        while (i < var69) {
                            i++;
                            if (itemGroups != null) {
                                var22 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                                for (var28 in shopItems) {
                                    if (var28.cat == t) {
                                        var22.push(var28);
                                    }
                                }
                                item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, var22, t);
                            } else {
                                item = pool.drawCond(function(i: tool.InventItem): Bool {
        var var8: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var11: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var var12: Bool;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam101):
                    var8 = enumParam101;
                case Active(enumParam102):
                    var8 = enumParam102;
                case Talisman(enumParam103):
                    var8 = enumParam103;
                case BagItem(enumParam104):
                    var8 = enumParam104;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam105):
                    var8 = enumParam105;
                case PreciousLoot(enumParam106):
                    var8 = enumParam106;
                case Meta(enumParam107):
                    var8 = enumParam107;
                case Perk(enumParam108):
                    var8 = enumParam108;
                case Skin(enumParam109):
                    var8 = enumParam109;
                case Head(enumParam110):
                    var8 = enumParam110;
                case Aspect(enumParam111):
                    var8 = enumParam111;
                case BossRushStatueUnlock(enumParam112):
                    var8 = enumParam112;
            }
            i._itemData = dataItem.byId.get(var8);
        }
        var tier12: String = i._itemData.tier1;
        var var28: String = t;
        if (tier12 != t) {
            if (i._itemData == null) {
                dataItem2 = Data.item;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(enumParam113):
                        var28 = enumParam113;
                    case Active(enumParam114):
                        var28 = enumParam114;
                    case Talisman(enumParam115):
                        var28 = enumParam115;
                    case BagItem(enumParam116):
                        var28 = enumParam116;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam117):
                        var28 = enumParam117;
                    case PreciousLoot(enumParam118):
                        var28 = enumParam118;
                    case Meta(enumParam119):
                        var28 = enumParam119;
                    case Perk(enumParam120):
                        var28 = enumParam120;
                    case Skin(enumParam121):
                        var28 = enumParam121;
                    case Head(enumParam122):
                        var28 = enumParam122;
                    case Aspect(enumParam123):
                        var28 = enumParam123;
                    case BossRushStatueUnlock(enumParam124):
                        var28 = enumParam124;
                }
                i._itemData = dataItem2.byId.get(var28);
            }
            var tier22: String = i._itemData.tier2;
            var28 = t;
            var11 = tier22 == t;
        } else {
            var11 = true;
        }
        if (!var11) {
            if (i._itemData == null) {
                dataItem3 = Data.item;
                iKind3 = i.kind;
                switch (iKind3) {
                    case Weapon(enumParam125):
                        var28 = enumParam125;
                    case Active(enumParam126):
                        var28 = enumParam126;
                    case Talisman(enumParam127):
                        var28 = enumParam127;
                    case BagItem(enumParam128):
                        var28 = enumParam128;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam129):
                        var28 = enumParam129;
                    case PreciousLoot(enumParam130):
                        var28 = enumParam130;
                    case Meta(enumParam131):
                        var28 = enumParam131;
                    case Perk(enumParam132):
                        var28 = enumParam132;
                    case Skin(enumParam133):
                        var28 = enumParam133;
                    case Head(enumParam134):
                        var28 = enumParam134;
                    case Aspect(enumParam135):
                        var28 = enumParam135;
                    case BossRushStatueUnlock(enumParam136):
                        var28 = enumParam136;
                }
                i._itemData = dataItem3.byId.get(var28);
            }
        } else {
            return true;
        }
        if (i._itemData.tier1 == null) {
            if (i._itemData == null) {
                dataItem4 = Data.item;
                iKind4 = i.kind;
                switch (iKind4) {
                    case Weapon(enumParam137):
                        var28 = enumParam137;
                    case Active(enumParam138):
                        var28 = enumParam138;
                    case Talisman(enumParam139):
                        var28 = enumParam139;
                    case BagItem(enumParam140):
                        var28 = enumParam140;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam141):
                        var28 = enumParam141;
                    case PreciousLoot(enumParam142):
                        var28 = enumParam142;
                    case Meta(enumParam143):
                        var28 = enumParam143;
                    case Perk(enumParam144):
                        var28 = enumParam144;
                    case Skin(enumParam145):
                        var28 = enumParam145;
                    case Head(enumParam146):
                        var28 = enumParam146;
                    case Aspect(enumParam147):
                        var28 = enumParam147;
                    case BossRushStatueUnlock(enumParam148):
                        var28 = enumParam148;
                }
                i._itemData = dataItem4.byId.get(var28);
            }
            var12 = i._itemData.tier2 != null;
        } else {
            var12 = true;
        }
        return !var12;
    });
                            }
                            this._addToShop(shopItems, item, t, null);
                        }
                    }
                    t7 = "Tactic";
                    r = 0;
                    var74 = rerolls + 1;
                    while (r < var74) {
                        r++;
                        i = 0;
                        var77 = Std.int(cast 3);
                        while (i < var77) {
                            i++;
                            if (itemGroups != null) {
                                var81 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                                for (var86 in shopItems) {
                                    if (var86.cat == t7) {
                                        var81.push(var86);
                                    }
                                }
                                item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, var81, t7);
                            } else {
                                item = pool.drawCond((__anon_32451).bind(t7, _));
                            }
                            this._addToShop(shopItems, item, t7, null);
                        }
                    }
                    t8 = "Survival";
                    r = 0;
                    var94 = rerolls + 1;
                    while (r < var94) {
                        r++;
                        i = 0;
                        var97 = Std.int(cast 3);
                        while (i < var97) {
                            i++;
                            if (itemGroups != null) {
                                var101 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                                for (var106 in shopItems) {
                                    if (var106.cat == t8) {
                                        var101.push(var106);
                                    }
                                }
                                item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, var101, t8);
                            } else {
                                item = pool.drawCond((__anon_32452).bind(t8, _));
                            }
                            this._addToShop(shopItems, item, t8, null);
                        }
                    }
                }
            } else {
                r = 0;
                var125 = rerolls + 1;
                while (r < var125) {
                    r++;
                    i = 0;
                    var128 = Std.int(cast 3);
                    while (i < var128) {
                        i++;
                        if (itemGroups != null) {
                            item = this.getRandomItemFromGroups(pool, itemGroups, itemCounts, shopItems, null);
                        } else {
                            item = pool.draw();
                        }
                        this._addToShop(shopItems, item, null, null);
                    }
                }
            }
            if (shopItems.length < rerolls * Std.int(cast 3) * (hasCats ? 3 : 1)) {
            }
        }
    }

    public function getRandomItemFromGroups(pool: tool.ItemPool, groups: Array<Int>, maxItemsCount: Int, drawnItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, tier: String): tool.InventItem {
        var var19: (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool);
        var var20: ((tool.InventItem) -> Bool);
        var var43: Float;
        var var24: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>;
        var length2: Int;
        var weight: Float;
        var var36: Null<Int>;
        var var332: Float;
        var var331: Float;
        var var62: ((tool.InventItem) -> Bool);
        var var65: ((tool.InventItem) -> Bool);
        var rlist: RandList = new RandList(this.rseed.random, cast null);
        var getCond: ((Int) -> (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool)) = (__anon_32454).bind(__ClosureCtx_18106.Ctx(tier, this), _);
        var getProportion: ((tool.ItemPool, Int) -> Float) = (pool, group) -> pool.countCond((i) -> i.isGroup(group)) / pool.all.length;
        for (group in groups) {
            var19 = getCond(group);
            var20 = var19;
            if (pool.countCond(var20) > 0) {
                var43 = maxItemsCount * getProportion(pool, group);
                var24 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
                for (var29 in drawnItems) {
                    if (var29.i.isGroup(group)) {
                        var24.push(var29);
                    }
                }
                length2 = var24.length;
                weight = (var43 - var24.length) * 10.0;
                var36 = group;
                if (weight > 0.0) {
                    weight += 0.5;
                    var332 = weight;
                } else {
                    if (weight < 0.0) {
                        weight -= 0.5;
                        var331 = weight;
                    } else {
                        var331 = 0.0;
                    }
                    var332 = var331;
                }
                rlist.add(var36, Std.int(var332));
            }
        }
        if (rlist.drawList.length <= 0) {
            return null;
        }
        var cond: (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool) = getCond(cast(rlist.draw(null), Int));
        var i: tool.InventItem = null;
        while (i == null) {
            var62 = cond;
            if (pool.countCond(var62) <= 0) {
                break;
            }
            var65 = cond;
            i = pool.drawCond(var65);
        }
        return i;
    }

    public function makeKitchenShop(shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>): Void {
        var var29: CustomGameData;
        var i: Int;
        var var45: Int;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                var29 = pr.Game.ME.data.cgData;
            } else {
                var29 = null;
            }
            if (!var29.chargedObjectDisabled) {
                this._addToShop(shopItems, tool.InventItem.fromItem("FlaskRefill", null), null, null);
                if (this.user != null && this.user.br_hasInfection()) {
                    this._addToShop(shopItems, tool.InventItem.fromItem("InfectionRemedy", null), null, null);
                }
                this._addToShop(shopItems, this.pickHealing(0, 1, false), null, null);
                i = 0;
                var45 = Std.int(cast 3) - shopItems.length;
                while (i < var45) {
                    i++;
                    this._addToShop(shopItems, this.pickHealing(1, 0, false), null, null);
                }
            }
        } else {
            this._addToShop(shopItems, tool.InventItem.fromItem("FlaskRefill", null), null, null);
            if (this.user != null && this.user.br_hasInfection()) {
                this._addToShop(shopItems, tool.InventItem.fromItem("InfectionRemedy", null), null, null);
            }
            this._addToShop(shopItems, this.pickHealing(0, 1, false), null, null);
            i = 0;
            var45 = Std.int(cast 3) - shopItems.length;
            while (i < var45) {
                i++;
                this._addToShop(shopItems, this.pickHealing(1, 0, false), null, null);
            }
        }
    }

    public function finalizeShop(type: MerchantType, mItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, room: Room, isMimic: Bool = false): Void {
        var var38: Null<Int>;
        var var44: Int;
        var item: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
        var var47: Dynamic;
        if (mItems.length > 0) {
            var var36: Int = Std.int(cast 2);
            if (room.genData.itemLevelBonus != null) {
                var38 = room.genData.itemLevelBonus;
            } else {
                var38 = 0;
            }
            var iLevelBonus: Int = var36 + cast(var38, Int);
            var goldImpactRatio: Float = 1.0 / mItems.length;
            Lib.shuffleArray((cast mItems : Array<Dynamic>), this.rseed.random);
            var i: Int = mItems.length - 1;
            while (i >= 0) {
                var44 = i;
                i--;
                item = mItems[var44];
                if (item != null && item.i != null) {
                    this.finalizeItem(item.i, iLevelBonus, room, ["shop"]);
                    item.p = item.i.getDefaultPriceWithAffixes();
                } else {
                    var47 = "Null item in shop " + Std.string(room);
                    level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string(var47), c: 16711680 });
                    if (null == null) {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                    }
                    mItems.splice(i, 1);
                }
            }
        } else {
            var var99: Dynamic = "Empty shop " + Std.string(type);
            level.LootGen.LAST_LOG.push(cast { icon: null, str: " >>> ERROR: " + Std.string(var99), c: 16711680 });
            if (null == null) {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push(cast { icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push(cast { icon: null, str: " ", c: 16777215 });
            }
        }
        var merchantData: MerchantData = new MerchantData(type, mItems, room.rType == "ShopMimic" || isMimic);
        room.merchant = merchantData;
        this.shops.push(cast { r: room, m: merchantData });
    }

    public static function __anon_32419(cond: __ClosureCtx_18028, checkCustom: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }): Bool {
        var var24: CustomGameData;
        if (checkCustom.droppable) {
            if ((switch (cond) { case __ClosureCtx_18028.Ctx(_, __param, _): __param; }) && pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    var24 = pr.Game.ME.data.cgData;
                } else {
                    var24 = null;
                }
                if (!var24.itemIsLocked(checkCustom.id)) {
                    if ((switch (cond) { case __ClosureCtx_18028.Ctx(_, _, __param): __param; }).user != null) {
                        if (!(switch (cond) { case __ClosureCtx_18028.Ctx(_, _, __param): __param; }).user.itemMeta.hasUnlockedItem(checkCustom.id)) {
                            if ((switch (cond) { case __ClosureCtx_18028.Ctx(_, _, __param): __param; }).dropInScore(checkCustom)) {
                                return (switch (cond) { case __ClosureCtx_18028.Ctx(__param, _, _): __param; })(checkCustom);
                            }
                        } else {
                            return (switch (cond) { case __ClosureCtx_18028.Ctx(__param, _, _): __param; })(checkCustom);
                        }
                    } else {
                        return (switch (cond) { case __ClosureCtx_18028.Ctx(__param, _, _): __param; })(checkCustom);
                    }
                }
            } else {
                if ((switch (cond) { case __ClosureCtx_18028.Ctx(_, _, __param): __param; }).user != null) {
                    if (!(switch (cond) { case __ClosureCtx_18028.Ctx(_, _, __param): __param; }).user.itemMeta.hasUnlockedItem(checkCustom.id)) {
                        if ((switch (cond) { case __ClosureCtx_18028.Ctx(_, _, __param): __param; }).dropInScore(checkCustom)) {
                            return (switch (cond) { case __ClosureCtx_18028.Ctx(__param, _, _): __param; })(checkCustom);
                        }
                    } else {
                        return (switch (cond) { case __ClosureCtx_18028.Ctx(__param, _, _): __param; })(checkCustom);
                    }
                } else {
                    return (switch (cond) { case __ClosureCtx_18028.Ctx(__param, _, _): __param; })(checkCustom);
                }
            }
        }
        return false;
    }

    public static function __anon_32420(tier: String, var1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }): Bool {
        return var1.tier1 == tier || var1.tier2 == tier;
    }

    public static function __anon_32421(tier: String, var1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }): Bool {
        return var1.tier1 == tier || var1.tier2 == tier;
    }

    public static function __anon_32422(tier: String, var1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }): Bool {
        return var1.tier1 == tier || var1.tier2 == tier;
    }

    public static function __anon_32423(groups: Array<Int>, var1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }): Bool {
        return groups.indexOf(var1.group, null) > -1;
    }

    public static function __anon_32424(groups: Array<Int>, var1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }): Bool {
        return groups.indexOf(var1.group, null) > -1;
    }

    public static function __anon_32426(map: __ClosureCtx_18033, cx: Int, spot: Int): Bool {
        var var19: Int;
        var var12: Int = (switch (map) { case __ClosureCtx_18033.Ctx(_, __param): __param; }) + spot * (switch (map) { case __ClosureCtx_18033.Ctx(__param, _): __param; }).wid;
        var fastSpots2: Array<Dynamic> = (switch (map) { case __ClosureCtx_18033.Ctx(__param, _): __param; }).fastSpots;
        if (var12 >= fastSpots2.length) {
            return false;
        }
        var var10: SpotFlags = (switch (map) { case __ClosureCtx_18033.Ctx(__param, _): __param; }).fastSpots[var12];
        if (var10 != null) {
            if (cx > 31) {
                var19 = var10.high;
            } else {
                var19 = var10.low;
            }
        } else {
            return false;
        }
        return var19 & 1 << cx != 0;
    }

    public static function __anon_32427(item: tool.InventItem): Bool {
        var var4: String = "";
        var itemKind: tool.InventItemKind = item.kind;
        switch (itemKind) {
            case Weapon(enumParam22):
                var4 = enumParam22;
            case Active(enumParam23):
                var4 = enumParam23;
            case Talisman(enumParam24):
                var4 = enumParam24;
            case BagItem(enumParam25):
                var4 = enumParam25;
            case __D_Passive:
                var4 = null;
            case Consumable(enumParam26):
                var4 = enumParam26;
            case PreciousLoot(enumParam27):
                var4 = enumParam27;
            case Meta(enumParam28):
                var4 = enumParam28;
            case Perk(enumParam29):
                var4 = enumParam29;
            case Skin(enumParam30):
                var4 = enumParam30;
            case Head(enumParam31):
                var4 = enumParam31;
            case Aspect(enumParam32):
                var4 = enumParam32;
            case BossRushStatueUnlock(enumParam33):
                var4 = enumParam33;
        }
        return !pr.Game.ME.bossRush.isItemDisabled(var4);
    }

    public static function __anon_32434(big: Bool): tool.InventItem {
        var food: tool.InventItem;
        if (big) {
            food = tool.InventItem.fromItem(level.LootGen.getLargeHealingKind(), 1);
        } else {
            food = tool.InventItem.fromItem(level.LootGen.getSmallHealingKind(), 1);
        }
        food.addAffix("InfectedFood", true);
        return food;
    }

    public static function __anon_32435(arg0: __ClosureCtx_18048): Void {
        var draw2: tool.InventItem = (switch (arg0) { case __ClosureCtx_18048.Ctx(__param, _): __param; }).weaponPool.draw();
        (switch (arg0) { case __ClosureCtx_18048.Ctx(_, __param): __param; }).push(draw2);
        var draw3: tool.InventItem = (switch (arg0) { case __ClosureCtx_18048.Ctx(__param, _): __param; }).weaponPool.draw();
        (switch (arg0) { case __ClosureCtx_18048.Ctx(_, __param): __param; }).push(draw3);
    }

    public static function __anon_32436(arg0: __ClosureCtx_18048): Void {
        var draw2: tool.InventItem = (switch (arg0) { case __ClosureCtx_18048.Ctx(__param, _): __param; }).activePool.draw();
        (switch (arg0) { case __ClosureCtx_18048.Ctx(_, __param): __param; }).push(draw2);
        var draw3: tool.InventItem = (switch (arg0) { case __ClosureCtx_18048.Ctx(__param, _): __param; }).activePool.draw();
        (switch (arg0) { case __ClosureCtx_18048.Ctx(_, __param): __param; }).push(draw3);
    }

    public static function __anon_32437(spot: { var pf: Platform; var pt: tool.CPoint; }): Bool {
        if (spot.pf != null && spot.pf.lMap != null) {
            var room: Room = spot.pf.lMap.getRoomAt(spot.pt.cx, spot.pt.cy);
            if (room != null) {
                return !room.isInZBranch();
            }
            return false;
        }
        return false;
    }

    public static function __anon_32439(lootRooms: __ClosureCtx_18053): Bool {
        var item2: Room;
        var var70: Bool;
        var var94: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var calcDistanceCond2: Int;
        var item3: Room;
        var var123: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var var24: Null<Int>;
        var var149: tool.DecisionHelper.DecisionElement;
        var var175: tool.DecisionHelper.DecisionElement;
        var rseed2: Rand;
        var var190: Float;
        var kind2: tool.InventItemKind;
        var var35: h2d.Tile = cast null;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast (switch (lootRooms) { case __ClosureCtx_18053.Ctx(__param, _, _, _, _): __param; }) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var7 in 0...dhElementsCount) {
            if (!dh.all[var7].out && !(switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, _, _, __param, _): __param; })(dh.all[var7].item)) {
                dh.all[var7].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var55 in 0...dhElementsCount2) {
            if (!dh.all[var55].out) {
                item2 = dh.all[var55].item;
                var70 = item2.spawnDistance <= 2 || item2.isInZBranch();
            } else {
                var70 = false;
            }
            if (var70) {
                dh.all[var55].out = true;
            }
        }
        var var77: Int = 0;
        while (true) {
            var length2: Int = (switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, _, __param, _, _): __param; }).length;
            if (var77 >= length2) {
                break;
            }
            var sr: Room = (switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, _, __param, _, _): __param; })[var77];
            var77++;
            var dhElementsCount3: Int = dh.elementsCount;
            for (var86 in 0...dhElementsCount3) {
                if (!dh.all[var86].out) {
                    var94 = dh.all[var86];
                    score2 = var94.score;
                    calcDistanceCond2 = (dh.all[var86].item : Room).calcDistanceCond((var1) -> var1 == sr);
                    var94.score = score2 + (calcDistanceCond2 <= 1 ? -10.0 : (calcDistanceCond2 > 2 ? 3.0 : 0.0));
                }
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var107 in 0...dhElementsCount4) {
            if (!dh.all[var107].out) {
                item3 = dh.all[var107].item;
                var123 = dh.all[var107];
                score3 = var123.score;
                if ((switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, __param, _, _, _): __param; }).occupiedRooms.exists(item3)) {
                    var24 = (switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, __param, _, _, _): __param; }).occupiedRooms.get(item3);
                } else {
                    var24 = 0;
                }
                var123.score = score3 + -cast(var24, Int) * 10;
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var140 in 0...dhElementsCount5) {
            if (!dh.all[var140].out) {
                var149 = dh.all[var140];
                var149.score += ((dh.all[var140].item : Room).spawnDistance <= 4 ? -5.0 : 0.0);
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var166 in 0...dhElementsCount6) {
            if (!dh.all[var166].out) {
                var175 = dh.all[var166];
                dh.all[var166].item;
                rseed2 = (switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, __param, _, _, _): __param; }).rseed;
                var190 = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var190;
                var175.score += ((Std.int(var190) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        var r: Room = dh.getBest();
        if (r == null) {
            var var202: Null<Int> = 16711680;
            if (var202 == null) {
                var202 = 16777215;
            }
            var var204: Array<Dynamic> = level.LootGen.LAST_LOG;
            if (null != null) {
                kind2 = null.kind;
                switch (kind2) {
                    case Weapon(enumParam248):
                        var35 = Assets.getItem(enumParam248);
                    case Active(enumParam249):
                        var35 = Assets.getItem(enumParam249);
                    case Talisman(enumParam250):
                        var35 = Assets.getItem(enumParam250);
                    case BagItem(enumParam251):
                        var35 = Assets.getItem(enumParam251);
                    case __D_Passive:
                        var35 = null;
                    case Consumable(enumParam252):
                        var35 = Assets.getItem(enumParam252);
                    case PreciousLoot(enumParam253):
                        var35 = Assets.getItem(enumParam253);
                    case Meta(enumParam254):
                        var35 = Assets.getItem(enumParam254);
                    case Perk(enumParam255):
                        var35 = Assets.getItem(enumParam255);
                    case Skin(enumParam256):
                        var35 = Assets.getItem(enumParam256);
                    case Head(enumParam257):
                        var35 = Assets.getItem(enumParam257);
                    case Aspect(enumParam258):
                        var35 = Assets.getItem(enumParam258);
                    case BossRushStatueUnlock(enumParam259):
                        var35 = Assets.getItem(enumParam259);
                }
            } else {
                var35 = null;
            }
            var204.push({ icon: var35, str: "No valid room for upgrade", c: cast(var202, Int) });
            return false;
        }
        if ((switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, __param, _, _, _): __param; }).addFreeItemIn(r, (switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, _, _, _, __param): __param; }))) {
            (switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, _, __param, _, _): __param; }).push(r);
            (switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, __param, _, _, _): __param; }).finalizeItem((switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, _, _, _, __param): __param; }), null, false, r, null);
            return true;
        }
        return false;
    }

    public static function __anon_32441(arg0: __ClosureCtx_18056): Bool {
        var var7: String = "";
        var var23: h2d.Tile = cast null;
        var kind2: tool.InventItemKind = (switch (arg0) { case __ClosureCtx_18056.Ctx(_, _, _, _, __param): __param; }).kind;
        switch (kind2) {
            case Weapon(enumParam101):
                var7 = enumParam101;
            case Active(enumParam102):
                var7 = enumParam102;
            case Talisman(enumParam103):
                var7 = enumParam103;
            case BagItem(enumParam104):
                var7 = enumParam104;
            case __D_Passive:
                var7 = null;
            case Consumable(enumParam105):
                var7 = enumParam105;
            case PreciousLoot(enumParam106):
                var7 = enumParam106;
            case Meta(enumParam107):
                var7 = enumParam107;
            case Perk(enumParam108):
                var7 = enumParam108;
            case Skin(enumParam109):
                var7 = enumParam109;
            case Head(enumParam110):
                var7 = enumParam110;
            case Aspect(enumParam111):
                var7 = enumParam111;
            case BossRushStatueUnlock(enumParam112):
                var7 = enumParam112;
        }
        if (var7 == "QuarterUp") {
            return false;
        }
        var m: { var m: Mob; var r: Room; } = (switch (arg0) { case __ClosureCtx_18056.Ctx(__param, _, _, _, _): __param; }).rseed.arraySplice((cast (switch (arg0) { case __ClosureCtx_18056.Ctx(_, _, __param, _, _): __param; }) : Array<Dynamic>));
        m.m.loots.push(LootType.InvItem((switch (arg0) { case __ClosureCtx_18056.Ctx(_, _, _, _, __param): __param; })));
        (switch (arg0) { case __ClosureCtx_18056.Ctx(_, __param, _, _, _): __param; }).push(m.r);
        var var61: Dynamic = 'Added scroll ${Std.string((switch (arg0) { case __ClosureCtx_18056.Ctx(_, _, _, _, __param): __param; }))} on mob ${Std.string(m.m)} in ${Std.string(m.r)}';
        var var20: Null<Int> = 16755370;
        if (var20 == null) {
            var20 = 16777215;
        }
        var var64: Array<Dynamic> = level.LootGen.LAST_LOG;
        if ((switch (arg0) { case __ClosureCtx_18056.Ctx(_, _, _, _, __param): __param; }) != null) {
            var kind3: tool.InventItemKind = (switch (arg0) { case __ClosureCtx_18056.Ctx(_, _, _, _, __param): __param; }).kind;
            switch (kind3) {
                case Weapon(enumParam113):
                    var23 = Assets.getItem(enumParam113);
                case Active(enumParam114):
                    var23 = Assets.getItem(enumParam114);
                case Talisman(enumParam115):
                    var23 = Assets.getItem(enumParam115);
                case BagItem(enumParam116):
                    var23 = Assets.getItem(enumParam116);
                case __D_Passive:
                    var23 = null;
                case Consumable(enumParam117):
                    var23 = Assets.getItem(enumParam117);
                case PreciousLoot(enumParam118):
                    var23 = Assets.getItem(enumParam118);
                case Meta(enumParam119):
                    var23 = Assets.getItem(enumParam119);
                case Perk(enumParam120):
                    var23 = Assets.getItem(enumParam120);
                case Skin(enumParam121):
                    var23 = Assets.getItem(enumParam121);
                case Head(enumParam122):
                    var23 = Assets.getItem(enumParam122);
                case Aspect(enumParam123):
                    var23 = Assets.getItem(enumParam123);
                case BossRushStatueUnlock(enumParam124):
                    var23 = Assets.getItem(enumParam124);
            }
        } else {
            var23 = null;
        }
        var64.push({ icon: var23, str: Std.string(var61), c: cast(var20, Int) });
        var var26: Array<Int> = (switch (arg0) { case __ClosureCtx_18056.Ctx(_, _, _, __param, _): __param; });
        var26[0]++;
        return true;
    }

    public static function __anon_32442(arg0: __ClosureCtx_18058): Bool {
        var iKind: tool.InventItemKind;
        var var14: String = "";
        var lInfosGroup: Int = (switch (arg0) { case __ClosureCtx_18058.Ctx(__param, _): __param; }).lInfos.group;
        if (lInfosGroup != 4) {
            return true;
        }
        for (var9 in (switch (arg0) { case __ClosureCtx_18058.Ctx(__param, _): __param; }).regLoots) {
            iKind = var9.i.kind;
            switch (iKind) {
                case Weapon(enumParam35):
                    var14 = enumParam35;
                case Active(enumParam36):
                    var14 = enumParam36;
                case Talisman(enumParam37):
                    var14 = enumParam37;
                case BagItem(enumParam38):
                    var14 = enumParam38;
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam39):
                    var14 = enumParam39;
                case PreciousLoot(enumParam40):
                    var14 = enumParam40;
                case Meta(enumParam41):
                    var14 = enumParam41;
                case Perk(enumParam42):
                    var14 = enumParam42;
                case Skin(enumParam43):
                    var14 = enumParam43;
                case Head(enumParam44):
                    var14 = enumParam44;
                case Aspect(enumParam45):
                    var14 = enumParam45;
                case BossRushStatueUnlock(enumParam46):
                    var14 = enumParam46;
            }
            if (var14 == (switch (arg0) { case __ClosureCtx_18058.Ctx(_, __param): __param; }).id) {
                return false;
            }
        }
        return true;
    }

    public static function __anon_32450(t: String, i: tool.InventItem): Bool {
        var var8: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var11: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var var12: Bool;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam101):
                    var8 = enumParam101;
                case Active(enumParam102):
                    var8 = enumParam102;
                case Talisman(enumParam103):
                    var8 = enumParam103;
                case BagItem(enumParam104):
                    var8 = enumParam104;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam105):
                    var8 = enumParam105;
                case PreciousLoot(enumParam106):
                    var8 = enumParam106;
                case Meta(enumParam107):
                    var8 = enumParam107;
                case Perk(enumParam108):
                    var8 = enumParam108;
                case Skin(enumParam109):
                    var8 = enumParam109;
                case Head(enumParam110):
                    var8 = enumParam110;
                case Aspect(enumParam111):
                    var8 = enumParam111;
                case BossRushStatueUnlock(enumParam112):
                    var8 = enumParam112;
            }
            i._itemData = dataItem.byId.get(var8);
        }
        var tier12: String = i._itemData.tier1;
        var var28: String = t;
        if (tier12 != t) {
            if (i._itemData == null) {
                dataItem2 = Data.item;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(enumParam113):
                        var28 = enumParam113;
                    case Active(enumParam114):
                        var28 = enumParam114;
                    case Talisman(enumParam115):
                        var28 = enumParam115;
                    case BagItem(enumParam116):
                        var28 = enumParam116;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam117):
                        var28 = enumParam117;
                    case PreciousLoot(enumParam118):
                        var28 = enumParam118;
                    case Meta(enumParam119):
                        var28 = enumParam119;
                    case Perk(enumParam120):
                        var28 = enumParam120;
                    case Skin(enumParam121):
                        var28 = enumParam121;
                    case Head(enumParam122):
                        var28 = enumParam122;
                    case Aspect(enumParam123):
                        var28 = enumParam123;
                    case BossRushStatueUnlock(enumParam124):
                        var28 = enumParam124;
                }
                i._itemData = dataItem2.byId.get(var28);
            }
            var tier22: String = i._itemData.tier2;
            var28 = t;
            var11 = tier22 == t;
        } else {
            var11 = true;
        }
        if (!var11) {
            if (i._itemData == null) {
                dataItem3 = Data.item;
                iKind3 = i.kind;
                switch (iKind3) {
                    case Weapon(enumParam125):
                        var28 = enumParam125;
                    case Active(enumParam126):
                        var28 = enumParam126;
                    case Talisman(enumParam127):
                        var28 = enumParam127;
                    case BagItem(enumParam128):
                        var28 = enumParam128;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam129):
                        var28 = enumParam129;
                    case PreciousLoot(enumParam130):
                        var28 = enumParam130;
                    case Meta(enumParam131):
                        var28 = enumParam131;
                    case Perk(enumParam132):
                        var28 = enumParam132;
                    case Skin(enumParam133):
                        var28 = enumParam133;
                    case Head(enumParam134):
                        var28 = enumParam134;
                    case Aspect(enumParam135):
                        var28 = enumParam135;
                    case BossRushStatueUnlock(enumParam136):
                        var28 = enumParam136;
                }
                i._itemData = dataItem3.byId.get(var28);
            }
        } else {
            return true;
        }
        if (i._itemData.tier1 == null) {
            if (i._itemData == null) {
                dataItem4 = Data.item;
                iKind4 = i.kind;
                switch (iKind4) {
                    case Weapon(enumParam137):
                        var28 = enumParam137;
                    case Active(enumParam138):
                        var28 = enumParam138;
                    case Talisman(enumParam139):
                        var28 = enumParam139;
                    case BagItem(enumParam140):
                        var28 = enumParam140;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam141):
                        var28 = enumParam141;
                    case PreciousLoot(enumParam142):
                        var28 = enumParam142;
                    case Meta(enumParam143):
                        var28 = enumParam143;
                    case Perk(enumParam144):
                        var28 = enumParam144;
                    case Skin(enumParam145):
                        var28 = enumParam145;
                    case Head(enumParam146):
                        var28 = enumParam146;
                    case Aspect(enumParam147):
                        var28 = enumParam147;
                    case BossRushStatueUnlock(enumParam148):
                        var28 = enumParam148;
                }
                i._itemData = dataItem4.byId.get(var28);
            }
            var12 = i._itemData.tier2 != null;
        } else {
            var12 = true;
        }
        return !var12;
    }

    public static function __anon_32451(t: String, i: tool.InventItem): Bool {
        var var8: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var11: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var var12: Bool;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam101):
                    var8 = enumParam101;
                case Active(enumParam102):
                    var8 = enumParam102;
                case Talisman(enumParam103):
                    var8 = enumParam103;
                case BagItem(enumParam104):
                    var8 = enumParam104;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam105):
                    var8 = enumParam105;
                case PreciousLoot(enumParam106):
                    var8 = enumParam106;
                case Meta(enumParam107):
                    var8 = enumParam107;
                case Perk(enumParam108):
                    var8 = enumParam108;
                case Skin(enumParam109):
                    var8 = enumParam109;
                case Head(enumParam110):
                    var8 = enumParam110;
                case Aspect(enumParam111):
                    var8 = enumParam111;
                case BossRushStatueUnlock(enumParam112):
                    var8 = enumParam112;
            }
            i._itemData = dataItem.byId.get(var8);
        }
        var tier12: String = i._itemData.tier1;
        var var28: String = t;
        if (tier12 != t) {
            if (i._itemData == null) {
                dataItem2 = Data.item;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(enumParam113):
                        var28 = enumParam113;
                    case Active(enumParam114):
                        var28 = enumParam114;
                    case Talisman(enumParam115):
                        var28 = enumParam115;
                    case BagItem(enumParam116):
                        var28 = enumParam116;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam117):
                        var28 = enumParam117;
                    case PreciousLoot(enumParam118):
                        var28 = enumParam118;
                    case Meta(enumParam119):
                        var28 = enumParam119;
                    case Perk(enumParam120):
                        var28 = enumParam120;
                    case Skin(enumParam121):
                        var28 = enumParam121;
                    case Head(enumParam122):
                        var28 = enumParam122;
                    case Aspect(enumParam123):
                        var28 = enumParam123;
                    case BossRushStatueUnlock(enumParam124):
                        var28 = enumParam124;
                }
                i._itemData = dataItem2.byId.get(var28);
            }
            var tier22: String = i._itemData.tier2;
            var28 = t;
            var11 = tier22 == t;
        } else {
            var11 = true;
        }
        if (!var11) {
            if (i._itemData == null) {
                dataItem3 = Data.item;
                iKind3 = i.kind;
                switch (iKind3) {
                    case Weapon(enumParam125):
                        var28 = enumParam125;
                    case Active(enumParam126):
                        var28 = enumParam126;
                    case Talisman(enumParam127):
                        var28 = enumParam127;
                    case BagItem(enumParam128):
                        var28 = enumParam128;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam129):
                        var28 = enumParam129;
                    case PreciousLoot(enumParam130):
                        var28 = enumParam130;
                    case Meta(enumParam131):
                        var28 = enumParam131;
                    case Perk(enumParam132):
                        var28 = enumParam132;
                    case Skin(enumParam133):
                        var28 = enumParam133;
                    case Head(enumParam134):
                        var28 = enumParam134;
                    case Aspect(enumParam135):
                        var28 = enumParam135;
                    case BossRushStatueUnlock(enumParam136):
                        var28 = enumParam136;
                }
                i._itemData = dataItem3.byId.get(var28);
            }
        } else {
            return true;
        }
        if (i._itemData.tier1 == null) {
            if (i._itemData == null) {
                dataItem4 = Data.item;
                iKind4 = i.kind;
                switch (iKind4) {
                    case Weapon(enumParam137):
                        var28 = enumParam137;
                    case Active(enumParam138):
                        var28 = enumParam138;
                    case Talisman(enumParam139):
                        var28 = enumParam139;
                    case BagItem(enumParam140):
                        var28 = enumParam140;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam141):
                        var28 = enumParam141;
                    case PreciousLoot(enumParam142):
                        var28 = enumParam142;
                    case Meta(enumParam143):
                        var28 = enumParam143;
                    case Perk(enumParam144):
                        var28 = enumParam144;
                    case Skin(enumParam145):
                        var28 = enumParam145;
                    case Head(enumParam146):
                        var28 = enumParam146;
                    case Aspect(enumParam147):
                        var28 = enumParam147;
                    case BossRushStatueUnlock(enumParam148):
                        var28 = enumParam148;
                }
                i._itemData = dataItem4.byId.get(var28);
            }
            var12 = i._itemData.tier2 != null;
        } else {
            var12 = true;
        }
        return !var12;
    }

    public static function __anon_32452(t: String, i: tool.InventItem): Bool {
        var var8: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind2: tool.InventItemKind;
        var var11: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind3: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var var12: Bool;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam101):
                    var8 = enumParam101;
                case Active(enumParam102):
                    var8 = enumParam102;
                case Talisman(enumParam103):
                    var8 = enumParam103;
                case BagItem(enumParam104):
                    var8 = enumParam104;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam105):
                    var8 = enumParam105;
                case PreciousLoot(enumParam106):
                    var8 = enumParam106;
                case Meta(enumParam107):
                    var8 = enumParam107;
                case Perk(enumParam108):
                    var8 = enumParam108;
                case Skin(enumParam109):
                    var8 = enumParam109;
                case Head(enumParam110):
                    var8 = enumParam110;
                case Aspect(enumParam111):
                    var8 = enumParam111;
                case BossRushStatueUnlock(enumParam112):
                    var8 = enumParam112;
            }
            i._itemData = dataItem.byId.get(var8);
        }
        var tier12: String = i._itemData.tier1;
        var var28: String = t;
        if (tier12 != t) {
            if (i._itemData == null) {
                dataItem2 = Data.item;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(enumParam113):
                        var28 = enumParam113;
                    case Active(enumParam114):
                        var28 = enumParam114;
                    case Talisman(enumParam115):
                        var28 = enumParam115;
                    case BagItem(enumParam116):
                        var28 = enumParam116;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam117):
                        var28 = enumParam117;
                    case PreciousLoot(enumParam118):
                        var28 = enumParam118;
                    case Meta(enumParam119):
                        var28 = enumParam119;
                    case Perk(enumParam120):
                        var28 = enumParam120;
                    case Skin(enumParam121):
                        var28 = enumParam121;
                    case Head(enumParam122):
                        var28 = enumParam122;
                    case Aspect(enumParam123):
                        var28 = enumParam123;
                    case BossRushStatueUnlock(enumParam124):
                        var28 = enumParam124;
                }
                i._itemData = dataItem2.byId.get(var28);
            }
            var tier22: String = i._itemData.tier2;
            var28 = t;
            var11 = tier22 == t;
        } else {
            var11 = true;
        }
        if (!var11) {
            if (i._itemData == null) {
                dataItem3 = Data.item;
                iKind3 = i.kind;
                switch (iKind3) {
                    case Weapon(enumParam125):
                        var28 = enumParam125;
                    case Active(enumParam126):
                        var28 = enumParam126;
                    case Talisman(enumParam127):
                        var28 = enumParam127;
                    case BagItem(enumParam128):
                        var28 = enumParam128;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam129):
                        var28 = enumParam129;
                    case PreciousLoot(enumParam130):
                        var28 = enumParam130;
                    case Meta(enumParam131):
                        var28 = enumParam131;
                    case Perk(enumParam132):
                        var28 = enumParam132;
                    case Skin(enumParam133):
                        var28 = enumParam133;
                    case Head(enumParam134):
                        var28 = enumParam134;
                    case Aspect(enumParam135):
                        var28 = enumParam135;
                    case BossRushStatueUnlock(enumParam136):
                        var28 = enumParam136;
                }
                i._itemData = dataItem3.byId.get(var28);
            }
        } else {
            return true;
        }
        if (i._itemData.tier1 == null) {
            if (i._itemData == null) {
                dataItem4 = Data.item;
                iKind4 = i.kind;
                switch (iKind4) {
                    case Weapon(enumParam137):
                        var28 = enumParam137;
                    case Active(enumParam138):
                        var28 = enumParam138;
                    case Talisman(enumParam139):
                        var28 = enumParam139;
                    case BagItem(enumParam140):
                        var28 = enumParam140;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam141):
                        var28 = enumParam141;
                    case PreciousLoot(enumParam142):
                        var28 = enumParam142;
                    case Meta(enumParam143):
                        var28 = enumParam143;
                    case Perk(enumParam144):
                        var28 = enumParam144;
                    case Skin(enumParam145):
                        var28 = enumParam145;
                    case Head(enumParam146):
                        var28 = enumParam146;
                    case Aspect(enumParam147):
                        var28 = enumParam147;
                    case BossRushStatueUnlock(enumParam148):
                        var28 = enumParam148;
                }
                i._itemData = dataItem4.byId.get(var28);
            }
            var12 = i._itemData.tier2 != null;
        } else {
            var12 = true;
        }
        return !var12;
    }

    public static function __anon_32454(selectedGroup: __ClosureCtx_18106, tier: Int): (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool) {
        return (__anon_32455).bind(__ClosureCtx_18103.Ctx((switch (selectedGroup) { case __ClosureCtx_18106.Ctx(__param, _): __param; }), tier, (switch (selectedGroup) { case __ClosureCtx_18106.Ctx(_, __param): __param; })), _);
    }

    public static function __anon_32455(tier: __ClosureCtx_18103, selectedGroup: { var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }): Bool {
        var var28: String;
        var var32: Bool;
        if (selectedGroup.isGroup((switch (tier) { case __ClosureCtx_18103.Ctx(_, __param, _): __param; }))) {
            if ((switch (tier) { case __ClosureCtx_18103.Ctx(__param, _, _): __param; }) != null) {
                if (selectedGroup.isTierCategory((switch (tier) { case __ClosureCtx_18103.Ctx(__param, _, _): __param; })) || !selectedGroup.hasTierScaling()) {
                    if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
                        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
                            var28 = (switch (tier) { case __ClosureCtx_18103.Ctx(_, _, __param): __param; }).hero.inventory.getMainTier(true);
                            var32 = selectedGroup.isTierCategory(var28) || !selectedGroup.hasTierScaling();
                        } else {
                            var32 = false;
                        }
                    } else {
                        return true;
                    }
                    if (var32) {
                        return !pr.Game.ME.bossRush.isItemDisabled(selectedGroup.getItemKind());
                    }
                    return false;
                }
            } else {
                if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
                    if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
                        var28 = (switch (tier) { case __ClosureCtx_18103.Ctx(_, _, __param): __param; }).hero.inventory.getMainTier(true);
                        var32 = selectedGroup.isTierCategory(var28) || !selectedGroup.hasTierScaling();
                    } else {
                        var32 = false;
                    }
                } else {
                    return true;
                }
                if (var32) {
                    return !pr.Game.ME.bossRush.isItemDisabled(selectedGroup.getItemKind());
                }
                return false;
            }
        }
        return false;
    }
}

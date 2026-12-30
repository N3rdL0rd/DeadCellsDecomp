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
    public var lInfos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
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
    public var allCells: Array<{ var n: Null<Int>; var source: String; }>;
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
        this.lInfos = (cast maps[0].infos);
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
        var owner1387 = this.lInfos;
        if (owner1387.id == "Bank") {
            this.prepareLootGenForBank();
        } else {
            this.isBank = false;
        }
        this.isBankTransition = this.lInfos.id == "T_Bank";
        this.armory = (this.lInfos.id == "PrisonStart" && user.itemMeta.hasUnlockedItem("ArmoryUnlock") && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !((pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null) : CustomGameData).itemIsLocked("ArmoryUnlock"))) || this.lInfos.id == "TrainingDojo";
        this.itemGen = new ItemGen(this.baseSeed, this.lInfos.group == 4);
        this.shops = ([] : Array<{ var m: MerchantData; var r: Room; }>);
        this.allCells = cast ([] : Array<{ var n: Int; var source: String; }>);
        this.regLoots = ([] : Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>);
        this.rseed = new Rand(this.baseSeed);
        if (!forceNoGenerate) {
            this.generate();
        }
    }

    public static function getLargeHealingKind(): String {
        if (Main.ME == null) {
            return "LargeVeggie";
        }
        var kind: FoodKind = Main.ME.options.get_foodKindEnum() == FoodKind.Random ? level.LootGen.trueFoodKinds[Std.random(level.LootGen.trueFoodKinds.length)] : Main.ME.options.get_foodKindEnum();
        switch (kind) {
            case Random:
                throw "Random is not a true kind of food.";
            case Carnivorous:
                return "LargeMeat";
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
        }
        return null;
    }

    public static function isDualWeapon(item: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
        var tags: Array<{ var tag: String; }> = untyped item.tags;
        var i = 0;
        while (i < tags.length) {
            var tag: { var tag: String; } = tags[i++];
            if (tag.tag == "DualWeaponBase" || tag.tag == "DualWeaponOffhand") {
                return true;
            }
        }
        return false;
    }

    public static function getSmallHealingKind(): String {
        if (Main.ME == null) {
            return "SmallVeggie";
        }
        var kind: FoodKind = Main.ME.options.get_foodKindEnum() == FoodKind.Random ? level.LootGen.trueFoodKinds[Std.random(level.LootGen.trueFoodKinds.length)] : Main.ME.options.get_foodKindEnum();
        switch (kind) {
            case Random:
                throw "Random is not a true kind of food.";
            case Carnivorous:
                return "SmallMeat";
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
        }
        return null;
    }

    public function getLevelInfos(): { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } {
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

    public function dropInScore(e: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
        if (this.lInfos.group != 4) {
            return false;
        }
        var tags: Array<{ var tag: String; }> = e.tags;
        var i: Int = 0;
        while (i < tags.length) {
            var t: { var tag: String; } = tags[i++];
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

    public function initItemPool(cond: (({ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) -> Bool), checkCustom: Bool = true): tool.ItemPool {
        var filter: (({ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) -> Bool) = (e) -> {
            if (!e.droppable) {
                return false;
            }
            if (checkCustom && pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                var var24: CustomGameData = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null);
                if (var24.itemIsLocked(e.id)) {
                    return false;
                }
            }
            if (this.user != null && !this.user.itemMeta.hasUnlockedItem(e.id) && !this.dropInScore(e)) {
                return false;
            }
            return cond(e);
        };
        var var7: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
        for (var17 in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>)) {
            if (filter(var17)) {
                var7.push(var17);
            }
        }
        return new tool.ItemPool((cast var7), this.rseed);
    }

    public function initPools(): Void {
        var tier = "Brutality";
        this.brutalityPool = this.initItemPool(item -> item.tier1 == tier || item.tier2 == tier);
        var tier1 = "Tactic";
        this.finessePool = this.initItemPool(item -> item.tier1 == tier1 || item.tier2 == tier1);
        var tier2 = "Survival";
        this.survivalPool = this.initItemPool(item -> item.tier1 == tier2 || item.tier2 == tier2);
        this.activeGroups = [0, 1, 3];
        var activeGroups = this.activeGroups;
        this.activePool = this.initItemPool(item -> activeGroups.indexOf(item.group) > -1);
        this.weaponGroups = [4, 5, 6];
        var weaponGroups = this.weaponGroups;
        this.weaponPool = this.initItemPool(item -> weaponGroups.indexOf(item.group) > -1);
        this.talismanPool = this.initItemPool((e) -> e.group == 7, false);
    }

    public function canPlaceHiddenWallBlock(pf: Platform, dir: Int): Bool {
        var var29: Bool;
        if (dir == -1) {
            var pfLMap: LevelMap = pf.lMap;
            var var16: Int = pf.left - 1;
            var pfWalkY: Int = pf.walkY;
            var29 = (pfLMap.hasColl(var16, pfWalkY));
            var29 = !var29;
        } else {
            var pfLMap2: LevelMap = pf.lMap;
            var var37: Int = pf.left + pf.wid - 1 + 1;
            var pfWalkY2: Int = pf.walkY;
            var29 = (pfLMap2.hasColl(var37, pfWalkY2));
            var29 = !var29;
        }
        if (var29) {
            return false;
        }
        var map: LevelMap = pf.lMap;
        var cx: Int = dir == -1 ? pf.left : pf.left + pf.wid - 1;
        if (!map.checkCollRect(cx + dir, pf.walkY - 1, 1, 2, true)) {
            return false;
        }
        if (map.getRoomAt(cx, pf.walkY) != null && !this.isTrapRoom(map, cx, pf.walkY)) {
            var hasSpot: ((Int, Int) -> Bool) = (__a0, __a1) -> {
                var var19: Int;
                var var12: Int = cx + __a1 * map.wid;
                var fastSpots2 = map.fastSpots;
                if (var12 >= fastSpots2.length) {
                    return false;
                }
                var var10: SpotFlags = map.fastSpots[var12];
                if (var10 != null) {
                    if (__a0 > 31) {
                        var19 = var10.high;
                    } else {
                        var19 = var10.low;
                    }
                } else {
                    return false;
                }
                return var19 & 1 << __a0 != 0;
            };
            if (!hasSpot(17, pf.walkY) && !hasSpot(22, pf.collY) && !hasSpot(25, pf.walkY)) {
                return !hasSpot(27, pf.walkY);
            }
            return false;
        }
        return false;
    }

    public function initHiddenBlocks(): Void {
        for (pf in this.platforms) {
            var pfLMap: LevelMap;
            pfLMap = pf.lMap;
            var var61: Int;
            var61 = (pf.left : Int) - 1;
            var pfWalkY: Int;
            pfWalkY = pf.walkY;
            var var96: Bool;
            if (!(pfLMap.hasColl(var61, pfWalkY))) {
                var pfLMap2: LevelMap;
                pfLMap2 = pf.lMap;
                var var80: Int;
                var80 = pf.left + pf.wid - 1 + 1;
                var pfWalkY2: Int;
                pfWalkY2 = pf.walkY;
                var var18: Bool;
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
            var pfLMap6: LevelMap;
            pfLMap6 = pf.lMap;
            var wid2: Int;
            wid2 = pfLMap6.wid;
            var var106: Int;
            var106 = pf.left + (pf.walkY : Int) * pfLMap6.wid;
            var var23: Bool;
            if (var106 >= pfLMap6.fastSpots.length) {
                var23 = false;
            } else {
                var var24: SpotFlags;
                var24 = pfLMap6.fastSpots[var106];
                var spotK: Int = 5;
                if (var24 != null && (spotK > 31 ? var24.high : var24.low) & 1 << spotK != 0) { var23 = true; } else { var23 = false; }
            }
            var var27: Bool;
            if (!var23) {
                var pfLMap3: LevelMap;
                pfLMap3 = pf.lMap;
                var var124: Int;
                var124 = (pf.left : Int) - 2 + (pf.walkY : Int) * pfLMap3.wid;
                if (var124 >= pfLMap3.fastSpots.length) {
                    var27 = false;
                } else {
                    var var129: SpotFlags;
                    var129 = pfLMap3.fastSpots[var124];
                    var spotK2: Int = 5;
                    if (var129 != null && (spotK2 > 31 ? var129.high : var129.low) & 1 << spotK2 != 0) { var27 = true; } else { var27 = false; }
                }
            } else {
                var27 = true;
            }
            var var29: Bool;
            if (!var27) {
                var pfLMap7: LevelMap;
                pfLMap7 = pf.lMap;
                var var148: Int;
                var148 = pf.left + pf.wid - 1 + (pf.walkY : Int) * pfLMap7.wid;
                if (var148 >= pfLMap7.fastSpots.length) {
                    var29 = false;
                } else {
                    var var153: SpotFlags;
                    var153 = pfLMap7.fastSpots[var148];
                    var spotK3: Int = 5;
                    if (var153 != null && (spotK3 > 31 ? var153.high : var153.low) & 1 << spotK3 != 0) { var29 = true; } else { var29 = false; }
                }
            } else {
                var29 = true;
            }
            var var30: Bool;
            if (!var29) {
                var pfLMap8: LevelMap;
                pfLMap8 = pf.lMap;
                var var174: Int;
                var174 = pf.left + pf.wid - 1 + 2 + (pf.walkY : Int) * pfLMap8.wid;
                if (var174 >= pfLMap8.fastSpots.length) {
                    var30 = false;
                } else {
                    var var179: SpotFlags;
                    var179 = pfLMap8.fastSpots[var174];
                    var spotK4: Int = 5;
                    if (var179 != null && (spotK4 > 31 ? var179.high : var179.low) & 1 << spotK4 != 0) { var30 = true; } else { var30 = false; }
                }
            } else {
                var30 = true;
            }
            if (var30) {
                continue;
            }
            if (this.canPlaceHiddenWallBlock(pf, -1)) {
                this.hiddenBlockSpots.push({ pf: pf, pt: new tool.CPoint((pf.left : Int) - 1, pf.walkY) });
            }
            if (this.canPlaceHiddenWallBlock(pf, 1)) {
                this.hiddenBlockSpots.push({ pf: pf, pt: new tool.CPoint(pf.left + pf.wid - 1 + 1, pf.walkY) });
            }
            var cx: { function hasNext(): Bool; function next(): Int; };
            cx = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (cx.hasNext()) {
                var cx1: Int;
                cx1 = cx.next();
                var var38: Bool;
                if (pf.lMap.checkCollRect(cx1 - 1, pf.collY, 3, 2, true)) {
                    var rseed2: Rand;
                    rseed2 = this.rseed;
                    var var228: Float;
                    var228 = (rseed2.seed * 16807.0) % 2147483647.0;
                    rseed2.seed = var228;
                    var38 = ((Std.int(var228) & 1073741823) : Int) % 10007 / 10007.0 < 0.33;
                } else {
                    var38 = false;
                }
                if (var38) {
                    var ceilY: Int;
                    ceilY = pf.lMap.getCeilY(cx1, pf.walkY, null, null);
                    if ((pf.collY : Int) - ceilY >= 4 && (pf.collY : Int) - ceilY <= 6) {
                        var pfLMap9: LevelMap;
                        pfLMap9 = pf.lMap;
                        var var249: Int;
                        var249 = cx1 + (pf.walkY : Int) * pfLMap9.wid;
                        var var43: Bool;
                        if (var249 >= pfLMap9.fastSpots.length) {
                            var43 = false;
                        } else {
                            var var254: SpotFlags;
                            var254 = pfLMap9.fastSpots[var249];
                            var spotK5: Int = 25;
                            if (var254 != null && (spotK5 > 31 ? var254.high : var254.low) & 1 << spotK5 != 0) { var43 = true; } else { var43 = false; }
                        }
                        var var47: Bool;
                        if (!var43) {
                            var pfLMap4: LevelMap;
                            pfLMap4 = pf.lMap;
                            var var265: Int;
                            var265 = cx1 + (pf.walkY : Int) * pfLMap4.wid;
                            if (var265 >= pfLMap4.fastSpots.length) {
                                var47 = false;
                            } else {
                                var var270: SpotFlags;
                                var270 = pfLMap4.fastSpots[var265];
                                var spotK6: Int = 17;
                                if (var270 != null && (spotK6 > 31 ? var270.high : var270.low) & 1 << spotK6 != 0) { var47 = true; } else { var47 = false; }
                            }
                        } else {
                            var47 = true;
                        }
                        var var49: Bool;
                        if (!var47) {
                            var pfLMap10: LevelMap;
                            pfLMap10 = pf.lMap;
                            var var284: Int;
                            var284 = cx1 + (pf.walkY : Int) * pfLMap10.wid;
                            if (var284 >= pfLMap10.fastSpots.length) {
                                var49 = false;
                            } else {
                                var var289: SpotFlags;
                                var289 = pfLMap10.fastSpots[var284];
                                var spotK7: Int = 27;
                                if (var289 != null && (spotK7 > 31 ? var289.high : var289.low) & 1 << spotK7 != 0) { var49 = true; } else { var49 = false; }
                            }
                        } else {
                            var49 = true;
                        }
                        if (var49) {
                            continue;
                        }
                        var pfLMap11: LevelMap;
                        pfLMap11 = pf.lMap;
                        var var300: Int;
                        var300 = ceilY - 1;
                        var var50: Bool;
                        if ((cx1 >= 0 && cx1 < pfLMap11.wid && ceilY - 1 >= 0 && ceilY - 1 < pfLMap11.hei) && (pfLMap11.collisions[cx1 + var300 * pfLMap11.wid] & 8 != 0)) {
                            if (pfLMap11.hasColl(cx1, var300 + 1)) {
                                var50 = ({ var probeY: Int = var300 - 1; cx1 >= 0 && cx1 < pfLMap11.wid && probeY >= 0 && probeY < pfLMap11.hei && pfLMap11.collisions[cx1 + probeY * pfLMap11.wid] & 512 != 0; });
                            } else {
                                var50 = true;
                            }
                        } else {
                            var50 = false;
                        }
                        var var54: Bool;
                        if (!var50) {
                            var pfLMap5: LevelMap;
                            pfLMap5 = pf.lMap;
                            var var353: Int;
                            var353 = cx1 - 1;
                            var var355: Int;
                            var355 = ceilY - 1;
                            if ((var353 >= 0 && var353 < pfLMap5.wid && ceilY - 1 >= 0 && ceilY - 1 < pfLMap5.hei) && (pfLMap5.collisions[var353 + var355 * pfLMap5.wid] & 8 != 0)) {
                                if (pfLMap5.hasColl(var353, var355 + 1)) {
                                    var54 = ({ var probeY: Int = var355 - 1; var353 >= 0 && var353 < pfLMap5.wid && probeY >= 0 && probeY < pfLMap5.hei && pfLMap5.collisions[var353 + probeY * pfLMap5.wid] & 512 != 0; });
                                } else {
                                    var54 = true;
                                }
                            } else {
                                var54 = false;
                            }
                        } else {
                            var54 = true;
                        }
                        var var56: Bool;
                        if (!var54) {
                            var pfLMap12: LevelMap;
                            pfLMap12 = pf.lMap;
                            var var409: Int;
                            var409 = cx1 + 1;
                            var var411: Int;
                            var411 = ceilY - 1;
                            if ((var409 >= 0 && var409 < pfLMap12.wid && ceilY - 1 >= 0 && ceilY - 1 < pfLMap12.hei) && (pfLMap12.collisions[var409 + var411 * pfLMap12.wid] & 8 != 0)) {
                                if (pfLMap12.hasColl(var409, var411 + 1)) {
                                    var56 = ({ var probeY: Int = var411 - 1; var409 >= 0 && var409 < pfLMap12.wid && probeY >= 0 && probeY < pfLMap12.hei && pfLMap12.collisions[var409 + probeY * pfLMap12.wid] & 512 != 0; });
                                } else {
                                    var56 = true;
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
                        var pfLMap13: LevelMap;
                        pfLMap13 = pf.lMap;
                        var pfWalkY3: Int;
                        pfWalkY3 = pf.walkY;
                        var var52: LevelMap;
                        var var484: Int;
                        var var485: Int;
                        var var57: Bool;
                        if ((cx1 >= 0 && cx1 < pfLMap13.wid && pfWalkY3 >= 0 && pfWalkY3 < pfLMap13.hei) && (pfLMap13.collisions[cx1 + pfWalkY3 * pfLMap13.wid] & 16 != 0)) {
                            var57 = true;
                        } else {
                            var52 = pf.lMap;
                            var484 = cx1 - 1;
                            var485 = pf.walkY;
                            var57 = var484 >= 0 && var484 < var52.wid && var485 >= 0 && var485 < var52.hei && var52.collisions[var484 + var485 * var52.wid] & 16 != 0;
                        }
                        var var58: Bool;
                        if (!var57) {
                            var pfLMap14: LevelMap;
                            pfLMap14 = pf.lMap;
                            var var504: Int;
                            var504 = cx1 + 1;
                            var pfWalkY4: Int;
                            pfWalkY4 = pf.walkY;
                            var58 = var504 >= 0 && var504 < pfLMap14.wid && pfWalkY4 >= 0 && pfWalkY4 < pfLMap14.hei && pfLMap14.collisions[var504 + pfWalkY4 * pfLMap14.wid] & 16 != 0;
                        } else {
                            var58 = true;
                        }
                        if (var58) {
                            continue;
                        }
                        this.hiddenBlockSpots.push({ pf: pf, pt: new tool.CPoint(cx1, pf.collY) });
                    }
                }
            }
        }
    }

    public function initDoubleUps(): Array<tool.InventItem> {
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
            var var18: Int = (tacticTier2 < survivalTier2 ? survivalTier2 : tacticTier2);
            var var19: Int = (var18 < brutalityTier2 ? brutalityTier2 : var18);
            if (var19 == this.hero.brutalityTier) {
                badUps.push(TS);
            }
            var hero3: en.Hero = this.hero;
            var brutalityTier3: Int = hero3.brutalityTier;
            var survivalTier3: Int = hero3.survivalTier;
            var tacticTier3: Int = hero3.tacticTier;
            var var24: Int = (tacticTier3 < survivalTier3 ? survivalTier3 : tacticTier3);
            var var25: Int = (var24 < brutalityTier3 ? brutalityTier3 : var24);
            if (var25 == this.hero.tacticTier) {
                badUps.push(BS);
            }
            var hero4: en.Hero = this.hero;
            var brutalityTier4: Int = hero4.brutalityTier;
            var survivalTier4: Int = hero4.survivalTier;
            var tacticTier4: Int = hero4.tacticTier;
            var var29: Int = (tacticTier4 < survivalTier4 ? survivalTier4 : tacticTier4);
            var var30: Int = (var29 < brutalityTier4 ? brutalityTier4 : var29);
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
            var scroll: String;
            if (goodUps.length == 0) {
                scroll = this.rseed.arrayPick((cast badUps : Array<Dynamic>));
            } else {
                if (badUps.length == 0) {
                    scroll = this.rseed.arrayPick((cast goodUps : Array<Dynamic>));
                } else {
                    var rseed2: Rand;
                    rseed2 = this.rseed;
                    var var111: Float;
                    var111 = (rseed2.seed * 16807.0) % 2147483647.0;
                    rseed2.seed = var111;
                    var pickGood: Bool;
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
        var var83: Bool;
        var var120: Bool;
        var ups: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        if (this.isBank) {
            var var33: Int = this.lInfos.tripleUps - 1;
            tripleUpsCnt = (var33 < 0 ? 0 : (var33 > 99999 ? 99999 : var33));
        } else {
            tripleUpsCnt = this.lInfos.tripleUps;
        }
        for (i in 0...tripleUpsCnt) {
            ups.push(tool.InventItem.fromItem((pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchAnyUp" : (this.lInfos.group == 4 ? "AllUp" : "AnyUp")), null));
        }
        if ((cast this.lInfos : Data.Level).bonusTripleScrollAfterBC != null && this.user != null && this.user.br_numActivated() >= (cast this.lInfos : Data.Level).bonusTripleScrollAfterBC.difficultyLevel) {
            ups.push(tool.InventItem.fromItem((pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchAnyUp" : (this.lInfos.group == 4 ? "AllUp" : "AnyUp")), null));
        }
        var concat2: Array<tool.InventItem> = cast ups.concat(this.initDoubleUps());
        ups = concat2;
        var var75: Null<Int> = 13;
        var lootFlag: Null<Int> = null;
        var gameplayFlag: Null<Int> = null;
        var metaFlag: Null<Int> = null;
        var visualFlag: Null<Int> = null;
        var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
        if (var75 != null) {
            var83 = lInfosFlagsProps.genFlags & 1 << cast(var75, Int) != 0;
        } else {
            if (lootFlag != null) {
                var83 = lInfosFlagsProps.lootFlags & 1 << cast(lootFlag, Int) != 0;
            } else {
                if (gameplayFlag != null) {
                    var83 = lInfosFlagsProps.gameplayFlags & 1 << cast(gameplayFlag, Int) != 0;
                } else {
                    if (metaFlag != null) {
                        var83 = lInfosFlagsProps.metaFlags & 1 << cast(metaFlag, Int) != 0;
                    } else {
                        var83 = visualFlag == null || lInfosFlagsProps.visualFlags & 1 << cast(visualFlag, Int) != 0;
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
            var120 = var116.bonusQuarterScrollLevels != null && cast((cast var116.bonusQuarterScrollLevels : haxe.Constraints.IMap<Dynamic, Null<Bool>>).get(this.lInfos.id), Bool);
        } else {
            var120 = false;
        }
        if (var120) {
            var112++;
        }
        for (i in 0...var112) {
            ups.push(tool.InventItem.fromItem("QuarterUp", null));
        }
        return ups;
    }

    public function generateEliteLoot(elites: Array<{ var m: Mob; var r: Room; }>): Void {
        this.rseed = new Rand(this.baseSeed + 1);
        if (elites.length == 0) {
            return;
        }
        var item: tool.InventItem;
        for (elite in elites) {
            var mLoots: Array<LootType>;
            mLoots = cast elite.m.loots;
            var length2: Int;
            length2 = mLoots.length;
            var hasLoot: Bool;
            hasLoot = mLoots.length > 0;
            var var83: Bool;
            if (this.lInfos.group != 4) {
                var var15: Null<Int>;
                var15 = 3;
                var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                lInfosFlagsProps = this.lInfos.flagsProps;
                var var21: Bool;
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
                var count: Null<Int>;
                count = (cast Data.mob.byId.get("GenericEliteInfos") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).props.cellLoot;
                var i: Int;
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
        var var20: Bool;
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
        if (this.lInfos.group == 4) {
            if (this.user != null) {
                for (reward in this.user.getDailyRewards()) {
                    boss.m.loots.push(LootType.Blueprint(reward));
                }
            }
            return;
        }
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            var spawnCond: ((tool.InventItem) -> Bool) = function(item: tool.InventItem): Bool {
                var itemKind: tool.InventItemKind = item.kind;
                var var4: String;
                switch (itemKind) {
                    case Weapon(enumParam22): var4 = enumParam22;
                    case Active(enumParam23): var4 = enumParam23;
                    case Talisman(enumParam24): var4 = enumParam24;
                    case BagItem(enumParam25): var4 = enumParam25;
                    case __D_Passive: var4 = null;
                    case Consumable(enumParam26): var4 = enumParam26;
                    case PreciousLoot(enumParam27): var4 = enumParam27;
                    case Meta(enumParam28): var4 = enumParam28;
                    case Perk(enumParam29): var4 = enumParam29;
                    case Skin(enumParam30): var4 = enumParam30;
                    case Head(enumParam31): var4 = enumParam31;
                    case Aspect(enumParam32): var4 = enumParam32;
                    case BossRushStatueUnlock(enumParam33): var4 = enumParam33;
                    default: var4 = "";
                }
                return !pr.Game.ME.bossRush.isItemDisabled(var4);
            };
            var pool: tool.ItemPool = null;
            pool = switch (pr.Game.ME.bossRush.mainTier) {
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
        if (this.lInfos.id == "Observatory" || this.lInfos.id == "QueenArena") {
            return;
        }
        if (this.user.br_getDifficulty() >= 3) {
                var nbScrolls: Int = this.lInfos.quarterUpsBC3;
                if (this.user.br_getDifficulty() >= 4) {
                    nbScrolls += this.lInfos.quarterUpsBC4;
                }
                for (i in 0...nbScrolls) {
                    boss.m.loots.push(LootType.InvItem(tool.InventItem.fromItem("QuarterUp", null)));
                }
            }
        if (this.lInfos.id == "Throne") {
            return;
        }
        var loots: Array<tool.InventItem> = [this.pickAny(1, 0, 0), this.pickAny(0, 1, 0)];
        for (item in loots) {
            if (item == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No item available on boss rewards", c: 16711680 });
                var varSep: String = null;
                if (varSep == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + varSep + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                }
                continue;
            }
            this.finalizeItem(item, Std.int(cast 1), boss.r, ["boss"]);
            boss.m.loots.push(LootType.InvItem(item));
        }
    }

    public function generateLootOnMobs(): Void {
        this.mobs = ([] : Array<{ var m: Mob; var r: Room; }>);
        var elites: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        var normies: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        var mobByKind: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        var bosses: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        for (room in this.rooms) {
            for (mob1001 in (cast room.mobs : Array<Mob>)) {
                var mobEntry = { m: mob1001, r: room };
                var mobs2: Array<{ var m: Mob; var r: Room; }>;
                mobs2 = cast this.mobs;
                mobs2.push(mobEntry);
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
                if (!room.isInZBranch() && ((cast Data.mob.byId.get(mob1001.kind) : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).metaItems.length > 0 || (cast Data.mob.byId.get(mob1001.kind) : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).blueprints.length > 0 || mob1001.kind == "Earthquaker")) {
                    if (!mobByKind.exists(mob1001.kind)) {
                        var var122: Array<{ var m: Mob; var r: Room; }>;
                        var122 = ([] : Array<{ var m: Mob; var r: Room; }>);
                        mobByKind.set(mob1001.kind, var122);
                    }
                    var mob1001Kind2: String = mob1001.kind;
                    (mobByKind.get(mob1001Kind2) : Array<{var m:Mob;var r:Room;}>).push(mobEntry);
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
        var var173: Bool;
        if (this.lInfos.group != 4) {
            var gen:Null<Int> = null;var loot:Null<Int> = 3;var gameplay:Null<Int> = null;var meta:Null<Int> = null;var visual:Null<Int> = null;var flags=this.lInfos.flagsProps;var173 = !(gen!=null ? flags.genFlags & 1 << cast(gen,Int) != 0 : (loot!=null ? flags.lootFlags & 1 << cast(loot,Int) != 0 : (gameplay!=null ? flags.gameplayFlags & 1 << cast(gameplay,Int) != 0 : (meta!=null ? flags.metaFlags & 1 << cast(meta,Int) != 0 : (visual!=null ? flags.visualFlags & 1 << cast(visual,Int) != 0 : true)))));
        } else {
            var173 = false;
        }
        if (var173) {
            this.rseed = new Rand(this.baseSeed);
            for(i in 0...this.user.br_getCellMultiplier()){
                var mobPool: Array<{ var m: Mob; var r: Room; }>;
                mobPool = cast normies.copy();
                var total: Float = 0.0;
                for(mob1 in mobPool) {
                    var mobById: haxe.ds.StringMap<Dynamic> = Data.mob.byId;
                    var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                    get2 = mobById.get(mob1.m.kind);
                    var props2: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
                    props2 = get2.props;
                    var cellCount: Null<Float> = props2.cellRatioCount;
                    var var42:Null<Float> = cellCount == null ? cast 1 : cellCount;
                    total += cast(var42, Float);
                }
                var total11 = {            var rseed2: Rand = this.rseed;
                    var var44: Null<Bool> = true;
                    if (var44 == null) {
                        var44 = false;
                    }
                    var var194: Float = (rseed2.seed * 16807.0) % 2147483647.0;
                    rseed2.seed = var194;
                    var var201: Float = ((Std.int(var194) & 1073741823) : Int) % 10007 / 10007.0 * 0.2;
                    var var217 = if (cast(var44,Bool)) {
                        var var208: Float = (rseed2.seed * 16807.0) % 2147483647.0;
                        rseed2.seed = var208;
                        ((Std.int(var208) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        1;
                    };
                    total * (1.0 + var201 * var217);};
                total11 *= 1.0 + this.lInfos.cellBonus;
                total11 *= 0.25;
                total = Std.int((total11 > 0.0 ? total11 + 0.5 : (total11 < 0.0 ? total11 - 0.5 : 0.0)));
                while(total>0.0 && mobPool.length>0) {
                    var mob1:{var m:Mob;var r:Room;} = this.rseed.arraySplice((cast mobPool:Array<Dynamic>));
                    this._registerCells(null, "mobs");
                    var mob1M2: Mob = mob1.m;
                    mob1M2.loots.push(LootType.GenericCell);
                    total--;
                }
                if (total > 0.0) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string("Couldn't place " + total + " cells"), c: 16711680 });
                    var separator:String = null; if(separator == null){
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + separator + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                }
            }
        }
        var data: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems:Array<{var item:String;var minDifficulty:Int;}>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        if (this.user != null && this.lInfos.group != 4 && (pr.Game.ME == null || !pr.Game.ME.isBossRush())) {
            var kind: { function hasNext(): Bool; function next(): String; } = mobByKind.keys();
            while (kind.hasNext()) {
                var kind1: String = kind.next();
                var dataMob: cdb.Types.IndexId<Dynamic, Dynamic> = Data.mob;
                var byId2: haxe.ds.StringMap<Dynamic> = dataMob.byId;
                data = byId2.get(kind1);
                var metaItems = data.metaItems;var idx=0;while(idx<metaItems.length) {var metaItem=metaItems[idx++];
                    var user2: User = this.user;
                    var userItemMeta: tool.ItemMetaManager = user2.itemMeta;
                    if (!userItemMeta.hasPermanentItem(metaItem.item) && this.user.br_getDifficulty() >= metaItem.minDifficulty) {
                        var metaItemItem2: String = metaItem.item;
                        var item = tool.InventItem.fromItem(metaItemItem2, null);
                        var mob1001 = (cast this.rseed.arrayPick((cast ((cast mobByKind:haxe.Constraints.IMap<String,Array<{var m:Mob;var r:Room;}>>).get(kind1)) : Array<Dynamic>)) : {var m:Mob;var r:Room;}).m;
                        mob1001.loots.push(LootType.InvItem(item));
                    }
                }
            }
        }
        var var365: Bool;
        if (this.user != null && this.lInfos.group != 4 && (pr.Game.ME == null || !pr.Game.ME.isBossRush())) {
            var gen:Null<Int> = null;var loot:Null<Int> = 7;var gameplay:Null<Int> = null;var meta:Null<Int> = null;var visual:Null<Int> = null;var flags=this.lInfos.flagsProps;var365 = !(gen!=null ? flags.genFlags & 1 << cast(gen,Int) != 0 : (loot!=null ? flags.lootFlags & 1 << cast(loot,Int) != 0 : (gameplay!=null ? flags.gameplayFlags & 1 << cast(gameplay,Int) != 0 : (meta!=null ? flags.metaFlags & 1 << cast(meta,Int) != 0 : (visual!=null ? flags.visualFlags & 1 << cast(visual,Int) != 0 : true)))));
        } else {
            var365 = false;
        }
        if (var365) {
            this.addBlueprintOnBoss(bosses);
            this.addBlueprintOnMobs(mobByKind, (itemKind) -> (cast Data.item.byId.get(itemKind) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 13);
            this.addBlueprintOnMobs(mobByKind, (itemKind) -> (cast Data.item.byId.get(itemKind) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group != 13);
        }
        var var408: Bool;
        if (this.lInfos.group != 4) {
            var gen:Null<Int> = null;var loot:Null<Int> = 3;var gameplay:Null<Int> = null;var meta:Null<Int> = null;var visual:Null<Int> = null;var flags=this.lInfos.flagsProps;var408 = !(gen!=null ? flags.genFlags & 1 << cast(gen,Int) != 0 : (loot!=null ? flags.lootFlags & 1 << cast(loot,Int) != 0 : (gameplay!=null ? flags.gameplayFlags & 1 << cast(gameplay,Int) != 0 : (meta!=null ? flags.metaFlags & 1 << cast(meta,Int) != 0 : (visual!=null ? flags.visualFlags & 1 << cast(visual,Int) != 0 : true)))));
        } else {
            var408 = false;
        }
        if (var408) {
            this.rseed = new Rand(this.baseSeed + 6);
            for (mob1 in this.mobs) {
                var mobById2: haxe.ds.StringMap<Dynamic> = Data.mob.byId;
                var inf: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                inf = mobById2.get(mob1.m.kind);
                if (inf.props.cellLoot != null) {
                    var infProps: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
                    infProps = inf.props;
                    var total1: Int = cast(infProps.cellLoot, Int);
                    if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
                        var var36: Float = total1;
                        total1 += Std.int(var36 * (1.0 + this.user.br_numActivated() / 10.0));
                    }
                    for(i in 0...total1){
                        var mob1M4: Mob = mob1.m;
                        mob1M4.loots.push(LootType.GenericCell);
                    }
                    this._registerCells(total1, "specificMobs");
                }
            }
        }
        if (mobByKind.exists("Earthquaker")) {
            for (mob1 in (cast mobByKind.get("Earthquaker") : Array<{ var m: Mob; var r: Room; }>)) {
                var mob1M5: Mob = mob1.m;
                var mLoots: Array<LootType> = cast mob1M5.loots;
                mLoots.push(LootType.HealDrop(cast((Data.mob.byId.get(mob1.m.kind):{ var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).props.prct,Float)));
            }
        }
        if (this.lFlags & 1 << (1 : Int) == 0) {
            this.rseed = new Rand(this.baseSeed + 7);
            var count: Int = 1;
            var rseed3: Rand = this.rseed;
            var var489: Float = (rseed3.seed * 16807.0) % 2147483647.0;
            rseed3.seed = var489;
            var var70: Bool;
            if (((Std.int(var489) & 1073741823) : Int) % 10007 / 10007.0 < 0.05) {
                var var502: Array<Room> = ([] : Array<Room>);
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
                var rseed4: Rand = this.rseed;
                var var520: Array<{ var m: Mob; var r: Room; }>;
                var520 = ([] : Array<{ var m: Mob; var r: Room; }>);
                for (var524 in (cast normies:Array<{var m:Mob;var r:Room;}>)) {
                    if (!var524.m.inShrine && var524.m.loots.length == 0 && !var524.r.isInZBranch()) {
                        var520.push(var524);
                    }
                }
                var mob:{var m:Mob;var r:Room;} = rseed4.arrayPick((cast var520 : Array<Dynamic>));
                if (mob != null) {
                    var item = this.pickHealing(100, 30, i > 0);
                    this.finalizeItem(item, null, mob.r, ["mob"]);
                    var mobM: Mob = mob.m;
                    mobM.loots.push(LootType.InvItem(item));
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No mob for healing", c: 16711680 });
                    var separator:String = null; if(separator == null){
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + separator + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                }
            }
        }
        if (this.lFlags & 1 << (0 : Int) == 0) {
            var extra: RandList = new RandList(this.rseed.random, cast null);
            extra.add(0, 200);
            extra.add(1, 15);
            extra.add(2, 3);
            for(i in 0...(extra.draw(null):Null<Int>)) {
                var rseed5: Rand = this.rseed;
                var var624: Array<{ var m: Mob; var r: Room; }>;
                var624 = ([] : Array<{ var m: Mob; var r: Room; }>);
                for (var629 in (cast normies:Array<{var m:Mob;var r:Room;}>)) {
                    if (!var629.m.inShrine && var629.m.loots.length == 0) {
                        var624.push(var629);
                    }
                }
                var arrayPick2: Dynamic = rseed5.arrayPick((cast var624 : Array<Dynamic>));
                var mob:{var m:Mob;var r:Room;} = arrayPick2;
                if (mob == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No mob for random item", c: 16711680 });
                    var separator:String = null; if(separator == null){
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + separator + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                    break;
                }
                var item = this.pickAny(20, 20, (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix ? 0 : 1));
                if (item != null) {
                    this.finalizeItem(item, null, mob.r, ["mob"]);
                    var mobM2: Mob = mob.m;
                    mobM2.loots.push(LootType.InvItem(item));
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No item available on random mob", c: 16711680 });
                    var separator:String = null; if(separator == null){
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + separator + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                }
            }
        }
        var var777: Bool;
        if (this.lFlags & 1 << (0 : Int) == 0) {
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
            for (var790 in (cast normies:Array<{var m:Mob;var r:Room;}>)) {
                if (!var790.m.inShrine && var790.m.loots.length == 0 && var790.r.spawnDistance <= 4) {
                    var785.push(var790);
                }
            }
            var mob:{var m:Mob;var r:Room;} = rseed7.arrayPick((cast var785 : Array<Dynamic>));
            if (mob != null) {
                var item = tool.InventItem.fromItem("CellBonus", null);
                this.finalizeItem(item, null, mob.r, ["mob"]);
                mob.m.loots.push(LootType.InvItem(item));
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No mob for random item", c: 16711680 });
                var varSep: String = null;
                if (varSep == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + varSep + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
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
                var rseed8: Rand = this.rseed;
                var seed4: Float = rseed8.seed;
                var var891: Float = (seed4 * 16807.0) % 2147483647.0;
                rseed8.seed = var891;
                if (((Std.int(var891) & 1073741823) : Int) % 10007 / 10007.0 < 0.25) {
                    var mobEntryM: Mob = mobEntry.m;
                    mobEntryM.loots.push(LootType.GenericCellBonus);
                }
                var rseed9: Rand = this.rseed;
                var seed5: Float = rseed9.seed;
                var var910: Float = (seed5 * 16807.0) % 2147483647.0;
                rseed9.seed = var910;
                if (((Std.int(var910) & 1073741823) : Int) % 10007 / 10007.0 < 0.1) {
                    this.addGemToMob(mobEntry, gems.draw(null));
                }
            }
        }
    }

    public function addBlueprintOnBoss(bosses: Array<{ var m: Mob; var r: Room; }>): Void {
        for (boss in bosses) {
            var dataMob: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataMob = Data.mob;
            var id2: String;
            id2 = (cast Data.mob.byId.get(boss.m.kind) : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
            var data: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
            data = dataMob.byId.get(id2);
            if (data.genTags & 1 << (2 : Int) == 0) {
                continue;
            }
            var blueprintAddedCount: Int;
            blueprintAddedCount = 0;
            for (blueprint in data.blueprints) {
                var dlc2: String;
                dlc2 = (cast blueprint : Data.Mob_blueprints).item.dlc;
                var hasDlc: Bool;
                if (dlc2 != null) {
                    var enumFromCdbId: tool.DLCId;
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(dlc2);
                    if (tool.DLC.installMaskCacheDirty) {
                        var var53: Int;
                        var53 = 0;
                        var var54: Int;
                        var54 = 1;
                        for (var32 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var32))) {
                                var53 = var53 | var54;
                            }
                            var54 = var54 << 1;
                        }
                        tool.DLC.installMask = var53;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            hasDlc = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            hasDlc = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            hasDlc = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            hasDlc = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            hasDlc = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    hasDlc = true;
                }
                if (hasDlc && !this.user.itemMeta.hasRevealedItem(blueprint.item) && this.user.br_getDifficulty() >= blueprint.minDifficulty) {
                    var id3: String;
                    id3 = (cast blueprint : Data.Mob_blueprints).rarity.id;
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
        var bpRandList: RandList = new RandList(this.rseed.random, cast null);
        var chanceOfNothing: Float = 1.0;
        var hasAlways: Bool = false;
        var kind: { function hasNext(): Bool; function next(): String; } = mobByKind.keys();
        var mobEntry: { var m: Mob; var r: Room; };
        while (kind.hasNext()) {
            var kind1: String = kind.next();
            var data: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
            data = Data.mob.byId.get(kind1);
            if (data.genTags & 1 << (2 : Int) != 0) {
                continue;
            }
            for (blueprint in data.blueprints) {
                var dlc2: String = (cast blueprint : Data.Mob_blueprints).item.dlc;
                var hasDlc: Bool;
                if (dlc2 != null) {
                    var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlc2);
                    if (tool.DLC.installMaskCacheDirty) {
                        var var57: Int = 0;
                        var var58: Int = 1;
                        for (var35 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var35))) {
                                var57 = var57 | var58;
                            }
                            var58 = var58 << 1;
                        }
                        tool.DLC.installMask = var57;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            hasDlc = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            hasDlc = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            hasDlc = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            hasDlc = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            hasDlc = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    hasDlc = true;
                }
                if (hasDlc && !this.user.itemMeta.hasRevealedItem(blueprint.item) && this.user.br_getDifficulty() >= blueprint.minDifficulty && canDrop(blueprint.item)) {
                    if (hasDlc && !this.user.itemMeta.hasRevealedItem(blueprint.item) && this.user.br_getDifficulty() >= blueprint.minDifficulty && (cast blueprint : Data.Mob_blueprints).rarity.id == "OverrideLimit") {
                        for (mobEntry in (cast mobByKind.get(kind1) : Array<{ var m: Mob; var r: Room; }>)) {
                            this.pushBlueprintInLists(mobEntry, blueprint.item);
                        }
                    }
                    var chance2: Float = (cast blueprint : Data.Mob_blueprints).rarity.chance;
                    if (chance2 >= 1.0) {
                        if (!hasAlways) {
                            bpRandList.clear();
                        }
                        hasAlways = true;
                        bpRandList.add({ mobKind: kind1, itemKind: blueprint.item }, 1);
                    } else {
                        if (!hasAlways) {
                            var chance: Float = 1.0 - Math.pow(1.0 - (cast blueprint : Data.Mob_blueprints).rarity.chance, (mobByKind.get(kind1) : Array<{ var m: Mob; var r: Room; }>).length);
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
            mobEntry = this.rseed.arraySplice((cast mobByKind.get(pickedBp.mobKind) : Array<{ var m: Mob; var r: Room; }>));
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
        var self = this;
        var dh: tool.DecisionHelper<{ var m: Mob; var r: Room; }>;
        var mob: { var m: Mob; var r: Room; };
        var item: tool.InventItem;
        var dh1: tool.DecisionHelper<{ var m: Mob; var r: Room; }>;
        var selectedMob: { var m: Mob; var r: Room; };
        if (this.lInfos.id == "PrisonDepths" || this.lInfos.id == "PrisonCorrupt") {
            this.rseed = new Rand(this.baseSeed + 7);
            dh = new tool.DecisionHelper(this.mobs);
            dh.remove(function(e: { var m: Mob; var r: Room; }) return e.r.isInZBranch() || e.m.kind == "BatKamikaze");
            dh.score(function(element1: { var m: Mob; var r: Room; }) {
                var rseed2: Rand = this.rseed;
                var var88: Float = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var88;
                return ((Std.int(var88) & 1073741823) : Int) % 10007 / 10007.0;
            });
            dh.score(function(element2: { var m: Mob; var r: Room; }) return element2.r.spawnDistance >= 2 ? 10.0 : 0.0);
            mob = dh.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("PrisonDepthsKey1", null);
                mob.m.loots.push(LootType.InvItem(item));
            }
        }
        if (this.lInfos.id == "SewerDepths") {
            this.rseed = new Rand(this.baseSeed + 7);
            dh1 = new tool.DecisionHelper(this.mobs);
            dh1.remove(function(e: { var m: Mob; var r: Room; }) return e.r.isInZBranch() || e.m.kind == "BatKamikaze");
            dh1.score(function(element1: { var m: Mob; var r: Room; }) {
                var rseed3: Rand = this.rseed;
                var var191: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = var191;
                return ((Std.int(var191) & 1073741823) : Int) % 10007 / 10007.0;
            });
            dh1.score(function(element2: { var m: Mob; var r: Room; }) return element2.r.spawnDistance >= 2 ? 10.0 : 0.0);
            mob = dh1.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("SewerDepthsKey", null);
                mob.m.loots.push(LootType.InvItem(item));
                dh1.remove(function(element3) return element3 == mob);
            }
            var dh11: tool.DecisionHelper<{ var m: Mob; var r: Room; }> = new tool.DecisionHelper(this.mobs);
            dh11.remove(function(e: { var m: Mob; var r: Room; }) return e.r.isInZBranch() || e.m.kind == "BatKamikaze");
            dh11.score(function(element1: { var m: Mob; var r: Room; }) {
                var rseed4: Rand = this.rseed;
                var var313: Float = (rseed4.seed * 16807.0) % 2147483647.0;
                rseed4.seed = var313;
                return ((Std.int(var313) & 1073741823) : Int) % 10007 / 10007.0;
            });
            dh11.score(function(element2: { var m: Mob; var r: Room; }) return element2.r.spawnDistance >= 2 ? 10.0 : 0.0);
            mob = dh11.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("SewerDepthsKey", null);
                mob.m.loots.push(LootType.InvItem(item));
                dh11.remove(function(element3) return element3 == mob);
            }
            dh = new tool.DecisionHelper(this.mobs);
            dh.remove(function(e: { var m: Mob; var r: Room; }) return e.r.isInZBranch() || e.m.kind == "BatKamikaze");
            dh.score(function(element3: { var m: Mob; var r: Room; }) {
                var rseed5: Rand = this.rseed;
                var var436: Float = (rseed5.seed * 16807.0) % 2147483647.0;
                rseed5.seed = var436;
                return ((Std.int(var436) & 1073741823) : Int) % 10007 / 10007.0;
            });
            dh.score(function(element4: { var m: Mob; var r: Room; }) return element4.r.spawnDistance >= 2 ? 10.0 : 0.0);
            mob = dh.getBest();
            if (mob != null) {
                item = tool.InventItem.fromItem("SewerDepthsKey", null);
                mob.m.loots.push(LootType.InvItem(item));
                dh.remove(function(element5) return element5 == mob);
            }
        }
        if (this.lInfos.id == "Shipwreck" && !this.user.itemMeta.hasUnlockedItem("Trident")) {
            this.rseed = new Rand(this.baseSeed + 7);
            dh1 = new tool.DecisionHelper(this.mobs);
            dh1.remove(function(e: { var m: Mob; var r: Room; }) return e.m.kind == "BatKamikaze" || e.m.kind == "Rat" || e.m.kind == "BoilerRoom" || e.m.kind == "BlackBoilerRoom");
            dh1.score(function(element4: { var m: Mob; var r: Room; }) {
                var rseed6: Rand = this.rseed;
                var var575: Float = (rseed6.seed * 16807.0) % 2147483647.0;
                rseed6.seed = var575;
                return ((Std.int(var575) & 1073741823) : Int) % 10007 / 10007.0;
            });
            dh1.score(function(element5: { var m: Mob; var r: Room; }) return element5.r.spawnDistance >= 2 ? 10.0 : 0.0);
            var i: Int = 0;
            var propsCount: Null<Int> = (cast Data.item.byId.get("TridentMap") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.count;
            var propsBonus: Float = cast((cast Data.item.byId.get("TridentMap") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.bonus, Float);
            var var626: Int = cast(propsCount, Int) + Std.int(propsBonus);
            while (i < var626) {
                i++;
                selectedMob = dh1.getBest();
                if (selectedMob != null) {
                    item = tool.InventItem.fromItem("TridentMapQuarter", null);
                    selectedMob.m.loots.push(LootType.InvItem(item));
                }
                dh1.remove(function(element6) return element6 == selectedMob);
            }
        }
    }

    public function generate(): Void {
        var owner=this;
        var item: tool.InventItem;
        var gems: { var gems: Array<tool.InventItem>; var realVal: Int; };
        var var39: tool.InventItem;
        var var55: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var var57: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var446: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var63: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var var458: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var459: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var var484: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var485: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var var568: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var var573: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var597: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var598: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var var605: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var606: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var var653: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var654: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var var728: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var var735: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var var742: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var var755: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var iLeft: tool.InventItem;
        var var902: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var910: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var911: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var916: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var923: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var932: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var933: { var c: Int; var icon: h2d.Tile; var str: String; };
        var lInfos2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var pack: { var gems: Array<tool.InventItem>; var realVal: Int; };
        var lInfos3: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var lInfos4: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var lInfos5: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var lInfosProps: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var lInfos6: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var lInfosProps2: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var lInfos7: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var room: Room;
        var data: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; };
        var getInfectedFood: ((Bool) -> tool.InventItem);
        var var1185: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var1186: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var1208: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var1209: { var c: Int; var icon: h2d.Tile; var str: String; };
        var roomGenData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData2: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData3: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData4: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData5: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData6: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData7: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var rseedRandom: ((Int) -> Int);
        var var99: (Void -> Void);
        var r1GenData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var i: tool.InventItem;
        var var1349: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var102: h2d.Tile;
        var isSpotValid: (({ var pf: Platform; var pt: tool.CPoint; }) -> Bool);
        var var1395: Array<{ var pf: Platform; var pt: tool.CPoint; }>;
        var filteredSpots: Array<{ var pf: Platform; var pt: tool.CPoint; }>;
        var shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>;
        var roomGenData8: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData9: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var roomGenData10: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
        var var39119: tool.InventItem;
        var var1779: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var1780: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var1914: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var lInfos8: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var lInfos9: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var2086: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var2120: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var2121: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var2134: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var2135: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var2157: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var2158: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var2316: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var2369: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var m: { var m: Mob; var r: Room; };
        var var2498: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var rseedRandom2: ((Int) -> Int);
        var var127: (Void -> Bool);
        var var2539: (Void -> Bool);
        var all2: Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }>;
        var a: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
        var var2859: hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>;
        var all: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>;
        var var2864: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var allItems: Array<tool.InventItem>;
        var var2923: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var3005: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3006: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3022: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3023: { var c: Int; var icon: h2d.Tile; var str: String; };
        var item2: tool.InventItem;
        var var3063: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3064: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3081: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3082: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3098: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3099: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3135: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3136: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3154: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3155: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3171: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3172: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3213: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3214: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3232: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3233: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3249: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3250: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3293: hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>;
        var var3298: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var3310: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var3394: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3395: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3411: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3412: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3456: hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>;
        var var3461: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var3500: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var3586: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3587: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3603: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3604: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3649: hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>;
        var var3654: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var3695: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var3774: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3775: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3791: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3792: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3835: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var3849: hl.NativeArray<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>;
        var var3854: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var3893: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var3979: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3980: { var c: Int; var icon: h2d.Tile; var str: String; };
        var var3996: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var3997: { var c: Int; var icon: h2d.Tile; var str: String; };
        var r: Float;
        var var4091: hl.NativeArray<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var var4092: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var var4093: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var var144: { var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; };
        var upLoots: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var var4108: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var var4110: ((Int) -> Int);
        var var4175: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>;
        var var4210: Array<{ var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; }>;
        var l1: { var i: tool.InventItem; var r: Room; var tags: haxe.ds.StringMap<Dynamic>; };
        var var4213: Array<{ var m: MerchantData; var r: Room; }>;
        var s: { var m: MerchantData; var r: Room; };
        this.rseed = new Rand(this.baseSeed);
        this.lFlags = this.lInfos.flagsProps.lootFlags;
        var upgrades: Int = 0;
        var alreadyPlacedGold: Float = 0.0;
        this.initPools();
        this.initLegendayPool();
        this.initAllGems();
        var var8: Array<Room> = ([] : Array<Room>);
        var var20: String;
        for (var16 in this.rooms) {
            if(var16.rType=="Combat"||var16.rType=="Corridor")var8.push(var16);
        }
        var lootRooms: Array<Room> = var8;
        lootRooms.sort((a:Room,b:Room)->Reflect.compare(a.spawnDistance,b.spawnDistance));
        this.initHiddenBlocks();
        var ups: Array<tool.InventItem> = this.initUps();
        this.generateLootOnMobs();
        this.rseed = new Rand(this.baseSeed + 12);
        var var26:Bool;if(this.lFlags & (1 << ((0:Int)))==0)var26=this.rseed.rand()<0.2;else var26=false;
        if (var26 && this.lInfos.group != 3 && this.lInfos.group != 4 && (pr.Game.ME == null || !pr.Game.ME.isBossRush())) {
            var dh=new tool.DecisionHelper<Room>(this.rooms);dh.remove(function(r)return r.spawnDistance<=1);dh.keepOnly(function(r)return r.rType=="Combat"||r.rType=="Corridor");dh.score(function(r)return this.rseed.rand()*3.0);var room=dh.getBest();
            if (room != null) {
                var item:tool.InventItem;            if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int((0:Float)) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix) {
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
        var items: Array<tool.InventItem>;
        var marker: Marker;
        var cx: Null<Int>;
        for(room in this.rooms){
            var rect: tool.CRect;
            var wid: Float;
            if (room.rTemplate == "BaseZChallengeTreasure") {
                var rect=room.getMarkerRect("SpecialEquipment",null);var gems=this.createGemPack(Std.int((1000:Float)),5);var xOff=-2;for(gem in gems.gems){var item=this.finalizeItem(gem,null,room,["zChallenge"]);this.addFreeItemAt(room,Std.int(rect.cx+rect.wid*0.5)+xOff++,rect.cy+rect.hei-1,item,null);}}
            switch(room.rType){
                case "CursedTreasure":
                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled)this.fillRoomLootsWithCursedChestContent(room);
                case "Lore":
                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled)this.fillSpecificLoreRoomTemplateWithLoots(room);
                    this.fillMandatoryLootsInLoreRooms(room);
                case "MultiTreasure":
                    var var424: Null<Bool>;
                    var rawBonuses: Array<Float>;
                    var var62: User;
                    var var436: Float;
                    var var447: Null<Int>;
                    var var460: Null<Int>;
                    var var473: String;
                    var var502: Float;
                    var var536: Float;
                    var var543: Float;
                    var var545: Float;
                    var var554: Float;
                    var var556: Float;
                    var var67: LevelMap;
                    var var569: Null<Bool>;
                    var var580: User;
                    var var587: Float;
                    var var599: Null<Int>;
                    var var607: Null<Bool>;
                    var var635: Float;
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
                    var var717: Array<tool.CRect>;
                    var var729: Null<Bool>;
                    var var736: Null<Bool>;
                    var var743: Null<Bool>;
                    var var750: Float;
                    var var756: Null<Bool>;
                    var var791: Float;
                    var var793: Float;
                    var var798: Float;
                    var var804: Float;
                    var var805: Float;
                    var var806: Float;
                    var var808: Float;
                    var var809: Float;
                    var var817: Array<tool.CRect>;
                    var iRight: tool.InventItem;
                    var var859: Array<String>;
                    var var862: Float;
                    var var864: Float;
                    var var884: Array<String>;
                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled){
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
                            if(this.user.br_getDifficulty()>=rawBonuses.length){
                                var436 = rawBonuses[rawBonuses.length - 1];
                            } else {
                                var436 = rawBonuses[this.user.br_getDifficulty()];
                            }
                            var itemUpgradeBonus = Std.int(var436);
                            var hasScroll=cast(this.lInfos.props.timedScrolls,Int)>0;
                            var items = ([] : Array<tool.InventItem>);
                            items.push(this.pickAny(1, 0, 0));
                            if(cast(this.lInfos.props.timedScrolls,Int)>0){
                                items.push(tool.InventItem.fromItem(((pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll)?"TwitchAnyUp":(this.lInfos.group==4?"AllUp":"AnyUp")), null));
                            } else {
                                items.push(this.pickAny(0, 0, 1));
                            }
                            var484 = this.lInfos;
                            var485 = var484.props;
                            var hasBlueprint = var485.timedBlueprint != null && !this.user.itemMeta.hasRevealedItem(this.lInfos.props.timedBlueprint);
                            if (!hasBlueprint) {
                                items.push(this.pickAny(0, 1, 0));
                            }
                            var rect = room.getMarkerRect("SpecialEquipment", null);
                            var ox = -4;
                            for(item in items){
                                if (item == null) {
                                    continue;
                                }
                                var502 = cast 0;
                                if (var502 != 0.0) {
                                    this.finalizeItem(item, Std.int(cast 2), room, ["multiTreas", "timed", "colorless"]);
                                } else {
                                    this.finalizeItem(item, Std.int(cast 2), room, ["multiTreas", "timed"]);
                                }
                                if(itemUpgradeBonus>0&&item.canBeForged()){
                                    this.upgradeAndRerollItem(item, itemUpgradeBonus);
                                }
                                var536 = cast 0;
                                if (var536 != 0.0 && item.canReceiveAffix("Colorless")) {
                                    item.addAffix("Colorless");
                                }
                                this.addFreeItemAt(room,Std.int(rect.cx+rect.wid*0.5)+ox,rect.cy+rect.hei-1,item,null);ox+=4;
                            }
                            if (hasBlueprint) {
                                var midX=rect.cx+rect.wid*0.5;this.addBlueprintAt(room.map,Std.int(midX)+ox,rect.cy+rect.hei-1,this.lInfos.props.timedBlueprint,false,false);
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
                                if(this.user.br_getDifficulty()>=rawBonuses.length){
                                    var587 = rawBonuses[rawBonuses.length - 1];
                                } else {
                                    var587 = rawBonuses[this.user.br_getDifficulty()];
                                }
                                var itemUpgradeBonus = Std.int(var587);
                                var hasScroll=cast(this.lInfos.props.timedScrolls,Int)>0;
                                var items = ([] : Array<tool.InventItem>);
                                var605 = this.lInfos;
                                var606 = var605.props;
                                var607 = var606.perfectKillsBetterReward;
                                if(cast(var607,Bool)){
                                    items.push(this.pickAny(4, 5, 0));
                                } else {
                                    items.push(this.pickAny(1, 0, 0));
                                    items.push(this.pickAny(1, 1, 1));
                                    items.push(this.pickAny(0, 1, 0));
                                }
                                var rect = room.getMarkerRect("SpecialEquipment", null);
                                var totalWidth:Float=6*(items.length-1);var wid=totalWidth<12.0?totalWidth:12.0;
                                var j = 0;
                                for(item in items){
                                    if (item == null) {
                                        continue;
                                    }
                                    var bonusItemLevelBank=if (this.isBankTransition && this.user.game.data.bankReplacedLevel != null) {
                                        (cast Data.level.byId.get(this.user.game.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).baseLootLevel;
                                    } else {
                                        0;
                                    };
                                    var653 = this.lInfos;
                                    var654 = var653.props;
                                    var655 = var654.perfectKillsBetterReward;
                                    if(cast(var655,Bool)){
                                        this.finalizeLegendaryItem(item,Std.int((2:Float)),(null:Room),null);
                                    } else {
                                        if((0:Float)!=0.0){this.finalizeItem(item,Std.int((2:Float))+bonusItemLevelBank,room,["multiTreas","kills","colorless"]);}else{this.finalizeItem(item,Std.int((2:Float))+bonusItemLevelBank,room,["multiTreas","kills"]);
                                        }
                                        if(itemUpgradeBonus>0&&item.canBeForged()){
                                            this.upgradeAndRerollItem(item, itemUpgradeBonus);
                                        }
                                        var var682:Float=cast 0;
                                        if (var682 != 0.0 && item.canReceiveAffix("Colorless")) {
                                            item.addAffix("Colorless");
                                        }
                                    }
                                    var from:Float=Std.int(rect.cx+rect.wid*0.5)-wid*0.5;var delta:Float=items.length-1;this.addFreeItemAt(room,Std.int(from+wid*j/(delta<1.0?1.0:delta)),rect.cy+rect.hei-1,item,null);
                                    j++;
                                }
                            } else {
                                if (pr.Game.ME != null && pr.Game.ME.isBossRush() && this.user.game.bossRush.currentStage == 0 || room.genData.brLegendaryMultiTreasure == true) {
                                    room.getMarkerRect("SpecialEquipment",null);for(rect in room.getMarkerRects("SpecialEquipment",null)){
                                        var items = ([] : Array<tool.InventItem>);
                                        items.push(this.pickAny(1, 0, 0, room.genData.brLegendaryMultiTreasure));
                                        items.push(this.pickAny(1, 1, 0, room.genData.brLegendaryMultiTreasure));
                                        items.push(this.pickAny(0, 1, 0, room.genData.brLegendaryMultiTreasure));
                                        var j = 0;
                                        var totalWidth:Float=6*(items.length-1);var wid=totalWidth<12.0?totalWidth:12.0;
                                        for(item in items){
                                            if (item == null) {
                                                continue;
                                            }
                                            var755 = room.genData;
                                            var756 = var755.brLegendaryMultiTreasure;
                                            var var757 = cast(var756, Bool);
                                            if (var757) {
                                                this.finalizeLegendaryItem(item, 1, room, ["multiTreas", "kills", "colorless"]);
                                            } else {
                                                this.finalizeItem(item, 1, room, ["multiTreas", "kills", "colorless"]);
                                            }
                                            var var786 = item.canReceiveAffix("Colorless");
                                            if (var786) {
                                                item.addAffix("Colorless");
                                            }
                                            var from:Float=Std.int(rect.cx+rect.wid*0.5)-wid*0.5;var delta:Float=items.length-1;this.addFreeItemAt(room,Std.int(from+wid*j/(delta<1.0?1.0:delta)),rect.cy+rect.hei-1,item,null);
                                            j++;
                                        }
                                    }
                                } else {
                                    var var814 = room.hasMarker("FixedLoot", null);
                                    if (!var814) {
                                        for(rect in room.getMarkerRects("SpecialEquipment",null)){
                                            var iLeft = this.pickAny(1, 0, 0);
                                            var iRight = null;
                                            if (this.user.game != null && this.user.game.canSpawnEvents() && !this.user.itemMeta.hasRevealedItem("SlayTheSpire") && !this.user.game.hero.hasBlueprint("SlayTheSpire") && this.user.game.hero.inventory.countItemKind("STSAltarKey") <= 0) {
                                                iRight = tool.InventItem.fromItem("STSAltarKey", null);
                                            } else {
                                                iRight = this.pickAny(0, 1, 0);
                                            }
                                            if (iLeft != null && iRight != null) {
                                                this.finalizeItem(iLeft,null,room,["multiTreas"]);this.addFreeItemAt(room,Std.int(rect.cx+rect.wid*0.5)-3,rect.cy+rect.hei-1,iLeft,null);this.finalizeItem(iRight,null,room,["multiTreas"]);this.addFreeItemAt(room,Std.int(rect.cx+rect.wid*0.5)+3,rect.cy+rect.hei-1,iRight,null);
                                            } else {
                                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No Weapon or tool.skill.OldSkill available for this MultiTreasure chest", c: 16711680 });
                                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                                            }
                                        }
                                    } else {
                                    }
                                }
                            }
                        }
                    }
                case "SubLevelTreasure":
                case "TimedTreasure":
                    var lo=1100.0;var hi=1400.0;var rseed4=this.rseed;var var943=rseed4==null?lo+Math.random()*(hi-lo):lo+rseed4.rand()*(hi-lo);
                    var total: Int = Std.int(var943);
                    var marker=room.getMarker("SpecialEquipment",null);var var967=room.y+marker.cy+marker.height-1;var xMin=room.x+marker.cx;var xMax=room.x+marker.cx+marker.width-1;var pack=this.createGemPack(total,Std.int((xMax-xMin+1)*0.5));var xs:Array<Int>=[];for(item in pack.gems){if(xs.length==0){xs=[for(cx in xMin...xMax+1)cx];}this.finalizeItem(item,null,room,["timed"]);var choice:Null<Int>=this.rseed.arraySplice(xs);this.addFreeItemAt(room,choice,var967,item,null);}
                    if(this.lInfos.props.timedBlueprint!=null){var map=room.map;var choice:Null<Int>=this.rseed.arraySplice(xs);this.addBlueprintAt(map,choice,var967,this.lInfos.props.timedBlueprint,false,false);} if(cast(this.lInfos.props.timedScrolls,Int)>1){for(scroll in 0...cast(this.lInfos.props.timedScrolls,Int)-1){
                            var var1023: String;
                            var item=tool.InventItem.fromItem(((pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll)?"TwitchAnyUp":(this.lInfos.group==4?"AllUp":"AnyUp")),null);var cx:Null<Int>=this.rseed.arraySplice(xs);xs.remove(cast(cx,Int)-1);xs.remove(cast(cx,Int)+1);this.finalizeItem(item,null,room,["timed"]);this.addFreeItemAt(room,cast(cx,Int),var967,item,null);
                        }
                    }
                case "Treasure":
                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled)this.fillRoomLootsWithTreasureChestContent(room,null);
            }
            data = Cdb.getLoreRoomData(room.rTemplate);
            if(data!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled)){
                var exams=data.examinables;var idx=0;while(idx<exams.length){var e=exams[idx++];
                    if ((cast e : Data.LoreRoom_examinables).customItemDrop != null) {
                        var item=tool.InventItem.fromItem(e.customItemDrop,null);this.finalizeItem(item,null,room,["lore"]);
                        room.loots.push(RoomLoot.LoreEventExaminableDrop(item, e.id));
                    }
                }
                if (data.roomLoot != null) {
                    var getInfectedFood=__anon_32434;
                    switch(cast(data.roomLoot,Int)){
                        case 0:
                            item = this.weaponPool.draw();
                        case 1:
                            item = this.activePool.draw();
                        case 2:
                            item = this.pickAny(1, 1, 0);
                        case 3:
                            var var1137: tool.InventItem;
                            if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix) {
                                var1137 = this.pickAny(1, 1, 0);
                            } else {
                                var1137 = this.talismanPool.draw();
                            }
                            item = var1137;
                        case 4:
                            item = this.pickHealing(0, 1, true);
                        case 5:
                            item = this.weaponPool.drawGroup(4);
                        case 6:
                            item = this.weaponPool.drawGroup(5);
                        case 7:
                            item = getInfectedFood(false);
                        case 8:
                            item = getInfectedFood(true);
                    }
                    if (item != null) {
                        this.finalizeItem(item,null,room,["lore"]);
                        room.loots.push(RoomLoot.LoreEventGlobalDrop(item));
                    } else {
                        var var1172:Dynamic="Cannot draw "+data.roomLoot+" as loreEvent item in "+Std.string(room);
                        level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(var1172), c: 16711680 });
                        var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                    }
                }
            }
        }
        this.rseed = new Rand(this.baseSeed + 65);
        for(room in this.rooms){
            if(room.rType=="ScoringTreasure"||room.rType=="Entrance"&&this.lInfos.group==4){
                var markers = room.getMarkersOfType("ScoringTreasure");
                var items = ([] : Array<tool.InventItem>);
                if(room.genData.altarItemGroup!=null){if(room.genData.altarItemGroup==4){for(j in 0...markers.length)items.push(item=this.weaponPool.drawGroup(4));}if(room.genData.altarItemGroup==5){for(j in 0...markers.length)items.push(item=this.weaponPool.drawGroup(5));}if(room.genData.altarItemGroup==6){for(j in 0...markers.length)items.push(item=this.weaponPool.drawGroup(6));}if(room.genData.altarItemGroup==3){for(j in 0...markers.length)items.push(item=this.activePool.drawGroup(3));}if(room.genData.altarItemGroup==1){for(j in 0...markers.length)items.push(item=this.activePool.drawGroup(1));}if(room.genData.altarItemGroup==0){for(j in 0...markers.length)items.push(item=this.activePool.drawGroup(0));}if(room.genData.altarItemGroup==7){for(j in 0...markers.length)items.push(item=this.talismanPool.draw());}}else{
                    var rlist=new RandList(this.rseed.random,cast (null:Array<Void->Void>));
                    var99 = function(): Void {
                        var draw2: tool.InventItem = owner.weaponPool.draw();
                        items.push(draw2);
                        var draw3: tool.InventItem = owner.weaponPool.draw();
                        items.push(draw3);
                    };
                    rlist.add(var99, 1);
                    if (room.rType != "Entrance") {
                        rlist.add(function():Void {var act1=owner.activePool.draw();items.push(act1);var act2=owner.activePool.draw();items.push(act2);},1);
                    }
                    rlist.draw(null)();
                }
                for(drawn in items){item=drawn;
                    this.finalizeItem(item,null,(null:Room),null);var marker:Marker=this.rseed.arraySplice(markers);this.addFreeItemAt(room,room.x+marker.cx,room.y+marker.cy,item,null);
                }
            }}
        var r1: Room;
        var r1: Room;
        for (r1_it in this.rooms) {
            r1 = r1_it;
            if(r1.genData==null)continue;if(r1.genData.itemInWall!=null){item=tool.InventItem.fromItem(r1.genData.itemInWall,null);this.finalizeItem(item,null,(null:Room),null);var var1342:Dynamic="GenData: ItemInWall: "+Std.string(item);var noIcon:h2d.Tile=null; var var102:h2d.Tile;
                var var1345: Null<Int> = 12308703;
                if (var1345 == null) {
                    var1345 = 16777215;
                }
                var1349 = cast level.LootGen.LAST_LOG;
                if (item != null) {
                    var iKind: tool.InventItemKind = item.kind;
                    switch (iKind) {
                        case Weapon(var1351):
                            var102 = Assets.getItem(var1351);
                        case Active(var1352):
                            var102 = Assets.getItem(var1352);
                        case Talisman(var1354):
                            var102 = Assets.getItem(var1354);
                        case BagItem(var1356):
                            var102 = Assets.getItem(var1356);
                        case __D_Passive:
                            var102 = null;
                        case Consumable(var1359):
                            var102 = Assets.getItem(var1359);
                        case PreciousLoot(var1361):
                            var102 = Assets.getItem(var1361);
                        case Meta(var1363):
                            var102 = Assets.getItem(var1363);
                        case Perk(var1365):
                            var102 = Assets.getItem(var1365);
                        case Skin(var1367):
                            var102 = Assets.getItem(var1367);
                        case Head(var1369):
                            var102 = Assets.getItem(var1369);
                        case Aspect(var1371):
                            var102 = Assets.getItem(var1371);
                        case BossRushStatueUnlock(var1373):
                            var102 = Assets.getItem(var1373);
                    }
                } else {
                    var102=noIcon;
                }
                var1349.push({ icon: var102, str: Std.string(var1342), c: cast(var1345, Int) });
                this.addItemInHiddenBlockInRoom(item, r1);
            }}
        var rlist1: RandList;
        var type: MerchantType;
        var var39120: tool.InventItem;
        if(this.lFlags & (1 << ((0:Int)))==0){
            if(this.lFlags & (1 << ((1:Int)))==0){
                isSpotValid = __anon_32437;
                var1395 = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
                for (var105 in this.hiddenBlockSpots) {
                    if (isSpotValid(var105)) {
                        var1395.push(var105);
                    }
                }
                filteredSpots = var1395;
                this.rseed = new Rand(this.baseSeed + 9);
                rlist1 = new RandList(this.rseed.random, cast (null:Array<Int>));
                rlist1.add(1, 200);
                rlist1.add(2, 20);
                rlist1.add(3, 1);
                var j=0;var draw2:Null<Int>=rlist1.draw(null);while(j<cast(draw2,Int)){j++;
                    item = this.pickHealing(100, 8, true);
                    r1 = this.addItemInHiddenBlock(item, filteredSpots);
                    if (r1 != null) {
                        this.finalizeItem(item, null, r1, ["hidden"]);
                    }
                }
            }
            this.rseed = new Rand(this.baseSeed + 4);
            level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            level.LootGen.LAST_LOG.push({icon:null,str:"====== "+"SHOPS"+" ============================================================",c:16777215});
            level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            var shopMimicPickedShop: Room = null;
            if (this.user != null && this.user.userStats.hasSeenMob("ShopMimic") && this.user.game.spawnMimicInNextLevel && !this.user.game.get_isInSubMode() && !Main.ME.options.assistMode.lockMimicSpawn && !this.isBank) {
                var shopCount: Array<Room> = ([] : Array<Room>);
                for (var1489 in this.rooms) {
                    if((var1489.rType=="Shop"||var1489.rType=="ShopMimic")&&!var1489.isInZBranch())shopCount.push(var1489);
                }
                if (shopCount.length > 0) {
                    var mixed:Array<Room>=cast ArrayStd.shuffle(cast shopCount,null); shopMimicPickedShop=mixed.pop();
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
                var rerolls=this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("ShopRerolls"))&&this.user.itemMeta.hasUnlockedItem("ShopRerolls")?Std.int((4:Float)):0;var hasCats=this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("ShopCategories"))&&this.user.itemMeta.hasUnlockedItem("ShopCategories")&&(pr.Game.ME==null||!pr.Game.ME.isBossRush());
                var isActiveType: Bool = false;
                if (room.genData != null && room.genData.forcedMerchantType != null) {
                    var genDataForcedMerchantType: MerchantType = room.genData.forcedMerchantType;
                    if (genDataForcedMerchantType == null) {
                        var var1579:Dynamic="Invalid forced shop: "+Std.string(room.genData.forcedMerchantType);
                        level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(var1579), c: 16711680 });
                        var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                        var var1622: MerchantType = MerchantType.Weapons;
                        type = var1622;
                        this.makeGearShop(this.weaponPool, hasCats, rerolls, shopItems, this.weaponGroups);
                    } else {
                        switch (genDataForcedMerchantType) {
                            case Actives:
                                var var1676: MerchantType = MerchantType.Actives;
                                type = var1676;
                                this.makeGearShop(this.activePool, hasCats, rerolls, shopItems, this.activeGroups);
                                isActiveType = true;
                            case Heals:
                                var var1679: MerchantType = MerchantType.Heals;
                                type = var1679;
                                this.makeKitchenShop(shopItems);
                            case Weapons:
                                var var1680: MerchantType = MerchantType.Weapons;
                                type = var1680;
                                this.makeGearShop(this.weaponPool, hasCats, rerolls, shopItems, this.weaponGroups);
                            default:
                                var var1630:Dynamic="Invalid forced shop: "+Std.string(room.genData.forcedMerchantType);
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(var1630), c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                                var var1673: MerchantType = MerchantType.Weapons;
                                type = var1673;
                                this.makeGearShop(this.weaponPool, hasCats, rerolls, shopItems, this.weaponGroups);
                        }
                    }
                } else {
                    var rseed6: Rand = this.rseed;
                    var var1688: Float = (rseed6.seed * 16807.0) % 2147483647.0;
                    rseed6.seed = var1688;
                    var var1696: Float = ((Std.int(var1688) & 1073741823) : Int) % 10007 / 10007.0;
                    if(var1696<0.5+pr.Game.ME.shopTypeChance*0.25){
                        var var1705: MerchantType = MerchantType.Weapons;
                        type = var1705;
                        this.makeGearShop(this.weaponPool, hasCats, rerolls, shopItems, this.weaponGroups);
                        var var1709: pr.Game = pr.Game.ME;
                        var1709.shopTypeChance--;
                    } else {
                        var var1712: MerchantType = MerchantType.Actives;
                        type = var1712;
                        this.makeGearShop(this.activePool, hasCats, rerolls, shopItems, this.activeGroups);
                        isActiveType = true;
                        var var1716: pr.Game = pr.Game.ME;
                        var1716.shopTypeChance++;
                    }
                }
                if (!stsKeyMake && this.user != null && this.user.game != null && this.user.game.canSpawnEvents() && room.rType != "ShopMimic" && !this.user.itemMeta.hasRevealedItem("SlayTheSpire") && !this.user.game.hero.hasBlueprint("SlayTheSpire") && this.user.game.hero.inventory.countItemKind("STSMerchantKey") <= 0) {
                    var merchantKey: tool.InventItem = tool.InventItem.fromItem("STSMerchantKey", null);
                    if (hasCats) {
                        var categorie: String;
                        if((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).oldShopCategories){
                            for(group in (isActiveType?this.activeGroups:this.weaponGroups)){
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
                        this._addToShop(shopItems, merchantKey, null, null);
                    }
                    var shuffle2: Array<Dynamic> = ArrayStd.shuffle((cast shopItems : Array<Dynamic>), null);
                    var shuffled:Array<{var i:tool.InventItem;}>=cast shuffle2;
                    stsKeyMake = true;
                    item=merchantKey;}
                this.finalizeShop(type, shopItems, room, shopMimicPickedShop != null && shopMimicPickedShop == room);
                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
            }
        }
        this.rseed = new Rand(this.baseSeed + 18);
        var specifics=this.lInfos.specificLoots;var li=0;while(li<specifics.length){var l=specifics[li++];
            var chooser=new tool.DecisionHelper<Room>(lootRooms);chooser.remove(function(r)return r.spawnDistance<l.minDistToSpawn||(l.maxDistToSpawn!=null&&r.spawnDistance>cast(l.maxDistToSpawn,Int))||r.flags.value&2048!=0);for(k in 0...chooser.elementsCount){if(!chooser.all[k].out){var r=chooser.all[k].item;var row=chooser.all[k];var score=row.score;var n:Null<Int>=owner.occupiedRooms.exists(r)?owner.occupiedRooms.get(r):0;row.score=score+ -cast(n,Int)*2;}}chooser.score(function(r)return owner.rseed.rand());var r1=chooser.getBest();
            if (r1 == null) {
                var var1911:Dynamic="No room for specific loot "+l.kind;
                item=null;var noIcon:h2d.Tile=null;var var102:h2d.Tile;var var1914=level.LootGen.LAST_LOG;
                if(item!=null){
                    var kind2: tool.InventItemKind = item.kind;
                    switch (kind2) {
                        case Weapon(var1917):
                            var102 = Assets.getItem(var1917);
                        case Active(var1919):
                            var102 = Assets.getItem(var1919);
                        case Talisman(var1921):
                            var102 = Assets.getItem(var1921);
                        case BagItem(var1923):
                            var102 = Assets.getItem(var1923);
                        case __D_Passive:
                            var102 = null;
                        case Consumable(var1926):
                            var102 = Assets.getItem(var1926);
                        case PreciousLoot(var1928):
                            var102 = Assets.getItem(var1928);
                        case Meta(var1930):
                            var102 = Assets.getItem(var1930);
                        case Perk(var1932):
                            var102 = Assets.getItem(var1932);
                        case Skin(var1934):
                            var102 = Assets.getItem(var1934);
                        case Head(var1936):
                            var102 = Assets.getItem(var1936);
                        case Aspect(var1938):
                            var102 = Assets.getItem(var1938);
                        case BossRushStatueUnlock(var1940):
                            var102 = Assets.getItem(var1940);
                    }
                } else {
                    var102 = noIcon;
                }
                var1914.push({ icon: var102, str: Std.string(var1911), c: 16777215 });
                continue;}
            switch(cast(l.kind,Int)){
                case 0:
                    item=this.weaponPool.draw();
                case 1:
                    item=this.activePool.draw();
                case 2:
                    var var1970: Rand;
                    var var1971: Float;
                    var var1973: Float;
                    var var1975: Float;
                    var var1976: Int;
                    var var1978: Int;
                    var var1980: Int;
                    var var1983: tool.InventItem;
                    item=if((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled) null else this.rseed.random(2)==0?this.weaponPool.draw():this.activePool.draw();
                case 3:
                    item=
                    if (pr.Game.ME != null && pr.Game.ME.data._twitchMode && Std.int(cast 0) > 0 && pr.Game.ME != null && pr.Game.ME.data.twitchTalismanAffix) {
                        this.pickAny(1, 1, 0);
                    } else {
                        this.talismanPool.draw();
                    };
                case 4:
                    var var20:String;                    var var2007: Int = 0;
                    while (true) {
                        if (var2007 >= ups.length) {
                            break;
                        }
                        item = ups[var2007];
                        var2007++;
                        var iKind2: tool.InventItemKind = item.kind;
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
                        var var2039=(pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll)?"TwitchAnyUp":(this.lInfos.group==4?"AllUp":"AnyUp");
                        if (var20 == var2039) {
                            ups.remove(item);
                            break;
                        }
                    }
                    var var2056=(pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll)?"TwitchAnyUp":(this.lInfos.group==4?"AllUp":"AnyUp");
                    item=tool.InventItem.fromItem(var2056,null);
            }
            if (item != null) {
                this.finalizeItem(item, null, (null:Room), null);
                var var2079:Dynamic="Level forced ["+Data.Level_specificLoots_kind.NAMES[cast(l.kind,Int)]+"] added in "+Std.string(r1);
                var noIcon:h2d.Tile=null;var var102:h2d.Tile;var var2082: Null<Int> = 65535;
                if (var2082 == null) {
                    var2082 = 16777215;
                }
                var2086 = cast level.LootGen.LAST_LOG;
                if (item != null) {
                    var kind3: tool.InventItemKind = item.kind;
                    switch (kind3) {
                        case Weapon(var2089):
                            var102 = Assets.getItem(var2089);
                        case Active(var2091):
                            var102 = Assets.getItem(var2091);
                        case Talisman(var2093):
                            var102 = Assets.getItem(var2093);
                        case BagItem(var2095):
                            var102 = Assets.getItem(var2095);
                        case __D_Passive:
                            var102 = null;
                        case Consumable(var2098):
                            var102 = Assets.getItem(var2098);
                        case PreciousLoot(var2100):
                            var102 = Assets.getItem(var2100);
                        case Meta(var2102):
                            var102 = Assets.getItem(var2102);
                        case Perk(var2104):
                            var102 = Assets.getItem(var2104);
                        case Skin(var2106):
                            var102 = Assets.getItem(var2106);
                        case Head(var2108):
                            var102 = Assets.getItem(var2108);
                        case Aspect(var2110):
                            var102 = Assets.getItem(var2110);
                        case BossRushStatueUnlock(var2112):
                            var102 = Assets.getItem(var2112);
                    }
                } else {
                    var102=noIcon;
                }
                var2086.push({ icon: var102, str: Std.string(var2079), c: cast(var2082, Int) });
                this.addFreeItemIn(r1, item);
            } else {
                level.LootGen.LAST_LOG.push({icon:null,str:" >>> ERROR: "+Std.string("Cannot force item "+l.kind),c:16711680});
                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
            }
        }
        var dh11: tool.DecisionHelper<Dynamic>;
        if (this.lInfos.group == 4) {
            var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
            {var noItem:tool.InventItem=null;var noIcon:h2d.Tile=null;var var102:h2d.Tile;var var2199: Null<Int> = 35583;
                if (var2199 == null) {
                    var2199 = 16777215;
                }
                var var2203=level.LootGen.LAST_LOG;
                if(noItem!=null){
                    var kind4: tool.InventItemKind = noItem.kind;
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
                    var102 = noIcon;
                }
                var2203.push({ icon: var102, str: "ScoreMultiplier DROPPED:", c: cast(var2199, Int) });}
            var i1001 = 0;
            while (i1001 < 8) {
                i1001++;
                var chooser=new tool.DecisionHelper<Room>(lootRooms);chooser.keepOnly(function(r)return r.rType=="Combat");for(k in 0...chooser.elementsCount){if(!chooser.all[k].out){var r=chooser.all[k].item;var row=chooser.all[k];var score=row.score;var n:Null<Int>=owner.occupiedRooms.exists(r)?owner.occupiedRooms.get(r):0;row.score=score+ -cast(n,Int)*2;}}chooser.score(function(r)return owner.rseed.rand());var r1=chooser.getBest();
                if (r1 == null) {
                    var noItem:tool.InventItem=null;var noIcon:h2d.Tile=null;var var102:h2d.Tile;var var2316=level.LootGen.LAST_LOG;
                    if(noItem!=null){
                        var kind5: tool.InventItemKind = noItem.kind;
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
                        var102 = noIcon;
                    }
                    var2316.push({ icon: var102, str: "No room for specific loot ComboMultDrop", c: 16777215 });
                    continue;}
                var i1: tool.InventItem = tool.InventItem.fromItem("ComboMultDrop", null);
                this.finalizeItem(i1,null,(null:Room),null);var var2362:Dynamic="Specific loot "+Std.string(i1)+" forced in "+Std.string(r1);var noIcon:h2d.Tile=null; var var102:h2d.Tile;
                var var2365: Null<Int> = 65535;
                if (var2365 == null) {
                    var2365 = 16777215;
                }
                var2369 = cast level.LootGen.LAST_LOG;
                if (i1 != null) {
                    var i1Kind: tool.InventItemKind = i1.kind;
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
                    var102=noIcon;
                }
                var2369.push({ icon: var102, str: Std.string(var2362), c: cast(var2365, Int) });
                this.addFreeItemIn(r1, i1);
            }
        }
        this.rseed = new Rand(this.baseSeed + 42);
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + "SCROLLS" + " ============================================================", c: 16777215 });
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        var existingScrollRooms:Array<Room>=new Array();
        var canHostScroll: ((Room) -> Bool) = function(r: Room): Bool {
            if (r.spawnDistance >= 2 && r.rGroup != 6 && r.rGroup != 7 && r.rGroup != 9 && r.rGroup != 10 && r.rGroup != 8 && r.rGroup != 11 && (this.lInfos.id == "PrisonCourtyard" || !r.hasParents("LadderGate", true)) && (this.lInfos.id == "Crypt" || !r.hasParents("TeleportGate", true)) && !r.hasParents("WallJumpGate", true) && (this.lInfos.id == "SewerDepths" || !r.hasParents("BreakableGroundGate", true)) && !r.hasParents("TimedDoor", true) && (this.isBank && !r.hasParents("NoScrollsParent", true) && r.rGroup != 111 || !this.isBank)) {
                return !r.isInZBranch();
            }
            return false;
        };
        var scrollMobs: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        var var2437: Array<{ var m: Mob; var r: Room; }> = ([] : Array<{ var m: Mob; var r: Room; }>);
        for (var122 in this.mobs) {
            var mobById: haxe.ds.StringMap<Dynamic> = Data.mob.byId;
            if ((cast mobById.get(var122.m.kind) : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).canBeElite && !var122.m.inShrine && !var122.m.inEgg && !var122.m.inStone && !var122.m.boss && canHostScroll(var122.r)) {
                var2437.push(var122);
            }
        }
        scrollMobs = var2437;
        var scrollMobsCount=0;
        for (i in ups) {
            var tries: Int = 100;
            while (true) {
                if(this.lFlags & (1 << ((5:Int)))!=0&&scrollMobs.length>0){var m:{var m:Mob;var r:Room;}=this.rseed.arraySplice(scrollMobs);m.m.loots.push(LootType.InvItem(i));
                    var var2494:Dynamic="Added scroll "+Std.string(i)+" on mob "+Std.string(m);
                    var noItem:tool.InventItem=null;var noIcon:h2d.Tile=null;var var102:h2d.Tile;var var2498=level.LootGen.LAST_LOG;
                    if(noItem!=null){
                        var kind6: tool.InventItemKind = noItem.kind;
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
                        var102 = noIcon;
                    }
                    var2498.push({ icon: var102, str: Std.string(var2494), c: 16777215 });
                    break;
                }
                var rlist1=new RandList(this.rseed.random,cast (null:Array<Void->Bool>));
                var127 = function(): Bool {
                    var var35:h2d.Tile;var dh=new tool.DecisionHelper<Room>(lootRooms); dh.keepOnly(canHostScroll);dh.remove(function(r)return r.spawnDistance<=2||r.isInZBranch()); for(sr in existingScrollRooms){dh.score(function(r){var d=r.calcDistanceCond((v1)->v1==sr);return d<=1?-10.0:d>2?3.0:0.0;});} for(k in 0...dh.elementsCount){if(!dh.all[k].out){var r=dh.all[k].item; var row=dh.all[k];var score=row.score;var a:Null<Int>=this.occupiedRooms.exists(r)?this.occupiedRooms.get(r):0;row.score=score+ -cast(a,Int)*10;}} dh.score(function(r)return r.spawnDistance<=4?-5.0:0.0); dh.score(function(r)return this.rseed.rand());
                    var r: Room = dh.getBest();
                    if (r == null) {
                        var noItem:tool.InventItem=null;var noIcon:h2d.Tile=null;var var202: Null<Int> = 16711680;
                        if (var202 == null) {
                            var202 = 16777215;
                        }
                        var var204=level.LootGen.LAST_LOG;
                        if(noItem!=null){
                            var kind2: tool.InventItemKind;
                            kind2=noItem.kind;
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
                            var35=noIcon;
                        }
                        var204.push({ icon: var35, str: "No valid room for upgrade", c: cast(var202, Int) });
                        return false;
                    }
                    if (this.addFreeItemIn(r, i)) {
                        existingScrollRooms.push(r);
                        this.finalizeItem(i,null,r,null);
                        return true;
                    }
                    return false;
                };
                rlist1.add(var127, 60);
                if (scrollMobs.length > 0) {
                    var2539 = function(): Bool {
                        var var7: String;
                        var var23:h2d.Tile;
                        var kind2: tool.InventItemKind = i.kind;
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
                        var m: { var m: Mob; var r: Room; } = this.rseed.arraySplice((cast scrollMobs : Array<Dynamic>));
                        m.m.loots.push(LootType.InvItem(i));
                        existingScrollRooms.push(m.r);
                        var var61: Dynamic = 'Added scroll ${Std.string(i)} on mob ${Std.string(m.m)} in ${Std.string(m.r)}';
                        var noIcon:h2d.Tile=null;var var20: Null<Int> = 16755370;
                        if (var20 == null) {
                            var20 = 16777215;
                        }
                        var var64=level.LootGen.LAST_LOG;
                        if (i != null) {
                            var kind3: tool.InventItemKind = i.kind;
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
                            var23=noIcon;
                        }
                        var64.push({ icon: var23, str: Std.string(var61), c: cast(var20, Int) });
                        scrollMobsCount++;
                        return true;
                    };
                    var var2548: Null<Int>;
                    if (scrollMobsCount == 0) {
                        var2548 = 5;
                    } else {
                        if (scrollMobsCount == 1) {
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
                if (tries-- <= 0) {
                    break;
                }
            }
            upgrades++;
        }
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        level.LootGen.LAST_LOG.push({icon:null,str:"====== "+"MARKER RELATED LOOTS"+" ============================================================",c:16777215});
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        for (room in this.rooms) {
            var armoryCheck=!this.armory||room.rTemplate=="PrisonArmory"||room.rTemplate=="TrainingArmory";
            for (marker in (cast room.markers : Array<Marker>)) {
                var var2606: Int = room.x + marker.cx;
                var var2608=room.y+marker.cy;
                switch(marker.kind){
                    case "CellShrine":
                        var ncells=
                        if (room.rType == "TimedTreasure") {
                            var rseed10: Rand = this.rseed;
                            var var49=Std.int((5:Float));var var66=Std.int((7:Float));
                            var var2645: Float = (rseed10.seed * 16807.0) % 2147483647.0;
                            rseed10.seed = var2645;
                            (var49 + (Std.int(var2645) & 1073741823) % ((var66-var49+1):Int)) * this.lootLevel;
                        } else {
                            if(room.rGroup==49){
                                var rseed11: Rand = this.rseed;
                                var var49=Std.int((5:Float));var var66=Std.int((7:Float));
                                var var2661: Float = (rseed11.seed * 16807.0) % 2147483647.0;
                                rseed11.seed = var2661;
                                (var49 + (Std.int(var2661) & 1073741823) % ((var66-var49+1):Int));
                            } else {
                                var rseed12: Rand = this.rseed;
                                var var49=Std.int((5:Float));var var66=Std.int((7:Float));
                                var var2677: Float = (rseed12.seed * 16807.0) % 2147483647.0;
                                rseed12.seed = var2677;
                                var var2685=(var49 + (Std.int(var2677) & 1073741823) % ((var66-var49+1):Int));
                                var var2689: Float = this.lootLevel * 0.5;
                                var var2696: Int;
                                if (var2689 > 0.0) {
                                    var var2693: Int = Std.int(var2689 + 0.5);
                                    var2696 = (var2693 < var2689 ? var2693 + 1 : var2693);
                                } else {
                                    if (var2689 < 0.0) {
                                        var var2700: Int = Std.int(var2689 - 0.5);
                                        var2696 = (var2700 < var2689 ? var2700 + 1 : var2700);
                                    } else {
                                        var2696 = 0;
                                    }
                                }
                                var2685 * var2696;
                            }
                        };
                        if (room.rTemplate == "BaseZChallengeTreasure") {
                            ncells=Std.int((20:Float));
                        }
                        if (marker.customId != null && marker.customId != "") {
                            var parseInt2: Null<Int> = Std.parseInt(marker.customId);
                            ncells=cast(parseInt2,Int);
                        }
                        var var2712: Null<Int> = ncells;
                        this._registerCells(var2712, room.rType);
                        room.loots.push(RoomLoot.Cells(ncells));
                    case "FixedBlueprint":
                        if (marker.itemId == null) {
                            throw "Missing FixedBlueprint itemId in room " + Std.string(room);
                        }
                        var roomMap2: LevelMap = room.map;
                        this.addBlueprintAt(roomMap2, var2606, var2608, marker.itemId, (marker.customId == null || marker.customId.toLowerCase() != "noitem"), (marker.customId!=null&&marker.customId.toLowerCase()=="noreplacement"));
                    case "FixedLoot":
                        if (marker.itemId == null) {
                            throw "Missing FreeLoot itemId in room " + Std.string(room);
                        }
                        var i2: tool.InventItem = tool.InventItem.fromItem(marker.itemId, null);
                        this.finalizeItem(i2, null, (null:Room), null);
                        if (marker.customId != null) {
                            var affixes: Array<String> = marker.customId.split(",");
                            for(affixName in affixes){var wasFound=false;var aff=(cast Data.affix.all:Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }>);var idx=0;while(idx<aff.length){var a=aff[idx++];
                                    if (a.id == affixName) {
                                        if(i2.canReceiveAffix(a.id)){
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
                        {                    var markerItemId3: String = marker.itemId;
                            if (markerItemId3 != null) {
                                switch (markerItemId3) {
                                    case "StartBow":
                                        if((this.user!=null&&!this.user.itemMeta.hasUnlockedItem("RandomBow"))||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomBow")))continue;
                                    case "StartShield":
                                        if((this.user!=null&&!this.user.itemMeta.hasUnlockedItem("RandomShield"))||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomShield")))continue;
                                    case "StartSword":
                                        if((this.user!=null&&!this.user.itemMeta.hasUnlockedItem("RandomCC"))||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomCC")))continue;
                                }
                            }}
                        var i3: tool.InventItem = tool.InventItem.fromItem(marker.itemId, null);
                        this.finalizeItem(i3, null, (null:Room), null);
                        this.addItemInHiddenBlockAt(room.map, i3, var2606, var2608);
                    case "RandomActivable":
                        if((!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)){
                            var item1: tool.InventItem = null;
                            if (this.user != null) {
                                var all:Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>=[];for(var2864 in (cast Data.item.all:Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>)){var var2919:Bool;if(var2864.droppable&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked(var2864.id))&&owner.user.itemMeta.hasUnlockedItem(var2864.id)&&(var2864.group==1||var2864.group==3||var2864.group==0)){var var135:Array<RoomLoot>=[];for(var2894 in room.loots){var var2917:Bool;switch(var2894){
                                                case FreeItem(enumParam4375,enumParam4374,var2899,check):var var2579:String;switch(var2899.kind){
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
                                            if(var2917)var135.push(var2894);} var2919=var135.length==0;}else var2919=false;if(var2919)all.push(var2864);}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id,null));var chooser=new tool.DecisionHelper<tool.InventItem>(allItems);chooser.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);chooser.score(function(candidate)return owner.rseed.rand());item1=chooser.getBest();
                            }
                            if (item1 != null) {
                                this.finalizeItem(item1, null, (null:Room), null);
                                item1.addAffix("StartItem");
                                this.addFreeItemAt(room, var2606, var2608, item1, null);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random shield", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                    case "RandomHeal":
                        var i4=this.pickHealing(100,15,true);
                        this.finalizeItem(i4, null, (null:Room), null);
                        this.addFreeItemAt(room, var2606, var2608, i4, null);
                    case "RandomLoot":
                        if(!this.hasItemAt(room,var2606,var2608)){
                            var item2=this.pickAny(2,3,0);
                            if (item2 != null) {
                                var iLevelBonus: Null<Int>;
                                if (room.genData.itemLevelBonus != null) {
                                    iLevelBonus = room.genData.itemLevelBonus;
                                } else {
                                    iLevelBonus=0;
                                }
                                if (room.rType == "BuyableTreasure") {
                                    if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).chargedObjectDisabled){this.finalizeItem(item2,iLevelBonus,room,["moneyDoor"]);this.addFreeItemAt(room,var2606,var2608,item2,null);}else{level.LootGen.LAST_LOG.push({icon:null,str:" >>> ERROR: "+Std.string("Cannot add buyable loot at "+var2606+" - "+var2608),c:16711680});var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}}}else{if(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).freeObjectDisabled){if(room.rGroup==6)this.finalizeItem(item2,iLevelBonus,room,["needLadder"]);else if(room.rGroup==7)this.finalizeItem(item2,iLevelBonus,room,["needTeleport"]);else this.finalizeItem(item2,iLevelBonus,room,null);this.addFreeItemAt(room,var2606,var2608,item2,null);}
                                }
                            } else {
                                level.LootGen.LAST_LOG.push({icon:null,str:" >>> ERROR: "+Std.string("Cannot add random loot at "+var2606+" - "+var2608),c:16711680});var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                    case "RandomMinorGem":
                        if(!this.hasItemAt(room,var2606,var2608)){
                            var gem1: tool.InventItem = tool.InventItem.fromItem((this.rseed.rand() < 0.5 ? "SmallGem" : "MinorGem"), null);this.finalizeItem(gem1,null,room,["LdMinor"]);
                            this.addFreeItemAt(room, var2606, var2608, gem1, null);}
                    case "RandomMinorLoot":
                        if(!this.hasItemAt(room,var2606,var2608)){
                            if(this.rseed.rand()<0.3){var item3=this.pickAny(2,2,0);
                                if (item3 != null) {
                                    this.finalizeItem(item3, null, room, null);
                                    this.addFreeItemAt(room, var2606, var2608, item3, null);
                                } else {
                                    level.LootGen.LAST_LOG.push({icon:null,str:" >>> ERROR: "+Std.string("Cannot add random minor loot at "+var2606+" - "+var2608),c:16711680});var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                                }
                            } else {
                                var gem2: tool.InventItem = tool.InventItem.fromItem((this.rseed.rand() < 0.1 ? "BigGem" : "MediumGem"), null);this.finalizeItem(gem2,null,room,["LdMinor"]);
                                this.addFreeItemAt(room, var2606, var2608, gem2, null);
                            }}
                    case "StartAmulet":
                        if(this.user.br_numActivated()>0&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)){
                            var item4: tool.InventItem = null;
                            if (this.user != null) {
                                var all:Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>=[];for(var3298 in (cast Data.item.all:Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>)){if (var3298.droppable && var3298.group == 7 && (owner.user.itemMeta.hasUnlockedItem(var3298.id) || owner.lInfos.group == 4)) {all.push(var3298);}}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id,null));var chooser=new tool.DecisionHelper<tool.InventItem>(allItems);chooser.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);chooser.score(function(candidate)return owner.rseed.rand());item4=chooser.getBest();
                            }
                            if (item4 != null) {
                                this.finalizeItem(item4, null, (null:Room), null);
                                item4.addAffix("StartItem");
                                this.addFreeItemAt(room, var2606, var2608, item4, this.armory);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random amulet", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                    case "StartBow":
                        if((!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)){
                            var item5: tool.InventItem = null;
                            var var3458: cdb.Types.IndexId<Dynamic, Dynamic>;
                            var var3459: Array<Dynamic>;
                            var var3460: Array<Dynamic>;
                            var var3462: hl.NativeArray<Dynamic>;
                            var var3463: Dynamic;
                            var var3480: CustomGameData;
                            var var3498: hl.NativeArray<tool.InventItem>;
                            var var3501: hl.NativeArray<Dynamic>;
                            var var3502: Dynamic;
                            var var3506: Array<tool.InventItem>;
                            var var3507: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var var3509: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var var3513: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var var3515: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var var3518: Float;
                            var var3519: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var var3521: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var var3524: Dynamic;
                            var var3525: tool.InventItem;
                            var var3529: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var var3531: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var var3535: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var var3537: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var var3540: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var var3542: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var var3545: Dynamic;
                            var var3547: Rand;
                            var var3548: Float;
                            var var3550: Float;
                            var var3552: Float;
                            if(this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomBow"))&&this.user.itemMeta.hasUnlockedItem("RandomBow")&&armoryCheck){
                                var all:Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>=[];for(var3461 in (cast Data.item.all:Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>)){if(var3461.droppable&&var3461.group==5&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked(var3461.id))&&(owner.armory||!level.LootGen.isDualWeapon(var3461)||(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null))&&(owner.user==null||owner.user.itemMeta.hasUnlockedItem(var3461.id)||owner.lInfos.group==4)){{all.push(var3461);}}}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id,null));var chooser=new tool.DecisionHelper<tool.InventItem>(allItems);chooser.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);chooser.score(function(candidate)return owner.rseed.rand());item5=chooser.getBest();
                            }else if(armoryCheck)item5=tool.InventItem.fromItem("StartBow",null);
                            if (item5 != null) {
                                this.finalizeItem(item5, null, (null:Room), null);
                                item5.addAffix("StartItem");
                                this.addFreeItemAt(room, var2606, var2608, item5, null);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random bow", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                    case "StartCC":
                        if(this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomCC"))&&(this.user.itemMeta.hasUnlockedItem("RandomCC")||this.lInfos.group==4)&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)&&armoryCheck){
                            var all:Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>=[];for(var3654 in (cast Data.item.all:Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>)){if(var3654.droppable&&var3654.group==4&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked(var3654.id))&&(owner.armory||!level.LootGen.isDualWeapon(var3654)||(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null))&&(owner.user==null||owner.user.itemMeta.hasUnlockedItem(var3654.id)||owner.lInfos.group==4)){var canDrop=function():Bool{ var var14: String; var lInfosGroup: Int = owner.lInfos.group; if (lInfosGroup != 4) { return true; } for (var9 in owner.regLoots) { var iKind: tool.InventItemKind; iKind = var9.i.kind; switch (iKind) { case Weapon(enumParam35): var14 = enumParam35; case Active(enumParam36): var14 = enumParam36; case Talisman(enumParam37): var14 = enumParam37; case BagItem(enumParam38): var14 = enumParam38; case __D_Passive: var14 = null; case Consumable(enumParam39): var14 = enumParam39; case PreciousLoot(enumParam40): var14 = enumParam40; case Meta(enumParam41): var14 = enumParam41; case Perk(enumParam42): var14 = enumParam42; case Skin(enumParam43): var14 = enumParam43; case Head(enumParam44): var14 = enumParam44; case Aspect(enumParam45): var14 = enumParam45; case BossRushStatueUnlock(enumParam46): var14 = enumParam46; } if (var14 == var3654.id) { return false; } } return true;};if(canDrop()){all.push(var3654);}}}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id,null));var chooser=new tool.DecisionHelper<tool.InventItem>(allItems);chooser.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);chooser.score(function(candidate)return owner.rseed.rand());item=chooser.getBest();
                            if (item != null) {
                                this.finalizeItem(item, null, (null:Room), null);
                                item.addAffix("StartItem");
                                this.addFreeItemAt(room, var2606, var2608, item, null);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random sword", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }
                        }
                    case "StartShield":
                        if((!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)){
                            var item6: tool.InventItem = null;
                            var var3845: CustomGameData;
                            var var3846: CGPreset;
                            var var3851: cdb.Types.IndexId<Dynamic, Dynamic>;
                            var var3852: Array<Dynamic>;
                            var var3853: Array<Dynamic>;
                            var var3855: hl.NativeArray<Dynamic>;
                            var var3856: Dynamic;
                            var var3873: CustomGameData;
                            var var3891: hl.NativeArray<tool.InventItem>;
                            var var3894: hl.NativeArray<Dynamic>;
                            var var3895: Dynamic;
                            var var3899: Array<tool.InventItem>;
                            var var3900: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var var3902: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var var3906: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var var3908: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var var3911: Float;
                            var var3912: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var var3914: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var var3917: Dynamic;
                            var var3918: tool.InventItem;
                            var var3922: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var var3924: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var var3928: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var var3930: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var var3933: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            var var3935: tool.DecisionHelper.DecisionElement<Dynamic>;
                            var var3938: Dynamic;
                            var var3940: Rand;
                            var var3941: Float;
                            var var3943: Float;
                            var var3945: Float;
                            if(this.user!=null&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked("RandomShield"))&&this.user.itemMeta.hasUnlockedItem("RandomShield")&&(this.lInfos.group!=4||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).getPreset()!=CGPreset.GlassNinja)&&armoryCheck){
                                var all:Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>=[];for(var3854 in (cast Data.item.all:Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>)){if(var3854.droppable&&var3854.group==6&&(!(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)||!((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).itemIsLocked(var3854.id))&&(owner.armory||!level.LootGen.isDualWeapon(var3854)||(pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null))&&(owner.user==null||owner.user.itemMeta.hasUnlockedItem(var3854.id)||owner.lInfos.group==4)){{all.push(var3854);}}}var allItems:Array<tool.InventItem>=[];for(ent in all)allItems.push(tool.InventItem.fromItem(ent.id,null));var chooser=new tool.DecisionHelper<tool.InventItem>(allItems);chooser.score(function(candidate)return !owner.isUnique(candidate)?-10.0:0.0);chooser.score(function(candidate)return owner.rseed.rand());item6=chooser.getBest();
                            }else if(armoryCheck)item6=tool.InventItem.fromItem("StartShield",null);
                            if (item6 != null) {
                                this.finalizeItem(item6, null, (null:Room), null);
                                item6.addAffix("StartItem");
                                this.addFreeItemAt(room, var2606, var2608, item6, null);
                            } else {
                                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Cannot add the start random shield", c: 16711680 });
                                var title:String=null;if(title==null){level.LootGen.LAST_LOG.push({icon:null,str:"------------------------------------------------------",c:4935796});}else{level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:"====== "+title+" ============================================================",c:16777215});level.LootGen.LAST_LOG.push({icon:null,str:" ",c:16777215});}
                            }}
                }
            }
        }
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + "FORGE UPGRADES & LEGENDARIES" + " ============================================================", c: 16777215 });
        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        if (this.user != null) {
            var var4054: Int;
            var var4070: CustomGameData;
            var var61: Array<Float>;
            var var4071: Float;
            var var4083: CustomGameData;
            var var4084: Array<Float>;
            var var4094: hl.NativeArray<Dynamic>;
            var var4095: Dynamic;
            var var4109: Rand;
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
            var var4176: tool.InventItemKind;
            var var4209: Rand;
            var var4211: Dynamic;
            var var152: MerchantData;
            var old: Int;
            if(this.user.itemMeta.f_getIngameLootRatio(1)>0.0||((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).hasCustomForgePrct())){
                var maxUpLevelOnStartItems=this.user==null?1:this.user.br_getMaxUpLevelForStartItems();
                for(up in 1...this.user.itemMeta.f_getMaxUpgradeLevel()+1){
                    var r:Float;if((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)&&((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).prctForge[up-1]>=0.0)r=((pr.Game.ME!=null&&pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).prctForge[up-1];else r=this.user!=null?this.user.itemMeta.f_getIngameLootRatio(up):0.0;
                    if (r <= 0.0) {
                        continue;
                    }
                    var upLoots:Array<{var i:tool.InventItem;var r:Room;var tags:haxe.ds.StringMap<Dynamic>;}> = [];for(var144 in this.regLoots){if (var144.i.getUpgradeLevel() <= up && var144.i.canReceiveAffix("QualityUp") && !var144.i.hasAffix("Legendary") && !var144.i.hasAffix("Cursed") && !var144.i.hasTag("RustyItem") && !var144.i.hasTag("DualWeaponOffhand") && (maxUpLevelOnStartItems >= up || !var144.i.hasAffix("StartItem"))) {upLoots.push(var144);}}Lib.shuffleArray(upLoots,this.rseed.random);var n=Std.int(r*upLoots.length);
                    {var var4136="Applying upgrade "+up+" ("+Lang.getRawItemUpgradeSuffix(up,false)+") to "+n+"/"+upLoots.length+" items (";
                        var4138 = r * 100.0;
                        var digits:Null<Int>=1;if(digits==null)digits=2;var var66=cast(digits,Int);
                        if (var66 <= 0) {
                            var4144 = (var4138 > 0.0 ? var4138 + 0.5 : (var4138 < 0.0 ? var4138 - 0.5 : 0.0));
                            var var74 = Std.int(var4144);
                            var4147 = var74;
                            var4148 = var4147;
                        } else {
                            var var4151=Math.pow(10.0,var66);
                            var4152 = var4138 * var4151;
                            var4155 = (var4152 > 0.0 ? var4152 + 0.5 : (var4152 < 0.0 ? var4152 - 0.5 : 0.0));
                            var var74 = Std.int(var4155);
                            var4158 = var74;
                            var4148 = var4158 / var4151;
                        }
                        var var4166:Dynamic=var4136+var4148+"%)";var noItem:tool.InventItem=null;var var102:h2d.Tile;var var4170=Assets.gameElements.getTile("itemUpgrade",up-1);var var4172:Null<Int>=16773905;
                        if (var4172 == null) {
                            var4172 = 16777215;
                        }
                        var var4175=level.LootGen.LAST_LOG;
                        if(noItem!=null){
                            var4176 = noItem.kind;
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
                        var4175.push({ icon: var102, str: Std.string(var4166), c: cast(var4172, Int) });}
                    while(n>0&&upLoots.length>0){var l1:{var i:tool.InventItem;var r:Room;var tags:haxe.ds.StringMap<Dynamic>;}=this.rseed.arraySplice(upLoots);this.upgradeAndRerollItem(l1.i,up);for(s in this.shops)for(mi in s.m.items)if(mi.i==l1.i){var old=mi.p;mi.p=mi.i.getDefaultPriceWithAffixes();}
                        n--;
                    }
                }
            }
        }
        if(this.lFlags & (1 << (0:Int)) == 0 && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.legendariesDisabled)) {
            this.generateLegendaries();
        }
        if(this.lFlags & (1 << (4:Int)) == 0){
            var gen:Null<Int>=null;var loot:Null<Int>=null;var game:Null<Int>=null;var var154:Null<Int>=0;var visual:Null<Int>=null;
            var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
            var var4261: Bool;
            if (gen != null) {
                var4261 = lInfosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
            } else {
                if (loot != null) {
                    var4261 = lInfosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
                } else {
                    if (game != null) {
                        var4261 = lInfosFlagsProps.gameplayFlags & 1 << cast(game, Int) != 0;
                    } else {
                        if (var154 != null) {
                            var4261 = lInfosFlagsProps.metaFlags & 1 << cast(var154, Int) != 0;
                        } else {
                            if(visual!=null)var4261=lInfosFlagsProps.visualFlags & 1 << cast(visual,Int) != 0;else var4261=true;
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
                var var57: Int = (this.user.br_hasDifficultyBonus() ? Std.int(cast 3) : Std.int(cast 2));
                this.upgradeAndRerollItem(item, var57);
            }
            content.push(item);
        } else {
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No item available for this cursed chest", c: 16711680 });
            if (null == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            }
        }
        var var107: String = (pr.Game.ME != null && pr.Game.ME.data._twitchMode && pr.Game.ME != null && pr.Game.ME.data.twitchCommunityScroll ? "TwitchAnyUp" : (this.lInfos.group == 4 ? "AllUp" : "AnyUp"));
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
                    this.finalizeLegendaryItem(item, Std.int(cast 2), (null : level.Room), null);
                    var77 = Std.int(rect.cx + rect.wid * 0.5);
                    var83 = items.length - 1;
                    this.addFreeItemAt(room, Std.int(var77 - wid * 0.5 + wid * j / (var83 < 1.0 ? 1.0 : var83)), rect.cy + rect.hei - 1, item, true);
                    j++;
                }
        }
    }

    public function fillMandatoryLootsInLoreRooms(room: Room): Void {
        if (room.rTemplate == "DookuCastleMedusaTreasure") {
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                var var29: CustomGameData = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null);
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
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            var loots: Array<tool.InventItem> = pr.Game.ME.bossRush.getRewardLoots();
            room.loots.push(RoomLoot.Chest(loots, false));
        } else {
            var rseed2: Rand = this.rseed;
            var var63: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var63;
            var items: Array<tool.InventItem>;
            var n: Int;
            var i: Int;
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
                var item: tool.InventItem;
                item = this.pickAny(1, 1, 0);
                var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                if (item == null && bonusItems == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No item available for this chest", c: 16711680 });
                    if (null == null) {
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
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
                var rseed3: Rand;
                rseed3 = this.rseed;
                var var219: Float;
                var219 = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = var219;
                if (((Std.int(var219) & 1073741823) : Int) % 10007 / 10007.0 < 0.15 && this.lInfos.group != 4 || this.isBank) {
                    if (this.isBank) {
                        if (Data.truelle == null) {
                            c = null;
                        } else {
                            c = Data.truelle.byId.get("U28_BankTreasureChest");
                        }
                        var var237: Float;
                        if (c == null) {
                            var237 = 0.0;
                        } else {
                            var cValue1: Dynamic;
                            cValue1 = c.value1;
                            if (cValue1 == null) {
                                var237 = 0.0;
                            } else {
                                var typeof2: Type.ValueType;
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
                                                var var337: String = (cValue1 == null ? null : Std.string(cValue1));
                                                var237 = cast(Std.parseInt("0x" + var337.substr(1, 999)), Int);
                                            }
                                        } else {
                                            var var47: Array<Float>;
                                            var47 = cValue1;
                                            var rangeRng: libs.Rand = null;
                                            if (var47.length == 1) {
                                                if (Cdb.NO_RANDOM) {
                                                    var237 = var47[0];
                                                } else {
                                                    var var256: Float;
                                                    var256 = var47[0];
                                                    var var50: Float;
                                                    if (rangeRng == null) {
                                                        var50 = 0.9 + Math.random() * 0.20000000000000007;
                                                    } else {
                                                        var var266: Float;
                                                        var266 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                                        rangeRng.seed = var266;
                                                        var50 = 0.9 + ((Std.int(var266) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                    }
                                                    var var278: Float;
                                                    var278 = var256 * var50;
                                                    var var291: Float = (Type.typeof(var47[0]) == Type.ValueType.TInt ? Std.int((var278 > 0.0 ? var278 + 0.5 : (var278 < 0.0 ? var278 - 0.5 : 0.0))) : var278);
                                                    var237 = var291;
                                                }
                                            } else {
                                                if (rangeRng == null) {
                                                    var var294: Float;
                                                    var294 = var47[0];
                                                    var rangeUpper: Float = var47[1];
                                                    var237 = var294 + Math.random() * (rangeUpper - var294);
                                                } else {
                                                    var var310: Float;
                                                    var310 = var47[0];
                                                    var var318: Float;
                                                    var318 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                                    rangeRng.seed = var318;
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
        if (upLevel <= 0 || i.hasAffix("Legendary")) {
            return;
        }
        var keptAffixes: Array<String> = ([] : Array<String>);
        for (k in (cast i.affixes : Array<String>)) {
            var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataAffix = Data.affix;
            var byId2: haxe.ds.StringMap<Dynamic>;
            byId2 = dataAffix.byId;
            if ((cast byId2.get(k) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).keepOnReroll) {
                keptAffixes.push(k);
            }
        }
        this.itemGen.generateStats(i, this.user, upLevel, false, i.hasAffix("Colorless"), keptAffixes);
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
                    var old: Int;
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
        var clamped: Float = var15 < 0.0 ? 0.0 : (var15 > 1.0 ? 1.0 : var15);
        compensate = clamped;
        return p * cast(compensate, Float);
    }

    public function getFirstFreeItemDataIn(r: Room): tool.InventItem {
        for (l in r.loots) {
            var y: Int;
            var x: Int;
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
        var rlist: RandList = new RandList(this.rseed.random, cast null);
        rlist.add(tool.InventItem.fromItem(level.LootGen.getSmallHealingKind(), 1), chanceSmall);
        rlist.add(tool.InventItem.fromItem(level.LootGen.getLargeHealingKind(), 1), chanceLarge);
        var i: tool.InventItem = rlist.draw(null);
        if (this.user.br_hasInfection()) {
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).prctOfInfectedFood >= 0.0) {
            var var24: Bool;
            if (canBeInfected) {
                var rseed2: Rand;
                rseed2 = this.rseed;
                var var64: Float;
                var64 = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var64;
                var var70: Float;
                var70 = ((Std.int(var64) & 1073741823) : Int) % 10007 / 10007.0;
                var var80: CustomGameData;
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
                var propsPrct: Float;
                propsPrct = cast((cast Data.affix.byId.get("CleanFood") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
                if (propsPrct > 0.0) {
                    i.addAffix("CleanFood", true);
                }
            }
            } else {
                var var91: Rand = this.rseed;
                var var96: Float = (var91.seed * 16807.0) % 2147483647.0;
                var91.seed = var96;
                var r: Float = ((Std.int(var96) & 1073741823) : Int) % 10007 / 10007.0;
                if (canBeInfected && r < cast((cast Data.truelle.byId.get("InfectedFoodChance") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float)) {
                    i.addAffix("InfectedFood", true);
                } else {
                    var var122: Float = cast((cast Data.affix.byId.get("CleanFood") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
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
        var self = this;
        var all: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
        for (var16 in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>)) {
            var var25: Bool;
            if (var16.droppable) {
                var group2: Int = var16.group;
                if (prevIi._itemData == null) {
                    var var23:String;                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var prevIiKind: tool.InventItemKind = prevIi.kind;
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
            var var27: Bool;
            if (var25) {
                var var23:String;            var prevIiKind2: tool.InventItemKind = prevIi.kind;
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
            if (var27 && !(pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).itemIsLocked(var16.id)) && (var16.tier1 == mainTier || var16.tier2 == mainTier) && (self.user.itemMeta.hasUnlockedItem(var16.id) || self.lInfos.group == 4)) all.push(var16);
        }
        var allItems: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (var117 in (cast all : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>)) {
            allItems.push(tool.InventItem.fromItem(var117.id, null));
        }
        var dh: tool.DecisionHelper<tool.InventItem> = new tool.DecisionHelper<tool.InventItem>((cast allItems : Array<tool.InventItem>));
        for (var125 in 0...dh.elementsCount) {
            if (!dh.all[var125].out) {
                var var131: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var125];
                var131.score += (!self.isUnique(dh.all[var125].item) ? -10.0 : 0.0);
            }
        }
        for (var144 in 0...dh.elementsCount) {
            if (!dh.all[var144].out) {
                var var153: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var144];
                var unusedItem:tool.InventItem = dh.all[var144].item;
                var rseed2: Rand = self.rseed;
                var var167: Float = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var167;
                var153.score += ((Std.int(var167) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        var item: tool.InventItem = dh.getBest();
        if (item != null) {
            this.finalizeItem(item, (null:Null<Int>), (null:Room), (null:Array<String>));
            if (this.user != null) {
                var maxUpLevelOnStartItems: Int;
                var var221: CustomGameData;
                var var224: Float;
                var var237: CustomGameData;
                var r: Float;
                if (this.user.itemMeta.f_getIngameLootRatio(1) > 0.0 || (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).hasCustomForgePrct())) {
                    if (this.user == null) {
                        maxUpLevelOnStartItems = 1;
                    } else {
                        maxUpLevelOnStartItems = this.user.br_getMaxUpLevelForStartItems();
                    }
                    for (up in (1:Int)...4) {
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).prctForge[up - 1] >= 0.0) {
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
                        if (r < Math.random()) {
                            this.upgradeAndRerollItem(item, up);
                            break;
                        }
                    }
                }
            }
            item.addAffix("StartItem");
            return item;
        } else { return null; }
    }

    public function updateGlassNinjaItem(prevIi: tool.InventItem, mainTier: String): tool.InventItem {
        var id: String;
        switch (prevIi.kind) {
            case Weapon(v):
                id = v;
            case Active(v):
                id = v;
            case Talisman(v):
                id = v;
            case BagItem(v):
                id = v;
            case __D_Passive:
                id = null;
            case Consumable(v):
                id = v;
            case PreciousLoot(v):
                id = v;
            case Meta(v):
                id = v;
            case Perk(v):
                id = v;
            case Skin(v):
                id = v;
            case Head(v):
                id = v;
            case Aspect(v):
                id = v;
            case BossRushStatueUnlock(v):
                id = v;
        }
        var item: tool.InventItem = tool.InventItem.fromItem(id, null);
        if (item != null) {
            this.finalizeItem(item, null, (null : Null<Bool>), null, null);
            if (this.user != null) {
                if (this.user.itemMeta.f_getIngameLootRatio(1) > 0.0 || (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).hasCustomForgePrct())) {
                    var maxUpLevelOnStartItems: Int = this.user == null ? 1 : this.user.br_getMaxUpLevelForStartItems();
                    for (up in 1...4) {
                        var r: Float;
                        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).prctForge[up - 1] >= 0.0) {
                            r = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).prctForge[up - 1];
                        } else {
                            r = this.user != null ? this.user.itemMeta.f_getIngameLootRatio(up) : 0.0;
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
        var var14: String;
        var item: tool.InventItem = tool.InventItem.fromItem(id, null);
        item.setItemLevel(this.lootLevel);
        if (item.hasTag("DualWeaponBase")) {
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var itemKind: tool.InventItemKind;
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
        this.itemGen.generateStats(item, this.user, upLevel, (null : Array<String>));
        item.addAffix("StartItem");
        return item;
    }

    public function addGoldChestIn(r: Room, gold: Int): Bool {
        if (r != null && gold > 0) {
            var pt: tool.CPoint = this.pickLootPointIn(r);
            if (pt == null) {
                var var14: Dynamic;
                var14 = "Failed to add gold nugget in " + Std.string(r);
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(var14), c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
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
        level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "Tried to add gold nugget in null room", c: 16711680 });
        if (null == null) {
            level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
        } else {
            level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
            level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        }
        return false;
    }

    public function addItemInHiddenBlockInRoom(i: tool.InventItem, r: Room): Bool {
        var rBlockSpots: Array<{ var pf: Platform; var pt: tool.CPoint; }> = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
        for (var10 in this.hiddenBlockSpots) {
            var pfLMap: LevelMap;
            pfLMap = var10.pf.lMap;
            var ptCx: Int;
            ptCx = var10.pt.cx;
            var ptCy: Int;
            ptCy = var10.pt.cy;
            var var33: Int = (ptCx >= 0 && ptCx < pfLMap.wid && ptCy >= 0 && ptCy < pfLMap.hei ? pfLMap.cellToRoom[ptCx + ptCy * pfLMap.wid] : -1);
            if (var33 == r.id) {
                rBlockSpots.push(var10);
            }
        }
        return this.addItemInHiddenBlock(i, rBlockSpots) != null;
    }

    public function addItemInHiddenBlock(i: tool.InventItem, filteredSpots: Array<{ var pf: Platform; var pt: tool.CPoint; }>): Room {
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
            var r: Room;
            r = lMap.getRoomAt(s.pt.cx, s.pt.cy);
            if (r == null) {
                var var93: Dynamic = 'invalid hiddenBlock spot ${s.pt.cx},${s.pt.cy} for ${Std.string(i)}';
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> WARNING: " + Std.string(var93), c: 12658701 });
            } else {
                var pfLMap: LevelMap = s.pf.lMap;
                var var103: Int = s.pt.cx - 1;
                var ptCy: Int = s.pt.cy;
                var var118: Bool = (var103 >= 0 && var103 < pfLMap.wid && ptCy >= 0 && ptCy < pfLMap.hei ? pfLMap.collisions[var103 + ptCy * pfLMap.wid] & 1 != 0 : true);
                var inGround: Bool;
                if (var118) {
                    var pfLMap2: LevelMap;
                    pfLMap2 = s.pf.lMap;
                    var var123: Int;
                    var123 = s.pt.cx + 1;
                    var ptCy2: Int;
                    ptCy2 = s.pt.cy;
                    inGround = pfLMap2.hasColl(var123, ptCy2);
                } else {
                    inGround = false;
                }
                var dir: Int;
                if (inGround) {
                    dir = 0;
                } else {
                    var sPf3: Platform;
                    sPf3 = s.pf;
                    dir = (s.pt.cx < Std.int(sPf3.left + sPf3.wid * 0.5) ? 1 : -1);
                }
                var x: Int = s.pt.cx;
                var y: Int = s.pt.cy;
                var occupCells: haxe.ds.IntMap<Bool> = cast this.occupiedCells.get(lMap);
                var var174: Bool;
                if (!inGround) {
                    if (!occupCells.exists(x + y * lMap.wid)) {
                        var rseed2: Rand;
                        rseed2 = this.rseed;
                        var var162: Float;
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
                for (spot in this.hiddenBlockSpots) {
                    var var59: Bool;
                    if (spot != s) {
                        var pt2: tool.CPoint = spot.pt;
                        var otherPt: tool.CPoint = null;
                        var ptCx: Null<Float> = (s.pt.cx : Float);
                        var var209: Float;
                        if (otherPt != null) {
                            var cx2: Float;
                            cx2 = pt2.cx;
                            var cy3: Float;
                            cy3 = pt2.cy;
                            var cx3: Float;
                            cx3 = otherPt.cx;
                            var cy2: Float;
                            cy2 = otherPt.cy;
                            var209 = Math.sqrt((cx2 - cx3) * (cx2 - cx3) + (cy3 - cy2) * (cy3 - cy2));
                        } else {
                            var cx4: Float;
                            cx4 = pt2.cx;
                            var cy4: Float;
                            cy4 = pt2.cy;
                            var var214: Float;
                            var214 = cast(ptCx, Float);
                            var var215: Float;
                            var215 = y;
                            var209 = Math.sqrt((cx4 - var214) * (cx4 - var214) + (cy4 - var215) * (cy4 - var215));
                        }
                        var59 = var209 > 7.0;
                    } else {
                        var59 = false;
                    }
                    if (var59) {
                        tmp.push(spot);
                    }
                }
                if (tmp.length >= 10) {
                    this.hiddenBlockSpots = tmp;
                } else {
                    var tmp2: Array<{ var pf: Platform; var pt: tool.CPoint; }> = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
                    for (spot2 in this.hiddenBlockSpots) {
                        var var272: Bool;
                        if (spot2 != s) {
                            var pt3: tool.CPoint = spot2.pt;
                            var otherPt2: tool.CPoint = null;
                            var ptCx3: Null<Float> = (s.pt.cx : Float);
                            var var257: Float;
                            if (otherPt2 != null) {
                                var cx5: Float;
                                cx5 = pt3.cx;
                                var cy5: Float;
                                cy5 = pt3.cy;
                                var cx6: Float;
                                cx6 = otherPt2.cx;
                                var cy6: Float;
                                cy6 = otherPt2.cy;
                                var257 = Math.sqrt((cx5 - cx6) * (cx5 - cx6) + (cy5 - cy6) * (cy5 - cy6));
                            } else {
                                var cx7: Float;
                                cx7 = pt3.cx;
                                var cy7: Float;
                                cy7 = pt3.cy;
                                var var262: Float;
                                var262 = cast(ptCx3, Float);
                                var var263: Float;
                                var263 = y;
                                var257 = Math.sqrt((cx7 - var262) * (cx7 - var262) + (cy7 - var263) * (cy7 - var263));
                            }
                            var272 = var257 > 3.0;
                        } else {
                            var272 = false;
                        }
                        if (var272) {
                            tmp2.push(spot2);
                        }
                    }
                    if (tmp2.length >= 10) {
                        this.hiddenBlockSpots = tmp2;
                    }
                }
                return r;
            }
        }
        level.LootGen.LAST_LOG.push({ icon: null, str: " >>> WARNING: " + Std.string("no more hiddenBlockSpot available" + (hasForcedSubset ? " (using forced spot subset)" : "")), c: 12658701 });
        level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "ERROR: no room for it anywhere :(", c: 16711680 });
        if (null == null) {
            level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
        } else {
            level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================" , c: 16777215 });
            level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
        }
        return null;
    }

    public function addItemInHiddenBlockAt(map: LevelMap, i: tool.InventItem, cx: Int, cy: Int): Void {
        var r: Room = map.getRoomAt(cx, cy);
        var dir: Int = (map.hasColl(cx + 1, cy) ? -1 : 1);
        var var35: Int = cx - 1;
        var var17: Bool;
        if (!(map.hasColl(var35, cy + 1))) {
            var var53: Int = cx - 1;
            var17 = map.hasColl(var53, cy + 2);
        } else {
            var17 = true;
        }
        if (var17) {
            dir = -1;
        }
        r.loots.push(RoomLoot.HiddenBlock(cx, cy, dir, i));
    }

    public function addBlueprintAt(map: LevelMap, cx: Int, cy: Int, k: String, freeItemAsAlt: Bool, noAlt: Bool): Void {
        var r: Room = map.getRoomAt(cx, cy);
        var alt: tool.InventItem = null;
        if (!noAlt) {
            var var13: tool.InventItem;
            if (freeItemAsAlt) {
                var13 = this.pickAny(3, 4, 0);
                alt = var13;
            } else {
                var gems: RandList;
                gems = new RandList(this.rseed.random, cast null);
                gems.add("SmallGem", 5);
                gems.add("MediumGem", 10);
                var13 = tool.InventItem.fromItem(gems.draw(null), null);
                alt = var13;
            }
            if (alt == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string("No alt item for blueprint " + k), c: 16711680 });
                var section: String = null;
                if (section == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + section + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                }
                return;
            }
            this.finalizeItem(var13, null, r, ["LdMinor"]);
        }
        map.addPlatformOccupation(cx, cy, null);
        var var102: Dynamic = 'Free blueprint: $k (altItem=${Std.string(freeItemAsAlt && !noAlt)}) alt=${Std.string(alt)}';
        var noIcon: h2d.Tile = null;
        var var105: Null<Int> = 5329407;
        if (var105 == null) {
            var105 = 16777215;
        }
        var var108: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.LootGen.LAST_LOG;
        var var34: h2d.Tile;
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
            var34 = noIcon;
        }
        var108.push({ icon: var34, str: Std.string(var102), c: cast(var105, Int) });
        map.addPlatformOccupation(cx, cy, 1);
        r.loots.push(RoomLoot.FreeBlueprint(cx, cy, k, alt));
    }

    public function hasItemAt(r: Room, ccx: Int, ccy: Int): Bool {
        for (e in r.loots) {
            var cy: Int;
            var cx: Int;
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
        if (r == null) {
            var var13: Dynamic = 'Null room at $cx,$cy for ${Std.string(i)}';
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(var13), c: 16711680 });
            var section: String = null;
            if (section == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + section + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            }
            return;
        }
        r.map.addPlatformOccupation(cx, cy, 2);
        if (this.hasItemAt(r, cx, cy)) {
            var var97: Dynamic = 'Already have an item in ${Std.string(r)} (tried adding ${Std.string(i)})';
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(var97), c: 16711680 });
            var section: String = null;
            if (section == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + section + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            }
        }
        r.map.addPlatformOccupation(cx, cy, 1);
        var var141: Dynamic = i.toString();
        var noIcon: h2d.Tile = null;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            var var12: String;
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
                var var12: String;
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
                var var12: String;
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
                    var var12: String;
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
        var var35: h2d.Tile;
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
            var35 = noIcon;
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
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(var5), c: 16711680 });
            if (null == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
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
        var pfs: Array<Platform> = r.map.getRoomPlatforms(r.id, false);
        var pts: Array<{ var pf: Platform; var pt: tool.CPoint; }> = ([] : Array<{ var pf: Platform; var pt: tool.CPoint; }>);
        for (pf in pfs) {
            var var16: Bool;
            if (pf.wid >= 2) {
                var var64: Int;
                var64 = pf.wid - pf.occupiedCount;
                var16 = (var64 < 0 ? 0 : var64) < 2;
            } else {
                var16 = true;
            }
            if (var16) {
                continue;
            }
            var xs: Array<Int>;
            xs = pf.listFreeXs(1, null, null);
            if (xs.length == 0) {
                continue;
            }
            for (cx in xs) {
                var rMap6: LevelMap;
                rMap6 = r.map;
                var wid2: Int;
                wid2 = rMap6.wid;
                var var22: Int;
                var22 = cx + pf.walkY * rMap6.wid;
                var var26: Bool;
                if (var22 >= rMap6.fastSpots.length) {
                    var26 = false;
                } else {
                    var var27: SpotFlags;
                    var27 = rMap6.fastSpots[var22];
                    var spotK8: Int = 17;
                    if (var27 != null && (spotK8 > 31 ? var27.high : var27.low) & 1 << spotK8 != 0) { var26 = true; } else { var26 = false; }
                }
                if (var26) {
                    continue;
                }
                var rMap: LevelMap;
                rMap = r.map;
                var wid3: Int;
                wid3 = rMap.wid;
                var var91: Int;
                var91 = cx + pf.walkY * rMap.wid;
                var var31: Bool;
                if (var91 >= rMap.fastSpots.length) {
                    var31 = false;
                } else {
                    var var96: SpotFlags;
                    var96 = rMap.fastSpots[var91];
                    var spotK9: Int = 23;
                    if (var96 != null && (spotK9 > 31 ? var96.high : var96.low) & 1 << spotK9 != 0) { var31 = true; } else { var31 = false; }
                }
                var var35: Bool;
                if (!var31) {
                    var rMap2: LevelMap;
                    rMap2 = r.map;
                    var var107: Int;
                    var107 = cx + pf.collY * rMap2.wid;
                    if (var107 >= rMap2.fastSpots.length) {
                        var35 = false;
                    } else {
                        var var112: SpotFlags;
                        var112 = rMap2.fastSpots[var107];
                        var spotK10: Int = 23;
                        if (var112 != null && (spotK10 > 31 ? var112.high : var112.low) & 1 << spotK10 != 0) { var35 = true; } else { var35 = false; }
                    }
                } else {
                    var35 = true;
                }
                if (var35) {
                    continue;
                }
                var rMap7: LevelMap;
                rMap7 = r.map;
                var var126: Int;
                var126 = cx + pf.collY * rMap7.wid;
                var var37: Bool;
                if (var126 >= rMap7.fastSpots.length) {
                    var37 = false;
                } else {
                    var var131: SpotFlags;
                    var131 = rMap7.fastSpots[var126];
                    var spotK11: Int = 22;
                    if (var131 != null && (spotK11 > 31 ? var131.high : var131.low) & 1 << spotK11 != 0) { var37 = true; } else { var37 = false; }
                }
                if (var37) {
                    continue;
                }
                var rMap3: LevelMap;
                rMap3 = r.map;
                var var142: Int;
                var142 = cx + pf.walkY * rMap3.wid;
                var var40: Bool;
                if (var142 >= rMap3.fastSpots.length) {
                    var40 = false;
                } else {
                    var var147: SpotFlags;
                    var147 = rMap3.fastSpots[var142];
                    var spotK12: Int = 25;
                    if (var147 != null && (spotK12 > 31 ? var147.high : var147.low) & 1 << spotK12 != 0) { var40 = true; } else { var40 = false; }
                }
                var var44: Bool;
                if (!var40) {
                    var rMap4: LevelMap;
                    rMap4 = r.map;
                    var var158: Int;
                    var158 = cx + pf.collY * rMap4.wid;
                    if (var158 >= rMap4.fastSpots.length) {
                        var44 = false;
                    } else {
                        var var163: SpotFlags;
                        var163 = rMap4.fastSpots[var158];
                        var spotK13: Int = 25;
                        if (var163 != null && (spotK13 > 31 ? var163.high : var163.low) & 1 << spotK13 != 0) { var44 = true; } else { var44 = false; }
                    }
                } else {
                    var44 = true;
                }
                if (var44) {
                    continue;
                }
                var rMap8: LevelMap;
                rMap8 = r.map;
                var var177: Int;
                var177 = cx + pf.walkY * rMap8.wid;
                var var46: Bool;
                if (var177 >= rMap8.fastSpots.length) {
                    var46 = false;
                } else {
                    var var182: SpotFlags;
                    var182 = rMap8.fastSpots[var177];
                    var spotK14: Int = 2;
                    if (var182 != null && (spotK14 > 31 ? var182.high : var182.low) & 1 << spotK14 != 0) { var46 = true; } else { var46 = false; }
                }
                var var48: Bool;
                if (!var46) {
                    var rMap5: LevelMap;
                    rMap5 = r.map;
                    var var193: Int;
                    var193 = cx + pf.walkY * rMap5.wid;
                    if (var193 >= rMap5.fastSpots.length) {
                        var48 = false;
                    } else {
                        var var198: SpotFlags;
                        var198 = rMap5.fastSpots[var193];
                        var spotK15: Int = 1;
                        if (var198 != null && (spotK15 > 31 ? var198.high : var198.low) & 1 << spotK15 != 0) { var48 = true; } else { var48 = false; }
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
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast pts : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var211 in 0...dhElementsCount) {
            if (!dh.all[var211].out) {
                var item2: { var pf: Platform; var pt: tool.CPoint; };
                item2 = dh.all[var211].item;
                var rMap9: LevelMap;
                rMap9 = r.map;
                var ptCx: Int;
                ptCx = item2.pt.cx;
                var ptCy: Int;
                ptCy = item2.pt.cy;
                var var231: tool.DecisionHelper.DecisionElement<Dynamic>;
                var231 = dh.all[var211];
                var score2: Float;
                score2 = var231.score;
                var var242: Int = (ptCx >= 0 && ptCx < rMap9.wid && ptCy >= 0 && ptCy < rMap9.hei ? rMap9.cellToRoom[ptCx + ptCy * rMap9.wid] : -1);
                var231.score = score2 + (var242 == r.id ? 100.0 : 0.0);
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var250 in 0...dhElementsCount2) {
            if (!dh.all[var250].out) {
                var var259: tool.DecisionHelper.DecisionElement<Dynamic>;
                var259 = dh.all[var250];
                var259.score += -(cast dh.all[var250].item : { var pf: Platform; var pt: tool.CPoint; }).pf.occupiedCount * 10;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var277 in 0...dhElementsCount3) {
            if (!dh.all[var277].out) {
                var var286: tool.DecisionHelper.DecisionElement<Dynamic>;
                var286 = dh.all[var277];
                var286.score += ((cast dh.all[var277].item : { var pf: Platform; var pt: tool.CPoint; }).pf.wid <= 3 ? 1.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var304 in 0...dhElementsCount4) {
            if (!dh.all[var304].out) {
                var var313: tool.DecisionHelper.DecisionElement<Dynamic>;
                var313 = dh.all[var304];
                var313.score += ((cast dh.all[var304].item : { var pf: Platform; var pt: tool.CPoint; }).pf.wid <= 4 ? 1.0 : 0.0);
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var331 in 0...dhElementsCount5) {
            if (!dh.all[var331].out) {
                var var340: tool.DecisionHelper.DecisionElement<Dynamic>;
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
        this.allCells.push({ n: n, source: source });
    }

    public function finalizeLegendaryItem(i: tool.InventItem, iLevelBonus: Null<Int> = 0, overrideBaseLevel: Bool = false, r: Room, tags: Array<String>): tool.InventItem {
        var curLootLevel: Int = (overrideBaseLevel ? 1 : this.lootLevel);
        var itemLevel: Int = curLootLevel + cast(iLevelBonus, Int);

        if (this.user != null) {
            if (this.user.game != null && this.user.game.isBossRush()) {
                itemLevel = this.user.game.bossRush.getItemLevel() + cast(iLevelBonus, Int);
            }
            if (i._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var iKind: tool.InventItemKind;
                iKind = i.kind;
                var var23: String;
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
                var br_minAmuletLevel2: Int;
                br_minAmuletLevel2 = cast(this.user.br_minAmuletLevel(), Int);
                var var68: Int = (br_minAmuletLevel2 < itemLevel ? itemLevel : br_minAmuletLevel2);
                itemLevel = var68;
            }
        }
        i.setItemLevel(itemLevel);
        var tries: Int = 50;
        while (true) {
            if (!this.itemGen.generateStats(i, this.user, true, (null : Array<String>))) {
                var var76: Dynamic = "Failed to generate affixes for legendary " + Std.string(i) + "!";
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(var76), c: 16711680 });
                var varSep: String = null;
                if (varSep == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + varSep + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                }
            }
            var var113: Int;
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
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> WARNING: " + Std.string(var122), c: 12658701 });
        }
        var tMap: haxe.ds.StringMap<Bool> = new haxe.ds.StringMap<Bool>();
        if (tags != null) {
            for (k in tags) {
                tMap.set(k, true);
            }
        }
        this.regLoots.push({ i: i, r: r, tags: tMap });
        if (i.hasTag("DualWeaponBase")) {
            var otherItem: tool.InventItem = i.createPairedItem();
            this.finalizeLegendaryItem(otherItem, iLevelBonus, r, tags);
        }
        return i;
    }

    public function finalizeItem(i: tool.InventItem, iLevelBonus: Null<Int> = 0, overrideBaseLevel: Bool = false, r: Room, tags: Array<String>): tool.InventItem {
        var var130: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var153: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var182: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var206: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var403: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var468: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var24: String;
        {
        var curLootLevel: Int = (overrideBaseLevel ? 1 : this.lootLevel);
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
            var var85: Int;
            if (br_minAmuletLevel2 < itemLevel) {
                var85 = itemLevel;
            } else {
                var85 = br_minAmuletLevel2;
            }
            itemLevel = var85;
        }
        i.setItemLevel(itemLevel);
        }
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
        if (var24 == "Pokebomb") {
            i.addAffix("QualityUp", true);
            i.addAffix("QualityUp", true);
            i.addAffix("QualityUp", true);
            i.addAffix("Legendary", true);
        }
        var hasTag: ((String) -> Bool) = (tag) -> tags != null && tags.indexOf(tag, null) >= 0;
        var colorless: Bool;
        if (i.canReceiveAffixes()) {
            var tries: Int = 50;
            var forceAdvanced: Bool;
            if (hasTag("elite")) {
                if (i._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind2: tool.InventItemKind = i.kind;
                    var var25: String;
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
                var130 = (cast i._itemData);
                if (var130.group != 4 && var130.group != 5 && var130.group != 6) {
                    if (i._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind4: tool.InventItemKind = i.kind;
                        var var25: String;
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
                    var153 = (cast i._itemData);
                    forceAdvanced = var153.group == 0 || var153.group == 1 || var153.group == 2 || var153.group == 3;
                } else {
                    forceAdvanced = true;
                }
            } else {
                forceAdvanced = false;
            }
            if (hasTag("colorless")) {
                if (i._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind5: tool.InventItemKind = i.kind;
                    var var25: String;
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
                var182 = (cast i._itemData);
                if (var182.group != 4 && var182.group != 5 && var182.group != 6) {
                    if (i._itemData == null) {
                        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind6: tool.InventItemKind = i.kind;
                        var var25: String;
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
                    var206 = (cast i._itemData);
                    colorless = var206.group == 0 || var206.group == 1 || var206.group == 2 || var206.group == 3;
                } else {
                    colorless = true;
                }
            } else {
                colorless = false;
            }
            while (true) {
                var var36 = this.itemGen.generateStats(i, this.user, 0, pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.legendary && i.canReceiveAffix("Legendary"), colorless, forceAdvanced, (null : Array<String>));
                if (!var36) {
                    var var225: Dynamic = "Failed to generate affixes for " + Std.string(i) + "!";
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(var225), c: 16711680 });
                    var rpLabel: String = null;
                    if (rpLabel == null) {
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + rpLabel + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                }
                if (!(tries-- > 0 && !this.isUnique(i))) { break; }
            }
            if (!this.isUnique(i)) {
                var var269: Dynamic = "failed to make " + Std.string(i) + " unique!";
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> WARNING: " + Std.string(var269), c: 12658701 });
            }
        }
        var tMap: haxe.ds.StringMap<Bool> = new haxe.ds.StringMap<Bool>();
        if (tags != null) {
            for (k in tags) {
                tMap.set(k, true);
            }
        }
        this.regLoots.push({ i: i, r: r, tags: tMap });
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME.data.cgData.colorless || pr.Game.ME.data.cgData.legendary) && i.canReceiveAffix("Colorless")) {
            i.addAffix("Colorless");
        }
        if (i._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind7: tool.InventItemKind = i.kind;
            var var25: String;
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
        var var351: Bool;
        if (i._itemData.tier1 == null) {
            if (i._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iKind8: tool.InventItemKind = i.kind;
                var var25: String;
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
        var var410: Bool;
        if (!var351) {
            if (i._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iKind9: tool.InventItemKind = i.kind;
                var var25: String;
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
            var var373: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast i._itemData);
            if (var373.group != 0 && var373.group != 1 && var373.group != 2 && var373.group != 3) {
                if (i._itemData == null) {
                    var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind10: tool.InventItemKind = i.kind;
                    var var25: String;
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
                var403 = (cast i._itemData);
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
        var var56: Bool;
        if (i.hasTag("Unique")) {
            if (i._itemData == null) {
                var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iKind11: tool.InventItemKind = i.kind;
                var var25: String;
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
            var var438: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast i._itemData);
            if (var438.group != 0 && var438.group != 1 && var438.group != 2 && var438.group != 3) {
                if (i._itemData == null) {
                    var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind12: tool.InventItemKind = i.kind;
                    var var25: String;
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
                var468 = (cast i._itemData);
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
        var var14: String;
        var var13: String;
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
            rlist.add(() -> this.activePool.drawCond(currentFilterFunction), activeWeight);
        }
        if (this.weaponPool.all.length > 0) {
            rlist.add(() -> this.weaponPool.drawCond(currentFilterFunction), weaponWeight);
        }
        if (this.talismanPool.all.length > 0) {
            rlist.add(() -> this.talismanPool.drawCond(currentFilterFunction), armorWeight);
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
        var var19: String;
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
        var var23: String;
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
        for (var12 in (cast this.allGems.drawList : Array<{ var proba: Int; var value: tool.InventItem; }>)) {
            var4.push(var12.value);
        }
        var gems: Array<tool.InventItem> = var4;
        for (i in gems) {
            var iKind: tool.InventItemKind;
            iKind = i.kind;
            var var61: Int;
            switch (iKind) {
                case PreciousLoot(_):
                    if (i._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var iKind2: tool.InventItemKind;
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
	var item: tool.InventItem = null;
	var var14: h2d.Tile = null;
	var var8: Null<Int> = 12632256;
	if (var8 == null) {
		var8 = 16777215;
	}
	var var10: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.LootGen.LAST_LOG;
	var icon: h2d.Tile;
	if (item != null) {
		icon = switch (item.kind) {
			case Weapon(id): Assets.getItem(id);
			case Active(id): Assets.getItem(id);
			case Talisman(id): Assets.getItem(id);
			case BagItem(id): Assets.getItem(id);
			case __D_Passive: null;
			case Consumable(id): Assets.getItem(id);
			case PreciousLoot(id): Assets.getItem(id);
			case Meta(id): Assets.getItem(id);
			case Perk(id): Assets.getItem(id);
			case Skin(id): Assets.getItem(id);
			case Head(id): Assets.getItem(id);
			case Aspect(id): Assets.getItem(id);
			case BossRushStatueUnlock(id): Assets.getItem(id);
		};
	} else {
		icon = var14;
	}
	var10.push({ icon: icon, str: Std.string(' -> Random spread: total=$total stacks=$nbStacks'), c: cast(var8, Int) });
	var var20: Array<Int> = ([] : Array<Int>);
	if (nbStacks > 0) {
		var20[nbStacks - 1] = cast(null, Int);
	}
	var stacks: Array<Int> = var20;
	for (i in 0...nbStacks) {
		stacks[i] = 0;
	}
	if (total <= 0 || nbStacks <= 0) {
		return stacks;
	}
	if (total < stacks.length) {
		var i1: Int = 0;
		while (total > 0) {
			stacks[i1] = 1;
			total--;
		}
		Lib.shuffleVector((cast stacks : Array<Dynamic>), rseed.random);
		return stacks;
	}
	var var102: Float = total / stacks.length;
	var avg: Int;
	if (var102 > 0.0) {
		var var105: Int = Std.int(var102 + 0.5);
		avg = (var105 < var102 ? var105 + 1 : var105);
	} else {
		if (var102 < 0.0) {
			var var112: Int = Std.int(var102 - 0.5);
			avg = (var112 < var102 ? var112 + 1 : var112);
		} else {
			avg = 0;
		}
	}
	for (i in 0...stacks.length) {
		stacks[i] = avg < total ? avg : total;
		total -= avg < total ? avg : total;
	}
	while (total > 0) {
		var var130: Float = (rseed.seed * 16807.0) % 2147483647.0;
		rseed.seed = var130;
		var var140: Int = 1 + ((Std.int(var130) & 1073741823) : Int) % ((avg - 1 + 1) : Int);
		var n: Int;
		if (total < var140) {
			n = total;
		} else {
			n = var140;
		}
		var stacksLength2: Int = stacks.length;
		var var145: Float = (rseed.seed * 16807.0) % 2147483647.0;
		rseed.seed = var145;
		var var149: Int = ((Std.int(var145) & 1073741823) : Int) % stacksLength2;
		var varrmw0: Int;
		varrmw0 = stacks[var149];
		stacks[var149] = varrmw0 + n;
		total -= n;
	}
	for (i in 0...stacks.length) {
		if (stacks[i] <= 1) {
			continue;
		}
		var var171: Int = Std.int(avg * 0.2);
		var var175: Int = Std.int(avg * 0.6);
		var var180: Float = (rseed.seed * 16807.0) % 2147483647.0;
		rseed.seed = var180;
		var n: Int = var171 + ((Std.int(var180) & 1073741823) : Int) % ((var175 - var171 + 1) : Int);
		var varrmw0: Int;
		varrmw0 = stacks[i];
		stacks[i] = varrmw0 - n;
		var stacksLength4: Int = stacks.length;
		var var200: Float = (rseed.seed * 16807.0) % 2147483647.0;
		rseed.seed = var200;
		var var204: Int = ((Std.int(var200) & 1073741823) : Int) % stacksLength4;
		var varrmw0: Int;
		varrmw0 = stacks[var204];
		stacks[var204] = varrmw0 + n;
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
        var var24: String;
        var totalValue: Int = 0;
        for (e in this.mobs) {
            var inf: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
            inf = Data.mob.byId.get(e.m.kind);
            if (inf.props.gemDropSize != null) {
                var gemKind: String;
                if (this.lInfos.group == 4) {
                    var propsGemDropSize: Null<Int>;
                    propsGemDropSize = inf.props.gemDropSize;
                    if (propsGemDropSize == null) {
                        gemKind = "SmallGemScore";
                    } else {
                        var var32: Int;
                        var32 = cast(propsGemDropSize, Int);
                        gemKind = switch (var32) {
                            case 1: "MediumGemScore";
                            case 2: "BigGemScore";
                            default: "SmallGemScore";
                        }
                    }
                } else {
                    var propsGemDropSize2: Null<Int>;
                    propsGemDropSize2 = inf.props.gemDropSize;
                    if (propsGemDropSize2 == null) {
                        gemKind = "SmallGem";
                    } else {
                        var var35: Int;
                        var35 = cast(propsGemDropSize2, Int);
                        gemKind = switch (var35) {
                            case 1: "MediumGem";
                            case 2: "BigGem";
                            default: "SmallGem";
                        }
                    }
                }
                var i: tool.InventItem;
                i = this.addGemToMob(e, gemKind);
                var iKind: tool.InventItemKind;
                iKind = i.kind;
                var var59: Int;
                switch (iKind) {
                    case PreciousLoot(_):
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem = Data.item;
                            var iKind2: tool.InventItemKind;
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
        var var36: String;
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
            var e: { var m: Mob; var r: Room; } = arrayPick2;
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
                var var130: Int;
                switch (iKind) {
                    case PreciousLoot(_):
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind2: tool.InventItemKind = i.kind;
                            switch (iKind2) {
                                case Weapon(enumParam176): var36 = enumParam176;
                                case Active(enumParam177): var36 = enumParam177;
                                case Talisman(enumParam178): var36 = enumParam178;
                                case BagItem(enumParam179): var36 = enumParam179;
                                case __D_Passive: var36 = null;
                                case Consumable(enumParam180): var36 = enumParam180;
                                case PreciousLoot(enumParam181): var36 = enumParam181;
                                case Meta(enumParam182): var36 = enumParam182;
                                case Perk(enumParam183): var36 = enumParam183;
                                case Skin(enumParam184): var36 = enumParam184;
                                case Head(enumParam185): var36 = enumParam185;
                                case Aspect(enumParam186): var36 = enumParam186;
                                case BossRushStatueUnlock(enumParam187): var36 = enumParam187;
                            }
                            i._itemData = dataItem.byId.get(var36);
                        }
                        var130 = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                    default:
                        var130 = 0;
                }
                totalValue += var130;
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No mob for random gem", c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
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
                level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + "No mob for cursed gem", c: 16711680 });
                if (null == null) {
                    level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                } else {
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                    level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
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
        var moneyDoorCosts: Float = 0.0;
        for (room in this.rooms) {
            var roomRType: String = room.rType;
            var var26: String;
            var compensate: Float;
            var i: tool.InventItem;
            switch (roomRType) {
                case "BuyableCellBonus":
                    moneyDoorCosts += this.initMoneyDoor(room, null, Std.int(cast 2500), Std.int(cast 25), null);
                case "BuyableTreasure":
                    var var30: Bool;
                    var var83: Float;
                    var var23: cdb.Types.IndexId<Dynamic, Dynamic>;
                    var var25: tool.InventItemKind;
                    if (!(pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).chargedObjectDisabled)) {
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
                        moneyDoorCosts += this.initMoneyDoor(room, i, (i == null ? 0.0 : i.getDefaultPriceWithAffixes() * 0.66), Std.int(cast 10), compensate);
                    }
                case "ImmortalityShrine":
                    moneyDoorCosts += this.initMoneyDoor(room, null, Std.int(cast 3000), Std.int(cast 40), null);
            }
            var roomRTemplate: String = room.rTemplate;
            switch (roomRTemplate) {
                case "BankMoneyDoor_Floor4":
                    var var151: Float = Std.int(cast 2000) + (cast(100,Int):Float) * (this.lootLevel - 1);
                    var rounded:Int = Std.int((var151 > 0.0 ? var151 + 0.5 : (var151 < 0.0 ? var151 - 0.5 : 0.0)));                moneyDoorCosts += this.initMoneyDoor(room, null, rounded, Std.int(cast 15), null);
                case "BankSpecial4":
                    var var177: Float = Std.int(cast 500) + (cast(100,Int):Float) * (this.lootLevel - 1);
                    var rounded:Int = Std.int((var177 > 0.0 ? var177 + 0.5 : (var177 < 0.0 ? var177 - 0.5 : 0.0)));                moneyDoorCosts += this.initMoneyDoor(room, null, rounded, Std.int(cast 5), null);
                case "CryptEntrance":
                    if (!(pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).chargedObjectDisabled)) {
                        i = this.getFirstFreeItemDataIn(room);
                        moneyDoorCosts += this.initMoneyDoor(room, i, i.getDefaultPriceWithAffixes(), Std.int(cast 30), null);}
                case "SpecializedShopMap", "SpecializedShopPoke", "SpecializedShopSkin":
                    if (!(pr.Game.ME != null && pr.Game.ME.data.cgData != null && (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).chargedObjectDisabled)) {
                        i = this.getFirstFreeItemDataIn(room);
                        if (i != null) {
                            if (i._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind: tool.InventItemKind = i.kind;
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
                            var var259: Float;
                            moneyDoorCosts += this.initMoneyDoor(room, i, (i == null ? 0.0 : i.getDefaultPriceWithoutAffixes()), Std.int(cast 50), compensate);}}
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
            return Math.ceil((cast Data.level.byId.get("Bank") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).minGold * difficultyRatio);
        }
        return Math.ceil(this.lInfos.minGold * difficultyRatio);
    }

    public function getLDPlacedGemsValue(): Int {
        var lootI: tool.InventItem;
        var kind2: tool.InventItemKind;
        var var44: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var19: String;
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
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> WARNING: " + Std.string(var14), c: 12658701 });
        }
    }

    public function initBossLevelGold(): Void {
        var fromItem2: tool.InventItem;
        var kind2: tool.InventItemKind;
        var value: Int;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var27: String;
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
        this.generateMoneyDoor();
        var minimumGold: Int = this.getMinimumGoldAmount();
        this.generateHiddenGems("SmallGem");
        var rseed2: Rand = this.rseed;
        this.generateHiddenGems((rseed2.rand() < 0.3 ? "MediumGem" : "SmallGem"));
        minimumGold -= this.specificGemOnMobs();
        minimumGold -= this.randomGemOnMobs();
        this.rareCursedGemOnMobs();
        minimumGold -= this.getLDPlacedGemsValue();
        var addMoneyToMob: ((Mob, Int) -> Void) = function(mob: Mob, value: Int) {
        mob.loots.push(LootType.MoneyGem(value));
        minimumGold = minimumGold - value;
    };
        this.rseed = new Rand(this.baseSeed + 6);
        var mob: { var m: Mob; var r: Room; };
        for (mob_it in this.mobs) {
            mob = mob_it;
            if (mob.m.elite && (cast Data.mob.byId.get(mob.m.kind) : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).genTags & 1 << (11 : Int) == 0) {
                var mobM: Mob;
                mobM = mob.m;
                var var29: Array<Float>;
                var29 = [500.0];
                var rseed4: Rand;
                rseed4 = this.rseed;
                var var123: Float;
                if (var29.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        var123 = var29[0];
                    } else {
                        var var126: Float;
                        var126 = var29[0];
                        var var31: Float;
                        if (rseed4 == null) {
                            var31 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var31 = 0.9 + rseed4.rand() * 0.20000000000000007;
                        }
                        var var148: Float;
                        var148 = var126 * var31;
                        var var162: Float = (Type.typeof(var29[0]) == Type.ValueType.TInt ? Std.int((var148 > 0.0 ? var148 + 0.5 : (var148 < 0.0 ? var148 - 0.5 : 0.0))) : var148);
                        var123 = var162;
                    }
                } else {
                    if (rseed4 == null) {
                        var var165: Float;
                        var165 = var29[0];
                        var var171: Float;
                        var171 = var29[1];
                        var123 = var165 + Math.random() * (var171 - var165);
                    } else {
                        var var181: Float;
                        var181 = var29[0];
                        var123 = var181 + rseed4.rand() * (var29[1] - var181);
                    }
                }
                addMoneyToMob(mobM, Std.int(var123));
            }
        }
        this.rseed = new Rand(this.baseSeed + 7);
        var rseed5: Rand = this.rseed;
        var avg: Int = libs.MLib.round((0.5 + rseed5.rand() * 0.09999999999999998) * minimumGold / this.mobs.length);
        var minAvg: Int = Std.int(cast 20);
        var var249: Int = (minAvg < avg ? avg : minAvg);
        avg = var249;
        for (mob in this.mobs) {
            if (!mob.m.elite && (cast Data.mob.byId.get(mob.m.kind) : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).genTags & 1 << (11 : Int) == 0) {
                var mobM2: Mob;
                mobM2 = mob.m;
                var rseed3: Rand;
                rseed3 = this.rseed;
                addMoneyToMob(mobM2, libs.MLib.round(avg * (0.95 + rseed3.rand() * 0.10000000000000009)));
            }
        }
        this.rseed = new Rand(this.baseSeed + 8);
        var var307: Array<Float> = [350.0];
        var rseed6: Rand = this.rseed;
        var var319: Float;
        if (var307.length == 1) {
            if (Cdb.NO_RANDOM) {
                var319 = var307[0];
            } else {
                var var322: Float;
                var322 = var307[0];
                var var330: Float;
                if (rseed6 == null) {
                    var330 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var330 = 0.9 + rseed6.rand() * 0.20000000000000007;
                }
                var var347: Float;
                var347 = var322 * var330;
                var var363: Float = (Type.typeof(var307[0]) == Type.ValueType.TInt ? Std.int((var347 > 0.0 ? var347 + 0.5 : (var347 < 0.0 ? var347 - 0.5 : 0.0))) : var347);
                var319 = var363;
            }
        } else {
            if (rseed6 == null) {
                var var366: Float;
                var366 = var307[0];
                var var372: Float;
                var372 = var307[1];
                var319 = var366 + Math.random() * (var372 - var366);
            } else {
                var var382: Float;
                var382 = var307[0];
                var319 = var382 + rseed6.rand() * (var307[1] - var382);
            }
        }
        avg = Std.int(var319);
        var nbStacks: Int = Const.getIdealMobTier(libs.MLib.round(minimumGold / avg));
        if (minimumGold > 0) {
            var stacks: Array<Int> = this.randomSpread(minimumGold, nbStacks, this.rseed);
            var crooms: Array<Room> = cast lootRooms.copy();
            for (value in stacks) {
                var room: Room;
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
        this.legendItems = new RandList(this.rseed.random, cast null);
        var item: tool.InventItem;
        var rtIterator153Rows = (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
        for (kind in rtIterator153Rows) {
            if (!kind.droppable) {
                continue;
            }
            var proba: Int;
            switch (kind.group) {
                case 0, 1, 2, 3:
                    if (this.user != null && this.user.itemMeta.hasUnlockedItem(kind.id)) {
                        proba = Std.int(cast 15);
                    } else {
                        proba = Std.int(cast 2);
                    }
                case 4, 5, 6:
                    if (this.user != null && this.user.itemMeta.hasUnlockedItem(kind.id)) {
                        proba = Std.int(cast 40);
                    } else {
                        proba = Std.int(cast 3);
                    }
                default:
                    proba = 0;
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
        var overrideBaseLevel: Null<Bool> = null;
        this.finalizeLegendaryItem(item, levelBonus, overrideBaseLevel, null, null);
        return item;
    }

    public function generateLegendaries(): Void {
        var rpSelf = this;
        var var3: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.data.legendaryAltarBonus);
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
            var dh: tool.DecisionHelper<Room> = new tool.DecisionHelper<Room>((cast altarRooms : Array<Room>));
            for (var82 in 0...dh.elementsCount) {
                if (!dh.all[var82].out) {
                    var item2: Room = dh.all[var82].item;
                    var var95: tool.DecisionHelper.DecisionElement<Room> = dh.all[var82];
                    var95.score += (item2.spawnDistance <= 3 ? -5.0 : (item2.spawnDistance <= 4 ? -1.0 : 0.0));
                }
            }
            for (var106 in 0...dh.elementsCount) {
                if (!dh.all[var106].out) {
                    var item3: Room = dh.all[var106].item;
                    var var122: tool.DecisionHelper.DecisionElement<Room> = dh.all[var106];
                    var score2: Float = var122.score;
                    var var35: Null<Int> = (rpSelf.occupiedRooms.exists(item3) ? rpSelf.occupiedRooms.get(item3) : 0);
                    var122.score = score2 + -cast(var35, Int) * 2;
                }
            }
            for (var138 in 0...dh.elementsCount) {
                if (!dh.all[var138].out) {
                    var var147: tool.DecisionHelper.DecisionElement<Room> = dh.all[var138];
                    var rpRoom = dh.all[var138].item;
                    var rseed3: Rand = rpSelf.rseed;
                    var var160: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                    rseed3.seed = var160;
                    var147.score += ((Std.int(var160) & 1073741823) : Int) % 10007 / 10007.0;
                }
            }
            var altarPlaced: Bool = false;
            while (true) {
                var var42: Bool;
                if (!altarPlaced) {
                    var var169: Int = 0;
                    for (var172 in 0...dh.elementsCount) {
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
                var room: Room = dh.getBest();
                var bonus1: Int = Math.round(cast 1);
                var item = this.createLegendaryItem(bonus1);
                var pfs: Array<Platform> = room.map.getRoomPlatforms(room.id, true);
                var pts: Array<{ var pf: Platform; var x: Int; }>;

                pts = ([] : Array<{ var pf: Platform; var x: Int; }>);
                for (pf in pfs) {
                    if (pf.wid < 3) {
                        continue;
                    }
                    var x: Iterator<Int> = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
                    while (x.hasNext()) {
                        var x1: Int = x.next();
                        var var206: Int = x1 - pf.left;
                        var var212: Int = pf.left + pf.wid - 1 - x1;
                        var var213: Int = (var206 < var212 ? var206 : var212);
                        if (var213 <= 1) continue;
                        if (pf.occupations != null && pf.occupations.exists(x1 - 1 - pf.left) || pf.occupations != null && pf.occupations.exists(x1 - pf.left) || pf.occupations != null && pf.occupations.exists(x1 + 1 - pf.left)) {
                            continue;
                        }
                        var var53: Bool;
                        if (!room.hasMarkerAt("SubTeleport", x1, pf.walkY) && !room.hasMarkerAt("RedTeleporter", x1, pf.walkY) && !room.hasMarkerAt("ZDoor", x1, pf.walkY)) {
                            var pfLMap: LevelMap = pf.lMap;
                            var spotK16: Int = 25;
                            var var244: Int = x1 + pf.walkY * pfLMap.wid;
                            if (var244 >= pfLMap.fastSpots.length) {
                                var53 = false;
                            } else {
                                var var54: SpotFlags = pfLMap.fastSpots[var244];
                                        if (var54 != null && (spotK16 > 31 ? var54.high : var54.low) & 1 << spotK16 != 0) { var53 = true; } else { var53 = false; }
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
                    var dh1: tool.DecisionHelper<{ var pf: Platform; var x: Int; }> = new tool.DecisionHelper<{ var pf: Platform; var x: Int; }>((cast pts : Array<{ var pf: Platform; var x: Int; }>));
                    for (var262 in 0...dh1.elementsCount) {
                        if (!dh1.all[var262].out) {
                            var item4: { var pf: Platform; var x: Int; };
                            item4 = dh1.all[var262].item;
                            var var278: tool.DecisionHelper.DecisionElement<{ var pf: Platform; var x: Int; }> = dh1.all[var262];
                            var278.score += (item4.pf.wid >= 6 && item4.pf.wid <= 15 ? 5.0 : 0.0);
                        }
                    }
                    for (var291 in 0...dh1.elementsCount) {
                        if (!dh1.all[var291].out) {
                            var item5: { var pf: Platform; var x: Int; };
                            item5 = dh1.all[var291].item;
                            var pf2: Platform = item5.pf;
                            var x2: Int = item5.x;
                            var var308: Int = x2 - pf2.left;
                            var var314: Int = pf2.left + pf2.wid - 1 - x2;
                            var var317: tool.DecisionHelper.DecisionElement<{ var pf: Platform; var x: Int; }> = dh1.all[var291];
                            var score3: Float = var317.score;
                            var var321: Int = (var308 < var314 ? var308 : var314);
                            var317.score = score3 + (var321 >= 3 ? 1.0 : 0.0);
                        }
                    }
                    for (var327 in 0...dh1.elementsCount) {
                        if (!dh1.all[var327].out) {
                            var var336: tool.DecisionHelper.DecisionElement<{ var pf: Platform; var x: Int; }> = dh1.all[var327];
                            var rpPoint = dh1.all[var327].item;
                            var rseed4: Rand = rpSelf.rseed;
                            var var351: Float = (rseed4.seed * 16807.0) % 2147483647.0;
                            rseed4.seed = var351;
                            var336.score += ((Std.int(var351) & 1073741823) : Int) % 10007 / 10007.0;
                        }
                    }
                    var pt: { var pf: Platform; var x: Int; };
                    pt = dh1.getBest();
                    room.loots.push(RoomLoot.LegendaryAltar(item, pt.x, pt.pf.walkY));
                    altarPlaced = true;
                    if (pr.Game.ME != null) {
                        pr.Game.ME.data.legendaryAltarBonus = -999.0;
                    }
                } else {
                    for (var377 in 0...dh.elementsCount) {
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
                var data2: tool.GameData = pr.Game.ME.data;
                data2.legendaryAltarBonus += 1.0;
            }
        }
        var var406: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.data.legendaryMobBonus);
        var bonus = var406 * 0.02;
        var chance = 0.01 + bonus;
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
                var mob: { var m: Mob; var r: Room; };
                mob = this.rseed.arraySplice((cast legendMobs : Array<Dynamic>));
                var var451: Null<Int> = (mob.m.elite ? 2 : 0);
                var item = this.createLegendaryItem(var451);
                mob.m.loots.push(LootType.InvItem(item));
                if (pr.Game.ME != null) {
                    pr.Game.ME.data.legendaryMobBonus = -1.0;
                }
            }
        } else {
            if (pr.Game.ME != null) {
                var data3: tool.GameData = pr.Game.ME.data;
                data3.legendaryMobBonus += 1.0;
            }
        }
        if (this.lFlags & (cast(1,Int) << 4) == 0) {
            this.addLegendaryGems();
        }
    }

    public function _addToShop(shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, item: tool.InventItem, cat: String, oldCat: Null<Int>): Void {
        if (item != null) {
            shopItems.push({ i: item, p: 0, cat: cat, oldCat: oldCat });
        }
    }

    public function makeGearShop(pool: tool.ItemPool, hasCats: Bool, rerolls: Int, shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, itemGroups: Array<Int>): Void {
        if(!((pr.Game.ME!=null && pr.Game.ME.data.cgData!=null) && ((pr.Game.ME!=null && pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).chargedObjectDisabled)){
            var itemCounts=(rerolls+1)*Std.int(cast 3);
            if(hasCats){ if(!((pr.Game.ME!=null && pr.Game.ME.data.cgData!=null) && ((pr.Game.ME!=null && pr.Game.ME.data.cgData!=null)?pr.Game.ME.data.cgData:null).oldShopCategories)){
                    {var t="Brutality";for(r in 0...rerolls+1)for(j in 0...Std.int(cast 3)){
                            var item:tool.InventItem;
                            if(itemGroups!=null){
                                var selected=[for(el in shopItems)if(el.cat==t)el];
                                item=this.getRandomItemFromGroups(pool,itemGroups,itemCounts,selected,t);
                            }else{
                                item = pool.drawCond(function(i: tool.InventItem): Bool {
                                    var var8:String;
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
                                    var var11: Bool;
                                    if (tier12 != t) {
                                        if (i._itemData == null) {
                                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind2: tool.InventItemKind = i.kind;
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
                                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind3: tool.InventItemKind = i.kind;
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
                                        var var12: Bool;
                                        if (i._itemData.tier1 == null) {
                                            if (i._itemData == null) {
                                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                                var iKind4: tool.InventItemKind = i.kind;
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
                                    }else return true;});
                            }
                            this._addToShop(shopItems,item,t,null);
                        }}
                    {var t="Tactic";for(r in 0...rerolls+1)for(j in 0...Std.int(cast 3)){
                            var item:tool.InventItem;
                            if(itemGroups!=null){
                                var selected=[for(el in shopItems)if(el.cat==t)el];
                                item=this.getRandomItemFromGroups(pool,itemGroups,itemCounts,selected,t);
                            }else{
                                item = pool.drawCond(function(i: tool.InventItem): Bool {
                                    var var8:String;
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
                                    var var11: Bool;
                                    if (tier12 != t) {
                                        if (i._itemData == null) {
                                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind2: tool.InventItemKind = i.kind;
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
                                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind3: tool.InventItemKind = i.kind;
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
                                        var var12: Bool;
                                        if (i._itemData.tier1 == null) {
                                            if (i._itemData == null) {
                                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                                var iKind4: tool.InventItemKind = i.kind;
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
                                    }else return true;});
                            }
                            this._addToShop(shopItems,item,t,null);
                        }}
                    {var t="Survival";for(r in 0...rerolls+1)for(j in 0...Std.int(cast 3)){
                            var item:tool.InventItem;
                            if(itemGroups!=null){
                                var selected=[for(el in shopItems)if(el.cat==t)el];
                                item=this.getRandomItemFromGroups(pool,itemGroups,itemCounts,selected,t);
                            }else{
                                item = pool.drawCond(function(i: tool.InventItem): Bool {
                                    var var8:String;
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
                                    var var11: Bool;
                                    if (tier12 != t) {
                                        if (i._itemData == null) {
                                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind2: tool.InventItemKind = i.kind;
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
                                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var iKind3: tool.InventItemKind = i.kind;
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
                                        var var12: Bool;
                                        if (i._itemData.tier1 == null) {
                                            if (i._itemData == null) {
                                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                                var iKind4: tool.InventItemKind = i.kind;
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
                                    }else return true;});
                            }
                            this._addToShop(shopItems,item,t,null);
                        }}
                }else{
                    for(group in itemGroups)for(r in 0...rerolls+1)for(j in 0...Std.int(cast 3)){
                        var item=pool.drawCond(i->i.isGroup(group));
                        this._addToShop(shopItems,item,null,group);
                    }
                }
            }else{
                for(r in 0...rerolls+1)for(j in 0...Std.int(cast 3)){
                    var item=itemGroups!=null?this.getRandomItemFromGroups(pool,itemGroups,itemCounts,shopItems,null):pool.draw();
                    this._addToShop(shopItems,item,null,null);
                }
            }
            var tooFew=shopItems.length<rerolls*Std.int(cast 3)*(hasCats?3:1);
        }
    }

    public function getRandomItemFromGroups(pool: tool.ItemPool, groups: Array<Int>, maxItemsCount: Int, drawnItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, tier: String): tool.InventItem {
        var rlist: RandList = new RandList(this.rseed.random, cast (null : Array<Int>));
        var getCond: ((Int) -> (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool)) = (function(__a0: Int): (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool) { return function(item) {
            if (item.isGroup(__a0) && (tier == null || item.isTierCategory(tier) || !item.hasTierScaling())) {
                if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
                    var valid = if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
                        var mainTier = this.hero.inventory.getMainTier(true);
                        item.isTierCategory(mainTier) || !item.hasTierScaling();
                    } else false;
                    if (valid) return !pr.Game.ME.bossRush.isItemDisabled(item.getItemKind());
                    return false;
                }
                return true;
            }
            return false;
        }; });
        var getProportion: ((tool.ItemPool, Int) -> Float) = (pool, group) -> pool.countCond((i) -> i.isGroup(group)) / pool.all.length;
        for (group in groups) {
            if (pool.countCond(getCond(group)) > 0) {
                var expected = maxItemsCount * getProportion(pool, group);
                var matches = drawnItems.filter(item -> item.i.isGroup(group));
                var missing = expected - matches.length;
                var weight = missing * 10.0;
                rlist.add(group, Std.int(weight > 0.0 ? weight + 0.5 : weight < 0.0 ? weight - 0.5 : 0.0));
            }
        }
        if (rlist.drawList.length <= 0) {
            return null;
        }
        var cond: (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool) = getCond(cast((rlist.draw(null) : Null<Int>), Int));
        var i: tool.InventItem = null;
        while (i == null && pool.countCond(cond) > 0) {
            i = pool.drawCond(cond);
        }
        return i;
    }

    public function makeKitchenShop(shopItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>): Void {
        var i: Int;
        var var45: Int;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
            var var29: CustomGameData = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null);
            if (var29.chargedObjectDisabled) {
                return;
            }
        }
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

    public function finalizeShop(type: MerchantType, mItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, room: Room, isMimic: Bool = false): Void {
        if (mItems.length > 0) {
            var var36: Int = Std.int(cast 2);
            var var38: Null<Int> = (room.genData.itemLevelBonus != null ? room.genData.itemLevelBonus : 0);
            var iLevelBonus: Int = var36 + cast(var38, Int);
            var goldImpactRatio: Float = 1.0 / mItems.length;
            Lib.shuffleArray((cast mItems : Array<Dynamic>), this.rseed.random);
            var i: Int = mItems.length - 1;
            while (i >= 0) {
                var var44: Int;
                var44 = i;
                i--;
                var item: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
                item = mItems[var44];
                if (item != null && item.i != null) {
                    this.finalizeItem(item.i, iLevelBonus, room, ["shop"]);
                    item.p = item.i.getDefaultPriceWithAffixes();
                } else {
                    var var47: Dynamic;
                    var47 = "Null item in shop " + Std.string(room);
                    level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(var47), c: 16711680 });
                    if (null == null) {
                        level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
                    } else {
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                        level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                    }
                    mItems.splice(i, 1);
                }
            }
        } else {
            var var99: Dynamic = "Empty shop " + Std.string(type);
            level.LootGen.LAST_LOG.push({ icon: null, str: " >>> ERROR: " + Std.string(var99), c: 16711680 });
            if (null == null) {
                level.LootGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
            } else {
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: "====== " + null + " ============================================================", c: 16777215 });
                level.LootGen.LAST_LOG.push({ icon: null, str: " ", c: 16777215 });
            }
        }
        var merchantData: MerchantData = new MerchantData(type, mItems, room.rType == "ShopMimic" || isMimic);
        room.merchant = merchantData;
        this.shops.push({ r: room, m: merchantData });
    }

    public static function __anon_32419(cond: (({ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) -> Bool), __cx1: Bool, __cx2: level.LootGen, checkCustom: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
        if (checkCustom.droppable) {
            if (__cx1 && pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                var var24: CustomGameData = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null);
                if (!var24.itemIsLocked(checkCustom.id)) {
                    if (__cx2.user != null) {
                        if (!__cx2.user.itemMeta.hasUnlockedItem(checkCustom.id)) {
                            if (__cx2.dropInScore((cast checkCustom))) {
                                return cond(checkCustom);
                            }
                        } else {
                            return cond(checkCustom);
                        }
                    } else {
                        return cond(checkCustom);
                    }
                }
            } else {
                if (__cx2.user != null) {
                    if (!__cx2.user.itemMeta.hasUnlockedItem(checkCustom.id)) {
                        if (__cx2.dropInScore((cast checkCustom))) {
                            return cond(checkCustom);
                        }
                    } else {
                        return cond(checkCustom);
                    }
                } else {
                    return cond(checkCustom);
                }
            }
        }
        return false;
    }

    public static function __anon_32420(tier: String, var1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
        return var1.tier1 == tier || var1.tier2 == tier;
    }

    public static function __anon_32421(tier: String, var1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
        return var1.tier1 == tier || var1.tier2 == tier;
    }

    public static function __anon_32422(tier: String, var1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
        return var1.tier1 == tier || var1.tier2 == tier;
    }

    public static function __anon_32423(groups: Array<Int>, var1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
        return groups.indexOf(var1.group, null) > -1;
    }

    public static function __anon_32424(groups: Array<Int>, var1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
        return groups.indexOf(var1.group, null) > -1;
    }

    public static function __anon_32426(map: LevelMap, __cx1: Int, cx: Int, spot: Int): Bool {
        var var12: Int = __cx1 + spot * map.wid;
        var fastSpots2: Array<Dynamic> = map.fastSpots;
        if (var12 >= fastSpots2.length) {
            return false;
        }
        var var10: SpotFlags = map.fastSpots[var12];
        var var19: Int;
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
        var var4: String;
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
        var food: tool.InventItem = (big ? tool.InventItem.fromItem(level.LootGen.getLargeHealingKind(), 1) : tool.InventItem.fromItem(level.LootGen.getSmallHealingKind(), 1));
        food.addAffix("InfectedFood", true);
        return food;
    }

    public static function __anon_32435(arg0: __ClosureCtx_18048): Void {
        var draw2: tool.InventItem = (switch (arg0) { case __ClosureCtx_18048.Ctx(__param, _): __param; }).weaponPool.draw();
        (switch (arg0) { case __ClosureCtx_18048.Ctx(_, __param): __param; }).push(draw2);
        var draw3: tool.InventItem = (switch (arg0) { case __ClosureCtx_18048.Ctx(__param, _): __param; }).weaponPool.draw();
        (switch (arg0) { case __ClosureCtx_18048.Ctx(_, __param): __param; }).push(draw3);
    }

    public static function __anon_32436(arg0: level.LootGen, __cx1: Array<Dynamic>): Void {
        var draw2: tool.InventItem = arg0.activePool.draw();
        __cx1.push(draw2);
        var draw3: tool.InventItem = arg0.activePool.draw();
        __cx1.push(draw3);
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
        var var35: h2d.Tile = cast null;
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast (switch (lootRooms) { case __ClosureCtx_18053.Ctx(__param, _, _, _, _): __param; }) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var7 in 0...dhElementsCount) {
            if (!dh.all[var7].out && !(switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, _, _, __param, _): __param; })(dh.all[var7].item)) {
                dh.all[var7].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var55 in 0...dhElementsCount2) {
            var var70: Bool;
            if (!dh.all[var55].out) {
                var item2: Room;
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
                    var var94: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var94 = dh.all[var86];
                    var score2: Float;
                    score2 = var94.score;
                    var calcDistanceCond2: Int;
                    calcDistanceCond2 = (dh.all[var86].item : Room).calcDistanceCond((var1) -> var1 == sr);
                    var94.score = score2 + (calcDistanceCond2 <= 1 ? -10.0 : (calcDistanceCond2 > 2 ? 3.0 : 0.0));
                }
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var107 in 0...dhElementsCount4) {
            if (!dh.all[var107].out) {
                var item3: Room;
                item3 = dh.all[var107].item;
                var var123: tool.DecisionHelper.DecisionElement<Dynamic>;
                var123 = dh.all[var107];
                var score3: Float;
                score3 = var123.score;
                var var24: Null<Int> = ((switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, __param, _, _, _): __param; }).occupiedRooms.exists(item3) ? (switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, __param, _, _, _): __param; }).occupiedRooms.get(item3) : 0);
                var123.score = score3 + -cast(var24, Int) * 10;
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var140 in 0...dhElementsCount5) {
            if (!dh.all[var140].out) {
                var var149: tool.DecisionHelper.DecisionElement<Dynamic>;
                var149 = dh.all[var140];
                var149.score += ((dh.all[var140].item : Room).spawnDistance <= 4 ? -5.0 : 0.0);
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var166 in 0...dhElementsCount6) {
            if (!dh.all[var166].out) {
                var var175: tool.DecisionHelper.DecisionElement<Dynamic>;
                var175 = dh.all[var166];
                dh.all[var166].item;
                var rseed2: Rand;
                rseed2 = (switch (lootRooms) { case __ClosureCtx_18053.Ctx(_, __param, _, _, _): __param; }).rseed;
                var var190: Float;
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
                var kind2: tool.InventItemKind;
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
        var var7: String;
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

    public static function __anon_32442(arg0: level.LootGen, __cx1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
        var var14: String;
        var lInfosGroup: Int = arg0.lInfos.group;
        if (lInfosGroup != 4) {
            return true;
        }
        for (var9 in arg0.regLoots) {
            var iKind: tool.InventItemKind;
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
            if (var14 == __cx1.id) {
                return false;
            }
        }
        return true;
    }

    public static function __anon_32450(t: String, i: tool.InventItem): Bool {
        var var8: String;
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
        var var8: String;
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
        var var8: String;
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

    public static function __anon_32454(selectedGroup: String, __cx1: level.LootGen, tier: Int): (({ var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> Bool) {
        return (__lam0: { var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }) -> __anon_32455(__ClosureCtx_18103.Ctx(selectedGroup, tier, __cx1), __lam0);
    }

    public static function __anon_32455(tier: __ClosureCtx_18103, selectedGroup: { var getItemKind(default, never): (Void -> String); var hasTierScaling(default, never): (Void -> Bool); var isGroup(default, never): ((Int) -> Bool); var isTierCategory(default, never): ((String) -> Bool); }): Bool {
        if (selectedGroup.isGroup((switch (tier) { case __ClosureCtx_18103.Ctx(_, __param, _): __param; }))) {
            var var28: String;
            var var32: Bool;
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

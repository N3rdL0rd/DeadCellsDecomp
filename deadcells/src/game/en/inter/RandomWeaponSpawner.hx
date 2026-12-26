// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import libs.Delayer;
import libs.Rand;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class RandomWeaponSpawner extends Entity {
    public static var QUALITY_LEVEL_COUNT: Int = 3;
    public static var lootGen: level.LootGen;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.RandomWeaponSpawner);
    public static var __eclids: Array<Int> = [63211, 38538];

    public var spawnDelayF: Int;
    public var allowSameItemKind: Bool;
    public var tier: String;
    public var baseSeed: Int;
    public var rseed: Rand;
    public var hasSpawnedItem: Bool;
    public var qualityProbabilities: Array<Float>;

    public function new(lvl: pr.Level, x: Int, y: Int, tier: String, seed: Int, delayF: Int) {
        this.hasSpawnedItem = false;
        super(lvl, x, y);
        super.disableAllPhysics();
        this.tier = tier;
        this.baseSeed = seed;
        this.spawnDelayF = delayF;
        if (en.inter.RandomWeaponSpawner.lootGen == null || this._level.map.infos.id != en.inter.RandomWeaponSpawner.lootGen.getLevelInfos().id || this._level.game.user != en.inter.RandomWeaponSpawner.lootGen.user) {
            en.inter.RandomWeaponSpawner.lootGen = new level.LootGen(this._level.game.user, [this._level.map], this._level.map.seed, this._level.game.data.tierDistribution, this._level.game.hero, false, true);
        }
        this.allowSameItemKind = true;
        var var62: Int = en.inter.RandomWeaponSpawner.QUALITY_LEVEL_COUNT;
        var var31: Array<Float> = ([] : Array<Float>);
        if (var62 > 0) {
            var31[var62 - 1] = cast(null, Float);
        }
        this.qualityProbabilities = var31;
        var var71: Int = 0;
        var qc: Int = en.inter.RandomWeaponSpawner.QUALITY_LEVEL_COUNT;
        while (var71 < qc) {
            var i: Int = var71;
            var71++;
            this.qualityProbabilities[i] = 0.0;
        }
    }

    public function setTier(tier: String): Void {
        this.tier = tier;
    }

    public function setQualityProbabilities(probabilities: Array<Float>): Void {
        if (en.inter.RandomWeaponSpawner.QUALITY_LEVEL_COUNT < probabilities.length) {
            tool.log.LogUtils.logError('Trying to set ${probabilities.length} quality probabilities instead of ${en.inter.RandomWeaponSpawner.QUALITY_LEVEL_COUNT}', cast { fileName: "src/en/inter/RandomWeaponSpawner.hx", lineNumber: 49, className: "en.inter.RandomWeaponSpawner", methodName: "setQualityProbabilities" });
            return;
        }
        var probabilitiesLength: Int = probabilities.length;
        for (i in 0...probabilitiesLength) {
            this.qualityProbabilities[i] = probabilities[i];
        }
        if (probabilities.length < this.qualityProbabilities.length) {
            var qualityProbabilitiesLength: Int = this.qualityProbabilities.length;
            for (i in probabilities.length...qualityProbabilitiesLength) {
                this.qualityProbabilities[i] = 0.0;
            }
        }
    }

    public override function outOfGameUpdate(): Void {
        super.outOfGameUpdate();
        if (!this.hasSpawnedItem && (!pr.Game.ME.isBossRush() || pr.Game.ME.bossRush.canGenerateArmory())) {
            this.delayer.addF(null, this.spawnItemInArmory, this.spawnDelayF);
            this.hasSpawnedItem = true;
        }
    }

    public function spawnItemInArmory(): Void {
        this.spawnItem(true);
    }

    public function spawnItem(inArmory: Bool): en.inter.ItemDrop {
        var random2: Int = Std.random(999);
        this.rseed = new Rand(this.baseSeed + random2);
        var possibleWeapons: { var map(default, never): (((({ var id: String; }) -> tool.InventItem)) -> Array<Dynamic>); } = this.getPossibleWeapons();
        var possibleItems: Array<Dynamic> = possibleWeapons.map((i) -> tool.InventItem.fromItem(i.id, null));
        var decisionHelper: tool.DecisionHelper = new tool.DecisionHelper((cast possibleItems : Array<Dynamic>));
        var decisionHelperElementsCount: Int = decisionHelper.elementsCount;
        for (var7 in 0...decisionHelperElementsCount) {
            if (!decisionHelper.all[var7].out && !this.isUnique(decisionHelper.all[var7].item)) {
                decisionHelper.all[var7].out = true;
            }
        }
        var decisionHelperElementsCount2: Int = decisionHelper.elementsCount;
        for (var58 in 0...decisionHelperElementsCount2) {
            if (!decisionHelper.all[var58].out) {
                var var67: tool.DecisionHelper.DecisionElement;
                var67 = decisionHelper.all[var58];
                decisionHelper.all[var58].item;
                var rseed2: Rand;
                rseed2 = this.rseed;
                var var79: Float;
                var79 = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var79;
                var67.score += ((Std.int(var79) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        var itemToSpawn: tool.InventItem = decisionHelper.getBest();
        if (itemToSpawn != null) {
            en.inter.RandomWeaponSpawner.lootGen.finalizeItem(itemToSpawn, null, false, null, null);
            this.applyQualities(itemToSpawn);
            var spawnedItem: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, itemToSpawn, true, inArmory);
            spawnedItem.init();
            spawnedItem.setPosCase(spawnedItem.cx, spawnedItem.cy, this.xr, this.yr);
            return spawnedItem;
        }
        return null;
    }

    public function isUnique(i: tool.InventItem): Bool {
        var ii: tool.InventItem;
        if (this._level.game.hero != null) {
            for (ii in this._level.game.hero.inventory.items) {
                if (ii.isSame(i)) {
                    return false;
                }
            }
        }
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) {
            ii = item.item;
            if (!this.allowSameItemKind && Type.enumEq(ii.kind, i.kind) || ii.isSame(i)) {
                return false;
            }
        }
        return true;
    }

    public function applyQualities(item: tool.InventItem): Void {
        var var11: Float;
        var var24: Float;
        var newQual: Int = item.getUpgradeLevel();
        var var4: Int = 0;
        while (var4 < en.inter.RandomWeaponSpawner.QUALITY_LEVEL_COUNT) {
            var i: Int = var4;
            var4++;
            var11 = this.qualityProbabilities[i];
            var rseed2: Rand = this.rseed;
            var seed2: Float = rseed2.seed;
            var24 = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var24;
            if (var11 >= ((Std.int(var24) & 1073741823) : Int) % 10007 / 10007.0) {
                newQual++;
            }
        }
        en.inter.RandomWeaponSpawner.lootGen.upgradeAndRerollItem(item, newQual);
    }

    public function getTargetTier(tier: String): Dynamic {
        switch (tier) {
            case "brutality":
                return (cast Data.tier.byId.get("Brutality") : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; });
            case "survival":
                return (cast Data.tier.byId.get("Survival") : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; });
            case "tactic":
                return (cast Data.tier.byId.get("Tactic") : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; });
            default:
                return null;
        }
    }

    public function getPossibleWeapons(): Dynamic {
        var allWeapons: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = (cast (Data.item.all));
        if (pr.Game.ME.isBossRush()) {
            var var8: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
            for (var15 in allWeapons) {
                if (!pr.Game.ME.bossRush.isItemDisabled(var15.id)) {
                    var8.push(var15);
                }
            }
            allWeapons = var8;
        }
        return allWeapons;
    }

    public function respawnInArmory(): Void {
        this.respawn(true);
    }

    public function respawn(inArmory: Bool): Void {
        var spawnedItem: en.inter.ItemDrop = this.spawnItem(inArmory);
        if (spawnedItem == null) {
            return;
        }
        if (inArmory) {
            spawnedItem.cy -= 8;
            var spawnedItemDelayer: Delayer = spawnedItem.delayer;
            var var14: LevelMap;
            var var8: (Void -> Void) = () -> {
        var var16: ((Float) -> Void);
        var from: Int = spawnedItem.cy * 24;
        var to: Int = this.cy * 24;
        var t: Array<Float> = [0.0];
        var tw2: Tweenie = spawnedItem.tw;
        var var13: (Void -> Dynamic) = () -> t[0];
        var var14: (Void -> Float) = (var13 == null ? null : () -> __anon_6276(var13));
        var var15: ((Dynamic) -> Void) = (_setV) -> t[0] = cast(_setV, Float);
        if (var15 == null) {
            var16 = null;
        } else {
            var16 = (__lam0: Float) -> __anon_6278(var15, __lam0);
        }
        var _tween: Tween = tw2.create_(var14, var16, null, 1.0, TType.TEaseOut, 700.0);
        var tw: Tween = _tween;
        _tween.onUpdate = () -> spawnedItem.setPosPixel((spawnedItem.cx + spawnedItem.xr) * 24.0, from + (to - from) * t[0]);
        return;
    };
            var spawnedItemCy: Int = spawnedItem.cy;
            var var12: Room;
            if (spawnedItem._level == null) {
                var12 = null;
            } else {
                if (spawnedItem._level == null) {
                    var14 = null;
                } else {
                    var14 = spawnedItem._level.map;
                }
                var12 = var14.getRoomAt(spawnedItem.cx, spawnedItem.cy);
            }
            spawnedItemDelayer.addS("", var8, 0.1 * (spawnedItemCy - (19 + var12.y)));
        }
    }

    public override function getCLID(): Int {
        return en.inter.RandomWeaponSpawner.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasSpawnedItem = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RandomWeaponSpawner.__eclids;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }
}

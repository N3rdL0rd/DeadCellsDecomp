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
    @:generated public static var __eclids: Array<Int> = [63211, 38538];

    public var spawnDelayF: Int;
    public var allowSameItemKind: Bool;
    public var tier: String;
    public var baseSeed: Int;
    public var rseed: Rand;
    public var hasSpawnedItem: Bool = false;
    public var qualityProbabilities: Array<Float>;

    public function new(lvl: pr.Level, x: Int, y: Int, tier: String, seed: Int, delayF: Int) {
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
        for (i in 0...probabilities.length) {
            this.qualityProbabilities[i] = probabilities[i];
        }
        if (probabilities.length < this.qualityProbabilities.length) {
            for (i in probabilities.length...this.qualityProbabilities.length) {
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
        var rnd: Int = Std.random(999);
        this.rseed = new Rand(this.baseSeed + rnd);
        var possible: { var map: ({ id: String } -> tool.InventItem) -> Array<tool.InventItem>; } = this.getPossibleWeapons();
        var decisionHelper: tool.DecisionHelper<tool.InventItem> = new tool.DecisionHelper<tool.InventItem>((possible.map((i) -> tool.InventItem.fromItem(i.id, null))));
        decisionHelper.remove(function(element1) return !this.isUnique(element1));
        decisionHelper.score(function(element2) {
            element2;
            var owner773 = this.rseed;
            return owner773.rand();
        });
        var itemToSpawn: tool.InventItem = decisionHelper.getBest();
        if (itemToSpawn != null) {
            en.inter.RandomWeaponSpawner.lootGen.finalizeItem(itemToSpawn, null, (null : level.Room), null);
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
        var newQual: Int = item.getUpgradeLevel();
        for (i in 0...en.inter.RandomWeaponSpawner.QUALITY_LEVEL_COUNT) {
            var prob: Float = this.qualityProbabilities[i];
            var rseed2: Rand = this.rseed;
            var seed2: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = seed2;
            var randValue: Float = ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0;
            if (prob >= randValue) {
                newQual++;
            }
        }
        en.inter.RandomWeaponSpawner.lootGen.upgradeAndRerollItem(item, newQual);
    }

    public function getTargetTier(tier: String): Dynamic {
        switch (tier) {
            case "brutality":
                return (cast Data.tier.byId.get("Brutality") : { var color: Int; var icon: Rows.ItemRowIcon; var id: String; });
            case "survival":
                return (cast Data.tier.byId.get("Survival") : { var color: Int; var icon: Rows.ItemRowIcon; var id: String; });
            case "tactic":
                return (cast Data.tier.byId.get("Tactic") : { var color: Int; var icon: Rows.ItemRowIcon; var id: String; });
            default:
                return null;
        }
    }

    public function getPossibleWeapons(): Dynamic {
        var allWeapons: Array<Rows.ItemRow2> = (cast (Data.item.all));
        if (pr.Game.ME.isBossRush()) {
            var var8: Array<Rows.ItemRow2> = ([] : Array<Rows.ItemRow2>);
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
            spawnedItem.delayer.addS("", function(): Void {
                var from: Int = spawnedItem.cy * 24;
                var to: Int = this.cy * 24;
                var t: Float = 0.0;
                var tw: Tween = spawnedItem.tw.create_(function(): Dynamic { return t; }, function(v: Dynamic): Void { t = cast(v, Float); }, null, 1.0, TType.TEaseOut, 700.0);
                tw.onUpdate = function(): Void {
                    spawnedItem.setPosPixel((spawnedItem.cx + spawnedItem.xr) * 24.0, (from : Float) + ((to : Float) - (from : Float)) * t);
                };
            }, 0.1 * (spawnedItem.cy - (19 + (spawnedItem._level == null ? null : (spawnedItem._level == null ? null : spawnedItem._level.map).getRoomAt(spawnedItem.cx, spawnedItem.cy)).y)));
        }
    }


    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RandomWeaponSpawner.__eclids;
    }

    @:generated public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    @:generated public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }
}

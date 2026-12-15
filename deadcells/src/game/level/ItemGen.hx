// This file has been completely decompiled.
package level;

import libs.Rand;
import libs.RandList;

enum __ClosureCtx_17724 {
    Ctx(arg0: tool.InventItem, arg1: Int, arg2: ItemGen);
}

class ItemGen {
    public var affixes: RandList;
    public var seed: Int;
    public var rseed: Rand;
    public var isScoringMode: Bool;
    public var maxRetries: Int;
    public var lastError: Dynamic;
    public var failed: Bool;

    public function new(seed: Int, isScoringMode: Bool) {
        this.maxRetries = 50;
        this.seed = seed;
        this.isScoringMode = isScoringMode;
        this.failed = false;
        this.rseed = new Rand(0);
        this.setSeed(seed);
        this.affixes = new RandList(this.rseed.random, cast null);
        for (a in (cast (cast (Data.affix.all)) : Array<{ var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }>)) {
            this.affixes.add(cast a, a.chance);
        }
    }

    public function setSeed(s: Int): Void {
        this.seed = s;
        this.rseed.initSeed(s, null);
    }

    public function finalizeLegendary(i: tool.InventItem): Void {
        if (i.canReceiveAffix("Colorless")) {
            i.addAffix("Colorless");
        }
    }

    public function generateStats(i: tool.InventItem, u: User, realUpLevel: Int = 0, legendary: Bool = false, colorless: Bool = false, forceAdvanced: Bool = false, retry: Int = 0, keptAffixes: Array<String>): Bool {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var31: String = "";
        var kept: Bool;
        var var40: Bool;
        var ok: Bool = true;
        i.affixes = ([] : Array<String>);
        if (i.hasTag("NoAffix")) {
            return true;
        }
        if (legendary && !i.canReceiveAffix("Legendary")) {
            legendary = false;
        }
        if (this.isScoringMode) {
            realUpLevel = 0;
        }
        var n: Int = 0;
        while (n < realUpLevel) {
            n++;
            i.addAffix("QualityUp", true);
        }
        if (legendary) {
            i.addAffix("Legendary");
        }
        if (legendary) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam115):
                        var31 = enumParam115;
                    case Active(enumParam116):
                        var31 = enumParam116;
                    case Talisman(enumParam117):
                        var31 = enumParam117;
                    case BagItem(enumParam118):
                        var31 = enumParam118;
                    case __D_Passive:
                        var31 = null;
                    case Consumable(enumParam119):
                        var31 = enumParam119;
                    case PreciousLoot(enumParam120):
                        var31 = enumParam120;
                    case Meta(enumParam121):
                        var31 = enumParam121;
                    case Perk(enumParam122):
                        var31 = enumParam122;
                    case Skin(enumParam123):
                        var31 = enumParam123;
                    case Head(enumParam124):
                        var31 = enumParam124;
                    case Aspect(enumParam125):
                        var31 = enumParam125;
                    case BossRushStatueUnlock(enumParam126):
                        var31 = enumParam126;
                }
                i._itemData = dataItem.byId.get(var31);
            }
            var legendAffixes: Array<{ var affix: String; }> = cast i._itemData.legendAffixes;
            if (legendAffixes != null) {
                for (affix in legendAffixes) {
                    if (keptAffixes != null) {
                        kept = false;
                        for (keptAffix in keptAffixes) {
                            if (keptAffix == affix.affix) {
                                kept = true;
                                break;
                            }
                        }
                        if (kept) {
                            continue;
                        }
                    }
                    i.addAffix(affix.affix, true);
                }
            }
        }
        n = 0;
        var randomTierAffixCount: Int = i.getRandomTierAffixCount();
        while (n < randomTierAffixCount) {
            n++;
            this.addRandomTierAffix(i);
        }
        var miscAffixes: Int = i.getMiscAffixCount();
        var reqAff: Int = miscAffixes;
        if (i.canReceiveAffix("DefensiveItem")) {
            var rseed2: Rand = this.rseed;
            var var85: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var85;
            var40 = ((Std.int(var85) & 1073741823) : Int) % 10007 / 10007.0 < (cast 0);
        } else {
            var40 = false;
        }
        if (var40) {
            i.addAffix("DefensiveItem");
        }
        if (i.canReceiveAffix("CannotInterrupt") && i.hasTag("HeavyWeapon")) {
            i.addAffix("CannotInterrupt");
        }
        if (i.canReceiveAffix("CantPutInBackpack") && i.hasTag("NoBackpackItem")) {
            i.addAffix("CantPutInBackpack", true);
        }
        ok = this.tryAddAffixes(i, miscAffixes, legendary, forceAdvanced, null);
        if (!ok) {
            if (retry < this.maxRetries) {
                return this.generateStats(i, u, realUpLevel, legendary, colorless, forceAdvanced, retry + 1, keptAffixes);
            }
            this.lastError = 'Not enough affixes (${(miscAffixes - miscAffixes)}/$miscAffixes)';
        }
        return ok;
    }

    public function tryAddAffixes(i: tool.InventItem, miscAffixes: Int, legendary: Bool, forceAdvanced: Null<Bool> = false, ignoreAdvanced: Null<Bool> = false): Bool {
        var rseed2: Rand;
        var var28: Float;
        var var34: Bool;
        if (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.affixesDisabled) {
            if (miscAffixes > 0) {
                rseed2 = this.rseed;
                var28 = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var28;
                var34 = ((Std.int(var28) & 1073741823) : Int) % 100 < 17 || cast(forceAdvanced, Bool);
            } else {
                var34 = false;
            }
            if (var34 && !cast(ignoreAdvanced, Bool) && this.addRandomAffix(i, 3)) {
                miscAffixes--;
            }
            var j: Int = 0;
            var var38: Int = miscAffixes;
            while (j < var38) {
                j++;
                if (this.addRandomAffix(i, 2)) {
                    miscAffixes--;
                }
            }
            if (miscAffixes > 0) {
                return false;
            }
        }
        return true;
    }

    public function rerollAndReplaceTierAffix(i: tool.InventItem, tierKind: String): Bool {
        var var7: String;
        var affKind: String;
        if (tierKind == null) {
            return false;
        }
        i.removeAllAffixes("BrutalityUp");
        i.removeAllAffixes("TacticUp");
        i.removeAllAffixes("SurvivalUp");
        if (tierKind == null) {
            var7 = "SurvivalUp";
            affKind = "SurvivalUp";
        } else {
            switch (tierKind) {
                case "Brutality":
                    var7 = "BrutalityUp";
                    affKind = "BrutalityUp";
                case "Survival":
                    var7 = "SurvivalUp";
                    affKind = "SurvivalUp";
                case "Tactic":
                    var7 = "TacticUp";
                    affKind = "TacticUp";
                default:
                    var7 = "SurvivalUp";
                    affKind = "SurvivalUp";
            }
        }
        if (!i.canReceiveAffix(var7)) {
            return false;
        }
        var n: Int = 0;
        var randomTierAffixCount: Int = i.getRandomTierAffixCount();
        while (n < randomTierAffixCount) {
            n++;
            i.addAffix(affKind);
        }
        return true;
    }

    public function addRandomTierAffix(i: tool.InventItem): Bool {
        if (!i.canReceiveAffix("SurvivalUp") && !i.canReceiveAffix("BrutalityUp") && !i.canReceiveAffix("TacticUp")) {
            return false;
        }
        var affixes: RandList = new RandList(this.rseed.random, cast null);
        if (i.canReceiveAffix("BrutalityUp")) {
            affixes.add("BrutalityUp", 10);
        }
        if (i.canReceiveAffix("TacticUp")) {
            affixes.add("TacticUp", 10);
        }
        if (i.canReceiveAffix("SurvivalUp")) {
            affixes.add("SurvivalUp", 10);
        }
        i.addAffix(affixes.draw(null));
        return true;
    }

    public function addRandomAffix(i: tool.InventItem, g: Int): Bool {
        var var7: ((Dynamic) -> Bool);
        var affixes2: RandList = this.affixes;
        var var5: (({ var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }) -> Bool) = (function(__a0: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }): Bool { return __anon_31626(i, g, this, __a0); });
        var7 = var5;
        var a: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = affixes2.filteredDraw(var7, this.rseed.random);
        if (a == null) {
            return false;
        }
        i.addAffix(a.id);
        return true;
    }

    public static function __anon_31626(i: tool.InventItem, __cx1: Int, __cx2: ItemGen, g: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }): Bool {
        if (g.group == __cx1 && i.canReceiveAffix(g.id)) {
            if (__cx2.isScoringMode) {
                return !cast(g.commonProps.notInScoring, Bool);
            }
            return true;
        }
        return false;
    }
}

// This file has been completely decompiled.
package level;

import libs.Rand;
import libs.RandList;

class ItemGen {
    public var affixes: RandList<Rows.AffixRow>;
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
        var all = (cast (cast (Data.affix.all)) : Array<Rows.AffixRow>);
        var index:Int = 0;
        while (index < all.length) {
            var a = all[index++];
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
        var enumParam: String;
        var flag: Bool;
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
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iKind: tool.InventItemKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam115):
                        enumParam = enumParam115;
                    case Active(enumParam116):
                        enumParam = enumParam116;
                    case Talisman(enumParam117):
                        enumParam = enumParam117;
                    case BagItem(enumParam118):
                        enumParam = enumParam118;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam119):
                        enumParam = enumParam119;
                    case PreciousLoot(enumParam120):
                        enumParam = enumParam120;
                    case Meta(enumParam121):
                        enumParam = enumParam121;
                    case Perk(enumParam122):
                        enumParam = enumParam122;
                    case Skin(enumParam123):
                        enumParam = enumParam123;
                    case Head(enumParam124):
                        enumParam = enumParam124;
                    case Aspect(enumParam125):
                        enumParam = enumParam125;
                    case BossRushStatueUnlock(enumParam126):
                        enumParam = enumParam126;
                }
                i._itemData = dataItem.byId.get(enumParam);
            }
            var legendAffixes: Array<{ var affix: String; }> = cast i._itemData.legendAffixes;
            if (legendAffixes != null) {
                for (affix in legendAffixes) {
                    if (keptAffixes != null) {
                        var kept: Bool = false;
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
            var rseed: Rand = this.rseed;
            var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            flag = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < (cast 0);
        } else {
            flag = false;
        }
        if (flag) {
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
        if (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.affixesDisabled) {
            var flag: Bool;
            if (miscAffixes > 0) {
                var rseed: Rand;
                rseed = this.rseed;
                var seed: Float;
                seed = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed;
                flag = ((Std.int(seed) & 1073741823) : Int) % 100 < 17 || cast(forceAdvanced, Bool);
            } else {
                flag = false;
            }
            if (flag && !cast(ignoreAdvanced, Bool) && this.addRandomAffix(i, 3)) {
                miscAffixes--;
            }
            var j: Int = 0;
            var miscAffixes2: Int = miscAffixes;
            while (j < miscAffixes2) {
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
        if (tierKind == null) {
            return false;
        }
        i.removeAllAffixes("BrutalityUp");
        i.removeAllAffixes("TacticUp");
        i.removeAllAffixes("SurvivalUp");
        var affKind: String;
        if (tierKind == null) {
            affKind = "SurvivalUp";
        } else {
            switch (tierKind) {
                case "Brutality":
                    affKind = "BrutalityUp";
                case "Survival":
                    affKind = "SurvivalUp";
                case "Tactic":
                    affKind = "TacticUp";
                default:
                    affKind = "SurvivalUp";
            }
        }
        if (!i.canReceiveAffix(affKind)) {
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
        var affixes: RandList<String> = new RandList(this.rseed.random, cast null);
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
        var a: Rows.AffixRow = this.affixes.filteredDraw(((function(affix: Rows.AffixRow): Bool {
            if (affix.group == g && i.canReceiveAffix(affix.id)) {
                if (this.isScoringMode) {
                    return !cast(affix.commonProps.notInScoring, Bool);
                }
                return true;
            }
            return false;
        }) : (Dynamic) -> Bool), this.rseed.random);
        if (a == null) {
            return false;
        }
        i.addAffix(a.id);
        return true;
    }
}

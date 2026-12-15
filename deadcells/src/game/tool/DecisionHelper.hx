// This file has been completely decompiled.
package tool;

import level.LevelMap;
import level.Room;

class DecisionHelper {
    public var elementsCount: Int;
    public var all: Array<tool.DecisionHelper.DecisionElement>;

    public function new(items: Array<Dynamic>) {
        this.initDecisionElements(items);
    }

    public inline function getElements(): Array<tool.DecisionHelper.DecisionElement> {
        return this.all;
    }

    public function reset(resetOut: Bool = true, resetScore: Bool = true): Void {
        var elementsCount2: Int = this.elementsCount;
        for (i in 0...elementsCount2) {
            if (resetOut) {
                this.all[i].out = false;
            }
            if (resetScore) {
                this.all[i].score = 0.0;
            }
        }
    }

    public function resetWithItems<T>(items: Array<T>): Void {
        var length2: Int = items.length;
        if (this.elementsCount < length2) {
            this.initDecisionElements(items);
        } else {
            this.elementsCount = items.length;
            var elementsCount2: Int = this.elementsCount;
            for (i in 0...elementsCount2) {
                this.all[i].item = items[i];
                this.all[i].out = false;
                this.all[i].score = 0.0;
            }
        }
    }

    public function remove(cb: ((Dynamic) -> Bool)): Void {
        var elementsCount2: Int = this.elementsCount;
        for (i in 0...elementsCount2) {
            if (!this.all[i].out && cb(this.all[i].item)) {
                this.all[i].out = true;
            }
        }
    }

    public function removeValue(item: Dynamic): Void {
        var elementsCount2: Int = this.elementsCount;
        for (i in 0...elementsCount2) {
            if (!this.all[i].out) {
                if (this.all[i].item == item) {
                    this.all[i].out = true;
                }
            }
        }
    }

    public function keepOnly(cb: ((Dynamic) -> Bool)): Void {
        var elementsCount2: Int = this.elementsCount;
        for (i in 0...elementsCount2) {
            if (!this.all[i].out && !cb(this.all[i].item)) {
                this.all[i].out = true;
            }
        }
    }

    public function score(cb: ((Dynamic) -> Float)): Void {
        var var17: tool.DecisionHelper.DecisionElement;
        var elementsCount2: Int = this.elementsCount;
        for (i in 0...elementsCount2) {
            if (!this.all[i].out) {
                var17 = this.all[i];
                var17.score += cb(this.all[i].item);
            }
        }
    }

    public function countRemaining(): Int {
        var remainingCount: Int = 0;
        var elementsCount2: Int = this.elementsCount;
        for (i in 0...elementsCount2) {
            if (!this.all[i].out) {
                remainingCount++;
            }
        }
        return remainingCount;
    }

    public function isEmpty(): Bool {
        var var1: Int = 0;
        var elementsCount2: Int = this.elementsCount;
        for (var4 in 0...elementsCount2) {
            if (!this.all[var4].out) {
                var1++;
            }
        }
        return var1 == 0;
    }

    public function iterateRemainings(cb: ((Dynamic, Float) -> Void)): Void {
        var elementsCount2: Int = this.elementsCount;
        for (i in 0...elementsCount2) {
            if (!this.all[i].out) {
                cb(this.all[i].item, this.all[i].score);
            }
        }
    }

    public function getScore(item: Dynamic): Null<Float> {
        var elementsCount2: Int = this.elementsCount;
        for (i in 0...elementsCount2) {
            if (this.all[i].item == item) {
                if (!this.all[i].out) {
                    return this.all[i].score;
                }
                return null;
            }
        }
        return null;
    }

    public function getBest<T>(): T {
        var best: tool.DecisionHelper.DecisionElement = null;
        var elementsCount2: Int = this.elementsCount;
        for (i in 0...elementsCount2) {
            if (!this.all[i].out) {
                if (best != null) {
                    if (best.score >= this.all[i].score) {
                        continue;
                    }
                }
                best = this.all[i];
            }
        }
        if (best == null) {
            return cast null;
        }
        return cast best.item;
    }

    public function getRemainingRandom<T>(rnd: ((Int) -> Int)): T {
        var var2: Int = 0;
        var elementsCount2: Int = this.elementsCount;
        for (var5 in 0...elementsCount2) {
            if (!this.all[var5].out) {
                var2++;
            }
        }
        var wantedIndex: Int = rnd(var2);
        var remainingIndex: Int = 0;
        var elementsCount3: Int = this.elementsCount;
        for (i in 0...elementsCount3) {
            if (this.all[i].out) {
                continue;
            }
            if (remainingIndex == wantedIndex) {
                return cast (this.all[i].item);
            }
            remainingIndex++;
        }
        return cast null;
    }

    public function getScoredRandom<T>(rnd: ((Float, Float, ?Null<Bool>) -> Float)): T {
        var curEntryPct: Float;
        var totalScore: Float = 0.0;
        var elementsCount2: Int = this.elementsCount;
        for (i in 0...elementsCount2) {
            if (this.all[i].out) {
                continue;
            }
            totalScore += this.all[i].score;
        }
        if (totalScore == 0.0) {
            return cast null;
        }
        var pct: Float = 1.0 / totalScore;
        var chance: Float = rnd(0.0, 1.0);
        var total: Float = 0.0;
        var elementsCount3: Int = this.elementsCount;
        for (i in 0...elementsCount3) {
            if (this.all[i].out) {
                continue;
            }
            curEntryPct = this.all[i].score * pct;
            if (chance >= total && chance < total + curEntryPct) {
                return cast (this.all[i].item);
            }
            total += curEntryPct;
        }
        return cast null;
    }

    public function initDecisionElements(items: Array<Dynamic>): Void {
        var all2: Array<tool.DecisionHelper.DecisionElement>;
        var decisionElement: tool.DecisionHelper.DecisionElement;
        this.elementsCount = items.length;
        var elementsCount2: Int = this.elementsCount;
        var var4: Array<tool.DecisionHelper.DecisionElement> = ([] : Array<tool.DecisionHelper.DecisionElement>);
        if (elementsCount2 > 0) {
            var4[elementsCount2 - 1] = cast null;
        }
        this.all = var4;
        var elementsCount3: Int = this.elementsCount;
        for (i in 0...elementsCount3) {
            all2 = cast this.all;
            decisionElement = new tool.DecisionHelper.DecisionElement(items[i]);
            all2[i] = decisionElement;
        }
    }
}










enum __ClosureCtx_13641 {
    Ctx(arg0: en.mob.Pitcher, arg1: Array<Dynamic>, arg2: Array<Int>, arg3: Array<Int>);
}

enum __ClosureCtx_13649 {
    Ctx(arg0: en.mob.Pitcher, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: en.bu.ThrownRock);
}



@:native("tool._DecisionHelper.DecisionElement")
class DecisionElement {
    public var item: Dynamic;
    public var score: Float;
    public var out: Bool;

    public function new(item: Dynamic) {
        this.out = false;
        this.score = 0.0;
        this.item = item;
    }
}


enum __ClosureCtx_18028 {
    Ctx(arg0: (({ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) -> Bool), arg1: Bool, arg2: level.LootGen);
}

enum __ClosureCtx_18033 {
    Ctx(arg0: LevelMap, arg1: Int);
}

enum __ClosureCtx_18048 {
    Ctx(arg0: level.LootGen, arg1: Array<Dynamic>);
}

enum __ClosureCtx_18053 {
    Ctx(arg0: Array<Dynamic>, arg1: level.LootGen, arg2: Array<Dynamic>, arg3: ((Room) -> Bool), arg4: tool.InventItem);
}

enum __ClosureCtx_18056 {
    Ctx(arg0: level.LootGen, arg1: Array<Dynamic>, arg2: Array<Dynamic>, arg3: Array<Int>, arg4: tool.InventItem);
}

enum __ClosureCtx_18058 {
    Ctx(arg0: level.LootGen, arg1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; });
}

enum __ClosureCtx_18103 {
    Ctx(arg0: String, arg1: Int, arg2: level.LootGen);
}

enum __ClosureCtx_18106 {
    Ctx(arg0: String, arg1: level.LootGen);
}





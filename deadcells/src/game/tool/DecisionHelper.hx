// This file has been completely decompiled.
package tool;

import level.LevelMap;
import level.Room;

class DecisionHelper<T> {
    public var elementsCount: Int;
    public var all: Array<tool.DecisionHelper.DecisionElement<T>>;

    public function new(items: Array<T>) {
        this.initDecisionElements(items);
    }

    public inline function getElements(): Array<tool.DecisionHelper.DecisionElement<T>> {
        return this.all;
    }

    public function reset(resetOut: Bool = true, resetScore: Bool = true): Void {
        for (i in 0...this.elementsCount) {
            if (resetOut) {
                this.all[i].out = false;
            }
            if (resetScore) {
                this.all[i].score = 0.0;
            }
        }
    }

    public function resetWithItems(items: Array<T>): Void {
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

    public inline function remove(cb: ((T) -> Bool)): Void {
        for (i in 0...this.elementsCount) {
            if (!this.all[i].out && cb(this.all[i].item)) {
                this.all[i].out = true;
            }
        }
    }

    public inline function removeValue(item: T): Void {
        for (i in 0...this.elementsCount) {
            if (!this.all[i].out) {
                if (this.all[i].item == item) {
                    this.all[i].out = true;
                }
            }
        }
    }

    public inline function keepOnly(cb: ((T) -> Bool)): Void {
        for (i in 0...this.elementsCount) {
            if (!this.all[i].out && !cb(this.all[i].item)) {
                this.all[i].out = true;
            }
        }
    }

    public inline function score(cb: ((T) -> Float)): Void {
        for (i in 0...this.elementsCount) {
            if (!this.all[i].out) {
                this.all[i].score += cb(this.all[i].item);
            }
        }
    }

    public inline function countRemaining(): Int {
        var remainingCount: Int = 0;
        for (i in 0...this.elementsCount) {
            if (!this.all[i].out) {
                remainingCount++;
            }
        }
        return remainingCount;
    }

    public inline function isEmpty(): Bool {
        var var1: Int = 0;
        for (var4 in 0...this.elementsCount) {
            if (!this.all[var4].out) {
                var1++;
            }
        }
        return var1 == 0;
    }

    public inline function iterateRemainings(cb: ((T, Float) -> Void)): Void {
        for (i in 0...this.elementsCount) {
            if (!this.all[i].out) {
                cb(this.all[i].item, this.all[i].score);
            }
        }
    }

    public inline function getScore(item: T): Null<Float> {
        for (i in 0...this.elementsCount) {
            if (this.all[i].item == item) {
                if (!this.all[i].out) {
                    return this.all[i].score;
                }
                return null;
            }
        }
        return null;
    }

    public function getBest(): T {
        var best: tool.DecisionHelper.DecisionElement<T> = null;
        for (i in 0...this.elementsCount) {
            if (!this.all[i].out && (best == null || this.all[i].score > best.score)) {
                best = this.all[i];
            }
        }
        if (best == null) {
            return cast null;
        }
        return cast best.item;
    }

    public function getRemainingRandom(rnd: ((Int) -> Int)): T {
        var var2: Int = 0;
        for (var5 in 0...this.elementsCount) {
            if (!this.all[var5].out) {
                var2++;
            }
        }
        var wantedIndex: Int = rnd(var2);
        var remainingIndex: Int = 0;
        for (i in 0...this.elementsCount) {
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

    public function getScoredRandom<T>(rnd: ((Float, Float, ?Bool) -> Float)): T {
        var totalScore: Float = 0.0;
        for (i in 0...this.elementsCount) {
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
        for (i in 0...this.elementsCount) {
            if (this.all[i].out) {
                continue;
            }
            var curEntryPct: Float;
            curEntryPct = this.all[i].score * pct;
            if (chance >= total && chance < total + curEntryPct) {
                return cast (this.all[i].item);
            }
            total += curEntryPct;
        }
        return cast null;
    }

    public function initDecisionElements(items: Array<T>): Void {
        this.elementsCount = items.length;
        var elementsCount2: Int = this.elementsCount;
        var var4: Array<tool.DecisionHelper.DecisionElement<T>> = ([] : Array<tool.DecisionHelper.DecisionElement<T>>);
        if (elementsCount2 > 0) {
            var4[elementsCount2 - 1] = cast null;
        }
        this.all = var4;
        for (i in 0...this.elementsCount) {
            this.all[i] = new tool.DecisionHelper.DecisionElement<T>(items[i]);
        }
    }
}










enum __ClosureCtx_13641 {
    Ctx(arg0: en.mob.Pitcher, arg1: Array<Dynamic>, arg2: Array<Int>, arg3: Array<Int>);
}

enum __ClosureCtx_13649 {
    Ctx(arg0: en.mob.Pitcher, arg1: Rows.MobSkillRow, arg2: en.bu.ThrownRock);
}



@:native("tool._DecisionHelper.DecisionElement")
class DecisionElement<T> {
    public var item: T;
    public var score: Float;
    public var out: Bool;

    public function new(item: T) {
        this.out = false;
        this.score = 0.0;
        this.item = item;
    }
}


enum __ClosureCtx_18028 {
    Ctx(arg0: ((Rows.ItemRow2) -> Bool), arg1: Bool, arg2: level.LootGen);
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
    Ctx(arg0: level.LootGen, arg1: Rows.ItemRow2);
}

enum __ClosureCtx_18103 {
    Ctx(arg0: String, arg1: Int, arg2: level.LootGen);
}

enum __ClosureCtx_18106 {
    Ctx(arg0: String, arg1: level.LootGen);
}





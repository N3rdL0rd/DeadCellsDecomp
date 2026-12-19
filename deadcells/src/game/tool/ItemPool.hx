// This file has been completely decompiled.
package tool;

import libs.Rand;
import libs.misc.Lib;

class ItemPool {
    public var cursor: Int;
    public var all: Array<tool.InventItem>;
    public var rseed: Rand;

    public function new(a: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>, rseed: Rand) {
        this.rseed = rseed;
        var var3: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (var11 in a) {
            var3.push(tool.InventItem.fromItem(var11.id, null));
        }
        this.all = var3.copy();
        this.cursor = 0;
        this.shuffle();
    }

    public function next(): tool.InventItem {
        var i: tool.InventItem = this.all[this.cursor++];
        var cursor2: Int = this.cursor;
        if (cursor2 >= this.all.length) {
            this.cursor = 0;
            this.shuffle();
        }
        return i;
    }

    public function draw(): tool.InventItem {
        if (this.all.length == 0) {
            return null;
        }
        return this.next().clone(false, null);
    }

    public function drawGroup(g: Int): tool.InventItem {
        return this.drawCond((i) -> i.isGroup(g));
    }

    public function drawCond(cond: ((tool.InventItem) -> Bool)): tool.InventItem {
        var tries: Int = this.all.length * 2;
        while (tries > 0) {
            var i: tool.InventItem = this.next();
            var var7: Bool;
            var7 = cond(i);
            if (var7) {
                return i.clone(false, null);
            }
            tries--;
        }
        return null;
    }

    public function countCond(cond: ((tool.InventItem) -> Bool)): Int {
        var ret: Int = 0;
        for (item in this.all) {
            if (cond(item)) {
                ret++;
            }
        }
        return ret;
    }

    public function shuffle(): Void {
        var last: tool.InventItem = this.all[this.all.length - 1];
        var tries: Int = 10;
        while (true) {
            Lib.shuffleVector((cast this.all : Array<Dynamic>), this.rseed.random);
            var var18: Int;
            var18 = tries;
            tries--;
            if (var18 <= 0) {
                break;
            }
            if (this.all[0] != last) {
                if (this.all[1] != last) {
                    break;
                }
            }
        }
    }
}

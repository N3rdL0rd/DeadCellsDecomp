// This file has been completely decompiled.
package tool;

import libs.Rand;
import libs.misc.Lib;

class ItemPool {
    public var cursor: Int;
    public var all: Array<tool.InventItem>;
    public var rseed: Rand;

    public function new(a: Array<Rows.ItemRow2>, rseed: Rand) {
        this.rseed = rseed;
        var inventItems: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        for (item in a) {
            inventItems.push(tool.InventItem.fromItem(item.id, null));
        }
        this.all = inventItems.copy();
        this.cursor = 0;
        this.shuffle();
    }

    public function next(): tool.InventItem {
        var i: tool.InventItem = this.all[this.cursor++];
        var cursor: Int = this.cursor;
        if (cursor >= this.all.length) {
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
            var cond2: Bool;
            cond2 = cond(i);
            if (cond2) {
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
            var tries2: Int;
            tries2 = tries;
            tries--;
            if (tries2 <= 0) {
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

// This file has been completely decompiled.
package ui.sel;

import ui.sel.GridSelector;
import libs.Process as Pkg_libs_Process;
import ui.NewItemDesc;
import ui.icon.Icon;

class ItemSelector extends GridSelector {
    public var groups: Array<Int>;
    public var items: Array<String>;
    public var itemDesc: NewItemDesc;
    public var chosenItem: String;
    public var validateCb: ((String) -> Void);

    public function new(groups: Array<Int>, validateCb: ((String) -> Void)) {
        this.groups = groups;
        this.validateCb = validateCb;
        super();
    }

    public override function get_wid(): Int {
        return 6;
    }

    public override function initGrid(): Void {
        this.items = ([] : Array<String>);
        var dataItems: Array<Rows.ItemRow2> = (cast Data.item.all : Array<Rows.ItemRow2>).copy();
        for (item in dataItems) {
            if (this.itemIsFiltered(item)) {
                this.items.push(item.id);
            }
        }
        this.items.sort(function(a: String, b: String): Int {
            var scoreA: Int = 0;
            var scoreB: Int = 0;
            for (i in 0...this.groups.length) {
                var group: Int = this.groups[i];
                if ((cast Data.item.byId.get(a) : Rows.ItemRow2).group == group) {
                    scoreA = i;
                }
                if ((cast Data.item.byId.get(b) : Rows.ItemRow2).group == group) {
                    scoreB = i;
                }
            }
            var score: Int = 0;
            if (scoreB < scoreA) {
                score = 1;
            } else {
                if (scoreA < scoreB) {
                    score = -1;
                }
            }
            return score;
        });
        this.items.sort((a: String, b: String) -> (pr.Game.ME.user.itemMeta.hasUnlockedItem(a) && !pr.Game.ME.user.itemMeta.hasUnlockedItem(b) ? -1 : 1));
        super.initEntries(this.items.length);
        super.selectEntryAt(0, 0);
    }

    public function itemIsFiltered(item: Rows.ItemRow2): Bool {
        var inGroup: Bool = false;
        for (group in this.groups) {
            if (item.group == group) {
                inGroup = true;
                break;
            }
        }
        if (inGroup) {
            return item.droppable;
        }
        return false;
    }

    public override function initRightFlow(): Void {
        this.rightFlow = new h2d.Flow(this.mainFlow);
        this.itemDesc = new NewItemDesc(this, null, cast -1, null, false, true);
        this.rightFlow.addChild(this.itemDesc);
    }

    public override function isEntryLocked(i: Int): Bool {
        return !pr.Game.ME.user.itemMeta.hasUnlockedItem(this.items[i]);
    }

    public override function getIconBmp(i: Int, p: h2d.Object): h2d.Object {
        return Icon.createItemIcon(this.items[i], p);
    }

    public override function updateRightFlow(): Void {
        var flow: h2d.Flow = this.rightFlow;
        var var16: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var17: Float = this.get_pixelScale() * 20.0;
        var var23: Float = Std.int(var16 * 0.5 + Std.int(var17));
        flow.x = var23;
        var flow2: h2d.Flow = this.rightFlow;
        var var30: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var34: Float = var30 - this.itemDesc.hei;
        var var37: Float = Std.int(var34) >> 1;
        flow2.y = var37;
        this.itemDesc.setItem((super.getEntryAt(this.curX, this.curY).isLocked ? null : this.getInventItem()));
    }

    public function getInventItem(): tool.InventItem {
        return tool.InventItem.fromItem(this.itemFromEntry(super.getEntryAt(this.curX, this.curY)), null);
    }

    public override function getTitleText(): String {
        return Lang.getGroupName(this.groups[0], true);
    }

    public function itemFromEntry(entry: { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; }): String {
        return this.items[entry.i];
    }

    public override function onResize(): Void {
        super.onResize();
        this.itemDesc.onResize();
    }

    public override function onValidate(): Void {
        if (!super.getEntryAt(this.curX, this.curY).isLocked) {
            this.chosenItem = this.itemFromEntry(super.getEntryAt(this.curX, this.curY));
            this.validateCb(this.chosenItem);
        }
        super.onValidate();
    }

    public static function __anon_6724(var0: ((String, String) -> Int), var1: Dynamic, var2: Dynamic): Int {
        var var3: String = (var1 == null ? null : Std.string(var1));
        var var4: String = (var2 == null ? null : Std.string(var2));
        return var0(var3, var4);
    }
}

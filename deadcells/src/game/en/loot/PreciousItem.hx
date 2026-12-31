// This file has been completely decompiled.
package en.loot;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.slib.SpritePivot;
import ui.icon.Icon;

class PreciousItem extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem): en.loot.PreciousItem {
        var e: en.loot.PreciousItem = new en.loot.PreciousItem(lvl, x, y, i);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [16024, 35645, 38538];

    @:s public var item: tool.InventItem;
    public var icon: Icon;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        super(lvl, x, y);
        this.item = i;
        this.magnetDist = cast 8;
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 1.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        @:bypassAccessor this.floating = false;
        this.tailColor = 16749082;
        this.needSightToMagnet = true;
        this.detectsWater = false;
        this._level.fx.lootSpawn(this, 0.5, 1, cast(this.tailColor, Int));
        super.lockFor(0.6 + Math.random() * 0.20000000000000007);
        var cd: tool.Cooldown = this.cd;
        cd._setF(455081984, (0.2 + Math.random() * 0.2) * cd.baseFps, false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", null, null, null, null, null, null);
        this.icon = Icon.createItemIcon(this.item.getKindId(), null);
        this.icon.setCenterRatio(0.5, cast 1);
        this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_BACK);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.icon != null) {
            this.icon.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var icon: Icon = this.icon;
        icon.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        icon.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        if (!this.cd.fastCheck.exists(455081984)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(455081984, (0.2 + Math.random() * 0.2) * cd2.baseFps, false);
            this._level.fx.moneyShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var icon: Icon = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
    }

    public override function pickUp(h: en.Hero): Void {
        var prettifyPrice: Int;
        super.pickUp(h);
        this._level.fx.pickUpMoney((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var item2: tool.InventItem = this.item;
        var kind2: tool.InventItemKind = item2.kind;
        switch (kind2) {
            case PreciousLoot(_):
                prettifyPrice = Const.prettifyPrice(cast(item2.getItemData().props.power, Float));
            default:
                prettifyPrice = 0;
        }
        h.addMoney(prettifyPrice);
        {
            var prettifyPrice2: Int;
            var item3: tool.InventItem = this.item;
            var kind5: tool.InventItemKind = item3.kind;
            switch (kind5) {
                case PreciousLoot(_):
                    prettifyPrice2 = Const.prettifyPrice(cast(item3.getItemData().props.power, Float));
                default:
                    prettifyPrice2 = 0;
            }
            super.popText(Lang.t.get("+::n:: {iconCoin@img}", { _n: prettifyPrice2 }), 16760576);
        }
        if (!this._level.cd.fastCheck.exists(134217728)) {
            var cd2: Cooldown = this._level.cd;
            cd2._setF(134217728, 0.05 * this._level.cd.baseFps, true, null);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/inter/gold_1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.PreciousItem.__eclids;
    }
}

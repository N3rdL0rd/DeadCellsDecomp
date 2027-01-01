// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.data.GetText;
import ui.Position;
import ui.Text;
import ui.Tooltip;

class ShopReroll extends en.Interactive {
    public static var __eclids: Array<Int> = [32699, 47977, 38538];

    @:s public var cat: String;
    @:s public var oldCat: Null<Int>;
    @:s public var boothX: Int;
    public var icon: h2d.Bitmap;
    @:s public var remainUses: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, bx: Int) {
        super(lvl, x, y);
        this.boothX = bx;
        this.xr = 0.5;
        super.disableAllPhysics();
        this.hei = 38.400000000000006;
        this.needsLongPress = true;
        super.setAffectS(31, 99999.0);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("initDelay", 0.5 * this.cd.baseFps, false);
        this.remainUses = Std.int(cast Const.value0("MaxShopRerolls"));
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "shopCatStele", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        super.setGlowColor(16416773, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainAction");
        this.icon = new h2d.Bitmap(Assets.gameElements.getTile("shopCatReroll"), null);
        this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_BACK);
        var iconTile: h2d.Tile = this.icon.tile;
        iconTile.dx = -Std.int(0.5 * iconTile.width);
        iconTile.dy = -Std.int(0.5 * iconTile.height);
        super.setPermanentLightTip(Lang.t.untranslated(Std.int(cast 0) + "{iconCoin@img}"), null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var flag: Bool;
        if (super.canBeActivated(by) && this.visible) {
            flag = by.sightCheck(this);
        } else {
            flag = false;
        }
        if (flag) {
            return !this.cd.has("initDelay");
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: Tooltip = super.createLargeTip(null);
        e.offset = 30;
        e.pos = Position.Top;
        e.activate(Lang.t._("Renouveler la boutique"), null, true);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        {
            var icon: h2d.Bitmap = this.icon;
            icon.x = (this.cx + this.xr) * 24.0;
            icon.y = (this.cy + this.yr) * 24.0 - 55.0;
        }
        this.icon.set_visible(this.visible);
        if (this.visible && Std.int(cast 0) > 0 && !this.permanentLT.visible) {
            this.permanentLT.show();
        } else {
            if ((!this.visible || Std.int(cast 0) <= 0) && this.permanentLT.visible) {
                this.permanentLT.hide();
            }
        }
        if (!this.cd.hasSetF("colorUpdate", 0.5 * this.cd.baseFps, false)) {
            var pText: Text = this.pText;
            pText.set_textColor(Std.int(cast 0) <= this._level.game.data.money ? cast(Text.COLORS.get("GO"), Int) : cast(Text.COLORS.get("LO"), Int));
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var icon: h2d.Bitmap = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.icon.set_visible(this.visible && !this.isOutOfGame);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!lp) {
            super.popError(Lang.t._("Maintenez pour renouveler la boutique"), null);
            return;
        }
        if (this._level.game.data.money < Std.int(cast 0)) {
            super.popError(Lang.t._("Pas assez d'or !"), null);
            this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 2);
            return;
        }
        if (Std.int(cast 0) > 0) {
            by.substractMoney(Std.int(cast 0));
            var n2: Int = Std.int(cast 0);
            by.popText(Lang.t.get("-::n:: {iconCoin@img}", { _n: n2 }), 16744448);
        }
        this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_sell, cast 1, null, null);
        var e: en.inter.ShopBooth;
        var e: en.inter.ShopBooth;
        for (e2 in this._level.getEntities(en.inter.ShopBooth)) {
            e = e2;
            var n3: Int;
            if (e._level == null) {
                n3 = -1;
            } else {
                var levelMap: LevelMap = e.getLevelMap();
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
                var cellToRoom: Int = (eCx >= 0 && eCx < levelMap.wid && eCy >= 0 && eCy < levelMap.hei ? levelMap.cellToRoom[eCx + eCy * levelMap.wid] : -1);
                n3 = cellToRoom;
            }
            var n4: Int;
            if (this._level == null) {
                n4 = -1;
            } else {
                var levelMap2: LevelMap = this.getLevelMap();
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                var cellToRoom2: Int = (cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei ? levelMap2.cellToRoom[cx2 + cy2 * levelMap2.wid] : -1);
                n4 = cellToRoom2;
            }
            if (n3 == n4) {
                e.destroy();
            }
        }
        var x: Int = this.boothX;
        var n: Int = Std.int(cast Const.value0("MaxShopItems"));
        var i: Int = 0;
        var rerollAffixCount: Int = Std.int(cast Const.value0("MaxShopRerolls")) + 1 - this.remainUses;
        var mi: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
        while (n > 0) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap3: LevelMap = this.getLevelMap();
                roomAt = levelMap3.getRoomAt(this.cx, this.cy);
            }
            if (i >= roomAt.merchant.items.length) {
                break;
            }
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap4: LevelMap = this.getLevelMap();
                roomAt2 = levelMap4.getRoomAt(this.cx, this.cy);
            }
            mi = roomAt2.merchant.items[i];
            if (this.isValidItem(mi)) {
                var j: Int = 0;
                while (j < rerollAffixCount) {
                    j++;
                    mi.i.addAffix("ShopRerolled", mi.i.isGroup(8));
                }
                var newPrice: Int = mi.i.getDefaultPriceWithAffixes();
                var priceDiff: Int = newPrice - mi.p;
                mi.p = newPrice;
                e = new en.inter.ShopBooth(this._level, x, this.cy, mi.i, mi.p);
                e.init();
                var text: String = Lang.t._("+::n:: {iconCoin@img}",{ n: priceDiff });
                e.popText(text, 16711680);
                var fx2: Fx = this._level.fx;
                var eCx2: Int = e.cx;
                var eCx3: Float = e.cx;
                var eXr: Float = e.xr;
                var value: Float = eCx3 + e.xr;
                var eCy2: Int = e.cy;
                var eCy3: Float = e.cy;
                var eYr: Float = e.yr;
                var value2: Float = eCy3 + e.yr;
                var eHei: Float = e.hei;
                fx2.shopReroll(value * 24.0, value2 * 24.0 - e.hei * 0.5, 16754176);
                x += Std.int(cast Const.value0("ShopItemDistance"));
                n--;
                var roomAt3: Room;
                if (this._level == null) {
                    roomAt3 = null;
                } else {
                    var levelMap5: LevelMap = this.getLevelMap();
                    roomAt3 = levelMap5.getRoomAt(this.cx, this.cy);
                }
                roomAt3.merchant.items.splice(i, 1);
            } else {
                i++;
            }
        }
        this.remainUses--;
        var hasNext: Bool = false;
        var roomAt4: Room;
        if (this._level == null) {
            roomAt4 = null;
        } else {
            var levelMap6: LevelMap = this.getLevelMap();
            roomAt4 = levelMap6.getRoomAt(this.cx, this.cy);
        }
        for (mi in roomAt4.merchant.items) {
            if (this.isValidItem(mi)) {
                hasNext = true;
                break;
            }
        }
        if (!hasNext || this.remainUses <= 0) {
            this.destroyWithFx();
        }
    }

    public function isValidItem(mi: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }): Bool {
        if (this.cat == null && this.oldCat == null || this.cat != null && mi.cat == this.cat) {
            return true;
        }
        return this.oldCat != null && mi.oldCat == this.oldCat;
    }

    public function destroyWithFx(): Void {
        this._level.fx.jarExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 8625594, 12428917, null);
        super.destroy();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ShopReroll.__eclids;
    }
}

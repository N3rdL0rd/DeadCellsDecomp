// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import ui.Text;
import ui.Tooltip;
import ui.icon.Icon;
import tool.Weapon;
import en.Active;

class ShopBooth extends en.Interactive {
    public static var __eclids: Array<Int> = [65409, 47977, 38538];

    @:s public var item: tool.InventItem;
    @:s public var price: Int;
    @:s public var mimicManager: en.ShopMimicManager;
    public var icon: Icon;
    public var oldMoney: Int = -1;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, price: Int) {
        this.item = i;
        this.price = price;
        super(lvl, x, y);
        this.xr = 0.5;
        this.frict = 0.7;
        this.hei = 38.400000000000006;
        this.baseWeight = 0.0;
        super.setAffectS(31, 99999.0);
        this.checkForMimic();
    }

    public function get_isMimic(): Bool {
        return this.mimicManager != null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_ROOM_FRONT, null, null, null);
        this.icon = Icon.createItemIcon(this.item.getKindId(), null);
        this.icon.setCenterRatio(0.5, 0.5);
        this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_FRONT);
        super.setPermanentLightTip(Lang.t.untranslated(this.price + "{iconCoin@img}"), null, null);
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by) && this.item != null) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var by2: Entity = by;
            return by.sightCheck(this, flag);
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: Tooltip = super.createLargeTip(null);
        e.set_uMaxWid(200.0);
        e.clampInScreen = true;
        var item: tool.InventItem = this.item;
        var price: Null<Int> = (this.price > 0 ? this.price : null);
        e.newItem(item, price, null);
        this._level.game.hud.showCanBeEquippedHighlightFor(this.item);
    }

    public override function removeLargeTip(instant: Bool = false): Void {
        super.removeLargeTip(instant);
        this._level.game.hud.showCanBeEquippedHighlightFor(this.item);
    }

    public override function postUpdate(): Void {
    super.postUpdate();
    var spr: HSprite = this.spr;
    var y: Float = spr.y + (Math.sin(this.__uid + pr.Game.ME.ftime * 0.05) * 3.0 - 4.0);
    spr.y = y;
    if (this.largeTip != null && this.largeTip.visible) {
        this._level.viewport.vertical = -50.0;
    }
    if (this.item != null) {
        var icon: Icon = this.icon;
        icon.x = this.spr.x;
        icon.y = this.spr.y - this.hei * 0.5;
        if (this.oldMoney != this._level.game.data.money) {
            this.oldMoney = this._level.game.data.money;
            this.pText.set_textColor((this._level.game.data.money >= this.price ? cast Text.COLORS.get("GO") : cast Text.COLORS.get("LO")));
        }
        if (!this.cd.hasSetS("shine", 0.1, false)) {
            this._level.fx.itemTierAura(this.spr.x, this.spr.y - this.hei * 0.5, this.item);
        }
        if (this.item.getUpgradeLevel() > 0 && !this.cd.hasSetS("upgradeFx", 0.03, false)) {
            this._level.fx.itemUpgradeAura(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 8.0, this.item);
        }
    }
    if (this.price > 0 && !this.permanentLT.visible) {
        this.permanentLT.show();
    } else {
        if (this.price <= 0 && this.permanentLT.visible) {
            this.permanentLT.hide();
        }
    }
}

    public override function dispose(): Void {
        super.dispose();
        var icon: Icon = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.icon.set_visible(this.isOnScreen);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!this.item.isUsefulFor(by)) {
            super.popError(Lang.t._("Pas utile pour l'instant"), null);
        } else {
            if (this._level.game.data.money >= this.price) {
                if (!this.get_isMimic()) {
                    this.checkForMimic();
                }
                if (this.get_isMimic()) {
                    var itemDrop: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, this.item, false, false);
                    itemDrop.init();
                    var itemDropCd: tool.Cooldown = itemDrop.cd;
                    itemDropCd.setF("useLocked", 99999.0 * itemDrop.cd.baseFps, false);
                    this.mimicManager.itemToEat = itemDrop;
                    this.mimicManager.setItemReward(this.item, (this.item.isHealingOrFlask() ? 2 : 1));
                    this.mimicManager.triggerMimic();
                    this.buy(by, false);
                } else {
                    by.pickItem(this, this.item, (ok) -> {
        if (ok) {
            this.buy(by);
        }
        return;
    });
                }
            } else {
                if (!this.cd.hasSetF("tooExpensive", this.cd.baseFps, false)) {
                    super.popError(Lang.t._("Pas assez d'or !"), null);
                    this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 2);
                }
            }
        }
    }

    public function buy(h: en.Hero, showFx: Bool = true): Void {
        h.substractMoney(this.price);
        h.popText(Lang.t.get("-::n:: {iconCoin@img}", { _n: this.price }), 16744448);
        if (showFx) {
            this._level.fx.buyItem((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, this.item);
        }
        var la: Audio = Audio.ME;
        la.playUIEvent(hxd.Res.sfx.inter.pick_buy, null);
        this.item = null;
        var icon: Icon = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
        this._level.game.addScore(this, Std.int(cast Const.value0("ScoreShopPurchase")));
        super.destroy();
    }

    public function replaceItem(newItem: tool.InventItem): Void {
        var item: h2d.Tile;
        this.item = newItem;
        switch (this.item.kind) {
            case Weapon(id):
                item = Assets.getItem(id);
            case Active(id):
                item = Assets.getItem(id);
            case Talisman(id):
                item = Assets.getItem(id);
            case BagItem(id):
                item = Assets.getItem(id);
            case __D_Passive:
                item = null;
            case Consumable(id):
                item = Assets.getItem(id);
            case PreciousLoot(id):
                item = Assets.getItem(id);
            case Meta(id):
                item = Assets.getItem(id);
            case Perk(id):
                item = Assets.getItem(id);
            case Skin(id):
                item = Assets.getItem(id);
            case Head(id):
                item = Assets.getItem(id);
            case Aspect(id):
                item = Assets.getItem(id);
            case BossRushStatueUnlock(id):
                item = Assets.getItem(id);
        }
        this.icon.tile = item;
        var iconTile: h2d.Tile = this.icon.tile;
        iconTile.dx = -Std.int(0.5 * iconTile.width);
        iconTile.dy = -Std.int(iconTile.height);
        if (this.isOnScreen) {
            this._level.fx.smokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 12533951, null, null);
        }
    }

    public function patchUsingOptions(): Void {
        if (this.item == null) {
            return;
        }
        if (this.item.isWrongHealingKind()) {
            this.replaceItem(tool.InventItem.fixHealingKind(this.item));
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.item != null && !this.cd.hasSetF("patch", this.cd.baseFps, false)) {
            this.patchUsingOptions();
        }
    }

    public function checkForMimic(): Void {
        if (!Main.ME.options.assistMode.lockMimicSpawn) {
            for (e in this._level.getEntities(en.ShopMimicManager)) {
                var roomAt: Room;
                if (e._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap = e.getLevelMap();
                    roomAt = levelMap.getRoomAt(e.cx, e.cy);
                }
                var roomAt2: Room;
                if (this._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = this.getLevelMap();
                    roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                }
                if (roomAt == roomAt2) {
                    this.mimicManager = e;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ShopBooth.__eclids;
    }
}

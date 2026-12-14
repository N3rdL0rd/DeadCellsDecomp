// This file has been completely decompiled.
package en.inter.button;

import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;

class BossRushTierButton extends en.inter.button.Button {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.button.BossRushTierButton);
    public static var __eclids: Array<Int> = [47479, 62836, 47977, 38538];

    public var tier: String;
    public var tierHotel: en.deco.BossRushTierHotel;

    public function new(lvl: pr.Level, x: Int, y: Int, tierInit: String, hotel: en.deco.BossRushTierHotel) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 31.200000000000003;
        this.spriteReady = "switchCopper";
        this.spriteActivated = "switchCopper_off";
        this.tier = tierInit;
        this.tierHotel = hotel;
        this.activationFxColor = this.getActivatedGlowColor();
    }

    public override function getSpriteLib(): SpriteLib {
        return Assets.lib.get("atlas/bossRushZone.atlas");
    }

    public override function getLightTipStr(): String {
        return GetText.inlineL113(Lang.t, "U31_TIERBUTTON_CHOOSE", null);
    }

    public function getActivatedGlowColor(): Int {
        var _tier: String;
        if (this.tier != null) {
            _tier = this.tier;
        } else {
            _tier = this._level.game.hero.inventory.getMainTier(false);
        }
        return -16777216 | Main.ME.options.getTierColor(_tier);
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (!this.activated) {
            super.setGlowColor(this.getActivatedGlowColor(), null, null, null);
        }
    }

    public override function onApplyOptions(): Void {
        if (!this.activated) {
            super.setGlowColor(this.getActivatedGlowColor(), null, null, null);
        }
    }

    public override function onActivationSuccess(by: en.Hero): Void {
        if (this.tierHotel != null) {
            this.tierHotel.setActivated(this.tier);
        }
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.mainTier = this.tier;
            by.applyItemPickEffect(this, tool.InventItem.fromItem("BossRushUp", null));
        }
    }

    public override function getCLID(): Int {
        return en.inter.button.BossRushTierButton.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.button.BossRushTierButton.__eclids;
    }
}

// This file has been completely decompiled.
package en.inter.door;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.Text;
import ui.Tooltip;

class BankMoneyCheckDoor extends en.inter.Door {
    @:generated public static var __eclids: Array<Int> = [34025, 30924, 47977, 38538];

    @:s public var baseMoneyValue: Int;
    @:s public var totalRepaidAmount: Int = 0;
    public var repaymentSound: hxd.res.Sound;
    public var fullyRepayedSound: hxd.res.Sound;
    public var cantRepayedSound: hxd.res.Sound;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 96.0;
        this.radius = 24.0;
        super.initLife(Const.scaleMobLifeToTier((cast 290) * 1.5, this._level.map.mobDmgTier), null);
        super.set_closed(true);
        super.set_breakable(true);
        this.autoClose = false;
        this.baseMoneyValue = Std.int(cast 2000);
    }

    public function get_allATMs(): Array<en.inter.BankATMButton> {
        return (cast pr.Level.inlineL41(this._level.entitiesByClass, 1036) : Array<en.inter.BankATMButton>);
    }

    public override function init(): Void {
        super.init();
        this.openSfx = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_gold.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.repaymentSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.fullyRepayedSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_shield_block2.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.cantRepayedSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin((this.broken ? "goldExitDoorBroken" : "goldExitDoor"), "goldExitDoorSide", "hingeBigDoors", null, 7, this._level.slib);
        this.openSideId = "goldExitDoorSideOpen";
        super.enableBar(13336905, true);
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (!this._closed) {
            return;
        }
        if (this._level.game.data.debt > 0) {
            var e: Tooltip = super.createLargeTip(null);
            var frameNull: Null<Int> = null;
            e.iconText(Assets.fx.getTile("iconGold", frameNull), GetText.inlineL113(Lang.t, "U28_MONEY_CHECKDOOR_PAY ::moneyLeftToPay::", { _moneyLeftToPay: this._level.game.data.debt }), 11607601, null);
        } else {
            var e1: LightTip = super.createLightTip(null);
            e1.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function onDie(): Void {
        super.onDie();
        var face: HSprite = this.face;
                face.set(null, "goldExitDoorBroken");
        var moneyLeftToPay: Int = this._level.game.data.debt;
        if (moneyLeftToPay > 0) {
            this._level.game.hero.curse(Std.int(moneyLeftToPay * 0.005), null);
        }
        this.onResolve();
        this._level.game.hud.setDebtCountVisibility(false);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var previousTotal: Int = this.totalRepaidAmount;
        var moneyLeftToPay: Int = this.takeMoneyBack();
        if (moneyLeftToPay > 0) {
            var unchanged: Bool = previousTotal == this.totalRepaidAmount;
            if (unchanged) {
                super.popError(GetText.inlineL113(Lang.t, "U28_MONEY_CHECKDOOR_REFUSAL", null), null);
                this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_lock1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                this._level.lAudio.playEvent(this.cantRepayedSound, null, null, null);
            } else {
                var fx2: Fx;
                fx2 = this._level.fx;
                var get2: Int;
                get2 = cast(Text.COLORS.get("GO"), Int);
                var value: Null<Float>;
                value = 0.025;
                var value2: Null<Float>;
                value2 = 0.05;
                if (value2 == null) {
                    value2 = 0.1;
                }
                if (value == null) {
                    value = 0.35;
                }
                fx2.customMask(get2, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
                this._level.lAudio.playEvent(this.repaymentSound, null, null, null);
            }
            return;
        }
        if ((this.totalRepaidAmount : UInt) > (0 : UInt)) {
            this._level.lAudio.playEvent(this.fullyRepayedSound, null, null, null);
            super.popText(GetText.inlineL113(Lang.t, "U28_MONEY_CHECKDOOR_FINALPAY", null), cast(Text.COLORS.get("GO"), Int));
            var value3: Null<Float> = 0.2;
            var value4: Null<Float> = 0.3;
            if (value4 == null) {
                value4 = 0.1;
            }
            if (value3 == null) {
                value3 = 0.35;
            }
            this._level.fx.customMask(15979416, cast(value3, Float), 0.04, cast(value4, Float), cast(value4, Float) * 1.5, null);
        }
        this.locked = false;
        super.open(((by.cx + by.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1), 400, 0.8);
        this.onResolve();
        this._level.game.hud.setDebtCountVisibility(false);
        super.disableBar();
}

    public function takeMoneyBack(): Int {
        var debt: Int = this._level.game.data.debt;
        if (debt <= 0) {
            return 0;
        }
        var valueToRetrieve: Int = Std.int(Math.min(debt, (this.baseMoneyValue : UInt)));
        var moneyRetrieved: Int = this._level.game.hero.tryToSubstractMoney(valueToRetrieve);
        var newTotal: Int = this.totalRepaidAmount + moneyRetrieved;
        this.totalRepaidAmount = newTotal;
        this._level.game.hero.substractDebt(moneyRetrieved);
        return debt - moneyRetrieved;
    }

    public function onResolve(): Void {
        for (atm in this.get_allATMs()) {
            atm.inactivate();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.BankMoneyCheckDoor.__eclids;
    }
}

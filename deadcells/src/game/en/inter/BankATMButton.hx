// This file has been completely decompiled.
package en.inter;

import cine.BankAtm;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.Text;

class BankATMButton extends en.Interactive {
    public static var __eclids: Array<Int> = [1036, 47977, 38538];

    @:s public var baseMoneyValue: Int;
    @:s public var useLeft: Int;
    public var borrowSound: hxd.res.Sound;
    public var maxBorrowSound: hxd.res.Sound;
    @:s public var locked: Bool = false;
    @:s public var onShop: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, onShop: Bool) {
        super(lvl, x, y);
        this.onShop = onShop;
        this.baseMoneyValue = Std.int(cast Const.value0("BankMoneyBaseLendAmount"));
        this.useLeft = Std.int(cast Const.value0("BankMoneyMachineUses"));
    }

    public override function init(): Void {
        super.init();
        this.borrowSound = hxd.Res.sfx.inter.bank_atm_withdraw;
        this.maxBorrowSound = hxd.Res.sfx.inter.bank_atm_error;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "givingMachine", null, null, null, null, null, null);
    }

    public override function onFocus(): Void {
        if (this.locked) {
            return;
        }
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t.get("U28_MONEY_MACHINE_PROMPT ::amountGet:: || Prompt on the money where you can lend money",{ _amountGet: (Const.value0("BankMoneyBaseLendAmount") : Float) }), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        if (this.locked) {
            return;
        }
        if (super.canBeActivated(by) && (0 : UInt) < (this.useLeft : UInt)) {
            super.onActivate(by, lp);
            var flag: Bool;
            if (!this.onShop) {
                var userStory: tool.StoryManager = this._level.game.user.story;
                var counter: Null<Int> = (userStory.counters.exists("BankAtmFirstTimeInteract") ? userStory.counters.get("BankAtmFirstTimeInteract") : 0);
                flag = counter != 1;
            } else {
                flag = false;
            }
            if (flag) {
                var banker: en.inter.npc.Banker = this._level.getEntities(en.inter.npc.Banker)[0];
                if (banker != null) {
                    new BankAtm(by, banker, this);
                    return;
                }
            }
            this._level.lAudio.playEvent(this.borrowSound, null, null, null);
            this._level.game.hud.setDebtCountVisibility();
            this.giveMoney();
            this.reduceUseLeft();
        } else {
            this._level.lAudio.playEvent(this.maxBorrowSound, null, null, null);
            var text: String = Lang.t._("U28_ATM_LIMIT");
            this.sayAside(text, Text.COLORS.get("BR"));
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "giveMoney") {
            var spr: HSprite = this.spr;
                        spr.set(null, "givingMachine");
        }
    }

    public function giveMoney(): Void {
        if (this.cd.hasSetS("wait", 0.3, false)) {
        } else {
            var random: Int = Std.random(4);
            switch (random) {
                case 0:
                    this.sayAside(Lang.t._("U28_ATM_GIVE_MONEY_1"));
                case 1:
                    this.sayAside(Lang.t._("U28_ATM_GIVE_MONEY_2"));
                case 2:
                    this.sayAside(Lang.t._("U28_ATM_GIVE_MONEY_3"));
                case 3:
                    this.sayAside(Lang.t._("U28_ATM_GIVE_MONEY_4"));
                default:
                    this.sayAside(Lang.t._("U28_ATM_GIVE_MONEY_1"));
                    return;
            }
        }
        this._level.game.hero.addDebt(this.baseMoneyValue);
        this._level.game.hero.addMoney(this.baseMoneyValue);
        if (!this.cd.has("giveMoney")) {
            this.spr.get_anim().play("givingMachineActive", null, null);
            this.cd.setF("giveMoney", this.spr.get_anim().getDurationF(), false);
        }
    }

    public function reduceUseLeft(): Void {
        for (atm in this._level.getEntities(en.inter.BankATMButton)) {
            atm.useLeft--;
        }
    }

    public function inactivate(): Void {
        this.useLeft = 0;
        this.locked = true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BankATMButton.__eclids;
    }
}

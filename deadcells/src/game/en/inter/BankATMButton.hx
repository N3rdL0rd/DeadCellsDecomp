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
        this.baseMoneyValue = Std.int(cast 2000);
        this.useLeft = Std.int(cast 10);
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
        e.addActivate(Lang.t.get("U28_MONEY_MACHINE_PROMPT ::amountGet:: || Prompt on the money where you can lend money",{ _amountGet: 2000.0 }), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        if (this.locked) {
            return;
        }
        if (super.canBeActivated(by) && (0 : UInt) < (this.useLeft : UInt)) {
            super.onActivate(by, lp);
            var flag: Bool;
            if (!this.onShop) {
                var userStory: tool.StoryManager;
                userStory = this._level.game.user.story;
                var counter: Null<Int> = (userStory.counters.exists("BankAtmFirstTimeInteract") ? userStory.counters.get("BankAtmFirstTimeInteract") : 0);
                flag = counter != 1;
            } else {
                flag = false;
            }
            if (flag) {
                var banker: en.inter.npc.Banker;
                banker = (cast this._level.entitiesByClass.get(37380) : Array<en.inter.npc.Banker>)[0];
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
            var text: String = Lang.t.get("U28_ATM_LIMIT",null);
            var color: Null<Int> = Text.COLORS.get("BR");
            if (color == null) {
                color = 16777215;
            }
            if (this.life > 0 && !this.destroyed) {
                super.say(text, null, null, null);
                if (this.lastSay != null) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                    var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                    cd2.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(cast(color, Int));
                }
            }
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
                    var text: String = Lang.t.get("U28_ATM_GIVE_MONEY_1",null);
                    if (this.life > 0 && !this.destroyed) {
                        this.say(text, null, null, null);
                        if (this.lastSay != null) {
                            var cd5: tool.Cooldown = this.cd;
                            var cd6: tool.Cooldown = this.cd;
                            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                            var frames: Float = toolCdInst == null ? 0.0 : toolCdInst.frames;
                            cd5.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd6.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 1:
                    var text2: String = Lang.t.get("U28_ATM_GIVE_MONEY_2",null);
                    if (this.life > 0 && !this.destroyed) {
                        this.say(text2, null, null, null);
                        if (this.lastSay != null) {
                            var cd7: tool.Cooldown = this.cd;
                            var cd8: tool.Cooldown = this.cd;
                            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                            var frames2: Float = toolCdInst == null ? 0.0 : toolCdInst.frames;
                            cd7.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd8.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 2:
                    var text3: String = Lang.t.get("U28_ATM_GIVE_MONEY_3",null);
                    if (this.life > 0 && !this.destroyed) {
                        this.say(text3, null, null, null);
                        if (this.lastSay != null) {
                            var cd9: tool.Cooldown = this.cd;
                            var cd10: tool.Cooldown = this.cd;
                            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                            var frames3: Float = toolCdInst == null ? 0.0 : toolCdInst.frames;
                            cd9.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd10.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 3:
                    var text4: String = Lang.t.get("U28_ATM_GIVE_MONEY_4",null);
                    if (this.life > 0 && !this.destroyed) {
                        this.say(text4, null, null, null);
                        if (this.lastSay != null) {
                            var cd11: tool.Cooldown = this.cd;
                            var cd12: tool.Cooldown = this.cd;
                            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                            var frames4: Float = toolCdInst == null ? 0.0 : toolCdInst.frames;
                            cd11.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd12.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                default:
                    var text5: String = Lang.t.get("U28_ATM_GIVE_MONEY_1",null);
                    if (this.life > 0 && !this.destroyed) {
                        this.say(text5, null, null, null);
                        if (this.lastSay != null) {
                            var cd4: tool.Cooldown = this.cd;
                            var cd3: tool.Cooldown = this.cd;
                            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                            var frames5: Float = toolCdInst == null ? 0.0 : toolCdInst.frames;
                            cd4.setF("keepSaying", frames5 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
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
        for (atm in (cast this._level.entitiesByClass.get(1036) : Array<en.inter.BankATMButton>)) {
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

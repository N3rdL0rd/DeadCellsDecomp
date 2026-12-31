// This file has been completely decompiled.
package en.inter;

import cine.BankAtm;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        this.borrowSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_atm_withdraw.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.maxBorrowSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_atm_error.wav", hxd.res.Sound); }) : hxd.res.Sound);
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
        e.addActivate(GetText.inlineL113(Lang.t, "U28_MONEY_MACHINE_PROMPT ::amountGet:: || Prompt on the money where you can lend money", { _amountGet: 2000.0 }), null, null);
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
            var inlineL113: String = GetText.inlineL113(Lang.t, "U28_ATM_LIMIT", null);
            var color: Null<Int> = Text.COLORS.get("BR");
            if (color == null) {
                color = 16777215;
            }
            if (this.life > 0 && !this.destroyed) {
                super.say(inlineL113, null, null, null);
                if (this.lastSay != null) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var get2: tool.Cooldown.ToolCdInst;
                    get2 = this.cd.fastCheck.get(226492416);
                    var frames: Float = (get2 == null ? 0.0 : get2.frames);
                    cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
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
        if (this.cd._hasSetF(618659840, 0.3 * this.cd.baseFps, false)) {
        } else {
            var random: Int = Std.random(4);
            switch (random) {
                case 0:
                    var inlineL113: String = GetText.inlineL113(Lang.t, "U28_ATM_GIVE_MONEY_1", null);
                    if (this.life > 0 && !this.destroyed) {
                        this.say(inlineL113, null, null, null);
                        if (this.lastSay != null) {
                            var cd5: tool.Cooldown = this.cd;
                            var cd6: tool.Cooldown = this.cd;
                            var get5: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                            var frames: Float = get5 == null ? 0.0 : get5.frames;
                            cd5._setF(226492416, frames / this.cd.baseFps * 0.7 * cd6.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 1:
                    var inlineL113_2: String = GetText.inlineL113(Lang.t, "U28_ATM_GIVE_MONEY_2", null);
                    if (this.life > 0 && !this.destroyed) {
                        this.say(inlineL113_2, null, null, null);
                        if (this.lastSay != null) {
                            var cd7: tool.Cooldown = this.cd;
                            var cd8: tool.Cooldown = this.cd;
                            var get7: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                            var frames2: Float = get7 == null ? 0.0 : get7.frames;
                            cd7._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd8.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 2:
                    var inlineL113_3: String = GetText.inlineL113(Lang.t, "U28_ATM_GIVE_MONEY_3", null);
                    if (this.life > 0 && !this.destroyed) {
                        this.say(inlineL113_3, null, null, null);
                        if (this.lastSay != null) {
                            var cd9: tool.Cooldown = this.cd;
                            var cd10: tool.Cooldown = this.cd;
                            var get9: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                            var frames3: Float = get9 == null ? 0.0 : get9.frames;
                            cd9._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd10.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 3:
                    var inlineL113_4: String = GetText.inlineL113(Lang.t, "U28_ATM_GIVE_MONEY_4", null);
                    if (this.life > 0 && !this.destroyed) {
                        this.say(inlineL113_4, null, null, null);
                        if (this.lastSay != null) {
                            var cd11: tool.Cooldown = this.cd;
                            var cd12: tool.Cooldown = this.cd;
                            var get11: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                            var frames4: Float = get11 == null ? 0.0 : get11.frames;
                            cd11._setF(226492416, frames4 / this.cd.baseFps * 0.7 * cd12.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                default:
                    var inlineL113_5: String = GetText.inlineL113(Lang.t, "U28_ATM_GIVE_MONEY_1", null);
                    if (this.life > 0 && !this.destroyed) {
                        this.say(inlineL113_5, null, null, null);
                        if (this.lastSay != null) {
                            var cd4: tool.Cooldown = this.cd;
                            var cd3: tool.Cooldown = this.cd;
                            var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                            var frames5: Float = get3 == null ? 0.0 : get3.frames;
                            cd4._setF(226492416, frames5 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                    return;
            }
        }
        this._level.game.hero.addDebt(this.baseMoneyValue);
        this._level.game.hero.addMoney(this.baseMoneyValue);
        if (!this.cd.fastCheck.exists(620756992)) {
            this.spr.get_anim().play("givingMachineActive", null, null);
            this.cd._setF(620756992, this.spr.get_anim().getDurationF(), false);
        }
    }

    public function reduceUseLeft(): Void {
        for (atm in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1036) : Array<en.inter.BankATMButton>)) {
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

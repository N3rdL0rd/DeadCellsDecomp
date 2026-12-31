// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.data.GetText;

class InternMerchant extends en.inter.Npc {
    public static var alter: Bool = true;
    @:generated public static var __eclids: Array<Int> = [8600, 151, 47977, 38538];

    @:s public var chatId: Int = 0;
    public var headFlip: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.InternMerchant);
        super.autoPlace(r, null, null);
        this.hei = 67.19999999999999;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (en.inter.npc.InternMerchant.alter) {
            super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmallIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("MerchantSmallIdleFlip", 1, 0.2, () -> this.headFlip);
            this.spr.get_anim().registerStateAnim("MerchantSmallIdle", 0, 0.2, null);
        } else {
            super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmall2Idle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("MerchantSmall2IdleFlip", 1, 0.2, () -> this.headFlip);
            this.spr.get_anim().registerStateAnim("MerchantSmall2Idle", 0, 0.2, null);
        }
        var internMerchantAlter: Bool = en.inter.npc.InternMerchant.alter;
        en.inter.npc.InternMerchant.alter = !internMerchantAlter;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        switch (this.chatId++) {
            case 0:
                var inlineL113: String = GetText.inlineL113(Lang.t, "Euh. Bonjour, j'imagine ?", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.ToolCdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var frames: Float;
                        if (get4 == null) {
                            frames = 0.0;
                        } else {
                            frames = get4.frames;
                        }
                        cd4._setF(226492416, frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var inlineL113_2: String = GetText.inlineL113(Lang.t, "Vous voulez m'acheter quelque chose ?", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.ToolCdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var frames2: Float;
                        if (get6 == null) {
                            frames2 = 0.0;
                        } else {
                            frames2 = get6.frames;
                        }
                        cd6._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var inlineL113_3: String = GetText.inlineL113(Lang.t, "C'est juste là.", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var get8: tool.Cooldown.ToolCdInst;
                        get8 = this.cd.fastCheck.get(226492416);
                        var frames3: Float;
                        if (get8 == null) {
                            frames3 = 0.0;
                        } else {
                            frames3 = get8.frames;
                        }
                        cd8._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var inlineL113_4: String = GetText.inlineL113(Lang.t, "Je n'ai pas grand chose, désolé.", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_4, null, null, null);
                    if (this.lastSay != null) {
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var cd11: tool.Cooldown;
                        cd11 = this.cd;
                        var get10: tool.Cooldown.ToolCdInst;
                        get10 = this.cd.fastCheck.get(226492416);
                        var frames4: Float;
                        if (get10 == null) {
                            frames4 = 0.0;
                        } else {
                            frames4 = get10.frames;
                        }
                        cd10._setF(226492416, frames4 / this.cd.baseFps * 0.7 * cd11.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 4:
                var inlineL113_5: String = GetText.inlineL113(Lang.t, "Un jour, moi aussi j'aurai une vraie boutique.", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_5, null, null, null);
                    if (this.lastSay != null) {
                        var cd12: tool.Cooldown;
                        cd12 = this.cd;
                        var cd13: tool.Cooldown;
                        cd13 = this.cd;
                        var get12: tool.Cooldown.ToolCdInst;
                        get12 = this.cd.fastCheck.get(226492416);
                        var frames5: Float;
                        if (get12 == null) {
                            frames5 = 0.0;
                        } else {
                            frames5 = get12.frames;
                        }
                        cd12._setF(226492416, frames5 / this.cd.baseFps * 0.7 * cd13.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 5:
                var inlineL113_6: String = GetText.inlineL113(Lang.t, "Peut-être qu'ils arrêteront de m'appeler \"Guilain le stagiaire\".", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_6, null, null, null);
                    if (this.lastSay != null) {
                        var cd14: tool.Cooldown;
                        cd14 = this.cd;
                        var cd15: tool.Cooldown;
                        cd15 = this.cd;
                        var get14: tool.Cooldown.ToolCdInst;
                        get14 = this.cd.fastCheck.get(226492416);
                        var frames6: Float;
                        if (get14 == null) {
                            frames6 = 0.0;
                        } else {
                            frames6 = get14.frames;
                        }
                        cd14._setF(226492416, frames6 / this.cd.baseFps * 0.7 * cd15.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 6:
                var inlineL113_7: String = GetText.inlineL113(Lang.t, "Achetez quelque chose sinon ils vont me punir !", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_7, null, null, null);
                    if (this.lastSay != null) {
                        var cd16: tool.Cooldown;
                        cd16 = this.cd;
                        var cd17: tool.Cooldown;
                        cd17 = this.cd;
                        var get16: tool.Cooldown.ToolCdInst;
                        get16 = this.cd.fastCheck.get(226492416);
                        var frames7: Float;
                        if (get16 == null) {
                            frames7 = 0.0;
                        } else {
                            frames7 = get16.frames;
                        }
                        cd16._setF(226492416, frames7 / this.cd.baseFps * 0.7 * cd17.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 7:
                var inlineL113_8: String = GetText.inlineL113(Lang.t, "Allez, s'il vous plait !", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_8, null, null, null);
                    if (this.lastSay != null) {
                        var cd18: tool.Cooldown;
                        cd18 = this.cd;
                        var cd19: tool.Cooldown;
                        cd19 = this.cd;
                        var get18: tool.Cooldown.ToolCdInst;
                        get18 = this.cd.fastCheck.get(226492416);
                        var frames8: Float;
                        if (get18 == null) {
                            frames8 = 0.0;
                        } else {
                            frames8 = get18.frames;
                        }
                        cd18._setF(226492416, frames8 / this.cd.baseFps * 0.7 * cd19.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var inlineL113_9: String = GetText.inlineL113(Lang.t, "...", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_9, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.ToolCdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var frames9: Float;
                        if (get2 == null) {
                            frames9 = 0.0;
                        } else {
                            frames9 = get2.frames;
                        }
                        cd2._setF(226492416, frames9 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
                this.chatId = 1;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.headFlip = dir != this.dir;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.InternMerchant.__eclids;
    }
}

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
                var text: String = Lang.t.get("Euh. Bonjour, j'imagine ?",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float;
                        if (toolCdInst == null) {
                            frames = 0.0;
                        } else {
                            frames = toolCdInst.frames;
                        }
                        cd4.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("Vous voulez m'acheter quelque chose ?",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float;
                        if (toolCdInst == null) {
                            frames2 = 0.0;
                        } else {
                            frames2 = toolCdInst.frames;
                        }
                        cd6.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("C'est juste là.",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float;
                        if (toolCdInst == null) {
                            frames3 = 0.0;
                        } else {
                            frames3 = toolCdInst.frames;
                        }
                        cd8.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var text4: String = Lang.t.get("Je n'ai pas grand chose, désolé.",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text4, null, null, null);
                    if (this.lastSay != null) {
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var cd11: tool.Cooldown;
                        cd11 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames4: Float;
                        if (toolCdInst == null) {
                            frames4 = 0.0;
                        } else {
                            frames4 = toolCdInst.frames;
                        }
                        cd10.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd11.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 4:
                var text5: String = Lang.t.get("Un jour, moi aussi j'aurai une vraie boutique.",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text5, null, null, null);
                    if (this.lastSay != null) {
                        var cd12: tool.Cooldown;
                        cd12 = this.cd;
                        var cd13: tool.Cooldown;
                        cd13 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames5: Float;
                        if (toolCdInst == null) {
                            frames5 = 0.0;
                        } else {
                            frames5 = toolCdInst.frames;
                        }
                        cd12.setF("keepSaying", frames5 / this.cd.baseFps * 0.7 * cd13.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 5:
                var text6: String = Lang.t.get("Peut-être qu'ils arrêteront de m'appeler \"Guilain le stagiaire\".",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text6, null, null, null);
                    if (this.lastSay != null) {
                        var cd14: tool.Cooldown;
                        cd14 = this.cd;
                        var cd15: tool.Cooldown;
                        cd15 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames6: Float;
                        if (toolCdInst == null) {
                            frames6 = 0.0;
                        } else {
                            frames6 = toolCdInst.frames;
                        }
                        cd14.setF("keepSaying", frames6 / this.cd.baseFps * 0.7 * cd15.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 6:
                var text7: String = Lang.t.get("Achetez quelque chose sinon ils vont me punir !",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text7, null, null, null);
                    if (this.lastSay != null) {
                        var cd16: tool.Cooldown;
                        cd16 = this.cd;
                        var cd17: tool.Cooldown;
                        cd17 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames7: Float;
                        if (toolCdInst == null) {
                            frames7 = 0.0;
                        } else {
                            frames7 = toolCdInst.frames;
                        }
                        cd16.setF("keepSaying", frames7 / this.cd.baseFps * 0.7 * cd17.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 7:
                var text8: String = Lang.t.get("Allez, s'il vous plait !",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text8, null, null, null);
                    if (this.lastSay != null) {
                        var cd18: tool.Cooldown;
                        cd18 = this.cd;
                        var cd19: tool.Cooldown;
                        cd19 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames8: Float;
                        if (toolCdInst == null) {
                            frames8 = 0.0;
                        } else {
                            frames8 = toolCdInst.frames;
                        }
                        cd18.setF("keepSaying", frames8 / this.cd.baseFps * 0.7 * cd19.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var text9: String = Lang.t.get("...",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text9, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames9: Float;
                        if (toolCdInst == null) {
                            frames9 = 0.0;
                        } else {
                            frames9 = toolCdInst.frames;
                        }
                        cd2.setF("keepSaying", frames9 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
                this.chatId = 1;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this._level.game.hasCinematic() && !this.cd.has("talking")) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.headFlip = dir != this.dir;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.InternMerchant.__eclids;
    }
}

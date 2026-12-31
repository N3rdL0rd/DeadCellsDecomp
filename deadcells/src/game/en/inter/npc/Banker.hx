// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;

class Banker extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [37380, 151, 47977, 38538];

    public var headFlip: Bool = false;
    @:s public var speechId: Int = 0;
    @:s public var doorSpeechId: Int = 0;
    @:s public var onHoliday: Bool = false;
    @:s public var bankVisitCount: Null<Int>;
    @:s public var dropKeyOnCine: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
        super.autoPlace(r, "banker", 1);
        var rnd: Rand = new Rand(pr.Game.ME.data.gameSeed);
        this.bankVisitCount = pr.Game.ME.getBiomeVisitCount("Bank");
        if (this.bankVisitCount != null && cast(this.bankVisitCount, Int) > 0) {
            var flag: Bool;
            if (this.bankVisitCount != 1) {
                var seed: Float;
                seed = (rnd.seed * 16807.0) % 2147483647.0;
                rnd.seed = seed;
                flag = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.15;
            } else {
                flag = true;
            }
            if (flag) {
                (new en.inter.BankDoorSign(lvl, this.cx, this.cy)).init();
                this.dropKeyOnCine = true;
                this.onHoliday = true;
                return;
            }
        }
        super(lvl, NpcId.Banker);
        super.autoPlace(r, "banker", 1);
        this.radius = 24.0;
        this.hei = 60.0;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        @:bypassAccessor this.dir = 1;
        super.setPosPixel((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 3.0);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        if (this.onHoliday) {
            return;
        }
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/bankGuillains.atlas"), "MerchantSmallBanker", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("MerchantSmallBanker", 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("MerchantSmallBanker", 0, 0.2, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 4, true);
        if (tool.HeadCheckHelper.checkGuillainMeetHeads(null)) {
            this._level.game.log.head("Guillain");
        }
        var speechId: Int = this.speechId;
        switch (speechId) {
            case 0:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_1", null), null, null, null);
            case 1:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_2", null), null, null, null);
            case 2:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_3", null), null, null, null);
            case 3:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_4", null), null, null, null);
            default:
                super.say(GetText.inlineL113(Lang.t, "...", null), null, null, null);
        }
        this.speechId++;
    }

    public function onHeroActivateDoor(): Void {
        var doorSpeechId: Int = this.doorSpeechId;
        switch (doorSpeechId) {
            case 0:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_NEED_KEY_1", null), null, null, null);
            case 1:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_NEED_KEY_2", null), null, null, null);
            case 2:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_NEED_KEY_3", null), null, null, null);
            default:
                var inlineL113: String = GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_NEED_KEY_4", null);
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
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
                return;
        }
        this.doorSpeechId++;
    }

    public override function onGreet(h: en.Hero): Void {
        if (this._level.game.hasCinematic() || cast(this.bankVisitCount, Int) < 2 || this.bankVisitCount == null) {
            return;
        }
        super.onGreet(h);
        var s: String;
        switch (Std.random(3)) {
            case 0:
                s = GetText.inlineL113(Lang.t, "U28_BANKER_GREET_1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(s, null, null, null);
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
                s = GetText.inlineL113(Lang.t, "U28_BANKER_GREET_2", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(s, null, null, null);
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
                s = GetText.inlineL113(Lang.t, "U28_BANKER_GREET_3", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(s, null, null, null);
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
            default:
                s = GetText.inlineL113(Lang.t, "U28_BANKER_GREET_1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(s, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.ToolCdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var frames4: Float;
                        if (get2 == null) {
                            frames4 = 0.0;
                        } else {
                            frames4 = get2.frames;
                        }
                        cd2._setF(226492416, frames4 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
                return;
        }
        if (!this.dropKeyOnCine) {
            var key: en.inter.ItemDrop;
            key = new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("BankFloor1Keycard", null), true, false);
            key.init();
            key.dx = 0.56;
            key.dy = -0.6;
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/inter/drop_key.wav", hxd.res.Sound) : hxd.res.Sound), (key.cx + key.xr) * 24.0, (key.cy + key.yr) * 24.0 - key.hei * 0.5, null, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Banker.__eclids;
    }
}

// This file has been completely decompiled.
package en.inter.npc;

import cine.br.BrNpcFirstMet;
import cine.br.BrNpcFirstRun;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.Confirmation;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;

class BossRushNPC extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [40602, 151, 47977, 38538];

    public var headFlip: Bool = false;
    public var rseed: Rand;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.BossRushNPC);
        this.onScreenPadding = 144;
        super.autoPlace(r, "bossRushNPC", null);
        var user: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user.story.getNpcProgress(NpcId.BossRushNPC), Int);
        if (this.progress == 0 && !pr.Game.ME.isBossRush() || this.progress == 1 && pr.Game.ME.isBossRush() && pr.Game.ME.bossRush.currentStage == 0) {
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = 99999.0 * this.cd.baseFps;
            if (!cd2.has("greet")) {
                cd2.setF("greet", frames, false);
            }
        }
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function init(): Void {
        super.init();
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("greet");
        this.rseed = new Rand(this._level.game.data.gameSeed);
        this.radius = 24.0;
        this.hei = 84.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/mentor.atlas"), "mentorIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("mentorIdleFlip", 1, 0.15, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("mentorIdle", 0, 0.15, null);
        if (pr.Game.ME.isBossRush() && pr.Game.ME.bossRush != null && pr.Game.ME.bossRush.isOver()) {
            if (this.onDirChange != null && this.dir != -1) {
                this.onDirChange(-1);
            }
            @:bypassAccessor this.dir = -1;
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor8);
        this.speechSfxDeck.shuffle();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (pr.Game.ME.isBossRush() && pr.Game.ME.bossRush != null && pr.Game.ME.bossRush.isOver()) {
            var chestL: Array<en.inter.BossRushChest> = cast this._level.entitiesByClass.get(28006);
            if (chestL.length > 0 && !chestL[0].isOpen) {
                return false;
            }
        }
        return pr.Game.ME.isBossRush();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var doLoad: (Void -> Void) = () -> pr.Game.ME.subLevels[0].quitBossRush(!pr.Game.ME.bossRush.isOver());
        var text: String = (pr.Game.ME.bossRush.isOver() ? Lang.t.get("U31_BOSSRUSH_CONFIRMATION_END || Quit after winning or losing",null) : Lang.t.get("U31_BOSSRUSH_CONFIRMATION_QUIT",null));
        new Confirmation(null, text, doLoad, function() {}, null, null, null);
    }

    public function checkForCine(hero: en.Hero): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user.story.getNpcProgress(NpcId.BossRushNPC), Int);
        if (this.progress == 0 && !pr.Game.ME.isBossRush()) {
            new BrNpcFirstMet(this, hero);
        }
        if (this.progress == 1 && pr.Game.ME.bossRush != null && pr.Game.ME.bossRush.currentStage == 0) {
            new BrNpcFirstRun(this, hero);
        }
        if (pr.Game.ME.isBossRush() && pr.Game.ME.bossRush != null && pr.Game.ME.bossRush.isOver()) {
            var play: AnimManager = this.spr.get_anim().play("mentorVictory", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = 0.35;
            }
            this._level.lAudio.playEventAt(hxd.Res.sfx.inter.mentor_sword_anim, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            this.talkBossRushFinish();
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = 99999.0 * this.cd.baseFps;
            if (!cd2.has("greet")) {
                cd2.setF("greet", frames, false);
            }
        }
    }

    public function onEndCine(): Void {
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = 99999.0 * this.cd.baseFps;
        if (!cd2.has("greet")) {
            cd2.setF("greet", frames, false);
        }
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.incNpcProgress(NpcId.BossRushNPC);
        var user2: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user2.story.getNpcProgress(NpcId.BossRushNPC), Int);
    }

    public function talkEnterBossRush(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                var text: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_ENTER_1 || Dialog in prison start",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_ENTER_2 || Dialog in prison start",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd6.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_ENTER_3 || Dialog in prison start",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd8.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var text4: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_ENTER_4 || Dialog in prison start",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text4, null, null, null);
                    if (this.lastSay != null) {
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var cd11: tool.Cooldown;
                        cd11 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames4: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd10.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd11.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var text5: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_ENTER_5 || Dialog in prison start",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text5, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames5: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames5 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function talkBossRushBegin(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                var text: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_BEGIN_1 || Dialog when beginning boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_BEGIN_2 || Dialog when beginning boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd6.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_BEGIN_3 || Dialog when beginning boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd8.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var text4: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_BEGIN_4 || Dialog when beginning boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text4, null, null, null);
                    if (this.lastSay != null) {
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var cd11: tool.Cooldown;
                        cd11 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames4: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd10.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd11.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var text5: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_BEGIN_5 || Dialog when beginning boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text5, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames5: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames5 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function talkBossRushContinue(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                var text: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_CONTINUE_1 || Dialog between bosses",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_CONTINUE_2 || Dialog between bosses",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd6.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_CONTINUE_3 || Dialog between bosses",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd8.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var text4: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_CONTINUE_4 || Dialog between bosses",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text4, null, null, null);
                    if (this.lastSay != null) {
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var cd11: tool.Cooldown;
                        cd11 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames4: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd10.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd11.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var text5: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_CONTINUE_5 || Dialog between bosses",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text5, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames5: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames5 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function talkBossRushFinish(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                var text: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_FINISH_1 || Dialog after completing boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_FINISH_2 || Dialog after completing boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd6.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_FINISH_3 || Dialog after completing boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd8.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var text4: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_FINISH_4 || Dialog after completing boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text4, null, null, null);
                    if (this.lastSay != null) {
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var cd11: tool.Cooldown;
                        cd11 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames4: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd10.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd11.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var text5: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_FINISH_5 || Dialog after completing boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text5, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames5: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames5 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function talkBossRushDied(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                var text: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_DEATH_1 || Dialog after dying in boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_DEATH_2 || Dialog after dying in boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd6.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_DEATH_3 || Dialog after dying in boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd8.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var text4: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_DEATH_4 || Dialog after dying in boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text4, null, null, null);
                    if (this.lastSay != null) {
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var cd11: tool.Cooldown;
                        cd11 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames4: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd10.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd11.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var text5: String = Lang.t.get("U31_BOSSRUSH_NPC_TALK_DEATH_5 || Dialog after dying in boss rush",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text5, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames5: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames5 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public override function onGreet(h: en.Hero): Void {
        if (this._level.game.hasCinematic()) {
            return;
        }
        super.onGreet(h);
        if (!pr.Game.ME.isBossRush()) {
            this.talkEnterBossRush();
        } else {
            if (pr.Game.ME.bossRush.currentStage == 0) {
                this.talkBossRushBegin();
            } else {
                if (pr.Game.ME.bossRush.currentStage < 0) {
                    this.talkBossRushDied();
                } else {
                    if (pr.Game.ME.bossRush.currentStage < 3) {
                        this.talkBossRushContinue();
                    } else {
                        this.talkBossRushFinish();
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this._level.game.hasCinematic() && !this.cd.has("talking")) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var tooFar: Bool;
            if (dir != this.dir) {
                var dx: Float;
                dx = this._level.game.hero.cx - this.cx;
                tooFar = (dx < 0.0 ? -dx : dx) >= 2.0;
            } else {
                tooFar = false;
            }
            this.setHeadFlip(tooFar);
        }
        var h: en.Hero = this._level.game.hero;
        var gameHero2: en.Hero = this._level.game.hero;
        var dist: Float;
        if (gameHero2 == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (gameHero2 == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float;
                dx = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                var centerY: Float;
                centerY = this.cy + this.yr - roundtripScale * this.hei - (gameHero2.cy + gameHero2.yr - roundtripScale * gameHero2.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var flag2: Bool;
        if (dist <= 10.0) {
            var flag3:Bool = false;
            var n:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var hasColl: Bool;
            if (Std.is(h, en.inter.Door) || Std.is(h, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var hCx: Int;
                hCx = h.cx;
                var hCy: Int;
                hCy = h.cy;
                hasColl = levelMap.hasColl(hCx, hCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag2 = super.sightCheckCase(h.cx - 1, h.cy, (null : Null<Int>)) || super.sightCheckCase(h.cx + 1, h.cy, (null : Null<Int>));
            } else {
                var cx: Int;
                cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int;
                centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var hCx: Int;
                hCx = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var hCenterCy: Int;
                hCenterCy = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int;
                    n6 = cx;
                    var n7: Int;
                    n7 = centerCy;
                    var n8: Int;
                    n8 = hCx;
                    var n9: Int;
                    n9 = hCenterCy;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag4: Bool;
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        if (flag3) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(cx, centerCy + 1)) {
                                        var roundtripIndex = centerCy - 1;
                                        flag4 = cx >= 0 && cx < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[cx + (roundtripIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var n10: Int;
                        n10 = cast(n, Int);
                        var cellIdx: Int;
                        cellIdx = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag7: Bool;
                        if (!(hCx >= 0 && hCx < levelMap5.wid && hCenterCy >= 0 && hCenterCy < levelMap5.hei) || levelMap5.hasColl(hCx, hCenterCy) && levelMap5.collisions[hCx + hCenterCy * levelMap5.wid] & 4 == 0) {
                            if (flag3) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (hCx >= 0 && hCx < levelMap6.wid && hCenterCy >= 0 && hCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[hCx + hCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(hCx, hCenterCy + 1)) {
                                            var roundtripIndex = hCenterCy - 1;
                                            flag7 = hCx >= 0 && hCx < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[hCx + (roundtripIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var n12: Int;
                            n12 = cast(n, Int);
                            var cellIdx: Int;
                            cellIdx = hCx + hCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        flag6 = !flag8;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        flag2 = false;
                    } else {
                        var diff: Int;
                        diff = hCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = hCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag9: Bool;
                        flag9 = absDiff > absDiff2;
                        if (flag9) {
                            n6 = centerCy;
                            n7 = cx;
                            n8 = hCenterCy;
                            n9 = hCx;
                        }
                        if (n8 < n6) {
                            var n18: Int;
                            n18 = n6;
                            n6 = n8;
                            n8 = n18;
                            var n19: Int;
                            n19 = n7;
                            n7 = n9;
                            n9 = n19;
                        }
                        var diff3: Int;
                        diff3 = n8 - n6;
                        var diff4: Int;
                        diff4 = n9 - n7;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n24: Int;
                        n24 = Math.floor(diff3 / 2.0);
                        var n25: Int;
                        n25 = n7;
                        var n26: Int;
                        n26 = (n7 < n9 ? 1 : -1);
                        var flag10: Bool;
                        flag10 = true;
                        if (flag9) {
                            for (i in n6...(n8 + 1)) {
                                var levelMap8: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap9: LevelMap;
                                var flag11: Bool;
                                if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                    if (flag3) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = roundtripReceiver._level.map;
                                        }
                                        if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n25, i + 1)) {
                                                    var roundtripIndex = i - 1;
                                                    flag11 = n25 >= 0 && n25 < levelMap9.wid && roundtripIndex >= 0 && roundtripIndex < levelMap9.hei && levelMap9.collisions[n25 + (roundtripIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap10: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n27: Int;
                                    n27 = cast(n, Int);
                                    var cellIdx: Int;
                                    cellIdx = n25 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n24 - absDiff4;
                                n24 = diff;
                                if (diff < 0) {
                                    n25 += n26;
                                    n24 += diff3;
                                }
                            }
                        } else {
                            for (i2 in n6...(n8 + 1)) {
                                var levelMap11: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap12: LevelMap;
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                    if (flag3) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = roundtripReceiver._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n25 + 1)) {
                                                    var roundtripIndex = n25 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap12.wid && roundtripIndex >= 0 && roundtripIndex < levelMap12.hei && levelMap12.collisions[i2 + (roundtripIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                var flag14: Bool;
                                if (!flag13) {
                                    var levelMap13: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n30: Int;
                                    n30 = cast(n, Int);
                                    var cellIdx: Int;
                                    cellIdx = i2 + n25 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n24 - absDiff4;
                                n24 = diff;
                                if (diff < 0) {
                                    n25 += n26;
                                    n24 += diff3;
                                }
                            }
                        }
                        flag2 = flag10;
                    }
                } else {
                    var n33: Int;
                    n33 = cx;
                    var n34: Int;
                    n34 = centerCy;
                    var n35: Int;
                    n35 = hCx;
                    var n36: Int;
                    n36 = hCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag3 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(hCx, hCenterCy))) {
                        flag2 = false;
                    } else {
                        var diff: Int;
                        diff = hCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = hCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool;
                        flag15 = absDiff > absDiff2;
                        if (flag15) {
                            n33 = centerCy;
                            n34 = cx;
                            n35 = hCenterCy;
                            n36 = hCx;
                        }
                        if (n35 < n33) {
                            var n41: Int;
                            n41 = n33;
                            n33 = n35;
                            n35 = n41;
                            var n42: Int;
                            n42 = n34;
                            n34 = n36;
                            n36 = n42;
                        }
                        var diff3: Int;
                        diff3 = n35 - n33;
                        var diff4: Int;
                        diff4 = n36 - n34;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n47: Int;
                        n47 = Math.floor(diff3 / 2.0);
                        var n48: Int;
                        n48 = n34;
                        var n49: Int;
                        n49 = (n34 < n36 ? 1 : -1);
                        var flag16: Bool;
                        flag16 = true;
                        if (flag15) {
                            for (i3 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n47 - absDiff4;
                                n47 = diff;
                                if (diff < 0) {
                                    n48 += n49;
                                    n47 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                                    flag16 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n47 - absDiff4;
                                n47 = diff;
                                if (diff < 0) {
                                    n48 += n49;
                                    n47 += diff3;
                                }
                            }
                        }
                        flag2 = flag16;
                    }
                }
            }
        } else {
            flag2 = false;
        }
        var flag17: Bool;
        if (flag2) {
            if (h._level != null) {
                var levelMap14: LevelMap = (h._level == null ? null : h._level.map);
                if (levelMap14 != null) {
                    var levelMap15: LevelMap = (h._level == null ? null : h._level.map);
                    var hCx2: Int;
                    hCx2 = h.cx;
                    var belowHCy: Int;
                    belowHCy = h.cy + 1;
                    var levelMap16: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap15.hasColl(hCx2, belowHCy)) && h.yr >= (h._level == null ? null : h._level.map).getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0) {
                        flag17 = true;
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            if (h._level == null) {
                                levelMap16 = null;
                            } else {
                                levelMap16 = h._level.map;
                            }
                            cx = h.cx;
                            cy = h.cy;
                            flag17 = cx >= 0 && cx < levelMap16.wid && cy >= 0 && cy < levelMap16.hei && levelMap16.collisions[cx + cy * levelMap16.wid] & 512 != 0;
                        } else {
                            flag17 = false;
                        }
                    }
                } else {
                    flag17 = false;
                }
            } else {
                flag17 = false;
            }
        } else {
            flag17 = false;
        }
        if (flag17 && !this._level.game.hasCinematic() && !this.cd.hasSetS("cineStarted", 99999.0, false)) {
            this.checkForCine(h);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.BossRushNPC.__eclids;
    }
}

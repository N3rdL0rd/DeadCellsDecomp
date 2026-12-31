// This file has been completely decompiled.
package en.inter.npc;

import cine.MeetScribe;
import level.Room;
import ui.StatsPanel;
import libs.RandDeck;
import libs.data.GetText;

class Scribe extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [36050, 151, 47977, 38538];

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.Scribe);
        super.autoPlace(r, "scribe", null);
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        @:bypassAccessor this.dir = -1;
        this.greetDistance = 10;
        this.hei = 72.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/scribe.atlas"), "npcScribeIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("npcScribeIdle", 0, 0.2, null);
        Assets.lib.get("atlas/monsters.atlas");
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scribe1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scribe2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scribe3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scribe4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scribe5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scribe6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scribe7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scribe8);
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.progress == 0 && !this.cd.hasSetF("metOnce", 99999.0 * this.cd.baseFps, false)) {
            new MeetScribe(this);
        } else {
            new StatsPanel();
        }
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        if (this.progress == 0) {
            var text: String = Lang.t.get("Encore mort ?",null);
            if (this.life > 0 && !this.destroyed) {
                super.say(text, null, null, null);
                if (this.lastSay != null) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var frames: Float;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                    if (toolCdInst == null) {
                        frames = 0.0;
                    } else {
                        frames = toolCdInst.frames;
                    }
                    cd2.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            var str: String = switch (Std.random(4)) {
                case 0: Lang.t.get("Vous avez été lamentable.",null);
                case 1: Lang.t.get("J'ai noté vos \"exploits\". Enfin si on peut appeler ça comme ça.",null);
                case 2: Lang.t.get("Vous revoila. Evidemment.",null);
                case 3: Lang.t.get("Encore mort ?",null);
                default: Lang.t.get("Vous mourez de plus en plus vite à ce que je vois.",null);
            }
            if (this.life > 0 && !this.destroyed) {
                super.say(str, null, null, null);
                if (this.lastSay != null) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                    var frames2: Float;
                    if (toolCdInst == null) {
                        frames2 = 0.0;
                    } else {
                        frames2 = toolCdInst.frames;
                    }
                    cd4.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Scribe.__eclids;
    }
}

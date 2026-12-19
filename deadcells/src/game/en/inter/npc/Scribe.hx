// This file has been completely decompiled.
package en.inter.npc;

import cine.MeetScribe;
import level.Room;
import ui.StatsPanel;
import libs.RandDeck;
import libs.data.GetText;
class Scribe extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.Scribe);
    public static var __eclids: Array<Int> = [36050, 151, 47977, 38538];

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.Scribe);
        super.autoPlace(r, "scribe", null);
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        this.dir = -1;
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
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scribe1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scribe2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scribe3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scribe4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scribe5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scribe6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scribe7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scribe8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.progress == 0 && !this.cd._hasSetF(887095296, 99999.0 * this.cd.baseFps, false)) {
            new MeetScribe(this);
        } else {
            new StatsPanel();
        }
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        if (this.progress == 0) {
            var var27: String = GetText.inlineL113(Lang.t, "Encore mort ?", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(var27, null, null, null);
                if (this.lastSay != null) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var get2: tool.Cooldown.CdInst;
                    get2 = this.cd.fastCheck.get(226492416);
                    var var20: Float;
                    if (get2 == null) {
                        var20 = 0.0;
                    } else {
                        var20 = get2.frames;
                    }
                    cd2._setF(226492416, var20 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            var random2: Int = Std.random(4);
            var var67: String = switch (random2) {
                case 0: GetText.inlineL113(Lang.t, "Vous avez été lamentable.", null);
                case 1: GetText.inlineL113(Lang.t, "J'ai noté vos \"exploits\". Enfin si on peut appeler ça comme ça.", null);
                case 2: GetText.inlineL113(Lang.t, "Vous revoila. Evidemment.", null);
                case 3: GetText.inlineL113(Lang.t, "Encore mort ?", null);
                default: GetText.inlineL113(Lang.t, "Vous mourez de plus en plus vite à ce que je vois.", null);
            }
            if (this.life > 0 && !this.destroyed) {
                super.say(var67, null, null, null);
                if (this.lastSay != null) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    var get4: tool.Cooldown.CdInst;
                    get4 = this.cd.fastCheck.get(226492416);
                    var var98: Float;
                    if (get4 == null) {
                        var98 = 0.0;
                    } else {
                        var98 = get4.frames;
                    }
                    cd4._setF(226492416, var98 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.Scribe.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Scribe.__eclids;
    }
}

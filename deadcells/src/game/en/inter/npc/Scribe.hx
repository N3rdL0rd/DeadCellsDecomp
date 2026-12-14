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
        this.spr.get_anim().registerStateAnim("npcScribeIdle", 0, 0.2, null, true, null);
        Assets.lib.get("atlas/monsters.atlas");
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var12: Bool;
        var var26: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var42: Bool;
        super.onActivate(by, lp);
        if (this.progress == 0) {
            var cd2: tool.Cooldown = this.cd;
            var var22: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(887095296)) {
                var12 = true;
            } else {
                var26 = Math.ffloor(var22 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(887095296);
                if (get2 == null || var26 >= get2.frames || !false) {
                    if (var26 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var26;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(887095296, var26);
                            cd2.fastCheck.set(887095296, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            var42 = !var12;
        } else {
            var42 = false;
        }
        if (var42) {
            new MeetScribe(this);
        } else {
            new StatsPanel();
        }
    }

    public override function onGreet(h: en.Hero): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var var41: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var98: Float;
        var var110: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onGreet(h);
        if (this.progress == 0) {
            var var27: String = GetText.inlineL113(Lang.t, "Encore mort ?", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(var27, null, null, null);
                if (this.lastSay != null) {
                    cd2 = this.cd;
                    cd3 = this.cd;
                    get2 = this.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        var20 = 0.0;
                    } else {
                        var20 = get2.frames;
                    }
                    var41 = Math.ffloor(var20 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                    get3 = cd2.fastCheck.get(226492416);
                    if (get3 == null || var41 >= get3.frames || !false) {
                        if (var41 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var41;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(226492416, var41);
                                cd2.fastCheck.set(226492416, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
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
                    cd4 = this.cd;
                    cd5 = this.cd;
                    get4 = this.cd.fastCheck.get(226492416);
                    if (get4 == null) {
                        var98 = 0.0;
                    } else {
                        var98 = get4.frames;
                    }
                    var110 = Math.ffloor(var98 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                    get5 = cd4.fastCheck.get(226492416);
                    if (get5 == null || var110 >= get5.frames || !false) {
                        if (var110 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd4.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd4.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var110;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(226492416, var110);
                                cd4.fastCheck.set(226492416, cdInst2);
                                cd4.cdList.push(cdInst2);
                            }
                        }
                    }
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

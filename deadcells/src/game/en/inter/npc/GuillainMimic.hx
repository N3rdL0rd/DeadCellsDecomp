// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.RandDeck;
import libs.data.GetText;

class GuillainMimic extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [53229, 151, 47977, 38538];

    @:s public var speechId: Int = 0;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.GuillainMimic);
        super.autoPlace(r, "GuillainMimic", 1);
        this.radius = 24.0;
        this.hei = 60.0;
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        @:bypassAccessor this.dir = -1;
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
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/bankGuillains.atlas"), "ScaredGuillain", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        if (this._level.map.id == "Bank") {
            this.spr.get_anim().registerStateAnim("ScaredGuillain", 0, 0.2, null);
        } else {
            this.spr.get_anim().registerStateAnim("PsychoGuillain", 0, 0.2, null);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var inlineL113: String;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var frames: Float;
        super.onActivate(by, lp);
        if (!(this._level.map.id == "Bank")) {
            var speechId3: Int = this.speechId;
            switch (speechId3) {
                case 0:
                    super.say(GetText.inlineL113(Lang.t, "U34_GUILLAIN_MIMIC_ESCAPED_DIALOG_1", null), 13369344, null, null);
                case 1:
                    super.say(GetText.inlineL113(Lang.t, "U34_GUILLAIN_MIMIC_ESCAPED_DIALOG_2", null), 13369344, null, null);
                case 2:
                    super.say(GetText.inlineL113(Lang.t, "U34_GUILLAIN_MIMIC_ESCAPED_DIALOG_3", null), 13369344, null, null);
                case 3:
                    super.say(GetText.inlineL113(Lang.t, "U34_GUILLAIN_MIMIC_ESCAPED_DIALOG_4", null), 13369344, null, null);
                case 4:
                    super.say(GetText.inlineL113(Lang.t, "U34_GUILLAIN_MIMIC_ESCAPED_DIALOG_5", null), 13369344, null, null);
                case 5:
                    super.say(GetText.inlineL113(Lang.t, "...", null), 13369344, null, null);
                case 6:
                    super.say(GetText.inlineL113(Lang.t, "...", null), null, null, null);
                default:
                    inlineL113 = GetText.inlineL113(Lang.t, "...", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(inlineL113, null, null, null);
                        if (this.lastSay != null) {
                            cd2 = this.cd;
                            cd3 = this.cd;
                            get2 = this.cd.fastCheck.get(226492416);
                            if (get2 == null) {
                                frames = 0.0;
                            } else {
                                frames = get2.frames;
                            }
                            cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
            }
        } else {
            var speechId2: Int = this.speechId;
            switch (speechId2) {
                case 0:
                    super.say(GetText.inlineL113(Lang.t, "U28_GUILLAIN_MIMIC_DIALOG_1", null), null, null, null);
                case 1:
                    super.say(GetText.inlineL113(Lang.t, "U28_GUILLAIN_MIMIC_DIALOG_2", null), null, null, null);
                case 2:
                    super.say(GetText.inlineL113(Lang.t, "U28_GUILLAIN_MIMIC_DIALOG_3", null), null, null, null);
                case 3:
                    super.say(GetText.inlineL113(Lang.t, "U28_GUILLAIN_MIMIC_DIALOG_4", null), null, null, null);
                default:
                    super.say(GetText.inlineL113(Lang.t, "...", null), null, null, null);
            }
        }
        this.speechId++;
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        var inlineL113: String = GetText.inlineL113(Lang.t, "U28_GUILLAIN_MIMIC_GREET_1", null);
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
        if (this._level.map.id != "Bank") {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/npc/npc_guillain_affraid.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.GuillainMimic.__eclids;
    }
}

// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.RandDeck;
import libs.data.GetText;

class TickPriest extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [38784, 151, 47977, 38538];

    @:s public var sacrificed: Bool;
    public var sid: Int = 0;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.TickPriest);
        super.autoPlace(r, "tickPriest", null);
        this.greetDistance = 10;
        this.sacrificed = false;
        this.hei = 72.0;
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var marker: Marker = roomAt.getMarker("Examinable", "altar");
        var cx2: Int = this.cx;
        var roomAt2: Room;
        if (this._level == null) {
            roomAt2 = null;
        } else {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
        }
        var value: Float = cx2 - (roomAt2.x + marker.cx);
        var dir: Int = ((value > 0.0 ? 1 : (value < 0.0 ? -1 : 0)) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
    }

    public override function init(): Void {
        super.init();
        this.sacrificed = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/swampPriest.atlas"), "Idle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("Dance", 2, null, () -> this.cd.fastCheck.exists(876609536));
        this.spr.get_anim().registerStateAnim("IdleBloody", 1, 0.2, () -> this.sacrificed);
        this.spr.get_anim().registerStateAnim("Idle", 0, 0.2, null);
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
        var t: String;
        if (this.sacrificed) {
            var sid: Int = this.sid;
            switch (sid) {
                case 0:
                    t = GetText.inlineL113(Lang.t, "Le sacrifice a été accepté ...", null);
                case 1:
                    t = GetText.inlineL113(Lang.t, "Mère vous béni !", null);
                case 2:
                    t = GetText.inlineL113(Lang.t, "Un miracle ... c'est un miracle ...", null);
                case 3:
                    t = GetText.inlineL113(Lang.t, "Il faut faire PLUS de sacrifices...", null);
                default:
                    if ((this.sid : Int) % 2 == 0) {
                        t = GetText.inlineL113(Lang.t, "... plus de sacrifices ...", null);
                    } else {
                        t = GetText.inlineL113(Lang.t, "...", null);
                    }
            }
        } else {
            if (this.sid == 0) {
                t = GetText.inlineL113(Lang.t, "Bienvenue dans notre humble chapelle, fidèle ! Êtes-vous prêt à faire un sacrifice ?", null);
            } else {
                var random: Int;
                random = Std.random(6);
                t = switch (random) {
                    case 0: GetText.inlineL113(Lang.t, "Priez pour votre salut ... avec un sacrifice.", null);
                    case 1: GetText.inlineL113(Lang.t, "Les mots sont vaincs, seuls les sacrifices comptent ...", null);
                    case 2: GetText.inlineL113(Lang.t, "Êtes-vous véritablement un fidèle ?", null);
                    case 3: GetText.inlineL113(Lang.t, "Prouvez votre dévotion !", null);
                    case 4: GetText.inlineL113(Lang.t, "Mère, pardonnez cet enfant égaré... ", null);
                    default: GetText.inlineL113(Lang.t, "Le sacrifice vous sauvera ...", null);
                }
            }
        }
        this.sid++;
        if (this.life > 0 && !this.destroyed) {
            super.say(t, null, null, null);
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
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        if (this.progress == 0) {
            var inlineL113: String = GetText.inlineL113(Lang.t, "Un nouveau disciple !", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(inlineL113, null, null, null);
                if (this.lastSay != null) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var get2: tool.Cooldown.ToolCdInst;
                    get2 = this.cd.fastCheck.get(226492416);
                    cd2._setF(226492416, (get2 == null ? 0.0 : get2.frames) / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            var str: String = switch (Std.random(4)) {
                case 0: GetText.inlineL113(Lang.t, "Repentez-vous...", null);
                case 1: GetText.inlineL113(Lang.t, "Elle vous voit, et elle sourit !", null);
                case 2: GetText.inlineL113(Lang.t, "Approchez, mon enfant.", null);
                case 3: GetText.inlineL113(Lang.t, "Vous revoilà... Quelle dévotion !", null);
                default: GetText.inlineL113(Lang.t, "Qu'est-ce qu'il est lourd, ce chapeau.", null);
            }
            if (this.life > 0 && !this.destroyed) {
                super.say(str, null, null, null);
                if (this.lastSay != null) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    var get4: tool.Cooldown.ToolCdInst;
                    get4 = this.cd.fastCheck.get(226492416);
                    cd4._setF(226492416, (get4 == null ? 0.0 : get4.frames) / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public function reactToSacrifice(): Void {
        var inlineL113: String = GetText.inlineL113(Lang.t, "LE SACRIFICE !", null);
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
        this.cd._setS(876609536, 2.0, false);
        if (!this.sacrificed) {
            this.sacrificed = true;
            this._level.game.user.story.incNpcProgress(this.npcId);
        }
        this.sid = 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.TickPriest.__eclids;
    }
}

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
        this.spr.get_anim().registerStateAnim("Dance", 2, null, () -> this.cd.has("dance"));
        this.spr.get_anim().registerStateAnim("IdleBloody", 1, 0.2, () -> this.sacrificed);
        this.spr.get_anim().registerStateAnim("Idle", 0, 0.2, null);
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
        var t: String;
        if (this.sacrificed) {
            var sid: Int = this.sid;
            switch (sid) {
                case 0:
                    t = Lang.t._("Le sacrifice a été accepté ...");
                case 1:
                    t = Lang.t._("Mère vous béni !");
                case 2:
                    t = Lang.t._("Un miracle ... c'est un miracle ...");
                case 3:
                    t = Lang.t._("Il faut faire PLUS de sacrifices...");
                default:
                    if ((this.sid : Int) % 2 == 0) {
                        t = Lang.t._("... plus de sacrifices ...");
                    } else {
                        t = Lang.t._("...");
                    }
            }
        } else {
            if (this.sid == 0) {
                t = Lang.t._("Bienvenue dans notre humble chapelle, fidèle ! Êtes-vous prêt à faire un sacrifice ?");
            } else {
                var random: Int;
                random = Std.random(6);
                t = switch (random) {
                    case 0: Lang.t._("Priez pour votre salut ... avec un sacrifice.");
                    case 1: Lang.t._("Les mots sont vaincs, seuls les sacrifices comptent ...");
                    case 2: Lang.t._("Êtes-vous véritablement un fidèle ?");
                    case 3: Lang.t._("Prouvez votre dévotion !");
                    case 4: Lang.t._("Mère, pardonnez cet enfant égaré... ");
                    default: Lang.t._("Le sacrifice vous sauvera ...");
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
                var frames: Float = this.cd.getF("keepSaying");
                cd2.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        if (this.progress == 0) {
            var text: String = Lang.t._("Un nouveau disciple !");
            if (this.life > 0 && !this.destroyed) {
                super.say(text, null, null, null);
                if (this.lastSay != null) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    cd2.setF("keepSaying", this.cd.getF("keepSaying") / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            var str: String = switch (Std.random(4)) {
                case 0: Lang.t._("Repentez-vous...");
                case 1: Lang.t._("Elle vous voit, et elle sourit !");
                case 2: Lang.t._("Approchez, mon enfant.");
                case 3: Lang.t._("Vous revoilà... Quelle dévotion !");
                default: Lang.t._("Qu'est-ce qu'il est lourd, ce chapeau.");
            }
            if (this.life > 0 && !this.destroyed) {
                super.say(str, null, null, null);
                if (this.lastSay != null) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    cd4.setF("keepSaying", this.cd.getF("keepSaying") / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public function reactToSacrifice(): Void {
        var text: String = Lang.t._("LE SACRIFICE !");
        if (this.life > 0 && !this.destroyed) {
            super.say(text, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var frames: Float = this.cd.getF("keepSaying");
                cd2.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        this.cd.setS("dance", 2.0, false);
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

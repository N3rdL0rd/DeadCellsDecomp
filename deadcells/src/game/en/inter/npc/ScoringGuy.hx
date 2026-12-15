// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.RandDeck;
import libs.data.GetText;
class ScoringGuy extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.ScoringGuy);
    public static var __eclids: Array<Int> = [38640, 151, 47977, 38538];

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.ScoringGuy);
        super.autoPlace(r, "scoringGuy", null);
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
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var var49: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        var random2: Int = Std.random(2);
        var var28: String = switch (random2) {
            case 0: GetText.inlineL113(Lang.t, "Il parait qu'être maudit peut valoir le coup...", null);
            case 1: GetText.inlineL113(Lang.t, "J'ai cru entendre dire que les monstres sont de plus en plus belliqueux à mesure qu'on s'approche de la fin...", null);
            default: GetText.inlineL113(Lang.t, "Apparemment, des choses sont cachés dans les murs. Peut-être que ça vaut VRAIMENT le coup de les scruter.", null);
        }
        if (this.life > 0 && !this.destroyed) {
            super.say(var28, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var20 = 0.0;
                } else {
                    var20 = get2.frames;
                }
                var49 = Math.ffloor(var20 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || !(var49 < get3.frames) || !false) {
                    if (var49 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var49;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var49);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function onGreet(by: en.Hero): Void {
        super.onGreet(by);
        if (this.progress == 0) {
            var gc: GameCinematic = new GameCinematic();
            var onComplete: (Void -> Void) = function() {
        var var2: User;
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.game.user;
        }
        var2.global_incNpcProgress(this.npcId);
        this.h.spr.get_anim().stopWithStateAnims();
        this.closeAllSays();
        this._level.viewport.track(this.h, null);
    };
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.6, -this.dir, 2.0, null), 0, null);
            gc.cm.__add(function() {}, 0, "walk");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Alors comme ça, on est venu chercher un peu de challenge ?", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 150, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("yes", null, null); }, 0, null);
            gc.cm.__add(function() {}, 1000, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Ici, seuls les meilleurs des meilleurs...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "La crème de la crème...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Que dis-je, L'ÉLITE DE L'ÉLITE... parvient à faire un score honorable !", null), 12589080, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 150, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("me", null, null); }, 0, null);
            gc.cm.__add(function() {}, 1000, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Tu t'en crois digne ?", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 150, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("ohYes", null, null); }, 0, null);
            gc.cm.__add(function() {}, 1000, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Dans ce cas, descends derrière moi, et occis le boss d'ici le plus vite possible tout en faisant un maximum de points.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Pour t'aider, tu trouveras de l'équipement sur ton chemin, mais il se peut que certains objets soient interdit.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Peut-être que le Collecteur y est pour quelque chose, qui sait...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Et n'oublie pas, le chemin le plus court n'est pas forcément le meilleur...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> onComplete(), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.onSkip = onComplete;
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.ScoringGuy.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.ScoringGuy.__eclids;
    }

    public static function __anon_26063(): Void {
    }

    public static function __anon_26065(): Void {
    }

    public static function __anon_26067(): Void {
    }

    public static function __anon_26069(): Void {
    }

    public static function __anon_26071(): Void {
    }

    public static function __anon_26074(): Void {
    }

    public static function __anon_26077(): Void {
    }

    public static function __anon_26079(): Void {
    }

    public static function __anon_26081(): Void {
    }

    public static function __anon_26083(): Void {
    }

    public static function __anon_26085(): Void {
    }

    public static function __anon_26087(): Void {
    }

    public static function __anon_26089(): Void {
    }

    public static function __anon_26092(): Void {
    }

    public static function __anon_26095(): Void {
    }

    public static function __anon_26098(): Void {
    }
}

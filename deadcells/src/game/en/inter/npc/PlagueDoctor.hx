// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
class PlagueDoctor extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.PlagueDoctor);
    public static var __eclids: Array<Int> = [50773, 151, 47977, 38538];

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.PlagueDoctor);
        super.autoPlace(r, "close", -1);
        this.hei = 67.19999999999999;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/doctor.atlas"), "DoctorIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("DoctorIdle", 0, 0.2, null);
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        this.dir = -1;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.cd.fastCheck.exists(878706688)) {
            this.playCuring();
            return;
        }
        if (this.cd.fastCheck.exists(882900992)) {
            var var31: String = GetText.inlineL113(Lang.t, "Je sais que c'est bon, mais il ne faut pas en abuser...", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(var31, null, null, null);
                if (this.lastSay != null) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var get2: tool.Cooldown.CdInst;
                    get2 = this.cd.fastCheck.get(226492416);
                    var var20: Float;
                    if (get2 == null) {
                        var20 = 0.0;
                    } else {
                        var20 = get2.frames;
                    }
                    cd3._setF(226492416, var20 / this.cd.baseFps * 0.7 * cd2.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            this.playGreetings();
            return;
        }
    }

    public function playGreetings(): Void {
        if (this.progress == 0) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 3, -this.dir, 2.0, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(() -> this.h.lookAt(this), 0, null);
            gc.cm.__add(function() {}, 300, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Ah ! Un client !", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous avez la peau bien pâle, vous avez dû attraper la maladie...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeSay(), 0, null);
            gc.cm.__add(function() {}, 150, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("what", null, null); }, 0, null);
            gc.cm.__add(function() {}, 1250, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Ne vous inquiétez pas, je sais comment soigner les gens.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Je ne suis pas comme ce charlatan d'alchimiste !", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Il n'y connaît rien...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Je suis un homme de science moi !", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Bref approchez et détendez vous, ca risque de piquer un peu.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            if (this.progress == 0) {
                gc.cm.__add(function() {
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        var3.story.incNpcProgress(this.npcId);
    }, 0, null);
            }
            gc.cm.__add(() -> this._level.viewport.track(this.h, null), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(878706688, 99999.0 * this.cd.baseFps, false);
    }

    public function playCuring(): Void {
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
        gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2, -this.dir, 2.0, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(function() {}, 100, null);
        gc.cm.__add(() -> this.h.lookAt(this), 0, null);
        gc.cm.__add(function() {}, 300, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Eh voila ! Ca va mieux hein ?", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(function() {}, 100, null);
        gc.cm.__add(function() { this.h.spr.get_anim().play("fuckOff", null, null); }, 0, null);
        gc.cm.__add(function() {}, 1500, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Quoi ? Une bonne petite saignée ca marche à tous les coups !", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Faites pas votre chochotte...", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Tenez prenez un bonbon, c'est offert par la maison.", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(882900992, 99999.0 * this.cd.baseFps, false);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(884998144)) {
            var spr2: HSprite = this.spr;
            var var23: Float = tool.Cooldown.inlineL243(spr2.x, (1.0 + Math.random()) * (Std.random(2) * 2 - 1), this.cd, 884998144);
            spr2.posChanged = true;
            spr2.x = var23;
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.PlagueDoctor.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.PlagueDoctor.__eclids;
    }

    public static function __anon_26006(): Void {
    }

    public static function __anon_26007(): Void {
    }

    public static function __anon_26009(): Void {
    }

    public static function __anon_26011(): Void {
    }

    public static function __anon_26013(): Void {
    }

    public static function __anon_26015(): Void {
    }

    public static function __anon_26017(): Void {
    }

    public static function __anon_26019(): Void {
    }

    public static function __anon_26021(): Void {
    }

    public static function __anon_26023(): Void {
    }

    public static function __anon_26025(): Void {
    }

    public static function __anon_26027(): Void {
    }

    public static function __anon_26034(): Void {
    }

    public static function __anon_26035(): Void {
    }

    public static function __anon_26037(): Void {
    }

    public static function __anon_26039(): Void {
    }

    public static function __anon_26040(): Void {
    }

    public static function __anon_26042(): Void {
    }

    public static function __anon_26044(): Void {
    }

    public static function __anon_26046(): Void {
    }

    public static function __anon_26048(): Void {
    }
}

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
        var cd3: tool.Cooldown;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var var47: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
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
                    cd3 = this.cd;
                    cd2 = this.cd;
                    get2 = this.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        var20 = 0.0;
                    } else {
                        var20 = get2.frames;
                    }
                    var47 = Math.ffloor(var20 / this.cd.baseFps * 0.7 * cd2.baseFps * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(226492416);
                    if (get3 == null || !(var47 < get3.frames) || !false) {
                        if (var47 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var47;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(226492416, var47);
                                cd3.fastCheck.set(226492416, cdInst);
                                cd3.cdList.push(cdInst);
                            }
                        }
                    }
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
        var cdInst: tool.Cooldown.CdInst;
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
        var var136: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(878706688);
        if (get2 == null || !(var136 < get2.frames) || !false) {
            if (var136 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var136;
                } else {
                    cdInst = new tool.Cooldown.CdInst(878706688, var136);
                    cd2.fastCheck.set(878706688, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function playCuring(): Void {
        var cdInst: tool.Cooldown.CdInst;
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
        var var92: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(882900992);
        if (get2 == null || !(var92 < get2.frames) || !false) {
            if (var92 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var92;
                } else {
                    cdInst = new tool.Cooldown.CdInst(882900992, var92);
                    cd2.fastCheck.set(882900992, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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

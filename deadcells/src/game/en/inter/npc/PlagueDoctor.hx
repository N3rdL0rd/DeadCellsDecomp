// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.data.GetText;
import libs.heaps.slib.HSprite;

class PlagueDoctor extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [50773, 151, 47977, 38538];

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
        @:bypassAccessor this.dir = -1;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.cd.has("chatted")) {
            this.playCuring();
            return;
        }
        if (this.cd.has("cured")) {
            var text: String = Lang.t.get("Je sais que c'est bon, mais il ne faut pas en abuser...",null);
            if (this.life > 0 && !this.destroyed) {
                super.say(text, null, null, null);
                if (this.lastSay != null) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                    var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                    cd3.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd2.baseFps, false);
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
            gc.cm.create({
                this._level.viewport.track(this, null);
                gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 3, -this.dir, (null : (Void -> Void)));
                end;
                100;
                this.h.lookAt(this);
                300;
                this.say(Lang.t.get("Ah ! Un client !",null), null, null, null);
                end;
                this.say(Lang.t.get("Vous avez la peau bien pâle, vous avez dû attraper la maladie...",null), null, null, null);
                end;
                this.closeSay();
                150;
                this.h.spr.get_anim().play("what", null, null);
                1250;
                this.say(Lang.t.get("Ne vous inquiétez pas, je sais comment soigner les gens.",null), null, null, null);
                end;
                this.say(Lang.t.get("Je ne suis pas comme ce charlatan d'alchimiste !",null), null, null, null);
                end;
                this.say(Lang.t.get("Il n'y connaît rien...",null), null, null, null);
                end;
                this.say(Lang.t.get("Je suis un homme de science moi !",null), null, null, null);
                end;
                this.say(Lang.t.get("Bref approchez et détendez vous, ca risque de piquer un peu.",null), null, null, null);
                end;
                this.closeAllSays();
                if (this.progress == 0) {
                    (this._level == null ? null : this._level.game.user).story.incNpcProgress(this.npcId);
                }
                this._level.viewport.track(this.h, null);
                gc.destroyed = true;
            });
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("chatted", 99999.0 * this.cd.baseFps, false);
    }

    public function playCuring(): Void {
        var gc: GameCinematic = new GameCinematic();
        gc.cm.create({
            this._level.viewport.track(this, null);
            gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2, -this.dir, (null : (Void -> Void)));
            end;
            100;
            this.h.lookAt(this);
            300;
            this.say(Lang.t.get("Eh voila ! Ca va mieux hein ?",null), null, null, null);
            end;
            100;
            this.h.spr.get_anim().play("fuckOff", null, null);
            1500;
            this.say(Lang.t.get("Quoi ? Une bonne petite saignée ca marche à tous les coups !",null), null, null, null);
            end;
            this.say(Lang.t.get("Faites pas votre chochotte...",null), null, null, null);
            end;
            this.say(Lang.t.get("Tenez prenez un bonbon, c'est offert par la maison.",null), null, null, null);
            end;
            gc.destroyed = true;
        });
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("cured", 99999.0 * this.cd.baseFps, false);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("shaking")) {
            var spr: HSprite = this.spr;
            var value: Float = spr.x + (1.0 + Math.random()) * (Std.random(2) * 2 - 1) * this.cd._getRatio(this.cd.key("shaking"));
            spr.x = value;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.PlagueDoctor.__eclids;
    }
}

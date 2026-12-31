// This file has been completely decompiled.
package cine.dlcp;

import ui.Pointer;
import libs.heaps.slib.AnimManager;

class EncounterAlucard extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero) {
        var elevator: en.inter.elevator.PurpleElevator;
        var npc: en.inter.npc.AlucardNpc;
        super();
        var story: tool.StoryManager = pr.Game.ME.user.story;
        this.hero = h;
        for (elev in (cast pr.Game.ME.curLevel.entitiesByClass.get(24519) : Array<en.inter.elevator.PurpleElevator>)) {
            elevator = elev;
        }
        for (alu in (cast pr.Game.ME.curLevel.entitiesByClass.get(60421) : Array<en.inter.npc.AlucardNpc>)) {
            npc = alu;
        }
        this.cm.create({
            this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
            this.heroWalkUntil(this.hero, npc.cx * 24, this.hero.dirTo(npc), (null : (Void -> Void)));
            end;
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_alucard_coffin_open, null, null, null);
            this.hero.lookAt(npc);
            600;
            this.heroPlayAnim(this.hero, "knocking");
            end("heroAnim");
            pr.Game.ME.curLevel.viewport.track(npc, null);
            npc.coffin.spr.get_anim().play("ukood_coffin", null, null).setSpeed(0.5).onEnd(() -> this.cm.signal("next"));
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            this.hero.bump(-0.5, 0.0, null);
            this.hero.spr.get_anim().play("fear", null, null);
            npc.setDepth(Const.DP_ROOM_MAIN);
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 1.0, 0.2);
            end("next");
            600;
            this.hero.spr.get_anim().stopWithStateAnims();
            npc.spr.get_anim().play("alucardWake", null, null).loop(null);
            800;
            npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_1", null), null, null, null);
            end;
            200;
            this.closeAllSays();
            npc.spr.get_anim().play("alucardCoffinTPStart", null, null).setSpeed(0.25).onEnd(() -> this.cm.signal("next1"));
        });
        this.cm.__add(function(): Void {
        var dir: Int;
        var hero: en.Hero = this.hero;
        if (hero == null) {
            dir = npc.dir;
        } else {
            var npcCellX: Float = npc.cx + npc.xr;
            dir = ((hero.cx + hero.xr) * 24.0 < npcCellX * 24.0 ? -1 : 1);
        }
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (npc.onDirChange != null && npc.dir != dir2) {
            npc.onDirChange(dir2);
        }
        @:bypassAccessor npc.dir = dir2;
        }, 0, null);
        this.cm.__add(function(): Void {
        npc.cy += 3;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "next1");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_alucard_coffin_close, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var play: AnimManager = npc.spr.get_anim().play("alucardCoffinTP", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.4;
        }
        play.onEnd(() -> this.cm.signal("next2"));
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(2.0, 2.0, 0.1);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.landHeavy((npc.cx + npc.xr) * 24.0, (npc.cy + npc.yr) * 24.0, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "next2");
        this.cm.__add(function(): Void {
        npc.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.hei = 72.0;
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.coffin.startDisappearing();
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 4500, null);
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_2", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_3", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_4", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_5", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_6", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.mechanism1, null, null, null);
    }, 0, null);
        if (elevator != null) {
            this.cm.__add(function(): Void {
                this.createElevatorPointer(elevator);
            }, 0, null);
        }
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.onEndCine();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public function createElevatorPointer(elevator: en.inter.elevator.PurpleElevator): Void {
        var pointer: Pointer = new Pointer(elevator, Lang.t.untranslated(""), -1.0, 16007990);
        pointer.killOnReach = true;
        pointer.closeDistCase = 3.0;
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.hero != null && pr.Game.ME.curLevel.viewport != null) {
            pr.Game.ME.curLevel.viewport.track(this.hero, false);
        }
    }
}

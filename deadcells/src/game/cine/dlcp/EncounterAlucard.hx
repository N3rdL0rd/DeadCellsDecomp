// This file has been completely decompiled.
package cine.dlcp;

import ui.Pointer;
import libs.heaps.slib.AnimManager;


class EncounterAlucard extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero) {
        var elevator: en.inter.elevator.PurpleElevator = cast null;
        var npc: en.inter.npc.AlucardNpc = cast null;
        super();
        var story: tool.StoryManager = pr.Game.ME.user.story;
        this.hero = h;
        for (elev in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 24519) : Array<en.inter.elevator.PurpleElevator>)) {
            elevator = elev;
        }
        for (alu in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 60421) : Array<en.inter.npc.AlucardNpc>)) {
            npc = alu;
        }
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
    }, 0, null);
        this.cm.__add(function(): Void {

        var var19: Int;
        var hero2: en.Hero = this.hero;
        var var16: EncounterAlucard = this;
        var hero3: en.Hero = this.hero;
        var var9: Float = npc.cx * 24;
        if (npc == null) {
            var19 = hero2.dir;
        } else {
            var var21: Float = hero2.cx + hero2.xr;
            var19 = ((npc.cx + npc.xr) * 24.0 < var21 * 24.0 ? -1 : 1);
        }
        var16.heroWalkUntil(hero3, var9, var19, 2.0, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/cine/rtc_alucard_coffin_open.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(this.hero.lookAt.bind(npc), 0, null);
        this.cm.__add(function(): Void {

    
        }, 600, null);
        this.cm.__add(function(): Void {
        this.heroPlayAnim(this.hero, "knocking");
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "heroAnim");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(npc, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        var play2: AnimManager = npc.coffin.spr.get_anim().play("ukood_coffin", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        play2.onEnd(() -> this.cm.signal("next"));
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.bump(-0.5, 0.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("fear", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.setDepth(Const.DP_ROOM_MAIN);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 1.0, 0.2);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "next");
        this.cm.__add(function(): Void {

    
        }, 600, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.spr.get_anim().play("alucardWake", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 800, null);
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_1", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {

        var play2: AnimManager = npc.spr.get_anim().play("alucardCoffinTPStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.25;
        }
        play2.onEnd(() -> this.cm.signal("next1"));
    
        }, 0, null);
        this.cm.__add(function(): Void {

        var var4: Int;
        var hero2: en.Hero = this.hero;
        if (hero2 == null) {
            var4 = npc.dir;
        } else {
            var var14: Float = npc.cx + npc.xr;
            var4 = ((hero2.cx + hero2.xr) * 24.0 < var14 * 24.0 ? -1 : 1);
        }
        var var22: Int = (var4 >= 0 ? 1 : -1);
        if (npc.onDirChange != null && npc.dir != var22) {
            npc.onDirChange(var22);
        }
        npc.dir = var22;
    
        }, 0, null);
        this.cm.__add(function(): Void {
        npc.cy += 3;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "next1");
        this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/cine/rtc_alucard_coffin_close.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        var play2: AnimManager = npc.spr.get_anim().play("alucardCoffinTP", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.4;
        }
        play2.onEnd(() -> this.cm.signal("next2"));
    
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
        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/inter/mechanism1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        if (elevator != null) {
            this.cm.__add(this.createElevatorPointer.bind(elevator), 0, null);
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

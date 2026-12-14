// This file has been completely decompiled.
package cine.dlcp;

import ui.Pointer;
import libs.heaps.slib.AnimManager;

enum __ClosureCtx_7290 {
    Ctx(arg0: en.inter.npc.AlucardNpc, arg1: EncounterAlucard);
}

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
        this.cm.__add(() -> this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal, 0, null);
        this.cm.__add((__anon_17705).bind(__ClosureCtx_7290.Ctx(npc, this)), 0, null);
        this.cm.__add(__anon_17706, 0, "");
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_alucard_coffin_open.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(this.hero.lookAt.bind(npc), 0, null);
        this.cm.__add(__anon_17709, 600, null);
        this.cm.__add(() -> this.heroPlayAnim(this.hero, "knocking"), 0, null);
        this.cm.__add(__anon_17711, 0, "heroAnim");
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(npc, null), 0, null);
        this.cm.__add((__anon_17713).bind(__ClosureCtx_7290.Ctx(npc, this)), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(() -> this.hero.bump(-0.5, 0.0, null), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("fear", null, null), 0, null);
        this.cm.__add(() -> npc.setDepth(Const.DP_ROOM_MAIN), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(1.0, 1.0, 0.2), 0, null);
        this.cm.__add(__anon_17720, 0, "next");
        this.cm.__add(__anon_17721, 600, null);
        this.cm.__add(() -> this.hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> npc.spr.get_anim().play("alucardWake", null, null).loop(null), 0, null);
        this.cm.__add(__anon_17724, 800, null);
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_1", null), null, null, null), 0, null);
        this.cm.__add(__anon_17726, 0, "");
        this.cm.__add(__anon_17727, 200, null);
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add((__anon_17729).bind(__ClosureCtx_7290.Ctx(npc, this)), 0, null);
        this.cm.__add((__anon_17731).bind(__ClosureCtx_7290.Ctx(npc, this)), 0, null);
        this.cm.__add(() -> npc.cy += 3, 0, null);
        this.cm.__add(__anon_17733, 0, "next1");
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_alucard_coffin_close.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add((__anon_17735).bind(__ClosureCtx_7290.Ctx(npc, this)), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(2.0, 2.0, 0.1), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.landHeavy((npc.cx + npc.xr) * 24.0, (npc.cy + npc.yr) * 24.0, null, null), 0, null);
        this.cm.__add(__anon_17739, 0, "next2");
        this.cm.__add(() -> npc.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> npc.hei = 72.0, 0, null);
        this.cm.__add(() -> npc.coffin.startDisappearing(), 0, null);
        this.cm.__add(__anon_17743, 4500, null);
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_2", null), null, null, null), 0, null);
        this.cm.__add(__anon_17745, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_3", null), null, null, null), 0, null);
        this.cm.__add(__anon_17747, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_4", null), null, null, null), 0, null);
        this.cm.__add(__anon_17749, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_5", null), null, null, null), 0, null);
        this.cm.__add(__anon_17751, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_INTRO_CINE_6", null), null, null, null), 0, null);
        this.cm.__add(__anon_17753, 0, "");
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/mechanism1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        if (elevator != null) {
            this.cm.__add(this.createElevatorPointer.bind(elevator), 0, null);
        }
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.hero, null), 0, null);
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> npc.onEndCine(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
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

    public static function __anon_17705(npc: __ClosureCtx_7290): Void {
        var var19: Int;
        var hero2: en.Hero = (switch (npc) { case __ClosureCtx_7290.Ctx(_, __param): __param; }).hero;
        var var16: EncounterAlucard = (switch (npc) { case __ClosureCtx_7290.Ctx(_, __param): __param; });
        var hero3: en.Hero = (switch (npc) { case __ClosureCtx_7290.Ctx(_, __param): __param; }).hero;
        var var9: Float = (switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).cx * 24;
        if ((switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }) == null) {
            var19 = hero2.dir;
        } else {
            var var21: Float = hero2.cx + hero2.xr;
            var19 = (((switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).cx + (switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).xr) * 24.0 < var21 * 24.0 ? -1 : 1);
        }
        var16.heroWalkUntil(hero3, var9, var19, 2.0, null);
    }

    public static function __anon_17706(): Void {
    }

    public static function __anon_17709(): Void {
    }

    public static function __anon_17711(): Void {
    }

    public static function __anon_17713(npc: __ClosureCtx_7290): Void {
        var play2: AnimManager = (switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).coffin.spr.get_anim().play("ukood_coffin", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        play2.onEnd(() -> (switch (npc) { case __ClosureCtx_7290.Ctx(_, __param): __param; }).cm.signal("next"));
    }

    public static function __anon_17720(): Void {
    }

    public static function __anon_17721(): Void {
    }

    public static function __anon_17724(): Void {
    }

    public static function __anon_17726(): Void {
    }

    public static function __anon_17727(): Void {
    }

    public static function __anon_17729(npc: __ClosureCtx_7290): Void {
        var play2: AnimManager = (switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).spr.get_anim().play("alucardCoffinTPStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.25;
        }
        play2.onEnd(() -> (switch (npc) { case __ClosureCtx_7290.Ctx(_, __param): __param; }).cm.signal("next1"));
    }

    public static function __anon_17731(npc: __ClosureCtx_7290): Void {
        var var4: Int;
        var hero2: en.Hero = (switch (npc) { case __ClosureCtx_7290.Ctx(_, __param): __param; }).hero;
        if (hero2 == null) {
            var4 = (switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).dir;
        } else {
            var var14: Float = (switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).cx + (switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).xr;
            var4 = ((hero2.cx + hero2.xr) * 24.0 < var14 * 24.0 ? -1 : 1);
        }
        var var22: Int = (var4 >= 0 ? 1 : -1);
        if ((switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).onDirChange != null && (switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).dir != var22) {
            (switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).onDirChange(var22);
        }
        (switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).dir = var22;
    }

    public static function __anon_17733(): Void {
    }

    public static function __anon_17735(npc: __ClosureCtx_7290): Void {
        var play2: AnimManager = (switch (npc) { case __ClosureCtx_7290.Ctx(__param, _): __param; }).spr.get_anim().play("alucardCoffinTP", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.4;
        }
        play2.onEnd(() -> (switch (npc) { case __ClosureCtx_7290.Ctx(_, __param): __param; }).cm.signal("next2"));
    }

    public static function __anon_17739(): Void {
    }

    public static function __anon_17743(): Void {
    }

    public static function __anon_17745(): Void {
    }

    public static function __anon_17747(): Void {
    }

    public static function __anon_17749(): Void {
    }

    public static function __anon_17751(): Void {
    }

    public static function __anon_17753(): Void {
    }
}

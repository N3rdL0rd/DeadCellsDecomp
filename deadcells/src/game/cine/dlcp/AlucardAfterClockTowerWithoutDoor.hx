// This file has been completely decompiled.
package cine.dlcp;

import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_7230 {
    Ctx(arg0: en.inter.npc.AlucardNpc, arg1: AlucardAfterClockTowerWithoutDoor);
}

enum __ClosureCtx_7232 {
    Ctx(arg0: en.inter.npc.AlucardNpc, arg1: Float);
}

class AlucardAfterClockTowerWithoutDoor extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, npc: en.inter.npc.AlucardNpc) {
        super();
        var story: tool.StoryManager = pr.Game.ME.user.story;
        this.hero = h;
        var basePosX: Float = (npc.cx + npc.xr) * 24.0;
        var basePosY: Float = (npc.cy + npc.yr) * 24.0;
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(() -> {
        var var25: Int;
        var hero2: en.Hero = this.hero;
        var var17: AlucardAfterClockTowerWithoutDoor = this;
        var hero3: en.Hero = this.hero;
        var var10: Float = (npc.cx - 3 * -npc.dir) * 24;
        if (npc == null) {
            var25 = hero2.dir;
        } else {
            var var27: Float = hero2.cx + hero2.xr;
            var25 = ((npc.cx + npc.xr) * 24.0 < var27 * 24.0 ? -1 : 1);
        }
        var17.heroWalkUntil(hero3, var10, var25, 2.0, null);
        return;
    }, 0, null);
        this.cm.__add(__anon_17408, 0, "");
        this.cm.__add(() -> this.hero.lookAt(npc), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(npc, null), 0, null);
        this.cm.__add(__anon_17411, 100, null);
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_CLOCK_NO_DOOR_CINE_1", null), null, null, null), 0, null);
        this.cm.__add(__anon_17413, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_CLOCK_NO_DOOR_CINE_2", null), null, null, null), 0, null);
        this.cm.__add(__anon_17415, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_CLOCK_NO_DOOR_CINE_3", null), null, null, null), 0, null);
        this.cm.__add(__anon_17417, 0, "");
        this.cm.__add((__anon_17418).bind(__ClosureCtx_7230.Ctx(npc, this)), 0, null);
        this.cm.__add(__anon_17420, 0, "next");
        this.cm.__add(function() {
        var loop2: AnimManager = npc.spr.get_anim().play("alucardBatFly", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.4;
        }
    }, 0, null);
        this.cm.__add(function() {
        if (npc.onDirChange != null && npc.dir != 1) {
            npc.onDirChange(1);
        }
        npc.dir = 1;
    }, 0, null);
        this.cm.__add(__anon_17423, 100, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.hero, null), 0, null);
        this.cm.__add((__anon_17425).bind(__ClosureCtx_7232.Ctx(npc, basePosX)), 0, null);
        this.cm.__add((__anon_17428).bind(__ClosureCtx_7232.Ctx(npc, basePosY)), 0, null);
        this.cm.__add(() -> npc.setDepth(Const.DP_FOREGROUND), 0, null);
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(__anon_17433, 1000, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("what", null, null).onEnd(() -> this.cm.signal("next1")), 0, null);
        this.cm.__add(__anon_17436, 0, "next1");
        this.cm.__add(() -> story.counters.set("alucardInClockTowerWithoutDoor", 1), 0, null);
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.hero != null && pr.Game.ME.curLevel.viewport != null) {
            pr.Game.ME.curLevel.viewport.track(this.hero, false);
        }
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_17408(): Void {
    }

    public static function __anon_17411(): Void {
    }

    public static function __anon_17413(): Void {
    }

    public static function __anon_17415(): Void {
    }

    public static function __anon_17417(): Void {
    }

    public static function __anon_17418(npc: __ClosureCtx_7230): Void {
        var play2: AnimManager = (switch (npc) { case __ClosureCtx_7230.Ctx(__param, _): __param; }).spr.get_anim().play("alucardMorphBat", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.4;
        }
        play2.onEnd(() -> (switch (npc) { case __ClosureCtx_7230.Ctx(_, __param): __param; }).cm.signal("next"));
    }

    public static function __anon_17420(): Void {
    }

    public static function __anon_17423(): Void {
    }

    public static function __anon_17425(npc: __ClosureCtx_7232): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var var6: (Void -> Dynamic) = () -> ((switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).cx + (switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).xr) * 24.0;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = function(basePosX: Dynamic) {
        var curLevelTw: Float = cast(basePosX, Float);
        (switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).setPosPixel(curLevelTw, ((switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).cy + (switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).yr) * 24.0);
    };
        var9 = var8;
        var _tween: Tween = curLevelTw.create_(var7, var9, (switch (npc) { case __ClosureCtx_7232.Ctx(_, __param): __param; }), ((switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).cx + (switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).xr) * 24.0 + 700.0, TType.TBurnIn, 6500.0);
    }

    public static function __anon_17428(npc: __ClosureCtx_7232): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var var6: (Void -> Dynamic) = () -> ((switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).cy + (switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).yr) * 24.0;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = function(basePosY: Dynamic) {
        var curLevelTw: Float = cast(basePosY, Float);
        (switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).setPosPixel(((switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).cx + (switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).xr) * 24.0, curLevelTw);
    };
        var9 = var8;
        var _tween: Tween = curLevelTw.create_(var7, var9, (switch (npc) { case __ClosureCtx_7232.Ctx(_, __param): __param; }), ((switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).cy + (switch (npc) { case __ClosureCtx_7232.Ctx(__param, _): __param; }).yr) * 24.0 - 500.0, TType.TBurnIn, 6500.0);
    }

    public static function __anon_17433(): Void {
    }

    public static function __anon_17436(): Void {
    }
}

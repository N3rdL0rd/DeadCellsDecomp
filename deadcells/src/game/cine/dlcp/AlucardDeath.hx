// This file has been completely decompiled.
package cine.dlcp;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_7232_AlucardDeath {
    Ctx(arg0: en.inter.npc.AlucardNpc, arg1: Float);
}

enum __ClosureCtx_7240 {
    Ctx(arg0: en.inter.npc.AlucardNpc, arg1: AlucardDeath);
}

class AlucardDeath extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, npc: en.inter.npc.AlucardNpc) {
        super();
        var story: tool.StoryManager = pr.Game.ME.user.story;
        this.hero = h;
        var basePosX: Float = npc.spr.x;
        var basePosY: Float = npc.spr.y;
        this.cm.__beginNewQueue();
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_death_arena_alucard.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal, 0, null);
        this.cm.__add(() -> {
        var var24: Int;
        var hero2: en.Hero = this.hero;
        var var17: AlucardDeath = this;
        var hero3: en.Hero = this.hero;
        var var10: Float = (npc.cx + 3 * npc.dir) * 24;
        if (npc == null) {
            var24 = hero2.dir;
        } else {
            var var26: Float = hero2.cx + hero2.xr;
            var24 = ((npc.cx + npc.xr) * 24.0 < var26 * 24.0 ? -1 : 1);
        }
        var17.heroWalkUntil(hero3, var10, var24, 2.0, null);
        return;
    }, 0, null);
        this.cm.__add(__anon_17445, 0, "");
        this.cm.__add(() -> this.hero.lookAt(npc), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(npc, null), 0, null);
        this.cm.__add(() -> npc.spr.get_anim().play("alucardBatFly", null, null).loop(null), 0, null);
        this.cm.__add(() -> {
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
        return;
    }, 0, null);
        this.cm.__add((__anon_17450).bind(__ClosureCtx_7232_AlucardDeath.Ctx(npc, basePosX)), 0, null);
        this.cm.__add((__anon_17453).bind(__ClosureCtx_7232_AlucardDeath.Ctx(npc, basePosY)), 0, null);
        this.cm.__add(__anon_17456, 2000, null);
        this.cm.__add((__anon_17457).bind(__ClosureCtx_7240.Ctx(npc, this)), 0, null);
        this.cm.__add(__anon_17459, 0, "next");
        this.cm.__add((__anon_17460).bind(__ClosureCtx_7240.Ctx(npc, this)), 0, null);
        this.cm.__add(__anon_17462, 0, "next1");
        this.cm.__add((__anon_17463).bind(__ClosureCtx_7240.Ctx(npc, this)), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(2.0, 2.0, 0.1), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.landHeavy((npc.cx + npc.xr) * 24.0, (npc.cy + npc.yr) * 24.0, null, null), 0, null);
        this.cm.__add(__anon_17467, 0, "next2");
        this.cm.__add(() -> npc.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> npc.hei = 60.0, 0, null);
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_1", null), null, null, null), 0, null);
        this.cm.__add(__anon_17471, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_2", null), null, null, null), 0, null);
        this.cm.__add(__anon_17473, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_3", null), null, null, null), 0, null);
        this.cm.__add(__anon_17475, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_4", null), null, null, null), 0, null);
        this.cm.__add(__anon_17477, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_5", null), null, null, null), 0, null);
        this.cm.__add(__anon_17479, 0, "");
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.hero, null), 0, null);
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> npc.onEndCine(), 0, null);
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

    public static function __anon_17445(): Void {
    }

    public static function __anon_17450(npc: __ClosureCtx_7232_AlucardDeath): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var var6: (Void -> Dynamic) = () -> (switch (npc) { case __ClosureCtx_7232_AlucardDeath.Ctx(__param, _): __param; }).spr.x;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = function(basePosX: Dynamic) {
        var spr2: HSprite = (switch (npc) { case __ClosureCtx_7232_AlucardDeath.Ctx(__param, _): __param; }).spr;
        spr2.posChanged = true;
        spr2.x = cast(basePosX, Float);
    };
        var9 = var8;
        var _tween: Tween = curLevelTw.create_(var7, var9, (switch (npc) { case __ClosureCtx_7232_AlucardDeath.Ctx(_, __param): __param; }), ((switch (npc) { case __ClosureCtx_7232_AlucardDeath.Ctx(__param, _): __param; }).cx + (switch (npc) { case __ClosureCtx_7232_AlucardDeath.Ctx(__param, _): __param; }).xr) * 24.0, TType.TBurnIn, cast 2000);
    }

    public static function __anon_17453(npc: __ClosureCtx_7232_AlucardDeath): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var var6: (Void -> Dynamic) = () -> (switch (npc) { case __ClosureCtx_7232_AlucardDeath.Ctx(__param, _): __param; }).spr.y;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = function(basePosY: Dynamic) {
        var spr2: HSprite = (switch (npc) { case __ClosureCtx_7232_AlucardDeath.Ctx(__param, _): __param; }).spr;
        spr2.posChanged = true;
        spr2.y = cast(basePosY, Float);
    };
        var9 = var8;
        var _tween: Tween = curLevelTw.create_(var7, var9, (switch (npc) { case __ClosureCtx_7232_AlucardDeath.Ctx(_, __param): __param; }), ((switch (npc) { case __ClosureCtx_7232_AlucardDeath.Ctx(__param, _): __param; }).cy + (switch (npc) { case __ClosureCtx_7232_AlucardDeath.Ctx(__param, _): __param; }).yr) * 24.0, TType.TBurnIn, cast 2000);
    }

    public static function __anon_17456(): Void {
    }

    public static function __anon_17457(npc: __ClosureCtx_7240): Void {
        var reverse2: AnimManager = (switch (npc) { case __ClosureCtx_7240.Ctx(__param, _): __param; }).spr.get_anim().play("alucardMorphBat", null, null).reverse();
        if (!reverse2.destroyed && reverse2.stack.length > 0) {
            reverse2.stack[reverse2.stack.length - 1].speed = 0.4;
        }
        reverse2.onEnd(() -> (switch (npc) { case __ClosureCtx_7240.Ctx(_, __param): __param; }).cm.signal("next"));
    }

    public static function __anon_17459(): Void {
    }

    public static function __anon_17460(npc: __ClosureCtx_7240): Void {
        var play2: AnimManager = (switch (npc) { case __ClosureCtx_7240.Ctx(__param, _): __param; }).spr.get_anim().play("alucardCoffinTPStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.4;
        }
        play2.onEnd(() -> (switch (npc) { case __ClosureCtx_7240.Ctx(_, __param): __param; }).cm.signal("next1"));
    }

    public static function __anon_17462(): Void {
    }

    public static function __anon_17463(npc: __ClosureCtx_7240): Void {
        var play2: AnimManager = (switch (npc) { case __ClosureCtx_7240.Ctx(__param, _): __param; }).spr.get_anim().play("alucardCoffinTP", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.4;
        }
        play2.onEnd(() -> (switch (npc) { case __ClosureCtx_7240.Ctx(_, __param): __param; }).cm.signal("next2"));
    }

    public static function __anon_17467(): Void {
    }

    public static function __anon_17471(): Void {
    }

    public static function __anon_17473(): Void {
    }

    public static function __anon_17475(): Void {
    }

    public static function __anon_17477(): Void {
    }

    public static function __anon_17479(): Void {
    }
}

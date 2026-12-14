// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.__ClosureCtx_5920;
import tool.Cooldown.__ClosureCtx_5924;
class BossCellFound extends GameCinematic {
    public function new(hero: en.Hero, c: en.loot.BossCell, onComplete: ((Bool) -> Void)) {
        super();
        c.disableAllPhysics();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntilEntity(hero, c, cast 48, 2.0, null), 0, null);
        this.cm.__add(__anon_10134, 0, "walk");
        this.cm.__add(() -> Audio.ME.playJingle((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_bosscells.wav", hxd.res.Sound) : hxd.res.Sound), 4.0, 1.0, 4.0), 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("what", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        play2.stopOnLastFrame();
    }, 0, null);
        this.cm.__add(__anon_10137, 200, null);
        this.cm.__add(() -> c.hasGravity = false, 0, null);
        this.cm.__add((__anon_10139).bind(__ClosureCtx_5924.Ctx(c, this)), 0, null);
        this.cm.__add((__anon_10142).bind(__ClosureCtx_5920.Ctx(hero, c, this)), 0, null);
        this.cm.__add((__anon_10146).bind(__ClosureCtx_5920.Ctx(hero, c, this)), 0, null);
        this.cm.__add(() -> c.c.hasShineFx = false, 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var cCd: tool.Cooldown = c.cd;
        var var18: Float = Math.ffloor(99999.0 * c.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cCd.fastCheck.get(413138944);
        if (get2 == null || var18 >= get2.frames || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    cCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var18);
                    cCd.fastCheck.set(413138944, cdInst);
                    cCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(__anon_10151, 0, "");
        this.cm.__add(__anon_10152, 300, null);
        this.cm.__add((__anon_10153).bind(__ClosureCtx_5920.Ctx(hero, c, this)), 0, null);
        this.cm.__add(__anon_10157, 0, "");
        this.cm.__add(() -> hero.spr.get_anim().unsuspend(), 0, null);
        this.cm.__add(function() {
        var cCd: tool.Cooldown = c.cd;
        var get2: tool.Cooldown.CdInst = cCd.fastCheck.get(413138944);
        if (get2 != null) {
            cCd.cdList.remove(get2);
            get2.frames = 0.0;
            cCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.majorItemCharge((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, 13708850, 0.9), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("carryItem", null, null).stopOnLastFrame(), 0, null);
        this.cm.__add((__anon_10162).bind(__ClosureCtx_5920.Ctx(hero, c, this)), 0, null);
        this.cm.__add((__anon_10165).bind(__ClosureCtx_5920.Ctx(hero, c, this)), 0, null);
        this.cm.__add(__anon_10168, 600, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.majorItemShine((c.cx + c.xr) * 24.0, (c.cy + c.yr) * 24.0 - c.hei * 0.5, 16397829), 0, null);
        this.cm.__add(__anon_10170, 1000, null);
        this.cm.__add(() -> hero.spr.get_anim().play("secretPortal", null, null), 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var cCd: tool.Cooldown = c.cd;
        var var18: Float = Math.ffloor(99999.0 * c.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cCd.fastCheck.get(413138944);
        if (get2 == null || var18 >= get2.frames || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    cCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var18);
                    cCd.fastCheck.set(413138944, cdInst);
                    cCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(__anon_10173, 750, null);
        this.cm.__add(() -> hero.spr.get_anim().suspend(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0), 0, null);
        this.cm.__add(__anon_10176, 100, null);
        this.cm.__add(__anon_10177, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.majorItemPick((c.cx + c.xr) * 24.0, (c.cy + c.yr) * 24.0 - c.hei * 0.5, 15876629), 0, null);
        this.cm.__add(() -> c.visible = false, 0, null);
        this.cm.__add(__anon_10180, 200, null);
        this.cm.__add(() -> hero.setHeadMode(tool.HeadMode.Electric(16087306, 10814725), 1.2, null), 0, null);
        this.cm.__add(__anon_10182, 1400, null);
        this.cm.__add(() -> hero.applyItemPickEffect(c, c.item), 0, null);
        if (onComplete != null) {
            this.cm.__add(() -> onComplete(true), 0, null);
        }
        this.cm.__add(() -> hero.spr.get_anim().unsuspend(), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(__anon_10187, 400, null);
        this.cm.__add(__anon_10188, 200, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_10134(): Void {
    }

    public static function __anon_10137(): Void {
    }

    public static function __anon_10139(c: __ClosureCtx_5924): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (c) { case __ClosureCtx_5924.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> ((switch (c) { case __ClosureCtx_5924.Ctx(__param, _): __param; }).sprScaleX + (switch (c) { case __ClosureCtx_5924.Ctx(__param, _): __param; }).sprScaleY) * 0.5;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (c) { case __ClosureCtx_5924.Ctx(__param, _): __param; }).sprScaleX = (switch (c) { case __ClosureCtx_5924.Ctx(__param, _): __param; }).sprScaleY = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.75, null, cast 3000);
    }

    public static function __anon_10142(hero: __ClosureCtx_5920): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_5920.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> ((switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).xr) * 24.0;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(c: Dynamic) {
        var tw2: Float = cast(c, Float);
        (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cx = Std.int(tw2 / 24.0);
        (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).xr = (tw2 - (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cx * 24) / 24.0;
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).dir * 35, null, 1200.0);
        _tween.end((__anon_10145).bind((switch (hero) { case __ClosureCtx_5920.Ctx(_, _, __param): __param; }).cm.signal));
    }

    public static function __anon_10145(f: ((String) -> Void)): Void {
        var var3: String;
        if (null == null) {
            var3 = null;
        } else {
            var3 = Std.string(null);
        }
        f(var3);
    }

    public static function __anon_10146(hero: __ClosureCtx_5920): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_5920.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> ((switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cy + (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).yr) * 24.0;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(c: Dynamic) {
        var tw2: Float = cast(c, Float);
        (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cy = Std.int(tw2 / 24.0);
        (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).yr = (tw2 - (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cy * 24) / 24.0;
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).cy + (switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).yr) * 24.0 - (switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).hei * 0.5, null, 800.0);
    }

    public static function __anon_10151(): Void {
    }

    public static function __anon_10152(): Void {
    }

    public static function __anon_10153(hero: __ClosureCtx_5920): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_5920.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> ((switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).xr) * 24.0;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(c: Dynamic) {
        var tw2: Float = cast(c, Float);
        (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cx = Std.int(tw2 / 24.0);
        (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).xr = (tw2 - (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cx * 24) / 24.0;
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).dir * 20, TType.TEaseOut, 200.0);
        _tween.end((__anon_10156).bind((switch (hero) { case __ClosureCtx_5920.Ctx(_, _, __param): __param; }).cm.signal));
    }

    public static function __anon_10156(f: ((String) -> Void)): Void {
        var var3: String;
        if (null == null) {
            var3 = null;
        } else {
            var3 = Std.string(null);
        }
        f(var3);
    }

    public static function __anon_10157(): Void {
    }

    public static function __anon_10162(hero: __ClosureCtx_5920): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_5920.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> ((switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).xr) * 24.0;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(c: Dynamic) {
        var tw2: Float = cast(c, Float);
        (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cx = Std.int(tw2 / 24.0);
        (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).xr = (tw2 - (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cx * 24) / 24.0;
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, ((switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).dir * 20, ((switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).xr) * 24.0, null, 300.0);
    }

    public static function __anon_10165(hero: __ClosureCtx_5920): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_5920.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> ((switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cy + (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).yr) * 24.0;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(c: Dynamic) {
        var tw2: Float = cast(c, Float);
        (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cy = Std.int(tw2 / 24.0);
        (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).yr = (tw2 - (switch (hero) { case __ClosureCtx_5920.Ctx(_, __param, _): __param; }).cy * 24) / 24.0;
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, (switch (hero) { case __ClosureCtx_5920.Ctx(__param, _, _): __param; }).get_headY() - 20.0, null, 450.0);
    }

    public static function __anon_10168(): Void {
    }

    public static function __anon_10170(): Void {
    }

    public static function __anon_10173(): Void {
    }

    public static function __anon_10176(): Void {
    }

    public static function __anon_10177(): Void {
        var var1: Null<Float> = 0.35;
        var var3: Null<Float> = 0.8;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16024595, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_10180(): Void {
    }

    public static function __anon_10182(): Void {
    }

    public static function __anon_10187(): Void {
    }

    public static function __anon_10188(): Void {
    }
}

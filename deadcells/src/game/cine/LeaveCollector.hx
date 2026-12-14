// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.misc.Tweenie;

enum __ClosureCtx_6706 {
    Ctx(arg0: en.Hero, arg1: en.inter.npc.Collector, arg2: LeaveCollector);
}

class LeaveCollector extends GameCinematic {
    public var hero: en.Hero;
    public var coll: en.inter.npc.Collector;

    public function new(hero: en.Hero, coll: en.inter.npc.Collector) {
        super();
        this.hero = hero;
        this.coll = coll;
        HUD.ME.hide(null);
        this.cm.__beginNewQueue();
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add((__anon_14418).bind(__ClosureCtx_6706.Ctx(hero, coll, this)), 0, null);
        this.cm.__add(__anon_14420, 0, "walk");
        this.cm.__add(() -> hero.lookAt(coll), 0, null);
        this.cm.__add(() -> coll.lookAt(hero), 0, null);
        this.cm.__add(__anon_14423, 200, null);
        this.cm.__add(() -> this.onResize(), 0, null);
        this.cm.__add(() -> coll.say(Lang.t.get("Tout ce que tu achètes chez moi est PERMANENT. Même la mort ne saurait t'en priver.", null), null, null, null), 0, null);
        this.cm.__add(__anon_14426, 0, "");
        this.cm.__add(() -> coll.say(Lang.t.get("Autant dire que tu as tout intérêt à me ramener d'autres cellules si tu veux plus de puissance.", null), null, null, null), 0, null);
        this.cm.__add(__anon_14428, 0, "");
        this.cm.__add(() -> coll.say(Lang.t.get("Bon. Et maintenant, prisonnier...", null), null, null, null), 0, null);
        this.cm.__add(__anon_14430, 0, "");
        this.cm.__add(() -> coll.say(Lang.t.get("HORS DE MA VUE ! Ta présence m'ennuie.", null), 9051678, null, null), 0, null);
        this.cm.__add(__anon_14432, 0, "");
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, null), 0, null);
        this.cm.__add(__anon_14434, 0, null);
        this.cm.__add(() -> pr.Game.ME.user.story.incNpcProgress(NpcId.Collector), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        this.onSkip = () -> {
        var var11: (Void -> Float);
        var var13: ((Float) -> Void);
        pr.Game.ME.curLevel.viewport.track(hero, null);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var10: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var10 == null) {
            var11 = null;
        } else {
            var11 = (__anon_6276).bind(var10);
        }
        var var12: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        if (var12 == null) {
            var13 = null;
        } else {
            var13 = (__anon_6278).bind(var12, _);
        }
        tw2.create_(var11, var13, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        coll.closeSay();
        pr.Game.ME.user.story.incNpcProgress(NpcId.Collector);
        this.destroyed = true;
        return;
    };
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_14418(hero: __ClosureCtx_6706): Void {
        (switch (hero) { case __ClosureCtx_6706.Ctx(_, _, __param): __param; }).heroWalkUntil((switch (hero) { case __ClosureCtx_6706.Ctx(__param, _, _): __param; }), ((switch (hero) { case __ClosureCtx_6706.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6706.Ctx(_, __param, _): __param; }).xr) * 24.0 - 48.0, 1, () -> (switch (hero) { case __ClosureCtx_6706.Ctx(_, _, __param): __param; }).cm.signal("walk"));
    }

    public static function __anon_14420(): Void {
    }

    public static function __anon_14423(): Void {
    }

    public static function __anon_14426(): Void {
    }

    public static function __anon_14428(): Void {
    }

    public static function __anon_14430(): Void {
    }

    public static function __anon_14432(): Void {
    }

    public static function __anon_14434(): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var7: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
    }
}

// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.misc.Tweenie;

enum __ClosureCtx_6772 {
    Ctx(arg0: en.Hero, arg1: en.inter.npc.CollectorIntern, arg2: MeetCollectorIntern);
}

class MeetCollectorIntern extends GameCinematic {
    public var hero: en.Hero;
    public var intern: en.inter.npc.CollectorIntern;

    public function new(hero: en.Hero, intern: en.inter.npc.CollectorIntern) {
        super();
        this.hero = hero;
        this.intern = intern;
        HUD.ME.hide(null);
        this.onSkip = this.onComplete;
        this.disableShowHUD = true;
        this.cm.__beginNewQueue();
        this.cm.__add((__anon_14806).bind(__ClosureCtx_6772.Ctx(hero, intern, this)), 0, null);
        this.cm.__add(() -> intern.lookAt(hero), 0, null);
        this.cm.__add(() -> intern.headFlip = false, 0, null);
        this.cm.__add(__anon_14810, 0, "walk");
        this.cm.__add(__anon_14811, 500, null);
        this.cm.__add(() -> this.onResize(), 0, null);
        this.cm.__add(() -> intern.say(Lang.t.get("Hello There! I was waiting for you.", null), null, null, null), 0, null);
        this.cm.__add(__anon_14814, 0, "");
        this.cm.__add(() -> intern.say(Lang.t.get("Someone keep leaving weird books all around the Island.", null), null, null, null), 0, null);
        this.cm.__add(__anon_14816, 0, "");
        this.cm.__add(() -> intern.say(Lang.t.get("I want to try some of the...uh... stuff written there.", null), null, null, null), 0, null);
        this.cm.__add(__anon_14818, 0, "");
        this.cm.__add(() -> intern.say(Lang.t.get("But I need cells, the sort you're carrying, for the experiments.", null), null, null, null), 0, null);
        this.cm.__add(__anon_14820, 0, "");
        this.cm.__add(() -> intern.say(Lang.t.get("Bring me some, and I will help you in exchange, would ya darling?", null), 5125663, null, null), 0, null);
        this.cm.__add(__anon_14822, 0, "");
        this.cm.__add(() -> this.onComplete(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public function onComplete(): Void {
        var var12: (Void -> Float);
        var var14: ((Float) -> Void);
        this.bars = 0.0;
        super.closeAllSays();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var11: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var11 == null) {
            var12 = null;
        } else {
            var12 = () -> cast(var11(), Float);
        }
        var var13: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        var14 = var13;
        tw2.create_(var12, var14, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        pr.Game.ME.user.story.incNpcProgress(NpcId.CollectorIntern);
        this.intern.openPanel();
    }

    public static function __anon_14806(hero: __ClosureCtx_6772): Void {
        (switch (hero) { case __ClosureCtx_6772.Ctx(_, _, __param): __param; }).heroWalkUntil((switch (hero) { case __ClosureCtx_6772.Ctx(__param, _, _): __param; }), ((switch (hero) { case __ClosureCtx_6772.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6772.Ctx(_, __param, _): __param; }).xr) * 24.0 - 48.0, 1, () -> (switch (hero) { case __ClosureCtx_6772.Ctx(_, _, __param): __param; }).cm.signal("walk"));
    }

    public static function __anon_14810(): Void {
    }

    public static function __anon_14811(): Void {
    }

    public static function __anon_14814(): Void {
    }

    public static function __anon_14816(): Void {
    }

    public static function __anon_14818(): Void {
    }

    public static function __anon_14820(): Void {
    }

    public static function __anon_14822(): Void {
    }
}

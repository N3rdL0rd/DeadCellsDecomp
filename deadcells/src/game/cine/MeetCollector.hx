// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.misc.Tweenie;
import ui.CollectorPanel;

enum __ClosureCtx_6767 {
    Ctx(arg0: en.Hero, arg1: en.inter.npc.Collector, arg2: MeetCollector);
}

class MeetCollector extends GameCinematic {
    public var hero: en.Hero;
    public var coll: en.inter.npc.Collector;

    public function new(hero: en.Hero, coll: en.inter.npc.Collector) {
        super();
        this.hero = hero;
        this.coll = coll;
        HUD.ME.hide(null);
        this.onSkip = this.onComplete;
        this.disableShowHUD = true;
        this.cm.__beginNewQueue();
        this.cm.__add((__anon_14719).bind(__ClosureCtx_6767.Ctx(hero, coll, this)), 0, null);
        this.cm.__add(() -> coll.lookAt(hero), 0, null);
        this.cm.__add(__anon_14722, 0, "walk");
        this.cm.__add(__anon_14723, 500, null);
        this.cm.__add(() -> this.onResize(), 0, null);
        this.cm.__add(() -> coll.say(Lang.t.get("Regardez qui voilà...", null), null, null, null), 0, null);
        this.cm.__add(__anon_14726, 0, "");
        this.cm.__add(() -> coll.say(Lang.t.get("On m'appelle le Collecteur. Je suis ce qui se rapproche le plus d'un type fréquentable ici-bas.", null), null, null, null), 0, null);
        this.cm.__add(__anon_14728, 0, "");
        this.cm.__add(() -> coll.say(Lang.t.get("En échange des CELLULES trouvées sur tes ennemis, je peux t'obtenir quelques petites choses utiles...", null), null, null, null), 0, null);
        this.cm.__add(__anon_14730, 0, "");
        this.cm.__add(() -> coll.say(Lang.t.get("Et si tu trouves des SCHEMAS, je te donnerai accès à des objets plus... expérimentaux, dirons-nous.", null), 5125663, null, null), 0, null);
        this.cm.__add(__anon_14732, 0, "");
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
        pr.Game.ME.user.story.incNpcProgress(NpcId.Collector);
        new CollectorPanel(this.coll);
    }

    public static function __anon_14719(hero: __ClosureCtx_6767): Void {
        (switch (hero) { case __ClosureCtx_6767.Ctx(_, _, __param): __param; }).heroWalkUntil((switch (hero) { case __ClosureCtx_6767.Ctx(__param, _, _): __param; }), ((switch (hero) { case __ClosureCtx_6767.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6767.Ctx(_, __param, _): __param; }).xr) * 24.0 - 48.0, 1, () -> (switch (hero) { case __ClosureCtx_6767.Ctx(_, _, __param): __param; }).cm.signal("walk"));
    }

    public static function __anon_14722(): Void {
    }

    public static function __anon_14723(): Void {
    }

    public static function __anon_14726(): Void {
    }

    public static function __anon_14728(): Void {
    }

    public static function __anon_14730(): Void {
    }

    public static function __anon_14732(): Void {
    }
}

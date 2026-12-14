// This file has been completely decompiled.
package cine;

import level.LevelMap;
import libs.Process;
import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_6988 {
    Ctx(arg0: en.Homunculus, arg1: en.inter.DeadCultist, arg2: TakeControlCultist);
}

class TakeControlCultist extends GameCinematic {
    public var hero: en.Hero;
    public var blackScreen: h2d.Bitmap;

    public function new(hero: en.Hero, hom: en.Homunculus, deadCultist: en.inter.DeadCultist, onEnd: (Void -> Void)) {
        var var37: Int;
        var var44: Int;
        super();
        this.hero = hero;
        var level_: pr.Level = hero._level;
        this.blackScreen = new h2d.Bitmap(h2d.Tile.fromColor(0, 1, 1, cast 1, null), null);
        var blackScreen2: h2d.Bitmap = this.blackScreen;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var37 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var37 = hxd.Window.getInstance().get_width();
        }
        blackScreen2.posChanged = true;
        blackScreen2.scaleX = var37;
        var blackScreen3: h2d.Bitmap = this.blackScreen;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var44 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var44 = hxd.Window.getInstance().get_height();
        }
        blackScreen3.posChanged = true;
        blackScreen3.scaleY = var44;
        this.blackScreen.alpha = 0.0;
        Main.ME.root.addChildAt(this.blackScreen, Const.ROOT_DP_CINE_BARS);
        var doSwap: (Void -> Void) = () -> {
        var map4: LevelMap;
        var var74: Int;
        var pCy2: Int;
        var map5: LevelMap;
        var var99: Int;
        var pCy3: Int;
        var var116: { var cx: Int; var cy: Int; };
        deadCultist.visible = false;
        var p: { var cx: Int; var cy: Int; } = { cx: deadCultist.cx, cy: deadCultist.cy };
        var map2: LevelMap = level_.map;
        var pCx: Int = p.cx;
        var pCy: Int = p.cy;
        if (pCx < 0 || pCx >= map2.wid || pCy < 0 || pCy >= map2.hei || map2.collisions[pCx + pCy * map2.wid] & 1 != 0) {
            var map3: LevelMap = level_.map;
            var pCx2: Int = p.cx;
            var var51: Int = p.cy - 1;
            if (!(pCx2 < 0 || pCx2 >= map3.wid || var51 < 0 || var51 >= map3.hei || map3.collisions[pCx2 + var51 * map3.wid] & 1 != 0)) {
                p = { cx: p.cx, cy: p.cy - 1 };
            } else {
                map4 = level_.map;
                var74 = p.cx - 1;
                pCy2 = p.cy;
                if (!(var74 < 0 || var74 >= map4.wid || pCy2 < 0 || pCy2 >= map4.hei || map4.collisions[var74 + pCy2 * map4.wid] & 1 != 0)) {
                    p = { cx: p.cx - 1, cy: p.cy };
                } else {
                    map5 = level_.map;
                    var99 = p.cx + 1;
                    pCy3 = p.cy;
                    if (!(var99 < 0 || var99 >= map5.wid || pCy3 < 0 || pCy3 >= map5.hei || map5.collisions[var99 + pCy3 * map5.wid] & 1 != 0)) {
                        var116 = { cx: p.cx + 1, cy: p.cy };
                    } else {
                        var116 = { cx: hero.lastStablePt.cx, cy: hero.lastStablePt.cy };
                    }
                    p = var116;
                }
            }
        }
        hero.setPosCase(p.cx, p.cy, null, null);
        var var131: Int = (deadCultist.dir >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != var131) {
            hero.onDirChange(var131);
        }
        hero.dir = var131;
        hero.applySkin("Cultist");
        hom.destroy();
        hero.visible = true;
        deadCultist.destroy();
        return;
    };
        var body: en.UsableBody = hom.detachFromHero();
        body.set_targetable(false);
        this.cm.__beginNewQueue();
        this.cm.__add((__anon_16228).bind(__ClosureCtx_6988.Ctx(hom, deadCultist, this)), 0, null);
        this.cm.__add(__anon_16230, 0, "move");
        this.cm.__add(() -> hom.cancelVelocities(), 0, null);
        this.cm.__add(() -> hom.disableAllPhysics(), 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.blackScreen.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.blackScreen.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 1.0, TType.TEaseIn, 500.0);
        _tween.end(() -> this.cm.signal("fadeToBlack"));
    }, 0, null);
        this.cm.__add(() -> level_.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/intro_slime_penetration.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null), 0, null);
        this.cm.__add(__anon_16238, 0, "fadeToBlack");
        this.cm.__add(() -> doSwap(), 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.blackScreen.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.blackScreen.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 1, 0.0, TType.TEaseIn, 500.0);
    }, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("rebirth", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.2;
        }
    }, 0, null);
        this.cm.__add(__anon_16244, 1500, null);
        this.cm.__add(() -> hero.spr.get_anim().play("lookAtHimself", null, null), 0, null);
        this.cm.__add(__anon_16246, 2000, null);
        this.cm.__add(() -> pr.Game.ME.user.itemMeta.revealItem("Cultist", true), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("yes", null, null), 0, null);
        this.cm.__add(() -> hero.say(Lang.t.get("\"Jolie robe !\"", null), null, null, null), 0, null);
        this.cm.__add(__anon_16250, 1000, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
        if (this.blackScreen != null) {
            var blackScreen2: h2d.Bitmap = this.blackScreen;
            if (blackScreen2 != null && blackScreen2.parent != null) {
                blackScreen2.parent.removeChild(blackScreen2);
            }
        }
    }

    public static function __anon_16228(hom: __ClosureCtx_6988): Void {
        (switch (hom) { case __ClosureCtx_6988.Ctx(_, _, __param): __param; }).walkUntil((switch (hom) { case __ClosureCtx_6988.Ctx(__param, _, _): __param; }), ((switch (hom) { case __ClosureCtx_6988.Ctx(_, __param, _): __param; }).cx + (switch (hom) { case __ClosureCtx_6988.Ctx(_, __param, _): __param; }).xr) * 24.0 + (switch (hom) { case __ClosureCtx_6988.Ctx(_, __param, _): __param; }).dir * 25, -(switch (hom) { case __ClosureCtx_6988.Ctx(_, __param, _): __param; }).dir, 0.21, false, () -> (switch (hom) { case __ClosureCtx_6988.Ctx(_, _, __param): __param; }).cm.signal("move"));
    }

    public static function __anon_16230(): Void {
    }

    public static function __anon_16238(): Void {
    }

    public static function __anon_16244(): Void {
    }

    public static function __anon_16246(): Void {
    }

    public static function __anon_16250(): Void {
    }
}

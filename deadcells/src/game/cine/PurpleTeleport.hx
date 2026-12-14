// This file has been completely decompiled.
package cine;

import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.TopFx;

enum __ClosureCtx_6825 {
    Ctx(arg0: en.Hero, arg1: PurpleTeleport);
}

class PurpleTeleport extends GameCinematic {
    public var mask: h2d.Bitmap;
    public var container: TopFx;

    public function new(hero: en.Hero, from: Entity, onComplete: (Void -> Void)) {
        super();
        hero = pr.Game.ME.hero;
        var totalTime: Float = 4.1;
        this.container = new TopFx(null);
        hero._level.scroller.addChildAt(this.container, Const.DP_FOREGROUND_FX);
        this.mask = new h2d.Bitmap(h2d.Tile.fromColor(16777215, 1, 1, null, null), this.container);
        var maskTile: h2d.Tile = this.mask.tile;
        maskTile.dx = -Std.int(0.5 * maskTile.width);
        maskTile.dy = -Std.int(0.5 * maskTile.height);
        this.mask.alpha = 0.0;
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntil(hero, (from.cx + from.xr) * 24.0, hero.dir, 2.0, null), 0, null);
        this.cm.__add(__anon_15113, 0, "");
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/reverse_room_use_1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("teleport", null, null).stopOnLastFrame(), 0, null);
        this.cm.__add(() -> hero.setAffectS(4, totalTime, 0.0, null), 0, null);
        this.cm.__add(() -> hero.disableRepellingForS(totalTime, true), 0, null);
        this.cm.__add(() -> hero.lockControlsS(totalTime), 0, null);
        this.cm.__add(() -> hero.cancelVelocities(), 0, null);
        this.cm.__add(__anon_15120, 1000, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.purpleTeleportLightBeam((hero.cx + hero.xr) * 24.0, 16777215, 60, 0.3, cast 1, 0.3), 0, null);
        this.cm.__add(__anon_15122, 300, null);
        this.cm.__add(() -> hero.spr.blendMode = h2d.BlendMode.Add, 0, null);
        this.cm.__add((__anon_15124).bind(__ClosureCtx_6825.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_15127, 1300, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 1.0, null, cast 1000);
    }, 0, null);
        this.cm.__add(__anon_15131, 1500, null);
        this.cm.__add(() -> onComplete(), 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var mask2: h2d.Bitmap = this.mask;
        if (mask2 != null && mask2.parent != null) {
            mask2.parent.removeChild(mask2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var mask2: h2d.Bitmap = this.mask;
        mask2.posChanged = true;
        mask2.scaleX = pr.Game.ME.curLevel.viewport.wid + 10;
        var mask3: h2d.Bitmap = this.mask;
        mask3.posChanged = true;
        mask3.scaleY = pr.Game.ME.curLevel.viewport.hei + 10;
        var mask4: h2d.Bitmap = this.mask;
        mask4.posChanged = true;
        mask4.x = pr.Game.ME.curLevel.viewport.x - this.mask.scaleX * 0.5;
        var mask5: h2d.Bitmap = this.mask;
        mask5.posChanged = true;
        mask5.y = pr.Game.ME.curLevel.viewport.y - this.mask.scaleY * 0.5;
    }

    public static function __anon_15113(): Void {
    }

    public static function __anon_15120(): Void {
    }

    public static function __anon_15122(): Void {
    }

    public static function __anon_15124(hero: __ClosureCtx_6825): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_6825.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_6825.Ctx(__param, _): __param; }).sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_6825.Ctx(__param, _): __param; }).set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.0, null, 1000.0);
    }

    public static function __anon_15127(): Void {
    }

    public static function __anon_15131(): Void {
    }
}

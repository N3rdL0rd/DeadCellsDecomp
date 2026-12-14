// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import tool.Cooldown.__ClosureCtx_6270;
import tool.Cooldown.__ClosureCtx_6690;
class IntroduceAmazonTactic extends GameCinematic {
    public var servante: en.mob.AmazonTactic;
    public var hero: en.Hero;

    public function new(_hero: en.Hero) {
        var var56: Int;
        var var69: Int;
        super();
        var game: pr.Game = pr.Game.ME;
        this.hero = _hero;
        this.servante = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 52880) : Array<Dynamic>)[0];
        var langT: GetText = Lang.t;
        var servante2: en.mob.AmazonTactic = this.servante;
        if (servante2._infos == null) {
            servante2._infos = Data.mob.byId.get(servante2.type);
        }
        var name: String = langT.get(servante2._infos.name, null);
        var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
        game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var56 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var56 = hxd.Window.getInstance().get_width();
        }
        var var63: Int = Std.int(var56 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        nameBossTxt.posChanged = true;
        nameBossTxt.x = var63;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var69 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var69 = hxd.Window.getInstance().get_height();
        }
        nameBossTxt.posChanged = true;
        nameBossTxt.y = var69 * 0.18;
        nameBossTxt.alpha = 0.0;
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        if (this.servante != null && this.servante.didIntroduce == false) {
            this.servante.didIntroduce = true;
            this.cm.__beginNewQueue();
            this.cm.__add(() -> this.servante.setAffectS(27, 99999.0, 0.0, null), 0, null);
            this.cm.__add(() -> this.servante.setAffectS(25, 99999.0, 0.0, null), 0, null);
            this.cm.__add(() -> this.servante.setAffectS(5, 99999.0, 0.0, null), 0, null);
            this.cm.__add(() -> this.servante.manager.inFightAmazon = 0, 0, null);
            this.cm.__add(() -> HUD.ME.hide(null), 0, null);
            this.cm.__add(() -> this.servante.spr.get_anim().play("wait", null, null).loop(null), 0, null);
            this.cm.__add(__anon_14334, 500, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.servante, false), 0, null);
            this.cm.__add(function() {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var viewport2: Viewport = this.servante._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var7: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (__anon_14338).bind(viewport2, _);
        var10 = var9;
        tw2.create_(var8, var10, null, 1.3, null, 300.0).update(viewport2.updateSizes);
    }, 0, null);
            this.cm.__add((__anon_14339).bind(__ClosureCtx_6690.Ctx(nameBossTxt, this)), 0, null);
            this.cm.__add(__anon_14342, 2000, null);
            this.cm.__add(() -> this.servante.spr.get_anim().play("introduction", null, null), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.servante), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.servante, false), 0, null);
            this.cm.__add(() -> this.servante.lookAt(this.hero), 0, null);
            this.cm.__add(() -> this.servante.scream(), 0, null);
            this.cm.__add(__anon_14348, 1500, null);
            this.cm.__add(() -> this.hero.lookAt(this.servante), 0, null);
            this.cm.__add((__anon_14350).bind(__ClosureCtx_6270.Ctx(game, nameBossTxt)), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.hero, false), 0, null);
            this.cm.__add(() -> HUD.ME.show(null), 0, null);
            this.cm.__add(() -> this.servante.setNemesisTarget(this.hero), 0, null);
            this.cm.__add(() -> this.servante.unlockAi(), 0, null);
            this.cm.__add(() -> this.servante.removeAllAffects(27), 0, null);
            this.cm.__add(() -> this.servante.removeAllAffects(25), 0, null);
            this.cm.__add(() -> this.servante.removeAllAffects(5), 0, null);
            this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var servanteCd: tool.Cooldown = this.servante.cd;
        var var20: Float = Math.ffloor(2.0 * this.servante.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = servanteCd.fastCheck.get(1040187392);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    servanteCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    servanteCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1040187392, var20);
                    servanteCd.fastCheck.set(1040187392, cdInst);
                    servanteCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
            this.cm.__add(function() {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var viewport2: Viewport = this.hero._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var7: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (__anon_14363).bind(viewport2, _);
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
            this.cm.__add(() -> this.hero.hasGravity = true, 0, null);
            this.cm.__add(() -> this.destroyed = true, 0, null);
        } else {
            this.destroyed = true;
        }
    }

    public static function __anon_14334(): Void {
    }

    public static function __anon_14338(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_14339(nameBossTxt: __ClosureCtx_6690): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (nameBossTxt) { case __ClosureCtx_6690.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (nameBossTxt) { case __ClosureCtx_6690.Ctx(__param, _): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (nameBossTxt) { case __ClosureCtx_6690.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    }

    public static function __anon_14342(): Void {
    }

    public static function __anon_14348(): Void {
    }

    public static function __anon_14350(game: __ClosureCtx_6270): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (game) { case __ClosureCtx_6270.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (game) { case __ClosureCtx_6270.Ctx(_, __param): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (nameBossTxt) -> (switch (game) { case __ClosureCtx_6270.Ctx(_, __param): __param; }).alpha = cast(nameBossTxt, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 600.0);
        _tween.end((switch (game) { case __ClosureCtx_6270.Ctx(_, __param): __param; }).remove);
    }

    public static function __anon_14363(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }
}

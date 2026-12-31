// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import tool.Cooldown.__ClosureCtx_6680;

class IntroduceAmazonBrutal extends GameCinematic {
    public var servante: en.mob.AmazonBrutal;
    public var hero: en.Hero;

    public function new(_hero: en.Hero) {
        super();
        this.hero = _hero;
        this.servante = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 38651) : Array<en.mob.AmazonBrutal>)[0];
        var langT: GetText = Lang.t;
        var servante: en.mob.AmazonBrutal = this.servante;
        if (servante._infos == null) {
            servante._infos = Data.mob.byId.get(servante.type);
        }
        var name: String = langT.get(servante._infos.name, null);
        var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
        pr.Game.ME.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x: Int = Std.int(customStageWidth - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        nameBossTxt.x = x;
        var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        nameBossTxt.y = customStageHeight * 0.18;
        nameBossTxt.alpha = 0.0;
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        if (this.servante != null && this.servante.didIntroduce == false) {
            this.servante.didIntroduce = true;
            this.cm.__beginNewQueue();
            this.cm.__add(function(): Void {
        this.servante.setAffectS(27, 99999.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.setAffectS(25, 99999.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.setAffectS(5, 99999.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.manager.inFightAmazon = 0;
    }, 0, null);
            this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.spr.get_anim().play("sit", null, null).loop(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.servante, false);
    }, 0, null);
            this.cm.__add(function() {
        var viewport: Viewport = this.servante._level.viewport;
        var tw2: Tweenie = viewport.tw;

        tw2.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void {
        (viewport).set_zoom(cast(obj, Float));
        }, null, 1.3, null, 300.0).update(viewport.updateSizes);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.hero.lookAt(this.servante);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
            this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return nameBossTxt.alpha; }, function(this_: Dynamic): Void { nameBossTxt.alpha = cast(this_, Float); }, null, 1.0, 400.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        }, 2000, null);
            this.cm.__add(function(): Void {
        this.servante.spr.get_anim().play("introduction", null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.servante);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.scream();
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
    }, 0, null);
            this.cm.__add(function() {
        var tw2: Tweenie = pr.Game.ME.tw;

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return nameBossTxt.alpha; }, function(_setV: Dynamic): Void { nameBossTxt.alpha = cast(_setV, Float); }, null, 0.0, 600.0);
        _tween.end(nameBossTxt.remove);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        this.hero.lookAt(this.servante);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.removeAllAffects(27);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.removeAllAffects(25);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.removeAllAffects(5);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
    }, 0, null);
            this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.setNemesisTarget(this.hero);
    }, 0, null);
            this.cm.__add(function() {
        var servanteCd: tool.Cooldown = this.servante.cd;
        servanteCd._unsetK(1042284544);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.unlockAi();
    }, 0, null);
            this.cm.__add(function() {
        var viewport: Viewport = this.hero._level.viewport;
        var tw2: Tweenie = viewport.tw;

        tw2.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void {
        (viewport).set_zoom(cast(obj, Float));
        }, null, 1.0, null, 500.0).update(viewport.updateSizes);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.hero.hasGravity = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        } else {
            this.destroyed = true;
        }
    }
}

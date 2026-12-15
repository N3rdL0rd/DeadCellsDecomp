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
        var var55: Int;
        var var68: Int;
        super();
        this.hero = _hero;
        this.servante = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 38651) : Array<en.mob.AmazonBrutal>)[0];
        var langT: GetText = Lang.t;
        var servante2: en.mob.AmazonBrutal = this.servante;
        if (servante2._infos == null) {
            servante2._infos = Data.mob.byId.get(servante2.type);
        }
        var name: String = langT.get(servante2._infos.name, null);
        var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
        pr.Game.ME.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var55 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var55 = hxd.Window.getInstance().get_width();
        }
        var var62: Int = Std.int(var55 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        nameBossTxt.posChanged = true;
        nameBossTxt.x = var62;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var68 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var68 = hxd.Window.getInstance().get_height();
        }
        nameBossTxt.posChanged = true;
        nameBossTxt.y = var68 * 0.18;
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
        var var9: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        };
        var10 = var9;
        tw2.create_(var8, var10, null, 1.3, null, 300.0).update(viewport2.updateSizes);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.hero.lookAt(this.servante);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
            this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> nameBossTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> nameBossTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    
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
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var tw2: Tweenie = pr.Game.ME.tw;
        var var5: (Void -> Dynamic) = () -> nameBossTxt.alpha;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (_setV) -> nameBossTxt.alpha = cast(_setV, Float);
        var8 = var7;
        var _tween: Tween = Tweenie.inlineL357(tw2, var6, var8, null, 0.0, 600.0);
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
        var get2: tool.Cooldown.CdInst = servanteCd.fastCheck.get(1042284544);
        if (get2 != null) {
            servanteCd.cdList.remove(get2);
            get2.frames = 0.0;
            servanteCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.unlockAi();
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
        var var9: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        };
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(viewport2.updateSizes);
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

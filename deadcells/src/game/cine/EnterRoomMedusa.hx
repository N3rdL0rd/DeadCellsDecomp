// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.data.GetText;
import libs.misc.Tweenie;

class EnterRoomMedusa extends GameCinematic {
    public var medusa: en.mob.Medusa;

    public function new(hero: en.Hero, medusa: en.mob.Medusa) {
        super();
        var game: pr.Game = pr.Game.ME;
        this.medusa = medusa;
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(hero._level.entitiesByClass, 30847);
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        hero.resetTpItems();
        for (e in (cast pr.Level.inlineL41(medusa._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            e.destroy();
        }
        var langT: GetText = Lang.t;
        if (medusa._infos == null) {
            medusa._infos = Data.mob.byId.get(medusa.type);
        }
        var name: String = langT.get(medusa._infos.name, null);
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        medusa.lookAt(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
        if (medusa._infos == null) {
            medusa._infos = Data.mob.byId.get(medusa.type);
        }
        if (medusa._infos.props.combatMusic != null) {
            this.cm.__add(function() {
        var var1: Audio = Audio.ME;
        if (medusa._infos == null) {
            medusa._infos = Data.mob.byId.get(medusa.type);
        }
        var get2: hxd.res.Sound = tool.MusicManager.get(medusa._infos.props.combatMusic, null);
        if (medusa._infos == null) {
            medusa._infos = Data.mob.byId.get(medusa.type);
        }
        var1.overrideMusic(get2, tool.MusicManager.get(medusa._infos.props.combatMusicIntro, null), null);
    }, 0, null);
        }
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = medusa._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        };
        var9 = var8;
        tw2.create_(var7, var9, null, 1.3, null, 300.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(medusa, false);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        for (e1 in bossDoors) {
            this.cm.__add(function(): Void {
        e1.closeAndLock(null);
    }, 0, null);
        }
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        hero.lookAt(medusa);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        medusa.setNemesisTarget(hero);
    }, 0, null);
        this.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = medusa._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        };
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(function(): Void {
        medusa.unlockAi();
    }, 0, null);
        this.cm.__add(function(): Void {
        medusa.setReady();
    }, 0, null);
        this.cm.__add(function(): Void {
        medusa.removeAllAffects(5);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }






}

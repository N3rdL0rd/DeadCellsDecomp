// This file has been completely decompiled.
package cine;

import libs.misc.Tweenie;

class BankEntering extends GameCinematic {
    public function new(hero: en.Hero, chest: en.inter.BankEntrance, isOpen: Bool) {
        super();
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        hero.lookAt(chest);
    }, 0, null);
        this.cm.__add(function(): Void {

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
        tw2.create_(var8, var10, null, 1.5, null, 500.0).update(curLevelViewport.updateSizes);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(chest, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        if (!isOpen) {
            this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (chest.cx + chest.xr) * 24.0 - 38.0, 1, 2.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "walk");
            this.cm.__add(function(): Void {
        hero.spr.get_anim().play("kickChest", null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 600, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.footKick(hero);
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.3, 0.6);
    }, 0, null);
            this.cm.__add(function(): Void {
        chest.open(hero);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {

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
    
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, null);
    }, 0, null);
        } else {
            this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (chest.cx + chest.xr) * 24.0 - 20.0, 1, 2.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {

    
        }, 250, null);
            this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEventAt((cast loaderTmp2.loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), (hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        hero.bump(0.0, -0.6, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {
        chest.setDepth(Const.DP_ROOM_FRONT_HERO);
    }, 0, null);
            this.cm.__add(function(): Void {
        hero.collisionMode = CollisionMode.None;
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 450, null);
            this.cm.__add(function(): Void {
        hero.spr.get_anim().play("crouch", null, null).loop(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        hero.collisionMode = CollisionMode.Normal;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.enterBank();
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public function enterBank(): Void {
        Main.ME.writeSave();
        cine.LevelTransition.goto("Bank");
    }













}

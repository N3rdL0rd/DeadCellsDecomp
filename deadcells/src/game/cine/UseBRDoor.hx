// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;


class UseBRDoor extends GameCinematic {
    public function new(hero: en.Hero, door: Entity, onComplete: (Void -> Void)) {
        super();
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0 - 10.0, 1, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.hasGravity = false;
    }, 0, null);
        this.cm.__add(function() {
        var loop2: AnimManager = hero.spr.get_anim().play("stairs", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 1.0;
        }
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 150, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> (hero.sprScaleX + hero.sprScaleY) * 0.5;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> hero.sprScaleX = hero.sprScaleY = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.8, TType.TLinear, 1300.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> hero.yr;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> hero.yr = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.0, TType.TLinear, 1300.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> hero.xr;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> hero.xr = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, hero.xr + 1.3, TType.TLinear, 1300.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> hero.sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> hero.set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 1, 0.0, null, cast 1000);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1200, null);
        this.cm.__add(function(): Void {
        hero.sprScaleX = hero.sprScaleY = 1.0;
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.hasGravity = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        onComplete();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }










}

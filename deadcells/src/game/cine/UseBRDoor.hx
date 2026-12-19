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

        
        var tw2: Tweenie = this.tw;
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return (hero.sprScaleX + hero.sprScaleY) * 0.5; }, function(this_: Dynamic): Void { hero.sprScaleX = hero.sprScaleY = cast(this_, Float); }, null, 0.8, TType.TLinear, 1300.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        
        var tw2: Tweenie = this.tw;
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return hero.yr; }, function(this_: Dynamic): Void { hero.yr = cast(this_, Float); }, null, 0.0, TType.TLinear, 1300.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        
        var tw2: Tweenie = this.tw;
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return hero.xr; }, function(this_: Dynamic): Void { hero.xr = cast(this_, Float); }, null, hero.xr + 1.3, TType.TLinear, 1300.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {

        
        var tw2: Tweenie = this.tw;
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return hero.sprAlpha; }, function(this_: Dynamic): Void { hero.set_sprAlpha(cast(this_, Float)); }, cast 1, 0.0, null, cast 1000);
    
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

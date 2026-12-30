// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;



class ShovelSleep extends GameCinematic {
    public function new(hero: en.Hero, campFire: en.inter.ShovelCampFire) {
        super();
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        hero.say(Lang.t.get("U32_SHOVEL_CINE_DIALOG_1", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.say(Lang.t.get("U32_SHOVEL_CINE_DIALOG_2", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.dx = 0.0;
    }, 0, null);
        this.cm.__add(function(): Void {

        this.walkUntil(hero, (campFire.cx - 4) * 24, -1, 0.1, true, function() {
        var var1: Int;
        if (campFire == null) {
            var1 = hero.dir;
        } else {
            var var16: Float = hero.cx + hero.xr;
            var1 = ((campFire.cx + campFire.xr) * 24.0 < var16 * 24.0 ? -1 : 1);
        }
        var var26: Int = (var1 >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != var26) {
            hero.onDirChange(var26);
        }
        @:bypassAccessor hero.dir = var26;
        this.cm.signal("continue");
    });
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "continue");
        this.cm.__add(function(): Void {

        hero.spr.get_anim().play("sit", null, null).stopOnLastFrame().onEnd(() -> this.cm.signal("next"));
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "next");
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        hero._level.scroller.croppingStep = 10.0;
    }, 0, null);
        this.cm.__add(function(): Void {
        hero._level.scroller.croppingWidthFactor = 1.5;
    }, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("sitSleep", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.4;
        }
        play2.stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.hud.hide(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        hero._level.scroller.croppingRatio = 0.2;
    }, 0, null);
        this.cm.__add(function(): Void {

        
        var tw2: Tweenie = this.tw;
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return hero._level.scroller.croppingRatio; }, function(this_: Dynamic): Void { hero._level.scroller.croppingRatio = cast(this_, Float); }, 0.2, 1.0, TType.TEaseOut, 3500.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 3500, null);
        this.cm.__add(function() {
        var campFireFire: HSprite = campFire.fire;
        if (campFireFire != null && campFireFire.parent != null) {
            campFireFire.parent.removeChild(campFireFire);
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        campFire.fireSfx.stop();
    }, 0, null);
        this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
        var campFireSpr: HSprite = campFire.spr;
                campFireSpr.set(null, "SKR_ash");
    }, 0, null);
        this.cm.__add(function() {
        var sprPivot: SpritePivot = campFire.spr.pivot;
        sprPivot.centerFactorX = 0.75;
        sprPivot.centerFactorY = 1.0;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
    }, 0, null);
        this.cm.__add(function(): Void {
        tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "KingScepter", campFire.cx + 2, campFire.cy);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 900, null);
        this.cm.__add(function(): Void {

        
        var tw2: Tweenie = this.tw;
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return hero._level.scroller.croppingRatio; }, function(this_: Dynamic): Void { hero._level.scroller.croppingRatio = cast(this_, Float); }, null, 0.0, null, cast 2000);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 2200, null);
        this.cm.__add(function(): Void {
        hero.say(Lang.t.get("U32_SHOVEL_CINE_DIALOG_3", null), null, null, null);
    }, 0, null);
        this.cm.__add(function() {
        if (hero.onDirChange != null && hero.dir != 1) {
            hero.onDirChange(1);
        }
        @:bypassAccessor hero.dir = 1;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.hud.show(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }
















}

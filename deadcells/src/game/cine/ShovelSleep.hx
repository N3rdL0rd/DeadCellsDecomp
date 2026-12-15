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
        hero.dir = var26;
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

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> hero._level.scroller.croppingRatio;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> hero._level.scroller.croppingRatio = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, 0.2, 1.0, TType.TEaseOut, 3500.0);
    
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
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (campFireSpr.allocated && campFireSpr.lib != null) {
                campFireSpr.lib.removeChild(campFireSpr);
            }
            campFireSpr.lib = null;
            if (campFireSpr.allocated) {
                campFireSpr.lib.addChild(campFireSpr);
            }
            if (campFireSpr.pivot.isUndefined) {
                pivot2 = campFireSpr.pivot;
                pivot2.centerFactorX = campFireSpr.lib.defaultCenterX;
                pivot2.centerFactorY = campFireSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (campFireSpr.groupName != "SKR_ash") {
            campFireSpr.groupName = "SKR_ash";
        }
        if (!campFireSpr.destroyed && campFireSpr.lib != null && campFireSpr.groupName != null) {
            var lib3: SpriteLib = campFireSpr.lib;
            var groupName2: String = campFireSpr.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            campFireSpr.group = var16;
            var lib2: SpriteLib = campFireSpr.lib;
            var groupName3: String = campFireSpr.groupName;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            if (var50 == null) {
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            campFireSpr.frameData = var21;
            if (campFireSpr.frameData == null) {
                throw 'Unknown frame: ${campFireSpr.groupName}(${0})';
            }
            if (campFireSpr.rawTile == null) {
                campFireSpr.rawTile = campFireSpr.lib.pages[campFireSpr.frameData.page].clone();
            } else {
                campFireSpr.rawTile.setTexture(campFireSpr.lib.pages[campFireSpr.frameData.page].innerTex);
            }
            if (campFireSpr.lastPage != campFireSpr.frameData.page && campFireSpr.onPageChange != null) {
                campFireSpr.onPageChange();
            }
            campFireSpr.lastPage = campFireSpr.frameData.page;
            campFireSpr.setFrame(0);
        } else {
            campFireSpr.setEmptyTexture();
        }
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

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> hero._level.scroller.croppingRatio;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> hero._level.scroller.croppingRatio = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.0, null, cast 2000);
    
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
        hero.dir = 1;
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

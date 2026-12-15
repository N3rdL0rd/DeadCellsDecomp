// This file has been completely decompiled.
package cine;

import level.LevelMap;
import libs.Process;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;


class PurpleTeleportLevelTransition extends cine.LevelTransition {
    public var mask: h2d.Bitmap;

    public function new(mainId: String, map: LevelMap, linkId: Null<Int>) {
        var var27: Int;
        var var32: Int;
        super(mainId, map, linkId, null);
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var27 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var27 = hxd.Window.getInstance().get_width();
        }
        var var5: Null<Int> = var27;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var32 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var32 = hxd.Window.getInstance().get_height();
        }
        this.mask = new h2d.Bitmap(h2d.Tile.fromColor(16777215, var5, var32, null, null), null);
        Main.ME.root.addChildAt(this.mask, Const.ROOT_DP_MAIN_MASK);
        Main.ME.root.addChildAt(this.topBar, Const.ROOT_DP_MAIN_MASK);
        Main.ME.root.addChildAt(this.bottomBar, Const.ROOT_DP_MAIN_MASK);
        this.topBar.set_visible(this.bottomBar.set_visible(true));
        this.bars = 1.0;
    }

    public static function gotoSub(map: LevelMap, linkId: Null<Int>): PurpleTeleportLevelTransition {
        return new PurpleTeleportLevelTransition(null, map, linkId);
    }

    public override function loadNewLevel(): Void {
        this.playAfterZDoorCine = false;
        super.loadNewLevel();
    }

    public override function afterTransitionCine(): Void {
        var hero: en.Hero = pr.Game.ME.hero;
        var totalTime: Float = 2.8;
        var mask2: h2d.Bitmap = this.mask;
        if (mask2 != null && mask2.parent != null) {
            mask2.parent.removeChild(mask2);
        }
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        hero.setAffectS(4, totalTime);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.disableRepellingForS(totalTime, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.lockControlsS(totalTime);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.cancelVelocities();
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.blendMode = h2d.BlendMode.Add;
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.set_sprAlpha(0.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.customMask(16777215, 1.0, 0.0, 0.5, 1.0, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.purpleTeleportLightBeam((hero.cx + hero.xr) * 24.0, 16777215, 60, 0.05, 2.5, 0.3);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/env/reverse_room_use_2.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1500, null);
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
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 1000.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1500, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }





}

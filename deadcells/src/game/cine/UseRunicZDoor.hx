// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;


class UseRunicZDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.inter.zdoor.RunicZDoor, onComplete: (Void -> Void)) {
        super();
        this.cm.__beginNewQueue();
        if (!door.isOpen) {
            this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0 - 24.0, 1, 2.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        hero.spr.get_anim().play("kickChest", null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 625, null);
            this.cm.__add(function(): Void {
        hero._level.viewport.shakeS(0.75, 0.0, 0.5);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.zdoorExplosion((door.cx + door.xr) * 24.0, (door.cy + door.yr) * 24.0 - door.hei * 0.5, -hero.dir, 14063996);
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), 0.4, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        door.open();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), 0.33, null, null), 200, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 300, null);
        }
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0, hero.dir, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye;
    }, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("walkOut", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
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
        var _tween: Tween = tw2.create_(var5, var7, cast 1, 0.0, null, cast 250);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 150, null);
        this.cm.__add(function(): Void {
        hero.heroHead.cineHeadMode = tool.HeadMode.None;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 150, null);
        this.cm.__add(function(): Void {
        onComplete();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }










}

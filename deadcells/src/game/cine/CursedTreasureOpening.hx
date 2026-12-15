// This file has been completely decompiled.
package cine;

import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.__ClosureCtx_6005;
import tool.Cooldown.__ClosureCtx_6008;
class CursedTreasureOpening extends GameCinematic {
    public function new(hero: en.Hero, chest: en.inter.CursedChest) {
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
        this.cm.__add(function(): Void {

        this.heroWalkUntil(hero, (chest.cx + chest.xr) * 24.0 - 44.0, 1, () -> this.cm.signal(null));
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("openChest", null, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(function() {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = chest.cd;
        var var20: Float = Math.ffloor(99999.0 * chest.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(140509184);
        if (get2 != null && var20 < get2.frames && false) {
        } else {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(140509184, var20);
                    cd2.fastCheck.set(140509184, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }, 300, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 470, null);
        this.cm.__add(function(): Void {
        chest.gagS(0.48);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.cursedChestTongue(chest.get_headX() - 7.0, chest.get_headY() - 1.0, 0.48);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/inter/chest_cursed_open.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 480, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.cursedChestPuke(chest.get_headX(), chest.get_headY() + 6.0, -1, 9708374);
    }, 0, null);
        this.cm.__add(function(): Void {
        chest.recoil(9.0);
    }, 0, null);
        this.cm.__add(function(): Void {

        var var1: Null<Float> = 0.2;
        var var3: Null<Float> = 0.9;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(15402245, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 900, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> chest.chainFall;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> chest.chainFall = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 0, 1.0, TType.TEaseIn, 550.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.0, 0.4);
    }, 0, null);
        this.cm.__add(function(): Void {
        chest.reveal(hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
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
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.setAffectS(5, 0.3);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }
















}

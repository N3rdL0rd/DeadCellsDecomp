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
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;

        tw2.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(value: Dynamic): Void { curLevelViewport.set_zoom(cast(value, Float)); }, null, 1.5, null, 500.0).update(curLevelViewport.updateSizes);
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
        var cdInst: tool.Cooldown.ToolCdInst;
        var cd2: tool.Cooldown = chest.cd;
        cd2._setF(140509184, 99999.0 * chest.cd.baseFps, false);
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
        var audioTmp = pr.Game.ME.curLevel.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/inter/chest_cursed_open.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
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
        var value: Null<Float> = 0.2;
        var value2: Null<Float> = 0.9;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(15402245, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 900, null);
        this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return chest.chainFall; }, function(this_: Dynamic): Void { chest.chainFall = cast(this_, Float); }, cast 0, 1.0, TType.TEaseIn, 550.0);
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
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;

        tw2.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(value: Dynamic): Void { curLevelViewport.set_zoom(cast(value, Float)); }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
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

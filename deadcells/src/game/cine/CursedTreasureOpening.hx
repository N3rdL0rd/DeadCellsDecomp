// This file has been completely decompiled.
package cine;

import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class CursedTreasureOpening extends GameCinematic {
    public function new(hero: en.Hero, chest: en.inter.CursedChest) {
        super();
        this.cm.create({
            hero.lookAt(chest);
            pr.Game.ME.curLevel.viewport.tweenZoom(1.5, 500.0);
            100;
            pr.Game.ME.curLevel.viewport.track(chest, null);
            100;
            this.heroWalkUntil(hero, (chest.cx + chest.xr) * 24.0 - 44.0, 1, () -> this.cm.signal(null));
            end;
            200;
            hero.spr.get_anim().play("openChest", null, null).stopOnLastFrame();
            300 >> chest.cd.setF("jump", 99999.0 * chest.cd.baseFps, false);
            470;
            chest.gagS(0.48);
            pr.Game.ME.curLevel.fx.cursedChestTongue(chest.get_headX() - 7.0, chest.get_headY() - 1.0, 0.48);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.chest_cursed_open, 0.75, null, null);
            480;
            pr.Game.ME.curLevel.fx.cursedChestPuke(chest.get_headX(), chest.get_headY() + 6.0, -1, 9708374);
            chest.recoil(9.0);
            pr.Game.ME.curLevel.fx.flashMask(15402245, 0.2, 0.9);
            900;
            this.tw.createMs(chest.chainFall, 0>1.0, TType.TEaseIn, 550.0);
            pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.0, 0.4);
            chest.reveal(hero);
            1000;
            pr.Game.ME.curLevel.viewport.tweenZoom(1.0, 500.0);
            hero.spr.get_anim().stopWithStateAnims();
            pr.Game.ME.curLevel.viewport.track(hero, null);
            hero.setAffectS(5, 0.3);
            this.destroyed = true;
        });
    }
}

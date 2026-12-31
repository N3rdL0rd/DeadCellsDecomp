// This file has been completely decompiled.
package cine;

import libs.misc.Tweenie;

class TreasureOpening extends GameCinematic {
    public function new(hero: en.Hero, chest: en.inter.TreasureChest) {
        super();
        this.cm.create({
            hero.lookAt(chest);
            pr.Game.ME.curLevel.viewport.tweenZoom(1.5, 500.0);
            100;
            pr.Game.ME.curLevel.viewport.track(chest, null);
            100;
            this.heroWalkUntil(hero, (chest.cx + chest.xr) * 24.0 - 38.0, 1, (null : (Void -> Void)));
            end("walk");
            hero.spr.get_anim().play("kickChest", null, null);
            600;
            pr.Game.ME.curLevel.fx.footKick(hero);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_break, 0.75, null, null);
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.3, 0.6);
            if (chest.isTrapped) {
                chest.open(hero);
            } else {
                chest.open(hero);
                1000;
            }
            pr.Game.ME.curLevel.viewport.tweenZoom(1.0, 500.0);
            hero.spr.get_anim().stopWithStateAnims();
            pr.Game.ME.curLevel.viewport.track(hero, null);
            hero.setAffectS(5, 0.3);
            this.destroyed = true;
        });
    }
}

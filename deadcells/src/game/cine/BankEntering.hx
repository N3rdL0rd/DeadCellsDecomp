// This file has been completely decompiled.
package cine;

import libs.misc.Tweenie;

class BankEntering extends GameCinematic {
    public function new(hero: en.Hero, chest: en.inter.BankEntrance, isOpen: Bool) {
        super();
        this.cm.create({
            hero.lookAt(chest);
            pr.Game.ME.curLevel.viewport.tweenZoom(1.5, 500.0);
            100;
            pr.Game.ME.curLevel.viewport.track(chest, null);
            100;
            if (!isOpen) {
                this.heroWalkUntil(hero, (chest.cx + chest.xr) * 24.0 - 38.0, 1, (null : (Void -> Void)));
                end("walk");
                hero.spr.get_anim().play("kickChest", null, null);
                600;
                pr.Game.ME.curLevel.fx.footKick(hero);
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_break, 0.75, null, null);
                pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.3, 0.6);
                chest.open(hero);
                500;
                pr.Game.ME.curLevel.viewport.tweenZoom(1.0, 500.0);
                pr.Game.ME.curLevel.viewport.track(hero, null);
            } else {
                this.heroWalkUntil(hero, (chest.cx + chest.xr) * 24.0 - 20.0, 1, (null : (Void -> Void)));
                end;
                250;
                pr.Game.ME.curLevel.lAudio.playEventAt(hxd.Res.sfx.hero.jump, (hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, null, null, null);
                hero.bump(0.0, -0.6, null);
                500;
                chest.setDepth(Const.DP_ROOM_FRONT_HERO);
                hero.collisionMode = CollisionMode.None;
                450;
                hero.spr.get_anim().play("crouch", null, null).loop(null);
                hero.collisionMode = CollisionMode.Normal;
                this.enterBank();
            }
            this.destroyed = true;
        });
    }

    public function enterBank(): Void {
        Main.ME.writeSave();
        cine.LevelTransition.goto("Bank");
    }
}

// This file has been completely decompiled.
package cine;

class MonsterDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.inter.MonsterDoor) {
        super();
        this.cm.create({
            this.heroWalkUntilEntity(hero, door, 19.200000000000003, 2.0, null);
            end;
            hero.spr.get_anim().playCustomSequence("openChest", 12, 30, null).stopOnLastFrame();
            door.shake(0.2, 0.1, false);
            350;
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_lock3, 0.75, null, null);
            door.shake(0.4, 0.2, false);
            350;
            hero.spr.get_anim().playCustomSequence("openChest", 16, 30, null).stopOnLastFrame();
            door.shake(0.4, 0.2, false);
            800;
            hero.spr.get_anim().stopWithStateAnims();
            500;
            this.heroWalkUntilEntity(hero, door, 26.400000000000002, 2.0, null);
            end;
            hero.spr.get_anim().play("kickChest", null, null);
            600;
            hero.bump(-hero.dir * 0.1, 0.0, null);
            pr.Game.ME.curLevel.fx.footKick(hero);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_knock, 0.75, null, null);
            door.shake(1.0, 0.5, true);
            pr.Game.ME.curLevel.viewport.bumpDir(-hero.dir, cast 1);
            1000;
            hero.spr.get_anim().play("what", null, null);
            1000;
            hero.spr.get_anim().stopWithStateAnims();
            this.destroyed = true;
        });
    }
}

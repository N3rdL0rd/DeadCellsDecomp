// This file has been completely decompiled.
package cine;

class CliffEntranceDiscreetDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.inter.exit.RockDoorWithCultistStatues, onWonder: (Void -> Void)) {
        super();
        var sfx: hxd.res.Sound;
        if (Std.is(door, en.inter.exit.BgDoor)) {
            sfx = hxd.Res.sfx.gpfeedback.daily_endbonus;
        } else {
            sfx = hxd.Res.sfx.inter.door_knock;
        }
        this.cm.create({
            this.heroWalkUntilEntity(hero, door, 19.200000000000003, 2.0, null);
            end;
            hero.spr.get_anim().play("knocking", null, null).loop(null);
            600 >> pr.Game.ME.curLevel.lAudio.playEvent(sfx, 0.8, null, null);
            600 >> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 0.25);
            600 >> pr.Game.ME.curLevel.fx.knockDoor((hero.cx + hero.xr) * 24.0 + hero.dir * 20, (hero.cy + hero.yr) * 24.0 - 60.0, -hero.dir);
            850 >> pr.Game.ME.curLevel.lAudio.playEvent(sfx, 0.6, null, null);
            850 >> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 0.25);
            850 >> pr.Game.ME.curLevel.fx.knockDoor((hero.cx + hero.xr) * 24.0 + hero.dir * 20, (hero.cy + hero.yr) * 24.0 - 60.0, -hero.dir);
            1200 >> pr.Game.ME.curLevel.lAudio.playEvent(sfx, 0.7, null, null);
            1200 >> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.6, 0.5);
            1200 >> pr.Game.ME.curLevel.fx.knockDoor((hero.cx + hero.xr) * 24.0 + hero.dir * 20, (hero.cy + hero.yr) * 24.0 - 60.0, -hero.dir);
            1300;
            hero.spr.get_anim().stopWithStateAnims();
            500;
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
            hero.spr.get_anim().play("what", null, null);
            if (onWonder != null) {
                onWonder();
            }
            1000;
            this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0 - 54.0, 1, (null : (Void -> Void)));
            end;
            hero.spr.get_anim().play("idleRemain", null, null).play("remain", 99999, true);
            1000;
            hero.sayAside(Lang.t.get("Comdemned to protect our dead.", null));
            4000;
            hero.sayAside(Lang.t.get("The wardens will recognize their own.", null));
            4000;
            hero.spr.get_anim().play("remainIdle", null, null);
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
            hero.spr.get_anim().play("what", null, null);
            1000;
            hero.spr.get_anim().stopWithStateAnims();
            this.destroyed = true;
        });
    }
}

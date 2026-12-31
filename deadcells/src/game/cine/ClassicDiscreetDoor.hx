// This file has been completely decompiled.
package cine;

class ClassicDiscreetDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.Interactive, onWonder: (Void -> Void)) {
        super();
        var sfx: hxd.res.Sound;
        if (Std.is(door, en.inter.exit.BgDoor)) {
            var loaderTmp: hxd.res.Loader = hxd.Res.get_loader();
            sfx = (cast loaderTmp.loadCache("sfx/gpfeedback/daily_endbonus.wav", hxd.res.Sound) : hxd.res.Sound);
        } else {
            var loaderTmp: hxd.res.Loader = hxd.Res.get_loader();
            sfx = (cast loaderTmp.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound);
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
            hero.spr.get_anim().play("what", null, null);
            if (onWonder != null) {
                onWonder();
            }
            1000;
            hero.spr.get_anim().stopWithStateAnims();
            this.destroyed = true;
        });
    }
}

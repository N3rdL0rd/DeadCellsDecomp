// This file has been completely decompiled.
package cine;

class RedTeleportation extends GameCinematic {
    public function new(hero: en.Hero, teleport: en.inter.RedTeleporter, t: tool.CPoint) {
        super();
        var redTeleporters: Array<en.inter.RedTeleporter> = ([] : Array<en.inter.RedTeleporter>);
        for (item in (cast pr.Game.ME.curLevel.getEntities(en.inter.RedTeleporter) : Array<en.inter.RedTeleporter>)) {
            if (t != null && t.cx == item.cx && t.cy == item.cy) {
                redTeleporters.push(item);
            }
        }
        var arrival: en.inter.RedTeleporter = redTeleporters[0];
        if (arrival == null) {
            throw "Target teleporter not found";
        }
        if (hero.cy != teleport.cy) {
            hero.setPosCase(teleport.cx + (hero == null ? teleport.dir : ((teleport.cx + teleport.xr) * 24.0 > (hero.cx + hero.xr) * 24.0 ? -1 : 1)), teleport.cy, null, null);
        }
        var c: Int = 10079013;
        var tDir: Int = (teleport.cx < t.cx ? 1 : -1);
        this.cm.create({
            this.heroWalkUntil(hero, (teleport.cx + teleport.xr) * 24.0 + 15 * -tDir, tDir, () -> this.cm.signal(null));
            end;
            200;
            pr.Game.ME.curLevel.viewport.stopTracking();
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rune_tp, null, null, null);
            hero.spr.get_anim().play("secretPortal", null, null);
            750;
            teleport.cd.setF("used", teleport.cd.baseFps, false);
            pr.Game.ME.curLevel.fx.electricPillar((teleport.cx + teleport.xr) * 24.0, (teleport.cy + teleport.yr) * 24.0, 24.0, 60.0, 2071776);
            pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0);
            pr.Game.ME.curLevel.fx.customMask(c, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            hero.spr.get_anim().suspend();
            200;
            pr.Game.ME.curLevel.fx.entityTeleport((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, (t.cx + 0.5) * 24.0, (t.cy + 1) * 24 - hero.hei * 0.5, c);
            hero.setPosCase(t.cx + tDir, t.cy, null, null);
            hero.onTeleportation();
            hero.dir = tDir;
            hero.spr.get_anim().stopWithoutStateAnims("secretPortal", 23);
            pr.Game.ME.curLevel.viewport.track(hero, null);
            arrival.cd.setF("used", arrival.cd.baseFps, false);
            pr.Game.ME.curLevel.fx.electricPillar((arrival.cx + arrival.xr) * 24.0, (arrival.cy + arrival.yr) * 24.0, 24.0, 60.0, 2071776);
            450;
            hero.spr.get_anim().unsuspend();
            hero.spr.get_anim().stopWithStateAnims();
            hero.disableRepellingForS(1.0, true);
            150;
            this.destroyed = true;
        });
    }
}

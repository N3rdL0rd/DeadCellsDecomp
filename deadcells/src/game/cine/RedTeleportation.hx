// This file has been completely decompiled.
package cine;

import tool.Cooldown.__ClosureCtx_6839;

class RedTeleportation extends GameCinematic {
    public function new(hero: en.Hero, teleport: en.inter.RedTeleporter, t: tool.CPoint) {
        super();
        var redTeleporters: Array<en.inter.RedTeleporter> = ([] : Array<en.inter.RedTeleporter>);
        for (item in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 23651) : Array<en.inter.RedTeleporter>)) {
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
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
            this.heroWalkUntil(hero, (teleport.cx + teleport.xr) * 24.0 + 15 * -tDir, tDir, () -> this.cm.signal(null));
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(function(): Void {
            pr.Game.ME.curLevel.viewport.stopTracking();
        }, 0, null);
        this.cm.__add(function(): Void {
            var audioTmp = pr.Game.ME.curLevel.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEvent((cast loaderTmp.loadCache("sfx/cine/rune_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }, 0, null);
        this.cm.__add(function(): Void {
            hero.spr.get_anim().play("secretPortal", null, null);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 750, null);
        this.cm.__add(function(): Void {
            teleport.cd._setF(641728512, teleport.cd.baseFps, false);
        }, 0, null);
        this.cm.__add(function(): Void {
            pr.Game.ME.curLevel.fx.electricPillar((teleport.cx + teleport.xr) * 24.0, (teleport.cy + teleport.yr) * 24.0, 24.0, 60.0, 2071776);
        }, 0, null);
        this.cm.__add(function(): Void {
            pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0);
        }, 0, null);
        this.cm.__add(function(): Void {
            pr.Game.ME.curLevel.fx.customMask(c, 0.35, 0.04, 0.1, 0.15000000000000002, null);
        }, 0, null);
        this.cm.__add(function(): Void {
            hero.spr.get_anim().suspend();
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(() -> {
            pr.Game.ME.curLevel.fx.entityTeleport((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, (t.cx + 0.5) * 24.0, (t.cy + 1) * 24 - hero.hei * 0.5, c);
        }, 0, null);
        this.cm.__add(function(): Void {
            hero.setPosCase(t.cx + tDir, t.cy, null, null);
        }, 0, null);
        this.cm.__add(function(): Void {
            hero.onTeleportation();
        }, 0, null);
        this.cm.__add(function(): Void {
            var nd: Int = (tDir >= 0 ? 1 : -1);
            if (hero.onDirChange != null && hero.dir != nd) {
                hero.onDirChange(nd);
            }
            @:bypassAccessor hero.dir = nd;
        }, 0, null);
        this.cm.__add(function(): Void {
            hero.spr.get_anim().stopWithoutStateAnims("secretPortal", 23);
        }, 0, null);
        this.cm.__add(function(): Void {
            pr.Game.ME.curLevel.viewport.track(hero, null);
        }, 0, null);
        this.cm.__add(function(): Void {
            arrival.cd._setF(641728512, arrival.cd.baseFps, false);
        }, 0, null);
        this.cm.__add(function(): Void {
            pr.Game.ME.curLevel.fx.electricPillar((arrival.cx + arrival.xr) * 24.0, (arrival.cy + arrival.yr) * 24.0, 24.0, 60.0, 2071776);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 450, null);
        this.cm.__add(function(): Void {
            hero.spr.get_anim().unsuspend();
        }, 0, null);
        this.cm.__add(function(): Void {
            hero.spr.get_anim().stopWithStateAnims();
        }, 0, null);
        this.cm.__add(function(): Void {
            hero.disableRepellingForS(1.0, true);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 150, null);
        this.cm.__add(function(): Void {
            this.destroyed = true;
        }, 0, null);
    }
}

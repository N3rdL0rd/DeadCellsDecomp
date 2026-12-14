// This file has been completely decompiled.
package cine;

import tool.Cooldown.__ClosureCtx_6839;
class RedTeleportation extends GameCinematic {
    public function new(hero: en.Hero, teleport: en.inter.RedTeleporter, t: tool.CPoint) {
        var var47: Int;
        super();
        var var6: Array<en.inter.RedTeleporter> = ([] : Array<en.inter.RedTeleporter>);
        for (var18 in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 23651) : Array<en.inter.RedTeleporter>)) {
            if (t != null && t.cx == var18.cx && t.cy == var18.cy) {
                var6.push(var18);
            }
        }
        var arrival: en.inter.RedTeleporter = var6[0];
        if (arrival == null) {
            throw "Target teleporter not found";
        }
        if (hero.cy != teleport.cy) {
            var teleportCx: Int = teleport.cx;
            if (hero == null) {
                var47 = teleport.dir;
            } else {
                var47 = ((hero.cx + hero.xr) * 24.0 < (teleport.cx + teleport.xr) * 24.0 ? -1 : 1);
            }
            hero.setPosCase(teleportCx + var47, teleport.cy, null, null);
        }
        var c: Int = 10079013;
        var tDir: Int = (teleport.cx < t.cx ? 1 : -1);
        this.cm.__beginNewQueue();
        this.cm.__add((__anon_15165).bind(__ClosureCtx_6839.Ctx(hero, teleport, tDir, this)), 0, null);
        this.cm.__add(__anon_15167, 0, "");
        this.cm.__add(__anon_15168, 200, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.stopTracking(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rune_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("secretPortal", null, null), 0, null);
        this.cm.__add(__anon_15172, 750, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var teleportCd: tool.Cooldown = teleport.cd;
        var var16: Float = Math.ffloor(teleport.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = teleportCd.fastCheck.get(641728512);
        if (get2 == null || var16 >= get2.frames || !false) {
            if (var16 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    teleportCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    teleportCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var16;
                } else {
                    cdInst = new tool.Cooldown.CdInst(641728512, var16);
                    teleportCd.fastCheck.set(641728512, cdInst);
                    teleportCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.electricPillar((teleport.cx + teleport.xr) * 24.0, (teleport.cy + teleport.yr) * 24.0, 24.0, 60.0, 2071776), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.customMask(c, 0.35, 0.04, 0.1, 0.15000000000000002, null), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().suspend(), 0, null);
        this.cm.__add(__anon_15178, 200, null);
        this.cm.__add(() -> {
        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        var var20: Float = hero.cx + hero.xr;
        var var33: Float = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5;
        var var39: Float = (t.cx + 0.5) * 24.0;
        var var44: Int = (t.cy + 1) * 24;
        var var47: Float = hero.hei * 0.5;
        curLevelFx.entityTeleport(var20 * 24.0, var33, var39, var44 - var47, c);
        return;
    }, 0, null);
        this.cm.__add(() -> hero.setPosCase(t.cx + tDir, t.cy, null, null), 0, null);
        this.cm.__add(() -> hero.onTeleportation(), 0, null);
        this.cm.__add(() -> {
        var var6: Int = (tDir >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != var6) {
            hero.onDirChange(var6);
        }
        hero.dir = var6;
        return;
    }, 0, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithoutStateAnims("secretPortal", 23), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, null), 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var arrivalCd: tool.Cooldown = arrival.cd;
        var var16: Float = Math.ffloor(arrival.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arrivalCd.fastCheck.get(641728512);
        if (get2 == null || var16 >= get2.frames || !false) {
            if (var16 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arrivalCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arrivalCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var16;
                } else {
                    cdInst = new tool.Cooldown.CdInst(641728512, var16);
                    arrivalCd.fastCheck.set(641728512, cdInst);
                    arrivalCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.electricPillar((arrival.cx + arrival.xr) * 24.0, (arrival.cy + arrival.yr) * 24.0, 24.0, 60.0, 2071776), 0, null);
        this.cm.__add(__anon_15187, 450, null);
        this.cm.__add(() -> hero.spr.get_anim().unsuspend(), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> hero.disableRepellingForS(1.0, true), 0, null);
        this.cm.__add(__anon_15191, 150, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_15165(hero: __ClosureCtx_6839): Void {
        (switch (hero) { case __ClosureCtx_6839.Ctx(_, _, _, __param): __param; }).heroWalkUntil((switch (hero) { case __ClosureCtx_6839.Ctx(__param, _, _, _): __param; }), ((switch (hero) { case __ClosureCtx_6839.Ctx(_, __param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6839.Ctx(_, __param, _, _): __param; }).xr) * 24.0 + 15 * -(switch (hero) { case __ClosureCtx_6839.Ctx(_, _, __param, _): __param; }), (switch (hero) { case __ClosureCtx_6839.Ctx(_, _, __param, _): __param; }), () -> (switch (hero) { case __ClosureCtx_6839.Ctx(_, _, _, __param): __param; }).cm.signal(null));
    }

    public static function __anon_15167(): Void {
    }

    public static function __anon_15168(): Void {
    }

    public static function __anon_15172(): Void {
    }

    public static function __anon_15178(): Void {
    }

    public static function __anon_15187(): Void {
    }

    public static function __anon_15191(): Void {
    }
}

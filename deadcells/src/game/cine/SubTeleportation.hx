// This file has been completely decompiled.
package cine;

import level.LevelMap;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.__ClosureCtx_6844;
import tool.Cooldown.__ClosureCtx_6970;
class SubTeleportation extends GameCinematic {
    public function new(hero: en.Hero, teleporter: Entity, t: tool.CPoint, targetIsTeleporter: Bool, onComplete: (Void -> Void), onEnd: (Void -> Void)) {
        var xOff: Int;
        var map2: LevelMap;
        var var35: Int;
        var tCy: Int;
        var var48: Bool;
        var map3: LevelMap;
        var var54: Int;
        var tCy2: Int;
        var var103: Int;
        super();
        var c: Int = 16101164;
        if (!targetIsTeleporter) {
            xOff = 0;
        } else {
            if (teleporter.cx < t.cx) {
                map2 = hero._level.map;
                var35 = t.cx + 1;
                tCy = t.cy;
                var48 = !(var35 < 0 || var35 >= map2.wid || tCy < 0 || tCy >= map2.hei || map2.collisions[var35 + tCy * map2.wid] & 1 != 0);
            } else {
                var48 = false;
            }
            if (var48) {
                xOff = 1;
            } else {
                map3 = hero._level.map;
                var54 = t.cx - 1;
                tCy2 = t.cy;
                xOff = (!(var54 < 0 || var54 >= map3.wid || tCy2 < 0 || tCy2 >= map3.hei || map3.collisions[var54 + tCy2 * map3.wid] & 1 != 0) ? -1 : 0);
            }
        }
        var tang: Float = Math.atan2((t.cy + 0.5) * 24.0 - ((hero.cy + hero.yr) * 24.0 - hero.hei * 0.5), (t.cx + 0.5) * 24.0 - (hero.cx + hero.xr) * 24.0);
        if (hero.cy != teleporter.cy) {
            var teleporterCx: Int = teleporter.cx;
            if (hero == null) {
                var103 = teleporter.dir;
            } else {
                var103 = ((hero.cx + hero.xr) * 24.0 < (teleporter.cx + teleporter.xr) * 24.0 ? -1 : 1);
            }
            hero.setPosCase(teleporterCx + var103, teleporter.cy, null, null);
        }
        this.cm.__beginNewQueue();
        this.cm.__add((__anon_16113).bind(__ClosureCtx_6970.Ctx(hero, teleporter, this)), 0, null);
        this.cm.__add(__anon_16115, 0, "");
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rune_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_16117, 200, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.stopTracking(), 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("secretPortal", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.4;
        }
    }, 0, null);
        this.cm.__add(__anon_16120, 500, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var teleporterCd: tool.Cooldown = teleporter.cd;
        var var16: Float = Math.ffloor(teleporter.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = teleporterCd.fastCheck.get(641728512);
        if (get2 == null || var16 >= get2.frames || !false) {
            if (var16 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    teleporterCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    teleporterCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var16;
                } else {
                    cdInst = new tool.Cooldown.CdInst(641728512, var16);
                    teleporterCd.fastCheck.set(641728512, cdInst);
                    teleporterCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.electricPillar((teleporter.cx + teleporter.xr) * 24.0, (teleporter.cy + teleporter.yr) * 24.0, 24.0, 60.0, 2071776), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().suspend(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.customMask(59537, 1.0, 0.0, 0.0, 1.0, null), 0, null);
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
        this.cm.__add((__anon_16127).bind(__ClosureCtx_6844.Ctx(hero, t, xOff)), 0, null);
        this.cm.__add(() -> hero.onTeleportation(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, true), 0, null);
        this.cm.__add(() -> {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.x -= Math.cos(tang) * 100.0;
        return;
    }, 0, null);
        this.cm.__add(() -> {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.y -= Math.sin(tang) * 100.0;
        return;
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.5, 1.0, 1.0), 0, null);
        if (onComplete != null) {
            this.cm.__add(() -> onComplete(), 0, null);
        }
        this.cm.__add(__anon_16134, 200, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithoutStateAnims("secretPortal", 23), 0, null);
        this.cm.__add(__anon_16136, 150, null);
        this.cm.__add(() -> hero.spr.get_anim().unsuspend(), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> hero.disableRepellingForS(1.0, true), 0, null);
        this.cm.__add(__anon_16140, 50, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        if (onEnd != null) {
            this.cm.__add(() -> onEnd(), 0, null);
        }
    }

    public static function __anon_16113(hero: __ClosureCtx_6970): Void {
        var var8: Int;
        var var40: Int;
        var var2: cine.SubTeleportation = (switch (hero) { case __ClosureCtx_6970.Ctx(_, _, __param): __param; });
        var var3: en.Hero = (switch (hero) { case __ClosureCtx_6970.Ctx(__param, _, _): __param; });
        var var18: Float = ((switch (hero) { case __ClosureCtx_6970.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6970.Ctx(_, __param, _): __param; }).xr) * 24.0;
        if ((switch (hero) { case __ClosureCtx_6970.Ctx(__param, _, _): __param; }) == null) {
            var8 = (switch (hero) { case __ClosureCtx_6970.Ctx(_, __param, _): __param; }).dir;
        } else {
            var var25: Float = (switch (hero) { case __ClosureCtx_6970.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6970.Ctx(_, __param, _): __param; }).xr;
            var8 = (((switch (hero) { case __ClosureCtx_6970.Ctx(__param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6970.Ctx(__param, _, _): __param; }).xr) * 24.0 < var25 * 24.0 ? -1 : 1);
        }
        var var37: Float = var18 + 15 * var8;
        if ((switch (hero) { case __ClosureCtx_6970.Ctx(_, __param, _): __param; }) == null) {
            var40 = (switch (hero) { case __ClosureCtx_6970.Ctx(__param, _, _): __param; }).dir;
        } else {
            var var46: Float = (switch (hero) { case __ClosureCtx_6970.Ctx(__param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6970.Ctx(__param, _, _): __param; }).xr;
            var40 = (((switch (hero) { case __ClosureCtx_6970.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6970.Ctx(_, __param, _): __param; }).xr) * 24.0 < var46 * 24.0 ? -1 : 1);
        }
        var2.heroWalkUntil(var3, var37, var40, () -> (switch (hero) { case __ClosureCtx_6970.Ctx(_, _, __param): __param; }).cm.signal(null));
    }

    public static function __anon_16115(): Void {
    }

    public static function __anon_16117(): Void {
    }

    public static function __anon_16120(): Void {
    }

    public static function __anon_16127(hero: __ClosureCtx_6844): Void {
        (switch (hero) { case __ClosureCtx_6844.Ctx(__param, _, _): __param; }).setPosCase((switch (hero) { case __ClosureCtx_6844.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6844.Ctx(_, _, __param): __param; }), (switch (hero) { case __ClosureCtx_6844.Ctx(_, __param, _): __param; }).cy, null, null);
    }

    public static function __anon_16134(): Void {
    }

    public static function __anon_16136(): Void {
    }

    public static function __anon_16140(): Void {
    }
}

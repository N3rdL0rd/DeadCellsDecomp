// This file has been completely decompiled.
package cine;

import level.LevelMap;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.__ClosureCtx_6412;
import tool.Cooldown.__ClosureCtx_6417;
import tool.Cooldown.__ClosureCtx_6419;
class EntranceTeleportation extends GameCinematic {
    public function new(hero: en.Hero, teleporter: Entity, t: tool.CPoint, map: LevelMap, linkId: Null<Int>) {
        super();
        var c: Int = 16101164;
        var tDir: Int = (teleporter.cx < t.cx ? 1 : -1);
        var endAnim: (Void -> Void) = (__anon_12683).bind(__ClosureCtx_6412.Ctx(hero, teleporter, t, c, this));
        var loadSubLevel: (Void -> Void) = () -> {
        pr.Game.ME.activateSubLevel(map, linkId, true, false);
        hero.setPosCase(t.cx, t.cy, null, null);
        Main.ME.fadeOut(0.5);
        endAnim();
        return;
    };
        if (map != null && linkId != null) {
            this.cm.__beginNewQueue();
            this.cm.__add((__anon_12709).bind(__ClosureCtx_6417.Ctx(hero, teleporter, this)), 0, null);
            this.cm.__add(__anon_12711, 0, "");
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rune_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
            this.cm.__add(__anon_12713, 200, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.stopTracking(), 0, null);
            this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("secretPortal", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.4;
        }
    }, 0, null);
            this.cm.__add(__anon_12716, 500, null);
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
            this.cm.__add((__anon_12718).bind(__ClosureCtx_6419.Ctx(this, loadSubLevel)), 0, null);
        } else {
            this.cm.__beginNewQueue();
            this.cm.__add((__anon_12699).bind(__ClosureCtx_6417.Ctx(hero, teleporter, this)), 0, null);
            this.cm.__add(__anon_12701, 0, "");
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rune_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
            this.cm.__add(__anon_12703, 200, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.stopTracking(), 0, null);
            this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("secretPortal", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.4;
        }
    }, 0, null);
            this.cm.__add(__anon_12706, 500, null);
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
            this.cm.__add(() -> endAnim(), 0, null);
        }
    }

    public static function __anon_12683(hero: __ClosureCtx_6412): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).cd;
        var var24: Float = Math.ffloor(0.5 * (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1128267776);
        if (get2 == null || var24 >= get2.frames || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1128267776, var24);
                    cd2.fastCheck.set(1128267776, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__beginNewQueue();
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(() -> pr.Game.ME.curLevel.fx.electricPillar(((switch (hero) { case __ClosureCtx_6412.Ctx(_, __param, _, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6412.Ctx(_, __param, _, _, _): __param; }).xr) * 24.0, ((switch (hero) { case __ClosureCtx_6412.Ctx(_, __param, _, _, _): __param; }).cy + (switch (hero) { case __ClosureCtx_6412.Ctx(_, __param, _, _, _): __param; }).yr) * 24.0, 24.0, 60.0, 2071776), 0, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(() -> pr.Game.ME.curLevel.fx.handClap(((switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).dir * 6, ((switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).cy + (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).yr) * 24.0 - 50.0), 0, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(() -> (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).spr.get_anim().suspend(), 0, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(() -> pr.Game.ME.curLevel.fx.customMask(59537, 1.0, 0.0, 0.0, 1.0, null), 0, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(() -> (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).onTeleportation(), 0, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(() -> pr.Game.ME.curLevel.viewport.track((switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }), true), 0, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(__anon_12690, 100, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(function() {
        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        var var20: Float = (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).xr;
        var var33: Float = ((switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).cy + (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).yr) * 24.0 - (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).hei * 0.5;
        var var39: Float = ((switch (hero) { case __ClosureCtx_6412.Ctx(_, _, __param, _, _): __param; }).cx + 0.5) * 24.0;
        var var44: Int = ((switch (hero) { case __ClosureCtx_6412.Ctx(_, _, __param, _, _): __param; }).cy + 1) * 24;
        var var47: Float = (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).hei * 0.5;
        curLevelFx.entityTeleport(var20 * 24.0, var33, var39, var44 - var47, (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, __param, _): __param; }));
    }, 0, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(() -> (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).spr.get_anim().stopWithoutStateAnims("secretPortal", 23), 0, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(__anon_12693, 150, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(() -> (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).spr.get_anim().unsuspend(), 0, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(() -> (switch (hero) { case __ClosureCtx_6412.Ctx(__param, _, _, _, _): __param; }).spr.get_anim().stopWithStateAnims(), 0, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(__anon_12696, 50, null);
        (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).cm.__add(() -> (switch (hero) { case __ClosureCtx_6412.Ctx(_, _, _, _, __param): __param; }).destroyed = true, 0, null);
    }

    public static function __anon_12690(): Void {
    }

    public static function __anon_12693(): Void {
    }

    public static function __anon_12696(): Void {
    }

    public static function __anon_12699(hero: __ClosureCtx_6417): Void {
        var var8: Int;
        var var40: Int;
        var var2: cine.EntranceTeleportation = (switch (hero) { case __ClosureCtx_6417.Ctx(_, _, __param): __param; });
        var var3: en.Hero = (switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; });
        var var18: Float = ((switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).xr) * 24.0;
        if ((switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; }) == null) {
            var8 = (switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).dir;
        } else {
            var var25: Float = (switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).xr;
            var8 = (((switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; }).xr) * 24.0 < var25 * 24.0 ? -1 : 1);
        }
        var var37: Float = var18 + 15 * var8;
        if ((switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }) == null) {
            var40 = (switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; }).dir;
        } else {
            var var46: Float = (switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; }).xr;
            var40 = (((switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).xr) * 24.0 < var46 * 24.0 ? -1 : 1);
        }
        var2.heroWalkUntil(var3, var37, var40, () -> (switch (hero) { case __ClosureCtx_6417.Ctx(_, _, __param): __param; }).cm.signal(null));
    }

    public static function __anon_12701(): Void {
    }

    public static function __anon_12703(): Void {
    }

    public static function __anon_12706(): Void {
    }

    public static function __anon_12709(hero: __ClosureCtx_6417): Void {
        var var8: Int;
        var var40: Int;
        var var2: cine.EntranceTeleportation = (switch (hero) { case __ClosureCtx_6417.Ctx(_, _, __param): __param; });
        var var3: en.Hero = (switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; });
        var var18: Float = ((switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).xr) * 24.0;
        if ((switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; }) == null) {
            var8 = (switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).dir;
        } else {
            var var25: Float = (switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).xr;
            var8 = (((switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; }).xr) * 24.0 < var25 * 24.0 ? -1 : 1);
        }
        var var37: Float = var18 + 15 * var8;
        if ((switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }) == null) {
            var40 = (switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; }).dir;
        } else {
            var var46: Float = (switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6417.Ctx(__param, _, _): __param; }).xr;
            var40 = (((switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6417.Ctx(_, __param, _): __param; }).xr) * 24.0 < var46 * 24.0 ? -1 : 1);
        }
        var2.heroWalkUntil(var3, var37, var40, () -> (switch (hero) { case __ClosureCtx_6417.Ctx(_, _, __param): __param; }).cm.signal(null));
    }

    public static function __anon_12711(): Void {
    }

    public static function __anon_12713(): Void {
    }

    public static function __anon_12716(): Void {
    }

    public static function __anon_12718(arg0: __ClosureCtx_6419): Void {
        Main.ME.fadeIn(null, null, 0.5, () -> (switch (arg0) { case __ClosureCtx_6419.Ctx(__param, _): __param; }).delayer.addF(null, (switch (arg0) { case __ClosureCtx_6419.Ctx(_, __param): __param; }), 1.0));
    }
}

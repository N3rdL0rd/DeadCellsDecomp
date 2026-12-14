// This file has been completely decompiled.
package cine;

import tool.Cooldown.__ClosureCtx_5950;
import tool.Cooldown.__ClosureCtx_5953;
class CliffEntranceDiscreetDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.inter.exit.RockDoorWithCultistStatues, onWonder: (Void -> Void)) {
        var sfx: hxd.res.Sound;
        super();
        if (Std.is(door, en.inter.exit.BgDoor)) {
            sfx = (cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/daily_endbonus.wav", hxd.res.Sound) : hxd.res.Sound);
        } else {
            sfx = (cast hxd.Res.get_loader().loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntilEntity(hero, door, 19.200000000000003, 2.0, null), 0, null);
        this.cm.__add(__anon_10259, 0, "");
        this.cm.__add(() -> hero.spr.get_anim().play("knocking", null, null).loop(null), 0, null);
        this.cm.__add((__anon_10261).bind(__ClosureCtx_5950.Ctx(sfx, this)), 0, null);
        this.cm.__add(() -> this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 0.25), 600, null), 0, null);
        this.cm.__add((__anon_10265).bind(__ClosureCtx_5953.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_10267).bind(__ClosureCtx_5950.Ctx(sfx, this)), 0, null);
        this.cm.__add(() -> this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 0.25), 850, null), 0, null);
        this.cm.__add((__anon_10271).bind(__ClosureCtx_5953.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_10273).bind(__ClosureCtx_5950.Ctx(sfx, this)), 0, null);
        this.cm.__add(() -> this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.6, 0.5), 1200, null), 0, null);
        this.cm.__add((__anon_10277).bind(__ClosureCtx_5953.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_10279, 1300, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(__anon_10281, 500, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("what", null, null), 0, null);
        if (onWonder != null) {
            this.cm.__add(() -> onWonder(), 0, null);
        }
        this.cm.__add(__anon_10285, 1000, null);
        this.cm.__add(() -> this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0 - 54.0, 1, 2.0, null), 0, null);
        this.cm.__add(__anon_10287, 0, "");
        this.cm.__add(() -> hero.spr.get_anim().play("idleRemain", null, null).play("remain", 99999, true), 0, null);
        this.cm.__add(__anon_10289, 1000, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown;
        var heroCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var get4: String = Lang.t.get("Comdemned to protect our dead.", null);
        if (hero.life > 0 && !hero.destroyed) {
            hero.say(get4, null, null, null);
            if (hero.lastSay != null) {
                heroCd = hero.cd;
                heroCd2 = hero.cd;
                get2 = hero.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / hero.cd.baseFps * 0.7 * heroCd2.baseFps * 1000.0) / 1000.0;
                get3 = heroCd.fastCheck.get(226492416);
                if (get3 == null || var37 >= get3.frames || !false) {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            heroCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            heroCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            heroCd.fastCheck.set(226492416, cdInst);
                            heroCd.cdList.push(cdInst);
                        }
                    }
                }
                hero.lastSay.hideBg();
                hero.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
        this.cm.__add(__anon_10291, 4000, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown;
        var heroCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var get4: String = Lang.t.get("The wardens will recognize their own.", null);
        if (hero.life > 0 && !hero.destroyed) {
            hero.say(get4, null, null, null);
            if (hero.lastSay != null) {
                heroCd = hero.cd;
                heroCd2 = hero.cd;
                get2 = hero.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / hero.cd.baseFps * 0.7 * heroCd2.baseFps * 1000.0) / 1000.0;
                get3 = heroCd.fastCheck.get(226492416);
                if (get3 == null || var37 >= get3.frames || !false) {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            heroCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            heroCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            heroCd.fastCheck.set(226492416, cdInst);
                            heroCd.cdList.push(cdInst);
                        }
                    }
                }
                hero.lastSay.hideBg();
                hero.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
        this.cm.__add(__anon_10293, 4000, null);
        this.cm.__add(() -> hero.spr.get_anim().play("remainIdle", null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("what", null, null), 0, null);
        this.cm.__add(__anon_10297, 1000, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_10259(): Void {
    }

    public static function __anon_10261(sfx: __ClosureCtx_5950): Void {
        (switch (sfx) { case __ClosureCtx_5950.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((switch (sfx) { case __ClosureCtx_5950.Ctx(__param, _): __param; }), 0.8, null, null), 600, null);
    }

    public static function __anon_10265(hero: __ClosureCtx_5953): Void {
        (switch (hero) { case __ClosureCtx_5953.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.fx.knockDoor(((switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).dir * 20, ((switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).cy + (switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).yr) * 24.0 - 60.0, -(switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).dir), 600, null);
    }

    public static function __anon_10267(sfx: __ClosureCtx_5950): Void {
        (switch (sfx) { case __ClosureCtx_5950.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((switch (sfx) { case __ClosureCtx_5950.Ctx(__param, _): __param; }), 0.6, null, null), 850, null);
    }

    public static function __anon_10271(hero: __ClosureCtx_5953): Void {
        (switch (hero) { case __ClosureCtx_5953.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.fx.knockDoor(((switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).dir * 20, ((switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).cy + (switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).yr) * 24.0 - 60.0, -(switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).dir), 850, null);
    }

    public static function __anon_10273(sfx: __ClosureCtx_5950): Void {
        (switch (sfx) { case __ClosureCtx_5950.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((switch (sfx) { case __ClosureCtx_5950.Ctx(__param, _): __param; }), 0.7, null, null), 1200, null);
    }

    public static function __anon_10277(hero: __ClosureCtx_5953): Void {
        (switch (hero) { case __ClosureCtx_5953.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.fx.knockDoor(((switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).dir * 20, ((switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).cy + (switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).yr) * 24.0 - 60.0, -(switch (hero) { case __ClosureCtx_5953.Ctx(__param, _): __param; }).dir), 1200, null);
    }

    public static function __anon_10279(): Void {
    }

    public static function __anon_10281(): Void {
    }

    public static function __anon_10285(): Void {
    }

    public static function __anon_10287(): Void {
    }

    public static function __anon_10289(): Void {
    }

    public static function __anon_10291(): Void {
    }

    public static function __anon_10293(): Void {
    }

    public static function __anon_10297(): Void {
    }
}

// This file has been completely decompiled.
package cine;

import libs.Cooldown;
import libs.Cooldown.__ClosureCtx_6581;
import libs.Cooldown.CdInst;
class GotoClockTower extends GameCinematic {
    public var hero: en.Hero;

    public function new(hero: en.Hero) {
        super();
        this.hero = hero;
        var portal: Array<en.inter.Portal> = ([] : Array<en.inter.Portal>);
        this.cm.__beginNewQueue();
        this.cm.__add(() -> hero.cancelVelocities(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/clock_bell2.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, cast 1, null), 0, null);
        this.cm.__add((__anon_13756).bind(__ClosureCtx_6581.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_13758).bind(__ClosureCtx_6581.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_13760, 1000, null);
        this.cm.__add(() -> {
        var portal_: en.inter.Portal = new en.inter.Portal(hero._level, hero.cx, hero.cy, null, false);
        portal_.init();
        var var10: Array<en.inter.Portal> = portal;
        var10[0] = portal_;
        return;
    }, 0, null);
        this.cm.__add(() -> portal[0].setPosPixel((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 + 10.0), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_assassin_portal_open.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.portalStart((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041, 16301458), 0, null);
        this.cm.__add(() -> portal[0].lightVisible = true, 0, null);
        this.cm.__add(__anon_13766, 1100, null);
        this.cm.__add(() -> hero.spr.get_anim().play("travolta", null, null), 0, null);
        this.cm.__add(() -> portal[0].show(), 0, null);
        this.cm.__add(__anon_13769, 800, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(503316480);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(503316480, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(503316480, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(503316480);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${503316480}): cooldown ${503316480} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(() -> hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye, 0, null);
        this.cm.__add(__anon_13772, 800, null);
        this.cm.__add(() -> portal[0].close(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.portalEnd((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041), 0, null);
        this.cm.__add(__anon_13775, 2000, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        cine.LevelTransition.gotoNoLoading("TopClockTower");
    }

    public override function update(): Void {
        super.update();
        if (this.cd.fastCheck.exists(503316480)) {
            this.hero.set_sprAlpha(this.cd._getRatio(503316480));
        }
    }

    public static function __anon_13756(hero: __ClosureCtx_6581): Void {
        (switch (hero) { case __ClosureCtx_6581.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.fx.attackAnnounce((switch (hero) { case __ClosureCtx_6581.Ctx(__param, _): __param; })), 300, null);
    }

    public static function __anon_13758(hero: __ClosureCtx_6581): Void {
        (switch (hero) { case __ClosureCtx_6581.Ctx(_, __param): __param; }).cm.__addParallel(() -> (switch (hero) { case __ClosureCtx_6581.Ctx(__param, _): __param; }).spr.get_anim().play("what", null, null), 600, null);
    }

    public static function __anon_13760(): Void {
    }

    public static function __anon_13766(): Void {
    }

    public static function __anon_13769(): Void {
    }

    public static function __anon_13772(): Void {
    }

    public static function __anon_13775(): Void {
    }
}

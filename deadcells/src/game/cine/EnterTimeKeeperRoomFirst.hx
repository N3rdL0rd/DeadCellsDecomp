// This file has been completely decompiled.
package cine;

import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import level.disp.TopClockTower;
import libs.Cooldown.__ClosureCtx_6398;
import libs.Cooldown.__ClosureCtx_6409;
class EnterTimeKeeperRoomFirst extends GameCinematic {
    public var boss: en.mob.boss.TimeKeeper;
    public var hero: en.Hero;

    public function new(_hero: en.Hero) {
        super();
        this.hero = _hero;
        var game: pr.Game = pr.Game.ME;
        this.boss = (cast this.hero._level.boss : en.mob.boss.TimeKeeper);
        this.hero.cancelVelocities();
        this.hero.resetTpItems();
        for (e in (cast pr.Level.inlineL41(this.boss._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            e.destroy();
        }
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(this.hero._level.entitiesByClass, 30847);
        var topClockDisp: TopClockTower = (cast this.boss._level.lDisp : TopClockTower);
        var timeToFly: Array<Float> = [0.0];
        var portal: Array<en.inter.Portal> = ([] : Array<en.inter.Portal>);
        this.cm.__beginNewQueue();
        this.cm.__add(function() {
        var arg0Boss: en.mob.boss.TimeKeeper = this.boss;
        if (arg0Boss.onDirChange != null && arg0Boss.dir != -1) {
            arg0Boss.onDirChange(-1);
        }
        arg0Boss.dir = -1;
    }, 0, null);
        this.cm.__add(() -> this.hero.cancelVelocities(), 0, null);
        this.cm.__add(() -> this.hero.lookAt(this.boss), 0, null);
        this.cm.__add(() -> HUD.ME.hide(null), 0, null);
        if (bossDoors.length > 0) {
            for (e1 in bossDoors) {
                this.cm.__add((__anon_12616).bind(__ClosureCtx_6398.Ctx(this, e1)), 0, null);
            }
        }
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(511705088);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(511705088, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(511705088, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(511705088);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${511705088}): cooldown ${511705088} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(__anon_12619, 500, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.stopTracking(), 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        pr.Game.ME.curLevel.viewport.goTo(1560.0, (arg0Hero.cy + arg0Hero.yr) * 24.0 - arg0Hero.hei * 0.5, null);
    }, 0, null);
        this.cm.__add(__anon_12622, 500, null);
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "VOUS!!!", null), null, null, null), 0, null);
        this.cm.__add(() -> Audio.ME.playSpeechEvent((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady_shout.wav", hxd.res.Sound) : hxd.res.Sound), null, null), 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("show", null, null), 0, null);
        this.cm.__add(__anon_12626, 0, "");
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Vous avez finalement réussi à détruire toutes les possibilités pour nous sauver du mal-être...", null), null, null, null), 0, null);
        this.cm.__add(__anon_12628, 0, "");
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Tous ces efforts permanents que je fais pour contenir ce fléau sont vains...", null), null, null, null), 0, null);
        this.cm.__add(__anon_12630, 0, "");
        this.cm.__add(() -> this.boss.spr.get_anim().play("show", null, null), 0, null);
        this.cm.__add(() -> Audio.ME.playSpeechEvent((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady_shout.wav", hxd.res.Sound) : hxd.res.Sound), null, null), 0, null);
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "PAR VOTRE FAUTE !", null), null, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(1.3, 1.3, 0.5), 0, null);
        this.cm.__add(__anon_12635, 1500, null);
        this.cm.__add(() -> this.boss.closeSay(), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("what", null, null), 0, null);
        this.cm.__add(__anon_12638, 1000, null);
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Je n'ai plus le choix, je vais devoir faire quelques changements...", null), null, null, null), 0, null);
        this.cm.__add(__anon_12640, 3000, null);
        this.cm.__add(() -> this.boss.closeSay(), 0, null);
        this.cm.__add(function() {
        var reverse2: AnimManager = this.boss.spr.get_anim().play("castIdle", null, null).reverse();
        reverse2.play("cast", 1, true);
        reverse2.loop(null);
    }, 0, null);
        this.cm.__add(__anon_12643, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_assassin_clock_start.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> Audio.ME.overrideMusic((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_assassin_clock_loop.wav", hxd.res.Sound) : hxd.res.Sound), null, null), 0, null);
        this.cm.__add(() -> topClockDisp.speedMult = -200.0, 0, null);
        this.cm.__add(__anon_12647, 600, null);
        this.cm.__add(() -> {
        var portal2: en.inter.Portal = new en.inter.Portal(this.hero._level, this.hero.cx - 2, this.hero.cy, null, false);
        portal2.init();
        var var11: Array<en.inter.Portal> = portal;
        var11[0] = portal2;
        return;
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_assassin_portal_open.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.portalStart((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041, 16301458), 0, null);
        this.cm.__add(() -> portal[0].lightVisible = true, 0, null);
        this.cm.__add(__anon_12652, 1100, null);
        this.cm.__add(() -> portal[0].show(), 0, null);
        this.cm.__add(__anon_12654, 800, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("castIdle", null, null).onEnd(() -> this.cm.signal("anim")), 0, null);
        this.cm.__add(__anon_12657, 0, "anim");
        this.cm.__add(function() {
        var var38: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var22: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(515899392);
        if (var8 == null || var22 >= var8.frames || !false) {
            if (var22 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(515899392, true);
                if (var8 != null) {
                    var8.frames = var22;
                } else {
                    arg0Cd.cdList.push(new CdInst(515899392, var22));
                }
            }
            if (null != null) {
                if (var22 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var38 = arg0Cd._getCdObject(515899392);
                    if (var38 == null) {
                        throw 'cannot bind onComplete(${515899392}): cooldown ${515899392} isn\'t running';
                    }
                    var38.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("run", null, null), 0, null);
        this.cm.__add(__anon_12660, 1000, null);
        this.cm.__add(() -> this.boss.spr.get_anim().play("spartanKick", null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_assassin_kick.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12663, 200, null);
        this.cm.__add(function() {
        var play2: AnimManager = this.hero.spr.get_anim().play("lethalHit", null, null);
        play2.play("lethalFall", 1, true);
        play2.loop(null);
    }, 0, null);
        this.cm.__add(() -> this.hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye, 0, null);
        this.cm.__add(() -> {
        var var26: Float = (portal[0].cx + portal[0].xr) * 24.0 / 24.0;
        var heroCx: Int = this.hero.cx;
        var heroXr: Float = this.hero.xr;
        var var37: Float = Math.abs((var26 - (heroCx + heroXr - 0.5)) / 18.0);
        var var13: Array<Float> = timeToFly;
        var13[0] = var37;
        return;
    }, 0, null);
        this.cm.__add(() -> {
        var var47: CdInst;
        var cd2: Cooldown = this.cd;
        var var30: Float = Math.ffloor(timeToFly[0] * this.cd.baseFps * 1000.0) / 1000.0;
        var var13: CdInst = cd2._getCdObject(520093696);
        if (var13 == null || var30 >= var13.frames || !false) {
            if (var30 <= 0.0) {
                if (var13 != null) {
                    cd2.cdList.remove(var13);
                    var13.frames = 0.0;
                    var13.cb = null;
                    cd2.fastCheck.remove(var13.k);
                }
            } else {
                cd2.fastCheck.set(520093696, true);
                if (var13 != null) {
                    var13.frames = var30;
                } else {
                    cd2.cdList.push(new CdInst(520093696, var30));
                }
            }
            if (null != null) {
                if (var30 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var47 = cd2._getCdObject(520093696);
                    if (var47 == null) {
                        throw 'cannot bind onComplete(${520093696}): cooldown ${520093696} isn\'t running';
                    }
                    var47.cb = null;
                }
            }
        }
        return;
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_assassin_teleport.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12669, 100, null);
        this.cm.__add(() -> this.hero.hasGravity = false, 0, null);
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
        this.cm.__add(__anon_12672, 1200, null);
        this.cm.__add(() -> portal[0].close(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.portalEnd((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041), 0, null);
        this.cm.__add(__anon_12675, 800, null);
        this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Non mais ho !", null), null, null, null), 0, null);
        this.cm.__add(__anon_12677, 2000, null);
        this.cm.__add(() -> this.boss.closeSay(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        this.onDisposeCb = (__anon_12680).bind(__ClosureCtx_6409.Ctx(game, this));
    }

    public override function update(): Void {
        super.update();
        if (this.cd.fastCheck.exists(511705088)) {
            this.hero.dx = 0.3 * this.hero.dir;
        }
        if (this.cd.fastCheck.exists(515899392)) {
            this.boss.dx = 0.4 * this.boss.dir;
        }
        if (this.cd.fastCheck.exists(520093696)) {
            this.hero.dx = -0.6;
            this.hero.dy = -0.3;
        }
        if (this.cd.fastCheck.exists(503316480)) {
            this.hero.set_sprAlpha(this.cd._getRatio(503316480));
        }
    }

    public static function __anon_12616(arg0: __ClosureCtx_6398): Void {
        (switch (arg0) { case __ClosureCtx_6398.Ctx(_, __param): __param; }).closeAndLock(function() {
        if ((switch (arg0) { case __ClosureCtx_6398.Ctx(_, __param): __param; }).isMain) {
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
            (switch (arg0) { case __ClosureCtx_6398.Ctx(__param, _): __param; }).hero.lookAt((switch (arg0) { case __ClosureCtx_6398.Ctx(_, __param): __param; }));
            pr.Game.ME.curLevel.fx.attackAnnounce((switch (arg0) { case __ClosureCtx_6398.Ctx(__param, _): __param; }).hero);
        }
    });
    }

    public static function __anon_12619(): Void {
    }

    public static function __anon_12622(): Void {
    }

    public static function __anon_12626(): Void {
    }

    public static function __anon_12628(): Void {
    }

    public static function __anon_12630(): Void {
    }

    public static function __anon_12635(): Void {
    }

    public static function __anon_12638(): Void {
    }

    public static function __anon_12640(): Void {
    }

    public static function __anon_12643(): Void {
        var var1: Null<Float> = 0.75;
        var var3: Null<Float> = 0.5;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16777215, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_12647(): Void {
    }

    public static function __anon_12652(): Void {
    }

    public static function __anon_12654(): Void {
    }

    public static function __anon_12657(): Void {
    }

    public static function __anon_12660(): Void {
    }

    public static function __anon_12663(): Void {
    }

    public static function __anon_12669(): Void {
    }

    public static function __anon_12672(): Void {
    }

    public static function __anon_12675(): Void {
    }

    public static function __anon_12677(): Void {
    }

    public static function __anon_12680(game: __ClosureCtx_6409): Void {
        (switch (game) { case __ClosureCtx_6409.Ctx(_, __param): __param; }).checkForSpeedrun(function() {
        (switch (game) { case __ClosureCtx_6409.Ctx(__param, _): __param; }).user.endMainGame();
        (switch (game) { case __ClosureCtx_6409.Ctx(__param, _): __param; }).user.story.counters.set("kickedBackByBerserk", 1);
        Main.ME.writeSave();
        Main.ME.launchGame(LaunchMode.NewGame((switch (game) { case __ClosureCtx_6409.Ctx(__param, _): __param; }).data.cgData != null, (switch (game) { case __ClosureCtx_6409.Ctx(__param, _): __param; }).data._twitchMode), true, 1.5);
    });
    }
}

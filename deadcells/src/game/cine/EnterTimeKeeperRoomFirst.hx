// This file has been completely decompiled.
package cine;

import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import level.disp.TopClockTower;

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
        for (e in this.boss._level.getEntities(en.Bullet)) {
            e.destroy();
        }
        var bossDoors: Array<en.inter.door.BossDoor> = this.hero._level.getEntities(en.inter.door.BossDoor);
        var topClockDisp: TopClockTower = (cast this.boss._level.lDisp : TopClockTower);
        var timeToFly: Float = 0.0;
        var portal: Array<en.inter.Portal> = ([] : Array<en.inter.Portal>);
        this.cm.create({
            this.boss.dir = -1;
            this.hero.cancelVelocities();
            this.hero.lookAt(this.boss);
            HUD.ME.hide(null);
            if (bossDoors.length > 0) {
                for (e in bossDoors) {
                    e.closeAndLock(function() {
                        if (e.isMain) {
                            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
                            this.hero.lookAt(e);
                            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
                        }
                    });
                }
            }
            this.cd.setS("coming", 0.4, true, null);
            500;
            pr.Game.ME.curLevel.viewport.stopTracking();
            pr.Game.ME.curLevel.viewport.goTo(1560.0, this.hero.getCenterY(), null);
            500;
            this.boss.say(Lang.t._("VOUS!!!"), null, null, null);
            Audio.ME.playSpeechEvent(hxd.Res.sfx.npc.npc_speech_lady_shout, null, null);
            this.boss.spr.get_anim().play("show", null, null);
            end;
            this.boss.say(Lang.t._("Vous avez finalement réussi à détruire toutes les possibilités pour nous sauver du mal-être..."), null, null, null);
            end;
            this.boss.say(Lang.t._("Tous ces efforts permanents que je fais pour contenir ce fléau sont vains..."), null, null, null);
            end;
            this.boss.spr.get_anim().play("show", null, null);
            Audio.ME.playSpeechEvent(hxd.Res.sfx.npc.npc_speech_lady_shout, null, null);
            this.boss.say(Lang.t._("PAR VOTRE FAUTE !"), null, null, null);
            pr.Game.ME.curLevel.viewport.shakeS(1.3, 1.3, 0.5);
            1500;
            this.boss.closeSay();
            this.hero.spr.get_anim().play("what", null, null);
            1000;
            this.boss.say(Lang.t._("Je n'ai plus le choix, je vais devoir faire quelques changements..."), null, null, null);
            3000;
            this.boss.closeSay();
            @:step {
                var reverse: AnimManager = this.boss.spr.get_anim().play("castIdle", null, null).reverse();
                reverse.chain("cast");
                reverse.loop(null);
            };
            pr.Game.ME.curLevel.fx.flashMask(16777215, 0.75, 0.5);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_assassin_clock_start, null, null, null);
            Audio.ME.overrideMusic(hxd.Res.sfx.cine.rtc_assassin_clock_loop, null, null);
            topClockDisp.speedMult = -200.0;
            600;
            @:step {
                var portal2: en.inter.Portal = new en.inter.Portal(this.hero._level, this.hero.cx - 2, this.hero.cy, null, false);
                portal2.init();
                var portal3: Array<en.inter.Portal> = portal;
                portal3[0] = portal2;
            };
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_assassin_portal_open, null, null, null);
            pr.Game.ME.curLevel.fx.portalStart((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041, 16301458);
            portal[0].lightVisible = true;
            1100;
            portal[0].show();
            800;
            this.boss.spr.get_anim().play("castIdle", null, null).onEnd(() -> this.cm.signal("anim"));
            end("anim");
            @:step {
                var arg0Cd: Cooldown = this.cd;
                arg0Cd.setF("bossRunning", this.cd.baseFps, true, null);
            };
            this.boss.spr.get_anim().play("run", null, null);
            1000;
            this.boss.spr.get_anim().play("spartanKick", null, null);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_assassin_kick, null, null, null);
            200;
            @:step {
                var play: AnimManager = this.hero.spr.get_anim().play("lethalHit", null, null);
                play.chain("lethalFall");
                play.loop(null);
            };
            this.hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye;
            @:step {
                var targetCellX: Float = (portal[0].cx + portal[0].xr) * 24.0 / 24.0;
                var heroCx: Int = this.hero.cx;
                var heroXr: Float = this.hero.xr;
                var timeToFly2: Float = Math.abs((targetCellX - (heroCx + heroXr - 0.5)) / 18.0);
                timeToFly = timeToFly2;
            };
            @:step {
                var cd2: Cooldown = this.cd;
                cd2.setF("takePortal", timeToFly * this.cd.baseFps, true, null);
            };
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_assassin_teleport, null, null, null);
            100;
            this.hero.hasGravity = false;
            @:step {
                var arg0Cd: Cooldown = this.cd;
                arg0Cd.setF("fadeOut", 0.5 * this.cd.baseFps, true, null);
            };
            1200;
            portal[0].close();
            pr.Game.ME.curLevel.fx.portalEnd((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041);
            800;
            this.boss.say(Lang.t._("Non mais ho !"), null, null, null);
            2000;
            this.boss.closeSay();
            this.destroyed = true;
        });
        this.onDisposeCb = function(): Void {
        this.checkForSpeedrun(function() {
        game.user.endMainGame();
        game.user.story.counters.set("kickedBackByBerserk", 1);
        Main.ME.writeSave();
        Main.ME.launchGame(LaunchMode.NewGame(game.data.cgData != null, game.data._twitchMode), true, 1.5);
    });
        };
    }

    public override function update(): Void {
        super.update();
        if (this.cd.has("coming")) {
            this.hero.dx = 0.3 * this.hero.dir;
        }
        if (this.cd.has("bossRunning")) {
            this.boss.dx = 0.4 * this.boss.dir;
        }
        if (this.cd.has("takePortal")) {
            this.hero.dx = -0.6;
            this.hero.dy = -0.3;
        }
        if (this.cd.has("fadeOut")) {
            this.hero.set_sprAlpha(this.cd._getRatio(libs.Cooldown.getKey("fadeOut")));
        }
    }
}

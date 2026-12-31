// This file has been completely decompiled.
package cine;

import level.LevelMap;
import ui.HUD;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class ExitLevelBarque extends GameCinematic {
    public var hero: en.Hero;
    public var barque: en.inter.exit.FisherBarqueExit;
    public var commonDx: Float;

    public function new(game: pr.Game, hero: en.Hero, barqueExit: en.inter.exit.FisherBarqueExit, to: String) {
        this.commonDx = 0.0;
        super();
        this.hero = hero;
        this.barque = barqueExit;
        var nextMusic: String = (cast Data.level.byId.get(to) : Rows.LevelRow2).props.musicLoop;
        var vpRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = hero._level.map.viewportRect;
        this.cm.create({
            HUD.ME.hide(null);
            if (nextMusic == null || !tool.MusicManager.isCurrentMusic(nextMusic)) {
                Audio.ME.stopMusic(1.0);
            }
            hero.collisionMode = CollisionMode.IgnoreWalls;
            hero._level.viewport.track(barqueExit, null);
            this.heroWalkUntil(hero, (barqueExit.cx + barqueExit.xr) * 24.0 + barqueExit.dir * 2 * 24, -barqueExit.dir, () -> this.cm.signal(null));
            end;
            hero.setDepth(Const.DP_FOREGROUND_BG);
            hero._level.viewport.stopTracking();
            this.heroJumpDown(hero);
            500;
            hero.cancelVelocities();
            hero.collisionMode = CollisionMode.IgnoreWalls;
            hero.dir = 1;
            hero.spr.get_anim().play("idle", null, null).loop(null);
            barqueExit.isMoving = true;
            hero.frict = 1.0;
            barqueExit.frict = 1.0;
            this.goToDx(0.5, 2.0);
        });
        this.cm.__add(function(): Void {
        var audioTmp = pr.Game.ME.curLevel.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/cine/fisherman_boat_move.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 3500, null);
        this.cm.__add(function(): Void {
        this.resetHeroBeforeTransition();
    }, 0, null);
        if (to != null) {
            this.cm.__add(function(): Void {
        cine.LevelTransition.goto(to);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public function goToDx(targetDx: Float, inTimeS: Float): Void {
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return this.commonDx;
        }, function(_setV: Dynamic): Void {
            this.commonDx = cast(_setV, Float);
        }, this.commonDx, targetDx, TType.TEaseIn, inTimeS * 1000.0);
        _tween.onUpdate = function(): Float {
            this.hero.dx = this.commonDx;
            return this.barque.dx = this.commonDx;
        };
    }

    public function heroJumpDown(hero: en.Hero): Void {
        var map2: LevelMap = hero._level.map;
        var collData: Int = map2.collisions[hero.cx + (hero.cy + 1) * map2.wid];
        collData = collData | 8;
        var map3: LevelMap = hero._level.map;
        map3.collisions[hero.cx + (hero.cy + 1) * map3.wid] = collData;
        var heroCd: tool.Cooldown = hero.cd;
        heroCd._unsetK(734003200);
        hero.dy = -0.1;
        var curLevelLAudio: level.LevelAudio = pr.Game.ME.curLevel.lAudio;
        var loader = hxd.Res.get_loader();
        curLevelLAudio.playEvent((cast loader.loadCache("sfx/hero/jump_down.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        hero.ignoreGround = { cx: hero.cx, untilY: hero.cy + 2 };
        hero.collisionMode = CollisionMode.Normal;
    }

    public function resetHeroBeforeTransition(): Void {
        this.hero.collisionMode = CollisionMode.Normal;
        this.hero.frict = 0.3;
        this.hero.setDepth(Const.DP_ROOM_MAIN_HERO);
    }
}

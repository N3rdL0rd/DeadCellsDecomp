// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

class EnterRoomDeathBoss extends GameCinematic {
    public function new(hero: en.Hero) {
        super();
        var game: pr.Game = pr.Game.ME;
        var boss: en.mob.boss.death.Death = (cast hero._level.boss : en.mob.boss.death.Death);
        var bossDoors: Array<en.inter.door.BossDoor> = hero._level.getEntities(en.inter.door.BossDoor);
        var forceFields: Array<en.inter.ForceField> = hero._level.getEntities(en.inter.ForceField);
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        hero.resetTpItems();
        if (boss != null) {
            for (e in boss._level.getEntities(en.Bullet)) {
                e.destroy();
            }
            var fxDeath: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath);
            var hSprite: HSprite = fxDeath.h_get("AdeleShadow_background", 0.5, 0.5);
            var shadowSprBack: HSprite = hSprite;
            var hSprite2: HSprite = fxDeath.h_get("AdeleShadow_foreground", 0.5, 0.5);
            var shadowSprFront: HSprite = hSprite2;
            pr.Game.ME.curLevel.scroller.addChildAt(shadowSprBack, Const.DP_BACKGROUND);
            pr.Game.ME.curLevel.scroller.addChildAt(shadowSprFront, Const.DP_FOREGROUND);
            shadowSprBack.set_visible(false);
            shadowSprFront.set_visible(false);
            var langT: GetText = Lang.t;
            var name: String = langT.get(boss.infos.name, null);
            var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
            game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
            var x: Int = Std.int(((Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
            nameBossTxt.x = x;
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            nameBossTxt.y = customStageHeight * 0.18;
            nameBossTxt.alpha = 0.0;
            nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            var roomAt: Room;
            if (hero._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = hero.getLevelMap();
                roomAt = levelMap.getRoomAt(hero.cx, hero.cy);
            }
            var m: Marker = roomAt.getMarker("BossSpot", null, false);
            var roomAt2: Room;
            if (hero._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = hero.getLevelMap();
                roomAt2 = levelMap2.getRoomAt(hero.cx, hero.cy);
            }
            var moveDestX: Int = roomAt2.x + m.cx;
            var roomAt3: Room;
            if (hero._level == null) {
                roomAt3 = null;
            } else {
                var levelMap3: LevelMap = hero.getLevelMap();
                roomAt3 = levelMap3.getRoomAt(hero.cx, hero.cy);
            }
            var moveDestY: Int = roomAt3.y + m.cy;
            this.cm.create({
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_death_intro, cast 1, null, null);
                boss.lookAt(hero);
                HUD.ME.hide(null);
                500;
                pr.Game.ME.curLevel.viewport.goTo(moveDestX * 24, moveDestY * 24, null);
                if (bossDoors.length > 0) {
                    for (e in bossDoors) {
                        e.closeAndLock(function() {
                            if (e.isMain) {
                                pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
                                hero.lookAt(e);
                                pr.Game.ME.curLevel.fx.attackAnnounce(hero);
                            }
                        });
                    }
                }
                1500;
                @:step {
                    var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
                    shadowSprBack.x = curLevelViewport.realX + curLevelViewport.wid * 0.5 + 360.0;
                    shadowSprBack.y = (moveDestY - 1.5) * 24.0;
                };
                shadowSprBack.set_visible(true);
                @:step {
                    var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
                    this.tw.createMs(shadowSprBack.x, curLevelViewport.realX - curLevelViewport.wid * 0.5 - 240.0, 600.0);
                };
                300;
                pr.Game.ME.curLevel.viewport.shakeS(0.7, 0.7, 1.0);
                1000;
                @:step {
                    if (shadowSprBack != null && shadowSprBack.parent != null) {
                        shadowSprBack.parent.removeChild(shadowSprBack);
                    }
                };
                @:step {
                    var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
                    shadowSprFront.x = curLevelViewport.realX - curLevelViewport.wid * 0.5 - 360.0;
                    shadowSprFront.y = moveDestY * 24;
                };
                shadowSprFront.set_visible(true);
                @:step {
                    var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
                    this.tw.createMs(shadowSprFront.x, curLevelViewport.realX + curLevelViewport.wid * 0.5 + 240.0, 750.0);
                };
                300;
                pr.Game.ME.curLevel.viewport.shakeS(1.5, 1.5, 0.7);
                1000;
                @:step {
                    if (shadowSprFront != null && shadowSprFront.parent != null) {
                        shadowSprFront.parent.removeChild(shadowSprFront);
                    }
                };
                boss.get_mvFly().onTargetReached = function() {
                    boss.setPosPixel(moveDestX * 24, (boss.cy + boss.yr) * 24.0);
                    boss.resetMove();
                    this.cm.signal("targetReached");
                };
                boss.move.goto(moveDestX, boss.cy);
                boss.move.speed = 7.0;
                boss.spr.get_anim().play("walk", null, null).loop(null);
                end("targetReached");
                100;
                boss.spr.get_anim().play("taunt_start", null, null).play("taunt_loop", 99999, true);
                this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
                if (boss.infos.props.combatMusic != null) {
                    @:step {
                        var me: Audio = Audio.ME;
                        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
                        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
                    };
                }
                500;
                if (game.isScoring()) {
                    500;
                    this.triggerEliteScoring();
                }
                1500;
                for (e in forceFields) {
                    e.close(null);
                }
                500;
                hero.lookAt(boss);
                boss.spr.get_anim().stopWithStateAnims();
                game.tw.createMs(nameBossTxt.alpha, 0.0, 600.0).end(nameBossTxt.remove);
                pr.Game.ME.curLevel.viewport.track(hero, false);
                HUD.ME.show(null);
                boss.setNemesisTarget(hero);
                boss.unlockAi();
                boss._level.viewport.tweenZoom(1.0, 500.0);
                boss.setReady();
                this.destroyed = true;
            });
        }
    }

    public function triggerEliteScoring(): Void {
        for (es in pr.Game.ME.curLevel.getEntities(en.inter.EliteShrine)) {
            if (!es.used) {
                es.trigger(pr.Game.ME.hero);
            }
        }
    }
}

// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.Room;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
import ui.HUD;

class EnterDualBehemoth extends GameCinematic {
    public var boss: en.mob.boss.Behemoth;
    public var secondBoss: en.mob.boss.Behemoth;

    public function new(hero: en.Hero) {
        super();
        var game: pr.Game = pr.Game.ME;
        var boss3: en.mob.Boss = hero._level.boss;
        this.boss = (cast boss3 : en.mob.boss.Behemoth);
        if (this.boss != null) {
            this.secondBoss = this.boss.bossRushModifiers.bossRushClone;
        }
        var forceFields: Array<en.inter.ForceField> = hero._level.getEntities(en.inter.ForceField);
        hero.mainSkillsManager.cancelMainSkills(tool.mainSkills.Dodge);
        hero.cancelVelocities();
        hero.resetTpItems();
        if (this.boss != null && this.secondBoss != null) {
            for (e in this.boss._level.getEntities(en.Bullet)) {
                e.destroy();
            }
            var langT: GetText = Lang.t;
            var name: String = langT.get(this.boss.infos.name, null);
            var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
            game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var x: Int = Std.int(customStageWidth - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
            nameBossTxt.x = x;
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            nameBossTxt.y = customStageHeight * 0.18;
            nameBossTxt.alpha = 0.0;
            nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            var skipCine: Bool = false;
            this.cm.create({
                this.boss.lookAt(hero);
                HUD.ME.hide(null);
                if (this.boss.infos.props.combatMusic != null) {
                    Audio.ME.overrideMusic(tool.MusicManager.get(this.boss.infos.props.combatMusic, null), tool.MusicManager.get(this.boss.infos.props.combatMusicIntro, null), null);
                }
                500;
            });
            if (skipCine) {
                this.cm.chain({
                    for (e in forceFields) {
                        e.close(null);
                    }
                    @:step {
                        var roomAt: Room;
                        var levelMap: LevelMap;
                        var boss2: en.mob.boss.Behemoth = this.boss;
                        if (boss2._level == null) {
                            roomAt = null;
                        } else {
                            levelMap = boss2.getLevelMap();
                            roomAt = levelMap.getRoomAt(boss2.cx, boss2.cy);
                        }
                        var value: Float = this.boss.battleZone.width / 2.0;
                        var x: Int = roomAt.x + this.boss.battleZone.cx + Std.int(value);
                        hero.setPosCase(x, hero.cy, null, null);
                    };
                    @:step {
                        var arg0Boss: en.mob.boss.Behemoth = this.boss;
                        var arg0SecondBoss: en.mob.boss.Behemoth = this.secondBoss;
                        arg0SecondBoss.setPosCase(arg0Boss.getRoom().x + this.boss.battleZone.cx + 1, this.secondBoss.cy, null, null);
                    };
                    this.secondBoss.visible = true;
                });
            } else {
                this.cm.chain({
                    @:step {
                        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
                        curLevelViewport.customSlowSpeed = -1.0;
                        var cd2: Cooldown = curLevelViewport.cd;
                        cd2.setF("slow", 8.0 * curLevelViewport.cd.baseFps, true, null);
                    };
                    @:step {
                        var roomAt: Room;
                        var levelMap: LevelMap;
                        var boss2: en.mob.boss.Behemoth = this.boss;
                        if (boss2._level == null) {
                            roomAt = null;
                        } else {
                            levelMap = boss2.getLevelMap();
                            roomAt = levelMap.getRoomAt(boss2.cx, boss2.cy);
                        }
                        this.heroWalkUntil(hero, (roomAt.x + this.boss.battleZone.cx + this.boss.battleZone.width / 3.0) * 24.0, 1, (null : (Void -> Void)));
                    };
                    end("walk");
                    500;
                    pr.Game.ME.curLevel.viewport.track(this.boss, false);
                    1500;
                    pr.Game.ME.curLevel.viewport.track(hero, false);
                    pr.Game.ME.curLevel.viewport.tweenZoom(0.8, 300.0);
                    @:step {
                        var arg0Boss: en.mob.boss.Behemoth = this.boss;
                        var arg0SecondBoss: en.mob.boss.Behemoth = this.secondBoss;
                        arg0SecondBoss.setPosCase(arg0Boss.getRoom().x + this.boss.battleZone.cx + 1, this.secondBoss.cy - 9, null, null);
                    };
                    this.secondBoss.dy = -3.0;
                    this.secondBoss.visible = true;
                    this.secondBoss.setAffectS(63, 10.0);
                    this.secondBoss.lookAt(hero);
                    @:step {
                        this.secondBoss.onLandCb = () -> this.cm.signal("bossLand");
                    };
                    end("bossLand");
                    this.secondBoss.onLandCb = null;
                    this.secondBoss.spr.get_anim().play("behemothLand", null, null).loop(null);
                    @:step {
                        var arg0SecondBoss: en.mob.boss.Behemoth = this.secondBoss;
                        var arg0SecondBoss2: en.mob.boss.Behemoth = this.secondBoss;
                        pr.Game.ME.curLevel.fx.landHeavy((arg0SecondBoss.cx + arg0SecondBoss.xr) * 24.0, (arg0SecondBoss2.cy + arg0SecondBoss2.yr) * 24.0, null, null);
                    };
                    hero.bump(0.5, -0.2, null);
                    hero.lookAt(this.secondBoss);
                    pr.Game.ME.curLevel.fx.attackAnnounce(hero);
                    500;
                    pr.Game.ME.curLevel.viewport.tweenZoom(1.0, 500.0);
                    this.secondBoss.spr.get_anim().play("behemothRise", null, null).chain("behemothWalkIdleB");
                    1000;
                    hero.spr.get_anim().play("travolta", null, null);
                    1000;
                    this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
                    500;
                    @:step {
                        var arg0Boss: en.mob.boss.Behemoth = this.boss;
                        if (arg0Boss.life > 0 && !arg0Boss.destroyed) {
                            arg0Boss.onScream();
                        }
                    };
                    @:step {
                        var arg0SecondBoss: en.mob.boss.Behemoth = this.secondBoss;
                        if (arg0SecondBoss.life > 0 && !arg0SecondBoss.destroyed) {
                            arg0SecondBoss.onScream();
                        }
                    };
                    if (game.isScoring()) {
                        500;
                        this.triggerEliteScoring();
                    }
                    2000;
                });
                var i: Int = 0;
                while (i < forceFields.length) {
                    var e: en.inter.ForceField = forceFields[i];
                    i++;
                    this.cm.chain({
                        e.close(null);
                    });
                }
                this.cm.chain({
                    500;
                });
            }
            this.cm.chain({
                hero.lookAt(this.boss);
                game.tw.createMs(nameBossTxt.alpha, 0.0, 600.0).end(nameBossTxt.remove);
                HUD.ME.show(null);
                this.boss.setNemesisTarget(hero);
                this.boss.unlockAi();
                this.boss.setReady();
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

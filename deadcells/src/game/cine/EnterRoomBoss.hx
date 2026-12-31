// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

class EnterRoomBoss extends GameCinematic {
    public var boss: en.mob.Boss;

    public function new(hero: en.Hero) {
        super();
        var game: pr.Game = pr.Game.ME;
        this.boss = hero._level.boss;
        var bossDoors: Array<en.inter.door.BossDoor> = cast hero._level.entitiesByClass.get(30847);
        var forceFields: Array<en.inter.ForceField> = cast hero._level.entitiesByClass.get(47407);
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        hero.resetTpItems();
        if (this.boss != null) {
            for (e in (cast this.boss._level.entitiesByClass.get(1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var langT: GetText = Lang.t;
            var name: String = langT.get(this.boss.infos.name, null);
            if (Std.is(this.boss, en.mob.boss.Behemoth) && game.user.story.hasEverVisitedLoreRoom("Behemoth4")) {
                name = "Castaing";
            }
            var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
            game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var x: Float = Std.int(customStageWidth - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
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
                this.boss._level.viewport.tweenZoom(1.3, 300.0);
                if (skipCine) {
                    for (e in bossDoors) {
                        e.closeAndLock(function(): Void {
                        });
                    }
                    for (e in forceFields) {
                        e.close(null);
                    }
                } else {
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
                        1500;
                    }
                    pr.Game.ME.curLevel.viewport.track(this.boss, false);
                    500;
                    this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
                    500;
                    this.boss.screamIfAlive();
                    if (game.isScoring()) {
                        500;
                        this.triggerEliteScoring();
                    }
                    2000;
                    for (e in forceFields) {
                        e.close(null);
                    }
                    500;
                }
                hero.lookAt(this.boss);
                game.tw.createMs(nameBossTxt.alpha, 0.0, 600.0).end(nameBossTxt.remove);
                pr.Game.ME.curLevel.viewport.track(hero, false);
                HUD.ME.show(null);
                this.boss.setNemesisTarget(hero);
                this.boss.unlockAi();
                this.boss._level.viewport.tweenZoom(1.0, 500.0);
                this.boss.setReady();
                this.destroyed = true;
            });
        }
    }

    public function triggerEliteScoring(): Void {
        for (es in (cast pr.Game.ME.curLevel.entitiesByClass.get(53571) : Array<en.inter.EliteShrine>)) {
            if (!es.used) {
                es.trigger(pr.Game.ME.hero);
            }
        }
    }
}

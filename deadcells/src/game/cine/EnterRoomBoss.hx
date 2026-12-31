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
            });
            if (skipCine) {
                for (e in bossDoors) {
                    this.cm.__add(function(): Void {
        e.closeAndLock(function(): Void {
        });
    }, 0, null);
                }
                for (e in forceFields) {
                    this.cm.__add(function(): Void {
        e.close(null);
    }, 0, null);
                }
            } else {
                if (bossDoors.length > 0) {
                    for (e in bossDoors) {
                        this.cm.__add(function(): Void {
        e.closeAndLock(function() {
        if (e.isMain) {
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
            hero.lookAt(e);
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
        }
    });
        }, 0, null);
                    }
                    this.cm.__add(function(): Void {
        }, 1500, null);
                }
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.boss, false);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 500, null);
                this.cm.__add(function(): Void {

        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        }, 0, null);
                this.cm.__add(function(): Void {
        }, 500, null);
                this.cm.__add(function() {
        var arg0Boss: en.mob.Boss = this.boss;
        if (arg0Boss.life > 0 && !arg0Boss.destroyed) {
            arg0Boss.onScream();
        }
    }, 0, null);
                if (game.isScoring()) {
                    this.cm.__add(function(): Void {
        }, 500, null);
                    this.cm.__add(function(): Void {
        this.triggerEliteScoring();
    }, 0, null);
                }
                this.cm.__add(function(): Void {
        }, 2000, null);
                for (e in forceFields) {
                    this.cm.__add(function(): Void {
        e.close(null);
    }, 0, null);
                }
                this.cm.__add(function(): Void {
        }, 500, null);
            }
            this.cm.__add(function(): Void {
        hero.lookAt(this.boss);
    }, 0, null);
            this.cm.__add(function(): Void {

        game.tw.createMs(nameBossTxt.alpha, 0.0, 600.0).end(nameBossTxt.remove);
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, false);
    }, 0, null);
            this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.setNemesisTarget(hero);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.unlockAi();
    }, 0, null);
            this.cm.__add(function() {
        var viewport: Viewport = this.boss._level.viewport;

        viewport.tw.createMs(viewport.zoom, 1.0, 500.0).update(viewport.updateSizes);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.setReady();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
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

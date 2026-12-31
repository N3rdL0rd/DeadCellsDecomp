// This file has been completely decompiled.
package cine;

import cine.HeroDeathBase;
import ui.Confirmation;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class HeroDeathContinue extends HeroDeathBase {
    public function new(e: en.Hero, lostBody: Bool) {
        super(e, lostBody);
        this.hero.visible = false;
        Audio.ME.stopMusic(cast 4);
        this.cm.create({
            if (lostBody) {
                this.tw.createMs(this.mask.alpha, 0>1.0, 2000);
                500;
                this.gameOverTitle();
                2000 >> this.continueScreen();
            } else {
                this.tw.createMs(this.mask.alpha, 0>0.6, 500.0);
                Boot.ME.slowMo(0.8, 0.25, true, false);
                pr.Game.ME.curLevel.fx.dispShockWave(this.corpse.getFootX(), this.corpse.getCenterY(), 10.0, null, null);
                pr.Game.ME.curLevel.fx.customMask(12976128, 0.35, 0.04, 0.1, 0.15000000000000002, null);
                pr.Game.ME.curLevel.fx.bleeding(this.corpse.getFootX(), this.corpse.getCenterY(), this.corpse.dir);
                this.corpse.startLethalFall();
                1000 >> this.gameOverTitle();
                this.tw.createMs(this.mask.alpha, 1.0, 500.0);
                if (this.attacker != null && !this.attacker.destroyed) {
                    this.tw.createMs(this.attacker.sprAlpha, 0.0, 700);
                }
                2000 >> this.continueScreen();
            }
        });
    }

    public function continueScreen(): Void {
        if (this.gameOver != null) {
            new Confirmation(this.gameOver, ((Lang.t.get("U29_CONTINUE_CONFIRMATION",null) : LocaleString).add(Lang.t.untranslated("\n\n")) : LocaleString).add(Lang.t.get("U29_CONTINUE_CONFIRMATION_DESC",null)), () -> this.continueGame(), () -> this.endGame(), null, null, null);
        }
    }

    public function continueGame(): Void {
        this.corpse.destroy();
        var mask: h2d.Bitmap = this.mask;
        if (mask != null && mask.parent != null) {
            mask.parent.removeChild(mask);
        }
        if (this.gameOver != null) {
            this.gameOver.destroyed = true;
        }
        this.hero.visible = true;
        pr.Game.ME.curLevel.viewport.track(this.hero, null);
        for (e in this.hero._level.entities) {
            e.removeAllAffects(22);
        }
        var _temp: Int = pr.Game.ME.curLevel.game.data.continueCount;
        Main.ME.launchGame(LaunchMode.LoadSave, null, null);
        Main.ME.delayer.addS(null, function() {
        pr.Game.ME.curLevel.game.data.continueCount = _temp + 1;
    }, 1.0);
    }

    public function endGame(): Void {
        super.createHomunculus();
        var gc: GameCinematic = new GameCinematic();
        gc.cm.create({
            this.corpse.consume();
            Audio.ME.stopMusic(cast 4);
            2000;
            if (pr.Game.ME.serverStats != null) {
                pr.Game.ME.updateServerStatsHistory();
                pr.Game.ME.serverStats.endKind = "Death";
            }
            tool.ServerApi.sendStats(pr.Game.ME.user, pr.Game.ME.serverStats);
            if (pr.Game.ME.isScoring()) {
                this.endScoreMode();
            } else {
                pr.Game.ME.user.endMainGame();
                Main.ME.writeSave();
                Main.ME.launchGame(LaunchMode.NewGame(pr.Game.ME.data.cgData != null, pr.Game.ME.data._twitchMode), true, 1.5);
            }
            gc.destroyed = true;
        });
    }

    public override function onDispose(): Void {
        super.onDispose();
    }
}

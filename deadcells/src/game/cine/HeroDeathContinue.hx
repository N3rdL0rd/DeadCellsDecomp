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
        this.cm.__beginNewQueue();
        if (lostBody) {
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 1.0, null, cast 2000);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {
        this.gameOverTitle();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> this.continueScreen(), 2000, null);
    }, 0, null);
        } else {
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 0.6, null, 500.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        Boot.ME.slowMo(0.8, 0.25, true, false);
    }, 0, null);
            this.cm.__add(function() {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        pr.Game.ME.curLevel.fx.dispShockWave((arg0Corpse.cx + arg0Corpse.xr) * 24.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0 - arg0Corpse2.hei * 0.5, 10.0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.customMask(12976128, 0.35, 0.04, 0.1, 0.15000000000000002, null);
    }, 0, null);
            this.cm.__add(function() {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        pr.Game.ME.curLevel.fx.bleeding((arg0Corpse.cx + arg0Corpse.xr) * 24.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0 - arg0Corpse2.hei * 0.5, this.corpse.dir);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.corpse.startLethalFall();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> this.gameOverTitle(), 1000, null);
    }, 0, null);
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 1.0, null, 500.0);
    }, 0, null);
            if (this.attacker != null && !this.attacker.destroyed) {
                this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.attacker.sprAlpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.attacker.set_sprAlpha(cast(_setV, Float));
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 0.0, null, cast 700);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> this.continueScreen(), 2000, null);
    }, 0, null);
        }
    }

    public function continueScreen(): Void {
        if (this.gameOver != null) {
            new Confirmation(this.gameOver, ((GetText.inlineL113(Lang.t, "U29_CONTINUE_CONFIRMATION", null) : LocaleString).add(Lang.t.untranslated("\n\n")) : LocaleString).add(GetText.inlineL113(Lang.t, "U29_CONTINUE_CONFIRMATION_DESC", null)), () -> this.continueGame(), () -> this.endGame(), null, null, null);
        }
    }

    public function continueGame(): Void {
        this.corpse.destroy();
        var mask2: h2d.Bitmap = this.mask;
        if (mask2 != null && mask2.parent != null) {
            mask2.parent.removeChild(mask2);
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
        gc.cm.__beginNewQueue();
        gc.cm.__add(function(): Void {
        this.corpse.consume();
    }, 0, null);
        gc.cm.__add(function(): Void {
        Audio.ME.stopMusic(cast 4);
    }, 0, null);
        gc.cm.__add(function(): Void {

    
        }, 2000, null);
        if (pr.Game.ME.serverStats != null) {
            gc.cm.__add(function(): Void {
        pr.Game.ME.updateServerStatsHistory();
    }, 0, null);
            gc.cm.__add(function(): Void {
        pr.Game.ME.serverStats.endKind = "Death";
    }, 0, null);
        }
        gc.cm.__add(function(): Void {
        tool.ServerApi.sendStats(pr.Game.ME.user, pr.Game.ME.serverStats);
    }, 0, null);
        if (pr.Game.ME.isScoring()) {
            gc.cm.__add(function(): Void {
        this.endScoreMode();
    }, 0, null);
        } else {
            gc.cm.__add(function(): Void {
        pr.Game.ME.user.endMainGame();
    }, 0, null);
            gc.cm.__add(function(): Void {
        Main.ME.writeSave();
    }, 0, null);
            gc.cm.__add(function(): Void {
        Main.ME.launchGame(LaunchMode.NewGame(pr.Game.ME.data.cgData != null, pr.Game.ME.data._twitchMode), true, 1.5);
    }, 0, null);
        }
        gc.cm.__add(function(): Void {
        gc.destroyed = true;
    }, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
    }


}

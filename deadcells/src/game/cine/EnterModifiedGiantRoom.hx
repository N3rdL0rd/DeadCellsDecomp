// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

class EnterModifiedGiantRoom extends GameCinematic {
    public var boss: en.mob.boss.Giant;
    public var nameBossTxt: Text;

    public function new(hero: en.Hero) {
        super();
        var game: pr.Game = pr.Game.ME;
        var boss3: en.mob.Boss = hero._level.boss;
        this.boss = Std.downcast(boss3, en.mob.boss.Giant);
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(hero._level.entitiesByClass, 30847);
        var forceFields: Array<en.inter.ForceField> = pr.Level.inlineL41(hero._level.entitiesByClass, 47407);
        hero.cancelVelocities();
        hero.resetTpItems();
        if (this.boss != null) {
            for (e in (cast pr.Level.inlineL41(this.boss._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var langT: GetText = Lang.t;
            var boss4: en.mob.boss.Giant = this.boss;
            if (boss4._infos == null) {
                boss4._infos = Data.mob.byId.get(boss4.type);
            }
            var name: String = langT.get(boss4._infos.name, null);
            this.nameBossTxt = Assets.makeMedievalText(name, true, null, null);
            game.root.addChildAt(this.nameBossTxt, Const.ROOT_DP_CTX_UI);
            var nameBossTxt4: Text = this.nameBossTxt;
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var nameBossTxt3: Text = this.nameBossTxt;
            var x: Int = Std.int(customStageWidth - Std.int(nameBossTxt3.get_textWidth() * nameBossTxt3.scaleX)) >> 1;
            nameBossTxt4.x = x;
            var nameBossTxt5: Text = this.nameBossTxt;
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            nameBossTxt5.y = customStageHeight * 0.18;
            this.nameBossTxt.alpha = 0.0;
            this.nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            var secondaryLeftHand: en.mob.boss.giant.HandBase = null;
            var secondaryRightHand: en.mob.boss.giant.HandBase = null;
            var hand: en.mob.boss.giant.HandBase = null;
            for (hand_it in this.boss.hands) {
                hand = hand_it;
                if (Std.is(hand, en.mob.boss.giant.SecondaryHand)) {
                    if (hand.right) {
                        secondaryRightHand = hand;
                    } else {
                        secondaryLeftHand = hand;
                    }
                }
                hand.forceClosed = true;
            }
            this.cm.__beginNewQueue();
            this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
            this.cm.__add(function() {
        var pivot: SpritePivot;
        var libGroup: LibGroup;
        var libGroup2: LibGroup;
        var langT: FrameData;
        var bossSpr: HSprite = this.boss.spr;
                bossSpr.set(null, "leftHeadSide", 0, false);
    }, 0, null);
            this.cm.__add(function(): Void {
        var fn4: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var fn5: (Void -> Dynamic) = function(): Dynamic { return curLevelViewport.zoom; };
        var fn: (Void -> Float) = (fn5 == null ? null : () -> cast(fn5(), Float));
        var fn2: ((Dynamic) -> Void) = function(obj: Dynamic): Void { curLevelViewport.set_zoom(cast(obj, Float)); };
        fn4 = fn2;
        tw2.create_(fn, fn4, null, 1.3, null, 300.0).update(curLevelViewport.updateSizes);
        }, 0, null);
            this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, this.boss.combatZoneCXMid * 24, null, (null : (Void -> Void)));
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1250, null);
            this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/cine/rtc_giant_fist_lavaout.wav", hxd.res.Sound) : hxd.res.Sound), this.boss.leftHand, null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, (this.boss.leftHand.giant.combatZoneCYMax - 1 + 1) * 24 - 72.0, 0.25, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        secondaryRightHand.moveTo(secondaryRightHand.get_idleX(), secondaryRightHand.get_idleY(), 0.25, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "walk");
            this.cm.__add(function(): Void {
        this.boss.leftHand.cineStomp();
    }, 0, null);
            if (bossDoors.length > 0) {
                for (e2 in bossDoors) {
                    this.cm.__add(function(): Void {
        e2.closeAndLock(function(): Void {
        });
    }, 0, null);
                }
            }
            this.cm.__add(function(): Void {
        }, 50, null);
            this.cm.__add(function(): Void {
        secondaryRightHand.arm.show();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.setLeftFloorState(false);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(hero);
    }, 0, null);
            this.cm.__add(() -> {
        var bossLeftHand: en.mob.boss.giant.Hand = this.boss.leftHand;
        var bossLeftHand2: en.mob.boss.giant.Hand = this.boss.leftHand;
        pr.Game.ME.curLevel.viewport.goTo((bossLeftHand.cx + bossLeftHand.xr) * 24.0 + ((hero.cx + hero.xr) * 24.0 - (bossLeftHand2.cx + bossLeftHand2.xr) * 24.0) * 0.5, hero.get_headY(), null);
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        hero.spr.get_anim().play("crouch", null, null).stopOnLastFrame();
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        hero.lookAt(this.boss.leftHand);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        hero.spr.get_anim().play("rise", null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1000, null);
            this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEventOn((cast loaderTmp2.loadCache("sfx/cine/rtc_giant_fist_lavaout.wav", hxd.res.Sound) : hxd.res.Sound), this.boss.rightHand, null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, (this.boss.rightHand.giant.combatZoneCYMax - 1 + 1) * 24 - 72.0, 0.25, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        secondaryLeftHand.moveTo(secondaryLeftHand.get_idleX(), secondaryLeftHand.get_idleY(), 0.25, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 250, null);
            this.cm.__add(function(): Void {
        hero.lookAt(this.boss.rightHand);
    }, 0, null);
            this.cm.__add(() -> {
        var bossRightHand: en.mob.boss.giant.Hand = this.boss.rightHand;
        var bossRightHand2: en.mob.boss.giant.Hand = this.boss.rightHand;
        pr.Game.ME.curLevel.viewport.goTo((bossRightHand.cx + bossRightHand.xr) * 24.0 - ((bossRightHand2.cx + bossRightHand2.xr) * 24.0 - (hero.cx + hero.xr) * 24.0) * 0.5, hero.get_headY(), null);
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 750, null);
            this.cm.__add(function(): Void {
        secondaryLeftHand.arm.show();
    }, 0, null);
            this.cm.__add(function(): Void {
        hero.bump(((this.boss.combatZoneCXMin + 4.5) * 24.0 - (hero.cx + hero.xr) * 24.0) / 24.0 * 0.2, -0.4, true);
    }, 0, null);
            this.cm.__add(() -> {
        var boss2: en.mob.boss.Giant = this.boss;
        pr.Game.ME.curLevel.viewport.goTo((boss2.cx + boss2.xr) * 24.0, hero.get_headY(), null);
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.cineStomp();
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 50, null);
            this.cm.__add(function(): Void {
        this.boss.setRightFloorState(false);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/cine/rtc_giant_lavaout.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.moveTo(this.boss.get_idleX(), this.boss.get_idleY(), 1.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(2.0, 2.0, 2.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1000, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.boss, false);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1000, null);
            this.cm.__add(function() {
        var boss3: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var fn6: (Void -> Dynamic) = function(): Dynamic { return this.nameBossTxt.alpha; };
        var fn7: (Void -> Float) = (fn6 == null ? null : () -> cast(fn6(), Float));
        var fn3: ((Dynamic) -> Void) = function(_setV: Dynamic): Void { this.nameBossTxt.alpha = cast(_setV, Float); };
        boss3 = fn3;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, fn7, boss3, null, 1.0, 400.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        Audio.ME.overrideMusic(tool.MusicManager.get("giant_rtc", null), null, null);
    }, 0, null);
            this.cm.__add(function() {
        var arg0Boss: en.mob.boss.Giant = this.boss;
        if (arg0Boss.life > 0 && !arg0Boss.destroyed) {
            arg0Boss.onScream();
        }
    }, 0, null);
            this.cm.__add(function() {
        var fn4: ((Float) -> Void);
        var viewport: Viewport = this.boss._level.viewport;
        var tw2: Tweenie = viewport.tw;
        var fn5: (Void -> Dynamic) = function(): Dynamic { return viewport.zoom; };
        var fn: (Void -> Float) = (fn5 == null ? null : () -> cast(fn5(), Float));
        var fn2: ((Dynamic) -> Void) = function(obj: Dynamic): Void {
        (viewport).set_zoom(cast(obj, Float));
        };
        fn4 = fn2;
        tw2.create_(fn, fn4, null, 1.0, null, 500.0).update(viewport.updateSizes);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2000, null);
            for (e1 in forceFields) {
                this.cm.__add(function(): Void {
        e1.close(null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        var fn5: ((Float) -> Void);
        var tw2: Tweenie = game.tw;
        var fn7: (Void -> Dynamic) = function(): Dynamic { return this.nameBossTxt.alpha; };
        var fn3: (Void -> Float) = (fn7 == null ? null : () -> cast(fn7(), Float));
        var fn8: ((Dynamic) -> Void) = function(this_: Dynamic): Void { this.nameBossTxt.alpha = cast(this_, Float); };
        fn5 = fn8;
        var _tween: Tween = Tweenie.inlineL357(tw2, fn3, fn5, null, 0.0, 600.0);
        _tween.end(this.nameBossTxt.remove);
        }, 0, null);
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        Audio.ME.overrideMusic(tool.MusicManager.get("giant_loop", null), tool.MusicManager.get("giant_intro", null), null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, false);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.setHeadOffset(0.0, 0.0, null, null);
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
            this.cm.__add(function(): Void {
        this.boss.setReady();
    }, 0, null);
            for (hand in this.boss.hands) {
                this.cm.__add(function(): Void {
        hand.forceClosed = false;
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        }
        this.onSkip = () -> {
        var length3: Int;
        var e: en.inter.door.BossDoor;
        var fn9: (Void -> Float);
        var nameBossTxt3: ((Float) -> Void);
        pr.Game.ME.curLevel.viewport.track(hero, false);
        this.boss.setHeadOffset(0.0, 0.0, null, null);
        this.closeAllSays();
        HUD.ME.show(null);
        var length2: Int = bossDoors.length;
        if (length2 > 0) {
            var n: Int = 0;
            while (true) {
                length3 = bossDoors.length;
                if (n >= length3) {
                    break;
                }
                e = bossDoors[n];
                n++;
                e.closeAndLock(function(): Void {
        });
            }
        }
        this.boss.moveTo(this.boss.get_idleX(), this.boss.get_idleY(), 0.1, null);
        this.boss.setNemesisTarget(hero);
        this.boss.laughRate = 0.0;
        if (this.nameBossTxt != null) {
            var nameBossTxt2: Text = this.nameBossTxt;
            if (nameBossTxt2 != null && nameBossTxt2.parent != null) {
                nameBossTxt2.parent.removeChild(nameBossTxt2);
            }
        }
        for (hand in this.boss.hands) {
            hand.forceClosed = false;
            hand.setPosPixel(hand.get_idleX(), hand.get_idleY());
            hand.arm.show();
        }
        this.boss.setLeftFloorState(false);
        this.boss.setRightFloorState(false);
        var viewport: Viewport = this.boss._level.viewport;
        var tw2: Tweenie = viewport.tw;
        var fn10: (Void -> Dynamic) = function(): Dynamic { return viewport.zoom; };
        if (fn10 == null) {
            fn9 = null;
        } else {
            fn9 = function(): Float {
        return cast((fn10)(), Float);
        };
        }
        var fn11: ((Dynamic) -> Void) = function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); };
        if (fn11 == null) {
            nameBossTxt3 = null;
        } else {
            nameBossTxt3 = function(obj: Float): Void {
        (fn11)(obj);
        };
        }
        tw2.create_(fn9, nameBossTxt3, null, 1.0, null, 500.0).update(viewport.updateSizes);
        this.boss.unlockAi();
        this.boss.setReady();
        Audio.ME.overrideMusic(tool.MusicManager.get("giant_loop", null), tool.MusicManager.get("giant_intro", null), null);
        this.destroyed = true;
        return;
    };
    }
}

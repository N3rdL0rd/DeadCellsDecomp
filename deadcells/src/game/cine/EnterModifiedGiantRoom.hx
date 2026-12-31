// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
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
        var bossDoors: Array<en.inter.door.BossDoor> = cast hero._level.entitiesByClass.get(30847);
        var forceFields: Array<en.inter.ForceField> = cast hero._level.entitiesByClass.get(47407);
        hero.cancelVelocities();
        hero.resetTpItems();
        if (this.boss != null) {
            for (e in (cast this.boss._level.entitiesByClass.get(1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var langT: GetText = Lang.t;
            var name: String = langT.get(this.boss.infos.name, null);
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
            for (hand2 in this.boss.hands) {
                hand = hand2;
                if (Std.is(hand, en.mob.boss.giant.SecondaryHand)) {
                    if (hand.right) {
                        secondaryRightHand = hand;
                    } else {
                        secondaryLeftHand = hand;
                    }
                }
                hand.forceClosed = true;
            }
            this.cm.create({
                HUD.ME.hide(null);
                this.boss.spr.set(null, "leftHeadSide", 0, false);
                pr.Game.ME.curLevel.viewport.tweenZoom(1.3, 300.0);
                this.heroWalkUntil(hero, this.boss.combatZoneCXMid * 24, null, (null : (Void -> Void)));
                1250;
                pr.Game.ME.curLevel.lAudio.playEventOn(hxd.Res.sfx.cine.rtc_giant_fist_lavaout, this.boss.leftHand, null, null, null);
                this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, (this.boss.leftHand.giant.combatZoneCYMax - 1 + 1) * 24 - 72.0, 0.25, null);
                secondaryRightHand.moveTo(secondaryRightHand.get_idleX(), secondaryRightHand.get_idleY(), 0.25, null);
                end("walk");
                this.boss.leftHand.cineStomp();
                if (bossDoors.length > 0) {
                    for (e in bossDoors) {
                        e.closeAndLock(function(): Void {
                        });
                    }
                }
                50;
                secondaryRightHand.arm.show();
                this.boss.setLeftFloorState(false);
                pr.Game.ME.curLevel.fx.attackAnnounce(hero);
                pr.Game.ME.curLevel.viewport.goTo(this.boss.leftHand.getFootX() + ((hero.cx + hero.xr) * 24.0 - this.boss.leftHand.getFootX()) * 0.5, hero.get_headY(), null);
                hero.spr.get_anim().play("crouch", null, null).stopOnLastFrame();
                500;
                hero.lookAt(this.boss.leftHand);
                500;
                hero.spr.get_anim().play("rise", null, null);
                1000;
                pr.Game.ME.curLevel.lAudio.playEventOn(hxd.Res.sfx.cine.rtc_giant_fist_lavaout, this.boss.rightHand, null, null, null);
                this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, (this.boss.rightHand.giant.combatZoneCYMax - 1 + 1) * 24 - 72.0, 0.25, null);
                secondaryLeftHand.moveTo(secondaryLeftHand.get_idleX(), secondaryLeftHand.get_idleY(), 0.25, null);
                250;
                hero.lookAt(this.boss.rightHand);
                pr.Game.ME.curLevel.viewport.goTo(this.boss.rightHand.getFootX() - (this.boss.rightHand.getFootX() - (hero.cx + hero.xr) * 24.0) * 0.5, hero.get_headY(), null);
                750;
                secondaryLeftHand.arm.show();
                hero.bump(((this.boss.combatZoneCXMin + 4.5) * 24.0 - (hero.cx + hero.xr) * 24.0) / 24.0 * 0.2, -0.4, true);
                pr.Game.ME.curLevel.viewport.goTo(this.boss.getFootX(), hero.get_headY(), null);
                this.boss.rightHand.cineStomp();
                50;
                this.boss.setRightFloorState(false);
                500;
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_lavaout, null, null, null);
                this.boss.moveTo(this.boss.get_idleX(), this.boss.get_idleY(), 1.0, null);
                pr.Game.ME.curLevel.viewport.shakeS(2.0, 2.0, 2.0);
                1000;
                pr.Game.ME.curLevel.viewport.track(this.boss, false);
                1000;
                this.tw.createMs(this.nameBossTxt.alpha, 1.0, 400.0);
                500;
                Audio.ME.overrideMusic(tool.MusicManager.get("giant_rtc", null), null, null);
            });
            this.cm.__add(function() {
        var arg0Boss: en.mob.boss.Giant = this.boss;
        if (arg0Boss.life > 0 && !arg0Boss.destroyed) {
            arg0Boss.onScream();
        }
    }, 0, null);
            this.cm.__add(function() {
        var viewport: Viewport = this.boss._level.viewport;
        viewport.tw.createMs(viewport.zoom, 1.0, 500.0).update(viewport.updateSizes);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2000, null);
            for (e in forceFields) {
                this.cm.__add(function(): Void {
        e.close(null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        game.tw.createMs(this.nameBossTxt.alpha, 0.0, 600.0).end(this.nameBossTxt.remove);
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
        viewport.tw.createMs(viewport.zoom, 1.0, 500.0).update(viewport.updateSizes);
        this.boss.unlockAi();
        this.boss.setReady();
        Audio.ME.overrideMusic(tool.MusicManager.get("giant_loop", null), tool.MusicManager.get("giant_intro", null), null);
        this.destroyed = true;
        return;
    };
    }
}

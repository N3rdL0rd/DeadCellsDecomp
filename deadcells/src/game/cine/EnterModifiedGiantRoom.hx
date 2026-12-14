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

enum __ClosureCtx_6317 {
    Ctx(arg0: pr.Game, arg1: EnterModifiedGiantRoom);
}

class EnterModifiedGiantRoom extends GameCinematic {
    public var boss: en.mob.boss.Giant;
    public var nameBossTxt: Text;

    public function new(hero: en.Hero) {
        var var81: Int;
        var var96: Int;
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
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var81 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var81 = hxd.Window.getInstance().get_width();
            }
            var nameBossTxt3: Text = this.nameBossTxt;
            var var89: Int = Std.int(var81 - Std.int(nameBossTxt3.get_textWidth() * nameBossTxt3.scaleX)) >> 1;
            nameBossTxt4.posChanged = true;
            nameBossTxt4.x = var89;
            var nameBossTxt5: Text = this.nameBossTxt;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var96 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var96 = hxd.Window.getInstance().get_height();
            }
            nameBossTxt5.posChanged = true;
            nameBossTxt5.y = var96 * 0.18;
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
            this.cm.__add(() -> HUD.ME.hide(null), 0, null);
            this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var langT: FrameData;
        var bossSpr: HSprite = this.boss.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bossSpr.allocated && bossSpr.lib != null) {
                bossSpr.lib.removeChild(bossSpr);
            }
            bossSpr.lib = null;
            if (bossSpr.allocated) {
                bossSpr.lib.addChild(bossSpr);
            }
            if (bossSpr.pivot.isUndefined) {
                pivot2 = bossSpr.pivot;
                pivot2.centerFactorX = bossSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bossSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (bossSpr.groupName != "leftHeadSide") {
            bossSpr.groupName = "leftHeadSide";
        }
        if (!bossSpr.destroyed && bossSpr.lib != null && bossSpr.groupName != null) {
            var lib3: SpriteLib = bossSpr.lib;
            var groupName2: String = bossSpr.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            bossSpr.group = var16;
            var lib2: SpriteLib = bossSpr.lib;
            var groupName3: String = bossSpr.groupName;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            if (var50 == null) {
                langT = null;
            } else {
                langT = var50.frames[0];
            }
            bossSpr.frameData = langT;
            if (bossSpr.frameData == null) {
                throw 'Unknown frame: ${bossSpr.groupName}(${0})';
            }
            if (bossSpr.rawTile == null) {
                bossSpr.rawTile = bossSpr.lib.pages[bossSpr.frameData.page].clone();
            } else {
                bossSpr.rawTile.setTexture(bossSpr.lib.pages[bossSpr.frameData.page].innerTex);
            }
            if (bossSpr.lastPage != bossSpr.frameData.page && bossSpr.onPageChange != null) {
                bossSpr.onPageChange();
            }
            bossSpr.lastPage = bossSpr.frameData.page;
            bossSpr.setFrame(0);
        } else {
            bossSpr.setEmptyTexture();
        }
    }, 0, null);
            this.cm.__add(__anon_12006, 0, null);
            this.cm.__add(() -> this.heroWalkUntil(hero, this.boss.combatZoneCXMid * 24, null, 2.0, null), 0, null);
            this.cm.__add(__anon_12010, 1250, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_giant_fist_lavaout.wav", hxd.res.Sound) : hxd.res.Sound), this.boss.leftHand, null, null, null), 0, null);
            this.cm.__add(() -> this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, (this.boss.leftHand.giant.combatZoneCYMax - 1 + 1) * 24 - 72.0, 0.25, null), 0, null);
            this.cm.__add(() -> secondaryRightHand.moveTo(secondaryRightHand.get_idleX(), secondaryRightHand.get_idleY(), 0.25, null), 0, null);
            this.cm.__add(__anon_12014, 0, "walk");
            this.cm.__add(() -> this.boss.leftHand.cineStomp(), 0, null);
            if (bossDoors.length > 0) {
                for (e2 in bossDoors) {
                    this.cm.__add(() -> e2.closeAndLock(__anon_12017), 0, null);
                }
            }
            this.cm.__add(__anon_12018, 50, null);
            this.cm.__add(() -> secondaryRightHand.arm.show(), 0, null);
            this.cm.__add(() -> this.boss.setLeftFloorState(false), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 0, null);
            this.cm.__add(() -> {
        var bossLeftHand: en.mob.boss.giant.Hand = this.boss.leftHand;
        var bossLeftHand2: en.mob.boss.giant.Hand = this.boss.leftHand;
        pr.Game.ME.curLevel.viewport.goTo((bossLeftHand.cx + bossLeftHand.xr) * 24.0 + ((hero.cx + hero.xr) * 24.0 - (bossLeftHand2.cx + bossLeftHand2.xr) * 24.0) * 0.5, hero.get_headY(), null);
        return;
    }, 0, null);
            this.cm.__add(() -> hero.spr.get_anim().play("crouch", null, null).stopOnLastFrame(), 0, null);
            this.cm.__add(__anon_12024, 500, null);
            this.cm.__add(() -> hero.lookAt(this.boss.leftHand), 0, null);
            this.cm.__add(__anon_12026, 500, null);
            this.cm.__add(() -> hero.spr.get_anim().play("rise", null, null), 0, null);
            this.cm.__add(__anon_12028, 1000, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_giant_fist_lavaout.wav", hxd.res.Sound) : hxd.res.Sound), this.boss.rightHand, null, null, null), 0, null);
            this.cm.__add(() -> this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, (this.boss.rightHand.giant.combatZoneCYMax - 1 + 1) * 24 - 72.0, 0.25, null), 0, null);
            this.cm.__add(() -> secondaryLeftHand.moveTo(secondaryLeftHand.get_idleX(), secondaryLeftHand.get_idleY(), 0.25, null), 0, null);
            this.cm.__add(__anon_12032, 250, null);
            this.cm.__add(() -> hero.lookAt(this.boss.rightHand), 0, null);
            this.cm.__add(() -> {
        var bossRightHand: en.mob.boss.giant.Hand = this.boss.rightHand;
        var bossRightHand2: en.mob.boss.giant.Hand = this.boss.rightHand;
        pr.Game.ME.curLevel.viewport.goTo((bossRightHand.cx + bossRightHand.xr) * 24.0 - ((bossRightHand2.cx + bossRightHand2.xr) * 24.0 - (hero.cx + hero.xr) * 24.0) * 0.5, hero.get_headY(), null);
        return;
    }, 0, null);
            this.cm.__add(__anon_12035, 750, null);
            this.cm.__add(() -> secondaryLeftHand.arm.show(), 0, null);
            this.cm.__add(() -> hero.bump(((this.boss.combatZoneCXMin + 4.5) * 24.0 - (hero.cx + hero.xr) * 24.0) / 24.0 * 0.2, -0.4, true), 0, null);
            this.cm.__add(() -> {
        var boss2: en.mob.boss.Giant = this.boss;
        pr.Game.ME.curLevel.viewport.goTo((boss2.cx + boss2.xr) * 24.0, hero.get_headY(), null);
        return;
    }, 0, null);
            this.cm.__add(() -> this.boss.rightHand.cineStomp(), 0, null);
            this.cm.__add(__anon_12040, 50, null);
            this.cm.__add(() -> this.boss.setRightFloorState(false), 0, null);
            this.cm.__add(__anon_12042, 500, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_giant_lavaout.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
            this.cm.__add(() -> this.boss.moveTo(this.boss.get_idleX(), this.boss.get_idleY(), 1.0, null), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(2.0, 2.0, 2.0), 0, null);
            this.cm.__add(__anon_12046, 1000, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.boss, false), 0, null);
            this.cm.__add(__anon_12048, 1000, null);
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var boss3: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.nameBossTxt.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.nameBossTxt.alpha = cast(_setV, Float);
        boss3 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, boss3, null, 1.0, 400.0);
    }, 0, null);
            this.cm.__add(__anon_12052, 500, null);
            this.cm.__add(() -> Audio.ME.overrideMusic(tool.MusicManager.get("giant_rtc", null), null, null), 0, null);
            this.cm.__add(function() {
        var arg0Boss: en.mob.boss.Giant = this.boss;
        if (arg0Boss.life > 0 && !arg0Boss.destroyed) {
            arg0Boss.onScream();
        }
    }, 0, null);
            this.cm.__add(function() {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var viewport2: Viewport = this.boss._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var7: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (__anon_12057).bind(viewport2, _);
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
            this.cm.__add(__anon_12058, 2000, null);
            for (e1 in forceFields) {
                this.cm.__add(() -> e1.close(null), 0, null);
            }
            this.cm.__add(__anon_12060, 500, null);
            this.cm.__add((__anon_12061).bind(__ClosureCtx_6317.Ctx(game, this)), 0, null);
            this.cm.__add(__anon_12064, 500, null);
            this.cm.__add(() -> Audio.ME.overrideMusic(tool.MusicManager.get("giant_loop", null), tool.MusicManager.get("giant_intro", null), null), 0, null);
            this.cm.__add(__anon_12066, 500, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, false), 0, null);
            this.cm.__add(() -> this.boss.setHeadOffset(0.0, 0.0, null, null), 0, null);
            this.cm.__add(() -> HUD.ME.show(null), 0, null);
            this.cm.__add(() -> this.boss.setNemesisTarget(hero), 0, null);
            this.cm.__add(() -> this.boss.unlockAi(), 0, null);
            this.cm.__add(() -> this.boss.setReady(), 0, null);
            for (hand in this.boss.hands) {
                this.cm.__add(() -> hand.forceClosed = false, 0, null);
            }
            this.cm.__add(() -> this.destroyed = true, 0, null);
        }
        this.onSkip = () -> {
        var length3: Int;
        var e: en.inter.door.BossDoor;
        var var36: (Void -> Float);
        var nameBossTxt3: ((Float) -> Void);
        pr.Game.ME.curLevel.viewport.track(hero, false);
        this.boss.setHeadOffset(0.0, 0.0, null, null);
        this.closeAllSays();
        HUD.ME.show(null);
        var length2: Int = bossDoors.length;
        if (length2 > 0) {
            var var48: Int = 0;
            while (true) {
                length3 = bossDoors.length;
                if (var48 >= length3) {
                    break;
                }
                e = bossDoors[var48];
                var48++;
                e.closeAndLock(__anon_12076);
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
        var viewport2: Viewport = this.boss._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var35: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var35 == null) {
            var36 = null;
        } else {
            var36 = (__anon_6276).bind(var35);
        }
        var var37: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        if (var37 == null) {
            nameBossTxt3 = null;
        } else {
            nameBossTxt3 = (__anon_6278).bind(var37, _);
        }
        tw2.create_(var36, nameBossTxt3, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        this.boss.unlockAi();
        this.boss.setReady();
        Audio.ME.overrideMusic(tool.MusicManager.get("giant_loop", null), tool.MusicManager.get("giant_intro", null), null);
        this.destroyed = true;
        return;
    };
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_12006(): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var7: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        var10 = var9;
        tw2.create_(var8, var10, null, 1.3, null, 300.0).update(curLevelViewport.updateSizes);
    }

    public static function __anon_12010(): Void {
    }

    public static function __anon_12014(): Void {
    }

    public static function __anon_12017(): Void {
    }

    public static function __anon_12018(): Void {
    }

    public static function __anon_12024(): Void {
    }

    public static function __anon_12026(): Void {
    }

    public static function __anon_12028(): Void {
    }

    public static function __anon_12032(): Void {
    }

    public static function __anon_12035(): Void {
    }

    public static function __anon_12040(): Void {
    }

    public static function __anon_12042(): Void {
    }

    public static function __anon_12046(): Void {
    }

    public static function __anon_12048(): Void {
    }

    public static function __anon_12052(): Void {
    }

    public static function __anon_12057(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_12058(): Void {
    }

    public static function __anon_12060(): Void {
    }

    public static function __anon_12061(game: __ClosureCtx_6317): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (game) { case __ClosureCtx_6317.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (game) { case __ClosureCtx_6317.Ctx(_, __param): __param; }).nameBossTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (game) { case __ClosureCtx_6317.Ctx(_, __param): __param; }).nameBossTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 600.0);
        _tween.end((switch (game) { case __ClosureCtx_6317.Ctx(_, __param): __param; }).nameBossTxt.remove);
    }

    public static function __anon_12064(): Void {
    }

    public static function __anon_12066(): Void {
    }

    public static function __anon_12076(): Void {
    }
}

// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;


class EnterGiantRoom extends GameCinematic {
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
            if (Std.is(this.boss, en.mob.boss.Behemoth) && game.user.story.hasEverVisitedLoreRoom("Behemoth4")) {
                name = "Castaing";
            }
            this.nameBossTxt = Assets.makeMedievalText(name, true, null, null);
            game.root.addChildAt(this.nameBossTxt, Const.ROOT_DP_CTX_UI);
            var nameBossTxt4: Text = this.nameBossTxt;
            var var83: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var83 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var83 = hxd.Window.getInstance().get_width();
            }
            var nameBossTxt3: Text = this.nameBossTxt;
            var var91: Int = Std.int(var83 - Std.int(nameBossTxt3.get_textWidth() * nameBossTxt3.scaleX)) >> 1;
            nameBossTxt4.posChanged = true;
            nameBossTxt4.x = var91;
            var nameBossTxt5: Text = this.nameBossTxt;
            var var98: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var98 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var98 = hxd.Window.getInstance().get_height();
            }
            nameBossTxt5.posChanged = true;
            nameBossTxt5.y = var98 * 0.18;
            this.nameBossTxt.alpha = 0.0;
            this.nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            var var50: en.inter.door.BossDoor;
            if (!game.isTraining() && !game.isBossRush()) {
                this.cm.__beginNewQueue();
                this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.leftHand.forceClosed = true;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.rightHand.forceClosed = true;
    }, 0, null);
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
                this.cm.__add(function(): Void {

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
    
        }, 0, null);
                this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, this.boss.combatZoneCXMid * 24, null, 2.0, null);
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
        var var9: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        };
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(viewport2.updateSizes);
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

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = game.tw;
        var var4: (Void -> Dynamic) = () -> this.nameBossTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> this.nameBossTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 600.0);
        _tween.end(this.nameBossTxt.remove);
    
        }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 500, null);
                this.cm.__add(function(): Void {
        this.boss.setHeadOffset(-19.200000000000003, 28.799999999999997, null, null);
    }, 0, null);
                this.cm.__add(() -> {
        var boss2: en.mob.boss.Giant = this.boss;
        pr.Game.ME.curLevel.viewport.goTo((hero.cx + hero.xr) * 24.0 + ((boss2.cx + boss2.xr) * 24.0 - (hero.cx + hero.xr) * 24.0) * 0.5, this.boss.get_headY() + (hero.get_headY() - this.boss.get_headY()) * 0.66, null);
        return;
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 500, null);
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
        if (bossSpr.groupName != "sniff") {
            bossSpr.groupName = "sniff";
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
                this.cm.__add(function(): Void {
        var audioTmp4 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEvent((cast loaderTmp4.loadCache("sfx/cine/rtc_giant_sniff.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 100, null);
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
                this.cm.__add(function(): Void {

    
        }, 100, null);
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
        if (bossSpr.groupName != "sniff") {
            bossSpr.groupName = "sniff";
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
                this.cm.__add(function(): Void {
        var audioTmp5 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp5 = hxd.Res.get_loader();
        audioTmp5.playEvent((cast loaderTmp5.loadCache("sfx/cine/rtc_giant_sniff.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 100, null);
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
                this.cm.__add(function(): Void {

    
        }, 1000, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Vous... Ici ?", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.setHeadOffset(0.0, 0.0, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 300, null);
                this.cm.__add(function(): Void {
        hero.spr.get_anim().play("yes", null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 800, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Le Mal-être vous a bien changé !", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
                this.cm.__add(function(): Void {
        hero.spr.get_anim().play("what", null, null);
    }, 0, null);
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
        if (bossSpr.groupName != "smile") {
            bossSpr.groupName = "smile";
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
                this.cm.__add(function(): Void {
        var audioTmp6 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp6 = hxd.Res.get_loader();
        audioTmp6.playEvent((cast loaderTmp6.loadCache("sfx/cine/rtc_giant_laugh.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
                this.cm.__add(function() {
        var var4: (Void -> Float);
        var boss3: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.boss.laughRate;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.boss.laughRate = cast(_setV, Float);
        boss3 = var5;
        var _tween: Tween = arg0Tw.create_(var4, boss3, null, Math.PI * 2.0 * 6.0, TType.TEaseOut, 2000.0);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 2500, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Ah ça oui !", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 100, null);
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
        if (bossSpr.groupName != "suspicious") {
            bossSpr.groupName = "suspicious";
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
                this.cm.__add(function(): Void {
        this.boss.setHeadOffset(-19.200000000000003, 28.799999999999997, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 500, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "À la hauteur de votre insolence !", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.setHeadOffset(0.0, 0.0, null, null);
    }, 0, null);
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
                this.cm.__add(function(): Void {

    
        }, 500, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Celle qui aura mené le Royaume à sa perte", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 100, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Malgrès toutes mes mises en garde...", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, (this.boss.rightHand.giant.combatZoneCYMax - 1 + 1) * 24 - 72.0, 0.1, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 200, null);
                this.cm.__add(function(): Void {
        this.boss.rightHand.cineStomp();
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 100, null);
                this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 2000, null);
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
        if (bossSpr.groupName != "sad") {
            bossSpr.groupName = "sad";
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
                this.cm.__add(function(): Void {
        this.boss.setHeadOffset(0.0, 36.0, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 500, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Il n'y a plus l'ombre d'un espoir à présent...", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 500, null);
                this.cm.__add(function(): Void {
        this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, (this.boss.leftHand.giant.combatZoneCYMax - 1 + 1) * 24 - 72.0, 0.2, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, (this.boss.rightHand.giant.combatZoneCYMax - 1 + 1) * 24 - 72.0, 0.2, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 500, null);
                this.cm.__add(function(): Void {
        this.boss.leftHand.cineStomp();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.rightHand.cineStomp();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.setHeadOffset(0.0, 0.0, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 100, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "MOUREZ!!!", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        var audioTmp7 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp7 = hxd.Res.get_loader();
        audioTmp7.playEvent((cast loaderTmp7.loadCache("sfx/cine/rtc_giant_vox_die.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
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
        if (bossSpr.groupName != "angry") {
            bossSpr.groupName = "angry";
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
                this.cm.__add(function(): Void {

        var var1: Null<Float> = 0.5;
        var var3: Null<Float> = 0.2;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16777215, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    
        }, 0, null);
                this.cm.__add(function(): Void {
        Audio.ME.overrideMusic(tool.MusicManager.get("giant_loop", null), tool.MusicManager.get("giant_intro", null), null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 2000, null);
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
                this.cm.__add(function(): Void {
        this.boss.leftHand.forceClosed = false;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.rightHand.forceClosed = false;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
            } else {
                this.cm.__beginNewQueue();
                this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.leftHand.forceClosed = true;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.rightHand.forceClosed = true;
    }, 0, null);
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
                this.cm.__add(function(): Void {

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
    
        }, 0, null);
                this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, this.boss.combatZoneCXMid * 24, null, 2.0, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 1250, null);
                this.cm.__add(function(): Void {
        var audioTmp8 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp8 = hxd.Res.get_loader();
        audioTmp8.playEventOn((cast loaderTmp8.loadCache("sfx/cine/rtc_giant_fist_lavaout.wav", hxd.res.Sound) : hxd.res.Sound), this.boss.leftHand, null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, (this.boss.leftHand.giant.combatZoneCYMax - 1 + 1) * 24 - 72.0, 0.25, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "walk");
                this.cm.__add(function(): Void {
        this.boss.leftHand.cineStomp();
    }, 0, null);
                if (bossDoors.length > 0) {
                    var var710: Int;
                    var710 = 0;
                    while (var710 < bossDoors.length) {
                        if ((var710 : UInt) >= (bossDoors.length : UInt)) {
                            var50 = null;
                        } else {
                            var bossDoorsArray: hl.NativeArray<Dynamic>;
                            bossDoorsArray = (@:privateAccess (cast bossDoors : hl.types.ArrayObj<Dynamic>).array);
                            var e4: en.inter.door.BossDoor;
                            e4 = bossDoors[var710];
                            var50 = e4;
                        }
                        var710++;
                        this.cm.__add(function(): Void {
        var50.closeAndLock(function(): Void {

    
        });
    }, 0, null);
                    }
                }
                this.cm.__add(function(): Void {

    
        }, 50, null);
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
        var audioTmp9 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp9 = hxd.Res.get_loader();
        audioTmp9.playEventOn((cast loaderTmp9.loadCache("sfx/cine/rtc_giant_fist_lavaout.wav", hxd.res.Sound) : hxd.res.Sound), this.boss.rightHand, null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, (this.boss.rightHand.giant.combatZoneCYMax - 1 + 1) * 24 - 72.0, 0.25, null);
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
        var audioTmp10 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp10 = hxd.Res.get_loader();
        audioTmp10.playEvent((cast loaderTmp10.loadCache("sfx/cine/rtc_giant_lavaout.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
        var var9: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        };
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 2000, null);
                var var861: Int;
                var861 = 0;
                while (var861 < forceFields.length) {
                    var var51: en.inter.ForceField;
                    if ((var861 : UInt) >= (forceFields.length : UInt)) {
                        var51 = null;
                    } else {
                        var forceFieldsArray: hl.NativeArray<Dynamic>;
                        forceFieldsArray = (@:privateAccess (cast forceFields : hl.types.ArrayObj<Dynamic>).array);
                        var e12: en.inter.ForceField;
                        e12 = forceFields[var861];
                        var51 = e12;
                    }
                    var861++;
                    this.cm.__add(function(): Void {
        var51.close(null);
    }, 0, null);
                }
                this.cm.__add(function(): Void {

    
        }, 500, null);
                this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = game.tw;
        var var4: (Void -> Dynamic) = () -> this.nameBossTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> this.nameBossTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 600.0);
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
                this.cm.__add(function(): Void {
        this.boss.leftHand.forceClosed = false;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.rightHand.forceClosed = false;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
            }
        }
        this.onSkip = () -> {
        var length3: Int;
        var e: en.inter.door.BossDoor;
        var var36: (Void -> Float);
        var var38: ((Float) -> Void);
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
        this.boss.leftHand.forceClosed = false;
        this.boss.rightHand.forceClosed = false;
        this.boss.leftHand.setPosPixel(this.boss.leftHand.get_idleX(), this.boss.leftHand.get_idleY());
        this.boss.rightHand.setPosPixel(this.boss.rightHand.get_idleX(), this.boss.rightHand.get_idleY());
        this.boss.setLeftFloorState(false);
        this.boss.setRightFloorState(false);
        var viewport2: Viewport = this.boss._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var35: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var35 == null) {
            var36 = null;
        } else {
            var36 = function(): Float {

        return cast((var35)(), Float);
    
        };
        }
        var var37: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        if (var37 == null) {
            var38 = null;
        } else {
            var38 = function(var1: Float): Void {

        (var37)(var1);
    
        };
        }
        tw2.create_(var36, var38, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        this.boss.unlockAi();
        this.boss.setReady();
        Audio.ME.overrideMusic(tool.MusicManager.get("giant_loop", null), tool.MusicManager.get("giant_intro", null), null);
        this.destroyed = true;
        return;
    };
    }








































































}


class UseChallengeZDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.inter.zdoor.ChallengeZDoor, willOpen: Bool, onComplete: (Void -> Void)) {
        super();
        if (!willOpen) {
            this.cm.__beginNewQueue();
            this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0 - 30.0, 1, 2.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("kickChest", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 416, null);
            this.cm.__add(function(): Void {
        hero._level.viewport.shakeS(0.75, 0.0, 0.5);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.footKick(hero);
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp11 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp11 = hxd.Res.get_loader();
        audioTmp11.playEvent((cast loaderTmp11.loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), 0.2, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp12 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp12 = hxd.Res.get_loader();
        audioTmp12.playEvent((cast loaderTmp12.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        hero.bump(-hero.dir * 0.3, -0.15, true);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 50, null);
            this.cm.__add(function(): Void {
        onComplete();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        } else {
            this.cm.__beginNewQueue();
            if (!door.isOpen) {
                this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0 - 24.0, 1, 2.0, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        hero.spr.get_anim().play("kickChest", null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 625, null);
                this.cm.__add(function(): Void {
        hero._level.viewport.shakeS(0.75, 0.0, 0.5);
    }, 0, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2);
    }, 0, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.zdoorExplosion((door.cx + door.xr) * 24.0, (door.cy + door.yr) * 24.0 - door.hei * 0.5, -hero.dir, 14063996);
    }, 0, null);
                this.cm.__add(function(): Void {
        var audioTmp13 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp13 = hxd.Res.get_loader();
        audioTmp13.playEvent((cast loaderTmp13.loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), 0.4, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        var audioTmp14 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp14 = hxd.Res.get_loader();
        audioTmp14.playEvent((cast loaderTmp14.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        door.open();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), 0.33, null, null), 200, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 300, null);
            }
            this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0, hero.dir, 2.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye;
    }, 0, null);
            this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("walkOut", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 100, null);
            this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> hero.sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> hero.set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, cast 1, 0.0, cast 200);
    
        }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 100, null);
            this.cm.__add(function(): Void {
        hero.heroHead.cineHeadMode = tool.HeadMode.None;
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 100, null);
            this.cm.__add(function(): Void {
        onComplete();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        }
    }













}

// This file has been completely decompiled.
package cine;

import level.LevelMap;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;



class GiantDeath extends GameCinematic {
    public var boss: en.mob.boss.Giant;
    public var hero: en.Hero;
    public var heroLanded: Bool;

    public function new(hero: en.Hero) {
        super();
        this.hero = hero;
        var boss3: en.mob.Boss = hero._level.boss;
        this.boss = Std.downcast(boss3, en.mob.boss.Giant);
        this.heroLanded = true;
        var heroTarget: Float = (this.boss.combatZoneCXMin + 4.25) * 24.0;
        var groundY: Float = (this.boss.leftHand.giant.combatZoneCYMax - 1 + 1) * 24;
        if (!pr.Game.ME.isTraining() && !pr.Game.ME.isBossRush()) {
            this.cm.__beginNewQueue();
            this.cm.__add(function(): Void {
        HUD.ME.hideBossBar();
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/cine/rtc_giant_die.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        Audio.ME.overrideMusic(tool.MusicManager.get("giant_rtc", null), null, null);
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
            this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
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
        if (bossSpr.groupName != "sadBroken") {
            bossSpr.groupName = "sadBroken";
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
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            bossSpr.frameData = var21;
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
        this.boss.moveTo(this.boss.get_idleX(), groundY - 144.0, 0.5, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, groundY, 0.25, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, groundY, 0.25, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.forceClosed = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.forceClosed = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.collisionMode = CollisionMode.None;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.collisionMode = CollisionMode.None;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.collisionMode = CollisionMode.None;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.hasGravity = false;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.hasGravity = false;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.disableBar();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.disableBar();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.cleanDOT();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.cleanDOT();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.eye.cleanDOT();
    }, 0, null);
            this.cm.__add(function(): Void {
        hero.bump((heroTarget - (hero.cx + hero.xr) * 24.0) / 24.0 * 0.2, -0.6, true);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.trackHeroLanding();
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "heroLanded");
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(() -> {
        var boss2: en.mob.boss.Giant = this.boss;
        pr.Game.ME.curLevel.viewport.goTo(heroTarget + ((boss2.cx + boss2.xr) * 24.0 - heroTarget) * 0.5, this.boss.get_headY() + (hero.get_headY() - this.boss.get_headY()) * 0.66, null);
        return;
    }, 0, null);
            this.cm.__add(function(): Void {

        this.heroWalkUntil(hero, heroTarget, 1, () -> this.cm.signal(null));
    
        }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {

    
        }, 200, null);
            this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Vous étiez un exemple pour nous tous...", null), null, null, null);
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
        var var21: FrameData;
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
        if (bossSpr.groupName != "coughStart") {
            bossSpr.groupName = "coughStart";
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
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            bossSpr.frameData = var21;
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
        this.boss.setHeadOffset(0.0, -4.0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 300, null);
            this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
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
        if (bossSpr.groupName != "coughEnd") {
            bossSpr.groupName = "coughEnd";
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
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            bossSpr.frameData = var21;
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
        this.boss.setHeadOffset(0.0, 0.0, cast 0, 28.799999999999997);
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/cine/rtc_giant_kof.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 300, null);
            this.cm.__add(function(): Void {
        this.boss.setHeadOffset(0.0, 0.0, cast 0, 28.799999999999997);
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/cine/rtc_giant_kof.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 300, null);
            this.cm.__add(function(): Void {
        this.boss.setHeadOffset(0.0, 0.0, cast 0, 28.799999999999997);
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp4 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEvent((cast loaderTmp4.loadCache("sfx/cine/rtc_giant_kof.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 300, null);
            this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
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
        if (bossSpr.groupName != "sadBroken") {
            bossSpr.groupName = "sadBroken";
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
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            bossSpr.frameData = var21;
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

    
        }, 200, null);
            this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Pourquoi vous êtes vous conforté dans le choix de la destruction?", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {
        hero.spr.get_anim().play("what", null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 800, null);
            this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Vous avez même fini par détruire votre propre corps...", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 300, null);
            this.cm.__add(function(): Void {
        hero.spr.get_anim().play("idleThink", null, null).play("think", 99999, true);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 1000, null);
            this.cm.__add(function(): Void {
        hero.spr.get_anim().play("idleThink", null, null).reverse();
    }, 0, null);
            this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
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
        if (bossSpr.groupName != "coughStart") {
            bossSpr.groupName = "coughStart";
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
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            bossSpr.frameData = var21;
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
        this.boss.setHeadOffset(0.0, -4.0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 100, null);
            this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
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
        if (bossSpr.groupName != "coughEnd") {
            bossSpr.groupName = "coughEnd";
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
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            bossSpr.frameData = var21;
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
        this.boss.setHeadOffset(0.0, 0.0, cast 0, 28.799999999999997);
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp5 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp5 = hxd.Res.get_loader();
        audioTmp5.playEvent((cast loaderTmp5.loadCache("sfx/cine/rtc_giant_kof.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.moveTo(this.boss.get_idleX(), groundY - 96.0, 0.5, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 400, null);
            this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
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
        if (bossSpr.groupName != "sadBroken") {
            bossSpr.groupName = "sadBroken";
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
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            bossSpr.frameData = var21;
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
        this.boss.setHeadOffset(0.0, 28.799999999999997, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Mon roi...", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 200, null);
            this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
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
        if (bossSpr.groupName != "coughEnd") {
            bossSpr.groupName = "coughEnd";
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
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            bossSpr.frameData = var21;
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
        this.boss.setHeadOffset(0.0, 28.799999999999997, cast 0, 57.599999999999994);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.moveTo(this.boss.get_idleX(), groundY - 48.0, 0.5, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp6 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp6 = hxd.Res.get_loader();
        audioTmp6.playEvent((cast loaderTmp6.loadCache("sfx/cine/rtc_giant_kof.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 800, null);
            this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Vous...", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 200, null);
            this.cm.__add(function(): Void {
        var audioTmp7 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp7 = hxd.Res.get_loader();
        audioTmp7.playEvent((cast loaderTmp7.loadCache("sfx/cine/rtc_giant_lava_die.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.moveTo(this.boss.get_idleX(), groundY + 144.0, 1.5, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, groundY + 192.0, 2.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.spr.get_anim().stopWithoutStateAnims(null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.spr.get_anim().play("handNormal", null, null).loop(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.combatZoneCXMid * 24, groundY - 72.0, 1.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 2000, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.combatZoneCXMid * 24, groundY, 1.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 1000, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.spr.get_anim().play("handFuck", null, null).loop(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.stopMove();
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp8 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp8 = hxd.Res.get_loader();
        audioTmp8.playEvent((cast loaderTmp8.loadCache("sfx/cine/rtc_giant_fuck.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(2.0, 2.0, 1.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "VOUS ETES UN GROS CON !!!", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.lastSay.offset(96.0, 192.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        Audio.ME.stopOverrideMusic(null);
    }, 0, null);
            this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> hero.spr.get_anim().play("fuckOff", null, null).stopOnLastFrame(), 800, null);
    
        }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 2000, null);
            this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.combatZoneCXMid * 24, groundY + 192.0, 1.5, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 3000, null);
            this.cm.__add(function(): Void {
        this.boss.kill();
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        } else {
            this.cm.__beginNewQueue();
            this.cm.__add(function(): Void {
        HUD.ME.hideBossBar();
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp9 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp9 = hxd.Res.get_loader();
        audioTmp9.playEvent((cast loaderTmp9.loadCache("sfx/cine/rtc_giant_die.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        Audio.ME.overrideMusic(tool.MusicManager.get("giant_rtc", null), null, null);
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
            this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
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
        if (bossSpr.groupName != "sadBroken") {
            bossSpr.groupName = "sadBroken";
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
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            bossSpr.frameData = var21;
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
        this.boss.moveTo(this.boss.get_idleX(), groundY - 144.0, 0.5, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, groundY, 0.25, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, groundY, 0.25, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.forceClosed = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.forceClosed = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.collisionMode = CollisionMode.None;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.collisionMode = CollisionMode.None;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.collisionMode = CollisionMode.None;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.hasGravity = false;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.hasGravity = false;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.disableBar();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.disableBar();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.cleanDOT();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.cleanDOT();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.eye.cleanDOT();
    }, 0, null);
            this.cm.__add(function(): Void {
        hero.bump((heroTarget - (hero.cx + hero.xr) * 24.0) / 24.0 * 0.2, -0.6, true);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.trackHeroLanding();
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "heroLanded");
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(() -> {
        var boss2: en.mob.boss.Giant = this.boss;
        pr.Game.ME.curLevel.viewport.goTo(heroTarget + ((boss2.cx + boss2.xr) * 24.0 - heroTarget) * 0.5, this.boss.get_headY() + (hero.get_headY() - this.boss.get_headY()) * 0.66, null);
        return;
    }, 0, null);
            this.cm.__add(function(): Void {

        this.heroWalkUntil(hero, heroTarget, 1, () -> this.cm.signal(null));
    
        }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {

    
        }, 200, null);
            this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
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
        if (bossSpr.groupName != "sadBroken") {
            bossSpr.groupName = "sadBroken";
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
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            bossSpr.frameData = var21;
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

    
        }, 200, null);
            this.cm.__add(function(): Void {
        this.boss.moveTo(this.boss.get_idleX(), groundY - 96.0, 0.5, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 400, null);
            this.cm.__add(function(): Void {
        this.boss.moveTo(this.boss.get_idleX(), groundY - 48.0, 0.5, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 800, null);
            this.cm.__add(function(): Void {
        var audioTmp10 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp10 = hxd.Res.get_loader();
        audioTmp10.playEvent((cast loaderTmp10.loadCache("sfx/cine/rtc_giant_lava_die.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.moveTo(this.boss.get_idleX(), groundY + 144.0, 1.5, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.leftHand.moveTo(this.boss.leftHand.get_idleX() - 48.0, groundY + 192.0, 2.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.spr.get_anim().stopWithoutStateAnims(null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.spr.get_anim().play("handNormal", null, null).loop(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.combatZoneCXMid * 24, groundY - 72.0, 1.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 1000, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.combatZoneCXMid * 24, groundY, 1.0, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {

    
        }, 1000, null);
            this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.combatZoneCXMid * 24, groundY + 192.0, 1.5, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 3000, null);
            this.cm.__add(function(): Void {
        this.boss.kill();
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        }
        this.onSkip = function() {
        var var12: (Void -> Float);
        var var14: ((Float) -> Void);
        this.boss.kill();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var11: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var11 == null) {
            var12 = null;
        } else {
            var12 = () -> cast(var11(), Float);
        }
        var var13: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        var14 = var13;
        tw2.create_(var12, var14, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        this.destroyed = true;
    };
    }

    public override function onDispose(): Void {
        super.onDispose();
    }

    public function trackHeroLanding(): Void {
        this.heroLanded = false;
    }

    public override function update(): Void {
        super.update();
        var var20: Bool;
        if (!this.heroLanded) {
            var hero2: en.Hero = this.hero;
            if (hero2._level != null) {
                var var5: LevelMap;
                if (hero2._level == null) {
                    var5 = null;
                } else {
                    var5 = hero2._level.map;
                }
                if (var5 != null) {
                    var var28: LevelMap;
                    if (hero2._level == null) {
                        var28 = null;
                    } else {
                        var28 = hero2._level.map;
                    }
                    var cx2: Int;
                    cx2 = hero2.cx;
                    var var30: Int;
                    var30 = hero2.cy + 1;
                    var var54: LevelMap;
                    var var56: Int;
                    var var57: Int;
                    if (cx2 < 0 || cx2 >= var28.wid || var30 < 0 || var30 >= var28.hei || var28.collisions[cx2 + var30 * var28.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = hero2.yr;
                        var var10: LevelMap;
                        if (hero2._level == null) {
                            var10 = null;
                        } else {
                            var10 = hero2._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var10.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                        if (yr2 >= groundYr && hero2.dy == 0.0) {
                            var20 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var54 = null;
                                } else {
                                    var54 = hero2._level.map;
                                }
                                var56 = hero2.cx;
                                var57 = hero2.cy;
                                var20 = var56 >= 0 && var56 < var54.wid && var57 >= 0 && var57 < var54.hei && var54.collisions[var56 + var57 * var54.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var54 = null;
                            } else {
                                var54 = hero2._level.map;
                            }
                            var56 = hero2.cx;
                            var57 = hero2.cy;
                            var20 = var56 >= 0 && var56 < var54.wid && var57 >= 0 && var57 < var54.hei && var54.collisions[var56 + var57 * var54.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    var20 = false;
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20) {
            this.cm.signal("heroLanded");
            this.heroLanded = true;
        }
    }













































}

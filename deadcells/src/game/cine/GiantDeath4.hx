// This file has been completely decompiled.
package cine;

import level.LevelMap;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.Cooldown.__ClosureCtx_6565;
class GiantDeath4 extends GameCinematic {
    public var boss: en.mob.boss.Giant;
    public var hero: en.Hero;
    public var heroLanded: Bool;
    public var bossCell: en.loot.BossCell;
    public var bossCellReleased: Bool;
    public var bossHeadFx: HSprite;
    public var bossJawsFx: HSprite;
    public var bossGlobalFx: HSprite;

    public function new(hero: en.Hero) {
        super();
        this.hero = hero;
        var boss3: en.mob.Boss = hero._level.boss;
        this.boss = Std.downcast(boss3, en.mob.boss.Giant);
        this.heroLanded = true;
        var heroTarget: Float = (this.boss.combatZoneCXMin + 4.25) * 24.0;
        var groundY: Float = (this.boss.leftHand.giant.combatZoneCYMax - 1 + 1) * 24;
        var get2: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var bossSpr2: h2d.Object<Dynamic> = this.boss.spr;
        var hSprite: HSprite = new HSprite(get2, "explosionHead", 0, null);
        if (bossSpr2 != null) {
            bossSpr2.addChild(hSprite);
        }
        var pivot3: SpritePivot = hSprite.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.bossHeadFx = hSprite;
        this.bossHeadFx.blendMode = h2d.BlendMode.Add;
        var bossHeadFxPivot: SpritePivot = this.bossHeadFx.pivot;
        bossHeadFxPivot.centerFactorX = this.boss.spr.pivot.centerFactorX;
        bossHeadFxPivot.centerFactorY = this.boss.spr.pivot.centerFactorY;
        bossHeadFxPivot.usingFactor = true;
        bossHeadFxPivot.isUndefined = false;
        var get3: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var bossJaws: h2d.Object<Dynamic> = this.boss.jaws;
        var hSprite2: HSprite = new HSprite(get3, "explosionMouth", 0, null);
        if (bossJaws != null) {
            bossJaws.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.bossJawsFx = hSprite2;
        this.bossJawsFx.blendMode = h2d.BlendMode.Add;
        var bossJawsFxPivot: SpritePivot = this.bossJawsFx.pivot;
        bossJawsFxPivot.centerFactorX = this.boss.jaws.pivot.centerFactorX;
        bossJawsFxPivot.centerFactorY = this.boss.jaws.pivot.centerFactorY;
        bossJawsFxPivot.usingFactor = true;
        bossJawsFxPivot.isUndefined = false;
        var bossSpr3: h2d.Object<Dynamic> = this.boss.spr;
        var hSprite3: HSprite = new HSprite(Assets.fx, "fxGlowWhite", 0, null);
        if (bossSpr3 != null) {
            bossSpr3.addChild(hSprite3);
        }
        var pivot5: SpritePivot = hSprite3.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.bossGlobalFx = hSprite3;
        var bossGlobalFxPivot: SpritePivot = this.bossGlobalFx.pivot;
        bossGlobalFxPivot.centerFactorX = 0.5;
        bossGlobalFxPivot.centerFactorY = 0.5;
        bossGlobalFxPivot.usingFactor = true;
        bossGlobalFxPivot.isUndefined = false;
        this.bossGlobalFx.blendMode = h2d.BlendMode.Add;
        var bossGlobalFx2: HSprite = this.bossGlobalFx;
        bossGlobalFx2.posChanged = true;
        bossGlobalFx2.y = -24.0;
        var var37: Null<Float> = 1.0;
        if (var37 == null) {
            var37 = 1.0;
        }
        var bossGlobalFxColor: h3d.Vector = this.bossGlobalFx.color;
        var var126: Null<Float> = var37;
        if (var37 == null) {
            var126 = 1.0;
        }
        var var132: Int = Std.int(cast(var126, Float) * 255.0) << 24 | 15554833;
        bossGlobalFxColor.x = (var132 >> 16 & 255) / 255.0;
        bossGlobalFxColor.y = (var132 >> 8 & 255) / 255.0;
        bossGlobalFxColor.z = (var132 & 255) / 255.0;
        bossGlobalFxColor.w = (var132 >>> 24) / 255.0;
        this.bossHeadFx.alpha = this.bossJawsFx.alpha = this.bossGlobalFx.alpha = 0.0;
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
        this.boss.say(GetText.inlineL113(Lang.t, "Vous m'avez battu loyalement...", null), null, null, null);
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
        this.boss.setHeadOffset(-19.200000000000003, 28.799999999999997, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Pas comme à l'époque...", null), null, null, null);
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
        hero.spr.get_anim().play("what", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 800, null);
        this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Tenez, ceci pourrait vous servir plus qu'à moi finalement...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, groundY + 144.0, 0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(() -> {
        var bossCell2: en.loot.BossCell = new en.loot.BossCell(pr.Game.ME.curLevel, this.boss.rightHand.cx, Std.int(groundY / 24.0) + 2, "BossRune5");
        bossCell2.init();
        this.bossCell = bossCell2;
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.bossCell.disableAllPhysics();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.rightHand.spr.get_anim().play("handReward", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function() {
        var sprPivot: SpritePivot = this.boss.rightHand.spr.pivot;
        sprPivot.centerFactorX = 0.85;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, groundY, 0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() - 48.0, groundY, 0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Faites un voeux...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("think", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1900, null);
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
        if (bossSpr.groupName != "suspiciousBroken") {
            bossSpr.groupName = "suspiciousBroken";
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

    
        }, 100, null);
        this.cm.__add(function(): Void {
        this.boss.setHeadOffset(-19.200000000000003, 28.799999999999997, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Je plaisante... Décidemment vous êtes vraiment...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        this.releaseBossCell();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.boss.rightHand.moveTo(this.boss.rightHand.get_idleX() + 48.0, groundY, 0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {
        this.boss.rightHand.spr.get_anim().play("rightHandClosed", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function() {
        var sprPivot: SpritePivot = this.boss.rightHand.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.boss.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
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
        this.boss.screamFx = false;
    }, 0, null);
        this.cm.__add(function() {
        var arg0Boss: en.mob.boss.Giant = this.boss;
        if (arg0Boss.life > 0 && !arg0Boss.destroyed) {
            arg0Boss.onScream();
        }
    }, 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var boss3: (Void -> Dynamic) = () -> this.bossHeadFx.alpha;
        if (boss3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(boss3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.bossHeadFx.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, 200.0);
    }, 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var boss3: (Void -> Dynamic) = () -> this.bossJawsFx.alpha;
        if (boss3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(boss3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.bossJawsFx.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, 200.0);
    }, 0, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var pivot3: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(813694976);
        if (var8 != null && pivot3 < var8.frames && false) {
        } else {
            if (pivot3 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(813694976, true);
                if (var8 != null) {
                    var8.frames = pivot3;
                } else {
                    arg0Cd.cdList.push(new CdInst(813694976, pivot3));
                }
            }
            if (null != null) {
                if (pivot3 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(813694976);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${813694976}): cooldown ${813694976} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var boss3: (Void -> Dynamic) = () -> this.bossGlobalFx.alpha;
        if (boss3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(boss3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.bossGlobalFx.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, 1500.0);
    }, 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var boss3: (Void -> Dynamic) = () -> this.bossGlobalFx.scaleX;
        if (boss3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(boss3(), Float);
        }
        var var5: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0BossGlobalFx: HSprite = this.bossGlobalFx;
        arg0BossGlobalFx.posChanged = true;
        arg0BossGlobalFx.scaleX = cast(_setV, Float);
        };
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 4.0, 1500.0);
    }, 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var boss3: (Void -> Dynamic) = () -> this.bossGlobalFx.scaleY;
        if (boss3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(boss3(), Float);
        }
        var var5: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0BossGlobalFx: HSprite = this.bossGlobalFx;
        arg0BossGlobalFx.posChanged = true;
        arg0BossGlobalFx.scaleY = cast(_setV, Float);
        };
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 4.0, 1500.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1500, null);
        this.cm.__add(function(): Void {
        this.boss.kill();
    }, 0, null);
        this.cm.__add(function(): Void {

        var var1: Null<Float> = 1.0;
        var var3: Null<Float> = 0.5;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16777215, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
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
                    var var34: LevelMap;
                    if (hero2._level == null) {
                        var34 = null;
                    } else {
                        var34 = hero2._level.map;
                    }
                    var cx2: Int;
                    cx2 = hero2.cx;
                    var var36: Int;
                    var36 = hero2.cy + 1;
                    var var60: LevelMap;
                    var var62: Int;
                    var var63: Int;
                    if (cx2 < 0 || cx2 >= var34.wid || var36 < 0 || var36 >= var34.hei || var34.collisions[cx2 + var36 * var34.wid] & 1 != 0) {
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
                                    var60 = null;
                                } else {
                                    var60 = hero2._level.map;
                                }
                                var62 = hero2.cx;
                                var63 = hero2.cy;
                                var20 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var60 = null;
                            } else {
                                var60 = hero2._level.map;
                            }
                            var62 = hero2.cx;
                            var63 = hero2.cy;
                            var20 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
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
        if (this.bossCell != null && !this.bossCellReleased) {
            var bossRightHand: en.mob.boss.giant.Hand = this.boss.rightHand;
            var bossRightHand2: en.mob.boss.giant.Hand = this.boss.rightHand;
            this.bossCell.setPosPixel((bossRightHand.cx + bossRightHand.xr) * 24.0 - 60.0, (bossRightHand2.cy + bossRightHand2.yr) * 24.0 - bossRightHand2.hei * 0.5 - 4.0);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(813694976)) {
            var r: Float = Cooldown.inlineL215(1.0, this.cd, 813694976);
            this.boss.fxChargeBulletGrid(this.boss.__uid, this.boss.spr.x, this.boss.spr.y, 128.0, r, 16737860);
        }
    }

    public function releaseBossCell(): Void {
        this.bossCellReleased = true;
        this.bossCell.collisionMode = CollisionMode.Normal;
        this.bossCell.hasGravity = true;
        this.bossCell.bump(-0.5, -0.4, true);
    }

































}

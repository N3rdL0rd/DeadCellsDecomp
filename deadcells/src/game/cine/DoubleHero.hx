// This file has been completely decompiled.
package cine;

import cine.EndRunKind;
import level.LevelAudio;
import libs.Process;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.Cooldown;
import Viewport;
import pr.TitleScreen;
import libs.Cooldown.CdInst;
class DoubleHero extends GameCinematic {
    public var previousSkin: String;
    public var hero: en.Hero;
    public var king: en.KingSkin;
    public var blackMask: h2d.Graphics;
    public var logo: HSprite;
    public var whiteFlash: h2d.Graphics;
    public var fxSbAdd: h2d.SpriteBatch;
    public var fxSbNormal: h2d.SpriteBatch;
    public var fxPool: ParticlePool;

    public function new() {
        super();
        this.root = new h2d.Layers(null);
        pr.Game.ME.root.addChildAt(this.root, Const.ROOT_DP_MENU);
        this.hero = pr.Game.ME.hero;
        this.previousSkin = pr.Game.ME.user.heroSkin;
        var throne: en.inter.Throne = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 7136) : Array<en.inter.Throne>)[0];
        throne.setEndingRTCState();
        for (hotk in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 50208) : Array<en.mob.boss.KingsHand>)) {
            hotk.destroy();
        }
        var kingSkin: en.KingSkin = new en.KingSkin(pr.Game.ME.curLevel, throne.cx, throne.cy);
        kingSkin.init();
        this.king = kingSkin;
        var king3: en.KingSkin = this.king;
        if (king3.onDirChange != null && king3.dir != -1) {
            king3.onDirChange(-1);
        }
        king3.dir = -1;
        this.king.collisionMode = CollisionMode.None;
        this.king.hasGravity = false;
        var king4: en.KingSkin = this.king;
        var var28: Float;
        if (throne.spr != null) {
            var28 = throne.spr.x;
        } else {
            var28 = (throne.cx + throne.xr) * 24.0;
        }
        var var105: Float;
        if (throne.spr != null) {
            var105 = throne.spr.y;
        } else {
            var105 = (throne.cy + throne.yr) * 24.0;
        }
        king4.setPosPixel(var28 - 12.0 + 10.0, var105 - 24.0 - 6.0);
        this.king.spr.get_anim().play("winePose", null, null).loop(null);
        this.hero.applySkin("PrisonerDefault");
        this.hero.setPosCase(throne.cx - 35, throne.cy, null, null);
        this.hero.setGlitch(true);
        this.hero.isAlwaysUpdated = true;
        var spit: Array<HSprite> = ([] : Array<HSprite>);
        var previousVX: Array<Float> = [0.0];
        var previousVY: Array<Float> = [0.0];
        this.whiteFlash = new h2d.Graphics(null);
        this.whiteFlash.alpha = 0.0;
        Main.ME.root.addChildAt(this.whiteFlash, Const.ROOT_DP_MAX);
        this.blackMask = new h2d.Graphics(null);
        this.root.addChildAt(this.blackMask, 0);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSbAdd = new h2d.SpriteBatch(assetsFx.pages[0], null);
        this.fxSbAdd.blendMode = h2d.BlendMode.Add;
        this.fxSbAdd.hasRotationScale = true;
        this.fxSbAdd.smooth = false;
        this.root.addChildAt(this.fxSbAdd, 5);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSbNormal = new h2d.SpriteBatch(assetsFx2.pages[0], null);
        this.fxSbNormal.hasRotationScale = true;
        this.fxSbNormal.smooth = false;
        this.root.addChildAt(this.fxSbNormal, 5);
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxPool = new ParticlePool(assetsFx3.pages[0], 2048, 30);
        var jumpSkill: tool.mainSkills.Jump = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.Jump) : tool.mainSkills.Jump);
        this.cm.__beginNewQueue();
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.blackMask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.blackMask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, cast 1, 0.0, cast 2000);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.stopTracking();
    }, 0, null);
        this.cm.__add(function(): Void {

        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.set_zoom(1.3);
        curLevelViewport.updateSizes();
    
        }, 0, null);
        this.cm.__add(function() {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var var17: Float = (throne.cy + throne.yr) * 24.0 - throne.hei * 0.5 - 24.0;
        var var21: Float = throne.cx + throne.xr;
        curLevelViewport.x = curLevelViewport.tx = var21 * 24.0 + 384.0;
        curLevelViewport.ty = var17;
        curLevelViewport.y = var17;
        curLevelViewport.dx = curLevelViewport.dy = 0.0;
        curLevelViewport.updateRealPos();
        curLevelViewport.oldRealX = curLevelViewport.realX;
        curLevelViewport.oldRealY = curLevelViewport.realY;
    }, 0, null);
        this.cm.__add(function(): Void {

        var var49: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var var6: Null<Float> = 0.25;
        if (var6 == null) {
            var6 = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(var6, Float);
        var cd2: Cooldown = curLevelViewport.cd;
        var var32: Float = Math.ffloor(99999.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var14: CdInst = cd2._getCdObject(159383552);
        if (var14 != null && var32 < var14.frames && false) {
        } else {
            if (var32 <= 0.0) {
                if (var14 != null) {
                    cd2.cdList.remove(var14);
                    var14.frames = 0.0;
                    var14.cb = null;
                    cd2.fastCheck.remove(var14.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var14 != null) {
                    var14.frames = var32;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var32));
                }
            }
            if (null != null) {
                if (var32 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var49 = cd2._getCdObject(159383552);
                    if (var49 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var49.cb = null;
                }
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo((throne.cx + throne.xr) * 24.0 - 48.0, (throne.cy + throne.yr) * 24.0 - throne.hei * 0.5 - 24.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 4500, null);
        this.cm.__add(function(): Void {
        this.king.say(GetText.inlineL113(Lang.t, "Y'a pas à dire...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().play("wineDrink", null, null).play("winePose", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_potion_drink.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null), 500, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 4000, null);
        this.cm.__add(function(): Void {
        this.king.say(GetText.inlineL113(Lang.t, "On se fait quand même BIEN chier, maintenant...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {

        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        for (var12 in cd2.cdList) {
            if (var12.k == 159383552) {
                cd2.cdList.remove(var12);
                var12.frames = 0.0;
                var12.cb = null;
                cd2.fastCheck.remove(var12.k);
                break;
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {

        var var49: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var var6: Null<Float> = 0.5;
        if (var6 == null) {
            var6 = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(var6, Float);
        var cd2: Cooldown = curLevelViewport.cd;
        var var32: Float = Math.ffloor(2.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var14: CdInst = cd2._getCdObject(159383552);
        if (var14 != null && var32 < var14.frames && false) {
        } else {
            if (var32 <= 0.0) {
                if (var14 != null) {
                    cd2.cdList.remove(var14);
                    var14.frames = 0.0;
                    var14.cb = null;
                    cd2.fastCheck.remove(var14.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var14 != null) {
                    var14.frames = var32;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var32));
                }
            }
            if (null != null) {
                if (var32 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var49 = cd2._getCdObject(159383552);
                    if (var49 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var49.cb = null;
                }
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x - 72.0, pr.Game.ME.curLevel.viewport.y, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(this.hero, throne, cast 240, cast 99999, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.surprise(this.king, null), 500, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().play("wineSpit", null, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 60, null);
        this.cm.__add(function() {
        var var2: Null<Int> = 1;
        var var5: Null<Bool> = true;
        if (var5 == null) {
            var5 = false;
        }
        if (var2 == null) {
            var2 = 99999;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "spit", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        hSprite.get_anim().play("spit", var2, null);
        if (cast(var5, Bool)) {
            hSprite.get_anim().killAfterPlay();
        }
        spit[0] = hSprite;
    }, 0, null);
        this.cm.__add(() -> {
        var var15: Float = throne.cx + throne.xr;
        var var30: Float = (throne.cy + throne.yr) * 24.0 - throne.hei * 0.5;
        spit[0].posChanged = true;
        spit[0].x = var15 * 24.0 - 62.400000000000006;
        spit[0].posChanged = true;
        spit[0].y = var30 - 38.400000000000006;
        return;
    }, 0, null);
        this.cm.__add(function() {
        var curLevelLAudio: LevelAudio = pr.Game.ME.curLevel.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_spit_wine.wav", hxd.res.Sound) : hxd.res.Sound);
        var arg0King: en.KingSkin = this.king;
        var arg0King2: en.KingSkin = this.king;
        curLevelLAudio.playEventAt(loadCache2, (arg0King.cx + arg0King.xr) * 24.0, (arg0King2.cy + arg0King2.yr) * 24.0 - arg0King2.hei * 0.5, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.scroller.addChildAt(spit[0], Const.DP_ROOM_FRONT_HERO);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 800, null);
        this.cm.__add(function(): Void {
        this.king.say(GetText.inlineL113(Lang.t, "Qu'est ce que...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.collisionMode = CollisionMode.Normal;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.hasGravity = true;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().play("wineThrow", null, null).play("wineThrowIdle", 1, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {

        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        var var17: Float = (this).king.get_headX() + (this).king.dir * 7;
        var var20: Float = (this).king.get_headY() - 7.0;
        var arg0King: en.KingSkin = (this).king;
        curLevelFx.throwWineGlass(var17, var20, (arg0King.cy + arg0King.yr) * 24.0, -(this).king.dir);
    
        }, 100, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.hasWineGlass = false;
    }, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = this.hero.spr.get_anim().play("idleThink", null, null);
        play2.play("think", 1, true);
        play2.play("idleThink", 1, true);
        play2.reverse();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("what", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.surprise(this.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().play("what", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.surprise(this.king, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("crouch", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().play("crouch", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/hero/duck.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        if (jumpSkill != null) {
            this.cm.__add(function(): Void {
        jumpSkill.normalJump();
    }, 0, null);
            this.cm.__add(() -> {
        var king2: en.KingSkin = this.king;
        king2.dy -= cast(jumpSkill.skillInfos.props.power, Float) + cast(jumpSkill.skillInfos.props.buff, Float);
        return;
    }, 0, null);
        }
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("crouch", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().play("crouch", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/hero/duck.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("crouch", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().play("crouch", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/hero/duck.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        if (jumpSkill != null) {
            this.cm.__add(function(): Void {
        jumpSkill.normalJump();
    }, 0, null);
            this.cm.__add(() -> {
        var king2: en.KingSkin = this.king;
        king2.dy -= cast(jumpSkill.skillInfos.props.power, Float) + cast(jumpSkill.skillInfos.props.buff, Float);
        return;
    }, 0, null);
        }
        this.cm.__add(function(): Void {

    
        }, 1500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("fuckOff", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().play("fuckOff", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 2000, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        var var8: Int = (-this.hero.dir >= 0 ? 1 : -1);
        if (arg0Hero.onDirChange != null && arg0Hero.dir != var8) {
            arg0Hero.onDirChange(var8);
        }
        arg0Hero.dir = var8;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("idleWineRetreat", null, null).play("wineRetreat", 99999, true);
    }, 0, null);
        this.cm.__add(function() {
        var arg0King: en.KingSkin = this.king;
        var var8: Int = (-this.king.dir >= 0 ? 1 : -1);
        if (arg0King.onDirChange != null && arg0King.dir != var8) {
            arg0King.onDirChange(var8);
        }
        arg0King.dir = var8;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().play("idleWineRetreat", null, null).onEnd(() -> this.cm.signal("next")).play("wineRetreat", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "next");
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {

        var arg0Hero2: en.Hero = (this).hero;
        (this).walkUntil((this).hero, (arg0Hero2.cx + arg0Hero2.xr) * 24.0 - 144.0, null, 0.1, true, function() {
        (this).hero.spr.get_anim().play("wineRetreatReady", null, null).stopOnLastFrame();
        var arg0Hero: en.Hero = (this).hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != 1) {
            arg0Hero.onDirChange(1);
        }
        arg0Hero.dir = 1;
    });
    
        }, 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {

        var arg0King2: en.KingSkin = (this).king;
        (this).walkUntil((this).king, (arg0King2.cx + arg0King2.xr) * 24.0 + 144.0, null, 0.1, true, function() {
        (this).king.spr.get_anim().play("wineRetreatReady", null, null).stopOnLastFrame();
        var arg0King: en.KingSkin = (this).king;
        if (arg0King.onDirChange != null && arg0King.dir != -1) {
            arg0King.onDirChange(-1);
        }
        arg0King.dir = -1;
    });
    
        }, 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeReversedS(0.75, 0.75, 4.0);
    }, 0, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var king3: Float = Math.ffloor(3.8 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(826277888);
        if (var8 != null && king3 < var8.frames && false) {
        } else {
            if (king3 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(826277888, true);
                if (var8 != null) {
                    var8.frames = king3;
                } else {
                    arg0Cd.cdList.push(new CdInst(826277888, king3));
                }
            }
            if (null != null) {
                if (king3 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(826277888);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${826277888}): cooldown ${826277888} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        Audio.ME.playMusic(tool.MusicManager.get("ending_king_throne_glitch", null), null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        previousVX[0] = pr.Game.ME.curLevel.viewport.x;
    }, 0, null);
        this.cm.__add(function(): Void {
        previousVY[0] = pr.Game.ME.curLevel.viewport.y;
    }, 0, null);
        this.cm.__add(function(): Void {

        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.set_zoom(2.0);
        curLevelViewport.updateSizes();
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.king, true);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, true);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {

        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.set_zoom(1.0);
        curLevelViewport.updateSizes();
    
        }, 0, null);
        this.cm.__add(() -> {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var var9: Float = previousVX[0];
        curLevelViewport.tx = var9;
        curLevelViewport.x = var9;
        var var17: Float = previousVY[0];
        curLevelViewport.y = curLevelViewport.ty = var17 + 48.0;
        curLevelViewport.dx = curLevelViewport.dy = 0.0;
        curLevelViewport.updateRealPos();
        curLevelViewport.oldRealX = curLevelViewport.realX;
        curLevelViewport.oldRealY = curLevelViewport.realY;
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.stopTracking();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var king3: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(830472192);
        if (var8 != null && king3 < var8.frames && false) {
        } else {
            if (king3 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(830472192, true);
                if (var8 != null) {
                    var8.frames = king3;
                } else {
                    arg0Cd.cdList.push(new CdInst(830472192, king3));
                }
            }
            if (null != null) {
                if (king3 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(830472192);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${830472192}): cooldown ${830472192} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("dash", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().play("dash", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.bump(2.0, 0.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.bump(-2.0, 0.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.whiteFlash.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.whiteFlash.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, cast 0, 1.0, 40.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.king.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.cancelShake();
    }, 0, null);
        this.cm.__add(function() {
        var arg0Cd: Cooldown = this.cd;
        for (var8 in arg0Cd.cdList) {
            if (var8.k == 830472192) {
                arg0Cd.cdList.remove(var8);
                var8.frames = 0.0;
                var8.cb = null;
                arg0Cd.fastCheck.remove(var8.k);
                break;
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 600, null);
        this.cm.__add(function(): Void {
        this.showLogo();
    }, 0, null);
        this.onResize();
    }

    public function showLogo(): Void {
        super.disableBars();
        this.hero.applySkin(this.previousSkin);
        var tw2: Tweenie = Main.ME.tw;
        var var8: (Void -> Dynamic) = () -> this.whiteFlash.alpha;
        var var9: (Void -> Float);
        if (var8 == null) {
            var9 = null;
        } else {
            var9 = () -> cast(var8(), Float);
        }
        var var10: ((Dynamic) -> Void) = (_setV) -> this.whiteFlash.alpha = cast(_setV, Float);
        var var11: ((Float) -> Void);
        var11 = var10;
        var _tween: Tween = Tweenie.inlineL357(tw2, var9, var11, null, 0.0, 200.0);
        this.blackMask.alpha = 1.0;
        var get2: SpriteLib = Assets.lib.get("atlas/titleScreen.atlas");
        var var23: Null<Int> = 0;
        var var46: Null<Float> = 0.5;
        var var48: Null<Float> = 0.5;
        if (var48 == null) {
            var48 = 0.0;
        }
        if (var46 == null) {
            var46 = 0.0;
        }
        if (var23 == null) {
            var23 = 0;
        }
        var hSprite: HSprite = new HSprite(get2, "logo", var23, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var46, Float);
        pivot2.centerFactorY = cast(var48, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.logo = hSprite;
        this.logo.smooth = true;
        this.root.addChildAt(this.logo, 1);
        this.onResize();
        var tw3: Tweenie = this.tw;
        var var59: (Void -> Dynamic) = () -> this.logo.alpha;
        var var60: (Void -> Float);
        if (var59 == null) {
            var60 = null;
        } else {
            var60 = () -> cast(var59(), Float);
        }
        var var61: ((Dynamic) -> Void) = (_setV) -> this.logo.alpha = cast(_setV, Float);
        var var62: ((Float) -> Void);
        var62 = var61;
        _tween = Tweenie.inlineL357(tw3, var60, var62, cast 0, 1.0, 200.0);
        var tw4: Tweenie = this.tw;
        var var71: (Void -> Dynamic) = () -> this.logo.scaleX;
        var var72: (Void -> Float);
        if (var71 == null) {
            var72 = null;
        } else {
            var72 = () -> cast(var71(), Float);
        }
        var var73: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Logo: HSprite = this.logo;
        arg0Logo.posChanged = true;
        arg0Logo.scaleX = cast(_setV, Float);
    };
        var var74: ((Float) -> Void);
        var74 = var73;
        _tween = tw4.create_(var72, var74, Main.ME.pixelScale * 1.5 * 0.5, Main.ME.pixelScale * 0.98 * 0.5, TType.TBurnOut, 200.0);
        var tw5: Tweenie = this.tw;
        var var95: (Void -> Dynamic) = () -> this.logo.scaleY;
        var var96: (Void -> Float);
        if (var95 == null) {
            var96 = null;
        } else {
            var96 = () -> cast(var95(), Float);
        }
        var var97: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Logo: HSprite = this.logo;
        arg0Logo.posChanged = true;
        arg0Logo.scaleY = cast(_setV, Float);
    };
        var var98: ((Float) -> Void);
        var98 = var97;
        _tween = tw5.create_(var96, var98, Main.ME.pixelScale * 1.5 * 0.5, Main.ME.pixelScale * 0.98 * 0.5, TType.TBurnOut, 200.0);
        this.delayer.addS(null, function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var var21: (Void -> Float);
        var var23: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.logo.scaleX;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var tw2: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Logo: HSprite = this.logo;
        arg0Logo.posChanged = true;
        arg0Logo.scaleX = cast(_setV, Float);
        };
        var6 = tw2;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, Main.ME.pixelScale * 0.5, 50.0);
        var arg0Tw2: Tweenie = this.tw;
        var var20: (Void -> Dynamic) = () -> this.logo.scaleY;
        if (var20 == null) {
            var21 = null;
        } else {
            var21 = () -> cast(var20(), Float);
        }
        var var22: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Logo: HSprite = this.logo;
        arg0Logo.posChanged = true;
        arg0Logo.scaleY = cast(_setV, Float);
        };
        var23 = var22;
        _tween = Tweenie.inlineL357(arg0Tw2, var21, var23, null, Main.ME.pixelScale * 0.5, 50.0);
    }, 0.21);
        this.delayer.addS(null, function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.logo.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var tw2: ((Dynamic) -> Void) = (_setV) -> this.logo.alpha = cast(_setV, Float);
        var6 = tw2;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 0.0, 1300.0);
        _tween.onEnd = function() {
        var cr: Credits = new Credits(EndRunKind.CollectorKilledByKing);
        cr.onDisposeCb = () -> this.checkForSpeedrun(function(): Void {

        pr.Game.ME.user.endMainGame();
        Main.ME.writeSave();
        Main.ME.transition(null, () -> new TitleScreen(null), true, null, null);
    
        });
        };
    }, 3.0);
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.whiteFlash != null) {
            this.whiteFlash.clear();
            this.whiteFlash.beginFill(16777215);
            var whiteFlash2: h2d.Graphics = this.whiteFlash;
            var var8: Int = Process.CUSTOM_STAGE_WIDTH;
            if (var8 > 0) {
                var8 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var8 = hxd.Window.getInstance().get_width();
            }
            var var12: Float = var8;
            var8 = Process.CUSTOM_STAGE_HEIGHT;
            if (var8 > 0) {
                var8 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var8 = hxd.Window.getInstance().get_height();
            }
            whiteFlash2.drawRect(0.0, 0.0, var12, var8);
            this.whiteFlash.endFill();
        }
        if (this.blackMask != null) {
            this.blackMask.clear();
            this.blackMask.beginFill(0);
            var blackMask2: h2d.Graphics = this.blackMask;
            var var41: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var41 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var41 = hxd.Window.getInstance().get_width();
            }
            var var43: Float = var41;
            var var48: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var48 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var48 = hxd.Window.getInstance().get_height();
            }
            blackMask2.drawRect(0.0, 0.0, var43, var48);
            this.blackMask.endFill();
        }
        if (this.logo != null) {
            var logo2: HSprite = this.logo;
            var var55: Float = Main.ME.pixelScale * 0.5;
            logo2.posChanged = true;
            logo2.scaleX = var55;
            logo2.posChanged = true;
            logo2.scaleY = var55;
            var logo3: HSprite = this.logo;
            var var62: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var62 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var62 = hxd.Window.getInstance().get_width();
            }
            var var67: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var67 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var67 = hxd.Window.getInstance().get_height();
            }
            logo3.posChanged = true;
            logo3.x = var62 >> 1;
            logo3.posChanged = true;
            logo3.y = var67 >> 1;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.fxPool.dispose();
        this.fxPool = null;
        var whiteFlash2: h2d.Graphics = this.whiteFlash;
        if (whiteFlash2 != null && whiteFlash2.parent != null) {
            whiteFlash2.parent.removeChild(whiteFlash2);
        }
        var logo2: HSprite = this.logo;
        if (logo2 != null && logo2.parent != null) {
            logo2.parent.removeChild(logo2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.fxPool.update(this.tmod * 0.5, null);
        var var20: Float;
        if (this.cd.fastCheck.exists(826277888)) {
            var offX: Int = 20;
            var hero2: en.Hero = this.hero;
            var hero3: en.Hero = this.hero;
            pr.Game.ME.curLevel.fx.chargePunchGolem(0, (hero2.cx + hero2.xr) * 24.0 - offX, (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5, 100.0, Cooldown.inlineL215(1.0, this.cd, 826277888), 16777215);
            var king2: en.KingSkin = this.king;
            var king3: en.KingSkin = this.king;
            pr.Game.ME.curLevel.fx.chargePunchGolem(1, (king2.cx + king2.xr) * 24.0 + offX, (king3.cy + king3.yr) * 24.0 - king3.hei * 0.5, 100.0, Cooldown.inlineL215(1.0, this.cd, 826277888), 16777215);
            var hero4: en.Hero = this.hero;
            var hero5: en.Hero = this.hero;
            pr.Game.ME.curLevel.fx.chargeCircleToDot((hero4.cx + hero4.xr) * 24.0 - offX, (hero5.cy + hero5.yr) * 24.0 - hero5.hei * 0.5, 50.0, Cooldown.inlineL215(1.0, this.cd, 826277888), 16711680, null);
            var king4: en.KingSkin = this.king;
            var king5: en.KingSkin = this.king;
            pr.Game.ME.curLevel.fx.chargeCircleToDot((king4.cx + king4.xr) * 24.0 + offX, (king5.cy + king5.yr) * 24.0 - king5.hei * 0.5, 50.0, Cooldown.inlineL215(1.0, this.cd, 826277888), 16711680, null);
            var cd2: Cooldown = this.cd;
            var var156: Float = 0.1 * this.cd.baseFps;
            var var33: Bool;
            if (cd2.fastCheck.exists(838860800)) {
                var33 = true;
            } else {
                var20 = Math.ffloor(var156 * 1000.0);
                var20 /= 1000.0;
                var var35: CdInst;
                var35 = cd2._getCdObject(838860800);
                if (var35 != null && var20 < var35.frames && false) {
                } else {
                    if (var20 <= 0.0) {
                        if (var35 != null) {
                            cd2.cdList.remove(var35);
                            var35.frames = 0.0;
                            var35.cb = null;
                            cd2.fastCheck.remove(var35.k);
                        }
                    } else {
                        cd2.fastCheck.set(838860800, true);
                        if (var35 != null) {
                            var35.frames = var20;
                        } else {
                            cd2.cdList.push(new CdInst(838860800, var20));
                        }
                    }
                    if (null != null) {
                        if (var20 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var178: CdInst;
                            var178 = cd2._getCdObject(838860800);
                            if (var178 == null) {
                                throw 'cannot bind onComplete(${838860800}): cooldown ${838860800} isn\'t running';
                            }
                            var178.cb = null;
                        }
                    }
                }
                var33 = false;
            }
            if (!var33) {
                var curLevelFx2: Fx;
                curLevelFx2 = pr.Game.ME.curLevel.fx;
                var hero6: en.Hero;
                hero6 = this.hero;
                var var5: Float;
                var5 = (hero6.cx + hero6.xr) * 24.0 - offX;
                var20 = Math.random() * 50.0;
                var20 *= Std.random(2) * 2 - 1;
                var5 += var20;
                var hero7: en.Hero;
                hero7 = this.hero;
                var hero8: en.Hero;
                hero8 = this.hero;
                var hero9: en.Hero;
                hero9 = this.hero;
                curLevelFx2.lightningBolt(var5, (hero7.cy + hero7.yr) * 24.0, (hero8.cx + hero8.xr) * 24.0 - offX, (hero9.cy + hero9.yr) * 24.0 - hero9.hei * 0.5, 5.0, 16777215, 16711680, cast 1, true, false);
                var curLevelFx: Fx;
                curLevelFx = pr.Game.ME.curLevel.fx;
                var king6: en.KingSkin;
                king6 = this.king;
                var20 = (king6.cx + king6.xr) * 24.0 + offX + Math.random() * 50.0 * (Std.random(2) * 2 - 1);
                var king7: en.KingSkin;
                king7 = this.king;
                var king8: en.KingSkin;
                king8 = this.king;
                var king9: en.KingSkin;
                king9 = this.king;
                curLevelFx.lightningBolt(var20, (king7.cy + king7.yr) * 24.0, (king8.cx + king8.xr) * 24.0 + offX, (king9.cy + king9.yr) * 24.0 - king9.hei * 0.5, 5.0, 16777215, 16711680, cast 1, true, false);
            }
        }
        if (this.cd.fastCheck.exists(830472192)) {
            pr.Game.ME.curLevel.fx.tailLineDots(this.hero, 16711680, 1.0, 2.0, cast 1);
            pr.Game.ME.curLevel.fx.tailLineDots(this.king, 16711680, 1.0, 2.0, cast 1);
            var cd3: Cooldown = this.cd;
            var var308: Float = 0.06 * this.cd.baseFps;
            var var312: Bool;
            if (cd3.fastCheck.exists(#if deadcells_windows 845152256 #else 843055104 #end)) {
                var312 = true;
            } else {
                var20 = Math.ffloor(var308 * 1000.0);
                var20 /= 1000.0;
                var var317: CdInst;
                var317 = cd3._getCdObject(#if deadcells_windows 845152256 #else 843055104 #end);
                if (var317 != null && var20 < var317.frames && false) {
                } else {
                    if (var20 <= 0.0) {
                        if (var317 != null) {
                            cd3.cdList.remove(var317);
                            var317.frames = 0.0;
                            var317.cb = null;
                            cd3.fastCheck.remove(var317.k);
                        }
                    } else {
                        cd3.fastCheck.set(#if deadcells_windows 845152256 #else 843055104 #end, true);
                        if (var317 != null) {
                            var317.frames = var20;
                        } else {
                            cd3.cdList.push(new CdInst(#if deadcells_windows 845152256 #else 843055104 #end, var20));
                        }
                    }
                    if (null != null) {
                        if (var20 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var337: CdInst;
                            var337 = cd3._getCdObject(#if deadcells_windows 845152256 #else 843055104 #end);
                            if (var337 == null) {
                                throw 'cannot bind onComplete(${#if deadcells_windows 845152256 #else 843055104 #end}): cooldown ${#if deadcells_windows 845152256 #else 843055104 #end} isn\'t running';
                            }
                            var337.cb = null;
                        }
                    }
                }
                var312 = false;
            }
            if (var312) {
                tool.OnionSkin.fromEntity(this.hero, null, 16711680, 0.15);
                tool.OnionSkin.fromEntity(this.king, null, 16711680, 0.15);
            }
        }
        if (this.logo != null && this.logo.alpha == 1.0) {
            var c1: Int = 16711680;
            var c2: Int = 9255201;
            var i: Int = 0;
            while (i < 3) {
                i++;
                var z: Float;
                z = Math.random() * 0.9;
                var assetsFxTile: tool.FxTileCache;
                assetsFxTile = Assets.fxTile;
                var var373: Array<tool.FxTileCache.FxTile>;
                var373 = cast assetsFxTile._fxDotLarge;
                var var70: Array<tool.FxTileCache.FxTile>;
                var70 = cast assetsFxTile._fxDotLarge;
                var random2: Int;
                random2 = Std.random(assetsFxTile._fxDotLarge.length);
                var var72: tool.FxTileCache.FxTile;
                var72 = var373[random2];
                var var380: Int;
                if (Process.CUSTOM_STAGE_WIDTH > 0) {
                    var380 = Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var380 = hxd.Window.getInstance().get_width();
                }
                var random3: Float;
                random3 = Std.random(var380);
                var var387: Int;
                if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                    var387 = Process.CUSTOM_STAGE_HEIGHT;
                } else {
                    var387 = hxd.Window.getInstance().get_height();
                }
                var var393: Float;
                var393 = 0.9 + Math.random() * 0.4999999999999999;
                var p: HParticle;
                p = this.fxPool.alloc(this.fxSbAdd, var72, random3, var387 * var393, false, null, null);
                var var402: Int;
                if (Std.random(2) == 0) {
                    var402 = c1;
                } else {
                    var402 = c2;
                }
                var var406: Float;
                var406 = 16777215 >>> 16;
                var var411: Float;
                var411 = ((var402 >>> 16) - var406) * 1.0;
                var var412: Float;
                var412 = var406 + var411;
                p.r = Std.int((var406 + var411 > 0.0 ? var412 + 0.5 : (var412 < 0.0 ? var412 - 0.5 : 0.0))) / 255.0;
                var var426: Float;
                var426 = 16777215 >>> 8 & 255;
                var var433: Float;
                var433 = var426 + ((var402 >>> 8 & 255) - var426) * 1.0;
                p.g = Std.int((var433 > 0.0 ? var433 + 0.5 : (var433 < 0.0 ? var433 - 0.5 : 0.0))) / 255.0;
                var var445: Float;
                var445 = 16777215 & 255;
                var var449: Float;
                var449 = ((var402 & 255) - var445) * 1.0;
                var var450: Float;
                var450 = var445 + var449;
                p.b = Std.int((var445 + var449 > 0.0 ? var450 + 0.5 : (var450 < 0.0 ? var450 - 0.5 : 0.0))) / 255.0;
                p.setFadeS((0.6 + Math.random() * 0.4) * (0.2 + 0.8 * (1.0 - z)), 0.9, 1.0);
                p.alphaFlicker = 0.1;
                var var87: Main;
                var87 = Main.ME;
                var pixelScale2: Float;
                pixelScale2 = var87.pixelScale;
                p.scaleX = p.scaleY = (1.0 + z) * var87.pixelScale;
                var var486: Float;
                var486 = Math.random() * (Std.random(2) * 2 - 1);
                var var488: Main;
                var488 = Main.ME;
                var pixelScale3: Float;
                pixelScale3 = var488.pixelScale;
                p.dx = var486 * var488.pixelScale;
                var var495: Float;
                var495 = 3.0 + Math.random() * 4.0;
                var var498: Main;
                var498 = Main.ME;
                var pixelScale4: Float;
                pixelScale4 = var498.pixelScale;
                p.dy = -var495 * var498.pixelScale;
                var var511: Float;
                var511 = Math.random() * 0.04 * (Std.random(2) * 2 - 1);
                var var513: Main;
                var513 = Main.ME;
                var pixelScale5: Float;
                pixelScale5 = var513.pixelScale;
                p.gx = var511 * var513.pixelScale;
                var var520: Float;
                var520 = 0.03 + Math.random() * 0.04000000000000001;
                var var523: Main;
                var523 = Main.ME;
                var pixelScale6: Float;
                pixelScale6 = var523.pixelScale;
                p.gy = -var520 * var523.pixelScale;
                p.frictX = p.frictY = 0.94;
                var pDx: Float;
                pDx = p.dx;
                var var529: Float;
                var529 = Math.atan2(p.dy, p.dx);
                p.rotation = var529;
                p.set_lifeS(1.0 + Math.random() * 2.0);
                p.onUpdate = function(p: HParticle) {
        if (this.logo.alpha != 1.0) {
            p.set_lifeS(0.0);
        }
    };
            }
        }
    }





































}

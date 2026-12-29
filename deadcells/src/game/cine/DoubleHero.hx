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
        var kingDir: Int = -1;
        if (king3.onDirChange != null && king3.dir != kingDir) {
            king3.onDirChange(kingDir);
        }
        king3.dir = kingDir;
        this.king.collisionMode = CollisionMode.None;
        this.king.hasGravity = false;
        this.king.setPosPixel(((throne.spr != null ? throne.spr.x : (throne.cx + throne.xr) * 24.0)) - 12.0 + 10.0, ((throne.spr != null ? throne.spr.y : (throne.cy + throne.yr) * 24.0)) - 24.0 - 6.0);
        this.king.spr.get_anim().play("winePose", null, null).loop(null);
        this.hero.applySkin("PrisonerDefault");
        this.hero.setPosCase(throne.cx - 35, throne.cy, null, null);
        this.hero.setGlitch(true);
        this.hero.isAlwaysUpdated = true;
        var spit: Array<HSprite> = ([] : Array<HSprite>);
        var previousVX: Float = 0.0;
        var previousVY: Float = 0.0;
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
        this.cm.__add(function(): Void {
        this.tw.create_(function(): Dynamic { return this.blackMask.alpha; }, function(_setV: Dynamic): Void { this.blackMask.alpha = cast(_setV, Float); }, cast 1, 0.0, null, cast 2000);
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
        curLevelViewport.x = curLevelViewport.tx = (throne.cx + throne.xr) * 24.0 + 384.0;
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
        curLevelViewport.cd._setCd(159383552, 99999.0 * curLevelViewport.cd.baseFps, false, null);
    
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
        this.cm.__addParallel(function(): Void { pr.Game.ME.curLevel.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_potion_drink.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null); }, 500, null);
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
        curLevelViewport.cd._setCd(159383552, 2.0 * curLevelViewport.cd.baseFps, false, null);
    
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
        var __dcNs: Null<Bool> = null;
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        if (var5 == null) {
            var5 = false;
        }
        if (var2 == null) {
            var2 = 99999;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "spit", 0);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        hSprite.get_anim().play("spit", var2, null);
        if (cast(var5, Bool)) {
            hSprite.get_anim().killAfterPlay();
        }
        spit[0] = hSprite;
    }, 0, null);
        this.cm.__add(function(): Void {
        var spitX: Float = (throne.cx + throne.xr) * 24.0 - 62.400000000000006;
        var spitY: Float = ((throne.cy + throne.yr) * 24.0 - throne.hei * 0.5) - 38.400000000000006;
        spit[0].posChanged = true;
        spit[0].x = spitX;
        spit[0].posChanged = true;
        spit[0].y = spitY;
    }, 0, null);
        this.cm.__add(function(): Void {
        var lAudio = pr.Game.ME.curLevel.lAudio;
        var snd: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_spit_wine.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var arg0King: en.KingSkin = this.king;
        var arg0King2: en.KingSkin = this.king;
        lAudio.playEventAt(snd, (arg0King.cx + arg0King.xr) * 24.0, (arg0King2.cy + arg0King2.yr) * 24.0 - arg0King2.hei * 0.5, null, null, null);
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

        var levelFx = pr.Game.ME.curLevel.fx;
        var glassX: Float = (this).king.get_headX() + (this).king.dir * 7;
        var glassY: Float = (this).king.get_headY() - 7.0;
        var arg0King: en.KingSkin = (this).king;
        levelFx.throwWineGlass(glassX, glassY, (arg0King.cy + arg0King.yr) * 24.0, -(this).king.dir);
    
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
        var rtMotion19Target = pr.Game.ME.curLevel.lAudio;
        var rtMotion19Loader = hxd.Res.get_loader();
        rtMotion19Target.playEvent(rtMotion19Loader.loadCache("sfx/hero/duck.wav", hxd.res.Sound), 0.5, null, null);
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
        this.king.dy -= cast(jumpSkill.skillInfos.props.power, Float) + cast(jumpSkill.skillInfos.props.buff, Float);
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
        var rtMotion19Target = pr.Game.ME.curLevel.lAudio;
        var rtMotion19Loader = hxd.Res.get_loader();
        rtMotion19Target.playEvent(rtMotion19Loader.loadCache("sfx/hero/duck.wav", hxd.res.Sound), null, null, null);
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
        var rtMotion19Target = pr.Game.ME.curLevel.lAudio;
        var rtMotion19Loader = hxd.Res.get_loader();
        rtMotion19Target.playEvent(rtMotion19Loader.loadCache("sfx/hero/duck.wav", hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        if (jumpSkill != null) {
            this.cm.__add(function(): Void {
        jumpSkill.normalJump();
    }, 0, null);
            this.cm.__add(() -> {
        this.king.dy -= cast(jumpSkill.skillInfos.props.power, Float) + cast(jumpSkill.skillInfos.props.buff, Float);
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
        this.cd._setCd(826277888, 3.8 * this.cd.baseFps, false, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        Audio.ME.playMusic(tool.MusicManager.get("ending_king_throne_glitch", null), null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        previousVX = pr.Game.ME.curLevel.viewport.x;
    }, 0, null);
        this.cm.__add(function(): Void {
        previousVY = pr.Game.ME.curLevel.viewport.y;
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
        curLevelViewport.x = curLevelViewport.tx = previousVX;
        curLevelViewport.y = curLevelViewport.ty = previousVY + 48.0;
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
        this.cm.__add(function(): Void {
        this.cd._setCd(830472192, 99999.0 * this.cd.baseFps, false, null);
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
        this.cm.__add(function(): Void {
        this.tw.create_(function(): Dynamic { return this.whiteFlash.alpha; }, function(_setV: Dynamic): Void { this.whiteFlash.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 40.0);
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
        var _tween: Tween = Main.ME.tw.create_(function(): Dynamic {
            return this.whiteFlash.alpha;
        }, function(_setV: Dynamic): Void {
            this.whiteFlash.alpha = cast(_setV, Float);
        }, null, 0.0, null, 200.0);
        this.blackMask.alpha = 1.0;
        var logoLib: SpriteLib = Assets.lib.get("atlas/titleScreen.atlas");
        var frame: Null<Int> = 0;
        var xr: Null<Float> = 0.5;
        var yr: Null<Float> = 0.5;
        var smooth: Null<Bool> = null;
        var parent: h2d.Object<Dynamic> = null;
        if (yr == null) {
            yr = 0.0;
        }
        if (xr == null) {
            xr = 0.0;
        }
        if (frame == null) {
            frame = 0;
        }
        var logoSpr: HSprite = new HSprite(logoLib, "logo", frame, null);
        if (parent != null) {
            parent.addChild(logoSpr);
        }
        var logoPivot: SpritePivot = logoSpr.pivot;
        logoPivot.centerFactorX = cast(xr, Float);
        logoPivot.centerFactorY = cast(yr, Float);
        logoPivot.usingFactor = true;
        logoPivot.isUndefined = false;
        if (smooth != null) {
            logoSpr.smooth = smooth;
        }
        this.logo = logoSpr;
        this.logo.smooth = true;
        this.root.addChildAt(this.logo, 1);
        this.onResize();
        _tween = this.tw.create_(function(): Dynamic {
            return this.logo.alpha;
        }, function(_setV: Dynamic): Void {
            this.logo.alpha = cast(_setV, Float);
        }, 0, 1.0, null, 200.0);
        _tween = this.tw.create_(function(): Dynamic {
            return this.logo.scaleX;
        }, function(_setV: Dynamic): Void {
            var arg0Logo: HSprite = this.logo;
            arg0Logo.posChanged = true;
            arg0Logo.scaleX = cast(_setV, Float);
        }, Main.ME.pixelScale * 1.5 * 0.5, Main.ME.pixelScale * 0.98 * 0.5, TType.TBurnOut, 200.0);
        _tween = this.tw.create_(function(): Dynamic {
            return this.logo.scaleY;
        }, function(_setV: Dynamic): Void {
            var arg0Logo: HSprite = this.logo;
            arg0Logo.posChanged = true;
            arg0Logo.scaleY = cast(_setV, Float);
        }, Main.ME.pixelScale * 1.5 * 0.5, Main.ME.pixelScale * 0.98 * 0.5, TType.TBurnOut, 200.0);
        this.delayer.addS(null, function(): Void {
            var _tween2: Tween = this.tw.create_(function(): Dynamic {
                return this.logo.scaleX;
            }, function(_setV: Dynamic): Void {
                var arg0Logo: HSprite = this.logo;
                arg0Logo.posChanged = true;
                arg0Logo.scaleX = cast(_setV, Float);
            }, null, Main.ME.pixelScale * 0.5, null, 50.0);
            _tween2 = this.tw.create_(function(): Dynamic {
                return this.logo.scaleY;
            }, function(_setV: Dynamic): Void {
                var arg0Logo: HSprite = this.logo;
                arg0Logo.posChanged = true;
                arg0Logo.scaleY = cast(_setV, Float);
            }, null, Main.ME.pixelScale * 0.5, null, 50.0);
        }, 0.21);
        this.delayer.addS(null, function(): Void {
            var _tween3: Tween = this.tw.create_(function(): Dynamic {
                return this.logo.alpha;
            }, function(_setV: Dynamic): Void {
                this.logo.alpha = cast(_setV, Float);
            }, null, 0.0, null, 1300.0);
            _tween3.onEnd = function() {
                var cr: Credits = new Credits(EndRunKind.CollectorKilledByKing);
                cr.onDisposeCb = () -> this.checkForSpeedrun(function(): Void {
                    pr.Game.ME.user.endMainGame();
                    Main.ME.writeSave();
                    Main.ME.transition(null, () -> new TitleScreen(null), (null : Null<Bool>), null, null);
                });
            };
        }, 3.0);
    }
    public override function onResize(): Void {
        super.onResize();
        if (this.whiteFlash != null) {
            this.whiteFlash.clear();
            this.whiteFlash.beginFill(16777215);
            this.whiteFlash.drawRect(0.0, 0.0, cast(Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width(), Int), cast(Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height(), Int));
            this.whiteFlash.endFill();
        }
        if (this.blackMask != null) {
            this.blackMask.clear();
            this.blackMask.beginFill(0);
            this.blackMask.drawRect(0.0, 0.0, cast(Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width(), Int), cast(Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height(), Int));
            this.blackMask.endFill();
        }
        if (this.logo != null) {
            var logo: HSprite = this.logo;
            var var55: Float = Main.ME.pixelScale * 0.5;
            logo.posChanged = true;
            logo.scaleX = var55;
            logo.posChanged = true;
            logo.scaleY = var55;
            logo = this.logo;
            var var62: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var var67: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            logo.posChanged = true;
            logo.x = var62 >> 1;
            logo.posChanged = true;
            logo.y = var67 >> 1;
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
                cd2._setCd(838860800, var156, false, null);
                var33 = false;
            }
            if (!var33) {
                var curLevelFx2: Fx = pr.Game.ME.curLevel.fx;
                var hero6: en.Hero = this.hero;
                var var5: Float = (hero6.cx + hero6.xr) * 24.0 - offX;
                var5 += Math.random() * 50.0 * (Std.random(2) * 2 - 1);
                var hero7: en.Hero = this.hero;
                var hero8: en.Hero = this.hero;
                var hero9: en.Hero = this.hero;
                curLevelFx2.lightningBolt(var5, (hero7.cy + hero7.yr) * 24.0, (hero8.cx + hero8.xr) * 24.0 - offX, (hero9.cy + hero9.yr) * 24.0 - hero9.hei * 0.5, 5.0, 16777215, 16711680, cast 1, true, false);
                var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
                var king6: en.KingSkin = this.king;
                var kingBoltX: Float = (king6.cx + king6.xr) * 24.0 + offX + Math.random() * 50.0 * (Std.random(2) * 2 - 1);
                var king7: en.KingSkin = this.king;
                var king8: en.KingSkin = this.king;
                var king9: en.KingSkin = this.king;
                curLevelFx.lightningBolt(kingBoltX, (king7.cy + king7.yr) * 24.0, (king8.cx + king8.xr) * 24.0 + offX, (king9.cy + king9.yr) * 24.0 - king9.hei * 0.5, 5.0, 16777215, 16711680, cast 1, true, false);
            }
        }
        if (this.cd.fastCheck.exists(830472192)) {
            pr.Game.ME.curLevel.fx.tailLineDots(this.hero, 16711680, 1.0, 2.0, cast 1);
            pr.Game.ME.curLevel.fx.tailLineDots(this.king, 16711680, 1.0, 2.0, cast 1);
            var cd3: Cooldown = this.cd;
            var var312: Bool;
            var frames2: Float = 0.06 * this.cd.baseFps;
            if (cd3.fastCheck.exists(#if deadcells_windows 845152256 #else 843055104 #end)) {
                var312 = true;
            } else {
                cd3._setCd(#if deadcells_windows 845152256 #else 843055104 #end, frames2, false, null);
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
                var z: Float = Math.random() * 0.9;
                var assetsFxTile: tool.FxTileCache = Assets.fxTile;
                var var72: tool.FxTileCache.FxTile = assetsFxTile._fxDotLarge[Std.random(assetsFxTile._fxDotLarge.length)];
                var var380: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                var random3: Float = Std.random(var380);
                var var387: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
                var var393: Float = 0.9 + Math.random() * 0.4999999999999999;
                var p: HParticle = this.fxPool.alloc(this.fxSbAdd, var72, random3, var387 * var393, (null : { var __alloc: Int; }), null);
                var var402: Int = (Std.random(2) == 0 ? c1 : c2);
                p.colorize(var402);
                p.setFadeS((0.6 + Math.random() * 0.4) * (0.2 + 0.8 * (1.0 - z)), 0.9, 1.0);
                p.alphaFlicker = 0.1;
                                p.scaleX = p.scaleY = (1.0 + z) * Main.ME.pixelScale;
                var var486: Float = Math.random() * (Std.random(2) * 2 - 1);
                                p.dx = var486 * Main.ME.pixelScale;
                var var495: Float = 3.0 + Math.random() * 4.0;
                                p.dy = -var495 * Main.ME.pixelScale;
                var var511: Float = Math.random() * 0.04 * (Std.random(2) * 2 - 1);
                                p.gx = var511 * Main.ME.pixelScale;
                var var520: Float = 0.03 + Math.random() * 0.04000000000000001;
                                p.gy = -var520 * Main.ME.pixelScale;
                p.frictX = p.frictY = 0.94;
                var var529: Float = Math.atan2(p.dy, p.dx);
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

// This file has been completely decompiled.
package cine.coll;

import cine.EndRunKind;
import libs.Process;
import libs.data.GetText;
import tool.Consume;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.ColorMap;
import shader.DirLighted;
import shader.GlowKey;
import shader.NormalMap;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
import cine.Credits;

class EndCollectorPostSmash extends GameCinematic {
    public var hero: en.Hero;
    public var deadHero: HSprite;
    public var hom: en.Homunculus;
    public var endMask: h2d.Graphics;
    public var blackBg: HSprite;
    public var rayOfLight: HSprite;
    public var consumeFx: Consume;
    public var dissolutionLevel: Int;

    public function new() {
        this.dissolutionLevel = 0;
        super();
        this.hero = pr.Game.ME.hero;
        this.endMask = new h2d.Graphics(null);
        this.endMask.alpha = 0.0;
        pr.Game.ME.root.addChildAt(this.endMask, 999);
        super.showGameTime();
        this.onResize();
        var spriteLib: SpriteLib = Assets.getHeroLib(this.hero.getSkinInfo());
        var animGroup: String = "knee";
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var rpSmooth0: Null<Bool> = null;
        var rpParent0: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(spriteLib, animGroup, 0);
        if (rpParent0 != null) {
            rpParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rpSmooth0 != null) {
            hSprite.smooth = rpSmooth0;
        }
        this.deadHero = hSprite;
        this.deadHero.set_visible(false);
        var inf: Rows.SkinRow = this.hero.getSkinInfo();
        var map: h3d.mat.Texture = Assets.getHeroColorMap(inf);
        var normalTexture: h3d.mat.Texture = spriteLib.getNormalMapFromGroup(animGroup);
        if (map != null) {
            (cast this.deadHero.addShader(new ColorMap(map)) : ColorMap);
        }
        (cast this.deadHero.addShader(new DirLighted()) : DirLighted);
        (cast this.deadHero.addShader(new NormalMap(normalTexture)) : NormalMap);
        var glowColorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.hero.getGlowColorsData();
        if (glowColorsData != null && glowColorsData.length > 0) {
            (cast this.deadHero.addShader(new GlowKey(glowColorsData)) : GlowKey);
        }
        pr.Game.ME.curLevel.scroller.addChildAt(this.deadHero, Const.DP_ROOM_FRONT_HERO + 1);
        var rpSmooth1: Null<Bool> = null;
        var rpParent1: h2d.Object = null;
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (rpParent1 != null) {
            rpParent1.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (rpSmooth1 != null) {
            hSprite2.smooth = rpSmooth1;
        }
        this.blackBg = hSprite2;
        var blackBgColor: h3d.Vector = this.blackBg.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
        @:bypassAccessor blackBgColor.x = (n >> 16 & 255) / 255.0;
        @:bypassAccessor blackBgColor.y = (n >> 8 & 255) / 255.0;
        blackBgColor.z = (n & 255) / 255.0;
        blackBgColor.w = (n >>> 24) / 255.0;
        this.blackBg.alpha = 0.0;
        pr.Game.ME.curLevel.scroller.addChildAt(this.blackBg, Const.DP_ROOM_MAIN_BACK);
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = cast 1;
        var rpSmooth2: Null<Bool> = null;
        var rpParent2: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(pr.Game.ME.curLevel.slib, "endingLight", 0);
        if (rpParent2 != null) {
            rpParent2.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX2, Float);
        pivot4.centerFactorY = cast(centerFactorY2, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (rpSmooth2 != null) {
            hSprite3.smooth = rpSmooth2;
        }
        this.rayOfLight = hSprite3;
        var rayOfLight: HSprite = this.rayOfLight;
        rayOfLight.posChanged = true;
        @:bypassAccessor rayOfLight.scaleX = -this.hero.dir;
        this.rayOfLight.alpha = 0.0;
        pr.Game.ME.curLevel.scroller.addChildAt(this.rayOfLight, Const.DP_ROOM_MAIN_BACK);
        Audio.ME.overrideMusic(tool.MusicManager.get("obesvatory_end_loop", null), null, null);
        var audioTmp = pr.Game.ME.curLevel.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/cine/rtc_collector_dissolve_loop.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null).holdWhile(() -> !this.destroyed, true, function(chan: hxd.snd.Channel): Void { chan.set_volume(chan.volume + (this.dissolutionLevel / 100.0 - chan.volume) * 0.05); });
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        var fn: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        tw2.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(obj: Dynamic): Void { curLevelViewport.set_zoom(cast(obj, Float)); }, null, 1.3, null, cast 1000).update(curLevelViewport.updateSizes);
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().playCustomSequence("kickChest", 19, 34, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 2000, null);
        this.cm.__add(function(): Void {
        this.hero.say(GetText.inlineL113(Lang.t, "C'est enfin terminé... Quel gâchis !", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("what", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1000, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.dissolutionLevel = 1;
    }, 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        this.walkUntil(this.hero, (arg0Hero.cx + arg0Hero.xr) * 24.0 + 120 * -this.hero.dir, null, 0.15, true, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "walk");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        this.hero.say(GetText.inlineL113(Lang.t, "Le remède...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("lookAtHimself", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.dissolutionLevel = 5;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 2500, null);
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.say(GetText.inlineL113(Lang.t, "On dirait qu'il fonctionne.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        this.dissolutionLevel = 10;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.say(GetText.inlineL113(Lang.t, "Ma peau... Je suis en train de me consumer... Serait-ce la fin de ma malédiction ?", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        var cdInst: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var customSlowSpeed: Null<Float> = 0.2;
        if (customSlowSpeed == null) {
            customSlowSpeed = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(customSlowSpeed, Float);
        var cd2: Cooldown = curLevelViewport.cd;
        cd2._setCd(159383552, 3.0 * curLevelViewport.cd.baseFps, false, null);
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x + this.hero.dir * 30, pr.Game.ME.curLevel.viewport.y - 60.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("idleKnee", null, null).play("knee", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.bumpAng(Math.PI / 2.0, 0.5), 350, null);
    }, 0, null);
        this.cm.__add(function() {
        var arg0RayOfLight: HSprite = this.rayOfLight;
        var arg0Hero: en.Hero = this.hero;
        var hSprite: Float = (arg0Hero.cx + arg0Hero.xr) * 24.0 + this.hero.dir * 10;
        var arg0Hero2: en.Hero = this.hero;
        arg0RayOfLight.posChanged = true;
        @:bypassAccessor arg0RayOfLight.x = hSprite;
        arg0RayOfLight.posChanged = true;
        @:bypassAccessor arg0RayOfLight.y = (arg0Hero2.cy + arg0Hero2.yr) * 24.0;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
        var fn2: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var _tween: Tween = curLevelTw.create_(function(): Dynamic { return this.rayOfLight.alpha; }, function(_setV: Dynamic): Void { (this).rayOfLight.alpha = cast(_setV, Float); }, null, 0.75, null, cast 1000);
        }, 350, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
        var fn2: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var _tween: Tween = curLevelTw.create_(function(): Dynamic { return this.blackBg.alpha; }, function(_setV: Dynamic): Void { (this).blackBg.alpha = cast(_setV, Float); }, null, 1.0, null, cast 1000);
        }, 350, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1500, null);
        this.cm.__add(function(): Void {
        this.dissolutionLevel = 25;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.say(GetText.inlineL113(Lang.t, "Ce Royaume est peut-être perdu à jamais... mais au moins, je vais enfin trouver la paix.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.dissolutionLevel = 100;
    }, 0, null);
        this.cm.__add(function() {
        var customSlowSpeed: Float;
        var y: Float;
        this.hero.visible = false;
        this.deadHero.set_visible(true);
        var arg0DeadHero: HSprite = this.deadHero;
        var arg0Hero2: en.Hero = this.hero;
        var arg0Hero: en.Hero = this.hero;
        arg0DeadHero.posChanged = true;
        if (arg0Hero2.spr != null) {
            customSlowSpeed = arg0Hero2.spr.x;
        } else {
            customSlowSpeed = (arg0Hero2.cx + arg0Hero2.xr) * 24.0;
        }
        @:bypassAccessor arg0DeadHero.x = customSlowSpeed;
        arg0DeadHero.posChanged = true;
        if (arg0Hero.spr != null) {
            y = arg0Hero.spr.y;
        } else {
            y = (arg0Hero.cy + arg0Hero.yr) * 24.0;
        }
        @:bypassAccessor arg0DeadHero.y = y;
        var play: AnimManager = this.deadHero.get_anim().play("knee", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.1;
        }
        play.stopOnLastFrame();
        this.consumeFx = new Consume(this.deadHero, false);
        this.consumeFx.consume(tool.ConsumeDir.Down, 12, 1.5, 4.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
        var homunculus: en.Homunculus = new en.Homunculus(pr.Game.ME.curLevel, (this).hero.cx, (this).hero.cy, true, false, null);
        homunculus.init();
        (this).hom = homunculus;
        var arg0Hero2: en.Hero = (this).hero;
        var arg0Hero: en.Hero = (this).hero;
        (this).hom.setPosPixel((arg0Hero2.cx + arg0Hero2.xr) * 24.0, (arg0Hero.cy + arg0Hero.yr) * 24.0 - 1.0);
        var arg0Hom: en.Homunculus = (this).hom;
        var dir: Int = ((this).hero.dir >= 0 ? 1 : -1);
        if (arg0Hom.onDirChange != null && arg0Hom.dir != dir) {
            arg0Hom.onDirChange(dir);
        }
        @:bypassAccessor arg0Hom.dir = dir;
        }, 500, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1500, null);
        this.cm.__add(function(): Void {
        this.hero.say(GetText.inlineL113(Lang.t, "Adieu !", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1500, null);
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.dissolutionLevel = 0;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 3000, null);
        this.cm.__add(function(): Void {
        this.hom.say(GetText.inlineL113(Lang.t, "...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hom, null);
    }, 0, null);
        this.cm.__add(function() {
        var fn2: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var _tween: Tween = curLevelTw.create_(function(): Dynamic { return this.rayOfLight.alpha; }, function(_setV: Dynamic): Void { this.rayOfLight.alpha = cast(_setV, Float); }, null, 0.0, null, 300.0);
    }, 0, null);
        this.cm.__add(function() {
        var fn2: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var _tween: Tween = curLevelTw.create_(function(): Dynamic { return this.blackBg.alpha; }, function(_setV: Dynamic): Void { this.blackBg.alpha = cast(_setV, Float); }, null, 0.0, null, 300.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hom.say(GetText.inlineL113(Lang.t, "...Et bien quoi ??? Ça ne marche pas ?!", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        Audio.ME.stopMusic(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function() {
        var arg0Hom: en.Homunculus = this.hom;
        this.walkUntil(this.hom, (arg0Hom.cx + arg0Hom.xr) * 24.0 + 120.0, null, 0.1, true, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
        var customSlowSpeed: ((Float) -> Void);
        var arg0Tw: Tweenie = (this).tw;
        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.endMask.alpha; }, function(_setV: Dynamic): Void { (this).endMask.alpha = cast(_setV, Float); }, null, 1.0, null, cast 3000);
        }, 500, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var cdInst: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var customSlowSpeed: Null<Float> = 0.1;
        if (customSlowSpeed == null) {
            customSlowSpeed = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(customSlowSpeed, Float);
        var cd2: Cooldown = curLevelViewport.cd;
        cd2._setCd(159383552, 99999.0 * curLevelViewport.cd.baseFps, false, null);
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x - 500.0, pr.Game.ME.curLevel.viewport.y - 500.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 4000, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        this.onDisposeCb = function() {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        for (centerFactorX in cd2.cdList) {
            if (centerFactorX.k == 159383552) {
                cd2.cdList.remove(centerFactorX);
                centerFactorX.frames = 0.0;
                centerFactorX.cb = null;
                cd2.fastCheck.remove(centerFactorX.k);
                break;
            }
        }
        var arg0EndMask: h2d.Graphics = this.endMask;
        if (arg0EndMask != null && arg0EndMask.parent != null) {
            arg0EndMask.parent.removeChild(arg0EndMask);
        }
        new Credits(EndRunKind.CollectorKilledByPrisoner);
    };
    }

    public override function onDispose(): Void {
        super.onDispose();
        var deadHero: HSprite = this.deadHero;
        if (deadHero != null && deadHero.parent != null) {
            deadHero.parent.removeChild(deadHero);
        }
        var blackBg: HSprite = this.blackBg;
        if (blackBg != null && blackBg.parent != null) {
            blackBg.parent.removeChild(blackBg);
        }
        var endMask: h2d.Graphics = this.endMask;
        if (endMask != null && endMask.parent != null) {
            endMask.parent.removeChild(endMask);
        }
        var rayOfLight: HSprite = this.rayOfLight;
        if (rayOfLight != null && rayOfLight.parent != null) {
            rayOfLight.parent.removeChild(rayOfLight);
        }
        if (this.consumeFx != null) {
            this.consumeFx.dispose();
        }
    }

    public override function onResize(): Void { super.onResize(); if (this.endMask != null) { this.endMask.clear(); this.endMask.beginFill(0, 1.0); this.endMask.drawRect(0.0, 0.0, cast (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()), cast (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())); this.endMask.endFill(); } }

    public override function update(): Void {
        super.update();
        var blackBg2: HSprite = this.blackBg;
        blackBg2.scaleX = pr.Game.ME.curLevel.viewport.wid;
        var blackBg3: HSprite = this.blackBg;
        blackBg3.scaleY = pr.Game.ME.curLevel.viewport.hei;
        var blackBg4: HSprite = this.blackBg;
        var curLevelViewport2: Viewport = pr.Game.ME.curLevel.viewport;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        blackBg4.x = curLevelViewport2.realX - curLevelViewport2.wid * 0.5;
        blackBg4.y = curLevelViewport.realY - curLevelViewport.hei * 0.5;
        var flag: Bool;
        if (this.dissolutionLevel > 0) {
            var cd2: Cooldown = this.cd;
            var value: Float = 0.15 * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(834666496)) {
                flag2 = true;
            } else {
                var value2: Float;
                cd2._setCd(834666496, value, false, null);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            pr.Game.ME.curLevel.fx.heroDissolution(this.hero, this.dissolutionLevel);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.consumeFx != null) {
            this.consumeFx.update(this.tmod);
        }
    }
}

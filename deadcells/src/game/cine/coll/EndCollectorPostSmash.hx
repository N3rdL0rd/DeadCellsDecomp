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
        var var13: Null<Float> = 0.5;
        var var14: Null<Float> = 0.5;
        if (var14 == null) {
            var14 = 0.0;
        }
        if (var13 == null) {
            var13 = 0.0;
        }
        var hSprite: HSprite = new HSprite(spriteLib, animGroup, 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var13, Float);
        pivot2.centerFactorY = cast(var14, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.deadHero = hSprite;
        this.deadHero.set_visible(false);
        var inf: { var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; } = this.hero.getSkinInfo();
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
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.blackBg = hSprite2;
        var blackBgColor: h3d.Vector = this.blackBg.color;
        var var100: Null<Float> = 1.0;
        if (var100 == null) {
            var100 = 1.0;
        }
        var var33: Int = Std.int(cast(var100, Float) * 255.0) << 24 | 0;
        blackBgColor.x = (var33 >> 16 & 255) / 255.0;
        blackBgColor.y = (var33 >> 8 & 255) / 255.0;
        blackBgColor.z = (var33 & 255) / 255.0;
        blackBgColor.w = (var33 >>> 24) / 255.0;
        this.blackBg.alpha = 0.0;
        pr.Game.ME.curLevel.scroller.addChildAt(this.blackBg, Const.DP_ROOM_MAIN_BACK);
        var var138: Null<Float> = 0.5;
        var var140: Null<Float> = cast 1;
        if (var140 == null) {
            var140 = 0.0;
        }
        if (var138 == null) {
            var138 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(pr.Game.ME.curLevel.slib, "endingLight", 0, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var138, Float);
        pivot4.centerFactorY = cast(var140, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.rayOfLight = hSprite3;
        var rayOfLight2: HSprite = this.rayOfLight;
        rayOfLight2.posChanged = true;
        rayOfLight2.scaleX = -this.hero.dir;
        this.rayOfLight.alpha = 0.0;
        pr.Game.ME.curLevel.scroller.addChildAt(this.rayOfLight, Const.DP_ROOM_MAIN_BACK);
        Audio.ME.overrideMusic(tool.MusicManager.get("obesvatory_end_loop", null), null, null);
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/cine/rtc_collector_dissolve_loop.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null).holdWhile(() -> !this.destroyed, true, (chan) -> chan.set_volume(chan.volume + (this.dissolutionLevel / 100.0 - chan.volume) * 0.05));
        this.cm.__beginNewQueue();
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
        tw2.create_(var8, var10, null, 1.3, null, cast 1000).update(curLevelViewport.updateSizes);
    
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

        var var49: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var var6: Null<Float> = 0.2;
        if (var6 == null) {
            var6 = cast -1;
        }
        curLevelViewport.customSlowSpeed = cast(var6, Float);
        var cd2: Cooldown = curLevelViewport.cd;
        var var32: Float = Math.ffloor(3.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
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
        arg0RayOfLight.x = hSprite;
        arg0RayOfLight.posChanged = true;
        arg0RayOfLight.y = (arg0Hero2.cy + arg0Hero2.yr) * 24.0;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {

        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var var6: (Void -> Dynamic) = () -> (this).rayOfLight.alpha;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> (this).rayOfLight.alpha = cast(_setV, Float);
        var9 = var8;
        var _tween: Tween = Tweenie.inlineL357(curLevelTw, var7, var9, null, 0.75, cast 1000);
    
        }, 350, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {

        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var var6: (Void -> Dynamic) = () -> (this).blackBg.alpha;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> (this).blackBg.alpha = cast(_setV, Float);
        var9 = var8;
        var _tween: Tween = Tweenie.inlineL357(curLevelTw, var7, var9, null, 1.0, cast 1000);
    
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
        var var6: Float;
        var var36: Float;
        this.hero.visible = false;
        this.deadHero.set_visible(true);
        var arg0DeadHero: HSprite = this.deadHero;
        var arg0Hero2: en.Hero = this.hero;
        var arg0Hero: en.Hero = this.hero;
        arg0DeadHero.posChanged = true;
        if (arg0Hero2.spr != null) {
            var6 = arg0Hero2.spr.x;
        } else {
            var6 = (arg0Hero2.cx + arg0Hero2.xr) * 24.0;
        }
        arg0DeadHero.x = var6;
        arg0DeadHero.posChanged = true;
        if (arg0Hero.spr != null) {
            var36 = arg0Hero.spr.y;
        } else {
            var36 = (arg0Hero.cy + arg0Hero.yr) * 24.0;
        }
        arg0DeadHero.y = var36;
        var play2: AnimManager = this.deadHero.get_anim().play("knee", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.1;
        }
        play2.stopOnLastFrame();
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
        var var35: Int = ((this).hero.dir >= 0 ? 1 : -1);
        if (arg0Hom.onDirChange != null && arg0Hom.dir != var35) {
            arg0Hom.onDirChange(var35);
        }
        arg0Hom.dir = var35;
    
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
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var var6: (Void -> Dynamic) = () -> this.rayOfLight.alpha;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> this.rayOfLight.alpha = cast(_setV, Float);
        var9 = var8;
        var _tween: Tween = Tweenie.inlineL357(curLevelTw, var7, var9, null, 0.0, 300.0);
    }, 0, null);
        this.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var var6: (Void -> Dynamic) = () -> this.blackBg.alpha;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> this.blackBg.alpha = cast(_setV, Float);
        var9 = var8;
        var _tween: Tween = Tweenie.inlineL357(curLevelTw, var7, var9, null, 0.0, 300.0);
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

        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = (this).tw;
        var var3: (Void -> Dynamic) = () -> (this).endMask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> (this).endMask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, cast 3000);
    
        }, 500, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        var var49: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var var6: Null<Float> = 0.1;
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
        for (var13 in cd2.cdList) {
            if (var13.k == 159383552) {
                cd2.cdList.remove(var13);
                var13.frames = 0.0;
                var13.cb = null;
                cd2.fastCheck.remove(var13.k);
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
        var deadHero2: HSprite = this.deadHero;
        if (deadHero2 != null && deadHero2.parent != null) {
            deadHero2.parent.removeChild(deadHero2);
        }
        var blackBg2: HSprite = this.blackBg;
        if (blackBg2 != null && blackBg2.parent != null) {
            blackBg2.parent.removeChild(blackBg2);
        }
        var endMask2: h2d.Graphics = this.endMask;
        if (endMask2 != null && endMask2.parent != null) {
            endMask2.parent.removeChild(endMask2);
        }
        var rayOfLight2: HSprite = this.rayOfLight;
        if (rayOfLight2 != null && rayOfLight2.parent != null) {
            rayOfLight2.parent.removeChild(rayOfLight2);
        }
        if (this.consumeFx != null) {
            this.consumeFx.dispose();
        }
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.endMask != null) {
            this.endMask.clear();
            this.endMask.beginFill(0, 1.0);
            var endMask2: h2d.Graphics = this.endMask;
            var var19: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var19 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var19 = hxd.Window.getInstance().get_width();
            }
            var var13: Float = var19;
            var var24: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var24 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var24 = hxd.Window.getInstance().get_height();
            }
            endMask2.drawRect(0.0, 0.0, var13, var24);
            this.endMask.endFill();
        }
    }

    public override function update(): Void {
        super.update();
        var blackBg2: HSprite = this.blackBg;
        blackBg2.posChanged = true;
        blackBg2.scaleX = pr.Game.ME.curLevel.viewport.wid;
        var blackBg3: HSprite = this.blackBg;
        blackBg3.posChanged = true;
        blackBg3.scaleY = pr.Game.ME.curLevel.viewport.hei;
        var blackBg4: HSprite = this.blackBg;
        var curLevelViewport2: Viewport = pr.Game.ME.curLevel.viewport;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        blackBg4.posChanged = true;
        blackBg4.x = curLevelViewport2.realX - curLevelViewport2.wid * 0.5;
        blackBg4.posChanged = true;
        blackBg4.y = curLevelViewport.realY - curLevelViewport.hei * 0.5;
        var var101: Bool;
        if (this.dissolutionLevel > 0) {
            var cd2: Cooldown = this.cd;
            var var64: Float = 0.15 * this.cd.baseFps;
            var var17: Bool;
            if (cd2.fastCheck.exists(834666496)) {
                var17 = true;
            } else {
                var var70: Float;
                var70 = Math.ffloor(var64 * 1000.0) / 1000.0;
                var var20: CdInst;
                var20 = cd2._getCdObject(834666496);
                if (var20 != null && var70 < var20.frames && false) {
                } else {
                    if (var70 <= 0.0) {
                        if (var20 != null) {
                            cd2.cdList.remove(var20);
                            var20.frames = 0.0;
                            var20.cb = null;
                            cd2.fastCheck.remove(var20.k);
                        }
                    } else {
                        cd2.fastCheck.set(834666496, true);
                        if (var20 != null) {
                            var20.frames = var70;
                        } else {
                            cd2.cdList.push(new CdInst(834666496, var70));
                        }
                    }
                    if (null != null) {
                        if (var70 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var89: CdInst;
                            var89 = cd2._getCdObject(834666496);
                            if (var89 == null) {
                                throw 'cannot bind onComplete(${834666496}): cooldown ${834666496} isn\'t running';
                            }
                            var89.cb = null;
                        }
                    }
                }
                var17 = false;
            }
            var101 = !var17;
        } else {
            var101 = false;
        }
        if (var101) {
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

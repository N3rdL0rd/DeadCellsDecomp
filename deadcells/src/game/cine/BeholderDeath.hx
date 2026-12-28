// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class BeholderDeath extends GameCinematic {
    public var b: en.mob.boss.Beholder;
    public var explode: Bool;
    public var ghostA: Bool;
    public var ghostB: Bool;
    public var ghostC: Bool;
    public var multGhost: Float;

    public function new(b: en.mob.boss.Beholder) {
        this.multGhost = 0.01;
        this.ghostC = false;
        this.ghostB = false;
        this.ghostA = false;
        this.explode = false;
        super();
        this.b = b;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(var1: Dynamic): Void { curLevelViewport.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        pr.Game.ME.curLevel.viewport.track(b, null);
        Boot.ME.slowMo(0.8, 0.3, true, false);
        b._level.scroller.decalAlpha = 0.15;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 150, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(1);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 150, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(2);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 150, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(3);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 150, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(4);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 150, null);
        this.cm.__add(function(): Void {

        var var1: Null<Float> = 0.5;
        var var3: Null<Float> = 0.05;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16777215, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_beholder_flashdeath.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.ghostA = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.6, 0.2);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(1);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(2);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(3);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(4);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(5);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(6);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(7);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(8);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        this.eyeRolling(9);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {

        var var1: Null<Float> = 0.5;
        var var3: Null<Float> = 0.05;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16777215, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/enm/enm_beholder_flashdeath.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.ghostB = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.multGhost = 0.02;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.9, 0.2);
    }, 0, null);
        for (i in 0...15) {
            this.cm.__add(function(): Void {
        this.eyeRolling(i);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 50, null);
        }
        this.cm.__add(function(): Void {

        var var1: Null<Float> = 0.5;
        var var3: Null<Float> = 0.05;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16777215, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/enm/enm_beholder_flashdeath.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.ghostC = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.multGhost = 0.05;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.2, 0.2);
    }, 0, null);
        for (i1 in 0...25) {
            this.cm.__add(function(): Void {
        this.eyeRolling(i1);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 30, null);
        }
        this.cm.__add(function(): Void {
        this.bodyExplosion();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 50, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.customMask(16777215, 1.0, 0.15, 0.1, 0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        var audioTmp4 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEvent((cast loaderTmp4.loadCache("sfx/enm/enm_beholder_die.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.bodyPartExplosion();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.5, 2.0, 2.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        b.kill();
    }, 0, null);
        this.cm.__add(function(): Void {
        b._level.scroller.decalAlpha = 0.0;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 2000, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(var1: Dynamic): Void { curLevelViewport.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        this.onSkip = () -> {
        if (!b.destroyed) {
            b.kill();
        }
        this.bodyExplosion();
        this.bodyPartExplosion();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(var1: Dynamic): Void { curLevelViewport.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        this.destroyed = true;
        return;
    };
    }

    public function eyeRolling(i: Int): Void {
        var bEye: HSprite = this.b.eye;
        var var7: Int = i % 3;
                bEye.set(null, null, var7);
        var ang: Float = Math.random() * 6.28;
        var bEye2: HSprite = this.b.eye;
        var var99: Float = Math.cos(ang) * 10.0;
        var var101: Float = Math.sin(ang) * 10.0;
        bEye2.posChanged = true;
        bEye2.x = var99;
        bEye2.posChanged = true;
        bEye2.y = var101;
    }

    public function bodyExplosion(): Void {
        this.b.canBreath = false;
        var tw2: Tweenie = this.tw;
        var var6: (Void -> Dynamic) = function(): Dynamic {
        var arg0B: en.mob.boss.Beholder = this.b;
        return (arg0B.sprScaleX + arg0B.sprScaleY) * 0.5;
    };
        var var7: (Void -> Float) = (var6 == null ? null : () -> cast(var6(), Float));
        
        

        var _tween: Tween = tw2.create_(var7, function(_setV: Dynamic) {
        var arg0B: en.mob.boss.Beholder = this.b;
        arg0B.sprScaleX = arg0B.sprScaleY = cast(_setV, Float);
    }, null, 2.0, TType.TBurnOut, 200.0);
        var tw3: Tweenie = this.tw;
        
        
        
        

        _tween = tw3.create_(function(): Dynamic { return this.b.cont.scaleX; }, function(_setV: Dynamic) {
        var bCont: h2d.Layers = this.b.cont;
        bCont.posChanged = true;
        bCont.scaleX = cast(_setV, Float);
    }, null, 2.5, TType.TBurnOut, 200.0);
        var tw4: Tweenie = this.tw;
        
        
        
        

        _tween = tw4.create_(function(): Dynamic { return this.b.cont.scaleY; }, function(_setV: Dynamic) {
        var bCont: h2d.Layers = this.b.cont;
        bCont.posChanged = true;
        bCont.scaleY = cast(_setV, Float);
    }, null, 2.5, TType.TBurnOut, 200.0);
        var tw5: Tweenie = this.tw;
        
        
        
        

        _tween = tw5.create_(function(): Dynamic { return this.b.contEye.x; }, function(_setV: Dynamic) {
        var bContEye: h2d.Object<Dynamic> = this.b.contEye;
        bContEye.posChanged = true;
        bContEye.x = cast(_setV, Float);
    }, null, 20.0, TType.TBurnOut, 200.0);
        var tw6: Tweenie = this.tw;
        
        
        
        

        _tween = tw6.create_(function(): Dynamic { return this.b.contEye.y; }, function(_setV: Dynamic) {
        var bContEye: h2d.Object<Dynamic> = this.b.contEye;
        bContEye.posChanged = true;
        bContEye.y = cast(_setV, Float);
    }, null, -20.0, TType.TBurnOut, 200.0);
        var tw7: Tweenie = this.tw;
        
        
        
        

        _tween = tw7.create_(function(): Dynamic { return this.b.eye.x; }, function(_setV: Dynamic) {
        var bEye: HSprite = this.b.eye;
        bEye.posChanged = true;
        bEye.x = cast(_setV, Float);
    }, null, 10.0, TType.TBurnOut, 200.0);
        var tw8: Tweenie = this.tw;
        
        
        
        

        _tween = tw8.create_(function(): Dynamic { return this.b.eye.y; }, function(_setV: Dynamic) {
        var bEye: HSprite = this.b.eye;
        bEye.posChanged = true;
        bEye.y = cast(_setV, Float);
    }, null, -10.0, TType.TBurnOut, 200.0);
        var tw9: Tweenie = this.tw;
        
        
        
        

        _tween = tw9.create_(function(): Dynamic { return this.b.contMandible.scaleX; }, function(_setV: Dynamic) {
        var bContMandible: h2d.Layers = this.b.contMandible;
        bContMandible.posChanged = true;
        bContMandible.scaleX = cast(_setV, Float);
    }, null, 2.0, TType.TBurnOut, 200.0);
        var tw10: Tweenie = this.tw;
        
        
        
        

        _tween = tw10.create_(function(): Dynamic { return this.b.contMandible.scaleY; }, function(_setV: Dynamic) {
        var bContMandible: h2d.Layers = this.b.contMandible;
        bContMandible.posChanged = true;
        bContMandible.scaleY = cast(_setV, Float);
    }, null, 2.0, TType.TBurnOut, 200.0);
        this.b.hei = this.b.radius * 2.0;
        Splatter.explosion(this.b);
        this.explode = true;
    }

    public function bodyPartExplosion(): Void {
        var i: Int = 0;
        while (i < 50) {
            i++;
            var var4: pr.Level = this.b._level;
            var b4: en.mob.boss.Beholder = this.b;
            var var34: Float = (b4.cx + b4.xr) * 24.0;
            var b2: en.mob.boss.Beholder = this.b;
            var var39: Float = (b2.cy + b2.yr) * 24.0 - b2.hei * 0.5;
            var affixes = this.b.receivedAffixes;
            var b5: en.mob.boss.Beholder = this.b;
            if (b5._infos == null) {
                b5._infos = Data.mob.byId.get(b5.type);
            }
            var flesh1: Null<Int> = b5._infos.flesh1;
            var b3: en.mob.boss.Beholder = this.b;
            if (b3._infos == null) {
                b3._infos = Data.mob.byId.get(b3.type);
            }
            var bodyPart: en.BodyPart = new en.BodyPart(var4, var34, var39, cast affixes, cast([flesh1, b3._infos.flesh2][Std.random(2)], Int), 7278867, false, true, null, null);
            bodyPart.init();
            bodyPart.bump(Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 2.0 * (Std.random(2) * 2 - 1), null);
            var random2: Float = Math.random();
            bodyPart.sprScaleX = bodyPart.sprScaleY = 1.0 + random2;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.b._level.scroller.decalAlpha = 0.0;
    }

    public override function update(): Void {
        super.update();
        if (this.ghostA) {
            var var11: Float = Math.cos(this.ftime);
            this.b._level.scroller.decalA.x = var11 * this.multGhost;
        }
        if (this.ghostB) {
            var var14: Float = Math.cos(this.ftime);
            this.b._level.scroller.decalB.x = var14 * -this.multGhost;
            var var23: Float = Math.sin(this.ftime);
            this.b._level.scroller.decalB.y = var23 * -this.multGhost;
        }
        if (this.ghostC) {
            var var32: Float = Math.cos(this.ftime);
            this.b._level.scroller.decalC.x = var32 * this.multGhost;
            var var40: Float = Math.sin(this.ftime);
            this.b._level.scroller.decalC.y = var40 * this.multGhost;
        }
    }




























}

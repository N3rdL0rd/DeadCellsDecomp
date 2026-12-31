// This file has been completely decompiled.
package cine;

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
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
        curLevelViewport.tw.createMs(curLevelViewport.zoom, 1.0, 500.0).update(curLevelViewport.updateSizes);
        pr.Game.ME.curLevel.viewport.track(b, null);
        Boot.ME.slowMo(0.8, 0.3, true, false);
        b._level.scroller.decalAlpha = 0.15;
        this.cm.create({
            1000;
            this.eyeRolling(0);
            150;
            this.eyeRolling(1);
            150;
            this.eyeRolling(2);
            150;
            this.eyeRolling(3);
            150;
            this.eyeRolling(4);
            150;
            pr.Game.ME.curLevel.fx.flashMask(16777215, 0.5, 0.05);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.enm_beholder_flashdeath, null, null, null);
            this.ghostA = true;
            pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.6, 0.2);
            this.eyeRolling(0);
            100;
            this.eyeRolling(1);
            100;
            this.eyeRolling(2);
            100;
            this.eyeRolling(3);
            100;
            this.eyeRolling(4);
            100;
            this.eyeRolling(5);
            100;
            this.eyeRolling(6);
            100;
            this.eyeRolling(7);
            100;
            this.eyeRolling(8);
            100;
            this.eyeRolling(9);
            100;
            pr.Game.ME.curLevel.fx.flashMask(16777215, 0.5, 0.05);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.enm_beholder_flashdeath, null, null, null);
            this.ghostB = true;
            this.multGhost = 0.02;
            pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.9, 0.2);
            for (i in 0...15) {
                this.eyeRolling(i);
                50;
            }
            pr.Game.ME.curLevel.fx.flashMask(16777215, 0.5, 0.05);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.enm_beholder_flashdeath, null, null, null);
            this.ghostC = true;
            this.multGhost = 0.05;
            pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.2, 0.2);
            for (i in 0...25) {
                this.eyeRolling(i);
                30;
            }
            this.bodyExplosion();
            50;
            pr.Game.ME.curLevel.fx.customMask(16777215, 1.0, 0.15, 0.1, 0.5, null);
            200;
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.enm_beholder_die, null, null, null);
            this.bodyPartExplosion();
            pr.Game.ME.curLevel.viewport.shakeS(0.5, 2.0, 2.0);
            200;
            b.kill();
            b._level.scroller.decalAlpha = 0.0;
            2000;
            pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
            pr.Game.ME.curLevel.viewport.tweenZoom(1.0, 500.0);
            this.destroyed = true;
        });
        this.onSkip = () -> {
        if (!b.destroyed) {
            b.kill();
        }
        this.bodyExplosion();
        this.bodyPartExplosion();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.createMs(curLevelViewport.zoom, 1.0, 500.0).update(curLevelViewport.updateSizes);
        this.destroyed = true;
        return;
    };
    }

    public function eyeRolling(i: Int): Void {
        var bEye: HSprite = this.b.eye;
        var n: Int = i % 3;
                bEye.set(null, null, n);
        var ang: Float = Math.random() * 6.28;
        var bEye2: HSprite = this.b.eye;
        var x: Float = Math.cos(ang) * 10.0;
        var y: Float = Math.sin(ang) * 10.0;
        bEye2.x = x;
        bEye2.y = y;
    }

    public function bodyExplosion(): Void {
        this.b.canBreath = false;
        var tw2: Tweenie = this.tw;
        var fn: (Void -> Dynamic) = function(): Dynamic {
        var arg0B: en.mob.boss.Beholder = this.b;
        return (arg0B.sprScaleX + arg0B.sprScaleY) * 0.5;
    };
        var fn2: (Void -> Float) = (fn == null ? null : () -> cast(fn(), Float));

        var _tween: Tween = tw2.create_(fn2, function(_setV: Dynamic) {
        var arg0B: en.mob.boss.Beholder = this.b;
        arg0B.sprScaleX = arg0B.sprScaleY = cast(_setV, Float);
    }, null, 2.0, TType.TBurnOut, 200.0);

        this.tw.createMs(this.b.cont.scaleX, 2.5, TType.TBurnOut, 200.0);

        this.tw.createMs(this.b.cont.scaleY, 2.5, TType.TBurnOut, 200.0);

        this.tw.createMs(this.b.contEye.x, 20.0, TType.TBurnOut, 200.0);

        this.tw.createMs(this.b.contEye.y, -20.0, TType.TBurnOut, 200.0);

        this.tw.createMs(this.b.eye.x, 10.0, TType.TBurnOut, 200.0);

        this.tw.createMs(this.b.eye.y, -10.0, TType.TBurnOut, 200.0);

        this.tw.createMs(this.b.contMandible.scaleX, 2.0, TType.TBurnOut, 200.0);

        this.tw.createMs(this.b.contMandible.scaleY, 2.0, TType.TBurnOut, 200.0);
        this.b.hei = this.b.radius * 2.0;
        Splatter.explosion(this.b);
        this.explode = true;
    }

    public function bodyPartExplosion(): Void {
        var i: Int = 0;
        while (i < 50) {
            i++;
            var level2: pr.Level = this.b._level;
            var b4: en.mob.boss.Beholder = this.b;
            var bX: Float = (b4.cx + b4.xr) * 24.0;
            var b2: en.mob.boss.Beholder = this.b;
            var bCenterY: Float = (b2.cy + b2.yr) * 24.0 - b2.hei * 0.5;
            var affixes = this.b.receivedAffixes;
            var flesh1: Null<Int> = this.b.infos.flesh1;
            var bp: en.BodyPart = new en.BodyPart(level2, bX, bCenterY, cast affixes, cast([flesh1, this.b.infos.flesh2][Std.random(2)], Int), 7278867, false, true, null, null);
            bp.init();
            bp.bump(Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 2.0 * (Std.random(2) * 2 - 1), null);
            var random: Float = Math.random();
            bp.sprScaleX = bp.sprScaleY = 1.0 + random;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.b._level.scroller.decalAlpha = 0.0;
    }

    public override function update(): Void {
        super.update();
        if (this.ghostA) {
            var cosVal: Float = Math.cos(this.ftime);
            this.b._level.scroller.decalA.x = cosVal * this.multGhost;
        }
        if (this.ghostB) {
            var cosVal: Float = Math.cos(this.ftime);
            this.b._level.scroller.decalB.x = cosVal * -this.multGhost;
            var sinVal: Float = Math.sin(this.ftime);
            this.b._level.scroller.decalB.y = sinVal * -this.multGhost;
        }
        if (this.ghostC) {
            var cosVal: Float = Math.cos(this.ftime);
            this.b._level.scroller.decalC.x = cosVal * this.multGhost;
            var sinVal: Float = Math.sin(this.ftime);
            this.b._level.scroller.decalC.y = sinVal * this.multGhost;
        }
    }
}

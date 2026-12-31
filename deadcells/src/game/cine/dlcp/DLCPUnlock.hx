// This file has been completely decompiled.
package cine.dlcp;

import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class DLCPUnlock extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero) {
        super();
        this.hero = h;
        var range: Int = 8;
        var big: Bool = false;
        this.cm.__beginNewQueue();
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != -1) {
            arg0Hero.onDirChange(-1);
        }
        @:bypassAccessor arg0Hero.dir = -1;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("crouch", null, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(1033895936, 4.0 * this.hero.cd.baseFps, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        var me: pr.Game = pr.Game.ME;
        var n: Null<Int> = 0;
        if (n == null) {
            n = 16711680;
        }
        if (ui.Console.ME.flags.exists("noVignette")) {
            var outlineColor2: h3d.Vector = me.outlineColor;
            var value: Null<Float> = cast 0;
            if (value == null) {
                value = 1.0;
            }
            var n2: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
            outlineColor2.x = (n2 >> 16 & 255) / 255.0;
            outlineColor2.y = (n2 >> 8 & 255) / 255.0;
            outlineColor2.z = (n2 & 255) / 255.0;
            outlineColor2.w = (n2 >>> 24) / 255.0;
        } else {
            var outlineColor3: h3d.Vector = me.outlineColor;
            var value3: Null<Float> = 0.45;
            if (value3 == null) {
                value3 = 1.0;
            }
            var n3: Int = Std.int(cast(value3, Float) * 255.0) << 24 | cast(n, Int);
            outlineColor3.x = (n3 >> 16 & 255) / 255.0;
            outlineColor3.y = (n3 >> 8 & 255) / 255.0;
            outlineColor3.z = (n3 & 255) / 255.0;
            outlineColor3.w = (n3 >>> 24) / 255.0;
        }
        }, 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != 1) {
            arg0Hero.onDirChange(1);
        }
        @:bypassAccessor arg0Hero.dir = 1;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(6.0, 6.0, 1.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        var value2: Null<Float> = 0.15;
        var value4: Null<Float> = 0.5;
        if (value4 == null) {
            value4 = 0.1;
        }
        if (value2 == null) {
            value2 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16777215, cast(value2, Float), 0.04, cast(value4, Float), cast(value4, Float) * 1.5, null);
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.purpleSmokeExplosion((h.cx + h.xr) * 24.0 + pr.Game.ME.curLevel.viewport.wid * 0.5 + 100.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5 + 30.0, 14706278, -1);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp = pr.Game.ME.curLevel.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/env/purpleDLC_batsIntro.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.tw.create_(function(): Dynamic { return pr.Game.ME.curLevel.scroller.lightFactor; }, function(v: Dynamic): Void { pr.Game.ME.curLevel.scroller.lightFactor = cast(v, Float); }, cast 1, 0.3, TType.TBurnIn, 300.0);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        for (i in 0...50) {
            this.cm.__add(function(): Void {
        big = i % 20 == 0;
    }, 0, null);
            this.cm.__add(function(): Void {
        (new en.PrisonBatCine(this.hero._level, this.hero.cx - (20 + Std.random(41)) - (big ? 60 + Std.random(141) : 0), this.hero.cy + (big ? 9 : Std.random(range + 1) * (Std.random(2) * 2 - 1)), 1, big)).init();
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        }, 3000, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.tw.create_(function(): Dynamic { return pr.Game.ME.curLevel.scroller.lightFactor; }, function(v: Dynamic): Void { pr.Game.ME.curLevel.scroller.lightFactor = cast(v, Float); }, 0.3, 1.0, TType.TBurnIn, 300.0);
        }, 0, null);
        this.cm.__add(function(): Void {
        var me: pr.Game = pr.Game.ME;
        var n: Null<Int> = 0;
        if (n == null) {
            n = 16711680;
        }
        if (ui.Console.ME.flags.exists("noVignette")) {
            var outlineColor2: h3d.Vector = me.outlineColor;
            var value: Null<Float> = cast 0;
            if (value == null) {
                value = 1.0;
            }
            var n2: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
            outlineColor2.x = (n2 >> 16 & 255) / 255.0;
            outlineColor2.y = (n2 >> 8 & 255) / 255.0;
            outlineColor2.z = (n2 & 255) / 255.0;
            outlineColor2.w = (n2 >>> 24) / 255.0;
        } else {
            var outlineColor3: h3d.Vector = me.outlineColor;
            var value5: Null<Float> = cast 0;
            if (value5 == null) {
                value5 = 1.0;
            }
            var n4: Int = Std.int(cast(value5, Float) * 255.0) << 24 | cast(n, Int);
            outlineColor3.x = (n4 >> 16 & 255) / 255.0;
            outlineColor3.y = (n4 >> 8 & 255) / 255.0;
            outlineColor3.z = (n4 & 255) / 255.0;
            outlineColor3.w = (n4 >>> 24) / 255.0;
        }
        }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(1033895936);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("rise", null, null).onEnd(() -> this.cm.signal("next"));
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "next");
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != -1) {
            arg0Hero.onDirChange(-1);
        }
        @:bypassAccessor arg0Hero.dir = -1;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1000, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != 1) {
            arg0Hero.onDirChange(1);
        }
        @:bypassAccessor arg0Hero.dir = 1;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.scroller.lightFactor = 1.0;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("what", null, null).onEnd(() -> this.cm.signal("next1"));
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "next1");
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.scroller.lightFactor = 1.0;
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
        pr.Game.ME.user.story.counters.set("DLCPUnlockCineDone", 1);
    }
}

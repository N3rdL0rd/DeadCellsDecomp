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
        this.cm.create({
            this.hero.dir = -1;
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            500;
            this.hero.spr.get_anim().play("crouch", null, null).stopOnLastFrame();
            this.hero.cd.setF("ignoreVignette", 4.0 * this.hero.cd.baseFps, false);
        });
        this.cm.__add(function(): Void {
        var me: pr.Game = pr.Game.ME;
        var n: Null<Int> = 0;
        if (n == null) {
            n = 16711680;
        }
        if (ui.Console.ME.flags.exists("noVignette")) {
            var outlineColor2: h3d.Vector = me.outlineColor;
            outlineColor2.setColor(libs.misc.Color.addAlphaF(0, 0));
        } else {
            var outlineColor3: h3d.Vector = me.outlineColor;
            outlineColor3.setColor(libs.misc.Color.addAlphaF(cast(n, Int), 0.45));
        }
        }, 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        arg0Hero.dir = 1;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(6.0, 6.0, 1.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.flashMask(16777215, 0.15, 0.5);
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.purpleSmokeExplosion((h.cx + h.xr) * 24.0 + pr.Game.ME.curLevel.viewport.wid * 0.5 + 100.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5 + 30.0, 14706278, -1);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.env.purpleDLC_batsIntro, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.tw.createMs(pr.Game.ME.curLevel.scroller.lightFactor, 1>0.3, TType.TBurnIn, 300.0);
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
        pr.Game.ME.curLevel.tw.createMs(pr.Game.ME.curLevel.scroller.lightFactor, 0.3>1.0, TType.TBurnIn, 300.0);
        }, 0, null);
        this.cm.__add(function(): Void {
        var me: pr.Game = pr.Game.ME;
        var n: Null<Int> = 0;
        if (n == null) {
            n = 16711680;
        }
        if (ui.Console.ME.flags.exists("noVignette")) {
            var outlineColor2: h3d.Vector = me.outlineColor;
            outlineColor2.setColor(libs.misc.Color.addAlphaF(0, 0));
        } else {
            var outlineColor3: h3d.Vector = me.outlineColor;
            outlineColor3.setColor(libs.misc.Color.addAlphaF(cast(n, Int), 0));
        }
        }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd.unset("ignoreVignette");
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("rise", null, null).onEnd(() -> this.cm.signal("next"));
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "next");
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        arg0Hero.dir = -1;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1000, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        arg0Hero.dir = 1;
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

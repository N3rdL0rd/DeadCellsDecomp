// This file has been completely decompiled.
package cine.dlcp;

import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class DLCPUnlock extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero) {
        super();
        this.hero = h;
        var range: Int = 8;
        var big: Array<Dynamic> = [false];
        this.cm.__beginNewQueue();
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != -1) {
            arg0Hero.onDirChange(-1);
        }
        arg0Hero.dir = -1;
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(__anon_17618, 500, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("crouch", null, null).stopOnLastFrame(), 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var heroCd: tool.Cooldown = this.hero.cd;
        var var20: Float = Math.ffloor(4.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(1033895936);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1033895936, var20);
                    heroCd.fastCheck.set(1033895936, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(__anon_17621, 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != 1) {
            arg0Hero.onDirChange(1);
        }
        arg0Hero.dir = 1;
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(6.0, 6.0, 1.5), 0, null);
        this.cm.__add(__anon_17624, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.purpleSmokeExplosion((h.cx + h.xr) * 24.0 + pr.Game.ME.curLevel.viewport.wid * 0.5 + 100.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5 + 30.0, 14706278, -1), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/purpleDLC_batsIntro.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_17627, 0, null);
        this.cm.__add(__anon_17630, 500, null);
        for (i in 0...50) {
            this.cm.__add(() -> {
        var var1: Array<Dynamic> = big;
        var var9: Int = (i : Int) % 20;
        var1[0] = var9 == 0;
        return;
    }, 0, null);
            this.cm.__add(() -> {
        var var26: Int;
        var var36: Int;
        var var2: pr.Level = this.hero._level;
        var var20: Int = this.hero.cx - (20 + Std.random(41));
        var var9: Bool = big[0];
        if (var9) {
            var26 = 60 + Std.random(141);
        } else {
            var26 = 0;
        }
        var var27: Int = var20 - var26;
        var heroCy: Int = this.hero.cy;
        var var33: Bool = big[0];
        if (var33) {
            var36 = 9;
        } else {
            var36 = Std.random(range + 1) * (Std.random(2) * 2 - 1);
        }
        (new en.PrisonBatCine(var2, var27, heroCy + var36, 1, big[0])).init();
        return;
    }, 0, null);
        }
        this.cm.__add(__anon_17640, 3000, null);
        this.cm.__add(__anon_17641, 0, null);
        this.cm.__add(__anon_17644, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(1033895936);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("rise", null, null).onEnd(() -> this.cm.signal("next")), 0, null);
        this.cm.__add(__anon_17648, 0, "next");
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != -1) {
            arg0Hero.onDirChange(-1);
        }
        arg0Hero.dir = -1;
    }, 0, null);
        this.cm.__add(__anon_17650, 1000, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != 1) {
            arg0Hero.onDirChange(1);
        }
        arg0Hero.dir = 1;
    }, 0, null);
        this.cm.__add(__anon_17652, 500, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.scroller.lightFactor = 1.0, 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("what", null, null).onEnd(() -> this.cm.signal("next1")), 0, null);
        this.cm.__add(__anon_17656, 0, "next1");
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.scroller.lightFactor = 1.0;
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
        pr.Game.ME.user.story.counters.set("DLCPUnlockCineDone", 1);
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_17618(): Void {
    }

    public static function __anon_17621(): Void {
        var var0: pr.Game = pr.Game.ME;
        var var4: Null<Int> = 0;
        if (var4 == null) {
            var4 = 16711680;
        }
        if (ui.Console.ME.flags.exists("noVignette")) {
            var outlineColor2: h3d.Vector = var0.outlineColor;
            var var13: Null<Float> = cast 0;
            if (var13 == null) {
                var13 = 1.0;
            }
            var var26: Int = Std.int(cast(var13, Float) * 255.0) << 24 | 0;
            outlineColor2.x = (var26 >> 16 & 255) / 255.0;
            outlineColor2.y = (var26 >> 8 & 255) / 255.0;
            outlineColor2.z = (var26 & 255) / 255.0;
            outlineColor2.w = (var26 >>> 24) / 255.0;
        } else {
            var outlineColor3: h3d.Vector = var0.outlineColor;
            var var52: Null<Float> = 0.45;
            if (var52 == null) {
                var52 = 1.0;
            }
            var var62: Int = Std.int(cast(var52, Float) * 255.0) << 24 | cast(var4, Int);
            outlineColor3.x = (var62 >> 16 & 255) / 255.0;
            outlineColor3.y = (var62 >> 8 & 255) / 255.0;
            outlineColor3.z = (var62 & 255) / 255.0;
            outlineColor3.w = (var62 >>> 24) / 255.0;
        }
    }

    public static function __anon_17624(): Void {
        var var1: Null<Float> = 0.15;
        var var3: Null<Float> = 0.5;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16777215, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_17627(): Void {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        if ((() -> pr.Game.ME.curLevel.scroller.lightFactor) == null) {
            var6 = null;
        } else {
            var6 = (__anon_6276).bind(() -> pr.Game.ME.curLevel.scroller.lightFactor);
        }
        if (((_setV) -> pr.Game.ME.curLevel.scroller.lightFactor = cast(_setV, Float)) == null) {
            var8 = null;
        } else {
            var8 = (_setV) -> pr.Game.ME.curLevel.scroller.lightFactor = cast(_setV, Float);
        }
        var _tween: Tween = curLevelTw.create_(var6, var8, cast 1, 0.3, TType.TBurnIn, 300.0);
    }

    public static function __anon_17630(): Void {
    }

    public static function __anon_17640(): Void {
    }

    public static function __anon_17641(): Void {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        if ((() -> pr.Game.ME.curLevel.scroller.lightFactor) == null) {
            var6 = null;
        } else {
            var6 = (__anon_6276).bind(() -> pr.Game.ME.curLevel.scroller.lightFactor);
        }
        if (((_setV) -> pr.Game.ME.curLevel.scroller.lightFactor = cast(_setV, Float)) == null) {
            var8 = null;
        } else {
            var8 = (_setV) -> pr.Game.ME.curLevel.scroller.lightFactor = cast(_setV, Float);
        }
        var _tween: Tween = curLevelTw.create_(var6, var8, 0.3, 1.0, TType.TBurnIn, 300.0);
    }

    public static function __anon_17644(): Void {
        var var0: pr.Game = pr.Game.ME;
        var var4: Null<Int> = 0;
        if (var4 == null) {
            var4 = 16711680;
        }
        if (ui.Console.ME.flags.exists("noVignette")) {
            var outlineColor2: h3d.Vector = var0.outlineColor;
            var var13: Null<Float> = cast 0;
            if (var13 == null) {
                var13 = 1.0;
            }
            var var26: Int = Std.int(cast(var13, Float) * 255.0) << 24 | 0;
            outlineColor2.x = (var26 >> 16 & 255) / 255.0;
            outlineColor2.y = (var26 >> 8 & 255) / 255.0;
            outlineColor2.z = (var26 & 255) / 255.0;
            outlineColor2.w = (var26 >>> 24) / 255.0;
        } else {
            var outlineColor3: h3d.Vector = var0.outlineColor;
            var var53: Null<Float> = cast 0;
            if (var53 == null) {
                var53 = 1.0;
            }
            var var63: Int = Std.int(cast(var53, Float) * 255.0) << 24 | cast(var4, Int);
            outlineColor3.x = (var63 >> 16 & 255) / 255.0;
            outlineColor3.y = (var63 >> 8 & 255) / 255.0;
            outlineColor3.z = (var63 & 255) / 255.0;
            outlineColor3.w = (var63 >>> 24) / 255.0;
        }
    }

    public static function __anon_17648(): Void {
    }

    public static function __anon_17650(): Void {
    }

    public static function __anon_17652(): Void {
    }

    public static function __anon_17656(): Void {
    }
}

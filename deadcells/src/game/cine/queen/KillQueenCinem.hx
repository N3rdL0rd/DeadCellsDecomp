// This file has been completely decompiled.
package cine.queen;

import cine.EndRunKind;
import cine.KeyframesCinematic;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import cine.Credits;
import libs.MLib;
import libs.Process;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.heaps.HParticle.HParticleList;
import libs.heaps.HParticle.ParticlePool;
import libs.misc.Color;
import libs.misc.Lib;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class KillQueenCinem extends KeyframesCinematic {
    public var endMask: h2d.Graphics;
    public var music: hxd.snd.Channel;

    public function new() {
        super("cinematics/queen_end/", ["scene1-queenending", "scene2-queenending", "scene3-queenending", "scene4-a_queenending", "scene4-b_queenending", "scene5_queenending", "scene6-queenending"]);
        this.endMask = new h2d.Graphics(null);
        this.root.addChildAt(this.endMask, 999);
        Audio.ME.keyFrameCineMute = true;
        this.onResize();
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.endMask.alpha; }, function(_setV: Dynamic): Void { this.endMask.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 1000.0);
        _tween.end(function(): Void {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.endMask.alpha; }, function(_setV: Dynamic): Void { this.endMask.alpha = cast(_setV, Float); }, cast 1, 0.0, 500.0);
            var me: Audio = Audio.ME;
            var get2: hxd.res.Sound = tool.MusicManager.get("toplighthouse_cutscene", null);
            this.music = me.playUIEvent(get2, null);
            this.next();
        });
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var frequency: Float = 0.1;
        var cd2: Cooldown = this.cd;
        var value: Float = frequency * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(868220928)) {
            flag = true;
        } else {
            cd2._setCd(868220928, value, false, null);
            flag = false;
        }
        if (!flag) {
            var wrap: ((Float, Float, Float) -> Float);
            var sqrt: ((Float) -> Float);
            var sin: ((Float) -> Float);
            var signMod: ((Float, Float) -> Float);
            var sign: ((Float) -> Int);
            var round: ((Float) -> Int);
            var rnd: ((Float, Float, ?Bool) -> Float);
            var randRange: ((Float, Float, (Void -> Float)) -> Float);
            var rand: ((Null<Int>, (Void -> Float)) -> Int);
            var rad: ((Float) -> Float);
            var mod: ((Float, Float) -> Float);
            var min: ((Float, Float) -> Float);
            var max: ((Float, Float) -> Float);
            var lerpColor: ((Int, Int, Float) -> Int);
            var lerp: ((Float, Float, Float) -> Float);
            var isNaN: ((Float) -> Bool);
            var isEven: ((Int) -> Bool);
            var irnd: ((Int, Int, ?Bool) -> Int);
            var int: ((Int) -> Int);
            var imin: ((Int, Int) -> Int);
            var floor: ((Float) -> Int);
            var distGx: ((Float, Float, Float, Float) -> Float);
            var distBetween: ((Float, Float, Float, Float) -> Float);
            var dist: ((Float, Float) -> Float);
            var deg: ((Float) -> Float);
            var cos: ((Float) -> Float);
            var clamp: ((Float, Float, Float) -> Float);
            var ceil: ((Float) -> Int);
            var brightnessInt: ((Int, Float) -> Int);
            var atan2: ((Float, Float) -> Float);
            var abs: ((Float) -> Float);
            switch (this.cur) {
                case 0:
                case 1:
                case 2:
                    wrap = MLib.fwrap;
                    sqrt = Math.sqrt;
                    sin = Math.sin;
                    signMod = MLib.hMod;
                    sign = MLib.sign;
                    round = MLib.round;
                    rnd = Lib.rnd;
                    randRange = MLib.frandRange;
                    rand = MLib.rand;
                    rad = MLib.toRad;
                    var rpPower = Math.pow;
                    mod = MLib.sMod;
                    min = MLib.fmin;
                    max = MLib.fmax;
                    lerpColor = Color.interpolateInt;
                    lerp = MLib.lerp;
                    isNaN = Math.isNaN;
                    isEven = MLib.isEven;
                    irnd = Lib.irnd;
                    int = (v) -> v;
                    imin = MLib.min;
                    floor = MLib.floor;
                    distGx = MathEx.dist;
                    distBetween = Lib.distance;
                    dist = MLib.dist2Sq;
                    deg = MLib.toDeg;
                    cos = Math.cos;
                var rpOwner = this;
                    var value2: Float = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) / this.fxSbAdd.scaleX;
                    var n: Int;
                    if (value2 > 0.0) {
                        var n2: Int = Std.int(value2 + 0.5);
                        n = (n2 < value2 ? n2 + 1 : n2);
                    } else {
                        if (value2 < 0.0) {
                            var n3: Int = Std.int(value2 - 0.5);
                            n = (n3 < value2 ? n3 + 1 : n3);
                        } else {
                            n = 0;
                        }
                    }
                    var value3: Float = n / 2.0;
                    var value4: Float = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) / this.fxSbAdd.scaleY;
                    var n4: Int;
                    if (value4 > 0.0) {
                        var n5: Int = Std.int(value4 + 0.5);
                        n4 = (n5 < value4 ? n5 + 1 : n5);
                    } else {
                        if (value4 < 0.0) {
                            var n6: Int = Std.int(value4 - 0.5);
                            n4 = (n6 < value4 ? n6 + 1 : n6);
                        } else {
                            n4 = 0;
                        }
                    }
                    var value5: Float = n4 / 2.0;
                    var value6: Float = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) / this.fxSbAdd.scaleX;
                    var n7: Int;
                    if (value6 > 0.0) {
                        var n8: Int = Std.int(value6 + 0.5);
                        n7 = (n8 < value6 ? n8 + 1 : n8);
                    } else {
                        if (value6 < 0.0) {
                            var n9: Int = Std.int(value6 - 0.5);
                            n7 = (n9 < value6 ? n9 + 1 : n9);
                        } else {
                            n7 = 0;
                        }
                    }
                    var value7: Float = n7;
                    var value8: Float = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) / this.fxSbAdd.scaleY;
                    var n10: Int;
                    if (value8 > 0.0) {
                        var n11: Int = Std.int(value8 + 0.5);
                        n10 = (n11 < value8 ? n11 + 1 : n11);
                    } else {
                        if (value8 < 0.0) {
                            var n12: Int = Std.int(value8 - 0.5);
                            n10 = (n12 < value8 ? n12 + 1 : n12);
                        } else {
                            n10 = 0;
                        }
                    }
                    var rpHeight: Float = n10;
                    var frame: Float = this.kfs[this.cur].curFrame;
                    clamp = MLib.fclamp;
                    ceil = MLib.ceil;
                    brightnessInt = Color.brightnessInt;
                    atan2 = Math.atan2;
                    abs = MLib.fabs;
                    var PIHALF: Float = 1.5707963267948966;
                    var PI2: Float = 6.283185307179586;
                    var PI: Float = 3.141592653589793;
                    var GRID: Int = 24;
                    var centerX: Float = value3;
                    var centerY: Float = value5;
                    var wid: Float = value7;
                    var hei: Float = rpHeight;
                    var frequency1: Float = frequency;
                    var amount: Int = ceil(frequency * 100.0);
                    var p: HParticle;
                    if ((this : KillQueenCinem).fxPool != null && frame >= 35.0 && frame < 101.0) {
                        var i: Int = 0;
                        while (i < amount) {
                            i++;
                            var me: pr.Game = pr.Game.ME;
                            var curLevel: pr.Level = me.curLevel;
                            var makeFxTile: tool.FxTileCache.FxTile = curLevel.fx.makeFxTile(Assets.fx.getTileRandom("fxDotLarge", (null : Int -> Int), null), null);
                            var rpX = centerX - rnd(0.0, wid, true) / 2.0;
                    var rpY = centerY - rnd(0.0, hei, true) / 2.0;
                    p = rpOwner.fxPool.alloc(rpOwner.fxSbAdd, makeFxTile, rpX, rpY, (null : { var __alloc: Int; }), null);
                            var rtChannelWeight: Float = 1.0;
                            var value9: Float = (((16777215 : UInt) >>> 16) : UInt);
                            var value10: Float = ((((4443621 : UInt) >>> 16) : UInt) - value9) * rtChannelWeight;
                            var value11: Float = value9 + value10;
                            p.r = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) / 255.0;
                            var value12: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                            var value13: Float = value12 + ((((4443621 : UInt) >>> 8 & 255) : UInt) - value12) * rtChannelWeight;
                            p.g = Std.int((value13 > 0.0 ? value13 + 0.5 : (value13 < 0.0 ? value13 - 0.5 : 0.0))) / 255.0;
                            var value14: Float = (((16777215 : UInt) & 255) : UInt);
                            var value15: Float = ((((4443621 : UInt) & 255) : UInt) - value14) * rtChannelWeight;
                            var value16: Float = value14 + value15;
                            p.b = Std.int((value16 > 0.0 ? value16 + 0.5 : (value16 < 0.0 ? value16 - 0.5 : 0.0))) / 255.0;
                            p.scaleMul = rnd(0.98, 0.99);
                            p.setFadeS(rnd(0.98, 1.02), 0.0, 1.0);
                            p.dx = rnd(0.0, 0.5, true);
                            p.dy = -rnd(6.0, 25.0);
                            p.gx = rnd(0.0, 0.02);
                            p.frictX = 0.97;
                            p.frictY = 0.999;
                            var rnd2: Float = rnd(0.0, frequency1);
                            var pFps: Int = p.fps;
                            var pFps2: Float = pFps;
                            var value17: Float = rnd2 * pFps2;
                            var value18: Float = (value17 < 0.0 ? 0.0 : value17);
                            p.visible = !p.killed && value18 <= 0.0;
                            p.delayF = value18;
                            p.set_lifeS(rnd(0.2, 0.6));
                        }
                    }
                    if (this.kfs[this.cur].curFrame > 100.0) {
                        if (this.kfs[this.cur].curFrame < 105.0) {
                            var fxPool: ParticlePool = this.fxPool;
                            var busyList_DontKillEarly: HParticleList = fxPool.busyList_DontKillEarly;
                            while (!busyList_DontKillEarly.isEmpty()) {
                                var p2: HParticle = busyList_DontKillEarly.first().p;
                                if (p2.onKill != null) {
                                    p2.onKill();
                                }
                                p2.reset(null, null);
                                p2.visible = false;
                                fxPool.free(p2);
                            }
                            var busyList_Killable: HParticleList = fxPool.busyList_Killable;
                            while (!busyList_Killable.isEmpty()) {
                                var p3: HParticle = busyList_Killable.first().p;
                                if (p3.onKill != null) {
                                    p3.onKill();
                                }
                                p3.reset(null, null);
                                p3.visible = false;
                                fxPool.free(p3);
                            }
                        }
                    }
                case 3:
                case 4:
                case 5:
                case 6:
            }
        }
    }

    public override function next(): Void {
        if (this.cur != 0) {
            var fxPool: ParticlePool = this.fxPool;
            var busyList_DontKillEarly: HParticleList = fxPool.busyList_DontKillEarly;
            while (!busyList_DontKillEarly.isEmpty()) {
                var p2: HParticle;
                p2 = busyList_DontKillEarly.first().p;
                if (p2.onKill != null) {
                    p2.onKill();
                }
                p2.reset(null, null);
                p2.visible = false;
                fxPool.free(p2);
            }
            var busyList_Killable: HParticleList = fxPool.busyList_Killable;
            while (!busyList_Killable.isEmpty()) {
                var p3: HParticle;
                p3 = busyList_Killable.first().p;
                if (p3.onKill != null) {
                    p3.onKill();
                }
                p3.reset(null, null);
                p3.visible = false;
                fxPool.free(p3);
            }
        }
        super.next();
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.endMask != null) {
            this.endMask.clear();
            this.endMask.beginFill(0, 1.0);
            this.endMask.drawRect(0.0, 0.0,
                cast(Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()),
                cast(Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()));
            this.endMask.endFill();
        }
    }

    public override function onEnd(): Void {
        if (this.music != null) {
            this.music.stop();
        }
        this.endMask.set_visible(true);
        var tw2: Tweenie = Main.ME.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic {
            return this.endMask.alpha;
        }, function(_setV: Dynamic): Void {
            this.endMask.alpha = cast(_setV, Float);
        }, cast 0, 1.0, 1500.0);
        _tween.end(function() {
        this.destroyed = true;
        var c: Credits = new Credits(EndRunKind.QueenKilled);
    });
    }
}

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
            var var16: Audio = Audio.ME;
            var get2: hxd.res.Sound = tool.MusicManager.get("toplighthouse_cutscene", null);
            this.music = var16.playUIEvent(get2, null);
            this.next();
        });
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var frequency: Float = 0.1;
        var cd2: Cooldown = this.cd;
        var var4: Float = frequency * this.cd.baseFps;
        var var10: Bool;
        if (cd2.fastCheck.exists(868220928)) {
            var10 = true;
        } else {
            cd2._setCd(868220928, var4, false, null);
            var10 = false;
        }
        if (!var10) {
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
                    var var155: Float = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) / this.fxSbAdd.scaleX;
                    var var161: Int;
                    if (var155 > 0.0) {
                        var var159: Int = Std.int(var155 + 0.5);
                        var161 = (var159 < var155 ? var159 + 1 : var159);
                    } else {
                        if (var155 < 0.0) {
                            var var165: Int = Std.int(var155 - 0.5);
                            var161 = (var165 < var155 ? var165 + 1 : var165);
                        } else {
                            var161 = 0;
                        }
                    }
                    var var172: Float = var161 / 2.0;
                    var var181: Float = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) / this.fxSbAdd.scaleY;
                    var var187: Int;
                    if (var181 > 0.0) {
                        var var184: Int = Std.int(var181 + 0.5);
                        var187 = (var184 < var181 ? var184 + 1 : var184);
                    } else {
                        if (var181 < 0.0) {
                            var var191: Int = Std.int(var181 - 0.5);
                            var187 = (var191 < var181 ? var191 + 1 : var191);
                        } else {
                            var187 = 0;
                        }
                    }
                    var var198: Float = var187 / 2.0;
                    var var207: Float = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) / this.fxSbAdd.scaleX;
                    var var213: Int;
                    if (var207 > 0.0) {
                        var var210: Int = Std.int(var207 + 0.5);
                        var213 = (var210 < var207 ? var210 + 1 : var210);
                    } else {
                        if (var207 < 0.0) {
                            var var217: Int = Std.int(var207 - 0.5);
                            var213 = (var217 < var207 ? var217 + 1 : var217);
                        } else {
                            var213 = 0;
                        }
                    }
                    var var222: Float = var213;
                    var var231: Float = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) / this.fxSbAdd.scaleY;
                    var var237: Int;
                    if (var231 > 0.0) {
                        var var234: Int = Std.int(var231 + 0.5);
                        var237 = (var234 < var231 ? var234 + 1 : var234);
                    } else {
                        if (var231 < 0.0) {
                            var var241: Int = Std.int(var231 - 0.5);
                            var237 = (var241 < var231 ? var241 + 1 : var241);
                        } else {
                            var237 = 0;
                        }
                    }
                    var rpHeight: Float = var237;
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
                    var centerX: Float = var172;
                    var centerY: Float = var198;
                    var wid: Float = var222;
                    var hei: Float = rpHeight;
                    var frequency1: Float = frequency;
                    var amount: Int = ceil(frequency * 100.0);
                    var p: HParticle;
                    if ((this : KillQueenCinem).fxPool != null && frame >= 35.0 && frame < 101.0) {
                        var i: Int = 0;
                        while (i < amount) {
                            i++;
                            var var89: pr.Game = pr.Game.ME;
                            var curLevel2: pr.Level = var89.curLevel;
                            var makeFxTile2: tool.FxTileCache.FxTile = curLevel2.fx.makeFxTile(Assets.fx.getTileRandom("fxDotLarge", (null : Int -> Int), null), null);
                            var rpX = centerX - rnd(0.0, wid, true) / 2.0;
                    var rpY = centerY - rnd(0.0, hei, true) / 2.0;
                    p = rpOwner.fxPool.alloc(rpOwner.fxSbAdd, makeFxTile2, rpX, rpY, (null : { var __alloc: Int; }), null);
                            var rtChannelWeight213: Float = 1.0;
                            var var269: Float = (((16777215 : UInt) >>> 16) : UInt);
                            var var274: Float = ((((4443621 : UInt) >>> 16) : UInt) - var269) * rtChannelWeight213;
                            var var108: Float = var269 + var274;
                            p.r = Std.int((var108 > 0.0 ? var108 + 0.5 : (var108 < 0.0 ? var108 - 0.5 : 0.0))) / 255.0;
                            var var288: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                            var var296: Float = var288 + ((((4443621 : UInt) >>> 8 & 255) : UInt) - var288) * rtChannelWeight213;
                            p.g = Std.int((var296 > 0.0 ? var296 + 0.5 : (var296 < 0.0 ? var296 - 0.5 : 0.0))) / 255.0;
                            var var308: Float = (((16777215 : UInt) & 255) : UInt);
                            var var313: Float = ((((4443621 : UInt) & 255) : UInt) - var308) * rtChannelWeight213;
                            var var314: Float = var308 + var313;
                            p.b = Std.int((var314 > 0.0 ? var314 + 0.5 : (var314 < 0.0 ? var314 - 0.5 : 0.0))) / 255.0;
                            p.scaleMul = rnd(0.98, 0.99);
                            p.setFadeS(rnd(0.98, 1.02), 0.0, 1.0);
                            p.dx = rnd(0.0, 0.5, true);
                            p.dy = -rnd(6.0, 25.0);
                            p.gx = rnd(0.0, 0.02);
                            p.frictX = 0.97;
                            p.frictY = 0.999;
                            var var350: Float = rnd(0.0, frequency1);
                            var pFps: Int = p.fps;
                            var pFps2: Float = pFps;
                            var var353: Float = var350 * pFps2;
                            var var355: Float = (var353 < 0.0 ? 0.0 : var353);
                            p.visible = !p.killed && var355 <= 0.0;
                            p.delayF = var355;
                            p.set_lifeS(rnd(0.2, 0.6));
                        }
                    }
                    if (this.kfs[this.cur].curFrame > 100.0) {
                        if (this.kfs[this.cur].curFrame < 105.0) {
                            var fxPool2: ParticlePool = this.fxPool;
                            var busyList_DontKillEarly2: HParticleList = fxPool2.busyList_DontKillEarly;
                            while (!busyList_DontKillEarly2.isEmpty()) {
                                var p2: HParticle = busyList_DontKillEarly2.first().p;
                                if (p2.onKill != null) {
                                    p2.onKill();
                                }
                                p2.reset(null, null);
                                p2.visible = false;
                                fxPool2.free(p2);
                            }
                            var busyList_Killable2: HParticleList = fxPool2.busyList_Killable;
                            while (!busyList_Killable2.isEmpty()) {
                                var p3: HParticle = busyList_Killable2.first().p;
                                if (p3.onKill != null) {
                                    p3.onKill();
                                }
                                p3.reset(null, null);
                                p3.visible = false;
                                fxPool2.free(p3);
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
            var fxPool2: ParticlePool = this.fxPool;
            var busyList_DontKillEarly2: HParticleList = fxPool2.busyList_DontKillEarly;
            while (!busyList_DontKillEarly2.isEmpty()) {
                var p2: HParticle;
                p2 = busyList_DontKillEarly2.first().p;
                if (p2.onKill != null) {
                    p2.onKill();
                }
                p2.reset(null, null);
                p2.visible = false;
                fxPool2.free(p2);
            }
            var busyList_Killable2: HParticleList = fxPool2.busyList_Killable;
            while (!busyList_Killable2.isEmpty()) {
                var p3: HParticle;
                p3 = busyList_Killable2.first().p;
                if (p3.onKill != null) {
                    p3.onKill();
                }
                p3.reset(null, null);
                p3.visible = false;
                fxPool2.free(p3);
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

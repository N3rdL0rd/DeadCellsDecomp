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
        var _tween: Tween = Tweenie.inlineL357(this.tw, () -> this.endMask.alpha, (_setV) -> this.endMask.alpha = _setV, cast 0, 1.0, 1000.0);
        _tween.end(function() {
        Tweenie.inlineL357(this.tw, () -> this.endMask.alpha, (_setV) -> this.endMask.alpha = _setV, cast 1, 0.0, 500.0);
        this.music = Audio.ME.playUIEvent(tool.MusicManager.get("toplighthouse_cutscene", null), null);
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
            var var122: Float = Math.ffloor(var4 * 1000.0) / 1000.0;
            var var14: CdInst = cd2._getCdObject(868220928);
            if (var14 != null && var122 < var14.frames && false) {
            } else {
                if (var122 <= 0.0) {
                    if (var14 != null) {
                        cd2.cdList.remove(var14);
                        var14.frames = 0.0;
                        var14.cb = null;
                        cd2.fastCheck.remove(var14.k);
                    }
                } else {
                    cd2.fastCheck.set(868220928, true);
                    if (var14 != null) {
                        var14.frames = var122;
                    } else {
                        cd2.cdList.push(new CdInst(868220928, var122));
                    }
                }
                if (null != null) {
                    if (var122 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var var137: CdInst;
                        var137 = cd2._getCdObject(868220928);
                        if (var137 == null) {
                            throw 'cannot bind onComplete(${868220928}): cooldown ${868220928} isn\'t running';
                        }
                        var137.cb = null;
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            var cur2: Int = this.cur;
            var wrap: ((Float, Float, Float) -> Float);
            var sqrt: ((Float) -> Float);
            var sin: ((Float) -> Float);
            var signMod: ((Float, Float) -> Float);
            var sign: ((Float) -> Int);
            var round: ((Float) -> Int);
            var rnd: ((Float, Float, ?Null<Bool>) -> Float);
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
            var irnd: ((Int, Int, ?Null<Bool>) -> Int);
            var int: ((Int) -> Int);
            var imin: ((Int, Int) -> Int);
            var floor: ((Float) -> Int);
            var distGx: ((Float, Float, Float, Float) -> Float);
            var distBetween: ((Float, Float, Float, Float) -> Float);
            var dist: ((Float, Float) -> Float);
            var deg: ((Float) -> Float);
            var cos: ((Float) -> Float);
            var var152: Int;
            var var155: Float;
            var var161: Int;
            var var172: Float;
            var var177: Int;
            var var181: Float;
            var var187: Int;
            var var198: Float;
            var var203: Int;
            var var207: Float;
            var var213: Int;
            var var222: Float;
            var var227: Int;
            var var231: Float;
            var var237: Int;
            var frame: Float;
            var clamp: ((Float, Float, Float) -> Float);
            var ceil: ((Float) -> Int);
            var brightnessInt: ((Int, Float) -> Int);
            var atan2: ((Float, Float) -> Float);
            var abs: ((Float) -> Float);
            var PIHALF: Float;
            var PI2: Float;
            var PI: Float;
            var GRID: Int;
            var centerX: Float;
            var centerY: Float;
            var wid: Float;
            var hei: Float;
            var frequency1: Float;
            var amount: Int;
            var p: HParticle;
            switch (cur2) {
                case 0, 1, 3, 4, 5, 6:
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
                    if (Process.CUSTOM_STAGE_WIDTH > 0) {
                        var152 = Process.CUSTOM_STAGE_WIDTH;
                    } else {
                        var152 = hxd.Window.getInstance().get_width();
                    }
                    var155 = var152 / this.fxSbAdd.scaleX;
                    if (var155 > 0.0) {
                        var var159: Int;
                        var159 = Std.int(var155 + 0.5);
                        var161 = (var159 < var155 ? var159 + 1 : var159);
                    } else {
                        if (var155 < 0.0) {
                            var var165: Int;
                            var165 = Std.int(var155 - 0.5);
                            var161 = (var165 < var155 ? var165 + 1 : var165);
                        } else {
                            var161 = 0;
                        }
                    }
                    var172 = var161 / 2.0;
                    if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                        var177 = Process.CUSTOM_STAGE_HEIGHT;
                    } else {
                        var177 = hxd.Window.getInstance().get_height();
                    }
                    var181 = var177 / this.fxSbAdd.scaleY;
                    if (var181 > 0.0) {
                        var var184: Int;
                        var184 = Std.int(var181 + 0.5);
                        var187 = (var184 < var181 ? var184 + 1 : var184);
                    } else {
                        if (var181 < 0.0) {
                            var var191: Int;
                            var191 = Std.int(var181 - 0.5);
                            var187 = (var191 < var181 ? var191 + 1 : var191);
                        } else {
                            var187 = 0;
                        }
                    }
                    var198 = var187 / 2.0;
                    if (Process.CUSTOM_STAGE_WIDTH > 0) {
                        var203 = Process.CUSTOM_STAGE_WIDTH;
                    } else {
                        var203 = hxd.Window.getInstance().get_width();
                    }
                    var207 = var203 / this.fxSbAdd.scaleX;
                    if (var207 > 0.0) {
                        var var210: Int;
                        var210 = Std.int(var207 + 0.5);
                        var213 = (var210 < var207 ? var210 + 1 : var210);
                    } else {
                        if (var207 < 0.0) {
                            var var217: Int;
                            var217 = Std.int(var207 - 0.5);
                            var213 = (var217 < var207 ? var217 + 1 : var217);
                        } else {
                            var213 = 0;
                        }
                    }
                    var222 = var213;
                    if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                        var227 = Process.CUSTOM_STAGE_HEIGHT;
                    } else {
                        var227 = hxd.Window.getInstance().get_height();
                    }
                    var231 = var227 / this.fxSbAdd.scaleY;
                    if (var231 > 0.0) {
                        var var234: Int;
                        var234 = Std.int(var231 + 0.5);
                        var237 = (var234 < var231 ? var234 + 1 : var234);
                    } else {
                        if (var231 < 0.0) {
                            var var241: Int;
                            var241 = Std.int(var231 - 0.5);
                            var237 = (var241 < var231 ? var241 + 1 : var241);
                        } else {
                            var237 = 0;
                        }
                    }
                    frame = this.kfs[this.cur].curFrame;
                    clamp = MLib.fclamp;
                    ceil = MLib.ceil;
                    brightnessInt = Color.brightnessInt;
                    atan2 = Math.atan2;
                    abs = MLib.fabs;
                    PIHALF = 1.5707963267948966;
                    PI2 = 6.283185307179586;
                    PI = 3.141592653589793;
                    GRID = 24;
                    centerX = var172;
                    centerY = var198;
                    wid = var222;
                    hei = var237;
                    frequency1 = frequency;
                    amount = ceil(frequency * 100.0);
                    if (this.fxPool != null && frame >= 35.0 && frame < 101.0) {
                        var i: Int;
                        i = 0;
                        while (i < amount) {
                            i++;
                            var var89: pr.Game;
                            var89 = pr.Game.ME;
                            var curLevel2: pr.Level;
                            curLevel2 = var89.curLevel;
                            var makeFxTile2: tool.FxTileCache.FxTile;
                            makeFxTile2 = var89.curLevel.fx.makeFxTile(Assets.fx.getTileRandom("fxDotLarge", 0.0, 0.0, null, null), null);
                            var var256: Float;
                            var256 = rnd(0.0, wid, true) / 2.0;
                            var var261: Float;
                            var261 = rnd(0.0, hei, true) / 2.0;
                            p = this.fxPool.alloc(this.fxSbAdd, makeFxTile2, centerX - var256, centerY - var261, false, null, null);
                            var var269: Float;
                            var269 = 16777215 >>> 16;
                            var var274: Float;
                            var274 = ((4443621 >>> 16) - var269) * 1.0;
                            var var108: Float;
                            var108 = var269 + var274;
                            p.r = Std.int((var269 + var274 > 0.0 ? var108 + 0.5 : (var108 < 0.0 ? var108 - 0.5 : 0.0))) / 255.0;
                            var var288: Float;
                            var288 = 16777215 >>> 8 & 255;
                            var var296: Float;
                            var296 = var288 + ((4443621 >>> 8 & 255) - var288) * 1.0;
                            p.g = Std.int((var296 > 0.0 ? var296 + 0.5 : (var296 < 0.0 ? var296 - 0.5 : 0.0))) / 255.0;
                            var var308: Float;
                            var308 = 16777215 & 255;
                            var var313: Float;
                            var313 = ((4443621 & 255) - var308) * 1.0;
                            var var314: Float;
                            var314 = var308 + var313;
                            p.b = Std.int((var308 + var313 > 0.0 ? var314 + 0.5 : (var314 < 0.0 ? var314 - 0.5 : 0.0))) / 255.0;
                            p.scaleMul = rnd(0.98, 0.99);
                            p.setFadeS(rnd(0.98, 1.02), 0.0, 1.0);
                            p.dx = rnd(0.0, 0.5, true);
                            p.dy = -rnd(6.0, 25.0);
                            p.gx = rnd(0.0, 0.02);
                            p.frictX = 0.97;
                            p.frictY = 0.999;
                            var var350: Float;
                            var350 = rnd(0.0, frequency1);
                            var pFps: Int;
                            pFps = p.fps;
                            var pFps2: Float;
                            pFps2 = p.fps;
                            var var353: Float;
                            var353 = var350 * pFps2;
                            var var355: Float;
                            var355 = (var350 * pFps2 < 0.0 ? 0.0 : var353);
                            p.visible = !p.killed && var355 <= 0.0;
                            p.delayF = var355;
                            p.set_lifeS(rnd(0.2, 0.6));
                        }
                    }
                    if (this.kfs[this.cur].curFrame > 100.0) {
                        if (this.kfs[this.cur].curFrame < 105.0) {
                            var fxPool2: ParticlePool;
                            fxPool2 = this.fxPool;
                            var busyList_DontKillEarly2: HParticleList;
                            busyList_DontKillEarly2 = fxPool2.busyList_DontKillEarly;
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
                            var busyList_Killable2: HParticleList;
                            busyList_Killable2 = fxPool2.busyList_Killable;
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
                    }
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
            var endMask2: h2d.Graphics = this.endMask;
            var zero0: Float = 0.0;
            var zero1: Float = 0.0;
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
            endMask2.drawRect(zero0, zero1, var13, var24);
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

// This file has been completely decompiled.
package cine.kf;

import cine.AfterCredits;
import cine.EndRunKind;
import cine.KeyframesCinematic;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import cine.Credits;
import libs.Process;
import libs.heaps.HParticle;
import libs.heaps.HParticle.HParticleList;
import libs.heaps.HParticle.ParticlePool;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;


class KillKingCinem extends KeyframesCinematic {
    public var endMask: h2d.Graphics;
    public var music: hxd.snd.Channel;

    public function new(onStarted: (Void -> Void)) {
        super("cinematics/end/", ["plan1", "plan2", "plan3", "plan4", "plan5"]);
        this.kfs[2].removeChild(this.kfs[2].children[9]);
        this.endMask = new h2d.Graphics(null);
        this.root.addChildAt(this.endMask, 999);
        this.onResize();
        Audio.ME.stopMusic(1.0);
        var tw2: Tweenie = this.tw;
        var var22: (Void -> Dynamic) = () -> this.endMask.alpha;
        var var23: (Void -> Float);
        if (var22 == null) {
            var23 = null;
        } else {
            var23 = () -> cast(var22(), Float);
        }
        var var24: ((Dynamic) -> Void) = (_setV) -> this.endMask.alpha = cast(_setV, Float);
        var var25: ((Float) -> Void);
        var25 = var24;
        var _tween: Tween = tw2.create_(var23, var25, cast 0, 1.0, null, 1000.0);
        _tween.end(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.endMask.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> this.endMask.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, cast 1, 0.0, 500.0);
        var var16: Audio = Audio.ME;
        var get2: hxd.res.Sound = tool.MusicManager.get("ending_cutscene", null);
        this.music = var16.playUIEvent(get2, null);
        if (onStarted != null) {
            onStarted();
        }
        this.next();
    
        });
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
        var _tween: Tween = Main.ME.tw.create_(function(): Dynamic {
            return this.endMask.alpha;
        }, function(_setV: Dynamic): Void {
            this.endMask.alpha = cast(_setV, Float);
        }, cast 0, 1.0, null, 1500.0);
        _tween.end(function() {
        this.destroyed = true;
        var c: Credits = new Credits(EndRunKind.KingKilled);
        c.onDisposeCb = () -> new AfterCredits();
    });
    }

    public override function next(): Void {
        super.next();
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
        var cur2: Int = this.cur;
        switch (cur2) {
            case 0:
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
                this.blurryDust(null);
            case 1:
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                this.blurryDust(cast 2);
                super.setZoom(1.08);
                super.zoomTo(1.0, 2.0, TType.TLinear);
            case 2:
                super.setZoom(1.05);
                super.zoomTo(1.0, 2.0, TType.TEaseOut);
                this.delayer.addS(null, () -> this.risingRocksClose(), 2.7);
                this.delayer.addS(null, function() {
        var busyList_DontKillEarly2: (Void -> Float);
        var p2: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var fxPool2: (Void -> Dynamic) = () -> this.shake;
        if (fxPool2 == null) {
            busyList_DontKillEarly2 = null;
        } else {
            busyList_DontKillEarly2 = () -> cast(fxPool2(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.shake = cast(_setV, Float);
        p2 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, busyList_DontKillEarly2, p2, null, 0.85, cast 3000);
    }, 2.1);
            case 3:
                this.shake = 0.5;
                this.risingRocksFar();
                this.delayer.addS(null, function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(587202560);
        if (var8 != null && var24 < var8.frames && false) {
        } else {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(587202560, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(587202560, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(587202560);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${587202560}): cooldown ${587202560} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
        this.shake = 0.0;
    }, 3.55);
        }
    }

    public function _rock(p: HParticle): Void {
        p.dr *= 1.0 + Math.random() * 0.010000000000000009;
        var var7: Bool = Math.isNaN(p.data7);
        if (var7 && this.cd.fastCheck.exists(587202560)) {
            p.data7 = 1.0;
            var var28: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var28 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var28 = hxd.Window.getInstance().get_width();
            }
            var var31: Float = var28 / this.fxSbAdd.scaleX;
            var var37: Int;
            if (var31 > 0.0) {
                var var35: Int;
                var35 = Std.int(var31 + 0.5);
                var37 = (var35 < var31 ? var35 + 1 : var35);
            } else {
                if (var31 < 0.0) {
                    var var41: Int;
                    var41 = Std.int(var31 - 0.5);
                    var37 = (var41 < var31 ? var41 + 1 : var41);
                } else {
                    var37 = 0;
                }
            }
            var var50: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var50 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var50 = hxd.Window.getInstance().get_height();
            }
            var var55: Float = var50 / this.fxSbAdd.scaleY;
            var var62: Int;
            if (var55 > 0.0) {
                var var59: Int;
                var59 = Std.int(var55 + 0.5);
                var62 = (var59 < var55 ? var59 + 1 : var59);
            } else {
                if (var55 < 0.0) {
                    var var66: Int;
                    var66 = Std.int(var55 - 0.5);
                    var62 = (var66 < var55 ? var66 + 1 : var66);
                } else {
                    var62 = 0;
                }
            }
            var var74: Float = 8.0 + Math.random() * 8.0;
            var var84: Float = Math.atan2(var62 * 0.25 - p.y, var37 * 0.5 - p.x);
            p.dx = -Math.cos(var84) * var74;
            p.dy = -Math.sin(var84) * var74;
            p.gx = p.gy = 0.0;
            var var95: Float = Math.random() * 0.10000000000000009;
            p.frictX = p.frictY = 0.7 + var95;
            p.dr *= -0.5;
        }
    }

    public function risingRocksClose(): Void {
        var n: Int = 30;
        var d: Float;
        var x: Float;
        var y: Float;
        var p: HParticle;
        var z: Float;
        for (i in 0...n) {
            d = Math.random() * 300.0;
            x = Math.cos(-0.6) * d;
            var var54: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var54 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var54 = hxd.Window.getInstance().get_height();
            }
            var var55: Float;
            var55 = var54 / this.fxSbAdd.scaleY;
            var var60: Int;
            if (var55 > 0.0) {
                var var58: Int;
                var58 = Std.int(var55 + 0.5);
                var60 = (var58 < var55 ? var58 + 1 : var58);
            } else {
                if (var55 < 0.0) {
                    var var64: Int;
                    var64 = Std.int(var55 - 0.5);
                    var60 = (var64 < var55 ? var64 + 1 : var64);
                } else {
                    var60 = 0;
                }
            }
            y = var60 * 0.9 + Math.sin(-0.6) * d;
            var assetsFxTile: tool.FxTileCache;
            assetsFxTile = Assets.fxTile;
            var var22: Array<tool.FxTileCache.FxTile>;
            var22 = cast assetsFxTile._rockPart;
            var var23: tool.FxTileCache.FxTile;
            var23 = assetsFxTile._rockPart[Std.random(assetsFxTile._rockPart.length)];
            var var79: Float;
            var79 = Math.random() * 150.0;
            p = this.fxPool.alloc(this.fxSbNormal, var23, x, y + var79, false, null, null);
            var pX: Float;
            pX = p.x;
            var var86: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var86 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var86 = hxd.Window.getInstance().get_width();
            }
            var var90: Float;
            var90 = var86 / this.fxSbAdd.scaleX;
            var var96: Int;
            if (var90 > 0.0) {
                var var93: Int;
                var93 = Std.int(var90 + 0.5);
                var96 = (var93 < var90 ? var93 + 1 : var93);
            } else {
                if (var90 < 0.0) {
                    var var100: Int;
                    var100 = Std.int(var90 - 0.5);
                    var96 = (var100 < var90 ? var100 + 1 : var100);
                } else {
                    var96 = 0;
                }
            }
            var var107: Float;
            var107 = pX / (var96 * 0.6);
            var var108: Float;
            var108 = 1.0 - var107;
            z = (1.0 - var107 < 0.0 ? 0.0 : (var108 > 1.0 ? 1.0 : var108));
            var var115: Float;
            var115 = 16777215 >>> 16;
            var var120: Float;
            var120 = ((5195126 >>> 16) - var115) * 1.0;
            var var39: Float;
            var39 = var115 + var120;
            p.r = Std.int((var115 + var120 > 0.0 ? var39 + 0.5 : (var39 < 0.0 ? var39 - 0.5 : 0.0))) / 255.0;
            var var134: Float;
            var134 = 16777215 >>> 8 & 255;
            var var142: Float;
            var142 = var134 + ((5195126 >>> 8 & 255) - var134) * 1.0;
            p.g = Std.int((var142 > 0.0 ? var142 + 0.5 : (var142 < 0.0 ? var142 - 0.5 : 0.0))) / 255.0;
            var var154: Float;
            var154 = 16777215 & 255;
            var var159: Float;
            var159 = ((5195126 & 255) - var154) * 1.0;
            var var160: Float;
            var160 = var154 + var159;
            p.b = Std.int((var154 + var159 > 0.0 ? var160 + 0.5 : (var160 < 0.0 ? var160 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.7 + Math.random() * 0.20000000000000007, 0.7 + Math.random() * 0.8, 1.0 + Math.random());
            var var188: Float;
            var188 = z * (0.3 + Math.random() * 0.2);
            p.scaleX = p.scaleY = 0.1 + var188;
            p.scaleMul = 0.98 + Math.random() * 0.010000000000000009;
            var var199: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var199 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var199 = hxd.Window.getInstance().get_width();
            }
            var var204: Float;
            var204 = var199 / this.fxSbAdd.scaleX;
            var var211: Int;
            if (var204 > 0.0) {
                var var208: Int;
                var208 = Std.int(var204 + 0.5);
                var211 = (var208 < var204 ? var208 + 1 : var208);
            } else {
                if (var204 < 0.0) {
                    var var215: Int;
                    var215 = Std.int(var204 - 0.5);
                    var211 = (var215 < var204 ? var215 + 1 : var215);
                } else {
                    var211 = 0;
                }
            }
            var var224: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var224 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var224 = hxd.Window.getInstance().get_height();
            }
            var var229: Float;
            var229 = var224 / this.fxSbAdd.scaleY;
            var var236: Int;
            if (var229 > 0.0) {
                var var233: Int;
                var233 = Std.int(var229 + 0.5);
                var236 = (var233 < var229 ? var233 + 1 : var233);
            } else {
                if (var229 < 0.0) {
                    var var240: Int;
                    var240 = Std.int(var229 - 0.5);
                    var236 = (var240 < var229 ? var240 + 1 : var240);
                } else {
                    var236 = 0;
                }
            }
            var var247: Float;
            var247 = Math.random() * 0.2;
            var var253: Float;
            var253 = (0.3 + Math.random() * 0.8999999999999999) * z;
            var var255: Float;
            var255 = var236 * var247;
            var pY: Float;
            pY = p.y;
            var var257: Float;
            var257 = var255 - p.y;
            var var260: Float;
            var260 = var211 * 0.25;
            var pX2: Float;
            pX2 = p.x;
            var var263: Float;
            var263 = Math.atan2(var257, var260 - p.x);
            p.moveAng(var263, var253);
            p.gy = -(0.015 + Math.random() * 0.005000000000000001) * (0.3 + 0.7 * z);
            p.rotation = Math.random() * 6.28;
            p.dr = Math.random() * 0.03 * (Std.random(2) * 2 - 1);
            p.set_lifeS(1.0 + Math.random() * 2.0);
            var var317: Float;
            var317 = Math.random() * 0.3 * (Std.random(2) * 2 - 1) + 2 * i / (n - 1);
            var pFps: Int;
            pFps = p.fps;
            var pFps2: Float;
            pFps2 = p.fps;
            var var320: Float;
            var320 = var317 * pFps2;
            var var322: Float;
            var322 = (var317 * pFps2 < 0.0 ? 0.0 : var320);
            p.visible = !p.killed && var322 <= 0.0;
            p.delayF = var322;
            p.data0 = Math.random() * 6.28;
            p.data1 = 0.2 + Math.random() * 0.2;
            p.data2 = 0.1 + Math.random() * 0.19999999999999998;
            p.onUpdate = this._rock;
        }
        n = 30;
        for (i in 0...n) {
            d = Math.random() * 300.0;
            var var345: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var345 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var345 = hxd.Window.getInstance().get_width();
            }
            var var350: Float;
            var350 = var345 / this.fxSbAdd.scaleX;
            var var358: Int;
            if (var350 > 0.0) {
                var var354: Int;
                var354 = Std.int(var350 + 0.5);
                var358 = (var354 < var350 ? var354 + 1 : var354);
            } else {
                if (var350 < 0.0) {
                    var var362: Int;
                    var362 = Std.int(var350 - 0.5);
                    var358 = (var362 < var350 ? var362 + 1 : var362);
                } else {
                    var358 = 0;
                }
            }
            x = var358 * 0.7 + Math.cos(-1.0) * d;
            var var377: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var377 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var377 = hxd.Window.getInstance().get_height();
            }
            var var382: Float;
            var382 = var377 / this.fxSbAdd.scaleY;
            var var390: Int;
            if (var382 > 0.0) {
                var var386: Int;
                var386 = Std.int(var382 + 0.5);
                var390 = (var386 < var382 ? var386 + 1 : var386);
            } else {
                if (var382 < 0.0) {
                    var var394: Int;
                    var394 = Std.int(var382 - 0.5);
                    var390 = (var394 < var382 ? var394 + 1 : var394);
                } else {
                    var390 = 0;
                }
            }
            y = var390 + Math.sin(-1.0) * d;
            var assetsFxTile2: tool.FxTileCache;
            assetsFxTile2 = Assets.fxTile;
            var var406: Array<tool.FxTileCache.FxTile>;
            var406 = cast assetsFxTile2._rockPart;
            var var410: tool.FxTileCache.FxTile;
            var410 = assetsFxTile2._rockPart[Std.random(assetsFxTile2._rockPart.length)];
            var var415: Float;
            var415 = Math.random() * 100.0;
            p = this.fxPool.alloc(this.fxSbNormal, var410, x, y + var415, false, null, null);
            z = 0.5 + Math.random() * 0.5;
            var var432: Float;
            var432 = 16777215 >>> 16;
            var var438: Float;
            var438 = ((6174546 >>> 16) - var432) * 1.0;
            var var439: Float;
            var439 = var432 + var438;
            p.r = Std.int((var432 + var438 > 0.0 ? var439 + 0.5 : (var439 < 0.0 ? var439 - 0.5 : 0.0))) / 255.0;
            var var454: Float;
            var454 = 16777215 >>> 8 & 255;
            var var463: Float;
            var463 = var454 + ((6174546 >>> 8 & 255) - var454) * 1.0;
            p.g = Std.int((var463 > 0.0 ? var463 + 0.5 : (var463 < 0.0 ? var463 - 0.5 : 0.0))) / 255.0;
            var var476: Float;
            var476 = 16777215 & 255;
            var var482: Float;
            var482 = ((6174546 & 255) - var476) * 1.0;
            var var483: Float;
            var483 = var476 + var482;
            p.b = Std.int((var476 + var482 > 0.0 ? var483 + 0.5 : (var483 < 0.0 ? var483 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(1.0, 0.7 + Math.random() * 0.8, 1.0 + Math.random());
            var var508: Float;
            var508 = z * (0.3 + Math.random() * 0.3);
            p.scaleX = p.scaleY = 0.2 + var508;
            p.scaleMul = 0.98 + Math.random() * 0.010000000000000009;
            var var519: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var519 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var519 = hxd.Window.getInstance().get_width();
            }
            var var524: Float;
            var524 = var519 / this.fxSbAdd.scaleX;
            var var532: Int;
            if (var524 > 0.0) {
                var var528: Int;
                var528 = Std.int(var524 + 0.5);
                var532 = (var528 < var524 ? var528 + 1 : var528);
            } else {
                if (var524 < 0.0) {
                    var var536: Int;
                    var536 = Std.int(var524 - 0.5);
                    var532 = (var536 < var524 ? var536 + 1 : var536);
                } else {
                    var532 = 0;
                }
            }
            var var545: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var545 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var545 = hxd.Window.getInstance().get_height();
            }
            var var550: Float;
            var550 = var545 / this.fxSbAdd.scaleY;
            var var557: Int;
            if (var550 > 0.0) {
                var var554: Int;
                var554 = Std.int(var550 + 0.5);
                var557 = (var554 < var550 ? var554 + 1 : var554);
            } else {
                if (var550 < 0.0) {
                    var var561: Int;
                    var561 = Std.int(var550 - 0.5);
                    var557 = (var561 < var550 ? var561 + 1 : var561);
                } else {
                    var557 = 0;
                }
            }
            var var568: Float;
            var568 = Math.random() * 0.2;
            var var574: Float;
            var574 = (0.3 + Math.random() * 0.8999999999999999) * z;
            var var576: Float;
            var576 = var557 * var568;
            var pY2: Float;
            pY2 = p.y;
            var var578: Float;
            var578 = var576 - p.y;
            var var581: Float;
            var581 = var532 * 0.25;
            var pX3: Float;
            pX3 = p.x;
            var var584: Float;
            var584 = Math.atan2(var578, var581 - p.x);
            p.moveAng(var584, var574);
            p.gy = -(0.015 + Math.random() * 0.010000000000000002) * (0.3 + 0.7 * z);
            p.rotation = Math.random() * 6.28;
            p.dr = Math.random() * 0.03 * (Std.random(2) * 2 - 1);
            p.set_lifeS(1.0 + Math.random() * 2.0);
            var var638: Float;
            var638 = Math.random() * 0.3 * (Std.random(2) * 2 - 1) + 2 * i / (n - 1);
            var pFps3: Int;
            pFps3 = p.fps;
            var pFps4: Float;
            pFps4 = p.fps;
            var var641: Float;
            var641 = var638 * pFps4;
            var var643: Float;
            var643 = (var638 * pFps4 < 0.0 ? 0.0 : var641);
            p.visible = !p.killed && var643 <= 0.0;
            p.delayF = var643;
            p.data0 = Math.random() * 6.28;
            p.data1 = 0.2 + Math.random() * 0.2;
            p.data2 = 0.02 + Math.random() * 0.030000000000000002;
            p.onUpdate = this._rock;
        }
    }

    public function risingRocksFar(): Void {
        var n: Int = 150;
        var i: Int = 0;
        while (i < n) {
            i++;
            var padding: Int = 100;
            var z: Float = Math.random();
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var var9: Array<tool.FxTileCache.FxTile> = cast assetsFxTile._rockPart;
            var var11: Array<tool.FxTileCache.FxTile> = cast assetsFxTile._rockPart;
            var random2: Int = Std.random(assetsFxTile._rockPart.length);
            var var13: tool.FxTileCache.FxTile = var9[random2];
            var var51: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var51 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var51 = hxd.Window.getInstance().get_width();
            }
            var var52: Float = var51 / this.fxSbAdd.scaleX;
            var var57: Int;
            if (var52 > 0.0) {
                var var55: Int = Std.int(var52 + 0.5);
                var57 = (var55 < var52 ? var55 + 1 : var55);
            } else {
                if (var52 < 0.0) {
                    var var61: Int;
                    var61 = Std.int(var52 - 0.5);
                    var57 = (var61 < var52 ? var61 + 1 : var61);
                } else {
                    var57 = 0;
                }
            }
            var var70: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var70 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var70 = hxd.Window.getInstance().get_width();
            }
            var var75: Float = var70 / this.fxSbAdd.scaleX;
            var var81: Int;
            if (var75 > 0.0) {
                var var78: Int = Std.int(var75 + 0.5);
                var81 = (var78 < var75 ? var78 + 1 : var78);
            } else {
                if (var75 < 0.0) {
                    var var85: Int;
                    var85 = Std.int(var75 - 0.5);
                    var81 = (var85 < var75 ? var85 + 1 : var85);
                } else {
                    var81 = 0;
                }
            }
            var var105: Float = var57 * 0.5 + var81 * ((0.1 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
            var var110: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var110 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var110 = hxd.Window.getInstance().get_height();
            }
            var var115: Float = var110 / this.fxSbAdd.scaleY;
            var var122: Int;
            if (var115 > 0.0) {
                var var119: Int = Std.int(var115 + 0.5);
                var122 = (var119 < var115 ? var119 + 1 : var119);
            } else {
                if (var115 < 0.0) {
                    var var126: Int;
                    var126 = Std.int(var115 - 0.5);
                    var122 = (var126 < var115 ? var126 + 1 : var126);
                } else {
                    var122 = 0;
                }
            }
            var var135: Float = 0.5 + Math.random() * 0.6000000000000001;
            var p: HParticle = this.fxPool.alloc(this.fxSbNormal, var13, var105, var122 * var135, false, null, null);
            var var143: Float = 16777215 >>> 16;
            var var148: Float = ((3159397 >>> 16) - var143) * 1.0;
            var var32: Float = var143 + var148;
            p.r = Std.int((var143 + var148 > 0.0 ? var32 + 0.5 : (var32 < 0.0 ? var32 - 0.5 : 0.0))) / 255.0;
            var var162: Float = 16777215 >>> 8 & 255;
            var var170: Float = var162 + ((3159397 >>> 8 & 255) - var162) * 1.0;
            p.g = Std.int((var170 > 0.0 ? var170 + 0.5 : (var170 < 0.0 ? var170 - 0.5 : 0.0))) / 255.0;
            var var182: Float = 16777215 & 255;
            var var187: Float = ((3159397 & 255) - var182) * 1.0;
            var var188: Float = var182 + var187;
            p.b = Std.int((var182 + var187 > 0.0 ? var188 + 0.5 : (var188 < 0.0 ? var188 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.6 + Math.random() * 0.4, 0.0, 1.0 + Math.random());
            var var212: Float = z * (0.15 + Math.random() * 0.35);
            p.scaleX = p.scaleY = 0.1 + var212;
            p.scaleMul = 0.992 + Math.random() * 0.0030000000000000027;
            var var223: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var223 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var223 = hxd.Window.getInstance().get_width();
            }
            var var228: Float = var223 / this.fxSbAdd.scaleX;
            var var235: Int;
            if (var228 > 0.0) {
                var var232: Int = Std.int(var228 + 0.5);
                var235 = (var232 < var228 ? var232 + 1 : var232);
            } else {
                if (var228 < 0.0) {
                    var var239: Int;
                    var239 = Std.int(var228 - 0.5);
                    var235 = (var239 < var228 ? var239 + 1 : var239);
                } else {
                    var235 = 0;
                }
            }
            var var248: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var248 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var248 = hxd.Window.getInstance().get_height();
            }
            var var253: Float = var248 / this.fxSbAdd.scaleY;
            var var260: Int;
            if (var253 > 0.0) {
                var var257: Int = Std.int(var253 + 0.5);
                var260 = (var257 < var253 ? var257 + 1 : var257);
            } else {
                if (var253 < 0.0) {
                    var var264: Int;
                    var264 = Std.int(var253 - 0.5);
                    var260 = (var264 < var253 ? var264 + 1 : var264);
                } else {
                    var260 = 0;
                }
            }
            var var271: Float = Math.random() * 0.1;
            var var277: Float = (0.3 + Math.random() * 0.8999999999999999) * z;
            var var279: Float = var260 * var271;
            var pY: Float = p.y;
            var var281: Float = var279 - p.y;
            var var284: Float = var235 * 0.5;
            var pX: Float = p.x;
            var var287: Float = Math.atan2(var281, var284 - p.x);
            var var288: Float = Math.cos(var287);
            p.dx = var288 * var277;
            var var290: Float = Math.sin(var287);
            p.dy = var290 * var277;
            p.gy = -(0.015 + Math.random() * 0.015) * (0.3 + 0.7 * z);
            p.rotation = Math.random() * 6.28;
            p.dr = Math.random() * 0.03 * (Std.random(2) * 2 - 1);
            p.set_lifeS(10.0);
            p.data0 = Math.random() * 6.28;
            p.data1 = 0.2 + Math.random() * 0.2;
            p.data2 = 0.02 + Math.random() * 0.030000000000000002;
            p.onUpdate = this._rock;
        }
    }

    public function blurryDust(scale: Null<Float> = 1.0): Void {
        var a: Float = 0.28;
        var c: Int = 13082234;
        var padding: Int = 100;
        var z: Float = 0.5 + Math.random() * 0.5;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var var16: tool.FxTileCache.FxTile = assetsFxTile._dustLensFG[Std.random(assetsFxTile._dustLensFG.length)];
        var var65: Float = -padding;
        var var69: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var69 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var69 = hxd.Window.getInstance().get_width();
        }
        var var71: Float = var69 / this.fxSbAdd.scaleX;
        var var76: Int;
        if (var71 > 0.0) {
            var var74: Int = Std.int(var71 + 0.5);
            var76 = (var74 < var71 ? var74 + 1 : var74);
        } else {
            if (var71 < 0.0) {
                var var80: Int;
                var80 = Std.int(var71 - 0.5);
                var76 = (var80 < var71 ? var80 + 1 : var80);
            } else {
                var76 = 0;
            }
        }
        var var87: Float = var76 + padding;
        var var89: Float = var65 + Math.random() * (var87 - var65);
        var var91: Float = -padding;
        var var96: Int;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var96 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var96 = hxd.Window.getInstance().get_height();
        }
        var var100: Float = var96 / this.fxSbAdd.scaleY;
        var var106: Int;
        if (var100 > 0.0) {
            var var103: Int = Std.int(var100 + 0.5);
            var106 = (var103 < var100 ? var103 + 1 : var103);
        } else {
            if (var100 < 0.0) {
                var var110: Int;
                var110 = Std.int(var100 - 0.5);
                var106 = (var110 < var100 ? var110 + 1 : var110);
            } else {
                var106 = 0;
            }
        }
        var var117: Float = var106 + padding;
        var var119: Float = var91 + Math.random() * (var117 - var91);
        var p: HParticle = this.fxPool.alloc(this.fxSbAdd, var16, var89, var119, false, null, null);
        var var125: Float = 16777215 >>> 16;
        var var33: Float = var125 + ((c >>> 16) - var125) * 1.0;
        p.r = Std.int((var33 > 0.0 ? var33 + 0.5 : (var33 < 0.0 ? var33 - 0.5 : 0.0))) / 255.0;
        var var143: Float = 16777215 >>> 8 & 255;
        var var150: Float = var143 + ((c >>> 8 & 255) - var143) * 1.0;
        p.g = Std.int((var150 > 0.0 ? var150 + 0.5 : (var150 < 0.0 ? var150 - 0.5 : 0.0))) / 255.0;
        var var162: Float = 16777215 & 255;
        var var167: Float = var162 + ((c & 255) - var162) * 1.0;
        p.b = Std.int((var167 > 0.0 ? var167 + 0.5 : (var167 < 0.0 ? var167 - 0.5 : 0.0))) / 255.0;
        p.setFadeS((0.5 + Math.random() * 0.25) * (0.2 + 0.8 * (1.0 - z)) * a, 0.0, 1.0);
        var var198: Float = 0.4 + z * (0.5 + Math.random() * 0.5);
        var var199: Float = cast(scale, Float);
        p.scaleX = p.scaleY = var198 * var199;
        p.dx = (0.1 + Math.random() * 0.30000000000000004) * (0.3 + 0.7 * z);
        p.dy = (0.06 + Math.random() * 0.24) * (0.3 + 0.7 * z);
        p.set_lifeS(1.0 + Math.random() * 2.0);
        padding = 300;
        z = Math.random() * 0.9;
        var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
        var var36: tool.FxTileCache.FxTile = assetsFxTile2._fxParallaxDust[Std.random(assetsFxTile2._fxParallaxDust.length)];
        var var238: Float = -padding;
        var var243: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var243 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var243 = hxd.Window.getInstance().get_width();
        }
        var var248: Float = var243 / this.fxSbAdd.scaleX;
        var var254: Int;
        if (var248 > 0.0) {
            var var252: Int = Std.int(var248 + 0.5);
            var254 = (var252 < var248 ? var252 + 1 : var252);
        } else {
            if (var248 < 0.0) {
                var var258: Int;
                var258 = Std.int(var248 - 0.5);
                var254 = (var258 < var248 ? var258 + 1 : var258);
            } else {
                var254 = 0;
            }
        }
        var var265: Float = var254 + padding;
        var var269: Float = var238 + Math.random() * (var265 - var238);
        var var271: Float = -padding;
        var var276: Int;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var276 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var276 = hxd.Window.getInstance().get_height();
        }
        var var281: Float = var276 / this.fxSbAdd.scaleY;
        var var288: Int;
        if (var281 > 0.0) {
            var var285: Int = Std.int(var281 + 0.5);
            var288 = (var285 < var281 ? var285 + 1 : var285);
        } else {
            if (var281 < 0.0) {
                var var292: Int;
                var292 = Std.int(var281 - 0.5);
                var288 = (var292 < var281 ? var292 + 1 : var292);
            } else {
                var288 = 0;
            }
        }
        var var299: Float = var288 + padding;
        var var301: Float = var271 + Math.random() * (var299 - var271);
        p = this.fxPool.alloc(this.fxSbAdd, var36, var269, var301, false, null, null);
        var var312: Float = 16777215 >>> 16;
        var var54: Float = var312 + ((c >>> 16) - var312) * 1.0;
        p.r = Std.int((var54 > 0.0 ? var54 + 0.5 : (var54 < 0.0 ? var54 - 0.5 : 0.0))) / 255.0;
        var var330: Float = 16777215 >>> 8 & 255;
        var var337: Float = var330 + ((c >>> 8 & 255) - var330) * 1.0;
        p.g = Std.int((var337 > 0.0 ? var337 + 0.5 : (var337 < 0.0 ? var337 - 0.5 : 0.0))) / 255.0;
        var var349: Float = 16777215 & 255;
        var var354: Float = var349 + ((c & 255) - var349) * 1.0;
        p.b = Std.int((var354 > 0.0 ? var354 + 0.5 : (var354 < 0.0 ? var354 - 0.5 : 0.0))) / 255.0;
        p.setFadeS((0.4 + Math.random() * 0.35) * (0.2 + 0.8 * (1.0 - z)) * a, 0.0, 1.0);
        var var385: Float = 0.4 + z * (0.2 + Math.random() * 0.2);
        var var386: Float = cast(scale, Float);
        p.scaleX = p.scaleY = var385 * var386;
        p.dr = (0.01 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
        p.dx = 0.7 + 3.0 * (0.1 + Math.random() * 0.30000000000000004) * (0.3 + 0.7 * z);
        p.dy = (0.15 + Math.random() * 0.5499999999999999) * (0.3 + 0.7 * z);
        p.set_lifeS(1.0 + Math.random() * 2.0);
        padding = 300;
        z = Math.random() * 0.9;
        var assetsFxTile3: tool.FxTileCache = Assets.fxTile;
        var var440: tool.FxTileCache.FxTile = assetsFxTile3._fxParallaxDust[Std.random(assetsFxTile3._fxParallaxDust.length)];
        var var444: Float = -padding;
        var var449: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var449 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var449 = hxd.Window.getInstance().get_width();
        }
        var var454: Float = var449 / this.fxSbAdd.scaleX;
        var var462: Int;
        if (var454 > 0.0) {
            var var458: Int = Std.int(var454 + 0.5);
            var462 = (var458 < var454 ? var458 + 1 : var458);
        } else {
            if (var454 < 0.0) {
                var var466: Int;
                var466 = Std.int(var454 - 0.5);
                var462 = (var466 < var454 ? var466 + 1 : var466);
            } else {
                var462 = 0;
            }
        }
        var var473: Float = var462 + padding;
        var var477: Float = var444 + Math.random() * (var473 - var444);
        var var479: Float = -padding;
        var var484: Int;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var484 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var484 = hxd.Window.getInstance().get_height();
        }
        var var489: Float = var484 / this.fxSbAdd.scaleY;
        var var497: Int;
        if (var489 > 0.0) {
            var var493: Int = Std.int(var489 + 0.5);
            var497 = (var493 < var489 ? var493 + 1 : var493);
        } else {
            if (var489 < 0.0) {
                var var501: Int;
                var501 = Std.int(var489 - 0.5);
                var497 = (var501 < var489 ? var501 + 1 : var501);
            } else {
                var497 = 0;
            }
        }
        var var508: Float = var497 + padding;
        var var512: Float = var479 + Math.random() * (var508 - var479);
        p = this.fxPool.alloc(this.fxSbAdd, var440, var477, var512, false, null, null);
        var var524: Float = 16777215 >>> 16;
        var var530: Float = var524 + ((c >>> 16) - var524) * 1.0;
        p.r = Std.int((var530 > 0.0 ? var530 + 0.5 : (var530 < 0.0 ? var530 - 0.5 : 0.0))) / 255.0;
        var var545: Float = 16777215 >>> 8 & 255;
        var var553: Float = var545 + ((c >>> 8 & 255) - var545) * 1.0;
        p.g = Std.int((var553 > 0.0 ? var553 + 0.5 : (var553 < 0.0 ? var553 - 0.5 : 0.0))) / 255.0;
        var var566: Float = 16777215 & 255;
        var var572: Float = var566 + ((c & 255) - var566) * 1.0;
        p.b = Std.int((var572 > 0.0 ? var572 + 0.5 : (var572 < 0.0 ? var572 - 0.5 : 0.0))) / 255.0;
        p.setFadeS((0.4 + Math.random() * 0.35) * (0.2 + 0.8 * (1.0 - z)) * a, 0.0, 1.0);
        var var604: Float = 0.4 + z * (0.2 + Math.random() * 0.2);
        var var605: Float = cast(scale, Float);
        p.scaleX = p.scaleY = var604 * var605;
        p.dr = (0.01 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
        p.dx = 0.7 + 3.0 * (0.1 + Math.random() * 0.30000000000000004) * (0.3 + 0.7 * z);
        p.dy = (0.15 + Math.random() * 0.5499999999999999) * (0.3 + 0.7 * z);
        p.set_lifeS(1.0 + Math.random() * 2.0);
    }

}

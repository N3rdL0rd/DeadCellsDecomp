// This file has been completely decompiled.
package cine.kf;

import cine.KeyframesCinematic;
import libs.Process;
import libs.heaps.HParticle;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.Cooldown;
import libs.Cooldown.__ClosureCtx_7351;
import libs.Cooldown.CdInst;
class RevealedCinem extends KeyframesCinematic {
    public var endMask: h2d.Graphics;

    public function new(onStarted: (Void -> Void)) {
        var var19: (Void -> Float);
        var var21: ((Float) -> Void);
        super("cinematics/Kingskin_reveled/", ["kingskinRevealed"]);
        this.endMask = new h2d.Graphics(null);
        this.root.addChildAt(this.endMask, 999);
        this.onResize();
        Audio.ME.stopMusic(1.0);
        var tw2: Tweenie = this.tw;
        var var18: (Void -> Dynamic) = () -> this.endMask.alpha;
        if (var18 == null) {
            var19 = null;
        } else {
            var19 = () -> cast(var18(), Float);
        }
        var var20: ((Dynamic) -> Void) = (_setV) -> this.endMask.alpha = cast(_setV, Float);
        var21 = var20;
        var _tween: Tween = tw2.create_(var19, var21, cast 0, 1.0, null, 1000.0);
        _tween.end((__anon_18021).bind(__ClosureCtx_7351.Ctx(onStarted, this)));
    }

    public override function onResize(): Void {
        var var19: Int;
        var var24: Int;
        super.onResize();
        if (this.endMask != null) {
            this.endMask.clear();
            this.endMask.beginFill(0, 1.0);
            var endMask2: h2d.Graphics = this.endMask;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var19 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var19 = hxd.Window.getInstance().get_width();
            }
            var var13: Float = var19;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var24 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var24 = hxd.Window.getInstance().get_height();
            }
            endMask2.drawRect(0.0, 0.0, var13, var24);
            this.endMask.endFill();
        }
    }

    public override function onEnd(): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        this.endMask.set_visible(true);
        var tw2: Tweenie = Main.ME.tw;
        var var8: (Void -> Dynamic) = () -> this.endMask.alpha;
        if (var8 == null) {
            var9 = null;
        } else {
            var9 = () -> cast(var8(), Float);
        }
        var var10: ((Dynamic) -> Void) = (_setV) -> this.endMask.alpha = cast(_setV, Float);
        var11 = var10;
        var _tween: Tween = Tweenie.inlineL357(tw2, var9, var11, cast 0, 1.0, 1500.0);
        _tween.end(function() {
        this.destroyed = true;
        new Revealed();
    });
    }

    public override function next(): Void {
        super.next();
        if (this.cur == 0) {
            this.shake = 0.5;
            this.risingRocksFar();
            this.delayer.addS(null, function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(587202560);
        if (var8 == null || var24 >= var8.frames || !false) {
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
        var var28: Int;
        var var35: Int;
        var var37: Int;
        var var41: Int;
        var var50: Int;
        var var59: Int;
        var var62: Int;
        var var66: Int;
        p.dr *= 1.0 + Math.random() * 0.010000000000000009;
        var var7: Bool = Math.isNaN(p.data7);
        if (var7 && this.cd.fastCheck.exists(587202560)) {
            p.data7 = 1.0;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var28 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var28 = hxd.Window.getInstance().get_width();
            }
            var var31: Float = var28 / this.fxSbAdd.scaleX;
            if (var31 > 0.0) {
                var35 = Std.int(var31 + 0.5);
                var37 = (var35 < var31 ? var35 + 1 : var35);
            } else {
                if (var31 < 0.0) {
                    var41 = Std.int(var31 - 0.5);
                    var37 = (var41 < var31 ? var41 + 1 : var41);
                } else {
                    var37 = 0;
                }
            }
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var50 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var50 = hxd.Window.getInstance().get_height();
            }
            var var55: Float = var50 / this.fxSbAdd.scaleY;
            if (var55 > 0.0) {
                var59 = Std.int(var55 + 0.5);
                var62 = (var59 < var55 ? var59 + 1 : var59);
            } else {
                if (var55 < 0.0) {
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

    public function risingRocksFar(): Void {
        var var51: Int;
        var var57: Int;
        var var61: Int;
        var var70: Int;
        var var81: Int;
        var var85: Int;
        var var110: Int;
        var var122: Int;
        var var126: Int;
        var var223: Int;
        var var235: Int;
        var var239: Int;
        var var248: Int;
        var var260: Int;
        var var264: Int;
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
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var51 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var51 = hxd.Window.getInstance().get_width();
            }
            var var52: Float = var51 / this.fxSbAdd.scaleX;
            if (var52 > 0.0) {
                var var55: Int = Std.int(var52 + 0.5);
                var57 = (var55 < var52 ? var55 + 1 : var55);
            } else {
                if (var52 < 0.0) {
                    var61 = Std.int(var52 - 0.5);
                    var57 = (var61 < var52 ? var61 + 1 : var61);
                } else {
                    var57 = 0;
                }
            }
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var70 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var70 = hxd.Window.getInstance().get_width();
            }
            var var75: Float = var70 / this.fxSbAdd.scaleX;
            if (var75 > 0.0) {
                var var78: Int = Std.int(var75 + 0.5);
                var81 = (var78 < var75 ? var78 + 1 : var78);
            } else {
                if (var75 < 0.0) {
                    var85 = Std.int(var75 - 0.5);
                    var81 = (var85 < var75 ? var85 + 1 : var85);
                } else {
                    var81 = 0;
                }
            }
            var var105: Float = var57 * 0.5 + var81 * ((0.1 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var110 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var110 = hxd.Window.getInstance().get_height();
            }
            var var115: Float = var110 / this.fxSbAdd.scaleY;
            if (var115 > 0.0) {
                var var119: Int = Std.int(var115 + 0.5);
                var122 = (var119 < var115 ? var119 + 1 : var119);
            } else {
                if (var115 < 0.0) {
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
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var223 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var223 = hxd.Window.getInstance().get_width();
            }
            var var228: Float = var223 / this.fxSbAdd.scaleX;
            if (var228 > 0.0) {
                var var232: Int = Std.int(var228 + 0.5);
                var235 = (var232 < var228 ? var232 + 1 : var232);
            } else {
                if (var228 < 0.0) {
                    var239 = Std.int(var228 - 0.5);
                    var235 = (var239 < var228 ? var239 + 1 : var239);
                } else {
                    var235 = 0;
                }
            }
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var248 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var248 = hxd.Window.getInstance().get_height();
            }
            var var253: Float = var248 / this.fxSbAdd.scaleY;
            if (var253 > 0.0) {
                var var257: Int = Std.int(var253 + 0.5);
                var260 = (var257 < var253 ? var257 + 1 : var257);
            } else {
                if (var253 < 0.0) {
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

    public static function __anon_18021(onStarted: __ClosureCtx_7351): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (onStarted) { case __ClosureCtx_7351.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (onStarted) { case __ClosureCtx_7351.Ctx(_, __param): __param; }).endMask.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (onStarted) { case __ClosureCtx_7351.Ctx(_, __param): __param; }).endMask.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, cast 1, 0.0, 500.0);
        Audio.ME.playUIEvent(tool.MusicManager.get("cutscene_king_body", null), null);
        if ((switch (onStarted) { case __ClosureCtx_7351.Ctx(__param, _): __param; }) != null) {
            (switch (onStarted) { case __ClosureCtx_7351.Ctx(__param, _): __param; })();
        }
        (switch (onStarted) { case __ClosureCtx_7351.Ctx(_, __param): __param; }).next();
    }
}

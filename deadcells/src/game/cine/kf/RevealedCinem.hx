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
        super("cinematics/Kingskin_reveled/", ["kingskinRevealed"]);
        this.endMask = new h2d.Graphics(null);
        this.root.addChildAt(this.endMask, 999);
        this.onResize();
        Audio.ME.stopMusic(1.0);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.endMask.alpha; }, function(_setV: Dynamic): Void { this.endMask.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 1000.0);
        _tween.end(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.endMask.alpha; }, function(this_: Dynamic): Void { this.endMask.alpha = cast(this_, Float); }, cast 1, 0.0, 500.0);
        Audio.ME.playUIEvent(tool.MusicManager.get("cutscene_king_body", null), null);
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
            this.endMask.drawRect(0.0, 0.0, cast (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()), cast (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()));
            this.endMask.endFill();
        }
    }

    public override function onEnd(): Void {
        this.endMask.set_visible(true);
        var tw2: Tweenie = Main.ME.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic {
            return this.endMask.alpha;
        }, function(_setV: Dynamic): Void {
            this.endMask.alpha = cast(_setV, Float);
        }, cast 0, 1.0, 1500.0);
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
        var cdInst: CdInst;
        var arg0Cd: Cooldown = this.cd;
        arg0Cd._setCd(587202560, 0.2 * this.cd.baseFps, false, null);
        this.shake = 0.0;
    }, 3.55);
        }
    }

    public function _rock(p: HParticle): Void {
        p.dr *= 1.0 + Math.random() * 0.010000000000000009;
        var isNaN: Bool = Math.isNaN(p.data7);
        if (isNaN && this.cd.fastCheck.exists(587202560)) {
            p.data7 = 1.0;
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value: Float = customStageWidth / this.fxSbAdd.scaleX;
            var n: Int;
            if (value > 0.0) {
                var n2: Int;
                n2 = Std.int(value + 0.5);
                n = (n2 < value ? n2 + 1 : n2);
            } else {
                if (value < 0.0) {
                    var n3: Int;
                    n3 = Std.int(value - 0.5);
                    n = (n3 < value ? n3 + 1 : n3);
                } else {
                    n = 0;
                }
            }
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var value2: Float = customStageHeight / this.fxSbAdd.scaleY;
            var n4: Int;
            if (value2 > 0.0) {
                var n5: Int;
                n5 = Std.int(value2 + 0.5);
                n4 = (n5 < value2 ? n5 + 1 : n5);
            } else {
                if (value2 < 0.0) {
                    var n6: Int;
                    n6 = Std.int(value2 - 0.5);
                    n4 = (n6 < value2 ? n6 + 1 : n6);
                } else {
                    n4 = 0;
                }
            }
            var value3: Float = 8.0 + Math.random() * 8.0;
            var value4: Float = Math.atan2(n4 * 0.25 - p.y, n * 0.5 - p.x);
            p.dx = -Math.cos(value4) * value3;
            p.dy = -Math.sin(value4) * value3;
            p.gx = p.gy = 0.0;
            var value5: Float = Math.random() * 0.10000000000000009;
            p.frictX = p.frictY = 0.7 + value5;
            p.dr *= -0.5;
        }
    }

    public function risingRocksFar(): Void {
        var n: Int = 150;
        for (i in 0...n) {
            var padding: Int = 100;
            var z: Float = Math.random();
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var rockPart: tool.FxTileCache.FxTile = assetsFxTile._rockPart[Std.random(assetsFxTile._rockPart.length)];
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value: Float = customStageWidth / this.fxSbAdd.scaleX;
            var n2: Int;
            if (value > 0.0) {
                var n3: Int = Std.int(value + 0.5);
                n2 = (n3 < value ? n3 + 1 : n3);
            } else {
                if (value < 0.0) {
                    var n4: Int;
                    n4 = Std.int(value - 0.5);
                    n2 = (n4 < value ? n4 + 1 : n4);
                } else {
                    n2 = 0;
                }
            }
            var customStageWidth2: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value2: Float = customStageWidth2 / this.fxSbAdd.scaleX;
            var n5: Int;
            if (value2 > 0.0) {
                var n6: Int = Std.int(value2 + 0.5);
                n5 = (n6 < value2 ? n6 + 1 : n6);
            } else {
                if (value2 < 0.0) {
                    var n7: Int;
                    n7 = Std.int(value2 - 0.5);
                    n5 = (n7 < value2 ? n7 + 1 : n7);
                } else {
                    n5 = 0;
                }
            }
            var value3: Float = n2 * 0.5 + n5 * ((0.1 + Math.random() * 0.5) * (Std.random(2) * 2 - 1));
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var value4: Float = customStageHeight / this.fxSbAdd.scaleY;
            var n8: Int;
            if (value4 > 0.0) {
                var n9: Int = Std.int(value4 + 0.5);
                n8 = (n9 < value4 ? n9 + 1 : n9);
            } else {
                if (value4 < 0.0) {
                    var n10: Int;
                    n10 = Std.int(value4 - 0.5);
                    n8 = (n10 < value4 ? n10 + 1 : n10);
                } else {
                    n8 = 0;
                }
            }
            var value5: Float = 0.5 + Math.random() * 0.6000000000000001;
            var p: HParticle = this.fxPool.alloc(this.fxSbNormal, rockPart, value3, n8 * value5, (null : { var __alloc: Int; }), null);
            var rtRgbMix: Float = 1.0;
            var value6: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value7: Float = ((((3159397 : UInt) >>> 16) : UInt) - value6) * rtRgbMix;
            var value8: Float = value6 + value7;
            p.r = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
            var value9: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value10: Float = value9 + ((((3159397 : UInt) >>> 8 & 255) : UInt) - value9) * rtRgbMix;
            p.g = Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) / 255.0;
            var value11: Float = (((16777215 : UInt) & 255) : UInt);
            var value12: Float = ((((3159397 : UInt) & 255) : UInt) - value11) * rtRgbMix;
            var value13: Float = value11 + value12;
            p.b = Std.int((value13 > 0.0 ? value13 + 0.5 : (value13 < 0.0 ? value13 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.6 + Math.random() * 0.4, 0.0, 1.0 + Math.random());
            var value14: Float = z * (0.15 + Math.random() * 0.35);
            p.scaleX = p.scaleY = 0.1 + value14;
            p.scaleMul = 0.992 + Math.random() * 0.0030000000000000027;
            var customStageWidth3: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value15: Float = customStageWidth3 / this.fxSbAdd.scaleX;
            var n11: Int;
            if (value15 > 0.0) {
                var n12: Int = Std.int(value15 + 0.5);
                n11 = (n12 < value15 ? n12 + 1 : n12);
            } else {
                if (value15 < 0.0) {
                    var n13: Int;
                    n13 = Std.int(value15 - 0.5);
                    n11 = (n13 < value15 ? n13 + 1 : n13);
                } else {
                    n11 = 0;
                }
            }
            var customStageHeight2: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var value16: Float = customStageHeight2 / this.fxSbAdd.scaleY;
            var n14: Int;
            if (value16 > 0.0) {
                var n15: Int = Std.int(value16 + 0.5);
                n14 = (n15 < value16 ? n15 + 1 : n15);
            } else {
                if (value16 < 0.0) {
                    var n16: Int;
                    n16 = Std.int(value16 - 0.5);
                    n14 = (n16 < value16 ? n16 + 1 : n16);
                } else {
                    n14 = 0;
                }
            }
            var value17: Float = Math.random() * 0.1;
            var value18: Float = (0.3 + Math.random() * 0.8999999999999999) * z;
            var value19: Float = n14 * value17;
            var value20: Float = value19 - p.y;
            var value21: Float = n11 * 0.5;
            var value22: Float = Math.atan2(value20, value21 - p.x);
            var value23: Float = Math.cos(value22);
            p.dx = value23 * value18;
            var value24: Float = Math.sin(value22);
            p.dy = value24 * value18;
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
}

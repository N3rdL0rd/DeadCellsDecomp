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
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.endMask.alpha; }, function(_setV: Dynamic): Void { this.endMask.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 1000.0);
        _tween.end(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.endMask.alpha; }, function(this_: Dynamic): Void { this.endMask.alpha = cast(this_, Float); }, cast 1, 0.0, 500.0);
        var me: Audio = Audio.ME;
        var get2: hxd.res.Sound = tool.MusicManager.get("ending_cutscene", null);
        this.music = me.playUIEvent(get2, null);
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
        c.onDisposeCb = function() {
            new AfterCredits();
        };
    });
    }

    public override function next(): Void { super.next(); var fxPool: ParticlePool = this.fxPool; var busyList_DontKillEarly: HParticleList = fxPool.busyList_DontKillEarly; while (!busyList_DontKillEarly.isEmpty()) { var p: HParticle = busyList_DontKillEarly.first().p; if (p.onKill != null) { p.onKill(); } p.reset(null, null); p.visible = false; fxPool.free(p); } var busyList_Killable: HParticleList = fxPool.busyList_Killable; while (!busyList_Killable.isEmpty()) { var p2: HParticle = busyList_Killable.first().p; if (p2.onKill != null) { p2.onKill(); } p2.reset(null, null); p2.visible = false; fxPool.free(p2); } switch (this.cur) { case 0: var s: Null<Float> = null; for (i in 0...50) this.blurryDust(s); case 1: var s2: Null<Float> = cast 2; for (i in 0...50) this.blurryDust(s2); super.setZoom(1.08); super.zoomTo(1.0, 2.0, TType.TLinear); case 2: super.setZoom(1.05); super.zoomTo(1.0, 2.0, TType.TEaseOut); this.delayer.addS(null, () -> this.risingRocksClose(), 2.7); this.delayer.addS(null, function() { var _tween: Tween = this.tw.create_(function(): Dynamic { return this.shake; }, function(_setV: Dynamic): Void { this.shake = cast(_setV, Float); }, null, 0.85, null, cast 3000); }, 2.1); case 3: this.shake = 0.5; this.risingRocksFar(); this.delayer.addS(null, function() { this.cd._setCd(587202560, 0.2 * this.cd.baseFps, false, null); this.shake = 0.0; }, 3.55); } }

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
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var value: Float = customStageHeight / this.fxSbAdd.scaleY;
            var n2: Int;
            if (value > 0.0) {
                var n3: Int = Std.int(value + 0.5);
                n2 = (n3 < value ? n3 + 1 : n3);
            } else {
                if (value < 0.0) {
                    var n4: Int = Std.int(value - 0.5);
                    n2 = (n4 < value ? n4 + 1 : n4);
                } else {
                    n2 = 0;
                }
            }
            y = n2 * 0.9 + Math.sin(-0.6) * d;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var rockPart: Array<tool.FxTileCache.FxTile> = cast assetsFxTile._rockPart;
            var rockPart2: tool.FxTileCache.FxTile = assetsFxTile._rockPart[Std.random(assetsFxTile._rockPart.length)];
            var value2: Float = Math.random() * 150.0;
            p = this.fxPool.alloc(this.fxSbNormal, rockPart2, x, y + value2, (null : { var __alloc: Int; }), null);
            var pX: Float = p.x;
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value3: Float = customStageWidth / this.fxSbAdd.scaleX;
            var n5: Int;
            if (value3 > 0.0) {
                var n6: Int = Std.int(value3 + 0.5);
                n5 = (n6 < value3 ? n6 + 1 : n6);
            } else {
                if (value3 < 0.0) {
                    var n7: Int = Std.int(value3 - 0.5);
                    n5 = (n7 < value3 ? n7 + 1 : n7);
                } else {
                    n5 = 0;
                }
            }
            var value4: Float = pX / (n5 * 0.6);
            var value5: Float = 1.0 - value4;
            z = (1.0 - value4 < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
            p.colorize(5195126);
            p.setFadeS(0.7 + Math.random() * 0.20000000000000007, 0.7 + Math.random() * 0.8, 1.0 + Math.random());
            var value6: Float = z * (0.3 + Math.random() * 0.2);
            p.scaleX = p.scaleY = 0.1 + value6;
            p.scaleMul = 0.98 + Math.random() * 0.010000000000000009;
            var customStageWidth2: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value7: Float = customStageWidth2 / this.fxSbAdd.scaleX;
            var n8: Int;
            if (value7 > 0.0) {
                var n9: Int = Std.int(value7 + 0.5);
                n8 = (n9 < value7 ? n9 + 1 : n9);
            } else {
                if (value7 < 0.0) {
                    var n10: Int = Std.int(value7 - 0.5);
                    n8 = (n10 < value7 ? n10 + 1 : n10);
                } else {
                    n8 = 0;
                }
            }
            var customStageHeight2: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var value8: Float = customStageHeight2 / this.fxSbAdd.scaleY;
            var n11: Int;
            if (value8 > 0.0) {
                var n12: Int = Std.int(value8 + 0.5);
                n11 = (n12 < value8 ? n12 + 1 : n12);
            } else {
                if (value8 < 0.0) {
                    var n13: Int = Std.int(value8 - 0.5);
                    n11 = (n13 < value8 ? n13 + 1 : n13);
                } else {
                    n11 = 0;
                }
            }
            var value9: Float = Math.random() * 0.2;
            var value10: Float = (0.3 + Math.random() * 0.8999999999999999) * z;
            var value11: Float = n11 * value9;
            var pY: Float = p.y;
            var value12: Float = value11 - p.y;
            var value13: Float = n8 * 0.25;
            var pX2: Float = p.x;
            var value14: Float = Math.atan2(value12, value13 - p.x);
            p.moveAng(value14, value10);
            p.gy = -(0.015 + Math.random() * 0.005000000000000001) * (0.3 + 0.7 * z);
            p.rotation = Math.random() * 6.28;
            p.dr = Math.random() * 0.03 * (Std.random(2) * 2 - 1);
            p.set_lifeS(1.0 + Math.random() * 2.0);
            var value15: Float = Math.random() * 0.3 * (Std.random(2) * 2 - 1) + 2 * i / (n - 1);
            p.set_delayS(value15);
            p.data0 = Math.random() * 6.28;
            p.data1 = 0.2 + Math.random() * 0.2;
            p.data2 = 0.1 + Math.random() * 0.19999999999999998;
            p.onUpdate = this._rock;
        }
        n = 30;
        for (i in 0...n) {
            d = Math.random() * 300.0;
            var customStageWidth3: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value16: Float = customStageWidth3 / this.fxSbAdd.scaleX;
            var n14: Int;
            if (value16 > 0.0) {
                var n15: Int = Std.int(value16 + 0.5);
                n14 = (n15 < value16 ? n15 + 1 : n15);
            } else {
                if (value16 < 0.0) {
                    var n16: Int = Std.int(value16 - 0.5);
                    n14 = (n16 < value16 ? n16 + 1 : n16);
                } else {
                    n14 = 0;
                }
            }
            x = n14 * 0.7 + Math.cos(-1.0) * d;
            var customStageHeight3: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var value17: Float = customStageHeight3 / this.fxSbAdd.scaleY;
            var n17: Int;
            if (value17 > 0.0) {
                var n18: Int = Std.int(value17 + 0.5);
                n17 = (n18 < value17 ? n18 + 1 : n18);
            } else {
                if (value17 < 0.0) {
                    var n19: Int = Std.int(value17 - 0.5);
                    n17 = (n19 < value17 ? n19 + 1 : n19);
                } else {
                    n17 = 0;
                }
            }
            y = n17 + Math.sin(-1.0) * d;
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var rockPart3: Array<tool.FxTileCache.FxTile> = cast assetsFxTile2._rockPart;
            var rockPart4: tool.FxTileCache.FxTile = assetsFxTile2._rockPart[Std.random(assetsFxTile2._rockPart.length)];
            var value18: Float = Math.random() * 100.0;
            p = this.fxPool.alloc(this.fxSbNormal, rockPart4, x, y + value18, (null : { var __alloc: Int; }), null);
            z = 0.5 + Math.random() * 0.5;
            p.colorize(6174546);
            p.setFadeS(1.0, 0.7 + Math.random() * 0.8, 1.0 + Math.random());
            var value19: Float = z * (0.3 + Math.random() * 0.3);
            p.scaleX = p.scaleY = 0.2 + value19;
            p.scaleMul = 0.98 + Math.random() * 0.010000000000000009;
            var customStageWidth4: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value20: Float = customStageWidth4 / this.fxSbAdd.scaleX;
            var n20: Int;
            if (value20 > 0.0) {
                var n21: Int = Std.int(value20 + 0.5);
                n20 = (n21 < value20 ? n21 + 1 : n21);
            } else {
                if (value20 < 0.0) {
                    var n22: Int = Std.int(value20 - 0.5);
                    n20 = (n22 < value20 ? n22 + 1 : n22);
                } else {
                    n20 = 0;
                }
            }
            var customStageHeight4: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var value21: Float = customStageHeight4 / this.fxSbAdd.scaleY;
            var n23: Int;
            if (value21 > 0.0) {
                var n24: Int = Std.int(value21 + 0.5);
                n23 = (n24 < value21 ? n24 + 1 : n24);
            } else {
                if (value21 < 0.0) {
                    var n25: Int = Std.int(value21 - 0.5);
                    n23 = (n25 < value21 ? n25 + 1 : n25);
                } else {
                    n23 = 0;
                }
            }
            var value22: Float = Math.random() * 0.2;
            var value23: Float = (0.3 + Math.random() * 0.8999999999999999) * z;
            var value24: Float = n23 * value22;
            var pY2: Float = p.y;
            var value25: Float = value24 - p.y;
            var value26: Float = n20 * 0.25;
            var pX3: Float = p.x;
            var value27: Float = Math.atan2(value25, value26 - p.x);
            p.moveAng(value27, value23);
            p.gy = -(0.015 + Math.random() * 0.010000000000000002) * (0.3 + 0.7 * z);
            p.rotation = Math.random() * 6.28;
            p.dr = Math.random() * 0.03 * (Std.random(2) * 2 - 1);
            p.set_lifeS(1.0 + Math.random() * 2.0);
            var value28: Float = Math.random() * 0.3 * (Std.random(2) * 2 - 1) + 2 * i / (n - 1);
            p.set_delayS(value28);
            p.data0 = Math.random() * 6.28;
            p.data1 = 0.2 + Math.random() * 0.2;
            p.data2 = 0.02 + Math.random() * 0.030000000000000002;
            p.onUpdate = this._rock;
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

    public function blurryDust(scale: Null<Float> = 1.0): Void {
        var a: Float = 0.28;
        var c: Int = 13082234;
        var padding: Int = 100;
        var z: Float = 0.5 + Math.random() * 0.5;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var dustLensFG: tool.FxTileCache.FxTile = assetsFxTile._dustLensFG[Std.random(assetsFxTile._dustLensFG.length)];
        var value: Float = -padding;
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value2: Float = customStageWidth / this.fxSbAdd.scaleX;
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
        var value3: Float = (n : Float) + padding;
        var value4: Float = value + Math.random() * (value3 - value);
        var value5: Float = -padding;
        var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value6: Float = customStageHeight / this.fxSbAdd.scaleY;
        var n4: Int;
        if (value6 > 0.0) {
            var n5: Int = Std.int(value6 + 0.5);
            n4 = (n5 < value6 ? n5 + 1 : n5);
        } else {
            if (value6 < 0.0) {
                var n6: Int = Std.int(value6 - 0.5);
                n4 = (n6 < value6 ? n6 + 1 : n6);
            } else {
                n4 = 0;
            }
        }
        var value7: Float = (n4 : Float) + padding;
        var value8: Float = value5 + Math.random() * (value7 - value5);
        var p: HParticle = this.fxPool.alloc(this.fxSbAdd, dustLensFG, value4, value8, (null : { var __alloc: Int; }), null);
        var ratio1: Float = 1.0;
        var rBase1: Float = cast(16777215, UInt) >>> 16;
        var rMix1: Float = rBase1 + (((c >>> 16 : UInt) : Float) - rBase1) * ratio1;
        p.r = Std.int((rMix1 > 0.0 ? rMix1 + 0.5 : (rMix1 < 0.0 ? rMix1 - 0.5 : 0.0))) / 255.0;
        var gBase1: Float = ((cast(16777215, Int) >>> 8 & 255) : UInt);
        var gMix1: Float = gBase1 + ((((c >>> 8 & 255) : UInt) : Float) - gBase1) * ratio1;
        p.g = Std.int((gMix1 > 0.0 ? gMix1 + 0.5 : (gMix1 < 0.0 ? gMix1 - 0.5 : 0.0))) / 255.0;
        var bBase1: Float = ((cast(16777215, Int) & 255) : UInt);
        var bMix1: Float = bBase1 + ((((c & 255) : UInt) : Float) - bBase1) * ratio1;
        p.b = Std.int((bMix1 > 0.0 ? bMix1 + 0.5 : (bMix1 < 0.0 ? bMix1 - 0.5 : 0.0))) / 255.0;
        p.setFadeS((0.5 + Math.random() * 0.25) * (0.2 + 0.8 * (1.0 - z)) * a, 0.0, 1.0);
        var value9: Float = 0.4 + z * (0.5 + Math.random() * 0.5);
        var scale2: Float = cast(scale, Float);
        p.scaleX = p.scaleY = value9 * scale2;
        p.dx = (0.1 + Math.random() * 0.30000000000000004) * (0.3 + 0.7 * z);
        p.dy = (0.06 + Math.random() * 0.24) * (0.3 + 0.7 * z);
        p.set_lifeS(1.0 + Math.random() * 2.0);
        var rtParticleValue50: Int = 300;
        var rtParticleValue51: Float = Math.random() * 0.9;
        var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
        var fxParallaxDust: tool.FxTileCache.FxTile = assetsFxTile2._fxParallaxDust[Std.random(assetsFxTile2._fxParallaxDust.length)];
        var value10: Float = -rtParticleValue50;
        var customStageWidth2: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value11: Float = customStageWidth2 / this.fxSbAdd.scaleX;
        var n7: Int;
        if (value11 > 0.0) {
            var n8: Int = Std.int(value11 + 0.5);
            n7 = (n8 < value11 ? n8 + 1 : n8);
        } else {
            if (value11 < 0.0) {
                var n9: Int = Std.int(value11 - 0.5);
                n7 = (n9 < value11 ? n9 + 1 : n9);
            } else {
                n7 = 0;
            }
        }
        var value12: Float = (n7 : Float) + rtParticleValue50;
        var value13: Float = value10 + Math.random() * (value12 - value10);
        var value14: Float = -rtParticleValue50;
        var customStageHeight2: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value15: Float = customStageHeight2 / this.fxSbAdd.scaleY;
        var n10: Int;
        if (value15 > 0.0) {
            var n11: Int = Std.int(value15 + 0.5);
            n10 = (n11 < value15 ? n11 + 1 : n11);
        } else {
            if (value15 < 0.0) {
                var n12: Int = Std.int(value15 - 0.5);
                n10 = (n12 < value15 ? n12 + 1 : n12);
            } else {
                n10 = 0;
            }
        }
        var value16: Float = (n10 : Float) + rtParticleValue50;
        var value17: Float = value14 + Math.random() * (value16 - value14);
        var rtParticleValue88: HParticle = this.fxPool.alloc(this.fxSbAdd, fxParallaxDust, value13, value17, (null : { var __alloc: Int; }), null);
        var ratio2: Float = 1.0;
        var rBase2: Float = cast(16777215, UInt) >>> 16;
        var rMix2: Float = rBase2 + (((c >>> 16 : UInt) : Float) - rBase2) * ratio2;
        rtParticleValue88.r = Std.int((rMix2 > 0.0 ? rMix2 + 0.5 : (rMix2 < 0.0 ? rMix2 - 0.5 : 0.0))) / 255.0;
        var gBase2: Float = ((cast(16777215, Int) >>> 8 & 255) : UInt);
        var gMix2: Float = gBase2 + ((((c >>> 8 & 255) : UInt) : Float) - gBase2) * ratio2;
        rtParticleValue88.g = Std.int((gMix2 > 0.0 ? gMix2 + 0.5 : (gMix2 < 0.0 ? gMix2 - 0.5 : 0.0))) / 255.0;
        var bBase2: Float = ((cast(16777215, Int) & 255) : UInt);
        var bMix2: Float = bBase2 + ((((c & 255) : UInt) : Float) - bBase2) * ratio2;
        rtParticleValue88.b = Std.int((bMix2 > 0.0 ? bMix2 + 0.5 : (bMix2 < 0.0 ? bMix2 - 0.5 : 0.0))) / 255.0;
        rtParticleValue88.setFadeS((0.4 + Math.random() * 0.35) * (0.2 + 0.8 * (1.0 - rtParticleValue51)) * a, 0.0, 1.0);
        var value18: Float = 0.4 + rtParticleValue51 * (0.2 + Math.random() * 0.2);
        var scale3: Float = cast(scale, Float);
        rtParticleValue88.scaleX = rtParticleValue88.scaleY = value18 * scale3;
        rtParticleValue88.dr = (0.01 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
        rtParticleValue88.dx = 0.7 + 3.0 * (0.1 + Math.random() * 0.30000000000000004) * (0.3 + 0.7 * rtParticleValue51);
        rtParticleValue88.dy = (0.15 + Math.random() * 0.5499999999999999) * (0.3 + 0.7 * rtParticleValue51);
        rtParticleValue88.set_lifeS(1.0 + Math.random() * 2.0);
        var rtParticleValue98: Int = 300;
        var rtParticleValue99: Float = Math.random() * 0.9;
        var assetsFxTile3: tool.FxTileCache = Assets.fxTile;
        var fxParallaxDust2: tool.FxTileCache.FxTile = assetsFxTile3._fxParallaxDust[Std.random(assetsFxTile3._fxParallaxDust.length)];
        var value19: Float = -rtParticleValue98;
        var customStageWidth3: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value20: Float = customStageWidth3 / this.fxSbAdd.scaleX;
        var n13: Int;
        if (value20 > 0.0) {
            var n14: Int = Std.int(value20 + 0.5);
            n13 = (n14 < value20 ? n14 + 1 : n14);
        } else {
            if (value20 < 0.0) {
                var n15: Int = Std.int(value20 - 0.5);
                n13 = (n15 < value20 ? n15 + 1 : n15);
            } else {
                n13 = 0;
            }
        }
        var value21: Float = (n13 : Float) + rtParticleValue98;
        var value22: Float = value19 + Math.random() * (value21 - value19);
        var value23: Float = -rtParticleValue98;
        var customStageHeight3: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value24: Float = customStageHeight3 / this.fxSbAdd.scaleY;
        var n16: Int;
        if (value24 > 0.0) {
            var n17: Int = Std.int(value24 + 0.5);
            n16 = (n17 < value24 ? n17 + 1 : n17);
        } else {
            if (value24 < 0.0) {
                var n18: Int = Std.int(value24 - 0.5);
                n16 = (n18 < value24 ? n18 + 1 : n18);
            } else {
                n16 = 0;
            }
        }
        var value25: Float = (n16 : Float) + rtParticleValue98;
        var value26: Float = value23 + Math.random() * (value25 - value23);
        var rtParticleValue136: HParticle = this.fxPool.alloc(this.fxSbAdd, fxParallaxDust2, value22, value26, (null : { var __alloc: Int; }), null);
        var ratio3: Float = 1.0;
        var rBase3: Float = cast(16777215, UInt) >>> 16;
        var rMix3: Float = rBase3 + (((c >>> 16 : UInt) : Float) - rBase3) * ratio3;
        rtParticleValue136.r = Std.int((rMix3 > 0.0 ? rMix3 + 0.5 : (rMix3 < 0.0 ? rMix3 - 0.5 : 0.0))) / 255.0;
        var gBase3: Float = ((cast(16777215, Int) >>> 8 & 255) : UInt);
        var gMix3: Float = gBase3 + ((((c >>> 8 & 255) : UInt) : Float) - gBase3) * ratio3;
        rtParticleValue136.g = Std.int((gMix3 > 0.0 ? gMix3 + 0.5 : (gMix3 < 0.0 ? gMix3 - 0.5 : 0.0))) / 255.0;
        var bBase3: Float = ((cast(16777215, Int) & 255) : UInt);
        var bMix3: Float = bBase3 + ((((c & 255) : UInt) : Float) - bBase3) * ratio3;
        rtParticleValue136.b = Std.int((bMix3 > 0.0 ? bMix3 + 0.5 : (bMix3 < 0.0 ? bMix3 - 0.5 : 0.0))) / 255.0;
        rtParticleValue136.setFadeS((0.4 + Math.random() * 0.35) * (0.2 + 0.8 * (1.0 - rtParticleValue99)) * a, 0.0, 1.0);
        var value27: Float = 0.4 + rtParticleValue99 * (0.2 + Math.random() * 0.2);
        var scale4: Float = cast(scale, Float);
        rtParticleValue136.scaleX = rtParticleValue136.scaleY = value27 * scale4;
        rtParticleValue136.dr = (0.01 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
        rtParticleValue136.dx = 0.7 + 3.0 * (0.1 + Math.random() * 0.30000000000000004) * (0.3 + 0.7 * rtParticleValue99);
        rtParticleValue136.dy = (0.15 + Math.random() * 0.5499999999999999) * (0.3 + 0.7 * rtParticleValue99);
        rtParticleValue136.set_lifeS(1.0 + Math.random() * 2.0);
    }
}

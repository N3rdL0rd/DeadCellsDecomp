// This file has been completely decompiled.
package ui;

import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Process;
import ui.Text;

class PopDamage extends Process {
    public static var popDamageCount: Int = 0;

    public var flow: h2d.Flow;
    public var text: Text;
    public var level: pr.Level;
    public var tracked: Entity;
    public var startIGX: Float;
    public var startIGY: Float;

    public function new(e: Entity, ad: tool.atk.AttackData, dmgIdx: Int, big: Bool = false, customFont: { var chars: String; var font: String; }) {
        super(e._level);
        PopDamage.popDamageCount++;
        this.level = e._level;
        this.level.uiProcesses.push(this);
        this.tracked = e;
        super.createRootInLayers(this.level.root, Const.ROOT_DP_CTX_UI);
        this.startIGX = this.tracked.get_headX();
        this.startIGY = this.tracked.get_headY();
        this.flow = new h2d.Flow(this.root);
        var var11: Int = Type.enumIndex(ad.dmgType);
        var var1110: Int;
        switch (var11) {
            case 0, 1, 4:
                var col: Int = (Std.is(e, en.Hero) ? 16711680 : 13490656);
                var1110 = col;
            case 2:
                var1110 = 9118538;
            case 3:
                var1110 = 2929779;
            case 5:
                var1110 = 16739108;
            case 6, 7:
                var1110 = 11962345;
            case 8:
                var1110 = 6317211;
            case 9:
                var1110 = 16767232;
            case 10:
                var1110 = 4431062;
            case 11:
                var1110 = 14373706;
            default:
                var1110 = var11;
        }
        var var1111: Int = (ad.hitResult == HitResult.Critical ? 16760576 : var1110);
        this.text = new Text(this.flow, ad.hitResult == HitResult.Critical || ad.dmgType == DamageType.BleedExplosion, null, 1.0, null, customFont);
        this.text.set_textAlign(h2d.Align.Center);
        this.text.set_text(Std.string(ad.finalDmg) + (!(1.0 < ad.dmgBonusMul) && !(0.0 < ad.dmgScaledAdd) ? "" : "+"));
        this.text.set_textColor(var1111);
        this.text.canHaveBackground = false;
        var flow2: h2d.Flow = this.flow;
        flow2.posChanged = true;
        flow2.x = 0.0;
        var d: Int = Std.int(this.get_pixelScale() * 9.0);
        var flow3: h2d.Flow = this.flow;
        flow3.posChanged = true;
        var var36: Float = switch (dmgIdx) {
            case 0: 0.0;
            case 1: d;
            case 2: -d;
            case 3: 2 * d;
            case 4: -2 * d;
            default: 0.0;
        }
        flow3.y = var36;
        this.doMovement(e, ad);
        var tMul: Float = (Std.is(e, en.Hero) ? 2.0 : (e.cd.fastCheck.exists(356515840) ? 0.6 : 1.0));
        var _tween: Tween;
        if (Std.is(e, en.Hero)) {
            var tw2: Tweenie = this.tw;
            var var41: (Void -> Dynamic) = () -> this.flow.alpha;
            var var106: (Void -> Float);
            if (var41 == null) {
                var106 = null;
            } else {
                var106 = () -> cast(var41(), Float);
            }
            var var42: ((Dynamic) -> Void) = (_setV) -> this.flow.alpha = cast(_setV, Float);
            var var43: ((Float) -> Void);
            var43 = var42;
            _tween = Tweenie.inlineL357(tw2, var106, var43, cast 1, 0.0, tMul * 600.0);
            _tween.delayMs(tMul * (!(1.33 < ad.dmgBonusMul) && !(0.0 < ad.dmgScaledAdd) ? 600 : 1000));
            _tween.end(this.destroy);
        } else {
            var tw3: Tweenie = this.tw;
            var var118: (Void -> Dynamic) = () -> this.flow.alpha;
            var var119: (Void -> Float);
            if (var118 == null) {
                var119 = null;
            } else {
                var119 = () -> cast(var118(), Float);
            }
            var var120: ((Dynamic) -> Void) = (_setV) -> this.flow.alpha = cast(_setV, Float);
            var var121: ((Float) -> Void);
            var121 = var120;
            _tween = Tweenie.inlineL357(tw3, var119, var121, cast 1, 0.0, tMul * 450.0);
            _tween.delayMs(tMul * (!(1.33 < ad.dmgBonusMul) && !(0.0 < ad.dmgScaledAdd) ? 350 : 700));
            _tween.end(this.destroy);
        }
        if (e._level.isBlur) {
            super.blur();
        }
    }

    public static function create(e: Entity, ad: tool.atk.AttackData, dmgIdx: Int, big: Bool = false, customFont: { var chars: String; var font: String; }): PopDamage {
        if (PopDamage.popDamageCount >= 64) {
            return null;
        }
        return new PopDamage(e, ad, dmgIdx, big, customFont);
    }

    public function doMovement(e: Entity, ad: tool.atk.AttackData): Void {
        var tw2: Tweenie = this.tw;
        var var9: Int = ad.dirSourceToTarget() * Std.int(this.get_pixelScale() * 45.0);
        var random2: Int = Std.random(5);
        var var34: Int = Std.random(2) * 2 - 1;
        var var38: Float = this.get_pixelScale() * random2 * var34;
        var var17: (Void -> Dynamic) = () -> this.flow.x;
        var var39: (Void -> Float);
        if (var17 == null) {
            var39 = null;
        } else {
            var39 = () -> cast(var17(), Float);
        }
        var var18: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Flow: h2d.Flow = this.flow;
        arg0Flow.posChanged = true;
        arg0Flow.x = cast(_setV, Float);
    };
        var var19: ((Float) -> Void);
        var19 = var18;
        var var40: Int = Std.int(var38);
        var var21: TType = TType.TEaseOut;
        var _tween: Tween = tw2.create_(var39, var19, null, var9 + var40, var21, cast 120);
        var tw4: Tweenie = this.tw;
        var var47: Float = this.get_pixelScale() * 5.0;
        var var48: (Void -> Dynamic) = () -> this.flow.y;
        var var49: (Void -> Float);
        if (var48 == null) {
            var49 = null;
        } else {
            var49 = () -> cast(var48(), Float);
        }
        var var50: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Flow: h2d.Flow = this.flow;
        arg0Flow.posChanged = true;
        arg0Flow.y = cast(_setV, Float);
    };
        var var51: ((Float) -> Void);
        var51 = var50;
        var var53: Int = Std.int(var47);
        var var56: TType = TType.TEaseOut;
        _tween = tw4.create_(var49, var51, null, -var53, var56, cast 100);
        _tween.chainMs(this.flow.y - Std.int(this.get_pixelScale() * 4.0), null, cast 200);
        var tw3: Tweenie = this.tw;
        var var73: (Void -> Dynamic) = () -> this.flow.scaleY;
        var var74: (Void -> Float);
        if (var73 == null) {
            var74 = null;
        } else {
            var74 = () -> cast(var73(), Float);
        }
        var var75: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Flow: h2d.Flow = this.flow;
        arg0Flow.posChanged = true;
        arg0Flow.scaleY = cast(_setV, Float);
    };
        var var76: ((Float) -> Void);
        var76 = var75;
        _tween = tw3.create_(var74, var76, cast 1, 1.5, TType.TLinear, cast 50);
        _tween.chainMs(1.0, null, cast 100);
    }

    public override function onResize(): Void {
        super.onResize();
        this.text.onResize();
        this.flow.reflow();
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.level.uiProcesses.remove(this);
        PopDamage.popDamageCount--;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var root2: h2d.Layers = this.root;
        var toGlobalX2: Float = this.tracked._level.toGlobalX(this.startIGX);
        var toGlobalY2: Float = this.tracked._level.toGlobalY(this.startIGY);
        root2.posChanged = true;
        root2.x = toGlobalX2;
        root2.posChanged = true;
        root2.y = toGlobalY2;
    }
}

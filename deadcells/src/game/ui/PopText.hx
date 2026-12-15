// This file has been completely decompiled.
package ui;

import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Process;
import ui.Text;

class PopText extends Process {
    public var text: Text;
    public var level: pr.Level;
    public var tracked: Entity;
    public var isTracked: Bool;
    public var startIGX: Float;
    public var startIGY: Float;

    public function new(e: Entity, str: String, col: Int, textIdx: Int, isTracked: Bool) {
        var var58: (Void -> Float);
        var var31: ((Float) -> Void);
        var var74: (Void -> Float);
        var var76: ((Float) -> Void);
        var var86: (Void -> Float);
        var var88: ((Float) -> Void);
        super(e._level);
        this.level = e._level;
        this.level.uiProcesses.push(this);
        this.tracked = e;
        this.isTracked = isTracked;
        super.createRootInLayers(this.level.root, Const.ROOT_DP_CTX_UI);
        this.startIGX = this.tracked.get_headX();
        this.startIGY = this.tracked.get_headY();
        this.text = new Text(this.root, true, null, null, null, null);
        this.text.set_textAlign(h2d.Align.Center);
        this.text.set_text(str);
        this.text.set_textColor(col);
        var tw2: Tweenie = this.tw;
        var textX: Float = this.text.x;
        var pixelScale: Float = this.get_pixelScale();
        var var26: Float = switch (textIdx) {
            case 0: 0.0;
            case 1: -15.0;
            default: 15.0;
        }
        var var29: (Void -> Dynamic) = () -> this.text.x;
        if (var29 == null) {
            var58 = null;
        } else {
            var58 = () -> cast(var29(), Float);
        }
        var var30: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Text: Text = this.text;
        arg0Text.posChanged = true;
        arg0Text.x = cast(_setV, Float);
    };
        var31 = var30;
        var _tween: Tween = Tweenie.inlineL357(tw2, var58, var31, null, textX + Std.int(pixelScale * var26), 200.0);
        var tw3: Tweenie = this.tw;
        var textY: Float = this.text.y;
        var random2: Int = Std.random(11);
        var var72: Float = this.get_pixelScale() * (25 + random2);
        var var73: (Void -> Dynamic) = () -> this.text.y;
        if (var73 == null) {
            var74 = null;
        } else {
            var74 = () -> cast(var73(), Float);
        }
        var var75: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Text: Text = this.text;
        arg0Text.posChanged = true;
        arg0Text.y = cast(_setV, Float);
    };
        var76 = var75;
        _tween = Tweenie.inlineL357(tw3, var74, var76, null, textY - Std.int(var72), 200.0);
        var tw4: Tweenie = this.tw;
        var var85: (Void -> Dynamic) = () -> this.text.alpha;
        if (var85 == null) {
            var86 = null;
        } else {
            var86 = () -> cast(var85(), Float);
        }
        var var87: ((Dynamic) -> Void) = (_setV) -> this.text.alpha = cast(_setV, Float);
        var88 = var87;
        _tween = tw4.create_(var86, var88, cast 1, 0.0, null, cast 500);
        _tween.delayMs(1200 + str.length * 50);
        _tween.end(this.destroy);
        if (this.level.isBlur) {
            super.blur();
        }
    }

    public override function onResize(): Void {
        super.onResize();
        this.text.onResize();
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.level.uiProcesses.remove(this);
    }

    public override function postUpdate(): Void {
        var var3: Float;
        var var7: Float;
        super.postUpdate();
        var root2: h2d.Layers = this.root;
        var var4: pr.Level = this.tracked._level;
        if (this.isTracked) {
            var3 = this.tracked.get_headX();
        } else {
            var3 = this.startIGX;
        }
        var toGlobalX2: Float = var4.toGlobalX(var3);
        var var11: pr.Level = this.tracked._level;
        if (this.isTracked) {
            var7 = this.tracked.get_headY();
        } else {
            var7 = this.startIGY;
        }
        var toGlobalY2: Float = var11.toGlobalY(var7);
        root2.posChanged = true;
        root2.x = toGlobalX2;
        root2.posChanged = true;
        root2.y = toGlobalY2;
    }
}

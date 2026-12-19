// This file has been completely decompiled.
package ui.hud;

import ui.HUD;
import libs.heaps.HParticle;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

class Count extends h2d.Flow {
    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }
    public var value: Int;
    public var icon: h2d.Bitmap;
    public var hideWhen0: Bool;
    public var widTile: Int;
    public var text: Text;
    public var lerpFrom: Float;
    public var lerpTime: Float;
    public var fromValue: Float;
    public var lastTick: Float;
    public var lastValue: Int;

    public function new(tile: h2d.Tile, p: h2d.Object<Dynamic>) {
        this.lastTick = 0.0;
        this.fromValue = 0.0;
        this.lerpTime = 0.0;
        this.lerpFrom = 0.0;
        this.widTile = 14;
        super(p);
        super.set_verticalAlign(h2d.FlowAlign.Middle);
        super.set_horizontalAlign(h2d.FlowAlign.Right);
        this.setIcon(tile);
        this.text = Assets.makeText(null, null, true, this);
        this.text.get_pixelScale = this.get_pixelScale;
        this.setValue(0, false);
        this.onResize();
    }

    public function setIcon(tile: h2d.Tile): Void {
        tile = tile.clone();
        if (this.icon != null) {
            var icon2: h2d.Bitmap = this.icon;
            if (icon2 != null && icon2.parent != null) {
                icon2.parent.removeChild(icon2);
            }
        }
        this.icon = new h2d.Bitmap(tile, this);
        if (this.text != null) {
            var text2: Text = this.text;
            if (text2 != null && text2.parent != null) {
                text2.parent.removeChild(text2);
            }
            this.text = Assets.makeText(null, null, true, this);
            this.setValue(this.lastValue, false);
        }
    }

    public function setValue(v: Int, animated: Bool = true): Int {
        if (animated && v != this.value) {
            this.lerpTime = this.lerpFrom = 0.88;
            this.fromValue = this.value;
        } else {
            this.text.set_text("" + v);
        }
        if (this.hideWhen0) {
            if (animated) {
                var _tween: Tween;
                if (this.value > 0 && v == 0) {
                    var tw2: Tweenie;
                    tw2 = HUD.ME.tw;
                    var var17: (Void -> Dynamic);
                    var17 = () -> this.alpha;
                    var var18: (Void -> Float);
                    if (var17 == null) {
                        var18 = null;
                    } else {
                        var18 = () -> cast(var17(), Float);
                    }
                    var var19: ((Dynamic) -> Void);
                    var19 = (_setV) -> this.alpha = cast(_setV, Float);
                    var var20: ((Float) -> Void);
                    var20 = var19;
                    _tween = tw2.create_(var18, var20, cast 1, 0.0, TType.TEaseIn, 250.0);
                    _tween.end(() -> this.set_visible(false));
                }
                if (this.value == 0 && v > 0) {
                    super.set_visible(true);
                    var tw3: Tweenie;
                    tw3 = HUD.ME.tw;
                    var var45: (Void -> Dynamic);
                    var45 = () -> this.alpha;
                    var var46: (Void -> Float);
                    if (var45 == null) {
                        var46 = null;
                    } else {
                        var46 = () -> cast(var45(), Float);
                    }
                    var var47: ((Dynamic) -> Void);
                    var47 = (_setV) -> this.alpha = cast(_setV, Float);
                    var var48: ((Float) -> Void);
                    var48 = var47;
                    _tween = tw3.create_(var46, var48, cast 0, 1.0, TType.TEaseOut, 250.0);
                }
            } else {
                this.alpha = (v == 0 ? 0.0 : 1.0);
                super.set_visible(v != 0);
            }
        }
        this.value = v;
        return v;
    }

    public function tick(blink: Bool): Void {
        if (blink && this.visible && this.parent.visible) {
            var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.icon.x, this.icon.y);
            var p: HParticle = HUD.ME.createPart(this.icon.tile.clone(), pt.x + this.widTile * this.icon.scaleX * 0.5, pt.y + this.icon.tile.height * this.icon.scaleY * 0.5, false);
            p.scaleX = p.scaleY = this.icon.scaleX;
            p.ds = this.icon.scaleX * 0.1;
            p.setFadeS(1.0, 0.0, 0.3);
            p.set_lifeS(0.0);
            return;
        }
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        var oldTime: Float = this.lerpTime;
        this.lerpTime -= ctx.elapsedTime;
        if (oldTime > 0.0 && this.lerpTime <= 0.0) {
            this.text.set_text("" + this.value);
            super.sync(ctx);
            return;
        }
        if (this.lerpTime <= 0.0) {
            super.sync(ctx);
            return;
        }
        var fromValue2: Float = this.fromValue;
        var value2: Float = this.value;
        var var35: Float = 1.0 - this.lerpTime / this.lerpFrom;
        var var37: Float;
        if (var35 <= 0.0001) {
            var37 = 0.0;
        } else {
            var37 = Math.sqrt(var35);
        }
        var newValue: Int = Math.ceil((value2 - fromValue2) * var37 + fromValue2);
        this.text.set_text("" + newValue);
        if (newValue != this.lastValue && ctx.time - this.lastTick > 0.2) {
            this.tick(newValue > this.lastValue);
            this.lastTick = ctx.time;
        }
        this.lastValue = newValue;
        super.sync(ctx);
        var text2: Text = this.text;
        var var57: Float = Math.cos(HUD.ME.ftime * 0.7);
        text2.posChanged = true;
        text2.y = var57 * 5.0 * (this.lerpTime / this.lerpFrom);
    }

    public function onResize(): Void {
        this.text.get_pixelScale = this.get_pixelScale;
        this.text.onResize();
        var icon2: h2d.Bitmap = this.icon;
        var pixelScale: Float = this.get_pixelScale();
        icon2.posChanged = true;
        icon2.scaleX = pixelScale;
        icon2.posChanged = true;
        icon2.scaleY = pixelScale;
        var var21: Int = Std.int(this.widTile * this.get_pixelScale());
        super.getProperties(this.icon).minWidth = var21;
        var var10: Int = Std.int(2.0 * this.get_pixelScale());
        super.getProperties(this.text).paddingTop = -var10;
        super.set_horizontalSpacing(Std.int(4.0 * this.get_pixelScale()));
        super.reflow();
    }
}

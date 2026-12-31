// This file has been completely decompiled.
package ui.hud;

import ui.HUD;
import libs.MLib;
import libs.heaps.HParticle;
import ui.ImageVerticalAlign;
import ui.Text;

class ComboCount extends h2d.Flow {
    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public var value: Int;
    public var text: Text;
    public var multText: Text;
    public var sizePopLerp: Float;
    public var multSizePopLerp: Float;
    public var baseSize: Float;
    public var maxSizeMult: Float;
    public var sizePop: Float;
    public var sizePopLerpSpeed: Float;
    public var sizePopLerpHoldTime: Float;
    public var passiveFadeSpeed: Float;
    public var passiveMultFadeSpeed: Float;
    public var maxCombo: Int;
    public var colorlerpSpeed: Float;
    public var alphaLerpSpeed: Float;
    public var startColor: Int;
    public var endColorS1: Int;
    public var endColorS2: Int;
    public var endColorS3: Int;
    public var multTextBaseSize: Float;

    public function new(p: h2d.Object) {
        this.multTextBaseSize = 0.5;
        this.endColorS3 = 16777215;
        this.endColorS2 = 16777215;
        this.endColorS1 = 16777215;
        this.startColor = 16777215;
        this.alphaLerpSpeed = 1.0;
        this.colorlerpSpeed = 99.0;
        this.maxCombo = 99;
        this.passiveMultFadeSpeed = 0.3;
        this.passiveFadeSpeed = 0.3;
        this.sizePopLerpHoldTime = 0.3;
        this.sizePopLerpSpeed = 1.0;
        this.sizePop = 0.5;
        this.maxSizeMult = 1.0;
        this.baseSize = 1.0;
        this.multSizePopLerp = 0.0;
        this.sizePopLerp = 0.0;
        super(p);
        this.text = new Text(this, true, true, cast 1, ImageVerticalAlign.Bottom, { chars: "latin", font: "classic" });
        this.text.set_textAlign(h2d.Text.Align.Center);
        this.text.dropShadow = { dx: cast 3, dy: cast 3, color: 3355443, alpha: 0.8 };
        this.text.get_pixelScale = this.get_pixelScale;
        this.text.highResFont = true;
        this.text.canHaveBackground = false;
        this.multText = new Text(this, true, true, cast 1, ImageVerticalAlign.Bottom, { chars: "latin", font: "classic" });
        this.multText.get_pixelScale = this.get_pixelScale;
        this.multText.set_textAlign(h2d.Text.Align.Center);
        this.multText.canHaveBackground = false;
        super.set_overflow(true);
        super.set_minWidth(super.set_maxWidth(1));
        super.set_isVertical(true);
        var layoutKey: String = "hud_ccBaseSize";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        this.baseSize = cast(v02, Float);
        var layoutKey2: String = "hud_ccMaxSizeMult";
        var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey2;
        }
        this.maxSizeMult = cast(v03, Float);
        var layoutKey3: String = "hud_ccSizePop";
        var v04: Null<Float> = (cast Data.gui.byId.get(layoutKey3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey3;
        }
        this.sizePop = cast(v04, Float);
        var layoutKey4: String = "hud_ccSizePopLerpSpeed";
        var v05: Null<Float> = (cast Data.gui.byId.get(layoutKey4) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey4;
        }
        this.sizePopLerpSpeed = cast(v05, Float);
        var layoutKey5: String = "hud_ccSizePopLerpHoldTime";
        var v06: Null<Float> = (cast Data.gui.byId.get(layoutKey5) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey5;
        }
        this.sizePopLerpHoldTime = cast(v06, Float);
        var layoutKey6: String = "hud_ccPassiveFadeSpeed";
        var v07: Null<Float> = (cast Data.gui.byId.get(layoutKey6) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v07 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey6;
        }
        this.passiveFadeSpeed = cast(v07, Float);
        var layoutKey7: String = "hud_ccPassiveMultFadeSpeed";
        var v08: Null<Float> = (cast Data.gui.byId.get(layoutKey7) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v08 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey7;
        }
        this.passiveMultFadeSpeed = cast(v08, Float);
        var layoutKey8: String = "hud_ccMax";
        var v09: Null<Float> = (cast Data.gui.byId.get(layoutKey8) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v09 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey8;
        }
        this.maxCombo = Std.int(cast(v09, Float));
        var layoutKey9: String = "hud_ccColorLerpSpeed";
        var v010: Null<Float> = (cast Data.gui.byId.get(layoutKey9) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v010 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey9;
        }
        this.colorlerpSpeed = Std.int(cast(v010, Float));
        this.startColor = Std.int((Cdb.getGUIColor("hud_ccStartColor") : UInt));
        this.endColorS1 = Std.int((Cdb.getGUIColor("hud_ccMaxColorS1") : UInt));
        this.endColorS2 = Std.int((Cdb.getGUIColor("hud_ccMaxColorS2") : UInt));
        this.endColorS3 = Std.int((Cdb.getGUIColor("hud_ccMaxColorS3") : UInt));
        var layoutKey10: String = "hud_ccAlphaLerpSpeed";
        var v011: Null<Float> = (cast Data.gui.byId.get(layoutKey10) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v011 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey10;
        }
        this.alphaLerpSpeed = cast(v011, Float);
        var layoutKey11: String = "hud_ccMTextBaseSize";
        var v012: Null<Float> = (cast Data.gui.byId.get(layoutKey11) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v012 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey11;
        }
        this.multTextBaseSize = cast(v012, Float);
        this.setValue(0, 0.0);
        this.onResize();
    }

    public function setValue(v: Int, mult: Float): Int {
        super.set_visible(true);
        this.value = v;
        if (this.value > this.maxCombo) {
            this.setText(this.maxCombo + "+");
        } else {
            this.setText(this.value + "");
        }
        this.multText.set_text("x" + MLib.floatToStringPrecision(mult, 2));
        if (this.value == 0) {
            this.reset();
            return 0;
        }
        this.alpha = 0.0;
        if (this.value % 10 == 0) {
            this.playFx("fxCombo");
        }
        var value: Float = this.sizePopLerp + this.sizePop;
        var value2: Float = this.maxSizeMult + this.sizePopLerpHoldTime - this.baseSize;
        this.sizePopLerp = value < 0.0 ? 0.0 : (value2 < value ? value2 : value);
        var value3: Float = this.multSizePopLerp + this.sizePop / 2.0;
        var value4: Float = this.maxSizeMult + this.sizePopLerpHoldTime - this.multTextBaseSize;
        this.multSizePopLerp = value3 < 0.0 ? 0.0 : (value4 < value3 ? value4 : value3);
        var value5: Float = this.value / this.colorlerpSpeed;
        var lerpPos: Float = (value5 < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
        this.text.set_textColor(this.startColor);
        if (lerpPos > 0.14 && lerpPos <= 0.33) {
            var startColor: Int = this.startColor;
            var endColorS12: Int = this.endColorS1;
            var value6: Float = lerpPos * 3.0;
            var red: Float = ((startColor >>> 16 : UInt));
            var mixedRed: Float = red + ((((endColorS12 >>> 16 : UInt))) - red) * value6;
            var green: Float = ((startColor >>> 8 & 255 : UInt));
            var mixedGreen: Float = green + ((((endColorS12 >>> 8 & 255 : UInt))) - green) * value6;
            var blue: Float = (startColor & 255 : UInt);
            var mixedBlue: Float = blue + (((endColorS12 & 255 : UInt)) - blue) * value6;
            this.text.set_textColor(Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))));
        } else {
            if (lerpPos > 0.33 && lerpPos <= 0.66) {
                var endColorS13: Int = this.endColorS1;
                var endColorS22: Int = this.endColorS2;
                var value13: Float = (lerpPos - 0.33) * 3.0;
                var red: Float = ((endColorS13 >>> 16 : UInt));
                var mixedRed: Float = red + ((((endColorS22 >>> 16 : UInt))) - red) * value13;
                var green: Float = ((endColorS13 >>> 8 & 255 : UInt));
                var mixedGreen: Float = green + ((((endColorS22 >>> 8 & 255 : UInt))) - green) * value13;
                var blue: Float = (endColorS13 & 255 : UInt);
                var mixedBlue: Float = blue + (((endColorS22 & 255 : UInt)) - blue) * value13;
                this.text.set_textColor(Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))));
            } else {
                if (lerpPos > 0.66) {
                    var endColorS23: Int = this.endColorS2;
                    var endColorS32: Int = this.endColorS3;
                    var value20: Float = (lerpPos - 0.66) * 3.0;
                    var red: Float = ((endColorS23 >>> 16 : UInt));
                    var mixedRed: Float = red + ((((endColorS32 >>> 16 : UInt))) - red) * value20;
                    var green: Float = ((endColorS23 >>> 8 & 255 : UInt));
                    var mixedGreen: Float = green + ((((endColorS32 >>> 8 & 255 : UInt))) - green) * value20;
                    var blue: Float = (endColorS23 & 255 : UInt);
                    var mixedBlue: Float = blue + (((endColorS32 & 255 : UInt)) - blue) * value20;
                    this.text.set_textColor(Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))));
                }
            }
        }
        this.onResize();
        return this.value;
    }

    public function reset(): Void {
        super.set_visible(false);
        this.onResize();
        this.sizePopLerp = 0.0;
        this.multSizePopLerp = 0.0;
        this.text.set_textColor(this.startColor);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        if (pr.Game.ME != null && this.visible && (pr.Game.ME == null || !pr.Game.ME.paused)) {
            if (this.sizePopLerp > 0.0) {
                this.sizePopLerp -= ctx.elapsedTime * this.sizePopLerpSpeed * pr.Game.ME.tmod;
                this.multSizePopLerp -= ctx.elapsedTime * this.sizePopLerpSpeed * pr.Game.ME.tmod;
                var s: Float = this.baseSize + this.sizePopLerp;
                this.text.customScale = s < this.baseSize ? this.baseSize : (this.maxSizeMult < s ? this.maxSizeMult : s);
                var m: Float = this.multTextBaseSize + this.multSizePopLerp;
                this.multText.customScale = m < this.multTextBaseSize ? this.multTextBaseSize : (this.maxSizeMult < m ? this.maxSizeMult : m);
            } else {
                this.sizePopLerp = 0.0;
                this.multSizePopLerp = 0.0;
            }
        } else {
            super.sync(ctx);
            return;
        }
        var a: Float = this.alpha + ctx.elapsedTime * this.alphaLerpSpeed;
        this.alpha = a < 0.0 ? 0.0 : (a > 1.0 ? 1.0 : a);
        this.text.customScale -= ctx.elapsedTime * this.passiveFadeSpeed * pr.Game.ME.tmod;
        this.multText.customScale -= ctx.elapsedTime * this.passiveFadeSpeed / 2.0 * pr.Game.ME.tmod;
        this.text.onResize();
        this.multText.onResize();
        super.set_needReflow(true);
        super.sync(ctx);
    }

    public function playFx(fxName: String): Void {
        var p1: HParticle = HUD.ME.createPart(Assets.fx.getTile(fxName), null, null, true);
        var pt: h2d.col.Point = Main.ME.localToGlobal(this, cast 0, super.get_innerHeight() * 0.75);
        var ps: Float = this.get_pixelScale();
        p1.playAnimAndKill(Assets.fx, fxName, 0.33);
        var p1T: h2d.Tile = p1.t;
        p1T.dx = -Std.int(0.6 * p1T.width);
        p1T.dy = -Std.int(0.55 * p1T.height);
        p1.animXr = 0.6;
        p1.animYr = 0.55;
        p1.x = pt.x;
        p1.y = pt.y;
        p1.scaleX = ps;
        p1.scaleY = ps;
    }

    public function setText(str: String): Void {
        this.text.set_text(str);
    }

    public function onResize(): Void {
        this.text.get_pixelScale = this.get_pixelScale;
        this.text.onResize();
        this.multText.onResize();
        super.reflow();
    }
}

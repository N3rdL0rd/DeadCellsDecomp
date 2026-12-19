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

    public function new(p: h2d.Object<Dynamic>) {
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
        var var8: Null<Bool> = true;
        var var9: Null<Bool> = true;
        var var11: ImageVerticalAlign = ImageVerticalAlign.Bottom;
        this.text = new Text(this, var8, var9, cast 1, var11, { chars: "latin", font: "classic" });
        this.text.set_textAlign(h2d.Align.Center);
        this.text.dropShadow = { dx: cast 3, dy: cast 3, color: 3355443, alpha: 0.8 };
        this.text.get_pixelScale = this.get_pixelScale;
        this.text.highResFont = true;
        this.text.canHaveBackground = false;
        var var74: Null<Bool> = true;
        var var76: Null<Bool> = true;
        var var79: ImageVerticalAlign = ImageVerticalAlign.Bottom;
        this.multText = new Text(this, var74, var76, cast 1, var79, { chars: "latin", font: "classic" });
        this.multText.get_pixelScale = this.get_pixelScale;
        this.multText.set_textAlign(h2d.Align.Center);
        this.multText.canHaveBackground = false;
        super.set_overflow(true);
        super.set_minWidth(super.set_maxWidth(1));
        super.set_isVertical(true);
        var v02: Null<Float> = (cast Data.gui.byId.get("hud_ccBaseSize") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccBaseSize";
        }
        this.baseSize = cast(v02, Float);
        var v03: Null<Float> = (cast Data.gui.byId.get("hud_ccMaxSizeMult") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccMaxSizeMult";
        }
        this.maxSizeMult = cast(v03, Float);
        var v04: Null<Float> = (cast Data.gui.byId.get("hud_ccSizePop") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccSizePop";
        }
        this.sizePop = cast(v04, Float);
        var v05: Null<Float> = (cast Data.gui.byId.get("hud_ccSizePopLerpSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccSizePopLerpSpeed";
        }
        this.sizePopLerpSpeed = cast(v05, Float);
        var v06: Null<Float> = (cast Data.gui.byId.get("hud_ccSizePopLerpHoldTime") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccSizePopLerpHoldTime";
        }
        this.sizePopLerpHoldTime = cast(v06, Float);
        var v07: Null<Float> = (cast Data.gui.byId.get("hud_ccPassiveFadeSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v07 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccPassiveFadeSpeed";
        }
        this.passiveFadeSpeed = cast(v07, Float);
        var v08: Null<Float> = (cast Data.gui.byId.get("hud_ccPassiveMultFadeSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v08 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccPassiveMultFadeSpeed";
        }
        this.passiveMultFadeSpeed = cast(v08, Float);
        var v09: Null<Float> = (cast Data.gui.byId.get("hud_ccMax") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v09 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccMax";
        }
        this.maxCombo = Std.int(cast(v09, Float));
        var v010: Null<Float> = (cast Data.gui.byId.get("hud_ccColorLerpSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v010 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccColorLerpSpeed";
        }
        this.colorlerpSpeed = Std.int(cast(v010, Float));
        this.startColor = Std.int(Cdb.getGUIColor("hud_ccStartColor"));
        this.endColorS1 = Std.int(Cdb.getGUIColor("hud_ccMaxColorS1"));
        this.endColorS2 = Std.int(Cdb.getGUIColor("hud_ccMaxColorS2"));
        this.endColorS3 = Std.int(Cdb.getGUIColor("hud_ccMaxColorS3"));
        var v011: Null<Float> = (cast Data.gui.byId.get("hud_ccAlphaLerpSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v011 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccAlphaLerpSpeed";
        }
        this.alphaLerpSpeed = cast(v011, Float);
        var v012: Null<Float> = (cast Data.gui.byId.get("hud_ccMTextBaseSize") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v012 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccMTextBaseSize";
        }
        this.multTextBaseSize = cast(v012, Float);
        this.setValue(0, 0.0);
        this.onResize();
    }

    public function setValue(v: Int, mult: Float): Int {
        super.set_visible(true);
        this.value = v;
        if (this.maxCombo < this.value) {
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
        if ((this.value : Int) % 10 == 0) {
            this.playFx("fxCombo");
        }
        var var53: Float = this.sizePopLerp + this.sizePop;
        var var57: Float = this.maxSizeMult + this.sizePopLerpHoldTime - this.baseSize;
        var var58: Float;
        if (var53 < 0.0) {
            var58 = 0.0;
        } else {
            if (var57 < var53) {
                var58 = var57;
            } else {
                var58 = var53;
            }
        }
        this.sizePopLerp = var58;
        var var62: Float = this.multSizePopLerp + this.sizePop / 2.0;
        var var67: Float = this.maxSizeMult + this.sizePopLerpHoldTime - this.multTextBaseSize;
        var var68: Float;
        if (var62 < 0.0) {
            var68 = 0.0;
        } else {
            if (var67 < var62) {
                var68 = var67;
            } else {
                var68 = var62;
            }
        }
        this.multSizePopLerp = var68;
        var var72: Float = this.value / this.colorlerpSpeed;
        var lerpPos: Float = (var72 < 0.0 ? 0.0 : (var72 > 1.0 ? 1.0 : var72));
        this.text.set_textColor(this.startColor);
        if (lerpPos > 0.14 && lerpPos <= 0.33) {
            var startColor2: Int = this.startColor;
            var endColorS12: Int = this.endColorS1;
            var var81: Float = lerpPos * 3.0;
            var var82: Float = ((startColor2 >>> 16 : UInt));
            var var22: Float = var82 + ((((endColorS12 >>> 16 : UInt))) - var82) * var81;
            var var91: Float = ((startColor2 >>> 8 & 255 : UInt));
            var var24: Float = var91 + ((((endColorS12 >>> 8 & 255 : UInt))) - var91) * var81;
            var var100: Float = (startColor2 & 255 : UInt);
            var var26: Float = var100 + (((endColorS12 & 255 : UInt)) - var100) * var81;
            this.text.set_textColor(Std.int((var22 > 0.0 ? var22 + 0.5 : (var22 < 0.0 ? var22 - 0.5 : 0.0))) << 16 | Std.int((var24 > 0.0 ? var24 + 0.5 : (var24 < 0.0 ? var24 - 0.5 : 0.0))) << 8 | Std.int((var26 > 0.0 ? var26 + 0.5 : (var26 < 0.0 ? var26 - 0.5 : 0.0))));
        } else {
            if (lerpPos > 0.33 && lerpPos <= 0.66) {
                var endColorS13: Int;
                endColorS13 = this.endColorS1;
                var endColorS22: Int;
                endColorS22 = this.endColorS2;
                var var136: Float;
                var136 = (lerpPos - 0.33) * 3.0;
                var var139: Float;
                var139 = (endColorS13 >>> 16);
                var var145: Float;
                var145 = var139 + (((endColorS22 >>> 16)) - var139) * var136;
                var var150: Float;
                var150 = (endColorS13 >>> 8 & 255);
                var var158: Float;
                var158 = var150 + (((endColorS22 >>> 8 & 255)) - var150) * var136;
                var var161: Float;
                var161 = (endColorS13 & 255 : UInt);
                var var167: Float;
                var167 = var161 + (((endColorS22 & 255 : UInt)) - var161) * var136;
                this.text.set_textColor(Std.int((var145 > 0.0 ? var145 + 0.5 : (var145 < 0.0 ? var145 - 0.5 : 0.0))) << 16 | Std.int((var158 > 0.0 ? var158 + 0.5 : (var158 < 0.0 ? var158 - 0.5 : 0.0))) << 8 | Std.int((var167 > 0.0 ? var167 + 0.5 : (var167 < 0.0 ? var167 - 0.5 : 0.0))));
            } else {
                if (lerpPos > 0.66) {
                    var endColorS23: Int;
                    endColorS23 = this.endColorS2;
                    var endColorS32: Int;
                    endColorS32 = this.endColorS3;
                    var var200: Float;
                    var200 = (lerpPos - 0.66) * 3.0;
                    var var203: Float;
                    var203 = (endColorS23 >>> 16);
                    var var209: Float;
                    var209 = var203 + (((endColorS32 >>> 16)) - var203) * var200;
                    var var214: Float;
                    var214 = (endColorS23 >>> 8 & 255);
                    var var222: Float;
                    var222 = var214 + (((endColorS32 >>> 8 & 255)) - var214) * var200;
                    var var225: Float;
                    var225 = (endColorS23 & 255 : UInt);
                    var var231: Float;
                    var231 = var225 + (((endColorS32 & 255 : UInt)) - var225) * var200;
                    this.text.set_textColor(Std.int((var209 > 0.0 ? var209 + 0.5 : (var209 < 0.0 ? var209 - 0.5 : 0.0))) << 16 | Std.int((var222 > 0.0 ? var222 + 0.5 : (var222 < 0.0 ? var222 - 0.5 : 0.0))) << 8 | Std.int((var231 > 0.0 ? var231 + 0.5 : (var231 < 0.0 ? var231 - 0.5 : 0.0))));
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
                var var38: Float;
                var38 = this.baseSize + this.sizePopLerp;
                var baseSize2: Float;
                baseSize2 = this.baseSize;
                var maxSizeMult3: Float;
                maxSizeMult3 = this.maxSizeMult;
                var text2: Text;
                text2 = this.text;
                var var10: Float;
                if (var38 < baseSize2) {
                    var10 = baseSize2;
                } else {
                    if (maxSizeMult3 < var38) {
                        var10 = maxSizeMult3;
                    } else {
                        var10 = var38;
                    }
                }
                text2.customScale = var10;
                var var42: Float;
                var42 = this.multTextBaseSize + this.multSizePopLerp;
                var multTextBaseSize2: Float;
                multTextBaseSize2 = this.multTextBaseSize;
                var maxSizeMult2: Float;
                maxSizeMult2 = this.maxSizeMult;
                var multText2: Text;
                multText2 = this.multText;
                var var13: Float;
                if (var42 < multTextBaseSize2) {
                    var13 = multTextBaseSize2;
                } else {
                    if (maxSizeMult2 < var42) {
                        var13 = maxSizeMult2;
                    } else {
                        var13 = var42;
                    }
                }
                multText2.customScale = var13;
            } else {
                this.sizePopLerp = 0.0;
                this.multSizePopLerp = 0.0;
            }
        } else {
            super.sync(ctx);
            return;
        }
        var var51: Float = this.alpha + ctx.elapsedTime * this.alphaLerpSpeed;
        this.alpha = (var51 < 0.0 ? 0.0 : (var51 > 1.0 ? 1.0 : var51));
        var text3: Text = this.text;
        text3.customScale -= ctx.elapsedTime * this.passiveFadeSpeed * pr.Game.ME.tmod;
        var multText3: Text = this.multText;
        multText3.customScale -= ctx.elapsedTime * this.passiveFadeSpeed / 2.0 * pr.Game.ME.tmod;
        this.text.onResize();
        this.multText.onResize();
        super.set_needReflow(true);
        super.sync(ctx);
    }

    public function playFx(fxName: String): Void {
        var p1: HParticle = HUD.ME.createPart(Assets.fx.getTile(fxName), null, null, true);
        var var18: Main = Main.ME;
        var var22: Float = super.get_innerHeight() * 0.75;
        var pt: h2d.col.Point = var18.localToGlobal(this, cast 0, var22);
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

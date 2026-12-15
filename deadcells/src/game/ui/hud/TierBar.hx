// This file has been completely decompiled.
package ui.hud;

import ui.HUD;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import ui.icon.TierIcon;

class TierBar extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var brutalityTier: Tier;
    public var tacticTier: Tier;
    public var survivalTier: Tier;
    public var widAsk: Int;
    public var heiAsk: Int;
    public var bg: h2d.TileGroup.ScaleGrid;

    public function new(p: h2d.Object<Dynamic>, wid: Int, hei: Int, bigText: Bool) {
        super(p);
        this.widAsk = wid;
        this.heiAsk = hei;
        this.bg = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxHud", 0, (null : libs.heaps.slib.TileFlipMode)), 2, 2, this);
        this.brutalityTier = new Tier("Brutality", bigText, this);
        this.tacticTier = new Tier("Tactic", bigText, this);
        this.survivalTier = new Tier("Survival", bigText, this);
        var v02: Null<Float> = (cast Data.gui.byId.get("hud_bgOpacity") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_bgOpacity";
        }
        this.bg.alpha = cast(v02, Float);
        this.onResize();
    }

    public function onResize(): Void {
        var bg2: h2d.TileGroup.ScaleGrid = this.bg;
        var pixelScale: Float = this.get_pixelScale();
        bg2.posChanged = true;
        bg2.scaleX = pixelScale;
        bg2.posChanged = true;
        bg2.scaleY = pixelScale;
        var bg4: h2d.TileGroup.ScaleGrid = this.bg;
        var var46: Int = Std.int(Math.round(this.widAsk * this.get_pixelScale()) * 3 + Std.int(2.0 * this.get_pixelScale()) * 2);
        var pixelScale2: Float = this.get_pixelScale();
        bg4.set_width(Std.int(var46 / pixelScale2));
        var bg3: h2d.TileGroup.ScaleGrid = this.bg;
        var var63: Int = Std.int(Std.int(this.heiAsk * this.get_pixelScale()) + Std.int(0.0 * this.get_pixelScale()) * 2);
        var pixelScale3: Float = this.get_pixelScale();
        bg3.set_height(Std.int(var63 / pixelScale3));
        this.brutalityTier.get_pixelScale = this.get_pixelScale;
        this.tacticTier.get_pixelScale = this.get_pixelScale;
        this.survivalTier.get_pixelScale = this.get_pixelScale;
        this.brutalityTier.setSize(Math.round(this.widAsk * this.get_pixelScale()), Std.int(this.heiAsk * this.get_pixelScale()));
        this.tacticTier.setSize(Math.round(this.widAsk * this.get_pixelScale()), Std.int(this.heiAsk * this.get_pixelScale()));
        this.survivalTier.setSize(Math.round(this.widAsk * this.get_pixelScale()), Std.int(this.heiAsk * this.get_pixelScale()));
        var brutalityTier2: Tier = this.brutalityTier;
        var var116: Float = Std.int(2.0 * this.get_pixelScale()) + 0 * Math.round(this.widAsk * this.get_pixelScale());
        var var120: Int = Std.int(0.0 * this.get_pixelScale());
        brutalityTier2.posChanged = true;
        brutalityTier2.x = var116;
        brutalityTier2.posChanged = true;
        brutalityTier2.y = var120;
        var tacticTier2: Tier = this.tacticTier;
        var var137: Float = Std.int(2.0 * this.get_pixelScale()) + Math.round(this.widAsk * this.get_pixelScale());
        var var142: Int = Std.int(0.0 * this.get_pixelScale());
        tacticTier2.posChanged = true;
        tacticTier2.x = var137;
        tacticTier2.posChanged = true;
        tacticTier2.y = var142;
        var survivalTier2: Tier = this.survivalTier;
        var var161: Float = Std.int(2.0 * this.get_pixelScale()) + 2 * Math.round(this.widAsk * this.get_pixelScale());
        var var166: Int = Std.int(0.0 * this.get_pixelScale());
        survivalTier2.posChanged = true;
        survivalTier2.x = var161;
        survivalTier2.posChanged = true;
        survivalTier2.y = var166;
        this.brutalityTier.updateColor();
        this.tacticTier.updateColor();
        this.survivalTier.updateColor();
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        super.syncPos();
        var var31: Int = Std.int(Math.round(this.widAsk * this.get_pixelScale()) * 3 + Std.int(2.0 * this.get_pixelScale()) * 2);
        var var35: Int = Std.int(this.heiAsk * this.get_pixelScale());
        var var39: Int = Std.int(0.0 * this.get_pixelScale()) * 2;
        super.addBounds(relativeTo, out, 0.0, 0.0, var31, Std.int(var35 + var39));
    }

    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }
}

class Tier extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var value: Int;
    public var text: Text;
    public var color: Int;
    public var t: Tween;
    public var tierIcon: h2d.Bitmap;
    public var tierKind: String;
    public var wid: Int;
    public var hei: Int;
    public var scaleFrom: Float;

    public function new(kind: String, bigText: Bool, p: h2d.Object<Dynamic>) {
        super(p);
        this.tierKind = kind;
        this.text = Assets.makeText("0", 16777215, bigText, this);
        this.text.get_pixelScale = this.get_pixelScale;
        this.updateColor();
        this.text.onResize();
    }

    public function setSize(wid: Int, hei: Int): Void {
        this.wid = wid;
        this.hei = hei;
        this.text.get_pixelScale = this.get_pixelScale;
        this.text.onResize();
        this.scaleFrom = this.text.scaleX;
        this.updateText();
        if (this.t != null && !this.t.done) {
            this.setValue(this.value, null);
        }
    }

    public function setValue(v: Int, animated: Null<Bool> = true): Void {
        var var20: (Void -> Float);
        var var22: ((Float) -> Void);
        this.value = v;
        this.text.set_text("" + v);
        this.updateText();
        if (cast(animated, Bool)) {
            var scaleTo: Float = this.scaleFrom * 3.0;
            var curScale: Array<Float> = [this.scaleFrom];
            var tw2: Tweenie = HUD.ME.tw;
            var var19: (Void -> Dynamic) = () -> curScale[0];
            if (var19 == null) {
                var20 = null;
            } else {
                var20 = () -> cast(var19(), Float);
            }
            var var21: ((Dynamic) -> Void) = (_setV) -> curScale[0] = cast(_setV, Float);
            var22 = var21;
            var _tween: Tween = tw2.create_(var20, var22, this.scaleFrom, scaleTo, TType.TLoop, cast 333);
            this.t = _tween;
            this.t.onUpdate = () -> {
        var text2: Text = this.text;
        text2.posChanged = true;
        text2.scaleX = curScale[0];
        text2.posChanged = true;
        text2.scaleY = curScale[0];
        this.updateText();
        return;
    };
        }
    }

    public function updateColor(): Void {
        this.color = -16777216 | Text.getTierColor(this.tierKind);
        this.text.set_textColor(this.color);
        this.text.refresh();
        this.updateIcon();
    }

    public function updateText(): Void {
        var text2: Text = this.text;
        var text3: Text = this.text;
        var var21: Int = this.wid - Std.int(text3.get_textWidth() * text3.scaleX);
        var var22: Float = (Main.ME.options.tierIcons ? 0.3 : 0.5);
        var text4: Text = this.text;
        var var27: Float = (this.hei - Std.int(text4.get_textHeight() * text4.scaleY)) * 0.5;
        text2.posChanged = true;
        text2.x = var21 * var22;
        text2.posChanged = true;
        text2.y = var27;
        this.updateIcon();
        this.text.get_pixelScale = this.get_pixelScale;
    }

    public function updateIcon(): Void {
        if (this.tierIcon != null) {
            var tierIcon2: h2d.Bitmap = this.tierIcon;
            if (tierIcon2 != null && tierIcon2.parent != null) {
                tierIcon2.parent.removeChild(tierIcon2);
            }
            this.tierIcon = null;
        }
        if (Main.ME.options.tierIcons) {
            this.tierIcon = new TierIcon(this.tierKind, this);
            var tierIcon3: h2d.Bitmap = this.tierIcon;
            var var24: Float = this.get_pixelScale() * 0.5;
            tierIcon3.posChanged = true;
            tierIcon3.scaleX = var24;
            tierIcon3.posChanged = true;
            tierIcon3.scaleY = var24;
            var tierIcon4: h2d.Bitmap = this.tierIcon;
            var textX: Float = this.text.x;
            var text2: Text = this.text;
            var var33: Float = textX + Std.int(text2.get_textWidth() * text2.scaleX);
            var var37: Float = this.hei - this.tierIcon.getSize(null).yMax;
            tierIcon4.posChanged = true;
            tierIcon4.x = var33;
            tierIcon4.posChanged = true;
            tierIcon4.y = var37 * 0.5;
        }
    }

    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }
}

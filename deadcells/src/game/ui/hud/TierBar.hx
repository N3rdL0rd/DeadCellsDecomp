// This file has been completely decompiled.
package ui.hud;

import ui.HUD;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import ui.icon.TierIcon;

class TierBar extends h2d.Object {
    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public var brutalityTier: Tier;
    public var tacticTier: Tier;
    public var survivalTier: Tier;
    public var widAsk: Int;
    public var heiAsk: Int;
    public var bg: h2d.ScaleGrid;

    public function new(p: h2d.Object, wid: Int, hei: Int, bigText: Bool) {
        super(p);
        this.widAsk = wid;
        this.heiAsk = hei;
        this.bg = new h2d.ScaleGrid(Assets.ui.getTile("boxHud"), 2, 2, this);
        this.brutalityTier = new Tier("Brutality", bigText, this);
        this.tacticTier = new Tier("Tactic", bigText, this);
        this.survivalTier = new Tier("Survival", bigText, this);
        var hudKey: String = "hud_bgOpacity";
        var v02: Null<Float> = (cast Data.gui.byId.get(hudKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + hudKey;
        }
        this.bg.alpha = cast(v02, Float);
        this.onResize();
    }

    public function onResize(): Void {
        var bg2: h2d.ScaleGrid = this.bg;
        var pixelScale: Float = this.get_pixelScale();
        bg2.scaleX = pixelScale;
        bg2.scaleY = pixelScale;
        var bg4: h2d.ScaleGrid = this.bg;
        var n: Int = Std.int(Math.round(this.widAsk * this.get_pixelScale()) * 3 + Std.int(2.0 * this.get_pixelScale()) * 2);
        var pixelScale2: Float = this.get_pixelScale();
        bg4.set_width(Std.int(n / pixelScale2));
        var bg3: h2d.ScaleGrid = this.bg;
        var n2: Int = Std.int(Std.int(this.heiAsk * this.get_pixelScale()) + Std.int(0.0 * this.get_pixelScale()) * 2);
        var pixelScale3: Float = this.get_pixelScale();
        bg3.set_height(Std.int(n2 / pixelScale3));
        this.brutalityTier.get_pixelScale = this.get_pixelScale;
        this.tacticTier.get_pixelScale = this.get_pixelScale;
        this.survivalTier.get_pixelScale = this.get_pixelScale;
        this.brutalityTier.setSize(Math.round(this.widAsk * this.get_pixelScale()), Std.int(this.heiAsk * this.get_pixelScale()));
        this.tacticTier.setSize(Math.round(this.widAsk * this.get_pixelScale()), Std.int(this.heiAsk * this.get_pixelScale()));
        this.survivalTier.setSize(Math.round(this.widAsk * this.get_pixelScale()), Std.int(this.heiAsk * this.get_pixelScale()));
        var brutalityTier: Tier = this.brutalityTier;
        var x: Float = Std.int(2.0 * this.get_pixelScale()) + 0 * Math.round(this.widAsk * this.get_pixelScale());
        var y: Int = Std.int(0.0 * this.get_pixelScale());
        brutalityTier.x = x;
        brutalityTier.y = y;
        var tacticTier: Tier = this.tacticTier;
        var x2: Float = Std.int(2.0 * this.get_pixelScale()) + Math.round(this.widAsk * this.get_pixelScale());
        var y2: Int = Std.int(0.0 * this.get_pixelScale());
        tacticTier.x = x2;
        tacticTier.y = y2;
        var survivalTier: Tier = this.survivalTier;
        var x3: Float = Std.int(2.0 * this.get_pixelScale()) + 2 * Math.round(this.widAsk * this.get_pixelScale());
        var y3: Int = Std.int(0.0 * this.get_pixelScale());
        survivalTier.x = x3;
        survivalTier.y = y3;
        this.brutalityTier.updateColor();
        this.tacticTier.updateColor();
        this.survivalTier.updateColor();
    }

    public override function getBoundsRec(relativeTo: h2d.Object, out: h2d.col.Bounds, forSize: Bool): Void {
        super.syncPos();

        super.addBounds(relativeTo, out, 0.0, 0.0, (Std.int(Math.round(this.widAsk * this.get_pixelScale()) * 3 + Std.int(2.0 * this.get_pixelScale()) * 2)), Std.int((Std.int(this.heiAsk * this.get_pixelScale())) + (Std.int(0.0 * this.get_pixelScale()) * 2)));
    }
}

class Tier extends h2d.Object {
    public var value: Int;
    public var text: Text;
    public var color: Int;
    public var t: Tween;
    public var tierIcon: h2d.Bitmap;
    public var tierKind: String;
    public var wid: Int;
    public var hei: Int;
    public var scaleFrom: Float;

    public function new(kind: String, bigText: Bool, p: h2d.Object) {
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
        this.value = v;
        this.text.set_text("" + v);
        this.updateText();
        if (cast(animated, Bool)) {
            var scaleTo: Float = this.scaleFrom * 3.0;
            var bytes: hl.Bytes = new hl.Bytes(8);
            bytes.setF64(0 << 3, this.scaleFrom);
            var curScale: Array<Float> = cast hl.types.ArrayBase.allocF64(bytes, 1);
            var tw2: Tweenie = HUD.ME.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return curScale[0]; }, function(_setV: Dynamic): Void { curScale[0] = cast(_setV, Float); }, this.scaleFrom, scaleTo, TType.TLoop, cast 333);
            this.t = _tween;
            this.t.onUpdate = () -> {
                var text: Text = this.text;
                text.scaleX = curScale[0];
                text.scaleY = curScale[0];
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
        var n: Int = this.wid - Std.int(text3.get_textWidth() * text3.scaleX);
        var value: Float = (Main.ME.options.tierIcons ? 0.3 : 0.5);
        var text4: Text = this.text;
        var y: Float = (this.hei - Std.int(text4.get_textHeight() * text4.scaleY)) * 0.5;
        text2.x = n * value;
        text2.y = y;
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
            var scaleX: Float = this.get_pixelScale() * 0.5;
            tierIcon3.scaleX = scaleX;
            tierIcon3.scaleY = scaleX;
            var tierIcon4: h2d.Bitmap = this.tierIcon;
            var textX: Float = this.text.x;
            var text: Text = this.text;
            var x: Float = textX + Std.int(text.get_textWidth() * text.scaleX);
            var value: Float = this.hei - this.tierIcon.getSize(null).yMax;
            tierIcon4.x = x;
            tierIcon4.y = value * 0.5;
        }
    }

    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }
}

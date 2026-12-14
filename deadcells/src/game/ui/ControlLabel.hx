// This file has been completely decompiled.
package ui;

import libs.data.GetText;
import ui.ControlIcon;
import ui.Text;

class ControlLabel extends h2d.Flow {
    public var icons: Array<ControlIcon>;
    public var customIcons: Array<h2d.Bitmap>;
    public var tfLabel: Text;
    public var longPress: Bool;
    public var flip: Bool;

    public function new(acts: Array<Int>, label: String, longPress: Null<Bool> = false, c: Null<Int> = 16777215, big: Null<Bool> = true, flip: Null<Bool> = false) {
        var a: Int;
        var var60: String;
        super(null);
        this.longPress = cast(longPress, Bool);
        this.flip = cast(flip, Bool);
        var longActivateBind: Bool = Main.ME.options.longActivateBind == 1;
        this.customIcons = ([] : Array<h2d.Bitmap>);
        this.icons = ([] : Array<ControlIcon>);
        for (act in acts) {
            a = act;
            if (act == 6 && cast(longPress, Bool) && longActivateBind) {
                a = 35;
            }
            this.icons.push(ControlIcon.action(a, cast 0, cast 0, null));
        }
        this.tfLabel = Assets.makeText(null, null, big, null);
        var tfLabel2: Text = this.tfLabel;
        if (cast(longPress, Bool) && !longActivateBind) {
            var60 = GetText.inlineL113(Lang.t, "(maintenu)", null) + " ";
        } else {
            var60 = "";
        }
        tfLabel2.set_text(var60 + label);
        this.tfLabel.set_textColor(cast(c, Int));
        if (cast(flip, Bool)) {
            super.addChild(this.tfLabel);
            for (icon in this.icons) {
                super.addChild(icon);
            }
        } else {
            for (icon in this.icons) {
                super.addChild(icon);
            }
            super.addChild(this.tfLabel);
        }
        super.set_verticalAlign(h2d.FlowAlign.Middle);
        this.reflow();
    }

    public function addCustomIconAt(index: Int, tile: h2d.Tile): Void {
        var var15: Int;
        var customIcon: h2d.Bitmap = new h2d.Bitmap(tile, this);
        var pixelScale2: Float = Main.ME.pixelScale;
        customIcon.posChanged = true;
        customIcon.scaleX = pixelScale2;
        customIcon.posChanged = true;
        customIcon.scaleY = pixelScale2;
        if (this.flip) {
            super.addChildAt(customIcon, index + 1);
        } else {
            var iconsLength: Int = this.icons.length;
            if (index < iconsLength) {
                var15 = index;
            } else {
                var15 = iconsLength;
            }
            super.addChildAt(customIcon, var15);
        }
        this.customIcons.push(customIcon);
    }

    public override function reflow(): Void {
        var pixelScale2: Float;
        super.set_horizontalSpacing(Std.int(Main.ME.pixelScale));
        for (icon in this.icons) {
            icon.onResize();
        }
        for (bitmap in this.customIcons) {
            pixelScale2 = Main.ME.pixelScale;
            bitmap.posChanged = true;
            bitmap.scaleX = pixelScale2;
            bitmap.posChanged = true;
            bitmap.scaleY = pixelScale2;
        }
        this.tfLabel.onResize();
        var var35: Int = Std.int(3.0 * Main.ME.pixelScale);
        super.getProperties(this.tfLabel).paddingTop = -var35;
        if (this.flip) {
            var var42: Int = Std.int(4.0 * Main.ME.pixelScale);
            super.getProperties(this.tfLabel).paddingRight = var42;
        } else {
            var var50: Int = Std.int(4.0 * Main.ME.pixelScale);
            super.getProperties(this.tfLabel).paddingLeft = var50;
        }
        super.reflow();
    }
}

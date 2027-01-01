// This file has been completely decompiled.
package ui;

import libs.data.GetText;
import ui.ControlIcon;
import ui.Text;

typedef FullControllerAction = {
    var acts: Array<Int>;
    var cond: (Void -> Bool);
    var label: String;
    var onAdd: ((ControlLabel) -> Void);
}

typedef ControllerAction = {
    var acts: Array<Int>;
    var cond: (Void -> Bool);
    var label: String;
}

typedef ExtendedControllerAction = {
    var acts: Array<Int>;
    var cond: (Void -> Bool);
    var label: String;
    @:optional var onAdd: ((ControlLabel) -> Void);
}

class ControlLabel extends h2d.Flow {
    public var icons: Array<ControlIcon>;
    public var customIcons: Array<h2d.Bitmap>;
    public var tfLabel: Text;
    public var longPress: Bool;
    public var flip: Bool;

    public function new(acts: Array<Int>, label: String, longPress: Null<Bool> = false, c: Null<Int> = 16777215, big: Null<Bool> = true, flip: Null<Bool> = false) {
        super(null);
        this.longPress = cast(longPress, Bool);
        this.flip = cast(flip, Bool);
        var longActivateBind: Bool = Main.ME.options.longActivateBind == 1;
        this.customIcons = ([] : Array<h2d.Bitmap>);
        this.icons = ([] : Array<ControlIcon>);
        for (act in acts) {
            var a: Int = act;
            if (act == 6 && cast(longPress, Bool) && longActivateBind) {
                a = 35;
            }
            this.icons.push(ControlIcon.action(a, cast 0, cast 0, null));
        }
        this.tfLabel = Assets.makeText(null, null, big, null);
        this.tfLabel.set_text(((cast(longPress, Bool) && !longActivateBind ? Lang.t._("(maintenu)") + " " : "") + label));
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
        super.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.reflow();
    }

    public function addCustomIconAt(index: Int, tile: h2d.Tile): Void {
        var customIcon: h2d.Bitmap = new h2d.Bitmap(tile, this);
        var pixelScale: Float = Main.ME.pixelScale;
        customIcon.scaleX = pixelScale;
        customIcon.scaleY = pixelScale;
        if (this.flip) {
            super.addChildAt(customIcon, index + 1);
        } else {
            var iconsLength: Int = this.icons.length;
            var index2: Int = (index < iconsLength ? index : iconsLength);
            super.addChildAt(customIcon, index2);
        }
        this.customIcons.push(customIcon);
    }

    public override function reflow(): Void {
        super.set_horizontalSpacing(Std.int(Main.ME.pixelScale));
        for (icon in this.icons) {
            icon.onResize();
        }
        for (bitmap in this.customIcons) {
            var pixelScale: Float;
            pixelScale = Main.ME.pixelScale;
            bitmap.scaleX = pixelScale;
            bitmap.scaleY = pixelScale;
        }
        this.tfLabel.onResize();
        var n: Int = Std.int(3.0 * Main.ME.pixelScale);
        super.getProperties(this.tfLabel).paddingTop = -n;
        if (this.flip) {
            var paddingRight: Int = Std.int(4.0 * Main.ME.pixelScale);
            super.getProperties(this.tfLabel).paddingRight = paddingRight;
        } else {
            var paddingLeft: Int = Std.int(4.0 * Main.ME.pixelScale);
            super.getProperties(this.tfLabel).paddingLeft = paddingLeft;
        }
        super.reflow();
    }
}

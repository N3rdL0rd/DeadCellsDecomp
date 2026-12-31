// This file has been completely decompiled.
package ui.we;

import ui.Window;
import ui.Text as Pkg_ui_Text;
import ui.WindowElement;

class IconText extends WindowElement {
    public var tf: Pkg_ui_Text;
    public var icon: h2d.Bitmap;

    public function new(w: Window, tile: h2d.Tile, str: String, col: Null<Int> = 16777215, big: Null<Bool> = false) {
        super(w);
        this.icon = new h2d.Bitmap(tile, this.contentWrapper);
        this.tf = Assets.makeText(str, col, big, this.contentWrapper);
    }

    public override function beforeReflow(): Void {
        super.beforeReflow();
        this.tf.onResize();
        var icon: h2d.Bitmap = this.icon;
        var pixelScale: Float = super.get_pixelScale();
        icon.scaleX = pixelScale;
        icon.scaleY = pixelScale;
        var tf2: Pkg_ui_Text = this.tf;
        var win: Window = this.win;
        tf2.set_maxWidth(Std.int(win.uMaxWid * win.get_pixelScale()) / this.tf.scaleX);
        this.contentWrapper.set_minHeight(Std.int(this.tf.get_textHeight() * this.tf.scaleY));
    }
}

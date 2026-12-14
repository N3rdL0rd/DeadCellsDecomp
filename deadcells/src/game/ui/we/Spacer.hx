// This file has been completely decompiled.
package ui.we;

import ui.Window;
import ui.WindowElement;

class Spacer extends WindowElement {
    public var uHei: Float;
    public var filler: h2d.Bitmap;

    public function new(win: Window, uHei: Null<Float> = 3.0) {
        super(win);
        this.uHei = cast(uHei, Float);
        this.filler = new h2d.Bitmap(h2d.Tile.fromColor(16711935, null, null, null, null), this.contentWrapper);
        this.filler.alpha = 0.0;
    }

    public override function beforeReflow(): Void {
        super.beforeReflow();
        var filler2: h2d.Bitmap = this.filler;
        var var6: Float = this.uHei * super.get_pixelScale();
        filler2.posChanged = true;
        filler2.scaleY = var6;
    }
}

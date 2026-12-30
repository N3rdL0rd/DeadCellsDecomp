// This file has been completely decompiled.
package ui.we;

import ui.Window;
import ui.Text as Pkg_ui_Text;
import ui.WindowElement;

class Text extends WindowElement {
    public var tf: Pkg_ui_Text;

    public function new(w: Window, str: String, col: Null<Int> = 16777215, big: Null<Bool> = false) {
        super(w);
        this.tf = Assets.makeText(str, col, big, this.contentWrapper);
        this.contentWrapper.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
    }

    public override function beforeReflow(): Void {
        super.beforeReflow();
        this.tf.onResize();
        var tf2: Pkg_ui_Text = this.tf;
        var win2: Window = this.win;
        tf2.maxWidthWanted = Std.int(win2.uMaxWid * win2.get_pixelScale());
        tf2.onResize();
    }
}

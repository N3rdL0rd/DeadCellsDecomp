// This file has been completely decompiled.
package ui.we;

import ui.Window;
import ui.WindowElement;

class Wrapper extends WindowElement {
    public var element: h2d.Flow;

    public function new(w: Window, s: h2d.Flow, center: Bool) {
        super(w);
        this.element = s;
        this.contentWrapper.addChild(this.element);
        if (center) {
            this.contentWrapper.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        }
    }

    public override function beforeReflow(): Void {
        this.onBeforeReflow();
        this.element.reflow();
        super.beforeReflow();
    }

    public dynamic function onBeforeReflow(): Void {
    }
}

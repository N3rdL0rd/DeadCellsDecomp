// This file has been completely decompiled.
package ui;

import ui.Window;

class WindowElement {
    public var win: Window;
    public var root: h2d.Object<Dynamic>;
    public var contentWrapper: h2d.Flow;
    public var bgWrapper: h2d.Object<Dynamic>;
    public var isInteractive: Bool;

    public function new(w: Window) {
        this.win = w;
        this.win.elements.push(this);
        this.win.invalidated = true;
        this.isInteractive = false;
        this.root = new h2d.Object<Dynamic>(this.win.flow);
        this.bgWrapper = new h2d.Object<Dynamic>(this.root);
        this.contentWrapper = new h2d.Flow(this.root);
        this.contentWrapper.set_needReflow(true);
        this.contentWrapper.set_verticalAlign(h2d.FlowAlign.Middle);
        this.contentWrapper.set_horizontalSpacing(5);
    }

    public function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public function onFocus(): Void {
    }

    public function onBlur(): Void {
    }

    public function onActivate(): Void {
    }

    public function beforeReflow(): Void {
    }

    public function reflow(): Void {
        var win2: Window = this.win;
        this.contentWrapper.set_minWidth(this.contentWrapper.set_maxWidth(Std.int(Std.int(win2.uMaxWid * win2.get_pixelScale()))));
        this.contentWrapper.reflow();
    }
}

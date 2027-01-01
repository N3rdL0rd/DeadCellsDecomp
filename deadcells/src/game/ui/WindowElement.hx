// This file has been completely decompiled.
package ui;

import ui.Window;

class WindowElement {
    public var win: Window;
    public var root: h2d.Object;
    public var contentWrapper: h2d.Flow;
    public var bgWrapper: h2d.Object;
    public var isInteractive: Bool;

    public function new(w: Window) {
        this.win = w;
        this.win.elements.push(this);
        this.win.invalidated = true;
        this.isInteractive = false;
        this.root = new h2d.Object(this.win.flow);
        this.bgWrapper = new h2d.Object(this.root);
        this.contentWrapper = new h2d.Flow(this.root);
        this.contentWrapper.needReflow = true;
        this.contentWrapper.verticalAlign = h2d.Flow.FlowAlign.Middle;
        this.contentWrapper.horizontalSpacing = 5;
    }

    public var pixelScale(get, never): Float;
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
        var win: Window = this.win;
        this.contentWrapper.minWidth = this.contentWrapper.maxWidth = Std.int(Std.int(win.uMaxWid * win.pixelScale));
        this.contentWrapper.reflow();
    }
}

// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import ui.ControlLabel;

class Process extends Pkg_libs_Process {
    public static var ALL: Array<Process> = [];

    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public var blurFilter: h2d.filter.Blur;
    public var fControlLabel: h2d.Flow;

    public function new(parent: Pkg_libs_Process) {
        super(parent);
        Process.ALL.push(this);
    }

    public function pixel(n: Float): Int {
        return Std.int(this.get_pixelScale() * n);
    }

    public function unblur(): Void {
        this.root.set_filter(null);
    }

    public function blur(radius: Float = 10.0, gain: Float = 1.0): Void {
        if (this.blurFilter == null) {
            this.blurFilter = new h2d.filter.Blur();
        }
        this.blurFilter.pass.set_quality(1.0);
        this.blurFilter.pass.set_linear(0.5);
        this.blurFilter.pass.set_radius(10.0);
        this.blurFilter.pass.set_gain(gain);
        this.root.set_filter(this.blurFilter);
    }

    public function createControlLabel(btns: Array<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>): Void {
        if (this.fControlLabel != null) {
            this.fControlLabel.removeChildren();
        } else {
            this.fControlLabel = new h2d.Flow(null);
        }
        this.fControlLabel.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var cLbl: ControlLabel;
        var cLbls: Array<{ var cLbl: ControlLabel; var cond: (Void -> Bool); }> = ([] : Array<{ var cLbl: ControlLabel; var cond: (Void -> Bool); }>);
        for (b in btns) {
            cLbl = new ControlLabel(b.acts, b.label, null, null, null, null);
            this.fControlLabel.addChild(cLbl);
            cLbls.push({ cLbl: cLbl, cond: b.cond });
            if (b.onAdd != null) {
                b.onAdd(cLbl);
            }
        }
        this.fControlLabel.onBeforeReflow = () -> {
        var n: Int = 0;
        while (true) {
            var length: Int = cLbls.length;
            if (n >= length) {
                break;
            }
            var c: { var cLbl: ControlLabel; var cond: (Void -> Bool); } = cLbls[n];
            n++;
            c.cLbl.set_visible(c.cond == null || c.cond());
            c.cLbl.reflow();
        }
        var fControlLabel: h2d.Flow = this.fControlLabel;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_spacingButtons") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_spacingButtons";
        }
        fControlLabel.set_horizontalSpacing(Std.int(this.get_pixelScale() * cast(v02, Float)));
        return;
    };
        this.fControlLabel.onAfterReflow = function() {
        var customStageHeight: Int;
        var arg0FControlLabel: h2d.Flow = this.fControlLabel;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x: Float = Std.int(customStageWidth * 0.95) - this.fControlLabel.get_outerWidth() - Std.int(this.get_pixelScale() * 5.0);
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            customStageHeight = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight = hxd.Window.getInstance().get_height();
        }
        var value: Float = customStageHeight * 0.95;
        var n2: Int = Std.int(value) - this.fControlLabel.get_outerHeight();
        var n3: Int = Std.int(this.get_pixelScale() * 5.0);
        arg0FControlLabel.x = x;
        arg0FControlLabel.y = n2 - n3;
    };
        this.fControlLabel.reflow();
        this.root.addChildAt(this.fControlLabel, 1);
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.fControlLabel != null) {
            this.fControlLabel.reflow();
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        Process.ALL.remove(this);
    }
}

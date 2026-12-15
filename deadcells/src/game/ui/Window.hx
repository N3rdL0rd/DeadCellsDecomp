// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.Process;
import ui.UIBox;
import ui.Window.Wrapper as Pkg_ui_Window_Wrapper;
import ui.WindowElement;
import ui.we.IconText;
import ui.we.Spacer;
import ui.we.SpacerLine;
import ui.we.Text as Pkg_ui_we_Text;
import ui.we.Wrapper as Pkg_ui_we_Wrapper;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class Wrapper extends h2d.Layers {
    public function new(p: h2d.Object<Dynamic>) {
        super(p);
    }

    public override function calcAbsPos(): Void {
        this.matA = this.scaleX;
        this.matB = 0.0;
        this.matC = 0.0;
        this.matD = this.scaleY;
        if (this.parent == null) {
            this.absX = this.x;
            this.absY = this.y;
        } else {
            var var17: Float = this.x * this.parent.matA + this.y * this.parent.matC;
            var parentAbsX: Float = this.parent.absX;
            this.absX = var17 + parentAbsX;
            var var29: Float = this.x * this.parent.matB + this.y * this.parent.matD;
            var parentAbsY: Float = this.parent.absY;
            this.absY = var29 + parentAbsY;
        }
    }
}

class Window extends Process {
    public static var ALL: Array<Window> = [];

    public var elements: Array<WindowElement>;
    public var uMaxWid: Float;
    public var uSpacing: Int;
    public var win: Pkg_ui_Window_Wrapper;
    public var bg: h2d.Object<Dynamic>;
    public var bgColor: Null<Int>;
    public var flow: h2d.Flow;
    public var invalidated: Bool;
    public var disableBG: Bool;

    public function new(p: Pkg_libs_Process, overlay: Null<Bool>) {
        if (overlay == null) {
            true;
        }
        this.uSpacing = 5;
        super(p);
        this.speedMod = 1.0 / Boot.ME.debugSlowMo;
        this.disableBG = false;
        this.invalidated = true;
        this.set_uMaxWid(130.0);
        this.elements = ([] : Array<WindowElement>);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        this.root.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        this.win = new Pkg_ui_Window_Wrapper(this.root);
        this.flow = new h2d.Flow(this.win);
        this.flow.set_isVertical(true);
        this.flow.set_horizontalAlign(h2d.FlowAlign.Middle);
        Window.ALL.push(this);
    }

    public function set_uMaxWid(v: Float): Float {
        this.uMaxWid = v;
        if (this.flow != null) {
            this.render();
        }
        return this.uMaxWid;
    }

    public function text(str: String, col: Null<Int>, big: Null<Bool> = false): Pkg_ui_we_Text {
        return new Pkg_ui_we_Text(this, str, col, big);
    }

    public function iconText(tile: h2d.Tile, str: String, col: Null<Int>, big: Null<Bool> = false): IconText {
        return new IconText(this, tile, str, col, big);
    }

    public function control(id: Int, label: String, color: Null<Int> = 16777215, longPress: Null<Bool> = false): Pkg_ui_we_Wrapper {
        var e: ControlLabel = new ControlLabel([id], label, longPress, null, false, null);
        e.tfLabel.set_textColor(cast(color, Int));
        return new Pkg_ui_we_Wrapper(this, e, true);
    }

    public function activate(label: String, col: Null<Int>, long: Null<Bool> = false): Pkg_ui_we_Wrapper {
        return this.control(6, label, col, long);
    }

    public function takeAndSell(lblTake: String, lblSell: String): WindowElement {
        if (this.elements.length > 0) {
            this.spacer();
        }
        var clTake: ControlLabel = new ControlLabel([6], lblTake, false, null, false, null);
        var clSell: ControlLabel = new ControlLabel([6], lblSell, true, null, false, null);
        var flow: h2d.Flow = new h2d.Flow(null);
        flow.set_isVertical(true);
        flow.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow.set_horizontalAlign(h2d.FlowAlign.Middle);
        flow.onBeforeReflow = () -> {
        clTake.reflow();
        clSell.reflow();
        var v02: Null<Float> = (cast Data.gui.byId.get("co_spacingButtons") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_spacingButtons";
        }
        var var15: Int = Std.int(this.get_pixelScale() * cast(v02, Float));
        flow.set_horizontalSpacing(var15);
        return;
    };
        flow.addChild(clTake);
        flow.addChild(clSell);
        return new Pkg_ui_we_Wrapper(this, flow, true);
    }

    public function title(str: String): Void {
        new Pkg_ui_we_Text(this, str, null, true);
        this.spacerLine(null);
    }

    public function spacer(): Void {
        new Spacer(this, null);
    }

    public function spacerLine(lineColor: Null<Int> = 16777215): Void {
        new SpacerLine(this, cast(lineColor, Int), cast 5);
    }

    public function clear(): Void {
        this.flow.removeChildren();
        this.win.removeChildren();
        this.win.addChild(this.flow);
    }

    public function close(): Void {
        var var9: Bool;
        var var61: CdInst;
        var var75: Int;
        var var81: Int;
        var var31: (Void -> Float);
        var var33: ((Float) -> Void);
        var cd2: Cooldown = this.cd;
        var var39: Float = 99999.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(750780416)) {
            var9 = true;
        } else {
            var var42: Float = Math.ffloor(var39 * 1000.0) / 1000.0;
            var var13: CdInst = cd2._getCdObject(750780416);
            if (var13 == null || !(var42 < var13.frames) || !false) {
                if (var42 <= 0.0) {
                    if (var13 != null) {
                        cd2.cdList.remove(var13);
                        var13.frames = 0.0;
                        var13.cb = null;
                        cd2.fastCheck.remove(var13.k);
                    }
                } else {
                    cd2.fastCheck.set(750780416, true);
                    if (var13 != null) {
                        var13.frames = var42;
                    } else {
                        cd2.cdList.push(new CdInst(750780416, var42));
                    }
                }
                var zzCb0: (Void -> Dynamic) = null;
                if (zzCb0 != null) {
                    if (var42 <= 0.0) {
                        (zzCb0 : () -> Dynamic)();
                    } else {
                        var61 = cd2._getCdObject(750780416);
                        if (var61 == null) {
                            throw 'cannot bind onComplete(${750780416}): cooldown ${750780416} isn\'t running';
                        }
                        var61.cb = null;
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var75 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var75 = hxd.Window.getInstance().get_width();
            }
            var var76: Float = var75;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var81 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var81 = hxd.Window.getInstance().get_height();
            }
            new h2d.Interactive(var76, var81, this.win, null);
            var tw2: Tweenie = this.tw;
            var var30: (Void -> Dynamic) = () -> this.root.alpha;
            if (var30 == null) {
                var31 = null;
            } else {
                var31 = () -> cast(var30(), Float);
            }
            var var32: ((Dynamic) -> Void) = (_setV) -> this.root.alpha = cast(_setV, Float);
            var33 = var32;
            var _tween: Tween = Tweenie.inlineL357(tw2, var31, var33, null, 0.0, cast 300);
            _tween.end(this.destroy);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.clear();
        Window.ALL.remove(this);
    }

    public override function onResize(): Void {
        super.onResize();
        this.render();
    }

    public function render(): Void {
        this.flow.set_maxWidth(Std.int(Std.int(this.uMaxWid * this.get_pixelScale())));
        this.flow.set_verticalSpacing(Std.int(this.uSpacing * this.get_pixelScale()));
        this.flow.set_padding(Std.int(this.uSpacing * this.get_pixelScale()));
        for (e in this.elements) {
            e.beforeReflow();
            e.reflow();
        }
        this.flow.reflow();
        var b: h2d.col.Bounds = this.flow.getSize(null);
        if (this.bg != null) {
            var bg2: h2d.Object<Dynamic> = this.bg;
            if (bg2 != null && bg2.parent != null) {
                bg2.parent.removeChild(bg2);
            }
            this.bg.removeChildren();
        }
        if (!this.disableBG) {
            this.bg = UIBox.drawBoxInfo(Std.int(b.xMax - b.xMin), Std.int(b.yMax - b.yMin), 0, 0, null, null, true);
            this.win.addChild(this.bg);
            this.win.under(this.bg);
        }
    }

    public override function update(): Void {
        super.update();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.invalidated) {
            this.invalidated = false;
            this.onResize();
        }
    }
}

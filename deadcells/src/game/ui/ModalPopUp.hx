// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import libs.Cooldown.CdInst;

class ModalPopUp extends Process {
    public static var ME: ModalPopUp;

    public var bgColor: Int;
    public var closing: Bool;
    public var controller: tool.Controller.ControllerAccess;
    public var fb: FlowBox;
    public var texts: Array<Text>;
    public var icons: Array<h2d.Bitmap>;
    public var flowControl: h2d.Flow;
    public var controlIcon: ControlLabel;

    public function new(pause: Bool = true, bgCol: Null<Int> = 2237002) {
        this.closing = false;
        super(Main.ME);
        ModalPopUp.ME = this;
        this.controller = Boot.ME.controller.createAccess("modal", true);
        var cd2: Cooldown = this.cd;
        cd2._setCd(33554432, 0.15 * this.cd.baseFps, false, null);
        if (pr.Game.ME != null) {
            if (pause) {
                pr.Game.ME.modalPause();
            }
            pr.Game.ME.hud.hide(null);
        }
        this.bgColor = cast(bgCol, Int);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        this.texts = ([] : Array<Text>);
        this.icons = ([] : Array<h2d.Bitmap>);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(this.root, cast 16, cast 20);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.fb.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.flowControl = new h2d.Flow(null);
        this.flowControl.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.controlIcon = new ControlLabel([14], GetText.inlineL113(Lang.t, "Continuer", null), null, null, null, null);
        this.flowControl.addChild(this.controlIcon);
        this.flowControl.onBeforeReflow = function() {
        this.controlIcon.reflow();
        this.flowControl.set_horizontalSpacing(Std.int(this.get_pixelScale() * 4.0));
    };
        this.flowControl.onAfterReflow = function() {
        var arg0FlowControl: h2d.Flow = this.flowControl;
        var x: Float = this.fb.x + (this.fb.get_outerWidth() - this.flowControl.get_outerWidth() >> 1);
        var arg0Fb: FlowBox = this.fb;
        var box: UIBox = arg0Fb.box;
        var value: Float = box.padV * box.get_pixelScale();
        var value2: Float = arg0Fb.y - Std.int(value);
        var fbBox: UIBox = this.fb.box;
        var y: Float = value2 + (fbBox.hei + Std.int(fbBox.padV * fbBox.get_pixelScale()) * 2) - this.flowControl.get_outerHeight() - Std.int(this.get_pixelScale() * 4.0);
        arg0FlowControl.x = x;
        arg0FlowControl.y = y;
    };
        this.root.addChildAt(this.flowControl, 2);
        this.onResize();
        this.root.set_visible(false);
    }

    public function text(str: String, col: Null<Int> = 16777215, big: Bool = false): Void {
        var tf: Text = new Text(this.fb, big, null);
        tf.set_textColor(cast(col, Int));
        tf.set_text(str);
        this.texts.push(tf);
        this.onResize();
    }

    public function icon(t: h2d.Tile): Void {
        var bmp: h2d.Bitmap = new h2d.Bitmap(t, this.fb);
        this.icons.push(bmp);
        this.onResize();
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (ModalPopUp.ME == this) {
            ModalPopUp.ME = null;
        }
        this.controller.dispose();
    }

    public function close(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.root.y; }, function(_setV: Dynamic) {
        var arg0Root: h2d.Layers = this.root;
        arg0Root.y = cast(_setV, Float);
    }, null, this.root.y + 50.0, TType.TEaseIn, 300.0);
        var tw3: Tweenie = this.tw;

        _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.root.alpha; }, function(_setV: Dynamic): Void { this.root.alpha = cast(_setV, Float); }, null, 0.0, 300.0);
        _tween.end(function() {
        this.onClose();
        this.destroyed = true;
    });
        if (ModalPopUp.ME == this) {
            ModalPopUp.ME = null;
        }
        if (pr.Game.ME != null) {
            pr.Game.ME.resume();
            if (!pr.Game.ME.hasCinematic()) {
                pr.Game.ME.hud.show(null);
            }
        }
    }

    public override function onResize(): Void {
        super.onResize();
        this.flowControl.reflow();
        for (t in this.texts) {
            t.onResize();
        }
        for (i in this.icons) {
            var pixelScale: Float;
            pixelScale = this.get_pixelScale();
            i.scaleX = pixelScale;
            i.scaleY = pixelScale;
        }
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
        var fb2: FlowBox = this.fb;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        fb2.set_maxWidth(Std.int(customStageWidth * 0.5));
        var fb3: FlowBox = this.fb;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fb3.set_minHeight(Std.int(customStageHeight * 0.4));
        this.fb.reflow();
        var fb4: FlowBox = this.fb;
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value: Float = customStageWidth2 - this.fb.get_outerWidth();
        var x: Int = Std.int(value) >> 1;
        fb4.x = x;
        var fb5: FlowBox = this.fb;
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value2: Float = customStageHeight2 - this.fb.get_outerHeight();
        var y: Int = Std.int(value2) >> 1;
        fb5.y = y;
        this.flowControl.reflow();
    }

    public override function update(): Void {
        super.update();
        if (this.closing) {
            return;
        }
        if (!this.root.visible) {
            this.root.set_visible(true);
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.root.y; }, function(_setV: Dynamic): Void {
                var arg0Root: h2d.Layers = this.root;
                arg0Root.y = cast(_setV, Float);
            }, (((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) : Int) : Float), this.root.y, TType.TElasticEnd, 200.0);
        }
        if (!this.cd.fastCheck.exists(33554432) && (this.controller.isPressed(14) || this.controller.isPressed(16))) {
            this.close();
        }
    }

    public dynamic function onClose(): Void {
    }
}

// This file has been completely decompiled.
package ui;

import ui.Saying;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Process;
import ui.Text;
import ui.UIBox;

class Answering extends Process {
    public static var CURRENT: Answering;

    public var question: Saying;
    public var flow: h2d.Flow;
    public var lBox: AnswerBox;
    public var rBox: AnswerBox;
    public var sel: AnswerBox;

    public function new(question: Saying, strYes: String, strNo: String, onYes: (Void -> Void), onNo: (Void -> Void)) {
        if (Answering.CURRENT != null) {
            throw "cannot create multiple answers at the same time";
        }
        super(pr.Game.ME);
        Answering.CURRENT = this;
        this.question = question;
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_CTX_UI);
        this.flow = new h2d.Flow(this.root);
        this.lBox = new AnswerBox(this, strYes, onYes);
        this.rBox = new AnswerBox(this, strNo, onNo);
        this.onResize();
    }

    public override function onResize(): Void {
        super.onResize();
        var pixelScale: Float = Main.ME.pixelScale;
        this.flow.set_horizontalSpacing(8 * Std.int((pixelScale > 0.0 ? pixelScale + 0.5 : (pixelScale < 0.0 ? pixelScale - 0.5 : 0.0))));
        this.flow.reflow();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var root: h2d.Layers = this.root;
        var rootX: Float = this.question.root.x;
        var bounds: h2d.col.Bounds = this.question.root.getBounds(null, null);
        var x: Float = rootX + Std.int(bounds.xMax - bounds.xMin) - Std.int(this.flow.get_outerWidth() * 0.66);
        var rootY: Float = this.question.root.y;
        var bounds2: h2d.col.Bounds = this.question.root.getBounds(null, null);
        var y: Float = rootY + Std.int(bounds2.yMax - bounds2.yMin);
        root.x = x;
        root.y = y;
    }

    public function selectYes(): Void {
        this.lBox.select();
        this.rBox.unselect();
        this.sel = this.lBox;
        var _tween: Tween = this.tw.create_((cast (() -> cast this.flow.getProperties(this.rBox.root).offsetY) : (Void -> Dynamic)), (cast ((function(_setV: Dynamic): Void { this.flow.getProperties(this.rBox.root).offsetY = cast(_setV, Int); }) : (Dynamic -> Void)) : (Float -> Void)), null, 0.0, null, 200.0);
        _tween = this.tw.create_((cast (() -> cast this.flow.getProperties(this.lBox.root).offsetY) : (Void -> Dynamic)), (cast ((function(_setV: Dynamic): Void { this.flow.getProperties(this.lBox.root).offsetY = cast(_setV, Int); }) : (Dynamic -> Void)) : (Float -> Void)), null, -Std.int(3.0 * this.get_pixelScale()), null, 200.0);
    }

    public function selectNo(): Void {
        this.rBox.select();
        this.lBox.unselect();
        this.sel = this.rBox;
        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.flow.getProperties(this.lBox.root).offsetY; }, function(_setV: Dynamic): Void { this.flow.getProperties(this.lBox.root).offsetY = cast(_setV, Int); }, null, 0.0, null, 200.0);
        _tween = this.tw.create_(function(): Dynamic { return this.flow.getProperties(this.rBox.root).offsetY; }, function(_setV: Dynamic): Void { this.flow.getProperties(this.rBox.root).offsetY = cast(_setV, Int); }, null, -Std.int(3.0 * this.get_pixelScale()), null, 200.0);
    }

    public function hasSelection(): Bool {
        return this.sel != null;
    }

    public function validate(): Bool {
        if (this.sel == null) {
            return false;
        }
        this.sel.callback();
        this.destroyed = true;
        return true;
    }

    public override function onDispose(): Void {
        super.onDispose();
        Answering.CURRENT = null;
        this.question = null;
    }
}

class AnswerBox extends Process {
    public var callback: (Void -> Void);
    public var tf: Text;
    public var box: h2d.Object;
    public var offColor: Int;
    public var selColor: Int;
    public var bgColor: Int;
    public var padH: Int;
    public var padV: Int;
    public var arrow: HSprite;

    public function new(parent: Answering, str: String, cb: (Void -> Void)) {
        this.padV = 10;
        this.padH = 16;
        super(parent);
        super.createRoot(parent.flow);
        this.offColor = Color.capInt(2237002, 1.0, 0.32);
        this.selColor = Color.capInt(3622255, 1.0, 0.65);
        this.bgColor = this.offColor;
        this.callback = cb;
        this.tf = new Text(null, null, null);
        this.tf.set_text(str);
        this.root.addChildAt(this.tf, 1);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var parent: h2d.Object = null;
        var smooth: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "uiArrow", n);
        if (parent != null) {
            parent.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (smooth != null) {
            hSprite.smooth = smooth;
        }
        this.arrow = hSprite;
        this.arrow.set_visible(false);
        this.root.addChildAt(this.arrow, 2);
        this.onResize();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var arrow: HSprite = this.arrow;
        var value: Float = Math.cos(this.ftime * 0.2);
        arrow.x = value * 3.0;
    }

    public override function onResize(): Void {
        super.onResize();
        this.tf.onResize();
        this.refreshBg();
        var tf4: Text = this.tf;
        var bounds: h2d.col.Bounds = this.box.getBounds(null, null);
        var value: Float = bounds.xMax - bounds.xMin;
        var tf2: Text = this.tf;
        var x: Float = Std.int(value - Std.int(tf2.get_textWidth() * tf2.scaleX)) * 0.5;
        var bounds2: h2d.col.Bounds = this.box.getBounds(null, null);
        var value2: Float = bounds2.yMax - bounds2.yMin;
        var tf3: Text = this.tf;
        var y: Float = Std.int(value2 - Std.int(tf3.get_textHeight() * tf3.scaleY)) * 0.5;
        tf4.x = x;
        tf4.y = y;
        var arrow2: HSprite = this.arrow;
        var pixelScale: Float = this.get_pixelScale();
        arrow2.scaleX = pixelScale;
        arrow2.scaleY = pixelScale;
        var arrow3: HSprite = this.arrow;
        var tfY: Float = this.tf.y;
        var tf5: Text = this.tf;
        var y2: Float = tfY + Std.int(tf5.get_textHeight() * tf5.scaleY) * 0.5;
        arrow3.y = y2;
    }

    public function refreshBg(): Void {
        if (this.box != null) {
            var box: h2d.Object = this.box;
            if (box != null && box.parent != null) {
                box.parent.removeChild(box);
            }
        }
        var tf2: Text = this.tf;
        var n: Int = Std.int(tf2.get_textWidth() * tf2.scaleX);
        var tf3: Text = this.tf;
        var n2: Int = Std.int(tf3.get_textHeight() * tf3.scaleY);
        this.box = UIBox.drawBoxDialog(n, n2, this.padH, this.padV, this.bgColor);
        this.root.addChildAt(this.box, 0);
    }

    public function select(): Void {
        this.arrow.set_visible(true);
        this.bgColor = this.selColor;
        this.refreshBg();
    }

    public function unselect(): Void {
        this.arrow.set_visible(false);
        this.bgColor = this.offColor;
        this.refreshBg();
    }
}

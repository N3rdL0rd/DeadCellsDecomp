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
        var pixelScale2: Float = Main.ME.pixelScale;
        this.flow.set_horizontalSpacing(8 * Std.int((pixelScale2 > 0.0 ? pixelScale2 + 0.5 : (pixelScale2 < 0.0 ? pixelScale2 - 0.5 : 0.0))));
        this.flow.reflow();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var root2: h2d.Layers = this.root;
        var rootX: Float = this.question.root.x;
        var bounds: h2d.col.Bounds = this.question.root.getBounds(null, null);
        var var29: Float = rootX + Std.int(bounds.xMax - bounds.xMin) - Std.int(this.flow.get_outerWidth() * 0.66);
        var rootY: Float = this.question.root.y;
        var bounds2: h2d.col.Bounds = this.question.root.getBounds(null, null);
        var var39: Float = rootY + Std.int(bounds2.yMax - bounds2.yMin);
        root2.posChanged = true;
        root2.x = var29;
        root2.posChanged = true;
        root2.y = var39;
    }

    public function selectYes(): Void {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var var26: (Void -> Float);
        var var28: ((Float) -> Void);
        this.lBox.select();
        this.rBox.unselect();
        this.sel = this.lBox;
        var tw2: Tweenie = this.tw;
        var var5: (Void -> Dynamic) = () -> this.flow.getProperties(this.rBox.root).offsetY;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (_setV) -> this.flow.getProperties(this.rBox.root).offsetY = cast(_setV, Int);
        var8 = var7;
        var _tween: Tween = Tweenie.inlineL357(tw2, var6, var8, null, 0.0, 200.0);
        var tw3: Tweenie = this.tw;
        var var24: Float = 3.0 * this.get_pixelScale();
        var var25: (Void -> Dynamic) = () -> this.flow.getProperties(this.lBox.root).offsetY;
        if (var25 == null) {
            var26 = null;
        } else {
            var26 = () -> cast(var25(), Float);
        }
        var var27: ((Dynamic) -> Void) = (_setV) -> this.flow.getProperties(this.lBox.root).offsetY = cast(_setV, Int);
        var28 = var27;
        _tween = Tweenie.inlineL357(tw3, var26, var28, null, -Std.int(var24), 200.0);
    }

    public function selectNo(): Void {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var var26: (Void -> Float);
        var var28: ((Float) -> Void);
        this.rBox.select();
        this.lBox.unselect();
        this.sel = this.rBox;
        var tw2: Tweenie = this.tw;
        var var5: (Void -> Dynamic) = () -> this.flow.getProperties(this.lBox.root).offsetY;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (_setV) -> this.flow.getProperties(this.lBox.root).offsetY = cast(_setV, Int);
        var8 = var7;
        var _tween: Tween = Tweenie.inlineL357(tw2, var6, var8, null, 0.0, 200.0);
        var tw3: Tweenie = this.tw;
        var var24: Float = 3.0 * this.get_pixelScale();
        var var25: (Void -> Dynamic) = () -> this.flow.getProperties(this.rBox.root).offsetY;
        if (var25 == null) {
            var26 = null;
        } else {
            var26 = () -> cast(var25(), Float);
        }
        var var27: ((Dynamic) -> Void) = (_setV) -> this.flow.getProperties(this.rBox.root).offsetY = cast(_setV, Int);
        var28 = var27;
        _tween = Tweenie.inlineL357(tw3, var26, var28, null, -Std.int(var24), 200.0);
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
    public var box: h2d.Object<Dynamic>;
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
        this.tf = new Text(null, null, null, null, null, null);
        this.tf.set_text(str);
        this.root.addChildAt(this.tf, 1);
        var var18: Null<Int> = 0;
        var var19: Null<Float> = 0.5;
        var var20: Null<Float> = 0.5;
        if (var20 == null) {
            var20 = 0.0;
        }
        if (var19 == null) {
            var19 = 0.0;
        }
        if (var18 == null) {
            var18 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "uiArrow", var18, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var19, Float);
        pivot2.centerFactorY = cast(var20, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.arrow = hSprite;
        this.arrow.set_visible(false);
        this.root.addChildAt(this.arrow, 2);
        this.onResize();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var arrow2: HSprite = this.arrow;
        var var7: Float = Math.cos(this.ftime * 0.2);
        arrow2.posChanged = true;
        arrow2.x = var7 * 3.0;
    }

    public override function onResize(): Void {
        super.onResize();
        this.tf.onResize();
        this.refreshBg();
        var tf4: Text = this.tf;
        var bounds: h2d.col.Bounds = this.box.getBounds(null, null);
        var var24: Float = bounds.xMax - bounds.xMin;
        var tf2: Text = this.tf;
        var var31: Float = Std.int(var24 - Std.int(tf2.get_textWidth() * tf2.scaleX)) * 0.5;
        var bounds2: h2d.col.Bounds = this.box.getBounds(null, null);
        var var36: Float = bounds2.yMax - bounds2.yMin;
        var tf3: Text = this.tf;
        var var44: Float = Std.int(var36 - Std.int(tf3.get_textHeight() * tf3.scaleY)) * 0.5;
        tf4.posChanged = true;
        tf4.x = var31;
        tf4.posChanged = true;
        tf4.y = var44;
        var arrow2: HSprite = this.arrow;
        var pixelScale: Float = this.get_pixelScale();
        arrow2.posChanged = true;
        arrow2.scaleX = pixelScale;
        arrow2.posChanged = true;
        arrow2.scaleY = pixelScale;
        var arrow3: HSprite = this.arrow;
        var tfY: Float = this.tf.y;
        var tf5: Text = this.tf;
        var var61: Float = tfY + Std.int(tf5.get_textHeight() * tf5.scaleY) * 0.5;
        arrow3.posChanged = true;
        arrow3.y = var61;
    }

    public function refreshBg(): Void {
        if (this.box != null) {
            var box2: h2d.Object<Dynamic> = this.box;
            if (box2 != null && box2.parent != null) {
                box2.parent.removeChild(box2);
            }
        }
        var tf2: Text = this.tf;
        var var21: Int = Std.int(tf2.get_textWidth() * tf2.scaleX);
        var tf3: Text = this.tf;
        var var9: Int = Std.int(tf3.get_textHeight() * tf3.scaleY);
        this.box = UIBox.drawBoxDialog(var21, var9, this.padH, this.padV, this.bgColor);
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

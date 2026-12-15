// This file has been completely decompiled.
package ui;

import ui.ControlIcon;
import ui.ControlLabel;
import ui.Process;
import ui.Text;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class LightTip extends Process {
    public static var ALL: Array<LightTip> = [];

    public var f: h2d.Flow;
    public var bmp: h2d.Bitmap;
    public var control: ControlIcon;
    public var controlLabels: Array<ControlLabel>;
    public var texts: Array<Text>;
    public var uWidText: Null<Int>;
    public var e: Entity;
    public var level: pr.Level;
    public var pos: Direction;
    public var offY: Float;
    public var distance: Float;
    public var visible: Bool;
    public var isPermanent: Bool;

    public function new(e: Entity, pos: Direction) {
        this.distance = 0.0;
        super(e._level);
        this.level = e._level;
        this.level.uiProcesses.push(this);
        this.e = e;
        this.pos = pos;
        this.offY = 0.0;
        this.controlLabels = ([] : Array<ControlLabel>);
        this.texts = ([] : Array<Text>);
        super.createRootInLayers(this.level.root, Const.ROOT_DP_CTX_UI);
        this.f = new h2d.Flow(this.root);
        this.f.set_isVertical(true);
        this.f.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.show();
        this.uWidText = null;
        this.onResize();
        this.f.alpha = 0.0;
        this.isPermanent = false;
        LightTip.ALL.push(this);
        this.onResize();
        if (this.level.isBlur) {
            super.blur();
        }
    }

    public function clear(): Void {
        this.f.removeChildren();
        if (this.bmp != null) {
            this.bmp = null;
        }
        if (this.control != null) {
            this.control = null;
        }
        for (cl in this.controlLabels) {
            if (cl != null && cl.parent != null) {
                cl.parent.removeChild(cl);
            }
        }
        this.controlLabels = ([] : Array<ControlLabel>);
        for (t in this.texts) {
            if (t != null && t.parent != null) {
                t.parent.removeChild(t);
            }
        }
        this.texts = ([] : Array<Text>);
    }

    public function show(): Void {
        this.f.alpha = (this.isPermanent ? 1.0 : 0.0);
        this.visible = true;
    }

    public function setDelayS(t: Float): Void {
        var var40: CdInst;
        var cd2: Cooldown = this.cd;
        var var24: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
        var var9: CdInst = cd2._getCdObject(8388608);
        if (var9 == null || !(var24 < var9.frames) || !false) {
            if (var24 <= 0.0) {
                if (var9 != null) {
                    cd2.cdList.remove(var9);
                    var9.frames = 0.0;
                    var9.cb = null;
                    cd2.fastCheck.remove(var9.k);
                }
            } else {
                cd2.fastCheck.set(8388608, true);
                if (var9 != null) {
                    var9.frames = var24;
                } else {
                    cd2.cdList.push(new CdInst(8388608, var24));
                }
            }
            var zzCb0: (Void -> Dynamic) = null;
            if (zzCb0 != null) {
                if (var24 <= 0.0) {
                    (zzCb0 : () -> Dynamic)();
                } else {
                    var40 = cd2._getCdObject(8388608);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }

    public function hide(): Void {
        if (this.destroyed) {
            return;
        }
        this.visible = false;
        var cd2: Cooldown = this.cd;
        for (var10 in cd2.cdList) {
            if (var10.k == 8388608) {
                cd2.cdList.remove(var10);
                var10.frames = 0.0;
                var10.cb = null;
                cd2.fastCheck.remove(var10.k);
                break;
            }
        }
    }

    public function addControl(act: Int): h2d.Object<Dynamic> {
        this.control = ControlIcon.action(act, cast 0, cast 0, this.f);
        return this.control;
    }

    public function addControlLabel(act: Array<Int>, str: String, longPress: Null<Bool> = false): Void {
        var cl: ControlLabel = new ControlLabel(act, str, longPress, null, null, null);
        this.controlLabels.push(cl);
        this.f.addChild(cl);
    }

    public function addActivate(str: String, longPress: Null<Bool> = false, c: Null<Int>): Void {
        if (c == null) {
            16777215;
        }
        var cl: ControlLabel = new ControlLabel([6], str, longPress, null, null, null);
        this.controlLabels.push(cl);
        this.f.addChild(cl);
    }

    public function addText(str: String, c: Null<Int> = 16777215): Text {
        var text: Text = new Text(this.f, true, null);
        text.set_text(Std.string(str));
        text.set_textColor(cast(c, Int));
        this.texts.push(text);
        return text;
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.f.removeChildren();
        this.f = null;
        this.e = null;
        this.pos = null;
        LightTip.ALL.remove(this);
        this.level.uiProcesses.remove(this);
    }

    public override function onResize(): Void {
        var uWidText2: Float;
        super.onResize();
        if (this.bmp != null) {
            var bmp2: h2d.Bitmap = this.bmp;
            var pixelScale: Float = this.get_pixelScale();
            bmp2.posChanged = true;
            bmp2.scaleX = pixelScale;
            bmp2.posChanged = true;
            bmp2.scaleY = pixelScale;
        }
        if (this.control != null) {
            this.control.onResize();
        }
        for (cl in this.controlLabels) {
            cl.reflow();
        }
        for (t in this.texts) {
            t.onResize();
            if (this.uWidText != null) {
                uWidText2 = cast(this.uWidText, Int);
                t.maxWidthWanted = Std.int(this.get_pixelScale() * uWidText2);
                t.onResize();
            }
        }
        this.f.set_verticalSpacing(this.f.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0)));
        this.f.set_needReflow(true);
    }

    public override function update(): Void {
        super.update();
        if (this.e.destroyed) {
            this.destroyed = true;
        }
    }

    public override function postUpdate(): Void {
        var f4: h2d.Flow;
        var alpha2: Float;
        var var72: Float;
        var f5: h2d.Flow;
        var alpha3: Float;
        var var86: Float;
        super.postUpdate();
        var s: Float = Main.ME.pixelScale;
        this.root.set_visible(this.visible && this.e.isOnScreen && (this.isPermanent || !ui.Console.ME.flags.exists(ui.Console.HIDE_UI)));
        var f2: h2d.Flow = this.f;
        var var29: Int = Std.int(-this.f.get_innerWidth() * 0.5);
        f2.posChanged = true;
        f2.x = var29;
        var f3: h2d.Flow = this.f;
        var offY2: Int = Std.int(this.offY);
        f3.posChanged = true;
        f3.y = offY2;
        var root2: h2d.Layers = this.root;
        var globalUiX: Float = this.e.get_globalUiX();
        root2.posChanged = true;
        root2.x = globalUiX;
        var root3: h2d.Layers = this.root;
        var globalUiY: Float = this.e.get_globalUiY();
        root3.posChanged = true;
        root3.y = globalUiY;
        var var45: Int = Type.enumIndex(this.pos);
        switch (var45) {
            case 0:
                var root4: h2d.Layers = this.root;
                root4.posChanged = true;
                root4.y -= 77.0 * s + this.distance;
            case 1:
                var root5: h2d.Layers = this.root;
                root5.posChanged = true;
                root5.y += 8.0 * s + this.distance;
        }
        if (!this.isPermanent) {
            if (this.visible && !this.cd.fastCheck.exists(8388608)) {
                f4 = this.f;
                alpha2 = f4.alpha;
                var72 = (1.0 - this.f.alpha) * 0.1;
                f4.alpha = alpha2 + var72;
                this.offY *= Math.pow(0.8, this.tmod);
            } else {
                f5 = this.f;
                alpha3 = f5.alpha;
                var86 = (0.0 - this.f.alpha) * 0.1;
                f5.alpha = alpha3 + var86;
                if (this.f.alpha <= 0.03) {
                    this.root.set_visible(false);
                }
            }
        }
    }
}

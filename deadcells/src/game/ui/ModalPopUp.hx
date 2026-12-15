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
        var var76: CdInst;
        this.closing = false;
        super(Main.ME);
        ModalPopUp.ME = this;
        this.controller = Boot.ME.controller.createAccess("modal", true);
        var cd2: Cooldown = this.cd;
        var var59: Float = Math.ffloor(0.15 * this.cd.baseFps * 1000.0) / 1000.0;
        var var22: CdInst = cd2._getCdObject(33554432);
        if (var22 == null || !(var59 < var22.frames) || !false) {
            if (var59 <= 0.0) {
                if (var22 != null) {
                    cd2.cdList.remove(var22);
                    var22.frames = 0.0;
                    var22.cb = null;
                    cd2.fastCheck.remove(var22.k);
                }
            } else {
                cd2.fastCheck.set(33554432, true);
                if (var22 != null) {
                    var22.frames = var59;
                } else {
                    cd2.cdList.push(new CdInst(33554432, var59));
                }
            }
            var zzCb0: (Void -> Dynamic) = null;
            if (zzCb0 != null) {
                if (var59 <= 0.0) {
                    (zzCb0 : () -> Dynamic)();
                } else {
                    var76 = cd2._getCdObject(33554432);
                    if (var76 == null) {
                        throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                    }
                    var76.cb = null;
                }
            }
        }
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
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.fb.set_verticalAlign(h2d.FlowAlign.Middle);
        this.flowControl = new h2d.Flow(null);
        this.flowControl.set_verticalAlign(h2d.FlowAlign.Middle);
        this.controlIcon = new ControlLabel([14], GetText.inlineL113(Lang.t, "Continuer", null), null, null, null, null);
        this.flowControl.addChild(this.controlIcon);
        this.flowControl.onBeforeReflow = function() {
        this.controlIcon.reflow();
        this.flowControl.set_horizontalSpacing(Std.int(this.get_pixelScale() * 4.0));
    };
        this.flowControl.onAfterReflow = function() {
        var arg0FlowControl: h2d.Flow = this.flowControl;
        var var26: Float = this.fb.x + (this.fb.get_outerWidth() - this.flowControl.get_outerWidth() >> 1);
        var arg0Fb: FlowBox = this.fb;
        var box2: UIBox = arg0Fb.box;
        var var30: Float = box2.padV * box2.get_pixelScale();
        var var33: Float = arg0Fb.y - Std.int(var30);
        var fbBox: UIBox = this.fb.box;
        var var50: Float = var33 + fbBox.hei + Std.int(fbBox.padV * fbBox.get_pixelScale()) * 2 - this.flowControl.get_outerHeight() - Std.int(this.get_pixelScale() * 4.0);
        arg0FlowControl.posChanged = true;
        arg0FlowControl.x = var26;
        arg0FlowControl.posChanged = true;
        arg0FlowControl.y = var50;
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
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var var29: (Void -> Float);
        var var31: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.root.y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Root: h2d.Layers = this.root;
        arg0Root.posChanged = true;
        arg0Root.y = cast(_setV, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, this.root.y + 50.0, TType.TEaseIn, 300.0);
        var tw3: Tweenie = this.tw;
        var var28: (Void -> Dynamic) = () -> this.root.alpha;
        if (var28 == null) {
            var29 = null;
        } else {
            var29 = () -> cast(var28(), Float);
        }
        var var30: ((Dynamic) -> Void) = (_setV) -> this.root.alpha = cast(_setV, Float);
        var31 = var30;
        _tween = Tweenie.inlineL357(tw3, var29, var31, null, 0.0, 300.0);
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
        var pixelScale: Float;
        var var41: Int;
        var var50: Int;
        var var62: Int;
        var var76: Int;
        super.onResize();
        this.flowControl.reflow();
        for (t in this.texts) {
            t.onResize();
        }
        for (i in this.icons) {
            pixelScale = this.get_pixelScale();
            i.posChanged = true;
            i.scaleX = pixelScale;
            i.posChanged = true;
            i.scaleY = pixelScale;
        }
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
        var fb2: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var41 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var41 = hxd.Window.getInstance().get_width();
        }
        fb2.set_maxWidth(Std.int(var41 * 0.5));
        var fb3: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var50 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var50 = hxd.Window.getInstance().get_height();
        }
        fb3.set_minHeight(Std.int(var50 * 0.4));
        this.fb.reflow();
        var fb4: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var62 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var62 = hxd.Window.getInstance().get_width();
        }
        var var66: Float = var62 - this.fb.get_outerWidth();
        var var69: Int = Std.int(var66) >> 1;
        fb4.posChanged = true;
        fb4.x = var69;
        var fb5: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var76 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var76 = hxd.Window.getInstance().get_height();
        }
        var var81: Float = var76 - this.fb.get_outerHeight();
        var var84: Int = Std.int(var81) >> 1;
        fb5.posChanged = true;
        fb5.y = var84;
        this.flowControl.reflow();
    }

    public override function update(): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var var43: Int;
        var parent2: tool.Controller;
        var var81: Int;
        var var89: Bool;
        var var93: Int;
        var var33: Bool;
        var var105: Int;
        var var35: Bool;
        var var115: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var159: Int;
        var var169: Bool;
        var var173: Int;
        var var182: Bool;
        var var186: Int;
        var var37: Bool;
        var var196: Bool;
        super.update();
        if (this.closing) {
            return;
        }
        if (!this.root.visible) {
            this.root.set_visible(true);
            var tw2: Tweenie = this.tw;
            var var6: (Void -> Dynamic) = () -> this.root.y;
            if (var6 == null) {
                var7 = null;
            } else {
                var7 = () -> cast(var6(), Float);
            }
            var var8: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Root: h2d.Layers = this.root;
        arg0Root.posChanged = true;
        arg0Root.y = cast(_setV, Float);
    };
            var9 = var8;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var43 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var43 = hxd.Window.getInstance().get_height();
            }
            var _tween: Tween = tw2.create_(var7, var9, (var43 : Float), this.root.y, TType.TElasticEnd, 200.0);
        }
        if (!this.cd.fastCheck.exists(33554432)) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent2 = controller2.parent;
                if (!parent2.padIsPressed(parent2.get_bindings().padA[14]) && !parent2.padIsPressed(parent2.get_bindings().padB[14]) && !parent2.padIsPressed(parent2.get_bindings().padC[14])) {
                    var81 = parent2.get_bindings().primary[14];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var81 >= 0) {
                        var89 = hxd.Key.isPressed(var81);
                    } else {
                        var89 = false;
                    }
                    if (!var89) {
                        var93 = parent2.get_bindings().secondary[14];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var93 >= 0) {
                            var33 = hxd.Key.isPressed(var93);
                        } else {
                            var33 = false;
                        }
                    } else {
                        var33 = true;
                    }
                    if (!var33) {
                        var105 = parent2.get_bindings().third[14];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var105 >= 0) {
                            var35 = hxd.Key.isPressed(var105);
                        } else {
                            var35 = false;
                        }
                        var115 = var35;
                    } else {
                        var115 = true;
                    }
                } else {
                    var115 = true;
                }
            } else {
                var115 = false;
            }
            if (!var115) {
                controller3 = this.controller;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    parent3 = controller3.parent;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[16]) && !parent3.padIsPressed(parent3.get_bindings().padB[16]) && !parent3.padIsPressed(parent3.get_bindings().padC[16])) {
                        var159 = parent3.get_bindings().primary[16];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var159 >= 0) {
                            var169 = hxd.Key.isPressed(var159);
                        } else {
                            var169 = false;
                        }
                        if (!var169) {
                            var173 = parent3.get_bindings().secondary[16];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var173 >= 0) {
                                var182 = hxd.Key.isPressed(var173);
                            } else {
                                var182 = false;
                            }
                        } else {
                            var182 = true;
                        }
                        if (!var182) {
                            var186 = parent3.get_bindings().third[16];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var186 >= 0) {
                                var37 = hxd.Key.isPressed(var186);
                            } else {
                                var37 = false;
                            }
                            var196 = var37;
                        } else {
                            var196 = true;
                        }
                    } else {
                        var196 = true;
                    }
                } else {
                    var196 = false;
                }
            } else {
                var196 = true;
            }
        } else {
            var196 = false;
        }
        if (var196) {
            this.close();
        }
    }

    public dynamic function onClose(): Void {
    }
}

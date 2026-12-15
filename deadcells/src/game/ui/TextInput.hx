// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class TextInput extends Process {
    public static var MAX_LENGTH: Int = 20;

    public var blackBG: HSprite;
    public var fb: FlowBox;
    public var text: Text;
    public var subText: Text;
    public var bgInput: UIBox;
    public var textInput: h2d.TextInput;
    public var fControl: h2d.Flow;
    public var clYes: ControlLabel;
    public var clNo: ControlLabel;
    public var controller: tool.Controller.ControllerAccess;
    public var from: Process;
    public var onValidate: ((String) -> Void);
    public var validSfx: hxd.res.Sound;
    public var closing: Bool;

    public function new(from: Process, str: String, subStr: String, inputText: String, onValidate: ((String) -> Void), validateStr: String, cancelStr: String, validSfx: hxd.res.Sound) {
        var var13: hxd.res.Sound;
        var var176: String;
        var var202: String;
        var var235: Int;
        var var81: (Void -> Float);
        var var83: ((Float) -> Void);
        var var245: Int;
        this.closing = false;
        super(Main.ME);
        this.from = from;
        this.onValidate = onValidate;
        if (validSfx == null) {
            var13 = (cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound);
        } else {
            var13 = validSfx;
        }
        this.validSfx = var13;
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MAX);
        this.controller = Boot.ME.controller.createAccess("confirmation", true);
        if (from != null) {
            from.blur();
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.blackBG = hSprite;
        var blackBGColor: h3d.Vector = this.blackBG.color;
        var var41: Null<Float> = 1.0;
        if (var41 == null) {
            var41 = 1.0;
        }
        var var94: Int = Std.int(cast(var41, Float) * 255.0) << 24 | 0;
        blackBGColor.x = (var94 >> 16 & 255) / 255.0;
        blackBGColor.y = (var94 >> 8 & 255) / 255.0;
        blackBGColor.z = (var94 & 255) / 255.0;
        blackBGColor.w = (var94 >>> 24) / 255.0;
        this.root.addChildAt(this.blackBG, 0);
        this.blackBG.alpha = 0.8;
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 10, cast 20);
        this.fb.box.addLogoDC();
        this.root.addChildAt(this.fb, 2);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.fb.set_verticalAlign(h2d.FlowAlign.Middle);
        this.text = Assets.makeText(str, null, true, this.fb);
        this.text.set_textAlign(h2d.Align.MultilineCenter);
        if (subStr != null) {
            this.subText = Assets.makeText(subStr, null, false, this.fb);
            this.subText.set_textAlign(h2d.Align.MultilineCenter);
            this.subText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        }
        this.bgInput = UIBox.drawBoxMain(10.0, 10.0, 4, 6, 0, null);
        this.bgInput.alpha = 0.5;
        this.fb.addChild(this.bgInput);
        this.fb.getProperties(this.bgInput).set_isAbsolute(true);
        this.textInput = new h2d.TextInput(this.text.font, this.fb);
        if (inputText != null) {
            this.textInput.set_text(inputText);
        }
        this.textInput.onChange = function() {
        if (TextInput.MAX_LENGTH < this.textInput.text.length) {
            this.textInput.set_text(this.textInput.text.substr(0, TextInput.MAX_LENGTH));
        }
        var arg0BgInput: UIBox = this.bgInput;
        var textInputInputWidth: Null<Int> = this.textInput.inputWidth;
        var var34: Float = this.get_pixelScale() * 10.0;
        arg0BgInput.onResize(cast(textInputInputWidth, Int), Std.int(var34));
        var arg0BgInput2: UIBox = this.bgInput;
        var textInputX: Float = this.textInput.x;
        var arg0BgInput3: UIBox = this.bgInput;
        var var45: Float = textInputX - Std.int(arg0BgInput3.padH * arg0BgInput3.get_pixelScale());
        var textInputY: Float = this.textInput.y;
        var arg0BgInput4: UIBox = this.bgInput;
        var var57: Float = textInputY - Std.int(arg0BgInput4.padV * arg0BgInput4.get_pixelScale()) + Std.int(this.get_pixelScale() * 2.0);
        arg0BgInput2.posChanged = true;
        arg0BgInput2.x = var45;
        arg0BgInput2.posChanged = true;
        arg0BgInput2.y = var57;
    };
        this.textInput.focus();
        this.fb.onAfterReflow = () -> this.textInput.onChange();
        this.fControl = new h2d.Flow(null);
        var var66: Array<Int> = [14];
        if (validateStr == null) {
            var176 = GetText.inlineL113(Lang.t, "Valider", null);
        } else {
            var176 = validateStr;
        }
        this.clYes = new ControlLabel(var66, var176, null, null, null, null);
        this.fControl.addChild(this.clYes);
        this.clYes.set_enableInteractive(true);
        this.clYes.interactive.set_cursor(hxd.Cursor.Button);
        this.clYes.interactive.onClick = function(e: hxd.Event) {
        if (!this.closing) {
            this.validate();
        }
    };
        var var197: Array<Int> = [16];
        if (cancelStr == null) {
            var202 = GetText.inlineL113(Lang.t, "Annuler", null);
        } else {
            var202 = cancelStr;
        }
        this.clNo = new ControlLabel(var197, var202, null, null, null, null);
        this.fControl.addChild(this.clNo);
        this.clNo.set_enableInteractive(true);
        this.clNo.interactive.set_cursor(hxd.Cursor.Button);
        this.clNo.interactive.onClick = function(e: hxd.Event) {
        if (!this.closing) {
            this.cancel();
        }
    };
        this.fControl.onBeforeReflow = function() {
        this.clYes.reflow();
        this.clNo.reflow();
    };
        this.fControl.onAfterReflow = function() {
        var arg0FControl: h2d.Flow = this.fControl;
        var var7: Float = this.fb.get_outerWidth() - this.fControl.get_outerWidth() >> 1;
        var fbBox: UIBox = this.fb.box;
        var var27: Int = fbBox.hei + Std.int(fbBox.padV * fbBox.get_pixelScale()) * 2 - this.fControl.get_outerHeight();
        var hSprite: Int = Std.int(this.get_pixelScale() * 4.0);
        arg0FControl.posChanged = true;
        arg0FControl.x = var7;
        arg0FControl.posChanged = true;
        arg0FControl.y = var27 - hSprite;
    };
        this.fb.addChild(this.fControl);
        this.fb.getProperties(this.fControl).set_isAbsolute(true);
        this.onResize();
        var fb2: FlowBox = this.fb;
        var y2: Float = fb2.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var235 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var235 = hxd.Window.getInstance().get_height();
        }
        fb2.posChanged = true;
        fb2.y = y2 + var235;
        var tw2: Tweenie = this.tw;
        var var80: (Void -> Dynamic) = () -> this.fb.y;
        if (var80 == null) {
            var81 = null;
        } else {
            var81 = () -> cast(var80(), Float);
        }
        var var82: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var83 = var82;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var245 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var245 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = Tweenie.inlineL357(tw2, var81, var83, null, fbY - var245, 200.0);
    }

    public function validate(): Void {
        var var13: String;
        Audio.ME.playUIEvent(this.validSfx, null);
        var onValidate2: ((String) -> Void) = this.onValidate;
        if (this.textInput.text.length > 0) {
            var13 = this.textInput.text;
        } else {
            var13 = null;
        }
        onValidate2(var13);
        this.close();
    }

    public function cancel(): Void {
        var audio: Audio = Audio.ME;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audio.playUIEvent((cast loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.close();
    }

    public override function onResize(): Void {
        var var31: Int;
        var var37: Int;
        var var60: Int;
        var var72: Int;
        var var85: Int;
        var var96: Int;
        super.onResize();
        var blackBG2: HSprite = this.blackBG;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var31 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var31 = hxd.Window.getInstance().get_width();
        }
        blackBG2.posChanged = true;
        blackBG2.scaleX = var31;
        var blackBG3: HSprite = this.blackBG;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var37 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var37 = hxd.Window.getInstance().get_height();
        }
        blackBG3.posChanged = true;
        blackBG3.scaleY = var37;
        this.text.onResize();
        this.subText.onResize();
        var var44: Int = Std.int(this.get_pixelScale() * 150.0);
        this.textInput.inputWidth = var44;
        this.textInput.set_font(this.text.font);
        var textInput2: h2d.TextInput = this.textInput;
        var textInputScaleX: Float = this.textInput.scaleX;
        textInput2.posChanged = true;
        textInput2.scaleX = textInputScaleX;
        textInput2.posChanged = true;
        textInput2.scaleY = textInputScaleX;
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
        var fb2: FlowBox = this.fb;
        var fb3: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var60 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var60 = hxd.Window.getInstance().get_width();
        }
        fb2.set_minWidth(fb3.set_maxWidth(Std.int(var60 * 0.5)));
        var fb4: FlowBox = this.fb;
        var fb5: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var72 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var72 = hxd.Window.getInstance().get_height();
        }
        fb4.set_minHeight(fb5.set_maxHeight(Std.int(var72 * 0.4)));
        this.fb.reflow();
        var fb6: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var85 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var85 = hxd.Window.getInstance().get_width();
        }
        var var91: Float = var85 - this.fb.get_outerWidth() >> 1;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var96 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var96 = hxd.Window.getInstance().get_height();
        }
        var var100: Int = var96 - this.fb.get_outerHeight();
        fb6.posChanged = true;
        fb6.x = var91;
        fb6.posChanged = true;
        fb6.y = var100 >> 1;
        this.fControl.set_horizontalSpacing(Std.int(this.get_pixelScale() * 10.0));
        this.fControl.reflow();
    }

    public function close(): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        var var45: (Void -> Float);
        var var47: ((Float) -> Void);
        var var51: Int;
        var var82: CdInst;
        this.closing = true;
        if (this.from != null && !this.from.destroyed) {
            this.from.unblur();
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        var tw2: Tweenie = this.tw;
        var var8: (Void -> Dynamic) = () -> this.blackBG.alpha;
        if (var8 == null) {
            var9 = null;
        } else {
            var9 = () -> cast(var8(), Float);
        }
        var var10: ((Dynamic) -> Void) = (_setV) -> this.blackBG.alpha = cast(_setV, Float);
        var11 = var10;
        var _tween: Tween = Tweenie.inlineL357(tw2, var9, var11, null, 0.0, 200.0);
        var tw3: Tweenie = this.tw;
        var var44: (Void -> Dynamic) = () -> this.fb.y;
        if (var44 == null) {
            var45 = null;
        } else {
            var45 = () -> cast(var44(), Float);
        }
        var var46: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var47 = var46;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var51 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var51 = hxd.Window.getInstance().get_height();
        }
        _tween = Tweenie.inlineL357(tw3, var45, var47, null, fbY + var51, 200.0);
        var cd2: Cooldown = this.cd;
        var var60: Float = 0.2 * this.cd.baseFps;
        var destroy2: (Void -> Void) = this.destroy;
        var var64: Float = Math.ffloor(var60 * 1000.0) / 1000.0;
        var var27: CdInst = cd2._getCdObject(268435456);
        if (var27 == null || !(var64 < var27.frames) || !false) {
            if (var64 <= 0.0) {
                if (var27 != null) {
                    cd2.cdList.remove(var27);
                    var27.frames = 0.0;
                    var27.cb = null;
                    cd2.fastCheck.remove(var27.k);
                }
            } else {
                cd2.fastCheck.set(268435456, true);
                if (var27 != null) {
                    var27.frames = var64;
                } else {
                    cd2.cdList.push(new CdInst(268435456, var64));
                }
            }
            if (destroy2 != null) {
                if (var64 <= 0.0) {
                    destroy2();
                } else {
                    var82 = cd2._getCdObject(268435456);
                    if (var82 == null) {
                        throw 'cannot bind onComplete(${268435456}): cooldown ${268435456} isn\'t running';
                    }
                    var82.cb = destroy2;
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        var blackBG2: HSprite = this.blackBG;
        if (blackBG2 != null && blackBG2.parent != null) {
            blackBG2.parent.removeChild(blackBG2);
        }
        var fb2: FlowBox = this.fb;
        if (fb2 != null && fb2.parent != null) {
            fb2.parent.removeChild(fb2);
        }
        var fControl2: h2d.Flow = this.fControl;
        if (fControl2 != null && fControl2.parent != null) {
            fControl2.parent.removeChild(fControl2);
        }
        var clYes2: ControlLabel = this.clYes;
        if (clYes2 != null && clYes2.parent != null) {
            clYes2.parent.removeChild(clYes2);
        }
        var clNo2: ControlLabel = this.clNo;
        if (clNo2 != null && clNo2.parent != null) {
            clNo2.parent.removeChild(clNo2);
        }
    }

    public override function update(): Void {
        var parent2: tool.Controller;
        var var55: Int;
        var var63: Bool;
        var var67: Int;
        var var19: Bool;
        var var79: Int;
        var var21: Bool;
        var var89: Bool;
        var controller2: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var133: Int;
        var var143: Bool;
        var var147: Int;
        var var156: Bool;
        var var160: Int;
        var var23: Bool;
        var var170: Bool;
        super.update();
        if (this.controller != null && !this.textInput.hasFocus()) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent2 = controller3.parent;
                if (!parent2.padIsPressed(parent2.get_bindings().padA[14]) && !parent2.padIsPressed(parent2.get_bindings().padB[14]) && !parent2.padIsPressed(parent2.get_bindings().padC[14])) {
                    var55 = parent2.get_bindings().primary[14];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var55 >= 0) {
                        var63 = hxd.Key.isPressed(var55);
                    } else {
                        var63 = false;
                    }
                    if (!var63) {
                        var67 = parent2.get_bindings().secondary[14];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var67 >= 0) {
                            var19 = hxd.Key.isPressed(var67);
                        } else {
                            var19 = false;
                        }
                    } else {
                        var19 = true;
                    }
                    if (!var19) {
                        var79 = parent2.get_bindings().third[14];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var79 >= 0) {
                            var21 = hxd.Key.isPressed(var79);
                        } else {
                            var21 = false;
                        }
                        var89 = var21;
                    } else {
                        var89 = true;
                    }
                } else {
                    var89 = true;
                }
            } else {
                var89 = false;
            }
            if (var89) {
                this.validate();
            } else {
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    parent3 = controller2.parent;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[16]) && !parent3.padIsPressed(parent3.get_bindings().padB[16]) && !parent3.padIsPressed(parent3.get_bindings().padC[16])) {
                        var133 = parent3.get_bindings().primary[16];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var133 >= 0) {
                            var143 = hxd.Key.isPressed(var133);
                        } else {
                            var143 = false;
                        }
                        if (!var143) {
                            var147 = parent3.get_bindings().secondary[16];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var147 >= 0) {
                                var156 = hxd.Key.isPressed(var147);
                            } else {
                                var156 = false;
                            }
                        } else {
                            var156 = true;
                        }
                        if (!var156) {
                            var160 = parent3.get_bindings().third[16];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var160 >= 0) {
                                var23 = hxd.Key.isPressed(var160);
                            } else {
                                var23 = false;
                            }
                            var170 = var23;
                        } else {
                            var170 = true;
                        }
                    } else {
                        var170 = true;
                    }
                } else {
                    var170 = false;
                }
                if (var170) {
                    this.cancel();
                }
            }
        }
        if (this.from != null && this.from.destroyed) {
            this.destroyed = true;
        }
    }
}

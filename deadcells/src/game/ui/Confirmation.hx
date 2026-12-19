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
import libs.Cooldown.__ClosureCtx_23768;
class Confirmation extends Process {
    public var blackBG: HSprite;
    public var fb: FlowBox;
    public var text: Text;
    public var fControl: h2d.Flow;
    public var clYes: ControlLabel;
    public var clNo: ControlLabel;
    public var controller: tool.Controller.ControllerAccess;
    public var from: Process;
    public var onValidate: (Void -> Void);
    public var onCancel: (Void -> Void);
    public var validSfx: hxd.res.Sound;
    public var closing: Bool;

    public function new(from: Process, str: String, onValidate: (Void -> Void), onCancel: (Void -> Void), validateStr: String, cancelStr: String, validSfx: hxd.res.Sound) {
        this.closing = false;
        super(Main.ME);
        this.from = from;
        this.onValidate = onValidate;
        this.onCancel = onCancel;
        var var13: hxd.res.Sound;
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
        var var88: Int = Std.int(cast(var41, Float) * 255.0) << 24 | 0;
        blackBGColor.x = (var88 >> 16 & 255) / 255.0;
        blackBGColor.y = (var88 >> 8 & 255) / 255.0;
        blackBGColor.z = (var88 & 255) / 255.0;
        blackBGColor.w = (var88 >>> 24) / 255.0;
        this.root.addChildAt(this.blackBG, 0);
        this.blackBG.alpha = 0.8;
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 10, cast 20);
        this.fb.box.addLogoDC();
        this.root.addChildAt(this.fb, 1);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.fb.set_verticalAlign(h2d.FlowAlign.Middle);
        this.text = Assets.makeText(str, null, true, this.fb);
        this.text.set_textAlign(h2d.Align.MultilineCenter);
        this.fControl = new h2d.Flow(null);
        var var55: Array<Int> = [14];
        var var134: String;
        if (validateStr == null) {
            var134 = GetText.inlineL113(Lang.t, "Oui", null);
        } else {
            var134 = validateStr;
        }
        this.clYes = new ControlLabel(var55, var134, null, null, null, null);
        this.clYes.set_enableInteractive(true);
        this.clYes.interactive.set_cursor(hxd.Cursor.Button);
        this.clYes.interactive.onClick = (__lam0: hxd.Event) -> __anon_36545(__ClosureCtx_23768.Ctx(onValidate, this), __lam0);
        this.fControl.addChild(this.clYes);
        if (onCancel != null) {
            var var155: Array<Int> = [16];
            var var160: String;
            if (cancelStr == null) {
                var160 = GetText.inlineL113(Lang.t, "Non", null);
            } else {
                var160 = cancelStr;
            }
            this.clNo = new ControlLabel(var155, var160, null, null, null, null);
            this.fControl.addChild(this.clNo);
            this.clNo.set_enableInteractive(true);
            this.clNo.interactive.set_cursor(hxd.Cursor.Button);
            this.clNo.interactive.onClick = (this_) -> {
        if (!this.closing) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
            this.close();
            onCancel();
        }
        return;
    };
        }
        this.fControl.onBeforeReflow = function() {
        this.clYes.reflow();
        if (this.clNo != null) {
            this.clNo.reflow();
        }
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
        var var191: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var191 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var191 = hxd.Window.getInstance().get_height();
        }
        fb2.posChanged = true;
        fb2.y = y2 + var191;
        var tw2: Tweenie = this.tw;
        var var74: (Void -> Dynamic) = () -> this.fb.y;
        var var75: (Void -> Float);
        if (var74 == null) {
            var75 = null;
        } else {
            var75 = () -> cast(var74(), Float);
        }
        var var76: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var var77: ((Float) -> Void);
        var77 = var76;
        var fbY: Float = this.fb.y;
        var var200: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var200 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var200 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = Tweenie.inlineL357(tw2, var75, var77, null, fbY - var200, 200.0);
    }

    public override function onResize(): Void {
        super.onResize();
        var blackBG2: HSprite = this.blackBG;
        var var24: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var24 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var24 = hxd.Window.getInstance().get_width();
        }
        blackBG2.posChanged = true;
        blackBG2.scaleX = var24;
        var blackBG3: HSprite = this.blackBG;
        var var30: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var30 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var30 = hxd.Window.getInstance().get_height();
        }
        blackBG3.posChanged = true;
        blackBG3.scaleY = var30;
        this.text.onResize();
        var fb2: FlowBox = this.fb;
        var fb3: FlowBox = this.fb;
        var var38: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var38 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var38 = hxd.Window.getInstance().get_width();
        }
        fb2.set_minWidth(fb3.set_maxWidth(Std.int(var38 * 0.5)));
        var fb4: FlowBox = this.fb;
        var fb5: FlowBox = this.fb;
        var var49: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var49 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var49 = hxd.Window.getInstance().get_height();
        }
        fb4.set_minHeight(fb5.set_maxHeight(Std.int(var49 * 0.4)));
        this.fb.reflow();
        var fb6: FlowBox = this.fb;
        var var62: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var62 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var62 = hxd.Window.getInstance().get_width();
        }
        var var68: Float = var62 - this.fb.get_outerWidth() >> 1;
        var var73: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var73 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var73 = hxd.Window.getInstance().get_height();
        }
        var var77: Int = var73 - this.fb.get_outerHeight();
        fb6.posChanged = true;
        fb6.x = var68;
        fb6.posChanged = true;
        fb6.y = var77 >> 1;
        this.fControl.set_horizontalSpacing(Std.int(this.get_pixelScale() * 20.0));
        this.fControl.reflow();
    }

    public function close(): Void {
        if (this.from != null && !this.from.destroyed) {
            this.from.unblur();
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        var tw2: Tweenie = this.tw;
        var var8: (Void -> Dynamic) = () -> this.blackBG.alpha;
        var var9: (Void -> Float);
        if (var8 == null) {
            var9 = null;
        } else {
            var9 = () -> cast(var8(), Float);
        }
        var var10: ((Dynamic) -> Void) = (_setV) -> this.blackBG.alpha = cast(_setV, Float);
        var var11: ((Float) -> Void);
        var11 = var10;
        var _tween: Tween = Tweenie.inlineL357(tw2, var9, var11, null, 0.0, 200.0);
        var tw3: Tweenie = this.tw;
        var var43: (Void -> Dynamic) = () -> this.fb.y;
        var var44: (Void -> Float);
        if (var43 == null) {
            var44 = null;
        } else {
            var44 = () -> cast(var43(), Float);
        }
        var var45: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var var46: ((Float) -> Void);
        var46 = var45;
        var fbY: Float = this.fb.y;
        var var50: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var50 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var50 = hxd.Window.getInstance().get_height();
        }
        _tween = Tweenie.inlineL357(tw3, var44, var46, null, fbY + var50, 200.0);
        var cd2: Cooldown = this.cd;
        var var59: Float = 0.2 * this.cd.baseFps;
        var destroy2: (Void -> Void) = this.destroy;
        var var63: Float = Math.ffloor(var59 * 1000.0) / 1000.0;
        var var27: CdInst = cd2._getCdObject(268435456);
        if (var27 == null || !(var63 < var27.frames) || !false) {
            if (var63 <= 0.0) {
                if (var27 != null) {
                    cd2.cdList.remove(var27);
                    var27.frames = 0.0;
                    var27.cb = null;
                    cd2.fastCheck.remove(var27.k);
                }
            } else {
                cd2.fastCheck.set(268435456, true);
                if (var27 != null) {
                    var27.frames = var63;
                } else {
                    cd2.cdList.push(new CdInst(268435456, var63));
                }
            }
            if (destroy2 != null) {
                if (var63 <= 0.0) {
                    destroy2();
                } else {
                    var var81: CdInst;
                    var81 = cd2._getCdObject(268435456);
                    if (var81 == null) {
                        throw 'cannot bind onComplete(${268435456}): cooldown ${268435456} isn\'t running';
                    }
                    var81.cb = destroy2;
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
        if (this.onCancel != null) {
            var clNo2: ControlLabel = this.clNo;
            if (clNo2 != null && clNo2.parent != null) {
                clNo2.parent.removeChild(clNo2);
            }
        }
    }

    public override function update(): Void {
        var parent2: tool.Controller;
        var var62: Int;
        var var70: Bool;
        var var74: Int;
        var var18: Bool;
        var var86: Int;
        var var20: Bool;
        var var96: Bool;
        var controller2: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var141: Int;
        var var151: Bool;
        var var155: Int;
        var var164: Bool;
        var var168: Int;
        var var28: Bool;
        var var178: Bool;
        super.update();
        if (this.controller != null) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent2 = controller3.parent;
                if (!parent2.padIsPressed(parent2.get_bindings().padA[14]) && !parent2.padIsPressed(parent2.get_bindings().padB[14]) && !parent2.padIsPressed(parent2.get_bindings().padC[14])) {
                    var62 = parent2.get_bindings().primary[14];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var62 >= 0) {
                        var70 = hxd.Key.isPressed(var62);
                    } else {
                        var70 = false;
                    }
                    if (!var70) {
                        var74 = parent2.get_bindings().secondary[14];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var74 >= 0) {
                            var18 = hxd.Key.isPressed(var74);
                        } else {
                            var18 = false;
                        }
                    } else {
                        var18 = true;
                    }
                    if (!var18) {
                        var86 = parent2.get_bindings().third[14];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var86 >= 0) {
                            var20 = hxd.Key.isPressed(var86);
                        } else {
                            var20 = false;
                        }
                        var96 = var20;
                    } else {
                        var96 = true;
                    }
                } else {
                    var96 = true;
                }
            } else {
                var96 = false;
            }
            if (var96) {
                Audio.ME.playUIEvent(this.validSfx, null);
                this.close();
                this.onValidate();
            } else {
                if (this.onCancel != null) {
                    controller2 = this.controller;
                    if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                        parent3 = controller2.parent;
                        if (!parent3.padIsPressed(parent3.get_bindings().padA[16]) && !parent3.padIsPressed(parent3.get_bindings().padB[16]) && !parent3.padIsPressed(parent3.get_bindings().padC[16])) {
                            var141 = parent3.get_bindings().primary[16];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var141 >= 0) {
                                var151 = hxd.Key.isPressed(var141);
                            } else {
                                var151 = false;
                            }
                            if (!var151) {
                                var155 = parent3.get_bindings().secondary[16];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var155 >= 0) {
                                    var164 = hxd.Key.isPressed(var155);
                                } else {
                                    var164 = false;
                                }
                            } else {
                                var164 = true;
                            }
                            if (!var164) {
                                var168 = parent3.get_bindings().third[16];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var168 >= 0) {
                                    var28 = hxd.Key.isPressed(var168);
                                } else {
                                    var28 = false;
                                }
                                var178 = var28;
                            } else {
                                var178 = true;
                            }
                        } else {
                            var178 = true;
                        }
                    } else {
                        var178 = false;
                    }
                } else {
                    var178 = false;
                }
                if (var178) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    this.close();
                    this.onCancel();
                }
            }
        }
        if (this.from != null && this.from.destroyed) {
            this.destroyed = true;
        }
    }

    public static function __anon_36545(e: __ClosureCtx_23768, onValidate: hxd.Event): Void {
        if (!(switch (e) { case __ClosureCtx_23768.Ctx(_, __param): __param; }).closing) {
            Audio.ME.playUIEvent((switch (e) { case __ClosureCtx_23768.Ctx(_, __param): __param; }).validSfx, null);
            (switch (e) { case __ClosureCtx_23768.Ctx(_, __param): __param; }).close();
            (switch (e) { case __ClosureCtx_23768.Ctx(__param, _): __param; })();
        }
    }
}

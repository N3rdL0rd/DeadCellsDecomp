// This file has been completely decompiled.
package ui.sel;

import libs.Process as Pkg_libs_Process;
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
class LineSelector extends Process {
    public var controller: tool.Controller.ControllerAccess;
    public var offsetX: Int;
    public var leftArrow: HSprite;
    public var rightArrow: HSprite;
    public var arrowsOffset: Float;
    public var fbSelect: FlowBox;
    public var selectText: Text;
    public var currentText: Text;
    public var nameText: Text;
    public var descText: Text;
    public var box: UIBox;
    public var mask: h2d.Mask;
    public var wrapperSkin: h2d.Object<Dynamic>;
    public var canCancel: Bool;
    public var curId: Int;

    public function new(parent: Pkg_libs_Process) {
        this.offsetX = 72;
        super(parent);
        this.curId = 0;
        this.canCancel = true;
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_CTX_UI);
        var var10: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        var10[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: null };
        var10[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: () -> this.canCancel };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var10));
        this.box = UIBox.drawBoxValidation(0.0, 0.0, 2, 6, false, null);
        this.root.addChild(this.box);
        this.mask = new h2d.Mask(this.get_widBox(), this.get_heiBox(), this.root);
        this.wrapperSkin = new h2d.Object<Dynamic>(this.mask);
        this.wrapperSkin.alpha = 0.0;
        this.createObjects();
        var var32: Null<Float> = 0.5;
        var var33: Null<Float> = 0.5;
        if (var33 == null) {
            var33 = 0.0;
        }
        if (var32 == null) {
            var32 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "arrowLight", 0, null);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var32, Float);
        pivot2.centerFactorY = cast(var33, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.leftArrow = hSprite;
        this.root.addChild(this.leftArrow);
        var var109: Null<Float> = 0.5;
        var var41: Null<Float> = 0.5;
        if (var41 == null) {
            var41 = 0.0;
        }
        if (var109 == null) {
            var109 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrowLight", 0, null);
        var zzParent1: h2d.Object<Dynamic> = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var109, Float);
        pivot3.centerFactorY = cast(var41, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.rightArrow = hSprite2;
        var rightArrow2: HSprite = this.rightArrow;
        rightArrow2.posChanged = true;
        rightArrow2.rotation = Math.PI;
        this.root.addChild(this.rightArrow);
        this.fbSelect = FlowBox.createBoxValidationWithBiomeParam(this.root, cast 10, cast 10);
        var tw2: Tweenie = this.tw;
        var var52: (Void -> Dynamic) = () -> this.fbSelect.alpha;
        var var53: (Void -> Float);
        if (var52 == null) {
            var53 = null;
        } else {
            var53 = () -> cast(var52(), Float);
        }
        var var54: ((Dynamic) -> Void) = (_setV) -> this.fbSelect.alpha = cast(_setV, Float);
        var var55: ((Float) -> Void);
        var55 = var54;
        var _tween: Tween = tw2.create_(var53, var55, cast 0, 1.0, null, 200.0);
        this.selectText = Assets.makeText(this.get_selectTextStr(), null, true, null);
        this.fbSelect.addChild(this.selectText);
        this.currentText = Assets.makeText(this.get_currentTextStr(), 16760576, true, null);
        this.currentText.alpha = 0.0;
        this.root.addChild(this.currentText);
        this.nameText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.nameText.alpha = 0.0;
        this.nameText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.root.addChild(this.nameText);
        this.descText = Assets.makeText(Lang.t.untranslated(""), null, null, null);
        this.descText.alpha = 0.0;
        this.descText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.descText.set_maxWidth(this.get_widBox() * 0.8);
        this.descText.set_textAlign(h2d.Align.MultilineCenter);
        this.root.addChild(this.descText);
        this.controller = Boot.ME.controller.createAccess("switchBossRune", true);
        var cd2: Cooldown = this.cd;
        cd2._setCd(25165824, this.cd.baseFps, null);
        this.onResize();
        var tw3: Tweenie = this.tw;
        var var221: (Void -> Dynamic) = () -> this.currentText.alpha;
        var var222: (Void -> Float);
        if (var221 == null) {
            var222 = null;
        } else {
            var222 = () -> cast(var221(), Float);
        }
        var var223: ((Dynamic) -> Void) = (_setV) -> this.currentText.alpha = cast(_setV, Float);
        var var224: ((Float) -> Void);
        var224 = var223;
        tw3.terminate_(var222, var224, false);
        var tw4: Tweenie = this.tw;
        var var227: (Void -> Dynamic) = () -> this.nameText.alpha;
        var var228: (Void -> Float);
        if (var227 == null) {
            var228 = null;
        } else {
            var228 = () -> cast(var227(), Float);
        }
        var var229: ((Dynamic) -> Void) = (_setV) -> this.nameText.alpha = cast(_setV, Float);
        var var230: ((Float) -> Void);
        var230 = var229;
        tw4.terminate_(var228, var230, false);
        this.leftArrow.alpha = 0.0;
        this.rightArrow.alpha = 0.0;
        this.currentText.alpha = 0.0;
        this.nameText.alpha = 0.0;
        this.wrapperSkin.alpha = 0.0;
        var i: Array<Float> = [0.0];
        var tw5: Tweenie = this.tw;
        var var246: (Void -> Dynamic) = () -> i[0];
        var var247: (Void -> Float);
        if (var246 == null) {
            var247 = null;
        } else {
            var247 = () -> cast(var246(), Float);
        }
        var var248: ((Dynamic) -> Void) = (_setV) -> i[0] = cast(_setV, Float);
        var var249: ((Float) -> Void);
        var249 = var248;
        _tween = tw5.create_(var247, var249, null, 1.0, null, 300.0);
        var t: Tween = _tween;
        var box6: UIBox = this.box;
        box6.posChanged = true;
        box6.scaleX = 0.0;
        box6.posChanged = true;
        box6.scaleY = 0.0;
        _tween.update(() -> {
        var box2: UIBox = this.box;
        var var23: Float = i[0] * this.get_pixelScale();
        box2.posChanged = true;
        box2.scaleX = var23;
        box2.posChanged = true;
        box2.scaleY = var23;
        var box5: UIBox = this.box;
        var box3: UIBox = this.box;
        var var46: Float = -(box3.wid + Std.int(box3.padH * box3.get_pixelScale()) * 2 >> 1) * i[0];
        var box4: UIBox = this.box;
        var var59: Float = -(box4.hei + Std.int(box4.padV * box4.get_pixelScale()) * 2 >> 1);
        var var19: Float = i[0];
        box5.posChanged = true;
        box5.x = var46;
        box5.posChanged = true;
        box5.y = var59 * var19;
        return;
    });
        _tween.end(this.showContent);
    }

    public function get_widBox(): Int {
        var var8: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var8 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var8 = hxd.Window.getInstance().get_width();
        }
        return Std.int(var8 * 0.4);
    }

    public function get_heiBox(): Int {
        var var8: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var8 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var8 = hxd.Window.getInstance().get_height();
        }
        return Std.int(var8 * 0.4);
    }

    public function get_selectTextStr(): String {
        return "";
    }

    public function get_currentTextStr(): String {
        return "";
    }

    public function createObjects(): Void {
    }

    public function getItemNumber(): Int {
        return 0;
    }

    public function getItem(i: Int): { var name: String; var object: h2d.Object<Dynamic>; } {
        return null;
    }

    public function isCurrentSelected(): Bool {
        return false;
    }

    public function updateItemScale(item: { var name: String; var object: h2d.Object<Dynamic>; }, index: Int): Void {
    }

    public function showContent(): Void {
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.leftArrow.alpha;
        var var5: (Void -> Float);
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (_setV) -> this.leftArrow.alpha = cast(_setV, Float);
        var var7: ((Float) -> Void);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, cast 0, 1.0, 200.0);
        var tw3: Tweenie = this.tw;
        var var22: (Void -> Dynamic) = () -> this.rightArrow.alpha;
        var var23: (Void -> Float);
        if (var22 == null) {
            var23 = null;
        } else {
            var23 = () -> cast(var22(), Float);
        }
        var var24: ((Dynamic) -> Void) = (_setV) -> this.rightArrow.alpha = cast(_setV, Float);
        var var25: ((Float) -> Void);
        var25 = var24;
        _tween = Tweenie.inlineL357(tw3, var23, var25, cast 0, 1.0, 200.0);
        var tw4: Tweenie = this.tw;
        var var35: (Void -> Dynamic) = () -> this.currentText.alpha;
        var var36: (Void -> Float);
        if (var35 == null) {
            var36 = null;
        } else {
            var36 = () -> cast(var35(), Float);
        }
        var var37: ((Dynamic) -> Void) = (_setV) -> this.currentText.alpha = cast(_setV, Float);
        var var38: ((Float) -> Void);
        var38 = var37;
        _tween = Tweenie.inlineL357(tw4, var36, var38, cast 0, 1.0, 200.0);
        var tw5: Tweenie = this.tw;
        var var48: (Void -> Dynamic) = () -> this.nameText.alpha;
        var var49: (Void -> Float);
        if (var48 == null) {
            var49 = null;
        } else {
            var49 = () -> cast(var48(), Float);
        }
        var var50: ((Dynamic) -> Void) = (_setV) -> this.nameText.alpha = cast(_setV, Float);
        var var51: ((Float) -> Void);
        var51 = var50;
        _tween = Tweenie.inlineL357(tw5, var49, var51, cast 0, 1.0, 200.0);
        var tw6: Tweenie = this.tw;
        var var61: (Void -> Dynamic) = () -> this.descText.alpha;
        var var62: (Void -> Float);
        if (var61 == null) {
            var62 = null;
        } else {
            var62 = () -> cast(var61(), Float);
        }
        var var63: ((Dynamic) -> Void) = (_setV) -> this.descText.alpha = cast(_setV, Float);
        var var64: ((Float) -> Void);
        var64 = var63;
        _tween = Tweenie.inlineL357(tw6, var62, var64, cast 0, 1.0, 200.0);
        var tw7: Tweenie = this.tw;
        var var74: (Void -> Dynamic) = () -> this.wrapperSkin.alpha;
        var var75: (Void -> Float);
        if (var74 == null) {
            var75 = null;
        } else {
            var75 = () -> cast(var74(), Float);
        }
        var var76: ((Dynamic) -> Void) = (_setV) -> this.wrapperSkin.alpha = cast(_setV, Float);
        var var77: ((Float) -> Void);
        var77 = var76;
        _tween = Tweenie.inlineL357(tw7, var75, var77, cast 0, 1.0, 200.0);
        this.onResize();
    }

    public function updateData(isCurrent: Bool, name: String, desc: String): Void {
        var tw2: Tweenie = this.tw;
        var var7: (Void -> Dynamic) = () -> this.currentText.alpha;
        var var8: (Void -> Float);
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.currentText.alpha = cast(_setV, Float);
        var var10: ((Float) -> Void);
        var10 = var9;
        var var12: Float = (isCurrent ? 1.0 : 0.0);
        var _tween: Tween = Tweenie.inlineL357(tw2, var8, var10, null, var12, 200.0);
        var tw3: Tweenie = this.tw;
        var var32: (Void -> Dynamic) = () -> this.nameText.alpha;
        var var33: (Void -> Float);
        if (var32 == null) {
            var33 = null;
        } else {
            var33 = () -> cast(var32(), Float);
        }
        var var34: ((Dynamic) -> Void) = (_setV) -> this.nameText.alpha = cast(_setV, Float);
        var var35: ((Float) -> Void);
        var35 = var34;
        _tween = Tweenie.inlineL357(tw3, var33, var35, cast 0, 1.0, 200.0);
        this.nameText.set_text(name);
        var nameText3: Text = this.nameText;
        var nameText2: Text = this.nameText;
        var var51: Float = -(Std.int(nameText2.get_textWidth() * nameText2.scaleX) >> 1);
        var var55: Float = this.box.y + Std.int(this.get_pixelScale() * 10.0);
        nameText3.posChanged = true;
        nameText3.x = var51;
        nameText3.posChanged = true;
        nameText3.y = var55;
        if (desc != null) {
            var tw4: Tweenie = this.tw;
            var var58: (Void -> Dynamic) = () -> this.descText.alpha;
            var var59: (Void -> Float);
            if (var58 == null) {
                var59 = null;
            } else {
                var59 = () -> cast(var58(), Float);
            }
            var var60: ((Dynamic) -> Void) = (_setV) -> this.descText.alpha = cast(_setV, Float);
            var var61: ((Float) -> Void);
            var61 = var60;
            _tween = Tweenie.inlineL357(tw4, var59, var61, cast 0, 1.0, 200.0);
            this.descText.set_text(desc);
            var descText2: Text = this.descText;
            var descText3: Text = this.descText;
            var var82: Float = -Std.int(descText3.get_textWidth() * descText3.scaleX) >> 1;
            var var90: Float = this.currentText.y + Std.int(this.get_pixelScale() * 20.0);
            descText2.posChanged = true;
            descText2.x = var82;
            descText2.posChanged = true;
            descText2.y = var90;
        }
    }

    public function validate(): Void {
        var audio: Audio = Audio.ME;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audio.playUIEvent((cast loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        var tw2: Tweenie = this.tw;
        var var13: (Void -> Dynamic) = () -> this.currentText.alpha;
        var var14: (Void -> Float);
        if (var13 == null) {
            var14 = null;
        } else {
            var14 = () -> cast(var13(), Float);
        }
        var var15: ((Dynamic) -> Void) = (_setV) -> this.currentText.alpha = cast(_setV, Float);
        var var16: ((Float) -> Void);
        var16 = var15;
        var _tween: Tween = Tweenie.inlineL357(tw2, var14, var16, null, 1.0, 200.0);
        this.close();
    }

    public function close(): Void {
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.destroyed = true;
    }

    public override function onResize(): Void {
        super.onResize();
        var root2: h2d.Layers = this.root;
        var var32: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var32 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var32 = hxd.Window.getInstance().get_width();
        }
        var var36: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var36 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var36 = hxd.Window.getInstance().get_height();
        }
        root2.posChanged = true;
        root2.x = var32 >> 1;
        root2.posChanged = true;
        root2.y = var36 >> 1;
        var leftArrow2: HSprite = this.leftArrow;
        var pixelScale: Float = this.get_pixelScale();
        leftArrow2.posChanged = true;
        leftArrow2.scaleX = pixelScale;
        leftArrow2.posChanged = true;
        leftArrow2.scaleY = pixelScale;
        var rightArrow2: HSprite = this.rightArrow;
        var pixelScale2: Float = this.get_pixelScale();
        rightArrow2.posChanged = true;
        rightArrow2.scaleX = pixelScale2;
        rightArrow2.posChanged = true;
        rightArrow2.scaleY = pixelScale2;
        this.box.onResize(this.get_widBox(), this.get_heiBox());
        var box4: UIBox = this.box;
        var box2: UIBox = this.box;
        var var68: Float = -(box2.wid + Std.int(box2.padH * box2.get_pixelScale()) * 2 >> 1);
        var box3: UIBox = this.box;
        var var77: Int = box3.hei + Std.int(box3.padV * box3.get_pixelScale()) * 2 >> 1;
        box4.posChanged = true;
        box4.x = var68;
        box4.posChanged = true;
        box4.y = -var77;
        this.selectText.onResize();
        this.fbSelect.reflow();
        var fbSelect2: FlowBox = this.fbSelect;
        var fbSelectBox: UIBox = this.fbSelect.box;
        var var97: Float = -(fbSelectBox.wid + Std.int(fbSelectBox.padH * fbSelectBox.get_pixelScale()) * 2) >> 1;
        var boxY: Float = this.box.y;
        var fbSelectBox2: UIBox = this.fbSelect.box;
        var var118: Float = boxY - (fbSelectBox2.hei + Std.int(fbSelectBox2.padV * fbSelectBox2.get_pixelScale()) * 2) * 0.5 - Std.int(this.get_pixelScale() * 50.0);
        fbSelect2.posChanged = true;
        fbSelect2.x = var97;
        fbSelect2.posChanged = true;
        fbSelect2.y = var118;
        this.currentText.onResize();
        var currentText3: Text = this.currentText;
        var currentText2: Text = this.currentText;
        var var131: Float = -Std.int(currentText2.get_textWidth() * currentText2.scaleX) >> 1;
        var var136: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var136 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var136 = hxd.Window.getInstance().get_height();
        }
        var var140: Float = var136 * 0.1;
        var var141: Int = Std.int(var140);
        currentText3.posChanged = true;
        currentText3.x = var131;
        currentText3.posChanged = true;
        currentText3.y = var141;
        var descText2: Text = this.descText;
        descText2.maxWidthWanted = this.get_widBox() * 0.8;
        descText2.onResize();
        this.descText.onResize();
        this.nameText.onResize();
        this.mask.width = this.get_widBox();
        this.mask.height = this.get_heiBox();
        var mask2: h2d.Mask = this.mask;
        mask2.posChanged = true;
        mask2.x = this.box.x;
        mask2.posChanged = true;
        mask2.y = this.box.y;
        var wrapperSkin2: h2d.Object<Dynamic> = this.wrapperSkin;
        var pixelScale3: Float = this.get_pixelScale();
        wrapperSkin2.posChanged = true;
        wrapperSkin2.scaleX = pixelScale3;
        wrapperSkin2.posChanged = true;
        wrapperSkin2.scaleY = pixelScale3;
        var wrapperSkin3: h2d.Object<Dynamic> = this.wrapperSkin;
        var var169: Int = this.get_heiBox() >> 1;
        var var174: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var174 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var174 = hxd.Window.getInstance().get_height();
        }
        var var179: Int = Std.int(var174 * 0.1);
        wrapperSkin3.posChanged = true;
        wrapperSkin3.y = var169 + var179;
        this.updatePos(this.curId, cast 0);
    }

    public function controlsUpdate(): Void {
        var var143: Bool;
        if (this.curId < this.getItemNumber() - 1) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var var138: Bool;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                var parent2: tool.Controller;
                parent2 = controller2.parent;
                var var118: Bool;
                if (!parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13]) && !parent2.padIsDown(parent2.get_bindings().padC[13])) {
                    var var84: Int;
                    var84 = parent2.get_bindings().primary[13];
                    var var92: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var84 >= 0) {
                        var92 = hxd.Key.isDown(var84);
                    } else {
                        var92 = false;
                    }
                    var var18: Bool;
                    if (!var92) {
                        var var96: Int;
                        var96 = parent2.get_bindings().secondary[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var96 >= 0) {
                            var18 = hxd.Key.isDown(var96);
                        } else {
                            var18 = false;
                        }
                    } else {
                        var18 = true;
                    }
                    if (!var18) {
                        var var108: Int;
                        var108 = parent2.get_bindings().third[13];
                        var var20: Bool;
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var108 >= 0) {
                            var20 = hxd.Key.isDown(var108);
                        } else {
                            var20 = false;
                        }
                        var118 = var20;
                    } else {
                        var118 = true;
                    }
                } else {
                    var118 = true;
                }
                var138 = var118 || parent2.padIsDown(parent2.defaultInputsForDir(13)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(13)[1]);
            } else {
                var138 = false;
            }
            var143 = var138 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                var parent3: tool.Controller;
                parent3 = controller5.parent;
                var var223: Bool;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[13]) && !parent3.padIsPressed(parent3.get_bindings().padB[13]) && !parent3.padIsPressed(parent3.get_bindings().padC[13])) {
                    var var185: Int;
                    var185 = parent3.get_bindings().primary[13];
                    var var195: Bool;
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var185 >= 0) {
                        var195 = hxd.Key.isPressed(var185);
                    } else {
                        var195 = false;
                    }
                    var var209: Bool;
                    if (!var195) {
                        var var199: Int;
                        var199 = parent3.get_bindings().secondary[13];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var199 >= 0) {
                            var209 = hxd.Key.isPressed(var199);
                        } else {
                            var209 = false;
                        }
                    } else {
                        var209 = true;
                    }
                    if (!var209) {
                        var var213: Int;
                        var213 = parent3.get_bindings().third[13];
                        var var23: Bool;
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var213 >= 0) {
                            var23 = hxd.Key.isPressed(var213);
                        } else {
                            var23 = false;
                        }
                        var223 = var23;
                    } else {
                        var223 = true;
                    }
                } else {
                    var223 = true;
                }
                var143 = var223 || parent3.padIsPressed(parent3.defaultInputsForDir(13)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(13)[1]);
            } else {
                var143 = false;
            }
        }
        if (var143) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
            this.updatePos(this.curId + 1);
            var cd2: Cooldown = this.cd;
            cd2._setCd(25165824, 0.2 * this.cd.baseFps, null);
            var cd3: Cooldown = this.cd;
            cd3._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, null);
            var cd4: Cooldown = this.cd;
            cd4._setCd(218103808, 0.3 * this.cd.baseFps, null);
        }
        var var502: Bool;
        if (this.curId > 0) {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var var495: Bool;
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                var parent4: tool.Controller;
                parent4 = controller6.parent;
                var var475: Bool;
                if (!parent4.padIsDown(parent4.get_bindings().padA[11]) && !parent4.padIsDown(parent4.get_bindings().padB[11]) && !parent4.padIsDown(parent4.get_bindings().padC[11])) {
                    var var436: Int;
                    var436 = parent4.get_bindings().primary[11];
                    var var446: Bool;
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var436 >= 0) {
                        var446 = hxd.Key.isDown(var436);
                    } else {
                        var446 = false;
                    }
                    var var460: Bool;
                    if (!var446) {
                        var var450: Int;
                        var450 = parent4.get_bindings().secondary[11];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var450 >= 0) {
                            var460 = hxd.Key.isDown(var450);
                        } else {
                            var460 = false;
                        }
                    } else {
                        var460 = true;
                    }
                    if (!var460) {
                        var var464: Int;
                        var464 = parent4.get_bindings().third[11];
                        var var474: Bool;
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var464 >= 0) {
                            var474 = hxd.Key.isDown(var464);
                        } else {
                            var474 = false;
                        }
                        var475 = var474;
                    } else {
                        var475 = true;
                    }
                } else {
                    var475 = true;
                }
                var495 = var475 || parent4.padIsDown(parent4.defaultInputsForDir(11)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(11)[1]);
            } else {
                var495 = false;
            }
            var502 = var495 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                var parent5: tool.Controller;
                parent5 = controller7.parent;
                var var582: Bool;
                if (!parent5.padIsPressed(parent5.get_bindings().padA[11]) && !parent5.padIsPressed(parent5.get_bindings().padB[11]) && !parent5.padIsPressed(parent5.get_bindings().padC[11])) {
                    var var544: Int;
                    var544 = parent5.get_bindings().primary[11];
                    var var554: Bool;
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var544 >= 0) {
                        var554 = hxd.Key.isPressed(var544);
                    } else {
                        var554 = false;
                    }
                    var var568: Bool;
                    if (!var554) {
                        var var558: Int;
                        var558 = parent5.get_bindings().secondary[11];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var558 >= 0) {
                            var568 = hxd.Key.isPressed(var558);
                        } else {
                            var568 = false;
                        }
                    } else {
                        var568 = true;
                    }
                    if (!var568) {
                        var var572: Int;
                        var572 = parent5.get_bindings().third[11];
                        var var43: Bool;
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var572 >= 0) {
                            var43 = hxd.Key.isPressed(var572);
                        } else {
                            var43 = false;
                        }
                        var582 = var43;
                    } else {
                        var582 = true;
                    }
                } else {
                    var582 = true;
                }
                var502 = var582 || parent5.padIsPressed(parent5.defaultInputsForDir(11)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(11)[1]);
            } else {
                var502 = false;
            }
        }
        if (var502) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
            this.updatePos(this.curId - 1);
            var cd5: Cooldown = this.cd;
            cd5._setCd(25165824, 0.2 * this.cd.baseFps, null);
            var cd6: Cooldown = this.cd;
            cd6._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, null);
            var cd7: Cooldown = this.cd;
            cd7._setCd(218103808, 0.3 * this.cd.baseFps, null);
        }
        var controller8: tool.Controller.ControllerAccess = this.controller;
        var var871: Bool;
        if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
            var parent6: tool.Controller = controller8.parent;
            var var851: Bool;
            if (!parent6.padIsDown(parent6.get_bindings().padA[11]) && !parent6.padIsDown(parent6.get_bindings().padB[11]) && !parent6.padIsDown(parent6.get_bindings().padC[11])) {
                var var812: Int;
                var812 = parent6.get_bindings().primary[11];
                var var822: Bool;
                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var812 >= 0) {
                    var822 = hxd.Key.isDown(var812);
                } else {
                    var822 = false;
                }
                var var836: Bool;
                if (!var822) {
                    var var826: Int;
                    var826 = parent6.get_bindings().secondary[11];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var826 >= 0) {
                        var836 = hxd.Key.isDown(var826);
                    } else {
                        var836 = false;
                    }
                } else {
                    var836 = true;
                }
                if (!var836) {
                    var var840: Int;
                    var840 = parent6.get_bindings().third[11];
                    var var850: Bool;
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var840 >= 0) {
                        var850 = hxd.Key.isDown(var840);
                    } else {
                        var850 = false;
                    }
                    var851 = var850;
                } else {
                    var851 = true;
                }
            } else {
                var851 = true;
            }
            var871 = var851 || parent6.padIsDown(parent6.defaultInputsForDir(11)[0]) || parent6.padIsDown(parent6.defaultInputsForDir(11)[1]);
        } else {
            var871 = false;
        }
        var var973: Bool;
        if (!var871) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var970: Bool;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                var parent7: tool.Controller;
                parent7 = controller3.parent;
                var var950: Bool;
                if (!parent7.padIsDown(parent7.get_bindings().padA[13]) && !parent7.padIsDown(parent7.get_bindings().padB[13]) && !parent7.padIsDown(parent7.get_bindings().padC[13])) {
                    var var913: Int;
                    var913 = parent7.get_bindings().primary[13];
                    var var923: Bool;
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var913 >= 0) {
                        var923 = hxd.Key.isDown(var913);
                    } else {
                        var923 = false;
                    }
                    var var936: Bool;
                    if (!var923) {
                        var var927: Int;
                        var927 = parent7.get_bindings().secondary[13];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var927 >= 0) {
                            var936 = hxd.Key.isDown(var927);
                        } else {
                            var936 = false;
                        }
                    } else {
                        var936 = true;
                    }
                    if (!var936) {
                        var var940: Int;
                        var940 = parent7.get_bindings().third[13];
                        var var46: Bool;
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var940 >= 0) {
                            var46 = hxd.Key.isDown(var940);
                        } else {
                            var46 = false;
                        }
                        var950 = var46;
                    } else {
                        var950 = true;
                    }
                } else {
                    var950 = true;
                }
                var970 = var950 || parent7.padIsDown(parent7.defaultInputsForDir(13)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(13)[1]);
            } else {
                var970 = false;
            }
            var973 = !var970;
        } else {
            var973 = false;
        }
        if (var973) {
            var cd8: Cooldown = this.cd;
            for (var980 in cd8.cdList) {
                if (var980.k == 218103808) {
                    var cdList2: Array<CdInst>;
                    cdList2 = cast cd8.cdList;
                    cd8.cdList.remove(var980);
                    var980.frames = 0.0;
                    var980.cb = null;
                    var k2: Int;
                    k2 = var980.k;
                    cd8.fastCheck.remove(var980.k);
                    break;
                }
            }
        }
        var controller9: tool.Controller.ControllerAccess = this.controller;
        var var1069: Bool;
        if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
            var parent8: tool.Controller = controller9.parent;
            if (!parent8.padIsPressed(parent8.get_bindings().padA[14]) && !parent8.padIsPressed(parent8.get_bindings().padB[14]) && !parent8.padIsPressed(parent8.get_bindings().padC[14])) {
                var var1031: Int;
                var1031 = parent8.get_bindings().primary[14];
                var var1041: Bool;
                if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1031 >= 0) {
                    var1041 = hxd.Key.isPressed(var1031);
                } else {
                    var1041 = false;
                }
                var var1055: Bool;
                if (!var1041) {
                    var var1045: Int;
                    var1045 = parent8.get_bindings().secondary[14];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1045 >= 0) {
                        var1055 = hxd.Key.isPressed(var1045);
                    } else {
                        var1055 = false;
                    }
                } else {
                    var1055 = true;
                }
                if (!var1055) {
                    var var1059: Int;
                    var1059 = parent8.get_bindings().third[14];
                    var var49: Bool;
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1059 >= 0) {
                        var49 = hxd.Key.isPressed(var1059);
                    } else {
                        var49 = false;
                    }
                    var1069 = var49;
                } else {
                    var1069 = true;
                }
            } else {
                var1069 = true;
            }
        } else {
            var1069 = false;
        }
        if (var1069) {
            this.validate();
        } else {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var1150: Bool;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                var parent9: tool.Controller;
                parent9 = controller4.parent;
                if (!parent9.padIsPressed(parent9.get_bindings().padA[16]) && !parent9.padIsPressed(parent9.get_bindings().padB[16]) && !parent9.padIsPressed(parent9.get_bindings().padC[16])) {
                    var var1113: Int;
                    var1113 = parent9.get_bindings().primary[16];
                    var var1123: Bool;
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1113 >= 0) {
                        var1123 = hxd.Key.isPressed(var1113);
                    } else {
                        var1123 = false;
                    }
                    var var1136: Bool;
                    if (!var1123) {
                        var var1127: Int;
                        var1127 = parent9.get_bindings().secondary[16];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1127 >= 0) {
                            var1136 = hxd.Key.isPressed(var1127);
                        } else {
                            var1136 = false;
                        }
                    } else {
                        var1136 = true;
                    }
                    if (!var1136) {
                        var var1140: Int;
                        var1140 = parent9.get_bindings().third[16];
                        var var51: Bool;
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1140 >= 0) {
                            var51 = hxd.Key.isPressed(var1140);
                        } else {
                            var51 = false;
                        }
                        var1150 = var51;
                    } else {
                        var1150 = true;
                    }
                } else {
                    var1150 = true;
                }
            } else {
                var1150 = false;
            }
            if (var1150 && this.canCancel) {
                this.close();
            }
        }
    }

    public override function update(): Void {
        super.update();
        if (!this.cd.fastCheck.exists(25165824)) {
            this.controlsUpdate();
        }
        var leftArrow2: HSprite = this.leftArrow;
        var var14: Int = Std.int(this.get_pixelScale() * this.arrowsOffset);
        var var17: Float = Math.cos(this.ftime / 10.0);
        var var20: Float = -var14 + var17 * 10.0;
        leftArrow2.posChanged = true;
        leftArrow2.x = var20;
        leftArrow2.posChanged = true;
        leftArrow2.y = 0.0;
        var rightArrow2: HSprite = this.rightArrow;
        var var29: Int = Std.int(this.get_pixelScale() * this.arrowsOffset);
        var var34: Float = Math.cos(this.ftime / 10.0);
        var var37: Float = var29 - var34 * 10.0;
        rightArrow2.posChanged = true;
        rightArrow2.x = var37;
        rightArrow2.posChanged = true;
        rightArrow2.y = 0.0;
    }

    public function updatePos(newId: Int, speedMult: Float = 1.0): Void {
        if (newId >= this.getItemNumber()) {
            newId = 0;
        } else {
            if (newId < 0) {
                newId = this.getItemNumber() - 1;
            }
        }
        this.curId = newId;
        var tw2: Tweenie = this.tw;
        var var9: (Void -> Dynamic) = () -> this.wrapperSkin.x;
        var var10: (Void -> Float);
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0WrapperSkin: h2d.Object<Dynamic> = this.wrapperSkin;
        arg0WrapperSkin.posChanged = true;
        arg0WrapperSkin.x = cast(_setV, Float);
    };
        var var12: ((Float) -> Void);
        var12 = var11;
        var var33: Int = this.get_widBox() >> 1;
        var var15: Float = this.curId * this.offsetX;
        var wrapperSkinScaleX: Float = this.wrapperSkin.scaleX;
        var _tween: Tween = Tweenie.inlineL357(tw2, var10, var12, null, var33 - var15 * wrapperSkinScaleX, 0.2 * speedMult * 1000.0);
        var itemNumber: Int = this.getItemNumber();
        for (i in 0...itemNumber) {
            var item: { var name: String; var object: h2d.Object<Dynamic>; };
            item = this.getItem(i);
            this.updateItemScale(item, i);
        }
        this.updateData(this.isCurrentSelected(), this.getItem(this.curId).name, null);
        var size: h2d.col.Bounds = this.getItem(this.curId).object.getSize(null);
        this.arrowsOffset = (size.xMax - size.xMin) / 2.0 + this.offsetX / 2.0 + 24.0;
    }
}

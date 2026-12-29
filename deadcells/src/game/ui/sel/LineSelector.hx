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
        var10[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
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
        var hSprite: HSprite = new HSprite(Assets.ui, "arrowLight");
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
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrowLight");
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
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fbSelect.alpha; }, function(_setV: Dynamic): Void { this.fbSelect.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 200.0);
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
        cd2._setCd(25165824, this.cd.baseFps, false, null);
        this.onResize();
        var tw3: Tweenie = this.tw;
        tw3.terminate_(function(): Dynamic { return this.currentText.alpha; }, function(_setV: Dynamic): Void { this.currentText.alpha = cast(_setV, Float); }, false);
        var tw4: Tweenie = this.tw;
        tw4.terminate_(function(): Dynamic { return this.nameText.alpha; }, function(_setV: Dynamic): Void { this.nameText.alpha = cast(_setV, Float); }, false);
        this.leftArrow.alpha = 0.0;
        this.rightArrow.alpha = 0.0;
        this.currentText.alpha = 0.0;
        this.nameText.alpha = 0.0;
        this.wrapperSkin.alpha = 0.0;
        var i: Array<Float> = [0.0];
        var tw5: Tweenie = this.tw;
        _tween = tw5.create_(function(): Dynamic { return i[0]; }, function(_setV: Dynamic): Void { i[0] = cast(_setV, Float); }, null, 1.0, null, 300.0);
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
        var var8: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        return Std.int(var8 * 0.4);
    }

    public function get_heiBox(): Int {
        var var8: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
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
        
        
        
        

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.leftArrow.alpha; }, function(_setV: Dynamic): Void { this.leftArrow.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
        var tw3: Tweenie = this.tw;
        
        
        
        

        _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.rightArrow.alpha; }, function(_setV: Dynamic): Void { this.rightArrow.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
        var tw4: Tweenie = this.tw;
        
        
        
        

        _tween = Tweenie.inlineL357(tw4, function(): Dynamic { return this.currentText.alpha; }, function(_setV: Dynamic): Void { this.currentText.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
        var tw5: Tweenie = this.tw;
        
        
        
        

        _tween = Tweenie.inlineL357(tw5, function(): Dynamic { return this.nameText.alpha; }, function(_setV: Dynamic): Void { this.nameText.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
        var tw6: Tweenie = this.tw;
        
        
        
        

        _tween = Tweenie.inlineL357(tw6, function(): Dynamic { return this.descText.alpha; }, function(_setV: Dynamic): Void { this.descText.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
        var tw7: Tweenie = this.tw;
        
        
        
        

        _tween = Tweenie.inlineL357(tw7, function(): Dynamic { return this.wrapperSkin.alpha; }, function(_setV: Dynamic): Void { this.wrapperSkin.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
        this.onResize();
    }

    public function updateData(isCurrent: Bool, name: String, desc: String): Void {
        this.tw.create_(function(): Dynamic { return this.currentText.alpha; }, function(_setV: Dynamic): Void { this.currentText.alpha = cast(_setV, Float); }, null, (isCurrent ? 1.0 : 0.0), null, 200.0, false);
        this.tw.create_(function(): Dynamic { return this.nameText.alpha; }, function(_setV: Dynamic): Void { this.nameText.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 200.0, false);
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
            this.tw.create_(function(): Dynamic { return this.descText.alpha; }, function(_setV: Dynamic): Void { this.descText.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 200.0, false);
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
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.currentText.alpha; }, function(_setV: Dynamic): Void { this.currentText.alpha = cast(_setV, Float); }, null, 1.0, 200.0);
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
        var var32: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var36: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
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
        var var136: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var140: Float = var136 * 0.1;
        var var141: Int = Std.int(var140);
        currentText3.posChanged = true;
        currentText3.x = var131;
        currentText3.posChanged = true;
        currentText3.y = var141;
        var descText2: Text = this.descText;
        var layoutWidth: Float = this.get_widBox() * 0.8;
        descText2.maxWidthWanted = layoutWidth;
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
        var var174: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var179: Int = Std.int(var174 * 0.1);
        wrapperSkin3.posChanged = true;
        wrapperSkin3.y = var169 + var179;
        this.updatePos(this.curId, cast 0);
    }

    public function controlsUpdate(): Void {
        var var143: Bool;
        if (this.curId < this.getItemNumber() - 1) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var var138: Bool = controller2.isDownDir(13);
            var143 = var138 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var143 = controller5.isPressedDir(13);
        }
        if (var143) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            this.updatePos(this.curId + 1);
            this.cd._setCd(25165824, 0.2 * this.cd.baseFps, false, null);
            var cdRecv1 = this.cd;
            var cdFps1 = this.cd;
            cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
            this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
        }
        var var502: Bool;
        if (this.curId > 0) {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var var495: Bool = controller6.isDownDir(11);
            var502 = var495 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            var502 = controller7.isPressedDir(11);
        }
        if (var502) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            this.updatePos(this.curId - 1);
            this.cd._setCd(25165824, 0.2 * this.cd.baseFps, false, null);
            var cdRecv2 = this.cd;
            var cdFps2 = this.cd;
            cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
            this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
        }
        var controller8: tool.Controller.ControllerAccess = this.controller;
        var var871: Bool = controller8.isDownDir(11);
        var var973: Bool;
        if (!var871) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var970: Bool = controller3.isDownDir(13);
            var973 = !var970;
        } else {
            var973 = false;
        }
        if (var973) {
            var cd8: Cooldown = this.cd;
            for (var980 in cd8.cdList) {
                if (var980.k == 218103808) {
                    cd8.cdList.remove(var980);
                    var980.frames = 0.0;
                    var980.cb = null;
                    cd8.fastCheck.remove(var980.k);
                    break;
                }
            }
        }
        var controller9: tool.Controller.ControllerAccess = this.controller;
        var var1069: Bool = controller9.isPressed(14);
        if (var1069) {
            this.validate();
        } else {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var1150: Bool = controller4.isPressed(16);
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
        var var20: Float = -Std.int(this.arrowsOffset * this.get_pixelScale()) + Math.cos(this.ftime / 10.0) * 10.0;
        leftArrow2.posChanged = true;
        leftArrow2.x = var20;
        leftArrow2.posChanged = true;
        leftArrow2.y = 0.0;
        var rightArrow2: HSprite = this.rightArrow;
        var var37: Float = Std.int(this.arrowsOffset * this.get_pixelScale()) - Math.cos(this.ftime / 10.0) * 10.0;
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
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.wrapperSkin.x; }, function(_setV: Dynamic) { var ws: h2d.Object<Dynamic> = this.wrapperSkin; ws.posChanged = true; ws.x = cast(_setV, Float); }, null, (this.get_widBox() >> 1) - this.curId * this.offsetX * this.wrapperSkin.scaleX, 0.2 * speedMult * 1000.0);
        for (i in 0...this.getItemNumber()) {
            var item: { var name: String; var object: h2d.Object<Dynamic>; };
            item = this.getItem(i);
            this.updateItemScale(item, i);
        }
        this.updateData(this.isCurrentSelected(), this.getItem(this.curId).name, null);
        var size: h2d.col.Bounds = this.getItem(this.curId).object.getSize(null);
        this.arrowsOffset = (size.xMax - size.xMin) / 2.0 + this.offsetX / 2.0 + 24.0;
    }
}

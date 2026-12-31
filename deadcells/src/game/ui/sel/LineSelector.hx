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
    public var wrapperSkin: h2d.Object;
    public var canCancel: Bool;
    public var curId: Int;

    public function new(parent: Pkg_libs_Process) {
        this.offsetX = 72;
        super(parent);
        this.curId = 0;
        this.canCancel = true;
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_CTX_UI);
        super.createControlLabel(cast ([{ acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) }, { acts: [16], label: Lang.t.get("Retour", null), cond: () -> this.canCancel }] : Array<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }>));
        this.box = UIBox.drawBoxValidation(0.0, 0.0, false);
        this.root.addChild(this.box);
        this.mask = new h2d.Mask(this.get_widBox(), this.get_heiBox(), this.root);
        this.wrapperSkin = new h2d.Object(this.mask);
        this.wrapperSkin.alpha = 0.0;
        this.createObjects();
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        var zzParent0: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.leftArrow = hSprite;
        this.root.addChild(this.leftArrow);
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var zzParent1: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.rightArrow = hSprite2;
        var rightArrow: HSprite = this.rightArrow;
        rightArrow.rotation = Math.PI;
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
        this.descText.set_textAlign(h2d.Text.Align.MultilineCenter);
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
        var i: Float = 0.0;
        var tw5: Tweenie = this.tw;
        _tween = tw5.create_(function(): Dynamic { return i; }, function(_setV: Dynamic): Void { i = cast(_setV, Float); }, null, 1.0, null, 300.0);
        var t: Tween = _tween;
        var box6: UIBox = this.box;
        box6.scaleX = 0.0;
        box6.scaleY = 0.0;
        _tween.update(() -> {
        var box2: UIBox = this.box;
        var scaleX: Float = i * this.get_pixelScale();
        box2.scaleX = scaleX;
        box2.scaleY = scaleX;
        var box5: UIBox = this.box;
        var box3: UIBox = this.box;
        var x: Float = -(box3.wid + Std.int(box3.padH * box3.get_pixelScale()) * 2 >> 1) * i;
        var box4: UIBox = this.box;
        var value: Float = -(box4.hei + Std.int(box4.padV * box4.get_pixelScale()) * 2 >> 1);
        var value2: Float = i;
        box5.x = x;
        box5.y = value * value2;
        return;
    });
        _tween.end(this.showContent);
    }

    public function get_widBox(): Int {
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        return Std.int(customStageWidth * 0.4);
    }

    public function get_heiBox(): Int {
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        return Std.int(customStageHeight * 0.4);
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

    public function getItem(i: Int): { var name: String; var object: h2d.Object; } {
        return null;
    }

    public function isCurrentSelected(): Bool {
        return false;
    }

    public function updateItemScale(item: { var name: String; var object: h2d.Object; }, index: Int): Void {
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
        var x: Float = -(Std.int(nameText2.get_textWidth() * nameText2.scaleX) >> 1);
        var y: Float = this.box.y + Std.int(this.get_pixelScale() * 10.0);
        nameText3.x = x;
        nameText3.y = y;
        if (desc != null) {
            this.tw.create_(function(): Dynamic { return this.descText.alpha; }, function(_setV: Dynamic): Void { this.descText.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 200.0, false);
            this.descText.set_text(desc);
            var descText2: Text = this.descText;
            var descText3: Text = this.descText;
            var x2: Float = -Std.int(descText3.get_textWidth() * descText3.scaleX) >> 1;
            var y2: Float = this.currentText.y + Std.int(this.get_pixelScale() * 20.0);
            descText2.x = x2;
            descText2.y = y2;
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
        var root: h2d.Layers = this.root;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        root.x = customStageWidth >> 1;
        root.y = customStageHeight >> 1;
        var leftArrow: HSprite = this.leftArrow;
        var pixelScale: Float = this.get_pixelScale();
        leftArrow.scaleX = pixelScale;
        leftArrow.scaleY = pixelScale;
        var rightArrow: HSprite = this.rightArrow;
        var pixelScale2: Float = this.get_pixelScale();
        rightArrow.scaleX = pixelScale2;
        rightArrow.scaleY = pixelScale2;
        this.box.onResize(this.get_widBox(), this.get_heiBox());
        var box4: UIBox = this.box;
        var box2: UIBox = this.box;
        var x: Float = -(box2.wid + Std.int(box2.padH * box2.get_pixelScale()) * 2 >> 1);
        var box3: UIBox = this.box;
        var n: Int = box3.hei + Std.int(box3.padV * box3.get_pixelScale()) * 2 >> 1;
        box4.x = x;
        box4.y = -n;
        this.selectText.onResize();
        this.fbSelect.reflow();
        var fbSelect: FlowBox = this.fbSelect;
        var fbSelectBox: UIBox = this.fbSelect.box;
        var x2: Float = -(fbSelectBox.wid + Std.int(fbSelectBox.padH * fbSelectBox.get_pixelScale()) * 2) >> 1;
        var boxY: Float = this.box.y;
        var fbSelectBox2: UIBox = this.fbSelect.box;
        var y: Float = boxY - (fbSelectBox2.hei + Std.int(fbSelectBox2.padV * fbSelectBox2.get_pixelScale()) * 2) * 0.5 - Std.int(this.get_pixelScale() * 50.0);
        fbSelect.x = x2;
        fbSelect.y = y;
        this.currentText.onResize();
        var currentText3: Text = this.currentText;
        var currentText2: Text = this.currentText;
        var x3: Float = -Std.int(currentText2.get_textWidth() * currentText2.scaleX) >> 1;
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value: Float = customStageHeight2 * 0.1;
        var value2: Int = Std.int(value);
        currentText3.x = x3;
        currentText3.y = value2;
        var descText: Text = this.descText;
        var layoutWidth: Float = this.get_widBox() * 0.8;
        descText.maxWidthWanted = layoutWidth;
        descText.onResize();
        this.descText.onResize();
        this.nameText.onResize();
        this.mask.width = this.get_widBox();
        this.mask.height = this.get_heiBox();
        var mask: h2d.Mask = this.mask;
        mask.x = this.box.x;
        mask.y = this.box.y;
        var wrapperSkin2: h2d.Object = this.wrapperSkin;
        var pixelScale3: Float = this.get_pixelScale();
        wrapperSkin2.scaleX = pixelScale3;
        wrapperSkin2.scaleY = pixelScale3;
        var wrapperSkin3: h2d.Object = this.wrapperSkin;
        var n2: Int = this.get_heiBox() >> 1;
        var customStageHeight3: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var n3: Int = Std.int(customStageHeight3 * 0.1);
        wrapperSkin3.y = n2 + n3;
        this.updatePos(this.curId, cast 0);
    }

    public function controlsUpdate(): Void {
        var isPressedDir: Bool;
        if (this.curId < this.getItemNumber() - 1) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var isDownDir: Bool = controller2.isDownDir(13);
            isPressedDir = isDownDir && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            isPressedDir = controller5.isPressedDir(13);
        }
        if (isPressedDir) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            this.updatePos(this.curId + 1);
            this.cd._setCd(25165824, 0.2 * this.cd.baseFps, false, null);
            var cdRecv1 = this.cd;
            var cdFps1 = this.cd;
            cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
            this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
        }
        var isPressedDir2: Bool;
        if (this.curId > 0) {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var isDownDir2: Bool = controller6.isDownDir(11);
            isPressedDir2 = isDownDir2 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            isPressedDir2 = controller7.isPressedDir(11);
        }
        if (isPressedDir2) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            this.updatePos(this.curId - 1);
            this.cd._setCd(25165824, 0.2 * this.cd.baseFps, false, null);
            var cdRecv2 = this.cd;
            var cdFps2 = this.cd;
            cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
            this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
        }
        var controller8: tool.Controller.ControllerAccess = this.controller;
        var isDownDir3: Bool = controller8.isDownDir(11);
        var flag: Bool;
        if (!isDownDir3) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var isDownDir4: Bool = controller3.isDownDir(13);
            flag = !isDownDir4;
        } else {
            flag = false;
        }
        if (flag) {
            var cd8: Cooldown = this.cd;
            for (item in cd8.cdList) {
                if (item.k == 218103808) {
                    cd8.cdList.remove(item);
                    item.frames = 0.0;
                    item.cb = null;
                    cd8.fastCheck.remove(item.k);
                    break;
                }
            }
        }
        var controller9: tool.Controller.ControllerAccess = this.controller;
        var isPressed: Bool = controller9.isPressed(14);
        if (isPressed) {
            this.validate();
        } else {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var isPressed2: Bool = controller4.isPressed(16);
            if (isPressed2 && this.canCancel) {
                this.close();
            }
        }
    }

    public override function update(): Void {
        super.update();
        if (!this.cd.fastCheck.exists(25165824)) {
            this.controlsUpdate();
        }
        var leftArrow: HSprite = this.leftArrow;
        var x: Float = -Std.int(this.arrowsOffset * this.get_pixelScale()) + Math.cos(this.ftime / 10.0) * 10.0;
        leftArrow.x = x;
        leftArrow.y = 0.0;
        var rightArrow: HSprite = this.rightArrow;
        var x2: Float = Std.int(this.arrowsOffset * this.get_pixelScale()) - Math.cos(this.ftime / 10.0) * 10.0;
        rightArrow.x = x2;
        rightArrow.y = 0.0;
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
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.wrapperSkin.x; }, function(_setV: Dynamic) { var ws: h2d.Object = this.wrapperSkin; ws.x = cast(_setV, Float); }, null, (this.get_widBox() >> 1) - this.curId * this.offsetX * this.wrapperSkin.scaleX, 0.2 * speedMult * 1000.0);
        for (i in 0...this.getItemNumber()) {
            var item: { var name: String; var object: h2d.Object; };
            item = this.getItem(i);
            this.updateItemScale(item, i);
        }
        this.updateData(this.isCurrentSelected(), this.getItem(this.curId).name, null);
        var size: h2d.col.Bounds = this.getItem(this.curId).object.getSize(null);
        this.arrowsOffset = (size.xMax - size.xMin) / 2.0 + this.offsetX / 2.0 + 24.0;
    }
}

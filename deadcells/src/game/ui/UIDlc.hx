// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import steam.Api;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import pr.TitleScreen;
import libs.Cooldown.CdInst;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.SpriteLib.FrameData;

class UIDlc extends Process {
    public var ts: TitleScreen;
    public var controller: tool.Controller.ControllerAccess;
    public var fb: FlowBox;
    public var title: Text;
    public var selection: h2d.ScaleGrid;
    public var dlcs: Array<DLCWindow>;
    public var mask: h2d.Mask;
    public var inter: h2d.Interactive;
    public var fMenu: h2d.Flow;
    public var curDLCId: Int;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;

    public function new(ts: TitleScreen) {
        super(Main.ME);
        this.ts = ts;
        tool.DLC.installMaskCacheDirty = true;
        this.controller = Boot.ME.controller.createAccess("modal", true);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 5, cast 7);
        this.root.addChildAt(this.fb, 0);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(Lang.t.get("Contenu Additionnel",null), null, this.fb, null);
        this.title.set_textAlign(h2d.Text.Align.MultilineCenter);
        var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        nativeArray[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
        nativeArray[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
        this.mask = new h2d.Mask(0, 0, this.fb);
        this.fMenu = new h2d.Flow(this.mask);
        this.selection = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.fMenu.onBeforeReflow = function() {
        var customStageWidth: Int;
        var dlcId: tool.DLCId;
        var sw: DLCWindow;
        var arg0FMenu: h2d.Flow = this.fMenu;
        arg0FMenu.x = 0.0;
        this.fMenu.removeChildren();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        this.mask.width = Std.int((customStageWidth:Float));
        this.fMenu.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var wid: Int = Std.int(this.get_pixelScale() * 220.0);
        var hei: Int = Std.int(this.get_pixelScale() * 220.0);
        this.dlcs = ([] : Array<DLCWindow>);
        var dlcIds: Array<tool.DLCId> = Type.allEnums(tool.DLCId);
        for (i in 0...dlcIds.length) {
            dlcId = dlcIds[i];
            if (!tool.DLC.dlcIsPressHidden(tool.DLC.getCdbIdFromEnum(dlcId))) {
                sw = new DLCWindow(this, wid, hei, dlcId);
                this.fMenu.addChild(sw);
                this.dlcs.push(sw);
            }
        }
        this.fMenu.addChild(this.selection);
        this.fMenu.getProperties(this.selection).set_isAbsolute(true);
    };
        this.boxScroller = UIBox.drawBoxMain(this.mask.width * 0.75, 10.0 * this.get_pixelScale(), 0, 0, 856613, null);
        this.mask.addChild(this.boxScroller);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        var mask: h2d.Object = this.mask;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
        if (mask != null) {
            mask.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.sliderScroller = hSprite;
        this.inter = new h2d.Interactive(0.0, 0.0, this.mask, null);
        this.inter.propagateEvents = true;
        this.inter.onWheel = function(e: hxd.Event) {
        var flag: Bool;
        var flag2: Bool;
        var arg0FMenu: h2d.Flow;
        var x: Float;
        var arg0FMenu2: h2d.Flow;
        var x2: Float;
        var arg0FMenu3: h2d.Flow;
        var x3: Int;
        var arg0FMenu4: h2d.Flow;
        var outerWidth: Int;
        var maskWidth: Int;
        var n: Int;

        var fn: ((Float) -> Void);
        if (this.controller != null) {
            var arg0Controller: tool.Controller.ControllerAccess = this.controller;
            flag = arg0Controller.manualLock || arg0Controller.parent.isLocked || arg0Controller.parent.exclusiveId != null && arg0Controller.parent.exclusiveId != arg0Controller.id || Sys.time() < arg0Controller.parent.suspendTimer;
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        if (!(e.wheelDelta > 0.0 && this.fMenu.x > -this.fMenu.get_outerWidth() + this.mask.width - Std.int(this.get_pixelScale() * 10.0))) {
            flag2 = e.wheelDelta < 1.0 && this.fMenu.x < Std.int(this.get_pixelScale() * 10.0);
        } else {
            flag2 = true;
        }
        if (flag2) {
            var arg0SliderScroller2: HSprite = this.sliderScroller;
            var boxScrollerX: Float = this.boxScroller.x;
            var arg0BoxScroller: UIBox = this.boxScroller;
            var n2: Int = arg0BoxScroller.wid + Std.int(arg0BoxScroller.padH * arg0BoxScroller.get_pixelScale()) * 2;
            var value: Float = -(this.fMenu.x / (this.fMenu.get_outerWidth() - this.mask.width));
            arg0SliderScroller2.x = boxScrollerX + n2 * (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
            if (e.wheelDelta > 0.0) {
                arg0FMenu = this.fMenu;
                x = arg0FMenu.x - Std.int(this.get_pixelScale() * 50.0);
                arg0FMenu.x = x;
            } else {
                if (e.wheelDelta < 1.0) {
                    arg0FMenu2 = this.fMenu;
                    x2 = arg0FMenu2.x + Std.int(this.get_pixelScale() * 50.0);
                    arg0FMenu2.x = x2;
                }
            }
            var fMenuX: Float = this.fMenu.x;
            if (Std.int(this.get_pixelScale() * 10.0) < fMenuX) {
                arg0FMenu3 = this.fMenu;
                x3 = Std.int(this.get_pixelScale() * 10.0);
                arg0FMenu3.x = x3;
            }
            var fMenuX2: Float = this.fMenu.x;
            if (fMenuX2 < -this.fMenu.get_outerWidth() + this.mask.width - Std.int(this.get_pixelScale() * 10.0)) {
                arg0FMenu4 = this.fMenu;
                outerWidth = this.fMenu.get_outerWidth();
                maskWidth = this.mask.width;
                n = Std.int(this.get_pixelScale() * 10.0);
                arg0FMenu4.x = -outerWidth + maskWidth - n;
            }
            var arg0Tw: Tweenie = this.tw;
            var boxScrollerX2: Float = this.boxScroller.x;
            var arg0BoxScroller2: UIBox = this.boxScroller;
            var n3: Int = arg0BoxScroller2.wid + Std.int(arg0BoxScroller2.padH * arg0BoxScroller2.get_pixelScale()) * 2;
            var value2: Float = -(this.fMenu.x / (this.fMenu.get_outerWidth() - this.mask.width));
            var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }

            arg0Tw.createS(this.sliderScroller.x, boxScrollerX2 + n3 * (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2)), TType.TEaseOut, cast(v02, Float));
        }
    };
        this.curDLCId = 0;
        this.onResize();
        var fb2: FlowBox = this.fb;
        var y2: Float = fb2.y;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fb2.y = y2 - customStageHeight;
        this.fControlLabel.alpha = 0.0;

        this.tw.createMs(this.fb.y, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function() {

        this.tw.createMs(this.fControlLabel.alpha, 1.0, 100.0);
    };
    }

    public function select(id: Int, instant: Bool = false): Void {
        var layoutKey: String;
        if (id == this.dlcs.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.dlcs.length - 1;
        }
        if (id != this.curDLCId) {
            Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_click1, 0.5);
        }
        this.curDLCId = id;
        this.tw.completeAll();
        var newX: Float = this.fMenu.x;
        if (this.hasScroll()) {
            var value: Float = this.dlcs[this.curDLCId].x + this.dlcs[this.curDLCId].wid + newX;
            if (this.mask.width - Std.int(this.get_pixelScale() * 10.0) < value) {
                newX = -(this.dlcs[this.curDLCId].x + this.dlcs[this.curDLCId].wid - this.mask.width + Std.int(this.get_pixelScale() * 10.0));
            }
            var value2: Float = this.dlcs[this.curDLCId].x + newX;
            if (value2 < Std.int(this.get_pixelScale() * 10.0)) {
                newX = -(this.dlcs[this.curDLCId].x - Std.int(this.get_pixelScale() * 10.0));
            }
            if (Std.int(this.get_pixelScale() * 10.0) < newX) {
                newX = Std.int(this.get_pixelScale() * 10.0);
            }
            if (newX < -this.fMenu.get_outerWidth() + this.mask.width - Std.int(this.get_pixelScale() * 10.0)) {
                newX = -this.fMenu.get_outerWidth() + this.mask.width - Std.int(this.get_pixelScale() * 10.0);
            }
            if (instant) {
                var fMenu2: h2d.Flow;
                fMenu2 = this.fMenu;
                fMenu2.x = newX;
                var sliderScroller: HSprite;
                sliderScroller = this.sliderScroller;
                var boxScrollerX: Float;
                boxScrollerX = this.boxScroller.x;
                var boxScroller2: UIBox;
                boxScroller2 = this.boxScroller;
                var n: Int;
                n = boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2;
                var value3: Float;
                value3 = -(newX / (this.fMenu.get_outerWidth() - this.mask.width));
                sliderScroller.x = boxScrollerX + n * (value3 < 0.0 ? 0.0 : (value3 > 1.0 ? 1.0 : value3));
            } else {
                var tw2: Tweenie;
                tw2 = this.tw;
                var boxScrollerX2: Float;
                boxScrollerX2 = this.boxScroller.x;
                var boxScroller3: UIBox;
                boxScroller3 = this.boxScroller;
                var n2: Int;
                n2 = boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2;
                var value4: Float;
                value4 = -(newX / (this.fMenu.get_outerWidth() - this.mask.width));
                var v02: Null<Float>;
                layoutKey = "ts_speedCursor";
                v02 = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + layoutKey;
                }

                tw2.createS(this.sliderScroller.x, boxScrollerX2 + n2 * (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4)), TType.TEaseOut, cast(v02, Float));
                var tw3: Tweenie;
                tw3 = this.tw;
                var v03: Null<Float>;
                layoutKey = "ts_speedCursor";
                v03 = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v03 == null) {
                    throw "Castle - GUI : there is no float value for " + layoutKey;
                }

                tw3.createS(this.fMenu.x, newX, TType.TEaseOut, cast(v03, Float));
            }
        } else {
            var fMenu3: h2d.Flow = this.fMenu;
            var x: Int = Std.int(this.mask.width - this.fMenu.get_innerWidth()) >> 1;
            fMenu3.x = x;
        }
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.hasScroll()));
        this.moveSelection();
        this.fControlLabel.reflow();
    }

    public function hasScroll(): Bool {
        return this.fMenu.get_innerWidth() > this.mask.width;
    }

    public function moveSelection(): Void {
        var selection2: h2d.ScaleGrid = this.selection;
        var x: Float = this.dlcs[this.curDLCId].x - Std.int(this.get_pixelScale() * 4.0);
        var y: Float = this.dlcs[this.curDLCId].y - Std.int(this.get_pixelScale() * 4.0);
        selection2.x = x;
        selection2.y = y;
        var selection4: h2d.ScaleGrid = this.selection;
        var wid: Int = this.dlcs[this.curDLCId].wid;
        var n: Int = Std.int(this.get_pixelScale() * 7.0);
        var pixelScale: Float = this.get_pixelScale();
        selection4.set_width(Std.int((wid + n) / pixelScale));
        var selection3: h2d.ScaleGrid = this.selection;
        var hei: Int = this.dlcs[this.curDLCId].hei;
        var n2: Int = Std.int(this.get_pixelScale() * 8.0);
        var pixelScale2: Float = this.get_pixelScale();
        selection3.set_height(Std.int((hei + n2) / pixelScale2));
    }

    public override function blur(sigma: Float = 6.0, gain: Float = 1.0): Void {
        super.blur(sigma, gain);
        this.fControlLabel.set_visible(false);
    }

    public override function unblur(): Void {
        super.unblur();
        this.fControlLabel.set_visible(true);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
    }

    public override function onResize(): Void {
        super.onResize();
        this.fMenu.reflow();
        var fMenu: h2d.Flow = this.fMenu;
        var y: Int = Std.int(this.get_pixelScale() * 3.0);
        fMenu.y = y;
        var outerHeight: Int = this.fMenu.get_outerHeight();
        var n: Int = Std.int(this.get_pixelScale() * 10.0);
        this.mask.height = outerHeight + n;
        var inter2: h2d.Interactive = this.inter;
        var maskWidth: Int = this.mask.width;
        inter2.width = maskWidth;
        var inter3: h2d.Interactive = this.inter;
        var maskHeight: Int = this.mask.height;
        inter3.height = maskHeight;
        this.boxScroller.onResize(this.mask.width * 0.9, 10.0 * this.get_pixelScale());
        var boxScroller3: UIBox = this.boxScroller;
        var maskWidth2: Int = this.mask.width;
        var boxScroller2: UIBox = this.boxScroller;
        var x: Float = maskWidth2 - (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2) >> 1;
        var y2: Float = this.fMenu.y + this.fMenu.get_outerHeight() + Std.int(this.get_pixelScale() * 8.0);
        boxScroller3.x = x;
        boxScroller3.y = y2;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller4: UIBox = this.boxScroller;
        var y3: Float = boxScrollerY + (boxScroller4.hei + Std.int(boxScroller4.padV * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.y = y3;
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var paddingBottom: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.title).paddingBottom = paddingBottom;
        this.title.onResize();
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var fbBox: UIBox = this.fb.box;
        var x2: Float = Std.int(customStageWidth - (fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2)) >> 1;
        var fControlLabelY: Float = this.fControlLabel.y;
        var fbBox2: UIBox = this.fb.box;
        var y4: Int = Std.int(fControlLabelY - (fbBox2.hei + Std.int(fbBox2.padV * fbBox2.get_pixelScale()) * 2)) >> 1;
        fb2.x = x2;
        fb2.y = y4;
        var selection: h2d.ScaleGrid = this.selection;
        var pixelScale2: Float = this.get_pixelScale();
        selection.scaleX = pixelScale2;
        selection.scaleY = pixelScale2;
        this.select(this.curDLCId, true);
    }

    public override function update(): Void {
        super.update();
        if (this.controller == null) {
            return;
        }
        var isPressedDir: Bool;
        if (this.curDLCId < this.dlcs.length - 1) {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var isDownDir: Bool = controller4.isDownDir(13);
            isPressedDir = isDownDir && !this.cd.has("moveLock");
        } else {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            isPressedDir = controller5.isPressedDir(13);
        }
        if (isPressedDir) {
            this.select(this.curDLCId + 1);
            var cdRecv1 = this.cd;
            var cdFps1 = this.cd;
            cdRecv1.setF("moveLock", (this.cd.has("fast") ? 0.06 : 0.2) * cdFps1.baseFps, true, null);
            this.cd.setS("fast", 0.3, true, null);
        }
        var isPressedDir2: Bool;
        if (this.curDLCId > 0) {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var isDownDir2: Bool = controller6.isDownDir(11);
            isPressedDir2 = isDownDir2 && !this.cd.has("moveLock");
        } else {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            isPressedDir2 = controller7.isPressedDir(11);
        }
        if (isPressedDir2) {
            this.select(this.curDLCId - 1);
            var cdRecv2 = this.cd;
            var cdFps2 = this.cd;
            cdRecv2.setF("moveLock", (this.cd.has("fast") ? 0.06 : 0.2) * cdFps2.baseFps, true, null);
            this.cd.setS("fast", 0.3, true, null);
        }
        var controller8: tool.Controller.ControllerAccess = this.controller;
        var isDownDir3: Bool = controller8.isDownDir(13);
        var flag: Bool;
        if (!isDownDir3) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var isDownDir4: Bool = controller2.isDownDir(11);
            flag = !isDownDir4;
        } else {
            flag = false;
        }
        if (flag) {
            this.cd.unset("fast");
        }
        var controller9: tool.Controller.ControllerAccess = this.controller;
        var isPressed: Bool = controller9.isPressed(14);
        var flag2: Bool;
        if (isPressed) {
            var dlcId: tool.DLCId = this.dlcs[this.curDLCId].dlcId;
            var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
            if (installMaskCacheDirty) {
                var installMask: Int;
                installMask = 0;
                var n: Int;
                n = 1;
                for (allEnum in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                        installMask = installMask | n;
                    }
                    n = n << 1;
                }
                tool.DLC.installMask = installMask;
                installMaskCacheDirty = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            switch (dlcId) {
                case RiseOfTheGiant:
                    installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                case Purple:
                    installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
            }
            flag2 = !installMaskCacheDirty;
        } else {
            flag2 = false;
        }
        if (flag2) {
            tool.DLC.showStore(this.dlcs[this.curDLCId].dlcId);
        } else {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var isPressed2: Bool = controller3.isPressed(16);
            if (isPressed2) {
                this.onCancel();
            }
        }
    }

    public function onCancel(): Void {
        Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_back, null);
        this.tw.createMs(this.fControlLabel.alpha, 0.0, 100.0);
        this.tw.createMs(this.fb.y, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        this.ts.onLeavingSaveMenu();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var value: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
        this.selection.alpha = 0.8 + value2;
    }
}

class DLCWindow extends h2d.Layers {
    public var dlcId: tool.DLCId;
    public var wid: Int;
    public var hei: Int;

    public function new(screen: UIDlc, wid: Int, hei: Int, dlcId: tool.DLCId) {
        super(null);
        this.dlcId = dlcId;
        this.wid = wid;
        this.hei = hei;
        var inter: h2d.Interactive = new h2d.Interactive(wid, hei, null, null);
        super.addChild(inter);
        {
        var screenCd: Cooldown = screen.cd;
        var installMask: Int = 281018368 | (Type.enumIndex(dlcId) & 4194303);
        var rtCd = 1.0;
        var cb: (Void -> Void) = function() {
        inter.onMove = function(e: hxd.Event): Void {
        };
        inter.onClick = function(e: hxd.Event): Void {
        };
    };
        var ffloor: Float = Math.ffloor(rtCd * 1000.0);
        ffloor /= 1000.0;
        var getCdObject: CdInst = screenCd._getCdObject(installMask);
        if (!(getCdObject != null && ffloor < getCdObject.frames && false)) {
            if (ffloor <= 0.0) {
                if (getCdObject != null) {
                    screenCd.cdList.remove(getCdObject);
                    getCdObject.frames = 0.0;
                    getCdObject.cb = null;
                    screenCd.fastCheck.remove(getCdObject.k);
                }
            } else {
                screenCd.fastCheck.set(installMask, true);
                if (getCdObject != null) {
                    getCdObject.frames = ffloor;
                } else {
                    screenCd.cdList.push(new CdInst(installMask, ffloor));
                }
            }
            if (cb != null) {
                if (ffloor <= 0.0) {
                    inter.onMove = function(event: hxd.Event): Void {
                    };
                    inter.onClick = function(event: hxd.Event): Void {
                    };
                } else {
                    var getCdObject2: CdInst;
                    getCdObject2 = screenCd._getCdObject(installMask);
                    if (getCdObject2 == null) {
                        throw 'cannot bind onComplete($installMask): cooldown $installMask isn\'t running';
                    }
                    getCdObject2.cb = cb;
                }
            }
        }
        }
        var box: UIBox = UIBox.drawBoxMain(wid, hei, 0, 0, 0, null);
        box.alpha = 0.05;
        super.addChild(box);
        var outlineBox: UIBox = UIBox.drawBoxOutline(wid, hei, 0, 0, 1067633, null);
        super.addChild(outlineBox);
        var pixel: ((Float) -> Int) = screen.pixel;
        var pixelScale: Float = screen.get_pixelScale();
        var isCurSlot: Bool = true;
        var dlcName: String = tool.DLC.getDLCName(dlcId);
        var dlcInfo: { var desc: String; var img: String; var kind: String; } = tool.DLC.getDLCInfo(dlcId);
        var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
        if (installMaskCacheDirty) {
            var installMask = 0;
            var n: Int = 1;
            for (allEnum in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                    installMask = installMask | n;
                }
                n = n << 1;
            }
            tool.DLC.installMask = installMask;
            installMaskCacheDirty = false;
            tool.DLC.installMaskCacheDirty = installMaskCacheDirty;
        }
        switch (dlcId) {
            case RiseOfTheGiant:
                installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
            case Purple:
                installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
        }
        var installedText: String = (installMaskCacheDirty ? ((Lang.t.untranslated("{") : LocaleString).add(Lang.t.get("Installé",null)) : LocaleString).add(Lang.t.untranslated("@AF}")) : ((Lang.t.untranslated("{") : LocaleString).add(dlcInfo.kind) : LocaleString).add(Lang.t.untranslated("@CC}")));
        var tSlot: Text = Assets.makeText(((dlcName : LocaleString).add(Lang.t.untranslated("\n")) : LocaleString).add(installedText), null, true, this);
        tSlot.maxWidthWanted = wid;
        tSlot.onResize();
        tSlot.set_textAlign(h2d.Text.Align.Center);
        var rtY:Float = pixel(3.0);
        tSlot.y = rtY;
        var zzSmooth: Null<Bool> = null;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        super.addChild(line);
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        if (zzSmooth != null) {
            line.smooth = zzSmooth;
        }
        {
        var n2: Int = wid - pixel(6.0);
        var ffloor: Float;
        var bmp2: Float;
        var iPoint: h2d.col.IPoint;
        if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
            var lineFrameData: FrameData = line.frameData;
            line.rawTile.setPosition(lineFrameData.x, lineFrameData.y);
            line.rawTile.setSize(lineFrameData.wid, lineFrameData.hei);
            ffloor = lineFrameData.realX;
            bmp2 = lineFrameData.realY;
            var realWid: Float = lineFrameData.realWid;
            var realHei: Float = lineFrameData.realHei;
            iPoint = new h2d.col.IPoint();
            var rtP = line.pivot;
            if (!rtP.isUndefined && !rtP.usingFactor) {
                iPoint.x = -Std.int(line.pivot.coordX + ffloor);
                iPoint.y = -Std.int(line.pivot.coordY + bmp2);
            } else {
                var rtP = line.pivot;
                if (!rtP.isUndefined && rtP.usingFactor) {
                    iPoint.x = -Std.int(realWid * line.pivot.centerFactorX + ffloor);
                    iPoint.y = -Std.int(realHei * line.pivot.centerFactorY + bmp2);
                }
            }
        } else {
            ffloor = line.rawTile.width;
            bmp2 = line.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var rtP = line.pivot;
            if (!rtP.isUndefined && !rtP.usingFactor) {
                iPoint.x = -Std.int(line.pivot.coordX);
                iPoint.y = -Std.int(line.pivot.coordY);
            } else {
                var rtP = line.pivot;
                if (!rtP.isUndefined && rtP.usingFactor) {
                    iPoint.x = -Std.int(ffloor * line.pivot.centerFactorX);
                    iPoint.y = -Std.int(bmp2 * line.pivot.centerFactorY);
                }
            }
        }
        line.rawTile.dx = iPoint.x;
        line.rawTile.dy = iPoint.y;
        line.scaleX = n2 / line.rawTile.width;
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        ffloor = pixel(3.0);
        var y: Float = tSlot.y + Std.int(tSlot.get_textHeight() * tSlot.scaleY) + pixel(3.0);
        line.x = ffloor;
        line.y = y;
        }
        var imageSlot: h2d.Flow = new h2d.Flow(this);
        imageSlot.set_overflow(true);
        imageSlot.set_maxHeight(hei >> 1);
        imageSlot.set_maxWidth(wid - pixel(4.0));
        imageSlot.set_verticalAlign(h2d.Flow.FlowAlign.Bottom);
        imageSlot.set_padding(pixel(5.0));
        var bmp: h2d.Bitmap = new h2d.Bitmap(Assets.lib.get("atlas/titleScreen.atlas").getTile(dlcInfo.img, 0, 0.0, 0.0, null), imageSlot);
        bmp.alpha = 0.3;
        imageSlot.onAfterReflow = () -> {
        bmp.tile.scaleToSize(imageSlot.get_innerWidth(), imageSlot.get_innerHeight());
        var screenCd: h2d.Bitmap = bmp;
        var cb: Float = screenCd.y + hei / 2.0;
        screenCd.y = cb;
        var bmp2: h2d.Bitmap = bmp;
        var x2: Float = bmp2.x;
        var outerWidth: Int = imageSlot.get_outerWidth();
        var x: Float = x2 + (wid - outerWidth) / 2.0;
        bmp2.x = x;
        return;
    };
        imageSlot.reflow();
        var tDesc: Text = Assets.makeText(dlcInfo.desc, null, false, this);
        var rtMax: Float = wid - pixel(12.0);
        tDesc.maxWidthWanted = rtMax;
        tDesc.onResize();
        tDesc.set_textAlign(h2d.Text.Align.Center);
        var pixel2: Float = pixel(6.0);
        var y2: Float = line.y + pixel(3.0);
        tDesc.x = pixel2;
        tDesc.y = y2;
    }
}

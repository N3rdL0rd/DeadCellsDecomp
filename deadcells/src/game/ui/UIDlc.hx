// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import steam.Api;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import pr.TitleScreen;
import libs.Cooldown.CdInst;
class UIDlc extends Process {
    public var ts: TitleScreen;
    public var controller: tool.Controller.ControllerAccess;
    public var fb: FlowBox;
    public var title: Text;
    public var selection: h2d.TileGroup.ScaleGrid;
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
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "Contenu Additionnel", null), null, this.fb, null);
        this.title.set_textAlign(h2d.Align.MultilineCenter);
        var var30: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        var30[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
        var30[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var30));
        this.mask = new h2d.Mask(0, 0, this.fb);
        this.fMenu = new h2d.Flow(this.mask);
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.fMenu.onBeforeReflow = function() {
        var var36: Int;
        var dlcId: tool.DLCId;
        var sw: DLCWindow;
        var arg0FMenu: h2d.Flow = this.fMenu;
        arg0FMenu.posChanged = true;
        arg0FMenu.x = 0.0;
        this.fMenu.removeChildren();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var36 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var36 = hxd.Window.getInstance().get_width();
        }
        this.mask.width = Std.int((var36:Float));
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
        var var56: Null<Float> = 0.5;
        var var57: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        var mask2: h2d.Object<Dynamic> = this.mask;
        if (var57 == null) {
            var57 = 0.0;
        }
        if (var56 == null) {
            var56 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
        if (mask2 != null) {
            mask2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var56, Float);
        pivot2.centerFactorY = cast(var57, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.sliderScroller = hSprite;
        this.inter = new h2d.Interactive(0.0, 0.0, this.mask, null);
        this.inter.propagateEvents = true;
        this.inter.onWheel = function(e: hxd.Event) {
        var var53: Bool;
        var var20: Bool;
        var arg0FMenu: h2d.Flow;
        var var108: Float;
        var arg0FMenu2: h2d.Flow;
        var var120: Float;
        var arg0FMenu3: h2d.Flow;
        var var135: Int;
        var arg0FMenu4: h2d.Flow;
        var outerWidth: Int;
        var maskWidth: Int;
        var var163: Int;

        var var40: ((Float) -> Void);
        if (this.controller != null) {
            var arg0Controller: tool.Controller.ControllerAccess = this.controller;
            var53 = arg0Controller.manualLock || arg0Controller.parent.isLocked || arg0Controller.parent.exclusiveId != null && arg0Controller.parent.exclusiveId != arg0Controller.id || Sys.time() < arg0Controller.parent.suspendTimer;
        } else {
            var53 = true;
        }
        if (var53) {
            return;
        }
        if (!(e.wheelDelta > 0.0 && this.fMenu.x > -this.fMenu.get_outerWidth() + this.mask.width - Std.int(this.get_pixelScale() * 10.0))) {
            var20 = e.wheelDelta < 1.0 && this.fMenu.x < Std.int(this.get_pixelScale() * 10.0);
        } else {
            var20 = true;
        }
        if (var20) {
            var arg0SliderScroller2: HSprite = this.sliderScroller;
            var boxScrollerX: Float = this.boxScroller.x;
            var arg0BoxScroller: UIBox = this.boxScroller;
            var var83: Int = arg0BoxScroller.wid + Std.int(arg0BoxScroller.padH * arg0BoxScroller.get_pixelScale()) * 2;
            var var93: Float = -(this.fMenu.x / (this.fMenu.get_outerWidth() - this.mask.width));
            arg0SliderScroller2.posChanged = true;
            arg0SliderScroller2.x = boxScrollerX + var83 * (var93 < 0.0 ? 0.0 : (var93 > 1.0 ? 1.0 : var93));
            if (e.wheelDelta > 0.0) {
                arg0FMenu = this.fMenu;
                var108 = arg0FMenu.x - Std.int(this.get_pixelScale() * 50.0);
                arg0FMenu.posChanged = true;
                arg0FMenu.x = var108;
            } else {
                if (e.wheelDelta < 1.0) {
                    arg0FMenu2 = this.fMenu;
                    var120 = arg0FMenu2.x + Std.int(this.get_pixelScale() * 50.0);
                    arg0FMenu2.posChanged = true;
                    arg0FMenu2.x = var120;
                }
            }
            var fMenuX: Float = this.fMenu.x;
            if (Std.int(this.get_pixelScale() * 10.0) < fMenuX) {
                arg0FMenu3 = this.fMenu;
                var135 = Std.int(this.get_pixelScale() * 10.0);
                arg0FMenu3.posChanged = true;
                arg0FMenu3.x = var135;
            }
            var fMenuX2: Float = this.fMenu.x;
            if (fMenuX2 < -this.fMenu.get_outerWidth() + this.mask.width - Std.int(this.get_pixelScale() * 10.0)) {
                arg0FMenu4 = this.fMenu;
                outerWidth = this.fMenu.get_outerWidth();
                maskWidth = this.mask.width;
                var163 = Std.int(this.get_pixelScale() * 10.0);
                arg0FMenu4.posChanged = true;
                arg0FMenu4.x = -outerWidth + maskWidth - var163;
            }
            var arg0Tw: Tweenie = this.tw;
            var boxScrollerX2: Float = this.boxScroller.x;
            var arg0BoxScroller2: UIBox = this.boxScroller;
            var var178: Int = arg0BoxScroller2.wid + Std.int(arg0BoxScroller2.padH * arg0BoxScroller2.get_pixelScale()) * 2;
            var var187: Float = -(this.fMenu.x / (this.fMenu.get_outerWidth() - this.mask.width));
            var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }




            var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.sliderScroller.x; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.x = cast(_setV, Float);
        }, null, boxScrollerX2 + var178 * (var187 < 0.0 ? 0.0 : (var187 > 1.0 ? 1.0 : var187)), TType.TEaseOut, cast(v02, Float) * 1000.0);
        }
    };
        this.curDLCId = 0;
        this.onResize();
        var fb2: FlowBox = this.fb;
        var y2: Float = fb2.y;
        var var153: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fb2.posChanged = true;
        fb2.y = y2 - var153;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;





        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    }, null, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
        _tween.onEnd = function() {

        var arg0Tw: Tweenie = this.tw;




        var _tween: Tween = Tweenie.inlineL357(arg0Tw, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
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
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.curDLCId = id;
        this.tw.completeAll();
        var newX: Float = this.fMenu.x;
        if (this.hasScroll()) {
            var var75: Float = this.dlcs[this.curDLCId].x + this.dlcs[this.curDLCId].wid + newX;
            if (this.mask.width - Std.int(this.get_pixelScale() * 10.0) < var75) {
                newX = -(this.dlcs[this.curDLCId].x + this.dlcs[this.curDLCId].wid - this.mask.width + Std.int(this.get_pixelScale() * 10.0));
            }
            var var113: Float = this.dlcs[this.curDLCId].x + newX;
            if (var113 < Std.int(this.get_pixelScale() * 10.0)) {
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
                fMenu2.posChanged = true;
                fMenu2.x = newX;
                var sliderScroller2: HSprite;
                sliderScroller2 = this.sliderScroller;
                var boxScrollerX: Float;
                boxScrollerX = this.boxScroller.x;
                var boxScroller2: UIBox;
                boxScroller2 = this.boxScroller;
                var var180: Int;
                var180 = boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2;
                var var187: Float;
                var187 = -(newX / (this.fMenu.get_outerWidth() - this.mask.width));
                sliderScroller2.posChanged = true;
                sliderScroller2.x = boxScrollerX + var180 * (var187 < 0.0 ? 0.0 : (var187 > 1.0 ? 1.0 : var187));
            } else {
                var tw2: Tweenie;
                tw2 = this.tw;
                var boxScrollerX2: Float;
                boxScrollerX2 = this.boxScroller.x;
                var boxScroller3: UIBox;
                boxScroller3 = this.boxScroller;
                var var205: Int;
                var205 = boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2;
                var var213: Float;
                var213 = -(newX / (this.fMenu.get_outerWidth() - this.mask.width));
                var v02: Null<Float>;
                layoutKey = "ts_speedCursor";
                v02 = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + layoutKey;
                }
                

                
                

                

                var _tween: Tween;
                _tween = tw2.create_(function(): Dynamic { return this.sliderScroller.x; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.x = cast(_setV, Float);
    }, null, boxScrollerX2 + var205 * (var213 < 0.0 ? 0.0 : (var213 > 1.0 ? 1.0 : var213)), TType.TEaseOut, cast(v02, Float) * 1000.0);
                var tw3: Tweenie;
                tw3 = this.tw;
                var v03: Null<Float>;
                layoutKey = "ts_speedCursor";
                v03 = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v03 == null) {
                    throw "Castle - GUI : there is no float value for " + layoutKey;
                }
                

                
                

                

                _tween = tw3.create_(function(): Dynamic { return this.fMenu.x; }, function(_setV: Dynamic) {
        var arg0FMenu: h2d.Flow = this.fMenu;
        arg0FMenu.posChanged = true;
        arg0FMenu.x = cast(_setV, Float);
    }, null, newX, TType.TEaseOut, cast(v03, Float) * 1000.0);
            }
        } else {
            var fMenu3: h2d.Flow = this.fMenu;
            var var256: Int = Std.int(this.mask.width - this.fMenu.get_innerWidth()) >> 1;
            fMenu3.posChanged = true;
            fMenu3.x = var256;
        }
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.hasScroll()));
        this.moveSelection();
        this.fControlLabel.reflow();
    }

    public function hasScroll(): Bool {
        return this.fMenu.get_innerWidth() > this.mask.width;
    }

    public function moveSelection(): Void {
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        var var23: Float = this.dlcs[this.curDLCId].x - Std.int(this.get_pixelScale() * 4.0);
        var var34: Float = this.dlcs[this.curDLCId].y - Std.int(this.get_pixelScale() * 4.0);
        selection2.posChanged = true;
        selection2.x = var23;
        selection2.posChanged = true;
        selection2.y = var34;
        var selection4: h2d.TileGroup.ScaleGrid = this.selection;
        var wid2: Int = this.dlcs[this.curDLCId].wid;
        var var19: Int = Std.int(this.get_pixelScale() * 7.0);
        var pixelScale: Float = this.get_pixelScale();
        selection4.set_width(Std.int((wid2 + var19) / pixelScale));
        var selection3: h2d.TileGroup.ScaleGrid = this.selection;
        var hei2: Int = this.dlcs[this.curDLCId].hei;
        var var20: Int = Std.int(this.get_pixelScale() * 8.0);
        var pixelScale2: Float = this.get_pixelScale();
        selection3.set_height(Std.int((hei2 + var20) / pixelScale2));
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
        var fMenu2: h2d.Flow = this.fMenu;
        var var6: Int = Std.int(this.get_pixelScale() * 3.0);
        fMenu2.posChanged = true;
        fMenu2.y = var6;
        var outerHeight: Int = this.fMenu.get_outerHeight();
        var var9: Int = Std.int(this.get_pixelScale() * 10.0);
        this.mask.height = outerHeight + var9;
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
        var var72: Float = maskWidth2 - (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2) >> 1;
        var var82: Float = this.fMenu.y + this.fMenu.get_outerHeight() + Std.int(this.get_pixelScale() * 8.0);
        boxScroller3.posChanged = true;
        boxScroller3.x = var72;
        boxScroller3.posChanged = true;
        boxScroller3.y = var82;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller4: UIBox = this.boxScroller;
        var var106: Float = boxScrollerY + (boxScroller4.hei + Std.int(boxScroller4.padV * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.y = var106;
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var var118: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.title).paddingBottom = var118;
        this.title.onResize();
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        var var125: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var fbBox: UIBox = this.fb.box;
        var var141: Float = Std.int(var125 - (fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2)) >> 1;
        var fControlLabelY: Float = this.fControlLabel.y;
        var fbBox2: UIBox = this.fb.box;
        var var157: Int = Std.int(fControlLabelY - (fbBox2.hei + Std.int(fbBox2.padV * fbBox2.get_pixelScale()) * 2)) >> 1;
        fb2.posChanged = true;
        fb2.x = var141;
        fb2.posChanged = true;
        fb2.y = var157;
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        var pixelScale2: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale2;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale2;
        this.select(this.curDLCId, true);
    }

    public override function update(): Void {
        super.update();
        if (this.controller == null) {
            return;
        }
        var var143: Bool;
        if (this.curDLCId < this.dlcs.length - 1) {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var138: Bool = controller4.isDownDir(13);
            var143 = var138 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var143 = controller5.isPressedDir(13);
        }
        if (var143) {
            this.select(this.curDLCId + 1);
            var cdRecv1 = this.cd;
            var cdFps1 = this.cd;
            cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
            this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
        }
        var var451: Bool;
        if (this.curDLCId > 0) {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var var444: Bool = controller6.isDownDir(11);
            var451 = var444 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            var451 = controller7.isPressedDir(11);
        }
        if (var451) {
            this.select(this.curDLCId - 1);
            var cdRecv2 = this.cd;
            var cdFps2 = this.cd;
            cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
            this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
        }
        var controller8: tool.Controller.ControllerAccess = this.controller;
        var var760: Bool = controller8.isDownDir(13);
        var var862: Bool;
        if (!var760) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var var859: Bool = controller2.isDownDir(11);
            var862 = !var859;
        } else {
            var862 = false;
        }
        if (var862) {
            var cd6: Cooldown = this.cd;
            for (var869 in cd6.cdList) {
                if (var869.k == 218103808) {
                    cd6.cdList.remove(var869);
                    var869.frames = 0.0;
                    var869.cb = null;
                    cd6.fastCheck.remove(var869.k);
                    break;
                }
            }
        }
        var controller9: tool.Controller.ControllerAccess = this.controller;
        var var958: Bool = controller9.isPressed(14);
        var var1013: Bool;
        if (var958) {
            var dlcId2: tool.DLCId = this.dlcs[this.curDLCId].dlcId;
            var var967: Bool = tool.DLC.installMaskCacheDirty;
            if (var967) {
                var var968: Int;
                var968 = 0;
                var var969: Int;
                var969 = 1;
                for (var48 in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(var48))) {
                        var968 = var968 | var969;
                    }
                    var969 = var969 << 1;
                }
                tool.DLC.installMask = var968;
                var967 = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            switch (dlcId2) {
                case RiseOfTheGiant:
                    var967 = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    var967 = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    var967 = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    var967 = tool.DLC.installMask & 8 != 0;
                case Purple:
                    var967 = tool.DLC.installMask & 16 != 0;
            }
            var1013 = !var967;
        } else {
            var1013 = false;
        }
        if (var1013) {
            tool.DLC.showStore(this.dlcs[this.curDLCId].dlcId);
        } else {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var1100: Bool = controller3.isPressed(16);
            if (var1100) {
                this.onCancel();
            }
        }
    }

    public function onCancel(): Void {
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(var1: Dynamic): Void { this.fControlLabel.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
        this.tw.create_(function(): Dynamic { return this.fb.y; }, function(var1: Dynamic): Void {
            var fb3: FlowBox = this.fb;
            fb3.posChanged = true;
            fb3.y = cast(var1, Float);
        }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        this.ts.onLeavingSaveMenu();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var15: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var var19: Float = 0.2 * Math.cos(var15 * cast(v02, Float));
        this.selection.alpha = 0.8 + var19;
    }
}

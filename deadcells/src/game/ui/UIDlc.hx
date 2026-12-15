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
        var var153: Int;
        var var159: (Void -> Float);
        var var71: ((Float) -> Void);
        var var167: Int;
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
        var30[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: null };
        var30[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var30));
        this.mask = new h2d.Mask(0, 0, this.fb);
        this.fMenu = new h2d.Flow(this.mask);
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null);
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
        this.mask.width = Std.int(var36);
        this.fMenu.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var wid: Int = Std.int(this.get_pixelScale() * 220.0);
        var hei: Int = Std.int(this.get_pixelScale() * 220.0);
        this.dlcs = ([] : Array<DLCWindow>);
        var dlcIds: Array<Dynamic> = Type.allEnums(tool.DLCId);
        var dlcIdsLength: Int = dlcIds.length;
        for (i in 0...dlcIdsLength) {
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
        var mask2: h2d.Mask = this.mask;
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
        var zzSmooth0: Null<Bool> = null;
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
        var var191: (Void -> Float);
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
            var var38: (Void -> Dynamic) = () -> this.sliderScroller.x;
            if (var38 == null) {
                var191 = null;
            } else {
                var191 = () -> cast(var38(), Float);
            }
            var var39: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.x = cast(_setV, Float);
        };
            var40 = var39;
            var _tween: Tween = arg0Tw.create_(var191, var40, null, boxScrollerX2 + var178 * (var187 < 0.0 ? 0.0 : (var187 > 1.0 ? 1.0 : var187)), TType.TEaseOut, cast(v02, Float) * 1000.0);
        }
    };
        this.curDLCId = 0;
        this.onResize();
        var fb2: FlowBox = this.fb;
        var y2: Float = fb2.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var153 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var153 = hxd.Window.getInstance().get_height();
        }
        fb2.posChanged = true;
        fb2.y = y2 - var153;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var var69: (Void -> Dynamic) = () -> this.fb.y;
        if (var69 == null) {
            var159 = null;
        } else {
            var159 = () -> cast(var69(), Float);
        }
        var var70: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var71 = var70;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var167 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var167 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = tw2.create_(var159, var71, null, fbY + var167, TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.fControlLabel.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, 100.0);
    };
    }

    public function select(id: Int, instant: Bool = false): Void {
        var fMenu2: h2d.Flow;
        var sliderScroller2: HSprite;
        var boxScrollerX: Float;
        var boxScroller2: UIBox;
        var var180: Int;
        var var187: Float;
        var tw2: Tweenie;
        var boxScrollerX2: Float;
        var boxScroller3: UIBox;
        var var205: Int;
        var var213: Float;
        var v02: Null<Float>;
        var var53: (Void -> Dynamic);
        var var218: (Void -> Float);
        var var54: ((Dynamic) -> Void);
        var var55: ((Float) -> Void);
        var _tween: Tween;
        var tw3: Tweenie;
        var v03: Null<Float>;
        var var238: (Void -> Dynamic);
        var var239: (Void -> Float);
        var var240: ((Dynamic) -> Void);
        var var241: ((Float) -> Void);
        if (id == this.dlcs.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.dlcs.length - 1;
        }
        if (id != this.curDLCId) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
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
                fMenu2 = this.fMenu;
                fMenu2.posChanged = true;
                fMenu2.x = newX;
                sliderScroller2 = this.sliderScroller;
                boxScrollerX = this.boxScroller.x;
                boxScroller2 = this.boxScroller;
                var180 = boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2;
                var187 = -(newX / (this.fMenu.get_outerWidth() - this.mask.width));
                sliderScroller2.posChanged = true;
                sliderScroller2.x = boxScrollerX + var180 * (var187 < 0.0 ? 0.0 : (var187 > 1.0 ? 1.0 : var187));
            } else {
                tw2 = this.tw;
                boxScrollerX2 = this.boxScroller.x;
                boxScroller3 = this.boxScroller;
                var205 = boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2;
                var213 = -(newX / (this.fMenu.get_outerWidth() - this.mask.width));
                v02 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                }
                var53 = () -> this.sliderScroller.x;
                if (var53 == null) {
                    var218 = null;
                } else {
                    var218 = () -> cast(var53(), Float);
                }
                var54 = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.x = cast(_setV, Float);
    };
                var55 = var54;
                _tween = tw2.create_(var218, var55, null, boxScrollerX2 + var205 * (var213 < 0.0 ? 0.0 : (var213 > 1.0 ? 1.0 : var213)), TType.TEaseOut, cast(v02, Float) * 1000.0);
                tw3 = this.tw;
                v03 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v03 == null) {
                    throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                }
                var238 = () -> this.fMenu.x;
                if (var238 == null) {
                    var239 = null;
                } else {
                    var239 = () -> cast(var238(), Float);
                }
                var240 = function(_setV: Dynamic) {
        var arg0FMenu: h2d.Flow = this.fMenu;
        arg0FMenu.posChanged = true;
        arg0FMenu.x = cast(_setV, Float);
    };
                var241 = var240;
                _tween = tw3.create_(var239, var241, null, newX, TType.TEaseOut, cast(v03, Float) * 1000.0);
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
        var var125: Int;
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
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var125 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var125 = hxd.Window.getInstance().get_width();
        }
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
        var parent2: tool.Controller;
        var var84: Int;
        var var92: Bool;
        var var96: Int;
        var var20: Bool;
        var var108: Int;
        var var22: Bool;
        var var118: Bool;
        var var138: Bool;
        var var143: Bool;
        var parent3: tool.Controller;
        var var185: Int;
        var var195: Bool;
        var var199: Int;
        var var209: Bool;
        var var213: Int;
        var var25: Bool;
        var var223: Bool;
        var var277: CdInst;
        var var326: CdInst;
        var parent4: tool.Controller;
        var var385: Int;
        var var395: Bool;
        var var399: Int;
        var var409: Bool;
        var var413: Int;
        var var423: Bool;
        var var424: Bool;
        var var444: Bool;
        var var451: Bool;
        var parent5: tool.Controller;
        var var493: Int;
        var var503: Bool;
        var var507: Int;
        var var517: Bool;
        var var521: Int;
        var var35: Bool;
        var var531: Bool;
        var var594: CdInst;
        var var644: CdInst;
        var var701: Int;
        var var711: Bool;
        var var715: Int;
        var var725: Bool;
        var var729: Int;
        var var739: Bool;
        var var740: Bool;
        var var760: Bool;
        var parent7: tool.Controller;
        var var802: Int;
        var var812: Bool;
        var var816: Int;
        var var825: Bool;
        var var829: Int;
        var var38: Bool;
        var var839: Bool;
        var var859: Bool;
        var var862: Bool;
        var cdList2: Array<CdInst>;
        var k2: Int;
        var var920: Int;
        var var930: Bool;
        var var934: Int;
        var var944: Bool;
        var var948: Int;
        var var41: Bool;
        var var958: Bool;
        var var968: Int;
        var var969: Int;
        var var1013: Bool;
        var parent9: tool.Controller;
        var var1062: Int;
        var var1072: Bool;
        var var1076: Int;
        var var1086: Bool;
        var var1090: Int;
        var var50: Bool;
        var var1100: Bool;
        super.update();
        if (this.controller == null) {
            return;
        }
        if (this.curDLCId < this.dlcs.length - 1) {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                parent2 = controller4.parent;
                if (!parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13]) && !parent2.padIsDown(parent2.get_bindings().padC[13])) {
                    var84 = parent2.get_bindings().primary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var84 >= 0) {
                        var92 = hxd.Key.isDown(var84);
                    } else {
                        var92 = false;
                    }
                    if (!var92) {
                        var96 = parent2.get_bindings().secondary[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var96 >= 0) {
                            var20 = hxd.Key.isDown(var96);
                        } else {
                            var20 = false;
                        }
                    } else {
                        var20 = true;
                    }
                    if (!var20) {
                        var108 = parent2.get_bindings().third[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var108 >= 0) {
                            var22 = hxd.Key.isDown(var108);
                        } else {
                            var22 = false;
                        }
                        var118 = var22;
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
                parent3 = controller5.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[13]) && !parent3.padIsPressed(parent3.get_bindings().padB[13]) && !parent3.padIsPressed(parent3.get_bindings().padC[13])) {
                    var185 = parent3.get_bindings().primary[13];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var185 >= 0) {
                        var195 = hxd.Key.isPressed(var185);
                    } else {
                        var195 = false;
                    }
                    if (!var195) {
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
                        var213 = parent3.get_bindings().third[13];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var213 >= 0) {
                            var25 = hxd.Key.isPressed(var213);
                        } else {
                            var25 = false;
                        }
                        var223 = var25;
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
            this.select(this.curDLCId + 1);
            var cd2: Cooldown = this.cd;
            var var257: Float = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
            var var31: CdInst = cd2._getCdObject(54525952);
            if (var31 == null || !(var257 < var31.frames) || !false) {
                if (var257 <= 0.0) {
                    if (var31 != null) {
                        cd2.cdList.remove(var31);
                        var31.frames = 0.0;
                        var31.cb = null;
                        cd2.fastCheck.remove(var31.k);
                    }
                } else {
                    cd2.fastCheck.set(54525952, true);
                    if (var31 != null) {
                        var31.frames = var257;
                    } else {
                        cd2.cdList.push(new CdInst(54525952, var257));
                    }
                }
                var zzCb0: (Void -> Dynamic) = null;
                if (zzCb0 != null) {
                    if (var257 <= 0.0) {
                        (zzCb0 : () -> Dynamic)();
                    } else {
                        var277 = cd2._getCdObject(54525952);
                        if (var277 == null) {
                            throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                        }
                        var277.cb = null;
                    }
                }
            }
            var cd3: Cooldown = this.cd;
            var var302: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var var305: CdInst = cd3._getCdObject(218103808);
            if (var305 == null || !(var302 < var305.frames) || !false) {
                if (var302 <= 0.0) {
                    if (var305 != null) {
                        cd3.cdList.remove(var305);
                        var305.frames = 0.0;
                        var305.cb = null;
                        cd3.fastCheck.remove(var305.k);
                    }
                } else {
                    cd3.fastCheck.set(218103808, true);
                    if (var305 != null) {
                        var305.frames = var302;
                    } else {
                        cd3.cdList.push(new CdInst(218103808, var302));
                    }
                }
                var zzCb1: (Void -> Dynamic) = null;
                if (zzCb1 != null) {
                    if (var302 <= 0.0) {
                        (zzCb1 : () -> Dynamic)();
                    } else {
                        var326 = cd3._getCdObject(218103808);
                        if (var326 == null) {
                            throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                        }
                        var326.cb = null;
                    }
                }
            }
        }
        if (this.curDLCId > 0) {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                parent4 = controller6.parent;
                if (!parent4.padIsDown(parent4.get_bindings().padA[11]) && !parent4.padIsDown(parent4.get_bindings().padB[11]) && !parent4.padIsDown(parent4.get_bindings().padC[11])) {
                    var385 = parent4.get_bindings().primary[11];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var385 >= 0) {
                        var395 = hxd.Key.isDown(var385);
                    } else {
                        var395 = false;
                    }
                    if (!var395) {
                        var399 = parent4.get_bindings().secondary[11];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var399 >= 0) {
                            var409 = hxd.Key.isDown(var399);
                        } else {
                            var409 = false;
                        }
                    } else {
                        var409 = true;
                    }
                    if (!var409) {
                        var413 = parent4.get_bindings().third[11];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var413 >= 0) {
                            var423 = hxd.Key.isDown(var413);
                        } else {
                            var423 = false;
                        }
                        var424 = var423;
                    } else {
                        var424 = true;
                    }
                } else {
                    var424 = true;
                }
                var444 = var424 || parent4.padIsDown(parent4.defaultInputsForDir(11)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(11)[1]);
            } else {
                var444 = false;
            }
            var451 = var444 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                parent5 = controller7.parent;
                if (!parent5.padIsPressed(parent5.get_bindings().padA[11]) && !parent5.padIsPressed(parent5.get_bindings().padB[11]) && !parent5.padIsPressed(parent5.get_bindings().padC[11])) {
                    var493 = parent5.get_bindings().primary[11];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var493 >= 0) {
                        var503 = hxd.Key.isPressed(var493);
                    } else {
                        var503 = false;
                    }
                    if (!var503) {
                        var507 = parent5.get_bindings().secondary[11];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var507 >= 0) {
                            var517 = hxd.Key.isPressed(var507);
                        } else {
                            var517 = false;
                        }
                    } else {
                        var517 = true;
                    }
                    if (!var517) {
                        var521 = parent5.get_bindings().third[11];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var521 >= 0) {
                            var35 = hxd.Key.isPressed(var521);
                        } else {
                            var35 = false;
                        }
                        var531 = var35;
                    } else {
                        var531 = true;
                    }
                } else {
                    var531 = true;
                }
                var451 = var531 || parent5.padIsPressed(parent5.defaultInputsForDir(11)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(11)[1]);
            } else {
                var451 = false;
            }
        }
        if (var451) {
            this.select(this.curDLCId - 1);
            var cd4: Cooldown = this.cd;
            var var570: Float = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
            var var573: CdInst = cd4._getCdObject(54525952);
            if (var573 == null || !(var570 < var573.frames) || !false) {
                if (var570 <= 0.0) {
                    if (var573 != null) {
                        cd4.cdList.remove(var573);
                        var573.frames = 0.0;
                        var573.cb = null;
                        cd4.fastCheck.remove(var573.k);
                    }
                } else {
                    cd4.fastCheck.set(54525952, true);
                    if (var573 != null) {
                        var573.frames = var570;
                    } else {
                        cd4.cdList.push(new CdInst(54525952, var570));
                    }
                }
                var zzCb2: (Void -> Dynamic) = null;
                if (zzCb2 != null) {
                    if (var570 <= 0.0) {
                        (zzCb2 : () -> Dynamic)();
                    } else {
                        var594 = cd4._getCdObject(54525952);
                        if (var594 == null) {
                            throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                        }
                        var594.cb = null;
                    }
                }
            }
            var cd5: Cooldown = this.cd;
            var var620: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var var623: CdInst = cd5._getCdObject(218103808);
            if (var623 == null || !(var620 < var623.frames) || !false) {
                if (var620 <= 0.0) {
                    if (var623 != null) {
                        cd5.cdList.remove(var623);
                        var623.frames = 0.0;
                        var623.cb = null;
                        cd5.fastCheck.remove(var623.k);
                    }
                } else {
                    cd5.fastCheck.set(218103808, true);
                    if (var623 != null) {
                        var623.frames = var620;
                    } else {
                        cd5.cdList.push(new CdInst(218103808, var620));
                    }
                }
                var zzCb3: (Void -> Dynamic) = null;
                if (zzCb3 != null) {
                    if (var620 <= 0.0) {
                        (zzCb3 : () -> Dynamic)();
                    } else {
                        var644 = cd5._getCdObject(218103808);
                        if (var644 == null) {
                            throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                        }
                        var644.cb = null;
                    }
                }
            }
        }
        var controller8: tool.Controller.ControllerAccess = this.controller;
        if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
            var parent6: tool.Controller = controller8.parent;
            if (!parent6.padIsDown(parent6.get_bindings().padA[13]) && !parent6.padIsDown(parent6.get_bindings().padB[13]) && !parent6.padIsDown(parent6.get_bindings().padC[13])) {
                var701 = parent6.get_bindings().primary[13];
                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var701 >= 0) {
                    var711 = hxd.Key.isDown(var701);
                } else {
                    var711 = false;
                }
                if (!var711) {
                    var715 = parent6.get_bindings().secondary[13];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var715 >= 0) {
                        var725 = hxd.Key.isDown(var715);
                    } else {
                        var725 = false;
                    }
                } else {
                    var725 = true;
                }
                if (!var725) {
                    var729 = parent6.get_bindings().third[13];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var729 >= 0) {
                        var739 = hxd.Key.isDown(var729);
                    } else {
                        var739 = false;
                    }
                    var740 = var739;
                } else {
                    var740 = true;
                }
            } else {
                var740 = true;
            }
            var760 = var740 || parent6.padIsDown(parent6.defaultInputsForDir(13)[0]) || parent6.padIsDown(parent6.defaultInputsForDir(13)[1]);
        } else {
            var760 = false;
        }
        if (!var760) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent7 = controller2.parent;
                if (!parent7.padIsDown(parent7.get_bindings().padA[11]) && !parent7.padIsDown(parent7.get_bindings().padB[11]) && !parent7.padIsDown(parent7.get_bindings().padC[11])) {
                    var802 = parent7.get_bindings().primary[11];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var802 >= 0) {
                        var812 = hxd.Key.isDown(var802);
                    } else {
                        var812 = false;
                    }
                    if (!var812) {
                        var816 = parent7.get_bindings().secondary[11];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var816 >= 0) {
                            var825 = hxd.Key.isDown(var816);
                        } else {
                            var825 = false;
                        }
                    } else {
                        var825 = true;
                    }
                    if (!var825) {
                        var829 = parent7.get_bindings().third[11];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var829 >= 0) {
                            var38 = hxd.Key.isDown(var829);
                        } else {
                            var38 = false;
                        }
                        var839 = var38;
                    } else {
                        var839 = true;
                    }
                } else {
                    var839 = true;
                }
                var859 = var839 || parent7.padIsDown(parent7.defaultInputsForDir(11)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(11)[1]);
            } else {
                var859 = false;
            }
            var862 = !var859;
        } else {
            var862 = false;
        }
        if (var862) {
            var cd6: Cooldown = this.cd;
            for (var869 in cd6.cdList) {
                if (var869.k == 218103808) {
                    cdList2 = cast cd6.cdList;
                    cd6.cdList.remove(var869);
                    var869.frames = 0.0;
                    var869.cb = null;
                    k2 = var869.k;
                    cd6.fastCheck.remove(var869.k);
                    break;
                }
            }
        }
        var controller9: tool.Controller.ControllerAccess = this.controller;
        if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
            var parent8: tool.Controller = controller9.parent;
            if (!parent8.padIsPressed(parent8.get_bindings().padA[14]) && !parent8.padIsPressed(parent8.get_bindings().padB[14]) && !parent8.padIsPressed(parent8.get_bindings().padC[14])) {
                var920 = parent8.get_bindings().primary[14];
                if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var920 >= 0) {
                    var930 = hxd.Key.isPressed(var920);
                } else {
                    var930 = false;
                }
                if (!var930) {
                    var934 = parent8.get_bindings().secondary[14];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var934 >= 0) {
                        var944 = hxd.Key.isPressed(var934);
                    } else {
                        var944 = false;
                    }
                } else {
                    var944 = true;
                }
                if (!var944) {
                    var948 = parent8.get_bindings().third[14];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var948 >= 0) {
                        var41 = hxd.Key.isPressed(var948);
                    } else {
                        var41 = false;
                    }
                    var958 = var41;
                } else {
                    var958 = true;
                }
            } else {
                var958 = true;
            }
        } else {
            var958 = false;
        }
        if (var958) {
            var dlcId2: tool.DLCId = this.dlcs[this.curDLCId].dlcId;
            var var967: Bool = tool.DLC.installMaskCacheDirty;
            if (var967) {
                var968 = 0;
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
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent9 = controller3.parent;
                if (!parent9.padIsPressed(parent9.get_bindings().padA[16]) && !parent9.padIsPressed(parent9.get_bindings().padB[16]) && !parent9.padIsPressed(parent9.get_bindings().padC[16])) {
                    var1062 = parent9.get_bindings().primary[16];
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1062 >= 0) {
                        var1072 = hxd.Key.isPressed(var1062);
                    } else {
                        var1072 = false;
                    }
                    if (!var1072) {
                        var1076 = parent9.get_bindings().secondary[16];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1076 >= 0) {
                            var1086 = hxd.Key.isPressed(var1076);
                        } else {
                            var1086 = false;
                        }
                    } else {
                        var1086 = true;
                    }
                    if (!var1086) {
                        var1090 = parent9.get_bindings().third[16];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1090 >= 0) {
                            var50 = hxd.Key.isPressed(var1090);
                        } else {
                            var50 = false;
                        }
                        var1100 = var50;
                    } else {
                        var1100 = true;
                    }
                } else {
                    var1100 = true;
                }
            } else {
                var1100 = false;
            }
            if (var1100) {
                this.onCancel();
            }
        }
    }

    public function onCancel(): Void {
        var var14: (Void -> Float);
        var var16: ((Float) -> Void);
        var var34: (Void -> Float);
        var var36: ((Float) -> Void);
        var var40: Int;
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
        var tw2: Tweenie = this.tw;
        var var13: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var13 == null) {
            var14 = null;
        } else {
            var14 = () -> cast(var13(), Float);
        }
        var var15: ((Dynamic) -> Void) = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
        var16 = var15;
        tw2.create_(var14, var16, null, 0.0, null, 100.0);
        var tw3: Tweenie = this.tw;
        var var33: (Void -> Dynamic) = () -> this.fb.y;
        if (var33 == null) {
            var34 = null;
        } else {
            var34 = () -> cast(var33(), Float);
        }
        var var35: ((Dynamic) -> Void) = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
        var36 = var35;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var40 = hxd.Window.getInstance().get_height();
        }
        tw3.create_(var34, var36, null, fbY - var40, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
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

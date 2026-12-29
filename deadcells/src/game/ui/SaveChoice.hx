// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import pr.TitleScreen;
import libs.Cooldown.CdInst;
class SaveChoice extends Process {
    public var ts: TitleScreen;
    public var controller: tool.Controller.ControllerAccess;
    public var fb: FlowBox;
    public var title: Text;
    public var line: HSprite;
    public var selection: h2d.TileGroup.ScaleGrid;
    public var saveMask: h2d.Mask;
    public var inter: h2d.Interactive;
    public var fSave: h2d.Flow;
    public var saves: Array<SaveWindow>;
    public var curSaveId: Int;
    public var isCopying: Bool;
    public var copyFromSlot: Int;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;

    public function new(ts: TitleScreen) {
        super(Main.ME);
        this.ts = ts;
        this.controller = Boot.ME.controller.createAccess("modal", true);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 5, cast 7);
        this.root.addChildAt(this.fb, 0);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "SAUVEGARDES", null), null, this.fb, null);
        this.title.set_textAlign(h2d.Align.MultilineCenter);
        var fb2: FlowBox = this.fb;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite");
        if (fb2 != null) {
            fb2.addChild(hSprite);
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
        this.line = hSprite;
        this.line.alpha = 0.2;
        this.saves = ([] : Array<SaveWindow>);
        var var101: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(4);
        var101[0] = cast { acts: [21], label: Lang.t.get("Supprimer", null), cond: function(): Bool {
        if (!this.isCopying) {
            if (this.saves[this.curSaveId] != null) {
                return this.saves[this.curSaveId].si.exists;
            }
        }
        return false;
    } };
        var101[1] = cast { acts: [20], label: Lang.t.get("Copier", null), cond: function(): Bool {
        if (!this.isCopying) {
            if (this.saves[this.curSaveId] != null) {
                return this.saves[this.curSaveId].si.exists;
            }
        }
        return false;
    } };
        var101[2] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
        var101[3] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var101));
        this.saveMask = new h2d.Mask(0, 0, this.fb);
        this.fSave = new h2d.Flow(this.saveMask);
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.fSave.onBeforeReflow = function() {
        var var33: Int;
        var sw: SaveWindow;
        var arg0FSave: h2d.Flow = this.fSave;
        arg0FSave.posChanged = true;
        arg0FSave.x = 0.0;
        this.fSave.removeChildren();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var33 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var33 = hxd.Window.getInstance().get_width();
        }
        this.saveMask.width = Std.int(var33);
        this.fSave.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var wid: Int = Std.int(this.get_pixelScale() * 200.0);
        var hei: Int = Std.int(this.get_pixelScale() * 250.0);
        this.saves = ([] : Array<SaveWindow>);
        for (i in tool.Save.listSlots(true)) {
            sw = new SaveWindow(this, wid, hei, i);
            this.fSave.addChild(sw);
            this.saves.push(sw);
        }
        this.fSave.addChild(this.selection);
        this.fSave.getProperties(this.selection).set_isAbsolute(true);
    };
        this.boxScroller = UIBox.drawBoxMain(this.saveMask.width * 0.9, 10.0 * this.get_pixelScale(), 0, 0, 856613, null);
        this.saveMask.addChild(this.boxScroller);
        var var61: Null<Float> = 0.5;
        var var62: Null<Float> = 0.5;
        var saveMask2: h2d.Mask = this.saveMask;
        if (var62 == null) {
            var62 = 0.0;
        }
        if (var61 == null) {
            var61 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "sliderButtonOff");
        if (saveMask2 != null) {
            saveMask2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var61, Float);
        pivot3.centerFactorY = cast(var62, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite2;
        this.inter = new h2d.Interactive(0.0, 0.0, this.saveMask, null);
        this.inter.propagateEvents = true;
        this.inter.onWheel = function(e: hxd.Event) {
        var var53: Bool;
        var var20: Bool;
        var arg0FSave: h2d.Flow;
        var var108: Float;
        var arg0FSave2: h2d.Flow;
        var var120: Float;
        var arg0FSave3: h2d.Flow;
        var var135: Int;
        var arg0FSave4: h2d.Flow;
        var outerWidth: Int;
        var saveMaskWidth: Int;
        var var163: Int;
        var fb3: (Void -> Float);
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
        if (!(e.wheelDelta > 0.0 && this.fSave.x > -this.fSave.get_outerWidth() + this.saveMask.width - Std.int(this.get_pixelScale() * 10.0))) {
            var20 = e.wheelDelta < 1.0 && this.fSave.x < Std.int(this.get_pixelScale() * 10.0);
        } else {
            var20 = true;
        }
        if (var20) {
            var arg0SliderScroller2: HSprite = this.sliderScroller;
            var boxScrollerX: Float = this.boxScroller.x;
            var arg0BoxScroller: UIBox = this.boxScroller;
            var var83: Int = arg0BoxScroller.wid + Std.int(arg0BoxScroller.padH * arg0BoxScroller.get_pixelScale()) * 2;
            var var93: Float = -(this.fSave.x / (this.fSave.get_outerWidth() - this.saveMask.width));
            arg0SliderScroller2.posChanged = true;
            arg0SliderScroller2.x = boxScrollerX + var83 * (var93 < 0.0 ? 0.0 : (var93 > 1.0 ? 1.0 : var93));
            if (e.wheelDelta > 0.0) {
                arg0FSave = this.fSave;
                var108 = arg0FSave.x - Std.int(this.get_pixelScale() * 50.0);
                arg0FSave.posChanged = true;
                arg0FSave.x = var108;
            } else {
                if (e.wheelDelta < 1.0) {
                    arg0FSave2 = this.fSave;
                    var120 = arg0FSave2.x + Std.int(this.get_pixelScale() * 50.0);
                    arg0FSave2.posChanged = true;
                    arg0FSave2.x = var120;
                }
            }
            var fSaveX: Float = this.fSave.x;
            if (Std.int(this.get_pixelScale() * 10.0) < fSaveX) {
                arg0FSave3 = this.fSave;
                var135 = Std.int(this.get_pixelScale() * 10.0);
                arg0FSave3.posChanged = true;
                arg0FSave3.x = var135;
            }
            var fSaveX2: Float = this.fSave.x;
            if (fSaveX2 < -this.fSave.get_outerWidth() + this.saveMask.width - Std.int(this.get_pixelScale() * 10.0)) {
                arg0FSave4 = this.fSave;
                outerWidth = this.fSave.get_outerWidth();
                saveMaskWidth = this.saveMask.width;
                var163 = Std.int(this.get_pixelScale() * 10.0);
                arg0FSave4.posChanged = true;
                arg0FSave4.x = -outerWidth + saveMaskWidth - var163;
            }
            var arg0Tw: Tweenie = this.tw;
            var boxScrollerX2: Float = this.boxScroller.x;
            var arg0BoxScroller2: UIBox = this.boxScroller;
            var var178: Int = arg0BoxScroller2.wid + Std.int(arg0BoxScroller2.padH * arg0BoxScroller2.get_pixelScale()) * 2;
            var var187: Float = -(this.fSave.x / (this.fSave.get_outerWidth() - this.saveMask.width));
            var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var38: (Void -> Dynamic) = () -> this.sliderScroller.x;
            if (var38 == null) {
                fb3 = null;
            } else {
                fb3 = () -> cast(var38(), Float);
            }
            var var39: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.x = cast(_setV, Float);
        };
            var40 = var39;
            var _tween: Tween = arg0Tw.create_(fb3, var40, null, boxScrollerX2 + var178 * (var187 < 0.0 ? 0.0 : (var187 > 1.0 ? 1.0 : var187)), TType.TEaseOut, cast(v02, Float) * 1000.0);
        }
    };
        this.curSaveId = 0;
        this.onResize();
        var fb3: FlowBox = this.fb;
        var y2: Float = fb3.y;
        var var196: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fb3.posChanged = true;
        fb3.y = y2 - var196;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        
        
        
        

        var fbY: Float = this.fb.y;
        var var210: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    }, null, fbY + var210, TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        
        var arg0Tw: Tweenie = this.tw;
        
        
        

        var _tween: Tween = Tweenie.inlineL357(arg0Tw, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
    };
    }

    public function select(id: Int, instant: Bool = false): Void {
        var layoutKey: String;
        if (id == this.saves.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.saves.length - 1;
        }
        if (id != this.curSaveId) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.curSaveId = id;
        this.tw.completeAll();
        var newX: Float = this.fSave.x;
        if (this.hasScroll()) {
            var var75: Float = this.saves[this.curSaveId].x + this.saves[this.curSaveId].wid + newX;
            if (this.saveMask.width - Std.int(this.get_pixelScale() * 10.0) < var75) {
                newX = -(this.saves[this.curSaveId].x + this.saves[this.curSaveId].wid - this.saveMask.width + Std.int(this.get_pixelScale() * 10.0));
            }
            var var113: Float = this.saves[this.curSaveId].x + newX;
            if (var113 < Std.int(this.get_pixelScale() * 10.0)) {
                newX = -(this.saves[this.curSaveId].x - Std.int(this.get_pixelScale() * 10.0));
            }
            if (Std.int(this.get_pixelScale() * 10.0) < newX) {
                newX = Std.int(this.get_pixelScale() * 10.0);
            }
            if (newX < -this.fSave.get_outerWidth() + this.saveMask.width - Std.int(this.get_pixelScale() * 10.0)) {
                newX = -this.fSave.get_outerWidth() + this.saveMask.width - Std.int(this.get_pixelScale() * 10.0);
            }
            if (instant) {
                var fSave2: h2d.Flow;
                fSave2 = this.fSave;
                fSave2.posChanged = true;
                fSave2.x = newX;
                var sliderScroller2: HSprite;
                sliderScroller2 = this.sliderScroller;
                var boxScrollerX: Float;
                boxScrollerX = this.boxScroller.x;
                var boxScroller2: UIBox;
                boxScroller2 = this.boxScroller;
                var var180: Int;
                var180 = boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2;
                var var187: Float;
                var187 = -(newX / (this.fSave.get_outerWidth() - this.saveMask.width));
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
                var213 = -(newX / (this.fSave.get_outerWidth() - this.saveMask.width));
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
                

                
                

                

                _tween = tw3.create_(function(): Dynamic { return this.fSave.x; }, function(_setV: Dynamic) {
        var arg0FSave: h2d.Flow = this.fSave;
        arg0FSave.posChanged = true;
        arg0FSave.x = cast(_setV, Float);
    }, null, newX, TType.TEaseOut, cast(v03, Float) * 1000.0);
            }
        } else {
            var fSave3: h2d.Flow = this.fSave;
            var var256: Int = Std.int(this.saveMask.width - this.fSave.get_innerWidth()) >> 1;
            fSave3.posChanged = true;
            fSave3.x = var256;
        }
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.hasScroll()));
        this.moveSelection();
        this.fControlLabel.reflow();
    }

    public function hasScroll(): Bool {
        return this.fSave.get_innerWidth() > this.saveMask.width;
    }

    public function moveSelection(): Void {
        if (this.saves[this.curSaveId] == null) {
            return;
        }
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        var var29: Float = this.saves[this.curSaveId].x - Std.int(this.get_pixelScale() * 4.0);
        var var40: Float = this.saves[this.curSaveId].y - Std.int(this.get_pixelScale() * 4.0);
        selection2.posChanged = true;
        selection2.x = var29;
        selection2.posChanged = true;
        selection2.y = var40;
        var selection4: h2d.TileGroup.ScaleGrid = this.selection;
        var wid2: Int = this.saves[this.curSaveId].wid;
        var var19: Int = Std.int(this.get_pixelScale() * 7.0);
        var pixelScale: Float = this.get_pixelScale();
        selection4.set_width(Std.int((wid2 + var19) / pixelScale));
        var selection3: h2d.TileGroup.ScaleGrid = this.selection;
        var hei2: Int = this.saves[this.curSaveId].hei;
        var var20: Int = Std.int(this.get_pixelScale() * 8.0);
        var pixelScale2: Float = this.get_pixelScale();
        selection3.set_height(Std.int((hei2 + var20) / pixelScale2));
    }

    public function onValidate(): Void {
        if (this.isCopying) {
            if (this.copyFromSlot != this.saves[this.curSaveId].si.index) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.fControlLabel.set_visible(false);
                new Confirmation(this, ((GetText.inlineL113(Lang.t, "Êtes vous sûr de vouloir copier la sauvegarde de l'emplacement 0::from:: à l'emplacement 0::to:: ?", { _from: this.copyFromSlot + 1, _to: this.saves[this.curSaveId].si.index + 1 }) : LocaleString).add(Lang.t.untranslated("\n\n")) : LocaleString).add(GetText.inlineL113(Lang.t, "(L'actuelle sauvegarde sur l'emplacement 0::to:: sera écrasé !)", { _to: this.saves[this.curSaveId].si.index + 1 })), function() {
        this.fControlLabel.set_visible(true);
        tool.Save.copy(this.copyFromSlot, this.saves[this.curSaveId].si.index);
        this.isCopying = false;
        if (this.isCopying) {
            this.copyFromSlot = this.saves[this.curSaveId].si.index;
            this.title.set_text(Lang.t.get("SUR QUEL EMPLACEMENT COPIER LA SAUVEGARDE N°0::numslot:: ?", { _numslot: this.copyFromSlot + 1 }));
        } else {
            this.title.set_text(Lang.t.get("SAUVEGARDES", null));
        }
        this.fControlLabel.reflow();
        this.fSave.reflow();
    }, function(): Bool return this.fControlLabel.set_visible(true), null, null, null);
            }
        } else {
            if (this.saves[this.curSaveId].si.usable) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                Main.ME.options.curSlot = this.saves[this.curSaveId].si.index;
                Main.ME.options.save();
                var oldX: Float = this.fSave.x;
                this.fSave.reflow();
                var fSave2: h2d.Flow = this.fSave;
                fSave2.posChanged = true;
                fSave2.x = oldX;
                this.moveSelection();
            } else {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            }
        }
    }

    public function onDelete(): Void {
        if (!this.saves[this.curSaveId].si.exists) {
            return;
        }
        this.fControlLabel.set_visible(false);
        var audio: Audio = Audio.ME;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audio.playUIEvent((cast loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        var var32: String = GetText.inlineL113(Lang.t, "Êtes vous sûr de vouloir supprimer cette sauvegarde ?", null);
        var var23: (Void -> Void) = function() {
        var var4: Null<Int>;
        this.fControlLabel.set_visible(true);
        if (this.saves[this.curSaveId].si.index < 0) {
            var4 = null;
        } else {
            var4 = this.saves[this.curSaveId].si.index;
        }
        tool.Save.delete(var4);
        this.fSave.reflow();
    };
        var var24: (Void -> Bool) = () -> this.fControlLabel.set_visible(true);
        var var25: (Void -> Void);
        var25 = var24;
        new Confirmation(this, var32, var23, var25, null, null, null);
    }

    public function onCopy(): Void {
        if (this.saves[this.curSaveId].si.exists && !this.isCopying) {
            this.isCopying = true;
            if (this.isCopying) {
                this.copyFromSlot = this.saves[this.curSaveId].si.index;
                this.title.set_text(Lang.t.get("SUR QUEL EMPLACEMENT COPIER LA SAUVEGARDE N°0::numslot:: ?", { _numslot: this.copyFromSlot + 1 }));
            } else {
                this.title.set_text(Lang.t.get("SAUVEGARDES", null));
            }
            this.fControlLabel.reflow();
        }
    }

    public function onCancel(): Void {
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        if (this.isCopying) {
            this.isCopying = false;
            if (this.isCopying) {
                this.copyFromSlot = this.saves[this.curSaveId].si.index;
                this.title.set_text(Lang.t.get("SUR QUEL EMPLACEMENT COPIER LA SAUVEGARDE N°0::numslot:: ?", { _numslot: this.copyFromSlot + 1 }));
            } else {
                this.title.set_text(Lang.t.get("SAUVEGARDES", null));
            }
            this.fControlLabel.reflow();
        } else {
            var tw2: Tweenie = this.tw;
            tw2.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(var1: Dynamic): Void { this.fControlLabel.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
            var tw3: Tweenie = this.tw;
            tw3.create_(function(): Dynamic { return this.fb.y; }, function(var1: Dynamic): Void {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
            if (this.controller != null) {
                this.controller.dispose();
            }
            this.controller = null;
            this.ts.onLeavingSaveMenu();
        }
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
        this.fSave.reflow();
        var fSave2: h2d.Flow = this.fSave;
        var var6: Float = Std.int(this.get_pixelScale() * 3.0);
        fSave2.posChanged = true;
        fSave2.y = var6;
        var outerHeight: Int = this.fSave.get_outerHeight();
        var var9: Int = Std.int(this.get_pixelScale() * 30.0);
        this.saveMask.height = outerHeight + var9;
        var inter2: h2d.Interactive = this.inter;
        var saveMaskWidth: Int = this.saveMask.width;
        inter2.width = saveMaskWidth;
        var inter3: h2d.Interactive = this.inter;
        var saveMaskHeight: Int = this.saveMask.height;
        inter3.height = saveMaskHeight;
        this.boxScroller.onResize(this.saveMask.width * 0.9, 10.0 * this.get_pixelScale());
        var boxScroller3: UIBox = this.boxScroller;
        var saveMaskWidth2: Int = this.saveMask.width;
        var boxScroller2: UIBox = this.boxScroller;
        var var84: Float = saveMaskWidth2 - (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2) >> 1;
        var var94: Float = this.fSave.y + this.fSave.get_outerHeight() + Std.int(this.get_pixelScale() * 8.0);
        boxScroller3.posChanged = true;
        boxScroller3.x = var84;
        boxScroller3.posChanged = true;
        boxScroller3.y = var94;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller4: UIBox = this.boxScroller;
        var var118: Float = boxScrollerY + (boxScroller4.hei + Std.int(boxScroller4.padV * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.y = var118;
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var var130: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.title).paddingBottom = var130;
        this.title.onResize();
        var line3: HSprite = this.line;
        var var142: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) - Std.int(this.get_pixelScale() * 12.0);
        var line2: HSprite = this.line;
        var var37: h2d.col.IPoint;
        if (!line2.destroyed && line2.lib != null && line2.groupName != null && line2.frameData != null) {
            var frameData2: FrameData = line2.frameData;
            line2.rawTile.setPosition(frameData2.x, frameData2.y);
            line2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var37 = new h2d.col.IPoint();
            if (line2.pivot.isUsingCoord()) {
                var37.x = -Std.int(line2.pivot.coordX + realX2);
                var37.y = -Std.int(line2.pivot.coordY + realY2);
            } else {
                if (line2.pivot.isUsingFactor()) {
                    var37.x = -Std.int(realWid2 * line2.pivot.centerFactorX + realX2);
                    var37.y = -Std.int(realHei2 * line2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line2.rawTile.width;
            var rawTileHeight: Float = line2.rawTile.height;
            var37 = new h2d.col.IPoint();
            if (line2.pivot.isUsingCoord()) {
                var37.x = -Std.int(line2.pivot.coordX);
                var37.y = -Std.int(line2.pivot.coordY);
            } else {
                if (line2.pivot.isUsingFactor()) {
                    var37.x = -Std.int(rawTileWidth * line2.pivot.centerFactorX);
                    var37.y = -Std.int(rawTileHeight * line2.pivot.centerFactorY);
                }
            }
        }
        line2.rawTile.dx = var37.x;
        line2.rawTile.dy = var37.y;
        line3.posChanged = true;
        line3.scaleX = var142 / line2.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale2: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale2;
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        var var231: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var fbBox: UIBox = this.fb.box;
        var var248: Float = Std.int(var231 - (fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2)) >> 1;
        var fControlLabelY: Float = this.fControlLabel.y;
        var fbBox2: UIBox = this.fb.box;
        var var267: Int = Std.int(fControlLabelY - (fbBox2.hei + Std.int(fbBox2.padV * fbBox2.get_pixelScale()) * 2)) >> 1;
        fb2.posChanged = true;
        fb2.x = var248;
        fb2.posChanged = true;
        fb2.y = var267;
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        var pixelScale3: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale3;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale3;
        this.select(this.curSaveId, true);
    }

    public override function update(): Void {
        super.update();
        if (this.controller == null) {
            return;
        }
        var var142: Bool;
        if (this.curSaveId < this.saves.length - 1) {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var var137: Bool = controller6.isDownDir(13);
            var142 = var137 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            var142 = controller7.isPressedDir(13);
        }
        if (var142) {
            this.select(this.curSaveId + 1);
            var cdRecv1 = this.cd;
            var cdFps1 = this.cd;
            cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
            this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
        }
        var var450: Bool;
        if (this.curSaveId > 0) {
            var controller8: tool.Controller.ControllerAccess = this.controller;
            var var443: Bool = controller8.isDownDir(11);
            var450 = var443 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var450 = controller9.isPressedDir(11);
        }
        if (var450) {
            this.select(this.curSaveId - 1);
            var cdRecv2 = this.cd;
            var cdFps2 = this.cd;
            cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
            this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
        }
        var controller10: tool.Controller.ControllerAccess = this.controller;
        var var759: Bool = controller10.isDownDir(13);
        var var861: Bool;
        if (!var759) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var var858: Bool = controller2.isDownDir(11);
            var861 = !var858;
        } else {
            var861 = false;
        }
        if (var861) {
            var cd6: Cooldown = this.cd;
            for (var868 in cd6.cdList) {
                if (var868.k == 218103808) {
                    cd6.cdList.remove(var868);
                    var868.frames = 0.0;
                    var868.cb = null;
                    cd6.fastCheck.remove(var868.k);
                    break;
                }
            }
        }
        var controller11: tool.Controller.ControllerAccess = this.controller;
        var var957: Bool = controller11.isPressed(14);
        if (var957) {
            this.onValidate();
        } else {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var1038: Bool = controller3.isPressed(21);
            if (var1038) {
                this.onDelete();
            } else {
                var controller4: tool.Controller.ControllerAccess;
                controller4 = this.controller;
                var var1119: Bool = controller4.isPressed(20);
                if (var1119) {
                    this.onCopy();
                } else {
                    var controller5: tool.Controller.ControllerAccess;
                    controller5 = this.controller;
                    var var1200: Bool = controller5.isPressed(16);
                    if (var1200) {
                        this.onCancel();
                    }
                }
            }
        }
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

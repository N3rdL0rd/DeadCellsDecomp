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
        var var196: Int;
        var var202: (Void -> Float);
        var var74: ((Float) -> Void);
        var var210: Int;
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
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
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
        var101[2] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: null };
        var101[3] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var101));
        this.saveMask = new h2d.Mask(0, 0, this.fb);
        this.fSave = new h2d.Flow(this.saveMask);
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null);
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
        var hSprite2: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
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
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var196 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var196 = hxd.Window.getInstance().get_height();
        }
        fb3.posChanged = true;
        fb3.y = y2 - var196;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var var72: (Void -> Dynamic) = () -> this.fb.y;
        if (var72 == null) {
            var202 = null;
        } else {
            var202 = () -> cast(var72(), Float);
        }
        var var73: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var74 = var73;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var210 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var210 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = tw2.create_(var202, var74, null, fbY + var210, TType.TBurnIn, 150.0);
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
        var fSave2: h2d.Flow;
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
        if (id == this.saves.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.saves.length - 1;
        }
        if (id != this.curSaveId) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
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
                fSave2 = this.fSave;
                fSave2.posChanged = true;
                fSave2.x = newX;
                sliderScroller2 = this.sliderScroller;
                boxScrollerX = this.boxScroller.x;
                boxScroller2 = this.boxScroller;
                var180 = boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2;
                var187 = -(newX / (this.fSave.get_outerWidth() - this.saveMask.width));
                sliderScroller2.posChanged = true;
                sliderScroller2.x = boxScrollerX + var180 * (var187 < 0.0 ? 0.0 : (var187 > 1.0 ? 1.0 : var187));
            } else {
                tw2 = this.tw;
                boxScrollerX2 = this.boxScroller.x;
                boxScroller3 = this.boxScroller;
                var205 = boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2;
                var213 = -(newX / (this.fSave.get_outerWidth() - this.saveMask.width));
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
                var238 = () -> this.fSave.x;
                if (var238 == null) {
                    var239 = null;
                } else {
                    var239 = () -> cast(var238(), Float);
                }
                var240 = function(_setV: Dynamic) {
        var arg0FSave: h2d.Flow = this.fSave;
        arg0FSave.posChanged = true;
        arg0FSave.x = cast(_setV, Float);
    };
                var241 = var240;
                _tween = tw3.create_(var239, var241, null, newX, TType.TEaseOut, cast(v03, Float) * 1000.0);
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
        var add2: String;
        var var27: (Void -> Void);
        var var28: (Void -> Bool);
        var var29: (Void -> Void);
        var oldX: Float;
        var fSave2: h2d.Flow;
        if (this.isCopying) {
            if (this.copyFromSlot != this.saves[this.curSaveId].si.index) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
                this.fControlLabel.set_visible(false);
                add2 = ((GetText.inlineL113(Lang.t, "Êtes vous sûr de vouloir copier la sauvegarde de l'emplacement 0::from:: à l'emplacement 0::to:: ?", { _from: this.copyFromSlot + 1, _to: this.saves[this.curSaveId].si.index + 1 }) : LocaleString).add(Lang.t.untranslated("\n\n")) : LocaleString).add(GetText.inlineL113(Lang.t, "(L'actuelle sauvegarde sur l'emplacement 0::to:: sera écrasé !)", { _to: this.saves[this.curSaveId].si.index + 1 }));
                var27 = function() {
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
    };
                var28 = () -> this.fControlLabel.set_visible(true);
                var29 = var28;
                new Confirmation(this, add2, var27, var29, null, null, null);
            }
        } else {
            if (this.saves[this.curSaveId].si.usable) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
                Main.ME.options.curSlot = this.saves[this.curSaveId].si.index;
                Main.ME.options.save();
                oldX = this.fSave.x;
                this.fSave.reflow();
                fSave2 = this.fSave;
                fSave2.posChanged = true;
                fSave2.x = oldX;
                this.moveSelection();
            } else {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_error.wav", hxd.res.Sound) : hxd.res.Sound), null);
            }
        }
    }

    public function onDelete(): Void {
        var var25: (Void -> Void);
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
        var var27: (Void -> Float);
        var var29: ((Float) -> Void);
        var var61: (Void -> Float);
        var var63: ((Float) -> Void);
        var var69: Int;
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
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
            var var26: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
            if (var26 == null) {
                var27 = null;
            } else {
                var27 = () -> cast(var26(), Float);
            }
            var var28: ((Dynamic) -> Void) = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
            var29 = var28;
            tw2.create_(var27, var29, null, 0.0, null, 100.0);
            var tw3: Tweenie = this.tw;
            var var60: (Void -> Dynamic) = () -> this.fb.y;
            if (var60 == null) {
                var61 = null;
            } else {
                var61 = () -> cast(var60(), Float);
            }
            var var62: ((Dynamic) -> Void) = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
            var63 = var62;
            var fbY: Float = this.fb.y;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var69 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var69 = hxd.Window.getInstance().get_height();
            }
            tw3.create_(var61, var63, null, fbY - var69, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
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
        var var136: Int;
        var var37: h2d.col.IPoint;
        var var231: Int;
        super.onResize();
        this.fSave.reflow();
        var fSave2: h2d.Flow = this.fSave;
        var var6: Int = Std.int(this.get_pixelScale() * 3.0);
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
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var136 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var136 = hxd.Window.getInstance().get_width();
        }
        var var142: Int = var136 - Std.int(this.get_pixelScale() * 12.0);
        var line2: HSprite = this.line;
        if (!line2.destroyed && line2.lib != null && line2.groupName != null && line2.frameData != null) {
            var frameData2: FrameData = line2.frameData;
            line2.rawTile.setPosition(frameData2.x, frameData2.y);
            line2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var37 = new h2d.col.IPoint();
            if (!line2.pivot.isUndefined && !line2.pivot.usingFactor) {
                var37.x = -Std.int(line2.pivot.coordX + realX2);
                var37.y = -Std.int(line2.pivot.coordY + realY2);
            } else {
                if (!line2.pivot.isUndefined && line2.pivot.usingFactor) {
                    var37.x = -Std.int(realWid2 * line2.pivot.centerFactorX + realX2);
                    var37.y = -Std.int(realHei2 * line2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line2.rawTile.width;
            var rawTileHeight: Float = line2.rawTile.height;
            var37 = new h2d.col.IPoint();
            if (!line2.pivot.isUndefined && !line2.pivot.usingFactor) {
                var37.x = -Std.int(line2.pivot.coordX);
                var37.y = -Std.int(line2.pivot.coordY);
            } else {
                if (!line2.pivot.isUndefined && line2.pivot.usingFactor) {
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
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var231 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var231 = hxd.Window.getInstance().get_width();
        }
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
        var parent2: tool.Controller;
        var var83: Int;
        var var91: Bool;
        var var95: Int;
        var var20: Bool;
        var var107: Int;
        var var22: Bool;
        var var117: Bool;
        var var137: Bool;
        var var142: Bool;
        var parent3: tool.Controller;
        var var184: Int;
        var var194: Bool;
        var var198: Int;
        var var208: Bool;
        var var212: Int;
        var var25: Bool;
        var var222: Bool;
        var var276: CdInst;
        var var325: CdInst;
        var parent4: tool.Controller;
        var var384: Int;
        var var394: Bool;
        var var398: Int;
        var var408: Bool;
        var var412: Int;
        var var422: Bool;
        var var423: Bool;
        var var443: Bool;
        var var450: Bool;
        var parent5: tool.Controller;
        var var492: Int;
        var var502: Bool;
        var var506: Int;
        var var516: Bool;
        var var520: Int;
        var var35: Bool;
        var var530: Bool;
        var var593: CdInst;
        var var643: CdInst;
        var var700: Int;
        var var710: Bool;
        var var714: Int;
        var var724: Bool;
        var var728: Int;
        var var738: Bool;
        var var739: Bool;
        var var759: Bool;
        var parent7: tool.Controller;
        var var801: Int;
        var var811: Bool;
        var var815: Int;
        var var824: Bool;
        var var828: Int;
        var var38: Bool;
        var var838: Bool;
        var var858: Bool;
        var var861: Bool;
        var cdList2: Array<CdInst>;
        var k2: Int;
        var var919: Int;
        var var929: Bool;
        var var933: Int;
        var var943: Bool;
        var var947: Int;
        var var41: Bool;
        var var957: Bool;
        var parent9: tool.Controller;
        var var1001: Int;
        var var1011: Bool;
        var var1015: Int;
        var var1024: Bool;
        var var1028: Int;
        var var44: Bool;
        var var1038: Bool;
        var controller4: tool.Controller.ControllerAccess;
        var parent10: tool.Controller;
        var var1082: Int;
        var var1092: Bool;
        var var1096: Int;
        var var1105: Bool;
        var var1109: Int;
        var var47: Bool;
        var var1119: Bool;
        var controller5: tool.Controller.ControllerAccess;
        var parent11: tool.Controller;
        var var1163: Int;
        var var1173: Bool;
        var var1177: Int;
        var var1186: Bool;
        var var1190: Int;
        var var49: Bool;
        var var1200: Bool;
        super.update();
        if (this.controller == null) {
            return;
        }
        if (this.curSaveId < this.saves.length - 1) {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                parent2 = controller6.parent;
                if (!parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13]) && !parent2.padIsDown(parent2.get_bindings().padC[13])) {
                    var83 = parent2.get_bindings().primary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var83 >= 0) {
                        var91 = hxd.Key.isDown(var83);
                    } else {
                        var91 = false;
                    }
                    if (!var91) {
                        var95 = parent2.get_bindings().secondary[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var95 >= 0) {
                            var20 = hxd.Key.isDown(var95);
                        } else {
                            var20 = false;
                        }
                    } else {
                        var20 = true;
                    }
                    if (!var20) {
                        var107 = parent2.get_bindings().third[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var107 >= 0) {
                            var22 = hxd.Key.isDown(var107);
                        } else {
                            var22 = false;
                        }
                        var117 = var22;
                    } else {
                        var117 = true;
                    }
                } else {
                    var117 = true;
                }
                var137 = var117 || parent2.padIsDown(parent2.defaultInputsForDir(13)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(13)[1]);
            } else {
                var137 = false;
            }
            var142 = var137 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                parent3 = controller7.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[13]) && !parent3.padIsPressed(parent3.get_bindings().padB[13]) && !parent3.padIsPressed(parent3.get_bindings().padC[13])) {
                    var184 = parent3.get_bindings().primary[13];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var184 >= 0) {
                        var194 = hxd.Key.isPressed(var184);
                    } else {
                        var194 = false;
                    }
                    if (!var194) {
                        var198 = parent3.get_bindings().secondary[13];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var198 >= 0) {
                            var208 = hxd.Key.isPressed(var198);
                        } else {
                            var208 = false;
                        }
                    } else {
                        var208 = true;
                    }
                    if (!var208) {
                        var212 = parent3.get_bindings().third[13];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var212 >= 0) {
                            var25 = hxd.Key.isPressed(var212);
                        } else {
                            var25 = false;
                        }
                        var222 = var25;
                    } else {
                        var222 = true;
                    }
                } else {
                    var222 = true;
                }
                var142 = var222 || parent3.padIsPressed(parent3.defaultInputsForDir(13)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(13)[1]);
            } else {
                var142 = false;
            }
        }
        if (var142) {
            this.select(this.curSaveId + 1);
            var cd2: Cooldown = this.cd;
            var var256: Float = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
            var var31: CdInst = cd2._getCdObject(54525952);
            if (var31 == null || !(var256 < var31.frames) || !false) {
                if (var256 <= 0.0) {
                    if (var31 != null) {
                        cd2.cdList.remove(var31);
                        var31.frames = 0.0;
                        var31.cb = null;
                        cd2.fastCheck.remove(var31.k);
                    }
                } else {
                    cd2.fastCheck.set(54525952, true);
                    if (var31 != null) {
                        var31.frames = var256;
                    } else {
                        cd2.cdList.push(new CdInst(54525952, var256));
                    }
                }
                var zzCb0: (Void -> Dynamic) = null;
                if (zzCb0 != null) {
                    if (var256 <= 0.0) {
                        (zzCb0 : () -> Dynamic)();
                    } else {
                        var276 = cd2._getCdObject(54525952);
                        if (var276 == null) {
                            throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                        }
                        var276.cb = null;
                    }
                }
            }
            var cd3: Cooldown = this.cd;
            var var301: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var var304: CdInst = cd3._getCdObject(218103808);
            if (var304 == null || !(var301 < var304.frames) || !false) {
                if (var301 <= 0.0) {
                    if (var304 != null) {
                        cd3.cdList.remove(var304);
                        var304.frames = 0.0;
                        var304.cb = null;
                        cd3.fastCheck.remove(var304.k);
                    }
                } else {
                    cd3.fastCheck.set(218103808, true);
                    if (var304 != null) {
                        var304.frames = var301;
                    } else {
                        cd3.cdList.push(new CdInst(218103808, var301));
                    }
                }
                var zzCb1: (Void -> Dynamic) = null;
                if (zzCb1 != null) {
                    if (var301 <= 0.0) {
                        (zzCb1 : () -> Dynamic)();
                    } else {
                        var325 = cd3._getCdObject(218103808);
                        if (var325 == null) {
                            throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                        }
                        var325.cb = null;
                    }
                }
            }
        }
        if (this.curSaveId > 0) {
            var controller8: tool.Controller.ControllerAccess = this.controller;
            if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                parent4 = controller8.parent;
                if (!parent4.padIsDown(parent4.get_bindings().padA[11]) && !parent4.padIsDown(parent4.get_bindings().padB[11]) && !parent4.padIsDown(parent4.get_bindings().padC[11])) {
                    var384 = parent4.get_bindings().primary[11];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var384 >= 0) {
                        var394 = hxd.Key.isDown(var384);
                    } else {
                        var394 = false;
                    }
                    if (!var394) {
                        var398 = parent4.get_bindings().secondary[11];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var398 >= 0) {
                            var408 = hxd.Key.isDown(var398);
                        } else {
                            var408 = false;
                        }
                    } else {
                        var408 = true;
                    }
                    if (!var408) {
                        var412 = parent4.get_bindings().third[11];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var412 >= 0) {
                            var422 = hxd.Key.isDown(var412);
                        } else {
                            var422 = false;
                        }
                        var423 = var422;
                    } else {
                        var423 = true;
                    }
                } else {
                    var423 = true;
                }
                var443 = var423 || parent4.padIsDown(parent4.defaultInputsForDir(11)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(11)[1]);
            } else {
                var443 = false;
            }
            var450 = var443 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller9: tool.Controller.ControllerAccess = this.controller;
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                parent5 = controller9.parent;
                if (!parent5.padIsPressed(parent5.get_bindings().padA[11]) && !parent5.padIsPressed(parent5.get_bindings().padB[11]) && !parent5.padIsPressed(parent5.get_bindings().padC[11])) {
                    var492 = parent5.get_bindings().primary[11];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var492 >= 0) {
                        var502 = hxd.Key.isPressed(var492);
                    } else {
                        var502 = false;
                    }
                    if (!var502) {
                        var506 = parent5.get_bindings().secondary[11];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var506 >= 0) {
                            var516 = hxd.Key.isPressed(var506);
                        } else {
                            var516 = false;
                        }
                    } else {
                        var516 = true;
                    }
                    if (!var516) {
                        var520 = parent5.get_bindings().third[11];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var520 >= 0) {
                            var35 = hxd.Key.isPressed(var520);
                        } else {
                            var35 = false;
                        }
                        var530 = var35;
                    } else {
                        var530 = true;
                    }
                } else {
                    var530 = true;
                }
                var450 = var530 || parent5.padIsPressed(parent5.defaultInputsForDir(11)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(11)[1]);
            } else {
                var450 = false;
            }
        }
        if (var450) {
            this.select(this.curSaveId - 1);
            var cd4: Cooldown = this.cd;
            var var569: Float = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
            var var572: CdInst = cd4._getCdObject(54525952);
            if (var572 == null || !(var569 < var572.frames) || !false) {
                if (var569 <= 0.0) {
                    if (var572 != null) {
                        cd4.cdList.remove(var572);
                        var572.frames = 0.0;
                        var572.cb = null;
                        cd4.fastCheck.remove(var572.k);
                    }
                } else {
                    cd4.fastCheck.set(54525952, true);
                    if (var572 != null) {
                        var572.frames = var569;
                    } else {
                        cd4.cdList.push(new CdInst(54525952, var569));
                    }
                }
                var zzCb2: (Void -> Dynamic) = null;
                if (zzCb2 != null) {
                    if (var569 <= 0.0) {
                        (zzCb2 : () -> Dynamic)();
                    } else {
                        var593 = cd4._getCdObject(54525952);
                        if (var593 == null) {
                            throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                        }
                        var593.cb = null;
                    }
                }
            }
            var cd5: Cooldown = this.cd;
            var var619: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var var622: CdInst = cd5._getCdObject(218103808);
            if (var622 == null || !(var619 < var622.frames) || !false) {
                if (var619 <= 0.0) {
                    if (var622 != null) {
                        cd5.cdList.remove(var622);
                        var622.frames = 0.0;
                        var622.cb = null;
                        cd5.fastCheck.remove(var622.k);
                    }
                } else {
                    cd5.fastCheck.set(218103808, true);
                    if (var622 != null) {
                        var622.frames = var619;
                    } else {
                        cd5.cdList.push(new CdInst(218103808, var619));
                    }
                }
                var zzCb3: (Void -> Dynamic) = null;
                if (zzCb3 != null) {
                    if (var619 <= 0.0) {
                        (zzCb3 : () -> Dynamic)();
                    } else {
                        var643 = cd5._getCdObject(218103808);
                        if (var643 == null) {
                            throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                        }
                        var643.cb = null;
                    }
                }
            }
        }
        var controller10: tool.Controller.ControllerAccess = this.controller;
        if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
            var parent6: tool.Controller = controller10.parent;
            if (!parent6.padIsDown(parent6.get_bindings().padA[13]) && !parent6.padIsDown(parent6.get_bindings().padB[13]) && !parent6.padIsDown(parent6.get_bindings().padC[13])) {
                var700 = parent6.get_bindings().primary[13];
                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var700 >= 0) {
                    var710 = hxd.Key.isDown(var700);
                } else {
                    var710 = false;
                }
                if (!var710) {
                    var714 = parent6.get_bindings().secondary[13];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var714 >= 0) {
                        var724 = hxd.Key.isDown(var714);
                    } else {
                        var724 = false;
                    }
                } else {
                    var724 = true;
                }
                if (!var724) {
                    var728 = parent6.get_bindings().third[13];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var728 >= 0) {
                        var738 = hxd.Key.isDown(var728);
                    } else {
                        var738 = false;
                    }
                    var739 = var738;
                } else {
                    var739 = true;
                }
            } else {
                var739 = true;
            }
            var759 = var739 || parent6.padIsDown(parent6.defaultInputsForDir(13)[0]) || parent6.padIsDown(parent6.defaultInputsForDir(13)[1]);
        } else {
            var759 = false;
        }
        if (!var759) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent7 = controller2.parent;
                if (!parent7.padIsDown(parent7.get_bindings().padA[11]) && !parent7.padIsDown(parent7.get_bindings().padB[11]) && !parent7.padIsDown(parent7.get_bindings().padC[11])) {
                    var801 = parent7.get_bindings().primary[11];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var801 >= 0) {
                        var811 = hxd.Key.isDown(var801);
                    } else {
                        var811 = false;
                    }
                    if (!var811) {
                        var815 = parent7.get_bindings().secondary[11];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var815 >= 0) {
                            var824 = hxd.Key.isDown(var815);
                        } else {
                            var824 = false;
                        }
                    } else {
                        var824 = true;
                    }
                    if (!var824) {
                        var828 = parent7.get_bindings().third[11];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var828 >= 0) {
                            var38 = hxd.Key.isDown(var828);
                        } else {
                            var38 = false;
                        }
                        var838 = var38;
                    } else {
                        var838 = true;
                    }
                } else {
                    var838 = true;
                }
                var858 = var838 || parent7.padIsDown(parent7.defaultInputsForDir(11)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(11)[1]);
            } else {
                var858 = false;
            }
            var861 = !var858;
        } else {
            var861 = false;
        }
        if (var861) {
            var cd6: Cooldown = this.cd;
            for (var868 in cd6.cdList) {
                if (var868.k == 218103808) {
                    cdList2 = cast cd6.cdList;
                    cd6.cdList.remove(var868);
                    var868.frames = 0.0;
                    var868.cb = null;
                    k2 = var868.k;
                    cd6.fastCheck.remove(var868.k);
                    break;
                }
            }
        }
        var controller11: tool.Controller.ControllerAccess = this.controller;
        if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
            var parent8: tool.Controller = controller11.parent;
            if (!parent8.padIsPressed(parent8.get_bindings().padA[14]) && !parent8.padIsPressed(parent8.get_bindings().padB[14]) && !parent8.padIsPressed(parent8.get_bindings().padC[14])) {
                var919 = parent8.get_bindings().primary[14];
                if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var919 >= 0) {
                    var929 = hxd.Key.isPressed(var919);
                } else {
                    var929 = false;
                }
                if (!var929) {
                    var933 = parent8.get_bindings().secondary[14];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var933 >= 0) {
                        var943 = hxd.Key.isPressed(var933);
                    } else {
                        var943 = false;
                    }
                } else {
                    var943 = true;
                }
                if (!var943) {
                    var947 = parent8.get_bindings().third[14];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var947 >= 0) {
                        var41 = hxd.Key.isPressed(var947);
                    } else {
                        var41 = false;
                    }
                    var957 = var41;
                } else {
                    var957 = true;
                }
            } else {
                var957 = true;
            }
        } else {
            var957 = false;
        }
        if (var957) {
            this.onValidate();
        } else {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent9 = controller3.parent;
                if (!parent9.padIsPressed(parent9.get_bindings().padA[21]) && !parent9.padIsPressed(parent9.get_bindings().padB[21]) && !parent9.padIsPressed(parent9.get_bindings().padC[21])) {
                    var1001 = parent9.get_bindings().primary[21];
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1001 >= 0) {
                        var1011 = hxd.Key.isPressed(var1001);
                    } else {
                        var1011 = false;
                    }
                    if (!var1011) {
                        var1015 = parent9.get_bindings().secondary[21];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1015 >= 0) {
                            var1024 = hxd.Key.isPressed(var1015);
                        } else {
                            var1024 = false;
                        }
                    } else {
                        var1024 = true;
                    }
                    if (!var1024) {
                        var1028 = parent9.get_bindings().third[21];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1028 >= 0) {
                            var44 = hxd.Key.isPressed(var1028);
                        } else {
                            var44 = false;
                        }
                        var1038 = var44;
                    } else {
                        var1038 = true;
                    }
                } else {
                    var1038 = true;
                }
            } else {
                var1038 = false;
            }
            if (var1038) {
                this.onDelete();
            } else {
                controller4 = this.controller;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    parent10 = controller4.parent;
                    if (!parent10.padIsPressed(parent10.get_bindings().padA[20]) && !parent10.padIsPressed(parent10.get_bindings().padB[20]) && !parent10.padIsPressed(parent10.get_bindings().padC[20])) {
                        var1082 = parent10.get_bindings().primary[20];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1082 >= 0) {
                            var1092 = hxd.Key.isPressed(var1082);
                        } else {
                            var1092 = false;
                        }
                        if (!var1092) {
                            var1096 = parent10.get_bindings().secondary[20];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1096 >= 0) {
                                var1105 = hxd.Key.isPressed(var1096);
                            } else {
                                var1105 = false;
                            }
                        } else {
                            var1105 = true;
                        }
                        if (!var1105) {
                            var1109 = parent10.get_bindings().third[20];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1109 >= 0) {
                                var47 = hxd.Key.isPressed(var1109);
                            } else {
                                var47 = false;
                            }
                            var1119 = var47;
                        } else {
                            var1119 = true;
                        }
                    } else {
                        var1119 = true;
                    }
                } else {
                    var1119 = false;
                }
                if (var1119) {
                    this.onCopy();
                } else {
                    controller5 = this.controller;
                    if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                        parent11 = controller5.parent;
                        if (!parent11.padIsPressed(parent11.get_bindings().padA[16]) && !parent11.padIsPressed(parent11.get_bindings().padB[16]) && !parent11.padIsPressed(parent11.get_bindings().padC[16])) {
                            var1163 = parent11.get_bindings().primary[16];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1163 >= 0) {
                                var1173 = hxd.Key.isPressed(var1163);
                            } else {
                                var1173 = false;
                            }
                            if (!var1173) {
                                var1177 = parent11.get_bindings().secondary[16];
                                if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1177 >= 0) {
                                    var1186 = hxd.Key.isPressed(var1177);
                                } else {
                                    var1186 = false;
                                }
                            } else {
                                var1186 = true;
                            }
                            if (!var1186) {
                                var1190 = parent11.get_bindings().third[16];
                                if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1190 >= 0) {
                                    var49 = hxd.Key.isPressed(var1190);
                                } else {
                                    var49 = false;
                                }
                                var1200 = var49;
                            } else {
                                var1200 = true;
                            }
                        } else {
                            var1200 = true;
                        }
                    } else {
                        var1200 = false;
                    }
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

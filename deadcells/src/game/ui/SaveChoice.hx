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
    public var selection: h2d.ScaleGrid;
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
        this.fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "SAUVEGARDES", null), null, this.fb, null);
        this.title.set_textAlign(h2d.Text.Align.MultilineCenter);
        var zzSmooth0: Null<Bool> = null;
        var fb2: h2d.Object = this.fb;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fb2 != null) {
            fb2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.line = hSprite;
        this.line.alpha = 0.2;
        this.saves = ([] : Array<SaveWindow>);
        super.createControlLabel(cast ([{ acts: [21], label: Lang.t.get("Supprimer", null), cond: function(): Bool {
        if (!this.isCopying) {
            if (this.saves[this.curSaveId] != null) {
                return this.saves[this.curSaveId].si.exists;
            }
        }
        return false;
    } }, { acts: [20], label: Lang.t.get("Copier", null), cond: function(): Bool {
        if (!this.isCopying) {
            if (this.saves[this.curSaveId] != null) {
                return this.saves[this.curSaveId].si.exists;
            }
        }
        return false;
    } }, { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) }, { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }] : Array<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }>));
        this.saveMask = new h2d.Mask(0, 0, this.fb);
        this.fSave = new h2d.Flow(this.saveMask);
        this.selection = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.fSave.onBeforeReflow = function(): Void {
        var customStageWidth: Int;
        var arg0FSave: h2d.Flow = this.fSave;
        arg0FSave.x = 0.0;
        this.fSave.removeChildren();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        var widF: Float = customStageWidth;
        this.saveMask.width = Std.int(widF);
        this.fSave.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var wid: Int = Std.int(this.get_pixelScale() * 200.0);
        var hei: Int = Std.int(this.get_pixelScale() * 250.0);
        this.saves = ([] : Array<SaveWindow>);
        for (i in tool.Save.listSlots(true)) {
            var sw: SaveWindow = new SaveWindow(this, wid, hei, i);
            this.fSave.addChild(sw);
            this.saves.push(sw);
        }
        this.fSave.addChild(this.selection);
        this.fSave.getProperties(this.selection).set_isAbsolute(true);
    };
        this.boxScroller = UIBox.drawBoxMain(this.saveMask.width * 0.9, 10.0 * this.get_pixelScale(), 0, 0, 856613, null);
        this.saveMask.addChild(this.boxScroller);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var saveMask: h2d.Object = this.saveMask;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (saveMask != null) {
            saveMask.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX, Float);
        pivot3.centerFactorY = cast(centerFactorY, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite2;
        this.inter = new h2d.Interactive(0.0, 0.0, this.saveMask, null);
        this.inter.propagateEvents = true;
        this.inter.onWheel = function(e: hxd.Event) {
        var flag: Bool;
        var flag2: Bool;
                if (this.controller != null) {
            var arg0Controller: tool.Controller.ControllerAccess = this.controller;
            flag = arg0Controller.manualLock || arg0Controller.parent.isLocked || arg0Controller.parent.exclusiveId != null && arg0Controller.parent.exclusiveId != arg0Controller.id || Sys.time() < arg0Controller.parent.suspendTimer;
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        if (!(e.wheelDelta > 0.0 && this.fSave.x > -this.fSave.get_outerWidth() + this.saveMask.width - Std.int(this.get_pixelScale() * 10.0))) {
            flag2 = e.wheelDelta < 1.0 && this.fSave.x < Std.int(this.get_pixelScale() * 10.0);
        } else {
            flag2 = true;
        }
        if (flag2) {
            var arg0SliderScroller2: HSprite = this.sliderScroller;
            var boxScrollerX: Float = this.boxScroller.x;
            var arg0BoxScroller: UIBox = this.boxScroller;
            var n: Int = arg0BoxScroller.wid + Std.int(arg0BoxScroller.padH * arg0BoxScroller.get_pixelScale()) * 2;
            var value: Float = -(this.fSave.x / (this.fSave.get_outerWidth() - this.saveMask.width));
            arg0SliderScroller2.x = boxScrollerX + n * (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
            if (e.wheelDelta > 0.0) {
                var arg0FSave: h2d.Flow = this.fSave;
                var x: Float = arg0FSave.x - Std.int(this.get_pixelScale() * 50.0);
                arg0FSave.x = x;
            } else {
                if (e.wheelDelta < 1.0) {
                    var arg0FSave2: h2d.Flow = this.fSave;
                    var x2: Float = arg0FSave2.x + Std.int(this.get_pixelScale() * 50.0);
                    arg0FSave2.x = x2;
                }
            }
            var fSaveX: Float = this.fSave.x;
            if (Std.int(this.get_pixelScale() * 10.0) < fSaveX) {
                var arg0FSave3: h2d.Flow = this.fSave;
                var x3: Int = Std.int(this.get_pixelScale() * 10.0);
                arg0FSave3.x = x3;
            }
            var fSaveX2: Float = this.fSave.x;
            if (fSaveX2 < -this.fSave.get_outerWidth() + this.saveMask.width - Std.int(this.get_pixelScale() * 10.0)) {
                var arg0FSave4: h2d.Flow = this.fSave;
                var outerWidth: Int = this.fSave.get_outerWidth();
                var saveMaskWidth: Int = this.saveMask.width;
                var n2: Int = Std.int(this.get_pixelScale() * 10.0);
                arg0FSave4.x = -outerWidth + saveMaskWidth - n2;
            }
            var arg0Tw: Tweenie = this.tw;
            var boxScrollerX2: Float = this.boxScroller.x;
            var arg0BoxScroller2: UIBox = this.boxScroller;
            var n3: Int = arg0BoxScroller2.wid + Std.int(arg0BoxScroller2.padH * arg0BoxScroller2.get_pixelScale()) * 2;
            var value2: Float = -(this.fSave.x / (this.fSave.get_outerWidth() - this.saveMask.width));
            var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }

            var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.sliderScroller.x; }, function(_setV: Dynamic): Void {
                var arg0SliderScroller: HSprite = this.sliderScroller;
                arg0SliderScroller.x = cast(_setV, Float);
            }, null, boxScrollerX2 + n3 * (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2)), TType.TEaseOut, cast(v02, Float) * 1000.0);
        }
    };
        this.curSaveId = 0;
        this.onResize();
        var fb3: FlowBox = this.fb;
        var y2: Float = fb3.y;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fb3.y = y2 - customStageHeight;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(_setV, Float);
    }, null, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
        _tween.onEnd = function(): Void {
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
            var value: Float = this.saves[this.curSaveId].x + this.saves[this.curSaveId].wid + newX;
            if (this.saveMask.width - Std.int(this.get_pixelScale() * 10.0) < value) {
                newX = -(this.saves[this.curSaveId].x + this.saves[this.curSaveId].wid - this.saveMask.width + Std.int(this.get_pixelScale() * 10.0));
            }
            var value2: Float = this.saves[this.curSaveId].x + newX;
            if (value2 < Std.int(this.get_pixelScale() * 10.0)) {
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
                fSave2.x = newX;
                var sliderScroller: HSprite;
                sliderScroller = this.sliderScroller;
                var boxScrollerX: Float;
                boxScrollerX = this.boxScroller.x;
                var boxScroller2: UIBox;
                boxScroller2 = this.boxScroller;
                var n: Int;
                n = boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2;
                var value3: Float;
                value3 = -(newX / (this.fSave.get_outerWidth() - this.saveMask.width));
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
                value4 = -(newX / (this.fSave.get_outerWidth() - this.saveMask.width));
                var v02: Null<Float>;
                layoutKey = "ts_speedCursor";
                v02 = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + layoutKey;
                }

                var _tween: Tween;
                _tween = tw2.create_(function(): Dynamic { return this.sliderScroller.x; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.x = cast(_setV, Float);
    }, null, boxScrollerX2 + n2 * (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4)), TType.TEaseOut, cast(v02, Float) * 1000.0);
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
        arg0FSave.x = cast(_setV, Float);
    }, null, newX, TType.TEaseOut, cast(v03, Float) * 1000.0);
            }
        } else {
            var fSave3: h2d.Flow = this.fSave;
            var x: Int = Std.int(this.saveMask.width - this.fSave.get_innerWidth()) >> 1;
            fSave3.x = x;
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
        var selection2: h2d.ScaleGrid = this.selection;
        var x: Float = this.saves[this.curSaveId].x - Std.int(this.get_pixelScale() * 4.0);
        var y: Float = this.saves[this.curSaveId].y - Std.int(this.get_pixelScale() * 4.0);
        selection2.x = x;
        selection2.y = y;
        var selection4: h2d.ScaleGrid = this.selection;
        var wid: Int = this.saves[this.curSaveId].wid;
        var n: Int = Std.int(this.get_pixelScale() * 7.0);
        var pixelScale: Float = this.get_pixelScale();
        selection4.set_width(Std.int((wid + n) / pixelScale));
        var selection3: h2d.ScaleGrid = this.selection;
        var hei: Int = this.saves[this.curSaveId].hei;
        var n2: Int = Std.int(this.get_pixelScale() * 8.0);
        var pixelScale2: Float = this.get_pixelScale();
        selection3.set_height(Std.int((hei + n2) / pixelScale2));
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
                var fSave: h2d.Flow = this.fSave;
                fSave.x = oldX;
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
        var inlineL113: String = GetText.inlineL113(Lang.t, "Êtes vous sûr de vouloir supprimer cette sauvegarde ?", null);
        var fn: (Void -> Void) = function() {
        var index: Null<Int>;
        this.fControlLabel.set_visible(true);
        if (this.saves[this.curSaveId].si.index < 0) {
            index = null;
        } else {
            index = this.saves[this.curSaveId].si.index;
        }
        tool.Save.delete(index);
        this.fSave.reflow();
    };
        var visible: (Void -> Bool) = () -> this.fControlLabel.set_visible(true);
        var visible2: (Void -> Void);
        visible2 = visible;
        new Confirmation(this, inlineL113, fn, visible2, null, null, null);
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
            tw2.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(alpha: Dynamic): Void { this.fControlLabel.alpha = cast(alpha, Float); }, null, 0.0, null, 100.0);
            var tw3: Tweenie = this.tw;
            tw3.create_(function(): Dynamic { return this.fb.y; }, function(alpha: Dynamic): Void {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(alpha, Float);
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
        var fSave: h2d.Flow = this.fSave;
        var y: Float = Std.int(this.get_pixelScale() * 3.0);
        fSave.y = y;
        var outerHeight: Int = this.fSave.get_outerHeight();
        var n: Int = Std.int(this.get_pixelScale() * 30.0);
        this.saveMask.height = outerHeight + n;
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
        var x: Float = saveMaskWidth2 - (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2) >> 1;
        var y2: Float = this.fSave.y + this.fSave.get_outerHeight() + Std.int(this.get_pixelScale() * 8.0);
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
        var line3: HSprite = this.line;
        var n2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) - Std.int(this.get_pixelScale() * 12.0);
        var line2: HSprite = this.line;
        var iPoint: h2d.col.IPoint;
        if (!line2.destroyed && line2.lib != null && line2.groupName != null && line2.frameData != null) {
            var frameData: FrameData = line2.frameData;
            line2.rawTile.setPosition(frameData.x, frameData.y);
            line2.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            if (line2.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(line2.pivot.coordX + realX2);
                iPoint.y = -Std.int(line2.pivot.coordY + realY2);
            } else {
                if (line2.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid * line2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * line2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line2.rawTile.width;
            var rawTileHeight: Float = line2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (line2.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(line2.pivot.coordX);
                iPoint.y = -Std.int(line2.pivot.coordY);
            } else {
                if (line2.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth * line2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * line2.pivot.centerFactorY);
                }
            }
        }
        line2.rawTile.dx = iPoint.x;
        line2.rawTile.dy = iPoint.y;
        line3.scaleX = n2 / line2.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale2: Float = this.get_pixelScale();
        line4.scaleY = pixelScale2;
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
        var pixelScale3: Float = this.get_pixelScale();
        selection.scaleX = pixelScale3;
        selection.scaleY = pixelScale3;
        this.select(this.curSaveId, true);
    }

    public override function update(): Void {
        super.update();
        if (this.controller == null) {
            return;
        }
        var isPressedDir: Bool;
        if (this.curSaveId < this.saves.length - 1) {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var isDownDir: Bool = controller6.isDownDir(13);
            isPressedDir = isDownDir && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            isPressedDir = controller7.isPressedDir(13);
        }
        if (isPressedDir) {
            this.select(this.curSaveId + 1);
            var cdRecv1 = this.cd;
            var cdFps1 = this.cd;
            cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
            this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
        }
        var isPressedDir2: Bool;
        if (this.curSaveId > 0) {
            var controller8: tool.Controller.ControllerAccess = this.controller;
            var isDownDir2: Bool = controller8.isDownDir(11);
            isPressedDir2 = isDownDir2 && !this.cd.fastCheck.exists(54525952);
        } else {
            var controller9: tool.Controller.ControllerAccess = this.controller;
            isPressedDir2 = controller9.isPressedDir(11);
        }
        if (isPressedDir2) {
            this.select(this.curSaveId - 1);
            var cdRecv2 = this.cd;
            var cdFps2 = this.cd;
            cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
            this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
        }
        var controller10: tool.Controller.ControllerAccess = this.controller;
        var isDownDir3: Bool = controller10.isDownDir(13);
        var flag: Bool;
        if (!isDownDir3) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var isDownDir4: Bool = controller2.isDownDir(11);
            flag = !isDownDir4;
        } else {
            flag = false;
        }
        if (flag) {
            var cd6: Cooldown = this.cd;
            for (item in cd6.cdList) {
                if (item.k == 218103808) {
                    cd6.cdList.remove(item);
                    item.frames = 0.0;
                    item.cb = null;
                    cd6.fastCheck.remove(item.k);
                    break;
                }
            }
        }
        var controller11: tool.Controller.ControllerAccess = this.controller;
        var isPressed: Bool = controller11.isPressed(14);
        if (isPressed) {
            this.onValidate();
        } else {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var isPressed2: Bool = controller3.isPressed(21);
            if (isPressed2) {
                this.onDelete();
            } else {
                var controller4: tool.Controller.ControllerAccess;
                controller4 = this.controller;
                var isPressed3: Bool = controller4.isPressed(20);
                if (isPressed3) {
                    this.onCopy();
                } else {
                    var controller5: tool.Controller.ControllerAccess;
                    controller5 = this.controller;
                    var isPressed4: Bool = controller5.isPressed(16);
                    if (isPressed4) {
                        this.onCancel();
                    }
                }
            }
        }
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

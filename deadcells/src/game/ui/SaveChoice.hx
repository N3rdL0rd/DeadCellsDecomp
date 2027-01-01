// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import pr.TitleScreen;
import libs.Cooldown.CdInst;
import ui.icon.Icon;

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
        this.title = Assets.makeMedievalText(Lang.t.get("SAUVEGARDES",null), null, this.fb, null);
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

            arg0Tw.createS(this.sliderScroller.x, boxScrollerX2 + n3 * (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2)), TType.TEaseOut, cast(v02, Float));
        }
    };
        this.curSaveId = 0;
        this.onResize();
        var fb3: FlowBox = this.fb;
        var y2: Float = fb3.y;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fb3.y = y2 - customStageHeight;
        this.fControlLabel.alpha = 0.0;

        this.tw.createMs(this.fb.y, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void {

        this.tw.createMs(this.fControlLabel.alpha, 1.0, 100.0);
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
            Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_click1, 0.5);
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

                tw2.createS(this.sliderScroller.x, boxScrollerX2 + n2 * (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4)), TType.TEaseOut, cast(v02, Float));
                var tw3: Tweenie;
                tw3 = this.tw;
                var v03: Null<Float>;
                layoutKey = "ts_speedCursor";
                v03 = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v03 == null) {
                    throw "Castle - GUI : there is no float value for " + layoutKey;
                }

                tw3.createS(this.fSave.x, newX, TType.TEaseOut, cast(v03, Float));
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
                Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_select, null);
                this.fControlLabel.set_visible(false);
                new Confirmation(this, ((Lang.t.get("Êtes vous sûr de vouloir copier la sauvegarde de l'emplacement 0::from:: à l'emplacement 0::to:: ?",{ _from: this.copyFromSlot + 1, _to: this.saves[this.curSaveId].si.index + 1 }) : LocaleString).add(Lang.t.untranslated("\n\n")) : LocaleString).add(Lang.t.get("(L'actuelle sauvegarde sur l'emplacement 0::to:: sera écrasé !)",{ _to: this.saves[this.curSaveId].si.index + 1 })), function() {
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
                Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_select, null);
                Main.ME.options.curSlot = this.saves[this.curSaveId].si.index;
                Main.ME.options.save();
                var oldX: Float = this.fSave.x;
                this.fSave.reflow();
                var fSave: h2d.Flow = this.fSave;
                fSave.x = oldX;
                this.moveSelection();
            } else {
                Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_error, null);
            }
        }
    }

    public function onDelete(): Void {
        if (!this.saves[this.curSaveId].si.exists) {
            return;
        }
        this.fControlLabel.set_visible(false);
        Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_select, null);
        var text: String = Lang.t.get("Êtes vous sûr de vouloir supprimer cette sauvegarde ?",null);
        var onValidate: (Void -> Void) = function() {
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
        new Confirmation(this, text, onValidate, visible2, null, null, null);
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
        Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_back, null);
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
            this.tw.createMs(this.fControlLabel.alpha, 0.0, 100.0);
            this.tw.createMs(this.fb.y, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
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
            isPressedDir = isDownDir && !this.cd.has("moveLock");
        } else {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            isPressedDir = controller7.isPressedDir(13);
        }
        if (isPressedDir) {
            this.select(this.curSaveId + 1);
            var cdRecv1 = this.cd;
            var cdFps1 = this.cd;
            cdRecv1.setF("moveLock", (this.cd.has("fast") ? 0.06 : 0.2) * cdFps1.baseFps, true, null);
            this.cd.setS("fast", 0.3, true, null);
        }
        var isPressedDir2: Bool;
        if (this.curSaveId > 0) {
            var controller8: tool.Controller.ControllerAccess = this.controller;
            var isDownDir2: Bool = controller8.isDownDir(11);
            isPressedDir2 = isDownDir2 && !this.cd.has("moveLock");
        } else {
            var controller9: tool.Controller.ControllerAccess = this.controller;
            isPressedDir2 = controller9.isPressedDir(11);
        }
        if (isPressedDir2) {
            this.select(this.curSaveId - 1);
            var cdRecv2 = this.cd;
            var cdFps2 = this.cd;
            cdRecv2.setF("moveLock", (this.cd.has("fast") ? 0.06 : 0.2) * cdFps2.baseFps, true, null);
            this.cd.setS("fast", 0.3, true, null);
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
            this.cd.unset("fast");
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

class SaveWindow extends h2d.Layers {
    public var si: { @:optional var dlcMask: Null<Int>; var exists: Bool; @:optional var header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }; var index: Int; @:optional var lastChange: Date; var loadError: Bool; var usable: Bool; @:optional var user: User; @:optional var versionNumber: Null<Float>; };
    public var wid: Int;
    public var hei: Int;

    public function new(save: SaveChoice, wid: Int, hei: Int, si: { @:optional var dlcMask: Null<Int>; var exists: Bool; @:optional var header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }; var index: Int; @:optional var lastChange: Date; var loadError: Bool; var usable: Bool; @:optional var user: User; @:optional var versionNumber: Null<Float>; }) {
        super(null);
        this.si = si;
        this.wid = wid;
        this.hei = hei;
        var inter: h2d.Interactive = new h2d.Interactive(wid, hei, null, null);
        super.addChild(inter);
        {
            var saveCd: Cooldown = save.cd;
            var n: Int = 281018368 | (si.index & 4194303);
            var duration = 1.0;
            var cb: Void -> Void = function():Void {
                inter.onMove = (e) -> {
                    var indexOf: Int = save.saves.indexOf(this, null);
                    save.select(indexOf);
                    return;
                };
                inter.onClick = (e) -> {
                    var indexOf: Int = save.saves.indexOf(this, null);
                    save.select(indexOf);
                    save.onValidate();
                    return;
                };
            };
            duration = Math.ffloor(duration * 1000.0) / 1000.0;
            var getCdObject: CdInst = saveCd._getCdObject(n);
            if (getCdObject == null || !(duration < getCdObject.frames) || !(false:Bool)) {
                if (duration <= 0.0) {
                    if (getCdObject != null) {
                        saveCd.cdList.remove(getCdObject);
                        getCdObject.frames = 0.0;
                        getCdObject.cb = null;
                        saveCd.fastCheck.remove(getCdObject.k);
                    }
                } else {
                    saveCd.fastCheck.set(n, true);
                    if (getCdObject != null) {
                        getCdObject.frames = duration;
                    } else {
                        saveCd.cdList.push(new CdInst(n, duration));
                    }
                }
                if (cb != null) {
                    if (duration <= 0.0) {
                        inter.onMove = (e) -> {
                            var indexOf: Int = save.saves.indexOf(this, null);
                            save.select(indexOf);
                            return;
                        };
                        inter.onClick = (e) -> {
                            var indexOf: Int = save.saves.indexOf(this, null);
                            save.select(indexOf);
                            save.onValidate();
                            return;
                        };
                    } else {
                        var getCdObject2: CdInst = saveCd._getCdObject(n);
                        if (getCdObject2 == null) {
                            throw 'cannot bind onComplete($n): cooldown $n isn\'t running';
                        }
                        getCdObject2.cb = cb;
                    }
                }
            }
        }
        var isCurSlot: Bool = Main.ME.options.curSlot == si.index;
        var pixelScale: Float = save.get_pixelScale();
        var pixel: ((Float) -> Int) = save.pixel;
        var box: UIBox = UIBox.drawBoxMain(wid, hei, 0, 0, 0, null);
        box.alpha = (isCurSlot ? 0.05 : 0.2);
        super.addChild(box);
        var outlineBox: UIBox = UIBox.drawBoxOutline(wid, hei, 0, 0, 1067633, null);
        super.addChild(outlineBox);
        if (isCurSlot) {
            {
                var n2: Null<Int> = 0;
                var centerFactorX: Null<Float> = cast 1;
                var centerFactorY: Null<Float> = cast 1;
                var zzSmooth0: Null<Bool> = null;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (n2 == null) {
                    n2 = 0;
                }
                var gbBot: HSprite = new HSprite(Assets.ui, "gradientBot", n2);
                super.addChild(gbBot);
                var gbBotPivot: SpritePivot = gbBot.pivot;
                gbBotPivot.centerFactorX = cast(centerFactorX, Float);
                gbBotPivot.centerFactorY = cast(centerFactorY, Float);
                gbBotPivot.usingFactor = true;
                gbBotPivot.isUndefined = false;
                if (zzSmooth0 != null) {
                    gbBot.smooth = zzSmooth0;
                }
                gbBot.fitToBox(wid - pixel(1.0), (pixel(56.0) : Float), true);
                gbBot.alpha = 0.15;
                {
                    var gbBotColor: h3d.Vector = gbBot.color;
                    var value2: Null<Float> = 1.0;
                    if (value2 == null) {
                        value2 = 1.0;
                    }
                    var color: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 2075850;
                    gbBotColor.x = (color >> 16 & 255) / 255.0;
                    gbBotColor.y = (color >> 8 & 255) / 255.0;
                    gbBotColor.z = (color & 255) / 255.0;
                    gbBotColor.w = (color >>> 24) / 255.0;
                }
                var x: Float = wid - pixel(1.0);
                var botY:Float = hei - pixel(1.0);
                gbBot.x = x;
                gbBot.y = botY;
            }
            {
                var n4: Null<Int> = 0;
                var centerFactorX2: Null<Float> = cast 1;
                var centerFactorY2: Null<Float> = cast 1;
                var zzSmooth1: Null<Bool> = null;
                if (centerFactorY2 == null) {
                    centerFactorY2 = 0.0;
                }
                if (centerFactorX2 == null) {
                    centerFactorX2 = 0.0;
                }
                if (n4 == null) {
                    n4 = 0;
                }
                var gbTop: HSprite = new HSprite(Assets.ui, "gradientBot", n4);
                super.addChild(gbTop);
                var gbTopPivot: SpritePivot = gbTop.pivot;
                gbTopPivot.centerFactorX = cast(centerFactorX2, Float);
                gbTopPivot.centerFactorY = cast(centerFactorY2, Float);
                gbTopPivot.usingFactor = true;
                gbTopPivot.isUndefined = false;
                if (zzSmooth1 != null) {
                    gbTop.smooth = zzSmooth1;
                }
                gbTop.fitToBox(wid - pixel(1.0), (pixel(56.0) : Float), true);
                gbTop.scaleX *= -1.0;
                gbTop.scaleY *= -1.0;
                gbTop.alpha = 0.15;
                {
                    var gbTopColor: h3d.Vector = gbTop.color;
                    var value3: Null<Float> = 1.0;
                    if (value3 == null) {
                        value3 = 1.0;
                    }
                    var color = Std.int(cast(value3, Float) * 255.0) << 24 | 2075850;
                    gbTopColor.x = (color >> 16 & 255) / 255.0;
                    gbTopColor.y = (color >> 8 & 255) / 255.0;
                    gbTopColor.z = (color & 255) / 255.0;
                    gbTopColor.w = (color >>> 24) / 255.0;
                }
                var pixel2: Float = pixel(1.0);
                var topY: Float = pixel(1.0);
                gbTop.x = pixel2;
                gbTop.y = topY;
            }
            {
                var n5: Null<Int> = 0;
                var centerFactorX3: Null<Float> = cast 1;
                var centerFactorY3: Null<Float> = cast 1;
                var zzSmooth2: Null<Bool> = null;
                if (centerFactorY3 == null) {
                    centerFactorY3 = 0.0;
                }
                if (centerFactorX3 == null) {
                    centerFactorX3 = 0.0;
                }
                if (n5 == null) {
                    n5 = 0;
                }
                var logo: HSprite = new HSprite(Assets.ui, "logoDeadCellsSmall", n5);
                super.addChild(logo);
                var logoPivot: SpritePivot = logo.pivot;
                logoPivot.centerFactorX = cast(centerFactorX3, Float);
                logoPivot.centerFactorY = cast(centerFactorY3, Float);
                logoPivot.usingFactor = true;
                logoPivot.isUndefined = false;
                if (zzSmooth2 != null) {
                    logo.smooth = zzSmooth2;
                }
                logo.scaleX = pixelScale;
                logo.scaleY = pixelScale;
                logo.x = wid;
                logo.y = hei;
            }
        }
        var text2: String = (isCurSlot ? Lang.t.get("0::index:: (actif)",{ _index: si.index + 1 }) : Lang.t.get("0::index::",{ _index: si.index + 1 }));
        var tSlot: Text = Assets.makeText(text2, null, true, this);
        var text: String;
        if (si != null && si.header != null && si.header.buildDate == tool.Save.DEBUG_MAGIC_BUILD_DATE) {
            var tSlotText: String = tSlot.text;
            var untranslated2: String = Lang.t.untranslated(" - ");
            var langT: GetText = Lang.t;
            tSlot.set_text(tSlotText + (untranslated2 : LocaleString).add(langT.untranslated("\n{Saved with debug build v." + si.versionNumber + " (" + si.header.version.substr(0, 8) + ")@TE}")));
        }
        if (si.versionNumber != null && si.versionNumber != (Main.GAME_VERSION : Float)) {
            var tSlotText2: String = tSlot.text;
            var untranslated3: String = Lang.t.untranslated(" - ");
            var langT2: GetText = Lang.t;
            tSlot.set_text(tSlotText2 + (untranslated3 : LocaleString).add(langT2.untranslated("{Update " + si.versionNumber + "@CC}")));
        }
        tSlot.maxWidthWanted = wid;
        tSlot.onResize();
        tSlot.set_textAlign(h2d.Text.Align.Center);
        var pixel3: Float = pixel(3.0);
        tSlot.y = pixel3;
        var zzSmooth3: Null<Bool> = null;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        super.addChild(line);
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        if (zzSmooth3 != null) {
            line.smooth = zzSmooth3;
        }
        {
            var n6: Int = wid - pixel(6.0);
            var iPoint: h2d.col.IPoint;
            if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
                var lineFrameData: FrameData = line.frameData;
                line.rawTile.setPosition(lineFrameData.x, lineFrameData.y);
                line.rawTile.setSize(lineFrameData.wid, lineFrameData.hei);
                var realX2: Float = lineFrameData.realX;
                var realY2: Float = lineFrameData.realY;
                var realWid2: Float = lineFrameData.realWid;
                var realHei2: Float = lineFrameData.realHei;
                iPoint = new h2d.col.IPoint();
                var rpPivot = line.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    iPoint.x = -Std.int(line.pivot.coordX + realX2);
                    iPoint.y = -Std.int(line.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = line.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        iPoint.x = -Std.int(realWid2 * line.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei2 * line.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = line.rawTile.width;
                var rawTileHeight: Float = line.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var rpPivot3 = line.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    iPoint.x = -Std.int(line.pivot.coordX);
                    iPoint.y = -Std.int(line.pivot.coordY);
                } else {
                    var rpPivot4 = line.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * line.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * line.pivot.centerFactorY);
                    }
                }
            }
            line.rawTile.dx = iPoint.x;
            line.rawTile.dy = iPoint.y;
            line.scaleX = n6 / line.rawTile.width;
        }
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        var pixel4: Float = pixel(3.0);
        var y: Float = tSlot.y + Std.int(tSlot.get_textHeight() * tSlot.scaleY) + pixel(3.0);
        line.x = pixel4;
        line.y = y;
        var tEmpty: Text;
        if (!si.exists) {
            tEmpty = Assets.makeText(Lang.t.get("Vide",null), null, true, this);
            tEmpty.maxWidthWanted = wid;
            tEmpty.onResize();
            tEmpty.set_textAlign(h2d.Text.Align.Center);
            var y2: Float = (hei - Std.int(tEmpty.get_textHeight() * tEmpty.scaleY)) * 0.5;
            tEmpty.x = 0.0;
            tEmpty.y = y2;
            return;
        }
        if (si.loadError) {
            if (si.versionNumber == (cast 20)) {
                text = Lang.t.untranslated("This save was used in the private alpha of \"Fatal Falls\".\n" + "It is incompatible with the current version of the game but will unlock when \"Fatal Falls\" is released.\n" + "We sincerely apologise for the inconvenience.");
            } else {
                text = Lang.t.get("Error while loading this save.",null);
            }
            var color: Int = (si.versionNumber == (cast 20) ? 16776960 : 16711680);
            tEmpty = Assets.makeText(text, color, true, this);
            tEmpty.maxWidthWanted = wid;
            tEmpty.onResize();
            tEmpty.set_textAlign(h2d.Text.Align.Center);
            var y3: Float = (hei - Std.int(tEmpty.get_textHeight() * tEmpty.scaleY)) * 0.5;
            tEmpty.x = 0.0;
            tEmpty.y = y3;
            return;
        }
        if (!si.usable || si.user == null) {
            tEmpty = Assets.makeText(Lang.t.get("Sauvegarde incompatible avec la version actuelle du jeu",null), null, true, this);
            tEmpty.maxWidthWanted = wid;
            tEmpty.onResize();
            tEmpty.set_textAlign(h2d.Text.Align.Center);
            var y4: Float = (hei - Std.int(tEmpty.get_textHeight() * tEmpty.scaleY)) * 0.5;
            tEmpty.x = 0.0;
            tEmpty.y = y4;
            return;
        }
        var strDate = (si.lastChange == null ? Lang.t.untranslated("") : Lang.t.get("::d::/::m::/::y:: ::hour::",{ _d: DateTools.format(si.lastChange, "%d"), _m: DateTools.format(si.lastChange, "%m"), _y: DateTools.format(si.lastChange, "%y"), _hour: DateTools.format(si.lastChange, "%H:%M") }));
        var tTime: Text = Assets.makeText((Lang.t.get("Dernière partie :",null) : LocaleString).add(Lang.t.untranslated("\n" + strDate)), null, true, this);
        tTime.maxWidthWanted = wid;
        tTime.onResize();
        tTime.set_textAlign(h2d.Text.Align.Center);
        var y5: Float = line.y + pixel(3.0);
        tTime.x = 0.0;
        tTime.y = y5;
        var tRun: Text = Assets.makeText((Lang.t.get("Nombre de runs :",null) : LocaleString).add(Lang.t.untranslated("\n" + si.user.userStats.runs)), null, true, this);
        tRun.maxWidthWanted = wid;
        tRun.onResize();
        tRun.set_textAlign(h2d.Text.Align.Center);
        var y6: Float = tTime.y + Std.int(tTime.get_textHeight() * tTime.scaleY) + pixel(10.0);
        tRun.x = 0.0;
        tRun.y = y6;
        var fBossCell: h2d.Flow = new h2d.Flow(this);
        fBossCell.set_horizontalSpacing(pixel(5.0));
        fBossCell.set_minHeight(pixel(24.0));
        {
            var i: Int = 0;
            var br_numGot: Int = si.user.br_numGot();
            while (i < br_numGot) {
                i++;
                var dataTruelle: cdb.Types.IndexId<Dynamic, Dynamic> = Data.truelle;
                var get2: Dynamic = dataTruelle.byId.get("BossCell");
                var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = get2;
                var bmp = new h2d.Bitmap(Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size), fBossCell);
                bmp.scaleX = pixelScale;
                bmp.scaleY = pixelScale;
            }
        }
        fBossCell.reflow();
        var x2: Float = wid - fBossCell.get_outerWidth() >> 1;
        var bossY:Float = hei - fBossCell.get_outerHeight() - pixel(3.0);
        fBossCell.x = x2;
        fBossCell.y = bossY;
        var zzSmooth4: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        super.addChild(hSprite);
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth4 != null) {
            hSprite.smooth = zzSmooth4;
        }
        line = hSprite;
        {
            var br_numGot = wid - pixel(6.0);
            var iPoint2: h2d.col.IPoint;
            if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
                var frameData: FrameData = hSprite.frameData;
                hSprite.rawTile.setPosition(frameData.x, frameData.y);
                hSprite.rawTile.setSize(frameData.wid, frameData.hei);
                var realX3: Float = frameData.realX;
                var realY3: Float = frameData.realY;
                var realWid3: Float = frameData.realWid;
                var realHei3: Float = frameData.realHei;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot5 = hSprite.pivot;
                if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                    iPoint2.x = -Std.int(hSprite.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(hSprite.pivot.coordY + realY3);
                } else {
                    var rpPivot6 = hSprite.pivot;
                    if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * hSprite.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * hSprite.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = hSprite.rawTile.width;
                var rawTileHeight2: Float = hSprite.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot7 = hSprite.pivot;
                if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                    iPoint2.x = -Std.int(hSprite.pivot.coordX);
                    iPoint2.y = -Std.int(hSprite.pivot.coordY);
                } else {
                    var rpPivot8 = hSprite.pivot;
                    if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth2 * hSprite.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * hSprite.pivot.centerFactorY);
                    }
                }
            }
            line.rawTile.dx = iPoint2.x;
            line.rawTile.dy = iPoint2.y;
            line.scaleX = br_numGot / line.rawTile.width;
        }
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        var pixel5: Float = pixel(3.0);
        var y7: Float = fBossCell.y - pixel(4.0);
        line.x = pixel5;
        line.y = y7;
        var fMetaKey: h2d.Flow = new h2d.Flow(this);
        fMetaKey.set_maxWidth(wid - pixel(5.0) * 2);
        fMetaKey.set_multiline(true);
        fMetaKey.set_horizontalSpacing(pixel(5.0));
        fMetaKey.set_minHeight(pixel(24.0));
        for (i in si.user.itemMeta.getAllMetaKeys()) {
            var bmp: Icon = Icon.createItemIcon(i, fMetaKey);
            bmp.scaleX = pixelScale;
            bmp.scaleY = pixelScale;
        }
        fMetaKey.reflow();
        var x3: Float = wid - fMetaKey.get_outerWidth() >> 1;
        var y8: Float = line.y - fMetaKey.get_outerHeight() - pixel(3.0);
        fMetaKey.x = x3;
        fMetaKey.y = y8;
        var zzSmooth5: Null<Bool> = null;
        line = new HSprite(Assets.ui, "walterWhite", 0);
        super.addChild(line);
        var linePivot2: SpritePivot = line.pivot;
        linePivot2.centerFactorX = 0.0;
        linePivot2.centerFactorY = 0.0;
        linePivot2.usingFactor = true;
        linePivot2.isUndefined = false;
        if (zzSmooth5 != null) {
            line.smooth = zzSmooth5;
        }
        var n7: Int = wid - pixel(6.0);
        var iPoint3: h2d.col.IPoint;
        if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
            var lineFrameData2: FrameData = line.frameData;
            line.rawTile.setPosition(lineFrameData2.x, lineFrameData2.y);
            line.rawTile.setSize(lineFrameData2.wid, lineFrameData2.hei);
            var realX4: Float = lineFrameData2.realX;
            var realY4: Float = lineFrameData2.realY;
            var realWid4: Float = lineFrameData2.realWid;
            var realHei4: Float = lineFrameData2.realHei;
            iPoint3 = new h2d.col.IPoint();
            var rpPivot9 = line.pivot;
            if (!rpPivot9.isUndefined && !rpPivot9.usingFactor) {
                iPoint3.x = -Std.int(line.pivot.coordX + realX4);
                iPoint3.y = -Std.int(line.pivot.coordY + realY4);
            } else {
                var rpPivot10 = line.pivot;
                if (!rpPivot10.isUndefined && rpPivot10.usingFactor) {
                    iPoint3.x = -Std.int(realWid4 * line.pivot.centerFactorX + realX4);
                    iPoint3.y = -Std.int(realHei4 * line.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = line.rawTile.width;
            var rawTileHeight3: Float = line.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            var rpPivot11 = line.pivot;
            if (!rpPivot11.isUndefined && !rpPivot11.usingFactor) {
                iPoint3.x = -Std.int(line.pivot.coordX);
                iPoint3.y = -Std.int(line.pivot.coordY);
            } else {
                var rpPivot12 = line.pivot;
                if (!rpPivot12.isUndefined && rpPivot12.usingFactor) {
                    iPoint3.x = -Std.int(rawTileWidth3 * line.pivot.centerFactorX);
                    iPoint3.y = -Std.int(rawTileHeight3 * line.pivot.centerFactorY);
                }
            }
        }
        line.rawTile.dx = iPoint3.x;
        line.rawTile.dy = iPoint3.y;
        line.scaleX = n7 / line.rawTile.width;
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        var pixel6: Float = pixel(3.0);
        var y9: Float = fMetaKey.y - pixel(4.0);
        line.x = pixel6;
        line.y = y9;
        var fMeta: h2d.Flow = new h2d.Flow(this);
        fMeta.set_maxWidth(wid - pixel(5.0) * 2);
        fMeta.set_multiline(true);
        fMeta.set_horizontalSpacing(fMeta.set_verticalSpacing(pixel(5.0)));
        if (si.user.itemMeta.getHealingsCount() > 0) {
            var healingsCount: Int = si.user.itemMeta.getHealingsCount();
            var itemIcon: String = switch (healingsCount) {
                case 1: "Flask1";
                case 2: "Flask2";
                case 3: "Flask3";
                default: "Flask4";
            }
            var createItemIcon2: Icon = Icon.createItemIcon(itemIcon, fMeta);
            createItemIcon2.scaleX = pixelScale;
            createItemIcon2.scaleY = pixelScale;
        }
        if (si.user.itemMeta.getMetaMoneyCount() > 0) {
            var metaMoneyCount: Int = si.user.itemMeta.getMetaMoneyCount();
            var itemIcon2: String = switch (metaMoneyCount) {
                case 1: "Money1";
                case 2: "Money2";
                case 3: "Money3";
                case 4: "Money4";
                default: "Money5";
            }
            var createItemIcon3: Icon = Icon.createItemIcon(itemIcon2, fMeta);
            createItemIcon3.scaleX = pixelScale;
            createItemIcon3.scaleY = pixelScale;
        }
        if (si.user.itemMeta.getRecycleCount() > 0) {
            var createItemIcon4: Icon = Icon.createItemIcon((si.user.itemMeta.getRecycleCount() == 1 ? "Recycling1" : "Recycling2"), fMeta);
            createItemIcon4.scaleX = pixelScale;
            createItemIcon4.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("RandomCC")) {
            var createItemIcon5: Icon = Icon.createItemIcon("RandomCC", fMeta);
            createItemIcon5.scaleX = pixelScale;
            createItemIcon5.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("RandomBow")) {
            var createItemIcon6: Icon = Icon.createItemIcon("RandomBow", fMeta);
            createItemIcon6.scaleX = pixelScale;
            createItemIcon6.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("RandomShield")) {
            var createItemIcon7: Icon = Icon.createItemIcon("RandomShield", fMeta);
            createItemIcon7.scaleX = pixelScale;
            createItemIcon7.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("ShopRerolls")) {
            var createItemIcon8: Icon = Icon.createItemIcon("ShopRerolls", fMeta);
            createItemIcon8.scaleX = pixelScale;
            createItemIcon8.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("ShopCategories")) {
            var createItemIcon9: Icon = Icon.createItemIcon("ShopCategories", fMeta);
            createItemIcon9.scaleX = pixelScale;
            createItemIcon9.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("PokebombUnlock")) {
            var createItemIcon10: Icon = Icon.createItemIcon("PokebombUnlock", fMeta);
            createItemIcon10.scaleX = pixelScale;
            createItemIcon10.scaleY = pixelScale;
        }
        fMeta.reflow();
        var x4: Float = wid - fMeta.get_outerWidth() >> 1;
        var y10: Float = line.y - pixel(3.0) - fMeta.get_outerHeight();
        fMeta.x = x4;
        fMeta.y = y10;
    }
}

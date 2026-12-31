// This file has been completely decompiled.
package ui;

import ui.OptionsBase as Pkg_libs_Cooldown_OptionsBase;
import libs.Process as Pkg_libs_Process;

import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.slider.ColorHueSlider;
import shader.slider.ColorSatSlider;
import shader.slider.ColorValSlider;
import steam.Api;
import ui.BG;
import ui.ControlIcon;
import ui.OptionsBase.OptionWidget as Pkg_ui_OptionsBase_OptionWidget;
import ui.OptionsSection;
import ui.Pause;
import ui.Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import pr.TitleScreen;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_23611;
import libs.Cooldown.__ClosureCtx_23645;
import libs.Cooldown.__ClosureCtx_23660;
import libs.Cooldown.__ClosureCtx_23662;
import libs.Cooldown.__ClosureCtx_23668;
import libs.Cooldown.__ClosureCtx_23679;
import libs.Cooldown.__ClosureCtx_23683;

class OptionWidget extends h2d.Flow {
    public var options: Pkg_libs_Cooldown_OptionsBase;
    public var onValidate: (Void -> Void);
    public var onUpdate: (Void -> Void);
    public var isSlider: Bool;
    public var isList: Bool;
    public var isInScroller: Bool;
    public var selectionIsMiddle: Bool;
    public var refreshIcon: (Void -> Void);
    public var needResize: Bool;

    public function new(opt: Pkg_libs_Cooldown_OptionsBase, parent: h2d.Object) {
        this.needResize = false;
        super(parent);
        this.options = opt;
        this.isSlider = false;
        this.isInScroller = false;
        this.selectionIsMiddle = false;
        super.set_horizontalSpacing(Std.int(8.0 * Main.ME.pixelScale));
        var str: String = (opt.curSection == opt.mainSection ? "op_paddingLeftMain" : "op_paddingLeftSub");
        var v02: Null<Float> = (cast Data.gui.byId.get(str) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + str;
        }
        var value: Float = cast(v02, Float) * 0.01;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        super.set_paddingLeft(Std.int(value * customStageWidth));
        super.set_verticalAlign(h2d.Flow.FlowAlign.Top);
        super.set_enableInteractive(true);
        this.interactive.set_cursor(hxd.Cursor.Button);
        var interactive: h2d.Interactive = this.interactive;
        interactive.x = this.paddingLeft;
    }

    public dynamic function getGlobalX(): Float {
        return this.options.selection.parent.globalToLocal(super.localToGlobal(null)).x + this.paddingLeft;
    }

    public dynamic function getGlobalY(): Float {
        return this.options.selection.parent.globalToLocal(super.localToGlobal(null)).y;
    }
}

class OptionsBase extends Process {
    public static var KEYS: Array<Int> = [8, 9, 13, 16, 17, 18, 27, 32, 33, 34, 35, 36, 37, 38, 39, 40, 45, 46, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 106, 107, 108, 109, 110, 111, 0, 1, 2, 3, 4];
    public static var PAD_KEYS: Array<Int> = [0, 1, 2, 3, 6, 7, 8, 9, 4, 5, 11, 10];
    public static var LSTICK_PAD_KEYS: Array<Int> = [21, 20, 17, 18];
    public static var RSTICK_PAD_KEYS: Array<Int> = [27, 26, 23, 24];
    public static var DPAD_PAD_KEYS: Array<Int> = [12, 13, 14, 15];
    public static var shouldUpdateEveryWidget: Bool = false;

    public var pauseUI: Pause;
    public var bg: BG;
    public var title: Text;
    public var mainFlow: h2d.Flow;
    public var scrollerFlow: h2d.Flow;
    public var curSection: OptionsSection;
    public var mainSection: OptionsSection;
    public var widgets: Array<Pkg_ui_OptionsBase_OptionWidget>;
    public var widgetsHorizontal: Bool;
    public var curWidgetId: Int;
    public var curMainMenuId: Int;
    public var selection: HSprite;
    public var curSubKeyboard: Int;
    public var pressText: Text;
    public var cbmpScroller: h2d.Mask;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;
    public var controller: tool.Controller.ControllerAccess;
    public var killOnBack: Bool;

    public function new(pauseUI: Pause) {
        this.curSubKeyboard = 0;
        super((pauseUI != null ? pauseUI : Main.ME));
        this.pauseUI = pauseUI;
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.hide(null);
            pr.Game.ME.modalPause();
        }
        this.controller = Boot.ME.controller.createAccess("options", true);
        this.bg = new BG(this);
        this.root.addChildAt(this.bg, 0);
        this.mainFlow = new h2d.Flow(null);
        this.root.addChildAt(this.mainFlow, 2);
        this.title = Assets.makeMedievalText(null, null, null, null);
        this.root.addChildAt(this.title, 0);
        this.initControlLabel();
        var hSprite: HSprite = new HSprite(Assets.ui, "selectLeftRight", 0);
        var zzParent: h2d.Object = null;
        if (zzParent != null) {
            zzParent.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        var zzSmooth: Null<Bool> = null;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.selection = hSprite;
        this.selection.alpha = 0.0;
        this.root.addChildAt(this.selection, 1);
        var pressTxt: String = GetText.inlineL113(Lang.t, "Appuyez sur un bouton. || XBox terminology", null);
        this.pressText = new Text(null, true, null);
        this.pressText.set_text(pressTxt);
        this.pressText.set_visible(false);
        this.root.addChildAt(this.pressText, 5);
        this.widgets = ([] : Array<Pkg_ui_OptionsBase_OptionWidget>);
        this.curMainMenuId = 0;
        this.onResize();
    }

    public function get_padKeys(): Array<Int> {
        var keys: Array<Int> = OptionsBase.PAD_KEYS.copy();
        if (Main.ME.options.lstickFunction == 2) {
            var iterator2: { function hasNext(): Bool; function next(): Int; } = (cast OptionsBase.LSTICK_PAD_KEYS : { function iterator(): { function hasNext(): Bool; function next(): Int; }; }).iterator();
            while (iterator2.hasNext()) {
                var k: Int = iterator2.next();
                keys.push(k);
            }
        }
        if (Main.ME.options.rstickFunction == 2) {
            var iterator3: { function hasNext(): Bool; function next(): Int; } = (cast OptionsBase.RSTICK_PAD_KEYS : { function iterator(): { function hasNext(): Bool; function next(): Int; }; }).iterator();
            while (iterator3.hasNext()) {
                var k: Int = iterator3.next();
                keys.push(k);
            }
        }
        if (Main.ME.options.dpadFunction == 2) {
            var iterator4: { function hasNext(): Bool; function next(): Int; } = (cast OptionsBase.DPAD_PAD_KEYS : { function iterator(): { function hasNext(): Bool; function next(): Int; }; }).iterator();
            while (iterator4.hasNext()) {
                var k: Int = iterator4.next();
                keys.push(k);
            }
        }
        return keys;
    }

    public function initControlLabel(): Void {
    }

    public function setSection(s: OptionsSection): Void {
        var isNewSection: Bool = this.curSection != s;
        this.tw.completeAll();
        if (isNewSection && this.curSection == this.mainSection) {
            this.curMainMenuId = this.curWidgetId;
        }
        if (isNewSection) {
            this.curWidgetId = 0;
        }
        var oldSection: OptionsSection = this.curSection;
        this.curSection = s;
        var comingFromChild: Bool = this.curSection == this.mainSection || this.curSection == OptionsSection.S_Sound && (oldSection == OptionsSection.S_Music || oldSection == OptionsSection.S_SfxVol || oldSection == OptionsSection.S_SfxAdv) || oldSection == OptionsSection.S_KeyboardRebind || oldSection == OptionsSection.S_GamepadRebind;
        var _tween: Tween;
        if (isNewSection) {
            var oldFlow: h2d.Flow = this.mainFlow;
            var oldWidgets: Array<Pkg_ui_OptionsBase_OptionWidget> = cast this.widgets.copy();
            this.controller.manualLock = true;
            for (ow in oldWidgets) {
                if (ow.interactive != null) {
                    ow.interactive.onClick = function(_: hxd.Event): Void {};
                    ow.interactive.onMove = function(_: hxd.Event): Void {};
                }
            }
            var tw2: Tweenie = this.tw;
            _tween = tw2.create_(function(): Dynamic { return oldFlow.x; }, function(_setV: Dynamic) {
        oldFlow.x = cast(_setV, Float);
    }, null, oldFlow.x + (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * (comingFromChild ? 1 : -1), TType.TBurnIn, 200.0);
            _tween.onEnd = () -> {
        var ow: Pkg_ui_OptionsBase_OptionWidget;
        if (oldFlow != null && oldFlow.parent != null) {
            oldFlow.parent.removeChild(oldFlow);
        }
        var n: Int = 0;
            while (n < oldWidgets.length) {
            ow = oldWidgets[n];
            n++;
            if (ow != null && ow.parent != null) {
                ow.parent.removeChild(ow);
            }
        }
        this.controller.manualLock = false;
        this.clean();
                this.select(isNewSection ? (this.curSection == this.mainSection ? this.curMainMenuId : 0) : this.curWidgetId, true);
        this.selection.alpha = 0.0;
        return;
    };
        } else {
            this.mainFlow.removeChildren();
            for (ow in this.widgets) {
                if (ow != null && ow.parent != null) {
                    ow.parent.removeChild(ow);
                }
            }
            this.clean();
        }
        this.mainFlow = new h2d.Flow(null);
        this.root.addChildAt(this.mainFlow, 2);
        if (isNewSection) {
            var mainFlow3: h2d.Flow = this.mainFlow;
            var customStageWidth: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                customStageWidth = hxd.Window.getInstance().get_width();
            }
            mainFlow3.x = customStageWidth * (comingFromChild ? -1 : 1);
            var tw3: Tweenie = this.tw;
            _tween = tw3.create_(function(): Dynamic { return this.mainFlow.x; }, function(_setV: Dynamic) {
        var arg0MainFlow: h2d.Flow = this.mainFlow;
        arg0MainFlow.x = cast(_setV, Float);
    }, null, this.mainFlow.x + (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * (comingFromChild ? 1 : -1), TType.TBurnIn, 200.0);
        }
        this.mainFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
        this.mainFlow.set_isVertical(true);
        this.mainFlow.set_minWidth(null);
        var mainFlow4: h2d.Flow = this.mainFlow;
        mainFlow4.set_maxWidth(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) : Int));
        var mainFlow5: h2d.Flow = this.mainFlow;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg2: BG = this.bg;
        var str: String = (bg2.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v04: Null<Float> = (cast Data.gui.byId.get(str) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + str;
        }
        var process2: Process = bg2.process;
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var str2: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v05: Null<Float> = (cast Data.gui.byId.get(str2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + str2;
        }
        var process3: Process = bg2.process;
        var customStageHeight3: Float = customStageHeight;
        var value: Float = cast(v04, Float) * 0.01 * customStageHeight2;
        var value2: Float = cast(v05, Float) * 0.01;
        var customStageHeight4: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            customStageHeight4 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight4 = hxd.Window.getInstance().get_height();
        }
        var h:Float = customStageHeight3 - (value + value2 * customStageHeight4);
        mainFlow5.set_maxHeight(Std.int(h));
        var mainFlow2: h2d.Flow = this.mainFlow;
        var bg3: BG = this.bg;
        var str3: String = (bg3.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v02: Null<Float> = (cast Data.gui.byId.get(str3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + str3;
        }
        var process4: Process = bg3.process;
        var customStageHeight5: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            customStageHeight5 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight5 = hxd.Window.getInstance().get_height();
        }
        var value3: Float = this.get_pixelScale() * 20.0;
        var y: Float = cast(v02, Float) * 0.01 * customStageHeight5 + Std.int(value3);
        mainFlow2.y = y;
        this.mainFlow.set_verticalAlign(h2d.Flow.FlowAlign.Top);
        var mainFlow6: h2d.Flow = this.mainFlow;
        str3 = (this.curSection == this.mainSection ? "op_spacingVertMain" : "op_spacingVertSub");
        var v06: Null<Float> = (cast Data.gui.byId.get(str3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + str3;
        }
        mainFlow6.set_verticalSpacing(Std.int(cast(v06, Float) * this.get_pixelScale()));
        this.widgets = ([] : Array<Pkg_ui_OptionsBase_OptionWidget>);
        this.widgetsHorizontal = false;
        this.buildCurSection();
        this.mainFlow.reflow();
        if (this.curSection == this.mainSection) {
            var mainFlow7: h2d.Flow = this.mainFlow;
            var bg4: BG = this.bg;
            var str4: String = (bg4.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v03: Null<Float> = (cast Data.gui.byId.get(str4) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + str4;
            }
            var process5: Process = bg4.process;
            var value4: Float = cast(v03, Float) * 0.01;
            var customStageHeight6: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                customStageHeight6 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                customStageHeight6 = hxd.Window.getInstance().get_height();
            }
            var y2: Float = value4 * customStageHeight6 + ((cast(this.mainFlow.maxHeight, Int) : Int) - this.mainFlow.get_outerHeight() >> 1);
            mainFlow7.y = y2;
        }
        this.title.onResize();
        var title3: Text = this.title;
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var title2: Text = this.title;
        var x: Float = Std.int(customStageWidth2 - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
        title3.x = x;
        var title4: Text = this.title;
        var bg5: BG = this.bg;
        var str5: String = (bg5.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v07: Null<Float> = (cast Data.gui.byId.get(str5) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v07 == null) {
            throw "Castle - GUI : there is no float value for " + str5;
        }
        var process6: Process = bg5.process;
        var customStageHeight7: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var title5: Text = this.title;
        var value5: Float = title5.get_textHeight() * title5.scaleY;
        var y3: Float = (cast(v07, Float) * 0.01 * customStageHeight7 - Std.int(value5)) * 0.5;
        title4.y = y3;
        if (this.bg.exceptionDeMerde) {
            var title6: Text = this.title;
            var y4: Float = title6.y + Std.int(this.get_pixelScale() * 5.0);
            title6.y = y4;
        }
        var curSection: OptionsSection;
        var curMainMenuId: Int;
        if (this.widgets[this.curWidgetId] != null && this.widgets[this.curWidgetId].isInScroller) {
                var select: ((Int, ?Bool) -> Void);
                select = this.select;
                var curMainMenuId2: Int;
                if (isNewSection) {
                    if (this.curSection == this.mainSection) {
                        curMainMenuId2 = this.curMainMenuId;
                    } else {
                        curMainMenuId2 = 0;
                    }
                } else {
                    curMainMenuId2 = this.curWidgetId;
                }
                var select3: (Void -> Void);
                select3 = () -> select(curMainMenuId2, true);
                this.delayer.addF(null, select3, 1.0);
        } else {
            curSection = this.curSection;
            switch (curSection) {
                case S_Mods(_):
                    this.select(this.curWidgetId, true);
                default:
                    if (isNewSection) {
                        if (this.curSection == this.mainSection) {
                            curMainMenuId = this.curMainMenuId;
                        } else {
                            curMainMenuId = 0;
                        }
                    } else {
                        curMainMenuId = this.curWidgetId;
                    }
                    this.select(curMainMenuId);
            }
        }
        Main.ME.options.apply();
    }

    public function clean(): Void {
        if (this.cbmpScroller != null && this.curSection == this.mainSection) {
            var cbmpScroller: h2d.Mask = this.cbmpScroller;
            if (cbmpScroller != null && cbmpScroller.parent != null) {
                cbmpScroller.parent.removeChild(cbmpScroller);
            }
            this.cbmpScroller = null;
            this.pressText.set_visible(false);
            this.boxScroller.destroy();
            this.boxScroller = null;
            this.tw.terminate_(function(): Dynamic return this.sliderScroller.y,
                function(value: Dynamic): Void {
                    var sliderScroller: HSprite = this.sliderScroller;
                    sliderScroller.y = cast(value, Float);
                }, false);
            var sliderScroller: HSprite = this.sliderScroller;
            if (sliderScroller != null && sliderScroller.parent != null) {
                sliderScroller.parent.removeChild(sliderScroller);
            }
            this.sliderScroller = null;
        }
    }

    public function buildCurSection(): Void {
    }

    public function select(id: Int, scroll: Bool = true): Void {
        if (this.widgets.length == 0) {
            return;
        }
        if (id >= this.widgets.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.widgets.length - 1;
        }
        var prevWid: Pkg_ui_OptionsBase_OptionWidget = this.widgets[this.curWidgetId];
        this.curWidgetId = id;
        if (prevWid != this.widgets[this.curWidgetId]) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        if (prevWid != null && prevWid.onUpdate != null && (prevWid.isSlider || prevWid.isList)) {
            prevWid.onUpdate();
        }
        if (this.widgets[this.curWidgetId].isInScroller && scroll) {
            var f: h2d.Flow = (cast this.widgets[this.curWidgetId].parent : h2d.Flow);
            var newY: Float = f.y;
            var oldY: Float = f.y;
            var value: Float = newY + this.widgets[this.curWidgetId].y + this.widgets[this.curWidgetId].get_outerHeight();
            var _tween: Tween;
            if (this.cbmpScroller.height * 0.75 < value && -(f.get_outerHeight() - this.cbmpScroller.height) < newY) {
                var value2: Float;
                value2 = -(this.widgets[this.curWidgetId].y + this.widgets[this.curWidgetId].get_outerHeight() - this.cbmpScroller.height * 0.75);
                newY = value2;
                if (value2 < -(f.get_outerHeight() - this.cbmpScroller.height)) {
                    value2 = -(f.get_outerHeight() - this.cbmpScroller.height);
                    newY = value2;
                }
                var tw2: Tweenie;
                tw2 = this.tw;

                _tween = Tweenie.inlineL357(tw2, function(): Dynamic { return f.y; }, function(_setV: Dynamic) {
        f.y = cast(_setV, Float);
    }, null, value2, 200.0);
                this.updateSelectionPos(true, prevWid);
            } else {
                if (newY + this.widgets[this.curWidgetId].y < this.cbmpScroller.height * 0.25 && newY < 0.0) {
                    var value3: Float;
                    value3 = -(this.widgets[this.curWidgetId].y - this.cbmpScroller.height * 0.25);
                    newY = value3;
                    if (value3 > 0.0) {
                        value3 = 0.0;
                        newY = 0.0;
                    }
                    var tw3: Tweenie;
                    tw3 = this.tw;

                    _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return f.y; }, function(_setV: Dynamic) {
        f.y = cast(_setV, Float);
    }, null, value3, 200.0);
                    this.updateSelectionPos(true, prevWid);
                } else {
                    this.updateSelectionPos(true, prevWid);
                }
            }
            var tw4: Tweenie = this.tw;
            var boxScrollerY: Float = this.boxScroller.y;
            var boxScroller: UIBox = this.boxScroller;
            var hei: Int = boxScroller.hei;
            var value4: Float = boxScroller.padV * boxScroller.get_pixelScale();

            _tween = Tweenie.inlineL357(tw4, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.y = cast(_setV, Float);
    }, null, boxScrollerY + (hei + Std.int(value4) * 2) * -(newY / (f.get_outerHeight() - this.cbmpScroller.height)), 200.0);
            this.sliderScroller.set_visible(this.boxScroller.set_visible(f.get_outerHeight() > this.cbmpScroller.height));
        } else {
            this.updateSelectionPos(true, prevWid);
        }
    }

    public function updateSelectionPos(instant: Bool, prevWid: Pkg_ui_OptionsBase_OptionWidget): Void {
        var widgets: Array<Pkg_ui_OptionsBase_OptionWidget> = cast this.widgets;
        if (widgets[this.curWidgetId].isInScroller && this.selection.parent != this.scrollerFlow) {
            var selection2: HSprite = this.selection;
            if (selection2 != null && selection2.parent != null) {
                selection2.parent.removeChild(selection2);
            }
            var zzSmooth1: Null<Bool> = null;
            var zzParent1: h2d.Object = null;
            var hSprite: HSprite = new HSprite(Assets.ui, "selectLeftRight", 0);
            if (zzParent1 != null) {
                zzParent1.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (zzSmooth1 != null) {
                hSprite.smooth = zzSmooth1;
            }
            this.selection = hSprite;
            this.scrollerFlow.addChildAt(this.selection, 0);
            this.scrollerFlow.getProperties(this.selection).set_isAbsolute(true);
        } else {
            if (!this.widgets[this.curWidgetId].isInScroller && this.selection.parent != this.mainFlow) {
                var selection3: HSprite = this.selection;
                if (selection3 != null && selection3.parent != null) {
                    selection3.parent.removeChild(selection3);
                }
                var zzSmooth2: Null<Bool> = null;
                var zzParent2: h2d.Object = null;
                var hSprite2: HSprite = new HSprite(Assets.ui, "selectLeftRight", 0);
                if (zzParent2 != null) {
                    zzParent2.addChild(hSprite2);
                }
                var pivot3: SpritePivot = hSprite2.pivot;
                pivot3.centerFactorX = 0.0;
                pivot3.centerFactorY = 0.0;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                if (zzSmooth2 != null) {
                    hSprite2.smooth = zzSmooth2;
                }
                this.selection = hSprite2;
                this.mainFlow.addChildAt(this.selection, 0);
                this.mainFlow.getProperties(this.selection).set_isAbsolute(true);
            }
        }
        var selection4: HSprite = this.selection;
        var pixelScale: Float = this.get_pixelScale();
        selection4.scaleX = pixelScale;
        selection4.scaleY = pixelScale;
        var spritePivot: SpritePivot;
        var lib: SpriteLib;
        var str: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var str2: String;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        var optionsBase_OptionWidgets: Array<Pkg_ui_OptionsBase_OptionWidget>;
        var n: Int;
        var selection: HSprite;
        var pivot: SpritePivot;
        if ((instant || prevWid == null || !prevWid.selectionIsMiddle || prevWid.isSlider) && this.widgets[this.curWidgetId].selectionIsMiddle) {
                var selection5: HSprite = this.selection;
                                selection5.set(null, "selectMid");
                var selectionPivot: SpritePivot = this.selection.pivot;
                selectionPivot.centerFactorX = 0.5;
                selectionPivot.centerFactorY = 0.5;
                selectionPivot.usingFactor = true;
                selectionPivot.isUndefined = false;
        } else if ((instant || prevWid == null || prevWid.selectionIsMiddle || prevWid.isSlider) && !this.widgets[this.curWidgetId].selectionIsMiddle) {
                    var selection = this.selection;
                                        selection.set(null, "selectLeftRight");
                    var pivot = this.selection.pivot;
                    pivot.centerFactorX = 0.0;
                    pivot.centerFactorY = 0.0;
                    pivot.usingFactor = true;
                    pivot.isUndefined = false;
        }
        var selection6: HSprite = this.selection;
        var globalX: Float = this.widgets[this.curWidgetId].getGlobalX();
        selection6.x = globalX;
        var selection7: HSprite = this.selection;
        var globalY: Float = this.widgets[this.curWidgetId].getGlobalY();
        selection7.y = globalY;
    }

    public function createScroller(numberOfElementOutsideTheScroller: Float): h2d.Graphics {
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value: Float = customStageHeight - this.mainFlow.y;
        var bg2: BG = this.bg;
        var str: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v02: Null<Float> = (cast Data.gui.byId.get(str) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + str;
        }
        var process: Process = bg2.process;
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var n: Int = Std.int(this.get_pixelScale() * 20.0);
        var value2: Float = this.get_pixelScale() * 12.0;
        this.cbmpScroller = new h2d.Mask(customStageWidth, Std.int(value - cast(v02, Float) * 0.01 * customStageHeight2 - numberOfElementOutsideTheScroller * (n + Std.int(value2))), null);
        this.mainFlow.addChild(this.cbmpScroller);
        var interactive: h2d.Interactive = new h2d.Interactive(this.cbmpScroller.width, this.cbmpScroller.height, this.cbmpScroller, null);
        var localBG: h2d.Graphics = new h2d.Graphics(this.cbmpScroller);
        this.scrollerFlow = new h2d.Flow(this.cbmpScroller);
        this.scrollerFlow.set_isVertical(true);
        var scrollerFlow3: h2d.Flow = this.scrollerFlow;
        var key1: String = "op_spacingVertSub";
        var v03: Null<Float> = (cast Data.gui.byId.get(key1) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + key1;
        }
        scrollerFlow3.set_verticalSpacing(Std.int(cast(v03, Float) * this.get_pixelScale()));
        var scrollerFlow2: h2d.Flow = this.scrollerFlow;
        {
        var n2: Int = Std.int(this.get_pixelScale() * 15.0);
        scrollerFlow2.set_paddingTop(n2);
        scrollerFlow2.set_paddingBottom(n2);
        }
        this.boxScroller = UIBox.drawBoxMain(10.0 * this.get_pixelScale(), this.cbmpScroller.height * 0.9, 0, 0, 856613, null);
        {
        var boxScroller3: UIBox = this.boxScroller;
        var key2: String = "op_paddingLeftSub";
        var v04: Null<Float> = (cast Data.gui.byId.get(key2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + key2;
        }
        var value3: Float = cast(v04, Float) * 0.01;
        var paddingX: Int = Std.int(value3 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()));
        var boxScroller2: UIBox = this.boxScroller;
        var n3: Int = paddingX - (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2);
        var n4: Int = Std.int(this.get_pixelScale() * 20.0);
        var boxX: Float = n3 - n4;
        boxScroller3.x = boxX;
        boxScroller3.y = this.cbmpScroller.height * 0.05;
        }
        this.cbmpScroller.addChild(this.boxScroller);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        var cbmpScroller: h2d.Object = this.cbmpScroller;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (cbmpScroller != null) {
            cbmpScroller.addChild(hSprite);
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
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var x: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.x = x;
        sliderScroller3.y = this.boxScroller.y;
        this.sliderScroller.set_visible(false);
        interactive.onWheel = function(e: hxd.Event) {
        var arg0ScrollerFlow: h2d.Flow;
        var y: Float;
        var arg0ScrollerFlow2: h2d.Flow;
        var y2: Float;
        var arg0ScrollerFlow3: h2d.Flow;
        var arg0ScrollerFlow4: h2d.Flow;
        var outerHeight2: Int;
        var cbmpScrollerHeight: Int;

        var fn: ((Float) -> Void);
        var outerHeight: Int = this.scrollerFlow.get_outerHeight();
        if (this.cbmpScroller.height < outerHeight) {
            if (e.wheelDelta > 0.0) {
                arg0ScrollerFlow = this.scrollerFlow;
                y = arg0ScrollerFlow.y - Std.int(this.get_pixelScale() * 40.0);
                arg0ScrollerFlow.y = y;
            } else {
                if (e.wheelDelta < 1.0) {
                    arg0ScrollerFlow2 = this.scrollerFlow;
                    y2 = arg0ScrollerFlow2.y + Std.int(this.get_pixelScale() * 40.0);
                    arg0ScrollerFlow2.y = y2;
                }
            }
            var scrollerFlowY: Float = this.scrollerFlow.y;
            if (scrollerFlowY > 0.0) {
                arg0ScrollerFlow3 = this.scrollerFlow;
                arg0ScrollerFlow3.y = 0.0;
            }
            var scrollerFlowY2: Float = this.scrollerFlow.y;
            if (scrollerFlowY2 < -this.scrollerFlow.get_outerHeight() + this.cbmpScroller.height) {
                arg0ScrollerFlow4 = this.scrollerFlow;
                outerHeight2 = this.scrollerFlow.get_outerHeight();
                cbmpScrollerHeight = this.cbmpScroller.height;
                arg0ScrollerFlow4.y = -outerHeight2 + cbmpScrollerHeight;
            }
            var arg0Tw: Tweenie = this.tw;
            var boxScrollerY: Float = this.boxScroller.y;
            var arg0BoxScroller: UIBox = this.boxScroller;
            var hei: Int = arg0BoxScroller.hei;
            var value4: Float = arg0BoxScroller.padV * arg0BoxScroller.get_pixelScale();

            var _tween: Tween = Tweenie.inlineL357(arg0Tw, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.y = cast(_setV, Float);
        }, null, boxScrollerY + (hei + Std.int(value4) * 2) * -(this.scrollerFlow.y / (this.scrollerFlow.get_outerHeight() - this.cbmpScroller.height)), 200.0);
            this.sliderScroller.set_visible(this.boxScroller.set_visible(false));
        } else {
            this.sliderScroller.set_visible(this.boxScroller.set_visible(false));
        }
        this.select(this.curWidgetId, false);
    };
        return localBG;
    }

    public function updateScroller(): Void {
        this.scrollerFlow.reflow();
    }

    public function addSeparator(mainStr: String, parentFlow: h2d.Flow): Void {
        if (mainStr != null) {
            var text: Text = Assets.makeText(mainStr, null, true, parentFlow);
            text.set_textAlign(h2d.Text.Align.Center);
            var customStageWidth: Int;
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width();
            text.maxWidthWanted = customStageWidth;
            text.onResize();
            customStageWidth = Std.int(this.get_pixelScale() * 10.0);
            parentFlow.getProperties(text).paddingTop = customStageWidth;
        }
        var zzSmooth: Null<Bool> = null;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (parentFlow != null) {
            parentFlow.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        if (zzSmooth != null) {
            line.smooth = zzSmooth;
        }
        var id: String = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(id) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + id;
        }
        line.alpha = cast(v02, Float);
        var paddingLeft: Int = Std.int(this.get_pixelScale() * 60.0);
        parentFlow.getProperties(line).paddingLeft = paddingLeft;
        parentFlow.getProperties(line).paddingTop = Std.int(this.get_pixelScale() * (mainStr != null ? -5.0 : 5.0));
        var scaleX: Float = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) - parentFlow.getProperties(line).paddingLeft * 2;
        line.scaleX = scaleX;
        var pixelScale: Float = this.get_pixelScale();
        line.scaleY = pixelScale;
    }

    public function addSimpleWidget(mainStr: String, subStr: String, onVal: (Void -> Void), offsetX: Int = 0, parentFlow: h2d.Flow): Pkg_ui_OptionsBase_OptionWidget {
        var ow: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, (parentFlow == null ? this.mainFlow : parentFlow));
        ow.isInScroller = parentFlow != null;
        this.widgets.push(ow);
        ow.onValidate = function() {
        onVal();
        Main.ME.options.apply();
    };
        var subFlow: h2d.Flow = new h2d.Flow(ow);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        if (offsetX != 0) {
            var paddingLeft: Int = Std.int(this.get_pixelScale() * offsetX);
            ow.getProperties(subFlow).paddingLeft = paddingLeft;
        }
        Assets.makeText(mainStr, null, true, subFlow);
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), true, subFlow);
            var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            st.maxWidthWanted = Std.int(customStageWidth * 0.75);
            st.onResize();
        }
        ow.interactive.onClick = (e) -> this.onValidate();
        ow.interactive.onMove = (this_) -> {
        if (!this.cd.fastCheck.exists(285212672)) {
            if (this.curWidgetId != this.widgets.indexOf(ow)) {
                this.select(this.widgets.indexOf(ow), false);
            }
        }
        return;
    };
        ow.interactive.propagateEvents = true;
        ow.onAfterReflow = function() {
        if (ow.get_outerWidth() < (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) >> 1) {
            ow.interactive.width = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) >> 1;
        }
    };
        ow.reflow();
        return ow;
    }

    public function addToggleWidget(mainStr: String, subStr: String, onVal: (Void -> Bool), defaultValue: Bool = true, parentFlow: h2d.Flow): Pkg_ui_OptionsBase_OptionWidget {
        var customStageWidth: Int;
        var customStageWidth2: Int;
        var iPoint: h2d.col.IPoint;
        var optionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, parentFlow == null ? this.mainFlow : parentFlow);
        optionWidget.isInScroller = parentFlow != null;
        this.widgets.push(optionWidget);
        var zzSmooth: Null<Bool> = null;
        var bmp: HSprite = new HSprite(Assets.ui, (defaultValue ? "checkOn" : "checkOff"), 0, null);
        if (optionWidget != null) {
            optionWidget.addChild(bmp);
        }
        var bmpPivot: SpritePivot = bmp.pivot;
        bmpPivot.centerFactorX = 0.0;
        bmpPivot.centerFactorY = 0.0;
        bmpPivot.usingFactor = true;
        bmpPivot.isUndefined = false;
        if (zzSmooth != null) {
            bmp.smooth = zzSmooth;
        }
        var pixelScale: Float = this.get_pixelScale();
        bmp.scaleX = pixelScale;
        bmp.scaleY = pixelScale;
        var subFlow: h2d.Flow = new h2d.Flow(optionWidget);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        Assets.makeText(mainStr, null, true, subFlow);
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), true, subFlow);
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                customStageWidth = hxd.Window.getInstance().get_width();
            }
            var rtMax: Float = Std.int(customStageWidth * 0.75);
            st.maxWidthWanted = rtMax;
            st.onResize();
        }
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth2 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth2 = hxd.Window.getInstance().get_width();
        }
        var n: Int = customStageWidth2 - optionWidget.paddingLeft;
        if (!bmp.destroyed && bmp.lib != null && bmp.groupName != null && bmp.frameData != null) {
            var bmpFrameData: FrameData = bmp.frameData;
            bmp.rawTile.setPosition(bmpFrameData.x, bmpFrameData.y);
            bmp.rawTile.setSize(bmpFrameData.wid, bmpFrameData.hei);
            var realX2: Float = bmpFrameData.realX;
            var realY2: Float = bmpFrameData.realY;
            var realWid: Float = bmpFrameData.realWid;
            var realHei: Float = bmpFrameData.realHei;
            iPoint = new h2d.col.IPoint();
            var rtP = bmp.pivot;
            if (!rtP.isUndefined && !rtP.usingFactor) {
                iPoint.x = -Std.int(bmp.pivot.coordX + realX2);
                iPoint.y = -Std.int(bmp.pivot.coordY + realY2);
            } else {
                var rtP = bmp.pivot;
                if (!rtP.isUndefined && rtP.usingFactor) {
                    iPoint.x = -Std.int(realWid * bmp.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * bmp.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bmp.rawTile.width;
            var rawTileHeight: Float = bmp.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var rtP = bmp.pivot;
            if (!rtP.isUndefined && !rtP.usingFactor) {
                iPoint.x = -Std.int(bmp.pivot.coordX);
                iPoint.y = -Std.int(bmp.pivot.coordY);
            } else {
                var rtP = bmp.pivot;
                if (!rtP.isUndefined && rtP.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * bmp.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * bmp.pivot.centerFactorY);
                }
            }
        }
        bmp.rawTile.dx = iPoint.x;
        bmp.rawTile.dy = iPoint.y;
        var rtSize = Std.int((n : Float) - bmp.rawTile.width * this.get_pixelScale() - optionWidget.horizontalSpacing);
        subFlow.set_maxWidth(rtSize);
        subFlow.reflow();
        optionWidget.reflow();
        optionWidget.onValidate = () -> {
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var libGroup2: LibGroup;
        var sprite: HSprite;
        var frameData3: FrameData;
        var lastPage: Int;
        var frameData: FrameData;
        var v: Bool = onVal();
        Main.ME.options.apply();
        @:privateAccess {
            var l: SpriteLib = null;
            var g: String = v ? "checkOn" : "checkOff";
            var frame: Int = 0;
            if (l != null) {
                if (l.pages == null || l.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (g == null) {
                    bmp.groupName = null;
                    bmp.group = null;
                    bmp.frameData = null;
                }
                if (bmp.allocated && bmp.lib != null) {
                    bmp.lib.removeChild(bmp);
                }
                bmp.lib = l;
                if (bmp.allocated) {
                    bmp.lib.addChild(bmp);
                }
                if (bmp.pivot.isUndefined) {
                    var rtY = bmp.lib.defaultCenterY;
                    var pivot2: SpritePivot;
                    pivot2 = bmp.pivot;
                    pivot2.centerFactorX = bmp.lib.defaultCenterX;
                    pivot2.centerFactorY = rtY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (g != null && g != bmp.groupName) {
                bmp.groupName = g;
            }
            if (!bmp.destroyed && bmp.lib != null && bmp.groupName != null) {
                var lib3: SpriteLib = bmp.lib;
                var groupName2: String = bmp.groupName;
                var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bmp.group = currentGroup;
                var lib2: SpriteLib = bmp.lib;
                var groupName3: String = bmp.groupName;
                var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                bmp.frameData = currentGroup2 == null ? null : currentGroup2.frames[frame];
                if (bmp.frameData == null) {
                    throw 'Unknown frame: ${bmp.groupName}($frame)';
                }
                if (bmp.rawTile == null) {
                    bmp.rawTile = bmp.lib.pages[bmp.frameData.page].clone();
                } else {
                    bmp.rawTile.setTexture(bmp.lib.pages[bmp.frameData.page].innerTex);
                }
                if (bmp.lastPage != bmp.frameData.page && bmp.onPageChange != null) {
                    bmp.onPageChange();
                }
                bmp.lastPage = bmp.frameData.page;
                bmp.setFrame(frame);
            } else {
                bmp.setEmptyTexture();
            }
        }
        if (optionWidget.needResize) {
            this.onResize();
        }
        return;
    };
        optionWidget.interactive.onClick = (e) -> this.onValidate();
        optionWidget.interactive.propagateEvents = true;
        optionWidget.interactive.onMove = (this_) -> {
        var indexOf: Int;
        if (!this.cd.fastCheck.exists(285212672)) {
            var curWidgetId: Int = this.curWidgetId;
            if (curWidgetId != this.widgets.indexOf(optionWidget, null)) {
                indexOf = this.widgets.indexOf(optionWidget, null);
                this.select(indexOf, false);
            }
        }
        return;
    };
        optionWidget.onAfterReflow = function(): Void {
            var outerWidth: Int = optionWidget.get_outerWidth();
            var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            if (outerWidth < customStageWidth3 >> 1) {
                var customStageWidth4: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                optionWidget.interactive.width = customStageWidth4 >> 1;
            }
        };
        return optionWidget;
    }

    public function addRadioWidget(mainStr: String, subStr: String, onVal: (Void -> Void), defaultValue: Bool = true, scrollerFlow: h2d.Flow): Pkg_ui_OptionsBase_OptionWidget {
        var optionWidget: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, (scrollerFlow != null ? scrollerFlow : this.mainFlow));
        optionWidget.isInScroller = scrollerFlow != null;
        this.widgets.push(optionWidget);
        var bitmap: h2d.Bitmap = new h2d.Bitmap(Assets.ui.getTile((defaultValue ? "radioButtonOn" : "radioButtonOff"), 0, 0.0, 0.0, null), optionWidget);
        var pixelScale: Float = this.get_pixelScale();
        bitmap.scaleX = pixelScale;
        bitmap.scaleY = pixelScale;
        if (subStr != null) {
            var subFlow: h2d.Flow = new h2d.Flow(optionWidget);
            subFlow.set_isVertical(true);
            subFlow.set_verticalSpacing(Std.int(5.0 * this.get_pixelScale()));
            Assets.makeText(mainStr, null, true, subFlow);
            Assets.makeText(subStr, Text.COLORS.get("ST"), true, subFlow);
        } else {
            Assets.makeText(mainStr, null, true, optionWidget);
        }
        optionWidget.onValidate = () -> {
        onVal();
        Main.ME.options.apply();
        this.onResize();
        return;
    };
        optionWidget.interactive.onClick = (e) -> this.onValidate();
        optionWidget.interactive.propagateEvents = true;
        optionWidget.interactive.onMove = (this_) -> {
        if (!this.cd.fastCheck.exists(285212672)) {
            if (this.curWidgetId != this.widgets.indexOf(optionWidget, null)) {
                this.select(this.widgets.indexOf(optionWidget, null), false);
            }
        }
        return;
    };
        optionWidget.onAfterReflow = function() {
        if (optionWidget.get_outerWidth() < ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) >> 1)) {
            optionWidget.interactive.width = ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) >> 1);
        }
    };
        return optionWidget;
    }

    public function addRadioLangWidget(f: h2d.Flow, label: String, val: String, disabled: Null<Bool>, charset: String): Void {
        var ow: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, f);
        ow.isInScroller = true;
        this.widgets.push(ow);
        var bitmap: h2d.Bitmap = new h2d.Bitmap(Assets.ui.getTile((cast(disabled, Bool) ? "radioButtonOff" : "radioButtonOn"), 0, 0.0, 0.0, null), ow);
        var pixelScale: Float = this.get_pixelScale();
        bitmap.scaleX = pixelScale;
        bitmap.scaleY = pixelScale;
        var tf: Text = Assets.makeText(label, null, true, ow);
        tf.setLangCharset(charset);
        ow.onValidate = () -> {
        Main.ME.options.lang = val;
        Main.ME.options.ignoreModAutoInstall = true;
        Main.ME.options.apply();
        this.onResize();
        this.initControlLabel();
        return;
    };
        ow.interactive.onClick = (e) -> { this.onValidate(); };
        ow.interactive.onMove = (this_) -> {
        var indexOf: Int;
        if (!this.cd.fastCheck.exists(285212672)) {
            var curWidgetId: Int = this.curWidgetId;
            if (curWidgetId != this.widgets.indexOf(ow, null)) {
                indexOf = this.widgets.indexOf(ow, null);
                this.select(indexOf, false);
            }
        }
        return;
    };
        ow.interactive.propagateEvents = true;
        ow.onAfterReflow = function() {
        var customStageWidth: Int;
        var outerWidth: Int = ow.get_outerWidth();
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        if (outerWidth < customStageWidth2 >> 1) {
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                customStageWidth = hxd.Window.getInstance().get_width();
            }
            ow.interactive.width = customStageWidth >> 1;
        }
    };
    }

    public function addGamepadWidget(f: h2d.Flow, str: String, action: Int): Void {
        var ow: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, f);
        ow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        ow.selectionIsMiddle = true;
        ow.isInScroller = true;
        ow.set_paddingLeft(0);
        ow.set_minHeight(Std.int(this.get_pixelScale() * 18.0));
        var fName: h2d.Flow = new h2d.Flow(ow);
        fName.set_horizontalAlign(h2d.Flow.FlowAlign.Right);
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        fName.set_minWidth(fName.set_maxWidth(customStageWidth >> 1));
        fName.set_paddingRight(Std.int(this.get_pixelScale() * 30.0));
        var text: Text = Assets.makeText(str, null, true, fName);
        var fIcon: h2d.Flow = new h2d.Flow(ow);
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        fIcon.set_minWidth(fIcon.set_maxWidth(customStageWidth2 >> 1));
        fIcon.set_paddingLeft(Std.int(this.get_pixelScale() * 40.0));
        var controller: tool.Controller = Boot.ME.controller;
        var bindings: tool.Controller.BindingProfiles;
        var primary: Null<Bool> = null;
        bindings = (primary == null ? controller.get_bindings() : (primary ? controller.normalBindings : controller.customBindings));
        var padA: Int = bindings.padA[action];
        var cur: Null<Int> = (padA < 0 ? null : padA);
        var icon: ControlIcon = new ControlIcon(0.5, cast 0, fIcon);
        icon.setKey(tool.MainKey.MK_Gamepad(cur));
        ow.getGlobalX = () -> this.selection.parent.globalToLocal(icon.localToGlobal(null)).x;
        ow.getGlobalY = () -> this.selection.parent.globalToLocal(icon.localToGlobal(null)).y + icon.height * 0.5;
        ow.refreshIcon = () -> {
        var key: Array<Null<Int>> = Main.ME.options.getKeyFromPadMapping(action);
        if (key != null) {
            icon.setKey(tool.MainKey.MK_Gamepad(key[0]));
        }
        return;
    };
        ow.onValidate = () -> {
        if (!this.cd.fastCheck.exists(285212672)) {
            var cd2: Cooldown = this.cd;
            cd2._setCd(285212672, 99999.0, false, null);
            icon.set_visible(false);
            this.pressText.set_visible(true);
            var pressText3: Text = this.pressText;
            var globalX: Float = ow.getGlobalX();
            var pressText2: Text = this.pressText;
            var x: Float = globalX - (Std.int(pressText2.get_textWidth() * pressText2.scaleX) >> 1);
            pressText3.x = x;
            var pressText4: Text = this.pressText;
            var globalY: Float = ow.getGlobalY();
            var pressText5: Text = this.pressText;
            var y: Float = globalY - (Std.int(pressText5.get_textHeight() * pressText5.scaleY) >> 1);
            pressText4.y = y;
            var cd3: Cooldown = this.cd;
            cd3._setCd(293601280, 1.0, false, null);
        }
        return;
    };
        ow.onUpdate = () -> {
        var controller2: tool.Controller.ControllerAccess;
        var cd2: Cooldown;
        var parent: tool.Controller;
        var flag: Bool;
        var n: Int;
        var flag2: Bool;
        var n2: Int;
        var flag3: Bool;
        var isPressed: Bool;
        var cd3: Cooldown;
        if (this.cd.fastCheck.exists(285212672) && !this.cd.fastCheck.exists(293601280)) {
            for (k in this.get_padKeys()) {
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer) && controller2.parent.gc != null && controller2.parent.gc.isPressed(k)) {
                    icon.setKey(tool.MainKey.MK_Gamepad(k));
                    icon.set_visible(true);
                    this.pressText.set_visible(false);
                    cd2 = this.cd;
                    cd2._setCd(285212672, 5.0, false, null);
                    Main.ME.options.setPadMapping(action, k);
                    Main.ME.options.apply();
                    return;
                }
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            isPressed = controller3.isPressed(16);
            if (isPressed) {
                cd3 = this.cd;
                cd3._setCd(285212672, 5.0, false, null);
                icon.set_visible(true);
                this.pressText.set_visible(false);
            }
            return;
        }
        return;
    };
        ow.interactive.onClick = (this_) -> {
        var indexOf: Int = this.widgets.indexOf(ow, null);
        this.select(indexOf, false);
        this.onValidate();
        return;
    };
        ow.interactive.onMove = (this_) -> {
        var indexOf: Int;
        if (!this.cd.fastCheck.exists(285212672)) {
            var curWidgetId: Int = this.curWidgetId;
            if (curWidgetId != this.widgets.indexOf(ow, null)) {
                indexOf = this.widgets.indexOf(ow, null);
                this.select(indexOf, false);
            }
        }
        return;
    };
        ow.interactive.propagateEvents = true;
        this.widgets.push(ow);
    }

    public function addKeyboardWidget(f: h2d.Flow, cbmp: h2d.Mask, str: String, action: Int): Void {
        var ow: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, f);
        ow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        ow.set_enableInteractive(false);
        ow.isInScroller = true;
        ow.selectionIsMiddle = true;
        ow.set_horizontalSpacing(0);
        ow.set_paddingLeft(0);
        var wMax: Int = (cast(f.minWidth, Int) : Int) - f.paddingLeft;
        var fName: h2d.Flow = new h2d.Flow(ow);
        fName.set_minWidth(fName.set_maxWidth(Std.int(wMax * 0.25)));
        var text: Text = Assets.makeText(str, null, true, fName);
        var subs: Array<{ var f: h2d.Flow; var icon: ControlIcon; }> = ([] : Array<{ var f: h2d.Flow; var icon: ControlIcon; }>);
        var createSub = function(key:Null<Int>):Void {
            var sf: h2d.Flow = new h2d.Flow(ow);
            sf.set_minWidth(sf.set_maxWidth(Std.int(wMax * 0.25)));
            sf.set_minHeight(ow.get_outerHeight());
            sf.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
            var icon: ControlIcon = new ControlIcon(cast 0, cast 0, sf);
            icon.setKey(tool.MainKey.MK_Keyboard(key));
            var sub: { var f: h2d.Flow; var icon: ControlIcon; } = { f: sf, icon: icon };
            subs.push(sub);
            sf.set_enableInteractive(true);
            sf.interactive.set_cursor(hxd.Cursor.Button);
            sf.interactive.propagateEvents = true;
            sf.interactive.onClick = (e) -> {
                this.curSubKeyboard = subs.indexOf(sub, null);
                var indexOf: Int = this.widgets.indexOf(ow, null);
                this.select(indexOf);
                this.onValidate();
                return;
            };
            sf.interactive.onMove = (e) -> {
                var curSubKeyboard: Int;
                var index: Int;
                if (!this.cd.fastCheck.exists(285212672)) {
                    var ow2: Pkg_ui_OptionsBase_OptionWidget = ow;
                    var widget: Pkg_ui_OptionsBase_OptionWidget = this.widgets[this.curWidgetId];
                    if (ow2 != widget || this.curSubKeyboard != subs.indexOf(sub,null)) {
                        this.curSubKeyboard = subs.indexOf(sub, null);
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                        index = this.widgets.indexOf(ow, null);
                        this.select(index, false);
                    }
                }
                return;
            };
        };
        var controller3: tool.Controller = Boot.ME.controller;
        var bindings: tool.Controller.BindingProfiles;
        var mode:Null<Bool> = null; if(mode == null) {
            bindings = controller3.get_bindings();
        } else {
            if (cast(mode, Bool)) {
                bindings = controller3.normalBindings;
            } else {
                bindings = controller3.customBindings;
            }
        }
        var primary: Int = bindings.primary[action];
        createSub((primary < 0 ? null : primary));
        var controller4: tool.Controller = Boot.ME.controller;
        var bindings2: tool.Controller.BindingProfiles;
        var mode:Null<Bool> = null; if(mode == null) {
            bindings2 = controller4.get_bindings();
        } else {
            if (cast(mode, Bool)) {
                bindings2 = controller4.normalBindings;
            } else {
                bindings2 = controller4.customBindings;
            }
        }
        var secondary: Int = bindings2.secondary[action];
        createSub((secondary < 0 ? null : secondary));
        var controller5: tool.Controller = Boot.ME.controller;
        var bindings3: tool.Controller.BindingProfiles;
        var mode:Null<Bool> = null; if(mode == null) {
            bindings3 = controller5.get_bindings();
        } else {
            if (cast(mode, Bool)) {
                bindings3 = controller5.normalBindings;
            } else {
                bindings3 = controller5.customBindings;
            }
        }
        var third: Int = bindings3.third[action];
        createSub((third < 0 ? null : third));
        ow.getGlobalX = () -> this.selection.parent.globalToLocal(subs[this.curSubKeyboard].f.localToGlobal(null)).x + (subs[this.curSubKeyboard].f.get_outerWidth() >> 1);
        ow.getGlobalY = () -> this.selection.parent.globalToLocal(subs[this.curSubKeyboard].f.localToGlobal(null)).y + (subs[this.curSubKeyboard].f.get_outerHeight() >> 1);
        ow.refreshIcon = () -> {
            var k: tool.MainKey;
            var keys = Main.ME.options.getKeysFromKeyMapping(action);
            if (keys != null) {
                for (i in 0...keys.length) {
                    if (keys[i] != null) {
                        k = tool.MainKey.MK_Keyboard(keys[i]);
                        subs[i].icon.setKey(k);
                    }
                }
            }
            return;
        };
        ow.onValidate = () -> {
            var getCdObject: CdInst;
            if (!this.cd.fastCheck.exists(285212672)) {
                var cd2: Cooldown = this.cd;
                var frames = 99999.0; var zzCb:(Void->Void) = null; var frames2 = Math.ffloor(frames * 1000.0) / 1000.0; frames = frames2;
                var widget: CdInst = cd2._getCdObject(285212672);
                if (widget != null && frames2 < widget.frames && false) {} else {
                    if (frames2 <= 0.0) {
                        if (widget != null) {
                            cd2.cdList.remove(widget);
                            widget.frames = 0.0;
                            widget.cb = null;
                            cd2.fastCheck.remove(widget.k);
                        }
                    } else {
                        cd2.fastCheck.set(285212672, true);
                        if (widget != null) {
                            widget.frames = frames2;
                        } else {
                            cd2.cdList.push(new CdInst(285212672, frames2));
                        }
                    }
                    if (zzCb != null) {
                        if (frames <= 0.0) {
                            zzCb();
                        } else {
                            getCdObject = cd2._getCdObject(285212672);
                            if (getCdObject == null) {
                                throw 'cannot bind onComplete(${285212672}): cooldown ${285212672} isn\'t running';
                            }
                            getCdObject.cb=zzCb;
                        }
                    }
                }
                subs[this.curSubKeyboard].icon.alpha = 0.0;
                this.pressText.set_visible(true);
                var pressText3: Text = this.pressText;
                var globalX: Float = ow.getGlobalX();
                var pressText2: Text = this.pressText;
                var x: Float = globalX - (Std.int(pressText2.get_textWidth() * pressText2.scaleX) >> 1);
                pressText3.x = x;
                var pressText4: Text = this.pressText;
                var globalY: Float = ow.getGlobalY();
                var pressText5: Text = this.pressText;
                var y: Float = globalY - (Std.int(pressText5.get_textHeight() * pressText5.scaleY) >> 1);
                pressText4.y = y;
                var cd3: Cooldown = this.cd;
                cd3._setCd(293601280, 1.0, false, null);
            }
            return;
        };
        ow.onUpdate = () -> {
            if(!this.cd.fastCheck.exists(285212672) || this.cd.fastCheck.exists(293601280)) {
                if(this.controller.isPressedDir(11)) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    this.curSubKeyboard--;
                    if (this.curSubKeyboard < 0) {
                        this.curSubKeyboard = 2;
                    }
                    this.updateSelectionPos(false, null);
                }
                if(this.controller.isPressedDir(13)) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    this.curSubKeyboard++;
                    if (this.curSubKeyboard > 2) {
                        this.curSubKeyboard = 0;
                    }
                    this.updateSelectionPos(false, null);
                }
            } else {
                for (kCode1 in OptionsBase.KEYS) {
                    if (hxd.Key.isPressed(kCode1)) {
                        if (kCode1 != 27) {
                            var kCode: Null<Int> = kCode1;
                            if (kCode == 8 || kCode == 46) {
                                kCode = null;
                            }
                            var k = tool.MainKey.MK_Keyboard(kCode);
                            subs[this.curSubKeyboard].icon.setKey(k);
                            Main.ME.options.setKeyMapping(action, this.curSubKeyboard, kCode);
                            Main.ME.options.apply();
                        }
                        subs[this.curSubKeyboard].icon.alpha = 1.0;
                        this.pressText.set_visible(false);
                        var cd2 = this.cd;
                        cd2._setCd(285212672, 5.0, false, null);
                        break;
                    }
                }
                var controller2: tool.Controller.ControllerAccess = this.controller;
                if (((controller2.isPressed(16)) : Bool)) {
                    var cd3 = this.cd;
                    cd3._setCd(285212672, 5.0, false, null);
                    subs[this.curSubKeyboard].icon.alpha = 1.0;
                    this.pressText.set_visible(false);
                }
            }
            return;
        };
        this.widgets.push(ow);
    }

    public function addSliderWidget(str: String, onUpdate: ((Float) -> Void), defaultValue: Float, step: Float = 0.025, parentFlow: h2d.Flow, showPercent: Bool = false, showRawValue: Bool = false, minValue: Float = 0.0, maxValue: Float = 1.0, button: String = "sliderButton", paddingLeft: Int = 0): Pkg_ui_OptionsBase_OptionWidget {
        var v: Float = defaultValue;
        var d: Float = 0.0;
        var buttonOff: String = "" + button + "Off";
        var buttonOn: String = "" + button + "On";
        var optionWidget: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, (parentFlow == null ? this.mainFlow : parentFlow));
        optionWidget.isSlider = true;
        optionWidget.isInScroller = parentFlow != null;
        optionWidget.set_paddingLeft(optionWidget.paddingLeft + paddingLeft);
        this.widgets.push(optionWidget);
        var subFlow: h2d.Flow = new h2d.Flow(optionWidget);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
        var text: Text = Assets.makeText(str, null, true, subFlow);
        var txtStr: String = text.text;
        var customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        var value: Float = (customStageWidth : Float) * 0.5;
        var value2: Float = 10.0 * this.get_pixelScale();
        var n: Null<Int> = 0;
        var n2: Null<Int> = 0;
        var n3: Null<Int> = 2372199;
        var box: UIBox = UIBox.drawBoxMain(value, value2, n, n2, n3, null);
        subFlow.addChild(box);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var slider: HSprite = new HSprite(Assets.ui, buttonOff, 0);
        if (subFlow != null) {
            subFlow.addChild(slider);
        }
        var sliderPivot: SpritePivot = slider.pivot;
        sliderPivot.centerFactorX = cast(centerFactorX, Float);
        sliderPivot.centerFactorY = cast(centerFactorY, Float);
        sliderPivot.usingFactor = true;
        sliderPivot.isUndefined = false;
        if (zzSmooth != null) {
            slider.smooth = zzSmooth;
        }
        var pixelScale: Float = this.get_pixelScale();
        slider.scaleX = pixelScale;
        slider.scaleY = pixelScale;
        subFlow.getProperties(slider).set_isAbsolute(true);
        optionWidget.reflow();
        var updatePos: (Void -> Void) = () -> {
        v = v < minValue ? minValue : (v > maxValue ? maxValue : v);
        v = Math.round(v / step) * step;
        if (v < minValue) {
            v = minValue;
        }
        {
            var pixelScale: Float = box.x + (box.wid + Std.int(box.padH * box.get_pixelScale()) * 2) * ((v - minValue) / (maxValue - minValue));
            slider.x = pixelScale;
        }
        if (showPercent) {
            var pct: Float = v * 100.0;
            text.set_text(txtStr + " " + pct + "%");
        } else {
            if (showRawValue) {
                text.set_text(txtStr + " " + v);
            }
        }
        onUpdate(v);
        Main.ME.options.applyVolumes();
        return;
    };
        optionWidget.onUpdate = () -> {
        var n4: Int;
        var flag: Bool;
        var pixelScale: Int;
        var flag2: Bool;
        var n5: Int;
        var flag3: Bool;
        var flag4: Bool;
        var n6: Int;
        var flag5: Bool;
        var n7: Int;
        var flag6: Bool;
        var n8: Int;
        var flag7: Bool;
        var flag8: Bool;
        var n9: Int;
        var flag9: Bool;
        var n10: Int;
        var flag10: Bool;
        var n11: Int;
        var flag11: Bool;
        var flag12: Bool;
        var parent: tool.Controller;
        var n12: Int;
        var flag13: Bool;
        var n13: Int;
        var flag14: Bool;
        var n14: Int;
        var flag15: Bool;
        var flag16: Bool;
        var flag17: Bool;
        var flag18: Bool;
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var libGroup2: LibGroup;
        var sprite: HSprite;
        var frameData3: FrameData;
        var lastPage: Int;
        var frameData: FrameData;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var isDownDir: Bool = controller2.isDownDir(11);
        if (isDownDir && !this.cd.fastCheck.exists(297795584)) {
            v += -step;
            updatePos();
            var cd3: Cooldown = this.cd;
            var cd2: Cooldown = this.cd;
            cd3._setCd(297795584, (this.cd.fastCheck.exists(301989888) ? 0.06 : 0.2) * cd2.baseFps, false, null);
            var cd4: Cooldown = this.cd;
            cd4._setCd(301989888, 0.3 * this.cd.baseFps, false, null);
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        var isDownDir2: Bool = controller3.isDownDir(13);
        if (isDownDir2 && !this.cd.fastCheck.exists(297795584)) {
            v += step;
            updatePos();
            var cd5: Cooldown = this.cd;
            var cd6: Cooldown = this.cd;
            cd5._setCd(297795584, (this.cd.fastCheck.exists(301989888) ? 0.06 : 0.2) * cd6.baseFps, false, null);
            var cd7: Cooldown = this.cd;
            cd7._setCd(301989888, 0.3 * this.cd.baseFps, false, null);
        }
        if (!this.controller.isDownDir(13) && !this.controller.isDownDir(11)) {
            var cd8: Cooldown = this.cd;
            for (item in cd8.cdList) {
                if (item.k == 301989888) {
                    cd8.cdList.remove(item);
                    item.frames = 0.0;
                    item.cb = null;
                    cd8.fastCheck.remove(item.k);
                    break;
                }
            }
        }
        @:privateAccess {
            var l: SpriteLib = null;
            var g: String = this.widgets[this.curWidgetId] != optionWidget ? buttonOff : buttonOn;
            var frame: Int = 0;
            if (l != null) {
                if (l.pages == null || l.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (g == null) {
                    slider.groupName = null;
                    slider.group = null;
                    slider.frameData = null;
                }
                if (slider.allocated && slider.lib != null) {
                    slider.lib.removeChild(slider);
                }
                slider.lib = l;
                if (slider.allocated) {
                    slider.lib.addChild(slider);
                }
                if (slider.pivot.isUndefined) {
                    var rtY = slider.lib.defaultCenterY;
                    var pivot2: SpritePivot;
                    pivot2 = slider.pivot;
                    pivot2.centerFactorX = slider.lib.defaultCenterX;
                    pivot2.centerFactorY = rtY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (g != null && g != slider.groupName) {
                slider.groupName = g;
            }
            if (!slider.destroyed && slider.lib != null && slider.groupName != null) {
                var lib3: SpriteLib = slider.lib;
                var groupName2: String = slider.groupName;
                var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                slider.group = currentGroup;
                var lib2: SpriteLib = slider.lib;
                var groupName3: String = slider.groupName;
                var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                slider.frameData = currentGroup2 == null ? null : currentGroup2.frames[frame];
                if (slider.frameData == null) {
                    throw 'Unknown frame: ${slider.groupName}($frame)';
                }
                if (slider.rawTile == null) {
                    slider.rawTile = slider.lib.pages[slider.frameData.page].clone();
                } else {
                    slider.rawTile.setTexture(slider.lib.pages[slider.frameData.page].innerTex);
                }
                if (slider.lastPage != slider.frameData.page && slider.onPageChange != null) {
                    slider.onPageChange();
                }
                slider.lastPage = slider.frameData.page;
                slider.setFrame(frame);
            } else {
                slider.setEmptyTexture();
            }
        }
        return;
    };
        var mouseIsDown: Bool = false;
        optionWidget.interactive.propagateEvents = true;
        optionWidget.interactive.onMove = function(rtLiftedArg: hxd.Event): Void {
            var curWidgetId: Int = this.curWidgetId;
            if (curWidgetId != this.widgets.indexOf(optionWidget, null)) {
                var indexOf: Int = this.widgets.indexOf(optionWidget, null);
                this.select(indexOf, false);
            }
            var mouseIsDown2: Bool = mouseIsDown;
            if (mouseIsDown2) {
                var lerpVal: Float = (rtLiftedArg.relX - paddingLeft) / (box.wid + Std.int(box.padH * box.get_pixelScale()) * 2);
                v = minValue + (maxValue - minValue) * lerpVal;
                updatePos();
            }
        };
        optionWidget.interactive.onPush = function(rtLiftedArg: hxd.Event): Void {
            var lerpVal: Float = (rtLiftedArg.relX - paddingLeft) / (box.wid + Std.int(box.padH * box.get_pixelScale()) * 2);
            v = minValue + (maxValue - minValue) * lerpVal;
            updatePos();
            mouseIsDown = true;
        };
        optionWidget.interactive.onRelease = optionWidget.interactive.onOut = function(e: hxd.Event): Void { mouseIsDown = false; };
        var x: Float = box.x + (box.wid + Std.int(box.padH * box.get_pixelScale()) * 2) * ((v - minValue) / (maxValue - minValue));
        var y: Float = box.y + (box.hei + Std.int(box.padV * box.get_pixelScale()) * 2 >> 1);
        slider.x = x;
        slider.y = y;
        if (showPercent) {
            text.set_text(txtStr + "    " + (v * 100.0) + "%");
        } else {
            if (showRawValue) {
                text.set_text(txtStr + "    " + v);
            }
        }
        return optionWidget;
    }

    public function createHSVWidgetSliders(defaultValue: Int, onUpdate: ((Int) -> Void), text: Text, flow: h2d.Flow): Void {
        var red = defaultValue >>> 16 & 255;
        var green = defaultValue >>> 8 & 255;
        var blue: Int = defaultValue & 255;
        var value: Float = red / 255.0;
        var value2: Float = green / 255.0;
        var value3: Float = blue / 255.0;
        var value4: Float = (value2 >= value && value3 >= value ? value : (value3 >= value2 ? value2 : value3));
        var value5: Float = (value >= value2 && value >= value3 ? value : (value2 >= value3 ? value2 : value3));
        var value6: Float = value5 - value4;
        var colorHSV: { var h: Float; var l: Float; var s: Float; } = { h: 0.0, s: 0.0, l: 0.0 };
        colorHSV.l = value5;
        if (value6 != 0.0) {
            colorHSV.s = value6 / value5;
            var value7: Float = ((value5 - value) / 6.0 + value6 / 2.0) / value6;
            var value8: Float = ((value5 - value2) / 6.0 + value6 / 2.0) / value6;
            var value9: Float = ((value5 - value3) / 6.0 + value6 / 2.0) / value6;
            if (value == value5) {
                colorHSV.h = value9 - value8;
            } else {
                if (value2 == value5) {
                    colorHSV.h = 0.3333333333333333 + value7 - value9;
                } else {
                    if (value3 == value5) {
                        colorHSV.h = 0.6666666666666666 + value8 - value7;
                    }
                }
            }
            if (colorHSV.h < 0.0) {
                colorHSV.h += 1.0;
            }
            if (colorHSV.h > 1.0) {
                colorHSV.h -= 1.0;
            }
        }
        var step: Float = 0.05;
        var hueSliderShader: ColorHueSlider = null;
        var satSliderShader: ColorSatSlider = null;
        var valSliderShader: ColorValSlider = null;
        var onSliderUpdate: (Void -> Void) = () -> {
        var n: Int = 0;
        var n2: Int = 0;
        var n3: Int = 0;
        var value10: Float = 0.0;
        var value11: Float = 0.0;
        var value12: Float = 0.0;
        if ((colorHSV.s : Float) == 0.0) {
            var n4: Int = Math.round(colorHSV.l * 255.0);
            n = n4;
            n2 = n4;
            n3 = n4;
        } else {
            var value13: Float = colorHSV.h * 6.0;
            var value14: Int = Math.floor(value13);
            var value15: Float = colorHSV.l * (1.0 - colorHSV.s);
            var value16: Float = colorHSV.l * (1.0 - colorHSV.s * (value13 - value14));
            var value17: Float = colorHSV.l * (1.0 - colorHSV.s * (1.0 - (value13 - value14)));
            if (value14 == 0 || value14 == 6) {
                value10 = colorHSV.l;
                value11 = value17;
                value12 = value15;
            } else if (value14 == 1) {
                value10 = value16;
                value11 = colorHSV.l;
                value12 = value15;
            } else if (value14 == 2) {
                value10 = value15;
                value11 = colorHSV.l;
                value12 = value17;
            } else if (value14 == 3) {
                value10 = value15;
                value11 = value16;
                value12 = colorHSV.l;
            } else if (value14 == 4) {
                value10 = value17;
                value11 = value15;
                value12 = colorHSV.l;
            } else {
                value10 = colorHSV.l;
                value11 = value15;
                value12 = value16;
            }
            n3 = Math.round(value10 * 255.0);
            n2 = Math.round(value11 * 255.0);
            n = Math.round(value12 * 255.0);
        }
        onUpdate(n3 << 16 | n2 << 8 | n);
        if (hueSliderShader != null) {
            hueSliderShader.updateColor(colorHSV);
        }
        if (satSliderShader != null) {
            satSliderShader.updateColor(colorHSV);
        }
        if (valSliderShader != null) {
            valSliderShader.updateColor(colorHSV);
        }
        text.refresh();
        return;
    };
        var SLIDERS_OFFSET_X: Int = Std.int(this.get_pixelScale() * 40.0);
        var hueSlider: Pkg_ui_OptionsBase_OptionWidget = this.addSliderWidget(GetText.inlineL113(Lang.t, "U29_COLOR_HUE", null), function(h2: Float): Void {
            colorHSV.h = h2;
            onSliderUpdate();
        }, colorHSV.h, step, flow, false, "sliderLine", SLIDERS_OFFSET_X);
        var satSlider: Pkg_ui_OptionsBase_OptionWidget = this.addSliderWidget(GetText.inlineL113(Lang.t, "U29_COLOR_SAT", null), function(h2: Float): Void {
            colorHSV.s = h2;
            onSliderUpdate();
        }, colorHSV.s, step, flow, false, "sliderLine", SLIDERS_OFFSET_X);
        var valSlider: Pkg_ui_OptionsBase_OptionWidget = this.addSliderWidget(GetText.inlineL113(Lang.t, "U29_COLOR_VAL", null), function(h2: Float): Void {
            colorHSV.l = h2;
            onSliderUpdate();
        }, colorHSV.l, step, flow, false, "sliderLine", SLIDERS_OFFSET_X);
        var hSg: h2d.ScaleGrid = hueSlider.find((o) -> Std.downcast(o, h2d.ScaleGrid));
        if (hSg != null) {
            hueSliderShader = new ColorHueSlider(colorHSV, hSg.width, step);
            (cast hSg.addShader(hueSliderShader) : ColorHueSlider);
        }
        var sSg: h2d.ScaleGrid = satSlider.find((o) -> Std.downcast(o, h2d.ScaleGrid));
        if (sSg != null) {
            satSliderShader = new ColorSatSlider(colorHSV, sSg.width, step);
            (cast sSg.addShader(satSliderShader) : ColorSatSlider);
        }
        var vSg: h2d.ScaleGrid = valSlider.find((o) -> Std.downcast(o, h2d.ScaleGrid));
        if (vSg != null) {
            valSliderShader = new ColorValSlider(colorHSV, vSg.width, step);
            (cast vSg.addShader(valSliderShader) : ColorValSlider);
        }
    }

    public function addHSVColorWidget(str: String, subStr: String, onVal: (Void -> Bool), enabled: Bool, onUpdate: ((Int) -> Void), defaultValue: Int, parentFlow: h2d.Flow): Pkg_ui_OptionsBase_OptionWidget {
        var flow: h2d.Flow = (parentFlow == null ? this.mainFlow : parentFlow);
        var ow: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, flow);
        ow.isInScroller = parentFlow != null;
        this.widgets.push(ow);
        var zzSmooth: Null<Bool> = null;
        var bmp: HSprite = new HSprite(Assets.ui, (enabled ? "checkOn" : "checkOff"), 0);
        if (ow != null) {
            ow.addChild(bmp);
        }
        var bmpPivot: SpritePivot = bmp.pivot;
        bmpPivot.centerFactorX = 0.0;
        bmpPivot.centerFactorY = 0.0;
        bmpPivot.usingFactor = true;
        bmpPivot.isUndefined = false;
        if (zzSmooth != null) {
            bmp.smooth = zzSmooth;
        }
        var pixelScale: Float = this.get_pixelScale();
        bmp.scaleX = pixelScale;
        bmp.scaleY = pixelScale;
        var subFlow: h2d.Flow = new h2d.Flow(ow);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var text: Text = Assets.makeText(str, null, true, subFlow);
        if (subStr != null) {
            Assets.makeText(subStr, Text.COLORS.get("ST"), true, subFlow);
        }
        if (enabled) {
            this.createHSVWidgetSliders(defaultValue, onUpdate, text, flow);
        }
        ow.reflow();
        ow.onValidate = () -> {
        enabled = onVal();
        Main.ME.options.apply();
        this.onResize();
        return;
    };
        ow.interactive.propagateEvents = true;
        ow.interactive.onClick = (e) -> this.onValidate();
        ow.interactive.onMove = (this_) -> {
        var indexOf: Int;
        if (!this.cd.fastCheck.exists(285212672)) {
            var curWidgetId: Int = this.curWidgetId;
            if (curWidgetId != this.widgets.indexOf(ow, null)) {
                indexOf = this.widgets.indexOf(ow, null);
                this.select(indexOf, false);
            }
        }
        return;
    };
        return ow;
    }

    public function addListWidget(mainStr: String, subStr: String, onUpdate: ((Int) -> Void), curEntry: Int, entryCount: Int, texts: Array<String>, offsetX: Int = 0, parentFlow: h2d.Flow): Pkg_ui_OptionsBase_OptionWidget {
        var i: Int = curEntry;
        var optionWidget: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, (parentFlow == null ? this.mainFlow : parentFlow));
        optionWidget.isList = true;
        optionWidget.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        optionWidget.isInScroller = parentFlow != null;
        optionWidget.selectionIsMiddle = true;
        var flowName: h2d.Flow = new h2d.Flow(optionWidget);
        flowName.set_isVertical(true);
        flowName.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var mt: Text = Assets.makeText(mainStr, null, true, flowName);
        {
            var rpGuiKey = "op_listCenter";
        var v04: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey;
        }
        var rpGuiKey2 = "op_listArrowSpacing";
        var v05: Null<Float> = (cast Data.gui.byId.get(rpGuiKey2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey2;
        }
        var rpGuiKey3 = "op_listArrowTextSpacing";
        var v06: Null<Float> = (cast Data.gui.byId.get(rpGuiKey3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey3;
        }
        var rpMaxmt: Float = Std.int(this.get_pixelScale() * (cast(v04, Float) - cast(v05, Float) - cast(v06, Float)));
        mt.maxWidthWanted = rpMaxmt;
        mt.onResize();
            }
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), true, flowName);
            var rpGuiKey4 = "op_listCenter";
            var v08: Null<Float> = (cast Data.gui.byId.get(rpGuiKey4) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v08 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey4;
            }
            var rpGuiKey5 = "op_listArrowSpacing";
            var v09: Null<Float> = (cast Data.gui.byId.get(rpGuiKey5) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v09 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey5;
            }
            var rpGuiKey6 = "op_listArrowTextSpacing";
            var v010: Null<Float> = (cast Data.gui.byId.get(rpGuiKey6) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v010 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey6;
            }
            var rpMaxst: Float = Std.int(this.get_pixelScale() * (cast(v08, Float) - cast(v09, Float) - cast(v010, Float)));
            st.maxWidthWanted = rpMaxst;
            st.onResize();
        }
        var flowState: h2d.Flow = new h2d.Flow(optionWidget);
        var centerFactorX: Null<Float> = 1.0;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth8: Null<Bool> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var arrowL: HSprite = new HSprite(Assets.ui, "listArrowLOff", 0, null);
        if (flowState != null) {
            flowState.addChild(arrowL);
        }
        var arrowLPivot: SpritePivot = arrowL.pivot;
        arrowLPivot.centerFactorX = cast(centerFactorX, Float);
        arrowLPivot.centerFactorY = cast(centerFactorY, Float);
        arrowLPivot.usingFactor = true;
        arrowLPivot.isUndefined = false;
        if (zzSmooth8 != null) {
            arrowL.smooth = zzSmooth8;
        }
        var pixelScale: Float = this.get_pixelScale();
        arrowL.scaleX = pixelScale;
        arrowL.scaleY = pixelScale;
        var stateText: Text = Assets.makeText(texts[i], null, true, flowState);
        var rpGuiKey7 = "op_listArrowSpacing";
        var v011: Null<Float> = (cast Data.gui.byId.get(rpGuiKey7) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v011 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey7;
        }
        var rpGuiKey8 = "op_listArrowTextSpacing";
        var v07: Null<Float> = (cast Data.gui.byId.get(rpGuiKey8) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v07 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey8;
        }
        var rpMaxstateText: Float = Std.int(this.get_pixelScale() * (cast(v011, Float) * 2.0 - cast(v07, Float) * 2.0));
        stateText.maxWidthWanted = rpMaxstateText;
        stateText.onResize();
        var centerFactorX2: Null<Float> = 0.0;
        var centerFactorY2: Null<Float> = 0.5;
        var zzSmooth9: Null<Bool> = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var arrowR: HSprite = new HSprite(Assets.ui, "listArrowROff", 0, null);
        if (flowState != null) {
            flowState.addChild(arrowR);
        }
        var arrowRPivot: SpritePivot = arrowR.pivot;
        arrowRPivot.centerFactorX = cast(centerFactorX2, Float);
        arrowRPivot.centerFactorY = cast(centerFactorY2, Float);
        arrowRPivot.usingFactor = true;
        arrowRPivot.isUndefined = false;
        if (zzSmooth9 != null) {
            arrowR.smooth = zzSmooth9;
        }
        var pixelScale2: Float = this.get_pixelScale();
        arrowR.scaleX = pixelScale2;
        arrowR.scaleY = pixelScale2;
        if (offsetX != 0) {
            var paddingLeft: Int = Std.int(this.get_pixelScale() * offsetX);
            optionWidget.getProperties(flowName).paddingLeft = paddingLeft;
        }
        var center: (Void -> Void) = () -> {
        optionWidget.reflow();
        var rpGuiKey9 = "op_listArrowSpacing";
        var v02: Null<Float> = (cast Data.gui.byId.get(rpGuiKey9) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey9;
        }
        var distBetweenTextCenterAndArrows: Int = Std.int(this.get_pixelScale() * cast(v02, Float));
        var value: Float = flowState.getProperties(stateText).calculatedWidth / 2.0;
        var horizontalSpacing: Int = Std.int(distBetweenTextCenterAndArrows - value);
        flowState.set_horizontalSpacing(horizontalSpacing);
        var rpGuiKey10 = "op_listCenter";
        var v03: Null<Float> = (cast Data.gui.byId.get(rpGuiKey10) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey10;
        }
        var distToTextCenter: Int = Std.int(this.get_pixelScale() * cast(v03, Float));
        var innerWidth: Int = flowName.get_innerWidth();
        var value2: Float = flowState.get_innerWidth() / 2.0;
        var padding: Int = Std.int(distToTextCenter - innerWidth - value2);
        flowState.set_paddingLeft(padding);
        optionWidget.reflow();
        return;
    };
        center();
        var updateEntry: (Void -> Void) = () -> {
        stateText.set_text(texts[i]);
        onUpdate(i);
        center();
        Main.ME.options.apply();
        return;
    };
        var nextEntry: ((Bool) -> Void) = function(rtLiftedArg: Bool): Void {
            var cd2: Cooldown = this.cd;
            var value3: Float = 0.2 * this.cd.baseFps;
            var flag: Bool;
            if (cd2.fastCheck.exists(289406976)) {
                flag = true;
            } else {
                cd2._setCd(289406976, value3, false, null);
                flag = false;
            }
            if (flag) {
                return;
            }
            if (rtLiftedArg) {
                i--;
                if (i < 0) {
                    i = entryCount - 1;
                }
            } else {
                i++;
                if (i >= entryCount) {
                    i = 0;
                }
            }
            updateEntry();
        };
        optionWidget.onUpdate = () -> {
        var flag2: Bool;
        var arrowRPivot: Bool;
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var v07: LibGroup;
        var sprite: HSprite;
        var frameData: FrameData;
        var lastPage2: Int;
        var frameData2: FrameData;
        var libDefaultCenterY2: Float;
        var pivot5: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var libGroup2: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var libGroup3: LibGroup;
        var sprite2: HSprite;
        var frameData4: FrameData;
        var lastPage3: Int;
        var frameData3: FrameData;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var isDownDir: Bool = controller2.isDownDir(11);
        if (isDownDir) {
            nextEntry(true);
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        var isDownDir2: Bool = controller3.isDownDir(13);
        if (isDownDir2) {
            nextEntry(false);
        }
        {
            var rpLib: libs.heaps.slib.AnimManager.SpriteLib = null;
            var groupName: String = (this.widgets[this.curWidgetId] != optionWidget ? "listArrowLOff" : "listArrowLOn");
            var rpFrame = 0;
            if (rpLib != null) {
                if (rpLib.pages == null || rpLib.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName == null) {
                    arrowL.groupName = null;
                    arrowL.group = null;
                    arrowL.frameData = null;
                }
                if (arrowL.allocated && arrowL.lib != null) {
                    arrowL.lib.removeChild(arrowL);
                }
                arrowL.lib = rpLib;
                if (arrowL.allocated) {
                    arrowL.lib.addChild(arrowL);
                }
                if (arrowL.pivot.isUndefined) {
                    var rpDefY = arrowL.lib.defaultCenterY;
                    var pivot2: libs.heaps.slib.SpritePivot;
                    pivot2 = arrowL.pivot;
                    pivot2.centerFactorX = arrowL.lib.defaultCenterX;
                    pivot2.centerFactorY = rpDefY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (groupName != null && groupName != arrowL.groupName) {
                arrowL.groupName = groupName;
            }
            if (!arrowL.destroyed && arrowL.lib != null && arrowL.groupName != null) {
                var lib3: libs.heaps.slib.AnimManager.SpriteLib = arrowL.lib;
                var groupName2: String = arrowL.groupName;
                var currentGroup: libs.heaps.slib.SpriteLib.LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                arrowL.group = currentGroup;
                var lib2: libs.heaps.slib.AnimManager.SpriteLib = arrowL.lib;
                var groupName3: String = arrowL.groupName;
                var currentGroup2: libs.heaps.slib.SpriteLib.LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                arrowL.frameData = (currentGroup2 == null ? null : currentGroup2.frames[rpFrame]);
                if (arrowL.frameData == null) {
                    throw 'Unknown frame: ${arrowL.groupName}($rpFrame)';
                }
                if (arrowL.rawTile == null) {
                    arrowL.rawTile = arrowL.lib.pages[arrowL.frameData.page].clone();
                } else {
                    arrowL.rawTile.setTexture(arrowL.lib.pages[arrowL.frameData.page].innerTex);
                }
                if (arrowL.lastPage != arrowL.frameData.page && arrowL.onPageChange != null) {
                    arrowL.onPageChange();
                }
                arrowL.lastPage = arrowL.frameData.page;
                arrowL.setFrame(rpFrame);
            } else {
                arrowL.setEmptyTexture();
            }
        }
        {
            var rpLib: libs.heaps.slib.AnimManager.SpriteLib = null;
            var groupName6: String = (this.widgets[this.curWidgetId] != optionWidget ? "listArrowROff" : "listArrowROn");
            var rpFrame = 0;
            if (rpLib != null) {
                if (rpLib.pages == null || rpLib.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName6 == null) {
                    arrowR.groupName = null;
                    arrowR.group = null;
                    arrowR.frameData = null;
                }
                if (arrowR.allocated && arrowR.lib != null) {
                    arrowR.lib.removeChild(arrowR);
                }
                arrowR.lib = rpLib;
                if (arrowR.allocated) {
                    arrowR.lib.addChild(arrowR);
                }
                if (arrowR.pivot.isUndefined) {
                    var rpDefY = arrowR.lib.defaultCenterY;
                    var pivot2: libs.heaps.slib.SpritePivot;
                    pivot2 = arrowR.pivot;
                    pivot2.centerFactorX = arrowR.lib.defaultCenterX;
                    pivot2.centerFactorY = rpDefY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (groupName6 != null && groupName6 != arrowR.groupName) {
                arrowR.groupName = groupName6;
            }
            if (!arrowR.destroyed && arrowR.lib != null && arrowR.groupName != null) {
                var lib3: libs.heaps.slib.AnimManager.SpriteLib = arrowR.lib;
                var groupName2: String = arrowR.groupName;
                var currentGroup: libs.heaps.slib.SpriteLib.LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                arrowR.group = currentGroup;
                var lib2: libs.heaps.slib.AnimManager.SpriteLib = arrowR.lib;
                var groupName3: String = arrowR.groupName;
                var currentGroup2: libs.heaps.slib.SpriteLib.LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                arrowR.frameData = (currentGroup2 == null ? null : currentGroup2.frames[rpFrame]);
                if (arrowR.frameData == null) {
                    throw 'Unknown frame: ${arrowR.groupName}($rpFrame)';
                }
                if (arrowR.rawTile == null) {
                    arrowR.rawTile = arrowR.lib.pages[arrowR.frameData.page].clone();
                } else {
                    arrowR.rawTile.setTexture(arrowR.lib.pages[arrowR.frameData.page].innerTex);
                }
                if (arrowR.lastPage != arrowR.frameData.page && arrowR.onPageChange != null) {
                    arrowR.onPageChange();
                }
                arrowR.lastPage = arrowR.frameData.page;
                arrowR.setFrame(rpFrame);
            } else {
                arrowR.setEmptyTexture();
            }
        }
        return;
    };
        optionWidget.interactive.propagateEvents = true;
        optionWidget.interactive.onPush = function(rtLiftedArg: hxd.Event): Void {
            if (this.cd.fastCheck.exists(285212672)) {
                return;
            }
            var mouseX: Float = rtLiftedArg.relX;
            var flowStateRelX: Float = flowState.x - flowName.x;
            var centerX: Float = flowStateRelX + flowState.calculatedWidth / 2.0;
            if (centerX < mouseX) {
                nextEntry(false);
            } else {
                nextEntry(true);
            }
            updateEntry();
        };
        optionWidget.interactive.onMove = (this_) -> {
        if (!this.cd.fastCheck.exists(285212672)) {
            var curWidgetId: Int = this.curWidgetId;
            if (curWidgetId != this.widgets.indexOf(optionWidget, null)) {
                var indexOf: Int = this.widgets.indexOf(optionWidget, null);
                this.select(indexOf, false);
            }
        }
        return;
    };
        optionWidget.getGlobalX = () -> this.selection.parent.globalToLocal(stateText.localToGlobal(null)).x + flowState.getProperties(stateText).calculatedWidth / 2.0;
        optionWidget.getGlobalY = () -> this.selection.parent.globalToLocal(flowState.localToGlobal(null)).y + flowState.get_innerHeight() * 0.5 + Std.int(this.get_pixelScale());
        this.widgets.push(optionWidget);
        return optionWidget;
    }

    public function onValidate(): Void {
        if (this.widgets[this.curWidgetId] != null) {
            if (this.widgets[this.curWidgetId].onValidate != null) {
                if (this.curSection == OptionsSection.AM_Main) {
                    var audio: Audio = Audio.ME;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audio.playUIEvent((cast loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
                } else {
                    var audio2: Audio = Audio.ME;
                    var loader2: hxd.res.Loader = hxd.Res.get_loader();
                    audio2.playUIEvent((cast loader2.loadCache("sfx/ui/menu_click4.wav", hxd.res.Sound) : hxd.res.Sound), null);
                }
                this.widgets[this.curWidgetId].onValidate();
                return;
            }
        }
    }

    public override function blur(sigma: Float = 6.0, gain: Float = 1.5): Void {
        super.blur(sigma, gain);
        this.fControlLabel.set_visible(false);
    }

    public override function unblur(): Void {
        super.unblur();
        this.fControlLabel.set_visible(true);
    }

    public override function onResize(): Void {
        var scrollY: Float = (this.scrollerFlow != null ? this.scrollerFlow.y : 0.0);
        super.onResize();
        this.bg.onResize();
        var selection: HSprite = this.selection;
        var pixelScale: Float = this.get_pixelScale();
        selection.scaleX = pixelScale;
        selection.scaleY = pixelScale;
        this.setSection(this.curSection);
        if (this.scrollerFlow != null) {
            var scrollerFlow: h2d.Flow = this.scrollerFlow;
            scrollerFlow.y = scrollY;
        }
        if (this.sliderScroller != null) {
            var sliderScroller2: HSprite = this.sliderScroller;
            var boxScrollerX: Float = this.boxScroller.x;
            var boxScroller2: UIBox = this.boxScroller;
            var x: Float = boxScrollerX + (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2 >> 1);
            sliderScroller2.x = x;
            this.tw.terminate_(function(): Dynamic return this.sliderScroller.y, function(value: Dynamic): Void { var arg0SliderScroller: HSprite = this.sliderScroller; arg0SliderScroller.y = cast(value, Float); }, false);
            var sliderScroller3: HSprite = this.sliderScroller;
            var boxScrollerY: Float = this.boxScroller.y;
            var boxScroller3: UIBox = this.boxScroller;
            var value2: Float = boxScroller3.hei + Std.int(boxScroller3.padV * boxScroller3.get_pixelScale()) * 2;
            var value3: Float = this.scrollerFlow.y / (this.scrollerFlow.get_outerHeight() - this.cbmpScroller.height);
            sliderScroller3.y = boxScrollerY + value2 * -value3;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.controller.dispose();
        this.controller = null;
        this.bg.removeChildren();
    }

    public override function update(): Void {
        super.update();
        if (!this.cd.fastCheck.exists(285212672)) {
            var actUp: Int = (this.widgetsHorizontal ? 11 : 10);
            var actDown: Int = (this.widgetsHorizontal ? 13 : 12);
            if (this.widgets.length > 0) {
                var flag: Bool;
                if (this.curWidgetId < this.widgets.length - 1) {
                    var controller2: tool.Controller.ControllerAccess;
                    controller2 = this.controller;
                    var flag2: Bool = (!controller2.isInputLocked() && controller2.parent.isDownDir(actDown));
                    flag = flag2 && !this.cd.fastCheck.exists(54525952);
                } else {
                    var controller4: tool.Controller.ControllerAccess;
                    controller4 = this.controller;
                    flag = (!controller4.isInputLocked() && controller4.parent.isPressedDir(actDown));
                }
                if (flag) {
                    while (true) {
                        this.select(this.curWidgetId + 1);
                        if (this.widgets[this.curWidgetId].visible) {
                            break;
                        }
                    }
                    var cd2: Cooldown;
                    cd2 = this.cd;
                    var rtTimer1238 = this.cd;
                    cd2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * rtTimer1238.baseFps, false, null);
                    var cd3: Cooldown;
                    cd3 = this.cd;
                    cd3._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
                }
                var flag3: Bool;
                if (this.curWidgetId > 0) {
                    var controller5: tool.Controller.ControllerAccess;
                    controller5 = this.controller;
                    var flag4: Bool = (!controller5.isInputLocked() && controller5.parent.isDownDir(actUp));
                    flag3 = flag4 && !this.cd.fastCheck.exists(54525952);
                } else {
                    var controller6: tool.Controller.ControllerAccess;
                    controller6 = this.controller;
                    flag3 = (!controller6.isInputLocked() && controller6.parent.isPressedDir(actUp));
                }
                if (flag3) {
                    while (true) {
                        this.select(this.curWidgetId - 1);
                        if (this.widgets[this.curWidgetId].visible) {
                            break;
                        }
                    }
                    var cd4: Cooldown;
                    cd4 = this.cd;
                    var rtTimer2453 = this.cd;
                    cd4._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * rtTimer2453.baseFps, false, null);
                    var cd5: Cooldown;
                    cd5 = this.cd;
                    cd5._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
                }
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var flag5: Bool = (!controller7.isInputLocked() && controller7.parent.isDownDir(actDown));
                var flag6: Bool;
                if (!flag5) {
                    var controller3: tool.Controller.ControllerAccess;
                    controller3 = this.controller;
                    var flag7: Bool = (!controller3.isInputLocked() && controller3.parent.isDownDir(actUp));
                    flag6 = !flag7;
                } else {
                    flag6 = false;
                }
                if (flag6) {
                    var cd6: Cooldown;
                    cd6 = this.cd;
                    for (item in cd6.cdList) {
                        if (item.k == 218103808) {
                            var cdList: Array<CdInst>;
                            cdList = cast cd6.cdList;
                            cdList.remove(item);
                            item.frames = 0.0;
                            item.cb = null;
                            cd6.fastCheck.remove(item.k);
                            break;
                        }
                    }
                }
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                var isPressed: Bool = controller8.isPressed(14);
                if (isPressed) {
                    if (this.widgets[this.curWidgetId].onValidate != null) {
                        this.onValidate();
                    }
                }
            }
            var curSection: OptionsSection = this.curSection;
            var controller9: tool.Controller.ControllerAccess;
            var isPressed2: Bool;
            switch (curSection) {
                case S_Mods(_):
                    controller9 = this.controller;
                    isPressed2 = controller9.isPressed(20);
                    if (isPressed2) {
                        Api.openOverlay("http://steamcommunity.com/workshop/browse/?appid=588650&section=readytouseitems");
                    }
                default:
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var isPressed3: Bool = controller10.isPressed(16);
            if (isPressed3) {
                this.onQuit();
            }
        }
        if (this.widgets[this.curWidgetId] != null) {
            if (this.widgets[this.curWidgetId].onUpdate != null) {
                this.widgets[this.curWidgetId].onUpdate();
            }
        }
        if (OptionsBase.shouldUpdateEveryWidget) {
            for (widget in this.widgets) {
                if (widget != null && widget.refreshIcon != null) {
                    widget.refreshIcon();
                }
            }
            OptionsBase.shouldUpdateEveryWidget = false;
        }
    }

    public function onQuit(): Void {
        var audio: Audio = Audio.ME;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audio.playUIEvent((cast loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
        if (this.curSection == OptionsSection.S_Main || this.killOnBack) {
            this.destroyed = true;
            Main.ME.options.save();
            Pkg_libs_Process.resizeAll();
            var titleScreen: TitleScreen = TitleScreen.ME;
            if (this.pauseUI != null) {
                this.pauseUI.root.set_visible(true);
                this.pauseUI.onLeavingOptionsMenu();
            } else {
                if (titleScreen != null) {
                    titleScreen.onLeavingOptionsMenu();
                    if (this.killOnBack && Type.enumIndex(this.curSection) == 16) {
                        titleScreen.backFromStreamOptions();
                    }
                    Audio.ME.fadeModalEffect(0.0);
                }
            }
        } else {
            var enumIndex: Int = Type.enumIndex(this.curSection);
            switch (enumIndex) {
                case 2:
                    this.setSection(OptionsSection.S_Gamepad);
                case 4:
                    this.setSection(OptionsSection.S_Keyboard);
                case 10, 11, 12:
                    this.setSection(OptionsSection.S_Sound);
                default:
                    this.setSection(OptionsSection.S_Main);
            }
        }
    }
}

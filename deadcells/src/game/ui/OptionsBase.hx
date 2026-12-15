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

    public function new(opt: Pkg_libs_Cooldown_OptionsBase, parent: h2d.Object<Dynamic>) {
        var var41: Int;
        this.needResize = false;
        super(parent);
        this.options = opt;
        this.isSlider = false;
        this.isInScroller = false;
        this.selectionIsMiddle = false;
        super.set_horizontalSpacing(Std.int(8.0 * Main.ME.pixelScale));
        var var11: String = (opt.curSection == opt.mainSection ? "op_paddingLeftMain" : "op_paddingLeftSub");
        var v02: Null<Float> = (cast Data.gui.byId.get(var11) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + var11;
        }
        var var38: Float = cast(v02, Float) * 0.01;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var41 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var41 = hxd.Window.getInstance().get_width();
        }
        super.set_paddingLeft(Std.int(var38 * var41));
        super.set_verticalAlign(h2d.FlowAlign.Top);
        super.set_enableInteractive(true);
        this.interactive.set_cursor(hxd.Cursor.Button);
        var interactive2: h2d.Interactive = this.interactive;
        interactive2.posChanged = true;
        interactive2.x = this.paddingLeft;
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
        var hSprite: HSprite = new HSprite(Assets.ui, "selectLeftRight", 0, null);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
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
        var var24: (Void -> Float);
        var var26: ((Float) -> Void);
        var var95: Int;
        var _tween: Tween;
        var var116: Int;
        var var123: (Void -> Float);
        var var125: ((Float) -> Void);
        var var133: Int;
        var var153: Int;
        var var162: Int;
        var var171: Int;
        var var191: Int;
        var var211: Int;
        var var268: Int;
        var var286: Int;
        var var313: Int;
        var select2: ((Int, ?Null<Bool>) -> Void);
        var var352: Int;
        var var353: (Void -> Void);
        var var356: OptionsSection;
        var var362: Int;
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
        if (isNewSection) {
            var oldFlow: h2d.Flow = this.mainFlow;
            var oldWidgets: Array<Pkg_ui_OptionsBase_OptionWidget> = cast this.widgets.copy();
            this.controller.manualLock = true;
            for (ow in oldWidgets) {
                if (ow.interactive != null) {
                    ow.interactive.onClick = __anon_36395;
                    ow.interactive.onMove = __anon_36396;
                }
            }
            var tw2: Tweenie = this.tw;
            var var23: (Void -> Dynamic) = () -> oldFlow.x;
            if (var23 == null) {
                var24 = null;
            } else {
                var24 = () -> cast(var23(), Float);
            }
            var var25: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        oldFlow.posChanged = true;
        oldFlow.x = cast(_setV, Float);
    };
            var26 = var25;
            var oldFlowX: Float = oldFlow.x;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var95 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var95 = hxd.Window.getInstance().get_width();
            }
            _tween = tw2.create_(var24, var26, null, oldFlowX + var95 * (comingFromChild ? 1 : -1), TType.TBurnIn, 200.0);
            _tween.onEnd = () -> {
        var ow: Pkg_ui_OptionsBase_OptionWidget;
        var var32: Int;
        if (oldFlow != null && oldFlow.parent != null) {
            oldFlow.parent.removeChild(oldFlow);
        }
        var var4: Int = 0;
        while (true) {
            var length2: Int = oldWidgets.length;
            if (var4 >= length2) {
                break;
            }
            ow = oldWidgets[var4];
            var4++;
            if (ow != null && ow.parent != null) {
                ow.parent.removeChild(ow);
            }
        }
        this.controller.manualLock = false;
        this.clean();
        var oldFlowX: OptionsBase = this;
        if (isNewSection) {
            var curSection2: OptionsSection = this.curSection;
            if (curSection2 == this.mainSection) {
                var32 = this.curMainMenuId;
            } else {
                var32 = 0;
            }
        } else {
            var32 = this.curWidgetId;
        }
        oldFlowX.select(var32, true);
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
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var116 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var116 = hxd.Window.getInstance().get_width();
            }
            mainFlow3.posChanged = true;
            mainFlow3.x = var116 * (comingFromChild ? -1 : 1);
            var tw3: Tweenie = this.tw;
            var var122: (Void -> Dynamic) = () -> this.mainFlow.x;
            if (var122 == null) {
                var123 = null;
            } else {
                var123 = () -> cast(var122(), Float);
            }
            var var124: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0MainFlow: h2d.Flow = this.mainFlow;
        arg0MainFlow.posChanged = true;
        arg0MainFlow.x = cast(_setV, Float);
    };
            var125 = var124;
            var mainFlowX: Float = this.mainFlow.x;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var133 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var133 = hxd.Window.getInstance().get_width();
            }
            _tween = tw3.create_(var123, var125, null, mainFlowX + var133 * (comingFromChild ? 1 : -1), TType.TBurnIn, 200.0);
        }
        this.mainFlow.set_horizontalAlign(h2d.FlowAlign.Left);
        this.mainFlow.set_isVertical(true);
        this.mainFlow.set_minWidth(null);
        var mainFlow4: h2d.Flow = this.mainFlow;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var153 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var153 = hxd.Window.getInstance().get_width();
        }
        mainFlow4.set_maxWidth(var153);
        var mainFlow5: h2d.Flow = this.mainFlow;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var162 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var162 = hxd.Window.getInstance().get_height();
        }
        var bg2: BG = this.bg;
        var var43: String = (bg2.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v04: Null<Float> = (cast Data.gui.byId.get(var43) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + var43;
        }
        var process2: Process = bg2.process;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var171 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var171 = hxd.Window.getInstance().get_height();
        }
        var var173: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v05: Null<Float> = (cast Data.gui.byId.get(var173) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + var173;
        }
        var process3: Process = bg2.process;
        var var181: Float = var162;
        var var185: Float = cast(v04, Float) * 0.01 * var171;
        var var187: Float = cast(v05, Float) * 0.01;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var191 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var191 = hxd.Window.getInstance().get_height();
        }
        mainFlow5.set_maxHeight(Std.int(var181 - (var185 + var187 * var191)));
        var mainFlow2: h2d.Flow = this.mainFlow;
        var bg3: BG = this.bg;
        var var200: String = (bg3.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v02: Null<Float> = (cast Data.gui.byId.get(var200) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + var200;
        }
        var process4: Process = bg3.process;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var211 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var211 = hxd.Window.getInstance().get_height();
        }
        var var216: Float = this.get_pixelScale() * 20.0;
        var var224: Float = cast(v02, Float) * 0.01 * var211 + Std.int(var216);
        mainFlow2.posChanged = true;
        mainFlow2.y = var224;
        this.mainFlow.set_verticalAlign(h2d.FlowAlign.Top);
        var mainFlow6: h2d.Flow = this.mainFlow;
        var var231: String = (this.curSection == this.mainSection ? "op_spacingVertMain" : "op_spacingVertSub");
        var v06: Null<Float> = (cast Data.gui.byId.get(var231) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + var231;
        }
        mainFlow6.set_verticalSpacing(Std.int(cast(v06, Float) * this.get_pixelScale()));
        this.widgets = ([] : Array<Pkg_ui_OptionsBase_OptionWidget>);
        this.widgetsHorizontal = false;
        this.buildCurSection();
        this.mainFlow.reflow();
        if (this.curSection == this.mainSection) {
            var mainFlow7: h2d.Flow = this.mainFlow;
            var bg4: BG = this.bg;
            var var253: String = (bg4.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v03: Null<Float> = (cast Data.gui.byId.get(var253) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + var253;
            }
            var process5: Process = bg4.process;
            var var263: Float = cast(v03, Float) * 0.01;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var268 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var268 = hxd.Window.getInstance().get_height();
            }
            var var280: Float = var263 * var268 + ((cast(this.mainFlow.maxHeight, Int) : Int) - this.mainFlow.get_outerHeight() >> 1);
            mainFlow7.posChanged = true;
            mainFlow7.y = var280;
        }
        this.title.onResize();
        var title3: Text = this.title;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var286 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var286 = hxd.Window.getInstance().get_width();
        }
        var title2: Text = this.title;
        var var296: Int = Std.int(var286 - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
        title3.posChanged = true;
        title3.x = var296;
        var title4: Text = this.title;
        var bg5: BG = this.bg;
        var var299: String = (bg5.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v07: Null<Float> = (cast Data.gui.byId.get(var299) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v07 == null) {
            throw "Castle - GUI : there is no float value for " + var299;
        }
        var process6: Process = bg5.process;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var313 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var313 = hxd.Window.getInstance().get_height();
        }
        var title5: Text = this.title;
        var var319: Float = title5.get_textHeight() * title5.scaleY;
        var var327: Float = cast(v07, Float) * 0.01 * var313 - Std.int(var319);
        title4.posChanged = true;
        title4.y = var327 * 0.5;
        if (this.bg.exceptionDeMerde) {
            var title6: Text = this.title;
            var var338: Float = title6.y + Std.int(this.get_pixelScale() * 5.0);
            title6.posChanged = true;
            title6.y = var338;
        }
        if (this.widgets[this.curWidgetId] != null) {
            if (this.widgets[this.curWidgetId].isInScroller) {
                select2 = this.select;
                if (isNewSection) {
                    if (this.curSection == this.mainSection) {
                        var352 = this.curMainMenuId;
                    } else {
                        var352 = 0;
                    }
                } else {
                    var352 = this.curWidgetId;
                }
                var353 = () -> __anon_36402(__ClosureCtx_23611.Ctx(select2, var352));
                this.delayer.addF(null, var353, 1.0);
            } else {
                var356 = this.curSection;
                switch (var356) {
                    case S_Mods(_):
                        this.select(this.curWidgetId, true);
                    default:
                        if (isNewSection) {
                            if (this.curSection == this.mainSection) {
                                var362 = this.curMainMenuId;
                            } else {
                                var362 = 0;
                            }
                        } else {
                            var362 = this.curWidgetId;
                        }
                        this.select(var362);
                }
            }
        } else {
            var356 = this.curSection;
            switch (var356) {
                case S_Mods(_):
                    this.select(this.curWidgetId, true);
                default:
                    if (isNewSection) {
                        if (this.curSection == this.mainSection) {
                            var362 = this.curMainMenuId;
                        } else {
                            var362 = 0;
                        }
                    } else {
                        var362 = this.curWidgetId;
                    }
                    this.select(var362);
            }
        }
        Main.ME.options.apply();
    }

    public function clean(): Void {
        var var11: (Void -> Float);
        var var13: ((Float) -> Void);
        if (this.cbmpScroller != null && this.curSection == this.mainSection) {
            var cbmpScroller2: h2d.Mask = this.cbmpScroller;
            if (cbmpScroller2 != null && cbmpScroller2.parent != null) {
                cbmpScroller2.parent.removeChild(cbmpScroller2);
            }
            this.cbmpScroller = null;
            this.pressText.set_visible(false);
            this.boxScroller.destroy();
            this.boxScroller = null;
            var tw2: Tweenie = this.tw;
            var var10: (Void -> Dynamic) = () -> this.sliderScroller.y;
            if (var10 == null) {
                var11 = null;
            } else {
                var11 = () -> cast(var10(), Float);
            }
            var var12: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    };
            var13 = var12;
            tw2.terminate_(var11, var13, false);
            var sliderScroller2: HSprite = this.sliderScroller;
            if (sliderScroller2 != null && sliderScroller2.parent != null) {
                sliderScroller2.parent.removeChild(sliderScroller2);
            }
            this.sliderScroller = null;
        }
    }

    public function buildCurSection(): Void {
    }

    public function select(id: Int, scroll: Bool = true): Void {
        var var123: Float;
        var tw2: Tweenie;
        var var34: (Void -> Dynamic);
        var var35: (Void -> Float);
        var var36: ((Dynamic) -> Void);
        var var37: ((Float) -> Void);
        var _tween: Tween;
        var var165: Float;
        var tw3: Tweenie;
        var var168: (Void -> Dynamic);
        var var169: (Void -> Float);
        var var170: ((Dynamic) -> Void);
        var var171: ((Float) -> Void);
        var var188: (Void -> Float);
        var var190: ((Float) -> Void);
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
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        if (prevWid != null && prevWid.onUpdate != null && (prevWid.isSlider || prevWid.isList)) {
            prevWid.onUpdate();
        }
        if (this.widgets[this.curWidgetId].isInScroller && scroll) {
            var f: h2d.Flow = (cast this.widgets[this.curWidgetId].parent : h2d.Flow);
            var newY: Float = f.y;
            var oldY: Float = f.y;
            var var91: Float = newY + this.widgets[this.curWidgetId].y + this.widgets[this.curWidgetId].get_outerHeight();
            if (this.cbmpScroller.height * 0.75 < var91 && -(f.get_outerHeight() - this.cbmpScroller.height) < newY) {
                var123 = -(this.widgets[this.curWidgetId].y + this.widgets[this.curWidgetId].get_outerHeight() - this.cbmpScroller.height * 0.75);
                newY = var123;
                if (var123 < -(f.get_outerHeight() - this.cbmpScroller.height)) {
                    var123 = -(f.get_outerHeight() - this.cbmpScroller.height);
                    newY = var123;
                }
                tw2 = this.tw;
                var34 = () -> f.y;
                if (var34 == null) {
                    var35 = null;
                } else {
                    var35 = () -> cast(var34(), Float);
                }
                var36 = function(_setV: Dynamic) {
        f.posChanged = true;
        f.y = cast(_setV, Float);
    };
                var37 = var36;
                _tween = Tweenie.inlineL357(tw2, var35, var37, null, var123, 200.0);
                this.updateSelectionPos(true, prevWid);
            } else {
                if (newY + this.widgets[this.curWidgetId].y < this.cbmpScroller.height * 0.25 && newY < 0.0) {
                    var165 = -(this.widgets[this.curWidgetId].y - this.cbmpScroller.height * 0.25);
                    newY = var165;
                    if (var165 > 0.0) {
                        var165 = 0.0;
                        newY = 0.0;
                    }
                    tw3 = this.tw;
                    var168 = () -> f.y;
                    if (var168 == null) {
                        var169 = null;
                    } else {
                        var169 = () -> cast(var168(), Float);
                    }
                    var170 = function(_setV: Dynamic) {
        f.posChanged = true;
        f.y = cast(_setV, Float);
    };
                    var171 = var170;
                    _tween = Tweenie.inlineL357(tw3, var169, var171, null, var165, 200.0);
                    this.updateSelectionPos(true, prevWid);
                } else {
                    this.updateSelectionPos(true, prevWid);
                }
            }
            var tw4: Tweenie = this.tw;
            var boxScrollerY: Float = this.boxScroller.y;
            var boxScroller2: UIBox = this.boxScroller;
            var hei2: Int = boxScroller2.hei;
            var var186: Float = boxScroller2.padV * boxScroller2.get_pixelScale();
            var var187: (Void -> Dynamic) = () -> this.sliderScroller.y;
            if (var187 == null) {
                var188 = null;
            } else {
                var188 = () -> cast(var187(), Float);
            }
            var var189: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    };
            var190 = var189;
            _tween = Tweenie.inlineL357(tw4, var188, var190, null, boxScrollerY + (hei2 + Std.int(var186) * 2) * -(newY / (f.get_outerHeight() - this.cbmpScroller.height)), 200.0);
            this.sliderScroller.set_visible(this.boxScroller.set_visible(f.get_outerHeight() > this.cbmpScroller.height));
        } else {
            this.updateSelectionPos(true, prevWid);
        }
    }

    public function updateSelectionPos(instant: Bool, prevWid: Pkg_ui_OptionsBase_OptionWidget): Void {
        var selection3: HSprite;
        var hSprite2: HSprite;
        var pivot3: SpritePivot;
        var var171: Array<Pkg_ui_OptionsBase_OptionWidget>;
        var var26: Int;
        var var177: HSprite;
        var var193: SpritePivot;
        var var206: SpriteLib;
        var var207: String;
        var var208: LibGroup;
        var var211: SpriteLib;
        var var212: String;
        var var213: LibGroup;
        var var216: FrameData;
        var var257: SpritePivot;
        var selection5: HSprite;
        var pivot4: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var31: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var129: LibGroup;
        var var36: FrameData;
        var selectionPivot: SpritePivot;
        var widgets2: Array<Pkg_ui_OptionsBase_OptionWidget> = cast this.widgets;
        var length2: Int = widgets2.length;
        if (widgets2[this.curWidgetId].isInScroller && this.selection.parent != this.scrollerFlow) {
            var selection2: HSprite = this.selection;
            if (selection2 != null && selection2.parent != null) {
                selection2.parent.removeChild(selection2);
            }
            var hSprite: HSprite = new HSprite(Assets.ui, "selectLeftRight", 0, null);
            var zzParent1: h2d.Object<Dynamic> = null;
            if (zzParent1 != null) {
                zzParent1.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            var zzSmooth1: Null<Bool> = null;
            if (zzSmooth1 != null) {
                hSprite.smooth = zzSmooth1;
            }
            this.selection = hSprite;
            this.scrollerFlow.addChildAt(this.selection, 0);
            this.scrollerFlow.getProperties(this.selection).set_isAbsolute(true);
        } else {
            if (!this.widgets[this.curWidgetId].isInScroller && this.selection.parent != this.mainFlow) {
                selection3 = this.selection;
                if (selection3 != null && selection3.parent != null) {
                    selection3.parent.removeChild(selection3);
                }
                hSprite2 = new HSprite(Assets.ui, "selectLeftRight", 0, null);
                var zzParent2: h2d.Object<Dynamic> = null;
                if (zzParent2 != null) {
                    zzParent2.addChild(hSprite2);
                }
                pivot3 = hSprite2.pivot;
                pivot3.centerFactorX = 0.0;
                pivot3.centerFactorY = 0.0;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                var zzSmooth2: Null<Bool> = null;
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
        selection4.posChanged = true;
        selection4.scaleX = pixelScale;
        selection4.posChanged = true;
        selection4.scaleY = pixelScale;
        if (!instant && prevWid != null && prevWid.selectionIsMiddle && !prevWid.isSlider) {
            if (instant || prevWid == null || prevWid.selectionIsMiddle || prevWid.isSlider) {
                var171 = cast this.widgets;
                var26 = var171.length;
                if (!var171[this.curWidgetId].selectionIsMiddle) {
                    var177 = this.selection;
                    var zzLib0: Dynamic = null;
                    if (zzLib0 != null) {
                        if (zzLib0.pages == null || zzLib0.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (var177.allocated && var177.lib != null) {
                            var177.lib.removeChild(var177);
                        }
                        var177.lib = zzLib0;
                        if (var177.allocated) {
                            var177.lib.addChild(var177);
                        }
                        if (var177.pivot.isUndefined) {
                            var193 = var177.pivot;
                            var193.centerFactorX = var177.lib.defaultCenterX;
                            var193.centerFactorY = var177.lib.defaultCenterY;
                            var193.usingFactor = true;
                            var193.isUndefined = false;
                        }
                    }
                    if (var177.groupName != "selectLeftRight") {
                        var177.groupName = "selectLeftRight";
                    }
                    if (!var177.destroyed && var177.lib != null && var177.groupName != null) {
                        var206 = var177.lib;
                        var207 = var177.groupName;
                        if (var207 == null) {
                            var208 = var206.currentGroup;
                        } else {
                            var208 = var206.groups.get(var207);
                        }
                        var177.group = var208;
                        var211 = var177.lib;
                        var212 = var177.groupName;
                        if (var212 == null) {
                            var213 = var211.currentGroup;
                        } else {
                            var213 = var211.groups.get(var212);
                        }
                        if (var213 == null) {
                            var216 = null;
                        } else {
                            var216 = var213.frames[0];
                        }
                        var177.frameData = var216;
                        if (var177.frameData == null) {
                            throw 'Unknown frame: ${var177.groupName}(${0})';
                        }
                        if (var177.rawTile == null) {
                            var177.rawTile = var177.lib.pages[var177.frameData.page].clone();
                        } else {
                            var177.rawTile.setTexture(var177.lib.pages[var177.frameData.page].innerTex);
                        }
                        if (var177.lastPage != var177.frameData.page && var177.onPageChange != null) {
                            var177.onPageChange();
                        }
                        var177.lastPage = var177.frameData.page;
                        var177.setFrame(0);
                    } else {
                        var177.setEmptyTexture();
                    }
                    var257 = this.selection.pivot;
                    var257.centerFactorX = 0.0;
                    var257.centerFactorY = 0.0;
                    var257.usingFactor = true;
                    var257.isUndefined = false;
                }
            }
        } else {
            var widgets3: Array<Pkg_ui_OptionsBase_OptionWidget> = cast this.widgets;
            var26 = widgets3.length;
            if (widgets3[this.curWidgetId].selectionIsMiddle) {
                selection5 = this.selection;
                var zzLib1: Dynamic = null;
                if (zzLib1 != null) {
                    if (zzLib1.pages == null || zzLib1.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (selection5.allocated && selection5.lib != null) {
                        selection5.lib.removeChild(selection5);
                    }
                    selection5.lib = zzLib1;
                    if (selection5.allocated) {
                        selection5.lib.addChild(selection5);
                    }
                    if (selection5.pivot.isUndefined) {
                        pivot4 = selection5.pivot;
                        pivot4.centerFactorX = selection5.lib.defaultCenterX;
                        pivot4.centerFactorY = selection5.lib.defaultCenterY;
                        pivot4.usingFactor = true;
                        pivot4.isUndefined = false;
                    }
                }
                if (selection5.groupName != "selectMid") {
                    selection5.groupName = "selectMid";
                }
                if (!selection5.destroyed && selection5.lib != null && selection5.groupName != null) {
                    lib3 = selection5.lib;
                    groupName2 = selection5.groupName;
                    if (groupName2 == null) {
                        var31 = lib3.currentGroup;
                    } else {
                        var31 = lib3.groups.get(groupName2);
                    }
                    selection5.group = var31;
                    lib2 = selection5.lib;
                    groupName3 = selection5.groupName;
                    if (groupName3 == null) {
                        var129 = lib2.currentGroup;
                    } else {
                        var129 = lib2.groups.get(groupName3);
                    }
                    if (var129 == null) {
                        var36 = null;
                    } else {
                        var36 = var129.frames[0];
                    }
                    selection5.frameData = var36;
                    if (selection5.frameData == null) {
                        throw 'Unknown frame: ${selection5.groupName}(${0})';
                    }
                    if (selection5.rawTile == null) {
                        selection5.rawTile = selection5.lib.pages[selection5.frameData.page].clone();
                    } else {
                        selection5.rawTile.setTexture(selection5.lib.pages[selection5.frameData.page].innerTex);
                    }
                    if (selection5.lastPage != selection5.frameData.page && selection5.onPageChange != null) {
                        selection5.onPageChange();
                    }
                    selection5.lastPage = selection5.frameData.page;
                    selection5.setFrame(0);
                } else {
                    selection5.setEmptyTexture();
                }
                selectionPivot = this.selection.pivot;
                selectionPivot.centerFactorX = 0.5;
                selectionPivot.centerFactorY = 0.5;
                selectionPivot.usingFactor = true;
                selectionPivot.isUndefined = false;
            } else {
                if (instant || prevWid == null || prevWid.selectionIsMiddle || prevWid.isSlider) {
                    var171 = cast this.widgets;
                    var26 = var171.length;
                    if (!var171[this.curWidgetId].selectionIsMiddle) {
                        var177 = this.selection;
                        var zzLib2: Dynamic = null;
                        if (zzLib2 != null) {
                            if (zzLib2.pages == null || zzLib2.pages.length == 0) {
                                throw "sprite sheet has no backing texture, please generate one";
                            }
                            if (var177.allocated && var177.lib != null) {
                                var177.lib.removeChild(var177);
                            }
                            var177.lib = zzLib2;
                            if (var177.allocated) {
                                var177.lib.addChild(var177);
                            }
                            if (var177.pivot.isUndefined) {
                                var193 = var177.pivot;
                                var193.centerFactorX = var177.lib.defaultCenterX;
                                var193.centerFactorY = var177.lib.defaultCenterY;
                                var193.usingFactor = true;
                                var193.isUndefined = false;
                            }
                        }
                        if (var177.groupName != "selectLeftRight") {
                            var177.groupName = "selectLeftRight";
                        }
                        if (!var177.destroyed && var177.lib != null && var177.groupName != null) {
                            var206 = var177.lib;
                            var207 = var177.groupName;
                            if (var207 == null) {
                                var208 = var206.currentGroup;
                            } else {
                                var208 = var206.groups.get(var207);
                            }
                            var177.group = var208;
                            var211 = var177.lib;
                            var212 = var177.groupName;
                            if (var212 == null) {
                                var213 = var211.currentGroup;
                            } else {
                                var213 = var211.groups.get(var212);
                            }
                            if (var213 == null) {
                                var216 = null;
                            } else {
                                var216 = var213.frames[0];
                            }
                            var177.frameData = var216;
                            if (var177.frameData == null) {
                                throw 'Unknown frame: ${var177.groupName}(${0})';
                            }
                            if (var177.rawTile == null) {
                                var177.rawTile = var177.lib.pages[var177.frameData.page].clone();
                            } else {
                                var177.rawTile.setTexture(var177.lib.pages[var177.frameData.page].innerTex);
                            }
                            if (var177.lastPage != var177.frameData.page && var177.onPageChange != null) {
                                var177.onPageChange();
                            }
                            var177.lastPage = var177.frameData.page;
                            var177.setFrame(0);
                        } else {
                            var177.setEmptyTexture();
                        }
                        var257 = this.selection.pivot;
                        var257.centerFactorX = 0.0;
                        var257.centerFactorY = 0.0;
                        var257.usingFactor = true;
                        var257.isUndefined = false;
                    }
                }
            }
        }
        var selection6: HSprite = this.selection;
        var globalX: Float = this.widgets[this.curWidgetId].getGlobalX();
        selection6.posChanged = true;
        selection6.x = globalX;
        var selection7: HSprite = this.selection;
        var globalY: Float = this.widgets[this.curWidgetId].getGlobalY();
        selection7.posChanged = true;
        selection7.y = globalY;
    }

    public function createScroller(numberOfElementOutsideTheScroller: Float): h2d.Graphics {
        var var65: Int;
        var var69: Int;
        var var77: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var65 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var65 = hxd.Window.getInstance().get_width();
        }
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var69 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var69 = hxd.Window.getInstance().get_height();
        }
        var var71: Float = var69 - this.mainFlow.y;
        var bg2: BG = this.bg;
        var var12: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v02: Null<Float> = (cast Data.gui.byId.get(var12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + var12;
        }
        var process2: Process = bg2.process;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var77 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var77 = hxd.Window.getInstance().get_height();
        }
        var var81: Int = Std.int(this.get_pixelScale() * 20.0);
        var var84: Float = this.get_pixelScale() * 12.0;
        this.cbmpScroller = new h2d.Mask(var65, Std.int(var71 - cast(v02, Float) * 0.01 * var77 - numberOfElementOutsideTheScroller * (var81 + Std.int(var84))), null);
        this.mainFlow.addChild(this.cbmpScroller);
        var interactive: h2d.Interactive = new h2d.Interactive(this.cbmpScroller.width, this.cbmpScroller.height, this.cbmpScroller, null);
        var localBG: h2d.Graphics = new h2d.Graphics(this.cbmpScroller);
        this.scrollerFlow = new h2d.Flow(this.cbmpScroller);
        this.scrollerFlow.set_isVertical(true);
        var scrollerFlow3: h2d.Flow = this.scrollerFlow;
        var v03: Null<Float> = (cast Data.gui.byId.get("op_spacingVertSub") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "op_spacingVertSub";
        }
        scrollerFlow3.set_verticalSpacing(Std.int(cast(v03, Float) * this.get_pixelScale()));
        var scrollerFlow2: h2d.Flow = this.scrollerFlow;
        var var29: Int = Std.int(this.get_pixelScale() * 15.0);
        scrollerFlow2.set_paddingTop(var29);
        scrollerFlow2.set_paddingBottom(var29);
        this.boxScroller = UIBox.drawBoxMain(10.0 * this.get_pixelScale(), this.cbmpScroller.height * 0.9, 0, 0, 856613, null);
        var boxScroller3: UIBox = this.boxScroller;
        var v04: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftSub") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "op_paddingLeftSub";
        }
        var var140: Float = cast(v04, Float) * 0.01;
        var29 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var29 > 0) {
            var29 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var29 = hxd.Window.getInstance().get_width();
        }
        var var145: Float = var29;
        var29 = Std.int(var140 * var145);
        var boxScroller2: UIBox = this.boxScroller;
        var var153: Int = var29 - (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2);
        var var157: Int = Std.int(this.get_pixelScale() * 20.0);
        boxScroller3.posChanged = true;
        boxScroller3.x = var153 - var157;
        boxScroller3.posChanged = true;
        boxScroller3.y = this.cbmpScroller.height * 0.05;
        this.cbmpScroller.addChild(this.boxScroller);
        var var168: Null<Float> = 0.5;
        var var46: Null<Float> = 0.5;
        var cbmpScroller2: h2d.Mask = this.cbmpScroller;
        if (var46 == null) {
            var46 = 0.0;
        }
        if (var168 == null) {
            var168 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
        if (cbmpScroller2 != null) {
            cbmpScroller2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var168, Float);
        pivot2.centerFactorY = cast(var46, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite.smooth = zzSmooth3;
        }
        this.sliderScroller = hSprite;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var var201: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.x = var201;
        sliderScroller3.posChanged = true;
        sliderScroller3.y = this.boxScroller.y;
        this.sliderScroller.set_visible(false);
        interactive.onWheel = function(e: hxd.Event) {
        var arg0ScrollerFlow: h2d.Flow;
        var var34: Float;
        var arg0ScrollerFlow2: h2d.Flow;
        var var45: Float;
        var arg0ScrollerFlow3: h2d.Flow;
        var arg0ScrollerFlow4: h2d.Flow;
        var outerHeight2: Int;
        var cbmpScrollerHeight: Int;
        var var75: (Void -> Float);
        var var19: ((Float) -> Void);
        var outerHeight: Int = this.scrollerFlow.get_outerHeight();
        if (this.cbmpScroller.height < outerHeight) {
            if (e.wheelDelta > 0.0) {
                arg0ScrollerFlow = this.scrollerFlow;
                var34 = arg0ScrollerFlow.y - Std.int(this.get_pixelScale() * 40.0);
                arg0ScrollerFlow.posChanged = true;
                arg0ScrollerFlow.y = var34;
            } else {
                if (e.wheelDelta < 1.0) {
                    arg0ScrollerFlow2 = this.scrollerFlow;
                    var45 = arg0ScrollerFlow2.y + Std.int(this.get_pixelScale() * 40.0);
                    arg0ScrollerFlow2.posChanged = true;
                    arg0ScrollerFlow2.y = var45;
                }
            }
            var scrollerFlowY: Float = this.scrollerFlow.y;
            if (scrollerFlowY > 0.0) {
                arg0ScrollerFlow3 = this.scrollerFlow;
                arg0ScrollerFlow3.posChanged = true;
                arg0ScrollerFlow3.y = 0.0;
            }
            var scrollerFlowY2: Float = this.scrollerFlow.y;
            if (scrollerFlowY2 < -this.scrollerFlow.get_outerHeight() + this.cbmpScroller.height) {
                arg0ScrollerFlow4 = this.scrollerFlow;
                outerHeight2 = this.scrollerFlow.get_outerHeight();
                cbmpScrollerHeight = this.cbmpScroller.height;
                arg0ScrollerFlow4.posChanged = true;
                arg0ScrollerFlow4.y = -outerHeight2 + cbmpScrollerHeight;
            }
            var arg0Tw: Tweenie = this.tw;
            var boxScrollerY: Float = this.boxScroller.y;
            var arg0BoxScroller: UIBox = this.boxScroller;
            var hei2: Int = arg0BoxScroller.hei;
            var var74: Float = arg0BoxScroller.padV * arg0BoxScroller.get_pixelScale();
            var var17: (Void -> Dynamic) = () -> this.sliderScroller.y;
            if (var17 == null) {
                var75 = null;
            } else {
                var75 = () -> cast(var17(), Float);
            }
            var var18: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
        };
            var19 = var18;
            var _tween: Tween = Tweenie.inlineL357(arg0Tw, var75, var19, null, boxScrollerY + (hei2 + Std.int(var74) * 2) * -(this.scrollerFlow.y / (this.scrollerFlow.get_outerHeight() - this.cbmpScroller.height)), 200.0);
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
        var var60: Int;
        if (mainStr != null) {
            var text: Text = Assets.makeText(mainStr, null, true, parentFlow);
            text.set_textAlign(h2d.Align.Center);
            var var10: Int = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            if (var10 > 0) {
                var10 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var10 = hxd.Window.getInstance().get_width();
            }
            text.maxWidthWanted = var10;
            text.onResize();
            var10 = Std.int(this.get_pixelScale() * 10.0);
            parentFlow.getProperties(text).paddingTop = var10;
        }
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (parentFlow != null) {
            parentFlow.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            line.smooth = zzSmooth4;
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        line.alpha = cast(v02, Float);
        var var52: Int = Std.int(this.get_pixelScale() * 60.0);
        parentFlow.getProperties(line).paddingLeft = var52;
        var var31: Int = Std.int(this.get_pixelScale() * (mainStr != null ? -5.0 : 5.0));
        parentFlow.getProperties(line).paddingTop = var31;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var60 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var60 = hxd.Window.getInstance().get_width();
        }
        var var64: Int = parentFlow.getProperties(line).paddingLeft * 2;
        line.posChanged = true;
        line.scaleX = var60 - var64;
        var pixelScale: Float = this.get_pixelScale();
        line.posChanged = true;
        line.scaleY = pixelScale;
    }

    public function addSimpleWidget(mainStr: String, subStr: String, onVal: (Void -> Void), offsetX: Int = 0, parentFlow: h2d.Flow): Pkg_ui_OptionsBase_OptionWidget {
        var var9: h2d.Object<Dynamic>;
        var var50: Int;
        if (parentFlow == null) {
            var9 = this.mainFlow;
        } else {
            var9 = parentFlow;
        }
        var optionWidget: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, var9);
        optionWidget.isInScroller = parentFlow != null;
        this.widgets.push(optionWidget);
        optionWidget.onValidate = function() {
        onVal();
        Main.ME.options.apply();
    };
        var subFlow: h2d.Flow = new h2d.Flow(optionWidget);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        if (offsetX != 0) {
            var var42: Int = Std.int(this.get_pixelScale() * offsetX);
            optionWidget.getProperties(subFlow).paddingLeft = var42;
        }
        Assets.makeText(mainStr, null, true, subFlow);
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), true, subFlow);
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var50 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var50 = hxd.Window.getInstance().get_width();
            }
            st.maxWidthWanted = Std.int(var50 * 0.75);
            st.onResize();
        }
        optionWidget.interactive.onClick = (e) -> this.onValidate();
        optionWidget.interactive.onMove = (this_) -> {
        var indexOf2: Int;
        if (!this.cd.fastCheck.exists(285212672)) {
            var curWidgetId2: Int = this.curWidgetId;
            if (curWidgetId2 != this.widgets.indexOf(optionWidget, null)) {
                indexOf2 = this.widgets.indexOf(optionWidget, null);
                this.select(indexOf2, false);
            }
        }
        return;
    };
        optionWidget.interactive.propagateEvents = true;
        optionWidget.onAfterReflow = (__anon_36417).bind(optionWidget);
        optionWidget.reflow();
        return optionWidget;
    }

    public function addToggleWidget(mainStr: String, subStr: String, onVal: (Void -> Bool), defaultValue: Bool = true, parentFlow: h2d.Flow): Pkg_ui_OptionsBase_OptionWidget {
        var var9: h2d.Object<Dynamic>;
        var var73: Int;
        var var82: Int;
        var var43: h2d.col.IPoint;
        if (parentFlow == null) {
            var9 = this.mainFlow;
        } else {
            var9 = parentFlow;
        }
        var optionWidget: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, var9);
        optionWidget.isInScroller = parentFlow != null;
        this.widgets.push(optionWidget);
        var bmp: HSprite = new HSprite(Assets.ui, (defaultValue ? "checkOn" : "checkOff"), 0, null);
        if (optionWidget != null) {
            optionWidget.addChild(bmp);
        }
        var bmpPivot: SpritePivot = bmp.pivot;
        bmpPivot.centerFactorX = 0.0;
        bmpPivot.centerFactorY = 0.0;
        bmpPivot.usingFactor = true;
        bmpPivot.isUndefined = false;
        var zzSmooth5: Null<Bool> = null;
        if (zzSmooth5 != null) {
            bmp.smooth = zzSmooth5;
        }
        var pixelScale: Float = this.get_pixelScale();
        bmp.posChanged = true;
        bmp.scaleX = pixelScale;
        bmp.posChanged = true;
        bmp.scaleY = pixelScale;
        var subFlow: h2d.Flow = new h2d.Flow(optionWidget);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        Assets.makeText(mainStr, null, true, subFlow);
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), true, subFlow);
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var73 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var73 = hxd.Window.getInstance().get_width();
            }
            st.maxWidthWanted = Std.int(var73 * 0.75);
            st.onResize();
        }
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var82 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var82 = hxd.Window.getInstance().get_width();
        }
        var var85: Int = var82 - optionWidget.paddingLeft;
        if (!bmp.destroyed && bmp.lib != null && bmp.groupName != null && bmp.frameData != null) {
            var bmpFrameData: FrameData = bmp.frameData;
            bmp.rawTile.setPosition(bmpFrameData.x, bmpFrameData.y);
            bmp.rawTile.setSize(bmpFrameData.wid, bmpFrameData.hei);
            var realX2: Float = bmpFrameData.realX;
            var realY2: Float = bmpFrameData.realY;
            var realWid2: Float = bmpFrameData.realWid;
            var realHei2: Float = bmpFrameData.realHei;
            var43 = new h2d.col.IPoint();
            if (!bmp.pivot.isUndefined && !bmp.pivot.usingFactor) {
                var43.x = -Std.int(bmp.pivot.coordX + realX2);
                var43.y = -Std.int(bmp.pivot.coordY + realY2);
            } else {
                if (!bmp.pivot.isUndefined && bmp.pivot.usingFactor) {
                    var43.x = -Std.int(realWid2 * bmp.pivot.centerFactorX + realX2);
                    var43.y = -Std.int(realHei2 * bmp.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bmp.rawTile.width;
            var rawTileHeight: Float = bmp.rawTile.height;
            var43 = new h2d.col.IPoint();
            if (!bmp.pivot.isUndefined && !bmp.pivot.usingFactor) {
                var43.x = -Std.int(bmp.pivot.coordX);
                var43.y = -Std.int(bmp.pivot.coordY);
            } else {
                if (!bmp.pivot.isUndefined && bmp.pivot.usingFactor) {
                    var43.x = -Std.int(rawTileWidth * bmp.pivot.centerFactorX);
                    var43.y = -Std.int(rawTileHeight * bmp.pivot.centerFactorY);
                }
            }
        }
        bmp.rawTile.dx = var43.x;
        bmp.rawTile.dy = var43.y;
        var rawTileWidth2: Int = bmp.rawTile.width;
        var pixelScale2: Float = this.get_pixelScale();
        subFlow.set_maxWidth(Std.int(var85 - rawTileWidth2 * pixelScale2 - optionWidget.horizontalSpacing));
        subFlow.reflow();
        optionWidget.reflow();
        optionWidget.onValidate = () -> {
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var80: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var28: LibGroup;
        var var87: HSprite;
        var var88: FrameData;
        var lastPage2: Int;
        var frameData2: FrameData;
        var v: Bool = onVal();
        Main.ME.options.apply();
        var var9: String = (v ? "checkOn" : "checkOff");
        var zzLib3: Dynamic = null;
        if (zzLib3 != null) {
            if (zzLib3.pages == null || zzLib3.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var9 == null) {
                bmp.groupName = null;
                bmp.group = null;
                bmp.frameData = null;
            }
            if (bmp.allocated && bmp.lib != null) {
                bmp.lib.removeChild(bmp);
            }
            bmp.lib = zzLib3;
            if (bmp.allocated) {
                bmp.lib.addChild(bmp);
            }
            var pivot2: SpritePivot = bmp.pivot;
            if (pivot2.isUndefined) {
                libDefaultCenterY = bmp.lib.defaultCenterY;
                pivot3 = bmp.pivot;
                pivot3.centerFactorX = bmp.lib.defaultCenterX;
                pivot3.centerFactorY = libDefaultCenterY;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
            }
        }
        if (var9 != null && var9 != bmp.groupName) {
            bmp.groupName = var9;
        }
        if (!bmp.destroyed) {
            if (bmp.lib != null) {
                if (bmp.groupName != null) {
                    lib3 = bmp.lib;
                    groupName2 = bmp.groupName;
                    if (groupName2 == null) {
                        var80 = lib3.currentGroup;
                    } else {
                        var80 = lib3.groups.get(groupName2);
                    }
                    bmp.group = var80;
                    lib2 = bmp.lib;
                    groupName3 = bmp.groupName;
                    if (groupName3 == null) {
                        var28 = lib2.currentGroup;
                    } else {
                        var28 = lib2.groups.get(groupName3);
                    }
                    var87 = bmp;
                    if (var28 == null) {
                        var88 = null;
                    } else {
                        var88 = var28.frames[0];
                    }
                    var87.frameData = var88;
                    if (bmp.frameData == null) {
                        throw 'Unknown frame: ${bmp.groupName}(${0})';
                    }
                    if (bmp.rawTile == null) {
                        bmp.rawTile = bmp.lib.pages[bmp.frameData.page].clone();
                    } else {
                        bmp.rawTile.setTexture(bmp.lib.pages[bmp.frameData.page].innerTex);
                    }
                    lastPage2 = bmp.lastPage;
                    frameData2 = bmp.frameData;
                    if (lastPage2 != frameData2.page && bmp.onPageChange != null) {
                        bmp.onPageChange();
                    }
                    bmp.lastPage = bmp.frameData.page;
                    bmp.setFrame(0);
                } else {
                    bmp.setEmptyTexture();
                }
            } else {
                bmp.setEmptyTexture();
            }
        } else {
            bmp.setEmptyTexture();
        }
        if (optionWidget.needResize) {
            this.onResize();
        }
        return;
    };
        optionWidget.interactive.onClick = (e) -> this.onValidate();
        optionWidget.interactive.propagateEvents = true;
        optionWidget.interactive.onMove = (this_) -> {
        var indexOf2: Int;
        if (!this.cd.fastCheck.exists(285212672)) {
            var curWidgetId2: Int = this.curWidgetId;
            if (curWidgetId2 != this.widgets.indexOf(optionWidget, null)) {
                indexOf2 = this.widgets.indexOf(optionWidget, null);
                this.select(indexOf2, false);
            }
        }
        return;
    };
        optionWidget.onAfterReflow = (__anon_36421).bind(optionWidget);
        return optionWidget;
    }

    public function addRadioWidget(mainStr: String, subStr: String, onVal: (Void -> Void), defaultValue: Bool = true, scrollerFlow: h2d.Flow): Pkg_ui_OptionsBase_OptionWidget {
        var optionWidget: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, (scrollerFlow != null ? scrollerFlow : this.mainFlow));
        optionWidget.isInScroller = scrollerFlow != null;
        this.widgets.push(optionWidget);
        var bitmap: h2d.Bitmap = new h2d.Bitmap(Assets.ui.getTile((defaultValue ? "radioButtonOn" : "radioButtonOff"), 0, (null : libs.heaps.slib.TileFlipMode)), optionWidget);
        var pixelScale: Float = this.get_pixelScale();
        bitmap.posChanged = true;
        bitmap.scaleX = pixelScale;
        bitmap.posChanged = true;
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
        var indexOf2: Int;
        if (!this.cd.fastCheck.exists(285212672)) {
            var curWidgetId2: Int = this.curWidgetId;
            if (curWidgetId2 != this.widgets.indexOf(optionWidget, null)) {
                indexOf2 = this.widgets.indexOf(optionWidget, null);
                this.select(indexOf2, false);
            }
        }
        return;
    };
        optionWidget.onAfterReflow = (__anon_36425).bind(optionWidget);
        return optionWidget;
    }

    public function addRadioLangWidget(f: h2d.Flow, label: String, val: String, disabled: Null<Bool>, charset: String): Void {
        var ow: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, f);
        ow.isInScroller = true;
        this.widgets.push(ow);
        var bitmap: h2d.Bitmap = new h2d.Bitmap(Assets.ui.getTile((cast(disabled, Bool) ? "radioButtonOff" : "radioButtonOn"), 0, (null : libs.heaps.slib.TileFlipMode)), ow);
        var pixelScale: Float = this.get_pixelScale();
        bitmap.posChanged = true;
        bitmap.scaleX = pixelScale;
        bitmap.posChanged = true;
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
        ow.interactive.onClick = (e) -> this.onValidate();
        ow.interactive.onMove = (this_) -> {
        var indexOf2: Int;
        if (!this.cd.fastCheck.exists(285212672)) {
            var curWidgetId2: Int = this.curWidgetId;
            if (curWidgetId2 != this.widgets.indexOf(ow, null)) {
                indexOf2 = this.widgets.indexOf(ow, null);
                this.select(indexOf2, false);
            }
        }
        return;
    };
        ow.interactive.propagateEvents = true;
        ow.onAfterReflow = function() {
        var var10: Int;
        var var17: Int;
        var outerWidth: Int = ow.get_outerWidth();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var10 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var10 = hxd.Window.getInstance().get_width();
        }
        if (outerWidth < var10 >> 1) {
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var17 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var17 = hxd.Window.getInstance().get_width();
            }
            ow.interactive.width = var17 >> 1;
        }
    };
    }

    public function addGamepadWidget(f: h2d.Flow, str: String, action: Int): Void {
        var var54: Int;
        var var71: Int;
        var var26: tool.Controller.BindingProfiles;
        var cur: Null<Int>;
        var ow: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, f);
        ow.set_verticalAlign(h2d.FlowAlign.Middle);
        ow.selectionIsMiddle = true;
        ow.isInScroller = true;
        ow.set_paddingLeft(0);
        ow.set_minHeight(Std.int(this.get_pixelScale() * 18.0));
        var fName: h2d.Flow = new h2d.Flow(ow);
        fName.set_horizontalAlign(h2d.FlowAlign.Right);
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var54 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var54 = hxd.Window.getInstance().get_width();
        }
        fName.set_minWidth(fName.set_maxWidth(var54 >> 1));
        fName.set_paddingRight(Std.int(this.get_pixelScale() * 30.0));
        var text: Text = Assets.makeText(str, null, true, fName);
        var fIcon: h2d.Flow = new h2d.Flow(ow);
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var71 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var71 = hxd.Window.getInstance().get_width();
        }
        fIcon.set_minWidth(fIcon.set_maxWidth(var71 >> 1));
        fIcon.set_paddingLeft(Std.int(this.get_pixelScale() * 40.0));
        var controller4: tool.Controller = Boot.ME.controller;
        if (null == null) {
            var26 = controller4.get_bindings();
        } else {
            if (cast(null, Bool)) {
                var26 = controller4.normalBindings;
            } else {
                var26 = controller4.customBindings;
            }
        }
        var var86: Int = var26.padA[action];
        if (var86 < 0) {
            cur = null;
        } else {
            cur = var86;
        }
        var icon: ControlIcon = new ControlIcon(0.5, cast 0, fIcon);
        icon.setKey(tool.MainKey.MK_Gamepad(cur));
        ow.getGlobalX = () -> this.selection.parent.globalToLocal(icon.localToGlobal(null)).x;
        ow.getGlobalY = () -> this.selection.parent.globalToLocal(icon.localToGlobal(null)).y + icon.height * 0.5;
        ow.refreshIcon = () -> {
        var key: Array<Dynamic> = Main.ME.options.getKeyFromPadMapping(action);
        if (key != null) {
            icon.setKey(tool.MainKey.MK_Gamepad(key[0]));
        }
        return;
    };
        ow.onValidate = () -> {
        var var50: CdInst;
        var var128: CdInst;
        if (!this.cd.fastCheck.exists(285212672)) {
            var cd2: Cooldown = this.cd;
            var var31: Float = Math.ffloor(99999.0 * 1000.0) / 1000.0;
            var var11: CdInst = cd2._getCdObject(285212672);
            if (var11 == null || !(var31 < var11.frames) || !false) {
                if (var31 <= 0.0) {
                    if (var11 != null) {
                        cd2.cdList.remove(var11);
                        var11.frames = 0.0;
                        var11.cb = null;
                        cd2.fastCheck.remove(var11.k);
                    }
                } else {
                    cd2.fastCheck.set(285212672, true);
                    if (var11 != null) {
                        var11.frames = var31;
                    } else {
                        cd2.cdList.push(new CdInst(285212672, var31));
                    }
                }
                var zzCb0: (Void -> Dynamic) = null;
                if (zzCb0 != null) {
                    if (var31 <= 0.0) {
                        (zzCb0 : () -> Dynamic)();
                    } else {
                        var50 = cd2._getCdObject(285212672);
                        if (var50 == null) {
                            throw 'cannot bind onComplete(${285212672}): cooldown ${285212672} isn\'t running';
                        }
                        var50.cb = null;
                    }
                }
            }
            icon.set_visible(false);
            this.pressText.set_visible(true);
            var pressText3: Text = this.pressText;
            var globalX: Float = ow.getGlobalX();
            var pressText2: Text = this.pressText;
            var var77: Float = globalX - (Std.int(pressText2.get_textWidth() * pressText2.scaleX) >> 1);
            pressText3.posChanged = true;
            pressText3.x = var77;
            var pressText4: Text = this.pressText;
            var globalY: Float = ow.getGlobalY();
            var pressText5: Text = this.pressText;
            var var94: Float = globalY - (Std.int(pressText5.get_textHeight() * pressText5.scaleY) >> 1);
            pressText4.posChanged = true;
            pressText4.y = var94;
            var cd3: Cooldown = this.cd;
            var var104: Float = Math.ffloor(1.0 * 1000.0) / 1000.0;
            var var107: CdInst = cd3._getCdObject(293601280);
            if (var107 == null || !(var104 < var107.frames) || !false) {
                if (var104 <= 0.0) {
                    if (var107 != null) {
                        cd3.cdList.remove(var107);
                        var107.frames = 0.0;
                        var107.cb = null;
                        cd3.fastCheck.remove(var107.k);
                    }
                } else {
                    cd3.fastCheck.set(293601280, true);
                    if (var107 != null) {
                        var107.frames = var104;
                    } else {
                        cd3.cdList.push(new CdInst(293601280, var104));
                    }
                }
                var zzCb1: (Void -> Dynamic) = null;
                if (zzCb1 != null) {
                    if (var104 <= 0.0) {
                        (zzCb1 : () -> Dynamic)();
                    } else {
                        var128 = cd3._getCdObject(293601280);
                        if (var128 == null) {
                            throw 'cannot bind onComplete(${293601280}): cooldown ${293601280} isn\'t running';
                        }
                        var128.cb = null;
                    }
                }
            }
        }
        return;
    };
        ow.onUpdate = () -> {
        var controller2: tool.Controller.ControllerAccess;
        var cd2: Cooldown;
        var var73: Float;
        var var25: CdInst;
        var var92: CdInst;
        var parent2: tool.Controller;
        var var151: Int;
        var var159: Bool;
        var var163: Int;
        var var37: Bool;
        var var175: Int;
        var var39: Bool;
        var var185: Bool;
        var cd3: Cooldown;
        var var197: Float;
        var var200: CdInst;
        var var221: CdInst;
        if (this.cd.fastCheck.exists(285212672) && !this.cd.fastCheck.exists(293601280)) {
            for (k in this.get_padKeys()) {
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer) && controller2.parent.gc != null && controller2.parent.gc.isPressed(k)) {
                    icon.setKey(tool.MainKey.MK_Gamepad(k));
                    icon.set_visible(true);
                    this.pressText.set_visible(false);
                    cd2 = this.cd;
                    var73 = Math.ffloor(5.0 * 1000.0) / 1000.0;
                    var25 = cd2._getCdObject(285212672);
                    if (var25 == null || !(var73 < var25.frames) || !false) {
                        if (var73 <= 0.0) {
                            if (var25 != null) {
                                cd2.cdList.remove(var25);
                                var25.frames = 0.0;
                                var25.cb = null;
                                cd2.fastCheck.remove(var25.k);
                            }
                        } else {
                            cd2.fastCheck.set(285212672, true);
                            if (var25 != null) {
                                var25.frames = var73;
                            } else {
                                cd2.cdList.push(new CdInst(285212672, var73));
                            }
                        }
                        var zzCb2: (Void -> Dynamic) = null;
                        if (zzCb2 != null) {
                            if (var73 <= 0.0) {
                                (zzCb2 : () -> Dynamic)();
                            } else {
                                var92 = cd2._getCdObject(285212672);
                                if (var92 == null) {
                                    throw 'cannot bind onComplete(${285212672}): cooldown ${285212672} isn\'t running';
                                }
                                var92.cb = null;
                            }
                        }
                    }
                    Main.ME.options.setPadMapping(action, k);
                    Main.ME.options.apply();
                    return;
                }
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent2 = controller3.parent;
                if (!parent2.padIsPressed(parent2.get_bindings().padA[16]) && !parent2.padIsPressed(parent2.get_bindings().padB[16]) && !parent2.padIsPressed(parent2.get_bindings().padC[16])) {
                    var151 = parent2.get_bindings().primary[16];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var151 >= 0) {
                        var159 = hxd.Key.isPressed(var151);
                    } else {
                        var159 = false;
                    }
                    if (!var159) {
                        var163 = parent2.get_bindings().secondary[16];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var163 >= 0) {
                            var37 = hxd.Key.isPressed(var163);
                        } else {
                            var37 = false;
                        }
                    } else {
                        var37 = true;
                    }
                    if (!var37) {
                        var175 = parent2.get_bindings().third[16];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var175 >= 0) {
                            var39 = hxd.Key.isPressed(var175);
                        } else {
                            var39 = false;
                        }
                        var185 = var39;
                    } else {
                        var185 = true;
                    }
                } else {
                    var185 = true;
                }
            } else {
                var185 = false;
            }
            if (var185) {
                cd3 = this.cd;
                var197 = Math.ffloor(5.0 * 1000.0) / 1000.0;
                var200 = cd3._getCdObject(285212672);
                if (var200 == null || !(var197 < var200.frames) || !false) {
                    if (var197 <= 0.0) {
                        if (var200 != null) {
                            cd3.cdList.remove(var200);
                            var200.frames = 0.0;
                            var200.cb = null;
                            cd3.fastCheck.remove(var200.k);
                        }
                    } else {
                        cd3.fastCheck.set(285212672, true);
                        if (var200 != null) {
                            var200.frames = var197;
                        } else {
                            cd3.cdList.push(new CdInst(285212672, var197));
                        }
                    }
                    var zzCb3: (Void -> Dynamic) = null;
                    if (zzCb3 != null) {
                        if (var197 <= 0.0) {
                            (zzCb3 : () -> Dynamic)();
                        } else {
                            var221 = cd3._getCdObject(285212672);
                            if (var221 == null) {
                                throw 'cannot bind onComplete(${285212672}): cooldown ${285212672} isn\'t running';
                            }
                            var221.cb = null;
                        }
                    }
                }
                icon.set_visible(true);
                this.pressText.set_visible(false);
            }
            return;
        }
        return;
    };
        ow.interactive.onClick = (this_) -> {
        var indexOf2: Int = this.widgets.indexOf(ow, null);
        this.select(indexOf2, false);
        this.onValidate();
        return;
    };
        ow.interactive.onMove = (this_) -> {
        var indexOf2: Int;
        if (!this.cd.fastCheck.exists(285212672)) {
            var curWidgetId2: Int = this.curWidgetId;
            if (curWidgetId2 != this.widgets.indexOf(ow, null)) {
                indexOf2 = this.widgets.indexOf(ow, null);
                this.select(indexOf2, false);
            }
        }
        return;
    };
        ow.interactive.propagateEvents = true;
        this.widgets.push(ow);
    }

    public function addKeyboardWidget(f: h2d.Flow, cbmp: h2d.Mask, str: String, action: Int): Void {
        var var25: tool.Controller.BindingProfiles;
        var var66: Null<Int>;
        var var29: tool.Controller.BindingProfiles;
        var var76: Null<Int>;
        var var35: tool.Controller.BindingProfiles;
        var var86: Null<Int>;
        var ow: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, f);
        ow.set_verticalAlign(h2d.FlowAlign.Middle);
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
        var createSub: ((Null<Int>) -> Void) = (__lam0: Null<Int>) -> __anon_36437(__ClosureCtx_23645.Ctx(ow, wMax, subs, this), __lam0);
        var controller3: tool.Controller = Boot.ME.controller;
        if (null == null) {
            var25 = controller3.get_bindings();
        } else {
            if (cast(null, Bool)) {
                var25 = controller3.normalBindings;
            } else {
                var25 = controller3.customBindings;
            }
        }
        var var63: Int = var25.primary[action];
        if (var63 < 0) {
            var66 = null;
        } else {
            var66 = var63;
        }
        createSub(var66);
        var controller4: tool.Controller = Boot.ME.controller;
        if (null == null) {
            var29 = controller4.get_bindings();
        } else {
            if (cast(null, Bool)) {
                var29 = controller4.normalBindings;
            } else {
                var29 = controller4.customBindings;
            }
        }
        var var72: Int = var29.secondary[action];
        if (var72 < 0) {
            var76 = null;
        } else {
            var76 = var72;
        }
        createSub(var76);
        var controller5: tool.Controller = Boot.ME.controller;
        if (null == null) {
            var35 = controller5.get_bindings();
        } else {
            if (cast(null, Bool)) {
                var35 = controller5.normalBindings;
            } else {
                var35 = controller5.customBindings;
            }
        }
        var var82: Int = var35.third[action];
        if (var82 < 0) {
            var86 = null;
        } else {
            var86 = var82;
        }
        createSub(var86);
        ow.getGlobalX = () -> this.selection.parent.globalToLocal(subs[this.curSubKeyboard].f.localToGlobal(null)).x + (subs[this.curSubKeyboard].f.get_outerWidth() >> 1);
        ow.getGlobalY = () -> this.selection.parent.globalToLocal(subs[this.curSubKeyboard].f.localToGlobal(null)).y + (subs[this.curSubKeyboard].f.get_outerHeight() >> 1);
        ow.refreshIcon = () -> {
        var k: tool.MainKey;
        var keys: Array<Dynamic> = Main.ME.options.getKeysFromKeyMapping(action);
        if (keys != null) {
            var keysLength: Int = keys.length;
            for (i in 0...keysLength) {
                if (keys[i] != null) {
                    k = tool.MainKey.MK_Keyboard(keys[i]);
                    subs[i].icon.setKey(k);
                }
            }
        }
        return;
    };
        ow.onValidate = () -> {
        var var52: CdInst;
        var var134: CdInst;
        if (!this.cd.fastCheck.exists(285212672)) {
            var cd2: Cooldown = this.cd;
            var var33: Float = Math.ffloor(99999.0 * 1000.0) / 1000.0;
            var var11: CdInst = cd2._getCdObject(285212672);
            if (var11 == null || !(var33 < var11.frames) || !false) {
                if (var33 <= 0.0) {
                    if (var11 != null) {
                        cd2.cdList.remove(var11);
                        var11.frames = 0.0;
                        var11.cb = null;
                        cd2.fastCheck.remove(var11.k);
                    }
                } else {
                    cd2.fastCheck.set(285212672, true);
                    if (var11 != null) {
                        var11.frames = var33;
                    } else {
                        cd2.cdList.push(new CdInst(285212672, var33));
                    }
                }
                var zzCb4: (Void -> Dynamic) = null;
                if (zzCb4 != null) {
                    if (var33 <= 0.0) {
                        (zzCb4 : () -> Dynamic)();
                    } else {
                        var52 = cd2._getCdObject(285212672);
                        if (var52 == null) {
                            throw 'cannot bind onComplete(${285212672}): cooldown ${285212672} isn\'t running';
                        }
                        var52.cb = null;
                    }
                }
            }
            subs[this.curSubKeyboard].icon.alpha = 0.0;
            this.pressText.set_visible(true);
            var pressText3: Text = this.pressText;
            var globalX: Float = ow.getGlobalX();
            var pressText2: Text = this.pressText;
            var var83: Float = globalX - (Std.int(pressText2.get_textWidth() * pressText2.scaleX) >> 1);
            pressText3.posChanged = true;
            pressText3.x = var83;
            var pressText4: Text = this.pressText;
            var globalY: Float = ow.getGlobalY();
            var pressText5: Text = this.pressText;
            var var100: Float = globalY - (Std.int(pressText5.get_textHeight() * pressText5.scaleY) >> 1);
            pressText4.posChanged = true;
            pressText4.y = var100;
            var cd3: Cooldown = this.cd;
            var var110: Float = Math.ffloor(1.0 * 1000.0) / 1000.0;
            var var113: CdInst = cd3._getCdObject(293601280);
            if (var113 == null || !(var110 < var113.frames) || !false) {
                if (var110 <= 0.0) {
                    if (var113 != null) {
                        cd3.cdList.remove(var113);
                        var113.frames = 0.0;
                        var113.cb = null;
                        cd3.fastCheck.remove(var113.k);
                    }
                } else {
                    cd3.fastCheck.set(293601280, true);
                    if (var113 != null) {
                        var113.frames = var110;
                    } else {
                        cd3.cdList.push(new CdInst(293601280, var110));
                    }
                }
                var zzCb5: (Void -> Dynamic) = null;
                if (zzCb5 != null) {
                    if (var110 <= 0.0) {
                        (zzCb5 : () -> Dynamic)();
                    } else {
                        var134 = cd3._getCdObject(293601280);
                        if (var134 == null) {
                            throw 'cannot bind onComplete(${293601280}): cooldown ${293601280} isn\'t running';
                        }
                        var134.cb = null;
                    }
                }
            }
        }
        return;
    };
        ow.onUpdate = () -> {
        var var7: tool.Controller.ControllerAccess;
        var var69: tool.Controller;
        var var92: Int;
        var var100: Bool;
        var var104: Int;
        var var21: Bool;
        var var116: Int;
        var var23: Bool;
        var var126: Bool;
        var var146: Bool;
        var var150: OptionsBase;
        var var154: Int;
        var var8: tool.Controller.ControllerAccess;
        var var173: tool.Controller;
        var var201: Int;
        var var211: Bool;
        var var215: Int;
        var var224: Bool;
        var var228: Int;
        var controller5: Bool;
        var var238: Bool;
        var var258: Bool;
        var var270: OptionsBase;
        var var274: Int;
        var kCode: Null<Int>;
        var k: tool.MainKey;
        var cd2: Cooldown;
        var var320: Float;
        var var52: CdInst;
        var var341: CdInst;
        var controller2: tool.Controller.ControllerAccess;
        var parent2: tool.Controller;
        var var398: Int;
        var var408: Bool;
        var var412: Int;
        var var422: Bool;
        var var426: Int;
        var var436: Bool;
        var var437: Bool;
        var cd3: Cooldown;
        var var449: Float;
        var var452: CdInst;
        var var473: CdInst;
        if (this.cd.fastCheck.exists(285212672)) {
            if (this.cd.fastCheck.exists(293601280)) {
                var7 = this.controller;
                if (!var7.manualLock && !var7.parent.isLocked && (var7.parent.exclusiveId == null || var7.parent.exclusiveId == var7.id) && !(Sys.time() < var7.parent.suspendTimer)) {
                    var69 = var7.parent;
                    if (!var69.padIsPressed(var69.get_bindings().padA[11]) && !var69.padIsPressed(var69.get_bindings().padB[11]) && !var69.padIsPressed(var69.get_bindings().padC[11])) {
                        var92 = var69.get_bindings().primary[11];
                        if (var69.mode & tool.Controller.ENABLE_KEY != 0 && var92 >= 0) {
                            var100 = hxd.Key.isPressed(var92);
                        } else {
                            var100 = false;
                        }
                        if (!var100) {
                            var104 = var69.get_bindings().secondary[11];
                            if (var69.mode & tool.Controller.ENABLE_KEY != 0 && var104 >= 0) {
                                var21 = hxd.Key.isPressed(var104);
                            } else {
                                var21 = false;
                            }
                        } else {
                            var21 = true;
                        }
                        if (!var21) {
                            var116 = var69.get_bindings().third[11];
                            if (var69.mode & tool.Controller.ENABLE_KEY != 0 && var116 >= 0) {
                                var23 = hxd.Key.isPressed(var116);
                            } else {
                                var23 = false;
                            }
                            var126 = var23;
                        } else {
                            var126 = true;
                        }
                    } else {
                        var126 = true;
                    }
                    var146 = var126 || var69.padIsPressed(var69.defaultInputsForDir(11)[0]) || var69.padIsPressed(var69.defaultInputsForDir(11)[1]);
                } else {
                    var146 = false;
                }
                if (var146) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                    var150 = this;
                    var150.curSubKeyboard--;
                    var154 = this.curSubKeyboard;
                    if (var154 < 0) {
                        this.curSubKeyboard = 2;
                    }
                    this.updateSelectionPos(false, null);
                }
                var8 = this.controller;
                if (!var8.manualLock && !var8.parent.isLocked && (var8.parent.exclusiveId == null || var8.parent.exclusiveId == var8.id) && !(Sys.time() < var8.parent.suspendTimer)) {
                    var173 = var8.parent;
                    if (!var173.padIsPressed(var173.get_bindings().padA[13]) && !var173.padIsPressed(var173.get_bindings().padB[13]) && !var173.padIsPressed(var173.get_bindings().padC[13])) {
                        var201 = var173.get_bindings().primary[13];
                        if (var173.mode & tool.Controller.ENABLE_KEY != 0 && var201 >= 0) {
                            var211 = hxd.Key.isPressed(var201);
                        } else {
                            var211 = false;
                        }
                        if (!var211) {
                            var215 = var173.get_bindings().secondary[13];
                            if (var173.mode & tool.Controller.ENABLE_KEY != 0 && var215 >= 0) {
                                var224 = hxd.Key.isPressed(var215);
                            } else {
                                var224 = false;
                            }
                        } else {
                            var224 = true;
                        }
                        if (!var224) {
                            var228 = var173.get_bindings().third[13];
                            if (var173.mode & tool.Controller.ENABLE_KEY != 0 && var228 >= 0) {
                                controller5 = hxd.Key.isPressed(var228);
                            } else {
                                controller5 = false;
                            }
                            var238 = controller5;
                        } else {
                            var238 = true;
                        }
                    } else {
                        var238 = true;
                    }
                    var258 = var238 || var173.padIsPressed(var173.defaultInputsForDir(13)[0]) || var173.padIsPressed(var173.defaultInputsForDir(13)[1]);
                } else {
                    var258 = false;
                }
                if (var258) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                    var270 = this;
                    var270.curSubKeyboard++;
                    var274 = this.curSubKeyboard;
                    if (var274 > 2) {
                        this.curSubKeyboard = 0;
                    }
                    this.updateSelectionPos(false, null);
                }
            } else {
                for (kCode1 in OptionsBase.KEYS) {
                    if (hxd.Key.isPressed(kCode1)) {
                        if (kCode1 != 27) {
                            kCode = kCode1;
                            if (kCode == 8 || kCode == 46) {
                                kCode = null;
                            }
                            k = tool.MainKey.MK_Keyboard(kCode);
                            subs[this.curSubKeyboard].icon.setKey(k);
                            Main.ME.options.setKeyMapping(action, this.curSubKeyboard, kCode);
                            Main.ME.options.apply();
                        }
                        subs[this.curSubKeyboard].icon.alpha = 1.0;
                        this.pressText.set_visible(false);
                        cd2 = this.cd;
                        var320 = Math.ffloor(5.0 * 1000.0) / 1000.0;
                        var52 = cd2._getCdObject(285212672);
                        if (var52 == null || !(var320 < var52.frames) || !false) {
                            if (var320 <= 0.0) {
                                if (var52 != null) {
                                    cd2.cdList.remove(var52);
                                    var52.frames = 0.0;
                                    var52.cb = null;
                                    cd2.fastCheck.remove(var52.k);
                                }
                            } else {
                                cd2.fastCheck.set(285212672, true);
                                if (var52 != null) {
                                    var52.frames = var320;
                                } else {
                                    cd2.cdList.push(new CdInst(285212672, var320));
                                }
                            }
                            var zzCb6: (Void -> Dynamic) = null;
                            if (zzCb6 != null) {
                                if (var320 <= 0.0) {
                                    (zzCb6 : () -> Dynamic)();
                                } else {
                                    var341 = cd2._getCdObject(285212672);
                                    if (var341 == null) {
                                        throw 'cannot bind onComplete(${285212672}): cooldown ${285212672} isn\'t running';
                                    }
                                    var341.cb = null;
                                }
                            }
                        }
                        break;
                    }
                }
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    parent2 = controller2.parent;
                    if (!parent2.padIsPressed(parent2.get_bindings().padA[16]) && !parent2.padIsPressed(parent2.get_bindings().padB[16]) && !parent2.padIsPressed(parent2.get_bindings().padC[16])) {
                        var398 = parent2.get_bindings().primary[16];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var398 >= 0) {
                            var408 = hxd.Key.isPressed(var398);
                        } else {
                            var408 = false;
                        }
                        if (!var408) {
                            var412 = parent2.get_bindings().secondary[16];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var412 >= 0) {
                                var422 = hxd.Key.isPressed(var412);
                            } else {
                                var422 = false;
                            }
                        } else {
                            var422 = true;
                        }
                        if (!var422) {
                            var426 = parent2.get_bindings().third[16];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var426 >= 0) {
                                var436 = hxd.Key.isPressed(var426);
                            } else {
                                var436 = false;
                            }
                            var437 = var436;
                        } else {
                            var437 = true;
                        }
                    } else {
                        var437 = true;
                    }
                } else {
                    var437 = false;
                }
                if (var437) {
                    cd3 = this.cd;
                    var449 = Math.ffloor(5.0 * 1000.0) / 1000.0;
                    var452 = cd3._getCdObject(285212672);
                    if (var452 == null || !(var449 < var452.frames) || !false) {
                        if (var449 <= 0.0) {
                            if (var452 != null) {
                                cd3.cdList.remove(var452);
                                var452.frames = 0.0;
                                var452.cb = null;
                                cd3.fastCheck.remove(var452.k);
                            }
                        } else {
                            cd3.fastCheck.set(285212672, true);
                            if (var452 != null) {
                                var452.frames = var449;
                            } else {
                                cd3.cdList.push(new CdInst(285212672, var449));
                            }
                        }
                        var zzCb7: (Void -> Dynamic) = null;
                        if (zzCb7 != null) {
                            if (var449 <= 0.0) {
                                (zzCb7 : () -> Dynamic)();
                            } else {
                                var473 = cd3._getCdObject(285212672);
                                if (var473 == null) {
                                    throw 'cannot bind onComplete(${285212672}): cooldown ${285212672} isn\'t running';
                                }
                                var473.cb = null;
                            }
                        }
                    }
                    subs[this.curSubKeyboard].icon.alpha = 1.0;
                    this.pressText.set_visible(false);
                }
            }
        } else {
            var7 = this.controller;
            if (!var7.manualLock && !var7.parent.isLocked && (var7.parent.exclusiveId == null || var7.parent.exclusiveId == var7.id) && !(Sys.time() < var7.parent.suspendTimer)) {
                var69 = var7.parent;
                if (!var69.padIsPressed(var69.get_bindings().padA[11]) && !var69.padIsPressed(var69.get_bindings().padB[11]) && !var69.padIsPressed(var69.get_bindings().padC[11])) {
                    var92 = var69.get_bindings().primary[11];
                    if (var69.mode & tool.Controller.ENABLE_KEY != 0 && var92 >= 0) {
                        var100 = hxd.Key.isPressed(var92);
                    } else {
                        var100 = false;
                    }
                    if (!var100) {
                        var104 = var69.get_bindings().secondary[11];
                        if (var69.mode & tool.Controller.ENABLE_KEY != 0 && var104 >= 0) {
                            var21 = hxd.Key.isPressed(var104);
                        } else {
                            var21 = false;
                        }
                    } else {
                        var21 = true;
                    }
                    if (!var21) {
                        var116 = var69.get_bindings().third[11];
                        if (var69.mode & tool.Controller.ENABLE_KEY != 0 && var116 >= 0) {
                            var23 = hxd.Key.isPressed(var116);
                        } else {
                            var23 = false;
                        }
                        var126 = var23;
                    } else {
                        var126 = true;
                    }
                } else {
                    var126 = true;
                }
                var146 = var126 || var69.padIsPressed(var69.defaultInputsForDir(11)[0]) || var69.padIsPressed(var69.defaultInputsForDir(11)[1]);
            } else {
                var146 = false;
            }
            if (var146) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                var150 = this;
                var150.curSubKeyboard--;
                var154 = this.curSubKeyboard;
                if (var154 < 0) {
                    this.curSubKeyboard = 2;
                }
                this.updateSelectionPos(false, null);
            }
            var8 = this.controller;
            if (!var8.manualLock && !var8.parent.isLocked && (var8.parent.exclusiveId == null || var8.parent.exclusiveId == var8.id) && !(Sys.time() < var8.parent.suspendTimer)) {
                var173 = var8.parent;
                if (!var173.padIsPressed(var173.get_bindings().padA[13]) && !var173.padIsPressed(var173.get_bindings().padB[13]) && !var173.padIsPressed(var173.get_bindings().padC[13])) {
                    var201 = var173.get_bindings().primary[13];
                    if (var173.mode & tool.Controller.ENABLE_KEY != 0 && var201 >= 0) {
                        var211 = hxd.Key.isPressed(var201);
                    } else {
                        var211 = false;
                    }
                    if (!var211) {
                        var215 = var173.get_bindings().secondary[13];
                        if (var173.mode & tool.Controller.ENABLE_KEY != 0 && var215 >= 0) {
                            var224 = hxd.Key.isPressed(var215);
                        } else {
                            var224 = false;
                        }
                    } else {
                        var224 = true;
                    }
                    if (!var224) {
                        var228 = var173.get_bindings().third[13];
                        if (var173.mode & tool.Controller.ENABLE_KEY != 0 && var228 >= 0) {
                            controller5 = hxd.Key.isPressed(var228);
                        } else {
                            controller5 = false;
                        }
                        var238 = controller5;
                    } else {
                        var238 = true;
                    }
                } else {
                    var238 = true;
                }
                var258 = var238 || var173.padIsPressed(var173.defaultInputsForDir(13)[0]) || var173.padIsPressed(var173.defaultInputsForDir(13)[1]);
            } else {
                var258 = false;
            }
            if (var258) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                var270 = this;
                var270.curSubKeyboard++;
                var274 = this.curSubKeyboard;
                if (var274 > 2) {
                    this.curSubKeyboard = 0;
                }
                this.updateSelectionPos(false, null);
            }
        }
        return;
    };
        this.widgets.push(ow);
    }

    public function addSliderWidget(str: String, onUpdate: ((Float) -> Void), defaultValue: Float, step: Float = 0.025, parentFlow: h2d.Flow, showPercent: Bool = false, showRawValue: Bool = false, minValue: Float = 0.0, maxValue: Float = 1.0, button: String = "sliderButton", paddingLeft: Int = 0): Pkg_ui_OptionsBase_OptionWidget {
        var var28: h2d.Object<Dynamic>;
        var var22: Int = 8;
        var v: Array<Float> = [defaultValue];
        var d: Float = 0.0;
        var buttonOff: String = "" + button + "Off";
        var buttonOn: String = "" + button + "On";
        if (parentFlow == null) {
            var28 = this.mainFlow;
        } else {
            var28 = parentFlow;
        }
        var optionWidget: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, var28);
        optionWidget.isSlider = true;
        optionWidget.isInScroller = parentFlow != null;
        var22 = optionWidget.paddingLeft;
        var22 += paddingLeft;
        var22 = optionWidget.set_paddingLeft(var22);
        var22 = this.widgets.push(optionWidget);
        var subFlow: h2d.Flow = new h2d.Flow(optionWidget);
        subFlow.set_isVertical(true);
        var22 = Std.int(this.get_pixelScale() * 10.0);
        var22 = subFlow.set_verticalSpacing(var22);
        var text: Text = Assets.makeText(str, null, true, subFlow);
        var txtStr: String = text.text;
        var22 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var22 > 0) {
            var22 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var22 = hxd.Window.getInstance().get_width();
        }
        var var86: Float = var22;
        var var90: Float = 10.0 * this.get_pixelScale();
        var22 = 0;
        var var91: Null<Int> = var22;
        var22 = 0;
        var var44: Null<Int> = var22;
        var22 = 2372199;
        var var45: Null<Int> = var22;
        var box: UIBox = UIBox.drawBoxMain(var86 * 0.5, var90, var91, var44, var45, null);
        subFlow.addChild(box);
        var var46: Null<Float> = 0.5;
        var var47: Null<Float> = 0.5;
        if (var47 == null) {
            var47 = 0.0;
        }
        if (var46 == null) {
            var46 = 0.0;
        }
        var assetsUi: SpriteLib = Assets.ui;
        var22 = 0;
        new hl.Ref(var22);
        var slider: HSprite = new HSprite(assetsUi, buttonOff, var22, null);
        if (subFlow != null) {
            subFlow.addChild(slider);
        }
        var sliderPivot: SpritePivot = slider.pivot;
        sliderPivot.centerFactorX = cast(var46, Float);
        sliderPivot.centerFactorY = cast(var47, Float);
        sliderPivot.usingFactor = true;
        sliderPivot.isUndefined = false;
        var zzSmooth6: Null<Bool> = null;
        if (zzSmooth6 != null) {
            slider.smooth = zzSmooth6;
        }
        var pixelScale: Float = this.get_pixelScale();
        slider.posChanged = true;
        slider.scaleX = pixelScale;
        slider.posChanged = true;
        slider.scaleY = pixelScale;
        subFlow.getProperties(slider).set_isAbsolute(true);
        optionWidget.reflow();
        var updatePos: (Void -> Void) = () -> {
        var var31: Float;
        var var1: Array<Float> = v;
        var var3: Float = v[0];
        if (var3 < minValue) {
            var31 = minValue;
        } else {
            var var35: Float = v[0];
            if (maxValue < var35) {
                var31 = maxValue;
            } else {
                var31 = v[0];
            }
        }
        var1[0] = var31;
        var var59: Int = Math.round(v[0] / step);
        var var61: Float = step;
        var var62: Float = var59 * var61;
        var var63: Array<Float> = v;
        var63[0] = var62;
        var var72: Float = v[0];
        if (var72 < minValue) {
            var var76: Array<Float> = v;
            var76[0] = minValue;
        }
        var pixelScale: Float = box.x + (box.wid + Std.int(box.padH * box.get_pixelScale()) * 2) * ((v[0] - minValue) / (maxValue - minValue));
        slider.posChanged = true;
        slider.x = pixelScale;
        if (showPercent) {
            var pct: Float = v[0] * 100.0;
            text.set_text(txtStr + " " + pct + "%");
        } else {
            if (showRawValue) {
                text.set_text(txtStr + " " + v[0]);
            }
        }
        onUpdate(v[0]);
        Main.ME.options.applyVolumes();
        return;
    };
        optionWidget.onUpdate = () -> {
        var var93: Int;
        var var101: Bool;
        var pixelScale: Int;
        var var19: Bool;
        var var117: Int;
        var var21: Bool;
        var var127: Bool;
        var var147: Bool;
        var var194: CdInst;
        var var245: CdInst;
        var var302: Int;
        var var312: Bool;
        var var316: Int;
        var var325: Bool;
        var var329: Int;
        var var37: Bool;
        var var339: Bool;
        var var359: Bool;
        var var417: CdInst;
        var var469: CdInst;
        var var526: Int;
        var var536: Bool;
        var var540: Int;
        var var549: Bool;
        var var553: Int;
        var var40: Bool;
        var var563: Bool;
        var var583: Bool;
        var parent5: tool.Controller;
        var var626: Int;
        var var636: Bool;
        var var640: Int;
        var var649: Bool;
        var var653: Int;
        var var42: Bool;
        var var663: Bool;
        var var683: Bool;
        var var686: Bool;
        var var711: String;
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var758: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var57: LibGroup;
        var var766: HSprite;
        var var767: FrameData;
        var lastPage2: Int;
        var frameData2: FrameData;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsDown(parent2.get_bindings().padA[11]) && !parent2.padIsDown(parent2.get_bindings().padB[11]) && !parent2.padIsDown(parent2.get_bindings().padC[11])) {
                var93 = parent2.get_bindings().primary[11];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var93 >= 0) {
                    var101 = hxd.Key.isDown(var93);
                } else {
                    var101 = false;
                }
                if (!var101) {
                    pixelScale = parent2.get_bindings().secondary[11];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && pixelScale >= 0) {
                        var19 = hxd.Key.isDown(pixelScale);
                    } else {
                        var19 = false;
                    }
                } else {
                    var19 = true;
                }
                if (!var19) {
                    var117 = parent2.get_bindings().third[11];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var117 >= 0) {
                        var21 = hxd.Key.isDown(var117);
                    } else {
                        var21 = false;
                    }
                    var127 = var21;
                } else {
                    var127 = true;
                }
            } else {
                var127 = true;
            }
            var147 = var127 || parent2.padIsDown(parent2.defaultInputsForDir(11)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(11)[1]);
        } else {
            var147 = false;
        }
        if (var147 && !this.cd.fastCheck.exists(297795584)) {
            var var24: Array<Float> = v;
            var var157: Float = var24[0];
            var var158: Float = step;
            var24[0] = var157 + -var158;
            updatePos();
            var cd3: Cooldown = this.cd;
            var cd2: Cooldown = this.cd;
            var var175: Float = Math.ffloor((this.cd.fastCheck.exists(301989888) ? 0.06 : 0.2) * cd2.baseFps * 1000.0) / 1000.0;
            var var29: CdInst = cd3._getCdObject(297795584);
            if (var29 == null || !(var175 < var29.frames) || !false) {
                if (var175 <= 0.0) {
                    if (var29 != null) {
                        cd3.cdList.remove(var29);
                        var29.frames = 0.0;
                        var29.cb = null;
                        cd3.fastCheck.remove(var29.k);
                    }
                } else {
                    cd3.fastCheck.set(297795584, true);
                    if (var29 != null) {
                        var29.frames = var175;
                    } else {
                        cd3.cdList.push(new CdInst(297795584, var175));
                    }
                }
                var zzCb8: (Void -> Dynamic) = null;
                if (zzCb8 != null) {
                    if (var175 <= 0.0) {
                        (zzCb8 : () -> Dynamic)();
                    } else {
                        var194 = cd3._getCdObject(297795584);
                        if (var194 == null) {
                            throw 'cannot bind onComplete(${297795584}): cooldown ${297795584} isn\'t running';
                        }
                        var194.cb = null;
                    }
                }
            }
            var cd4: Cooldown = this.cd;
            var var221: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var var224: CdInst = cd4._getCdObject(301989888);
            if (var224 == null || !(var221 < var224.frames) || !false) {
                if (var221 <= 0.0) {
                    if (var224 != null) {
                        cd4.cdList.remove(var224);
                        var224.frames = 0.0;
                        var224.cb = null;
                        cd4.fastCheck.remove(var224.k);
                    }
                } else {
                    cd4.fastCheck.set(301989888, true);
                    if (var224 != null) {
                        var224.frames = var221;
                    } else {
                        cd4.cdList.push(new CdInst(301989888, var221));
                    }
                }
                var zzCb9: (Void -> Dynamic) = null;
                if (zzCb9 != null) {
                    if (var221 <= 0.0) {
                        (zzCb9 : () -> Dynamic)();
                    } else {
                        var245 = cd4._getCdObject(301989888);
                        if (var245 == null) {
                            throw 'cannot bind onComplete(${301989888}): cooldown ${301989888} isn\'t running';
                        }
                        var245.cb = null;
                    }
                }
            }
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
            var parent3: tool.Controller = controller3.parent;
            if (!parent3.padIsDown(parent3.get_bindings().padA[13]) && !parent3.padIsDown(parent3.get_bindings().padB[13]) && !parent3.padIsDown(parent3.get_bindings().padC[13])) {
                var302 = parent3.get_bindings().primary[13];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var302 >= 0) {
                    var312 = hxd.Key.isDown(var302);
                } else {
                    var312 = false;
                }
                if (!var312) {
                    var316 = parent3.get_bindings().secondary[13];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var316 >= 0) {
                        var325 = hxd.Key.isDown(var316);
                    } else {
                        var325 = false;
                    }
                } else {
                    var325 = true;
                }
                if (!var325) {
                    var329 = parent3.get_bindings().third[13];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var329 >= 0) {
                        var37 = hxd.Key.isDown(var329);
                    } else {
                        var37 = false;
                    }
                    var339 = var37;
                } else {
                    var339 = true;
                }
            } else {
                var339 = true;
            }
            var359 = var339 || parent3.padIsDown(parent3.defaultInputsForDir(13)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(13)[1]);
        } else {
            var359 = false;
        }
        if (var359 && !this.cd.fastCheck.exists(297795584)) {
            var var366: Array<Float> = v;
            var366[0] = var366[0] + step;
            updatePos();
            var cd5: Cooldown = this.cd;
            var cd6: Cooldown = this.cd;
            var var393: Float = Math.ffloor((this.cd.fastCheck.exists(301989888) ? 0.06 : 0.2) * cd6.baseFps * 1000.0) / 1000.0;
            var var396: CdInst = cd5._getCdObject(297795584);
            if (var396 == null || !(var393 < var396.frames) || !false) {
                if (var393 <= 0.0) {
                    if (var396 != null) {
                        cd5.cdList.remove(var396);
                        var396.frames = 0.0;
                        var396.cb = null;
                        cd5.fastCheck.remove(var396.k);
                    }
                } else {
                    cd5.fastCheck.set(297795584, true);
                    if (var396 != null) {
                        var396.frames = var393;
                    } else {
                        cd5.cdList.push(new CdInst(297795584, var393));
                    }
                }
                var zzCb10: (Void -> Dynamic) = null;
                if (zzCb10 != null) {
                    if (var393 <= 0.0) {
                        (zzCb10 : () -> Dynamic)();
                    } else {
                        var417 = cd5._getCdObject(297795584);
                        if (var417 == null) {
                            throw 'cannot bind onComplete(${297795584}): cooldown ${297795584} isn\'t running';
                        }
                        var417.cb = null;
                    }
                }
            }
            var cd7: Cooldown = this.cd;
            var var445: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var var448: CdInst = cd7._getCdObject(301989888);
            if (var448 == null || !(var445 < var448.frames) || !false) {
                if (var445 <= 0.0) {
                    if (var448 != null) {
                        cd7.cdList.remove(var448);
                        var448.frames = 0.0;
                        var448.cb = null;
                        cd7.fastCheck.remove(var448.k);
                    }
                } else {
                    cd7.fastCheck.set(301989888, true);
                    if (var448 != null) {
                        var448.frames = var445;
                    } else {
                        cd7.cdList.push(new CdInst(301989888, var445));
                    }
                }
                var zzCb11: (Void -> Dynamic) = null;
                if (zzCb11 != null) {
                    if (var445 <= 0.0) {
                        (zzCb11 : () -> Dynamic)();
                    } else {
                        var469 = cd7._getCdObject(301989888);
                        if (var469 == null) {
                            throw 'cannot bind onComplete(${301989888}): cooldown ${301989888} isn\'t running';
                        }
                        var469.cb = null;
                    }
                }
            }
        }
        var controller4: tool.Controller.ControllerAccess = this.controller;
        if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
            var parent4: tool.Controller = controller4.parent;
            if (!parent4.padIsDown(parent4.get_bindings().padA[13]) && !parent4.padIsDown(parent4.get_bindings().padB[13]) && !parent4.padIsDown(parent4.get_bindings().padC[13])) {
                var526 = parent4.get_bindings().primary[13];
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var526 >= 0) {
                    var536 = hxd.Key.isDown(var526);
                } else {
                    var536 = false;
                }
                if (!var536) {
                    var540 = parent4.get_bindings().secondary[13];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var540 >= 0) {
                        var549 = hxd.Key.isDown(var540);
                    } else {
                        var549 = false;
                    }
                } else {
                    var549 = true;
                }
                if (!var549) {
                    var553 = parent4.get_bindings().third[13];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var553 >= 0) {
                        var40 = hxd.Key.isDown(var553);
                    } else {
                        var40 = false;
                    }
                    var563 = var40;
                } else {
                    var563 = true;
                }
            } else {
                var563 = true;
            }
            var583 = var563 || parent4.padIsDown(parent4.defaultInputsForDir(13)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(13)[1]);
        } else {
            var583 = false;
        }
        if (!var583) {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                parent5 = controller5.parent;
                if (!parent5.padIsDown(parent5.get_bindings().padA[11]) && !parent5.padIsDown(parent5.get_bindings().padB[11]) && !parent5.padIsDown(parent5.get_bindings().padC[11])) {
                    var626 = parent5.get_bindings().primary[11];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var626 >= 0) {
                        var636 = hxd.Key.isDown(var626);
                    } else {
                        var636 = false;
                    }
                    if (!var636) {
                        var640 = parent5.get_bindings().secondary[11];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var640 >= 0) {
                            var649 = hxd.Key.isDown(var640);
                        } else {
                            var649 = false;
                        }
                    } else {
                        var649 = true;
                    }
                    if (!var649) {
                        var653 = parent5.get_bindings().third[11];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var653 >= 0) {
                            var42 = hxd.Key.isDown(var653);
                        } else {
                            var42 = false;
                        }
                        var663 = var42;
                    } else {
                        var663 = true;
                    }
                } else {
                    var663 = true;
                }
                var683 = var663 || parent5.padIsDown(parent5.defaultInputsForDir(11)[0]) || parent5.padIsDown(parent5.defaultInputsForDir(11)[1]);
            } else {
                var683 = false;
            }
            var686 = !var683;
        } else {
            var686 = false;
        }
        if (var686) {
            var cd8: Cooldown = this.cd;
            for (var694 in cd8.cdList) {
                if (var694.k == 301989888) {
                    cd8.cdList.remove(var694);
                    var694.frames = 0.0;
                    var694.cb = null;
                    cd8.fastCheck.remove(var694.k);
                    break;
                }
            }
        }
        var var46: Pkg_ui_OptionsBase_OptionWidget = this.widgets[this.curWidgetId];
        if (var46 != optionWidget) {
            var711 = buttonOff;
        } else {
            var711 = buttonOn;
        }
        var zzLib4: Dynamic = null;
        if (zzLib4 != null) {
            if (zzLib4.pages == null || zzLib4.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var711 == null) {
                slider.groupName = null;
                slider.group = null;
                slider.frameData = null;
            }
            if (slider.allocated && slider.lib != null) {
                slider.lib.removeChild(slider);
            }
            slider.lib = zzLib4;
            if (slider.allocated) {
                slider.lib.addChild(slider);
            }
            var pivot2: SpritePivot = slider.pivot;
            if (pivot2.isUndefined) {
                libDefaultCenterY = slider.lib.defaultCenterY;
                pivot3 = slider.pivot;
                pivot3.centerFactorX = slider.lib.defaultCenterX;
                pivot3.centerFactorY = libDefaultCenterY;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
            }
        }
        if (var711 != null && var711 != slider.groupName) {
            slider.groupName = var711;
        }
        if (!slider.destroyed) {
            if (slider.lib != null) {
                if (slider.groupName != null) {
                    lib3 = slider.lib;
                    groupName2 = slider.groupName;
                    if (groupName2 == null) {
                        var758 = lib3.currentGroup;
                    } else {
                        var758 = lib3.groups.get(groupName2);
                    }
                    slider.group = var758;
                    lib2 = slider.lib;
                    groupName3 = slider.groupName;
                    if (groupName3 == null) {
                        var57 = lib2.currentGroup;
                    } else {
                        var57 = lib2.groups.get(groupName3);
                    }
                    var766 = slider;
                    if (var57 == null) {
                        var767 = null;
                    } else {
                        var767 = var57.frames[0];
                    }
                    var766.frameData = var767;
                    if (slider.frameData == null) {
                        throw 'Unknown frame: ${slider.groupName}(${0})';
                    }
                    if (slider.rawTile == null) {
                        slider.rawTile = slider.lib.pages[slider.frameData.page].clone();
                    } else {
                        slider.rawTile.setTexture(slider.lib.pages[slider.frameData.page].innerTex);
                    }
                    lastPage2 = slider.lastPage;
                    frameData2 = slider.frameData;
                    if (lastPage2 != frameData2.page && slider.onPageChange != null) {
                        slider.onPageChange();
                    }
                    slider.lastPage = slider.frameData.page;
                    slider.setFrame(0);
                } else {
                    slider.setEmptyTexture();
                }
            } else {
                slider.setEmptyTexture();
            }
        } else {
            slider.setEmptyTexture();
        }
        return;
    };
        var mouseIsDown: Array<Dynamic> = [false];
        optionWidget.interactive.propagateEvents = true;
        optionWidget.interactive.onMove = (__lam0: hxd.Event) -> __anon_36447(__ClosureCtx_23660.Ctx(minValue, maxValue, paddingLeft, v, optionWidget, box, updatePos, this, mouseIsDown), __lam0);
        optionWidget.interactive.onPush = (__lam0: hxd.Event) -> __anon_36448(__ClosureCtx_23662.Ctx(minValue, maxValue, paddingLeft, v, box, updatePos, mouseIsDown), __lam0);
        optionWidget.interactive.onRelease = optionWidget.interactive.onOut = (e) -> mouseIsDown[0] = false;
        var var132: Float = box.x + (box.wid + Std.int(box.padH * box.get_pixelScale()) * 2) * ((v[0] - minValue) / (maxValue - minValue));
        var var145: Float = box.y + (box.hei + Std.int(box.padV * box.get_pixelScale()) * 2 >> 1);
        slider.posChanged = true;
        slider.x = var132;
        slider.posChanged = true;
        slider.y = var145;
        if (showPercent) {
            text.set_text(txtStr + "    " + (v[0] * 100.0) + "%");
        } else {
            if (showRawValue) {
                text.set_text(txtStr + "    " + v[0]);
            }
        }
        return optionWidget;
    }

    public function createHSVWidgetSliders(defaultValue: Int, onUpdate: ((Int) -> Void), text: Text, flow: h2d.Flow): Void {
        var var79: Float;
        var var14: Float;
        var var74: Float = (defaultValue >>> 16 & 255) / 255.0;
        var var76: Float = (defaultValue >>> 8 & 255) / 255.0;
        var var78: Float = (defaultValue & 255) / 255.0;
        if (var76 >= var74 && var78 >= var74) {
            var79 = var74;
        } else {
            if (var78 >= var76) {
                var79 = var76;
            } else {
                var79 = var78;
            }
        }
        if (var74 >= var76 && var74 >= var78) {
            var14 = var74;
        } else {
            if (var76 >= var78) {
                var14 = var76;
            } else {
                var14 = var78;
            }
        }
        var var15: Float = var14 - var79;
        var colorHSV: { var h: Float; var l: Float; var s: Float; } = { h: 0.0, s: 0.0, l: 0.0 };
        colorHSV.l = var14;
        if (var15 != 0.0) {
            colorHSV.s = var15 / var14;
            var var88: Float = ((var14 - var74) / 6.0 + var15 / 2.0) / var15;
            var var92: Float = ((var14 - var76) / 6.0 + var15 / 2.0) / var15;
            var var19: Float = ((var14 - var78) / 6.0 + var15 / 2.0) / var15;
            if (var74 == var14) {
                colorHSV.h = var19 - var92;
            } else {
                if (var76 == var14) {
                    colorHSV.h = 0.3333333333333333 + var88 - var19;
                } else {
                    if (var78 == var14) {
                        colorHSV.h = 0.6666666666666666 + var92 - var88;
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
        var hueSliderShader: Array<ColorHueSlider> = [null];
        var satSliderShader: Array<ColorSatSlider> = [null];
        var valSliderShader: Array<ColorValSlider> = [null];
        var onSliderUpdate: (Void -> Void) = () -> {
        var var33: Int;
        var var34: Int;
        var var35: Int;
        var var66: Float;
        var var67: Float;
        var var68: Float;
        var s2: Float = colorHSV.s;
        if (s2 == 0.0) {
            var var11: Int = Math.round(colorHSV.l * 255.0);
            var33 = var11;
            var34 = var11;
            var35 = var11;
        } else {
            var var39: Float = colorHSV.h * 6.0;
            var var40: Int = Math.floor(var39);
            var var45: Float = colorHSV.l * (1.0 - colorHSV.s);
            var var52: Float = colorHSV.l * (1.0 - colorHSV.s * (var39 - var40));
            var var62: Float = colorHSV.l * (1.0 - colorHSV.s * (1.0 - (var39 - var40)));
            if (var40 != 0 && var40 != 6) {
                switch (var40) {
                    case 1:
                        var66 = var52;
                        var67 = colorHSV.l;
                        var68 = var45;
                    case 2:
                        var66 = var45;
                        var67 = colorHSV.l;
                        var68 = var62;
                    case 3:
                        var66 = var45;
                        var67 = var52;
                        var68 = colorHSV.l;
                    case 4:
                        var66 = var62;
                        var67 = var45;
                        var68 = colorHSV.l;
                    default:
                        var66 = colorHSV.l;
                        var67 = var45;
                        var68 = var52;
                }
            } else {
                var66 = colorHSV.l;
                var67 = var62;
                var68 = var45;
            }
            var35 = Math.round(var66 * 255.0);
            var34 = Math.round(var67 * 255.0);
            var33 = Math.round(var68 * 255.0);
        }
        onUpdate(var35 << 16 | var34 << 8 | var33);
        var var23: ColorHueSlider = hueSliderShader[0];
        if (var23 != null) {
            hueSliderShader[0].updateColor(colorHSV);
        }
        var var26: ColorSatSlider = satSliderShader[0];
        if (var26 != null) {
            satSliderShader[0].updateColor(colorHSV);
        }
        var var27: ColorValSlider = valSliderShader[0];
        if (var27 != null) {
            valSliderShader[0].updateColor(colorHSV);
        }
        text.refresh();
        return;
    };
        var SLIDERS_OFFSET_X: Int = Std.int(this.get_pixelScale() * 40.0);
        var hueSlider: Pkg_ui_OptionsBase_OptionWidget = this.addSliderWidget(GetText.inlineL113(Lang.t, "U29_COLOR_HUE", null), (__lam0: Float) -> __anon_36451(__ClosureCtx_23668.Ctx(colorHSV, onSliderUpdate), __lam0), colorHSV.h, step, flow, false, false, 0.0, "sliderLine", SLIDERS_OFFSET_X);
        var satSlider: Pkg_ui_OptionsBase_OptionWidget = this.addSliderWidget(GetText.inlineL113(Lang.t, "U29_COLOR_SAT", null), (__lam0: Float) -> __anon_36452(__ClosureCtx_23668.Ctx(colorHSV, onSliderUpdate), __lam0), colorHSV.s, step, flow, false, false, 0.0, "sliderLine", SLIDERS_OFFSET_X);
        var valSlider: Pkg_ui_OptionsBase_OptionWidget = this.addSliderWidget(GetText.inlineL113(Lang.t, "U29_COLOR_VAL", null), (__lam0: Float) -> __anon_36453(__ClosureCtx_23668.Ctx(colorHSV, onSliderUpdate), __lam0), colorHSV.l, step, flow, false, false, 0.0, "sliderLine", SLIDERS_OFFSET_X);
        var hSg: h2d.TileGroup.ScaleGrid = hueSlider.find((o) -> Std.downcast(o, h2d.TileGroup.ScaleGrid));
        if (hSg != null) {
            var colorHueSlider: ColorHueSlider = new ColorHueSlider(colorHSV, hSg.width, step);
            hueSliderShader[0] = colorHueSlider;
            (cast hSg.addShader(hueSliderShader[0]) : ColorHueSlider);
        }
        var sSg: h2d.TileGroup.ScaleGrid = satSlider.find((o) -> Std.downcast(o, h2d.TileGroup.ScaleGrid));
        if (sSg != null) {
            var colorSatSlider: ColorSatSlider = new ColorSatSlider(colorHSV, sSg.width, step);
            satSliderShader[0] = colorSatSlider;
            (cast sSg.addShader(satSliderShader[0]) : ColorSatSlider);
        }
        var vSg: h2d.TileGroup.ScaleGrid = valSlider.find((o) -> Std.downcast(o, h2d.TileGroup.ScaleGrid));
        if (vSg != null) {
            var colorValSlider: ColorValSlider = new ColorValSlider(colorHSV, vSg.width, step);
            valSliderShader[0] = colorValSlider;
            (cast vSg.addShader(valSliderShader[0]) : ColorValSlider);
        }
    }

    public function addHSVColorWidget(str: String, subStr: String, onVal: (Void -> Bool), enabled: Bool, onUpdate: ((Int) -> Void), defaultValue: Int, parentFlow: h2d.Flow): Pkg_ui_OptionsBase_OptionWidget {
        var flow: h2d.Flow;
        var enabled1: Array<Dynamic> = [enabled];
        if (parentFlow == null) {
            flow = this.mainFlow;
        } else {
            flow = parentFlow;
        }
        var ow: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, flow);
        ow.isInScroller = parentFlow != null;
        this.widgets.push(ow);
        var bmp: HSprite = new HSprite(Assets.ui, (enabled1[0] ? "checkOn" : "checkOff"), 0, null);
        if (ow != null) {
            ow.addChild(bmp);
        }
        var bmpPivot: SpritePivot = bmp.pivot;
        bmpPivot.centerFactorX = 0.0;
        bmpPivot.centerFactorY = 0.0;
        bmpPivot.usingFactor = true;
        bmpPivot.isUndefined = false;
        var zzSmooth7: Null<Bool> = null;
        if (zzSmooth7 != null) {
            bmp.smooth = zzSmooth7;
        }
        var pixelScale: Float = this.get_pixelScale();
        bmp.posChanged = true;
        bmp.scaleX = pixelScale;
        bmp.posChanged = true;
        bmp.scaleY = pixelScale;
        var subFlow: h2d.Flow = new h2d.Flow(ow);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var text: Text = Assets.makeText(str, null, true, subFlow);
        if (subStr != null) {
            Assets.makeText(subStr, Text.COLORS.get("ST"), true, subFlow);
        }
        if (enabled1[0]) {
            this.createHSVWidgetSliders(defaultValue, onUpdate, text, flow);
        }
        ow.reflow();
        ow.onValidate = () -> {
        var var1: Bool = onVal();
        var var4: Array<Dynamic> = enabled1;
        var4[0] = var1;
        Main.ME.options.apply();
        this.onResize();
        return;
    };
        ow.interactive.propagateEvents = true;
        ow.interactive.onClick = (e) -> this.onValidate();
        ow.interactive.onMove = (this_) -> {
        var indexOf2: Int;
        if (!this.cd.fastCheck.exists(285212672)) {
            var curWidgetId2: Int = this.curWidgetId;
            if (curWidgetId2 != this.widgets.indexOf(ow, null)) {
                indexOf2 = this.widgets.indexOf(ow, null);
                this.select(indexOf2, false);
            }
        }
        return;
    };
        return ow;
    }

    public function addListWidget(mainStr: String, subStr: String, onUpdate: ((Int) -> Void), curEntry: Int, entryCount: Int, texts: Array<String>, offsetX: Int = 0, parentFlow: h2d.Flow): Pkg_ui_OptionsBase_OptionWidget {
        var var17: h2d.Object<Dynamic>;
        var i: Array<Int> = [curEntry];
        if (parentFlow == null) {
            var17 = this.mainFlow;
        } else {
            var17 = parentFlow;
        }
        var optionWidget: Pkg_ui_OptionsBase_OptionWidget = new Pkg_ui_OptionsBase_OptionWidget(this, var17);
        optionWidget.isList = true;
        optionWidget.set_verticalAlign(h2d.FlowAlign.Middle);
        optionWidget.isInScroller = parentFlow != null;
        optionWidget.selectionIsMiddle = true;
        var flowName: h2d.Flow = new h2d.Flow(optionWidget);
        flowName.set_isVertical(true);
        flowName.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var mt: Text = Assets.makeText(mainStr, null, true, flowName);
        var v04: Null<Float> = (cast Data.gui.byId.get("op_listCenter") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "op_listCenter";
        }
        var v05: Null<Float> = (cast Data.gui.byId.get("op_listArrowSpacing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + "op_listArrowSpacing";
        }
        var v06: Null<Float> = (cast Data.gui.byId.get("op_listArrowTextSpacing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + "op_listArrowTextSpacing";
        }
        mt.maxWidthWanted = Std.int(this.get_pixelScale() * (cast(v04, Float) - cast(v05, Float) - cast(v06, Float)));
        mt.onResize();
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), true, flowName);
            var v08: Null<Float> = (cast Data.gui.byId.get("op_listCenter") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v08 == null) {
                throw "Castle - GUI : there is no float value for " + "op_listCenter";
            }
            var v09: Null<Float> = (cast Data.gui.byId.get("op_listArrowSpacing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v09 == null) {
                throw "Castle - GUI : there is no float value for " + "op_listArrowSpacing";
            }
            var v010: Null<Float> = (cast Data.gui.byId.get("op_listArrowTextSpacing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v010 == null) {
                throw "Castle - GUI : there is no float value for " + "op_listArrowTextSpacing";
            }
            st.maxWidthWanted = Std.int(this.get_pixelScale() * (cast(v08, Float) - cast(v09, Float) - cast(v010, Float)));
            st.onResize();
        }
        var flowState: h2d.Flow = new h2d.Flow(optionWidget);
        var var148: Null<Float> = 1.0;
        var var150: Null<Float> = 0.5;
        if (var150 == null) {
            var150 = 0.0;
        }
        if (var148 == null) {
            var148 = 0.0;
        }
        var arrowL: HSprite = new HSprite(Assets.ui, "listArrowLOff", 0, null);
        if (flowState != null) {
            flowState.addChild(arrowL);
        }
        var arrowLPivot: SpritePivot = arrowL.pivot;
        arrowLPivot.centerFactorX = cast(var148, Float);
        arrowLPivot.centerFactorY = cast(var150, Float);
        arrowLPivot.usingFactor = true;
        arrowLPivot.isUndefined = false;
        var zzSmooth8: Null<Bool> = null;
        if (zzSmooth8 != null) {
            arrowL.smooth = zzSmooth8;
        }
        var pixelScale: Float = this.get_pixelScale();
        arrowL.posChanged = true;
        arrowL.scaleX = pixelScale;
        arrowL.posChanged = true;
        arrowL.scaleY = pixelScale;
        var stateText: Text = Assets.makeText(texts[i[0]], null, true, flowState);
        var v011: Null<Float> = (cast Data.gui.byId.get("op_listArrowSpacing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v011 == null) {
            throw "Castle - GUI : there is no float value for " + "op_listArrowSpacing";
        }
        var v07: Null<Float> = (cast Data.gui.byId.get("op_listArrowTextSpacing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v07 == null) {
            throw "Castle - GUI : there is no float value for " + "op_listArrowTextSpacing";
        }
        stateText.maxWidthWanted = Std.int(this.get_pixelScale() * (cast(v011, Float) * 2.0 - cast(v07, Float) * 2.0));
        stateText.onResize();
        var var202: Null<Float> = 0.0;
        var var204: Null<Float> = 0.5;
        if (var204 == null) {
            var204 = 0.0;
        }
        if (var202 == null) {
            var202 = 0.0;
        }
        var arrowR: HSprite = new HSprite(Assets.ui, "listArrowROff", 0, null);
        if (flowState != null) {
            flowState.addChild(arrowR);
        }
        var arrowRPivot: SpritePivot = arrowR.pivot;
        arrowRPivot.centerFactorX = cast(var202, Float);
        arrowRPivot.centerFactorY = cast(var204, Float);
        arrowRPivot.usingFactor = true;
        arrowRPivot.isUndefined = false;
        var zzSmooth9: Null<Bool> = null;
        if (zzSmooth9 != null) {
            arrowR.smooth = zzSmooth9;
        }
        var pixelScale2: Float = this.get_pixelScale();
        arrowR.posChanged = true;
        arrowR.scaleX = pixelScale2;
        arrowR.posChanged = true;
        arrowR.scaleY = pixelScale2;
        if (offsetX != 0) {
            var var226: Int = Std.int(this.get_pixelScale() * offsetX);
            optionWidget.getProperties(flowName).paddingLeft = var226;
        }
        var center: (Void -> Void) = () -> {
        optionWidget.reflow();
        var v02: Null<Float> = (cast Data.gui.byId.get("op_listArrowSpacing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "op_listArrowSpacing";
        }
        var distBetweenTextCenterAndArrows: Int = Std.int(this.get_pixelScale() * cast(v02, Float));
        var var32: Float = flowState.getProperties(stateText).calculatedWidth / 2.0;
        var horizontalSpacing: Int = Std.int(distBetweenTextCenterAndArrows - var32);
        flowState.set_horizontalSpacing(horizontalSpacing);
        var v03: Null<Float> = (cast Data.gui.byId.get("op_listCenter") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "op_listCenter";
        }
        var distToTextCenter: Int = Std.int(this.get_pixelScale() * cast(v03, Float));
        var innerWidth: Int = flowName.get_innerWidth();
        var var51: Float = flowState.get_innerWidth() / 2.0;
        var padding: Int = Std.int(distToTextCenter - innerWidth - var51);
        flowState.set_paddingLeft(padding);
        optionWidget.reflow();
        return;
    };
        center();
        var updateEntry: (Void -> Void) = () -> {
        stateText.set_text(texts[i[0]]);
        onUpdate(i[0]);
        center();
        Main.ME.options.apply();
        return;
    };
        var nextEntry: ((Bool) -> Void) = (__lam0: Bool) -> __anon_36462(__ClosureCtx_23679.Ctx(entryCount, i, this, updateEntry), __lam0);
        optionWidget.onUpdate = () -> {
        var var78: Int;
        var var86: Bool;
        var var90: Int;
        var var19: Bool;
        var var102: Int;
        var var21: Bool;
        var var112: Bool;
        var var132: Bool;
        var var176: Int;
        var var186: Bool;
        var var190: Int;
        var var199: Bool;
        var var203: Int;
        var var24: Bool;
        var arrowRPivot: Bool;
        var var233: Bool;
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var288: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var v07: LibGroup;
        var var296: HSprite;
        var var297: FrameData;
        var lastPage2: Int;
        var frameData2: FrameData;
        var libDefaultCenterY2: Float;
        var pivot5: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var414: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var422: LibGroup;
        var var425: HSprite;
        var var426: FrameData;
        var lastPage3: Int;
        var frameData3: FrameData;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsDown(parent2.get_bindings().padA[11]) && !parent2.padIsDown(parent2.get_bindings().padB[11]) && !parent2.padIsDown(parent2.get_bindings().padC[11])) {
                var78 = parent2.get_bindings().primary[11];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var78 >= 0) {
                    var86 = hxd.Key.isDown(var78);
                } else {
                    var86 = false;
                }
                if (!var86) {
                    var90 = parent2.get_bindings().secondary[11];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var90 >= 0) {
                        var19 = hxd.Key.isDown(var90);
                    } else {
                        var19 = false;
                    }
                } else {
                    var19 = true;
                }
                if (!var19) {
                    var102 = parent2.get_bindings().third[11];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var102 >= 0) {
                        var21 = hxd.Key.isDown(var102);
                    } else {
                        var21 = false;
                    }
                    var112 = var21;
                } else {
                    var112 = true;
                }
            } else {
                var112 = true;
            }
            var132 = var112 || parent2.padIsDown(parent2.defaultInputsForDir(11)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(11)[1]);
        } else {
            var132 = false;
        }
        if (var132) {
            nextEntry(true);
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
            var parent3: tool.Controller = controller3.parent;
            if (!parent3.padIsDown(parent3.get_bindings().padA[13]) && !parent3.padIsDown(parent3.get_bindings().padB[13]) && !parent3.padIsDown(parent3.get_bindings().padC[13])) {
                var176 = parent3.get_bindings().primary[13];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var176 >= 0) {
                    var186 = hxd.Key.isDown(var176);
                } else {
                    var186 = false;
                }
                if (!var186) {
                    var190 = parent3.get_bindings().secondary[13];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var190 >= 0) {
                        var199 = hxd.Key.isDown(var190);
                    } else {
                        var199 = false;
                    }
                } else {
                    var199 = true;
                }
                if (!var199) {
                    var203 = parent3.get_bindings().third[13];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var203 >= 0) {
                        var24 = hxd.Key.isDown(var203);
                    } else {
                        var24 = false;
                    }
                    arrowRPivot = var24;
                } else {
                    arrowRPivot = true;
                }
            } else {
                arrowRPivot = true;
            }
            var233 = arrowRPivot || parent3.padIsDown(parent3.defaultInputsForDir(13)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(13)[1]);
        } else {
            var233 = false;
        }
        if (var233) {
            nextEntry(false);
        }
        var var241: String = (this.widgets[this.curWidgetId] != optionWidget ? "listArrowLOff" : "listArrowLOn");
        var zzLib5: Dynamic = null;
        if (zzLib5 != null) {
            if (zzLib5.pages == null || zzLib5.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var241 == null) {
                arrowL.groupName = null;
                arrowL.group = null;
                arrowL.frameData = null;
            }
            if (arrowL.allocated && arrowL.lib != null) {
                arrowL.lib.removeChild(arrowL);
            }
            arrowL.lib = zzLib5;
            if (arrowL.allocated) {
                arrowL.lib.addChild(arrowL);
            }
            var pivot2: SpritePivot = arrowL.pivot;
            if (pivot2.isUndefined) {
                libDefaultCenterY = arrowL.lib.defaultCenterY;
                pivot3 = arrowL.pivot;
                pivot3.centerFactorX = arrowL.lib.defaultCenterX;
                pivot3.centerFactorY = libDefaultCenterY;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
            }
        }
        if (var241 != null && var241 != arrowL.groupName) {
            arrowL.groupName = var241;
        }
        if (!arrowL.destroyed) {
            if (arrowL.lib != null) {
                if (arrowL.groupName != null) {
                    lib3 = arrowL.lib;
                    groupName2 = arrowL.groupName;
                    if (groupName2 == null) {
                        var288 = lib3.currentGroup;
                    } else {
                        var288 = lib3.groups.get(groupName2);
                    }
                    arrowL.group = var288;
                    lib2 = arrowL.lib;
                    groupName3 = arrowL.groupName;
                    if (groupName3 == null) {
                        v07 = lib2.currentGroup;
                    } else {
                        v07 = lib2.groups.get(groupName3);
                    }
                    var296 = arrowL;
                    if (v07 == null) {
                        var297 = null;
                    } else {
                        var297 = v07.frames[0];
                    }
                    var296.frameData = var297;
                    if (arrowL.frameData == null) {
                        throw 'Unknown frame: ${arrowL.groupName}(${0})';
                    }
                    if (arrowL.rawTile == null) {
                        arrowL.rawTile = arrowL.lib.pages[arrowL.frameData.page].clone();
                    } else {
                        arrowL.rawTile.setTexture(arrowL.lib.pages[arrowL.frameData.page].innerTex);
                    }
                    lastPage2 = arrowL.lastPage;
                    frameData2 = arrowL.frameData;
                    if (lastPage2 != frameData2.page && arrowL.onPageChange != null) {
                        arrowL.onPageChange();
                    }
                    arrowL.lastPage = arrowL.frameData.page;
                    arrowL.setFrame(0);
                } else {
                    arrowL.setEmptyTexture();
                }
            } else {
                arrowL.setEmptyTexture();
            }
        } else {
            arrowL.setEmptyTexture();
        }
        var var360: String = (this.widgets[this.curWidgetId] != optionWidget ? "listArrowROff" : "listArrowROn");
        var zzLib6: Dynamic = null;
        if (zzLib6 != null) {
            if (zzLib6.pages == null || zzLib6.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var360 == null) {
                arrowR.groupName = null;
                arrowR.group = null;
                arrowR.frameData = null;
            }
            if (arrowR.allocated && arrowR.lib != null) {
                arrowR.lib.removeChild(arrowR);
            }
            arrowR.lib = zzLib6;
            if (arrowR.allocated) {
                arrowR.lib.addChild(arrowR);
            }
            var pivot4: SpritePivot = arrowR.pivot;
            if (pivot4.isUndefined) {
                libDefaultCenterY2 = arrowR.lib.defaultCenterY;
                pivot5 = arrowR.pivot;
                pivot5.centerFactorX = arrowR.lib.defaultCenterX;
                pivot5.centerFactorY = libDefaultCenterY2;
                pivot5.usingFactor = true;
                pivot5.isUndefined = false;
            }
        }
        if (var360 != null && var360 != arrowR.groupName) {
            arrowR.groupName = var360;
        }
        if (!arrowR.destroyed) {
            if (arrowR.lib != null) {
                if (arrowR.groupName != null) {
                    lib4 = arrowR.lib;
                    groupName4 = arrowR.groupName;
                    if (groupName4 == null) {
                        var414 = lib4.currentGroup;
                    } else {
                        var414 = lib4.groups.get(groupName4);
                    }
                    arrowR.group = var414;
                    lib5 = arrowR.lib;
                    groupName5 = arrowR.groupName;
                    if (groupName5 == null) {
                        var422 = lib5.currentGroup;
                    } else {
                        var422 = lib5.groups.get(groupName5);
                    }
                    var425 = arrowR;
                    if (var422 == null) {
                        var426 = null;
                    } else {
                        var426 = var422.frames[0];
                    }
                    var425.frameData = var426;
                    if (arrowR.frameData == null) {
                        throw 'Unknown frame: ${arrowR.groupName}(${0})';
                    }
                    if (arrowR.rawTile == null) {
                        arrowR.rawTile = arrowR.lib.pages[arrowR.frameData.page].clone();
                    } else {
                        arrowR.rawTile.setTexture(arrowR.lib.pages[arrowR.frameData.page].innerTex);
                    }
                    lastPage3 = arrowR.lastPage;
                    frameData3 = arrowR.frameData;
                    if (lastPage3 != frameData3.page && arrowR.onPageChange != null) {
                        arrowR.onPageChange();
                    }
                    arrowR.lastPage = arrowR.frameData.page;
                    arrowR.setFrame(0);
                } else {
                    arrowR.setEmptyTexture();
                }
            } else {
                arrowR.setEmptyTexture();
            }
        } else {
            arrowR.setEmptyTexture();
        }
        return;
    };
        optionWidget.interactive.propagateEvents = true;
        optionWidget.interactive.onPush = (__lam0: hxd.Event) -> __anon_36464(__ClosureCtx_23683.Ctx(flowName, flowState, this, updateEntry, nextEntry), __lam0);
        optionWidget.interactive.onMove = (this_) -> {
        var indexOf2: Int;
        if (!this.cd.fastCheck.exists(285212672)) {
            var curWidgetId2: Int = this.curWidgetId;
            if (curWidgetId2 != this.widgets.indexOf(optionWidget, null)) {
                indexOf2 = this.widgets.indexOf(optionWidget, null);
                this.select(indexOf2, false);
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
        var scrollY: Float;
        var var42: (Void -> Float);
        var var21: ((Float) -> Void);
        if (this.scrollerFlow != null) {
            scrollY = this.scrollerFlow.y;
        } else {
            scrollY = 0.0;
        }
        super.onResize();
        this.bg.onResize();
        var selection2: HSprite = this.selection;
        var pixelScale: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale;
        this.setSection(this.curSection);
        if (this.scrollerFlow != null) {
            var scrollerFlow2: h2d.Flow = this.scrollerFlow;
            scrollerFlow2.posChanged = true;
            scrollerFlow2.y = scrollY;
        }
        if (this.sliderScroller != null) {
            var sliderScroller2: HSprite = this.sliderScroller;
            var boxScrollerX: Float = this.boxScroller.x;
            var boxScroller2: UIBox = this.boxScroller;
            var var40: Float = boxScrollerX + (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2 >> 1);
            sliderScroller2.posChanged = true;
            sliderScroller2.x = var40;
            var tw2: Tweenie = this.tw;
            var var19: (Void -> Dynamic) = () -> this.sliderScroller.y;
            if (var19 == null) {
                var42 = null;
            } else {
                var42 = () -> cast(var19(), Float);
            }
            var var20: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    };
            var21 = var20;
            tw2.terminate_(var42, var21, false);
            var sliderScroller3: HSprite = this.sliderScroller;
            var boxScrollerY: Float = this.boxScroller.y;
            var boxScroller3: UIBox = this.boxScroller;
            var var58: Float = boxScroller3.hei + Std.int(boxScroller3.padV * boxScroller3.get_pixelScale()) * 2;
            var var64: Float = this.scrollerFlow.y / (this.scrollerFlow.get_outerHeight() - this.cbmpScroller.height);
            sliderScroller3.posChanged = true;
            sliderScroller3.y = boxScrollerY + var58 * -var64;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.controller.dispose();
        this.controller = null;
        this.bg.removeChildren();
    }

    public override function update(): Void {
        var controller2: tool.Controller.ControllerAccess;
        var parent2: tool.Controller;
        var var83: Int;
        var var92: Bool;
        var var96: Int;
        var var22: Bool;
        var var108: Int;
        var var24: Bool;
        var var118: Bool;
        var var138: Bool;
        var var145: Bool;
        var controller4: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var186: Int;
        var var196: Bool;
        var var200: Int;
        var var210: Bool;
        var var214: Int;
        var var25: Bool;
        var var224: Bool;
        var curWidgetId2: Int;
        var cd2: Cooldown;
        var var263: Float;
        var var34: CdInst;
        var var284: CdInst;
        var cd3: Cooldown;
        var var309: Float;
        var var312: CdInst;
        var var333: CdInst;
        var controller5: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var391: Int;
        var var401: Bool;
        var var405: Int;
        var var415: Bool;
        var var419: Int;
        var var429: Bool;
        var var430: Bool;
        var var450: Bool;
        var var457: Bool;
        var controller6: tool.Controller.ControllerAccess;
        var parent5: tool.Controller;
        var var498: Int;
        var var508: Bool;
        var var512: Int;
        var var522: Bool;
        var var526: Int;
        var var38: Bool;
        var var536: Bool;
        var curWidgetId3: Int;
        var cd4: Cooldown;
        var var583: Float;
        var var586: CdInst;
        var var607: CdInst;
        var cd5: Cooldown;
        var var633: Float;
        var var636: CdInst;
        var var657: CdInst;
        var controller7: tool.Controller.ControllerAccess;
        var parent6: tool.Controller;
        var var713: Int;
        var var723: Bool;
        var var727: Int;
        var var737: Bool;
        var var741: Int;
        var var751: Bool;
        var var752: Bool;
        var var772: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var parent7: tool.Controller;
        var var813: Int;
        var var823: Bool;
        var var827: Int;
        var var837: Bool;
        var var841: Int;
        var var39: Bool;
        var var851: Bool;
        var var871: Bool;
        var var874: Bool;
        var cd6: Cooldown;
        var cdList2: Array<CdInst>;
        var k2: Int;
        var controller8: tool.Controller.ControllerAccess;
        var parent8: tool.Controller;
        var var933: Int;
        var var943: Bool;
        var var947: Int;
        var var956: Bool;
        var var960: Int;
        var var42: Bool;
        var var970: Bool;
        var controller9: tool.Controller.ControllerAccess;
        var parent9: tool.Controller;
        var var1024: Int;
        var var1034: Bool;
        var var1038: Int;
        var var1048: Bool;
        var var1052: Int;
        var var1062: Bool;
        var var1063: Bool;
        var parent10: tool.Controller;
        var var1109: Int;
        var var1119: Bool;
        var var1123: Int;
        var var1133: Bool;
        var var1137: Int;
        var var1147: Bool;
        var var1148: Bool;
        super.update();
        if (!this.cd.fastCheck.exists(285212672)) {
            var actUp: Int = (this.widgetsHorizontal ? 11 : 10);
            var actDown: Int = (this.widgetsHorizontal ? 13 : 12);
            if (this.widgets.length > 0) {
                if (this.curWidgetId < this.widgets.length - 1) {
                    controller2 = this.controller;
                    if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                        parent2 = controller2.parent;
                        if (!parent2.padIsDown(parent2.get_bindings().padA[actDown]) && !parent2.padIsDown(parent2.get_bindings().padB[actDown]) && !parent2.padIsDown(parent2.get_bindings().padC[actDown])) {
                            var83 = parent2.get_bindings().primary[actDown];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var83 >= 0) {
                                var92 = hxd.Key.isDown(var83);
                            } else {
                                var92 = false;
                            }
                            if (!var92) {
                                var96 = parent2.get_bindings().secondary[actDown];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var96 >= 0) {
                                    var22 = hxd.Key.isDown(var96);
                                } else {
                                    var22 = false;
                                }
                            } else {
                                var22 = true;
                            }
                            if (!var22) {
                                var108 = parent2.get_bindings().third[actDown];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var108 >= 0) {
                                    var24 = hxd.Key.isDown(var108);
                                } else {
                                    var24 = false;
                                }
                                var118 = var24;
                            } else {
                                var118 = true;
                            }
                        } else {
                            var118 = true;
                        }
                        var138 = var118 || parent2.padIsDown(parent2.defaultInputsForDir(actDown)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(actDown)[1]);
                    } else {
                        var138 = false;
                    }
                    var145 = var138 && !this.cd.fastCheck.exists(54525952);
                } else {
                    controller4 = this.controller;
                    if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                        parent3 = controller4.parent;
                        if (!parent3.padIsPressed(parent3.get_bindings().padA[actDown]) && !parent3.padIsPressed(parent3.get_bindings().padB[actDown]) && !parent3.padIsPressed(parent3.get_bindings().padC[actDown])) {
                            var186 = parent3.get_bindings().primary[actDown];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var186 >= 0) {
                                var196 = hxd.Key.isPressed(var186);
                            } else {
                                var196 = false;
                            }
                            if (!var196) {
                                var200 = parent3.get_bindings().secondary[actDown];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var200 >= 0) {
                                    var210 = hxd.Key.isPressed(var200);
                                } else {
                                    var210 = false;
                                }
                            } else {
                                var210 = true;
                            }
                            if (!var210) {
                                var214 = parent3.get_bindings().third[actDown];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var214 >= 0) {
                                    var25 = hxd.Key.isPressed(var214);
                                } else {
                                    var25 = false;
                                }
                                var224 = var25;
                            } else {
                                var224 = true;
                            }
                        } else {
                            var224 = true;
                        }
                        var145 = var224 || parent3.padIsPressed(parent3.defaultInputsForDir(actDown)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(actDown)[1]);
                    } else {
                        var145 = false;
                    }
                }
                if (var145) {
                    while (true) {
                        curWidgetId2 = this.curWidgetId;
                        this.select(this.curWidgetId + 1);
                        if (this.widgets[this.curWidgetId].visible) {
                            break;
                        }
                    }
                    cd2 = this.cd;
                    var263 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                    var34 = cd2._getCdObject(54525952);
                    if (var34 == null || !(var263 < var34.frames) || !false) {
                        if (var263 <= 0.0) {
                            if (var34 != null) {
                                cd2.cdList.remove(var34);
                                var34.frames = 0.0;
                                var34.cb = null;
                                cd2.fastCheck.remove(var34.k);
                            }
                        } else {
                            cd2.fastCheck.set(54525952, true);
                            if (var34 != null) {
                                var34.frames = var263;
                            } else {
                                cd2.cdList.push(new CdInst(54525952, var263));
                            }
                        }
                        var zzCb12: (Void -> Dynamic) = null;
                        if (zzCb12 != null) {
                            if (var263 <= 0.0) {
                                (zzCb12 : () -> Dynamic)();
                            } else {
                                var284 = cd2._getCdObject(54525952);
                                if (var284 == null) {
                                    throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                                }
                                var284.cb = null;
                            }
                        }
                    }
                    cd3 = this.cd;
                    var309 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                    var312 = cd3._getCdObject(218103808);
                    if (var312 == null || !(var309 < var312.frames) || !false) {
                        if (var309 <= 0.0) {
                            if (var312 != null) {
                                cd3.cdList.remove(var312);
                                var312.frames = 0.0;
                                var312.cb = null;
                                cd3.fastCheck.remove(var312.k);
                            }
                        } else {
                            cd3.fastCheck.set(218103808, true);
                            if (var312 != null) {
                                var312.frames = var309;
                            } else {
                                cd3.cdList.push(new CdInst(218103808, var309));
                            }
                        }
                        var zzCb13: (Void -> Dynamic) = null;
                        if (zzCb13 != null) {
                            if (var309 <= 0.0) {
                                (zzCb13 : () -> Dynamic)();
                            } else {
                                var333 = cd3._getCdObject(218103808);
                                if (var333 == null) {
                                    throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                                }
                                var333.cb = null;
                            }
                        }
                    }
                }
                if (this.curWidgetId > 0) {
                    controller5 = this.controller;
                    if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                        parent4 = controller5.parent;
                        if (!parent4.padIsDown(parent4.get_bindings().padA[actUp]) && !parent4.padIsDown(parent4.get_bindings().padB[actUp]) && !parent4.padIsDown(parent4.get_bindings().padC[actUp])) {
                            var391 = parent4.get_bindings().primary[actUp];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var391 >= 0) {
                                var401 = hxd.Key.isDown(var391);
                            } else {
                                var401 = false;
                            }
                            if (!var401) {
                                var405 = parent4.get_bindings().secondary[actUp];
                                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var405 >= 0) {
                                    var415 = hxd.Key.isDown(var405);
                                } else {
                                    var415 = false;
                                }
                            } else {
                                var415 = true;
                            }
                            if (!var415) {
                                var419 = parent4.get_bindings().third[actUp];
                                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var419 >= 0) {
                                    var429 = hxd.Key.isDown(var419);
                                } else {
                                    var429 = false;
                                }
                                var430 = var429;
                            } else {
                                var430 = true;
                            }
                        } else {
                            var430 = true;
                        }
                        var450 = var430 || parent4.padIsDown(parent4.defaultInputsForDir(actUp)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(actUp)[1]);
                    } else {
                        var450 = false;
                    }
                    var457 = var450 && !this.cd.fastCheck.exists(54525952);
                } else {
                    controller6 = this.controller;
                    if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                        parent5 = controller6.parent;
                        if (!parent5.padIsPressed(parent5.get_bindings().padA[actUp]) && !parent5.padIsPressed(parent5.get_bindings().padB[actUp]) && !parent5.padIsPressed(parent5.get_bindings().padC[actUp])) {
                            var498 = parent5.get_bindings().primary[actUp];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var498 >= 0) {
                                var508 = hxd.Key.isPressed(var498);
                            } else {
                                var508 = false;
                            }
                            if (!var508) {
                                var512 = parent5.get_bindings().secondary[actUp];
                                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var512 >= 0) {
                                    var522 = hxd.Key.isPressed(var512);
                                } else {
                                    var522 = false;
                                }
                            } else {
                                var522 = true;
                            }
                            if (!var522) {
                                var526 = parent5.get_bindings().third[actUp];
                                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var526 >= 0) {
                                    var38 = hxd.Key.isPressed(var526);
                                } else {
                                    var38 = false;
                                }
                                var536 = var38;
                            } else {
                                var536 = true;
                            }
                        } else {
                            var536 = true;
                        }
                        var457 = var536 || parent5.padIsPressed(parent5.defaultInputsForDir(actUp)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(actUp)[1]);
                    } else {
                        var457 = false;
                    }
                }
                if (var457) {
                    while (true) {
                        curWidgetId3 = this.curWidgetId;
                        this.select(this.curWidgetId - 1);
                        if (this.widgets[this.curWidgetId].visible) {
                            break;
                        }
                    }
                    cd4 = this.cd;
                    var583 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                    var586 = cd4._getCdObject(54525952);
                    if (var586 == null || !(var583 < var586.frames) || !false) {
                        if (var583 <= 0.0) {
                            if (var586 != null) {
                                cd4.cdList.remove(var586);
                                var586.frames = 0.0;
                                var586.cb = null;
                                cd4.fastCheck.remove(var586.k);
                            }
                        } else {
                            cd4.fastCheck.set(54525952, true);
                            if (var586 != null) {
                                var586.frames = var583;
                            } else {
                                cd4.cdList.push(new CdInst(54525952, var583));
                            }
                        }
                        var zzCb14: (Void -> Dynamic) = null;
                        if (zzCb14 != null) {
                            if (var583 <= 0.0) {
                                (zzCb14 : () -> Dynamic)();
                            } else {
                                var607 = cd4._getCdObject(54525952);
                                if (var607 == null) {
                                    throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                                }
                                var607.cb = null;
                            }
                        }
                    }
                    cd5 = this.cd;
                    var633 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                    var636 = cd5._getCdObject(218103808);
                    if (var636 == null || !(var633 < var636.frames) || !false) {
                        if (var633 <= 0.0) {
                            if (var636 != null) {
                                cd5.cdList.remove(var636);
                                var636.frames = 0.0;
                                var636.cb = null;
                                cd5.fastCheck.remove(var636.k);
                            }
                        } else {
                            cd5.fastCheck.set(218103808, true);
                            if (var636 != null) {
                                var636.frames = var633;
                            } else {
                                cd5.cdList.push(new CdInst(218103808, var633));
                            }
                        }
                        var zzCb15: (Void -> Dynamic) = null;
                        if (zzCb15 != null) {
                            if (var633 <= 0.0) {
                                (zzCb15 : () -> Dynamic)();
                            } else {
                                var657 = cd5._getCdObject(218103808);
                                if (var657 == null) {
                                    throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                                }
                                var657.cb = null;
                            }
                        }
                    }
                }
                controller7 = this.controller;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    parent6 = controller7.parent;
                    if (!parent6.padIsDown(parent6.get_bindings().padA[actDown]) && !parent6.padIsDown(parent6.get_bindings().padB[actDown]) && !parent6.padIsDown(parent6.get_bindings().padC[actDown])) {
                        var713 = parent6.get_bindings().primary[actDown];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var713 >= 0) {
                            var723 = hxd.Key.isDown(var713);
                        } else {
                            var723 = false;
                        }
                        if (!var723) {
                            var727 = parent6.get_bindings().secondary[actDown];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var727 >= 0) {
                                var737 = hxd.Key.isDown(var727);
                            } else {
                                var737 = false;
                            }
                        } else {
                            var737 = true;
                        }
                        if (!var737) {
                            var741 = parent6.get_bindings().third[actDown];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var741 >= 0) {
                                var751 = hxd.Key.isDown(var741);
                            } else {
                                var751 = false;
                            }
                            var752 = var751;
                        } else {
                            var752 = true;
                        }
                    } else {
                        var752 = true;
                    }
                    var772 = var752 || parent6.padIsDown(parent6.defaultInputsForDir(actDown)[0]) || parent6.padIsDown(parent6.defaultInputsForDir(actDown)[1]);
                } else {
                    var772 = false;
                }
                if (!var772) {
                    controller3 = this.controller;
                    if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                        parent7 = controller3.parent;
                        if (!parent7.padIsDown(parent7.get_bindings().padA[actUp]) && !parent7.padIsDown(parent7.get_bindings().padB[actUp]) && !parent7.padIsDown(parent7.get_bindings().padC[actUp])) {
                            var813 = parent7.get_bindings().primary[actUp];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var813 >= 0) {
                                var823 = hxd.Key.isDown(var813);
                            } else {
                                var823 = false;
                            }
                            if (!var823) {
                                var827 = parent7.get_bindings().secondary[actUp];
                                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var827 >= 0) {
                                    var837 = hxd.Key.isDown(var827);
                                } else {
                                    var837 = false;
                                }
                            } else {
                                var837 = true;
                            }
                            if (!var837) {
                                var841 = parent7.get_bindings().third[actUp];
                                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var841 >= 0) {
                                    var39 = hxd.Key.isDown(var841);
                                } else {
                                    var39 = false;
                                }
                                var851 = var39;
                            } else {
                                var851 = true;
                            }
                        } else {
                            var851 = true;
                        }
                        var871 = var851 || parent7.padIsDown(parent7.defaultInputsForDir(actUp)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(actUp)[1]);
                    } else {
                        var871 = false;
                    }
                    var874 = !var871;
                } else {
                    var874 = false;
                }
                if (var874) {
                    cd6 = this.cd;
                    for (var881 in cd6.cdList) {
                        if (var881.k == 218103808) {
                            cdList2 = cast cd6.cdList;
                            cd6.cdList.remove(var881);
                            var881.frames = 0.0;
                            var881.cb = null;
                            k2 = var881.k;
                            cd6.fastCheck.remove(var881.k);
                            break;
                        }
                    }
                }
                controller8 = this.controller;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    parent8 = controller8.parent;
                    if (!parent8.padIsPressed(parent8.get_bindings().padA[14]) && !parent8.padIsPressed(parent8.get_bindings().padB[14]) && !parent8.padIsPressed(parent8.get_bindings().padC[14])) {
                        var933 = parent8.get_bindings().primary[14];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var933 >= 0) {
                            var943 = hxd.Key.isPressed(var933);
                        } else {
                            var943 = false;
                        }
                        if (!var943) {
                            var947 = parent8.get_bindings().secondary[14];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var947 >= 0) {
                                var956 = hxd.Key.isPressed(var947);
                            } else {
                                var956 = false;
                            }
                        } else {
                            var956 = true;
                        }
                        if (!var956) {
                            var960 = parent8.get_bindings().third[14];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var960 >= 0) {
                                var42 = hxd.Key.isPressed(var960);
                            } else {
                                var42 = false;
                            }
                            var970 = var42;
                        } else {
                            var970 = true;
                        }
                    } else {
                        var970 = true;
                    }
                } else {
                    var970 = false;
                }
                if (var970) {
                    if (this.widgets[this.curWidgetId].onValidate != null) {
                        this.onValidate();
                    }
                }
            }
            var curSection2: OptionsSection = this.curSection;
            switch (curSection2) {
                case S_Mods(_):
                    controller9 = this.controller;
                    if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                        parent9 = controller9.parent;
                        if (!parent9.padIsPressed(parent9.get_bindings().padA[20]) && !parent9.padIsPressed(parent9.get_bindings().padB[20]) && !parent9.padIsPressed(parent9.get_bindings().padC[20])) {
                            var1024 = parent9.get_bindings().primary[20];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1024 >= 0) {
                                var1034 = hxd.Key.isPressed(var1024);
                            } else {
                                var1034 = false;
                            }
                            if (!var1034) {
                                var1038 = parent9.get_bindings().secondary[20];
                                if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1038 >= 0) {
                                    var1048 = hxd.Key.isPressed(var1038);
                                } else {
                                    var1048 = false;
                                }
                            } else {
                                var1048 = true;
                            }
                            if (!var1048) {
                                var1052 = parent9.get_bindings().third[20];
                                if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1052 >= 0) {
                                    var1062 = hxd.Key.isPressed(var1052);
                                } else {
                                    var1062 = false;
                                }
                                var1063 = var1062;
                            } else {
                                var1063 = true;
                            }
                        } else {
                            var1063 = true;
                        }
                    } else {
                        var1063 = false;
                    }
                    if (var1063) {
                        Api.openOverlay("http://steamcommunity.com/workshop/browse/?appid=588650&section=readytouseitems");
                    }
                default:
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                parent10 = controller10.parent;
                if (!parent10.padIsPressed(parent10.get_bindings().padA[16]) && !parent10.padIsPressed(parent10.get_bindings().padB[16]) && !parent10.padIsPressed(parent10.get_bindings().padC[16])) {
                    var1109 = parent10.get_bindings().primary[16];
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1109 >= 0) {
                        var1119 = hxd.Key.isPressed(var1109);
                    } else {
                        var1119 = false;
                    }
                    if (!var1119) {
                        var1123 = parent10.get_bindings().secondary[16];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1123 >= 0) {
                            var1133 = hxd.Key.isPressed(var1123);
                        } else {
                            var1133 = false;
                        }
                    } else {
                        var1133 = true;
                    }
                    if (!var1133) {
                        var1137 = parent10.get_bindings().third[16];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1137 >= 0) {
                            var1147 = hxd.Key.isPressed(var1137);
                        } else {
                            var1147 = false;
                        }
                        var1148 = var1147;
                    } else {
                        var1148 = true;
                    }
                } else {
                    var1148 = true;
                }
            } else {
                var1148 = false;
            }
            if (var1148) {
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
            var var35: Int = Type.enumIndex(this.curSection);
            switch (var35) {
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

    public static function __anon_36395(e: hxd.Event): Void {
    }

    public static function __anon_36396(e: hxd.Event): Void {
    }

    public static function __anon_36402(f: __ClosureCtx_23611): Void {
        var var2: ((Int, ?Null<Bool>) -> Void) = (switch (f) { case __ClosureCtx_23611.Ctx(__param, _): __param; });
        var var3: Int = (switch (f) { case __ClosureCtx_23611.Ctx(_, __param): __param; });
        var var4: Bool = true;
        var var5: hl.Ref<Bool> = new hl.Ref(var4);
        var2(var3, var4);
    }

    public static function __anon_36417(ow: Pkg_ui_OptionsBase_OptionWidget): Void {
        var var10: Int;
        var var17: Int;
        var outerWidth: Int = ow.get_outerWidth();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var10 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var10 = hxd.Window.getInstance().get_width();
        }
        if (outerWidth < var10 >> 1) {
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var17 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var17 = hxd.Window.getInstance().get_width();
            }
            ow.interactive.width = var17 >> 1;
        }
    }

    public static function __anon_36421(ow: Pkg_ui_OptionsBase_OptionWidget): Void {
        var var10: Int;
        var var17: Int;
        var outerWidth: Int = ow.get_outerWidth();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var10 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var10 = hxd.Window.getInstance().get_width();
        }
        if (outerWidth < var10 >> 1) {
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var17 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var17 = hxd.Window.getInstance().get_width();
            }
            ow.interactive.width = var17 >> 1;
        }
    }

    public static function __anon_36425(ow: Pkg_ui_OptionsBase_OptionWidget): Void {
        var var10: Int;
        var var17: Int;
        var outerWidth: Int = ow.get_outerWidth();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var10 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var10 = hxd.Window.getInstance().get_width();
        }
        if (outerWidth < var10 >> 1) {
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var17 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var17 = hxd.Window.getInstance().get_width();
            }
            ow.interactive.width = var17 >> 1;
        }
    }

    public static function __anon_36437(ow: __ClosureCtx_23645, wMax: Null<Int>): Void {
        var sf: h2d.Flow = new h2d.Flow((switch (ow) { case __ClosureCtx_23645.Ctx(__param, _, _, _): __param; }));
        sf.set_minWidth(sf.set_maxWidth(Std.int((switch (ow) { case __ClosureCtx_23645.Ctx(_, __param, _, _): __param; }) * 0.25)));
        sf.set_minHeight((switch (ow) { case __ClosureCtx_23645.Ctx(__param, _, _, _): __param; }).get_outerHeight());
        sf.set_horizontalAlign(h2d.FlowAlign.Middle);
        var icon: ControlIcon = new ControlIcon(cast 0, cast 0, sf);
        icon.setKey(tool.MainKey.MK_Keyboard(wMax));
        var sub: { var f: h2d.Flow; var icon: ControlIcon; } = { f: sf, icon: icon };
        (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, __param, _): __param; }).push(sub);
        sf.set_enableInteractive(true);
        sf.interactive.set_cursor(hxd.Cursor.Button);
        sf.interactive.propagateEvents = true;
        sf.interactive.onClick = (subs) -> {
        (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).curSubKeyboard = (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, __param, _): __param; }).indexOf(sub, null);
        var indexOf2: Int = (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).widgets.indexOf((switch (ow) { case __ClosureCtx_23645.Ctx(__param, _, _, _): __param; }), null);
        (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).select(indexOf2);
        (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).onValidate();
        return;
    };
        sf.interactive.onMove = (subs) -> {
        var curSubKeyboard2: Int;
        var var43: Int;
        if (!(switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).cd.fastCheck.exists(285212672)) {
            var var8: Pkg_ui_OptionsBase_OptionWidget = (switch (ow) { case __ClosureCtx_23645.Ctx(__param, _, _, _): __param; });
            var var11: Pkg_ui_OptionsBase_OptionWidget = (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).widgets[(switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).curWidgetId];
            if (var8 == var11) {
                curSubKeyboard2 = (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).curSubKeyboard;
                if (curSubKeyboard2 != (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, __param, _): __param; }).indexOf(sub, null)) {
                    (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).curSubKeyboard = (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, __param, _): __param; }).indexOf(sub, null);
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                    var43 = (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).widgets.indexOf((switch (ow) { case __ClosureCtx_23645.Ctx(__param, _, _, _): __param; }), null);
                    (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).select(var43, false);
                }
            } else {
                (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).curSubKeyboard = (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, __param, _): __param; }).indexOf(sub, null);
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                var43 = (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).widgets.indexOf((switch (ow) { case __ClosureCtx_23645.Ctx(__param, _, _, _): __param; }), null);
                (switch (ow) { case __ClosureCtx_23645.Ctx(_, _, _, __param): __param; }).select(var43, false);
            }
        }
        return;
    };
    }

    public static function __anon_36447(minValue: __ClosureCtx_23660, maxValue: hxd.Event): Void {
        var curWidgetId2: Int = (switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, _, _, _, _, _, __param, _): __param; }).curWidgetId;
        if (curWidgetId2 != (switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, _, _, _, _, _, __param, _): __param; }).widgets.indexOf((switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, _, _, __param, _, _, _, _): __param; }), null)) {
            var indexOf2: Int = (switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, _, _, _, _, _, __param, _): __param; }).widgets.indexOf((switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, _, _, __param, _, _, _, _): __param; }), null);
            (switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, _, _, _, _, _, __param, _): __param; }).select(indexOf2, false);
        }
        var var11: Bool = (switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, _, _, _, _, _, _, __param): __param; })[0];
        if (var11) {
            var lerpVal: Float = (maxValue.relX - (switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, __param, _, _, _, _, _, _): __param; })) / ((switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, _, _, _, __param, _, _, _): __param; }).wid + Std.int((switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, _, _, _, __param, _, _, _): __param; }).padH * (switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, _, _, _, __param, _, _, _): __param; }).get_pixelScale()) * 2);
            var var22: Array<Float> = (switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, _, __param, _, _, _, _, _): __param; });
            var22[0] = (switch (minValue) { case __ClosureCtx_23660.Ctx(__param, _, _, _, _, _, _, _, _): __param; }) + ((switch (minValue) { case __ClosureCtx_23660.Ctx(_, __param, _, _, _, _, _, _, _): __param; }) - (switch (minValue) { case __ClosureCtx_23660.Ctx(__param, _, _, _, _, _, _, _, _): __param; })) * lerpVal;
            (switch (minValue) { case __ClosureCtx_23660.Ctx(_, _, _, _, _, _, __param, _, _): __param; })();
        }
    }

    public static function __anon_36448(minValue: __ClosureCtx_23662, maxValue: hxd.Event): Void {
        var lerpVal: Float = (maxValue.relX - (switch (minValue) { case __ClosureCtx_23662.Ctx(_, _, __param, _, _, _, _): __param; })) / ((switch (minValue) { case __ClosureCtx_23662.Ctx(_, _, _, _, __param, _, _): __param; }).wid + Std.int((switch (minValue) { case __ClosureCtx_23662.Ctx(_, _, _, _, __param, _, _): __param; }).padH * (switch (minValue) { case __ClosureCtx_23662.Ctx(_, _, _, _, __param, _, _): __param; }).get_pixelScale()) * 2);
        var var13: Array<Float> = (switch (minValue) { case __ClosureCtx_23662.Ctx(_, _, _, __param, _, _, _): __param; });
        var13[0] = (switch (minValue) { case __ClosureCtx_23662.Ctx(__param, _, _, _, _, _, _): __param; }) + ((switch (minValue) { case __ClosureCtx_23662.Ctx(_, __param, _, _, _, _, _): __param; }) - (switch (minValue) { case __ClosureCtx_23662.Ctx(__param, _, _, _, _, _, _): __param; })) * lerpVal;
        (switch (minValue) { case __ClosureCtx_23662.Ctx(_, _, _, _, _, __param, _): __param; })();
        var var18: Array<Dynamic> = (switch (minValue) { case __ClosureCtx_23662.Ctx(_, _, _, _, _, _, __param): __param; });
        var18[0] = true;
    }

    public static function __anon_36451(colorHSV: __ClosureCtx_23668, onSliderUpdate: Float): Void {
        (switch (colorHSV) { case __ClosureCtx_23668.Ctx(__param, _): __param; }).h = onSliderUpdate;
        (switch (colorHSV) { case __ClosureCtx_23668.Ctx(_, __param): __param; })();
    }

    public static function __anon_36452(colorHSV: __ClosureCtx_23668, onSliderUpdate: Float): Void {
        (switch (colorHSV) { case __ClosureCtx_23668.Ctx(__param, _): __param; }).s = onSliderUpdate;
        (switch (colorHSV) { case __ClosureCtx_23668.Ctx(_, __param): __param; })();
    }

    public static function __anon_36453(colorHSV: __ClosureCtx_23668, onSliderUpdate: Float): Void {
        (switch (colorHSV) { case __ClosureCtx_23668.Ctx(__param, _): __param; }).l = onSliderUpdate;
        (switch (colorHSV) { case __ClosureCtx_23668.Ctx(_, __param): __param; })();
    }

    public static function __anon_36462(entryCount: __ClosureCtx_23679, i: Bool): Void {
        var var11: Bool;
        var var50: CdInst;
        var var75: Array<Int>;
        var var100: Array<Int>;
        var cd2: Cooldown = (switch (entryCount) { case __ClosureCtx_23679.Ctx(_, _, __param, _): __param; }).cd;
        var var28: Float = 0.2 * (switch (entryCount) { case __ClosureCtx_23679.Ctx(_, _, __param, _): __param; }).cd.baseFps;
        if (cd2.fastCheck.exists(289406976)) {
            var11 = true;
        } else {
            var var31: Float = Math.ffloor(var28 * 1000.0) / 1000.0;
            var var15: CdInst = cd2._getCdObject(289406976);
            if (var15 == null || !(var31 < var15.frames) || !false) {
                if (var31 <= 0.0) {
                    if (var15 != null) {
                        cd2.cdList.remove(var15);
                        var15.frames = 0.0;
                        var15.cb = null;
                        cd2.fastCheck.remove(var15.k);
                    }
                } else {
                    cd2.fastCheck.set(289406976, true);
                    if (var15 != null) {
                        var15.frames = var31;
                    } else {
                        cd2.cdList.push(new CdInst(289406976, var31));
                    }
                }
                var zzCb16: (Void -> Dynamic) = null;
                if (zzCb16 != null) {
                    if (var31 <= 0.0) {
                        (zzCb16 : () -> Dynamic)();
                    } else {
                        var50 = cd2._getCdObject(289406976);
                        if (var50 == null) {
                            throw 'cannot bind onComplete(${289406976}): cooldown ${289406976} isn\'t running';
                        }
                        var50.cb = null;
                    }
                }
            }
            var11 = false;
        }
        if (var11) {
            return;
        }
        if (i) {
            var var24: Array<Int> = (switch (entryCount) { case __ClosureCtx_23679.Ctx(_, __param, _, _): __param; });
            var24[0]--;
            var var70: Int = (switch (entryCount) { case __ClosureCtx_23679.Ctx(_, __param, _, _): __param; })[0];
            if (var70 < 0) {
                var75 = (switch (entryCount) { case __ClosureCtx_23679.Ctx(_, __param, _, _): __param; });
                var75[0] = (switch (entryCount) { case __ClosureCtx_23679.Ctx(__param, _, _, _): __param; }) - 1;
            }
        } else {
            var var84: Array<Int> = (switch (entryCount) { case __ClosureCtx_23679.Ctx(_, __param, _, _): __param; });
            var84[0]++;
            var var95: Int = (switch (entryCount) { case __ClosureCtx_23679.Ctx(_, __param, _, _): __param; })[0];
            if (var95 >= (switch (entryCount) { case __ClosureCtx_23679.Ctx(__param, _, _, _): __param; })) {
                var100 = (switch (entryCount) { case __ClosureCtx_23679.Ctx(_, __param, _, _): __param; });
                var100[0] = 0;
            }
        }
        (switch (entryCount) { case __ClosureCtx_23679.Ctx(_, _, _, __param): __param; })();
    }

    public static function __anon_36464(flowName: __ClosureCtx_23683, flowState: hxd.Event): Void {
        if ((switch (flowName) { case __ClosureCtx_23683.Ctx(_, _, __param, _, _): __param; }).cd.fastCheck.exists(285212672)) {
            return;
        }
        var mouseX: Float = flowState.relX;
        var flowStateRelX: Float = (switch (flowName) { case __ClosureCtx_23683.Ctx(_, __param, _, _, _): __param; }).x - (switch (flowName) { case __ClosureCtx_23683.Ctx(__param, _, _, _, _): __param; }).x;
        var centerX: Float = flowStateRelX + (switch (flowName) { case __ClosureCtx_23683.Ctx(_, __param, _, _, _): __param; }).calculatedWidth / 2.0;
        if (centerX < mouseX) {
            (switch (flowName) { case __ClosureCtx_23683.Ctx(_, _, _, _, __param): __param; })(false);
        } else {
            (switch (flowName) { case __ClosureCtx_23683.Ctx(_, _, _, _, __param): __param; })(true);
        }
        (switch (flowName) { case __ClosureCtx_23683.Ctx(_, _, _, __param, _): __param; })();
    }
}

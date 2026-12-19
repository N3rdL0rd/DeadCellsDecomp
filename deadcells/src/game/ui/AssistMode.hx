// This file has been completely decompiled.
package ui;

import ui.OptionsBase;
import pr.TitleScreen;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.BG;
import ui.ControlLabel;
import ui.FlowBox;
import ui.OptionsSection;
import ui.Pause;
import ui.Process;
import ui.Text;
import ui.UIBox;

class AssistMode extends OptionsBase {
    public static var ME: AssistMode;

    public var tutoBox: FlowBox;
    public var tutoText: Text;
    public var botFlow: h2d.Flow;
    public var curTutoPage: Int;
    public var maxTutoPage: Int;
    public var fromOption: Bool;

    public function new(pauseUI: Pause, fromOption: Bool = false) {
        this.fromOption = false;
        this.maxTutoPage = 1;
        this.curTutoPage = 0;
        AssistMode.ME = this;
        this.fromOption = fromOption;
        this.killOnBack = true;
        if (Main.ME.options.assistMode.enabled) {
            this.curSection = OptionsSection.AM_Main;
        } else {
            this.curSection = OptionsSection.AM_Tuto;
        }
        this.mainSection = OptionsSection.AM_Main;
        super(pauseUI);
    }

    public override function initControlLabel(): Void {
        var isOnTuto: Bool = this.curSection == OptionsSection.AM_Tuto;
        var var6: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        var6[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: () -> !isOnTuto };
        var6[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: () -> !isOnTuto };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var6));
    }

    public override function buildCurSection(): Void {
        var var2: Int = Type.enumIndex(this.curSection);
        switch (var2) {
            case 17:
                this.showMain();
            case 18:
                this.showTuto();
        }
    }

    public function showMain(): Void {
        Audio.ME.fadeModalEffect(1.0);
        this.title.set_text(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE", null));
        var localBG: h2d.Graphics = super.createScroller(0.0);
        var scrollerFlow2: h2d.Flow = this.scrollerFlow;
        var var13: Int = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var13 > 0) {
            var13 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var13 = hxd.Window.getInstance().get_width();
        }
        scrollerFlow2.set_paddingLeft(Std.int(var13 * 0.03));
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_REVEAL_MAP", null), GetText.inlineL113(Lang.t, "U29_REVEAL_MAP_DESC", null), __anon_36486, Main.ME.options.assistMode.revealMap, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_AUTO_HIT_OPTION", null), GetText.inlineL113(Lang.t, "U29_AUTO_HIT_OPTION_DESC", null), __anon_36487, Main.ME.options.assistMode.modeAuto, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_AUTO_BREAK_DOORS_OPTION", null), GetText.inlineL113(Lang.t, "U29_AUTO_BREAK_DOORS_OPTION_DESC", null), __anon_36488, Main.ME.options.assistMode.autoBreakDoors, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_PARRY", null), GetText.inlineL113(Lang.t, "U29_PARRY_DESC", null), __anon_36489, Main.ME.options.assistMode.easyParry, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_TRAP", null), GetText.inlineL113(Lang.t, "U29_TRAP_DESC", null), __anon_36490, Main.ME.options.assistMode.easyTrap, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U35_SLOWER_MOBS", null), GetText.inlineL113(Lang.t, "U35_SLOWER_MOBS_DESC", null), __anon_36491, Main.ME.options.assistMode.slowerMobs, this.scrollerFlow);
        var isLocked: Bool = false;
        if (pr.Game.ME != null) {
            isLocked = pr.Game.ME.lockAssistModeValues;
        }
        if (!isLocked) {
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_TRAP_DAMAGE", null), (v) -> Main.ME.options.assistMode.trapDamage = v, Main.ME.options.assistMode.trapDamage, 0.2, this.scrollerFlow, true, false, 0.2, cast 1, null);
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_ENEMY_HEALTH", null), (v) -> Main.ME.options.assistMode.enemyHealth = v, Main.ME.options.assistMode.enemyHealth, 0.025, this.scrollerFlow, true, false, 0.2, cast 1, null);
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_ENEMY_DAMAGE", null), (v) -> Main.ME.options.assistMode.enemyDamage = v, Main.ME.options.assistMode.enemyDamage, 0.025, this.scrollerFlow, true, false, 0.2, cast 1, null);
        }
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U34_MIMIC_SPAWN", null), GetText.inlineL113(Lang.t, "U34_MIMIC_SPAWN_DESC", null), __anon_36495, Main.ME.options.assistMode.lockMimicSpawn, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_CONTINUE_ENABLED", null), GetText.inlineL113(Lang.t, "U29_CONTINUE_ENABLED_DESC", null), __anon_36496, Main.ME.options.assistMode.continueEnabled, this.scrollerFlow).needResize = true;
        if (Main.ME.options.assistMode.continueEnabled) {
            var var268: String = GetText.inlineL113(Lang.t, "U29_CONTINUE_COUNT", null);
            var13 = Main.ME.options.assistMode.gameContinue;
            var var56: hl.NativeArray<String> = new hl.NativeArray<String>(5);
            var56[0] = Lang.t.untranslated("0");
            var56[1] = Lang.t.untranslated("1");
            var56[2] = Lang.t.untranslated("3");
            var56[3] = Lang.t.untranslated("7");
            var langT: GetText = Lang.t;
            var56[4] = GetText.inlineL113(langT, "U29_INFINITE_CONTINUE", null);
            super.addListWidget(var268, null, (v) -> Main.ME.options.assistMode.gameContinue = v, var13, 5, cast hl.types.ArrayObj.alloc(var56), 5, this.scrollerFlow);
        }
        super.addSeparator(null, this.scrollerFlow);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE_RESET", null), null, this.resetAssistMode, 5, this.scrollerFlow);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE_DEACTIVATE", null), null, this.disableAssistMode, 5, this.scrollerFlow);
    }

    public function showTuto(): Void {
        Audio.ME.fadeModalEffect(1.0);
        this.title.set_text(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE", null));
        this.tutoBox = FlowBox.createBoxBlueAssist(this.mainFlow, 12, 12, 16777215);
        this.tutoBox.set_isVertical(true);
        this.tutoBox.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.tutoBox.set_verticalAlign(h2d.FlowAlign.Middle);
        var tutoBox4: FlowBox = this.tutoBox;
        var var13: Int = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var13 > 0) {
            var13 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var13 = hxd.Window.getInstance().get_width();
        }
        tutoBox4.set_minWidth(Std.int(var13 * 0.6));
        var tutoBox2: FlowBox = this.tutoBox;
        var13 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var13 > 0) {
            var13 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var13 = hxd.Window.getInstance().get_width();
        }
        tutoBox2.set_maxWidth(Std.int(var13 * 0.6));
        var tutoBox3: FlowBox = this.tutoBox;
        var13 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        if (var13 > 0) {
            var13 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var13 = hxd.Window.getInstance().get_height();
        }
        tutoBox3.set_minHeight(Std.int(var13 * 0.5));
        this.tutoBox.padBot = cast 35;
        this.mainFlow.set_minWidth(this.mainFlow.maxWidth);
        var mainFlow2: h2d.Flow = this.mainFlow;
        var mainFlowMaxHeight: Null<Int> = this.mainFlow.maxHeight;
        var bg2: BG = this.bg;
        var var89: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v02: Null<Float> = (cast Data.gui.byId.get(var89) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + var89;
        }
        var process2: Process = bg2.process;
        var var93: Float = cast(mainFlowMaxHeight, Int);
        var var94: Float = cast(v02, Float) * 0.01;
        var13 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        if (var13 > 0) {
            var13 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var13 = hxd.Window.getInstance().get_height();
        }
        mainFlow2.set_minHeight(Std.int(var93 - var94 * var13));
        var properties: h2d.Flow.FlowProperties = this.mainFlow.getProperties(this.tutoBox);
        properties.verticalAlign = h2d.FlowAlign.Middle;
        properties.horizontalAlign = h2d.FlowAlign.Middle;
        this.tutoText = Assets.makeText(null, null, true, this.tutoBox);
        this.botFlow = new h2d.Flow(this.tutoBox);
        this.tutoBox.getProperties(this.botFlow).set_isAbsolute(true);
        this.botFlow.set_isVertical(true);
        this.botFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.botFlow.onAfterReflow = function() {
        var arg0BotFlow: h2d.Flow = this.botFlow;
        var var7: Float = this.tutoBox.get_outerWidth() - this.botFlow.get_outerWidth() >> 1;
        var tutoBoxBox: UIBox = this.tutoBox.box;
        var var27: Int = tutoBoxBox.hei + Std.int(tutoBoxBox.padV * tutoBoxBox.get_pixelScale()) * 2 - this.botFlow.get_outerHeight();
        var var31: Int = Std.int(this.get_pixelScale() * 12.0);
        arg0BotFlow.posChanged = true;
        arg0BotFlow.x = var7;
        arg0BotFlow.posChanged = true;
        arg0BotFlow.y = var27 - var31;
    };
        var botFlow2: h2d.Flow = this.botFlow;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (botFlow2 != null) {
            botFlow2.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            line.smooth = zzSmooth0;
        }
        var innerWidth: Int = this.tutoBox.get_innerWidth();
        line.posChanged = true;
        line.scaleX = innerWidth;
        var pixelScale: Float = this.get_pixelScale();
        line.posChanged = true;
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        this.botFlow.addSpacing(Std.int(this.get_pixelScale() * 8.0));
        this.setTutoPage();
        this.mainFlow.reflow();
        this.tutoBox.reflow();
    }

    public function setTutoPage(): Void {
        var curTutoPage2: Int = this.curTutoPage;
        switch (curTutoPage2) {
            case 0:
                this.tutoText.set_text(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE_ENABLE_TEXT_1", null));
                var ctrlLabel: ControlLabel = new ControlLabel([14], GetText.inlineL113(Lang.t, "Suivant", null), null, null, null, null);
                this.botFlow.addChild(ctrlLabel);
            case 1:
                this.tutoText.set_text(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE_ENABLE_TEXT_2", null));
                var ctrlLabelFlow: h2d.Flow = new h2d.Flow(this.botFlow);
                ctrlLabelFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
                ctrlLabelFlow.set_horizontalSpacing(60);
                var ctrlLabelValidate: ControlLabel = new ControlLabel([14], GetText.inlineL113(Lang.t, "U29_ASSIST_MODE_ACTIVATE", null), null, null, null, null);
                ctrlLabelFlow.addChild(ctrlLabelValidate);
                var ctrlLabelCancel: ControlLabel = new ControlLabel([16], GetText.inlineL113(Lang.t, "Retour", null), null, null, null, null);
                ctrlLabelFlow.addChild(ctrlLabelCancel);
            default:
                var tutoText2: Text = this.tutoText;
                throw "max exceeded";
        }
    }

    public function enableAssistMode(): Void {
        this.curSection = OptionsSection.AM_Main;
        Main.ME.options.assistMode.clone(Main.ME.options.savedAssistMode);
        this.onResize();
        Main.ME.options.assistMode.enabled = true;
    }

    public function resetAssistMode(): Void {
        var amd: AssistModeData = new AssistModeData(null);
        Main.ME.options.assistMode.clone(amd);
        Main.ME.options.assistMode.enabled = true;
        this.curSection = OptionsSection.AM_Main;
        this.onResize();
    }

    public function disableAssistMode(): Void {
        Main.ME.options.savedAssistMode.clone(Main.ME.options.assistMode);
        var amd: AssistModeData = new AssistModeData(null);
        Main.ME.options.assistMode.clone(amd);
        this.onQuit();
    }

    public override function onDispose(): Void {
        super.onDispose();
        AssistMode.ME = null;
    }

    public override function update(): Void {
        super.update();
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var var84: Bool;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[14]) && !parent2.padIsPressed(parent2.get_bindings().padB[14]) && !parent2.padIsPressed(parent2.get_bindings().padC[14])) {
                var var50: Int;
                var50 = parent2.get_bindings().primary[14];
                var var58: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var50 >= 0) {
                    var58 = hxd.Key.isPressed(var50);
                } else {
                    var58 = false;
                }
                var var17: Bool;
                if (!var58) {
                    var var62: Int;
                    var62 = parent2.get_bindings().secondary[14];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var62 >= 0) {
                        var17 = hxd.Key.isPressed(var62);
                    } else {
                        var17 = false;
                    }
                } else {
                    var17 = true;
                }
                if (!var17) {
                    var var74: Int;
                    var74 = parent2.get_bindings().third[14];
                    var var19: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var74 >= 0) {
                        var19 = hxd.Key.isPressed(var74);
                    } else {
                        var19 = false;
                    }
                    var84 = var19;
                } else {
                    var84 = true;
                }
            } else {
                var84 = true;
            }
        } else {
            var84 = false;
        }
        if (var84 && this.curSection == OptionsSection.AM_Tuto) {
            if (this.curTutoPage < this.maxTutoPage) {
                this.curTutoPage++;
                this.onResize();
            } else {
                this.enableAssistMode();
            }
        }
    }

    public override function onQuit(): Void {
        this.destroyed = true;
        Main.ME.options.save();
        this.applyChanges();
        Pkg_libs_Process.resizeAll();
        var titleScreen: TitleScreen = TitleScreen.ME;
        if (this.pauseUI != null) {
            if (!this.fromOption) {
                this.pauseUI.root.set_visible(true);
                this.pauseUI.onLeavingOptionsMenu();
            }
        } else {
            if (titleScreen != null) {
                if (!this.fromOption) {
                    titleScreen.onLeavingOptionsMenu();
                }
                Audio.ME.fadeModalEffect(0.0);
            }
        }
    }

    public function applyChanges(): Void {
        if (pr.Game.ME == null || pr.Game.ME.curLevel == null) {
            return;
        }
        var var9: Array<en.Mob> = pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 32068);
        for (mob in var9) {
            mob.reloadLife();
        }
        if (Main.ME.options.assistMode.continueEnabled) {
            Main.ME.writeSave();
        }
    }

    public override function onResize(): Void {
        this.initControlLabel();
        super.onResize();
    }

    public static function __anon_36486(): Bool {
        var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
        var var9: Bool = !Main.ME.options.assistMode.revealMap;
        optionsAssistMode.revealMap = var9;
        return var9;
    }

    public static function __anon_36487(): Bool {
        var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
        var var9: Bool = !Main.ME.options.assistMode.modeAuto;
        optionsAssistMode.modeAuto = var9;
        return var9;
    }

    public static function __anon_36488(): Bool {
        var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
        var var9: Bool = !Main.ME.options.assistMode.autoBreakDoors;
        optionsAssistMode.autoBreakDoors = var9;
        return var9;
    }

    public static function __anon_36489(): Bool {
        var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
        var var9: Bool = !Main.ME.options.assistMode.easyParry;
        optionsAssistMode.easyParry = var9;
        return var9;
    }

    public static function __anon_36490(): Bool {
        var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
        var var9: Bool = !Main.ME.options.assistMode.easyTrap;
        optionsAssistMode.easyTrap = var9;
        return var9;
    }

    public static function __anon_36491(): Bool {
        var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
        var var9: Bool = !Main.ME.options.assistMode.slowerMobs;
        optionsAssistMode.slowerMobs = var9;
        return var9;
    }

    public static function __anon_36495(): Bool {
        var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
        var var9: Bool = !Main.ME.options.assistMode.lockMimicSpawn;
        optionsAssistMode.lockMimicSpawn = var9;
        return var9;
    }

    public static function __anon_36496(): Bool {
        var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
        var var9: Bool = !Main.ME.options.assistMode.continueEnabled;
        optionsAssistMode.continueEnabled = var9;
        return var9;
    }
}

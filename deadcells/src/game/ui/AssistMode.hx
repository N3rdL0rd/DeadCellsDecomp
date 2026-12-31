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
        var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        nativeArray[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: () -> !isOnTuto };
        nativeArray[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: () -> !isOnTuto };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
    }

    public override function buildCurSection(): Void {
        var enumIndex: Int = Type.enumIndex(this.curSection);
        switch (enumIndex) {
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
        var scrollerFlow: h2d.Flow = this.scrollerFlow;
        var customStageWidth: Int = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        var rpPad = customStageWidth * 0.03;
        scrollerFlow.set_paddingLeft(Std.int(rpPad));
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_REVEAL_MAP", null), GetText.inlineL113(Lang.t, "U29_REVEAL_MAP_DESC", null), function(): Bool {
            var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
            var revealMap: Bool = !Main.ME.options.assistMode.revealMap;
            optionsAssistMode.revealMap = revealMap;
            return revealMap;
        }, Main.ME.options.assistMode.revealMap, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_AUTO_HIT_OPTION", null), GetText.inlineL113(Lang.t, "U29_AUTO_HIT_OPTION_DESC", null), function(): Bool {
            var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
            var revealMap: Bool = !Main.ME.options.assistMode.modeAuto;
            optionsAssistMode.modeAuto = revealMap;
            return revealMap;
        }, Main.ME.options.assistMode.modeAuto, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_AUTO_BREAK_DOORS_OPTION", null), GetText.inlineL113(Lang.t, "U29_AUTO_BREAK_DOORS_OPTION_DESC", null), function(): Bool {
            var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
            var revealMap: Bool = !Main.ME.options.assistMode.autoBreakDoors;
            optionsAssistMode.autoBreakDoors = revealMap;
            return revealMap;
        }, Main.ME.options.assistMode.autoBreakDoors, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_PARRY", null), GetText.inlineL113(Lang.t, "U29_PARRY_DESC", null), function(): Bool {
            var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
            var revealMap: Bool = !Main.ME.options.assistMode.easyParry;
            optionsAssistMode.easyParry = revealMap;
            return revealMap;
        }, Main.ME.options.assistMode.easyParry, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_TRAP", null), GetText.inlineL113(Lang.t, "U29_TRAP_DESC", null), function(): Bool {
            var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
            var revealMap: Bool = !Main.ME.options.assistMode.easyTrap;
            optionsAssistMode.easyTrap = revealMap;
            return revealMap;
        }, Main.ME.options.assistMode.easyTrap, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U35_SLOWER_MOBS", null), GetText.inlineL113(Lang.t, "U35_SLOWER_MOBS_DESC", null), function(): Bool {
            var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
            var revealMap: Bool = !Main.ME.options.assistMode.slowerMobs;
            optionsAssistMode.slowerMobs = revealMap;
            return revealMap;
        }, Main.ME.options.assistMode.slowerMobs, this.scrollerFlow);
        var isLocked: Bool = false;
        if (pr.Game.ME != null) {
            isLocked = pr.Game.ME.lockAssistModeValues;
        }
        if (!isLocked) {
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_TRAP_DAMAGE", null), function(v: Float): Void { Main.ME.options.assistMode.trapDamage = v; }, Main.ME.options.assistMode.trapDamage, 0.2, this.scrollerFlow, true, 0.2, cast 1, null);
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_ENEMY_HEALTH", null), function(v: Float): Void { Main.ME.options.assistMode.enemyHealth = v; }, Main.ME.options.assistMode.enemyHealth, this.scrollerFlow, true, 0.2, cast 1, null);
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_ENEMY_DAMAGE", null), function(v: Float): Void { Main.ME.options.assistMode.enemyDamage = v; }, Main.ME.options.assistMode.enemyDamage, this.scrollerFlow, true, 0.2, cast 1, null);
        }
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U34_MIMIC_SPAWN", null), GetText.inlineL113(Lang.t, "U34_MIMIC_SPAWN_DESC", null), function(): Bool {
            var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
            var revealMap: Bool = !Main.ME.options.assistMode.lockMimicSpawn;
            optionsAssistMode.lockMimicSpawn = revealMap;
            return revealMap;
        }, Main.ME.options.assistMode.lockMimicSpawn, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_CONTINUE_ENABLED", null), GetText.inlineL113(Lang.t, "U29_CONTINUE_ENABLED_DESC", null), function(): Bool {
            var optionsAssistMode: AssistModeData = Main.ME.options.assistMode;
            var revealMap: Bool = !Main.ME.options.assistMode.continueEnabled;
            optionsAssistMode.continueEnabled = revealMap;
            return revealMap;
        }, Main.ME.options.assistMode.continueEnabled, this.scrollerFlow).needResize = true;
        if (Main.ME.options.assistMode.continueEnabled) {
            var inlineL113: String = GetText.inlineL113(Lang.t, "U29_CONTINUE_COUNT", null);
            super.addListWidget(inlineL113, null, function(v: Int): Void { Main.ME.options.assistMode.gameContinue = v; }, Main.ME.options.assistMode.gameContinue, 5, [
                Lang.t.untranslated("0"),
                Lang.t.untranslated("1"),
                Lang.t.untranslated("3"),
                Lang.t.untranslated("7"),
                GetText.inlineL113(Lang.t, "U29_INFINITE_CONTINUE", null)
            ], 5, this.scrollerFlow);
        }
        super.addSeparator(null, this.scrollerFlow);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE_RESET", null), null, this.resetAssistMode, 5, this.scrollerFlow);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE_DEACTIVATE", null), null, this.disableAssistMode, 5, this.scrollerFlow);
    }

    public function showTuto(): Void {
        inline function setPos(o: h2d.Flow, x: Float, y: Float): Void {
            o.x = x;
            o.y = y;
        }
        inline function setScaleX(o: HSprite, v: Float): Void {
            o.scaleX = v;
        }
        inline function setScaleY(o: HSprite, v: Float): Void {
            o.scaleY = v;
        }
        Audio.ME.fadeModalEffect(1.0);
        this.title.set_text(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE", null));
        this.tutoBox = FlowBox.createBoxBlueAssist(this.mainFlow, 12, 12, 16777215);
        this.tutoBox.set_isVertical(true);
        this.tutoBox.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.tutoBox.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.tutoBox.set_minWidth(Std.int((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.6));
        this.tutoBox.set_maxWidth(Std.int((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.6));
        this.tutoBox.set_minHeight(Std.int((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) * 0.5));
        this.tutoBox.padBot = cast 35;
        this.mainFlow.set_minWidth(this.mainFlow.maxWidth);
        var mf: h2d.Flow = this.mainFlow;
        var maxH: Null<Int> = this.mainFlow.maxHeight;
        var bg: BG = this.bg;
        var str: String = (bg.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v02: Null<Float> = (cast Data.gui.byId.get(str) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + str;
        }
        var process: Process = bg.process;
        mf.set_minHeight(Std.int((cast(maxH, Int) - (cast(v02, Float) * 0.01) * ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())))));
        var properties: h2d.Flow.FlowProperties = this.mainFlow.getProperties(this.tutoBox);
        properties.verticalAlign = h2d.Flow.FlowAlign.Middle;
        properties.horizontalAlign = h2d.Flow.FlowAlign.Middle;
        this.tutoText = Assets.makeText(null, null, true, this.tutoBox);
        this.botFlow = new h2d.Flow(this.tutoBox);
        this.tutoBox.getProperties(this.botFlow).set_isAbsolute(true);
        this.botFlow.set_isVertical(true);
        this.botFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.botFlow.onAfterReflow = function() {
        var box: UIBox;
        setPos(this.botFlow, (this.tutoBox.get_outerWidth() - this.botFlow.get_outerWidth() >> 1), ({ box = this.tutoBox.box; box.hei; }) + Std.int(box.padV * box.get_pixelScale()) * 2 - this.botFlow.get_outerHeight() - Std.int(this.get_pixelScale() * 12.0));
    };
        var zzSmooth: Null<Bool> = null;
        var botFlow: h2d.Object = this.botFlow;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (botFlow != null) {
            botFlow.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        if (zzSmooth != null) {
            line.smooth = zzSmooth;
        }
        setScaleX(line, this.tutoBox.get_innerWidth());
        setScaleY(line, this.get_pixelScale());
        line.alpha = 0.2;
        this.botFlow.addSpacing(Std.int(this.get_pixelScale() * 8.0));
        this.setTutoPage();
        this.mainFlow.reflow();
        this.tutoBox.reflow();
    }

    public function setTutoPage(): Void {
        var curTutoPage: Int = this.curTutoPage;
        switch (curTutoPage) {
            case 0:
                this.tutoText.set_text(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE_ENABLE_TEXT_1", null));
                var ctrlLabel: ControlLabel = new ControlLabel([14], GetText.inlineL113(Lang.t, "Suivant", null), null, null, null, null);
                this.botFlow.addChild(ctrlLabel);
            case 1:
                this.tutoText.set_text(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE_ENABLE_TEXT_2", null));
                var ctrlLabelFlow: h2d.Flow = new h2d.Flow(this.botFlow);
                ctrlLabelFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
                ctrlLabelFlow.set_horizontalSpacing(60);
                var ctrlLabelValidate: ControlLabel = new ControlLabel([14], GetText.inlineL113(Lang.t, "U29_ASSIST_MODE_ACTIVATE", null), null, null, null, null);
                ctrlLabelFlow.addChild(ctrlLabelValidate);
                var ctrlLabelCancel: ControlLabel = new ControlLabel([16], GetText.inlineL113(Lang.t, "Retour", null), null, null, null, null);
                ctrlLabelFlow.addChild(ctrlLabelCancel);
            default:
                var tutoText: Text = this.tutoText;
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
        var controller: tool.Controller.ControllerAccess = this.controller;
        var act: Int = 14;
        var flag: Bool;
        if (!controller.manualLock && !controller.parent.isLocked && (controller.parent.exclusiveId == null || controller.parent.exclusiveId == controller.id) && !(Sys.time() < controller.parent.suspendTimer)) {
            var parent: tool.Controller = controller.parent;
            if (!parent.padIsPressed(parent.get_bindings().padA[act]) && !parent.padIsPressed(parent.get_bindings().padB[act]) && !parent.padIsPressed(parent.get_bindings().padC[act])) {
                var primary: Int;
                primary = parent.get_bindings().primary[act];
                var isPressed: Bool;
                if (parent.mode & tool.Controller.ENABLE_KEY != 0 && primary >= 0) {
                    isPressed = hxd.Key.isPressed(primary);
                } else {
                    isPressed = false;
                }
                var isPressed2: Bool;
                if (isPressed) {
                    isPressed2 = true;
                } else {
                    var secondary: Int;
                    secondary = parent.get_bindings().secondary[act];
                    if (parent.mode & tool.Controller.ENABLE_KEY != 0 && secondary >= 0) {
                        isPressed2 = hxd.Key.isPressed(secondary);
                    } else {
                        isPressed2 = false;
                    }
                }
                if (isPressed2) {
                    flag = true;
                } else {
                    var third: Int;
                    third = parent.get_bindings().third[act];
                    var isPressed3: Bool;
                    if (parent.mode & tool.Controller.ENABLE_KEY != 0 && third >= 0) {
                        isPressed3 = hxd.Key.isPressed(third);
                    } else {
                        isPressed3 = false;
                    }
                    flag = isPressed3;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag && this.curSection == OptionsSection.AM_Tuto) {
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
        var inlineL41: Array<en.Mob> = pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 32068);
        for (mob in inlineL41) {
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
}

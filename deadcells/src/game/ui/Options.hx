// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import steam.Api;
import steam.Cloud;
import steam.UID.UID;
import steam.ugc.Item;
import ui.AssistMode;
import ui.BG;
import ui.ControlLabel;
import ui.OptionsBase.OptionWidget;
import ui.OptionsSection;
import ui.Pause;
import ui.Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import pr.TitleScreen;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_24168;
import libs.Cooldown.__ClosureCtx_24180;
import libs.Cooldown.__ClosureCtx_24182;

class Options extends OptionsBase {
    public static var firstInitDone: Bool = false;
    public static var ME: Options;

    public var creditsFlow: h2d.Flow;
    public var dbg: Array<HSprite>;
    public var streamStatus: tool.Result;
    public var autoRefreshStreamStatus: Bool;
    public var activatedMods: Array<haxe.Int64>;

    public function new(pauseUI: Pause, defaultSection: OptionsSection, editCustomBindings: Null<Bool>) {
        this.activatedMods = null;
        this.dbg = ([] : Array<HSprite>);
        Options.ME = this;
        this.killOnBack = defaultSection != null;
        this.curSection = (defaultSection != null ? defaultSection : OptionsSection.S_Main);
        this.mainSection = OptionsSection.S_Main;
        if (!Options.firstInitDone) {
            Options.firstInitDone = true;
            Item.init(Options.onItemDownloaded, Options.onItemInstalled);
        }
        this.activatedMods = ([] : Array<haxe.Int64>);
        tool.mod.ModManager.instance.retrieveActivatedModsIDs(cast this.activatedMods);
        super(pauseUI);
        if (editCustomBindings != null) {
            Main.ME.options.isEditingCustomBindings = cast(editCustomBindings, Bool);
            this.controller.setUseCustomBindings(cast(editCustomBindings, Bool));
        } else {
            if (pauseUI != null) {
                if (pr.Game.ME.data.cgData != null) {
                    Main.ME.options.isEditingCustomBindings = pr.Game.ME.data.cgData.useCustomBindings;
                    this.controller.setUseCustomBindings(Main.ME.options.isEditingCustomBindings);
                } else {
                    Main.ME.options.isEditingCustomBindings = false;
                    this.controller.setUseCustomBindings(false);
                }
            }
        }
    }

    public static function onItemInstalled(_item: Item): Void {
        tool.mod.ModManager.instance.refreshModsList();
        if (Options.ME != null && !Options.ME.destroyed) {
            Options.ME.onResize();
        }
    }

    public static function onItemDownloaded(_item: Item): Void {
    }

    public function isOnAModSection(): Bool {
        return this.curSection != OptionsSection.S_Main && this.curSection != OptionsSection.S_Gamepad && this.curSection != OptionsSection.S_GamepadRebind && this.curSection != OptionsSection.S_Keyboard && this.curSection != OptionsSection.S_KeyboardRebind && this.curSection != OptionsSection.S_Video && this.curSection != OptionsSection.S_Accessibility && this.curSection != OptionsSection.S_Sound && this.curSection != OptionsSection.S_Lang && this.curSection != OptionsSection.S_Food && this.curSection != OptionsSection.S_Music && this.curSection != OptionsSection.S_SfxVol && this.curSection != OptionsSection.S_SfxAdv && this.curSection != OptionsSection.S_GP && this.curSection != OptionsSection.S_Credits && this.curSection != OptionsSection.S_Stream;
    }

    public override function initControlLabel(): Void {
        super.createControlLabel([cast { acts: [20], label: Lang.t.get("Installer/Désinstaller un mod", null), cond: () -> this.isOnAModSection() }, cast { acts: [16], label: Lang.t.get("Quitter", null), cond: () -> this.isOnAModSection() }, cast { acts: [9], label: Lang.t.get("Démarrer une partie", null), cond: () -> this.isOnAModSection() }, cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) }, cast { acts: [16], label: Lang.t.get("Retour", null), cond: () -> !this.isOnAModSection() }]);
    }

    public override function clean(): Void {
        super.clean();
        if (this.cbmpScroller != null && this.curSection == this.mainSection) {
            this.creditsFlow = null;
        }
    }

    public override function buildCurSection(): Void {
        if (this.curSection != OptionsSection.S_Stream) {
            this.streamStatus = null;
        }
        var curSection: OptionsSection = this.curSection;
        switch (curSection) {
            case S_Main:
                this.showMain();
            case S_Gamepad:
                this.showGamepad();
            case S_GamepadRebind:
                this.showGamepadRebind();
            case S_Keyboard:
                this.showKeyboard();
            case S_KeyboardRebind:
                this.showKeyboardRebind();
            case S_Video:
                this.showVideo();
            case S_Accessibility:
                this.showAccessibility();
            case S_Sound:
                this.showSound();
            case S_Lang:
                this.showLang();
            case S_Food:
                this.showFood();
            case S_Music:
                this.showMusic();
            case S_SfxVol:
                this.showSfxVolumes();
            case S_SfxAdv:
                this.showSfxAdvanced();
            case S_Mods(_):
                this.showMods();
            case S_GP:
                this.showGP();
            case S_Credits:
                this.showCredits();
            case S_Stream:
                this.showStream();
            default:
        }
    }

    public function getPadTxt(): String {
        return GetText.inlineL113(Lang.t, "Manette", null);
    }

    public function showMain(): Void {
        Audio.ME.fadeModalEffect(1.0);
        this.title.set_text(GetText.inlineL113(Lang.t, "OPTIONS", null));
        var padTxt: String = this.getPadTxt();
        if (Boot.ME.controller.activeGamepads.length > 0) {
            super.addSimpleWidget(padTxt, null, () -> this.setSection(OptionsSection.S_Gamepad), 5, null);
        }
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "Clavier - Souris", null), null, () -> this.setSection(OptionsSection.S_Keyboard), 5, null);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "Gameplay", null), null, () -> this.setSection(OptionsSection.S_GP), 5, null);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "Vidéo", null), null, () -> this.setSection(OptionsSection.S_Video), 5, null);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "U29_ACCESSIBILITY_NAME", null), null, () -> this.setSection(OptionsSection.S_Accessibility), 5, null);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "Sons", null), null, () -> this.setSection(OptionsSection.S_Sound), 5, null);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "Langue", null), null, () -> this.setSection(OptionsSection.S_Lang), 5, null);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "Régime alimentaire", null), null, () -> this.setSection(OptionsSection.S_Food), 5, null);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "Intégration streaming", null), null, () -> this.setSection(OptionsSection.S_Stream), 5, null);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "Crédits", null), null, () -> this.setSection(OptionsSection.S_Credits), 5, null);
        if (this.pauseUI == null) {
            super.addSimpleWidget(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE", null), null, function() {
        this.mainFlow.removeChildren();
        for (ow in this.widgets) {
            if (ow != null && ow.parent != null) {
                ow.parent.removeChild(ow);
            }
        }
        this.clean();
        new AssistMode(this.pauseUI, true);
    }, 5, null);
        }
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "Options par défaut", null), null, function() {
            new Confirmation(this, GetText.inlineL113(Lang.t, "Restaurer les valeurs par défaut de toutes les options ?", null), function(): Void {
                std.Options.reset();
                Pkg_libs_Process.resizeAll();
            }, function(): Void {
            }, null, null, null);
        }, 5, null);
    }

    public function addCommonControlOptions(): Void {
        var inlineL113: String = GetText.inlineL113(Lang.t, "U29_LONG_ACTIVATE_BIND", null);
        var inlineL113_2: String = GetText.inlineL113(Lang.t, "U29_LONG_ACTIVATE_BIND_DESC", null);
        var optionsLongActivateBind: Int = Main.ME.options.longActivateBind;
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(2);
        var langT: GetText = Lang.t;
        nativeArray[0] = GetText.inlineL113(langT, "U29_LONG_ACTIVATE_BIND_DEFAULT", null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = GetText.inlineL113(langT2, "U29_LONG_ACTIVATE_BIND_CUSTOM_BIND", null);
        super.addListWidget(inlineL113, inlineL113_2, function(v): Void { Main.ME.options.longActivateBind = v; }, optionsLongActivateBind, 2, cast hl.types.ArrayObj.alloc(nativeArray), 5, this.scrollerFlow);
        var inlineL113_3: String = GetText.inlineL113(Lang.t, "U29_DIVE_ATTACK_BIND", null);
        var inlineL113_4: String = GetText.inlineL113(Lang.t, "U29_DIVE_ATTACK_BIND_DESC", null);
        var optionsDiveAttackBind: Int = Main.ME.options.diveAttackBind;
        var nativeArray2: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT3: GetText = Lang.t;
        nativeArray2[0] = GetText.inlineL113(langT3, "U29_DIVE_ATTACK_BIND_DEFAULT", null);
        var langT4: GetText = Lang.t;
        nativeArray2[1] = GetText.inlineL113(langT4, "U29_DIVE_ATTACK_BIND_HOLD_DOWN", null);
        var langT5: GetText = Lang.t;
        nativeArray2[2] = GetText.inlineL113(langT5, "U29_DIVE_ATTACK_BIND_DOUBLE_TAP", null);
        var langT6: GetText = Lang.t;
        nativeArray2[3] = GetText.inlineL113(langT6, "U29_DIVE_ATTACK_BIND_CUSTOM_BIND", null);
        super.addListWidget(inlineL113_3, inlineL113_4, function(v): Void { Main.ME.options.diveAttackBind = v; }, optionsDiveAttackBind, 4, cast hl.types.ArrayObj.alloc(nativeArray2), 5, this.scrollerFlow);
        var inlineL113_5: String = GetText.inlineL113(Lang.t, "U35_JUMP_DOWN_BIND", null);
        var inlineL113_6: String = GetText.inlineL113(Lang.t, "U35_JUMP_DOWN_BIND_DESC", null);
        var optionsJumpDownBind: Int = Main.ME.options.jumpDownBind;
        var nativeArray3: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT7: GetText = Lang.t;
        nativeArray3[0] = GetText.inlineL113(langT7, "U35_JUMP_DOWN_BIND_DEFAULT", null);
        var langT8: GetText = Lang.t;
        nativeArray3[1] = GetText.inlineL113(langT8, "U35_JUMP_DOWN_BIND_HOLD_DOWN", null);
        var langT9: GetText = Lang.t;
        nativeArray3[2] = GetText.inlineL113(langT9, "U35_JUMP_DOWN_BIND_DOUBLE_TAP", null);
        var langT10: GetText = Lang.t;
        nativeArray3[3] = GetText.inlineL113(langT10, "U35_JUMP_DOWN_BIND_CUSTOM_BIND", null);
        super.addListWidget(inlineL113_5, inlineL113_6, function(v): Void { Main.ME.options.jumpDownBind = v; }, optionsJumpDownBind, 4, cast hl.types.ArrayObj.alloc(nativeArray3), 5, this.scrollerFlow);
    }

    public function showGamepad(): Void {
        super.createScroller(0.0);
        var padTxt: String = this.getPadTxt();
        var rtReceiver = this.title;
        var rtArgument = padTxt.toUpperCase();
        rtReceiver.set_text(rtArgument);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "U30_REBIND_GAMEPAD", null), null, () -> this.setSection(OptionsSection.S_GamepadRebind), 5, this.scrollerFlow);
        var defaultPadTxt: String = GetText.inlineL113(Lang.t, "Rétablit les touches d'origine. || XBox Terminology", null);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "Configuration par défaut", null), defaultPadTxt, function() {
        Main.ME.options.resetPadMapping();
        Main.ME.options.apply();
        this.onResize();
    }, 5, this.scrollerFlow);
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_GAMEPAD_SEPARATOR_MORE", null), this.scrollerFlow);
        var vibrationTxt: String = GetText.inlineL113(Lang.t, "Vibrations || XBox terminology", null);
        super.addToggleWidget(vibrationTxt, null, function(): Bool {
        var options: std.Options = Main.ME.options;
        var optionsGamepadRumble: Bool = Main.ME.options.gamepadRumble;
        options.gamepadRumble = !optionsGamepadRumble;
        var arg0Controller: tool.Controller.ControllerAccess = this.controller;
        if (arg0Controller.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && arg0Controller.parent.gc != null) {
            arg0Controller.parent.gc.rumble(1.0, 0.1);
        }
        return Main.ME.options.gamepadRumble;
    }, Main.ME.options.gamepadRumble, this.scrollerFlow);
        this.addCommonControlOptions();
        var inlineL113: String = GetText.inlineL113(Lang.t, "U29_LSTICK_FUNCTION", null);
        var inlineL113_2: String = GetText.inlineL113(Lang.t, "U29_LSTICK_FUNCTION_DESC", null);
        var optionsLstickFunction: Int = Main.ME.options.lstickFunction;
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT: GetText = Lang.t;
        nativeArray[0] = GetText.inlineL113(langT, "U29_LSTICK_MOVEMENT", null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = GetText.inlineL113(langT2, "U29_LSTICK_CAMERA", null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = GetText.inlineL113(langT3, "U29_LSTICK_BINDABLE", null);
        super.addListWidget(inlineL113, inlineL113_2, function(v): Void { Main.ME.options.lstickFunction = v; }, optionsLstickFunction, 3, cast hl.types.ArrayObj.alloc(nativeArray), 5, this.scrollerFlow);
        var inlineL113_3: String = GetText.inlineL113(Lang.t, "U29_RSTICK_FUNCTION", null);
        var inlineL113_4: String = GetText.inlineL113(Lang.t, "U29_RSTICK_FUNCTION_DESC", null);
        var optionsRstickFunction: Int = Main.ME.options.rstickFunction;
        var nativeArray2: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT4: GetText = Lang.t;
        nativeArray2[0] = GetText.inlineL113(langT4, "U29_RSTICK_MOVEMENT", null);
        var langT5: GetText = Lang.t;
        nativeArray2[1] = GetText.inlineL113(langT5, "U29_RSTICK_CAMERA", null);
        var langT6: GetText = Lang.t;
        nativeArray2[2] = GetText.inlineL113(langT6, "U29_RSTICK_BINDABLE", null);
        super.addListWidget(inlineL113_3, inlineL113_4, function(v): Void { Main.ME.options.rstickFunction = v; }, optionsRstickFunction, 3, cast hl.types.ArrayObj.alloc(nativeArray2), 5, this.scrollerFlow);
        var inlineL113_5: String = GetText.inlineL113(Lang.t, "U29_DPAD_FUNCTION || XBox terminology", null);
        var inlineL113_6: String = GetText.inlineL113(Lang.t, "U29_DPAD_FUNCTION_DESC || XBox terminology", null);
        var optionsDpadFunction: Int = Main.ME.options.dpadFunction;
        var nativeArray3: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT7: GetText = Lang.t;
        nativeArray3[0] = GetText.inlineL113(langT7, "U29_DPAD_MOVEMENT", null);
        var langT8: GetText = Lang.t;
        nativeArray3[1] = GetText.inlineL113(langT8, "U29_DPAD_CAMERA", null);
        var langT9: GetText = Lang.t;
        nativeArray3[2] = GetText.inlineL113(langT9, "U29_DPAD_BINDABLE", null);
        super.addListWidget(inlineL113_5, inlineL113_6, function(v): Void { Main.ME.options.dpadFunction = v; }, optionsDpadFunction, 3, cast hl.types.ArrayObj.alloc(nativeArray3), 5, this.scrollerFlow);
        super.updateScroller();
    }

    public function showGamepadRebind(): Void {
        super.createScroller(0.75);
        var scrollerFlow2: h2d.Flow = this.scrollerFlow;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        scrollerFlow2.set_paddingLeft(Std.int(customStageWidth * 0.1) + Std.int(this.get_pixelScale() * 40.0));
        var scrollerFlow3: h2d.Flow = this.scrollerFlow;
        var scrollerFlow4: h2d.Flow = this.scrollerFlow;
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var rtScale = customStageWidth2 * 0.8;
        scrollerFlow3.set_minWidth(scrollerFlow4.set_maxWidth(Std.int(rtScale)));
        var padTxt: String = this.getPadTxt();
        var rtReceiver = this.title;
        var rtArgument = padTxt.toUpperCase();
        rtReceiver.set_text(rtArgument);
        super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "Sauter", null), 0);
        if (Main.ME.options.diveAttackBind == 3) {
            super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "U29_DIVE_ATTACK", null), 36);
        }
        if (Main.ME.options.jumpDownBind == 3) {
            super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "U35_JUMP_DOWN", null), 37);
        }
        super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "Roulade", null), 1);
        super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "Arme principale", null), 2);
        super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "Arme secondaire", null), 3);
        super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "Compétence gauche", null), 5);
        super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "Compétence droite", null), 4);
        super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "Se soigner", null), 7);
        super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "Utiliser", null), 6);
        if (Main.ME.options.longActivateBind == 1) {
            super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "U29_LONG_ACTIVATE", null), 35);
        }
        if (cast(tool.Save.hasHomunculus(), Bool)) {
            super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "Quitter/rejoindre le corps", null), 28);
        }
        super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "Pause", null), 8);
        super.addGamepadWidget(this.scrollerFlow, GetText.inlineL113(Lang.t, "Voir la carte", null), 9);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "Left stick deadzone", null), Main.ME.options.setDeadZoneLeftJoystick, Main.ME.options.leftStickDeadzone, 0.02, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "Right stick deadzone", null), Main.ME.options.setDeadZoneRightJoystick, Main.ME.options.rightStickDeadzone, 0.02, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U35_TRIGGER_DEADZONE", null), Main.ME.options.setTriggerDeadZone, Main.ME.options.triggerDeadzone, 0.02, this.scrollerFlow, true);
        super.updateScroller();
    }

    public function showKeyboard(): Void {
        super.createScroller(0.0);
        this.title.set_text(GetText.inlineL113(Lang.t, "CLAVIER - SOURIS", null));
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "U29_REBIND_KEYBOARD", null), null, () -> this.setSection(OptionsSection.S_KeyboardRebind), 5, this.scrollerFlow);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "Configuration par défaut", null), GetText.inlineL113(Lang.t, "Rétablit les touches d'origine.", null), function() {
        Main.ME.options.resetKeyMapping();
        Main.ME.options.apply();
        this.onResize();
    }, 5, this.scrollerFlow);
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_KEYBOARD_SEPARATOR_MORE", null), this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Capturer souris", null), GetText.inlineL113(Lang.t, "Si le jeu est actif, la souris ne peut pas quitter la zone d'affichage.", null), () -> {
        var options: std.Options = Main.ME.options;
        var optionsCaptureMouse: Bool = Main.ME.options.captureMouse;
        options.captureMouse = !optionsCaptureMouse;
        return !optionsCaptureMouse;
    }, Main.ME.options.captureMouse, this.scrollerFlow);
        this.addCommonControlOptions();
        super.updateScroller();
    }

    public function showKeyboardRebind(): Void {
        super.createScroller(0.75);
        var scrollerFlow2: h2d.Flow = this.scrollerFlow;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        scrollerFlow2.set_paddingLeft(Std.int(customStageWidth * 0.1) + Std.int(this.get_pixelScale() * 40.0));
        var scrollerFlow3: h2d.Flow = this.scrollerFlow;
        var scrollerFlow4: h2d.Flow = this.scrollerFlow;
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        scrollerFlow3.set_minWidth(scrollerFlow4.set_maxWidth(Std.int(customStageWidth2 * 0.8)));
        this.title.set_text(GetText.inlineL113(Lang.t, "CLAVIER - SOURIS", null));
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Haut", null), 10);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Gauche", null), 11);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Bas", null), 12);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Droite", null), 13);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Sauter", null), 0);
        if (Main.ME.options.diveAttackBind == 3) {
            super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "U29_DIVE_ATTACK", null), 36);
        }
        if (Main.ME.options.jumpDownBind == 3) {
            super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "U35_JUMP_DOWN", null), 37);
        }
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Roulade", null), 1);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Arme principale", null), 2);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Arme secondaire", null), 3);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Compétence gauche", null), 5);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Compétence droite", null), 4);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Utiliser", null), 6);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Se soigner", null), 7);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Haut (caméra)", null), 29);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Gauche (caméra)", null), 30);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Bas (caméra)", null), 31);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Droite (caméra)", null), 32);
        if (cast(tool.Save.hasHomunculus(), Bool)) {
            super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Quitter/rejoindre le corps", null), 28);
        }
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Pause", null), 8);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Voir la carte", null), 9);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Carte : focus", null), 19);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Carte : zoom avant", null), 17);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Carte : zoom arrière", null), 18);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Carte : haut", null), 26);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Carte : gauche", null), 24);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Carte : bas", null), 27);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Carte : droite", null), 25);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Suivant", null), 23);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Précédent", null), 22);
        super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "Swap backpack item", null), 34);
        if (Main.ME.options.longActivateBind == 1) {
            super.addKeyboardWidget(this.scrollerFlow, this.cbmpScroller, GetText.inlineL113(Lang.t, "U29_LONG_ACTIVATE", null), 35);
        }
        super.updateScroller();
    }

    public function showGP(): Void {
        var localBG: h2d.Graphics = super.createScroller(0.0);
        this.title.set_text(GetText.inlineL113(Lang.t, "GAMEPLAY", null));
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Rester appuyé pour attaquer", null), GetText.inlineL113(Lang.t, "Restez appuyé sur le bouton d'attaque pour enchaîner les coups de l'arme.", null), function(): Bool {
        return Main.ME.options.holdToAttack = !Main.ME.options.holdToAttack;
    }, Main.ME.options.holdToAttack, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_HOLD_TO_JUMP || XBox terminology", null), GetText.inlineL113(Lang.t, "U34_HOLD_TO_JUMP_DESC", null), function(): Bool {
        return Main.ME.options.holdToJump = !Main.ME.options.holdToJump;
    }, Main.ME.options.holdToJump, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_PRESS_TOGGLE_SHIELD", null), GetText.inlineL113(Lang.t, "U29_PRESS_TOGGLE_SHIELD_DESC || XBox terminology", null), function(): Bool {
        return Main.ME.options.pressToggleShield = !Main.ME.options.pressToggleShield;
    }, Main.ME.options.pressToggleShield, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Rester appuyé pour rouler", null), GetText.inlineL113(Lang.t, "Restez appuyé sur le bouton pour enchaîner les roulades.", null), function(): Bool {
        return Main.ME.options.holdToDodge = !Main.ME.options.holdToDodge;
    }, Main.ME.options.holdToDodge, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Roulade intelligente", null), GetText.inlineL113(Lang.t, "Interrompt la roulade si elle vous fait tomber d'une plate-forme sur une longue distance.", null), function(): Bool {
        return Main.ME.options.stopDodgeOnCliff = !Main.ME.options.stopDodgeOnCliff;
    }, Main.ME.options.stopDodgeOnCliff, this.scrollerFlow);
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_GAMEPLAY_SEPARATOR_TIMER", null), this.scrollerFlow);
        if (Main.ME.options.speedrunMode) {
            this.addForbiddenAlertText(GetText.inlineL113(Lang.t, "U34_OPTIONS_BLOCKED_SPEEDRUN_MODE", null));
        } else {
            super.addRadioWidget(GetText.inlineL113(Lang.t, "Timer par défaut", null), GetText.inlineL113(Lang.t, "Le timer s'arrêtera dans les salles spéciales et quand les interfaces sont ouvertes.", null), function(): Bool {
            if (Main.ME.options.timerPermanent != 0) {
                Main.ME.options.timerPermanent = 0;
            }
            return Main.ME.options.timerPermanent == 0;
        }, Main.ME.options.timerPermanent == 0, this.scrollerFlow);
            super.addRadioWidget(GetText.inlineL113(Lang.t, "Timer semi-permanent", null), GetText.inlineL113(Lang.t, "Le timer ne s'arrêtera plus dans les salles spéciales.", null), function(): Bool {
            if (Main.ME.options.timerPermanent != 1) {
                Main.ME.options.timerPermanent = 1;
            }
            return Main.ME.options.timerPermanent == 1;
        }, Main.ME.options.timerPermanent == 1, this.scrollerFlow);
            super.addRadioWidget(GetText.inlineL113(Lang.t, "Timer permanent", null), GetText.inlineL113(Lang.t, "Le timer ne s'arrêtera plus dans les salles spéciales et quand les interfaces seront ouvertes.", null), function(): Bool {
            if (Main.ME.options.timerPermanent != 2) {
                Main.ME.options.timerPermanent = 2;
            }
            return Main.ME.options.timerPermanent == 2;
        }, Main.ME.options.timerPermanent == 2, this.scrollerFlow);
        }
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U34_SPEEDRUN_PANEL", null), null, function(): Bool {
        Main.ME.options.speedrunPanel = !Main.ME.options.speedrunPanel;
        if (HUD.ME != null) {
            HUD.ME.initSpeedrunPanel();
        }
        this.onResize();
        return Main.ME.options.speedrunPanel;
    }, Main.ME.options.speedrunPanel, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U34_SPEEDRUN_MODE", null), null, function(): Bool {
        if (!Main.ME.options.speedrunMode) {
            new Confirmation(this, GetText.inlineL113(Lang.t, "U34_SET_SPEEDRUN_MODE", null), () -> this.setSpeedrunMode(true), () -> this.setSpeedrunMode(false), null, null, null);
        } else {
            this.setSpeedrunMode(false);
        }
        return Main.ME.options.speedrunMode;
    }, Main.ME.options.speedrunMode, this.scrollerFlow);
        if (Main.ME.options.speedrunPanel && Main.ME.user != null && Main.ME.user.userStats != null && Main.ME.user.userStats.speedrunData != null && Main.ME.user.userStats.speedrunData.bestTimePerLevel.length > 0) {
            super.addSimpleWidget(GetText.inlineL113(Lang.t, "U34_SPEEDRUN_PANEL_RESET", null), null, function(): Void {
            new Confirmation(this, GetText.inlineL113(Lang.t, "U34_SPEEDRUN_CONFIRM_PANEL_RESET", null), () -> Main.ME.user.userStats.speedrunData.reset(), function(): Void {
            }, null, null, null);
        }, 5, this.scrollerFlow);
        }
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_GAMEPLAY_SEPARATOR_FEEEDBACK", null), this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Tutorial contrôles", null), GetText.inlineL113(Lang.t, "Affiche les explications des contrôles en début de partie.", null), function(): Bool {
        return Main.ME.options.controlTuto = !Main.ME.options.controlTuto;
    }, Main.ME.options.controlTuto, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Roulade prête", null), GetText.inlineL113(Lang.t, "Léger feedback indiquant que la compétence d'esquive est prête.", null), function(): Bool {
        return Main.ME.options.showDodgeCd = !Main.ME.options.showDodgeCd;
    }, Main.ME.options.showDodgeCd, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Annonce d'attaques", null), GetText.inlineL113(Lang.t, "Affiche un \"{!@CC}\" lorsqu'un ennemi va attaquer.", null), function(): Bool {
        return Main.ME.options.enemyAnnounce = !Main.ME.options.enemyAnnounce;
    }, Main.ME.options.enemyAnnounce, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Désactiver les annonces d'attaques hors écran", null), GetText.inlineL113(Lang.t, "Cache le \"{!@CC}\" lorsqu'un ennemi va attaquer depuis l'extérieur de l'écran.", null), function(): Bool {
        return Main.ME.options.offScreenAnnounceOff = !Main.ME.options.offScreenAnnounceOff;
    }, Main.ME.options.offScreenAnnounceOff, this.scrollerFlow);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_ATTACK_ANNOUNCE_SCALE", null), function(v: Float): Void {
        Main.ME.options.attackAnnounceScale = v;
    }, Main.ME.options.attackAnnounceScale, 0.1, this.scrollerFlow, true, false, 1.0, 2.0, null);
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_GAMEPLAY_SEPARATOR_MISC", null), this.scrollerFlow);
        if (Main.ME.options.speedrunMode) {
            this.addForbiddenAlertText(GetText.inlineL113(Lang.t, "U34_OPTIONS_BLOCKED_SPEEDRUN_MODE", null));
        } else {
            super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_DISABLE_LORE_ROOMS", null), GetText.inlineL113(Lang.t, "Les salles de narration optionnelles ne seront plus générées dans les niveaux.", null), function(): Bool {
            return Main.ME.options.disableLoreRooms = !Main.ME.options.disableLoreRooms;
        }, Main.ME.options.disableLoreRooms, this.scrollerFlow);
        }
        if (Main.ME.options.speedrunMode) {
            this.addForbiddenAlertText(GetText.inlineL113(Lang.t, "U34_OPTIONS_BLOCKED_SPEEDRUN_MODE", null));
        } else {
            super.addToggleWidget(GetText.inlineL113(Lang.t, "Passer les cinématiques", null), GetText.inlineL113(Lang.t, "Passe automatiquement les cinématiques.", null), function(): Bool {
            return Main.ME.options.skipCinematics = !Main.ME.options.skipCinematics;
        }, Main.ME.options.skipCinematics, this.scrollerFlow);
        }
        if (Main.ME.options.speedrunMode) {
            this.addForbiddenAlertText(GetText.inlineL113(Lang.t, "U34_OPTIONS_BLOCKED_SPEEDRUN_MODE", null));
        } else {
            super.addToggleWidget(GetText.inlineL113(Lang.t, "Disable Gameplay Slow Motion", null), null, function(): Bool {
            return Main.ME.options.disableSlowMo = !Main.ME.options.disableSlowMo;
        }, Main.ME.options.disableSlowMo, this.scrollerFlow);
        }
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_GAMEPLAY_SEPARATOR_STEAM", null), this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer la synchronisation Steam Cloud", null), GetText.inlineL113(Lang.t, "Il est conseillé de désactiver cette fonctionnalité si vous souhaitez jouer hors-ligne.", null), function(): Bool {
        Cloud.enable(!Cloud.isEnabledForApp());
        tool.File.saveSteamCloudStatus();
        if (tool.File.canTransfer()) {
            if (Cloud.isEnabledForApp()) {
                new Confirmation(null, GetText.inlineL113(Lang.t, "Souhaitez-vous transférer vos sauvegardes locales sur Steam Cloud ?\nAttention, si vous aviez déjà des sauvegardes sur Steam Cloud, elles seront définitivement perdues !", null), function(): Void {
                    tool.File.transferLocalToCloud();
                }, function(): Void {
                }, null, null, null);
            } else {
                new Confirmation(null, GetText.inlineL113(Lang.t, "Souhaitez-vous transférer vos sauvegardes Steam Cloud sur votre ordinateur ?\nAttention, si vous aviez déjà des sauvegarde locales, elles seront définitivement perdues !", null), function(): Void {
                    tool.File.transferCloudToLocal();
                }, function(): Void {
                }, null, null, null);
            }
        }
        return Cloud.isEnabledForApp();
    }, Cloud.isEnabledForApp(), this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer l'interface des mods", null), GetText.inlineL113(Lang.t, "Permet d'afficher une page supplémentaire pour toute nouvelle partie afin d'activer ou désactiver des mods.", null), function(): Bool {
        return Main.ME.options.showModsUI = !Main.ME.options.showModsUI;
    }, Main.ME.options.showModsUI, this.scrollerFlow);
        super.updateScroller();
        this.sliderScroller.set_visible(this.boxScroller.set_visible(localBG.set_visible(this.scrollerFlow.get_outerHeight() > this.cbmpScroller.height)));
    }

    public function showVideo(): Void {
        var rpMenu = this;
        super.createScroller(0.0);
        this.title.set_text(GetText.inlineL113(Lang.t, "VIDÉO", null));
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Plein écran", null), null, function(): Void { Main.ME.options.displayMode = 1; }, Main.ME.options.displayMode == 1, this.scrollerFlow);
#if deadcells_windows
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Plein écran fenêtré", null), null, () -> { Main.ME.options.displayMode = 2; }, Main.ME.options.displayMode == 2, this.scrollerFlow);
#end
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Fenêtré", null), null, function(): Void { Main.ME.options.displayMode = 0; }, Main.ME.options.displayMode == 0, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer VSync", null), null, function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsVsync: Bool = Main.ME.options.vsync;
            options.vsync = !optionsVsync;
            return !optionsVsync;
        }, Main.ME.options.vsync, this.scrollerFlow);
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_VIDEO_SEPARATOR_INTERFACE", null), this.scrollerFlow);
        if (tool.DLC.installMaskCacheDirty) {
            var installMask: Int = 0;
            var n: Int = 1;
            for (allEnum in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                    installMask = installMask | n;
                }
                n = n << 1;
            }
            tool.DLC.installMask = installMask;
            tool.DLC.installMaskCacheDirty = false;
        }
        var flag: Bool;
        var purple: tool.DLCId = tool.DLCId.Purple;
        switch (purple) {
            case RiseOfTheGiant:
                flag = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                flag = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                flag = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                flag = tool.DLC.installMask & 8 != 0;
            case Purple:
                flag = tool.DLC.installMask & 16 != 0;
        }
        if (flag) {
            var inlineL113: String = GetText.inlineL113(Lang.t, "CHANGE_TITLESCREEN", null);
            super.addListWidget(inlineL113, null, function(v: Int): Void {
                Main.ME.options.titleScreen = v;
                if (TitleScreen.ME != null && TitleScreen.ME.titleScreenBg != null) {
                    TitleScreen.ME.resetTitleScreen();
                }
            }, Main.ME.options.titleScreen, 2, [GetText.inlineL113(Lang.t, "CHANGE_TITLESCREEN_BASE", null), GetText.inlineL113(Lang.t, "CHANGE_TITLESCREEN_DLCP", null)], 0, this.scrollerFlow);
        }
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_SYNERGY_FEEDBACK", null), null, function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsSynergyFeedback: Bool = Main.ME.options.synergyFeedback;
            options.synergyFeedback = !optionsSynergyFeedback;
            return Main.ME.options.synergyFeedback;
        }, Main.ME.options.synergyFeedback, this.scrollerFlow);
        var available_fonts: Array<String> = ([] : Array<String>);
        available_fonts = cast Lang.getCompatibleFonts(Lang.getCurrentCharset()).copy();
        var i: Int = 0;
        var f: String;
        while (i < available_fonts.length) {
            f = available_fonts[i];
            var rpFonts = Lang.CUSTOM_FONTS;
            var n2: Int = -1;
            var n3: Int = -1;
            for (rpFont in rpFonts) {
                n3++;
                if (rpFont == f) {
                    n2 = n3;
                    break;
                }
            }
            if (n2 >= 0) {
                available_fonts.remove(f);
            } else {
                i++;
            }
        }
        if (available_fonts.length > 1) {
            var index: Int = 0;
            for (i in 0...available_fonts.length) {
                if (available_fonts[i] == Main.ME.options.font) {
                    index = i;
                    break;
                }
            }
            var inlineL113_2: String = GetText.inlineL113(Lang.t, "U29_FONT_CHOICE", null);
            var available_fontsLength: Int = available_fonts.length;
            var list: Array<String> = ([] : Array<String>);
            for (f in available_fonts) {
                list.push(Lang.getFontName(f));
            }
            super.addListWidget(inlineL113_2, null, function(rtLiftedArg: Int): Void {
                Main.ME.options.font = available_fonts[rtLiftedArg];
                Lang.set(Lang.LANG);
                rpMenu.onResize();
            }, index, available_fontsLength, list, this.scrollerFlow).needResize = true;
        }
        if (Main.ME.options.speedrunMode) {
            this.addForbiddenAlertText(GetText.inlineL113(Lang.t, "U34_OPTIONS_BLOCKED_SPEEDRUN_MODE", null));
        } else {
            super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_DISABLE_CURSE_POPUP", null), GetText.inlineL113(Lang.t, "La pop-up expliquant le fonctionnement de la malédiction n'apparaitra plus.", null), function(): Bool {
                var options: std.Options = Main.ME.options;
                var optionsHideCursePopup: Bool = Main.ME.options.hideCursePopup;
                options.hideCursePopup = !optionsHideCursePopup;
                return !optionsHideCursePopup;
            }, Main.ME.options.hideCursePopup, this.scrollerFlow);
        }
        super.addSeparator(GetText.inlineL113(Lang.t, "U35_VIDEO_SEPARATOR_CONTROL_ICONS", null), this.scrollerFlow);
        var inlineL113_3: String = GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_TYPES", null);
        super.addListWidget(inlineL113_3, null, function(v: Int): Void { Main.ME.options.controlIconsType = v; }, Main.ME.options.controlIconsType, 3, [GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_LEGACY", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_NEW", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_BIG", null)], 5, this.scrollerFlow);
        var inlineL113_4: String = GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_OVERRIDE", null);
        super.addListWidget(inlineL113_4, null, function(v: Int): Void { Main.ME.options.overrideControlIconsController = v; }, Main.ME.options.overrideControlIconsController, 6, [GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_AUTODETECT", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_XBOX", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_PS4", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_PS5", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_JOYCONS", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_SWITCH_PRO", null)], 5, this.scrollerFlow);
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_VIDEO_SEPARATOR_HUD_LAYOUT", null), this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Place le sac à dos à côté des armes", null), null, this.toggleBackpackNextToWeapon, Main.ME.options.backpackNextToWeapon, this.scrollerFlow);
        var inlineL113_5: String = GetText.inlineL113(Lang.t, "Pourcentage de transparence de l'icone backpack", null);
        var backpackAlphaChanged: ((Float) -> Float) = this.backpackAlphaChanged;
        var backpackAlphaChanged3: ((Float) -> Void);
        backpackAlphaChanged3 = backpackAlphaChanged;
        super.addSliderWidget(inlineL113_5, backpackAlphaChanged3, Main.ME.options.backpackAlpha, 0.1, this.scrollerFlow, true);
        var inlineL113_6: String = GetText.inlineL113(Lang.t, "U29_HUD_ALPHA_NAME", null);
        var hudAlphaChanged: ((Float) -> Float) = this.hudAlphaChanged;
        var hudAlphaChanged3: ((Float) -> Void);
        hudAlphaChanged3 = hudAlphaChanged;
        super.addSliderWidget(inlineL113_6, hudAlphaChanged3, Main.ME.options.hudAlpha, 0.1, this.scrollerFlow, true);
        var inlineL113_7: String = GetText.inlineL113(Lang.t, "U29_HUD_SIZE_NAME", null);
        var hudSizeChanged: ((Float) -> Float) = this.hudSizeChanged;
        var hudSizeChanged3: ((Float) -> Void);
        hudSizeChanged3 = hudSizeChanged;
        super.addSliderWidget(inlineL113_7, hudSizeChanged3, Main.ME.options.hudSize, 0.1, this.scrollerFlow, true, 0.5, 1.5, null);
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_VIDEO_SEPARATOR_HUD_ELEMENTS", null), this.scrollerFlow);
        var hideControlsDesc: String = GetText.inlineL113(Lang.t, "Masque les touches de l'interface. || XBox terminology", null);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Masquer contrôles", null), hideControlsDesc, function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsHideControls: Bool = Main.ME.options.hideControls;
            options.hideControls = !optionsHideControls;
            return !optionsHideControls;
        }, Main.ME.options.hideControls, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_CRIT_FEEDBACK", null), null, function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsCritFeedback: Bool = Main.ME.options.critFeedback;
            options.critFeedback = !optionsCritFeedback;
            if (pr.Game.ME != null && pr.Game.ME.hero != null && !Main.ME.options.critFeedback) {
                for (weapon in pr.Game.ME.hero.weaponsManager.mainWeapons) {
                    if (weapon != null) {
                        weapon.stopCritFeedback();
                    }
                }
            }
            return Main.ME.options.critFeedback;
        }, Main.ME.options.critFeedback, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Afficher le pourcentage de vie restant", null), GetText.inlineL113(Lang.t, "La barre de vie indiquera le pourcentage de vie restant en plus du nombre de points de vie actuel.", null), function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsShowLifeAsPct: Bool = Main.ME.options.showLifeAsPct;
            options.showLifeAsPct = !optionsShowLifeAsPct;
            return !optionsShowLifeAsPct;
        }, Main.ME.options.showLifeAsPct, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Afficher le nombre de monstres tués sans être touché", null), null, function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsShowKillCount: Bool = Main.ME.options.showKillCount;
            options.showKillCount = !optionsShowKillCount;
            return !optionsShowKillCount;
        }, Main.ME.options.showKillCount, this.scrollerFlow);
        if (Main.ME.options.speedrunMode) {
            this.addForbiddenAlertText(GetText.inlineL113(Lang.t, "U34_OPTIONS_BLOCKED_SPEEDRUN_MODE", null));
        } else {
            super.addToggleWidget(GetText.inlineL113(Lang.t, "Afficher les millisecondes", null), GetText.inlineL113(Lang.t, "Les millisecondes seront affichées dans le temps de jeu et entre les niveaux.", null), function(): Bool {
                var options: std.Options = Main.ME.options;
                var optionsDisplayMilliseconds: Bool = Main.ME.options.displayMilliseconds;
                options.displayMilliseconds = !optionsDisplayMilliseconds;
                return !optionsDisplayMilliseconds;
            }, Main.ME.options.displayMilliseconds, this.scrollerFlow);
        }
        if (Main.ME.options.speedrunMode) {
            this.addForbiddenAlertText(GetText.inlineL113(Lang.t, "U34_OPTIONS_BLOCKED_SPEEDRUN_MODE", null));
        } else {
            super.addToggleWidget(GetText.inlineL113(Lang.t, "Afficher la seed", null), GetText.inlineL113(Lang.t, "Affiche les informations de seed et de build au dessus de la minimap.", null), function(): Bool {
                var options: std.Options = Main.ME.options;
                var optionsDisplaySeed: Bool = Main.ME.options.displaySeed;
                options.displaySeed = !optionsDisplaySeed;
                return !optionsDisplaySeed;
            }, Main.ME.options.displaySeed, this.scrollerFlow);
        }
        this.scrollerFlow.reflow();
    }

    public function backpackAlphaChanged(value: Float): Float {
        Main.ME.options.backpackAlpha = value;
        if (HUD != null && HUD.ME != null) {
            HUD.ME.backpackAlphaUpdate(value);
        }
        return Main.ME.options.backpackAlpha;
    }

    public function toggleBackpackNextToWeapon(): Bool {
        var options: std.Options = Main.ME.options;
        options.backpackNextToWeapon = !Main.ME.options.backpackNextToWeapon;
        if (HUD != null && HUD.ME != null) {
            HUD.ME.initLeftFlowT();
        }
        return Main.ME.options.backpackNextToWeapon;
    }

    public function hudAlphaChanged(value: Float): Float {
        Main.ME.options.hudAlpha = value;
        if (HUD != null && HUD.ME != null) {
            HUD.ME.hudAlphaUpdate(value);
        }
        return Main.ME.options.hudAlpha;
    }

    public function hudSizeChanged(value: Float): Float {
        Main.ME.options.hudSize = value;
        if (HUD != null && HUD.ME != null) {
            HUD.ME.hudSizeUpdate(value);
        }
        return Main.ME.options.hudSize;
    }

    public function showAccessibility(): Void {
        super.createScroller(0.0);
        this.title.set_text(GetText.inlineL113(Lang.t, "U29_ACCESSIBILITY_NAME", null));
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer les Flash Lumineux", null), GetText.inlineL113(Lang.t, "U29_ENABLE_BRIGHT_FLASHES_DESC", null), function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsLightFlashes: Bool = Main.ME.options.lightFlashes;
            options.lightFlashes = !optionsLightFlashes;
            return !optionsLightFlashes;
        }, Main.ME.options.lightFlashes, this.scrollerFlow);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_PARTICLE_LIMIT", null), this.particleLimiterChanged, Main.ME.options.particleLimiterValue, 0.1, this.scrollerFlow, true, 0.1);
        if (this.pauseUI == null) {
            super.addToggleWidget(GetText.inlineL113(Lang.t, "NO_BLOOD_OPTION", null), GetText.inlineL113(Lang.t, "NO_BLOOD_OPTION_DESC", null), function(): Bool {
                var options: std.Options = Main.ME.options;
                var optionsNoBlood: Bool = Main.ME.options.noBlood;
                options.noBlood = !optionsNoBlood;
                return !optionsNoBlood;
            }, Main.ME.options.noBlood, this.scrollerFlow);
        } else {
            var text: Text = new Text(this.scrollerFlow, true, null);
            text.set_text(GetText.inlineL113(Lang.t, "NO_BLOOD_OPTION_IMPOSSIBLE", null));
            text.set_textColor(cast(Text.COLORS.get("MI"), Int));
            var rpGuiKey = "op_paddingLeftSub";
            var v02: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey;
            }
            var value: Float = cast(v02, Float) * 0.01;
            var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var customStageWidth2: Float = customStageWidth;
            var paddingLeft: Int = Std.int(value * customStageWidth2);
            this.scrollerFlow.getProperties(text).paddingLeft = paddingLeft;
        }
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_ALT_FAKE_BLACK_WALLS_OPTION", null), GetText.inlineL113(Lang.t, "U29_ALT_FAKE_BLACK_WALLS_OPTION_DESC", null), function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsAltFakeBlackWalls: Bool = Main.ME.options.altFakeBlackWalls;
            options.altFakeBlackWalls = !optionsAltFakeBlackWalls;
            return !optionsAltFakeBlackWalls;
        }, Main.ME.options.altFakeBlackWalls, this.scrollerFlow);
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_BG_FILTER", null), GetText.inlineL113(Lang.t, "U29_BG_FILTER_DESC", null), function(): Bool {
            var options: std.Options = Main.ME.options;
            var v: Bool = !Main.ME.options.backgroundDarkenerShow;
            options.backgroundDarkenerShow = v;
            return v;
        }, Main.ME.options.backgroundDarkenerShow, function(v: Int): Void { Main.ME.options.backgroundDarkenerColor = v; }, Main.ME.options.backgroundDarkenerColor, this.scrollerFlow).needResize = true;
        if (Main.ME.options.backgroundDarkenerShow) {
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_BG_FILTER_OPACITY", null), function(v: Float): Void { Main.ME.options.backgroundDarkenerAlpha = v; }, Main.ME.options.backgroundDarkenerAlpha, 0.1, this.scrollerFlow, true);
        }
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U35_TEXT_BACKGROUND", null), GetText.inlineL113(Lang.t, "U35_TEXT_BACKGROUND_DESC", null), function(): Bool {
            var options: std.Options = Main.ME.options;
            var v: Bool = !Main.ME.options.textBackground;
            options.textBackground = v;
            return v;
        }, Main.ME.options.textBackground, function(v: Int): Void { Main.ME.options.textBackgroundColor = v; }, Main.ME.options.textBackgroundColor, this.scrollerFlow).needResize = true;
        if (Main.ME.options.textBackground) {
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U35_TEXT_BACKGROUND_OPACITY", null), function(v: Float): Void { Main.ME.options.textBackgroundAlpha = v; }, Main.ME.options.textBackgroundAlpha, 0.1, this.scrollerFlow, true);
        }
        super.addSeparator(GetText.inlineL113(Lang.t, "U35_ACCESS_SEPARATOR_INVERT", null), this.scrollerFlow);
        var invertPlayerMovement: String = GetText.inlineL113(Lang.t, "U35_INVERT_PLAYER_MOVEMENT", null);
        super.addToggleWidget(invertPlayerMovement, null, function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsInvertPlayerMovements: Bool = Main.ME.options.invertPlayerMovements;
            options.invertPlayerMovements = !optionsInvertPlayerMovements;
            return !optionsInvertPlayerMovements;
        }, Main.ME.options.invertPlayerMovements, this.scrollerFlow);
        var invertCamMovementTxt: String = GetText.inlineL113(Lang.t, "U35_INVERT_CAM_MOVEMENT", null);
        super.addToggleWidget(invertCamMovementTxt, null, function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsInvertCameraMovements: Bool = Main.ME.options.invertCameraMovements;
            options.invertCameraMovements = !optionsInvertCameraMovements;
            return !optionsInvertCameraMovements;
        }, Main.ME.options.invertCameraMovements, this.scrollerFlow);
        super.addSeparator(GetText.inlineL113(Lang.t, "U35_ACCESS_SEPARATOR_CAMERA", null), this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_ENABLE_SCREEN_SHAKE", null), GetText.inlineL113(Lang.t, "U29_ENABLE_SCREEN_SHAKE_DESC", null), function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsScreenShakes: Bool = Main.ME.options.screenShakes;
            options.screenShakes = !optionsScreenShakes;
            return !optionsScreenShakes;
        }, Main.ME.options.screenShakes, this.scrollerFlow);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U35_CAMERA_PLAYER_MOVEMENT_INFLUENCE", null), function(v: Float): Void { Main.ME.options.cameraPlayerMovementInfluence = v; }, Main.ME.options.cameraPlayerMovementInfluence, 0.1, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U35_CAMERA_COMBAT_INFLUENCE", null), function(v: Float): Void { Main.ME.options.cameraCombatInfluence = v; }, Main.ME.options.cameraCombatInfluence, 0.1, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U35_PLAYER_CAMERA_SPEED", null), function(v: Float): Void { Main.ME.options.playerCameraSpeed = v; }, Main.ME.options.playerCameraSpeed, 0.1, this.scrollerFlow, true, 0.5, 3.0, null);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U35_POI_CAMERA_SPEED", null), function(v: Float): Void { Main.ME.options.poiCameraSpeed = v; }, Main.ME.options.poiCameraSpeed, 0.1, this.scrollerFlow, true, 0.5, 3.0, null);
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_ACCESS_SEPARATOR_OUTLINES", null), this.scrollerFlow);
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_HERO_OUTLINE", null), GetText.inlineL113(Lang.t, "U29_HERO_OUTLINE_DESC", null), function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsOutlineHero: Bool = Main.ME.options.outlineHero;
            options.outlineHero = !optionsOutlineHero;
            if (pr.Game.ME != null && pr.Game.ME.hero != null) {
                if (Main.ME.options.outlineHero) {
                    pr.Game.ME.hero.enableOutline();
                } else {
                    pr.Game.ME.hero.disableOutline();
                }
            }
            return Main.ME.options.outlineHero;
        }, Main.ME.options.outlineHero, function(v: Int): Void {
            Main.ME.options.outlineHeroColor = v;
            if (pr.Game.ME != null && pr.Game.ME.hero != null) {
                pr.Game.ME.hero.setOutlineColor(-16777216 | v);
                pr.Game.ME.hero.enableOutline();
            }
        }, Main.ME.options.outlineHeroColor, this.scrollerFlow).needResize = true;
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_MOBS_OUTLINE", null), GetText.inlineL113(Lang.t, "U29_MOBS_OUTLINE_DESC", null), function(): Bool {
        Main.ME.options.outlineMobs = !Main.ME.options.outlineMobs;
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            { var rpEntities = pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 32068);
            this.toggleOutlineFor(rpEntities, Main.ME.options.outlineMobs, pr.Game.ME.curLevel.teamMob); }
        }
        return Main.ME.options.outlineMobs;
    }, Main.ME.options.outlineMobs, function(v: Int) {
        Main.ME.options.outlineMobsColor = v;
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            { var rpEntities = pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 32068);
            this.setOutlineColorFor(rpEntities, Main.ME.options.outlineMobsColor, pr.Game.ME.curLevel.teamMob); }
        }
    }, Main.ME.options.outlineMobsColor, this.scrollerFlow).needResize = true;
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_NPCS_OUTLINE", null), GetText.inlineL113(Lang.t, "U29_NPCS_OUTLINE_DESC", null), function(): Bool {
        Main.ME.options.outlineNPCs = !Main.ME.options.outlineNPCs;
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            var curLevel: pr.Level = pr.Game.ME.curLevel;
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 151);
            this.toggleOutlineFor(rpEntities, Main.ME.options.outlineNPCs, null); }
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 43886);
            this.toggleOutlineFor(rpEntities, Main.ME.options.outlineNPCs, null); }
        }
        return Main.ME.options.outlineNPCs;
    }, Main.ME.options.outlineNPCs, function(v: Int) {
        Main.ME.options.outlineNPCsColor = v;
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            var curLevel: pr.Level = pr.Game.ME.curLevel;
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 151);
            this.setOutlineColorFor(rpEntities, Main.ME.options.outlineNPCsColor, null); }
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 43886);
            this.setOutlineColorFor(rpEntities, Main.ME.options.outlineNPCsColor, null); }
        }
    }, Main.ME.options.outlineNPCsColor, this.scrollerFlow).needResize = true;
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_ACTIVES_OUTLINE", null), GetText.inlineL113(Lang.t, "U29_ACTIVES_OUTLINE_DESC", null), function(): Bool {
        Main.ME.options.outlineActives = !Main.ME.options.outlineActives;
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            var curLevel: pr.Level = pr.Game.ME.curLevel;
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 30318);
            this.toggleOutlineFor(rpEntities, Main.ME.options.outlineActives, null); }
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 48197);
            this.toggleOutlineFor(rpEntities, Main.ME.options.outlineActives, null); }
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 32068);
            this.toggleOutlineFor(rpEntities, Main.ME.options.outlineActives, pr.Game.ME.curLevel.teamHero); }
        }
        return Main.ME.options.outlineActives;
    }, Main.ME.options.outlineActives, function(v: Int) {
        Main.ME.options.outlineActivesColor = v;
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            var curLevel: pr.Level = pr.Game.ME.curLevel;
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 30318);
            this.setOutlineColorFor(rpEntities, Main.ME.options.outlineActivesColor, null); }
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 48197);
            this.setOutlineColorFor(rpEntities, Main.ME.options.outlineActivesColor, null); }
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 32068);
            this.setOutlineColorFor(rpEntities, Main.ME.options.outlineActivesColor, pr.Game.ME.curLevel.teamHero); }
        }
    }, Main.ME.options.outlineActivesColor, this.scrollerFlow).needResize = true;
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_PROJECTILES_OUTLINE", null), GetText.inlineL113(Lang.t, "U29_PROJECTILES_OUTLINE_DESC", null), function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsOutlineProjectiles: Bool = Main.ME.options.outlineProjectiles;
            options.outlineProjectiles = !optionsOutlineProjectiles;
            return !optionsOutlineProjectiles;
        }, Main.ME.options.outlineProjectiles, function(v: Int): Void { Main.ME.options.outlineProjectilesColor = v; }, Main.ME.options.outlineProjectilesColor, this.scrollerFlow).needResize = true;
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_SECRETS_OUTLINE", null), GetText.inlineL113(Lang.t, "U29_SECRETS_OUTLINE_DESC", null), function(): Bool {
        Main.ME.options.outlineSecrets = !Main.ME.options.outlineSecrets;
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            var curLevel: pr.Level = pr.Game.ME.curLevel;
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 9440);
            this.toggleOutlineFor(rpEntities, Main.ME.options.outlineSecrets, null); }
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 56837);
            this.toggleOutlineFor(rpEntities, Main.ME.options.outlineSecrets, null); }
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 48324);
            this.toggleOutlineFor(rpEntities, Main.ME.options.outlineSecrets, null); }
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 32866);
            this.toggleOutlineFor(rpEntities, Main.ME.options.outlineSecrets, null); }
        }
        return Main.ME.options.outlineSecrets;
    }, Main.ME.options.outlineSecrets, function(v: Int) {
        Main.ME.options.outlineSecretsColor = v;
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            var curLevel: pr.Level = pr.Game.ME.curLevel;
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 9440);
            this.setOutlineColorFor(rpEntities, Main.ME.options.outlineSecretsColor, null); }
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 56837);
            this.setOutlineColorFor(rpEntities, Main.ME.options.outlineSecretsColor, null); }
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 48324);
            this.setOutlineColorFor(rpEntities, Main.ME.options.outlineSecretsColor, null); }
            { var rpEntities = pr.Level.inlineL41(curLevel.entitiesByClass, 32866);
            this.setOutlineColorFor(rpEntities, Main.ME.options.outlineSecretsColor, null); }
        }
    }, Main.ME.options.outlineSecretsColor, this.scrollerFlow).needResize = true;
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U35_SPIKES_OUTLINE", null), GetText.inlineL113(Lang.t, "U35_SPIKES_OUTLINE_DESC", null), function(): Bool {
        Main.ME.options.outlineSpikes = !Main.ME.options.outlineSpikes;
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            { var rpEntities = pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 22462);
            this.toggleOutlineFor(rpEntities, Main.ME.options.outlineSpikes, null); }
        }
        return Main.ME.options.outlineSpikes;
    }, Main.ME.options.outlineSpikes, function(v: Int) {
        Main.ME.options.outlineSpikesColor = v;
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            { var rpEntities = pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 22462);
            this.setOutlineColorFor(rpEntities, Main.ME.options.outlineSpikesColor, null); }
        }
    }, Main.ME.options.outlineSpikesColor, this.scrollerFlow).needResize = true;
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_ACCESS_SEPARATOR_TIERS", null), this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_HUD_TIER_ICONS", null), null, function(): Bool {
            var options: std.Options = Main.ME.options;
            var optionsTierIcons: Bool = Main.ME.options.tierIcons;
            options.tierIcons = !optionsTierIcons;
            if (HUD != null && HUD.ME != null && pr.Game.ME.hero != null) {
                HUD.ME.refreshItems();
            }
            return Main.ME.options.tierIcons;
        }, Main.ME.options.tierIcons, this.scrollerFlow);
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_OVERRIDE_COLOR_{BRUTALITY@BR}_OPTION", null), null, function(): Bool {
            var options: std.Options = Main.ME.options;
            var v: Bool = !Main.ME.options.doOverrideBrutalityColor;
            options.doOverrideBrutalityColor = v;
            Text.applyTierColors();
            return v;
        }, Main.ME.options.doOverrideBrutalityColor, function(v: Int): Void {
            Main.ME.options.overrideBrutalityColor = v;
            Text.applyTierColors();
        }, Main.ME.options.overrideBrutalityColor, this.scrollerFlow).needResize = true;
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_OVERRIDE_COLOR_{TACTIC@TA}_OPTION", null), null, function(): Bool {
            var options: std.Options = Main.ME.options;
            var v: Bool = !Main.ME.options.doOverrideTacticColor;
            options.doOverrideTacticColor = v;
            Text.applyTierColors();
            return v;
        }, Main.ME.options.doOverrideTacticColor, function(v: Int): Void {
            Main.ME.options.overrideTacticColor = v;
            Text.applyTierColors();
        }, Main.ME.options.overrideTacticColor, this.scrollerFlow).needResize = true;
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_OVERRIDE_COLOR_{SURVIVAL@SU}_OPTION", null), null, function(): Bool {
            var options: std.Options = Main.ME.options;
            var v: Bool = !Main.ME.options.doOverrideSurvivalColor;
            options.doOverrideSurvivalColor = v;
            Text.applyTierColors();
            return v;
        }, Main.ME.options.doOverrideSurvivalColor, function(v: Int): Void {
            Main.ME.options.overrideSurvivalColor = v;
            Text.applyTierColors();
        }, Main.ME.options.overrideSurvivalColor, this.scrollerFlow).needResize = true;
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_ACCESS_SEPARATOR_TEXTS", null), this.scrollerFlow);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_ITEM_NAME_TEXTS_SIZE_NAME", null), function(v: Float): Void { Main.ME.options.itemNameTextScale = v; }, Main.ME.options.itemNameTextScale, 0.1, this.scrollerFlow, true, 1.0, 1.5, null);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_ITEM_DESC_TEXTS_SIZE_NAME", null), function(v: Float): Void { Main.ME.options.itemDescTextScale = v; }, Main.ME.options.itemDescTextScale, 0.1, this.scrollerFlow, true, 1.0, 2.0, null);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_DIALOGUE_TEXTS_SIZE_NAME", null), function(v: Float): Void { Main.ME.options.dialogueTextScale = v; }, Main.ME.options.dialogueTextScale, 0.1, this.scrollerFlow, true, 1.0, 2.0, null);
        this.scrollerFlow.reflow();
    }

    public function toggleOutlineFor(entities: Array<Entity>, toggle: Bool, team: tool.Team): Void {
        for (ent in entities) {
            if (team != null && ent._team != team) {
                continue;
            }
            if (toggle) {
                ent.enableOutline();
            } else {
                ent.disableOutline();
            }
        }
    }

    public function setOutlineColorFor(entities: Array<Entity>, color: Int, team: tool.Team): Void {
        for (ent in entities) {
            if (team != null && ent._team != team) {
                continue;
            }
            ent.setOutlineColor(-16777216 | color);
        }
    }

    public function particleLimiterChanged(value: Float): Void {
        Main.ME.options.particleLimiterValue = value;
        var pct: Float = value * 100.0;
        var pct2: Int = Std.int(pct);
        var passBlockValues: Array<Int>;
        switch (pct2) {
            case 0:
                var bytes: hl.Bytes = new hl.Bytes(8);
                bytes.setI32(0 << 2, 0);
                bytes.setI32(0 + 1 << 2, 1);
                passBlockValues = cast hl.types.ArrayBase.allocI32(bytes, 2);
            case 10:
                var bytes2: hl.Bytes = new hl.Bytes(8);
                bytes2.setI32(0 << 2, 1);
                bytes2.setI32(0 + 1 << 2, 9);
                passBlockValues = cast hl.types.ArrayBase.allocI32(bytes2, 2);
            case 20:
                var bytes3: hl.Bytes = new hl.Bytes(8);
                bytes3.setI32(0 << 2, 1);
                bytes3.setI32(0 + 1 << 2, 4);
                passBlockValues = cast hl.types.ArrayBase.allocI32(bytes3, 2);
            case 30:
                var bytes4: hl.Bytes = new hl.Bytes(8);
                bytes4.setI32(0 << 2, 3);
                bytes4.setI32(0 + 1 << 2, 7);
                passBlockValues = cast hl.types.ArrayBase.allocI32(bytes4, 2);
            case 40:
                var bytes5: hl.Bytes = new hl.Bytes(8);
                bytes5.setI32(0 << 2, 2);
                bytes5.setI32(0 + 1 << 2, 3);
                passBlockValues = cast hl.types.ArrayBase.allocI32(bytes5, 2);
            case 50:
                var bytes6: hl.Bytes = new hl.Bytes(8);
                bytes6.setI32(0 << 2, 1);
                bytes6.setI32(0 + 1 << 2, 1);
                passBlockValues = cast hl.types.ArrayBase.allocI32(bytes6, 2);
            case 60:
                var bytes7: hl.Bytes = new hl.Bytes(8);
                bytes7.setI32(0 << 2, 3);
                bytes7.setI32(0 + 1 << 2, 2);
                passBlockValues = cast hl.types.ArrayBase.allocI32(bytes7, 2);
            case 70:
                var bytes8: hl.Bytes = new hl.Bytes(8);
                bytes8.setI32(0 << 2, 7);
                bytes8.setI32(0 + 1 << 2, 3);
                passBlockValues = cast hl.types.ArrayBase.allocI32(bytes8, 2);
            case 80:
                var bytes10: hl.Bytes = new hl.Bytes(8);
                bytes10.setI32(0 << 2, 4);
                bytes10.setI32(0 + 1 << 2, 1);
                passBlockValues = cast hl.types.ArrayBase.allocI32(bytes10, 2);
            case 90:
                var bytes11: hl.Bytes = new hl.Bytes(8);
                bytes11.setI32(0 << 2, 9);
                bytes11.setI32(0 + 1 << 2, 1);
                passBlockValues = cast hl.types.ArrayBase.allocI32(bytes11, 2);
            case 100:
                var bytes12: hl.Bytes = new hl.Bytes(8);
                bytes12.setI32(0 << 2, 1);
                bytes12.setI32(0 + 1 << 2, 0);
                passBlockValues = cast hl.types.ArrayBase.allocI32(bytes12, 2);
            default:
                var bytes9: hl.Bytes = new hl.Bytes(8);
                bytes9.setI32(0 << 2, 1);
                bytes9.setI32(0 + 1 << 2, 0);
                passBlockValues = cast hl.types.ArrayBase.allocI32(bytes9, 2);
        }
        Main.ME.options.particleLimiterPass = passBlockValues[0];
        Main.ME.options.particleLimiterBlock = passBlockValues[1];
    }

    public function showSound(): Void {
        super.createScroller(0.0);
        Audio.ME.fadeModalEffect(0.0);
        this.title.set_text(GetText.inlineL113(Lang.t, "SONS", null));
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Muet", null), null, function(): Bool { return Main.ME.options.mute = !Main.ME.options.mute; }, Main.ME.options.mute, this.scrollerFlow);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "Volume Principal", null), function(v): Void { Main.ME.options.masterVolume = v; }, Main.ME.options.masterVolume, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "Volume Musique", null), function(v): Void { Main.ME.options.musicVolume = v; }, Main.ME.options.musicVolume, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "Volume Effets", null), function(v): Void { Main.ME.options.sfxVolume = v; }, Main.ME.options.sfxVolume, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "Volume Ambiance", null), function(v): Void { Main.ME.options.ambientVolume = v; }, Main.ME.options.ambientVolume, this.scrollerFlow, true);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Play shop music || Shop music option", null), GetText.inlineL113(Lang.t, "Entering a shop interrupts the biome's music.", null), function(): Bool { return Main.ME.options.playShopMusic = !Main.ME.options.playShopMusic; }, Main.ME.options.playShopMusic, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U28_PLAY_ELEVATOR_MUSIC || Elevator music option", null), GetText.inlineL113(Lang.t, "U28_PLAY_ELEVATOR_MUSIC_DESC", null), function(): Bool { return Main.ME.options.playElevatorMusic = !Main.ME.options.playElevatorMusic; }, Main.ME.options.playElevatorMusic, this.scrollerFlow);
        var alternativeMusicName: String = GetText.inlineL113(Lang.t, "Bandes-sons alternatives", null);
        if (this.pauseUI == null) {
            super.addSimpleWidget(alternativeMusicName, GetText.inlineL113(Lang.t, "Choisissez le style musical de la bande-son.", null), () -> this.setSection(OptionsSection.S_Music), 5, this.scrollerFlow);
        } else {
            var text: Text = new Text(null, true, null);
            text.set_text(alternativeMusicName);
            text.set_textColor(11184810);
            this.scrollerFlow.addChild(text);
            var v02: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftSub") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "op_paddingLeftSub";
            }
            var value: Float = cast(v02, Float) * 0.01;
            var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var customStageWidth2: Float = customStageWidth;
            var paddingLeft: Int = Std.int(value * customStageWidth2);
            this.scrollerFlow.getProperties(text).paddingLeft = paddingLeft;
            this.addForbiddenAlertText(GetText.inlineL113(Lang.t, "Le changement de bande-son n'est possible qu'à l'écran titre.", null));
        }
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_SOUND_SEPARATOR_ADVANCED", null), this.scrollerFlow);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "U29_SFX_VOLUMES_OPTIONS", null), null, () -> this.setSection(OptionsSection.S_SfxVol), this.scrollerFlow);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "U29_SFX_ADVANCED_OPTIONS", null), null, () -> this.setSection(OptionsSection.S_SfxAdv), this.scrollerFlow);
        super.updateScroller();
    }

    public function showMusic(): Void {
        var customStageWidth: Int;
        var customStageWidth2: Int;
        var flag: Bool;
        var get2: String;
        var get3: String;
        var fn: (Void -> Void);
        var flag2: Bool;
        var flow: h2d.Flow;
        this.title.set_text(GetText.inlineL113(Lang.t, "BANDES-SONS ALTERNATIVES", null));
        if (this.pauseUI != null) {
            var text: Text = new Text(null, true, null);
            text.set_text(GetText.inlineL113(Lang.t, "Le changement de bande-son n'est possible qu'à l'écran titre.", null));
            text.set_textColor(cast(Text.COLORS.get("MI"), Int));
            this.mainFlow.addChild(text);
            var layoutKey_1: String = "op_paddingLeftSub";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey_1) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey_1;
            }
            var value: Float = cast(v02, Float) * 0.01;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                customStageWidth = hxd.Window.getInstance().get_width();
            }
            var customStageWidth3: Float = customStageWidth;
            var paddingLeft: Int = Std.int(value * customStageWidth3);
            this.mainFlow.getProperties(text).paddingLeft = paddingLeft;
            return;
        }
        var t: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Choisissez le style musical de la bande-son.", null), Text.COLORS.get("ST"), true, this.mainFlow);
        var layoutKey_2: String = "op_paddingLeftSub";
        var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey_2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey_2;
        }
        var value2: Float = cast(v03, Float) * 0.01;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth2 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth2 = hxd.Window.getInstance().get_width();
        }
        var customStageWidth4: Float = customStageWidth2;
        var paddingLeft2: Int = Std.int(value2 * customStageWidth4);
        this.mainFlow.getProperties(t).paddingLeft = paddingLeft2;
        var changeMusic: ((String) -> Void) = function(k: String): Void {
            var refresh: Bool = Main.ME.options.get_musicKind() != k;
            Main.ME.options.set_musicKind(k);
            if (TitleScreen.ME != null && TitleScreen.ME.titleScreenBg != null) {
                TitleScreen.ME.refreshMusic(k);
            }
            if (refresh) {
                tool.MusicManager.refreshMusic();
            }
        };
        var needScroller: Bool = (cast Data.musicPack.all : Array<{ var description: String; var dlc: String; var folderName: String; var id: String; var name: String; var tile: Rows.ItemRowIcon; }>).length > 5;
        if (needScroller) {
            super.createScroller(1.0);
        }
        var rtIterator2813Rows: Array<{ var description: String; var dlc: String; var folderName: String; var id: String; var name: String; var tile: Rows.ItemRowIcon; }> = cast Data.musicPack.all;
        var rtIterator2813Index: Int = 0;
        while (rtIterator2813Index < rtIterator2813Rows.length) {
            var pack = rtIterator2813Rows[rtIterator2813Index++];
            var packDlc: String = pack.dlc;
            if (packDlc != null) {
                var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(packDlc);
                if (tool.DLC.installMaskCacheDirty) {
                    var installMask: Int = 0;
                    var n: Int = 1;
                    for (allEnum in Type.allEnums(tool.DLCId)) {
                        if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                            installMask = installMask | n;
                        }
                        n = n << 1;
                    }
                    tool.DLC.installMask = installMask;
                    tool.DLC.installMaskCacheDirty = false;
                }
                switch (enumFromCdbId) {
                    case RiseOfTheGiant:
                        flag = tool.DLC.installMask & 1 != 0;
                    case BadSeed:
                        flag = tool.DLC.installMask & 2 != 0;
                    case FatalFalls:
                        flag = tool.DLC.installMask & 4 != 0;
                    case TheQueenAndTheSea:
                        flag = tool.DLC.installMask & 8 != 0;
                    case Purple:
                        flag = tool.DLC.installMask & 16 != 0;
                }
            } else {
                flag = true;
            }
            if (flag) {
                super.addRadioWidget(Lang.t.get(pack.name, null), Lang.t.get(pack.description, null), changeMusic.bind(pack.id), Main.ME.options.get_musicKind() == pack.id, (needScroller ? this.scrollerFlow : null));
            }
        }
    }

    public function showSfxVolumes(): Void {
        super.createScroller(0.0);
        this.title.set_text(GetText.inlineL113(Lang.t, "U26_SFX_VOLUMES_MENU", null));
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_ACTIVES_VOLUME", null), function(v): Void { Main.ME.options.sfxActVolume = v; }, Main.ME.options.sfxActVolume, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_MOBS_VOLUME", null), function(v): Void { Main.ME.options.sfxEnmVolume = v; }, Main.ME.options.sfxEnmVolume, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_ENVIRONMENT_VOLUME", null), function(v): Void { Main.ME.options.sfxEnvVolume = v; }, Main.ME.options.sfxEnvVolume, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_HERO_VOLUME", null), function(v): Void { Main.ME.options.sfxHeroVolume = v; }, Main.ME.options.sfxHeroVolume, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_INTERACTIVES_VOLUME", null), function(v): Void { Main.ME.options.sfxInterVolume = v; }, Main.ME.options.sfxInterVolume, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_NPC_VOLUME", null), function(v): Void { Main.ME.options.sfxNpcVolume = v; }, Main.ME.options.sfxNpcVolume, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_WEAPONS_VOLUME", null), function(v): Void { Main.ME.options.sfxWeapVolume = v; }, Main.ME.options.sfxWeapVolume, this.scrollerFlow, true);
        super.updateScroller();
    }

    public function showSfxAdvanced(): Void {
        this.title.set_text(GetText.inlineL113(Lang.t, "U26_ADVANCED_SFX_MENU", null));
        var localBG: h2d.Graphics = super.createScroller(0.0);
        var sfxReductionOptions: Array<String> = [
            GetText.inlineL113(Lang.t, "U29_SFX_REDUC_DISABLED", null),
            GetText.inlineL113(Lang.t, "U29_SFX_REDUC_LOW", null),
            GetText.inlineL113(Lang.t, "U29_SFX_REDUC_MIDDLE", null),
            GetText.inlineL113(Lang.t, "U29_SFX_REDUC_HIGH", null)
        ];
        super.addListWidget(GetText.inlineL113(Lang.t, "U29_SFX_REDUCTION_WIDGET", null), GetText.inlineL113(Lang.t, "U29_SFX_REDUCTION_WIDGET_DESC", null), function(v: Int): Void {
            Main.ME.options.sfxThresholdId = v;
            if (v == 0) {
                Main.ME.options.sfxThreshold = -1;
            } else if (v == 1) {
                Main.ME.options.sfxThreshold = 12;
            } else if (v == 2) {
                Main.ME.options.sfxThreshold = 9;
            } else if (v == 3) {
                Main.ME.options.sfxThreshold = 6;
            }
        }, Main.ME.options.sfxThresholdId, sfxReductionOptions.length, sfxReductionOptions, this.scrollerFlow);
        var sfxPrioritiesOptions: Array<String> = [
            GetText.inlineL113(Lang.t, "U29_SFX_DEFAULT_PRIO", null),
            GetText.inlineL113(Lang.t, "U29_SFX_CUSTOM_PRIO", null)
        ];
        super.addListWidget(GetText.inlineL113(Lang.t, "U29_SFX_PRIO_PRESET", null), GetText.inlineL113(Lang.t, "U29_SFX_PRIO_PRESET_DESC", null), function(v: Int) {
        Main.ME.options.sfxPrioPresetId = v;
        this.onResize();
    }, Main.ME.options.sfxPrioPresetId, sfxPrioritiesOptions.length, sfxPrioritiesOptions, this.scrollerFlow);
        if (Main.ME.options.sfxPrioPresetId == sfxPrioritiesOptions.length - 1) {
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_ACTIVES_PRIORITY", null), function(v: Float): Void { Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxActPriority = v / 10.0; }, Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxActPriority * 10.0, 1.0, this.scrollerFlow, false, true, 0.0, 10.0, null);
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_MOBS_PRIORITY", null), function(v: Float): Void { Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxEnmPriority = v / 10.0; }, Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxEnmPriority * 10.0, 1.0, this.scrollerFlow, false, true, 0.0, 10.0, null);
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_ENVIRONMENT_PRIORITY", null), function(v: Float): Void { Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxEnvPriority = v / 10.0; }, Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxEnvPriority * 10.0, 1.0, this.scrollerFlow, false, true, 0.0, 10.0, null);
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_HERO_PRIORITY", null), function(v: Float): Void { Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxHeroPriority = v / 10.0; }, Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxHeroPriority * 10.0, 1.0, this.scrollerFlow, false, true, 0.0, 10.0, null);
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_INTERACTIVES_PRIORITY", null), function(v: Float): Void { Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxInterPriority = v / 10.0; }, Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxInterPriority * 10.0, 1.0, this.scrollerFlow, false, true, 0.0, 10.0, null);
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_NPC_PRIORITY", null), function(v: Float): Void { Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxNpcPriority = v / 10.0; }, Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxNpcPriority * 10.0, 1.0, this.scrollerFlow, false, true, 0.0, 10.0, null);
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_WEAPONS_PRIORITY", null), function(v: Float): Void { Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxWeapPriority = v / 10.0; }, Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].sfxWeapPriority * 10.0, 1.0, this.scrollerFlow, false, true, 0.0, 10.0, null);
            super.addSimpleWidget(GetText.inlineL113(Lang.t, "U29_DEFAULT_SFX_PRIORITIES", null), null, function() {
        Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId].reset();
        this.onResize();
    }, this.scrollerFlow);
        }
        super.updateScroller();
        this.sliderScroller.set_visible(this.boxScroller.set_visible(localBG.set_visible(this.scrollerFlow.get_outerHeight() > this.cbmpScroller.height)));
    }

    public function showLang(): Void {
        var customStageWidth: Int;
        Lang.init();
        this.title.set_text(GetText.inlineL113(Lang.t, "LANGUE", null));
        if (this.pauseUI != null) {
            var text: Text = new Text(null, true, null);
            text.set_text(GetText.inlineL113(Lang.t, "Le changement de langue n'est possible qu'à l'écran titre.", null));
            text.set_textColor(cast(Text.COLORS.get("MI"), Int));
            this.mainFlow.addChild(text);
            var v02: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftSub") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "op_paddingLeftSub";
            }
            var value: Float = cast(v02, Float) * 0.01;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                customStageWidth = hxd.Window.getInstance().get_width();
            }
            var customStageWidth2: Float = customStageWidth;
            var paddingLeft: Int = Std.int(value * customStageWidth2);
            this.mainFlow.getProperties(text).paddingLeft = paddingLeft;
            return;
        }
        var localBG: h2d.Graphics = super.createScroller(1.0);
        for (lg in Lang.LANGS) {
            super.addRadioLangWidget(this.scrollerFlow, Std.string(lg.name), lg.id, Lang.LANG != lg.id, lg.chars);
        }
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "Télécharger une autre langue", null), null, () -> Main.openURL("https://steamcommunity.com/workshop/browse/?appid=588650&section=readytouseitems&requiredtags%5B%5D=language"), 0, null);
        super.updateScroller();
        this.sliderScroller.set_visible(this.boxScroller.set_visible(localBG.set_visible(this.scrollerFlow.get_outerHeight() > this.cbmpScroller.height)));
    }

    public function showFood(): Void {
        var customStageWidth: Int;
        this.title.set_text(GetText.inlineL113(Lang.t, "RÉGIME ALIMENTAIRE", null));
        var t: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Vous pouvez modifier l'aspect des aliments trouvés en jeu. Ce changement n'est qu'esthétique.", null), Text.COLORS.get("ST"), true, this.mainFlow);
        var v02: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftSub") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "op_paddingLeftSub";
        }
        var value: Float = cast(v02, Float) * 0.01;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        var customStageWidth2: Float = customStageWidth;
        var paddingLeft: Int = Std.int(value * customStageWidth2);
        this.mainFlow.getProperties(t).paddingLeft = paddingLeft;
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Omnivore", null), GetText.inlineL113(Lang.t, "Randomize the appearance of food in your runs. You know what they say about a balanced diet.", null), function(): Void {
            var options: std.Options = Main.ME.options;
            var random: FoodKind = FoodKind.Random;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options.foodKind = (Reflect.field(meta, Std.string(random)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Random, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Carnivore", null), null, function(): Void {
            var options: std.Options = Main.ME.options;
            var random: FoodKind = FoodKind.Carnivorous;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options.foodKind = (Reflect.field(meta, Std.string(random)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Carnivorous, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Castlevaniesque", null), null, function(): Void {
            var options: std.Options = Main.ME.options;
            var random: FoodKind = FoodKind.Castlevanious;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options.foodKind = (Reflect.field(meta, Std.string(random)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Castlevanious, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Végétarien", null), null, function(): Void {
            var options: std.Options = Main.ME.options;
            var random: FoodKind = FoodKind.Vegetarian;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options.foodKind = (Reflect.field(meta, Std.string(random)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Vegetarian, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Frugivore", null), null, function(): Void {
            var options: std.Options = Main.ME.options;
            var random: FoodKind = FoodKind.Frugivore;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options.foodKind = (Reflect.field(meta, Std.string(random)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Frugivore, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Monstrueux", null), null, function(): Void {
            var options: std.Options = Main.ME.options;
            var random: FoodKind = FoodKind.Monstrous;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options.foodKind = (Reflect.field(meta, Std.string(random)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Monstrous, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Baguette", null), null, function(): Void {
            var options: std.Options = Main.ME.options;
            var random: FoodKind = FoodKind.Baguette;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options.foodKind = (Reflect.field(meta, Std.string(random)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Baguette, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Half-Life", null), null, function(): Void {
            var options: std.Options = Main.ME.options;
            var random: FoodKind = FoodKind.HalfLife;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options.foodKind = (Reflect.field(meta, Std.string(random)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.HalfLife, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Cheese", null), null, function(): Void {
            var options: std.Options = Main.ME.options;
            var random: FoodKind = FoodKind.Cheese;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options.foodKind = (Reflect.field(meta, Std.string(random)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Cheese, null);
    }

    public function showMods(): Void {
        var localBG: h2d.Graphics = super.createScroller(1.0);
        var modStates: Array<tool.mod.ModManager.ModState> = cast tool.mod.ModManager.instance.getMods();
        this.title.set_text(GetText.inlineL113(Lang.t, "MODS", null));
        var text: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Les nouveaux abonnement de mod peuvent mettre un peu de temps à s'afficher ici.", null), Text.COLORS.get("ST"), true, this.mainFlow);
        text.set_maxWidth(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) : Int));
        text.set_textAlign(h2d.Text.Align.Center);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Aucun", null), null, function(): Void { this.activatedMods = ([] : Array<haxe.Int64>); }, this.activatedMods.length == 0, this.scrollerFlow);
        for (modState in modStates) {
            var index: Int;
            index = 0;
            while (true) {
                var flag: Bool;
                if (index < this.activatedMods.length) {
                    var activatedMod: haxe.Int64;
                    activatedMod = this.activatedMods[index];
                    var int: haxe.Int64;
                    int = (modState.item.id : UID).getInt64();
                    flag = activatedMod.high != int.high || activatedMod.low != int.low;
                } else {
                    flag = false;
                }
                if (!flag) {
                    break;
                }
                index++;
            }
            var enable: Bool;
            enable = index < this.activatedMods.length;
            var untranslated: String;
            untranslated = Lang.t.untranslated(modState.name);
            var inlineL113: String = enable || modState.isCompatibleWith(cast this.activatedMods) ? (modState.shouldWarn ? GetText.inlineL113(Lang.t, "Attention, ce mod peut débloquer certains objets automatiquement.", null) : null) : GetText.inlineL113(Lang.t, "Ce mod n'est pas compatible avec ceux déjà activés", null);
            var fn: (Void -> Bool);
            fn = () -> {
        var activatedMods2: Array<haxe.Int64>;
        var flag2: Bool;
        if (enable) {
            var index: Int = 0;
            while (true) {
                activatedMods2 = this.activatedMods;
                if (index < activatedMods2.length) {
                    var activatedMod2 = this.activatedMods[index];
                    var int64 = (modState.item.id : UID).getInt64();
                    flag2 = activatedMod2.high != int64.high || activatedMod2.low != int64.low;
                } else {
                    flag2 = false;
                }
                if (!flag2) {
                    break;
                }
                index++;
            }
            var activatedMods3: Array<haxe.Int64> = this.activatedMods;
            if (index < activatedMods3.length) {
                this.activatedMods.splice(index, 1);
            }
        } else {
            if (modState.isCompatibleWith(cast this.activatedMods)) {
                this.activatedMods.push((modState.item.id : UID).getInt64());
                this.onResize();
                return true;
            }
        }
        this.onResize();
        return false;
    };
            var tw: OptionWidget;
            tw = super.addToggleWidget(untranslated, inlineL113, fn, enable, this.scrollerFlow);
            if (!this.cd.fastCheck.exists(306184192) && modState.activated) {
                this.curWidgetId = this.widgets.indexOf(tw, null);
            }
        }
        var cd2: Cooldown = this.cd;
        cd2._setCd(306184192, 99999.0 * this.cd.baseFps, false, null);
        super.updateScroller();
        this.sliderScroller.set_visible(this.boxScroller.set_visible(localBG.set_visible(this.scrollerFlow.get_outerHeight() > this.cbmpScroller.height)));
    }

    public function showCredits(): Void {
        this.title.set_text(GetText.inlineL113(Lang.t, "CREDITS", null));
        {
            var mainFlow: h2d.Flow = this.mainFlow;
            var bg2: BG = this.bg;
            var str: String = (bg2.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v02: Null<Float> = (cast Data.gui.byId.get(str) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + str;
            }
            var process2: Process = bg2.process;
            var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var pixelScale: Float = this.get_pixelScale();
            var y: Float = cast(v02, Float) * 0.01 * customStageHeight + Std.int(pixelScale);
            mainFlow.y = y;
        }
        this.mainFlow.set_verticalSpacing(0);
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value:Float = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) - this.mainFlow.y;
        var maskHeight:Float = value;
        var bg3: BG = this.bg;
        var str2: String = (bg3.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v06: Null<Float> = (cast Data.gui.byId.get(str2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + str2;
        }
        var process3: Process = bg3.process;
        {
            var value2: Float = cast(v06, Float) * 0.01 * (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            maskHeight -= value2;
            this.cbmpScroller=new h2d.Mask(customStageWidth,Std.int(maskHeight),null);
        }
        this.mainFlow.addChild(this.cbmpScroller);
        var interactive: h2d.Interactive = new h2d.Interactive(this.cbmpScroller.width, this.cbmpScroller.height, this.cbmpScroller, null);
        var bg: h2d.Graphics = new h2d.Graphics(this.cbmpScroller);
        bg.beginFill(0, 0.2);
        bg.drawRect(0.0, 0.0, this.cbmpScroller.width, this.cbmpScroller.height);
        bg.endFill();
        this.creditsFlow = new h2d.Flow(this.cbmpScroller);
        this.creditsFlow.set_paddingLeft(Std.int(this.get_pixelScale() * 20.0));
        this.creditsFlow.set_paddingBottom(Std.int(this.get_pixelScale() * 5.0));
        this.creditsFlow.set_isVertical(false);
        this.creditsFlow.set_verticalAlign(h2d.Flow.FlowAlign.Top);
        var f: h2d.Flow = new h2d.Flow(this.creditsFlow);
        f.set_minWidth(f.set_maxWidth(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) >> 1)));
        f.set_isVertical(true);
        var ctlKey3246 = "op_paddingLeftSub";
        var v03: Null<Float> = (cast Data.gui.byId.get(ctlKey3246) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + ctlKey3246;
        }
        var value3: Float = cast(v03, Float) * 0.01;
        f.set_paddingLeft(Std.int(value3 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.5));
        f.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        Assets.makeText(Lang.t.untranslated("Motion Twin"), null, true, f);
        Assets.makeText("Sébastien \"deepnight\" BÉNARD", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Mathieu \"Looping\" CAPDEGELLE", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Gwenaël \"Gwenichou\" MASSÉ", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Pascal \"Skool\" PÉRIDONT", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Mathieu \"Tipyx\" PISTOL", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Christophe \"Quittouff\" RAUTOU", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Noémie \"Grouny\" SZMRZSIK-COHARD", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Thomas \"Carduus\" VASSEUR", Text.COLORS.get("ST"), true, f);
        f.addSpacing(Std.int(this.get_pixelScale() * 10.0));
        Assets.makeText(GetText.inlineL113(Lang.t, "Son et Musique", null), null, true, f);
        Assets.makeText("Yoann \"Valmont\" LAULAN", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Thomas \"RaisetheDead\" Chastagnol", Text.COLORS.get("ST"), true, f);
        f.addSpacing(Std.int(this.get_pixelScale() * 10.0));
        Assets.makeText("Evil Empire", null, true, f);
        Assets.makeText("Valentin \"Valeze\" BETRANCOURT", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Joan \"Noja\" BLACHÈRE", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Maxime \"Mante\" BONIN", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Marcus \"Solecenso\" BOURGUET", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Sébastien \"Kelda\" BUTOR", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Kévin \"MrTitoo\" CADARS", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Marine \"CatLady\" CARIO", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Alexandre \"RedFox\" CHAMOY", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Damien \"clerg0\" CLERGEAUD", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Suzanne \"Niwuka\" DANG", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Arthur \"Tapmol\" DÉCAMP", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Marc \"Teddy Beer\" DESCOURTIS", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Guillaume \"Bibu\" DOR", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Yoann \"TurboPleutre\" D’ORLANDI", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Sophie \"Dabbing Unicorn\" DOSIERE", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Bérenger \"Monsieur Mit\" DUPRÉ", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Dylan \"Zeug\" EURLINGS", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Steve \"Buzzard\" FILBY", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Adrien \"MadEwink\" FLORIANT", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Sébastien \"Gatlink\" GATTY", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Matt \"matt_ee\" HOUGHTON", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Corentin \"Amae\" JACOLOT", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Iliyas \"poppij\" JORIO", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Jérémie \"Early Melon\" KLEMKE", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Uriel \"Fog Ryû\" LACROIX", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Benjamin \"indie_Ben\" LAULAN", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Théophile \"LapinLambda\" LECROART", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Steve \"Annecy\" LEJEUNE", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Léandre \"Youkool\" LE POLLES--POTIN", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Autumn \"Bugsy\" MACKEY", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Dyn \"Midnight\" MORDACHE", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Aurélien \"Nucreum\" NICOLEAU", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Madeline \"VoLo\" PANAK", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Nolwenn \"BAFRATOR\" PETEREAU", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Thomas \"Kiroukou\" PFEIFFER", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Orso \"Orsopidou\" PHILIPPONNAT", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Guillaume \"Oriik\" QUINIOU", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Aurore \"Goupil\" SOLÉ", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Maxime \"Maxime TAISANT\" TAISANT", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Dylan \"DxW\" WALKER", Text.COLORS.get("ST"), true, f);
        Assets.makeText("Xin \"XYZ\" YANG", Text.COLORS.get("ST"), true, f);
        f.reflow();
        var thanks = new h2d.Flow(this.creditsFlow);
        thanks.set_isVertical(true);
        thanks.set_minWidth(thanks.set_maxWidth(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) >> 1)));
        var ctlKey8907 = "op_paddingLeftSub";
        var v04: Null<Float> = (cast Data.gui.byId.get(ctlKey8907) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + ctlKey8907;
        }
        var value4: Float = cast(v04, Float) * 0.01;
        thanks.set_paddingRight(Std.int(value4 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.5));
        thanks.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        Assets.makeText(GetText.inlineL113(Lang.t, "Remerciements", null), null, true, thanks);
        var zzSmooth0: Null<Bool> = null;
        var cncLogo: HSprite = new HSprite(Assets.ui, "logoCNC", 0);
        if (thanks != null) {
            thanks.addChild(cncLogo);
        }
        var cncLogoPivot: SpritePivot = cncLogo.pivot;
        cncLogoPivot.centerFactorX = 0.0;
        cncLogoPivot.centerFactorY = 0.0;
        cncLogoPivot.usingFactor = true;
        cncLogoPivot.isUndefined = false;
        if (zzSmooth0 != null) {
            cncLogo.smooth = zzSmooth0;
        }
        cncLogo.smooth = true;
        var scaleX: Float = this.get_pixelScale() * 0.4;
        cncLogo.scaleX = scaleX;
        cncLogo.scaleY = scaleX;
        Assets.makeText(GetText.inlineL113(Lang.t, "Avec la participation du FAJV grâce au Centre National du Cinéma et de l'Image Animé et le Ministère de l'Économie, de l'Industrie et du Numérique.", null), Text.COLORS.get("ST"), true, thanks);
        thanks.addSpacing(Std.int(this.get_pixelScale() * 10.0));
        Assets.makeText(GetText.inlineL113(Lang.t, "Un grand merci aux joueurs nous ayant aidé à améliorer le jeu durant l'Accès Anticipé, ainsi qu'à Jérémy VITRY, Alexis RIVES, Derek LIEU, Bastien SANCHEZ, et David FJALARSSON.", null), Text.COLORS.get("ST"), true, thanks);
        thanks.addSpacing(Std.int(this.get_pixelScale() * 10.0));
        Assets.makeText(GetText.inlineL113(Lang.t, "Nous remercions aussi chaleureusement nos amis et nos familles pour leur soutien tout au long de cette aventure !", null), Text.COLORS.get("ST"), true, thanks);
        this.widgetsHorizontal = true;
        this.mainFlow.addSpacing(Std.int(this.get_pixelScale() * 5.0));
        {
            var logos = new h2d.Flow(this.mainFlow);
            logos.set_paddingLeft(Std.int(this.get_pixelScale() * 20.0));
            logos.set_minWidth((((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) : Int));
            logos.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
            logos.set_horizontalSpacing(Std.int(this.get_pixelScale() * 10.0));
            var createWidgetLogo = function(this_:String, text:String, idImg:String):Void {
                var ow: OptionWidget = new OptionWidget(this, logos);
                ow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                this.widgets.push(ow);
                var zzSmooth2: Null<Bool> = null;
                var fbLogo: HSprite = new HSprite(Assets.ui, text, 0);
                if (ow != null) {
                    ow.addChild(fbLogo);
                }
                var fbLogoPivot: SpritePivot = fbLogo.pivot;
                fbLogoPivot.centerFactorX = 0.0;
                fbLogoPivot.centerFactorY = 0.0;
                fbLogoPivot.usingFactor = true;
                fbLogoPivot.isUndefined = false;
                if (zzSmooth2 != null) {
                    fbLogo.smooth = zzSmooth2;
                }
                var pixelScale: Float = this.get_pixelScale();
                fbLogo.scaleX = pixelScale;
                fbLogo.scaleY = pixelScale;
                ow.set_paddingLeft(0);
                var text1: Text = Assets.makeText(this_, null, true, ow);
                ow.onValidate = () -> Main.openURL(idImg);
                ow.getGlobalX = () -> this.selection.parent.globalToLocal(text1.localToGlobal(null)).x;
                ow.getGlobalY = () -> this.selection.parent.globalToLocal(text1.localToGlobal(null)).y;
                var selection: HSprite = this.selection;
                var iPoint: h2d.col.IPoint;
                if (!selection.destroyed && selection.lib != null && selection.groupName != null && selection.frameData != null) {
                    var frameData: FrameData = selection.frameData;
                    selection.rawTile.setPosition(frameData.x, frameData.y);
                    selection.rawTile.setSize(frameData.wid, frameData.hei);
                    var realX2: Float = frameData.realX;
                    var realY2: Float = frameData.realY;
                    var realWid: Float = frameData.realWid;
                    var realHei: Float = frameData.realHei;
                    iPoint = new h2d.col.IPoint();
                    var p228 = selection.pivot;
                    if (!p228.isUndefined && !p228.usingFactor) {
                        iPoint.x = -Std.int(selection.pivot.coordX + realX2);
                        iPoint.y = -Std.int(selection.pivot.coordY + realY2);
                    } else {
                        var p232 = selection.pivot;
                        if (!p232.isUndefined && p232.usingFactor) {
                            iPoint.x = -Std.int(realWid * selection.pivot.centerFactorX + realX2);
                            iPoint.y = -Std.int(realHei * selection.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth: Float = selection.rawTile.width;
                    var rawTileHeight: Float = selection.rawTile.height;
                    iPoint = new h2d.col.IPoint();
                    var p241 = selection.pivot;
                    if (!p241.isUndefined && !p241.usingFactor) {
                        iPoint.x = -Std.int(selection.pivot.coordX);
                        iPoint.y = -Std.int(selection.pivot.coordY);
                    } else {
                        var p245 = selection.pivot;
                        if (!p245.isUndefined && p245.usingFactor) {
                            iPoint.x = -Std.int(rawTileWidth * selection.pivot.centerFactorX);
                            iPoint.y = -Std.int(rawTileHeight * selection.pivot.centerFactorY);
                        }
                    }
                }
                selection.rawTile.dx = iPoint.x;
                selection.rawTile.dy = iPoint.y;
                var rawTileWidth2: Float = selection.rawTile.width;
                var minWidth: Int = Std.int(this.get_pixelScale() * rawTileWidth2);
                ow.getProperties(text1).minWidth = minWidth;
                ow.interactive.onClick = function(e:hxd.Event):Void { this.onValidate(); };
                ow.interactive.onOver = function(e:hxd.Event):Void {
                    if (!this.cd.fastCheck.exists(285212672)) {
                        var indexOf = this.widgets.indexOf(ow, null);
                        this.select(indexOf, false);
                    }
                };
                var owInteractive: h2d.Interactive = ow.interactive;
                owInteractive.x = 0.0;
            };
            createWidgetLogo(GetText.inlineL113(Lang.t, "Motion Twin sur Facebook", null), "logoFacebook", "https://www.facebook.com/motiontwin");
            createWidgetLogo(GetText.inlineL113(Lang.t, "Motion Twin sur Twitter", null), "logoTwitter", "https://twitter.com/motiontwin");
            logos.reflow();
            var cbmpScroller2: h2d.Mask = this.cbmpScroller;
            cbmpScroller2.height -= logos.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        }
        this.boxScroller = UIBox.drawBoxMain(Std.int(this.get_pixelScale() * 10.0), this.cbmpScroller.height * 0.9, 0, 0, 856613, null);
        var boxScroller3: UIBox = this.boxScroller;
        {
            var ctlKey12444 = "op_paddingLeftSub";
            var v05: Null<Float> = (cast Data.gui.byId.get(ctlKey12444) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + ctlKey12444;
            }
            var value5: Float = cast(v05, Float) * 0.01;
            var y2 = Std.int(value5 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()));
            var boxScroller2: UIBox = this.boxScroller;
            var n: Int = y2 - (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2);
            var newX:Float = n - Std.int(this.get_pixelScale()*20.0);
            boxScroller3.x = newX;
            boxScroller3.y = this.cbmpScroller.height * 0.05;
        }
        this.cbmpScroller.addChild(this.boxScroller);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var cbmpScroller3: h2d.Object = this.cbmpScroller;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (cbmpScroller3 != null) {
            cbmpScroller3.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale2: Float = this.get_pixelScale();
        sliderScroller2.scaleX = pixelScale2;
        sliderScroller2.scaleY = pixelScale2;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var x: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.x = x;
        sliderScroller3.y = this.boxScroller.y;
        interactive.onWheel = function(e: hxd.Event) {
            var y2: Float;
            var fn: ((Float) -> Void);
            var outerHeight: Int = this.creditsFlow.get_outerHeight();
            if (this.cbmpScroller.height < outerHeight) {
                if (e.wheelDelta > 0.0) {
                    var arg0CreditsFlow: h2d.Flow = this.creditsFlow;
                    var y3: Float = arg0CreditsFlow.y - Std.int(this.get_pixelScale() * 40.0);
                    arg0CreditsFlow.y = y3;
                } else {
                    if (e.wheelDelta < 1.0) {
                        var arg0CreditsFlow2: h2d.Flow = this.creditsFlow;
                        y2 = arg0CreditsFlow2.y + Std.int(this.get_pixelScale() * 40.0);
                        arg0CreditsFlow2.y = y2;
                    }
                }
                var creditsFlowY: Float = this.creditsFlow.y;
                if (creditsFlowY > 0.0) {
                    var arg0CreditsFlow3: h2d.Flow = this.creditsFlow;
                    arg0CreditsFlow3.y = 0.0;
                }
                var creditsFlowY2: Float = this.creditsFlow.y;
                if (creditsFlowY2 < -this.creditsFlow.get_outerHeight() + this.cbmpScroller.height) {
                    var arg0CreditsFlow4: h2d.Flow = this.creditsFlow;
                    var target:Float = -this.creditsFlow.get_outerHeight() + this.cbmpScroller.height;
                    arg0CreditsFlow4.y = target;
                }
                var arg0Tw: Tweenie = this.tw;
                var boxScrollerY: Float = this.boxScroller.y;
                var arg0BoxScroller: UIBox = this.boxScroller;
                var hei: Int = arg0BoxScroller.hei;
                var value6: Float = arg0BoxScroller.padV * arg0BoxScroller.get_pixelScale();
                var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
                    var arg0SliderScroller: HSprite = this.sliderScroller;
                    arg0SliderScroller.y = cast(_setV, Float);
                }, null, boxScrollerY + (hei + Std.int(value6) * 2) * -(this.creditsFlow.y / (this.creditsFlow.get_outerHeight() - this.cbmpScroller.height)), null, 200.0);
                this.sliderScroller.set_visible(this.boxScroller.set_visible(true));
            } else {
                this.sliderScroller.set_visible(this.boxScroller.set_visible(true));
            }
            this.select(this.curWidgetId, false);
        };
        thanks.reflow();
        this.creditsFlow.reflow();
        this.sliderScroller.set_visible(this.boxScroller.set_visible(bg.set_visible(this.creditsFlow.get_outerHeight() > this.cbmpScroller.height)));
    }

    public function addForbiddenAlertText(text: String, color: Int = 11184810): Void {
        var text2: Text = new Text(null, true, null);
        text2.set_text(text);
        text2.set_textColor(11184810);
        this.scrollerFlow.addChild(text2);
        var v02: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftSub") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "op_paddingLeftSub";
        }
        var value: Float = cast(v02, Float) * 0.01;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value2: Float = value * customStageWidth;
        var paddingLeft: Int = Std.int(value2 + 10.0 * this.get_pixelScale());
        this.scrollerFlow.getProperties(text2).paddingLeft = paddingLeft;
    }

    public function setSpeedrunMode(value: Bool): Void {
        var shouldReset: Bool = Main.ME.options.speedrunMode != value;
        Main.ME.options.speedrunMode = value;
        Main.ME.options.displaySeed = Main.ME.options.speedrunMode;
        Main.ME.options.displayMilliseconds = Main.ME.options.speedrunMode;
        Main.ME.options.disableSlowMo = Main.ME.options.speedrunMode;
        Main.ME.options.skipCinematics = Main.ME.options.speedrunMode;
        Main.ME.options.hideCursePopup = Main.ME.options.speedrunMode;
        Main.ME.options.disableLoreRooms = Main.ME.options.speedrunMode;
        Main.ME.options.timerPermanent = (Main.ME.options.speedrunMode ? 2 : 0);
        if (shouldReset) {
            this.onResize();
        }
    }

    public function showStream(): Void {
        var title = this.title;
        var titleStr = GetText.inlineL113(Lang.t, "Intégration streaming", null).toUpperCase();
        title.set_text(titleStr);
        if (this.streamStatus == null) {
            this.mainFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
            this.mainFlow.set_minWidth(this.mainFlow.set_maxWidth(cast((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()), Int)));
            Assets.makeText(GetText.inlineL113(Lang.t, "Chargement...", null), null, true, this.mainFlow);
            if (!this.cd.fastCheck.exists(310378496)) {
                tool.ServerApi.getStreamStatus(this.onStreamStatus);
            }
        } else {
            var streamStatus: tool.Result = this.streamStatus;
            var n: Int;
            var customStageWidth: Int;
            switch (streamStatus) {
                case Error(e):
                    this.mainFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
                    this.mainFlow.set_minWidth(this.mainFlow.set_maxWidth(cast((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()), Int)));
                    Assets.makeText(GetText.inlineL113(Lang.t, "Erreur de chargement : ::e::", { _e: e }), null, true, this.mainFlow);
                case Data(enumParam446):
                    var d: { var nick: String; var service: String; var serviceName: String; var url: String; } = enumParam446;
                    var warningText: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Certains changements ne seront pris en compte qu'à la prochaine partie.", null), null, true, this.mainFlow);
                    warningText.set_textColor(cast(Text.COLORS.get("MI"), Int));
                    var layoutKey: String = "op_paddingLeftMain";
                    var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v02 == null) {
                        throw "Castle - GUI : there is no float value for " + layoutKey;
                    }
                    var value: Float = cast(v02, Float) * 0.01;
                    if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                    } else {
                        customStageWidth = hxd.Window.getInstance().get_width();
                    }
                    var paddingLeft: Int = Std.int((value * customStageWidth) * 1.5);
                    this.mainFlow.getProperties(warningText).paddingLeft = paddingLeft;
                    this.mainFlow.addSpacing(Std.int(this.get_pixelScale() * 10.0));
                    var toggleTwitch: (Void -> Bool) = function(): Bool {
        Main.ME.options.useTwitch = !Main.ME.options.useTwitch;
        if (!Main.ME.options.useTwitch) {
            Main.ME.streamStatus = null;
        } else {
            Main.ME.streamStatus = this.streamStatus;
        }
        return Main.ME.options.useTwitch;
    };
                    super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer l'intégration streaming", null), null, toggleTwitch, Main.ME.options.useTwitch, null).needResize = true;
                    if (Main.ME.options.useTwitch) {
                        var subText: String = (d.nick == null ? GetText.inlineL113(Lang.t, "Aucun compte actuellement associé", null) : GetText.inlineL113(Lang.t, "Compte ::service:: associé : ::nickname::", { _service: d.serviceName, _nickname: d.nick }));
                        if (d.url != null) {
                            super.addSimpleWidget(GetText.inlineL113(Lang.t, "Configurer", null), subText, () -> {
        this.refreshStreamStatus();
        Main.openUrlInBrowser(d.url);
        return;
    }, (null : h2d.Flow));
                        }
                        if (this.streamStatus != null && d.nick != null) {
                            var localBG: h2d.Graphics = super.createScroller(3.5);
                            super.addToggleWidget(GetText.inlineL113(Lang.t, "Utiliser le nouveau système de vote", null), GetText.inlineL113(Lang.t, "Les votes passeront par le widget plutôt que par le tchat. Nécessite que vous activiez l'extension \"Dead Cells\" sur votre chaine Twitch.", null), function(): Bool {
                                return Main.ME.options.twitchNewVoteSystem = !Main.ME.options.twitchNewVoteSystem;
                            }, Main.ME.options.twitchNewVoteSystem, this.scrollerFlow).needResize = true;
                            super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer le Poulet", null), GetText.inlineL113(Lang.t, "Un spectateur sera tiré au sort parmis ceux s'étant proposé et sera garant de votre potion !", null), function(): Bool {
                                return Main.ME.options.twitchChicken = !Main.ME.options.twitchChicken;
                            }, Main.ME.options.twitchChicken, this.scrollerFlow).needResize = true;
                            var tw: OptionWidget = super.addToggleWidget(GetText.inlineL113(Lang.t, "Autoriser le Poulet à vous soigner en dehors de vos demandes.", null), GetText.inlineL113(Lang.t, "Celui devra attendre votre demande si désactivé.", null), function(): Bool {
                                return Main.ME.options.twitchFreeChicken = !Main.ME.options.twitchFreeChicken;
                            }, Main.ME.options.twitchFreeChicken, this.scrollerFlow);
                            var paddingLeft2: Int = Std.int(this.get_pixelScale() * 25.0);
                            this.scrollerFlow.getProperties(tw).paddingLeft = paddingLeft2;
                            tw = super.addToggleWidget(GetText.inlineL113(Lang.t, "Autoriser le Poulet à parler.", null), GetText.inlineL113(Lang.t, "Le spectateur qui contrôle le Poulet pourra le faire parler.", null), function(): Bool {
                                return Main.ME.options.twitchChickenSpeak = !Main.ME.options.twitchChickenSpeak;
                            }, Main.ME.options.twitchChickenSpeak, this.scrollerFlow);
                            var paddingLeft3: Int = Std.int(this.get_pixelScale() * 25.0);
                            this.scrollerFlow.getProperties(tw).paddingLeft = paddingLeft3;
                            if (pr.Game.ME != null && !pr.Game.ME.destroyed && en.tpet.CaptainChicken.getCurrent() != null) {
                                var sw: OptionWidget = super.addSimpleWidget(GetText.inlineL113(Lang.t, "Bannir le Poulet actuel", null), null, function(): Void {
                                    var current: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
                                    var u: String = (current == null ? null : current.userNick);
                                    var twitch: tool.TwitchIrc = pr.Game.ME.twitch;
                                    var inlineL113: String = GetText.inlineL113(Lang.t, "::user:: a été destitué du rôle de Poulet.", { _user: "@" + u });
                                    twitch.sendMessage(((twitch.mainChannel == null ? "__main" : twitch.mainChannel)), inlineL113);
                                    pr.Game.ME.log.twitch(GetText.inlineL113(Lang.t, "::user::, vous avez été destitué de votre rôle de Poulet, un nouveau vote a été lancé.", { _user: "@" + u }), null, 16711680, Assets.getItem("Flask1"));
                                    pr.Game.ME.banCurrentChicken();
                                }, 0, this.scrollerFlow);
                                var paddingLeft4: Int = Std.int(this.get_pixelScale() * 25.0);
                                this.scrollerFlow.getProperties(sw).paddingLeft = paddingLeft4;
                            }
                            super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer le contrôle du Boss", null), GetText.inlineL113(Lang.t, "Un spectateur tiré au sort parmis ceux s'étant proposé sera le Boss et pourra lancer certaines attaques spéciales !", null), function(): Bool {
                                return Main.ME.options.twitchBoss = !Main.ME.options.twitchBoss;
                            }, Main.ME.options.twitchBoss, this.scrollerFlow);
                            if (Std.int(cast 3) > 0) {
                                super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer les modifications de niveau", null), GetText.inlineL113(Lang.t, "A chaque niveau de transition, les spectateurs pourront choisir une modification (bonne ou mauvaise !) pour le prochain niveau !", null), function(): Bool {
                                    return Main.ME.options.twitchLevelsMods = !Main.ME.options.twitchLevelsMods;
                                }, Main.ME.options.twitchLevelsMods, this.scrollerFlow);
                            }
                            super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer les Livres de la Communauté", null), GetText.inlineL113(Lang.t, "Les spectateurs pourront choisir quel parchemin de puissance vous donner.", null), function(): Bool {
                                return Main.ME.options.twitchCommunityScroll = !Main.ME.options.twitchCommunityScroll;
                            }, Main.ME.options.twitchCommunityScroll, this.scrollerFlow);
                            super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer les Coffres de la Communauté", null), GetText.inlineL113(Lang.t, "Les spectateurs essaieront d'ouvrir ces coffres spéciaux pendant que vous vous battrez !", null), function(): Bool {
                                return Main.ME.options.twitchChest = !Main.ME.options.twitchChest;
                            }, Main.ME.options.twitchChest, this.scrollerFlow);
                            super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer les aides aux secrets", null), GetText.inlineL113(Lang.t, "Les spectateurs pourront vous signaler si ils ont remarqué un secret (mais pas son emplacement, ah ah !).", null), function(): Bool {
                                return Main.ME.options.twitchSecretTip = !Main.ME.options.twitchSecretTip;
                            }, Main.ME.options.twitchSecretTip, this.scrollerFlow);
                            if (Std.int(cast 0) > 0) {
                                super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer les améliorations permanentes du Talisman", null), GetText.inlineL113(Lang.t, "A chaque niveau de transition, les spectateurs choisiront quel amélioration apporter à votre Talisman.", null), function(): Bool {
                                    return Main.ME.options.twitchTalismanAffix = !Main.ME.options.twitchTalismanAffix;
                                }, Main.ME.options.twitchTalismanAffix, this.scrollerFlow);
                            }
                            super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer les commentaires", null), GetText.inlineL113(Lang.t, "Les spectateurs pourront vous envoyer directement des messages de temps à autres pour célébrer (ou non) vos exploits !", null), function(): Bool {
        var out: Bool = Main.ME.options.twitchCommentary = !Main.ME.options.twitchCommentary;
        if (!Main.ME.options.twitchCommentary) {
            this.refreshTwitchVote(tool.vote.DoOrDont);
            this.refreshTwitchVote(tool.vote.Praise);
            this.refreshTwitchVote(tool.vote.Taunt);
        }
        return out;
    }, Main.ME.options.twitchCommentary, this.scrollerFlow);
                            super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer l'indication de niveau", null), GetText.inlineL113(Lang.t, "Les spectateurs pourront vous indiquer quel sortie ils souhaitent vous voir emprunter (mais c'est vous qui déciderez d'où aller).", null), function(): Bool {
        var out: Bool = Main.ME.options.twitchLevelSuggestion = !Main.ME.options.twitchLevelSuggestion;
        if (!Main.ME.options.twitchLevelSuggestion) {
            this.refreshTwitchVote(tool.vote.NextLevel);
        }
        return out;
    }, Main.ME.options.twitchLevelSuggestion, this.scrollerFlow);
                            super.addToggleWidget(GetText.inlineL113(Lang.t, "Fenêtres de vote à droite", null), GetText.inlineL113(Lang.t, "À gauche si désactivé", null), function(): Bool {
                                var out: Bool = Main.ME.options.twitchUIIsOnRight = !Main.ME.options.twitchUIIsOnRight;
                                if (pr.Game.ME != null && !pr.Game.ME.destroyed) {
                                    pr.Game.ME.voteWinMan.onResize();
                                }
                                return out;
                            }, Main.ME.options.twitchUIIsOnRight, this.scrollerFlow);
                            this.sliderScroller.set_visible(this.boxScroller.set_visible(localBG.set_visible(this.scrollerFlow.get_outerHeight() > this.cbmpScroller.height)));
                            super.updateScroller();
                        }
                    }
            }
        }
    }

    public function refreshTwitchVote(c: Class<Dynamic>): Void {
        if (pr.Game.ME == null || pr.Game.ME.destroyed) {
            return;
        }
        var twitchVotes: Array<tool.Cooldown.TwitchVote> = cast pr.Game.ME.twitchVotes;
        for (tv in twitchVotes) {
            if (Std.is(tv, c)) {
                tv.dispose();
            }
        }
    }

    public function refreshStreamStatus(): Void {
        this.autoRefreshStreamStatus = true;
        this.cd._setCd(310378496, 5.0 * this.cd.baseFps, true, function() {
            if (this.curSection != OptionsSection.S_Stream) {
                return;
            }
            tool.ServerApi.getStreamStatus(this.onStreamStatus);
        });
    }

    public function onStreamStatus(r: tool.Result): Void {
        if (this.curSection != OptionsSection.S_Stream || this.destroyed) {
            return;
        }
        switch (r) {
            case Error(e):
            case Data(enumParam25):
                var d: { var nick: String; var service: String; var serviceName: String; var url: String; } = enumParam25;
                if (Main.ME.options.useTwitch && d.nick == null && this.autoRefreshStreamStatus) {
                    this.refreshStreamStatus();
                }
        }
        this.streamStatus = r;
        Main.ME.streamStatus = (Main.ME.options.useTwitch ? r : null);
        super.setSection(this.curSection);
    }

    public function onCloseFromMods(isCustomModeOn: Bool): Void {
        tool.mod.ModManager.instance.deactivateAllMods();
        for (e in this.activatedMods) {
            tool.mod.ModManager.instance.activateMod(e);
        }
        tool.mod.ModManager.instance.reloadAssets();
        TitleScreen.ME.backFromModsOptions(isCustomModeOn);
    }

    public override function onResize(): Void {
        super.onResize();
        for (d in this.dbg) {
            if (d != null && d.parent != null) {
                d.parent.removeChild(d);
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        Options.ME = null;
    }

    public override function update(): Void {
        inline function setY(o: h2d.Object, v: Float): Void {
            o.y = v;
        }
        super.update();
        if (!this.cd.fastCheck.exists(285212672)) {
            if (this.curSection == OptionsSection.S_Credits && this.creditsFlow != null && this.cbmpScroller != null) {
                if (this.creditsFlow.get_outerHeight() > this.cbmpScroller.height) {
                    var controller2: tool.Controller.ControllerAccess;
                    controller2 = this.controller;
                    var flag: Bool;
                    var rtInputAction568: Int = 12;
                    if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                        var parent2: tool.Controller = controller2.parent;
                        var isDown: Bool;
                        if (!parent2.padIsDown(parent2.get_bindings().padA[rtInputAction568]) && !parent2.padIsDown(parent2.get_bindings().padB[rtInputAction568]) && !parent2.padIsDown(parent2.get_bindings().padC[rtInputAction568])) {
                            var primary: Int = parent2.get_bindings().primary[rtInputAction568];
                            var isDown2: Bool;
                            if (!((parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isDown(primary)))) {
                                var secondary: Int = parent2.get_bindings().secondary[rtInputAction568];
                                if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                                    isDown2 = false;
                                } else {
                                    isDown2 = hxd.Key.isDown(secondary);
                                }
                            } else {
                                isDown2 = true;
                            }
                            if (!isDown2) {
                                var third: Int = parent2.get_bindings().third[rtInputAction568];
                                isDown = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isDown(third));
                            } else {
                                isDown = true;
                            }
                        } else {
                            isDown = true;
                        }
                        flag = isDown || parent2.padIsDown(parent2.defaultInputsForDir(rtInputAction568)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(rtInputAction568)[1]);
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        var creditsFlow2: h2d.Flow;
                        creditsFlow2 = this.creditsFlow;
                        var value: Float;
                        value = this.creditsFlow.y - Std.int(this.get_pixelScale() * 2.0);
                        var value2: Float;
                        value2 = this.cbmpScroller.height - this.creditsFlow.get_outerHeight();
                        creditsFlow2.y = ((value < value2 ? value2 : value));
                    }
                    var controller3: tool.Controller.ControllerAccess;
                    controller3 = this.controller;
                    var flag2: Bool;
                    var rtInputAction3625: Int = 10;
                    if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                        var parent3: tool.Controller = controller3.parent;
                        var isDown3: Bool;
                        if (!parent3.padIsDown(parent3.get_bindings().padA[rtInputAction3625]) && !parent3.padIsDown(parent3.get_bindings().padB[rtInputAction3625]) && !parent3.padIsDown(parent3.get_bindings().padC[rtInputAction3625])) {
                            var primary2: Int = parent3.get_bindings().primary[rtInputAction3625];
                            var isDown4: Bool;
                            if (!((parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0 ? false : hxd.Key.isDown(primary2)))) {
                                var secondary2: Int = parent3.get_bindings().secondary[rtInputAction3625];
                                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                                    isDown4 = false;
                                } else {
                                    isDown4 = hxd.Key.isDown(secondary2);
                                }
                            } else {
                                isDown4 = true;
                            }
                            if (!isDown4) {
                                var third2: Int = parent3.get_bindings().third[rtInputAction3625];
                                isDown3 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0 ? false : hxd.Key.isDown(third2));
                            } else {
                                isDown3 = true;
                            }
                        } else {
                            isDown3 = true;
                        }
                        flag2 = isDown3 || parent3.padIsDown(parent3.defaultInputsForDir(rtInputAction3625)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(rtInputAction3625)[1]);
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        var creditsFlow3: h2d.Flow;
                        creditsFlow3 = this.creditsFlow;
                        var value3: Float;
                        value3 = this.creditsFlow.y + Std.int(this.get_pixelScale() * 2.0);
                        creditsFlow3.y = (value3 > 0.0 ? 0.0 : value3);
                    }
                    var sliderScroller: HSprite;
                    sliderScroller = this.sliderScroller;
                    setY(sliderScroller, this.boxScroller.y + ({ var box: UIBox = this.boxScroller; box.hei + Std.int(box.padV * box.get_pixelScale()) * 2; }) * -(this.creditsFlow.y / (this.creditsFlow.get_outerHeight() - this.cbmpScroller.height)));
                }
            }
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool;
            var rtInputAction7225: Int = 9;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                var parent4: tool.Controller = controller4.parent;
                if (!parent4.padIsPressed(parent4.get_bindings().padA[rtInputAction7225]) && !parent4.padIsPressed(parent4.get_bindings().padB[rtInputAction7225]) && !parent4.padIsPressed(parent4.get_bindings().padC[rtInputAction7225])) {
                    var primary3: Int = parent4.get_bindings().primary[rtInputAction7225];
                    var isPressed2: Bool;
                    if (!((parent4.mode & tool.Controller.ENABLE_KEY == 0 || primary3 < 0 ? false : hxd.Key.isPressed(primary3)))) {
                        var secondary3: Int = parent4.get_bindings().secondary[rtInputAction7225];
                        if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || secondary3 < 0) {
                            isPressed2 = false;
                        } else {
                            isPressed2 = hxd.Key.isPressed(secondary3);
                        }
                    } else {
                        isPressed2 = true;
                    }
                    if (!isPressed2) {
                        var third3: Int = parent4.get_bindings().third[rtInputAction7225];
                        isPressed = (parent4.mode & tool.Controller.ENABLE_KEY == 0 || third3 < 0 ? false : hxd.Key.isPressed(third3));
                    } else {
                        isPressed = true;
                    }
                } else {
                    isPressed = true;
                }
            } else {
                isPressed = false;
            }
            if (isPressed && this.isOnAModSection() && this.killOnBack) {
                this.destroyed = true;
                Main.ME.options.save();
                Pkg_libs_Process.resizeAll();
                var titleScreen: TitleScreen;
                titleScreen = TitleScreen.ME;
                switch (this.curSection) {
                    case S_Mods(isCustomMode):
                        this.onCloseFromMods(cast(isCustomMode, Bool));
                    default:
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var selection: HSprite = this.selection;
        var alpha: Float = selection.alpha;
        var value: Float;
        if (this.cd.fastCheck.exists(285212672)) {
            value = (0.5 + 0.25 * Math.cos(this.ftime * 0.5) - this.selection.alpha) * 0.2;
        } else {
            var value2: Float = this.ftime * 0.1;
            var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
            }
            value = (0.8 + 0.2 * Math.cos(value2 * cast(v02, Float)) - this.selection.alpha) * 0.2;
        }
        selection.alpha = alpha + value;
        var controller = this.controller;
        if (controller.manualLock || controller.parent.isLocked || controller.parent.exclusiveId != null && controller.parent.exclusiveId != controller.id || Sys.time() < controller.parent.suspendTimer || this.widgets.length == 0) {
            this.selection.alpha = 0.0;
        }
    }
}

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
        var curSection2: OptionsSection = this.curSection;
        switch (curSection2) {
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
            new Confirmation(this, GetText.inlineL113(Lang.t, "Restaurer les valeurs par défaut de toutes les options ?", null), __anon_37138, __anon_37139, null, null, null);
        }, 5, null);
    }

    public function addCommonControlOptions(): Void {
        var var23: String = GetText.inlineL113(Lang.t, "U29_LONG_ACTIVATE_BIND", null);
        var var27: String = GetText.inlineL113(Lang.t, "U29_LONG_ACTIVATE_BIND_DESC", null);
        var optionsLongActivateBind: Int = Main.ME.options.longActivateBind;
        var var15: hl.NativeArray<String> = new hl.NativeArray<String>(2);
        var langT: GetText = Lang.t;
        var15[0] = GetText.inlineL113(langT, "U29_LONG_ACTIVATE_BIND_DEFAULT", null);
        var langT2: GetText = Lang.t;
        var15[1] = GetText.inlineL113(langT2, "U29_LONG_ACTIVATE_BIND_CUSTOM_BIND", null);
        super.addListWidget(var23, var27, function(v): Void { Main.ME.options.longActivateBind = v; }, optionsLongActivateBind, 2, cast hl.types.ArrayObj.alloc(var15), 5, this.scrollerFlow);
        var var41: String = GetText.inlineL113(Lang.t, "U29_DIVE_ATTACK_BIND", null);
        var var46: String = GetText.inlineL113(Lang.t, "U29_DIVE_ATTACK_BIND_DESC", null);
        var optionsDiveAttackBind: Int = Main.ME.options.diveAttackBind;
        var var54: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT3: GetText = Lang.t;
        var54[0] = GetText.inlineL113(langT3, "U29_DIVE_ATTACK_BIND_DEFAULT", null);
        var langT4: GetText = Lang.t;
        var54[1] = GetText.inlineL113(langT4, "U29_DIVE_ATTACK_BIND_HOLD_DOWN", null);
        var langT5: GetText = Lang.t;
        var54[2] = GetText.inlineL113(langT5, "U29_DIVE_ATTACK_BIND_DOUBLE_TAP", null);
        var langT6: GetText = Lang.t;
        var54[3] = GetText.inlineL113(langT6, "U29_DIVE_ATTACK_BIND_CUSTOM_BIND", null);
        super.addListWidget(var41, var46, function(v): Void { Main.ME.options.diveAttackBind = v; }, optionsDiveAttackBind, 4, cast hl.types.ArrayObj.alloc(var54), 5, this.scrollerFlow);
        var var83: String = GetText.inlineL113(Lang.t, "U35_JUMP_DOWN_BIND", null);
        var var88: String = GetText.inlineL113(Lang.t, "U35_JUMP_DOWN_BIND_DESC", null);
        var optionsJumpDownBind: Int = Main.ME.options.jumpDownBind;
        var var96: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT7: GetText = Lang.t;
        var96[0] = GetText.inlineL113(langT7, "U35_JUMP_DOWN_BIND_DEFAULT", null);
        var langT8: GetText = Lang.t;
        var96[1] = GetText.inlineL113(langT8, "U35_JUMP_DOWN_BIND_HOLD_DOWN", null);
        var langT9: GetText = Lang.t;
        var96[2] = GetText.inlineL113(langT9, "U35_JUMP_DOWN_BIND_DOUBLE_TAP", null);
        var langT10: GetText = Lang.t;
        var96[3] = GetText.inlineL113(langT10, "U35_JUMP_DOWN_BIND_CUSTOM_BIND", null);
        super.addListWidget(var83, var88, function(v): Void { Main.ME.options.jumpDownBind = v; }, optionsJumpDownBind, 4, cast hl.types.ArrayObj.alloc(var96), 5, this.scrollerFlow);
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
        var options2: std.Options = Main.ME.options;
        var optionsGamepadRumble: Bool = Main.ME.options.gamepadRumble;
        options2.gamepadRumble = !optionsGamepadRumble;
        var arg0Controller: tool.Controller.ControllerAccess = this.controller;
        if (arg0Controller.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && arg0Controller.parent.gc != null) {
            arg0Controller.parent.gc.rumble(1.0, 0.1);
        }
        return Main.ME.options.gamepadRumble;
    }, Main.ME.options.gamepadRumble, this.scrollerFlow);
        this.addCommonControlOptions();
        var var66: String = GetText.inlineL113(Lang.t, "U29_LSTICK_FUNCTION", null);
        var var71: String = GetText.inlineL113(Lang.t, "U29_LSTICK_FUNCTION_DESC", null);
        var optionsLstickFunction: Int = Main.ME.options.lstickFunction;
        var var30: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT: GetText = Lang.t;
        var30[0] = GetText.inlineL113(langT, "U29_LSTICK_MOVEMENT", null);
        var langT2: GetText = Lang.t;
        var30[1] = GetText.inlineL113(langT2, "U29_LSTICK_CAMERA", null);
        var langT3: GetText = Lang.t;
        var30[2] = GetText.inlineL113(langT3, "U29_LSTICK_BINDABLE", null);
        super.addListWidget(var66, var71, function(v): Void { Main.ME.options.lstickFunction = v; }, optionsLstickFunction, 3, cast hl.types.ArrayObj.alloc(var30), 5, this.scrollerFlow);
        var var96: String = GetText.inlineL113(Lang.t, "U29_RSTICK_FUNCTION", null);
        var var101: String = GetText.inlineL113(Lang.t, "U29_RSTICK_FUNCTION_DESC", null);
        var optionsRstickFunction: Int = Main.ME.options.rstickFunction;
        var var109: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT4: GetText = Lang.t;
        var109[0] = GetText.inlineL113(langT4, "U29_RSTICK_MOVEMENT", null);
        var langT5: GetText = Lang.t;
        var109[1] = GetText.inlineL113(langT5, "U29_RSTICK_CAMERA", null);
        var langT6: GetText = Lang.t;
        var109[2] = GetText.inlineL113(langT6, "U29_RSTICK_BINDABLE", null);
        super.addListWidget(var96, var101, function(v): Void { Main.ME.options.rstickFunction = v; }, optionsRstickFunction, 3, cast hl.types.ArrayObj.alloc(var109), 5, this.scrollerFlow);
        var var133: String = GetText.inlineL113(Lang.t, "U29_DPAD_FUNCTION || XBox terminology", null);
        var var138: String = GetText.inlineL113(Lang.t, "U29_DPAD_FUNCTION_DESC || XBox terminology", null);
        var optionsDpadFunction: Int = Main.ME.options.dpadFunction;
        var var146: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT7: GetText = Lang.t;
        var146[0] = GetText.inlineL113(langT7, "U29_DPAD_MOVEMENT", null);
        var langT8: GetText = Lang.t;
        var146[1] = GetText.inlineL113(langT8, "U29_DPAD_CAMERA", null);
        var langT9: GetText = Lang.t;
        var146[2] = GetText.inlineL113(langT9, "U29_DPAD_BINDABLE", null);
        super.addListWidget(var133, var138, function(v): Void { Main.ME.options.dpadFunction = v; }, optionsDpadFunction, 3, cast hl.types.ArrayObj.alloc(var146), 5, this.scrollerFlow);
        super.updateScroller();
    }

    public function showGamepadRebind(): Void {
        super.createScroller(0.75);
        var scrollerFlow2: h2d.Flow = this.scrollerFlow;
        var var45: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        scrollerFlow2.set_paddingLeft(Std.int(var45 * 0.1) + Std.int(this.get_pixelScale() * 40.0));
        var scrollerFlow3: h2d.Flow = this.scrollerFlow;
        var scrollerFlow4: h2d.Flow = this.scrollerFlow;
        var var57: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var rtScale = var57 * 0.8;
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
        var options2: std.Options = Main.ME.options;
        var optionsCaptureMouse: Bool = Main.ME.options.captureMouse;
        options2.captureMouse = !optionsCaptureMouse;
        return !optionsCaptureMouse;
    }, Main.ME.options.captureMouse, this.scrollerFlow);
        this.addCommonControlOptions();
        super.updateScroller();
    }

    public function showKeyboardRebind(): Void {
        super.createScroller(0.75);
        var scrollerFlow2: h2d.Flow = this.scrollerFlow;
        var var30: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        scrollerFlow2.set_paddingLeft(Std.int(var30 * 0.1) + Std.int(this.get_pixelScale() * 40.0));
        var scrollerFlow3: h2d.Flow = this.scrollerFlow;
        var scrollerFlow4: h2d.Flow = this.scrollerFlow;
        var var42: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        scrollerFlow3.set_minWidth(scrollerFlow4.set_maxWidth(Std.int(var42 * 0.8)));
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
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer VSync", null), null, __anon_37183, Main.ME.options.vsync, this.scrollerFlow);
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_VIDEO_SEPARATOR_INTERFACE", null), this.scrollerFlow);
        if (tool.DLC.installMaskCacheDirty) {
            var var106: Int = 0;
            var var107: Int = 1;
            for (var33 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var33))) {
                    var106 = var106 | var107;
                }
                var107 = var107 << 1;
            }
            tool.DLC.installMask = var106;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var24: Bool;
        var var115: tool.DLCId = tool.DLCId.Purple;
        switch (var115) {
            case RiseOfTheGiant:
                var24 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var24 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var24 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var24 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var24 = tool.DLC.installMask & 16 != 0;
        }
        if (var24) {
            var var145: String = GetText.inlineL113(Lang.t, "CHANGE_TITLESCREEN", null);
            super.addListWidget(var145, null, __anon_37184, Main.ME.options.titleScreen, 2, [GetText.inlineL113(Lang.t, "CHANGE_TITLESCREEN_BASE", null), GetText.inlineL113(Lang.t, "CHANGE_TITLESCREEN_DLCP", null)], 0, this.scrollerFlow);
        }
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_SYNERGY_FEEDBACK", null), null, __anon_37185, Main.ME.options.synergyFeedback, this.scrollerFlow);
        var available_fonts: Array<String> = ([] : Array<String>);
        available_fonts = cast Lang.getCompatibleFonts(Lang.getCurrentCharset()).copy();
        var i: Int = 0;
        var f: String;
        while (i < available_fonts.length) {
            f = available_fonts[i];
            var rpFonts = Lang.CUSTOM_FONTS;
            var var189: Int = -1;
            var var190: Int = -1;
            for (var192 in rpFonts) {
                var190++;
                if (var192 == f) {
                    var189 = var190;
                    break;
                }
            }
            if (var189 >= 0) {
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
            var var209: String = GetText.inlineL113(Lang.t, "U29_FONT_CHOICE", null);
            var available_fontsLength2: Int = available_fonts.length;
            var var213: Array<String> = ([] : Array<String>);
            for (f in available_fonts) {
                var213.push(Lang.getFontName(f));
            }
            super.addListWidget(var209, null, function(rtLiftedArg0: Int): Void {
                Main.ME.options.font = available_fonts[rtLiftedArg0];
                Lang.set(Lang.LANG);
                rpMenu.onResize();
            }, index, available_fontsLength2, var213, this.scrollerFlow).needResize = true;
        }
        if (Main.ME.options.speedrunMode) {
            this.addForbiddenAlertText(GetText.inlineL113(Lang.t, "U34_OPTIONS_BLOCKED_SPEEDRUN_MODE", null));
        } else {
            super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_DISABLE_CURSE_POPUP", null), GetText.inlineL113(Lang.t, "La pop-up expliquant le fonctionnement de la malédiction n'apparaitra plus.", null), __anon_37187, Main.ME.options.hideCursePopup, this.scrollerFlow);
        }
        super.addSeparator(GetText.inlineL113(Lang.t, "U35_VIDEO_SEPARATOR_CONTROL_ICONS", null), this.scrollerFlow);
        var var260: String = GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_TYPES", null);
        super.addListWidget(var260, null, function(v: Int): Void { Main.ME.options.controlIconsType = v; }, Main.ME.options.controlIconsType, 3, [GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_LEGACY", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_NEW", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_BIG", null)], 5, this.scrollerFlow);
        var var293: String = GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_OVERRIDE", null);
        super.addListWidget(var293, null, function(v: Int): Void { Main.ME.options.overrideControlIconsController = v; }, Main.ME.options.overrideControlIconsController, 6, [GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_AUTODETECT", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_XBOX", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_PS4", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_PS5", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_JOYCONS", null), GetText.inlineL113(Lang.t, "U35_CONTROL_ICONS_SWITCH_PRO", null)], 5, this.scrollerFlow);
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_VIDEO_SEPARATOR_HUD_LAYOUT", null), this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Place le sac à dos à côté des armes", null), null, this.toggleBackpackNextToWeapon, Main.ME.options.backpackNextToWeapon, this.scrollerFlow);
        var var360: String = GetText.inlineL113(Lang.t, "Pourcentage de transparence de l'icone backpack", null);
        var backpackAlphaChanged2: ((Float) -> Float) = this.backpackAlphaChanged;
        var var47: ((Float) -> Void);
        var47 = backpackAlphaChanged2;
        super.addSliderWidget(var360, var47, Main.ME.options.backpackAlpha, 0.1, this.scrollerFlow, true);
        var var374: String = GetText.inlineL113(Lang.t, "U29_HUD_ALPHA_NAME", null);
        var hudAlphaChanged2: ((Float) -> Float) = this.hudAlphaChanged;
        var var376: ((Float) -> Void);
        var376 = hudAlphaChanged2;
        super.addSliderWidget(var374, var376, Main.ME.options.hudAlpha, 0.1, this.scrollerFlow, true);
        var var394: String = GetText.inlineL113(Lang.t, "U29_HUD_SIZE_NAME", null);
        var hudSizeChanged2: ((Float) -> Float) = this.hudSizeChanged;
        var var396: ((Float) -> Void);
        var396 = hudSizeChanged2;
        super.addSliderWidget(var394, var396, Main.ME.options.hudSize, 0.1, this.scrollerFlow, true, 0.5, 1.5, null);
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_VIDEO_SEPARATOR_HUD_ELEMENTS", null), this.scrollerFlow);
        var hideControlsDesc: String = GetText.inlineL113(Lang.t, "Masque les touches de l'interface. || XBox terminology", null);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Masquer contrôles", null), hideControlsDesc, __anon_37191, Main.ME.options.hideControls, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_CRIT_FEEDBACK", null), null, __anon_37192, Main.ME.options.critFeedback, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Afficher le pourcentage de vie restant", null), GetText.inlineL113(Lang.t, "La barre de vie indiquera le pourcentage de vie restant en plus du nombre de points de vie actuel.", null), __anon_37193, Main.ME.options.showLifeAsPct, this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Afficher le nombre de monstres tués sans être touché", null), null, __anon_37194, Main.ME.options.showKillCount, this.scrollerFlow);
        if (Main.ME.options.speedrunMode) {
            this.addForbiddenAlertText(GetText.inlineL113(Lang.t, "U34_OPTIONS_BLOCKED_SPEEDRUN_MODE", null));
        } else {
            super.addToggleWidget(GetText.inlineL113(Lang.t, "Afficher les millisecondes", null), GetText.inlineL113(Lang.t, "Les millisecondes seront affichées dans le temps de jeu et entre les niveaux.", null), __anon_37195, Main.ME.options.displayMilliseconds, this.scrollerFlow);
        }
        if (Main.ME.options.speedrunMode) {
            this.addForbiddenAlertText(GetText.inlineL113(Lang.t, "U34_OPTIONS_BLOCKED_SPEEDRUN_MODE", null));
        } else {
            super.addToggleWidget(GetText.inlineL113(Lang.t, "Afficher la seed", null), GetText.inlineL113(Lang.t, "Affiche les informations de seed et de build au dessus de la minimap.", null), __anon_37196, Main.ME.options.displaySeed, this.scrollerFlow);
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
        var options2: std.Options = Main.ME.options;
        options2.backpackNextToWeapon = !Main.ME.options.backpackNextToWeapon;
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
        super.addToggleWidget(GetText.inlineL113(Lang.t, "Activer les Flash Lumineux", null), GetText.inlineL113(Lang.t, "U29_ENABLE_BRIGHT_FLASHES_DESC", null), __anon_37197, Main.ME.options.lightFlashes, this.scrollerFlow);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_PARTICLE_LIMIT", null), this.particleLimiterChanged, Main.ME.options.particleLimiterValue, 0.1, this.scrollerFlow, true, 0.1);
        if (this.pauseUI == null) {
            super.addToggleWidget(GetText.inlineL113(Lang.t, "NO_BLOOD_OPTION", null), GetText.inlineL113(Lang.t, "NO_BLOOD_OPTION_DESC", null), __anon_37198, Main.ME.options.noBlood, this.scrollerFlow);
        } else {
            var text: Text = new Text(this.scrollerFlow, true, null);
            text.set_text(GetText.inlineL113(Lang.t, "NO_BLOOD_OPTION_IMPOSSIBLE", null));
            text.set_textColor(cast(Text.COLORS.get("MI"), Int));
            var rpGuiKey = "op_paddingLeftSub";
            var v02: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey;
            }
            var var139: Float = cast(v02, Float) * 0.01;
            var var142: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var var43: Float = var142;
            var var144: Int = Std.int(var139 * var43);
            this.scrollerFlow.getProperties(text).paddingLeft = var144;
        }
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_ALT_FAKE_BLACK_WALLS_OPTION", null), GetText.inlineL113(Lang.t, "U29_ALT_FAKE_BLACK_WALLS_OPTION_DESC", null), __anon_37199, Main.ME.options.altFakeBlackWalls, this.scrollerFlow);
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_BG_FILTER", null), GetText.inlineL113(Lang.t, "U29_BG_FILTER_DESC", null), __anon_37200, Main.ME.options.backgroundDarkenerShow, function(v: Int): Void { Main.ME.options.backgroundDarkenerColor = v; }, Main.ME.options.backgroundDarkenerColor, this.scrollerFlow).needResize = true;
        if (Main.ME.options.backgroundDarkenerShow) {
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U29_BG_FILTER_OPACITY", null), function(v: Float): Void { Main.ME.options.backgroundDarkenerAlpha = v; }, Main.ME.options.backgroundDarkenerAlpha, 0.1, this.scrollerFlow, true);
        }
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U35_TEXT_BACKGROUND", null), GetText.inlineL113(Lang.t, "U35_TEXT_BACKGROUND_DESC", null), __anon_37203, Main.ME.options.textBackground, function(v: Int): Void { Main.ME.options.textBackgroundColor = v; }, Main.ME.options.textBackgroundColor, this.scrollerFlow).needResize = true;
        if (Main.ME.options.textBackground) {
            super.addSliderWidget(GetText.inlineL113(Lang.t, "U35_TEXT_BACKGROUND_OPACITY", null), function(v: Float): Void { Main.ME.options.textBackgroundAlpha = v; }, Main.ME.options.textBackgroundAlpha, 0.1, this.scrollerFlow, true);
        }
        super.addSeparator(GetText.inlineL113(Lang.t, "U35_ACCESS_SEPARATOR_INVERT", null), this.scrollerFlow);
        var invertPlayerMovement: String = GetText.inlineL113(Lang.t, "U35_INVERT_PLAYER_MOVEMENT", null);
        super.addToggleWidget(invertPlayerMovement, null, __anon_37206, Main.ME.options.invertPlayerMovements, this.scrollerFlow);
        var invertCamMovementTxt: String = GetText.inlineL113(Lang.t, "U35_INVERT_CAM_MOVEMENT", null);
        super.addToggleWidget(invertCamMovementTxt, null, __anon_37207, Main.ME.options.invertCameraMovements, this.scrollerFlow);
        super.addSeparator(GetText.inlineL113(Lang.t, "U35_ACCESS_SEPARATOR_CAMERA", null), this.scrollerFlow);
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_ENABLE_SCREEN_SHAKE", null), GetText.inlineL113(Lang.t, "U29_ENABLE_SCREEN_SHAKE_DESC", null), __anon_37208, Main.ME.options.screenShakes, this.scrollerFlow);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U35_CAMERA_PLAYER_MOVEMENT_INFLUENCE", null), function(v: Float): Void { Main.ME.options.cameraPlayerMovementInfluence = v; }, Main.ME.options.cameraPlayerMovementInfluence, 0.1, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U35_CAMERA_COMBAT_INFLUENCE", null), function(v: Float): Void { Main.ME.options.cameraCombatInfluence = v; }, Main.ME.options.cameraCombatInfluence, 0.1, this.scrollerFlow, true);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U35_PLAYER_CAMERA_SPEED", null), function(v: Float): Void { Main.ME.options.playerCameraSpeed = v; }, Main.ME.options.playerCameraSpeed, 0.1, this.scrollerFlow, true, 0.5, 3.0, null);
        super.addSliderWidget(GetText.inlineL113(Lang.t, "U35_POI_CAMERA_SPEED", null), function(v: Float): Void { Main.ME.options.poiCameraSpeed = v; }, Main.ME.options.poiCameraSpeed, 0.1, this.scrollerFlow, true, 0.5, 3.0, null);
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_ACCESS_SEPARATOR_OUTLINES", null), this.scrollerFlow);
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_HERO_OUTLINE", null), GetText.inlineL113(Lang.t, "U29_HERO_OUTLINE_DESC", null), __anon_37213, Main.ME.options.outlineHero, __anon_37214, Main.ME.options.outlineHeroColor, this.scrollerFlow).needResize = true;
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
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_PROJECTILES_OUTLINE", null), GetText.inlineL113(Lang.t, "U29_PROJECTILES_OUTLINE_DESC", null), __anon_37221, Main.ME.options.outlineProjectiles, function(v: Int): Void { Main.ME.options.outlineProjectilesColor = v; }, Main.ME.options.outlineProjectilesColor, this.scrollerFlow).needResize = true;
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
        super.addToggleWidget(GetText.inlineL113(Lang.t, "U29_HUD_TIER_ICONS", null), null, __anon_37227, Main.ME.options.tierIcons, this.scrollerFlow);
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_OVERRIDE_COLOR_{BRUTALITY@BR}_OPTION", null), null, __anon_37228, Main.ME.options.doOverrideBrutalityColor, __anon_37229, Main.ME.options.overrideBrutalityColor, this.scrollerFlow).needResize = true;
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_OVERRIDE_COLOR_{TACTIC@TA}_OPTION", null), null, __anon_37230, Main.ME.options.doOverrideTacticColor, __anon_37231, Main.ME.options.overrideTacticColor, this.scrollerFlow).needResize = true;
        super.addHSVColorWidget(GetText.inlineL113(Lang.t, "U29_OVERRIDE_COLOR_{SURVIVAL@SU}_OPTION", null), null, __anon_37232, Main.ME.options.doOverrideSurvivalColor, __anon_37233, Main.ME.options.overrideSurvivalColor, this.scrollerFlow).needResize = true;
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
        var var8: Int = Std.int(pct);
        var passBlockValues: Array<Int>;
        switch (var8) {
            case 0:
                var var23: hl.Bytes = new hl.Bytes(8);
                var23.setI32(0 << 2, 0);
                var23.setI32(0 + 1 << 2, 1);
                passBlockValues = cast hl.types.ArrayBase.allocI32(var23, 2);
            case 10:
                var var35: hl.Bytes = new hl.Bytes(8);
                var35.setI32(0 << 2, 1);
                var35.setI32(0 + 1 << 2, 9);
                passBlockValues = cast hl.types.ArrayBase.allocI32(var35, 2);
            case 20:
                var var47: hl.Bytes = new hl.Bytes(8);
                var47.setI32(0 << 2, 1);
                var47.setI32(0 + 1 << 2, 4);
                passBlockValues = cast hl.types.ArrayBase.allocI32(var47, 2);
            case 30:
                var var59: hl.Bytes = new hl.Bytes(8);
                var59.setI32(0 << 2, 3);
                var59.setI32(0 + 1 << 2, 7);
                passBlockValues = cast hl.types.ArrayBase.allocI32(var59, 2);
            case 40:
                var var71: hl.Bytes = new hl.Bytes(8);
                var71.setI32(0 << 2, 2);
                var71.setI32(0 + 1 << 2, 3);
                passBlockValues = cast hl.types.ArrayBase.allocI32(var71, 2);
            case 50:
                var var83: hl.Bytes = new hl.Bytes(8);
                var83.setI32(0 << 2, 1);
                var83.setI32(0 + 1 << 2, 1);
                passBlockValues = cast hl.types.ArrayBase.allocI32(var83, 2);
            case 60:
                var var95: hl.Bytes = new hl.Bytes(8);
                var95.setI32(0 << 2, 3);
                var95.setI32(0 + 1 << 2, 2);
                passBlockValues = cast hl.types.ArrayBase.allocI32(var95, 2);
            case 70:
                var var107: hl.Bytes = new hl.Bytes(8);
                var107.setI32(0 << 2, 7);
                var107.setI32(0 + 1 << 2, 3);
                passBlockValues = cast hl.types.ArrayBase.allocI32(var107, 2);
            case 80:
                var var119: hl.Bytes = new hl.Bytes(8);
                var119.setI32(0 << 2, 4);
                var119.setI32(0 + 1 << 2, 1);
                passBlockValues = cast hl.types.ArrayBase.allocI32(var119, 2);
            case 90:
                var var131: hl.Bytes = new hl.Bytes(8);
                var131.setI32(0 << 2, 9);
                var131.setI32(0 + 1 << 2, 1);
                passBlockValues = cast hl.types.ArrayBase.allocI32(var131, 2);
            case 100:
                var var143: hl.Bytes = new hl.Bytes(8);
                var143.setI32(0 << 2, 1);
                var143.setI32(0 + 1 << 2, 0);
                passBlockValues = cast hl.types.ArrayBase.allocI32(var143, 2);
            default:
                var var10: hl.Bytes = new hl.Bytes(8);
                var10.setI32(0 << 2, 1);
                var10.setI32(0 + 1 << 2, 0);
                passBlockValues = cast hl.types.ArrayBase.allocI32(var10, 2);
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
            var var186: Float = cast(v02, Float) * 0.01;
            var var189: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var var190: Float = var189;
            var var192: Int = Std.int(var186 * var190);
            this.scrollerFlow.getProperties(text).paddingLeft = var192;
            this.addForbiddenAlertText(GetText.inlineL113(Lang.t, "Le changement de bande-son n'est possible qu'à l'écran titre.", null));
        }
        super.addSeparator(GetText.inlineL113(Lang.t, "U29_SOUND_SEPARATOR_ADVANCED", null), this.scrollerFlow);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "U29_SFX_VOLUMES_OPTIONS", null), null, () -> this.setSection(OptionsSection.S_SfxVol), this.scrollerFlow);
        super.addSimpleWidget(GetText.inlineL113(Lang.t, "U29_SFX_ADVANCED_OPTIONS", null), null, () -> this.setSection(OptionsSection.S_SfxAdv), this.scrollerFlow);
        super.updateScroller();
    }

    public function showMusic(): Void {
        var var79: Int;
        var var113: Int;
        var var36: Bool;
        var get2: String;
        var get3: String;
        var var53: (Void -> Void);
        var var49: Bool;
        var var179: h2d.Flow;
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
            var var76: Float = cast(v02, Float) * 0.01;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var79 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var79 = hxd.Window.getInstance().get_width();
            }
            var var80: Float = var79;
            var var82: Int = Std.int(var76 * var80);
            this.mainFlow.getProperties(text).paddingLeft = var82;
            return;
        }
        var t: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Choisissez le style musical de la bande-son.", null), Text.COLORS.get("ST"), true, this.mainFlow);
        var layoutKey_2: String = "op_paddingLeftSub";
        var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey_2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey_2;
        }
        var var108: Float = cast(v03, Float) * 0.01;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var113 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var113 = hxd.Window.getInstance().get_width();
        }
        var var115: Float = var113;
        var var117: Int = Std.int(var108 * var115);
        this.mainFlow.getProperties(t).paddingLeft = var117;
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
        var needScroller: Bool = (cast Data.musicPack.all : Array<{ var description: String; var dlc: String; var folderName: String; var id: String; var name: String; var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; }>).length > 5;
        if (needScroller) {
            super.createScroller(1.0);
        }
        var rtIterator2813Rows: Array<{ var description: String; var dlc: String; var folderName: String; var id: String; var name: String; var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; }> = cast Data.musicPack.all;
        var rtIterator2813Index: Int = 0;
        while (rtIterator2813Index < rtIterator2813Rows.length) {
            var pack = rtIterator2813Rows[rtIterator2813Index++];
            var packDlc: String = pack.dlc;
            if (packDlc != null) {
                var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(packDlc);
                if (tool.DLC.installMaskCacheDirty) {
                    var var133: Int = 0;
                    var var134: Int = 1;
                    for (var48 in Type.allEnums(tool.DLCId)) {
                        if (Api.isDlcInstalled(tool.DLC.getSteamId(var48))) {
                            var133 = var133 | var134;
                        }
                        var134 = var134 << 1;
                    }
                    tool.DLC.installMask = var133;
                    tool.DLC.installMaskCacheDirty = false;
                }
                switch (enumFromCdbId) {
                    case RiseOfTheGiant:
                        var36 = tool.DLC.installMask & 1 != 0;
                    case BadSeed:
                        var36 = tool.DLC.installMask & 2 != 0;
                    case FatalFalls:
                        var36 = tool.DLC.installMask & 4 != 0;
                    case TheQueenAndTheSea:
                        var36 = tool.DLC.installMask & 8 != 0;
                    case Purple:
                        var36 = tool.DLC.installMask & 16 != 0;
                }
            } else {
                var36 = true;
            }
            if (var36) {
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
        var var63: Int;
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
            var var60: Float = cast(v02, Float) * 0.01;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var63 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var63 = hxd.Window.getInstance().get_width();
            }
            var var64: Float = var63;
            var var66: Int = Std.int(var60 * var64);
            this.mainFlow.getProperties(text).paddingLeft = var66;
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
        var var57: Int;
        this.title.set_text(GetText.inlineL113(Lang.t, "RÉGIME ALIMENTAIRE", null));
        var t: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Vous pouvez modifier l'aspect des aliments trouvés en jeu. Ce changement n'est qu'esthétique.", null), Text.COLORS.get("ST"), true, this.mainFlow);
        var v02: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftSub") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "op_paddingLeftSub";
        }
        var var55: Float = cast(v02, Float) * 0.01;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var57 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var57 = hxd.Window.getInstance().get_width();
        }
        var var58: Float = var57;
        var var60: Int = Std.int(var55 * var58);
        this.mainFlow.getProperties(t).paddingLeft = var60;
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Omnivore", null), GetText.inlineL113(Lang.t, "Randomize the appearance of food in your runs. You know what they say about a balanced diet.", null), function(): Void {
            var options2: std.Options = Main.ME.options;
            var var4: FoodKind = FoodKind.Random;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options2.foodKind = (Reflect.field(meta, Std.string(var4)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Random, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Carnivore", null), null, function(): Void {
            var options2: std.Options = Main.ME.options;
            var var4: FoodKind = FoodKind.Carnivorous;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options2.foodKind = (Reflect.field(meta, Std.string(var4)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Carnivorous, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Castlevaniesque", null), null, function(): Void {
            var options2: std.Options = Main.ME.options;
            var var4: FoodKind = FoodKind.Castlevanious;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options2.foodKind = (Reflect.field(meta, Std.string(var4)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Castlevanious, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Végétarien", null), null, function(): Void {
            var options2: std.Options = Main.ME.options;
            var var4: FoodKind = FoodKind.Vegetarian;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options2.foodKind = (Reflect.field(meta, Std.string(var4)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Vegetarian, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Frugivore", null), null, function(): Void {
            var options2: std.Options = Main.ME.options;
            var var4: FoodKind = FoodKind.Frugivore;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options2.foodKind = (Reflect.field(meta, Std.string(var4)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Frugivore, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Monstrueux", null), null, function(): Void {
            var options2: std.Options = Main.ME.options;
            var var4: FoodKind = FoodKind.Monstrous;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options2.foodKind = (Reflect.field(meta, Std.string(var4)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Monstrous, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Baguette", null), null, function(): Void {
            var options2: std.Options = Main.ME.options;
            var var4: FoodKind = FoodKind.Baguette;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options2.foodKind = (Reflect.field(meta, Std.string(var4)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Baguette, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Half-Life", null), null, function(): Void {
            var options2: std.Options = Main.ME.options;
            var var4: FoodKind = FoodKind.HalfLife;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options2.foodKind = (Reflect.field(meta, Std.string(var4)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.HalfLife, null);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Cheese", null), null, function(): Void {
            var options2: std.Options = Main.ME.options;
            var var4: FoodKind = FoodKind.Cheese;
            var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
            options2.foodKind = (Reflect.field(meta, Std.string(var4)) : Dynamic).opt[0];
        }, Main.ME.options.get_foodKindEnum() == FoodKind.Cheese, null);
    }

    public function showMods(): Void {
        var localBG: h2d.Graphics = super.createScroller(1.0);
        var modStates: Array<tool.mod.ModManager.ModState> = cast tool.mod.ModManager.instance.getMods();
        this.title.set_text(GetText.inlineL113(Lang.t, "MODS", null));
        var text: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Les nouveaux abonnement de mod peuvent mettre un peu de temps à s'afficher ici.", null), Text.COLORS.get("ST"), true, this.mainFlow);
        text.set_maxWidth(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) : Int));
        text.set_textAlign(h2d.Align.Center);
        super.addRadioWidget(GetText.inlineL113(Lang.t, "Aucun", null), null, function(): Void { this.activatedMods = ([] : Array<haxe.Int64>); }, this.activatedMods.length == 0, this.scrollerFlow);
        for (modState in modStates) {
            var index: Int;
            index = 0;
            while (true) {
                var var39: Bool;
                if (index < this.activatedMods.length) {
                    var var35: haxe.Int64;
                    var35 = this.activatedMods[index];
                    var int642: haxe.Int64;
                    int642 = (modState.item.id : UID).getInt64();
                    var39 = var35.high != int642.high || var35.low != int642.low;
                } else {
                    var39 = false;
                }
                if (!var39) {
                    break;
                }
                index++;
            }
            var enable: Bool;
            enable = index < this.activatedMods.length;
            var untranslated2: String;
            untranslated2 = Lang.t.untranslated(modState.name);
            var var100: String = enable || modState.isCompatibleWith(cast this.activatedMods) ? (modState.shouldWarn ? GetText.inlineL113(Lang.t, "Attention, ce mod peut débloquer certains objets automatiquement.", null) : null) : GetText.inlineL113(Lang.t, "Ce mod n'est pas compatible avec ceux déjà activés", null);
            var var40: (Void -> Bool);
            var40 = () -> {
        var activatedMods2: Array<haxe.Int64>;
        var var25: Bool;
        if (enable) {
            var index: Int = 0;
            while (true) {
                activatedMods2 = this.activatedMods;
                if (index < activatedMods2.length) {
                    var var8 = this.activatedMods[index];
                    var int64 = (modState.item.id : UID).getInt64();
                    var25 = var8.high != int64.high || var8.low != int64.low;
                } else {
                    var25 = false;
                }
                if (!var25) {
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
            tw = super.addToggleWidget(untranslated2, var100, var40, enable, this.scrollerFlow);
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
            var mainFlow2: h2d.Flow = this.mainFlow;
            var bg2: BG = this.bg;
            var var146: String = (bg2.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v02: Null<Float> = (cast Data.gui.byId.get(var146) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + var146;
            }
            var process2: Process = bg2.process;
            var var150: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var pixelScale: Float = this.get_pixelScale();
            var var155: Float = cast(v02, Float) * 0.01 * var150 + Std.int(pixelScale);
            mainFlow2.posChanged = true;
            mainFlow2.y = var155;
        }
        this.mainFlow.set_verticalSpacing(0);
        var var163: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var171:Float = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) - this.mainFlow.y;
        var maskHeight:Float = var171;
        var bg3: BG = this.bg;
        var var174: String = (bg3.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v06: Null<Float> = (cast Data.gui.byId.get(var174) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + var174;
        }
        var process3: Process = bg3.process;
        {
            var var185: Float = cast(v06, Float) * 0.01 * (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            maskHeight -= var185;
            this.cbmpScroller=new h2d.Mask(var163,Std.int(maskHeight),null);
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
        this.creditsFlow.set_verticalAlign(h2d.FlowAlign.Top);
        var f: h2d.Flow = new h2d.Flow(this.creditsFlow);
        f.set_minWidth(f.set_maxWidth(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) >> 1)));
        f.set_isVertical(true);
        var ctlKey3246 = "op_paddingLeftSub";
        var v03: Null<Float> = (cast Data.gui.byId.get(ctlKey3246) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + ctlKey3246;
        }
        var var235: Float = cast(v03, Float) * 0.01;
        f.set_paddingLeft(Std.int(var235 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.5));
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
        var var695: Float = cast(v04, Float) * 0.01;
        thanks.set_paddingRight(Std.int(var695 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.5));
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
        var var726: Float = this.get_pixelScale() * 0.4;
        cncLogo.posChanged = true;
        cncLogo.scaleX = var726;
        cncLogo.posChanged = true;
        cncLogo.scaleY = var726;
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
            logos.set_horizontalAlign(h2d.FlowAlign.Middle);
            logos.set_horizontalSpacing(Std.int(this.get_pixelScale() * 10.0));
            var createWidgetLogo = function(this_:String, text:String, idImg:String):Void {
                var ow: OptionWidget = new OptionWidget(this, logos);
                ow.set_verticalAlign(h2d.FlowAlign.Middle);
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
                fbLogo.posChanged = true;
                fbLogo.scaleX = pixelScale;
                fbLogo.posChanged = true;
                fbLogo.scaleY = pixelScale;
                ow.set_paddingLeft(0);
                var text1: Text = Assets.makeText(this_, null, true, ow);
                ow.onValidate = () -> Main.openURL(idImg);
                ow.getGlobalX = () -> this.selection.parent.globalToLocal(text1.localToGlobal(null)).x;
                ow.getGlobalY = () -> this.selection.parent.globalToLocal(text1.localToGlobal(null)).y;
                var selection2: HSprite = this.selection;
                var var36: h2d.col.IPoint;
                if (!selection2.destroyed && selection2.lib != null && selection2.groupName != null && selection2.frameData != null) {
                    var frameData2: FrameData = selection2.frameData;
                    selection2.rawTile.setPosition(frameData2.x, frameData2.y);
                    selection2.rawTile.setSize(frameData2.wid, frameData2.hei);
                    var realX2: Float = frameData2.realX;
                    var realY2: Float = frameData2.realY;
                    var realWid2: Float = frameData2.realWid;
                    var realHei2: Float = frameData2.realHei;
                    var36 = new h2d.col.IPoint();
                    var p228 = selection2.pivot;
                    if (!p228.isUndefined && !p228.usingFactor) {
                        var36.x = -Std.int(selection2.pivot.coordX + realX2);
                        var36.y = -Std.int(selection2.pivot.coordY + realY2);
                    } else {
                        var p232 = selection2.pivot;
                        if (!p232.isUndefined && p232.usingFactor) {
                            var36.x = -Std.int(realWid2 * selection2.pivot.centerFactorX + realX2);
                            var36.y = -Std.int(realHei2 * selection2.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth: Float = selection2.rawTile.width;
                    var rawTileHeight: Float = selection2.rawTile.height;
                    var36 = new h2d.col.IPoint();
                    var p241 = selection2.pivot;
                    if (!p241.isUndefined && !p241.usingFactor) {
                        var36.x = -Std.int(selection2.pivot.coordX);
                        var36.y = -Std.int(selection2.pivot.coordY);
                    } else {
                        var p245 = selection2.pivot;
                        if (!p245.isUndefined && p245.usingFactor) {
                            var36.x = -Std.int(rawTileWidth * selection2.pivot.centerFactorX);
                            var36.y = -Std.int(rawTileHeight * selection2.pivot.centerFactorY);
                        }
                    }
                }
                selection2.rawTile.dx = var36.x;
                selection2.rawTile.dy = var36.y;
                var rawTileWidth2: Float = selection2.rawTile.width;
                var var141: Int = Std.int(this.get_pixelScale() * rawTileWidth2);
                ow.getProperties(text1).minWidth = var141;
                ow.interactive.onClick = function(e:hxd.Event):Void { this.onValidate(); };
                ow.interactive.onOver = function(e:hxd.Event):Void {
                    if (!this.cd.fastCheck.exists(285212672)) {
                        var indexOf2 = this.widgets.indexOf(ow, null);
                        this.select(indexOf2, false);
                    }
                };
                var owInteractive: h2d.Interactive = ow.interactive;
                owInteractive.posChanged = true;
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
            var var835: Float = cast(v05, Float) * 0.01;
            var var45 = Std.int(var835 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()));
            var boxScroller2: UIBox = this.boxScroller;
            var var852: Int = var45 - (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2);
            var newX:Float = var852 - Std.int(this.get_pixelScale()*20.0);
            boxScroller3.posChanged = true;
            boxScroller3.x = newX;
            boxScroller3.posChanged = true;
            boxScroller3.y = this.cbmpScroller.height * 0.05;
        }
        this.cbmpScroller.addChild(this.boxScroller);
        var var868: Null<Float> = 0.5;
        var var136: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var cbmpScroller3: h2d.Object<Dynamic> = this.cbmpScroller;
        if (var136 == null) {
            var136 = 0.0;
        }
        if (var868 == null) {
            var868 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (cbmpScroller3 != null) {
            cbmpScroller3.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var868, Float);
        pivot2.centerFactorY = cast(var136, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale2: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale2;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale2;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var var905: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.x = var905;
        sliderScroller3.posChanged = true;
        sliderScroller3.y = this.boxScroller.y;
        interactive.onWheel = function(e: hxd.Event) {
            var var45: Float;
            var var19: ((Float) -> Void);
            var outerHeight: Int = this.creditsFlow.get_outerHeight();
            if (this.cbmpScroller.height < outerHeight) {
                if (e.wheelDelta > 0.0) {
                    var arg0CreditsFlow: h2d.Flow = this.creditsFlow;
                    var var34: Float = arg0CreditsFlow.y - Std.int(this.get_pixelScale() * 40.0);
                    arg0CreditsFlow.posChanged = true;
                    arg0CreditsFlow.y = var34;
                } else {
                    if (e.wheelDelta < 1.0) {
                        var arg0CreditsFlow2: h2d.Flow = this.creditsFlow;
                        var45 = arg0CreditsFlow2.y + Std.int(this.get_pixelScale() * 40.0);
                        arg0CreditsFlow2.posChanged = true;
                        arg0CreditsFlow2.y = var45;
                    }
                }
                var creditsFlowY: Float = this.creditsFlow.y;
                if (creditsFlowY > 0.0) {
                    var arg0CreditsFlow3: h2d.Flow = this.creditsFlow;
                    arg0CreditsFlow3.posChanged = true;
                    arg0CreditsFlow3.y = 0.0;
                }
                var creditsFlowY2: Float = this.creditsFlow.y;
                if (creditsFlowY2 < -this.creditsFlow.get_outerHeight() + this.cbmpScroller.height) {
                    var arg0CreditsFlow4: h2d.Flow = this.creditsFlow;
                    var target:Float = -this.creditsFlow.get_outerHeight() + this.cbmpScroller.height;
                    arg0CreditsFlow4.posChanged = true;
                    arg0CreditsFlow4.y = target;
                }
                var arg0Tw: Tweenie = this.tw;
                var boxScrollerY: Float = this.boxScroller.y;
                var arg0BoxScroller: UIBox = this.boxScroller;
                var hei2: Int = arg0BoxScroller.hei;
                var var74: Float = arg0BoxScroller.padV * arg0BoxScroller.get_pixelScale();
                var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
                    var arg0SliderScroller: HSprite = this.sliderScroller;
                    arg0SliderScroller.posChanged = true;
                    arg0SliderScroller.y = cast(_setV, Float);
                }, null, boxScrollerY + (hei2 + Std.int(var74) * 2) * -(this.creditsFlow.y / (this.creditsFlow.get_outerHeight() - this.cbmpScroller.height)), null, 200.0);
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
        var var34: Float = cast(v02, Float) * 0.01;
        var var37: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var39: Float = var34 * var37;
        var var43: Int = Std.int(var39 + 10.0 * this.get_pixelScale());
        this.scrollerFlow.getProperties(text2).paddingLeft = var43;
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
            this.mainFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
            this.mainFlow.set_minWidth(this.mainFlow.set_maxWidth(cast((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()), Int)));
            Assets.makeText(GetText.inlineL113(Lang.t, "Chargement...", null), null, true, this.mainFlow);
            if (!this.cd.fastCheck.exists(310378496)) {
                tool.ServerApi.getStreamStatus(this.onStreamStatus);
            }
        } else {
            var streamStatus2: tool.Result = this.streamStatus;
            var var108: Int;
            var var144: Int;
            switch (streamStatus2) {
                case Error(e):
                    this.mainFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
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
                    var var139: Float = cast(v02, Float) * 0.01;
                    if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                        var144 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                    } else {
                        var144 = hxd.Window.getInstance().get_width();
                    }
                    var var150: Int = Std.int((var139 * var144) * 1.5);
                    this.mainFlow.getProperties(warningText).paddingLeft = var150;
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
                            var var236: Int = Std.int(this.get_pixelScale() * 25.0);
                            this.scrollerFlow.getProperties(tw).paddingLeft = var236;
                            tw = super.addToggleWidget(GetText.inlineL113(Lang.t, "Autoriser le Poulet à parler.", null), GetText.inlineL113(Lang.t, "Le spectateur qui contrôle le Poulet pourra le faire parler.", null), function(): Bool {
                                return Main.ME.options.twitchChickenSpeak = !Main.ME.options.twitchChickenSpeak;
                            }, Main.ME.options.twitchChickenSpeak, this.scrollerFlow);
                            var var57: Int = Std.int(this.get_pixelScale() * 25.0);
                            this.scrollerFlow.getProperties(tw).paddingLeft = var57;
                            if (pr.Game.ME != null && !pr.Game.ME.destroyed && en.tpet.CaptainChicken.getCurrent() != null) {
                                var sw: OptionWidget = super.addSimpleWidget(GetText.inlineL113(Lang.t, "Bannir le Poulet actuel", null), null, function(): Void {
                                    var current: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
                                    var u: String = (current == null ? null : current.userNick);
                                    var twitch2: tool.TwitchIrc = pr.Game.ME.twitch;
                                    var var18: String = GetText.inlineL113(Lang.t, "::user:: a été destitué du rôle de Poulet.", { _user: "@" + u });
                                    twitch2.sendMessage(((twitch2.mainChannel == null ? "__main" : twitch2.mainChannel)), var18);
                                    pr.Game.ME.log.twitch(GetText.inlineL113(Lang.t, "::user::, vous avez été destitué de votre rôle de Poulet, un nouveau vote a été lancé.", { _user: "@" + u }), null, 16711680, Assets.getItem("Flask1"));
                                    pr.Game.ME.banCurrentChicken();
                                }, 0, this.scrollerFlow);
                                var var67: Int = Std.int(this.get_pixelScale() * 25.0);
                                this.scrollerFlow.getProperties(sw).paddingLeft = var67;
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
        var twitchVotes2: Array<tool.Cooldown.TwitchVote> = cast pr.Game.ME.twitchVotes;
        for (tv in twitchVotes2) {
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
        inline function setY(o: h2d.Object<Dynamic>, v: Float): Void {
            o.posChanged = true;
            o.y = v;
        }
        super.update();
        if (!this.cd.fastCheck.exists(285212672)) {
            if (this.curSection == OptionsSection.S_Credits && this.creditsFlow != null && this.cbmpScroller != null) {
                if (this.creditsFlow.get_outerHeight() > this.cbmpScroller.height) {
                    var controller2: tool.Controller.ControllerAccess;
                    controller2 = this.controller;
                    var var131: Bool;
                    var rtInputAction568: Int = 12;
                    if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                        var parent2: tool.Controller = controller2.parent;
                        var var111: Bool;
                        if (!parent2.padIsDown(parent2.get_bindings().padA[rtInputAction568]) && !parent2.padIsDown(parent2.get_bindings().padB[rtInputAction568]) && !parent2.padIsDown(parent2.get_bindings().padC[rtInputAction568])) {
                            var var77: Int = parent2.get_bindings().primary[rtInputAction568];
                            var var24: Bool;
                            if (!((parent2.mode & tool.Controller.ENABLE_KEY == 0 || var77 < 0 ? false : hxd.Key.isDown(var77)))) {
                                var var89: Int = parent2.get_bindings().secondary[rtInputAction568];
                                if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var89 < 0) {
                                    var24 = false;
                                } else {
                                    var24 = hxd.Key.isDown(var89);
                                }
                            } else {
                                var24 = true;
                            }
                            if (!var24) {
                                var var101: Int = parent2.get_bindings().third[rtInputAction568];
                                var111 = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var101 < 0 ? false : hxd.Key.isDown(var101));
                            } else {
                                var111 = true;
                            }
                        } else {
                            var111 = true;
                        }
                        var131 = var111 || parent2.padIsDown(parent2.defaultInputsForDir(rtInputAction568)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(rtInputAction568)[1]);
                    } else {
                        var131 = false;
                    }
                    if (var131) {
                        var creditsFlow2: h2d.Flow;
                        creditsFlow2 = this.creditsFlow;
                        var var138: Float;
                        var138 = this.creditsFlow.y - Std.int(this.get_pixelScale() * 2.0);
                        var var144: Float;
                        var144 = this.cbmpScroller.height - this.creditsFlow.get_outerHeight();
                        creditsFlow2.posChanged = true;
                        creditsFlow2.y = ((var138 < var144 ? var144 : var138));
                    }
                    var controller3: tool.Controller.ControllerAccess;
                    controller3 = this.controller;
                    var var243: Bool;
                    var rtInputAction3625: Int = 10;
                    if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                        var parent3: tool.Controller = controller3.parent;
                        var var223: Bool;
                        if (!parent3.padIsDown(parent3.get_bindings().padA[rtInputAction3625]) && !parent3.padIsDown(parent3.get_bindings().padB[rtInputAction3625]) && !parent3.padIsDown(parent3.get_bindings().padC[rtInputAction3625])) {
                            var var186: Int = parent3.get_bindings().primary[rtInputAction3625];
                            var var209: Bool;
                            if (!((parent3.mode & tool.Controller.ENABLE_KEY == 0 || var186 < 0 ? false : hxd.Key.isDown(var186)))) {
                                var var200: Int = parent3.get_bindings().secondary[rtInputAction3625];
                                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var200 < 0) {
                                    var209 = false;
                                } else {
                                    var209 = hxd.Key.isDown(var200);
                                }
                            } else {
                                var209 = true;
                            }
                            if (!var209) {
                                var var213: Int = parent3.get_bindings().third[rtInputAction3625];
                                var223 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var213 < 0 ? false : hxd.Key.isDown(var213));
                            } else {
                                var223 = true;
                            }
                        } else {
                            var223 = true;
                        }
                        var243 = var223 || parent3.padIsDown(parent3.defaultInputsForDir(rtInputAction3625)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(rtInputAction3625)[1]);
                    } else {
                        var243 = false;
                    }
                    if (var243) {
                        var creditsFlow3: h2d.Flow;
                        creditsFlow3 = this.creditsFlow;
                        var var254: Float;
                        var254 = this.creditsFlow.y + Std.int(this.get_pixelScale() * 2.0);
                        creditsFlow3.posChanged = true;
                        creditsFlow3.y = (var254 > 0.0 ? 0.0 : var254);
                    }
                    var sliderScroller2: HSprite;
                    sliderScroller2 = this.sliderScroller;
                    setY(sliderScroller2, this.boxScroller.y + ({ var box: UIBox = this.boxScroller; box.hei + Std.int(box.padV * box.get_pixelScale()) * 2; }) * -(this.creditsFlow.y / (this.creditsFlow.get_outerHeight() - this.cbmpScroller.height)));
                }
            }
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var363: Bool;
            var rtInputAction7225: Int = 9;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                var parent4: tool.Controller = controller4.parent;
                if (!parent4.padIsPressed(parent4.get_bindings().padA[rtInputAction7225]) && !parent4.padIsPressed(parent4.get_bindings().padB[rtInputAction7225]) && !parent4.padIsPressed(parent4.get_bindings().padC[rtInputAction7225])) {
                    var var324: Int = parent4.get_bindings().primary[rtInputAction7225];
                    var var348: Bool;
                    if (!((parent4.mode & tool.Controller.ENABLE_KEY == 0 || var324 < 0 ? false : hxd.Key.isPressed(var324)))) {
                        var var338: Int = parent4.get_bindings().secondary[rtInputAction7225];
                        if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || var338 < 0) {
                            var348 = false;
                        } else {
                            var348 = hxd.Key.isPressed(var338);
                        }
                    } else {
                        var348 = true;
                    }
                    if (!var348) {
                        var var352: Int = parent4.get_bindings().third[rtInputAction7225];
                        var363 = (parent4.mode & tool.Controller.ENABLE_KEY == 0 || var352 < 0 ? false : hxd.Key.isPressed(var352));
                    } else {
                        var363 = true;
                    }
                } else {
                    var363 = true;
                }
            } else {
                var363 = false;
            }
            if (var363 && this.isOnAModSection() && this.killOnBack) {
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
        var selection2: HSprite = this.selection;
        var alpha2: Float = selection2.alpha;
        var var9: Float;
        if (this.cd.fastCheck.exists(285212672)) {
            var9 = (0.5 + 0.25 * Math.cos(this.ftime * 0.5) - this.selection.alpha) * 0.2;
        } else {
            var var37: Float = this.ftime * 0.1;
            var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
            }
            var9 = (0.8 + 0.2 * Math.cos(var37 * cast(v02, Float)) - this.selection.alpha) * 0.2;
        }
        selection2.alpha = alpha2 + var9;
        var controller = this.controller;
        if (controller.manualLock || controller.parent.isLocked || controller.parent.exclusiveId != null && controller.parent.exclusiveId != controller.id || Sys.time() < controller.parent.suspendTimer || this.widgets.length == 0) {
            this.selection.alpha = 0.0;
        }
    }

    public static function __anon_37138(): Void {
        std.Options.reset();
        Pkg_libs_Process.resizeAll();
    }

    public static function __anon_37139(): Void {
    }

    public static function __anon_37152(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsHoldToAttack: Bool = Main.ME.options.holdToAttack;
        options2.holdToAttack = !optionsHoldToAttack;
        return !optionsHoldToAttack;
    }

    public static function __anon_37153(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsHoldToJump: Bool = Main.ME.options.holdToJump;
        options2.holdToJump = !optionsHoldToJump;
        return !optionsHoldToJump;
    }

    public static function __anon_37154(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsPressToggleShield: Bool = Main.ME.options.pressToggleShield;
        options2.pressToggleShield = !optionsPressToggleShield;
        return !optionsPressToggleShield;
    }

    public static function __anon_37155(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsHoldToDodge: Bool = Main.ME.options.holdToDodge;
        options2.holdToDodge = !optionsHoldToDodge;
        return !optionsHoldToDodge;
    }

    public static function __anon_37156(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsStopDodgeOnCliff: Bool = Main.ME.options.stopDodgeOnCliff;
        options2.stopDodgeOnCliff = !optionsStopDodgeOnCliff;
        return !optionsStopDodgeOnCliff;
    }

    public static function __anon_37157(): Bool {
        var optionsTimerPermanent: Int = Main.ME.options.timerPermanent;
        if (optionsTimerPermanent != 0) {
            Main.ME.options.timerPermanent = 0;
        }
        return Main.ME.options.timerPermanent == 0;
    }

    public static function __anon_37158(): Bool {
        var optionsTimerPermanent: Int = Main.ME.options.timerPermanent;
        if (optionsTimerPermanent != 1) {
            Main.ME.options.timerPermanent = 1;
        }
        return Main.ME.options.timerPermanent == 1;
    }

    public static function __anon_37159(): Bool {
        var optionsTimerPermanent: Int = Main.ME.options.timerPermanent;
        if (optionsTimerPermanent != 2) {
            Main.ME.options.timerPermanent = 2;
        }
        return Main.ME.options.timerPermanent == 2;
    }

    public static function __anon_37166(): Void {
    }

    public static function __anon_37167(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsControlTuto: Bool = Main.ME.options.controlTuto;
        options2.controlTuto = !optionsControlTuto;
        return !optionsControlTuto;
    }

    public static function __anon_37168(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsShowDodgeCd: Bool = Main.ME.options.showDodgeCd;
        options2.showDodgeCd = !optionsShowDodgeCd;
        return !optionsShowDodgeCd;
    }

    public static function __anon_37169(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsEnemyAnnounce: Bool = Main.ME.options.enemyAnnounce;
        options2.enemyAnnounce = !optionsEnemyAnnounce;
        return !optionsEnemyAnnounce;
    }

    public static function __anon_37170(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsOffScreenAnnounceOff: Bool = Main.ME.options.offScreenAnnounceOff;
        options2.offScreenAnnounceOff = !optionsOffScreenAnnounceOff;
        return !optionsOffScreenAnnounceOff;
    }

    public static function __anon_37172(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsDisableLoreRooms: Bool = Main.ME.options.disableLoreRooms;
        options2.disableLoreRooms = !optionsDisableLoreRooms;
        return !optionsDisableLoreRooms;
    }

    public static function __anon_37173(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsSkipCinematics: Bool = Main.ME.options.skipCinematics;
        options2.skipCinematics = !optionsSkipCinematics;
        return !optionsSkipCinematics;
    }

    public static function __anon_37174(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsDisableSlowMo: Bool = Main.ME.options.disableSlowMo;
        options2.disableSlowMo = !optionsDisableSlowMo;
        return !optionsDisableSlowMo;
    }

    public static function __anon_37175(): Bool {
        Cloud.enable(!Cloud.isEnabledForApp());
        tool.File.saveSteamCloudStatus();
        if (tool.File.canTransfer()) {
            if (Cloud.isEnabledForApp()) {
                new Confirmation(null, GetText.inlineL113(Lang.t, "Souhaitez-vous transférer vos sauvegardes locales sur Steam Cloud ?\nAttention, si vous aviez déjà des sauvegardes sur Steam Cloud, elles seront définitivement perdues !", null), () -> tool.File.transferLocalToCloud(), __anon_37177, null, null, null);
            } else {
                new Confirmation(null, GetText.inlineL113(Lang.t, "Souhaitez-vous transférer vos sauvegardes Steam Cloud sur votre ordinateur ?\nAttention, si vous aviez déjà des sauvegarde locales, elles seront définitivement perdues !", null), () -> tool.File.transferCloudToLocal(), __anon_37179, null, null, null);
            }
        }
        return Cloud.isEnabledForApp();
    }

    public static function __anon_37177(): Void {
    }

    public static function __anon_37179(): Void {
    }

    public static function __anon_37180(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsShowModsUI: Bool = Main.ME.options.showModsUI;
        options2.showModsUI = !optionsShowModsUI;
        return !optionsShowModsUI;
    }

    public static function __anon_37183(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsVsync: Bool = Main.ME.options.vsync;
        options2.vsync = !optionsVsync;
        return !optionsVsync;
    }

    public static function __anon_37184(v: Int): Void {
        Main.ME.options.titleScreen = v;
        if (TitleScreen.ME != null && TitleScreen.ME.titleScreenBg != null) {
            TitleScreen.ME.resetTitleScreen();
        }
    }

    public static function __anon_37185(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsSynergyFeedback: Bool = Main.ME.options.synergyFeedback;
        options2.synergyFeedback = !optionsSynergyFeedback;
        return Main.ME.options.synergyFeedback;
    }

    public static function __anon_37186(arg0: __ClosureCtx_24168, available_fonts: Int): Void {
        Main.ME.options.font = (switch (arg0) { case __ClosureCtx_24168.Ctx(_, __param): __param; })[available_fonts];
        Lang.set(Lang.LANG);
        (switch (arg0) { case __ClosureCtx_24168.Ctx(__param, _): __param; }).onResize();
    }

    public static function __anon_37187(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsHideCursePopup: Bool = Main.ME.options.hideCursePopup;
        options2.hideCursePopup = !optionsHideCursePopup;
        return !optionsHideCursePopup;
    }

    public static function __anon_37191(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsHideControls: Bool = Main.ME.options.hideControls;
        options2.hideControls = !optionsHideControls;
        return !optionsHideControls;
    }

    public static function __anon_37192(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsCritFeedback: Bool = Main.ME.options.critFeedback;
        options2.critFeedback = !optionsCritFeedback;
        if (pr.Game.ME != null && pr.Game.ME.hero != null && !Main.ME.options.critFeedback) {
            for (weapon in pr.Game.ME.hero.weaponsManager.mainWeapons) {
                if (weapon != null) {
                    weapon.stopCritFeedback();
                }
            }
        }
        return Main.ME.options.critFeedback;
    }

    public static function __anon_37193(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsShowLifeAsPct: Bool = Main.ME.options.showLifeAsPct;
        options2.showLifeAsPct = !optionsShowLifeAsPct;
        return !optionsShowLifeAsPct;
    }

    public static function __anon_37194(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsShowKillCount: Bool = Main.ME.options.showKillCount;
        options2.showKillCount = !optionsShowKillCount;
        return !optionsShowKillCount;
    }

    public static function __anon_37195(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsDisplayMilliseconds: Bool = Main.ME.options.displayMilliseconds;
        options2.displayMilliseconds = !optionsDisplayMilliseconds;
        return !optionsDisplayMilliseconds;
    }

    public static function __anon_37196(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsDisplaySeed: Bool = Main.ME.options.displaySeed;
        options2.displaySeed = !optionsDisplaySeed;
        return !optionsDisplaySeed;
    }

    public static function __anon_37197(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsLightFlashes: Bool = Main.ME.options.lightFlashes;
        options2.lightFlashes = !optionsLightFlashes;
        return !optionsLightFlashes;
    }

    public static function __anon_37198(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsNoBlood: Bool = Main.ME.options.noBlood;
        options2.noBlood = !optionsNoBlood;
        return !optionsNoBlood;
    }

    public static function __anon_37199(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsAltFakeBlackWalls: Bool = Main.ME.options.altFakeBlackWalls;
        options2.altFakeBlackWalls = !optionsAltFakeBlackWalls;
        return !optionsAltFakeBlackWalls;
    }

    public static function __anon_37200(): Bool {
        var options2: std.Options = Main.ME.options;
        var v: Bool = !Main.ME.options.backgroundDarkenerShow;
        options2.backgroundDarkenerShow = v;
        return v;
    }

    public static function __anon_37203(): Bool {
        var options2: std.Options = Main.ME.options;
        var v: Bool = !Main.ME.options.textBackground;
        options2.textBackground = v;
        return v;
    }

    public static function __anon_37206(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsInvertPlayerMovements: Bool = Main.ME.options.invertPlayerMovements;
        options2.invertPlayerMovements = !optionsInvertPlayerMovements;
        return !optionsInvertPlayerMovements;
    }

    public static function __anon_37207(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsInvertCameraMovements: Bool = Main.ME.options.invertCameraMovements;
        options2.invertCameraMovements = !optionsInvertCameraMovements;
        return !optionsInvertCameraMovements;
    }

    public static function __anon_37208(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsScreenShakes: Bool = Main.ME.options.screenShakes;
        options2.screenShakes = !optionsScreenShakes;
        return !optionsScreenShakes;
    }

    public static function __anon_37213(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsOutlineHero: Bool = Main.ME.options.outlineHero;
        options2.outlineHero = !optionsOutlineHero;
        if (pr.Game.ME != null && pr.Game.ME.hero != null) {
            if (Main.ME.options.outlineHero) {
                pr.Game.ME.hero.enableOutline();
            } else {
                pr.Game.ME.hero.disableOutline();
            }
        }
        return Main.ME.options.outlineHero;
    }

    public static function __anon_37214(v: Int): Void {
        Main.ME.options.outlineHeroColor = v;
        if (pr.Game.ME != null && pr.Game.ME.hero != null) {
            pr.Game.ME.hero.setOutlineColor(-16777216 | v);
            pr.Game.ME.hero.enableOutline();
        }
    }

    public static function __anon_37221(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsOutlineProjectiles: Bool = Main.ME.options.outlineProjectiles;
        options2.outlineProjectiles = !optionsOutlineProjectiles;
        return !optionsOutlineProjectiles;
    }

    public static function __anon_37227(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsTierIcons: Bool = Main.ME.options.tierIcons;
        options2.tierIcons = !optionsTierIcons;
        if (HUD != null && HUD.ME != null && pr.Game.ME.hero != null) {
            HUD.ME.refreshItems();
        }
        return Main.ME.options.tierIcons;
    }

    public static function __anon_37228(): Bool {
        var options2: std.Options = Main.ME.options;
        var v: Bool = !Main.ME.options.doOverrideBrutalityColor;
        options2.doOverrideBrutalityColor = v;
        Text.applyTierColors();
        return v;
    }

    public static function __anon_37229(v: Int): Void {
        Main.ME.options.overrideBrutalityColor = v;
        Text.applyTierColors();
    }

    public static function __anon_37230(): Bool {
        var options2: std.Options = Main.ME.options;
        var v: Bool = !Main.ME.options.doOverrideTacticColor;
        options2.doOverrideTacticColor = v;
        Text.applyTierColors();
        return v;
    }

    public static function __anon_37231(v: Int): Void {
        Main.ME.options.overrideTacticColor = v;
        Text.applyTierColors();
    }

    public static function __anon_37232(): Bool {
        var options2: std.Options = Main.ME.options;
        var v: Bool = !Main.ME.options.doOverrideSurvivalColor;
        options2.doOverrideSurvivalColor = v;
        Text.applyTierColors();
        return v;
    }

    public static function __anon_37233(v: Int): Void {
        Main.ME.options.overrideSurvivalColor = v;
        Text.applyTierColors();
    }

    public static function __anon_37237(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsMute: Bool = Main.ME.options.mute;
        options2.mute = !optionsMute;
        return !optionsMute;
    }

    public static function __anon_37242(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsPlayShopMusic: Bool = Main.ME.options.playShopMusic;
        options2.playShopMusic = !optionsPlayShopMusic;
        return !optionsPlayShopMusic;
    }

    public static function __anon_37243(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsPlayElevatorMusic: Bool = Main.ME.options.playElevatorMusic;
        options2.playElevatorMusic = !optionsPlayElevatorMusic;
        return !optionsPlayElevatorMusic;
    }

    public static function __anon_37247(k: String): Void {
        var refresh: Bool = Main.ME.options.get_musicKind() != k;
        Main.ME.options.set_musicKind(k);
        if (TitleScreen.ME != null && TitleScreen.ME.titleScreenBg != null) {
            TitleScreen.ME.refreshMusic(k);
        }
        if (refresh) {
            tool.MusicManager.refreshMusic();
        }
    }

    public static function __anon_37256(v: Int): Void {
        Main.ME.options.sfxThresholdId = v;
        switch (v) {
            case 0:
                Main.ME.options.sfxThreshold = -1;
            case 1:
                Main.ME.options.sfxThreshold = 12;
            case 2:
                Main.ME.options.sfxThreshold = 9;
            case 3:
                Main.ME.options.sfxThreshold = 6;
        }
    }

    public static function __anon_37267(): Void {
        var options2: std.Options = Main.ME.options;
        var var4: FoodKind = FoodKind.Random;
        options2.foodKind = (Reflect.field(haxe.rtti.Meta.getFields(FoodKind), Std.string(var4)) : Dynamic).opt[0];
    }

    public static function __anon_37268(): Void {
        var options2: std.Options = Main.ME.options;
        var var4: FoodKind = FoodKind.Carnivorous;
        options2.foodKind = (Reflect.field(haxe.rtti.Meta.getFields(FoodKind), Std.string(var4)) : Dynamic).opt[0];
    }

    public static function __anon_37269(): Void {
        var options2: std.Options = Main.ME.options;
        var var4: FoodKind = FoodKind.Castlevanious;
        options2.foodKind = (Reflect.field(haxe.rtti.Meta.getFields(FoodKind), Std.string(var4)) : Dynamic).opt[0];
    }

    public static function __anon_37270(): Void {
        var options2: std.Options = Main.ME.options;
        var var4: FoodKind = FoodKind.Vegetarian;
        options2.foodKind = (Reflect.field(haxe.rtti.Meta.getFields(FoodKind), Std.string(var4)) : Dynamic).opt[0];
    }

    public static function __anon_37271(): Void {
        var options2: std.Options = Main.ME.options;
        var var4: FoodKind = FoodKind.Frugivore;
        options2.foodKind = (Reflect.field(haxe.rtti.Meta.getFields(FoodKind), Std.string(var4)) : Dynamic).opt[0];
    }

    public static function __anon_37272(): Void {
        var options2: std.Options = Main.ME.options;
        var var4: FoodKind = FoodKind.Monstrous;
        options2.foodKind = (Reflect.field(haxe.rtti.Meta.getFields(FoodKind), Std.string(var4)) : Dynamic).opt[0];
    }

    public static function __anon_37273(): Void {
        var options2: std.Options = Main.ME.options;
        var var4: FoodKind = FoodKind.Baguette;
        options2.foodKind = (Reflect.field(haxe.rtti.Meta.getFields(FoodKind), Std.string(var4)) : Dynamic).opt[0];
    }

    public static function __anon_37274(): Void {
        var options2: std.Options = Main.ME.options;
        var var4: FoodKind = FoodKind.HalfLife;
        options2.foodKind = (Reflect.field(haxe.rtti.Meta.getFields(FoodKind), Std.string(var4)) : Dynamic).opt[0];
    }

    public static function __anon_37275(): Void {
        var options2: std.Options = Main.ME.options;
        var var4: FoodKind = FoodKind.Cheese;
        options2.foodKind = (Reflect.field(haxe.rtti.Meta.getFields(FoodKind), Std.string(var4)) : Dynamic).opt[0];
    }

    public static function __anon_37278(f: __ClosureCtx_24180, this_: String, text: String, idImg: String): Void {
        var ow: OptionWidget = new OptionWidget((switch (f) { case __ClosureCtx_24180.Ctx(_, __param): __param; }), (switch (f) { case __ClosureCtx_24180.Ctx(__param, _): __param; }));
        ow.set_verticalAlign(h2d.FlowAlign.Middle);
        (switch (f) { case __ClosureCtx_24180.Ctx(_, __param): __param; }).widgets.push(ow);
        var fbLogo: HSprite = new HSprite(Assets.ui, text);
        if (ow != null) {
            ow.addChild(fbLogo);
        }
        var fbLogoPivot: SpritePivot = fbLogo.pivot;
        fbLogoPivot.centerFactorX = 0.0;
        fbLogoPivot.centerFactorY = 0.0;
        fbLogoPivot.usingFactor = true;
        fbLogoPivot.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            fbLogo.smooth = zzSmooth2;
        }
        var pixelScale: Float = (switch (f) { case __ClosureCtx_24180.Ctx(_, __param): __param; }).get_pixelScale();
        fbLogo.posChanged = true;
        fbLogo.scaleX = pixelScale;
        fbLogo.posChanged = true;
        fbLogo.scaleY = pixelScale;
        ow.set_paddingLeft(0);
        var text1: Text = Assets.makeText(this_, null, true, ow);
        ow.onValidate = () -> Main.openURL(idImg);
        ow.getGlobalX = () -> (switch (f) { case __ClosureCtx_24180.Ctx(_, __param): __param; }).selection.parent.globalToLocal(text1.localToGlobal(null)).x;
        ow.getGlobalY = () -> (switch (f) { case __ClosureCtx_24180.Ctx(_, __param): __param; }).selection.parent.globalToLocal(text1.localToGlobal(null)).y;
        var selection2: HSprite = (switch (f) { case __ClosureCtx_24180.Ctx(_, __param): __param; }).selection;
        var var36: h2d.col.IPoint;
        if (!selection2.destroyed && selection2.lib != null && selection2.groupName != null && selection2.frameData != null) {
            var frameData2: FrameData = selection2.frameData;
            selection2.rawTile.setPosition(frameData2.x, frameData2.y);
            selection2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var36 = new h2d.col.IPoint();
            if (!selection2.pivot.isUndefined && !selection2.pivot.usingFactor) {
                var36.x = -Std.int(selection2.pivot.coordX + realX2);
                var36.y = -Std.int(selection2.pivot.coordY + realY2);
            } else {
                if (!selection2.pivot.isUndefined && selection2.pivot.usingFactor) {
                    var36.x = -Std.int(realWid2 * selection2.pivot.centerFactorX + realX2);
                    var36.y = -Std.int(realHei2 * selection2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = selection2.rawTile.width;
            var rawTileHeight: Float = selection2.rawTile.height;
            var36 = new h2d.col.IPoint();
            if (!selection2.pivot.isUndefined && !selection2.pivot.usingFactor) {
                var36.x = -Std.int(selection2.pivot.coordX);
                var36.y = -Std.int(selection2.pivot.coordY);
            } else {
                if (!selection2.pivot.isUndefined && selection2.pivot.usingFactor) {
                    var36.x = -Std.int(rawTileWidth * selection2.pivot.centerFactorX);
                    var36.y = -Std.int(rawTileHeight * selection2.pivot.centerFactorY);
                }
            }
        }
        selection2.rawTile.dx = var36.x;
        selection2.rawTile.dy = var36.y;
        var rawTileWidth2: Float = selection2.rawTile.width;
        var var141: Int = Std.int((switch (f) { case __ClosureCtx_24180.Ctx(_, __param): __param; }).get_pixelScale() * rawTileWidth2);
        ow.getProperties(text1).minWidth = var141;
        ow.interactive.onClick = (__anon_37282).bind(f, _);
        ow.interactive.onOver = (__lam0: hxd.Event) -> __anon_37283(__ClosureCtx_24182.Ctx((switch (f) { case __ClosureCtx_24180.Ctx(_, __param): __param; }), ow), __lam0);
        var owInteractive: h2d.Interactive = ow.interactive;
        owInteractive.posChanged = true;
        owInteractive.x = 0.0;
    }

    public static function __anon_37282(e: __ClosureCtx_24180, f: hxd.Event): Void {
        (switch (e) { case __ClosureCtx_24180.Ctx(_, __param): __param; }).onValidate();
    }

    public static function __anon_37283(arg0: __ClosureCtx_24182, ow: hxd.Event): Void {
        if (!(switch (arg0) { case __ClosureCtx_24182.Ctx(__param, _): __param; }).cd.fastCheck.exists(285212672)) {
            var indexOf2: Int = (switch (arg0) { case __ClosureCtx_24182.Ctx(__param, _): __param; }).widgets.indexOf((switch (arg0) { case __ClosureCtx_24182.Ctx(_, __param): __param; }), null);
            (switch (arg0) { case __ClosureCtx_24182.Ctx(__param, _): __param; }).select(indexOf2, false);
        }
    }

    public static function __anon_37289(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsTwitchNewVoteSystem: Bool = Main.ME.options.twitchNewVoteSystem;
        options2.twitchNewVoteSystem = !optionsTwitchNewVoteSystem;
        return !optionsTwitchNewVoteSystem;
    }

    public static function __anon_37290(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsTwitchChicken: Bool = Main.ME.options.twitchChicken;
        options2.twitchChicken = !optionsTwitchChicken;
        return !optionsTwitchChicken;
    }

    public static function __anon_37291(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsTwitchFreeChicken: Bool = Main.ME.options.twitchFreeChicken;
        options2.twitchFreeChicken = !optionsTwitchFreeChicken;
        return !optionsTwitchFreeChicken;
    }

    public static function __anon_37292(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsTwitchChickenSpeak: Bool = Main.ME.options.twitchChickenSpeak;
        options2.twitchChickenSpeak = !optionsTwitchChickenSpeak;
        return !optionsTwitchChickenSpeak;
    }

    public static function __anon_37293(): Void {
        var current: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
        var u: String = (current == null ? null : current.userNick);
        var twitch2: tool.TwitchIrc = pr.Game.ME.twitch;
        var var18: String = GetText.inlineL113(Lang.t, "::user:: a été destitué du rôle de Poulet.", { _user: "@" + u });
        var var20: String = (twitch2.mainChannel == null ? "__main" : twitch2.mainChannel);
        twitch2.sendMessage(var20, var18);
        pr.Game.ME.log.twitch(GetText.inlineL113(Lang.t, "::user::, vous avez été destitué de votre rôle de Poulet, un nouveau vote a été lancé.", { _user: "@" + u }), null, 16711680, Assets.getItem("Flask1"));
        pr.Game.ME.banCurrentChicken();
    }

    public static function __anon_37294(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsTwitchBoss: Bool = Main.ME.options.twitchBoss;
        options2.twitchBoss = !optionsTwitchBoss;
        return !optionsTwitchBoss;
    }

    public static function __anon_37295(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsTwitchLevelsMods: Bool = Main.ME.options.twitchLevelsMods;
        options2.twitchLevelsMods = !optionsTwitchLevelsMods;
        return !optionsTwitchLevelsMods;
    }

    public static function __anon_37296(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsTwitchCommunityScroll: Bool = Main.ME.options.twitchCommunityScroll;
        options2.twitchCommunityScroll = !optionsTwitchCommunityScroll;
        return !optionsTwitchCommunityScroll;
    }

    public static function __anon_37297(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsTwitchChest: Bool = Main.ME.options.twitchChest;
        options2.twitchChest = !optionsTwitchChest;
        return !optionsTwitchChest;
    }

    public static function __anon_37298(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsTwitchSecretTip: Bool = Main.ME.options.twitchSecretTip;
        options2.twitchSecretTip = !optionsTwitchSecretTip;
        return !optionsTwitchSecretTip;
    }

    public static function __anon_37299(): Bool {
        var options2: std.Options = Main.ME.options;
        var optionsTwitchTalismanAffix: Bool = Main.ME.options.twitchTalismanAffix;
        options2.twitchTalismanAffix = !optionsTwitchTalismanAffix;
        return !optionsTwitchTalismanAffix;
    }

    public static function __anon_37302(): Bool {
        var options2: std.Options = Main.ME.options;
        var out: Bool = !Main.ME.options.twitchUIIsOnRight;
        options2.twitchUIIsOnRight = out;
        if (pr.Game.ME != null && !pr.Game.ME.destroyed) {
            pr.Game.ME.voteWinMan.onResize();
        }
        return out;
    }
}

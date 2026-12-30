// This file has been completely decompiled.
import ui.OptionsBase;
import pr.TitleScreen;
import libs.GitVersion;
import libs.data.GetText;
import steam.Api;
import ui.ControlIcon;

enum __ClosureCtx_5566 {
    Ctx(arg0: Array<Dynamic>, arg1: Options);
}

enum __ClosureCtx_5587 {
    Ctx(arg0: Int, arg1: Null<Int>, arg2: Null<Int>, arg3: Null<Int>);
}

class Options {
    public static var defaultLeftStickDeadzone: Float = 0.3;
    public static var defaultRightStickDeadzone: Float = 0.3;
    public static var defaultTriggerDeadzone: Float = 0.18;
    public static var inGameAction: Array<Int> = [0, 1, 2, 3, 4, 5, 6, 35, 7, 28, 8, 9];
    public static var keyboardRestrainedMultibindActions: Array<Int> = [2, 3, 4, 5];
    public static var LEGACY_FILE: String = "options.json";
    public static var FILE: String = "dc_options.json";
    public static var _keepUniqId: String;
    public static var keyLayout: String;

    public var gamepadRumble: Bool;
    public var isEditingCustomBindings: Bool;
    public var gamepad_normal: Dynamic;
    public var gamepad_custom: Dynamic;
    public var leftStickDeadzone: Float;
    public var rightStickDeadzone: Float;
    public var triggerDeadzone: Float;
    public var longActivateBind: Int;
    public var diveAttackBind: Int;
    public var jumpDownBind: Int;
    public var lstickFunction: Int;
    public var rstickFunction: Int;
    public var dpadFunction: Int;
    public var invertPlayerMovements: Bool;
    public var invertCameraMovements: Bool;
    public var captureMouse: Bool;
    public var keyboard_normal: Dynamic;
    public var keyboard_custom: Dynamic;
    public var holdToAttack: Bool;
    public var holdToJump: Bool;
    public var pressToggleShield: Bool;
    public var holdToDodge: Bool;
    public var stopDodgeOnCliff: Bool;
    public var timerPermanent: Int;
    public var controlTuto: Bool;
    public var showDodgeCd: Bool;
    public var enemyAnnounce: Bool;
    public var offScreenAnnounceOff: Bool;
    public var attackAnnounceScale: Float;
    public var enableChroma: Bool;
    public var disableLoreRooms: Bool;
    public var skipCinematics: Bool;
    public var disableSlowMo: Bool;
    public var showModsUI: Bool;
    public var modsLocalPath: Dynamic;
    public var ignoreModAutoInstall: Bool;
    public var displayMode: Int;
    public var vsync: Bool;
    public var synergyFeedback: Bool;
    public var font: String;
    public var hideCursePopup: Bool;
    public var controlIconsType: Int;
    public var overrideControlIconsController: Int;
    public var hudAlpha: Float;
    public var hudSize: Float;
    public var backpackNextToWeapon: Bool;
    public var backpackAlpha: Float;
    public var hideControls: Bool;
    public var critFeedback: Bool;
    public var showLifeAsPct: Bool;
    public var showKillCount: Bool;
    public var displayMilliseconds: Bool;
    public var displaySeed: Bool;
    public var mute: Bool;
    public var masterVolume: Float;
    public var sfxVolume: Float;
    public var musicVolume: Float;
    public var ambientVolume: Float;
    public var playShopMusic: Bool;
    public var playElevatorMusic: Bool;
    public var musicFolder: String;
    public var sfxActVolume: Float;
    public var sfxEnmVolume: Float;
    public var sfxEnvVolume: Float;
    public var sfxHeroVolume: Float;
    public var sfxInterVolume: Float;
    public var sfxNpcVolume: Float;
    public var sfxWeapVolume: Float;
    public var sfxPrioPresets: Array<SfxPrioPreset>;
    public var sfxPrioPresetId: Int;
    public var sfxThreshold: Int;
    public var sfxThresholdId: Int;
    public var lightFlashes: Bool;
    public var screenShakes: Bool;
    public var cameraPlayerMovementInfluence: Float;
    public var cameraCombatInfluence: Float;
    public var playerCameraSpeed: Float;
    public var poiCameraSpeed: Float;
    public var particleLimiterValue: Float;
    public var particleLimiterPass: Int;
    public var particleLimiterBlock: Int;
    public var noBlood: Bool;
    public var backgroundDarkenerShow: Bool;
    public var backgroundDarkenerColor: Int;
    public var backgroundDarkenerAlpha: Float;
    public var altFakeBlackWalls: Bool;
    public var textBackground: Bool;
    public var textBackgroundColor: Int;
    public var textBackgroundAlpha: Float;
    public var outlineHero: Bool;
    public var outlineHeroColor: Int;
    public var outlineMobs: Bool;
    public var outlineMobsColor: Int;
    public var outlineNPCs: Bool;
    public var outlineNPCsColor: Int;
    public var outlineProjectiles: Bool;
    public var outlineProjectilesColor: Int;
    public var outlineActives: Bool;
    public var outlineActivesColor: Int;
    public var outlineSecrets: Bool;
    public var outlineSecretsColor: Int;
    public var outlineSpikes: Bool;
    public var outlineSpikesColor: Int;
    public var tierIcons: Bool;
    public var doOverrideBrutalityColor: Bool;
    public var overrideBrutalityColor: Int;
    public var doOverrideTacticColor: Bool;
    public var overrideTacticColor: Int;
    public var doOverrideSurvivalColor: Bool;
    public var overrideSurvivalColor: Int;
    public var itemDescTextScale: Float;
    public var itemNameTextScale: Float;
    public var dialogueTextScale: Float;
    public var lang: String;
    public var foodKind: String;
    public var useTwitch: Bool;
    public var twitchNewVoteSystem: Bool;
    public var twitchChicken: Bool;
    public var twitchFreeChicken: Bool;
    public var twitchChickenSpeak: Bool;
    public var twitchLevelsMods: Bool;
    public var twitchCommunityScroll: Bool;
    public var twitchChest: Bool;
    public var twitchSecretTip: Bool;
    public var twitchTalismanAffix: Bool;
    public var twitchCommentary: Bool;
    public var twitchLevelSuggestion: Bool;
    public var twitchUIIsOnRight: Bool;
    public var twitchBoss: Bool;
    public var curSlot: Null<Int>;
    public var version: String;
    public var uniqId: String;
    public var speedrunMode: Bool;
    public var speedrunPanel: Bool;
    public var debug: { @:optional var autoLoad: Null<Bool>; @:optional var forceLoad: Null<Bool>; @:optional var forceShopType: String; @:optional var gotoTitleScreen: Null<Bool>; @:optional var hideCineBars: Null<Bool>; @:optional var isInCustomMode: Null<Bool>; @:optional var isInTwitchMode: Null<Bool>; @:optional var isLevelCursed: Null<Bool>; @:optional var level: String; @:optional var levelHistory: Array<DynElem>; @:optional var neverLoadGame: Null<Bool>; @:optional var resetUser: Null<Bool>; @:optional var seed: Null<Int>; @:optional var speedDeco: Null<Bool>; };
    public var assistMode: AssistModeData;
    public var savedAssistMode: AssistModeData;
    public var titleScreen: Int;

    public function new() {
        this.titleScreen = 2;
        this.savedAssistMode = new AssistModeData(null);
        this.assistMode = new AssistModeData(null);
        this.speedrunPanel = false;
        this.speedrunMode = false;
        this.twitchBoss = true;
        this.twitchUIIsOnRight = true;
        this.twitchLevelSuggestion = true;
        this.twitchCommentary = true;
        this.twitchTalismanAffix = true;
        this.twitchSecretTip = true;
        this.twitchChest = true;
        this.twitchCommunityScroll = true;
        this.twitchLevelsMods = true;
        this.twitchChickenSpeak = true;
        this.twitchFreeChicken = true;
        this.twitchChicken = true;
        this.twitchNewVoteSystem = true;
        this.useTwitch = false;
        this.foodKind = "carn";
        this.dialogueTextScale = 1.0;
        this.itemNameTextScale = 1.0;
        this.itemDescTextScale = 1.0;
        this.overrideSurvivalColor = 3600519;
        this.doOverrideSurvivalColor = false;
        this.overrideTacticColor = 12093175;
        this.doOverrideTacticColor = false;
        this.overrideBrutalityColor = 15887468;
        this.doOverrideBrutalityColor = false;
        this.tierIcons = false;
        this.outlineSpikesColor = 0;
        this.outlineSpikes = false;
        this.outlineSecretsColor = 16711680;
        this.outlineSecrets = false;
        this.outlineActivesColor = 0;
        this.outlineActives = false;
        this.outlineProjectilesColor = 0;
        this.outlineProjectiles = false;
        this.outlineNPCsColor = 0;
        this.outlineNPCs = false;
        this.outlineMobsColor = 0;
        this.outlineMobs = false;
        this.outlineHeroColor = 0;
        this.outlineHero = false;
        this.textBackgroundAlpha = 0.5;
        this.textBackgroundColor = 0;
        this.textBackground = false;
        this.altFakeBlackWalls = false;
        this.backgroundDarkenerAlpha = 0.5;
        this.backgroundDarkenerColor = 8421504;
        this.backgroundDarkenerShow = false;
        this.noBlood = false;
        this.particleLimiterBlock = 0;
        this.particleLimiterPass = 1;
        this.particleLimiterValue = 1.0;
        this.poiCameraSpeed = 1.0;
        this.playerCameraSpeed = 1.0;
        this.cameraCombatInfluence = 1.0;
        this.cameraPlayerMovementInfluence = 1.0;
        this.screenShakes = true;
        this.lightFlashes = true;
        this.sfxThresholdId = 0;
        this.sfxThreshold = -1;
        this.sfxPrioPresetId = 0;
        this.sfxPrioPresets = [new SfxPrioPreset(), new SfxPrioPreset()];
        this.sfxWeapVolume = 1.0;
        this.sfxNpcVolume = 1.0;
        this.sfxInterVolume = 1.0;
        this.sfxHeroVolume = 1.0;
        this.sfxEnvVolume = 1.0;
        this.sfxEnmVolume = 1.0;
        this.sfxActVolume = 1.0;
        this.musicFolder = "default";
        this.playElevatorMusic = true;
        this.playShopMusic = true;
        this.ambientVolume = 0.8;
        this.musicVolume = 0.8;
        this.sfxVolume = 0.8;
        this.masterVolume = 1.0;
        this.mute = false;
        this.displaySeed = false;
        this.displayMilliseconds = false;
        this.showKillCount = true;
        this.showLifeAsPct = false;
        this.critFeedback = true;
        this.hideControls = false;
        this.backpackAlpha = 1.0;
        this.backpackNextToWeapon = false;
        this.hudSize = 1.0;
        this.hudAlpha = 1.0;
        this.overrideControlIconsController = 0;
        this.controlIconsType = 1;
        this.hideCursePopup = false;
        this.font = "classic";
        this.synergyFeedback = true;
        this.vsync = true;
        this.displayMode = 2;
        this.ignoreModAutoInstall = false;
        this.showModsUI = false;
        this.disableSlowMo = false;
        this.skipCinematics = false;
        this.disableLoreRooms = false;
        this.enableChroma = true;
        this.attackAnnounceScale = 1.0;
        this.offScreenAnnounceOff = false;
        this.enemyAnnounce = true;
        this.showDodgeCd = false;
        this.controlTuto = true;
        this.timerPermanent = 0;
        this.stopDodgeOnCliff = false;
        this.holdToDodge = false;
        this.pressToggleShield = false;
        this.holdToJump = false;
        this.holdToAttack = false;
        this.captureMouse = true;
        this.invertCameraMovements = false;
        this.invertPlayerMovements = false;
        this.dpadFunction = 2;
        this.rstickFunction = 1;
        this.lstickFunction = 0;
        this.jumpDownBind = 0;
        this.diveAttackBind = 0;
        this.longActivateBind = 0;
        this.triggerDeadzone = Options.defaultTriggerDeadzone;
        this.rightStickDeadzone = Options.defaultRightStickDeadzone;
        this.leftStickDeadzone = Options.defaultLeftStickDeadzone;
        this.isEditingCustomBindings = false;
        this.gamepadRumble = true;
    }

    public static function keyName(code: Int): String {
        switch (code) {
            case 0:
                return GetText.inlineL113(Lang.t, "Clic G. || Mouse left click", null);
            case 1:
                return GetText.inlineL113(Lang.t, "Clic D. || Mouse right click", null);
            case 2:
                return GetText.inlineL113(Lang.t, "Clic M. || Mouse middle click", null);
            case 3:
                return GetText.inlineL113(Lang.t, "Clic Préc. || Mouse back click", null);
            case 4:
                return GetText.inlineL113(Lang.t, "Clic Suiv. || Mouse forward click", null);
            case 8:
                return GetText.inlineL113(Lang.t, "Retour || Backspace key", null);
            case 9:
                return GetText.inlineL113(Lang.t, "Tab", null);
            case 13:
                return GetText.inlineL113(Lang.t, "Entrée", null);
            case 16:
                return GetText.inlineL113(Lang.t, "Maj || Shift key", null);
            case 17:
                return GetText.inlineL113(Lang.t, "Ctrl || Ctrl key", null);
            case 18:
                return GetText.inlineL113(Lang.t, "Alt || Alt key", null);
            case 27:
                return GetText.inlineL113(Lang.t, "Echap || Escape key", null);
            case 32:
                return GetText.inlineL113(Lang.t, "Espace", null);
            case 33:
                return GetText.inlineL113(Lang.t, "Page préc.", null);
            case 34:
                return GetText.inlineL113(Lang.t, "Page suiv.", null);
            case 35:
                return GetText.inlineL113(Lang.t, "Fin || End key", null);
            case 36:
                return GetText.inlineL113(Lang.t, "Début || Home key", null);
            case 37:
                return GetText.inlineL113(Lang.t, "Gauche", null);
            case 38:
                return GetText.inlineL113(Lang.t, "Haut", null);
            case 39:
                return GetText.inlineL113(Lang.t, "Droite", null);
            case 40:
                return GetText.inlineL113(Lang.t, "Bas", null);
            case 45:
                return GetText.inlineL113(Lang.t, "Insér.", null);
            case 46:
                return GetText.inlineL113(Lang.t, "Suppr.", null);
            case 48:
                return "0";
            case 49:
                return "1";
            case 50:
                return "2";
            case 51:
                return "3";
            case 52:
                return "4";
            case 53:
                return "5";
            case 54:
                return "6";
            case 55:
                return "7";
            case 56:
                return "8";
            case 57:
                return "9";
            case 65:
                return "A";
            case 66:
                return "B";
            case 67:
                return "C";
            case 68:
                return "D";
            case 69:
                return "E";
            case 70:
                return "F";
            case 71:
                return "G";
            case 72:
                return "H";
            case 73:
                return "I";
            case 74:
                return "J";
            case 75:
                return "K";
            case 76:
                return "L";
            case 77:
                return "M";
            case 78:
                return "N";
            case 79:
                return "O";
            case 80:
                return "P";
            case 81:
                return "Q";
            case 82:
                return "R";
            case 83:
                return "S";
            case 84:
                return "T";
            case 85:
                return "U";
            case 86:
                return "V";
            case 87:
                return "W";
            case 88:
                return "X";
            case 89:
                return "Y";
            case 90:
                return "Z";
            case 96:
                return GetText.inlineL113(Lang.t, "Num. 0", null);
            case 97:
                return GetText.inlineL113(Lang.t, "Num. 1", null);
            case 98:
                return GetText.inlineL113(Lang.t, "Num. 2", null);
            case 99:
                return GetText.inlineL113(Lang.t, "Num. 3", null);
            case 100:
                return GetText.inlineL113(Lang.t, "Num. 4", null);
            case 101:
                return GetText.inlineL113(Lang.t, "Num. 5", null);
            case 102:
                return GetText.inlineL113(Lang.t, "Num. 6", null);
            case 103:
                return GetText.inlineL113(Lang.t, "Num. 7", null);
            case 104:
                return GetText.inlineL113(Lang.t, "Num. 8", null);
            case 105:
                return GetText.inlineL113(Lang.t, "Num. 9", null);
            case 106:
                return GetText.inlineL113(Lang.t, "Num. *", null);
            case 107:
                return GetText.inlineL113(Lang.t, "Num. +", null);
            case 108:
                return GetText.inlineL113(Lang.t, "Num. Entrée", null);
            case 109:
                return GetText.inlineL113(Lang.t, "Num. -", null);
            case 110:
                return GetText.inlineL113(Lang.t, "Num. .", null);
            case 111:
                return GetText.inlineL113(Lang.t, "Num. /", null);
            case 112:
                return "F1";
            case 113:
                return "F2";
            case 114:
                return "F3";
            case 115:
                return "F4";
            case 116:
                return "F5";
            case 117:
                return "F6";
            case 118:
                return "F7";
            case 119:
                return "F8";
            case 120:
                return "F9";
            case 121:
                return "F10";
            case 122:
                return "F11";
            case 123:
                return "F12";
            case 272:
                return GetText.inlineL113(Lang.t, "Maj. G. || Left shift key", null);
            case 273:
                return GetText.inlineL113(Lang.t, "Ctrl G. || Left control key", null);
            case 274:
                return GetText.inlineL113(Lang.t, "Alt G. || Left Alt key", null);
            case 528:
                return GetText.inlineL113(Lang.t, "Maj. D. || Right shift key", null);
            case 529:
                return GetText.inlineL113(Lang.t, "Ctrl D. || Right control key", null);
            default:
                if (code != 530) {
                    return "?";
                }
                return GetText.inlineL113(Lang.t, "Alt D. || Right Alt key", null);
        }
    }

    public static function convKey(azertyKey: Int): Int {
        if (Options.keyLayout == null) {
            Options.keyLayout = sdl.Sdl.detectKeyboardLayout();
        }
        var optionsKeyLayout: String = Options.keyLayout;
        switch (optionsKeyLayout) {
            case "azerty":
                return azertyKey;
            case "qwertz":
                switch (azertyKey) {
                    case 65:
                        return 81;
                    case 81:
                        return 65;
                    case 87:
                        return 89;
                    case 89:
                        return 90;
                    case 90:
                        return 87;
                    default:
                        return azertyKey;
                }
            case "qzerty":
                switch (azertyKey) {
                    case 65:
                        return 81;
                    case 81:
                        return 65;
                    default:
                        return azertyKey;
                }
            default:
                switch (azertyKey) {
                    case 65:
                        return 81;
                    case 81:
                        return 65;
                    case 87:
                        return 90;
                    case 90:
                        return 87;
                    default:
                        return azertyKey;
                }
        }
    }

    public static function dumpControllerConfig(_gamepad: Dynamic, _keyboard: Dynamic, isNormalBindings: Bool): Void {
        var ctrl: tool.Controller = Boot.ME.controller;
        var var7: Int = 0;
        while (var7 < 38) {
            var idx: Int = var7;
            var act: Int = idx;
            var7++;
            var var11: String = switch (idx) {
                case 0: "JUMP";
                case 1: "DODGE";
                case 2: "MAIN_WEAPON";
                case 3: "SIDE_WEAPON";
                case 4: "RIGHT_SKILL";
                case 5: "LEFT_SKILL";
                case 6: "ACTIVATE";
                case 7: "HEAL";
                case 8: "MENU";
                case 9: "MAP";
                case 10: "UP";
                case 11: "LEFT";
                case 12: "DOWN";
                case 13: "RIGHT";
                case 14: "VALIDATE";
                case 15: "MENU_SECONDARY";
                case 16: "CANCEL";
                case 17: "MAP_ZOOM_IN";
                case 18: "MAP_ZOOM_OUT";
                case 19: "MAP_FOCUS";
                case 20: "UI_SWAP";
                case 21: "UI_SWAP_ALT";
                case 22: "UI_PREV";
                case 23: "UI_NEXT";
                case 24: "MAP_LEFT";
                case 25: "MAP_RIGHT";
                case 26: "MAP_UP";
                case 27: "MAP_DOWN";
                case 28: "HOMUNCULUS";
                case 29: "CAM_UP";
                case 30: "CAM_LEFT";
                case 31: "CAM_DOWN";
                case 32: "CAM_RIGHT";
                case 33: "MAP_SWITCH";
                case 34: "UI_SWAP_BP";
                case 35: "LONG_ACTIVATE";
                case 36: "DIVE_ATTACK";
                case 37: "JUMP_DOWN";
                case 38: "LENGTH";
                default: null;
            }
            var name: String = var11.toLowerCase();
            var var12: tool.Controller.BindingProfiles = (isNormalBindings ? ctrl.normalBindings : ctrl.customBindings);
            var var10: Int = var12.padA[idx];
            var var19: Null<Int>;
            if (var10 < 0) {
                var19 = null;
            } else {
                var19 = var10;
            }
            var var15: tool.Controller.BindingProfiles = (isNormalBindings ? ctrl.normalBindings : ctrl.customBindings);
            var var43: Int = var15.padB[idx];
            var var47: Null<Int>;
            if (var43 < 0) {
                var47 = null;
            } else {
                var47 = var43;
            }
            var var21: tool.Controller.BindingProfiles = (isNormalBindings ? ctrl.normalBindings : ctrl.customBindings);
            var var51: Int = var21.padC[idx];
            var var55: Null<Int>;
            if (var51 < 0) {
                var55 = null;
            } else {
                var55 = var51;
            }
            Reflect.setField(_gamepad, name, ([var19, var47, var55] : Array<Dynamic>));
            var var24: tool.Controller.BindingProfiles = (isNormalBindings ? ctrl.normalBindings : ctrl.customBindings);
            var var63: Int = var24.primary[idx];
            var var32: tool.Controller.BindingProfiles = (isNormalBindings ? ctrl.normalBindings : ctrl.customBindings);
            var var68: Int = var32.secondary[idx];
            var var33: tool.Controller.BindingProfiles = (isNormalBindings ? ctrl.normalBindings : ctrl.customBindings);
            var var73: Int = var33.third[idx];
            Reflect.setField(_keyboard, name, ([(var63 < 0 ? null : var63 : Null<Int>), (var68 < 0 ? null : var68 : Null<Int>), (var73 < 0 ? null : var73 : Null<Int>), null] : Array<Dynamic>));
        }
    }

    public static function reset(): Void {
        if (Main.ME.options != null) {
            Options._keepUniqId = Main.ME.options.uniqId;
        }
        tool.File.delete(Options.FILE);
        Main.ME.options = Options.loadAndApply();
    }

    public static function loadAndApply(ignoreLang: Bool = false): Options {
        var o: Options = Options.load();
        o.apply(ignoreLang);
        return o;
    }

    public static function load(): Options {
        function setObjectFields(obj: Dynamic, other: Dynamic): Void {
        for (fieldName in Reflect.fields(other)) {
            if (Reflect.hasField(obj, fieldName)) {
                var field = Reflect.field(other, fieldName);
                if (Reflect.isObject(field) && !Std.is(field, String) && !Std.is(field, hl.BaseType.Enum)) {
                    setObjectFields(Reflect.field(obj, fieldName), field);
                } else {
                    Reflect.setField(obj, fieldName, field);
                }
            }
        }
        }
        var o: Options = new Options();
        var readFile: ((String) -> Void) = function(rtLiftedArg0: String): Void {
            var d: Dynamic;
            try {
                d = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(tool.File.getBytes(rtLiftedArg0).toString())).doParse());
            } catch (var3:Dynamic) {
                d = null;
            }
            if (d != null) {
                for (f in Reflect.fields(d)) {
                    var var11: Int;
                    if (f == "fullscreen") {
                        var11 = (Reflect.field(d, f) == false ? 0 : 2);
                        o.displayMode = var11;
                    } else {
                        if (Reflect.hasField(o, f)) {
                            try {
                                var field: Dynamic = Reflect.field(d, f);
                                if (Std.is(field, hl.types.ArrayBase)) {
                                    var savedArray: Array<Dynamic> = field;
                                    if (savedArray.length == 0) {
                                        continue;
                                    }
                                    if (!(Reflect.isObject(savedArray[0]) && !Std.is(savedArray[0], String) && !Std.is(savedArray[0], hl.BaseType.Enum))) {
                                        Reflect.setField(o, f, field);
                                        continue;
                                    }
                                        var localArray: Array<Dynamic> = Reflect.field(o, f);
                                        var i: Int = 0;
                                        while (i < savedArray.length) {
                                            setObjectFields(localArray[i], savedArray[i]);
                                            i++;
                                        }
                                } else {
                                    if (Reflect.isObject(field) && !Std.is(field, String) && !Std.is(field, hl.BaseType.Enum) && Reflect.field(o, f) != null) {
                                            var fieldToSet: Dynamic = Reflect.field(o, f);
                                            setObjectFields(fieldToSet, field);
                                    } else {
                                        Reflect.setField(o, f, field);
                                    }
                                }
                            } catch (var8:Dynamic) {
                            }
                        }
                    }
                }
            }
            if (o.genUniqId()) {
                o.save();
            }
        };
        if (tool.File.exists(Options.FILE)) {
            readFile(Options.FILE);
            if (tool.File.exists(Options.LEGACY_FILE)) {
                tool.File.delete(Options.LEGACY_FILE);
            }
        } else {
            if (tool.File.exists(Options.LEGACY_FILE)) {
                readFile(Options.LEGACY_FILE);
                o.configController(true);
                o.save();
                tool.File.delete(Options.LEGACY_FILE);
            } else {
                o.genUniqId();
                o.save();
            }
        }
        var oEnemyAnnounce: Dynamic = o.enemyAnnounce;
        if (oEnemyAnnounce == null) {
            o.enemyAnnounce = true;
        }
        var oOffScreenAnnounceOff: Dynamic = o.offScreenAnnounceOff;
        if (oOffScreenAnnounceOff == null) {
            o.offScreenAnnounceOff = false;
        }
        var oShowDodgeCd: Dynamic = o.showDodgeCd;
        if (oShowDodgeCd == null) {
            o.showDodgeCd = false;
        }
        var oHideControls: Dynamic = o.hideControls;
        if (oHideControls == null) {
            o.hideControls = false;
        }
        var oHideCursePopup: Dynamic = o.hideCursePopup;
        if (oHideCursePopup == null) {
            o.hideCursePopup = false;
        }
        var oShowLifeAsPct: Dynamic = o.showLifeAsPct;
        if (oShowLifeAsPct == null) {
            o.showLifeAsPct = false;
        }
        var oDisableLoreRooms: Dynamic = o.disableLoreRooms;
        if (oDisableLoreRooms == null) {
            o.disableLoreRooms = false;
        }
        var oDisplayMilliseconds: Dynamic = o.displayMilliseconds;
        if (oDisplayMilliseconds == null) {
            o.displayMilliseconds = false;
        }
        var oDisplaySeed: Dynamic = o.displaySeed;
        if (oDisplaySeed == null) {
            o.displaySeed = false;
        }
        var oDisableSlowMo: Dynamic = o.disableSlowMo;
        if (oDisableSlowMo == null) {
            o.disableSlowMo = false;
        }
        var oSkipCinematics: Dynamic = o.skipCinematics;
        if (oSkipCinematics == null) {
            o.skipCinematics = false;
        }
        var oControlTuto: Dynamic = o.controlTuto;
        if (oControlTuto == null) {
            o.controlTuto = true;
        }
        var oShowKillCount: Dynamic = o.showKillCount;
        if (oShowKillCount == null) {
            o.showKillCount = true;
        }
        var oShowModsUI: Dynamic = o.showModsUI;
        if (oShowModsUI == null) {
            o.showModsUI = false;
        }
        var oEnableChroma: Dynamic = o.enableChroma;
        if (oEnableChroma == null) {
            o.enableChroma = true;
        }
        var oVsync: Dynamic = o.vsync;
        if (oVsync == null) {
            o.vsync = true;
        }
        var oLightFlashes: Dynamic = o.lightFlashes;
        if (oLightFlashes == null) {
            o.lightFlashes = true;
        }
        var oScreenShakes: Dynamic = o.screenShakes;
        if (oScreenShakes == null) {
            o.screenShakes = true;
        }
        var oCameraPlayerMovementInfluence: Dynamic = o.cameraPlayerMovementInfluence;
        if (oCameraPlayerMovementInfluence == null) {
            o.cameraPlayerMovementInfluence = 1.0;
        }
        var oCameraCombatInfluence: Dynamic = o.cameraCombatInfluence;
        if (oCameraCombatInfluence == null) {
            o.cameraCombatInfluence = 1.0;
        }
        var oPlayerCameraSpeed: Dynamic = o.playerCameraSpeed;
        if (oPlayerCameraSpeed == null) {
            o.playerCameraSpeed = 1.0;
        }
        var oPoiCameraSpeed: Dynamic = o.poiCameraSpeed;
        if (oPoiCameraSpeed == null) {
            o.poiCameraSpeed = 1.0;
        }
        var oHoldToAttack: Dynamic = o.holdToAttack;
        if (oHoldToAttack == null) {
            o.holdToAttack = false;
        }
        var oStopDodgeOnCliff: Dynamic = o.stopDodgeOnCliff;
        if (oStopDodgeOnCliff == null) {
            o.stopDodgeOnCliff = false;
        }
        var oHoldToDodge: Dynamic = o.holdToDodge;
        if (oHoldToDodge == null) {
            o.holdToDodge = false;
        }
        var oSfxThreshold: Dynamic = o.sfxThreshold;
        if (oSfxThreshold == null) {
            o.sfxThreshold = -1;
        }
        var oSfxThresholdId: Dynamic = o.sfxThresholdId;
        if (oSfxThresholdId == null) {
            o.sfxThresholdId = 0;
        }
        var oMute: Dynamic = o.mute;
        if (oMute == null) {
            o.mute = false;
        }
        var oIgnoreModAutoInstall: Dynamic = o.ignoreModAutoInstall;
        if (oIgnoreModAutoInstall == null) {
            o.ignoreModAutoInstall = false;
        }
        var oBackpackNextToWeapon: Dynamic = o.backpackNextToWeapon;
        if (oBackpackNextToWeapon == null) {
            o.backpackNextToWeapon = false;
        }
        var oTimerPermanent: Dynamic = o.timerPermanent;
        if (oTimerPermanent == null) {
            o.timerPermanent = 0;
        }
        var oNoBlood: Dynamic = o.noBlood;
        if (oNoBlood == null) {
            o.noBlood = false;
        }
        var oBackpackAlpha: Dynamic = o.backpackAlpha;
        if (oBackpackAlpha == null) {
            o.backpackAlpha = 1.0;
        }
        var oHudAlpha: Dynamic = o.hudAlpha;
        if (oHudAlpha == null) {
            o.hudAlpha = 1.0;
        }
        var oHudSize: Dynamic = o.hudSize;
        if (oHudSize == null) {
            o.hudSize = 1.0;
        }
        var oLeftStickDeadzone: Dynamic = o.leftStickDeadzone;
        if (oLeftStickDeadzone == null) {
            o.leftStickDeadzone = Options.defaultLeftStickDeadzone;
        }
        var oRightStickDeadzone: Dynamic = o.rightStickDeadzone;
        if (oRightStickDeadzone == null) {
            o.rightStickDeadzone = Options.defaultRightStickDeadzone;
        }
        var oTriggerDeadzone: Dynamic = o.triggerDeadzone;
        if (oTriggerDeadzone == null) {
            o.triggerDeadzone = Options.defaultTriggerDeadzone;
        }
        var oDisplayMode: Dynamic = o.displayMode;
        if (oDisplayMode == null) {
            o.displayMode = 2;
        }
        var oGamepadRumble: Dynamic = o.gamepadRumble;
        if (oGamepadRumble == null) {
            o.gamepadRumble = true;
        }
        if (o.foodKind == null) {
            var var17: FoodKind = FoodKind.Carnivorous;
            o.foodKind = (Reflect.field(haxe.rtti.Meta.getFields(FoodKind), Std.string(var17)) : Dynamic).opt[0];
        }
        if (o.musicFolder == null) {
            o.set_musicKind("Default");
        }
        if (o.curSlot == null) {
            o.curSlot = 0;
        }
        var oCaptureMouse: Dynamic = o.captureMouse;
        if (oCaptureMouse == null) {
            o.captureMouse = true;
        }
        if (o.modsLocalPath == null || Type.typeof(o.modsLocalPath) != Type.ValueType.TObject) {
            o.modsLocalPath = {};
        }
        var oSpeedrunMode: Dynamic = o.speedrunMode;
        if (oSpeedrunMode == null) {
            o.speedrunMode = false;
        }
        var oSpeedrunPanel: Dynamic = o.speedrunPanel;
        if (oSpeedrunPanel == null) {
            o.speedrunPanel = false;
        }
        var oTierIcons: Dynamic = o.tierIcons;
        if (oTierIcons == null) {
            o.tierIcons = false;
        }
        var oAltFakeBlackWalls: Dynamic = o.altFakeBlackWalls;
        if (oAltFakeBlackWalls == null) {
            o.altFakeBlackWalls = false;
        }
        var oParticleLimiterValue: Dynamic = o.particleLimiterValue;
        if (oParticleLimiterValue == null) {
            o.particleLimiterValue = 1.0;
        }
        var oParticleLimiterPass: Dynamic = o.particleLimiterPass;
        if (oParticleLimiterPass == null) {
            o.particleLimiterPass = 1;
        }
        var oParticleLimiterBlock: Dynamic = o.particleLimiterBlock;
        if (oParticleLimiterBlock == null) {
            o.particleLimiterBlock = 0;
        }
        var oOutlineHero: Dynamic = o.outlineHero;
        if (oOutlineHero == null) {
            o.outlineHero = false;
        }
        var oOutlineMobs: Dynamic = o.outlineMobs;
        if (oOutlineMobs == null) {
            o.outlineMobs = false;
        }
        var oOutlineActives: Dynamic = o.outlineActives;
        if (oOutlineActives == null) {
            o.outlineActives = false;
        }
        var oOutlineProjectiles: Dynamic = o.outlineProjectiles;
        if (oOutlineProjectiles == null) {
            o.outlineProjectiles = false;
        }
        var oOutlineSecrets: Dynamic = o.outlineSecrets;
        if (oOutlineSecrets == null) {
            o.outlineSecrets = false;
        }
        var oOutlineSpikes: Dynamic = o.outlineSpikes;
        if (oOutlineSpikes == null) {
            o.outlineSpikes = false;
        }
        var oUseTwitch: Dynamic = o.useTwitch;
        if (oUseTwitch == null) {
            o.useTwitch = false;
        }
        var oTwitchNewVoteSystem: Dynamic = o.twitchNewVoteSystem;
        if (oTwitchNewVoteSystem == null) {
            o.twitchNewVoteSystem = true;
        }
        var oTwitchChicken: Dynamic = o.twitchChicken;
        if (oTwitchChicken == null) {
            o.twitchChicken = true;
        }
        var oTwitchFreeChicken: Dynamic = o.twitchFreeChicken;
        if (oTwitchFreeChicken == null) {
            o.twitchFreeChicken = true;
        }
        var oTwitchChickenSpeak: Dynamic = o.twitchChickenSpeak;
        if (oTwitchChickenSpeak == null) {
            o.twitchChickenSpeak = true;
        }
        var oTwitchLevelsMods: Dynamic = o.twitchLevelsMods;
        if (oTwitchLevelsMods == null) {
            o.twitchLevelsMods = true;
        }
        var oTwitchCommunityScroll: Dynamic = o.twitchCommunityScroll;
        if (oTwitchCommunityScroll == null) {
            o.twitchCommunityScroll = true;
        }
        var oTwitchChest: Dynamic = o.twitchChest;
        if (oTwitchChest == null) {
            o.twitchChest = true;
        }
        var oTwitchSecretTip: Dynamic = o.twitchSecretTip;
        if (oTwitchSecretTip == null) {
            o.twitchSecretTip = true;
        }
        var oTwitchTalismanAffix: Dynamic = o.twitchTalismanAffix;
        if (oTwitchTalismanAffix == null) {
            o.twitchTalismanAffix = true;
        }
        var oTwitchCommentary: Dynamic = o.twitchCommentary;
        if (oTwitchCommentary == null) {
            o.twitchCommentary = true;
        }
        var oTwitchLevelSuggestion: Dynamic = o.twitchLevelSuggestion;
        if (oTwitchLevelSuggestion == null) {
            o.twitchLevelSuggestion = true;
        }
        var oTwitchUIIsOnRight: Dynamic = o.twitchUIIsOnRight;
        if (oTwitchUIIsOnRight == null) {
            o.twitchUIIsOnRight = true;
        }
        var oTwitchBoss: Dynamic = o.twitchBoss;
        if (oTwitchBoss == null) {
            o.twitchBoss = true;
        }
        if (o.assistMode == null) {
            o.assistMode = new AssistModeData(null);
        }
        if (o.savedAssistMode == null) {
            o.savedAssistMode = new AssistModeData(null);
        }
        var oDoOverrideBrutalityColor: Dynamic = o.doOverrideBrutalityColor;
        if (oDoOverrideBrutalityColor == null) {
            o.doOverrideBrutalityColor = false;
        }
        var oOverrideBrutalityColor: Dynamic = o.overrideBrutalityColor;
        if (oOverrideBrutalityColor == null) {
            o.overrideBrutalityColor = 15887468;
        }
        var oDoOverrideTacticColor: Dynamic = o.doOverrideTacticColor;
        if (oDoOverrideTacticColor == null) {
            o.doOverrideTacticColor = false;
        }
        var oOverrideTacticColor: Dynamic = o.overrideTacticColor;
        if (oOverrideTacticColor == null) {
            o.overrideTacticColor = 12093175;
        }
        var oDoOverrideSurvivalColor: Dynamic = o.doOverrideSurvivalColor;
        if (oDoOverrideSurvivalColor == null) {
            o.doOverrideSurvivalColor = false;
        }
        var oOverrideSurvivalColor: Dynamic = o.overrideSurvivalColor;
        if (oOverrideSurvivalColor == null) {
            o.overrideSurvivalColor = 3600519;
        }
        var oCritFeedback: Dynamic = o.critFeedback;
        if (oCritFeedback == null) {
            o.critFeedback = true;
        }
        var oSynergyFeedback: Dynamic = o.synergyFeedback;
        if (oSynergyFeedback == null) {
            o.synergyFeedback = true;
        }
        var oItemDescTextScale: Dynamic = o.itemDescTextScale;
        if (oItemDescTextScale == null) {
            o.itemDescTextScale = 1.0;
        }
        var oItemNameTextScale: Dynamic = o.itemNameTextScale;
        if (oItemNameTextScale == null) {
            o.itemNameTextScale = 1.0;
        }
        var oDialogueTextScale: Dynamic = o.dialogueTextScale;
        if (oDialogueTextScale == null) {
            o.dialogueTextScale = 1.0;
        }
        var oAttackAnnounceScale: Dynamic = o.attackAnnounceScale;
        if (oAttackAnnounceScale == null) {
            o.attackAnnounceScale = 1.0;
        }
        var oBackgroundDarkenerShow: Dynamic = o.backgroundDarkenerShow;
        if (oBackgroundDarkenerShow == null) {
            o.backgroundDarkenerShow = false;
        }
        var oBackgroundDarkenerColor: Dynamic = o.backgroundDarkenerColor;
        if (oBackgroundDarkenerColor == null) {
            o.backgroundDarkenerColor = 8421504;
        }
        var oBackgroundDarkenerAlpha: Dynamic = o.backgroundDarkenerAlpha;
        if (oBackgroundDarkenerAlpha == null) {
            o.backgroundDarkenerAlpha = 0.5;
        }
        var oLongActivateBind: Dynamic = o.longActivateBind;
        if (oLongActivateBind == null) {
            o.longActivateBind = 0;
        }
        var oDiveAttackBind: Dynamic = o.diveAttackBind;
        if (oDiveAttackBind == null) {
            o.diveAttackBind = 0;
        }
        var oJumpDownBind: Dynamic = o.jumpDownBind;
        if (oJumpDownBind == null) {
            o.jumpDownBind = 0;
        }
        var oLstickFunction: Dynamic = o.lstickFunction;
        if (oLstickFunction == null) {
            o.lstickFunction = 0;
        }
        var oRstickFunction: Dynamic = o.rstickFunction;
        if (oRstickFunction == null) {
            o.rstickFunction = 1;
        }
        var oDpadFunction: Dynamic = o.dpadFunction;
        if (oDpadFunction == null) {
            o.dpadFunction = 2;
        }
        var oHoldToJump: Dynamic = o.holdToJump;
        if (oHoldToJump == null) {
            o.holdToJump = false;
        }
        var oPressToggleShield: Dynamic = o.pressToggleShield;
        if (oPressToggleShield == null) {
            o.pressToggleShield = false;
        }
        if (o.titleScreen == 2) {
            if (tool.DLC.installMaskCacheDirty) {
                var var353: Int = 0;
                var var354: Int = 1;
                for (var33 in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(var33))) {
                        var353 = var353 | var354;
                    }
                    var354 = var354 << 1;
                }
                tool.DLC.installMask = var353;
                tool.DLC.installMaskCacheDirty = false;
            }
            var var366: tool.DLCId = tool.DLCId.Purple;
            var var352: Bool;
            switch (var366) {
                case RiseOfTheGiant:
                    var352 = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    var352 = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    var352 = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    var352 = tool.DLC.installMask & 8 != 0;
                case Purple:
                    var352 = tool.DLC.installMask & 16 != 0;
            }
            o.titleScreen = (var352 ? 1 : 0);
        }
        o.debug = null;
        if ((o.version == null || o.version < "2017-07-25") && o.get_keyboard() != null) {
            var a: Array<Null<Int>> = Reflect.field(o.get_keyboard(), "ui_prev");
            if (a != null && a[0] == 33 && a[1] == null) {
                o.get_keyboard().ui_prev = null;
            }
            var a: Array<Null<Int>> = Reflect.field(o.get_keyboard(), "ui_next");
            if (a != null && a[0] == 34 && a[1] == null) {
                o.get_keyboard().ui_next = null;
            }
        }
        if (!o.ignoreModAutoInstall) {
            Lang.tryAutoInstallMod();
        }
        return o;
    }

    public function get_gamepad(): Dynamic {
        if (this.isEditingCustomBindings) {
            return this.gamepad_custom;
        }
        return this.gamepad_normal;
    }

    public function set_gamepad(v: Dynamic): Dynamic {
        if (this.isEditingCustomBindings) {
            this.gamepad_custom = v;
            return v;
        }
        this.gamepad_normal = v;
        return v;
    }

    public function get_keyboard(): Dynamic {
        if (this.isEditingCustomBindings) {
            return this.keyboard_custom;
        }
        return this.keyboard_normal;
    }

    public function set_keyboard(v: Dynamic): Dynamic {
        if (this.isEditingCustomBindings) {
            this.keyboard_custom = v;
            return v;
        }
        this.keyboard_normal = v;
        return v;
    }

    public function get_foodKindEnum(): FoodKind {
        var meta: Dynamic = haxe.rtti.Meta.getFields(FoodKind);
        for (k in Reflect.fields(meta)) {
            var field2: Dynamic;
            field2 = Reflect.field(meta, k);
            var opt2: Dynamic;
            opt2 = (field2 : Dynamic).opt;
            if ((field2 : Dynamic).opt[0] == this.foodKind) {
                return Type.createEnum(FoodKind, k, null);
            }
        }
        return FoodKind.Carnivorous;
    }

    public function get_musicKind(): String {
        var varArr2_1210 = (cast (cast (Data.musicPack.all)) : Array<{ var description: String; var dlc: String; var folderName: String; var id: String; var name: String; var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; }>);
        var varI2_1210: Int = 0;
        while (true) {
            if (varI2_1210 >= varArr2_1210.length) break;
            var pack = varArr2_1210[varI2_1210++];
            var var15: Bool;
            if (pack.folderName == this.musicFolder) {
                var packDlc: String;
                packDlc = pack.dlc;
                if (packDlc != null) {
                    var enumFromCdbId: tool.DLCId;
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(packDlc);
                    var15 = tool.DLC.installMaskCacheDirty;
                    if (var15) {
                        var var25: Int;
                        var25 = 0;
                        var var26: Int;
                        var26 = 1;
                        for (var21 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var21))) {
                                var25 = var25 | var26;
                            }
                            var26 = var26 << 1;
                        }
                        tool.DLC.installMask = var25;
                        var15 = false;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            var15 = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            var15 = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            var15 = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            var15 = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            var15 = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    var15 = true;
                }
            } else {
                var15 = false;
            }
            if (var15) {
                return pack.id;
            }
        }
        return this.set_musicKind("Default");
    }

    public function set_musicKind(value: String): String {
        this.musicFolder = (cast Data.musicPack.byId.get(value) : { var description: String; var dlc: String; var folderName: String; var id: String; var name: String; var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; }).folderName;
        return value;
    }

    public function genUniqId(): Bool {
        if (this.uniqId != null) {
            return false;
        }
        if (Options._keepUniqId == null) {
            var o: haxe.io.BytesOutput = new haxe.io.BytesOutput();
            o.writeFloat(Date.now().getTime());
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            o.writeByte(Std.random(256));
            this.uniqId = haxe.crypto.Base64.encode(o.getBytes(), false);
        } else {
            this.uniqId = Options._keepUniqId;
        }
        return true;
    }

    public function applyLang(): Void {
        if (this.lang != null) {
            Lang.set(this.lang);
        } else {
            Lang.setDefault();
        }
        Main.ME.refreshLoadingText();
    }

    public function apply(ignoreLang: Bool = false): Void {
        if (!ignoreLang) {
            this.applyLang();
        }
        this.configController(null);
        this.applyVolumes();
        if (pr.Game.ME != null) {
            pr.Game.ME.onApplyOptions();
        }
        hxd.Window.getInstance().set_vsync(this.vsync == true);
        var var10: Int = this.displayMode;
        switch (var10) {
            case 0, 2:
#if deadcells_windows
                var10 = 2;
#else
                var10 = 1;
#end
            case 1:
                var10 = 1;
            case 3:
                var10 = 3;
        }
        hxd.Window.getInstance().fullScreenMode = var10;
        h3d.Engine.CURRENT.set_fullScreen(this.displayMode != 0);
        ControlIcon.syncAll();
        if (TitleScreen.ME != null) {
            TitleScreen.ME.setTitleScreen(this.titleScreen);
        }
    }

    public function applyVolumes(): Void {
        hxd.snd.Manager.get().masterVolume = (this.mute ? 0.0 : this.masterVolume);
        if (Audio.ME != null) {
            Audio.ME.musicChanGroup.set_volume(this.mute ? 0.0 : this.musicVolume);
            Audio.ME.jingleChanGroup.set_volume(this.mute ? 0.0 : this.sfxVolume);
            Audio.ME.sfxChanGroup.set_volume(this.mute ? 0.0 : this.sfxVolume);
            Audio.ME.uiChanGroup.set_volume(this.mute ? 0.0 : this.sfxVolume);
            Audio.ME.ambientChanGroup.set_volume(this.mute ? 0.0 : this.ambientVolume);
            Audio.ME.sfxActiveChanGroup.set_volume(this.sfxActVolume * (this.mute ? 0.0 : this.sfxVolume));
            Audio.ME.sfxEnmChanGroup.set_volume(this.sfxEnmVolume * (this.mute ? 0.0 : this.sfxVolume));
            Audio.ME.sfxEnvChanGroup.set_volume(this.sfxEnvVolume * (this.mute ? 0.0 : this.sfxVolume));
            Audio.ME.sfxHeroChanGroup.set_volume(this.sfxHeroVolume * (this.mute ? 0.0 : this.sfxVolume));
            Audio.ME.sfxInterChanGroup.set_volume(this.sfxInterVolume * (this.mute ? 0.0 : this.sfxVolume));
            Audio.ME.sfxNpcChanGroup.set_volume(this.sfxNpcVolume * (this.mute ? 0.0 : this.sfxVolume));
            Audio.ME.sfxWeaponChanGroup.set_volume(this.sfxWeapVolume * (this.mute ? 0.0 : this.sfxVolume));
        }
    }

    public function save(): Void {
        this.version = GitVersion.BUILD_DATE;
        var json: String = haxe.format.JsonPrinter.print(this, null, "\t");
        var bytes: haxe.io.Bytes = haxe.io.Bytes.ofString(json, null);
        tool.File.saveBytes(Options.FILE, bytes);
    }

    public function setPadMapping(act: Int, key: Int): Void {
        if (this.get_gamepad() == null) {
            this.set_gamepad({});
        }
        var var7: String = switch (act) {
            case 0: "JUMP";
            case 1: "DODGE";
            case 2: "MAIN_WEAPON";
            case 3: "SIDE_WEAPON";
            case 4: "RIGHT_SKILL";
            case 5: "LEFT_SKILL";
            case 6: "ACTIVATE";
            case 7: "HEAL";
            case 8: "MENU";
            case 9: "MAP";
            case 10: "UP";
            case 11: "LEFT";
            case 12: "DOWN";
            case 13: "RIGHT";
            case 14: "VALIDATE";
            case 15: "MENU_SECONDARY";
            case 16: "CANCEL";
            case 17: "MAP_ZOOM_IN";
            case 18: "MAP_ZOOM_OUT";
            case 19: "MAP_FOCUS";
            case 20: "UI_SWAP";
            case 21: "UI_SWAP_ALT";
            case 22: "UI_PREV";
            case 23: "UI_NEXT";
            case 24: "MAP_LEFT";
            case 25: "MAP_RIGHT";
            case 26: "MAP_UP";
            case 27: "MAP_DOWN";
            case 28: "HOMUNCULUS";
            case 29: "CAM_UP";
            case 30: "CAM_LEFT";
            case 31: "CAM_DOWN";
            case 32: "CAM_RIGHT";
            case 33: "MAP_SWITCH";
            case 34: "UI_SWAP_BP";
            case 35: "LONG_ACTIVATE";
            case 36: "DIVE_ATTACK";
            case 37: "JUMP_DOWN";
            case 38: "LENGTH";
            default: null;
        }
        var field: String = var7.toLowerCase();
        var previousKey: Dynamic = Reflect.getProperty(this.get_gamepad(), field);
        var var17: Bool;
        if (!this.isEditingCustomBindings) {
            var var6: Int = -1;
            var var12: Int = -1;
            for (var14 in Options.inGameAction) {
                var12++;
                if (var14 == act) {
                    var6 = var12;
                    break;
                }
            }
            var17 = var6 >= 0;
        } else {
            var17 = false;
        }
        if (var17) {
            var previousAct: String = this.getPadMapping(key);
            if (previousAct != null) {
                Reflect.setField(this.get_gamepad(), previousAct, previousKey);
                OptionsBase.shouldUpdateEveryWidget = true;
            }
        }
        Reflect.setField(this.get_gamepad(), field, [key]);
    }

    public function getPadMapping(key: Int): String {
        if (this.get_gamepad() == null) {
            this.set_gamepad({});
        }
        for (action in Options.inGameAction) {
            var field: String = (switch (action) {
                case 0: "JUMP";
                case 1: "DODGE";
                case 2: "MAIN_WEAPON";
                case 3: "SIDE_WEAPON";
                case 4: "RIGHT_SKILL";
                case 5: "LEFT_SKILL";
                case 6: "ACTIVATE";
                case 7: "HEAL";
                case 8: "MENU";
                case 9: "MAP";
                case 10: "UP";
                case 11: "LEFT";
                case 12: "DOWN";
                case 13: "RIGHT";
                case 14: "VALIDATE";
                case 15: "MENU_SECONDARY";
                case 16: "CANCEL";
                case 17: "MAP_ZOOM_IN";
                case 18: "MAP_ZOOM_OUT";
                case 19: "MAP_FOCUS";
                case 20: "UI_SWAP";
                case 21: "UI_SWAP_ALT";
                case 22: "UI_PREV";
                case 23: "UI_NEXT";
                case 24: "MAP_LEFT";
                case 25: "MAP_RIGHT";
                case 26: "MAP_UP";
                case 27: "MAP_DOWN";
                case 28: "HOMUNCULUS";
                case 29: "CAM_UP";
                case 30: "CAM_LEFT";
                case 31: "CAM_DOWN";
                case 32: "CAM_RIGHT";
                case 33: "MAP_SWITCH";
                case 34: "UI_SWAP_BP";
                case 35: "LONG_ACTIVATE";
                case 36: "DIVE_ATTACK";
                case 37: "JUMP_DOWN";
                case 38: "LENGTH";
                default: null;
            }).toLowerCase();
            var keyArray: Array<Null<Int>> = Reflect.getProperty(this.get_gamepad(), field);
            if (keyArray == null) {
                return null;
            }
            for (value in keyArray) {
                if (value == key) {
                    return field;
                }
            }
        }
        return null;
    }

    public function getKeyFromPadMapping(act: Int): Array<Null<Int>> {
        if (this.get_gamepad() == null) {
            this.set_gamepad({});
        }
        var var4: String = switch (act) {
            case 0: "JUMP";
            case 1: "DODGE";
            case 2: "MAIN_WEAPON";
            case 3: "SIDE_WEAPON";
            case 4: "RIGHT_SKILL";
            case 5: "LEFT_SKILL";
            case 6: "ACTIVATE";
            case 7: "HEAL";
            case 8: "MENU";
            case 9: "MAP";
            case 10: "UP";
            case 11: "LEFT";
            case 12: "DOWN";
            case 13: "RIGHT";
            case 14: "VALIDATE";
            case 15: "MENU_SECONDARY";
            case 16: "CANCEL";
            case 17: "MAP_ZOOM_IN";
            case 18: "MAP_ZOOM_OUT";
            case 19: "MAP_FOCUS";
            case 20: "UI_SWAP";
            case 21: "UI_SWAP_ALT";
            case 22: "UI_PREV";
            case 23: "UI_NEXT";
            case 24: "MAP_LEFT";
            case 25: "MAP_RIGHT";
            case 26: "MAP_UP";
            case 27: "MAP_DOWN";
            case 28: "HOMUNCULUS";
            case 29: "CAM_UP";
            case 30: "CAM_LEFT";
            case 31: "CAM_DOWN";
            case 32: "CAM_RIGHT";
            case 33: "MAP_SWITCH";
            case 34: "UI_SWAP_BP";
            case 35: "LONG_ACTIVATE";
            case 36: "DIVE_ATTACK";
            case 37: "JUMP_DOWN";
            case 38: "LENGTH";
            default: null;
        }
        var field: String = var4.toLowerCase();
        return Reflect.getProperty(this.get_gamepad(), field);
    }

    public function getKeysFromKeyMapping(act: Int): Array<Null<Int>> {
        if (this.get_keyboard() == null) {
            this.set_keyboard({});
        }
        var var4: String = switch (act) {
            case 0: "JUMP";
            case 1: "DODGE";
            case 2: "MAIN_WEAPON";
            case 3: "SIDE_WEAPON";
            case 4: "RIGHT_SKILL";
            case 5: "LEFT_SKILL";
            case 6: "ACTIVATE";
            case 7: "HEAL";
            case 8: "MENU";
            case 9: "MAP";
            case 10: "UP";
            case 11: "LEFT";
            case 12: "DOWN";
            case 13: "RIGHT";
            case 14: "VALIDATE";
            case 15: "MENU_SECONDARY";
            case 16: "CANCEL";
            case 17: "MAP_ZOOM_IN";
            case 18: "MAP_ZOOM_OUT";
            case 19: "MAP_FOCUS";
            case 20: "UI_SWAP";
            case 21: "UI_SWAP_ALT";
            case 22: "UI_PREV";
            case 23: "UI_NEXT";
            case 24: "MAP_LEFT";
            case 25: "MAP_RIGHT";
            case 26: "MAP_UP";
            case 27: "MAP_DOWN";
            case 28: "HOMUNCULUS";
            case 29: "CAM_UP";
            case 30: "CAM_LEFT";
            case 31: "CAM_DOWN";
            case 32: "CAM_RIGHT";
            case 33: "MAP_SWITCH";
            case 34: "UI_SWAP_BP";
            case 35: "LONG_ACTIVATE";
            case 36: "DIVE_ATTACK";
            case 37: "JUMP_DOWN";
            case 38: "LENGTH";
            default: null;
        }
        var field: String = var4.toLowerCase();
        return Reflect.getProperty(this.get_keyboard(), field);
    }

    public function setKeyMapping(act: Int, idx: Int, key: Null<Int>): Void {
        if (this.get_keyboard() == null) {
            this.set_keyboard({});
        }
        var var8: String = switch (act) {
            case 0: "JUMP";
            case 1: "DODGE";
            case 2: "MAIN_WEAPON";
            case 3: "SIDE_WEAPON";
            case 4: "RIGHT_SKILL";
            case 5: "LEFT_SKILL";
            case 6: "ACTIVATE";
            case 7: "HEAL";
            case 8: "MENU";
            case 9: "MAP";
            case 10: "UP";
            case 11: "LEFT";
            case 12: "DOWN";
            case 13: "RIGHT";
            case 14: "VALIDATE";
            case 15: "MENU_SECONDARY";
            case 16: "CANCEL";
            case 17: "MAP_ZOOM_IN";
            case 18: "MAP_ZOOM_OUT";
            case 19: "MAP_FOCUS";
            case 20: "UI_SWAP";
            case 21: "UI_SWAP_ALT";
            case 22: "UI_PREV";
            case 23: "UI_NEXT";
            case 24: "MAP_LEFT";
            case 25: "MAP_RIGHT";
            case 26: "MAP_UP";
            case 27: "MAP_DOWN";
            case 28: "HOMUNCULUS";
            case 29: "CAM_UP";
            case 30: "CAM_LEFT";
            case 31: "CAM_DOWN";
            case 32: "CAM_RIGHT";
            case 33: "MAP_SWITCH";
            case 34: "UI_SWAP_BP";
            case 35: "LONG_ACTIVATE";
            case 36: "DIVE_ATTACK";
            case 37: "JUMP_DOWN";
            case 38: "LENGTH";
            default: null;
        }
        var field: String = var8.toLowerCase();
        var input: Array<Null<Int>> = Reflect.field(this.get_keyboard(), field);
        var previousKey: Null<Int>;
        if (input == null) {
            input = ([] : Array<Null<Int>>);
            previousKey = null;
        }
        previousKey = input[idx];
        var var25: Bool;
        if (!this.isEditingCustomBindings) {
            var var33: Int = -1;
            var var34: Int = -1;
            for (var21 in Options.keyboardRestrainedMultibindActions) {
                var34++;
                if (var21 == act) {
                    var33 = var34;
                    break;
                }
            }
            var25 = var33 >= 0;
        } else {
            var25 = false;
        }
        if (var25) {
            var previousAction: String = this.getKeyMapping(key);
            if (previousAction != null) {
                var otherInput: Array<Null<Int>>;
                otherInput = Reflect.field(this.get_keyboard(), previousAction);
                if (otherInput != null) {
                    var tempKey: Int;
                    tempKey = cast(key, Int);
                    var otherInputLength: Int;
                    otherInputLength = otherInput.length;
                    for (i in 0...otherInputLength) {
                        if (otherInput[i] != null && otherInput[i] == tempKey) {
                            otherInput[i] = previousKey;
                            break;
                        }
                    }
                    Reflect.setField(this.get_keyboard(), previousAction, otherInput);
                    OptionsBase.shouldUpdateEveryWidget = true;
                }
            }
        }
        input[idx] = key;
        Reflect.setField(this.get_keyboard(), field, input);
    }

    public function setTriggerDeadZone(value: Float): Void {
        if (pr.Game != null && pr.Game.ME != null && pr.Game.ME.hero != null && pr.Game.ME.hero.controller != null) {
            var clampedValue: Float = (value < 0.0 ? 0.0 : (value > 0.98 ? 0.98 : value));
            pr.Game.ME.hero.controller.setAnalogButtonThreshold(clampedValue);
        }
        this.triggerDeadzone = value;
    }

    public function setDeadZoneLeftJoystick(value: Float): Void {
        this.setDeadZoneJoystick(JoystickId.Left, value);
    }

    public function setDeadZoneRightJoystick(value: Float): Void {
        this.setDeadZoneJoystick(JoystickId.Right, value);
    }

    public function setDeadZoneJoystick(joystickId: JoystickId, value: Float): Void {
        if (joystickId == JoystickId.Unknow) {
            tool.log.LogUtils.logError("Undefined joystick id provided", cast { fileName: "src/Options.hx", lineNumber: 934, className: "Options", methodName: "setDeadZoneJoystick" });
            return;
        }
        if (pr.Game.ME != null && pr.Game.ME.hero != null && pr.Game.ME.hero.controller != null) {
            switch (joystickId) {
                case Left:
                    pr.Game.ME.hero.controller.leftDeadZone = value;
                    this.leftStickDeadzone = value;
                case Right:
                    pr.Game.ME.hero.controller.rightDeadZone = value;
                    this.rightStickDeadzone = value;
                default:
                    tool.log.LogUtils.logError("Unhandled joystick id provided", cast { fileName: "src/Options.hx", lineNumber: 951, className: "Options", methodName: "setDeadZoneJoystick" });
            }
        } else {
            tool.log.LogUtils.logError("Couldn't get controller when updating dead zone options", cast { fileName: "src/Options.hx", lineNumber: 939, className: "Options", methodName: "setDeadZoneJoystick" });
            return;
        }
    }

    public function getKeyMapping(key: Null<Int>): String {
        if (this.get_keyboard() == null) {
            this.set_keyboard({});
        }
        for (action in Options.keyboardRestrainedMultibindActions) {
            var var11: String;
            var11 = switch (action) {
                case 0: "JUMP";
                case 1: "DODGE";
                case 2: "MAIN_WEAPON";
                case 3: "SIDE_WEAPON";
                case 4: "RIGHT_SKILL";
                case 5: "LEFT_SKILL";
                case 6: "ACTIVATE";
                case 7: "HEAL";
                case 8: "MENU";
                case 9: "MAP";
                case 10: "UP";
                case 11: "LEFT";
                case 12: "DOWN";
                case 13: "RIGHT";
                case 14: "VALIDATE";
                case 15: "MENU_SECONDARY";
                case 16: "CANCEL";
                case 17: "MAP_ZOOM_IN";
                case 18: "MAP_ZOOM_OUT";
                case 19: "MAP_FOCUS";
                case 20: "UI_SWAP";
                case 21: "UI_SWAP_ALT";
                case 22: "UI_PREV";
                case 23: "UI_NEXT";
                case 24: "MAP_LEFT";
                case 25: "MAP_RIGHT";
                case 26: "MAP_UP";
                case 27: "MAP_DOWN";
                case 28: "HOMUNCULUS";
                case 29: "CAM_UP";
                case 30: "CAM_LEFT";
                case 31: "CAM_DOWN";
                case 32: "CAM_RIGHT";
                case 33: "MAP_SWITCH";
                case 34: "UI_SWAP_BP";
                case 35: "LONG_ACTIVATE";
                case 36: "DIVE_ATTACK";
                case 37: "JUMP_DOWN";
                case 38: "LENGTH";
                default: null;
            }
            var field: String;
            field = var11.toLowerCase();
            var keyArray: Array<Null<Int>>;
            keyArray = Reflect.getProperty(this.get_keyboard(), field);
            for (value in keyArray) {
                if (value == key) {
                    return field;
                }
            }
        }
        return null;
    }

    public function resetKeyMapping(): Void {
        this.set_keyboard(null);
    }

    public function resetPadMapping(): Void {
        this.set_gamepad(null);
        this.setDeadZoneLeftJoystick(Options.defaultLeftStickDeadzone);
        this.setDeadZoneRightJoystick(Options.defaultRightStickDeadzone);
        this.setTriggerDeadZone(Options.defaultTriggerDeadzone);
    }

    public function resetSticksMapping(): Void {
        this.resetStickMapping(this.lstickFunction, OptionsBase.LSTICK_PAD_KEYS);
        this.resetStickMapping(this.rstickFunction, OptionsBase.RSTICK_PAD_KEYS);
        this.resetStickMapping(this.dpadFunction, OptionsBase.DPAD_PAD_KEYS);
    }

    public function resetStickMapping(stickOption: Int, padKeys: Array<Int>): Void {
        if (stickOption != 2) {
            for (key in padKeys) {
                var action: String;
                action = this.getPadMapping(key);
                if (action != null) {
                    Reflect.setField(this.get_gamepad(), action, [28, null, null]);
                }
            }
        }
    }

    public function configController(resetSticksAndDpad: Null<Bool> = false): Void {
        this.resetSticksMapping();
        var directionBinds0: Array<Null<Int>> = (this.lstickFunction == 0 && !cast(resetSticksAndDpad, Bool) ? [21, 17, 20, 18] : [29, 29, 29, 29]);
        var directionBinds1: Array<Null<Int>> = (this.rstickFunction == 0 && !cast(resetSticksAndDpad, Bool) ? [27, 23, 26, 24] : [29, 29, 29, 29]);
        var directionBinds2: Array<Null<Int>> = (this.dpadFunction == 0 && !cast(resetSticksAndDpad, Bool) ? [12, 14, 13, 15] : [29, 29, 29, 29]);
        var cameraBinds0: Array<Null<Int>> = (this.lstickFunction == 1 && !cast(resetSticksAndDpad, Bool) ? [21, 17, 20, 18] : [29, 29, 29, 29]);
        var cameraBinds1: Array<Null<Int>> = (this.rstickFunction == 1 && !cast(resetSticksAndDpad, Bool) ? [27, 23, 26, 24] : [29, 29, 29, 29]);
        var cameraBinds2: Array<Null<Int>> = (this.dpadFunction == 1 && !cast(resetSticksAndDpad, Bool) ? [12, 14, 13, 15] : [29, 29, 29, 29]);
        this.ctrlBind(0, 0, null, null, 32, Options.convKey(90), 38);
        this.ctrlBind(1, 1, null, null, 16, 17, null);
        this.ctrlBind(2, 2, null, null, 0, 49, null);
        this.ctrlBind(3, 3, null, null, 1, 50, null);
        this.ctrlBind(28, 11, null, null, Options.convKey(86), 2, null);
        this.ctrlBind(4, 7, null, null, Options.convKey(69), 4, 51);
        this.ctrlBind(5, 6, null, null, Options.convKey(65), 3, 52);
        this.ctrlBind(6, 9, null, null, Options.convKey(82), null, null);
        this.ctrlBind(7, 8, null, null, Options.convKey(70), Options.convKey(72), 2);
        this.ctrlBind(8, 5, null, null, 27, null, null);
        this.ctrlBind(9, 4, null, null, 9, null, null);
        this.ctrlBind(10, directionBinds0[0], directionBinds1[0], directionBinds2[0], Options.convKey(90), 38, null);
        this.ctrlBind(11, directionBinds0[1], directionBinds1[1], directionBinds2[1], Options.convKey(81), 37, null);
        this.ctrlBind(12, directionBinds0[2], directionBinds1[2], directionBinds2[2], Options.convKey(83), 40, null);
        this.ctrlBind(13, directionBinds0[3], directionBinds1[3], directionBinds2[3], Options.convKey(68), 39, null);
        this.ctrlBind(29, cameraBinds0[0], cameraBinds1[0], cameraBinds2[0], Options.convKey(73), null, null);
        this.ctrlBind(30, cameraBinds0[1], cameraBinds1[1], cameraBinds2[1], Options.convKey(74), null, null);
        this.ctrlBind(31, cameraBinds0[2], cameraBinds1[2], cameraBinds2[2], Options.convKey(75), null, null);
        this.ctrlBind(32, cameraBinds0[3], cameraBinds1[3], cameraBinds2[3], Options.convKey(76), null, null);
        this.ctrlBind(15, 2, null, null, 9, Options.convKey(65), null);
        this.ctrlBind(14, 0, null, null, 32, 13, null);
        this.ctrlBind(16, 1, null, null, 27, null, null);
        this.ctrlBind(17, 7, null, null, Options.convKey(79), 107, null);
        this.ctrlBind(18, 6, null, null, Options.convKey(85), 109, null);
        this.ctrlBind(19, 11, null, null, Options.convKey(72), 96, null);
        this.ctrlBind(26, cameraBinds0[0], cameraBinds1[0], cameraBinds2[0], Options.convKey(73), 104, null);
        this.ctrlBind(24, cameraBinds0[1], cameraBinds1[1], cameraBinds2[1], Options.convKey(74), 100, null);
        this.ctrlBind(27, cameraBinds0[2], cameraBinds1[2], cameraBinds2[2], Options.convKey(75), 98, null);
        this.ctrlBind(25, cameraBinds0[3], cameraBinds1[3], cameraBinds2[3], Options.convKey(76), 102, null);
        this.ctrlBind(33, 2, null, null, Options.convKey(65), null, null);
        this.ctrlBind(20, 2, null, null, Options.convKey(88), null, null);
        this.ctrlBind(21, 3, null, null, Options.convKey(89), null, null);
        this.ctrlBind(22, 6, 8, null, Options.convKey(65), 33, null);
        this.ctrlBind(23, 7, 9, null, Options.convKey(69), 34, null);
        this.ctrlBind(34, 9, null, null, Options.convKey(82), null, null);
        this.ctrlBind(35, 28, null, null, null, null, null);
        this.ctrlBind(36, 28, null, null, null, null, null);
        this.ctrlBind(37, 28, null, null, null, null, null);
        this.keyboard_normal = {};
        this.gamepad_normal = {};
        Options.dumpControllerConfig(this.gamepad_normal, this.keyboard_normal, true);
        this.keyboard_custom = {};
        this.gamepad_custom = {};
        Options.dumpControllerConfig(this.gamepad_custom, this.keyboard_custom, false);
    }

    public function ctrlBind(act: Int, padKeyA: Null<Int>, padKeyB: Null<Int>, padKeyC: Null<Int>, keyA: Null<Int>, keyB: Null<Int>, keyC: Null<Int>): Void {
        var getConfKeys: ((Dynamic, Dynamic, { @:optional var first: Null<Int>; @:optional var padKeyA: Null<Int>; @:optional var padKeyB: Null<Int>; @:optional var padKeyC: Null<Int>; @:optional var second: Null<Int>; @:optional var third: Null<Int>; }) -> Void) = (__lam0: Dynamic, __lam1: Dynamic, __lam2: { @:optional var first: Null<Int>; @:optional var padKeyA: Null<Int>; @:optional var padKeyB: Null<Int>; @:optional var padKeyC: Null<Int>; @:optional var second: Null<Int>; @:optional var third: Null<Int>; }) -> {
            var var6: String = switch (act) {
                case 0: "JUMP";
                case 1: "DODGE";
                case 2: "MAIN_WEAPON";
                case 3: "SIDE_WEAPON";
                case 4: "RIGHT_SKILL";
                case 5: "LEFT_SKILL";
                case 6: "ACTIVATE";
                case 7: "HEAL";
                case 8: "MENU";
                case 9: "MAP";
                case 10: "UP";
                case 11: "LEFT";
                case 12: "DOWN";
                case 13: "RIGHT";
                case 14: "VALIDATE";
                case 15: "MENU_SECONDARY";
                case 16: "CANCEL";
                case 17: "MAP_ZOOM_IN";
                case 18: "MAP_ZOOM_OUT";
                case 19: "MAP_FOCUS";
                case 20: "UI_SWAP";
                case 21: "UI_SWAP_ALT";
                case 22: "UI_PREV";
                case 23: "UI_NEXT";
                case 24: "MAP_LEFT";
                case 25: "MAP_RIGHT";
                case 26: "MAP_UP";
                case 27: "MAP_DOWN";
                case 28: "HOMUNCULUS";
                case 29: "CAM_UP";
                case 30: "CAM_LEFT";
                case 31: "CAM_DOWN";
                case 32: "CAM_RIGHT";
                case 33: "MAP_SWITCH";
                case 34: "UI_SWAP_BP";
                case 35: "LONG_ACTIVATE";
                case 36: "DIVE_ATTACK";
                case 37: "JUMP_DOWN";
                case 38: "LENGTH";
                default: null;
            };
            var confPad: Array<Null<Int>> = cast Reflect.field(__lam0, var6.toLowerCase());
            if (confPad != null) {
                if (confPad[0] != null && confPad[0] != 29 && padKeyA != 29) {
                    var val0: Int = cast(confPad[0], Int);
                    __lam2.padKeyA = val0;
                }
                if (confPad[1] != null && confPad[1] != 29 && padKeyB != 29) {
                    var val1: Int = cast(confPad[1], Int);
                    __lam2.padKeyB = val1;
                }
                if (confPad[2] != null && confPad[2] != 29 && padKeyC != 29) {
                    var val2: Int = cast(confPad[2], Int);
                    __lam2.padKeyC = val2;
                }
            }
            var var14: String = switch (act) {
                case 0: "JUMP";
                case 1: "DODGE";
                case 2: "MAIN_WEAPON";
                case 3: "SIDE_WEAPON";
                case 4: "RIGHT_SKILL";
                case 5: "LEFT_SKILL";
                case 6: "ACTIVATE";
                case 7: "HEAL";
                case 8: "MENU";
                case 9: "MAP";
                case 10: "UP";
                case 11: "LEFT";
                case 12: "DOWN";
                case 13: "RIGHT";
                case 14: "VALIDATE";
                case 15: "MENU_SECONDARY";
                case 16: "CANCEL";
                case 17: "MAP_ZOOM_IN";
                case 18: "MAP_ZOOM_OUT";
                case 19: "MAP_FOCUS";
                case 20: "UI_SWAP";
                case 21: "UI_SWAP_ALT";
                case 22: "UI_PREV";
                case 23: "UI_NEXT";
                case 24: "MAP_LEFT";
                case 25: "MAP_RIGHT";
                case 26: "MAP_UP";
                case 27: "MAP_DOWN";
                case 28: "HOMUNCULUS";
                case 29: "CAM_UP";
                case 30: "CAM_LEFT";
                case 31: "CAM_DOWN";
                case 32: "CAM_RIGHT";
                case 33: "MAP_SWITCH";
                case 34: "UI_SWAP_BP";
                case 35: "LONG_ACTIVATE";
                case 36: "DIVE_ATTACK";
                case 37: "JUMP_DOWN";
                case 38: "LENGTH";
                default: null;
            };
            var confKey: Array<Null<Int>> = cast Reflect.field(__lam1, var14.toLowerCase());
            if (confKey != null) {
                __lam2.first = confKey[0];
                __lam2.second = confKey[1];
                __lam2.third = confKey[2];
            }
        };
        var binding_normal: { @:optional var first: Null<Int>; @:optional var padKeyA: Null<Int>; @:optional var padKeyB: Null<Int>; @:optional var padKeyC: Null<Int>; @:optional var second: Null<Int>; @:optional var third: Null<Int>; } = { padKeyA: padKeyA, padKeyB: padKeyB, padKeyC: padKeyC, first: keyA, second: keyB, third: keyC };
        getConfKeys(this.gamepad_normal, this.keyboard_normal, binding_normal);
        Boot.ME.controller.bind(act, binding_normal.padKeyA, binding_normal.padKeyB, binding_normal.padKeyC, binding_normal.first, binding_normal.second, binding_normal.third, true);
        var binding_custom: { @:optional var first: Null<Int>; @:optional var padKeyA: Null<Int>; @:optional var padKeyB: Null<Int>; @:optional var padKeyC: Null<Int>; @:optional var second: Null<Int>; @:optional var third: Null<Int>; } = { padKeyA: padKeyA, padKeyB: padKeyB, padKeyC: padKeyC, first: keyA, second: keyB, third: keyC };
        getConfKeys(this.gamepad_custom, this.keyboard_custom, binding_custom);
        Boot.ME.controller.bind(act, binding_custom.padKeyA, binding_custom.padKeyB, binding_custom.padKeyC, binding_custom.first, binding_custom.second, binding_custom.third, false);
    }

    public function getTierColor(tierKind: String): Int {
        if (tierKind == null) {
            return 14670520;
        }
        switch (tierKind) {
            case "Brutality":
                if (this.doOverrideBrutalityColor) {
                    return this.overrideBrutalityColor;
                }
                return (cast Data.tier.byId.get(tierKind) : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color;
            case "Survival":
                if (this.doOverrideSurvivalColor) {
                    return this.overrideSurvivalColor;
                }
                return (cast Data.tier.byId.get(tierKind) : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color;
            case "Tactic":
                if (this.doOverrideTacticColor) {
                    return this.overrideTacticColor;
                }
                return (cast Data.tier.byId.get(tierKind) : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color;
            default:
                return (cast Data.tier.byId.get(tierKind) : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color;
        }
    }

    public static function __anon_8398(setObjectFields: __ClosureCtx_5566, o: String): Void {
        var d: Dynamic = null;
        var var8: Dynamic;
        var f: String;
        var var11: Int;
        var field: Dynamic = null;
        var savedArray: Array<Dynamic>;
        var localArray: Array<Dynamic>;
        var i: Int;
        var var25: ((Dynamic, Dynamic) -> Void);
        var var17: Dynamic;
        var dyn: Dynamic;
        var fieldToSet: Dynamic;
        var var13: Array<Dynamic>;
        try {
            d = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(tool.File.getBytes(o).toString())).doParse());
        } catch (var3:Dynamic) {
            var8 = null;
            d = null;
        }
        if (d != null) {
            var var9: Int = 0;
            var fields2: Array<Dynamic> = Reflect.fields(d);
            while (var9 < fields2.length) {
                if ((var9 : UInt) >= (fields2.length : UInt)) {
                    f = null;
                } else {
                    var8 = fields2[var9];
                    f = var8;
                }
                var9++;
                if (f == "fullscreen") {
                    var8 = Reflect.field(d, f);
                    var11 = (var8 == false ? 0 : 2);
                    (switch (setObjectFields) { case __ClosureCtx_5566.Ctx(_, __param): __param; }).displayMode = var11;
                } else {
                    if (Reflect.hasField((switch (setObjectFields) { case __ClosureCtx_5566.Ctx(_, __param): __param; }), f)) {
                        try {
                            field = Reflect.field(d, f);
                            if (Std.is(field, hl.types.ArrayBase)) {
                                savedArray = field;
                                if (savedArray.length == 0) {
                                    continue;
                                }
                                var11 = 0;
                                if (Reflect.isObject(savedArray[0]) && !Std.is(savedArray[0], String) && !Std.is(savedArray[0], hl.BaseType.Enum)) {
                                    localArray = Reflect.field((switch (setObjectFields) { case __ClosureCtx_5566.Ctx(_, __param): __param; }), f);
                                    i = 0;
                                    while (i < savedArray.length) {
                                        var25 = (switch (setObjectFields) { case __ClosureCtx_5566.Ctx(__param, _): __param; })[0];
                                        var17 = localArray[i];
                                        dyn = savedArray[i];
                                        var25(var17, dyn);
                                        i++;
                                        continue;
                                    }
                                } else {
                                    Reflect.setField((switch (setObjectFields) { case __ClosureCtx_5566.Ctx(_, __param): __param; }), f, field);
                                    continue;
                                }
                            } else {
                                if (Reflect.isObject(field) && !Std.is(field, String) && !Std.is(field, hl.BaseType.Enum)) {
                                    var17 = Reflect.field((switch (setObjectFields) { case __ClosureCtx_5566.Ctx(_, __param): __param; }), f);
                                    if (var17 != null) {
                                        fieldToSet = Reflect.field((switch (setObjectFields) { case __ClosureCtx_5566.Ctx(_, __param): __param; }), f);
                                        var13 = (switch (setObjectFields) { case __ClosureCtx_5566.Ctx(__param, _): __param; });
                                        var11 = 0;
                                        var13[0](fieldToSet, field);
                                    } else {
                                        Reflect.setField((switch (setObjectFields) { case __ClosureCtx_5566.Ctx(_, __param): __param; }), f, field);
                                    }
                                } else {
                                    Reflect.setField((switch (setObjectFields) { case __ClosureCtx_5566.Ctx(_, __param): __param; }), f, field);
                                }
                            }
                            continue;
                        } catch (var8:Dynamic) {
                        }
                    }
                }
            }
        }
        if ((switch (setObjectFields) { case __ClosureCtx_5566.Ctx(_, __param): __param; }).genUniqId()) {
            (switch (setObjectFields) { case __ClosureCtx_5566.Ctx(_, __param): __param; }).save();
        }
    }

    public static function __anon_8407(act: __ClosureCtx_5587, padKeyA: Dynamic, padKeyB: Dynamic, padKeyC: { @:optional var first: Null<Int>; @:optional var padKeyA: Null<Int>; @:optional var padKeyB: Null<Int>; @:optional var padKeyC: Null<Int>; @:optional var second: Null<Int>; @:optional var third: Null<Int>; }): Void {
        var var5: Int = (switch (act) { case __ClosureCtx_5587.Ctx(__param, _, _, _): __param; });
        var var6: String = switch (var5) {
            case 0: "JUMP";
            case 1: "DODGE";
            case 2: "MAIN_WEAPON";
            case 3: "SIDE_WEAPON";
            case 4: "RIGHT_SKILL";
            case 5: "LEFT_SKILL";
            case 6: "ACTIVATE";
            case 7: "HEAL";
            case 8: "MENU";
            case 9: "MAP";
            case 10: "UP";
            case 11: "LEFT";
            case 12: "DOWN";
            case 13: "RIGHT";
            case 14: "VALIDATE";
            case 15: "MENU_SECONDARY";
            case 16: "CANCEL";
            case 17: "MAP_ZOOM_IN";
            case 18: "MAP_ZOOM_OUT";
            case 19: "MAP_FOCUS";
            case 20: "UI_SWAP";
            case 21: "UI_SWAP_ALT";
            case 22: "UI_PREV";
            case 23: "UI_NEXT";
            case 24: "MAP_LEFT";
            case 25: "MAP_RIGHT";
            case 26: "MAP_UP";
            case 27: "MAP_DOWN";
            case 28: "HOMUNCULUS";
            case 29: "CAM_UP";
            case 30: "CAM_LEFT";
            case 31: "CAM_DOWN";
            case 32: "CAM_RIGHT";
            case 33: "MAP_SWITCH";
            case 34: "UI_SWAP_BP";
            case 35: "LONG_ACTIVATE";
            case 36: "DIVE_ATTACK";
            case 37: "JUMP_DOWN";
            case 38: "LENGTH";
            default: null;
        }
        var confPad: Array<Dynamic> = Reflect.field(padKeyA, var6.toLowerCase());
        if (confPad != null) {
            if (confPad[0] != null && confPad[0] != 29 && (switch (act) { case __ClosureCtx_5587.Ctx(_, __param, _, _): __param; }) != 29) {
                padKeyC.padKeyA = cast(confPad[0], Int);
            }
            if (confPad[1] != null && confPad[1] != 29 && (switch (act) { case __ClosureCtx_5587.Ctx(_, _, __param, _): __param; }) != 29) {
                padKeyC.padKeyB = cast(confPad[1], Int);
            }
            if (confPad[2] != null && confPad[2] != 29 && (switch (act) { case __ClosureCtx_5587.Ctx(_, _, _, __param): __param; }) != 29) {
                padKeyC.padKeyC = cast(confPad[2], Int);
            }
        }
        var var78: Int = (switch (act) { case __ClosureCtx_5587.Ctx(__param, _, _, _): __param; });
        var var14: String = switch (var78) {
            case 0: "JUMP";
            case 1: "DODGE";
            case 2: "MAIN_WEAPON";
            case 3: "SIDE_WEAPON";
            case 4: "RIGHT_SKILL";
            case 5: "LEFT_SKILL";
            case 6: "ACTIVATE";
            case 7: "HEAL";
            case 8: "MENU";
            case 9: "MAP";
            case 10: "UP";
            case 11: "LEFT";
            case 12: "DOWN";
            case 13: "RIGHT";
            case 14: "VALIDATE";
            case 15: "MENU_SECONDARY";
            case 16: "CANCEL";
            case 17: "MAP_ZOOM_IN";
            case 18: "MAP_ZOOM_OUT";
            case 19: "MAP_FOCUS";
            case 20: "UI_SWAP";
            case 21: "UI_SWAP_ALT";
            case 22: "UI_PREV";
            case 23: "UI_NEXT";
            case 24: "MAP_LEFT";
            case 25: "MAP_RIGHT";
            case 26: "MAP_UP";
            case 27: "MAP_DOWN";
            case 28: "HOMUNCULUS";
            case 29: "CAM_UP";
            case 30: "CAM_LEFT";
            case 31: "CAM_DOWN";
            case 32: "CAM_RIGHT";
            case 33: "MAP_SWITCH";
            case 34: "UI_SWAP_BP";
            case 35: "LONG_ACTIVATE";
            case 36: "DIVE_ATTACK";
            case 37: "JUMP_DOWN";
            case 38: "LENGTH";
            default: null;
        }
        var confKey: Array<Dynamic> = Reflect.field(padKeyB, var14.toLowerCase());
        if (confKey != null) {
            padKeyC.first = confKey[0];
            padKeyC.second = confKey[1];
            padKeyC.third = confKey[2];
        }
    }
}

class SfxPrioPreset {
    public var sfxActPriority: Float;
    public var sfxEnmPriority: Float;
    public var sfxEnvPriority: Float;
    public var sfxHeroPriority: Float;
    public var sfxInterPriority: Float;
    public var sfxNpcPriority: Float;
    public var sfxWeapPriority: Float;

    public function new() {
        this.reset();
    }

    public function reset(): Void {
        this.sfxActPriority = 0.5;
        this.sfxEnmPriority = 0.6;
        this.sfxEnvPriority = 0.3;
        this.sfxHeroPriority = 0.4;
        this.sfxInterPriority = 0.9;
        this.sfxNpcPriority = 0.8;
        this.sfxWeapPriority = 0.7;
    }
}

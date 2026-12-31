// This file has been completely decompiled.
package pr;

import libs.GitVersion;
import libs.Process;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import steam.Api;
import steam.Cloud;
import ui.ControlLabel;
import ui.NewsPanel;
import ui.OptionsSection;
import ui.Process as Pkg_ui_Process;
import ui.Text;
import libs.Cooldown;
import ui.ModalPopUp;
import pr.ts.DlcPTitleScreenBg;
import pr.ts.ClassicTitleScreenBg;
import libs.Cooldown.CdInst;
import ui.Options;
import ui.Confirmation;
import ui.UIDlc;
import ui.UpdatePopUp;
import ui.SaveChoice;
import ui.LeaderboardPanel;
import ui.CustomGame;

class TitleScreen extends Pkg_ui_Process {
    public static var ME: TitleScreen;

    public var controller: tool.Controller.ControllerAccess;
    public var wrapper: h2d.Object;
    public var titleScreenBg: pr.TitleScreenBgBase;
    public var titleScreenBgType: Int;
    public var logo: HSprite;
    public var build: Text;
    public var mainFlow: h2d.Flow;
    public var menuItemsWrapper: h2d.Flow;
    public var help: Text;
    public var menuItems: Array<{ var cb(default, never): (Void -> Void); var help: String; var inter: h2d.Interactive; var isEnable: Bool; var t: Text; }>;
    public var selection: HSprite;
    public var curMenu: Int;
    public var done: Bool;
    public var updateBtn: HSprite;
    public var leaderboard: LeaderboardPanel;
    public var news: NewsPanel;
    public var user: User;
    public var isMainMenu: Bool;
    public var isStreamEnable: Bool;
    public var sizeFactorX: Float;
    public var sizeFactorY: Float;
    public var pan: Float;
    public var padWarning: Text;
    public var oldUserWarningSeen: Bool;
    public var newsSelected: Bool;

    public function new(playMusic: Null<Bool>) {
        if (playMusic == null) {
            playMusic = true;
        }
        this.newsSelected = false;
        this.sizeFactorY = 1.0;
        this.sizeFactorX = 1.0;
        this.isStreamEnable = false;
        this.done = false;
        this.titleScreenBgType = 2;
        super(null);
        Main.ME.cleanUser();
        TitleScreen.ME = this;
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MAIN);
        this.controller = Boot.ME.controller.createAccess("titleScreen", null);
        this.wrapper = new h2d.Object(this.root);
        var titleLib: SpriteLib = Assets.lib.get("atlas/titleScreen.atlas");
        this.resetTitleScreen();
        this.curMenu = 0;
        this.menuItems = ([] : Array<{ var cb(default, never): (Void -> Void); var help: String; var inter: h2d.Interactive; var isEnable: Bool; var t: Text; }>);
        this.mainFlow = new h2d.Flow(this.root);
        this.mainFlow.set_isVertical(true);
        this.mainFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
        var smooth1: Null<Bool> = null;
        var mainFlow2: h2d.Object = this.mainFlow;
        var hSprite: HSprite = new HSprite(titleLib, "logo", 0);
        if (mainFlow2 != null) {
            mainFlow2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth1 != null) {
            hSprite.smooth = smooth1;
        }
        this.logo = hSprite;
        this.logo.smooth = true;
        var smooth2: Null<Bool> = null;
        var mainFlow3: h2d.Object = this.mainFlow;
        var hSprite2: HSprite = new HSprite(titleLib, "updateBanner", 0);
        if (mainFlow3 != null) {
            mainFlow3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
        }
        this.updateBtn = hSprite2;
        if (this.updateBtn != null) {
            this.updateBtn.smooth = true;
        }
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 0;
        var centerFactorY: Null<Float> = cast 0;
        var smooth3: Null<Bool> = null;
        var mainFlow4: h2d.Object = this.mainFlow;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "selectLeftRight", n);
        if (mainFlow4 != null) {
            mainFlow4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX, Float);
        pivot4.centerFactorY = cast(centerFactorY, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (smooth3 != null) {
            hSprite3.smooth = smooth3;
        }
        this.selection = hSprite3;
        this.mainFlow.getProperties(this.selection).set_isAbsolute(true);
        this.menuItemsWrapper = new h2d.Flow(this.mainFlow);
        this.menuItemsWrapper.set_isVertical(true);
        this.menuItemsWrapper.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
        this.setControlLabel();
        this.help = new Text(this.mainFlow, null, null, (null : Null<Float>), null, null);
        this.build = new Text(this.root, null, null, (null : Null<Float>), null, null);
        this.build.set_textColor(8028539);
        this.padWarning = new Text(this.root, true, null, (null : Null<Float>), null, null);
        this.padWarning.set_textColor(16711680);
        this.padWarning.set_textAlign(h2d.Text.Align.Center);
        this.oldUserWarningSeen = false;
        this.setMiscTexts();
        this.leaderboard = new LeaderboardPanel(this);
        this.root.addChildAt(this.leaderboard.root, 2);
        this.news = new NewsPanel(this);
        var cloudEnabled: Bool = Cloud.isEnabled();
        var wasEnabled: Null<Bool> = tool.File.getSteamCloudStatus();
        if (cast(wasEnabled, Bool) && !cloudEnabled) {
            var p: ModalPopUp = new ModalPopUp();
            p.text(GetText.inlineL113(Lang.t, "Sauvegarde inaccessible", null), null, true);
            p.text(GetText.inlineL113(Lang.t, "Votre sauvegarde synchronisée sur Steam Cloud n'est pas accessible actuellement (mode hors-ligne ou problème de connexion).", null), null);
            p.text(GetText.inlineL113(Lang.t, "Vous pouvez jouer sur une nouvelle sauvegarde ou relancer le jeu après avoir vérifié vos paramètres.", null), null);
        } else {
            if (wasEnabled == false && cloudEnabled && tool.File.canTransfer()) {
                new Confirmation(null, GetText.inlineL113(Lang.t, "Steam Cloud est maintenant activé, mais votre précédente sauvegarde a été effectuée en local.\nSouhaitez-vous continuer avec Steam Cloud ?", null), function(): Void {
        tool.File.saveSteamCloudStatus();
        new Confirmation(null, GetText.inlineL113(Lang.t, "Souhaitez-vous transférer vos sauvegardes locales sur Steam Cloud ?\nAttention, si vous aviez déjà des sauvegardes sur Steam Cloud, elles seront définitivement perdues !", null), function(): Void { tool.File.transferLocalToCloud(); }, function(): Void {
        }, null, null, null);
        }, () -> Cloud.enable(false), null, null, null);
            }
        }
        if (Sys.args().indexOf("--customGameEditor", null) != -1) {
            this.customModeMenu(true);
        } else {
            this.mainMenu();
        }
        this.onResize();
    }

    public function getTitleScreenType(titleScreenIdx: Null<Int>): Int {
        var idx: Int = 0;
        if (titleScreenIdx != null) {
            idx = cast(titleScreenIdx, Int);
        } else {
            if (Main.ME.options != null) {
                idx = Main.ME.options.titleScreen;
            } else {
                return 0;
            }
        }
        switch (idx) {
            case 0:
                return 0;
            case 1:
                return 1;
            default:
                return 0;
        }
    }

    public function resetTitleScreen(): Void {
        this.setTitleScreen(this.getTitleScreenType(null));
    }

    public function setTitleScreen(bgType: Int): Void {
        this.initTitleScreen(Assets.lib.get("atlas/titleScreen.atlas"), bgType);
    }

    public function initTitleScreen(titleLib: SpriteLib, bgType: Int = 0): Void {
        var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
        if (installMaskCacheDirty) {
            var installMask: Int = 0;
            var n: Int = 1;
            for (allEnum in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                    installMask = installMask | n;
                }
                n = n << 1;
            }
            tool.DLC.installMask = installMask;
            installMaskCacheDirty = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var purple: tool.DLCId = tool.DLCId.Purple;
        switch (purple) {
            case RiseOfTheGiant:
                installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
            case Purple:
                installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
        }
        if (!installMaskCacheDirty && bgType == 1) {
            bgType = 0;
            if (Main.ME.options != null) {
                Main.ME.options.titleScreen = 0;
            }
        }
        if (this.titleScreenBgType == bgType && this.titleScreenBg != null) {
            return;
        }
        if (this.titleScreenBg != null) {
            this.titleScreenBg.destroyed = true;
        }
        switch (bgType) {
            case 0:
                this.titleScreenBg = new ClassicTitleScreenBg(this.wrapper, titleLib);
            case 1:
                this.titleScreenBg = new DlcPTitleScreenBg(this.wrapper, titleLib);
            default:
                this.titleScreenBg = new ClassicTitleScreenBg(this.wrapper, titleLib);
        }
        this.titleScreenBgType = bgType;
        this.refreshMusic(null);
    }

    public function refreshMusic(k: String): Void {
        var kind: String = "Default";
        if (k != null) {
            kind = k;
        } else {
            if (Main.ME.options != null && Main.ME.options.get_musicKind() != null) {
                kind = Main.ME.options.get_musicKind();
            }
        }
        Audio.ME.reset();
        var titleScreenType: Int = this.getTitleScreenType(null);
        switch (titleScreenType) {
            case 0:
                Audio.ME.playMusic(tool.MusicManager.get("DC_Main", null), null);
            case 1:
                if (kind != "Default" && kind != "Retro") {
                    Audio.ME.playMusic(tool.MusicManager.get("DC_Main", null), null);
                } else {
                    Audio.ME.playMusic(tool.MusicManager.get("Purple_Title_Alt", null), null);
                }
            default:
                Audio.ME.playMusic(tool.MusicManager.get("DC_Main", null), null);
        }
    }

    public function setControlLabel(): Void {
        var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
        nativeArray[0] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        nativeArray[1] = cast { acts: [20], label: Lang.t.get("Rafraîchir", null), cond: function(): Bool {
        if (this.leaderboard != null) {
            return this.leaderboard.visible;
        }
        return false;
    } };
        nativeArray[2] = cast { acts: [21], label: Lang.t.get("Mon score", null), cond: function(): Bool {
        if (this.leaderboard != null) {
            return this.leaderboard.visible;
        }
        return false;
    } };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
        this.fControlLabel.onAfterReflow = function() {
        var customStageWidth: Int;
        var customStageHeight: Int;
        var customStageWidth2: Int;
        var customStageHeight2: Int;
        if (this.leaderboard != null && this.leaderboard.visible) {
            var arg0FControlLabel: h2d.Flow = this.fControlLabel;
            var arg0Leaderboard: LeaderboardPanel = this.leaderboard;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                customStageWidth = Process.CUSTOM_STAGE_WIDTH;
            } else {
                customStageWidth = hxd.Window.getInstance().get_width();
            }
            var x: Float = Std.int(customStageWidth - arg0Leaderboard.mainFlow.get_outerWidth() + Std.int(arg0Leaderboard.get_pixelScale() * 8.0));
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                customStageHeight = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                customStageHeight = hxd.Window.getInstance().get_height();
            }
            var value: Float = customStageHeight * 0.95 - this.fControlLabel.get_outerHeight();
            var y: Int = Std.int(value - Std.int(this.get_pixelScale() * 5.0));
            arg0FControlLabel.x = x;
            arg0FControlLabel.y = y;
        } else {
            var arg0FControlLabel2: h2d.Flow = this.fControlLabel;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                customStageWidth2 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                customStageWidth2 = hxd.Window.getInstance().get_width();
            }
            var x2: Float = Std.int(customStageWidth2 * 0.95 - this.fControlLabel.get_outerWidth() - Std.int(this.get_pixelScale() * 5.0));
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                customStageHeight2 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                customStageHeight2 = hxd.Window.getInstance().get_height();
            }
            var value2: Float = customStageHeight2 * 0.95 - this.fControlLabel.get_outerHeight();
            var y2: Int = Std.int(value2 - Std.int(this.get_pixelScale() * 5.0));
            arg0FControlLabel2.x = x2;
            arg0FControlLabel2.y = y2;
        }
    };
        this.fControlLabel.reflow();
    }

    public function setMiscTexts(): Void {
        var str: String = GitVersion.BUILD_DATE + " - " + GitVersion.SHORT_HASH + " - ";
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
        var versionID: String = str + tool.DLC.installMask;
        versionID += " - Steam";
        var buildTxt: Text = this.build;
        var text: String = Std.string('v${Main.GAME_VERSION} (${versionID})');
        buildTxt.set_text(text);
        var lg: { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; } = Lang.getCurrent();
        if (lg != null && lg.isMod) {
            var build: Text = this.build;
            build.set_text(build.text + (" - " : LocaleString).add(GetText.inlineL113(Lang.t, "Traduction réalisée par un joueur || You can include your name in this text, it will be displayed on the Title Screen", null)));
        }
        this.build.onResize();
        if (this.padWarning != null) {
            this.padWarning.set_text(GetText.inlineL113(Lang.t, "Il est conseillé de jouer à Dead Cells avec une manette !", null));
            this.padWarning.onResize();
        }
    }

    public function clearMenu(): Void {
        this.fControlLabel.set_visible(false);
        this.menuItemsWrapper.removeChildren();
        this.menuItemsWrapper.set_needReflow(true);
        for (mi in this.menuItems) {
            var miT: Text;
            miT = mi.t;
            if (miT != null && miT.parent != null) {
                miT.parent.removeChild(miT);
            }
        }
        this.menuItems = ([] : Array<{ var cb(default, never): (Void -> Void); var help: String; var inter: h2d.Interactive; var isEnable: Bool; var t: Text; }>);
    }

    public function mainMenu(): Void {
        this.isMainMenu = true;
        this.clearMenu();
        this.addMenu(GetText.inlineL113(Lang.t, "Jouer", null), () -> this.playMenu(), null, null);
        this.addMenu(GetText.inlineL113(Lang.t, "Options", null), (this.showOptions.bind(null) : Void -> Void), null, null);
        var slotName: String = GetText.inlineL113(Lang.t, "Slot ::index::", { _index: cast(Main.ME.options.curSlot, Int) + 1 });
        this.addMenu(GetText.inlineL113(Lang.t, "Sauvegarde : ::name::", { _name: slotName }), this.saveMenu, null, null);
        if (Main.canOpenURL()) {
            this.addMenu(GetText.inlineL113(Lang.t, "Notes de mise à jour", null), function() {
                Main.openURL("https://dead-cells.com/patchnotes/" + Main.GAME_VERSION);
            }, null, null);
        }
        if (tool.DLC.canShowStore()) {
            var addonText: String = GetText.inlineL113(Lang.t, "Contenu additionnel || PC terminology for DLC", null);
            this.addMenu(addonText, () -> this.showDLCs(), null, null, 16768512);
        }
        this.addMenu(GetText.inlineL113(Lang.t, "Quitter le jeu", null), function() {
            Boot.exit();
        }, null, null);
        this.news.onMove = function() {
            var controller: tool.Controller.ControllerAccess = this.controller;
            if (!controller.manualLock && !controller.parent.isLocked && (controller.parent.exclusiveId == null || controller.parent.exclusiveId == controller.id) && !(Sys.time() < controller.parent.suspendTimer)) {
                this.selectNews(true);
            }
        };
        this.fControlLabel.reflow();
        this.select(0);
    }

    public function playMenu(): Void {
        this.isMainMenu = false;
        this.clearMenu();
        if (this.user == null) {
            this.user = tool.Save.tryLoad();
        }
        if (this.leaderboard != null) {
            this.leaderboard.set_visible(this.user != null && this.user.itemMeta.hasPermanentItem("ScoringKey"));
            if (this.news != null) {
                var news: NewsPanel;
                news = this.news;
                news.hidden = !(!this.leaderboard.visible);
                news.updateVisible();
                if (NewsPanel.data != null) {
                }
            }
        }
        if (!Main.ME.isStreamConfigured()) {
            this.isStreamEnable = false;
        }
        var currentSaveValid: Bool = tool.Save.canUseCurrent();
        if (currentSaveValid) {
            var gameExists: Bool = tool.Save.gameExists();
            if (gameExists) {
                var gameExistAndIsCustom: Bool;
                gameExistAndIsCustom = gameExists && this.user != null && this.user.mainGameData != null && this.user.mainGameData.isCustom;
                var gameExistsOnTwitch: Bool;
                gameExistsOnTwitch = gameExists && this.user != null && this.user.mainGameData != null && this.user.mainGameData._twitchMode;
                if (gameExistsOnTwitch) {
                    var inlineL113: String = gameExistAndIsCustom ? GetText.inlineL113(Lang.t, "Continuer (mode personnalisé - streaming)", null) : GetText.inlineL113(Lang.t, "Continuer (mode normal - streaming)", null);
                    var fn: (Void -> Void);
                    fn = function() {
        if (!Main.ME.isStreamConfigured()) {
            this.showOptions(OptionsSection.S_Stream);
        } else {
            this.close(() -> Main.ME.launchGame(LaunchMode.LoadSave, false, 0.8));
        }
    };
                    var inlineL113_2: String = !Main.ME.isStreamConfigured() ? GetText.inlineL113(Lang.t, "Vous devez configurer un compte de streaming pour pouvoir jouer à ce mode.", null) : null;
                    this.addMenu(inlineL113, fn, inlineL113_2, null);
                } else {
                    if (!gameExistsOnTwitch) {
                        var close: (((Void -> Void)) -> Void);
                        close = this.close;
                        var inlineL113_3: String = gameExistAndIsCustom ? GetText.inlineL113(Lang.t, "Continuer (mode personnalisé)", null) : GetText.inlineL113(Lang.t, "Continuer (mode normal)", null);
                        this.addMenu(inlineL113_3, () -> close(() -> Main.ME.launchGame(LaunchMode.LoadSave, false, 0.8)), null, null);
                    }
                }
            }
            if (this.menuItems.length > 0) {
                this.menuItemsWrapper.addSpacing(Std.int(this.get_pixelScale() * 9.0));
            }
            var inlineL113_4: String = GetText.inlineL113(Lang.t, "Mode normal", null);
            var fn2: (Void -> Void) = () -> {
        if (gameExists) {
            this.confirmNewGame(false);
        } else {
            this.startNewGame(false);
        }
        return;
    };
            var inlineL113_5: String = gameExists ? GetText.inlineL113(Lang.t, "(La progression auprès du Collecteur et les Runes seront conservés)", null) : null;
            this.addMenu(inlineL113_4, fn2, inlineL113_5, null);
            var customIsEnabled: Bool = this.user != null && this.user.canPlayCustomGame();
            var bind: (Void -> Void) = this.customModeMenu.bind(false);
            var inlineL113_6: String = GetText.inlineL113(Lang.t, "Mode personnalisé", null);
            var inlineL113_7: String = customIsEnabled ? null : GetText.inlineL113(Lang.t, "À débloquer dans le mode normal", null);
            this.addMenu(inlineL113_6, bind, inlineL113_7, customIsEnabled);
            var inlineL113_8: String = this.isStreamEnable ? GetText.inlineL113(Lang.t, "Streaming : Activé", null) : GetText.inlineL113(Lang.t, "Streaming : Désactivé", null);
            this.addMenu(inlineL113_8, function() {
        if (!Main.ME.isStreamConfigured()) {
            this.showOptions(OptionsSection.S_Stream);
        } else {
            var arg0IsStreamEnable: Bool = this.isStreamEnable;
            this.isStreamEnable = !arg0IsStreamEnable;
            this.playMenu();
        }
    }, null, null);
            if (this.menuItems.length > 0) {
                this.menuItemsWrapper.addSpacing(Std.int(this.get_pixelScale() * 9.0));
            }
            var scoreEnabled: Bool = this.user != null && this.user.itemMeta.hasPermanentItem("ScoringKey");
            var help: String = !scoreEnabled ? GetText.inlineL113(Lang.t, "À débloquer dans le mode normal", null) : GetText.inlineL113(Lang.t, "Vous devez être connecté à Internet pour pouvoir jouer à ce mode.", null);
            this.addMenu(GetText.inlineL113(Lang.t, "Défi Quotidien", null), () -> this.close(() -> Main.ME.launchGame(LaunchMode.NewScoringGame, false, 0.8)), help, scoreEnabled);
        } else {
            this.addMenu(GetText.inlineL113(Lang.t, "Sauvegarde inaccessible", null), function(): Void {
        }, GetText.inlineL113(Lang.t, "Cette sauvegarde nécessite une version plus récente du jeu.", null), null);
        }
        if (this.menuItems.length > 0) {
            this.menuItemsWrapper.addSpacing(Std.int(this.get_pixelScale() * 9.0));
        }
        var inlineL113_9: String = GetText.inlineL113(Lang.t, "UPDATE_POPUP_SHOW", null);
        var popupFn2: (Void -> Void);
        var popupFn: (Void -> Void) = () -> new UpdatePopUp(null, null);
        if (popupFn == null) {
            popupFn2 = null;
        } else {
            popupFn2 = popupFn;
        }
        this.addMenu(inlineL113_9, popupFn2, null, null);
        this.fControlLabel.set_visible(true);
        this.fControlLabel.reflow();
        this.select(0);
        if (tool.Save.getSavedBuildDate() < "2023-10-01") {
            new UpdatePopUp(null, null);
        }
    }

    public function startNewGame(custom: Bool): Void {
        if (Main.ME.options.showModsUI) {
            this.showOptions(OptionsSection.S_Mods(custom));
            if (this.leaderboard != null) {
                this.leaderboard.set_visible(false);
            }
        } else {
            this.close(() -> Main.ME.launchGame(LaunchMode.NewGame(custom, this.isStreamEnable), false, 0.8));
        }
    }

    public function customModeMenu(isForMod: Bool): Void {
        this.mainFlow.set_visible(false);
        if (this.leaderboard != null) {
            this.leaderboard.set_visible(false);
        }
        new CustomGame(this, isForMod);
        this.blur();
    }

    public function showOptions(defaultSection: OptionsSection): Void {
        var o: Options = new Options(null, defaultSection, false);
        this.blur();
        this.clearMenu();
    }

    public function showDLCs(): Void {
        var o: UIDlc = new UIDlc(this);
        this.blur();
        this.clearMenu();
    }

    public function saveMenu(): Void {
        new SaveChoice(this);
        this.blur();
    }

    public function onLeavingSaveMenu(): Void {
        this.mainFlow.set_visible(true);
        if (this.leaderboard != null) {
            this.leaderboard.set_visible(true);
        }
        this.user = null;
        this.unblur();
        this.mainMenu();
    }

    public function onLeavingCustomGameMenu(launchGame: Bool): Void {
        this.unblur();
        if (launchGame) {
            if (tool.Save.gameExists()) {
                this.confirmNewGame(true);
            } else {
                this.startNewGame(true);
            }
        } else {
            this.playMenu();
            this.setMiscTexts();
        }
    }

    public function onLeavingOptionsMenu(): Void {
        this.unblur();
        this.mainMenu();
        this.setMiscTexts();
    }

    public function backFromStreamOptions(): Void {
        if (Main.ME.isStreamConfigured()) {
            this.isStreamEnable = true;
        }
        this.playMenu();
    }

    public function backFromModsOptions(isCustomGame: Bool): Void {
        if (this.leaderboard != null) {
            this.leaderboard.set_visible(true);
        }
        this.close(() -> Main.ME.launchGame(LaunchMode.NewGame(isCustomGame, this.isStreamEnable), false, 0.8));
    }

    public override function blur(sigma: Float = 6.0, gain: Float = 1.0): Void {
        super.blur(sigma, gain);
        this.mainFlow.set_visible(false);
        this.fControlLabel.set_visible(false);
        this.titleScreenBg.blur(sigma, gain);
        if (this.leaderboard != null && this.leaderboard.root != null) {
            this.leaderboard.root.set_visible(false);
        }
        if (this.news != null && this.news.root != null) {
            this.news.root.set_visible(false);
        }
    }

    public override function unblur(): Void {
        super.unblur();
        this.mainFlow.set_visible(true);
        this.fControlLabel.set_visible(true);
        this.titleScreenBg.unblur();
        if (this.leaderboard != null && this.leaderboard.root != null) {
            this.leaderboard.root.set_visible(true);
        }
        if (this.news != null && this.news.root != null) {
            this.news.root.set_visible(true);
        }
    }

    public function confirmNewGame(custom: Bool): Void {
        var bind: (Void -> Void) = this.startNewGame.bind(custom);
        new Confirmation(this, ((GetText.inlineL113(Lang.t, "Abandonner la partie en cours ?", null) : LocaleString).add(Lang.t.untranslated("\n\n")) : LocaleString).add(GetText.inlineL113(Lang.t, "(La progression auprès du Collecteur et les Runes seront conservés)", null)), bind, function(): Void {
        }, null, null, null);
    }

    public function addMenu(str: String, cb: (Void -> Void), help: String, isEnable: Null<Bool> = true, color: Int = 16777215): { var cb(default, never): (Void -> Void); var help: String; var inter: h2d.Interactive; var isEnable: Bool; var t: Text; } {
        var t: Text = Assets.makeMedievalText(str, null, this.menuItemsWrapper, null);
        t.set_text(str);
        t.set_textColor((cast(isEnable, Bool) ? color : 9541522));
        var inter: h2d.Interactive = new h2d.Interactive(t.get_textWidth(), t.get_textHeight(), t, null);
        var mi: { var cb(default, never): (Void -> Void); var help: String; var inter: h2d.Interactive; var isEnable: Bool; var t: Text; } = cast { t: t, inter: inter, cb: cb, isEnable: isEnable, help: help };
        this.menuItems.push(mi);
        inter.onClick = function(e: hxd.Event) {
        var controller: tool.Controller.ControllerAccess = this.controller;
        if (!controller.manualLock && !controller.parent.isLocked && (controller.parent.exclusiveId == null || controller.parent.exclusiveId == controller.id) && !(Sys.time() < controller.parent.suspendTimer) && this.menuItems.length != 0) {
            if (this.menuItems[this.curMenu].isEnable && !this.newsSelected) {
                var audioTmp1 = Audio.ME;
                var loaderTmp1 = hxd.Res.get_loader();
                audioTmp1.playUIEvent((cast loaderTmp1.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
                this.menuItems[this.curMenu].cb();
            } else {
                var audioTmp2 = Audio.ME;
                var loaderTmp2 = hxd.Res.get_loader();
                audioTmp2.playUIEvent((cast loaderTmp2.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
            }
        }
    };
        inter.onMove = (this_) -> {
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var indexOf: Int = this.menuItems.indexOf(mi, null);
            this.select(indexOf);
        }
        return;
    };
        return mi;
    }

    public function selectNews(result: Bool): Void {
        var old: Bool = this.newsSelected;
        this.newsSelected = result;
        if (old != this.newsSelected) {
            var audioTmp = Audio.ME;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playUIEvent((cast loaderTmp.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        if (this.newsSelected) {
            this.news.focusIn();
        } else {
            if (old) {
                this.news.focusOut();
                this.select(this.curMenu);
            }
        }
        this.selection.set_visible(!this.newsSelected);
    }

    public function select(id: Int, instant: Bool = true): Void {
        if (this.menuItems.length == 0) {
            return;
        }
        if (id == this.menuItems.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.menuItems.length - 1;
        }
        var prevId: Int = this.curMenu;
        this.curMenu = id;
        this.selectNews(false);
        if (this.menuItems[this.curMenu] == null) {
            this.select(0, instant);
            return;
        }
        if (prevId != this.curMenu) {
            var audioTmp = Audio.ME;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playUIEvent((cast loaderTmp.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.help.set_visible(this.menuItems[this.curMenu].help != null);
        if (this.help.visible) {
            this.help.set_text(this.menuItems[this.curMenu].help);
        }
        for (mi in this.menuItems) {
            mi.t.onResize();
            var textWidth: Int = mi.t.get_textWidth();
            var n: Int = Std.int(this.get_pixelScale() * 200.0);
            mi.inter.width = cast(n < textWidth ? textWidth : n, Int);
            mi.inter.height = mi.t.get_textHeight();
        }
        var menuItemsWrapper: h2d.Flow = this.menuItemsWrapper;
        var id2: String = "ts_spacingVert";
        var v02: Null<Float> = (cast Data.gui.byId.get(id2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + id2;
        }
        menuItemsWrapper.set_verticalSpacing(Std.int(cast(v02, Float) * this.get_pixelScale()));
        this.menuItemsWrapper.reflow();
        this.mainFlow.reflow();
        var curBtn: { var cb(default, never): (Void -> Void); var help: String; var inter: h2d.Interactive; var isEnable: Bool; var t: Text; } = this.menuItems[this.curMenu];
        if (curBtn != null) {
            var pt: h2d.col.Point = this.selection.parent.globalToLocal(curBtn.t.localToGlobal(null));
            var selection: HSprite = this.selection;
            var x: Float = pt.x - Std.int(this.get_pixelScale() * 5.0);
            selection.x = x;
            selection.y = pt.y;
        }
    }

    public function close(cb: (Void -> Void)): Void {
        this.done = true;
        var scale: Float = this.sizeFactorX;
        var d: Int = 2000;
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.sizeFactorX; }, function(_setV: Dynamic): Void { this.sizeFactorX = cast(_setV, Float); }, scale, scale * 1.1, TType.TEaseOut, (d : Float));
        _tween.update(function(): Void {
        var customStageWidth: Int;
        var bg: HSprite;
        var iPoint: h2d.col.IPoint;
        var customStageHeight: Int;
        var bg2: HSprite;
        var iPoint2: h2d.col.IPoint;
        var tw8: Float;
        var arg0Wrapper: h2d.Object = this.wrapper;
        var arg0Wrapper2: h2d.Object = this.wrapper;
        var arg0SizeFactorX: Float = this.sizeFactorX;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth = Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        var n: Int = customStageWidth + Std.int({ var pan_: Float = this.pan; this.get_pixelScale() * pan_; });
        if (this.titleScreenBg != null) {
            bg = this.titleScreenBg.bg;
        } else {
            bg = null;
        }
        if (!bg.destroyed && bg.lib != null && bg.groupName != null && bg.frameData != null) {
            var frameData2: FrameData = bg.frameData;
            bg.rawTile.setPosition(frameData2.x, frameData2.y);
            bg.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var checkedPivot = bg.pivot;
            if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
                @:bypassAccessor iPoint.x = -Std.int(bg.pivot.coordX + realX2);
                @:bypassAccessor iPoint.y = -Std.int(bg.pivot.coordY + realY2);
            } else {
                var checkedPivot2 = bg.pivot;
                if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
                    @:bypassAccessor iPoint.x = -Std.int(realWid2 * bg.pivot.centerFactorX + realX2);
                    @:bypassAccessor iPoint.y = -Std.int(realHei2 * bg.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bg.rawTile.width;
            var rawTileHeight: Float = bg.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var checkedPivot3 = bg.pivot;
            if (!checkedPivot3.isUndefined && !checkedPivot3.usingFactor) {
                @:bypassAccessor iPoint.x = -Std.int(bg.pivot.coordX);
                @:bypassAccessor iPoint.y = -Std.int(bg.pivot.coordY);
            } else {
                var checkedPivot4 = bg.pivot;
                if (!checkedPivot4.isUndefined && checkedPivot4.usingFactor) {
                    @:bypassAccessor iPoint.x = -Std.int(rawTileWidth * bg.pivot.centerFactorX);
                    @:bypassAccessor iPoint.y = -Std.int(rawTileHeight * bg.pivot.centerFactorY);
                }
            }
        }
        bg.rawTile.dx = iPoint.x;
        bg.rawTile.dy = iPoint.y;
        var value: Float = n / bg.rawTile.width;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            customStageHeight = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight = hxd.Window.getInstance().get_height();
        }
        var n2: Int = customStageHeight + Std.int({ var pan_: Float = this.pan; this.get_pixelScale() * pan_; });
        if (this.titleScreenBg != null) {
            bg2 = this.titleScreenBg.bg;
        } else {
            bg2 = null;
        }
        if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
            var frameData3: FrameData = bg2.frameData;
            bg2.rawTile.setPosition(frameData3.x, frameData3.y);
            bg2.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var checkedPivot5 = bg2.pivot;
            if (!checkedPivot5.isUndefined && !checkedPivot5.usingFactor) {
                @:bypassAccessor iPoint2.x = -Std.int(bg2.pivot.coordX + realX3);
                @:bypassAccessor iPoint2.y = -Std.int(bg2.pivot.coordY + realY3);
            } else {
                var checkedPivot6 = bg2.pivot;
                if (!checkedPivot6.isUndefined && checkedPivot6.usingFactor) {
                    @:bypassAccessor iPoint2.x = -Std.int(realWid3 * bg2.pivot.centerFactorX + realX3);
                    @:bypassAccessor iPoint2.y = -Std.int(realHei3 * bg2.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = bg2.rawTile.width;
            var rawTileHeight2: Float = bg2.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var checkedPivot7 = bg2.pivot;
            if (!checkedPivot7.isUndefined && !checkedPivot7.usingFactor) {
                @:bypassAccessor iPoint2.x = -Std.int(bg2.pivot.coordX);
                @:bypassAccessor iPoint2.y = -Std.int(bg2.pivot.coordY);
            } else {
                var checkedPivot8 = bg2.pivot;
                if (!checkedPivot8.isUndefined && checkedPivot8.usingFactor) {
                    @:bypassAccessor iPoint2.x = -Std.int(rawTileWidth2 * bg2.pivot.centerFactorX);
                    @:bypassAccessor iPoint2.y = -Std.int(rawTileHeight2 * bg2.pivot.centerFactorY);
                }
            }
        }
        bg2.rawTile.dx = iPoint2.x;
        bg2.rawTile.dy = iPoint2.y;
        var value2: Float = n2 / bg2.rawTile.height;
        arg0Wrapper2.posChanged = true;
        arg0Wrapper.posChanged = true;
        if (value2 < value) {
            tw8 = value;
        } else {
            tw8 = value2;
        }
        @:bypassAccessor arg0Wrapper.scaleY = @:bypassAccessor arg0Wrapper2.scaleX = arg0SizeFactorX * tw8;
    });
        var tw3: Tweenie = this.tw;
        var wrapperX: Float = this.wrapper.x;
        var value3: Float = this.get_pixelScale() * 45.0;

        _tween = tw3.create_(function(): Dynamic { return this.wrapper.x; }, function(_setV: Dynamic) {
        var arg0Wrapper: h2d.Object = this.wrapper;
        arg0Wrapper.posChanged = true;
        @:bypassAccessor arg0Wrapper.x = cast(_setV, Float);
    }, null, wrapperX - Std.int(value3), TType.TEaseOut, (d : Float));
        var tw4: Tweenie = this.tw;
        var wrapperY: Float = this.wrapper.y;
        var value4: Float = this.get_pixelScale() * 25.0;

        tw4.create_(function(): Dynamic { return this.wrapper.y; }, function(_setV: Dynamic) {
        var arg0Wrapper: h2d.Object = this.wrapper;
        arg0Wrapper.posChanged = true;
        @:bypassAccessor arg0Wrapper.y = cast(_setV, Float);
    }, null, wrapperY - Std.int(value4), TType.TEaseOut, (d : Float));
        d = 600;
        var bg3: HSprite;
        if (this.titleScreenBg != null) {
            bg3 = this.titleScreenBg.bg;
        } else {
            bg3 = null;
        }
        var iPoint3: h2d.col.IPoint;
        if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
            var frameData4: FrameData = bg3.frameData;
            bg3.rawTile.setPosition(frameData4.x, frameData4.y);
            bg3.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            iPoint3 = new h2d.col.IPoint();
            var checkedPivot9 = bg3.pivot;
            if (!checkedPivot9.isUndefined && !checkedPivot9.usingFactor) {
                @:bypassAccessor iPoint3.x = -Std.int(bg3.pivot.coordX + realX4);
                @:bypassAccessor iPoint3.y = -Std.int(bg3.pivot.coordY + realY4);
            } else {
                var checkedPivot10 = bg3.pivot;
                if (!checkedPivot10.isUndefined && checkedPivot10.usingFactor) {
                    @:bypassAccessor iPoint3.x = -Std.int(realWid4 * bg3.pivot.centerFactorX + realX4);
                    @:bypassAccessor iPoint3.y = -Std.int(realHei4 * bg3.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = bg3.rawTile.width;
            var rawTileHeight3: Float = bg3.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            var checkedPivot11 = bg3.pivot;
            if (!checkedPivot11.isUndefined && !checkedPivot11.usingFactor) {
                @:bypassAccessor iPoint3.x = -Std.int(bg3.pivot.coordX);
                @:bypassAccessor iPoint3.y = -Std.int(bg3.pivot.coordY);
            } else {
                var checkedPivot12 = bg3.pivot;
                if (!checkedPivot12.isUndefined && checkedPivot12.usingFactor) {
                    @:bypassAccessor iPoint3.x = -Std.int(rawTileWidth3 * bg3.pivot.centerFactorX);
                    @:bypassAccessor iPoint3.y = -Std.int(rawTileHeight3 * bg3.pivot.centerFactorY);
                }
            }
        }
        bg3.rawTile.dx = iPoint3.x;
        bg3.rawTile.dy = iPoint3.y;
        var mask: h2d.Bitmap = new h2d.Bitmap(bg3.rawTile.clone(), this.root);
        var wrapperScaleX: Float = this.wrapper.scaleX;
        mask.posChanged = true;
        @:bypassAccessor mask.scaleX = wrapperScaleX;
        mask.posChanged = true;
        @:bypassAccessor mask.scaleY = wrapperScaleX;
        mask.posChanged = true;
        @:bypassAccessor mask.x = this.wrapper.x;
        mask.posChanged = true;
        @:bypassAccessor mask.y = this.wrapper.y;
        mask.blendMode = h2d.BlendMode.Add;
        var tw5: Tweenie = this.tw;

        _tween = Tweenie.inlineL357(tw5, function(): Dynamic { return mask.alpha; }, function(_setV: Dynamic): Void { mask.alpha = cast(_setV, Float); }, 0.7, 0.0, (d : Float));
        d = 600;
        var tw6: Tweenie = this.tw;

        Tweenie.inlineL357(tw6, function(): Dynamic { return this.logo.alpha; }, function(_setV: Dynamic): Void { this.logo.alpha = cast(_setV, Float); }, null, 0.0, (d : Float));
        if (this.news != null) {
            var tw7: Tweenie = this.tw;

            _tween = Tweenie.inlineL357(tw7, function(): Dynamic {
        var arg0News: NewsPanel = this.news;
        if (arg0News.root == null) {
            return 0;
        }
        return arg0News.root.alpha;
    }, function(_setV: Dynamic) {
        var arg0News: NewsPanel = this.news;
        if (arg0News.root != null) {
            arg0News.root.alpha = cast(_setV, Float);
        }
    }, null, 0.0, (d : Float));
        }
        if (this.updateBtn != null) {
            var tw8: Tweenie = this.tw;

            _tween = Tweenie.inlineL357(tw8, function(): Dynamic { return this.updateBtn.alpha; }, function(_setV: Dynamic): Void { this.updateBtn.alpha = cast(_setV, Float); }, null, 0.0, (d : Float));
        }
        var tw9: Tweenie = this.tw;

        _tween = Tweenie.inlineL357(tw9, function(): Dynamic { return this.selection.alpha; }, function(_setV: Dynamic): Void { this.selection.alpha = cast(_setV, Float); }, null, 0.0, d * 0.5);
        for (e in this.menuItems) {
            var tw10: Tweenie;
            tw10 = this.tw;

            _tween = Tweenie.inlineL357(tw10, function(): Dynamic { return e.t.alpha; }, function(_setV: Dynamic): Void { e.t.alpha = cast(_setV, Float); }, null, 0.0, (d : Float));
        }
        if (this.leaderboard != null) {
            this.leaderboard.set_visible(false);
        }
        var tw11: Tweenie = this.tw;

        _tween = Tweenie.inlineL357(tw11, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 0.0, (d : Float));
        var tw12: Tweenie = this.tw;

        _tween = Tweenie.inlineL357(tw12, function(): Dynamic { return this.help.alpha; }, function(_setV: Dynamic): Void { this.help.alpha = cast(_setV, Float); }, null, 0.0, (d : Float));
        this.delayer.addS("end", cb, 0.3);
        this.controller.manualLock = true;
        Audio.ME.stopMusic(2.0);
        var audioTmp = Audio.ME;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playUIEvent(loaderTmp.loadCache("sfx/ui/menu_start.wav", hxd.res.Sound), null);
    }

    public override function onResize(): Void {
        super.onResize();
        var layoutKey = "ts_panValue";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        this.pan = cast(v02, Float);
        var bg: HSprite;
        bg = (this.titleScreenBg != null ? this.titleScreenBg.bg : null);
        if (bg == null) {
            return;
        }
        var front: HSprite;
        front = (this.titleScreenBg != null ? this.titleScreenBg.front : null);
        var bg2: HSprite;
        bg2 = (this.titleScreenBg != null ? this.titleScreenBg.bg : null);
        var iPoint: h2d.col.IPoint;
        if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
            var frameData2: FrameData = bg2.frameData;
            bg2.rawTile.setPosition(frameData2.x, frameData2.y);
            bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var checkedPivot = bg2.pivot;
            if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
                iPoint.x = -Std.int(bg2.pivot.coordX + realX2);
                iPoint.y = -Std.int(bg2.pivot.coordY + realY2);
            } else {
                var checkedPivot2 = bg2.pivot;
                if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bg2.rawTile.width;
            var rawTileHeight: Float = bg2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var checkedPivot3 = bg2.pivot;
            if (!checkedPivot3.isUndefined && !checkedPivot3.usingFactor) {
                iPoint.x = -Std.int(bg2.pivot.coordX);
                iPoint.y = -Std.int(bg2.pivot.coordY);
            } else {
                var checkedPivot4 = bg2.pivot;
                if (!checkedPivot4.isUndefined && checkedPivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                }
            }
        }
        bg2.rawTile.dx = iPoint.x;
        bg2.rawTile.dy = iPoint.y;
        front.y = bg2.rawTile.height;
        var wrapper2: h2d.Object = this.wrapper;
        var customStageWidth: Int;
        customStageWidth = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var n: Int = customStageWidth + Std.int({ var pan_: Float = this.pan; this.get_pixelScale() * pan_; });
        var bg3: HSprite;
        bg3 = (this.titleScreenBg != null ? this.titleScreenBg.bg : null);
        var iPoint2: h2d.col.IPoint;
        if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
            var frameData3: FrameData = bg3.frameData;
            bg3.rawTile.setPosition(frameData3.x, frameData3.y);
            bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var checkedPivot5 = bg3.pivot;
            if (!checkedPivot5.isUndefined && !checkedPivot5.usingFactor) {
                iPoint2.x = -Std.int(bg3.pivot.coordX + realX3);
                iPoint2.y = -Std.int(bg3.pivot.coordY + realY3);
            } else {
                var checkedPivot6 = bg3.pivot;
                if (!checkedPivot6.isUndefined && checkedPivot6.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = bg3.rawTile.width;
            var rawTileHeight2: Float = bg3.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var checkedPivot7 = bg3.pivot;
            if (!checkedPivot7.isUndefined && !checkedPivot7.usingFactor) {
                iPoint2.x = -Std.int(bg3.pivot.coordX);
                iPoint2.y = -Std.int(bg3.pivot.coordY);
            } else {
                var checkedPivot8 = bg3.pivot;
                if (!checkedPivot8.isUndefined && checkedPivot8.usingFactor) {
                    iPoint2.x = -Std.int(rawTileWidth2 * bg3.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                }
            }
        }
        bg3.rawTile.dx = iPoint2.x;
        bg3.rawTile.dy = iPoint2.y;
        var value: Float = n / bg3.rawTile.width;
        var customStageHeight: Int;
        customStageHeight = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var n2: Int = customStageHeight + Std.int({ var pan_: Float = this.pan; this.get_pixelScale() * pan_; });
        var bg4: HSprite;
        bg4 = (this.titleScreenBg != null ? this.titleScreenBg.bg : null);
        var iPoint3: h2d.col.IPoint;
        if (!bg4.destroyed && bg4.lib != null && bg4.groupName != null && bg4.frameData != null) {
            var frameData4: FrameData = bg4.frameData;
            bg4.rawTile.setPosition(frameData4.x, frameData4.y);
            bg4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            iPoint3 = new h2d.col.IPoint();
            var checkedPivot9 = bg4.pivot;
            if (!checkedPivot9.isUndefined && !checkedPivot9.usingFactor) {
                iPoint3.x = -Std.int(bg4.pivot.coordX + realX4);
                iPoint3.y = -Std.int(bg4.pivot.coordY + realY4);
            } else {
                var checkedPivot10 = bg4.pivot;
                if (!checkedPivot10.isUndefined && checkedPivot10.usingFactor) {
                    iPoint3.x = -Std.int(realWid4 * bg4.pivot.centerFactorX + realX4);
                    iPoint3.y = -Std.int(realHei4 * bg4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = bg4.rawTile.width;
            var rawTileHeight3: Float = bg4.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            var checkedPivot11 = bg4.pivot;
            if (!checkedPivot11.isUndefined && !checkedPivot11.usingFactor) {
                iPoint3.x = -Std.int(bg4.pivot.coordX);
                iPoint3.y = -Std.int(bg4.pivot.coordY);
            } else {
                var checkedPivot12 = bg4.pivot;
                if (!checkedPivot12.isUndefined && checkedPivot12.usingFactor) {
                    iPoint3.x = -Std.int(rawTileWidth3 * bg4.pivot.centerFactorX);
                    iPoint3.y = -Std.int(rawTileHeight3 * bg4.pivot.centerFactorY);
                }
            }
        }
        bg4.rawTile.dx = iPoint3.x;
        bg4.rawTile.dy = iPoint3.y;
        var value2: Float = n2 / bg4.rawTile.height;
        wrapper2.scaleX = (value2 < value ? value : value2) * this.sizeFactorX;
        var wrapper3: h2d.Object = this.wrapper;
        var customStageWidth2: Int;
        customStageWidth2 = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var n3: Int = customStageWidth2 + Std.int({ var pan_: Float = this.pan; this.get_pixelScale() * pan_; });
        var bg5: HSprite;
        bg5 = (this.titleScreenBg != null ? this.titleScreenBg.bg : null);
        var iPoint4: h2d.col.IPoint;
        if (!bg5.destroyed && bg5.lib != null && bg5.groupName != null && bg5.frameData != null) {
            var frameData5: FrameData = bg5.frameData;
            bg5.rawTile.setPosition(frameData5.x, frameData5.y);
            bg5.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            iPoint4 = new h2d.col.IPoint();
            var checkedPivot13 = bg5.pivot;
            if (!checkedPivot13.isUndefined && !checkedPivot13.usingFactor) {
                iPoint4.x = -Std.int(bg5.pivot.coordX + realX5);
                iPoint4.y = -Std.int(bg5.pivot.coordY + realY5);
            } else {
                var checkedPivot14 = bg5.pivot;
                if (!checkedPivot14.isUndefined && checkedPivot14.usingFactor) {
                    iPoint4.x = -Std.int(realWid5 * bg5.pivot.centerFactorX + realX5);
                    iPoint4.y = -Std.int(realHei5 * bg5.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = bg5.rawTile.width;
            var rawTileHeight4: Float = bg5.rawTile.height;
            iPoint4 = new h2d.col.IPoint();
            var checkedPivot15 = bg5.pivot;
            if (!checkedPivot15.isUndefined && !checkedPivot15.usingFactor) {
                iPoint4.x = -Std.int(bg5.pivot.coordX);
                iPoint4.y = -Std.int(bg5.pivot.coordY);
            } else {
                var checkedPivot16 = bg5.pivot;
                if (!checkedPivot16.isUndefined && checkedPivot16.usingFactor) {
                    iPoint4.x = -Std.int(rawTileWidth4 * bg5.pivot.centerFactorX);
                    iPoint4.y = -Std.int(rawTileHeight4 * bg5.pivot.centerFactorY);
                }
            }
        }
        bg5.rawTile.dx = iPoint4.x;
        bg5.rawTile.dy = iPoint4.y;
        var value3: Float = n3 / bg5.rawTile.width;
        var customStageHeight2: Int;
        customStageHeight2 = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var n4: Int = customStageHeight2 + Std.int({ var pan_: Float = this.pan; this.get_pixelScale() * pan_; });
        var bg6: HSprite;
        bg6 = (this.titleScreenBg != null ? this.titleScreenBg.bg : null);
        var iPoint5: h2d.col.IPoint;
        if (!bg6.destroyed && bg6.lib != null && bg6.groupName != null && bg6.frameData != null) {
            var frameData6: FrameData = bg6.frameData;
            bg6.rawTile.setPosition(frameData6.x, frameData6.y);
            bg6.rawTile.setSize(frameData6.wid, frameData6.hei);
            var realX6: Float = frameData6.realX;
            var realY6: Float = frameData6.realY;
            var realWid6: Float = frameData6.realWid;
            var realHei6: Float = frameData6.realHei;
            iPoint5 = new h2d.col.IPoint();
            var checkedPivot17 = bg6.pivot;
            if (!checkedPivot17.isUndefined && !checkedPivot17.usingFactor) {
                iPoint5.x = -Std.int(bg6.pivot.coordX + realX6);
                iPoint5.y = -Std.int(bg6.pivot.coordY + realY6);
            } else {
                var checkedPivot18 = bg6.pivot;
                if (!checkedPivot18.isUndefined && checkedPivot18.usingFactor) {
                    iPoint5.x = -Std.int(realWid6 * bg6.pivot.centerFactorX + realX6);
                    iPoint5.y = -Std.int(realHei6 * bg6.pivot.centerFactorY + realY6);
                }
            }
        } else {
            var rawTileWidth5: Float = bg6.rawTile.width;
            var rawTileHeight5: Float = bg6.rawTile.height;
            iPoint5 = new h2d.col.IPoint();
            var checkedPivot19 = bg6.pivot;
            if (!checkedPivot19.isUndefined && !checkedPivot19.usingFactor) {
                iPoint5.x = -Std.int(bg6.pivot.coordX);
                iPoint5.y = -Std.int(bg6.pivot.coordY);
            } else {
                var checkedPivot20 = bg6.pivot;
                if (!checkedPivot20.isUndefined && checkedPivot20.usingFactor) {
                    iPoint5.x = -Std.int(rawTileWidth5 * bg6.pivot.centerFactorX);
                    iPoint5.y = -Std.int(rawTileHeight5 * bg6.pivot.centerFactorY);
                }
            }
        }
        bg6.rawTile.dx = iPoint5.x;
        bg6.rawTile.dy = iPoint5.y;
        var value4: Float = n4 / bg6.rawTile.height;
        wrapper3.scaleY = (value4 < value3 ? value3 : value4) * this.sizeFactorY;
        var logo2: HSprite = this.logo;
        var scaleX: Float = this.get_pixelScale() * 0.5;
        logo2.scaleX = scaleX;
        logo2.scaleY = scaleX;
        if (this.updateBtn != null) {
            var updateBtn: HSprite = this.updateBtn;
            var scaleX2: Float = this.get_pixelScale() * 0.35;
            updateBtn.scaleX = scaleX2;
            updateBtn.scaleY = scaleX2;
        }
        var selection: HSprite = this.selection;
        var pixelScale: Float = this.get_pixelScale();
        selection.scaleX = pixelScale;
        selection.scaleY = pixelScale;
        var mainFlow2: h2d.Flow = this.mainFlow;
        var v03: Null<Float>;
        {
            var layoutKey2 = "ts_offsetMenuX";
            v03 = (cast Data.gui.byId.get(layoutKey2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey2;
            }
        }
        var customStageWidth3: Int;
        customStageWidth3 = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        mainFlow2.x = cast(v03, Float) * 0.01 * customStageWidth3;
        var mainFlow3: h2d.Flow = this.mainFlow;
        var v04: Null<Float>;
        {
            var layoutKey3 = "ts_offsetMenuY";
            v04 = (cast Data.gui.byId.get(layoutKey3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey3;
            }
        }
        var customStageHeight3: Int;
        customStageHeight3 = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        mainFlow3.y = cast(v04, Float) * 0.01 * customStageHeight3;
        var paddingLeft: Int = Std.int(this.get_pixelScale() * -23.0);
        this.mainFlow.getProperties(this.logo).paddingLeft = paddingLeft;
        if (this.updateBtn != null) {
            var paddingBottom: Int = Std.int(this.get_pixelScale() * -15.0);
            this.mainFlow.getProperties(this.logo).paddingBottom = paddingBottom;
            var paddingLeft2: Int = Std.int(this.get_pixelScale() * -14.0);
            this.mainFlow.getProperties(this.updateBtn).paddingLeft = paddingLeft2;
            var layoutKey4 = "ts_paddingLogoMenu";
            var v05: Null<Float> = (cast Data.gui.byId.get(layoutKey4) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey4;
            }
            var paddingBottom2: Int = Std.int(this.get_pixelScale() * cast(v05, Float));
            this.mainFlow.getProperties(this.updateBtn).paddingBottom = paddingBottom2;
        } else {
            var layoutKey5 = "ts_paddingLogoMenu";
            var v06: Null<Float> = (cast Data.gui.byId.get(layoutKey5) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v06 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey5;
            }
            var paddingBottom3: Int = Std.int(this.get_pixelScale() * (30.0 + cast(v06, Float)));
            this.mainFlow.getProperties(this.logo).paddingBottom = paddingBottom3;
        }
        var paddingTop: Int = Std.int(this.get_pixelScale() * 10.0);
        this.mainFlow.getProperties(this.help).paddingTop = paddingTop;
        this.news.onResize();
        this.titleScreenBg.onResize();
        this.select(this.curMenu);
        var help: Text = this.help;
        var logo3: HSprite = this.logo;
        var iPoint6: h2d.col.IPoint;
        if (!logo3.destroyed && logo3.lib != null && logo3.groupName != null && logo3.frameData != null) {
            var frameData7: FrameData = logo3.frameData;
            logo3.rawTile.setPosition(frameData7.x, frameData7.y);
            logo3.rawTile.setSize(frameData7.wid, frameData7.hei);
            var realX7: Float = frameData7.realX;
            var realY7: Float = frameData7.realY;
            var realWid7: Float = frameData7.realWid;
            var realHei7: Float = frameData7.realHei;
            iPoint6 = new h2d.col.IPoint();
            var checkedPivot21 = logo3.pivot;
            if (!checkedPivot21.isUndefined && !checkedPivot21.usingFactor) {
                iPoint6.x = -Std.int(logo3.pivot.coordX + realX7);
                iPoint6.y = -Std.int(logo3.pivot.coordY + realY7);
            } else {
                var checkedPivot22 = logo3.pivot;
                if (!checkedPivot22.isUndefined && checkedPivot22.usingFactor) {
                    iPoint6.x = -Std.int(realWid7 * logo3.pivot.centerFactorX + realX7);
                    iPoint6.y = -Std.int(realHei7 * logo3.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = logo3.rawTile.width;
            var rawTileHeight6: Float = logo3.rawTile.height;
            iPoint6 = new h2d.col.IPoint();
            var checkedPivot23 = logo3.pivot;
            if (!checkedPivot23.isUndefined && !checkedPivot23.usingFactor) {
                iPoint6.x = -Std.int(logo3.pivot.coordX);
                iPoint6.y = -Std.int(logo3.pivot.coordY);
            } else {
                var checkedPivot24 = logo3.pivot;
                if (!checkedPivot24.isUndefined && checkedPivot24.usingFactor) {
                    iPoint6.x = -Std.int(rawTileWidth6 * logo3.pivot.centerFactorX);
                    iPoint6.y = -Std.int(rawTileHeight6 * logo3.pivot.centerFactorY);
                }
            }
        }
        logo3.rawTile.dx = iPoint6.x;
        logo3.rawTile.dy = iPoint6.y;
        var maxW: Float = logo3.rawTile.width * this.logo.scaleX - Std.int(this.get_pixelScale() * 20.0);
        help.maxWidthWanted = maxW;
        help.onResize();
        this.help.onResize();
        var padWarning3: Text = this.padWarning;
        var customStageWidth4: Int;
        customStageWidth4 = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x: Float = Std.int((customStageWidth4 / 2.0));
        padWarning3.x = x;
        this.padWarning.onResize();
        var padWarning4: Text = this.padWarning;
        var customStageHeight4: Int;
        customStageHeight4 = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var padWarning2: Text = this.padWarning;
        var y: Float = Std.int(customStageHeight4 - Std.int(padWarning2.get_textHeight() * padWarning2.scaleY) - Std.int(this.get_pixelScale() * 2.0));
        padWarning4.y = y;
        if (this.build != null) {
            var build2: Text = this.build;
            var x2: Float = Std.int(this.get_pixelScale() * 4.0);
            build2.x = x2;
            var build3: Text = this.build;
            var customStageHeight5: Int;
            customStageHeight5 = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var n5: Int = customStageHeight5 - this.build.get_textHeight();
            var n6: Int = Std.int(this.get_pixelScale() * 4.0);
            var posY: Float = n5 - n6;
            build3.y = posY;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        TitleScreen.ME = null;
        this.titleScreenBg.destroyed = true;
    }

    public override function update(): Void {
        super.update();
        var isPressedDir: Bool;
        if (!this.newsSelected) {
            if (this.curMenu < this.menuItems.length - 1) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var isDownDir: Bool = controller2.isDownDir(12);
                isPressedDir = isDownDir && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                isPressedDir = controller6.isPressedDir(12);
            }
        } else {
            isPressedDir = false;
        }
        if (isPressedDir) {
            this.select(this.curMenu + 1, false);
            var owner = this.cd;
            var cdFps = this.cd;
            owner._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps.baseFps, false, null);
            this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
        }
        var isPressedDir2: Bool;
        if (!this.newsSelected) {
            if (this.curMenu > 0) {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var isDownDir2: Bool = controller7.isDownDir(10);
                isPressedDir2 = isDownDir2 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                isPressedDir2 = controller8.isPressedDir(10);
            }
        } else {
            isPressedDir2 = false;
        }
        if (isPressedDir2) {
            this.select(this.curMenu - 1, false);
            var cdA = this.cd;
            var cdB = this.cd;
            cdA._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdB.baseFps, false, null);
            this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
        }
        var controller9: tool.Controller.ControllerAccess = this.controller;
        var isPressedDir3: Bool = controller9.isPressedDir(11);
        var isPressedDir4: Bool;
        if (!isPressedDir3) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            isPressedDir4 = controller3.isPressedDir(13);
        } else {
            isPressedDir4 = true;
        }
        if (isPressedDir4) {
            this.selectNews(!this.newsSelected);
        }
        var controller10: tool.Controller.ControllerAccess = this.controller;
        var isDownDir3: Bool = controller10.isDownDir(12);
        var flag: Bool;
        if (!isDownDir3) {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var isDownDir4: Bool = controller4.isDownDir(10);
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
        var isPressed: Bool = controller11.isPressed(16);
        if (isPressed && this.fControlLabel.visible) {
            var rtPaired21997Obj = Audio.ME;
            var rtPaired21997Loader = hxd.Res.get_loader();
            rtPaired21997Obj.playUIEvent((cast rtPaired21997Loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
            if (this.leaderboard != null) {
                this.leaderboard.set_visible(false);
                if (this.news != null) {
                    var news: NewsPanel;
                    news = this.news;
                    news.hidden = this.leaderboard.visible;
                    news.updateVisible();
                    if (NewsPanel.data != null) {
                    }
                }
            }
            this.curMenu = 0;
            this.mainMenu();
        } else {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var isPressed2: Bool = controller5.isPressed(14);
            if (isPressed2 && this.menuItems.length != 0) {
                if (this.menuItems[this.curMenu].isEnable && !this.newsSelected) {
                    var rtPaired24817Obj = Audio.ME;
                    var rtPaired24817Loader = hxd.Res.get_loader();
                    rtPaired24817Obj.playUIEvent((cast rtPaired24817Loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    this.menuItems[this.curMenu].cb();
                } else {
                    var rtPaired25041Obj = Audio.ME;
                    var rtPaired25041Loader = hxd.Res.get_loader();
                    rtPaired25041Obj.playUIEvent((cast rtPaired25041Loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
                }
            }
        }
        this.selection.set_visible(this.menuItems.length > 0 && !this.newsSelected);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        SpriteLib.TMOD = this.tmod;
        this.titleScreenBg.updateTitleScreen();
        if (!this.done) {
            var value: Float = this.ftime * 0.1;
            var layoutKey = "co_blinkCursorSpeed";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
            this.selection.alpha = 0.8 + value2;
        }
        if (!this.done) {
            var wrapper2: h2d.Object = this.wrapper;
            var value3: Float = Math.cos(this.ftime / 50.0);
            wrapper2.x = value3 * (this.pan * 0.5) - this.pan * 0.5;
            var wrapper3: h2d.Object = this.wrapper;
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var bg: HSprite = (this.titleScreenBg != null ? this.titleScreenBg.bg : null);
            var iPoint: h2d.col.IPoint;
            if (!bg.destroyed && bg.lib != null && bg.groupName != null && bg.frameData != null) {
                var frameData2: FrameData;
                frameData2 = bg.frameData;
                bg.rawTile.setPosition(frameData2.x, frameData2.y);
                bg.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float;
                realX2 = frameData2.realX;
                var realY2: Float;
                realY2 = frameData2.realY;
                var realWid2: Float;
                realWid2 = frameData2.realWid;
                var realHei2: Float;
                realHei2 = frameData2.realHei;
                iPoint = new h2d.col.IPoint();
                var checkedPivot = bg.pivot;
                if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
                    iPoint.x = -Std.int(bg.pivot.coordX + realX2);
                    iPoint.y = -Std.int(bg.pivot.coordY + realY2);
                } else {
                    var checkedPivot2 = bg.pivot;
                    if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
                        iPoint.x = -Std.int(realWid2 * bg.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei2 * bg.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = bg.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = bg.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var checkedPivot3 = bg.pivot;
                if (!checkedPivot3.isUndefined && !checkedPivot3.usingFactor) {
                    iPoint.x = -Std.int(bg.pivot.coordX);
                    iPoint.y = -Std.int(bg.pivot.coordY);
                } else {
                    var checkedPivot4 = bg.pivot;
                    if (!checkedPivot4.isUndefined && checkedPivot4.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * bg.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * bg.pivot.centerFactorY);
                    }
                }
            }
            bg.rawTile.dx = iPoint.x;
            bg.rawTile.dy = iPoint.y;
            var rawTileHeight2: Float = bg.rawTile.height;
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var n: Int = customStageWidth + Std.int({ var pan_: Float = this.pan; this.get_pixelScale() * pan_; });
            var bg2: HSprite = (this.titleScreenBg != null ? this.titleScreenBg.bg : null);
            var iPoint2: h2d.col.IPoint;
            if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                var frameData3: FrameData;
                frameData3 = bg2.frameData;
                bg2.rawTile.setPosition(frameData3.x, frameData3.y);
                bg2.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float;
                realX3 = frameData3.realX;
                var realY3: Float;
                realY3 = frameData3.realY;
                var realWid3: Float;
                realWid3 = frameData3.realWid;
                var realHei3: Float;
                realHei3 = frameData3.realHei;
                iPoint2 = new h2d.col.IPoint();
                var checkedPivot5 = bg2.pivot;
                if (!checkedPivot5.isUndefined && !checkedPivot5.usingFactor) {
                    iPoint2.x = -Std.int(bg2.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(bg2.pivot.coordY + realY3);
                } else {
                    var checkedPivot6 = bg2.pivot;
                    if (!checkedPivot6.isUndefined && checkedPivot6.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * bg2.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * bg2.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = bg2.rawTile.width;
                var rawTileHeight3: Float;
                rawTileHeight3 = bg2.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var checkedPivot7 = bg2.pivot;
                if (!checkedPivot7.isUndefined && !checkedPivot7.usingFactor) {
                    iPoint2.x = -Std.int(bg2.pivot.coordX);
                    iPoint2.y = -Std.int(bg2.pivot.coordY);
                } else {
                    var checkedPivot8 = bg2.pivot;
                    if (!checkedPivot8.isUndefined && checkedPivot8.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth2 * bg2.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight3 * bg2.pivot.centerFactorY);
                    }
                }
            }
            bg2.rawTile.dx = iPoint2.x;
            bg2.rawTile.dy = iPoint2.y;
            var value4: Float = n / bg2.rawTile.width;
            var customStageHeight2: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var n2: Int = customStageHeight2 + Std.int({ var pan_: Float = this.pan; this.get_pixelScale() * pan_; });
            var bg3: HSprite = (this.titleScreenBg != null ? this.titleScreenBg.bg : null);
            var iPoint3: h2d.col.IPoint;
            if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
                var frameData4: FrameData;
                frameData4 = bg3.frameData;
                bg3.rawTile.setPosition(frameData4.x, frameData4.y);
                bg3.rawTile.setSize(frameData4.wid, frameData4.hei);
                var realX4: Float;
                realX4 = frameData4.realX;
                var realY4: Float;
                realY4 = frameData4.realY;
                var realWid4: Float;
                realWid4 = frameData4.realWid;
                var realHei4: Float;
                realHei4 = frameData4.realHei;
                iPoint3 = new h2d.col.IPoint();
                var checkedPivot9 = bg3.pivot;
                if (!checkedPivot9.isUndefined && !checkedPivot9.usingFactor) {
                    iPoint3.x = -Std.int(bg3.pivot.coordX + realX4);
                    iPoint3.y = -Std.int(bg3.pivot.coordY + realY4);
                } else {
                    var checkedPivot10 = bg3.pivot;
                    if (!checkedPivot10.isUndefined && checkedPivot10.usingFactor) {
                        iPoint3.x = -Std.int(realWid4 * bg3.pivot.centerFactorX + realX4);
                        iPoint3.y = -Std.int(realHei4 * bg3.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                var rawTileWidth3: Float;
                rawTileWidth3 = bg3.rawTile.width;
                var rawTileHeight4: Float;
                rawTileHeight4 = bg3.rawTile.height;
                iPoint3 = new h2d.col.IPoint();
                var checkedPivot11 = bg3.pivot;
                if (!checkedPivot11.isUndefined && !checkedPivot11.usingFactor) {
                    iPoint3.x = -Std.int(bg3.pivot.coordX);
                    iPoint3.y = -Std.int(bg3.pivot.coordY);
                } else {
                    var checkedPivot12 = bg3.pivot;
                    if (!checkedPivot12.isUndefined && checkedPivot12.usingFactor) {
                        iPoint3.x = -Std.int(rawTileWidth3 * bg3.pivot.centerFactorX);
                        iPoint3.y = -Std.int(rawTileHeight4 * bg3.pivot.centerFactorY);
                    }
                }
            }
            bg3.rawTile.dx = iPoint3.x;
            bg3.rawTile.dy = iPoint3.y;
            var value5: Float = n2 / bg3.rawTile.height;
            var customStageHeight3: Float = customStageHeight;
            var value6: Float = (value5 < value4 ? value4 : value5);
            var value7: Float = customStageHeight3 - rawTileHeight2 * value6 + this.pan * 0.5;
            var value8: Float = Math.sin(this.ftime / 42.0);
            wrapper3.y = value7 + value8 * (this.pan * 0.5);
        }
        this.padWarning.set_visible(Boot.ME.controller.mainMode != tool.MainMode.MM_Gamepad);
        var value9: Float = 0.15 * Math.sin(this.ftime * 0.15);
        this.padWarning.alpha = 0.85 + value9;
    }
}

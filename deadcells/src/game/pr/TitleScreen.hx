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
    public var wrapper: h2d.Object<Dynamic>;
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
            true;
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
        this.wrapper = new h2d.Object<Dynamic>(this.root);
        var titleLib: SpriteLib = Assets.lib.get("atlas/titleScreen.atlas");
        this.resetTitleScreen();
        this.curMenu = 0;
        this.menuItems = ([] : Array<{ var cb(default, never): (Void -> Void); var help: String; var inter: h2d.Interactive; var isEnable: Bool; var t: Text; }>);
        this.mainFlow = new h2d.Flow(this.root);
        this.mainFlow.set_isVertical(true);
        this.mainFlow.set_horizontalAlign(h2d.FlowAlign.Left);
        var mainFlow2: h2d.Flow = this.mainFlow;
        var hSprite: HSprite = new HSprite(titleLib, "logo", 0, null);
        if (mainFlow2 != null) {
            mainFlow2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.logo = hSprite;
        this.logo.smooth = true;
        var mainFlow3: h2d.Flow = this.mainFlow;
        var hSprite2: HSprite = new HSprite(titleLib, "updateBanner", 0, null);
        if (mainFlow3 != null) {
            mainFlow3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.updateBtn = hSprite2;
        if (this.updateBtn != null) {
            this.updateBtn.smooth = true;
        }
        var var39: Null<Int> = 0;
        var var40: Null<Float> = cast 0;
        var var41: Null<Float> = cast 0;
        var mainFlow4: h2d.Flow = this.mainFlow;
        if (var41 == null) {
            var41 = 0.0;
        }
        if (var40 == null) {
            var40 = 0.0;
        }
        if (var39 == null) {
            var39 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "selectLeftRight", var39, null);
        if (mainFlow4 != null) {
            mainFlow4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var40, Float);
        pivot4.centerFactorY = cast(var41, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.selection = hSprite3;
        this.mainFlow.getProperties(this.selection).set_isAbsolute(true);
        this.menuItemsWrapper = new h2d.Flow(this.mainFlow);
        this.menuItemsWrapper.set_isVertical(true);
        this.menuItemsWrapper.set_horizontalAlign(h2d.FlowAlign.Left);
        this.setControlLabel();
        this.help = new Text(this.mainFlow, null, null, 1.0, null, null);
        this.build = new Text(this.root, null, null, 1.0, null, null);
        this.build.set_textColor(8028539);
        this.padWarning = new Text(this.root, true, null, 1.0, null, null);
        this.padWarning.set_textColor(16711680);
        this.padWarning.set_textAlign(h2d.Align.Center);
        this.oldUserWarningSeen = false;
        this.setMiscTexts();
        this.leaderboard = new LeaderboardPanel(this);
        this.root.addChildAt(this.leaderboard.root, 2);
        this.news = new NewsPanel(this);
        var cloudEnabled: Bool = Cloud.isEnabled();
        var wasEnabled: Null<Bool> = tool.File.getSteamCloudStatus();
        if (cast(wasEnabled, Bool) && !cloudEnabled) {
            var p: ModalPopUp = new ModalPopUp(true, null);
            p.text(GetText.inlineL113(Lang.t, "Sauvegarde inaccessible", null), null, true);
            p.text(GetText.inlineL113(Lang.t, "Votre sauvegarde synchronisée sur Steam Cloud n'est pas accessible actuellement (mode hors-ligne ou problème de connexion).", null), null);
            p.text(GetText.inlineL113(Lang.t, "Vous pouvez jouer sur une nouvelle sauvegarde ou relancer le jeu après avoir vérifié vos paramètres.", null), null);
        } else {
            if (wasEnabled == false && cloudEnabled && tool.File.canTransfer()) {
                new Confirmation(null, GetText.inlineL113(Lang.t, "Steam Cloud est maintenant activé, mais votre précédente sauvegarde a été effectuée en local.\nSouhaitez-vous continuer avec Steam Cloud ?", null), function(): Void {

        tool.File.saveSteamCloudStatus();
        new Confirmation(null, GetText.inlineL113(Lang.t, "Souhaitez-vous transférer vos sauvegardes locales sur Steam Cloud ?\nAttention, si vous aviez déjà des sauvegardes sur Steam Cloud, elles seront définitivement perdues !", null), () -> tool.File.transferLocalToCloud(), function(): Void {

    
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
        var var5: Bool = tool.DLC.installMaskCacheDirty;
        if (var5) {
            var var7: Int = 0;
            var var8: Int = 1;
            for (var15 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var15))) {
                    var7 = var7 | var8;
                }
                var8 = var8 << 1;
            }
            tool.DLC.installMask = var7;
            var5 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var36: Int = Type.enumIndex(tool.DLCId.Purple);
        switch (var36) {
            case 0:
                var5 = tool.DLC.installMask & 1 != 0;
            case 1:
                var5 = tool.DLC.installMask & 2 != 0;
            case 2:
                var5 = tool.DLC.installMask & 4 != 0;
            case 3:
                var5 = tool.DLC.installMask & 8 != 0;
            case 4:
                var5 = tool.DLC.installMask & 16 != 0;
        }
        if (!var5 && bgType == 1) {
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
        var var3: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
        var3[0] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        var3[1] = cast { acts: [20], label: Lang.t.get("Rafraîchir", null), cond: function(): Bool {
        if (this.leaderboard != null) {
            return this.leaderboard.visible;
        }
        return false;
    } };
        var3[2] = cast { acts: [21], label: Lang.t.get("Mon score", null), cond: function(): Bool {
        if (this.leaderboard != null) {
            return this.leaderboard.visible;
        }
        return false;
    } };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var3));
        this.fControlLabel.onAfterReflow = function() {
        var var24: Int;
        var var35: Int;
        var var55: Int;
        var var77: Int;
        if (this.leaderboard != null && this.leaderboard.visible) {
            var arg0FControlLabel: h2d.Flow = this.fControlLabel;
            var arg0Leaderboard: LeaderboardPanel = this.leaderboard;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var24 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var24 = hxd.Window.getInstance().get_width();
            }
            var var14: Float = Std.int(var24 - arg0Leaderboard.mainFlow.get_outerWidth() + Std.int(arg0Leaderboard.get_pixelScale() * 8.0));
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var35 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var35 = hxd.Window.getInstance().get_height();
            }
            var var40: Float = var35 * 0.95 - this.fControlLabel.get_outerHeight();
            var var46: Int = Std.int(var40 - Std.int(this.get_pixelScale() * 5.0));
            arg0FControlLabel.posChanged = true;
            arg0FControlLabel.x = var14;
            arg0FControlLabel.posChanged = true;
            arg0FControlLabel.y = var46;
        } else {
            var arg0FControlLabel2: h2d.Flow = this.fControlLabel;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var55 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var55 = hxd.Window.getInstance().get_width();
            }
            var var72: Float = Std.int(var55 * 0.95 - this.fControlLabel.get_outerWidth() - Std.int(this.get_pixelScale() * 5.0));
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var77 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var77 = hxd.Window.getInstance().get_height();
            }
            var var85: Float = var77 * 0.95 - this.fControlLabel.get_outerHeight();
            var var92: Int = Std.int(var85 - Std.int(this.get_pixelScale() * 5.0));
            arg0FControlLabel2.posChanged = true;
            arg0FControlLabel2.x = var72;
            arg0FControlLabel2.posChanged = true;
            arg0FControlLabel2.y = var92;
        }
    };
        this.fControlLabel.reflow();
    }

    public function setMiscTexts(): Void {
        var var36: String = GitVersion.BUILD_DATE + " - " + GitVersion.SHORT_HASH + " - ";
        if (tool.DLC.installMaskCacheDirty) {
            var var7: Int = 0;
            var var8: Int = 1;
            for (var15 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var15))) {
                    var7 = var7 | var8;
                }
                var8 = var8 << 1;
            }
            tool.DLC.installMask = var7;
            tool.DLC.installMaskCacheDirty = false;
        }
        this.build.set_text(Std.string('v${Main.GAME_VERSION} ($var36${tool.DLC.installMask} - Steam)'));
        var lg: { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; } = Lang.getCurrent();
        if (lg != null && lg.isMod) {
            var build2: Text = this.build;
            build2.set_text(build2.text + (" - " : LocaleString).add(GetText.inlineL113(Lang.t, "Traduction réalisée par un joueur || You can include your name in this text, it will be displayed on the Title Screen", null)));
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
        var var30: (Void -> Void) = this.showOptions.bind(null);
        this.addMenu(GetText.inlineL113(Lang.t, "Options", null), var30, null, null);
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
        if (!this.controller.manualLock && !this.controller.parent.isLocked && (this.controller.parent.exclusiveId == null || this.controller.parent.exclusiveId == this.controller.id) && !(Sys.time() < this.controller.parent.suspendTimer)) {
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
                var news2: NewsPanel;
                news2 = this.news;
                news2.hidden = this.leaderboard.visible;
                news2.updateVisible();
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
                    var var68: String;
                    if (gameExistAndIsCustom) {
                        var68 = GetText.inlineL113(Lang.t, "Continuer (mode personnalisé - streaming)", null);
                    } else {
                        var68 = GetText.inlineL113(Lang.t, "Continuer (mode normal - streaming)", null);
                    }
                    var var22: (Void -> Void);
                    var22 = function() {
        if (!Main.ME.isStreamConfigured()) {
            this.showOptions(OptionsSection.S_Stream);
        } else {
            this.close(() -> Main.ME.launchGame(LaunchMode.LoadSave, false, 0.8));
        }
    };
                    var var78: String;
                    if (!Main.ME.isStreamConfigured()) {
                        var78 = GetText.inlineL113(Lang.t, "Vous devez configurer un compte de streaming pour pouvoir jouer à ce mode.", null);
                    } else {
                        var78 = null;
                    }
                    this.addMenu(var68, var22, var78, null);
                } else {
                    if (!gameExistsOnTwitch) {
                        var close2: (((Void -> Void)) -> Void);
                        close2 = this.close;
                        var var83: String;
                        if (gameExistAndIsCustom) {
                            var83 = GetText.inlineL113(Lang.t, "Continuer (mode personnalisé)", null);
                        } else {
                            var83 = GetText.inlineL113(Lang.t, "Continuer (mode normal)", null);
                        }
                        this.addMenu(var83, () -> close2(() -> Main.ME.launchGame(LaunchMode.LoadSave, false, 0.8)), null, null);
                    }
                }
            }
            if (this.menuItems.length > 0) {
                this.menuItemsWrapper.addSpacing(Std.int(this.get_pixelScale() * 9.0));
            }
            var var99: String = GetText.inlineL113(Lang.t, "Mode normal", null);
            var var100: (Void -> Void) = () -> {
        if (gameExists) {
            this.confirmNewGame(false);
        } else {
            this.startNewGame(false);
        }
        return;
    };
            var var105: String;
            if (gameExists) {
                var105 = GetText.inlineL113(Lang.t, "(La progression auprès du Collecteur et les Runes seront conservés)", null);
            } else {
                var105 = null;
            }
            this.addMenu(var99, var100, var105, null);
            var customIsEnabled: Bool = this.user != null && this.user.canPlayCustomGame();
            var var112: (Void -> Void) = function(): Void {

        (this.customModeMenu)(false);
    
        };
            var var117: String = GetText.inlineL113(Lang.t, "Mode personnalisé", null);
            var var118: String;
            if (customIsEnabled) {
                var118 = null;
            } else {
                var118 = GetText.inlineL113(Lang.t, "À débloquer dans le mode normal", null);
            }
            this.addMenu(var117, var112, var118, customIsEnabled);
            var var131: String;
            if (this.isStreamEnable) {
                var131 = GetText.inlineL113(Lang.t, "Streaming : Activé", null);
            } else {
                var131 = GetText.inlineL113(Lang.t, "Streaming : Désactivé", null);
            }
            this.addMenu(var131, function() {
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
            var help: String = null;
            if (!scoreEnabled) {
                help = GetText.inlineL113(Lang.t, "À débloquer dans le mode normal", null);
            } else {
                help = GetText.inlineL113(Lang.t, "Vous devez être connecté à Internet pour pouvoir jouer à ce mode.", null);
            }
            this.addMenu(GetText.inlineL113(Lang.t, "Défi Quotidien", null), () -> this.close(() -> Main.ME.launchGame(LaunchMode.NewScoringGame, false, 0.8)), help, scoreEnabled);
        } else {
            this.addMenu(GetText.inlineL113(Lang.t, "Sauvegarde inaccessible", null), function(): Void {

    
        }, GetText.inlineL113(Lang.t, "Cette sauvegarde nécessite une version plus récente du jeu.", null), null);
        }
        if (this.menuItems.length > 0) {
            this.menuItemsWrapper.addSpacing(Std.int(this.get_pixelScale() * 9.0));
        }
        var var200: String = GetText.inlineL113(Lang.t, "UPDATE_POPUP_SHOW", null);
        var var201: (Void -> Void);
        if ((() -> new UpdatePopUp(null, null)) == null) {
            var201 = null;
        } else {
            var201 = () -> new UpdatePopUp(null, null);
        }
        this.addMenu(var200, var201, null, null);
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
        var var4: (Void -> Void) = this.startNewGame.bind(custom);
        new Confirmation(this, ((GetText.inlineL113(Lang.t, "Abandonner la partie en cours ?", null) : LocaleString).add(Lang.t.untranslated("\n\n")) : LocaleString).add(GetText.inlineL113(Lang.t, "(La progression auprès du Collecteur et les Runes seront conservés)", null)), var4, function(): Void {

    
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
        if (!this.controller.manualLock && !this.controller.parent.isLocked && (this.controller.parent.exclusiveId == null || this.controller.parent.exclusiveId == this.controller.id) && !(Sys.time() < this.controller.parent.suspendTimer) && this.menuItems.length != 0) {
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
            var indexOf2: Int = this.menuItems.indexOf(mi, null);
            this.select(indexOf2);
        }
        return;
    };
        return mi;
    }

    public function selectNews(result: Bool): Void {
        var old: Bool = this.newsSelected;
        this.newsSelected = result;
        if (old != this.newsSelected) {
            var audioTmp3 = Audio.ME;
            var loaderTmp3 = hxd.Res.get_loader();
            audioTmp3.playUIEvent((cast loaderTmp3.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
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
            var audioTmp4 = Audio.ME;
            var loaderTmp4 = hxd.Res.get_loader();
            audioTmp4.playUIEvent((cast loaderTmp4.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.help.set_visible(this.menuItems[this.curMenu].help != null);
        if (this.help.visible) {
            this.help.set_text(this.menuItems[this.curMenu].help);
        }
        for (mi in this.menuItems) {
            mi.t.onResize();
            var textWidth: Int;
            textWidth = mi.t.get_textWidth();
            var var84: Int;
            var84 = Std.int(this.get_pixelScale() * 200.0);
            var miInter: h2d.Interactive;
            miInter = mi.inter;
            var var30: Int;
            if (var84 < textWidth) {
                var30 = textWidth;
            } else {
                var30 = var84;
            }
            miInter.width = var30;
            mi.inter.height = mi.t.get_textHeight();
        }
        var menuItemsWrapper2: h2d.Flow = this.menuItemsWrapper;
        var v02: Null<Float> = (cast Data.gui.byId.get("ts_spacingVert") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "ts_spacingVert";
        }
        menuItemsWrapper2.set_verticalSpacing(Std.int(cast(v02, Float) * this.get_pixelScale()));
        this.menuItemsWrapper.reflow();
        this.mainFlow.reflow();
        var curBtn: { var cb(default, never): (Void -> Void); var help: String; var inter: h2d.Interactive; var isEnable: Bool; var t: Text; } = this.menuItems[this.curMenu];
        if (curBtn != null) {
            var pt: h2d.col.Point = this.selection.parent.globalToLocal(curBtn.t.localToGlobal(null));
            var selection2: HSprite = this.selection;
            var var114: Float = pt.x - Std.int(this.get_pixelScale() * 5.0);
            selection2.posChanged = true;
            selection2.x = var114;
            selection2.posChanged = true;
            selection2.y = pt.y;
        }
    }

    public function close(cb: (Void -> Void)): Void {
        this.done = true;
        var scale: Float = this.sizeFactorX;
        var d: Int = 2000;
        var tw2: Tweenie = this.tw;
        var var9: (Void -> Dynamic) = () -> this.sizeFactorX;
        var var10: (Void -> Float);
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = (_setV) -> this.sizeFactorX = cast(_setV, Float);
        var var12: ((Float) -> Void);
        var12 = var11;
        var _tween: Tween = tw2.create_(var10, var12, scale, scale * 1.1, TType.TEaseOut, (d : Float));
        _tween.update(function() {
        var var41: Int;
        var var14: HSprite;
        var var26: h2d.col.IPoint;
        var var121: Int;
        var var17: HSprite;
        var var148: h2d.col.IPoint;
        var tw8: Float;
        var arg0Wrapper: h2d.Object<Dynamic> = this.wrapper;
        var arg0Wrapper2: h2d.Object<Dynamic> = this.wrapper;
        var arg0SizeFactorX: Float = this.sizeFactorX;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var41 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var41 = hxd.Window.getInstance().get_width();
        }
        var var43: Int = var41 + Std.int(this.get_pixelScale() * this.pan);
        if (this.titleScreenBg != null) {
            var14 = this.titleScreenBg.bg;
        } else {
            var14 = null;
        }
        if (!var14.destroyed && var14.lib != null && var14.groupName != null && var14.frameData != null) {
            var frameData2: FrameData = var14.frameData;
            var14.rawTile.setPosition(frameData2.x, frameData2.y);
            var14.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var26 = new h2d.col.IPoint();
            if (!var14.pivot.isUndefined && !var14.pivot.usingFactor) {
                var26.x = -Std.int(var14.pivot.coordX + realX2);
                var26.y = -Std.int(var14.pivot.coordY + realY2);
            } else {
                if (!var14.pivot.isUndefined && var14.pivot.usingFactor) {
                    var26.x = -Std.int(realWid2 * var14.pivot.centerFactorX + realX2);
                    var26.y = -Std.int(realHei2 * var14.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = var14.rawTile.width;
            var rawTileHeight: Float = var14.rawTile.height;
            var26 = new h2d.col.IPoint();
            if (!var14.pivot.isUndefined && !var14.pivot.usingFactor) {
                var26.x = -Std.int(var14.pivot.coordX);
                var26.y = -Std.int(var14.pivot.coordY);
            } else {
                if (!var14.pivot.isUndefined && var14.pivot.usingFactor) {
                    var26.x = -Std.int(rawTileWidth * var14.pivot.centerFactorX);
                    var26.y = -Std.int(rawTileHeight * var14.pivot.centerFactorY);
                }
            }
        }
        var14.rawTile.dx = var26.x;
        var14.rawTile.dy = var26.y;
        var var116: Float = var43 / var14.rawTile.width;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var121 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var121 = hxd.Window.getInstance().get_height();
        }
        var var127: Int = var121 + Std.int(this.get_pixelScale() * this.pan);
        if (this.titleScreenBg != null) {
            var17 = this.titleScreenBg.bg;
        } else {
            var17 = null;
        }
        if (!var17.destroyed && var17.lib != null && var17.groupName != null && var17.frameData != null) {
            var frameData3: FrameData = var17.frameData;
            var17.rawTile.setPosition(frameData3.x, frameData3.y);
            var17.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var148 = new h2d.col.IPoint();
            if (!var17.pivot.isUndefined && !var17.pivot.usingFactor) {
                var148.x = -Std.int(var17.pivot.coordX + realX3);
                var148.y = -Std.int(var17.pivot.coordY + realY3);
            } else {
                if (!var17.pivot.isUndefined && var17.pivot.usingFactor) {
                    var148.x = -Std.int(realWid3 * var17.pivot.centerFactorX + realX3);
                    var148.y = -Std.int(realHei3 * var17.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = var17.rawTile.width;
            var rawTileHeight2: Float = var17.rawTile.height;
            var148 = new h2d.col.IPoint();
            if (!var17.pivot.isUndefined && !var17.pivot.usingFactor) {
                var148.x = -Std.int(var17.pivot.coordX);
                var148.y = -Std.int(var17.pivot.coordY);
            } else {
                if (!var17.pivot.isUndefined && var17.pivot.usingFactor) {
                    var148.x = -Std.int(rawTileWidth2 * var17.pivot.centerFactorX);
                    var148.y = -Std.int(rawTileHeight2 * var17.pivot.centerFactorY);
                }
            }
        }
        var17.rawTile.dx = var148.x;
        var17.rawTile.dy = var148.y;
        var var216: Float = var127 / var17.rawTile.height;
        arg0Wrapper2.posChanged = true;
        arg0Wrapper.posChanged = true;
        if (var216 < var116) {
            tw8 = var116;
        } else {
            tw8 = var216;
        }
        arg0Wrapper.scaleY = arg0Wrapper2.scaleX = arg0SizeFactorX * tw8;
    });
        var tw3: Tweenie = this.tw;
        var wrapperX: Float = this.wrapper.x;
        var var71: Float = this.get_pixelScale() * 45.0;
        var var72: (Void -> Dynamic) = () -> this.wrapper.x;
        var var73: (Void -> Float);
        if (var72 == null) {
            var73 = null;
        } else {
            var73 = () -> cast(var72(), Float);
        }
        var var74: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Wrapper: h2d.Object<Dynamic> = this.wrapper;
        arg0Wrapper.posChanged = true;
        arg0Wrapper.x = cast(_setV, Float);
    };
        var var75: ((Float) -> Void);
        var75 = var74;
        _tween = tw3.create_(var73, var75, null, wrapperX - Std.int(var71), TType.TEaseOut, (d : Float));
        var tw4: Tweenie = this.tw;
        var wrapperY: Float = this.wrapper.y;
        var var88: Float = this.get_pixelScale() * 25.0;
        var var89: (Void -> Dynamic) = () -> this.wrapper.y;
        var var90: (Void -> Float);
        if (var89 == null) {
            var90 = null;
        } else {
            var90 = () -> cast(var89(), Float);
        }
        var var91: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Wrapper: h2d.Object<Dynamic> = this.wrapper;
        arg0Wrapper.posChanged = true;
        arg0Wrapper.y = cast(_setV, Float);
    };
        var var92: ((Float) -> Void);
        var92 = var91;
        _tween = tw4.create_(var90, var92, null, wrapperY - Std.int(var88), TType.TEaseOut, (d : Float));
        d = 600;
        var var25: HSprite;
        if (this.titleScreenBg != null) {
            var25 = this.titleScreenBg.bg;
        } else {
            var25 = null;
        }
        var var34: h2d.col.IPoint;
        if (!var25.destroyed && var25.lib != null && var25.groupName != null && var25.frameData != null) {
            var frameData4: FrameData = var25.frameData;
            var25.rawTile.setPosition(frameData4.x, frameData4.y);
            var25.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var34 = new h2d.col.IPoint();
            if (!var25.pivot.isUndefined && !var25.pivot.usingFactor) {
                var34.x = -Std.int(var25.pivot.coordX + realX4);
                var34.y = -Std.int(var25.pivot.coordY + realY4);
            } else {
                if (!var25.pivot.isUndefined && var25.pivot.usingFactor) {
                    var34.x = -Std.int(realWid4 * var25.pivot.centerFactorX + realX4);
                    var34.y = -Std.int(realHei4 * var25.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = var25.rawTile.width;
            var rawTileHeight3: Float = var25.rawTile.height;
            var34 = new h2d.col.IPoint();
            if (!var25.pivot.isUndefined && !var25.pivot.usingFactor) {
                var34.x = -Std.int(var25.pivot.coordX);
                var34.y = -Std.int(var25.pivot.coordY);
            } else {
                if (!var25.pivot.isUndefined && var25.pivot.usingFactor) {
                    var34.x = -Std.int(rawTileWidth3 * var25.pivot.centerFactorX);
                    var34.y = -Std.int(rawTileHeight3 * var25.pivot.centerFactorY);
                }
            }
        }
        var25.rawTile.dx = var34.x;
        var25.rawTile.dy = var34.y;
        var mask: h2d.Bitmap = new h2d.Bitmap(var25.rawTile.clone(), this.root);
        var wrapperScaleX: Float = this.wrapper.scaleX;
        mask.posChanged = true;
        mask.scaleX = wrapperScaleX;
        mask.posChanged = true;
        mask.scaleY = wrapperScaleX;
        mask.posChanged = true;
        mask.x = this.wrapper.x;
        mask.posChanged = true;
        mask.y = this.wrapper.y;
        mask.blendMode = h2d.BlendMode.Add;
        var tw5: Tweenie = this.tw;
        var var186: (Void -> Dynamic) = () -> mask.alpha;
        var var187: (Void -> Float);
        if (var186 == null) {
            var187 = null;
        } else {
            var187 = () -> cast(var186(), Float);
        }
        var var188: ((Dynamic) -> Void) = (_setV) -> mask.alpha = cast(_setV, Float);
        var var189: ((Float) -> Void);
        var189 = var188;
        _tween = Tweenie.inlineL357(tw5, var187, var189, 0.7, 0.0, (d : Float));
        d = 600;
        var tw6: Tweenie = this.tw;
        var var198: (Void -> Dynamic) = () -> this.logo.alpha;
        var var199: (Void -> Float);
        if (var198 == null) {
            var199 = null;
        } else {
            var199 = () -> cast(var198(), Float);
        }
        var var200: ((Dynamic) -> Void) = (_setV) -> this.logo.alpha = cast(_setV, Float);
        var var201: ((Float) -> Void);
        var201 = var200;
        _tween = Tweenie.inlineL357(tw6, var199, var201, null, 0.0, (d : Float));
        if (this.news != null) {
            var tw7: Tweenie = this.tw;
            var var209: (Void -> Dynamic) = function(): Dynamic {
        var arg0News: NewsPanel = this.news;
        if (arg0News.root == null) {
            return 0;
        }
        return arg0News.root.alpha;
    };
            var var210: (Void -> Float);
            if (var209 == null) {
                var210 = null;
            } else {
                var210 = () -> cast(var209(), Float);
            }
            var var211: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0News: NewsPanel = this.news;
        if (arg0News.root != null) {
            arg0News.root.alpha = cast(_setV, Float);
        }
    };
            var var212: ((Float) -> Void);
            var212 = var211;
            _tween = Tweenie.inlineL357(tw7, var210, var212, null, 0.0, (d : Float));
        }
        if (this.updateBtn != null) {
            var tw8: Tweenie = this.tw;
            var var220: (Void -> Dynamic) = () -> this.updateBtn.alpha;
            var var221: (Void -> Float);
            if (var220 == null) {
                var221 = null;
            } else {
                var221 = () -> cast(var220(), Float);
            }
            var var222: ((Dynamic) -> Void) = (_setV) -> this.updateBtn.alpha = cast(_setV, Float);
            var var223: ((Float) -> Void);
            var223 = var222;
            _tween = Tweenie.inlineL357(tw8, var221, var223, null, 0.0, (d : Float));
        }
        var tw9: Tweenie = this.tw;
        var var231: (Void -> Dynamic) = () -> this.selection.alpha;
        var var232: (Void -> Float);
        if (var231 == null) {
            var232 = null;
        } else {
            var232 = () -> cast(var231(), Float);
        }
        var var233: ((Dynamic) -> Void) = (_setV) -> this.selection.alpha = cast(_setV, Float);
        var var234: ((Float) -> Void);
        var234 = var233;
        _tween = Tweenie.inlineL357(tw9, var232, var234, null, 0.0, d * 0.5);
        for (e in this.menuItems) {
            var tw10: Tweenie;
            tw10 = this.tw;
            var var246: (Void -> Dynamic);
            var246 = () -> e.t.alpha;
            var var247: (Void -> Float);
            if (var246 == null) {
                var247 = null;
            } else {
                var247 = () -> cast(var246(), Float);
            }
            var var248: ((Dynamic) -> Void);
            var248 = (_setV) -> e.t.alpha = cast(_setV, Float);
            var var249: ((Float) -> Void);
            var249 = var248;
            _tween = Tweenie.inlineL357(tw10, var247, var249, null, 0.0, (d : Float));
        }
        if (this.leaderboard != null) {
            this.leaderboard.set_visible(false);
        }
        var tw11: Tweenie = this.tw;
        var var260: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        var var261: (Void -> Float);
        if (var260 == null) {
            var261 = null;
        } else {
            var261 = () -> cast(var260(), Float);
        }
        var var262: ((Dynamic) -> Void) = (_setV) -> this.fControlLabel.alpha = cast(_setV, Float);
        var var263: ((Float) -> Void);
        var263 = var262;
        _tween = Tweenie.inlineL357(tw11, var261, var263, null, 0.0, (d : Float));
        var tw12: Tweenie = this.tw;
        var var271: (Void -> Dynamic) = () -> this.help.alpha;
        var var272: (Void -> Float);
        if (var271 == null) {
            var272 = null;
        } else {
            var272 = () -> cast(var271(), Float);
        }
        var var273: ((Dynamic) -> Void) = (_setV) -> this.help.alpha = cast(_setV, Float);
        var var274: ((Float) -> Void);
        var274 = var273;
        _tween = Tweenie.inlineL357(tw12, var272, var274, null, 0.0, (d : Float));
        this.delayer.addS("end", cb, 0.3);
        this.controller.manualLock = true;
        Audio.ME.stopMusic(2.0);
        var audioTmp5 = Audio.ME;
        var loaderTmp5 = hxd.Res.get_loader();
        audioTmp5.playUIEvent((cast loaderTmp5.loadCache("sfx/ui/menu_start.wav", hxd.res.Sound) : hxd.res.Sound), null);
    }

    public override function onResize(): Void {
        super.onResize();
        var v02: Null<Float> = (cast Data.gui.byId.get("ts_panValue") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "ts_panValue";
        }
        this.pan = cast(v02, Float);
        var var13: HSprite;
        if (this.titleScreenBg != null) {
            var13 = this.titleScreenBg.bg;
        } else {
            var13 = null;
        }
        if (var13 == null) {
            return;
        }
        var var57: HSprite;
        if (this.titleScreenBg != null) {
            var57 = this.titleScreenBg.front;
        } else {
            var57 = null;
        }
        var var15: HSprite;
        if (this.titleScreenBg != null) {
            var15 = this.titleScreenBg.bg;
        } else {
            var15 = null;
        }
        var var25: h2d.col.IPoint;
        if (!var15.destroyed && var15.lib != null && var15.groupName != null && var15.frameData != null) {
            var frameData2: FrameData = var15.frameData;
            var15.rawTile.setPosition(frameData2.x, frameData2.y);
            var15.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var25 = new h2d.col.IPoint();
            if (!var15.pivot.isUndefined && !var15.pivot.usingFactor) {
                var25.x = -Std.int(var15.pivot.coordX + realX2);
                var25.y = -Std.int(var15.pivot.coordY + realY2);
            } else {
                if (!var15.pivot.isUndefined && var15.pivot.usingFactor) {
                    var25.x = -Std.int(realWid2 * var15.pivot.centerFactorX + realX2);
                    var25.y = -Std.int(realHei2 * var15.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = var15.rawTile.width;
            var rawTileHeight: Float = var15.rawTile.height;
            var25 = new h2d.col.IPoint();
            if (!var15.pivot.isUndefined && !var15.pivot.usingFactor) {
                var25.x = -Std.int(var15.pivot.coordX);
                var25.y = -Std.int(var15.pivot.coordY);
            } else {
                if (!var15.pivot.isUndefined && var15.pivot.usingFactor) {
                    var25.x = -Std.int(rawTileWidth * var15.pivot.centerFactorX);
                    var25.y = -Std.int(rawTileHeight * var15.pivot.centerFactorY);
                }
            }
        }
        var15.rawTile.dx = var25.x;
        var15.rawTile.dy = var25.y;
        var57.posChanged = true;
        var57.y = var15.rawTile.height;
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        var var135: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var135 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var135 = hxd.Window.getInstance().get_width();
        }
        var var139: Int = var135 + Std.int(this.get_pixelScale() * this.pan);
        var var142: HSprite;
        if (this.titleScreenBg != null) {
            var142 = this.titleScreenBg.bg;
        } else {
            var142 = null;
        }
        var var161: h2d.col.IPoint;
        if (!var142.destroyed && var142.lib != null && var142.groupName != null && var142.frameData != null) {
            var frameData3: FrameData = var142.frameData;
            var142.rawTile.setPosition(frameData3.x, frameData3.y);
            var142.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var161 = new h2d.col.IPoint();
            if (!var142.pivot.isUndefined && !var142.pivot.usingFactor) {
                var161.x = -Std.int(var142.pivot.coordX + realX3);
                var161.y = -Std.int(var142.pivot.coordY + realY3);
            } else {
                if (!var142.pivot.isUndefined && var142.pivot.usingFactor) {
                    var161.x = -Std.int(realWid3 * var142.pivot.centerFactorX + realX3);
                    var161.y = -Std.int(realHei3 * var142.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = var142.rawTile.width;
            var rawTileHeight2: Float = var142.rawTile.height;
            var161 = new h2d.col.IPoint();
            if (!var142.pivot.isUndefined && !var142.pivot.usingFactor) {
                var161.x = -Std.int(var142.pivot.coordX);
                var161.y = -Std.int(var142.pivot.coordY);
            } else {
                if (!var142.pivot.isUndefined && var142.pivot.usingFactor) {
                    var161.x = -Std.int(rawTileWidth2 * var142.pivot.centerFactorX);
                    var161.y = -Std.int(rawTileHeight2 * var142.pivot.centerFactorY);
                }
            }
        }
        var142.rawTile.dx = var161.x;
        var142.rawTile.dy = var161.y;
        var var230: Float = var139 / var142.rawTile.width;
        var var235: Int;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var235 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var235 = hxd.Window.getInstance().get_height();
        }
        var var241: Int = var235 + Std.int(this.get_pixelScale() * this.pan);
        var var244: HSprite;
        if (this.titleScreenBg != null) {
            var244 = this.titleScreenBg.bg;
        } else {
            var244 = null;
        }
        var var263: h2d.col.IPoint;
        if (!var244.destroyed && var244.lib != null && var244.groupName != null && var244.frameData != null) {
            var frameData4: FrameData = var244.frameData;
            var244.rawTile.setPosition(frameData4.x, frameData4.y);
            var244.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var263 = new h2d.col.IPoint();
            if (!var244.pivot.isUndefined && !var244.pivot.usingFactor) {
                var263.x = -Std.int(var244.pivot.coordX + realX4);
                var263.y = -Std.int(var244.pivot.coordY + realY4);
            } else {
                if (!var244.pivot.isUndefined && var244.pivot.usingFactor) {
                    var263.x = -Std.int(realWid4 * var244.pivot.centerFactorX + realX4);
                    var263.y = -Std.int(realHei4 * var244.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = var244.rawTile.width;
            var rawTileHeight3: Float = var244.rawTile.height;
            var263 = new h2d.col.IPoint();
            if (!var244.pivot.isUndefined && !var244.pivot.usingFactor) {
                var263.x = -Std.int(var244.pivot.coordX);
                var263.y = -Std.int(var244.pivot.coordY);
            } else {
                if (!var244.pivot.isUndefined && var244.pivot.usingFactor) {
                    var263.x = -Std.int(rawTileWidth3 * var244.pivot.centerFactorX);
                    var263.y = -Std.int(rawTileHeight3 * var244.pivot.centerFactorY);
                }
            }
        }
        var244.rawTile.dx = var263.x;
        var244.rawTile.dy = var263.y;
        var var331: Float = var241 / var244.rawTile.height;
        wrapper2.posChanged = true;
        var var333: Float;
        if (var331 < var230) {
            var333 = var230;
        } else {
            var333 = var331;
        }
        wrapper2.scaleX = var333 * this.sizeFactorX;
        var wrapper3: h2d.Object<Dynamic> = this.wrapper;
        var var341: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var341 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var341 = hxd.Window.getInstance().get_width();
        }
        var var348: Int = var341 + Std.int(this.get_pixelScale() * this.pan);
        var var351: HSprite;
        if (this.titleScreenBg != null) {
            var351 = this.titleScreenBg.bg;
        } else {
            var351 = null;
        }
        var var371: h2d.col.IPoint;
        if (!var351.destroyed && var351.lib != null && var351.groupName != null && var351.frameData != null) {
            var frameData5: FrameData = var351.frameData;
            var351.rawTile.setPosition(frameData5.x, frameData5.y);
            var351.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            var371 = new h2d.col.IPoint();
            if (!var351.pivot.isUndefined && !var351.pivot.usingFactor) {
                var371.x = -Std.int(var351.pivot.coordX + realX5);
                var371.y = -Std.int(var351.pivot.coordY + realY5);
            } else {
                if (!var351.pivot.isUndefined && var351.pivot.usingFactor) {
                    var371.x = -Std.int(realWid5 * var351.pivot.centerFactorX + realX5);
                    var371.y = -Std.int(realHei5 * var351.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = var351.rawTile.width;
            var rawTileHeight4: Float = var351.rawTile.height;
            var371 = new h2d.col.IPoint();
            if (!var351.pivot.isUndefined && !var351.pivot.usingFactor) {
                var371.x = -Std.int(var351.pivot.coordX);
                var371.y = -Std.int(var351.pivot.coordY);
            } else {
                if (!var351.pivot.isUndefined && var351.pivot.usingFactor) {
                    var371.x = -Std.int(rawTileWidth4 * var351.pivot.centerFactorX);
                    var371.y = -Std.int(rawTileHeight4 * var351.pivot.centerFactorY);
                }
            }
        }
        var351.rawTile.dx = var371.x;
        var351.rawTile.dy = var371.y;
        var var442: Float = var348 / var351.rawTile.width;
        var var447: Int;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var447 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var447 = hxd.Window.getInstance().get_height();
        }
        var var454: Int = var447 + Std.int(this.get_pixelScale() * this.pan);
        var var457: HSprite;
        if (this.titleScreenBg != null) {
            var457 = this.titleScreenBg.bg;
        } else {
            var457 = null;
        }
        var var477: h2d.col.IPoint;
        if (!var457.destroyed && var457.lib != null && var457.groupName != null && var457.frameData != null) {
            var frameData6: FrameData = var457.frameData;
            var457.rawTile.setPosition(frameData6.x, frameData6.y);
            var457.rawTile.setSize(frameData6.wid, frameData6.hei);
            var realX6: Float = frameData6.realX;
            var realY6: Float = frameData6.realY;
            var realWid6: Float = frameData6.realWid;
            var realHei6: Float = frameData6.realHei;
            var477 = new h2d.col.IPoint();
            if (!var457.pivot.isUndefined && !var457.pivot.usingFactor) {
                var477.x = -Std.int(var457.pivot.coordX + realX6);
                var477.y = -Std.int(var457.pivot.coordY + realY6);
            } else {
                if (!var457.pivot.isUndefined && var457.pivot.usingFactor) {
                    var477.x = -Std.int(realWid6 * var457.pivot.centerFactorX + realX6);
                    var477.y = -Std.int(realHei6 * var457.pivot.centerFactorY + realY6);
                }
            }
        } else {
            var rawTileWidth5: Float = var457.rawTile.width;
            var rawTileHeight5: Float = var457.rawTile.height;
            var477 = new h2d.col.IPoint();
            if (!var457.pivot.isUndefined && !var457.pivot.usingFactor) {
                var477.x = -Std.int(var457.pivot.coordX);
                var477.y = -Std.int(var457.pivot.coordY);
            } else {
                if (!var457.pivot.isUndefined && var457.pivot.usingFactor) {
                    var477.x = -Std.int(rawTileWidth5 * var457.pivot.centerFactorX);
                    var477.y = -Std.int(rawTileHeight5 * var457.pivot.centerFactorY);
                }
            }
        }
        var457.rawTile.dx = var477.x;
        var457.rawTile.dy = var477.y;
        var var548: Float = var454 / var457.rawTile.height;
        wrapper3.posChanged = true;
        var var550: Float;
        if (var548 < var442) {
            var550 = var442;
        } else {
            var550 = var548;
        }
        wrapper3.scaleY = var550 * this.sizeFactorY;
        var logo2: HSprite = this.logo;
        var var557: Float = this.get_pixelScale() * 0.5;
        logo2.posChanged = true;
        logo2.scaleX = var557;
        logo2.posChanged = true;
        logo2.scaleY = var557;
        if (this.updateBtn != null) {
            var updateBtn2: HSprite = this.updateBtn;
            var var565: Float = this.get_pixelScale() * 0.35;
            updateBtn2.posChanged = true;
            updateBtn2.scaleX = var565;
            updateBtn2.posChanged = true;
            updateBtn2.scaleY = var565;
        }
        var selection2: HSprite = this.selection;
        var pixelScale: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale;
        var mainFlow2: h2d.Flow = this.mainFlow;
        var v03: Null<Float> = (cast Data.gui.byId.get("ts_offsetMenuX") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "ts_offsetMenuX";
        }
        var var584: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var584 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var584 = hxd.Window.getInstance().get_width();
        }
        mainFlow2.posChanged = true;
        mainFlow2.x = cast(v03, Float) * 0.01 * var584;
        var mainFlow3: h2d.Flow = this.mainFlow;
        var v04: Null<Float> = (cast Data.gui.byId.get("ts_offsetMenuY") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "ts_offsetMenuY";
        }
        var var606: Int;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var606 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var606 = hxd.Window.getInstance().get_height();
        }
        mainFlow3.posChanged = true;
        mainFlow3.y = cast(v04, Float) * 0.01 * var606;
        var var618: Int = Std.int(this.get_pixelScale() * -23.0);
        this.mainFlow.getProperties(this.logo).paddingLeft = var618;
        if (this.updateBtn != null) {
            var var626: Int = Std.int(this.get_pixelScale() * -15.0);
            this.mainFlow.getProperties(this.logo).paddingBottom = var626;
            var var634: Int = Std.int(this.get_pixelScale() * -14.0);
            this.mainFlow.getProperties(this.updateBtn).paddingLeft = var634;
            var v05: Null<Float> = (cast Data.gui.byId.get("ts_paddingLogoMenu") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_paddingLogoMenu";
            }
            var var651: Int = Std.int(this.get_pixelScale() * cast(v05, Float));
            this.mainFlow.getProperties(this.updateBtn).paddingBottom = var651;
        } else {
            var v06: Null<Float> = (cast Data.gui.byId.get("ts_paddingLogoMenu") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v06 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_paddingLogoMenu";
            }
            var var670: Int = Std.int(this.get_pixelScale() * (30.0 + cast(v06, Float)));
            this.mainFlow.getProperties(this.logo).paddingBottom = var670;
        }
        var var678: Int = Std.int(this.get_pixelScale() * 10.0);
        this.mainFlow.getProperties(this.help).paddingTop = var678;
        this.news.onResize();
        this.titleScreenBg.onResize();
        this.select(this.curMenu);
        var help2: Text = this.help;
        var logo3: HSprite = this.logo;
        var var704: h2d.col.IPoint;
        if (!logo3.destroyed && logo3.lib != null && logo3.groupName != null && logo3.frameData != null) {
            var frameData7: FrameData = logo3.frameData;
            logo3.rawTile.setPosition(frameData7.x, frameData7.y);
            logo3.rawTile.setSize(frameData7.wid, frameData7.hei);
            var realX7: Float = frameData7.realX;
            var realY7: Float = frameData7.realY;
            var realWid7: Float = frameData7.realWid;
            var realHei7: Float = frameData7.realHei;
            var704 = new h2d.col.IPoint();
            if (!logo3.pivot.isUndefined && !logo3.pivot.usingFactor) {
                var704.x = -Std.int(logo3.pivot.coordX + realX7);
                var704.y = -Std.int(logo3.pivot.coordY + realY7);
            } else {
                if (!logo3.pivot.isUndefined && logo3.pivot.usingFactor) {
                    var704.x = -Std.int(realWid7 * logo3.pivot.centerFactorX + realX7);
                    var704.y = -Std.int(realHei7 * logo3.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = logo3.rawTile.width;
            var rawTileHeight6: Float = logo3.rawTile.height;
            var704 = new h2d.col.IPoint();
            if (!logo3.pivot.isUndefined && !logo3.pivot.usingFactor) {
                var704.x = -Std.int(logo3.pivot.coordX);
                var704.y = -Std.int(logo3.pivot.coordY);
            } else {
                if (!logo3.pivot.isUndefined && logo3.pivot.usingFactor) {
                    var704.x = -Std.int(rawTileWidth6 * logo3.pivot.centerFactorX);
                    var704.y = -Std.int(rawTileHeight6 * logo3.pivot.centerFactorY);
                }
            }
        }
        logo3.rawTile.dx = var704.x;
        logo3.rawTile.dy = var704.y;
        help2.maxWidthWanted = logo3.rawTile.width * this.logo.scaleX - Std.int(this.get_pixelScale() * 20.0);
        help2.onResize();
        this.help.onResize();
        var padWarning3: Text = this.padWarning;
        var var790: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var790 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var790 = hxd.Window.getInstance().get_width();
        }
        var var794: Float = var790 / 2.0;
        var var795: Int = Std.int(var794);
        padWarning3.posChanged = true;
        padWarning3.x = var795;
        this.padWarning.onResize();
        var padWarning4: Text = this.padWarning;
        var var804: Int;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var804 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var804 = hxd.Window.getInstance().get_height();
        }
        var padWarning2: Text = this.padWarning;
        var var819: Int = Std.int(var804 - Std.int(padWarning2.get_textHeight() * padWarning2.scaleY) - Std.int(this.get_pixelScale() * 2.0));
        padWarning4.posChanged = true;
        padWarning4.y = var819;
        if (this.build != null) {
            var build2: Text = this.build;
            var var828: Int = Std.int(this.get_pixelScale() * 4.0);
            build2.posChanged = true;
            build2.x = var828;
            var build3: Text = this.build;
            var var836: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var836 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var836 = hxd.Window.getInstance().get_height();
            }
            var var840: Int = var836 - this.build.get_textHeight();
            var var845: Int = Std.int(this.get_pixelScale() * 4.0);
            build3.posChanged = true;
            build3.y = var840 - var845;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        TitleScreen.ME = null;
        this.titleScreenBg.destroyed = true;
    }

    public override function update(): Void {
        super.update();
        var var158: Bool;
        if (!this.newsSelected) {
            if (this.curMenu < this.menuItems.length - 1) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var var153: Bool;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    var parent2: tool.Controller;
                    parent2 = controller2.parent;
                    var var133: Bool;
                    if (!parent2.padIsDown(parent2.get_bindings().padA[12]) && !parent2.padIsDown(parent2.get_bindings().padB[12]) && !parent2.padIsDown(parent2.get_bindings().padC[12])) {
                        var var99: Int;
                        var99 = parent2.get_bindings().primary[12];
                        var var107: Bool;
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var99 >= 0) {
                            var107 = hxd.Key.isDown(var99);
                        } else {
                            var107 = false;
                        }
                        var var19: Bool;
                        if (!var107) {
                            var var111: Int;
                            var111 = parent2.get_bindings().secondary[12];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var111 >= 0) {
                                var19 = hxd.Key.isDown(var111);
                            } else {
                                var19 = false;
                            }
                        } else {
                            var19 = true;
                        }
                        if (!var19) {
                            var var123: Int;
                            var123 = parent2.get_bindings().third[12];
                            var var21: Bool;
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var123 >= 0) {
                                var21 = hxd.Key.isDown(var123);
                            } else {
                                var21 = false;
                            }
                            var133 = var21;
                        } else {
                            var133 = true;
                        }
                    } else {
                        var133 = true;
                    }
                    var153 = var133 || parent2.padIsDown(parent2.defaultInputsForDir(12)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(12)[1]);
                } else {
                    var153 = false;
                }
                var158 = var153 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                    var parent3: tool.Controller;
                    parent3 = controller6.parent;
                    var var238: Bool;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[12]) && !parent3.padIsPressed(parent3.get_bindings().padB[12]) && !parent3.padIsPressed(parent3.get_bindings().padC[12])) {
                        var var200: Int;
                        var200 = parent3.get_bindings().primary[12];
                        var var210: Bool;
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var200 >= 0) {
                            var210 = hxd.Key.isPressed(var200);
                        } else {
                            var210 = false;
                        }
                        var var224: Bool;
                        if (!var210) {
                            var var214: Int;
                            var214 = parent3.get_bindings().secondary[12];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var214 >= 0) {
                                var224 = hxd.Key.isPressed(var214);
                            } else {
                                var224 = false;
                            }
                        } else {
                            var224 = true;
                        }
                        if (!var224) {
                            var var228: Int;
                            var228 = parent3.get_bindings().third[12];
                            var var24: Bool;
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var228 >= 0) {
                                var24 = hxd.Key.isPressed(var228);
                            } else {
                                var24 = false;
                            }
                            var238 = var24;
                        } else {
                            var238 = true;
                        }
                    } else {
                        var238 = true;
                    }
                    var158 = var238 || parent3.padIsPressed(parent3.defaultInputsForDir(12)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(12)[1]);
                } else {
                    var158 = false;
                }
            }
        } else {
            var158 = false;
        }
        if (var158) {
            this.select(this.curMenu + 1, false);
            var cd2: Cooldown = this.cd;
            var var274: Float = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
            var var30: CdInst = cd2._getCdObject(54525952);
            if (var30 != null && var274 < var30.frames && false) {
            } else {
                if (var274 <= 0.0) {
                    if (var30 != null) {
                        cd2.cdList.remove(var30);
                        var30.frames = 0.0;
                        var30.cb = null;
                        cd2.fastCheck.remove(var30.k);
                    }
                } else {
                    cd2.fastCheck.set(54525952, true);
                    if (var30 != null) {
                        var30.frames = var274;
                    } else {
                        cd2.cdList.push(new CdInst(54525952, var274));
                    }
                }
                if (null != null) {
                    if (var274 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var var294: CdInst;
                        var294 = cd2._getCdObject(54525952);
                        if (var294 == null) {
                            throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                        }
                        var294.cb = null;
                    }
                }
            }
            var cd3: Cooldown = this.cd;
            var var319: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var var322: CdInst = cd3._getCdObject(218103808);
            if (var322 != null && var319 < var322.frames && false) {
            } else {
                if (var319 <= 0.0) {
                    if (var322 != null) {
                        cd3.cdList.remove(var322);
                        var322.frames = 0.0;
                        var322.cb = null;
                        cd3.fastCheck.remove(var322.k);
                    }
                } else {
                    cd3.fastCheck.set(218103808, true);
                    if (var322 != null) {
                        var322.frames = var319;
                    } else {
                        cd3.cdList.push(new CdInst(218103808, var319));
                    }
                }
                if (null != null) {
                    if (var319 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var var343: CdInst;
                        var343 = cd3._getCdObject(218103808);
                        if (var343 == null) {
                            throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                        }
                        var343.cb = null;
                    }
                }
            }
        }
        var var468: Bool;
        if (!this.newsSelected) {
            if (this.curMenu > 0) {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var var461: Bool;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    var parent4: tool.Controller;
                    parent4 = controller7.parent;
                    var var441: Bool;
                    if (!parent4.padIsDown(parent4.get_bindings().padA[10]) && !parent4.padIsDown(parent4.get_bindings().padB[10]) && !parent4.padIsDown(parent4.get_bindings().padC[10])) {
                        var var403: Int;
                        var403 = parent4.get_bindings().primary[10];
                        var var413: Bool;
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var403 >= 0) {
                            var413 = hxd.Key.isDown(var403);
                        } else {
                            var413 = false;
                        }
                        var var427: Bool;
                        if (!var413) {
                            var var417: Int;
                            var417 = parent4.get_bindings().secondary[10];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var417 >= 0) {
                                var427 = hxd.Key.isDown(var417);
                            } else {
                                var427 = false;
                            }
                        } else {
                            var427 = true;
                        }
                        if (!var427) {
                            var var431: Int;
                            var431 = parent4.get_bindings().third[10];
                            var var35: Bool;
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var431 >= 0) {
                                var35 = hxd.Key.isDown(var431);
                            } else {
                                var35 = false;
                            }
                            var441 = var35;
                        } else {
                            var441 = true;
                        }
                    } else {
                        var441 = true;
                    }
                    var461 = var441 || parent4.padIsDown(parent4.defaultInputsForDir(10)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(10)[1]);
                } else {
                    var461 = false;
                }
                var468 = var461 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    var parent5: tool.Controller;
                    parent5 = controller8.parent;
                    var var548: Bool;
                    if (!parent5.padIsPressed(parent5.get_bindings().padA[10]) && !parent5.padIsPressed(parent5.get_bindings().padB[10]) && !parent5.padIsPressed(parent5.get_bindings().padC[10])) {
                        var var510: Int;
                        var510 = parent5.get_bindings().primary[10];
                        var var520: Bool;
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var510 >= 0) {
                            var520 = hxd.Key.isPressed(var510);
                        } else {
                            var520 = false;
                        }
                        var var534: Bool;
                        if (!var520) {
                            var var524: Int;
                            var524 = parent5.get_bindings().secondary[10];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var524 >= 0) {
                                var534 = hxd.Key.isPressed(var524);
                            } else {
                                var534 = false;
                            }
                        } else {
                            var534 = true;
                        }
                        if (!var534) {
                            var var538: Int;
                            var538 = parent5.get_bindings().third[10];
                            var var36: Bool;
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var538 >= 0) {
                                var36 = hxd.Key.isPressed(var538);
                            } else {
                                var36 = false;
                            }
                            var548 = var36;
                        } else {
                            var548 = true;
                        }
                    } else {
                        var548 = true;
                    }
                    var468 = var548 || parent5.padIsPressed(parent5.defaultInputsForDir(10)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(10)[1]);
                } else {
                    var468 = false;
                }
            }
        } else {
            var468 = false;
        }
        if (var468) {
            this.select(this.curMenu - 1, false);
            var cd4: Cooldown = this.cd;
            var var589: Float = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
            var var592: CdInst = cd4._getCdObject(54525952);
            if (var592 != null && var589 < var592.frames && false) {
            } else {
                if (var589 <= 0.0) {
                    if (var592 != null) {
                        cd4.cdList.remove(var592);
                        var592.frames = 0.0;
                        var592.cb = null;
                        cd4.fastCheck.remove(var592.k);
                    }
                } else {
                    cd4.fastCheck.set(54525952, true);
                    if (var592 != null) {
                        var592.frames = var589;
                    } else {
                        cd4.cdList.push(new CdInst(54525952, var589));
                    }
                }
                if (null != null) {
                    if (var589 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var var613: CdInst;
                        var613 = cd4._getCdObject(54525952);
                        if (var613 == null) {
                            throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                        }
                        var613.cb = null;
                    }
                }
            }
            var cd5: Cooldown = this.cd;
            var var639: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var var642: CdInst = cd5._getCdObject(218103808);
            if (var642 != null && var639 < var642.frames && false) {
            } else {
                if (var639 <= 0.0) {
                    if (var642 != null) {
                        cd5.cdList.remove(var642);
                        var642.frames = 0.0;
                        var642.cb = null;
                        cd5.fastCheck.remove(var642.k);
                    }
                } else {
                    cd5.fastCheck.set(218103808, true);
                    if (var642 != null) {
                        var642.frames = var639;
                    } else {
                        cd5.cdList.push(new CdInst(218103808, var639));
                    }
                }
                if (null != null) {
                    if (var639 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var var663: CdInst;
                        var663 = cd5._getCdObject(218103808);
                        if (var663 == null) {
                            throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                        }
                        var663.cb = null;
                    }
                }
            }
        }
        var controller9: tool.Controller.ControllerAccess = this.controller;
        var var778: Bool;
        if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
            var parent6: tool.Controller = controller9.parent;
            var var758: Bool;
            if (!parent6.padIsPressed(parent6.get_bindings().padA[11]) && !parent6.padIsPressed(parent6.get_bindings().padB[11]) && !parent6.padIsPressed(parent6.get_bindings().padC[11])) {
                var var720: Int;
                var720 = parent6.get_bindings().primary[11];
                var var730: Bool;
                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var720 >= 0) {
                    var730 = hxd.Key.isPressed(var720);
                } else {
                    var730 = false;
                }
                var var744: Bool;
                if (!var730) {
                    var var734: Int;
                    var734 = parent6.get_bindings().secondary[11];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var734 >= 0) {
                        var744 = hxd.Key.isPressed(var734);
                    } else {
                        var744 = false;
                    }
                } else {
                    var744 = true;
                }
                if (!var744) {
                    var var748: Int;
                    var748 = parent6.get_bindings().third[11];
                    var var37: Bool;
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var748 >= 0) {
                        var37 = hxd.Key.isPressed(var748);
                    } else {
                        var37 = false;
                    }
                    var758 = var37;
                } else {
                    var758 = true;
                }
            } else {
                var758 = true;
            }
            var778 = var758 || parent6.padIsPressed(parent6.defaultInputsForDir(11)[0]) || parent6.padIsPressed(parent6.defaultInputsForDir(11)[1]);
        } else {
            var778 = false;
        }
        var var877: Bool;
        if (!var778) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                var parent7: tool.Controller;
                parent7 = controller3.parent;
                var var857: Bool;
                if (!parent7.padIsPressed(parent7.get_bindings().padA[13]) && !parent7.padIsPressed(parent7.get_bindings().padB[13]) && !parent7.padIsPressed(parent7.get_bindings().padC[13])) {
                    var var820: Int;
                    var820 = parent7.get_bindings().primary[13];
                    var var830: Bool;
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var820 >= 0) {
                        var830 = hxd.Key.isPressed(var820);
                    } else {
                        var830 = false;
                    }
                    var var843: Bool;
                    if (!var830) {
                        var var834: Int;
                        var834 = parent7.get_bindings().secondary[13];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var834 >= 0) {
                            var843 = hxd.Key.isPressed(var834);
                        } else {
                            var843 = false;
                        }
                    } else {
                        var843 = true;
                    }
                    if (!var843) {
                        var var847: Int;
                        var847 = parent7.get_bindings().third[13];
                        var var40: Bool;
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var847 >= 0) {
                            var40 = hxd.Key.isPressed(var847);
                        } else {
                            var40 = false;
                        }
                        var857 = var40;
                    } else {
                        var857 = true;
                    }
                } else {
                    var857 = true;
                }
                var877 = var857 || parent7.padIsPressed(parent7.defaultInputsForDir(13)[0]) || parent7.padIsPressed(parent7.defaultInputsForDir(13)[1]);
            } else {
                var877 = false;
            }
        } else {
            var877 = true;
        }
        if (var877) {
            this.selectNews(!this.newsSelected);
        }
        var controller10: tool.Controller.ControllerAccess = this.controller;
        var var981: Bool;
        if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
            var parent8: tool.Controller = controller10.parent;
            var var961: Bool;
            if (!parent8.padIsDown(parent8.get_bindings().padA[12]) && !parent8.padIsDown(parent8.get_bindings().padB[12]) && !parent8.padIsDown(parent8.get_bindings().padC[12])) {
                var var923: Int;
                var923 = parent8.get_bindings().primary[12];
                var var933: Bool;
                if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var923 >= 0) {
                    var933 = hxd.Key.isDown(var923);
                } else {
                    var933 = false;
                }
                var var947: Bool;
                if (!var933) {
                    var var937: Int;
                    var937 = parent8.get_bindings().secondary[12];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var937 >= 0) {
                        var947 = hxd.Key.isDown(var937);
                    } else {
                        var947 = false;
                    }
                } else {
                    var947 = true;
                }
                if (!var947) {
                    var var951: Int;
                    var951 = parent8.get_bindings().third[12];
                    var var41: Bool;
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var951 >= 0) {
                        var41 = hxd.Key.isDown(var951);
                    } else {
                        var41 = false;
                    }
                    var961 = var41;
                } else {
                    var961 = true;
                }
            } else {
                var961 = true;
            }
            var981 = var961 || parent8.padIsDown(parent8.defaultInputsForDir(12)[0]) || parent8.padIsDown(parent8.defaultInputsForDir(12)[1]);
        } else {
            var981 = false;
        }
        var var1083: Bool;
        if (!var981) {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var1080: Bool;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                var parent9: tool.Controller;
                parent9 = controller4.parent;
                var var1060: Bool;
                if (!parent9.padIsDown(parent9.get_bindings().padA[10]) && !parent9.padIsDown(parent9.get_bindings().padB[10]) && !parent9.padIsDown(parent9.get_bindings().padC[10])) {
                    var var1023: Int;
                    var1023 = parent9.get_bindings().primary[10];
                    var var1033: Bool;
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1023 >= 0) {
                        var1033 = hxd.Key.isDown(var1023);
                    } else {
                        var1033 = false;
                    }
                    var var1046: Bool;
                    if (!var1033) {
                        var var1037: Int;
                        var1037 = parent9.get_bindings().secondary[10];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1037 >= 0) {
                            var1046 = hxd.Key.isDown(var1037);
                        } else {
                            var1046 = false;
                        }
                    } else {
                        var1046 = true;
                    }
                    if (!var1046) {
                        var var1050: Int;
                        var1050 = parent9.get_bindings().third[10];
                        var var44: Bool;
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1050 >= 0) {
                            var44 = hxd.Key.isDown(var1050);
                        } else {
                            var44 = false;
                        }
                        var1060 = var44;
                    } else {
                        var1060 = true;
                    }
                } else {
                    var1060 = true;
                }
                var1080 = var1060 || parent9.padIsDown(parent9.defaultInputsForDir(10)[0]) || parent9.padIsDown(parent9.defaultInputsForDir(10)[1]);
            } else {
                var1080 = false;
            }
            var1083 = !var1080;
        } else {
            var1083 = false;
        }
        if (var1083) {
            var cd6: Cooldown = this.cd;
            for (var1090 in cd6.cdList) {
                if (var1090.k == 218103808) {
                    var cdList2: Array<CdInst>;
                    cdList2 = cast cd6.cdList;
                    cd6.cdList.remove(var1090);
                    var1090.frames = 0.0;
                    var1090.cb = null;
                    var k2: Int;
                    k2 = var1090.k;
                    cd6.fastCheck.remove(var1090.k);
                    break;
                }
            }
        }
        var controller11: tool.Controller.ControllerAccess = this.controller;
        var var1179: Bool;
        if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
            var parent10: tool.Controller = controller11.parent;
            if (!parent10.padIsPressed(parent10.get_bindings().padA[16]) && !parent10.padIsPressed(parent10.get_bindings().padB[16]) && !parent10.padIsPressed(parent10.get_bindings().padC[16])) {
                var var1141: Int;
                var1141 = parent10.get_bindings().primary[16];
                var var1151: Bool;
                if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1141 >= 0) {
                    var1151 = hxd.Key.isPressed(var1141);
                } else {
                    var1151 = false;
                }
                var var1165: Bool;
                if (!var1151) {
                    var var1155: Int;
                    var1155 = parent10.get_bindings().secondary[16];
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1155 >= 0) {
                        var1165 = hxd.Key.isPressed(var1155);
                    } else {
                        var1165 = false;
                    }
                } else {
                    var1165 = true;
                }
                if (!var1165) {
                    var var1169: Int;
                    var1169 = parent10.get_bindings().third[16];
                    var var47: Bool;
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1169 >= 0) {
                        var47 = hxd.Key.isPressed(var1169);
                    } else {
                        var47 = false;
                    }
                    var1179 = var47;
                } else {
                    var1179 = true;
                }
            } else {
                var1179 = true;
            }
        } else {
            var1179 = false;
        }
        if (var1179 && this.fControlLabel.visible) {
            var audioTmp6 = Audio.ME;
            var loaderTmp6 = hxd.Res.get_loader();
            audioTmp6.playUIEvent((cast loaderTmp6.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
            if (this.leaderboard != null) {
                this.leaderboard.set_visible(false);
                if (this.news != null) {
                    var news2: NewsPanel;
                    news2 = this.news;
                    news2.hidden = this.leaderboard.visible;
                    news2.updateVisible();
                    if (NewsPanel.data != null) {
                    }
                }
            }
            this.curMenu = 0;
            this.mainMenu();
        } else {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var var1273: Bool;
            if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                var parent11: tool.Controller;
                parent11 = controller5.parent;
                if (!parent11.padIsPressed(parent11.get_bindings().padA[14]) && !parent11.padIsPressed(parent11.get_bindings().padB[14]) && !parent11.padIsPressed(parent11.get_bindings().padC[14])) {
                    var var1236: Int;
                    var1236 = parent11.get_bindings().primary[14];
                    var var1246: Bool;
                    if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1236 >= 0) {
                        var1246 = hxd.Key.isPressed(var1236);
                    } else {
                        var1246 = false;
                    }
                    var var1259: Bool;
                    if (!var1246) {
                        var var1250: Int;
                        var1250 = parent11.get_bindings().secondary[14];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1250 >= 0) {
                            var1259 = hxd.Key.isPressed(var1250);
                        } else {
                            var1259 = false;
                        }
                    } else {
                        var1259 = true;
                    }
                    if (!var1259) {
                        var var1263: Int;
                        var1263 = parent11.get_bindings().third[14];
                        var var63: Bool;
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1263 >= 0) {
                            var63 = hxd.Key.isPressed(var1263);
                        } else {
                            var63 = false;
                        }
                        var1273 = var63;
                    } else {
                        var1273 = true;
                    }
                } else {
                    var1273 = true;
                }
            } else {
                var1273 = false;
            }
            if (var1273 && this.menuItems.length != 0) {
                if (this.menuItems[this.curMenu].isEnable && !this.newsSelected) {
                    var audioTmp7 = Audio.ME;
                    var loaderTmp7 = hxd.Res.get_loader();
                    audioTmp7.playUIEvent((cast loaderTmp7.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    this.menuItems[this.curMenu].cb();
                } else {
                    var audioTmp8 = Audio.ME;
                    var loaderTmp8 = hxd.Res.get_loader();
                    audioTmp8.playUIEvent((cast loaderTmp8.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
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
            var var56: Float = this.ftime * 0.1;
            var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
            }
            var var60: Float = 0.2 * Math.cos(var56 * cast(v02, Float));
            this.selection.alpha = 0.8 + var60;
        }
        if (!this.done) {
            var wrapper2: h2d.Object<Dynamic> = this.wrapper;
            var var67: Float = Math.cos(this.ftime / 50.0);
            wrapper2.posChanged = true;
            wrapper2.x = var67 * (this.pan * 0.5) - this.pan * 0.5;
            var wrapper3: h2d.Object<Dynamic> = this.wrapper;
            var var79: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var79 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var79 = hxd.Window.getInstance().get_height();
            }
            var var82: HSprite;
            if (this.titleScreenBg != null) {
                var82 = this.titleScreenBg.bg;
            } else {
                var82 = null;
            }
            var var28: h2d.col.IPoint;
            if (!var82.destroyed && var82.lib != null && var82.groupName != null && var82.frameData != null) {
                var frameData2: FrameData;
                frameData2 = var82.frameData;
                var82.rawTile.setPosition(frameData2.x, frameData2.y);
                var82.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float;
                realX2 = frameData2.realX;
                var realY2: Float;
                realY2 = frameData2.realY;
                var realWid2: Float;
                realWid2 = frameData2.realWid;
                var realHei2: Float;
                realHei2 = frameData2.realHei;
                var28 = new h2d.col.IPoint();
                if (!var82.pivot.isUndefined && !var82.pivot.usingFactor) {
                    var28.x = -Std.int(var82.pivot.coordX + realX2);
                    var28.y = -Std.int(var82.pivot.coordY + realY2);
                } else {
                    if (!var82.pivot.isUndefined && var82.pivot.usingFactor) {
                        var28.x = -Std.int(realWid2 * var82.pivot.centerFactorX + realX2);
                        var28.y = -Std.int(realHei2 * var82.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = var82.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = var82.rawTile.height;
                var28 = new h2d.col.IPoint();
                if (!var82.pivot.isUndefined && !var82.pivot.usingFactor) {
                    var28.x = -Std.int(var82.pivot.coordX);
                    var28.y = -Std.int(var82.pivot.coordY);
                } else {
                    if (!var82.pivot.isUndefined && var82.pivot.usingFactor) {
                        var28.x = -Std.int(rawTileWidth * var82.pivot.centerFactorX);
                        var28.y = -Std.int(rawTileHeight * var82.pivot.centerFactorY);
                    }
                }
            }
            var82.rawTile.dx = var28.x;
            var82.rawTile.dy = var28.y;
            var rawTileHeight2: Float = var82.rawTile.height;
            var var163: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var163 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var163 = hxd.Window.getInstance().get_width();
            }
            var var168: Int = var163 + Std.int(this.get_pixelScale() * this.pan);
            var var23: HSprite;
            if (this.titleScreenBg != null) {
                var23 = this.titleScreenBg.bg;
            } else {
                var23 = null;
            }
            var var189: h2d.col.IPoint;
            if (!var23.destroyed && var23.lib != null && var23.groupName != null && var23.frameData != null) {
                var frameData3: FrameData;
                frameData3 = var23.frameData;
                var23.rawTile.setPosition(frameData3.x, frameData3.y);
                var23.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float;
                realX3 = frameData3.realX;
                var realY3: Float;
                realY3 = frameData3.realY;
                var realWid3: Float;
                realWid3 = frameData3.realWid;
                var realHei3: Float;
                realHei3 = frameData3.realHei;
                var189 = new h2d.col.IPoint();
                if (!var23.pivot.isUndefined && !var23.pivot.usingFactor) {
                    var189.x = -Std.int(var23.pivot.coordX + realX3);
                    var189.y = -Std.int(var23.pivot.coordY + realY3);
                } else {
                    if (!var23.pivot.isUndefined && var23.pivot.usingFactor) {
                        var189.x = -Std.int(realWid3 * var23.pivot.centerFactorX + realX3);
                        var189.y = -Std.int(realHei3 * var23.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = var23.rawTile.width;
                var rawTileHeight3: Float;
                rawTileHeight3 = var23.rawTile.height;
                var189 = new h2d.col.IPoint();
                if (!var23.pivot.isUndefined && !var23.pivot.usingFactor) {
                    var189.x = -Std.int(var23.pivot.coordX);
                    var189.y = -Std.int(var23.pivot.coordY);
                } else {
                    if (!var23.pivot.isUndefined && var23.pivot.usingFactor) {
                        var189.x = -Std.int(rawTileWidth2 * var23.pivot.centerFactorX);
                        var189.y = -Std.int(rawTileHeight3 * var23.pivot.centerFactorY);
                    }
                }
            }
            var23.rawTile.dx = var189.x;
            var23.rawTile.dy = var189.y;
            var var257: Float = var168 / var23.rawTile.width;
            var var262: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var262 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var262 = hxd.Window.getInstance().get_height();
            }
            var var268: Int = var262 + Std.int(this.get_pixelScale() * this.pan);
            var var39: HSprite;
            if (this.titleScreenBg != null) {
                var39 = this.titleScreenBg.bg;
            } else {
                var39 = null;
            }
            var var289: h2d.col.IPoint;
            if (!var39.destroyed && var39.lib != null && var39.groupName != null && var39.frameData != null) {
                var frameData4: FrameData;
                frameData4 = var39.frameData;
                var39.rawTile.setPosition(frameData4.x, frameData4.y);
                var39.rawTile.setSize(frameData4.wid, frameData4.hei);
                var realX4: Float;
                realX4 = frameData4.realX;
                var realY4: Float;
                realY4 = frameData4.realY;
                var realWid4: Float;
                realWid4 = frameData4.realWid;
                var realHei4: Float;
                realHei4 = frameData4.realHei;
                var289 = new h2d.col.IPoint();
                if (!var39.pivot.isUndefined && !var39.pivot.usingFactor) {
                    var289.x = -Std.int(var39.pivot.coordX + realX4);
                    var289.y = -Std.int(var39.pivot.coordY + realY4);
                } else {
                    if (!var39.pivot.isUndefined && var39.pivot.usingFactor) {
                        var289.x = -Std.int(realWid4 * var39.pivot.centerFactorX + realX4);
                        var289.y = -Std.int(realHei4 * var39.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                var rawTileWidth3: Float;
                rawTileWidth3 = var39.rawTile.width;
                var rawTileHeight4: Float;
                rawTileHeight4 = var39.rawTile.height;
                var289 = new h2d.col.IPoint();
                if (!var39.pivot.isUndefined && !var39.pivot.usingFactor) {
                    var289.x = -Std.int(var39.pivot.coordX);
                    var289.y = -Std.int(var39.pivot.coordY);
                } else {
                    if (!var39.pivot.isUndefined && var39.pivot.usingFactor) {
                        var289.x = -Std.int(rawTileWidth3 * var39.pivot.centerFactorX);
                        var289.y = -Std.int(rawTileHeight4 * var39.pivot.centerFactorY);
                    }
                }
            }
            var39.rawTile.dx = var289.x;
            var39.rawTile.dy = var289.y;
            var var357: Float = var268 / var39.rawTile.height;
            var var358: Float = var79;
            var var359: Float;
            if (var357 < var257) {
                var359 = var257;
            } else {
                var359 = var357;
            }
            var var365: Float = var358 - rawTileHeight2 * var359 + this.pan * 0.5;
            var var369: Float = Math.sin(this.ftime / 42.0);
            wrapper3.posChanged = true;
            wrapper3.y = var365 + var369 * (this.pan * 0.5);
        }
        this.padWarning.set_visible(Boot.ME.controller.mainMode != tool.MainMode.MM_Gamepad);
        var var383: Float = 0.15 * Math.sin(this.ftime * 0.15);
        this.padWarning.alpha = 0.85 + var383;
    }





}

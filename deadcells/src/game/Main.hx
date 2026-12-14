// This file has been completely decompiled.
import ui.ModalPopUp;
import tool.ScoringMode;
import pr.TitleScreen;
import uicore.UIManager;
import libs.Process;
import libs.data.GetText;
import libs.heaps.slib.assets.Atlas;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import steam.Api;
import ui.Loading;

enum __ClosureCtx_5534 {
    Ctx(arg0: (Void -> Void), arg1: (Void -> Void), arg2: Main);
}

enum __ClosureCtx_5538 {
    Ctx(arg0: ((LaunchMode) -> pr.Game), arg1: LaunchMode);
}

enum __ClosureCtx_5542 {
    Ctx(arg0: LaunchMode, arg1: Null<Bool>, arg2: Null<Float>, arg3: Main);
}

enum __ClosureCtx_5554 {
    Ctx(arg0: (Void -> Process), arg1: Main);
}

class Main extends Process {
    public static var ME: Main;
    public static var GAME_VERSION: Int = 35;
    public static var saveScoreUnavailableWarningShown: Bool = false;

    public var options: Options;
    public var user: User;
    public var pixelScale: Float;
    public var audio: Audio;
    public var uiManager: UIManager;
    public var mask: h2d.Object<Dynamic>;
    public var loading: Loading;
    public var prepareAssets: Bool;
    public var vpMask: h2d.Graphics;
    public var dailyParam: { var date: String; var index: Int; var runId: String; var seed: Int; var user: { var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }; var validVersion: Bool; };
    public var streamStatus: tool.Result;
    public var mainSignals: tool.signals.MainSignals;
    public var waitToSave: Bool;
    public var waitToExit: Int;
    public var curProcess: Process;
    public var isLoading: Bool;
    public var secondDone: Bool;

    public function new() {
        this.secondDone = false;
        this.isLoading = false;
        this.waitToExit = 0;
        this.waitToSave = false;
        this.mainSignals = new tool.signals.MainSignals();
        this.prepareAssets = false;
        super(null);
        Main.ME = this;
        this.pixelScale = 1.0;
        super.createRoot(Boot.ME.s2d);
        this.mask = new h2d.Object<Dynamic>(null);
        this.root.addChildAt(this.mask, Const.ROOT_DP_MAIN_MASK);
        this.mask.set_visible(false);
        this.vpMask = new h2d.Graphics(null);
        this.vpMask.blendMode = h2d.BlendMode.None;
        this.root.addChildAt(this.vpMask, 1000);
        this.dailyParam = null;
        this.checkSaveCompat();
        this.createOptions();
        this.audio = new Audio(this);
        this.uiManager = new UIManager(this);
        Boot.ME.engine.backgroundColor = null;
        Process.resizeAll();
        this.initChroma();
    }

    public static function canOpenURL(): Bool {
        return true;
    }

    public static function openUrlInBrowser(url: String): Void {
        Sys.command("xdg-open", [url]);
    }

    public static function openURL(url: String): Void {
        if (Api.isOverlayEnabled()) {
            Api.openOverlay(url);
        } else {
            Main.openUrlInBrowser(url);
        }
    }

    public function checkSaveCompat(): Void {
        var bytes: haxe.io.Bytes;
        if (tool.File.exists("user.dat")) {
            if (!tool.File.exists("user_0.dat")) {
                bytes = tool.File.getBytes("user.dat");
                tool.File.saveBytes("user_0.dat", bytes);
            }
            tool.File.delete("user.dat");
        }
    }

    public function createOptions(): Void {
        this.options = Options.loadAndApply(true);
        if (this.options.useTwitch) {
            tool.ServerApi.getStreamStatus((r) -> this.streamStatus = r);
        }
    }

    public function initChroma(): Void {
    }

    public function onSecondFrame(): Void {
        this.options.applyVolumes();
        var d: Float = (this.options.debug == null ? 1.4 : 0.0);
        var p: pr.LogoSplashscreen = new pr.LogoSplashscreen(d);
        p.nextProcess = function() {
        var var8: LaunchMode;
        Main.ME.prepareAssets = true;
        if (this.options.debug != null && !cast(this.options.debug.gotoTitleScreen, Bool)) {
            if (cast(this.options.debug.autoLoad, Bool)) {
                var8 = LaunchMode.LoadSave;
            } else {
                var8 = LaunchMode.Debug(this.options.debug.resetUser == true, this.options.debug.isInCustomMode == true, this.options.debug.isInTwitchMode == true);
            }
            this.launchGame(var8, null, null);
        } else {
            Main.ME.transition(pr.LogoSplashscreen.BG, () -> new TitleScreen(false), true, cast 1, null);
        }
    };
        this.curProcess = p;
        Process.resizeAll();
    }

    public function loadDailySeed(onLoad: (Void -> Void), onFail: (Void -> Void)): Void {
        tool.ServerApi.getDailySeed((__anon_8355).bind(__ClosureCtx_5534.Ctx(onLoad, onFail, this), _));
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (Main.ME == this) {
            Main.ME = null;
        }
    }

    public function cleanUser(): Void {
        this.user = null;
    }

    public function writeSave(): Bool {
        if (this.user == null) {
            return false;
        }
        if (this.user.prepareSave()) {
            tool.Save.save(this.user, false);
            return true;
        }
        this.waitToSave = true;
        return false;
    }

    public function onExit(): Bool {
        if (this.user != null && pr.Game.ME != null && !pr.Game.ME.destroyed) {
            if (pr.Game.ME.hasCinematic() && pr.Game.ME.curCine != null && !pr.Game.ME.curCine.destroyed) {
                if (pr.Game.ME.curCine.onExit()) {
                    this.waitToExit = 2;
                    return false;
                }
                return false;
            }
            if (!this.writeSave()) {
                return false;
            }
        }
        return true;
    }

    public function initGlobalGameUI(): Void {
    }

    public function launchGame(mode: LaunchMode, tpause: Null<Bool> = true, fadeOutS: Null<Float>): Void {
        var scoringMode: Bool;
        var trainingMode: Bool;
        var lvl: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var76: { @:optional var bossRuneActivated: Null<Int>; @:optional var gameTimeS: Null<Float>; @:optional var level: String; };
        switch (mode) {
            case NewScoringGame:
                scoringMode = true;
            case Debug(_, _, _):
                scoringMode = this.options.debug != null && this.options.debug.level != null && this.options.debug.level.substr(0, 2) == "S_" && Assets.init() && (cast Data.level.resolve(this.options.debug.level, null) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).group == 4;
            default:
                scoringMode = false;
        }
        switch (mode) {
            case NewTrainingGame(_):
                trainingMode = true;
            default:
                trainingMode = false;
        }
        var dispData: { @:optional var bossRuneActivated: Null<Int>; @:optional var gameTimeS: Null<Float>; @:optional var level: String; } = null;
        if (Data.level != null) {
            switch (mode) {
                case LoadSave, NewScoringGame:
                case NewGame(_, _):
                    dispData = cast { level: "PrisonStart", bossRuneActivated: null };
                    if (tool.mod.script.ScriptManager.get_instance().doesOverrideStructure()) {
                        dispData = null;
                    }
                case NewTrainingGame(_):
                    dispData = cast { level: "TrainingDojo", bossRuneActivated: null };
                case NewBossRushGame(_, _, _, _):
                case Debug(_, _, _):
                    if (this.options.debug != null && this.options.debug.level != null) {
                        lvl = Data.level.resolve(this.options.debug.level, true);
                        if (lvl == null) {
                            var76 = null;
                        } else {
                            var76 = cast { level: lvl.id, bossRuneActivated: null };
                        }
                        dispData = var76;
                    } else {
                        dispData = cast { level: "PrisonStart", bossRuneActivated: null };
                    }
            }
        }
        if (!scoringMode && !trainingMode) {
            this.transition(null, this.getGame.bind(mode), tpause, fadeOutS, dispData);
        } else {
            if (trainingMode) {
                this.transition(null, this.getGame.bind(mode), tpause, fadeOutS, dispData);
            } else {
                this.transition(null, (__anon_8359).bind(__ClosureCtx_5542.Ctx(mode, tpause, fadeOutS, this)), true, null, null);
            }
        }
    }

    public function getGame(mode: LaunchMode): pr.Game {
        var isCustomMode: Bool;
        var forceNewGame: Bool = true;
        var useDebug: Bool = false;
        var isStream: Bool = false;
        var isCustom: Bool = false;
        this.cleanUser();
        switch (mode) {
            case LoadSave:
                this.user = tool.Save.tryLoad();
                forceNewGame = false;
            case NewGame(enumParam39, isStreamMode):
                isCustomMode = enumParam39;
                this.user = tool.Save.tryLoad();
                isCustom = isCustomMode;
                isStream = isStreamMode;
            case NewScoringGame:
                this.user = tool.Save.tryLoad();
            case NewTrainingGame(enumParam40):
                isCustomMode = enumParam40;
                this.user = tool.Save.tryLoad();
                isCustom = isCustomMode;
            case NewBossRushGame(enumParam41, _, _, _):
                isCustomMode = enumParam41;
                this.user = tool.Save.tryLoad();
                isCustom = isCustomMode;
            case Debug(resetUser, enumParam42, twitch):
                isCustomMode = enumParam42;
                useDebug = true;
                if (!resetUser) {
                    this.user = tool.Save.tryLoad();
                }
                isStream = twitch;
                isCustom = isCustomMode;
        }
        if (this.user == null) {
            this.user = new User();
        }
        this.mainSignals.userLoaded.dispatch();
        if (this.user.hasMainGame() && !forceNewGame) {
            this.user.activateMainGame();
        } else {
            this.initGame(mode, useDebug, isStream, isCustom);
        }
        if (this.onNextLoad != null) {
            this.onNextLoad(this.user.game);
            this.onNextLoad = null;
        }
        return this.user.game;
    }

    public function initGame(mode: LaunchMode, useDebug: Bool, isTwitch: Bool, isCustom: Bool): pr.Game {
        var dat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var d: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        Audio.ME.reset();
        hxd.Timer.skip();
        var seed: Int = 1;
        switch (mode) {
            case NewScoringGame:
                if (this.dailyParam == null) {
                    throw "you don't have any seed to start a daily run!";
                }
                var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic> = Data.level;
                var level2: String = ScoringMode.getLevel(this.dailyParam.index);
                dat = dataLevel.byId.get(level2);
                if (useDebug && this.options.debug != null && this.options.debug.level != null) {
                    d = Data.level.resolve(this.options.debug.level, true);
                    if (d != null && d.group == 4) {
                        dat = d;
                    }
                }
                seed = this.dailyParam.seed;
                isTwitch = false;
                isCustom = false;
            case NewTrainingGame(_):
                seed = 42;
                dat = Data.level.byId.get("TrainingDojo");
            case NewBossRushGame(_, _, _, _):
                seed = Std.random(1000000);
                dat = Data.level.byId.get("BossRushHUB");
            default:
                seed = Std.random(1000000);
                dat = Data.level.byId.get("PrisonStart");
                if (tool.mod.script.ScriptManager.get_instance().doesOverrideStructure()) {
                    dat = Data.level.byId.get("ModedLevel");
                }
                if (useDebug && this.options.debug != null) {
                    if (this.options.debug.seed != null) {
                        seed = cast(this.options.debug.seed, Int);
                    }
                    if (this.options.debug.level != null) {
                        d = Data.level.resolve(this.options.debug.level, true);
                        if (d != null) {
                            dat = d;
                        }
                    }
                }
        }
        this.user.newGame(seed, dat, isTwitch, isCustom, mode);
        return this.user.game;
    }

    public function localToGlobal(spr: h2d.Object<Dynamic>, ptX: Float = 0.0, ptY: Float = 0.0): h2d.col.Point {
        var pt: h2d.col.Point = spr.localToGlobal(new h2d.col.Point(ptX, ptY));
        var ptX2: Float = pt.x;
        var rootX: Float = this.root.x;
        pt.x = ptX2 - rootX;
        var ptY2: Float = pt.y;
        var rootY: Float = this.root.y;
        pt.y = ptY2 - rootY;
        return pt;
    }

    public function transition(col: Null<Int>, next: (Void -> Process), pause: Bool = true, fadeOutS: Null<Float>, dispData: { @:optional var bossRuneActivated: Null<Int>; @:optional var gameTimeS: Null<Float>; @:optional var level: String; }): Void {
        var var18: (Void -> Float);
        var var20: ((Float) -> Void);
        if (this.curProcess != null) {
            if (pause) {
                this.curProcess.pause();
            }
            this.mask.set_visible(true);
            if (this.loading == null && Assets.loading != null) {
                this.initLoading();
            }
            this.showLoading(col, dispData);
            var delay: Float = 0.3;
            var tw2: Tweenie = this.tw;
            var var17: (Void -> Dynamic) = () -> this.mask.alpha;
            if (var17 == null) {
                var18 = null;
            } else {
                var18 = () -> cast(var17(), Float);
            }
            var var19: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
            var20 = var19;
            var _tween: Tween = tw2.create_(var18, var20, cast 0, 1.0, TType.TEaseIn, cast((fadeOutS != null ? fadeOutS : delay), Float) * 1000.0);
            _tween.end((__anon_8380).bind(__ClosureCtx_5554.Ctx(next, this)));
        } else {
            if (this.prepareAssets) {
                Assets.init();
                this.prepareAssets = false;
            }
            this.curProcess = next();
            if (this.curProcess != null) {
                this.fadeOut();
            }
        }
    }

    public function initLoading(): Void {
        this.loading = new Loading(this.mask);
        this.loading.addText();
        this.onResize();
    }

    public function refreshLoadingText(): Void {
        if (this.loading != null) {
            this.loading.addText();
        }
    }

    public function showLoading(col: Null<Int>, dispData: { @:optional var bossRuneActivated: Null<Int>; @:optional var gameTimeS: Null<Float>; @:optional var level: String; }): Void {
        this.isLoading = true;
        Atlas.LOADING_TICK_FUN = Boot.tryRender;
        if (this.loading != null) {
            this.loading.setColor(col);
            this.loading.setDispData(dispData);
            this.loading.showContent();
        }
    }

    public function hideLoading(): Void {
        Boot.onLoadingEnd();
        this.isLoading = false;
        Atlas.LOADING_TICK_FUN = null;
        if (this.loading != null) {
            this.loading.hideContent();
        }
    }

    public function fadeIn(col: Null<Int>, dispData: { @:optional var bossRuneActivated: Null<Int>; @:optional var gameTimeS: Null<Float>; @:optional var level: String; }, multFade: Float = 1.0, onEnd: (Void -> Void)): Void {
        var var14: (Void -> Float);
        var var16: ((Float) -> Void);
        this.mask.set_visible(true);
        this.showLoading(col, dispData);
        var delay: Float = cast 1;
        var tw2: Tweenie = this.tw;
        var var13: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var13 == null) {
            var14 = null;
        } else {
            var14 = () -> cast(var13(), Float);
        }
        var var15: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var16 = var15;
        var _tween: Tween = tw2.create_(var14, var16, cast 0, 1.0, TType.TEaseIn, delay * multFade * 1000.0);
        _tween.end(function() {
        if (onEnd != null) {
            onEnd();
        }
    });
    }

    public function fadeOut(multFade: Float = 1.0): Void {
        var var11: (Void -> Float);
        var var13: ((Float) -> Void);
        this.mask.set_visible(true);
        this.hideLoading();
        var delay: Float = cast 1;
        var tw2: Tweenie = this.tw;
        var var10: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var10 == null) {
            var11 = null;
        } else {
            var11 = () -> cast(var10(), Float);
        }
        var var12: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var13 = var12;
        var _tween: Tween = tw2.create_(var11, var13, cast 1, 0.0, TType.TEaseOut, delay * multFade * 1000.0);
        _tween.end(() -> this.mask.set_visible(false));
    }

    public override function onResize(): Void {
        var var12: Int;
        var var15: Int;
        var var99: Int;
        var var119: Int;
        var var159: Int;
        var var171: Int;
        var var185: Int;
        var var191: Int;
        super.onResize();
        var stage: hxd.Window = hxd.Window.getInstance();
        var min2: Float = Math.min(stage.get_width() / 1920.0, stage.get_height() / 1080.0);
        this.pixelScale = Math.max(1.0, (cast 3) * min2);
        var var42: Int = Math.floor(this.pixelScale * 4.0);
        this.pixelScale = var42 / 4.0;
        var width: Int = stage.get_width();
        var var50: Int = Std.int(this.pixelScale * Viewport.NATIVE_WIDTH);
        if (var50 < width) {
            var12 = var50;
        } else {
            var12 = width;
        }
        Process.CUSTOM_STAGE_WIDTH = var12;
        var height: Int = stage.get_height();
        var var56: Int = Std.int(this.pixelScale * Viewport.NATIVE_HEIGHT);
        if (var56 < height) {
            var15 = var56;
        } else {
            var15 = height;
        }
        Process.CUSTOM_STAGE_HEIGHT = var15;
        var pad: Int = 2;
        this.vpMask.clear();
        var var16: Int = Process.CUSTOM_STAGE_WIDTH;
        if (var16 > 0) {
            var16 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var16 = hxd.Window.getInstance().get_width();
        }
        var var18: Int = stage.get_width();
        if (var16 < var18) {
            var root2: h2d.Layers = this.root;
            var16 = stage.get_width();
            var18 = Process.CUSTOM_STAGE_WIDTH;
            if (var18 > 0) {
                var18 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var18 = hxd.Window.getInstance().get_width();
            }
            var16 -= var18;
            var var65: Float = var16 * 0.5;
            var16 = Std.int(var65);
            root2.posChanged = true;
            root2.x = var16;
            this.vpMask.beginFill(0, cast 1);
            this.vpMask.drawRect(-this.root.x - pad, -this.root.y - pad, this.root.x + pad, stage.get_height() + 2 * pad);
            var vpMask2: h2d.Graphics = this.vpMask;
            var18 = Process.CUSTOM_STAGE_WIDTH;
            if (var18 > 0) {
                var18 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var18 = hxd.Window.getInstance().get_width();
            }
            var var90: Float = var18;
            var var95: Float = -this.root.y - pad;
            var18 = stage.get_width();
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var99 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var99 = hxd.Window.getInstance().get_width();
            }
            var18 -= var99;
            var18 += pad;
            vpMask2.drawRect(var90, var95, var18, stage.get_height() + 2 * pad);
            this.vpMask.endFill();
        } else {
            var root3: h2d.Layers = this.root;
            root3.posChanged = true;
            root3.x = 0.0;
        }
        var18 = Process.CUSTOM_STAGE_HEIGHT;
        if (var18 > 0) {
            var18 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var18 = hxd.Window.getInstance().get_height();
        }
        if (var18 < stage.get_height()) {
            var root4: h2d.Layers = this.root;
            var18 = stage.get_height();
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var119 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var119 = hxd.Window.getInstance().get_height();
            }
            var18 -= var119;
            var var123: Float = var18 * 0.5;
            var18 = Std.int(var123);
            root4.posChanged = true;
            root4.y = var18;
            this.vpMask.beginFill(0, cast 1);
            this.vpMask.drawRect(-this.root.x - pad, -this.root.y - pad, stage.get_width() + 2 * pad, this.root.y + pad);
            var vpMask3: h2d.Graphics = this.vpMask;
            var var154: Float = -this.root.x - pad;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var159 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var159 = hxd.Window.getInstance().get_height();
            }
            var var161: Float = var159;
            var var166: Float = stage.get_width() + 2 * pad;
            var height2: Int = stage.get_height();
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var171 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var171 = hxd.Window.getInstance().get_height();
            }
            vpMask3.drawRect(var154, var161, var166, height2 - var171 + pad);
            this.vpMask.endFill();
        } else {
            var root5: h2d.Layers = this.root;
            root5.posChanged = true;
            root5.y = 0.0;
        }
        if (this.loading != null) {
            var loading2: Loading = this.loading;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var185 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var185 = hxd.Window.getInstance().get_width();
            }
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var191 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var191 = hxd.Window.getInstance().get_height();
            }
            loading2.onResize(var185, var191);
        }
    }

    public override function update(): Void {
        super.update();
        if (!this.secondDone) {
            this.secondDone = true;
            this.onSecondFrame();
        }
        if (this.waitToExit > 0) {
            var var16: Int = this.waitToExit - 1;
            this.waitToExit = var16;
            if (var16 == 0 && Boot.exit()) {
                return;
            }
        }
        if (this.waitToSave) {
            this.waitToSave = false;
            this.writeSave();
        }
        if (pr.Game.ME != null && pr.Game.ME.isGameTimeRunning()) {
            var data2: tool.GameData = pr.Game.ME.data;
            data2.gameTimeS += this.tmod / 60.0;
        }
        if (pr.Game.ME != null && !pr.Game.ME.destroyed && pr.Game.ME.curLevel != null && !pr.Game.ME.curLevel.destroyed) {
            pr.Game.ME.curLevel.permanentTW.update(this.tmod);
        }
    }

    public function isStreamConfigured(): Bool {
        var d: { var nick: String; var service: String; var serviceName: String; var url: String; };
        if (this.options.useTwitch && this.streamStatus != null) {
            var streamStatus2: tool.Result = this.streamStatus;
            switch (streamStatus2) {
                case Error(_):
                    return false;
                case Data(enumParam15):
                    d = enumParam15;
                    return d.nick != null;
                default:
                    return false;
            }
        } else {
            return false;
        }
    }

    public dynamic function onNextLoad(game: pr.Game): Void {
    }

    public static function __anon_8355(onLoad: __ClosureCtx_5534, onFail: tool.Result): Void {
        switch (onFail) {
            case Error(s):
                (switch (onLoad) { case __ClosureCtx_5534.Ctx(_, _, __param): __param; }).dailyParam = null;
                if ((switch (onLoad) { case __ClosureCtx_5534.Ctx(_, __param, _): __param; }) != null) {
                    (switch (onLoad) { case __ClosureCtx_5534.Ctx(_, __param, _): __param; })();
                }
            case Data(enumParam15):
                var d: { var date: String; var index: Int; var runId: String; var seed: Int; var user: { var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }; var validVersion: Bool; } = enumParam15;
                (switch (onLoad) { case __ClosureCtx_5534.Ctx(_, _, __param): __param; }).dailyParam = d;
                if ((switch (onLoad) { case __ClosureCtx_5534.Ctx(__param, _, _): __param; }) != null) {
                    (switch (onLoad) { case __ClosureCtx_5534.Ctx(__param, _, _): __param; })();
                }
        }
    }

    public static function __anon_8359(mode: __ClosureCtx_5542): Process {
        (switch (mode) { case __ClosureCtx_5542.Ctx(_, _, _, __param): __param; }).loadDailySeed(function() {
        var var18: (Void -> pr.Game);
        var canLaunch: Bool = (switch (mode) { case __ClosureCtx_5542.Ctx(_, _, _, __param): __param; }).dailyParam.validVersion;
        var showWarning: Bool = false;
        var dailyParam2: { var date: String; var index: Int; var runId: String; var seed: Int; var user: { var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }; var validVersion: Bool; } = (switch (mode) { case __ClosureCtx_5542.Ctx(_, _, _, __param): __param; }).dailyParam;
        if (dailyParam2.runId == null) {
            canLaunch = true;
            showWarning = !Main.saveScoreUnavailableWarningShown;
        }
        if (showWarning) {
            Main.saveScoreUnavailableWarningShown = true;
            (switch (mode) { case __ClosureCtx_5542.Ctx(_, _, _, __param): __param; }).transition(null, function(): Process {
        var game: pr.Game = (switch (mode) { case __ClosureCtx_5542.Ctx(_, _, _, __param): __param; }).getGame((switch (mode) { case __ClosureCtx_5542.Ctx(__param, _, _, _): __param; }));
        game.delayer.addS(null, function() {
        game.pause();
        game.hud.hide(null);
        var mp: ModalPopUp = new ModalPopUp(true, null);
        mp.text(GetText.inlineL113(Lang.t, "Avertissement", null), null, true);
        mp.text(GetText.inlineL113(Lang.t, "Votre score ne pourra pas être enregistré, cette fonctionnalité nécessite d'être connecté sur ::platform::.", { _platform: tool.ServerApi.getPlatformName() }), null, true);
        mp.onClose = function() {
        game.hud.show(null);
        game.resume();
        };
        }, 0.1);
        return game;
        }, (switch (mode) { case __ClosureCtx_5542.Ctx(_, __param, _, _): __param; }), (switch (mode) { case __ClosureCtx_5542.Ctx(_, _, __param, _): __param; }), null);
        } else {
            if (canLaunch) {
                var18 = (__anon_8373).bind(__ClosureCtx_5538.Ctx((switch (mode) { case __ClosureCtx_5542.Ctx(_, _, _, __param): __param; }).getGame, (switch (mode) { case __ClosureCtx_5542.Ctx(__param, _, _, _): __param; })));
                (switch (mode) { case __ClosureCtx_5542.Ctx(_, _, _, __param): __param; }).transition(null, var18, (switch (mode) { case __ClosureCtx_5542.Ctx(_, __param, _, _): __param; }), (switch (mode) { case __ClosureCtx_5542.Ctx(_, _, __param, _): __param; }), null);
            } else {
                (switch (mode) { case __ClosureCtx_5542.Ctx(_, _, _, __param): __param; }).transition(null, __anon_8374, true, null, null);
            }
        }
    }, () -> (switch (mode) { case __ClosureCtx_5542.Ctx(_, _, _, __param): __param; }).transition(null, __anon_8376, true, null, null));
        return null;
    }

    public static function __anon_8373(f: __ClosureCtx_5538): pr.Game {
        return (switch (f) { case __ClosureCtx_5538.Ctx(__param, _): __param; })((switch (f) { case __ClosureCtx_5538.Ctx(_, __param): __param; }));
    }

    public static function __anon_8374(): Process {
        var mp: ModalPopUp = new ModalPopUp(true, null);
        mp.text(GetText.inlineL113(Lang.t, "Échec", null), null, true);
        mp.text(GetText.inlineL113(Lang.t, "Votre version n'est pas à jour. Veuillez mettre à jour le jeu, s'il vous plaît.", null), null, true);
        return new TitleScreen(null);
    }

    public static function __anon_8376(): Process {
        var mp: ModalPopUp = new ModalPopUp(true, null);
        mp.text(GetText.inlineL113(Lang.t, "Échec", null), null, true);
        mp.text(GetText.inlineL113(Lang.t, "Problème de connexion au serveur.\nVeuillez vérifier votre connexion internet.", null), null, true);
        return new TitleScreen(null);
    }

    public static function __anon_8380(next: __ClosureCtx_5554): Void {
        (switch (next) { case __ClosureCtx_5554.Ctx(_, __param): __param; }).curProcess.destroyed = true;
        (switch (next) { case __ClosureCtx_5554.Ctx(_, __param): __param; }).curProcess = null;
        (switch (next) { case __ClosureCtx_5554.Ctx(_, __param): __param; }).delayer.addF(null, function() {
        var var11: (Void -> Float);
        var var13: ((Float) -> Void);
        if ((switch (next) { case __ClosureCtx_5554.Ctx(_, __param): __param; }).prepareAssets) {
            Assets.init();
            (switch (next) { case __ClosureCtx_5554.Ctx(_, __param): __param; }).prepareAssets = false;
        }
        (switch (next) { case __ClosureCtx_5554.Ctx(_, __param): __param; }).curProcess = (switch (next) { case __ClosureCtx_5554.Ctx(__param, _): __param; })();
        if ((switch (next) { case __ClosureCtx_5554.Ctx(_, __param): __param; }).curProcess != null) {
            (switch (next) { case __ClosureCtx_5554.Ctx(_, __param): __param; }).hideLoading();
            var delay: Float = cast 1;
            var tw2: Tweenie = (switch (next) { case __ClosureCtx_5554.Ctx(_, __param): __param; }).tw;
            var var10: (Void -> Dynamic) = () -> (switch (next) { case __ClosureCtx_5554.Ctx(_, __param): __param; }).mask.alpha;
            if (var10 == null) {
                var11 = null;
            } else {
                var11 = () -> cast(var10(), Float);
            }
            var var12: ((Dynamic) -> Void) = (this_) -> (switch (next) { case __ClosureCtx_5554.Ctx(_, __param): __param; }).mask.alpha = cast(this_, Float);
            var13 = var12;
            var _tween: Tween = tw2.create_(var11, var13, null, 0.0, TType.TEaseOut, delay * 1000.0);
            _tween.end(() -> (switch (next) { case __ClosureCtx_5554.Ctx(_, __param): __param; }).mask.set_visible(false));
        }
    }, 1.0);
    }
}

// This file has been completely decompiled.
import ui.Confirmation;
import pr.TitleScreen;
import libs.Delayer;
import libs.GitVersion;
import libs.Process;
import libs.data.GetText;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.Base2d;
import steam.Api;
import ui.ControlIcon;
import ui.Process as Pkg_ui_Process;

enum __ClosureCtx_4939 {
    Ctx(arg0: Float, arg1: TType, arg2: Boot);
}

enum __ClosureCtx_4943 {
    Ctx(arg0: Float, arg1: Boot, arg2: (Void -> Void));
}

enum __ClosureCtx_4948 {
    Ctx(arg0: Bool);
}

class Boot extends hxd.App {
    public static var ME: Boot;
    public static var isInForceRender: Bool = false;
    public static var returnToMainMenuAfterLoading: Bool = false;
    public static var returnToMainMenuAfterLoadingNextFrame: Bool = false;
    public static var prevDelta: Float = Math.NaN;

    public var controller: tool.Controller;
    public var bootController: tool.Controller.ControllerAccess;
    public var debugSlowMo: Float;
    public var speed: Float;
    public var delayer: Delayer;
    public var tw: Tweenie;
    public var frameProfiler: tool.FrameProfiler;
    public var tSlowStop: Tween;

    public function new() {
        this.speed = 1.0;
        this.debugSlowMo = 1.0;
        super();
        Assets.preloadShaders();
    }

    public static function tryRender(): Void {
        var d: Float = Sys.time() - hxd.Timer.lastTimeStamp;
        if (Boot.ME != null && d > 0.04) {
            Boot.ME.forceRender();
            Boot.prevDelta = Math.NaN;
        } else {
            Boot.prevDelta = d;
        }
    }

    public static function exit(): Bool {
        var shouldExit: Bool = Boot.ME.onExit();
        if (!shouldExit) {
            return false;
        }
        hxd.System.exit();
        return true;
    }

    public static function onLoadingEnd(): Void {
        if (Boot.returnToMainMenuAfterLoading && Boot.ME != null) {
            Boot.returnToMainMenuAfterLoadingNextFrame = true;
        }
    }

    public static function logClientInfos(): Void {
        tool.log.LogUtils.logInformation('Game version : ${35}, date : 2023-10-01, git hash : ${GitVersion.HASH}', cast { fileName: "src/Boot.hx", lineNumber: 406, className: "Boot", methodName: "logClientInfos" });
        tool.log.LogUtils.logInformation("System : " + Sys.systemName(), cast { fileName: "src/Boot.hx", lineNumber: 407, className: "Boot", methodName: "logClientInfos" });
        tool.log.LogUtils.logInformation('SDL version : ${Std.string(sdl.GL.getParameter(7938))}, vendor : ${Std.string(sdl.GL.getParameter(7936))}, renderer : ${Std.string(sdl.GL.getParameter(7937))}, shading language version : ${Std.string(sdl.GL.getParameter(35724))}', cast { fileName: "src/Boot.hx", lineNumber: 409, className: "Boot", methodName: "logClientInfos" });
    }

    public static function initPlatform(args: Array<String>): Void {
        Api.customTrace = __anon_6446;
        Api.onOverlay = __anon_6447;
        Sys.println("Steam init... ");
        Api.init(cast(Std.parseInt("588650"), Int));
        if (!Api.active) {
            Sys.println("Steam init failed!");
            Sys.sleep(3.0);
            Sys.exit(1);
        } else {
            Sys.println("done.");
        }
    }

    public static function initXboxGdk(): Void {
    }

    public static function initRes(): Void {
        Sys.print("Loading assets... ");
        Sys.print("Loading pak assets... ");
        if (!sys.FileSystem.exists("res.pak")) {
            Sys.println("Looked at : " + sys.FileSystem.absolutePath("res.pak"));
            Sys.println("file not found that simply");
            var pgPath: String = Sys.programPath();
            var exePath: Array<String>;
            if (pgPath == null) {
                exePath = null;
            } else {
                exePath = pgPath.split("\\").join("/").split("/");
            }
            Sys.println("exePath:" + Std.string(exePath));
            if (exePath != null) {
                var froot: String;
                froot = sys.FileSystem.fullPath(exePath.join("/"));
                if (sys.FileSystem.exists(froot + "/res.pak")) {
                    Sys.setCwd(froot);
                }
                Sys.println("froot:" + froot);
            }
        }
        tool.log.LogUtils.logInformation("initPak", cast { fileName: "src/Boot.hx", lineNumber: 261, className: "Boot", methodName: "initRes" });
        hxd.fmt.pak.FileSystem.PAK_STAMP_HASH = tools.pak.PakUtils.getPakStampHash();
        var file: String = "res";
        var pak: hxd.fmt.pak.FileSystem = new hxd.fmt.pak.FileSystem();
        pak.loadPak(file + ".pak");
        var i: Int = 1;
        while (true) {
            var var44: String = Std.string(i);
            var var45: String = file + var44;
            var var47: String = var45 + ".pak";
            var exists2: Bool = hxd.File.exists(var47);
            if (!exists2) {
                break;
            }
            var var52: String = Std.string(i);
            var var53: String = file + var52;
            var var55: String = var53 + ".pak";
            pak.loadPak(var55);
            i++;
        }
        var loader: hxd.res.Loader = hxd.Res.set_loader(new hxd.res.Loader(pak));
        var rootPak: hxd.fmt.pak.FileSystem = (cast loader.fs : hxd.fmt.pak.FileSystem);
        new tool.mod.ModManager(rootPak);
        Sys.println("done.");
    }

    public static function initLogSystem(): Void {
        tool.log.LogUtils.registerOutputType(tool.log.DebugHudOutput);
        var outputData: { var minSeverity: String; var outputsData: Array<{ var configData: Dynamic; var kind: String; }>; } = tool.utils.ResourceUtils.parseJsonFile("logConfig");
        tool.log.LogUtils.init(outputData);
    }

    public static function main(): Void {
        tool.DLC.installMaskCacheDirty = true;
        Boot.initLogSystem();
        Boot.initRes();
        Boot.initXboxGdk();
        tool.ErrorHandler.init();
        hxd.System.set_allowTimeout(true);
        var args: Array<String> = Sys.args();
        var hasCustomArg: Bool = false;
        for (arg in args) {
            if (arg.charCodeAt(0) == 45) {
                hasCustomArg = true;
            }
        }
        Boot.initPlatform(args);
        Achievements.init();
        if (args[0] != "--workshop" && args[1] != "--workshop") {
            if (args[0] == "--workshop-test" || args[1] == "--workshop-test") {
                tool.mod.ModManager.instance.deactivateAllMods(true);
            }
            tool.mod.ModManager.instance.onSteamInit();
            if (!hasCustomArg) {
                hl.UI.closeConsole();
            }
            new Boot();
            hxd.System.set_allowTimeout(false);
            return;
        }
        new tool.WorkshopManager();
        tool.mod.ModManager.instance.deactivateAllMods(true);
    }

    public override function init(): Void {
        super.init();
        this.initConsoles();
        this.initSound();
        hxd.Window.getInstance().onClose = this.onExit;
        hxd.Window.getInstance().window.set_title("Dead Cells");
        Boot.ME = this;
        this.controller = new tool.Controller(this.s2d);
        this.controller.onPadDisabled = this.onPadDisabled;
        this.controller.onChange = this.onControllerChange;
        this.bootController = this.controller.createAccess("boot", null);
        hxd.Timer.smoothFactor = 0.0;
        hxd.Timer.maxDeltaTime = 0.1;
        this.delayer = new Delayer(60.0);
        this.tw = new Tweenie(60.0);
        var baseShader: Base2d = tool.ShaderTool.createBase2dShader();
        this.s2d.ctx.baseShader = baseShader;
        this.s2d.ctx.baseShaderList = new hxsl.ShaderList(baseShader, null);
        hxd.Timer.wantedFPS = 60.0;
        this.engine.onContextLost = () -> tool.log.LogUtils.logWarning("CONTEXT LOST", cast { fileName: "src/Boot.hx", lineNumber: 489, className: "Boot", methodName: "init" });
        haxe.Timer.delay(this.endInit, 0);
        this.frameProfiler = new tool.FrameProfiler();
        haxe.MainLoop.add(this.frameProfiler.afterPresent, 16777215);
        Boot.logClientInfos();
    }

    public function initConsoles(): Void {
    }

    public function initSound(): Void {
        hxd.snd.Manager.STREAM_BUFFER_SAMPLE_COUNT = 4096;
        hxd.snd.Manager.BUFFER_STREAM_SPLIT = 1;
        hxd.snd.Manager.BUFFER_QUEUE_LENGTH = 8;
    }

    public function endInit(): Void {
        new Main();
        this.onResize();
    }

    public override function onResize(): Void {
        super.onResize();
        Process.resizeAll();
    }

    public function returnToMainMenu(): Void {
        Main.ME.transition(null, function(): Process {
            for (p in Main.ME.children) {
                if (Std.is(p, Pkg_ui_Process)) {
                    p.destroyed = true;
                }
            }
            return new TitleScreen(null);
        }, (null : Null<Bool>), null, null);
    }

    public function slowMo(durationS: Float, spd: Float, highPriority: Null<Bool> = false, canBeDisabled: Null<Bool> = true): Void {
        if (this.speed < spd && !cast(highPriority, Bool)) {
            return;
        }
        if (cast(canBeDisabled, Bool) && Main.ME.options.disableSlowMo) {
            return;
        }
        if (this.tSlowStop != null && !this.tSlowStop.done) {
            this.tSlowStop.endWithoutCallbacks();
        }
        this.speed = spd;
        this.delayer.cancelById("slowMo");
        this.delayer.addS("slowMo", function(): Void {
            this.speed = 1.0;
        }, durationS);
    }

    public function slowMoTweenie(durationStart: Float, durationSlow: Float, durationEnd: Float, spd: Float, easeStart: TType, easeEnd: TType): Void {
        var slowEndFct: (Void -> Void);
        if (durationEnd > 0.0) {
            slowEndFct = function() {
                var ease: TType = (easeEnd == null ? TType.TEase : easeEnd);
                var _tween: Tween = this.tw.create_(function() {
                    return this.speed;
                }, function(v) {
                    this.speed = cast(v, Float);
                }, null, 1.0, ease, durationEnd * 1000.0);
                this.tSlowStop = _tween;
            };
        } else {
            slowEndFct = function() {
                this.speed = 1.0;
            };
        }
        var startEndFct: (Void -> Void);
        if (durationSlow > 0.0) {
            startEndFct = function() {
                this.delayer.addS(null, slowEndFct, durationSlow);
            };
        } else {
            startEndFct = slowEndFct;
        }
        if (durationStart > 0.0) {
            var tw2: Tweenie = this.tw;
            var tp: TType = (easeStart == null ? TType.TEase : easeStart);
            var _tween: Tween = tw2.create_(function() {
                return this.speed;
            }, function(v) {
                this.speed = cast(v, Float);
            }, null, spd, tp, durationStart * 1000.0);
            this.tSlowStop = _tween;
            this.tSlowStop.onEnd = startEndFct;
        } else {
            this.speed = spd;
            startEndFct();
        }
    }

    public function cancelSlowMo(): Void {
        this.speed = 1.0;
        this.delayer.cancelById("slowMo");
    }

    public function onPadDisabled(): Void {
        if (!Assets.initDone) {
            return;
        }
        var shouldResume: Bool = false;
        if (pr.Game.ME != null && !pr.Game.ME.paused) {
            pr.Game.ME.modalPause();
            pr.Game.ME.hud.blur();
            shouldResume = true;
        }
        var padDisconnectedTxt: String = GetText.inlineL113(Lang.t, "Manette déconnectée", null);
        var confirm: Confirmation = new Confirmation(null, padDisconnectedTxt, function() {
            if (shouldResume && pr.Game.ME != null && pr.Game.ME.paused) {
                pr.Game.ME.resume();
                pr.Game.ME.hud.unblur();
            }
        }, null, GetText.inlineL113(Lang.t, "Continuer", null), null, null);
        Main.ME.root.addChildAt(confirm.root, Const.ROOT_DP_PAD_UI);
    }

    public function onControllerChange(): Void {
        ControlIcon.syncAll();
    }

    public override function render(e: h3d.Engine): Void {
        this.s2d.render(e);
    }

    public override function update(dt: Float): Void {
        if (Boot.returnToMainMenuAfterLoadingNextFrame) {
            Boot.ME.returnToMainMenu();
            Boot.returnToMainMenuAfterLoading = false;
            Boot.returnToMainMenuAfterLoadingNextFrame = false;
        }
        var tmod: Float = hxd.Timer.dt * hxd.Timer.wantedFPS;
        this.delayer.update(tmod);
        this.tw.update(tmod);
        tool.Controller.beforeUpdate();
        if (ui.Console.ME != null && ui.Console.ME.isActive()) {
            this.controller.lock();
        } else {
            this.controller.unlock();
        }
        if (hxd.Key.isPressed(122)) {
            this.engine.set_fullScreen(!this.engine.fullScreen);
            Main.ME.options.displayMode = (this.engine.fullScreen ? 2 : 0);
        }
        var mult: Int = 1;
        Process.updateAll(tmod * this.speed * mult, null);
        Assets.update();
    }

    public override function mainLoop(): Void {
        super.mainLoop();
        this.frameProfiler.beforePresent();
    }

    public function onExit(): Bool {
        var bufferedOutput: tool.log.BufferedFileOutput = (cast tool.log.LogUtils.getOutput(tool.log.BufferedFileOutput) : tool.log.BufferedFileOutput);
        if (bufferedOutput != null) {
            bufferedOutput.saveLogs();
        }
        if (Boot.isInForceRender) {
            return false;
        }
        if (Main.ME != null && !Main.ME.onExit()) {
            return false;
        }
        Api.shutdown();
        return true;
    }

    public function forceRender(): Void {
        Boot.isInForceRender = true;
        hxd.Timer.update();
        this.s2d.setElapsedTime(hxd.Timer.dt);
        h3d.Engine.CURRENT.render(this);
        var realLoop: (Void -> Void) = hxd.System.getCurrentLoop();
        hxd.System.setLoop(null);
        hxd.System.mainLoop();
        hxd.System.setLoop(realLoop);
        Boot.isInForceRender = false;
    }

    public static function __anon_6446(s: String): Void {
    }

    public static function __anon_6447(active: Bool): Void {
        if (pr.Game.ME != null) {
            pr.Game.ME.onSteamOverlay(active);
        }
    }

    public static function __anon_6462(): Process {
        for (p in Main.ME.children) {
            if (Std.is(p, Pkg_ui_Process)) {
                p.destroyed = true;
            }
        }
        return new TitleScreen(null);
    }



}

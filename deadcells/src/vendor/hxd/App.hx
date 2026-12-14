package hxd;

private enum __ClosureCtx_4926 {
    Ctx(arg0: Array<Dynamic>, arg1: hxd.App);
}

class App implements h3d.IDrawable {
    public var engine: h3d.Engine;
    public var s3d: h3d.scene.Scene;
    public var s2d: h2d.Scene;
    public var sevents: hxd.SceneEvents;
    public var isDisposed: Bool;

    public function new() {
        var engine: Array<h3d.Engine> = [h3d.Engine.CURRENT];
        if (engine[0] != null) {
            this.engine = engine[0];
            engine[0].onReady = this.setup;
            haxe.Timer.delay(this.setup, 0);
        } else {
            hxd.System.start((__anon_6293).bind(__ClosureCtx_4926.Ctx(engine, this)));
        }
    }

    public static function staticHandler(): Void {
    }

    public function onResize(): Void {
    }

    public function render(e: h3d.Engine): Void {
        this.s3d.render(e);
        this.s2d.render(e);
    }

    public function setup(): Void {
        var initDone: Array<Dynamic> = [false];
        this.engine.onReady = hxd.App.staticHandler;
        this.engine.onResized = () -> {
        if (this.s2d == null) {
            return;
        }
        this.s2d.checkResize();
        var var8: Bool = initDone[0];
        if (var8) {
            this.onResize();
        }
        return;
    };
        this.s3d = new h3d.scene.Scene();
        this.s2d = new h2d.Scene();
        this.sevents = new hxd.SceneEvents(null);
        this.sevents.addScene(this.s2d, null);
        this.sevents.addScene(this.s3d, null);
        this.loadAssets(() -> {
        var var1: Array<Dynamic> = initDone;
        var1[0] = true;
        this.init();
        hxd.Timer.skip();
        this.mainLoop();
        hxd.System.setLoop(this.mainLoop);
        hxd.Key.initialize();
        return;
    });
    }

    public function loadAssets(onLoaded: (Void -> Void)): Void {
        onLoaded();
    }

    public function init(): Void {
    }

    public function mainLoop(): Void {
        hxd.Timer.update();
        this.sevents.checkEvents();
        if (this.isDisposed) {
            return;
        }
        this.update(hxd.Timer.dt);
        if (this.isDisposed) {
            return;
        }
        var dt: Float = hxd.Timer.dt;
        this.s2d.setElapsedTime(dt);
        this.s3d.setElapsedTime(dt);
        this.engine.render(this);
    }

    public function update(dt: Float): Void {
    }

    public static function __anon_6293(engine: __ClosureCtx_4926): Void {
        var var1: hxd.App = (switch (engine) { case __ClosureCtx_4926.Ctx(_, __param): __param; });
        var var2: Array<Dynamic> = (switch (engine) { case __ClosureCtx_4926.Ctx(__param, _): __param; });
        var engine2: h3d.Engine = new h3d.Engine();
        var2[0] = engine2;
        var1.engine = engine2;
        (switch (engine) { case __ClosureCtx_4926.Ctx(__param, _): __param; })[0].onReady = (switch (engine) { case __ClosureCtx_4926.Ctx(_, __param): __param; }).setup;
        (switch (engine) { case __ClosureCtx_4926.Ctx(__param, _): __param; })[0].init();
    }
}

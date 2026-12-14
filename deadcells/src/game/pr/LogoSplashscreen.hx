// This file has been completely decompiled.
package pr;

import libs.Process;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_20480 {
    Ctx(arg0: Float, arg1: pr.LogoSplashscreen);
}

class LogoSplashscreen extends Process {
    public static var BG: Int = 1184281;

    public var controller: tool.Controller.ControllerAccess;
    public var bg: h2d.Bitmap;
    public var ready: Bool;
    public var nextWhenReady: Bool;
    public var secondLogo: Bool;
    public var logoMT: h2d.Bitmap;
    public var logoEvilEmpire: h2d.Bitmap;
    public var delay: Float;
    public var heightOffset: Int;
    public var tween: Tween;
    public var frame: Int;

    public function new(delay: Float = 1.4) {
        this.frame = 0;
        this.tween = null;
        this.heightOffset = 250;
        this.delay = 0.0;
        this.logoEvilEmpire = null;
        this.logoMT = null;
        this.secondLogo = false;
        this.nextWhenReady = false;
        this.ready = false;
        super(null);
        this.delay = delay;
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MAIN);
        this.controller = Boot.ME.controller.createAccess("titleScreen", null);
        this.bg = new h2d.Bitmap(h2d.Tile.fromColor(pr.LogoSplashscreen.BG, null, null, null, null), this.root);
        this.bg.smooth = true;
        this.logoMT = new h2d.Bitmap((cast hxd.Res.get_loader().loadCache("mtwin.png", hxd.res.Image) : hxd.res.Image).toTile(), this.root);
        this.logoEvilEmpire = new h2d.Bitmap((cast hxd.Res.get_loader().loadCache("eeLogo.png", hxd.res.Image) : hxd.res.Image).toTile(), this.root);
        this.logoEvilEmpire.alpha = 0.0;
        this.delayer.addS(null, function() {
        if (this.ready) {
            this.next(null);
        } else {
            this.nextWhenReady = true;
        }
    }, delay);
        this.onResize();
    }

    public override function onResize(): Void {
        var processHeight: Int;
        var processWidth: Int;
        super.onResize();
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            processHeight = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            processHeight = hxd.Window.getInstance().get_height();
        }
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            processWidth = Process.CUSTOM_STAGE_WIDTH;
        } else {
            processWidth = hxd.Window.getInstance().get_width();
        }
        var logoMT2: h2d.Bitmap = this.logoMT;
        var var24: Float = 1.0 / ((this.logoMT.tile.height + this.heightOffset) / processHeight);
        logoMT2.posChanged = true;
        logoMT2.scaleX = var24;
        logoMT2.posChanged = true;
        logoMT2.scaleY = var24;
        var logoEvilEmpire2: h2d.Bitmap = this.logoEvilEmpire;
        var var36: Float = 1.0 / ((this.logoEvilEmpire.tile.height + this.heightOffset) / processHeight);
        logoEvilEmpire2.posChanged = true;
        logoEvilEmpire2.scaleX = var36;
        logoEvilEmpire2.posChanged = true;
        logoEvilEmpire2.scaleY = var36;
        var bg2: h2d.Bitmap = this.bg;
        bg2.posChanged = true;
        bg2.scaleX = processWidth;
        var bg3: h2d.Bitmap = this.bg;
        bg3.posChanged = true;
        bg3.scaleY = processHeight;
        var logoMT3: h2d.Bitmap = this.logoMT;
        logoMT3.posChanged = true;
        logoMT3.x = processWidth / 2.0 - this.logoMT.tile.width * this.logoMT.scaleX / 2.0;
        var logoMT4: h2d.Bitmap = this.logoMT;
        logoMT4.posChanged = true;
        logoMT4.y = processHeight / 2.0 - this.logoMT.tile.height * this.logoMT.scaleY / 2.0;
        var logoEvilEmpire3: h2d.Bitmap = this.logoEvilEmpire;
        logoEvilEmpire3.posChanged = true;
        logoEvilEmpire3.x = processWidth / 2.0 - this.logoEvilEmpire.tile.width * this.logoEvilEmpire.scaleX / 2.0;
        var logoEvilEmpire4: h2d.Bitmap = this.logoEvilEmpire;
        logoEvilEmpire4.posChanged = true;
        logoEvilEmpire4.y = processHeight / 2.0 - this.logoEvilEmpire.tile.height * this.logoEvilEmpire.scaleY / 2.0;
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.logoMT != null) {
            this.logoMT.tile.dispose();
            this.logoMT = null;
        }
        if (this.logoEvilEmpire != null) {
            this.logoEvilEmpire.tile.dispose();
            this.logoEvilEmpire = null;
        }
    }

    public function displaySecondLogo(): Void {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var tweenDuration: Float = 0.5;
        var tw2: Tweenie = this.tw;
        var var5: (Void -> Dynamic) = () -> this.logoMT.alpha;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (_setV) -> this.logoMT.alpha = cast(_setV, Float);
        var8 = var7;
        var _tween: Tween = tw2.create_(var6, var8, cast 1, 0.0, TType.TEaseOut, 500.0);
        this.tween = _tween.end((__anon_34262).bind(__ClosureCtx_20480.Ctx(tweenDuration, this)));
    }

    public function displaySecondLogoInstant(): Void {
        if (this.tween != null) {
            this.tween.endWithoutCallbacks();
        }
        this.logoEvilEmpire.alpha = 1.0;
        this.onResize();
        this.secondLogo = true;
        this.delayer.addS(null, function() {
        if (this.ready) {
            this.next(null);
        } else {
            this.nextWhenReady = true;
        }
    }, 0.1);
    }

    public function next(manual: Null<Bool> = false): Void {
        if (!this.secondLogo) {
            if (cast(manual, Bool)) {
                this.displaySecondLogoInstant();
            } else {
                this.displaySecondLogo();
            }
            this.nextWhenReady = false;
            return;
        }
        if (!this.ready) {
            return;
        }
        this.ready = false;
        this.controller.manualLock = true;
        this.nextProcess();
    }

    public override function update(): Void {
        var var49: Int;
        var var57: Bool;
        var var61: Int;
        var var17: Bool;
        var var73: Int;
        var var19: Bool;
        var var83: Bool;
        super.update();
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[14]) && !parent2.padIsPressed(parent2.get_bindings().padB[14]) && !parent2.padIsPressed(parent2.get_bindings().padC[14])) {
                var49 = parent2.get_bindings().primary[14];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var49 >= 0) {
                    var57 = hxd.Key.isPressed(var49);
                } else {
                    var57 = false;
                }
                if (!var57) {
                    var61 = parent2.get_bindings().secondary[14];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var61 >= 0) {
                        var17 = hxd.Key.isPressed(var61);
                    } else {
                        var17 = false;
                    }
                } else {
                    var17 = true;
                }
                if (!var17) {
                    var73 = parent2.get_bindings().third[14];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var73 >= 0) {
                        var19 = hxd.Key.isPressed(var73);
                    } else {
                        var19 = false;
                    }
                    var83 = var19;
                } else {
                    var83 = true;
                }
            } else {
                var83 = true;
            }
        } else {
            var83 = false;
        }
        if (var83) {
            this.next(true);
        }
        if (!this.ready) {
            this.frame++;
            if (this.frame != 1) {
                if (this.frame == 3) {
                    Assets.preInit();
                } else {
                    if (this.frame > 3) {
                        this.ready = true;
                        if (this.nextWhenReady) {
                            this.next(null);
                        }
                    }
                }
            }
        }
    }

    public dynamic function nextProcess(): Void {
    }

    public static function __anon_34262(tweenDuration: __ClosureCtx_20480): Void {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        (switch (tweenDuration) { case __ClosureCtx_20480.Ctx(_, __param): __param; }).onResize();
        var tw2: Tweenie = (switch (tweenDuration) { case __ClosureCtx_20480.Ctx(_, __param): __param; }).tw;
        var var5: (Void -> Dynamic) = () -> (switch (tweenDuration) { case __ClosureCtx_20480.Ctx(_, __param): __param; }).logoEvilEmpire.alpha;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (this_) -> (switch (tweenDuration) { case __ClosureCtx_20480.Ctx(_, __param): __param; }).logoEvilEmpire.alpha = cast(this_, Float);
        var8 = var7;
        var _tween: Tween = tw2.create_(var6, var8, cast 0, 1.0, TType.TEaseIn, 500.0);
        (switch (tweenDuration) { case __ClosureCtx_20480.Ctx(_, __param): __param; }).tween = _tween.end(function() {
        (switch (tweenDuration) { case __ClosureCtx_20480.Ctx(_, __param): __param; }).secondLogo = true;
        (switch (tweenDuration) { case __ClosureCtx_20480.Ctx(_, __param): __param; }).delayer.addS(null, function() {
        if ((switch (tweenDuration) { case __ClosureCtx_20480.Ctx(_, __param): __param; }).ready) {
            (switch (tweenDuration) { case __ClosureCtx_20480.Ctx(_, __param): __param; }).next(null);
        } else {
            (switch (tweenDuration) { case __ClosureCtx_20480.Ctx(_, __param): __param; }).nextWhenReady = true;
        }
        }, (switch (tweenDuration) { case __ClosureCtx_20480.Ctx(_, __param): __param; }).delay + (switch (tweenDuration) { case __ClosureCtx_20480.Ctx(__param, _): __param; }));
    });
    }
}

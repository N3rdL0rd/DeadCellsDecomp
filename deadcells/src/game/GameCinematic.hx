// This file has been completely decompiled.
import level.LevelMap;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.Saying;
import ui.SpeedrunPopUp;
import libs.Process;
import libs.data.GetText;
import libs.misc.Cinematic;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Answering;
import ui.ControlLabel;
import ui.Text;

enum __ClosureCtx_5491 {
    Ctx(arg0: ((Float) -> Void), arg1: Float, arg2: Array<Float>);
}

enum __ClosureCtx_5497 {
    Ctx(arg0: Entity, arg1: Float, arg2: Bool, arg3: Float, arg4: Int, arg5: Array<Float>);
}

enum __ClosureCtx_5499 {
    Ctx(arg0: Entity, arg1: Null<Int>, arg2: (Void -> Void), arg3: Int, arg4: GameCinematic);
}

class GameCinematic extends Process {
    public var id: String;
    public var cm: Cinematic;
    public var bars: Float;
    public var topBar: h2d.Bitmap;
    public var bottomBar: h2d.Bitmap;
    public var timeText: Text;
    public var disableShowHUD: Bool;
    public var onSkip: (Void -> Void);
    public var skipFrames: Float;
    public var skipTip: ControlLabel;
    public var allowAutoSkipOption: Bool;
    public var cancellable: Bool;

    public function new() {
        this.cancellable = true;
        this.allowAutoSkipOption = true;
        super(pr.Game.ME);
        this.onSkip = null;
        this.disableShowHUD = false;
        this.id = "unknown";
        if (pr.Game.ME.curCine != null && pr.Game.ME.curCine.cancellable) {
            pr.Game.ME.curCine.destroyed = true;
        }
        pr.Game.ME.curCine = this;
        pr.Game.ME.log.clearAll();
        pr.Game.ME.hud.hide(null);
        var h: en.Hero = pr.Game.ME.hero;
        if (h != null) {
            h.clearFocus();
            h.cancelTuto();
            h.removeAllAffects(0);
            h.onInvisibilityBreakingAction();
            h.interruptHeroSkills();
            if (h.spr != null) {
                h.spr.get_anim().stopWithStateAnims();
            }
        }
        this.cm = new Cinematic(60);
        if (pr.Game.ME.curLevel != null) {
            for (e in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 32068) : Array<en.Mob>)) {
                if (Std.is(e, en.pet.PetMob)) {
                    continue;
                }
                e.interruptSkills();
            }
            for (e1 in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 1428) : Array<en.Bullet>)) {
                if (e1.destroyOnCinematic) {
                    e1.destroy();
                }
            }
        }
        var t: h2d.Tile = h2d.Tile.fromColor(0, 1, 1, cast 1, null);
        this.bars = 0.0;
        this.topBar = new h2d.Bitmap(t, null);
        if (Main.ME.options.debug != null && cast(Main.ME.options.debug.hideCineBars, Bool) || ui.Console.ME.flags.exists("hideCineBars")) {
            this.topBar.set_visible(false);
        }
        Main.ME.root.addChildAt(this.topBar, Const.ROOT_DP_CINE_BARS);
        this.bottomBar = new h2d.Bitmap(t, null);
        if (Main.ME.options.debug != null && cast(Main.ME.options.debug.hideCineBars, Bool) || ui.Console.ME.flags.exists("hideCineBars")) {
            this.bottomBar.set_visible(false);
        }
        Main.ME.root.addChildAt(this.bottomBar, Const.ROOT_DP_CINE_BARS);
        var tw2: Tweenie = this.tw;
        var var46: (Void -> Dynamic) = () -> this.bars;
        var var47: (Void -> Float);
        if (var46 == null) {
            var47 = null;
        } else {
            var47 = () -> cast(var46(), Float);
        }
        var var48: ((Dynamic) -> Void) = (_setV) -> this.bars = cast(_setV, Float);
        var var49: ((Float) -> Void);
        var49 = var48;
        var _tween: Tween = tw2.create_(var47, var49, cast 0, 1.0, TType.TEaseOut, 400.0);
        this.onResize();
        var cd2: Cooldown = this.cd;
        var var164: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
        var var57: CdInst = cd2._getCdObject(37748736);
        if (var57 != null && var164 < var57.frames && false) {
        } else {
            if (var164 <= 0.0) {
                if (var57 != null) {
                    cd2.cdList.remove(var57);
                    var57.frames = 0.0;
                    var57.cb = null;
                    cd2.fastCheck.remove(var57.k);
                }
            } else {
                cd2.fastCheck.set(37748736, true);
                if (var57 != null) {
                    var57.frames = var164;
                } else {
                    cd2.cdList.push(new CdInst(37748736, var164));
                }
            }
            if (null != null) {
                if (var164 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var var185: CdInst;
                    var185 = cd2._getCdObject(37748736);
                    if (var185 == null) {
                        throw 'cannot bind onComplete(${37748736}): cooldown ${37748736} isn\'t running';
                    }
                    var185.cb = null;
                }
            }
        }
    }

    public function closeAllSays(): Void {
        for (e in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 38538) : Array<Entity>)) {
            e.closeSay();
        }
    }

    public function disableBars(): Void {
        var tw2: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.bars;
        var var4: (Void -> Float);
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.bars = cast(_setV, Float);
        var var6: ((Float) -> Void);
        var6 = var5;
        tw2.terminate_(var4, var6, false);
        this.topBar.set_visible(this.bottomBar.set_visible(false));
        if (this.timeText != null) {
            var tw3: Tweenie = this.tw;
            var var22: (Void -> Dynamic) = () -> this.timeText.alpha;
            var var23: (Void -> Float);
            if (var22 == null) {
                var23 = null;
            } else {
                var23 = () -> cast(var22(), Float);
            }
            var var24: ((Dynamic) -> Void) = (_setV) -> this.timeText.alpha = cast(_setV, Float);
            var var25: ((Float) -> Void);
            var25 = var24;
            var _tween: Tween = Tweenie.inlineL357(tw3, var23, var25, null, 0.0, 200.0);
        }
    }

    public function hideBars(cb: (Void -> Void)): Void {
        if (this.bars <= 0.0 && cb != null) {
            cb();
            return;
        }
        if (this.bars > 0.0) {
            var var10: (Void -> Dynamic);
            var10 = function(): Dynamic { return this.bars; };
            var var11: (Void -> Float);
            if (var10 == null) {
                var11 = null;
            } else {
                var11 = function(): Float { return cast(var10(), Float); };
            }
            var var12: ((Dynamic) -> Void);
            var12 = function(_setV): Void { this.bars = cast(_setV, Float); };
            var var13: ((Float) -> Void);
            var13 = var12;
            var tw: Tween;
            tw = Main.ME.tw.create_(var11, var13, null, 0.0, TType.TEaseIn, 600.0);
            var t: Tween;
            t = tw.update(this.updateBars);
            if (cb != null) {
                t.end(cb);
            }
        }
    }

    public function showGameTime(): Void {
        this.delayer.addS(null, function() {
        var var47: Int;
        var var64: Int;
        var var33: (Void -> Float);
        var var35: ((Float) -> Void);
        var var5: Null<Bool> = Main.ME.options.displayMilliseconds;
        if (var5 == null) {
            var5 = false;
        }
        this.timeText = Assets.makeText(GetText.inlineL113(Lang.t, "{Temps total de la partie@ST}\n::time::", { _time: Lang.ftime(pr.Game.ME.data.gameTimeS, false, var5) }), null, null, null);
        var arg0TimeText: Text = this.timeText;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var47 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var47 = hxd.Window.getInstance().get_height();
        }
        var var49: Float = var47 * 0.95;
        var var54: Int = Std.int(var49 - this.timeText.get_textHeight() * 0.5);
        arg0TimeText.posChanged = true;
        arg0TimeText.x = 0.0;
        arg0TimeText.posChanged = true;
        arg0TimeText.y = var54;
        var arg0TimeText2: Text = this.timeText;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var64 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var64 = hxd.Window.getInstance().get_width();
        }
        arg0TimeText2.maxWidthWanted = var64;
        arg0TimeText2.onResize();
        this.timeText.set_textAlign(h2d.Align.Center);
        Main.ME.root.addChildAt(this.timeText, Const.ROOT_DP_MAX);
        var arg0Tw: Tweenie = this.tw;
        var var32: (Void -> Dynamic) = () -> this.timeText.alpha;
        if (var32 == null) {
            var33 = null;
        } else {
            var33 = () -> cast(var32(), Float);
        }
        var var34: ((Dynamic) -> Void) = (_setV) -> this.timeText.alpha = cast(_setV, Float);
        var35 = var34;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var33, var35, cast 0, 1.0, 200.0);
    }, 0.5);
    }

    public function checkForSpeedrun(onEnd: (Void -> Void)): Void {
        if (Main.ME.options.speedrunMode && Main.ME.user != null && Main.ME.user.userStats != null && Main.ME.user.userStats.speedrunData != null) {
            new SpeedrunPopUp(onEnd);
        } else {
            onEnd();
        }
    }

    public override function toString(): String {
        return "GameCinematic(" + Std.string(Type.getClass(this)) + ")";
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (pr.Game.ME.curCine == this) {
            pr.Game.ME.curCine = null;
        }
        if (this.timeText != null) {
            var timeText2: Text = this.timeText;
            if (timeText2 != null && timeText2.parent != null) {
                timeText2.parent.removeChild(timeText2);
            }
        }
        if (this.skipTip != null) {
            var skipTip2: ControlLabel = this.skipTip;
            if (skipTip2 != null && skipTip2.parent != null) {
                skipTip2.parent.removeChild(skipTip2);
            }
            this.skipTip = null;
        }
        if (pr.Game.ME.destroyed) {
            var topBar2: h2d.Bitmap = this.topBar;
            if (topBar2 != null && topBar2.parent != null) {
                topBar2.parent.removeChild(topBar2);
            }
            var bottomBar2: h2d.Bitmap = this.bottomBar;
            if (bottomBar2 != null && bottomBar2.parent != null) {
                bottomBar2.parent.removeChild(bottomBar2);
            }
        } else {
            this.hideBars(function() {
        var arg0TopBar: h2d.Bitmap = this.topBar;
        if (arg0TopBar != null && arg0TopBar.parent != null) {
            arg0TopBar.parent.removeChild(arg0TopBar);
        }
        var arg0BottomBar: h2d.Bitmap = this.bottomBar;
        if (arg0BottomBar != null && arg0BottomBar.parent != null) {
            arg0BottomBar.parent.removeChild(arg0BottomBar);
        }
        if (pr.Game.ME != null && !pr.Game.ME.hasCinematic() && !this.disableShowHUD && !pr.Game.ME.paused) {
            pr.Game.ME.hud.show(null);
        }
    });
        }
        this.cm.destroy();
    }

    public function signal(id: String): Void {
        this.cm.signal(id);
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.skipTip != null) {
            var skipTip2: ControlLabel = this.skipTip;
            if (skipTip2 != null && skipTip2.parent != null) {
                skipTip2.parent.removeChild(skipTip2);
            }
            this.skipTip = null;
        }
        if (this.timeText != null) {
            var timeText2: Text = this.timeText;
            var var19: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var19 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var19 = hxd.Window.getInstance().get_height();
            }
            var var20: Float = var19 * 0.95;
            var var25: Int = Std.int(var20 - this.timeText.get_textHeight() * 0.5);
            timeText2.posChanged = true;
            timeText2.x = 0.0;
            timeText2.posChanged = true;
            timeText2.y = var25;
            var timeText3: Text = this.timeText;
            var var34: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var34 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var34 = hxd.Window.getInstance().get_width();
            }
            timeText3.maxWidthWanted = var34;
            timeText3.onResize();
            this.timeText.onResize();
        }
    }

    public function repeat(cb: ((Float) -> Void), totalDurationS: Float, freqS: Float): Void {
        var v: Float = 0.0;
        var var36: hl.Bytes = new hl.Bytes(8);
        var framesToSec2: Float = pr.Game.ME.framesToSec(pr.Game.ME.ftime);
        var36.setF64(0 << 3, framesToSec2);
        var last: Array<Float> = cast hl.types.ArrayBase.allocF64(var36, 1);
        var tw2: Tweenie = this.tw;
        var var16: (Void -> Dynamic) = () -> v;
        var var17: (Void -> Float);
        if (var16 == null) {
            var17 = null;
        } else {
            var17 = () -> cast(var16(), Float);
        }
        var var18: ((Dynamic) -> Void) = (_setV) -> v = cast(_setV, Float);
        var var19: ((Float) -> Void);
        var19 = var18;
        var _tween: Tween = Tweenie.inlineL357(tw2, var17, var19, cast 0, 1.0, totalDurationS * 1000.0);
        var var26: (Void -> Void) = () -> cb(0.0);
        var var27: (Void -> Void) = () -> cb(1.0);
        _tween.start(var26).updateT((__lam0: Float) -> __anon_8282(__ClosureCtx_5491.Ctx(cb, freqS, last), __lam0)).end(var27);
    }

    public function heroWalkUntilEntity(h: en.Hero, e: Entity, distPx: Float = 0.0, timeLimitS: Float = 2.0, onEnd: (Void -> Void)): Void {
        if (h.collisionMode == CollisionMode.Ladder || h.collisionMode == CollisionMode.WallGrab) {
            throw "game cinematic cannot be launch when the hero is climbing";
        }
        var var15: hl.Bytes = new hl.Bytes(24);
        var15.setF64(0 << 3, (e.cx + e.xr) * 24.0 - distPx);
        var var55: Int = 0 + 1;
        var15.setF64(var55 << 3, (e.cx + e.xr) * 24.0 + distPx);
        var15.setF64(var55 + 1 << 3, (e.cx + e.xr) * 24.0);
        var dh: tool.DecisionHelper = new tool.DecisionHelper(cast hl.types.ArrayBase.allocF64(var15, 3));
        var lMap: LevelMap = h._level.map;
        var cy: Int = h.cy;
        var dhElementsCount: Int = dh.elementsCount;
        var var19: Float;
        for (var24 in 0...dhElementsCount) {
            var var135: Bool;
            if (!dh.all[var24].out) {
                var item2: Float;
                item2 = cast(dh.all[var24].item, Float);
                var var25: Int;
                var25 = Std.int(item2 / 24.0);
                var19 = (item2 - var25 * 24) / 24.0;
                var var36: Bool;
                if (!(var25 < 0 || var25 >= lMap.wid || cy < 0 || cy >= lMap.hei || lMap.collisions[var25 + cy * lMap.wid] & 1 != 0)) {
                    var var99: Int;
                    var99 = (var19 > 0.5 ? var25 + 1 : var25 - 1);
                    var36 = var99 < 0 || var99 >= lMap.wid || cy < 0 || cy >= lMap.hei || lMap.collisions[var99 + cy * lMap.wid] & 1 != 0;
                } else {
                    var36 = true;
                }
                if (!var36) {
                    var135 = !(var25 < 0 || var25 >= lMap.wid || cy + 1 < 0 || cy + 1 >= lMap.hei || lMap.collisions[var25 + (cy + 1) * lMap.wid] & 1 != 0);
                } else {
                    var135 = true;
                }
            } else {
                var135 = false;
            }
            if (var135) {
                dh.all[var24].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var146 in 0...dhElementsCount2) {
            if (!dh.all[var146].out) {
                var var155: tool.DecisionHelper.DecisionElement;
                var155 = dh.all[var146];
                var score2: Float;
                score2 = var155.score;
                var19 = cast(dh.all[var146].item, Float);
                var155.score = score2 + (Math.abs(Math.abs(var19 - (e.cx + e.xr) * 24.0) - distPx) * -1.0 + Math.abs((h.cx + h.xr) * 24.0 - var19) * -0.5);
            }
        }
        var v: Null<Float> = dh.getBest();
        if (v == null) {
            this.cm.signal("walk");
            return;
        }
        var dir: Null<Int> = null;
        var var187: Float = cast(v, Float);
        var19 = (e.cx + e.xr) * 24.0;
        if (var19 < var187) {
            dir = -1;
        } else {
            if (cast(v, Float) < (e.cx + e.xr) * 24.0) {
                dir = 1;
            }
        }
        this.heroWalkUntil(h, cast(v, Float), dir, timeLimitS, onEnd);
    }

    public function heroWalkUntil(h: en.Hero, px: Float, dir: Null<Int>, timeLimitS: Float = 2.0, onEnd: (Void -> Void)): Void {
        if (h.collisionMode == CollisionMode.Ladder || h.collisionMode == CollisionMode.WallGrab) {
            throw "game cinematic cannot be launch when the hero is climbing";
        }
        var var24: Float = (h.cx + h.xr) * 24.0 - px;
        var spdMul: Float = ((var24 < 0.0 ? -var24 : var24) >= 36.0 ? 1.5 : 1.0);
        this.walkUntil(h, px, dir, h.runSpd * spdMul, spdMul <= 1.0, timeLimitS, onEnd);
    }

    public function walkUntil(e: Entity, px: Float, dir: Null<Int>, spd: Float, walking: Bool, timeLimitS: Float = 2.0, onEnd: (Void -> Void)): Void {
        var px1: Int = Std.int(px);
        var var29: Int = (((e.cx + e.xr) * 24.0 < px1 ? 1 : -1) >= 0 ? 1 : -1);
        if (e.onDirChange != null && e.dir != var29) {
            e.onDirChange(var29);
        }
        e.dir = var29;
        var frames: Array<Float> = [0.0];
        super.createChildProcess((__lam0: Process) -> __anon_8300(__ClosureCtx_5497.Ctx(e, spd, walking, timeLimitS, px1, frames), __lam0), (__lam0: Process) -> __anon_8301(__ClosureCtx_5499.Ctx(e, dir, onEnd, px1, this), __lam0), null);
    }

    public function heroPlayAnim(h: en.Hero, animId: String): Void {
        h.spr.get_anim().play(animId, null, null).onEnd(() -> this.cm.signal("heroAnim"));
    }

    public function updateBars(): Void {
        var topBar2: h2d.Bitmap = this.topBar;
        var var12: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var12 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var12 = hxd.Window.getInstance().get_width();
        }
        topBar2.posChanged = true;
        topBar2.scaleX = var12;
        var topBar3: h2d.Bitmap = this.topBar;
        var var18: Int;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var18 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var18 = hxd.Window.getInstance().get_height();
        }
        topBar3.posChanged = true;
        topBar3.scaleY = var18 * 0.1 * this.bars;
        var bottomBar2: h2d.Bitmap = this.bottomBar;
        bottomBar2.posChanged = true;
        bottomBar2.scaleX = this.topBar.scaleX;
        var bottomBar3: h2d.Bitmap = this.bottomBar;
        bottomBar3.posChanged = true;
        bottomBar3.scaleY = this.topBar.scaleY;
        var bottomBar4: h2d.Bitmap = this.bottomBar;
        var var37: Int;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var37 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var37 = hxd.Window.getInstance().get_height();
        }
        bottomBar4.posChanged = true;
        bottomBar4.y = var37 - this.bottomBar.scaleY;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.updateBars();
        if (this.skipTip != null) {
            var skipTip2: ControlLabel = this.skipTip;
            var var17: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var17 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var17 = hxd.Window.getInstance().get_width();
            }
            var var18: Float = var17 * 0.95;
            var var21: Int = Std.int(var18) - this.skipTip.get_outerWidth();
            var pixelScale2: Int = Std.int(Main.ME.pixelScale);
            skipTip2.posChanged = true;
            skipTip2.x = var21 - pixelScale2;
            var skipTip3: ControlLabel = this.skipTip;
            var var29: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var29 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var29 = hxd.Window.getInstance().get_height();
            }
            var var33: Float = var29 * 0.95;
            var var37: Int = Std.int(var33) - this.skipTip.get_outerHeight();
            var pixelScale3: Int = Std.int(Main.ME.pixelScale);
            skipTip3.posChanged = true;
            skipTip3.y = var37 - pixelScale3;
        }
    }

    public override function update(): Void {
        super.update();
        this.cm.update(this.tmod);
        if (Main.ME.options.skipCinematics && this.onSkip != null && this.allowAutoSkipOption) {
            this.onSkip();
            this.destroyed = true;
        }
        if (pr.Game.ME.controller != null) {
            var t: Float;
            if (this.onSkip != null) {
                if (this.skipTip == null && !ui.Console.ME.flags.exists(ui.Console.HIDE_UI)) {
                    this.skipTip = new ControlLabel([16], GetText.inlineL113(Lang.t, "::key::(MAINTENU) Passer", { _key: "" }), false, null, false, null);
                    this.skipTip.alpha = 0.4;
                    Main.ME.root.addChildAt(this.skipTip, Const.ROOT_DP_MAX);
                }
                var controller4: tool.Controller.ControllerAccess;
                controller4 = pr.Game.ME.controller;
                var var164: Bool;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    var parent2: tool.Controller;
                    parent2 = controller4.parent;
                    if (!parent2.padIsDown(parent2.get_bindings().padA[16]) && !parent2.padIsDown(parent2.get_bindings().padB[16]) && !parent2.padIsDown(parent2.get_bindings().padC[16])) {
                        var var130: Int;
                        var130 = parent2.get_bindings().primary[16];
                        var var138: Bool;
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var130 >= 0) {
                            var138 = hxd.Key.isDown(var130);
                        } else {
                            var138 = false;
                        }
                        var var38: Bool;
                        if (!var138) {
                            var var142: Int;
                            var142 = parent2.get_bindings().secondary[16];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var142 >= 0) {
                                var38 = hxd.Key.isDown(var142);
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = true;
                        }
                        if (!var38) {
                            var var154: Int;
                            var154 = parent2.get_bindings().third[16];
                            var var40: Bool;
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var154 >= 0) {
                                var40 = hxd.Key.isDown(var154);
                            } else {
                                var40 = false;
                            }
                            var164 = var40;
                        } else {
                            var164 = true;
                        }
                    } else {
                        var164 = true;
                    }
                } else {
                    var164 = false;
                }
                if (var164) {
                    this.skipFrames += this.tmod;
                    t = 48.0;
                    if (pr.Game.ME.hero != null) {
                        pr.Game.ME.curLevel.fx.longPress(pr.Game.ME.hero, 0.15, this.skipFrames / t, 33023);
                    }
                    if (this.skipFrames >= t) {
                        this.onSkip();
                        this.destroyed = true;
                    }
                } else {
                    this.skipFrames = 0.0;
                }
            }
            if (Answering.CURRENT != null) {
                var answer: Answering;
                answer = Answering.CURRENT;
                var controller5: tool.Controller.ControllerAccess;
                controller5 = pr.Game.ME.controller;
                var var268: Bool;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    var parent3: tool.Controller;
                    parent3 = controller5.parent;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[11]) && !parent3.padIsPressed(parent3.get_bindings().padB[11]) && !parent3.padIsPressed(parent3.get_bindings().padC[11])) {
                        var var229: Int;
                        var229 = parent3.get_bindings().primary[11];
                        var var239: Bool;
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var229 >= 0) {
                            var239 = hxd.Key.isPressed(var229);
                        } else {
                            var239 = false;
                        }
                        var var253: Bool;
                        if (!var239) {
                            var var243: Int;
                            var243 = parent3.get_bindings().secondary[11];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var243 >= 0) {
                                var253 = hxd.Key.isPressed(var243);
                            } else {
                                var253 = false;
                            }
                        } else {
                            var253 = true;
                        }
                        if (!var253) {
                            var var257: Int;
                            var257 = parent3.get_bindings().third[11];
                            var var267: Bool;
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var257 >= 0) {
                                var267 = hxd.Key.isPressed(var257);
                            } else {
                                var267 = false;
                            }
                            var268 = var267;
                        } else {
                            var268 = true;
                        }
                    } else {
                        var268 = true;
                    }
                } else {
                    var268 = false;
                }
                if (var268) {
                    answer.selectYes();
                } else {
                    var controller2: tool.Controller.ControllerAccess;
                    controller2 = pr.Game.ME.controller;
                    var var351: Bool;
                    if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                        var parent4: tool.Controller;
                        parent4 = controller2.parent;
                        if (!parent4.padIsPressed(parent4.get_bindings().padA[13]) && !parent4.padIsPressed(parent4.get_bindings().padB[13]) && !parent4.padIsPressed(parent4.get_bindings().padC[13])) {
                            var var314: Int;
                            var314 = parent4.get_bindings().primary[13];
                            var var324: Bool;
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var314 >= 0) {
                                var324 = hxd.Key.isPressed(var314);
                            } else {
                                var324 = false;
                            }
                            var var337: Bool;
                            if (!var324) {
                                var var328: Int;
                                var328 = parent4.get_bindings().secondary[13];
                                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var328 >= 0) {
                                    var337 = hxd.Key.isPressed(var328);
                                } else {
                                    var337 = false;
                                }
                            } else {
                                var337 = true;
                            }
                            if (!var337) {
                                var var341: Int;
                                var341 = parent4.get_bindings().third[13];
                                var var49: Bool;
                                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var341 >= 0) {
                                    var49 = hxd.Key.isPressed(var341);
                                } else {
                                    var49 = false;
                                }
                                var351 = var49;
                            } else {
                                var351 = true;
                            }
                        } else {
                            var351 = true;
                        }
                    } else {
                        var351 = false;
                    }
                    if (var351) {
                        answer.selectNo();
                    } else {
                        var controller3: tool.Controller.ControllerAccess;
                        controller3 = pr.Game.ME.controller;
                        var var434: Bool;
                        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                            var parent5: tool.Controller;
                            parent5 = controller3.parent;
                            if (!parent5.padIsPressed(parent5.get_bindings().padA[14]) && !parent5.padIsPressed(parent5.get_bindings().padB[14]) && !parent5.padIsPressed(parent5.get_bindings().padC[14])) {
                                var var397: Int;
                                var397 = parent5.get_bindings().primary[14];
                                var var407: Bool;
                                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var397 >= 0) {
                                    var407 = hxd.Key.isPressed(var397);
                                } else {
                                    var407 = false;
                                }
                                var var420: Bool;
                                if (!var407) {
                                    var var411: Int;
                                    var411 = parent5.get_bindings().secondary[14];
                                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var411 >= 0) {
                                        var420 = hxd.Key.isPressed(var411);
                                    } else {
                                        var420 = false;
                                    }
                                } else {
                                    var420 = true;
                                }
                                if (!var420) {
                                    var var424: Int;
                                    var424 = parent5.get_bindings().third[14];
                                    var var51: Bool;
                                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var424 >= 0) {
                                        var51 = hxd.Key.isPressed(var424);
                                    } else {
                                        var51 = false;
                                    }
                                    var434 = var51;
                                } else {
                                    var434 = true;
                                }
                            } else {
                                var434 = true;
                            }
                        } else {
                            var434 = false;
                        }
                        if (var434 && answer.hasSelection()) {
                            this.cm.signal("next");
                            answer.validate();
                        }
                    }
                }
            } else {
                var var612: Bool;
                if (!this.cd.fastCheck.exists(37748736)) {
                    var controller6: tool.Controller.ControllerAccess;
                    controller6 = pr.Game.ME.controller;
                    var var526: Bool;
                    if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                        var parent6: tool.Controller;
                        parent6 = controller6.parent;
                        if (!parent6.padIsPressed(parent6.get_bindings().padA[14]) && !parent6.padIsPressed(parent6.get_bindings().padB[14]) && !parent6.padIsPressed(parent6.get_bindings().padC[14])) {
                            var var487: Int;
                            var487 = parent6.get_bindings().primary[14];
                            var var497: Bool;
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var487 >= 0) {
                                var497 = hxd.Key.isPressed(var487);
                            } else {
                                var497 = false;
                            }
                            var var511: Bool;
                            if (!var497) {
                                var var501: Int;
                                var501 = parent6.get_bindings().secondary[14];
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var501 >= 0) {
                                    var511 = hxd.Key.isPressed(var501);
                                } else {
                                    var511 = false;
                                }
                            } else {
                                var511 = true;
                            }
                            if (!var511) {
                                var var515: Int;
                                var515 = parent6.get_bindings().third[14];
                                var var525: Bool;
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var515 >= 0) {
                                    var525 = hxd.Key.isPressed(var515);
                                } else {
                                    var525 = false;
                                }
                                var526 = var525;
                            } else {
                                var526 = true;
                            }
                        } else {
                            var526 = true;
                        }
                    } else {
                        var526 = false;
                    }
                    if (!var526) {
                        var controller7: tool.Controller.ControllerAccess;
                        controller7 = pr.Game.ME.controller;
                        if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                            var parent7: tool.Controller;
                            parent7 = controller7.parent;
                            if (!parent7.padIsPressed(parent7.get_bindings().padA[16]) && !parent7.padIsPressed(parent7.get_bindings().padB[16]) && !parent7.padIsPressed(parent7.get_bindings().padC[16])) {
                                var var573: Int;
                                var573 = parent7.get_bindings().primary[16];
                                var var583: Bool;
                                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var573 >= 0) {
                                    var583 = hxd.Key.isPressed(var573);
                                } else {
                                    var583 = false;
                                }
                                var var597: Bool;
                                if (!var583) {
                                    var var587: Int;
                                    var587 = parent7.get_bindings().secondary[16];
                                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var587 >= 0) {
                                        var597 = hxd.Key.isPressed(var587);
                                    } else {
                                        var597 = false;
                                    }
                                } else {
                                    var597 = true;
                                }
                                if (!var597) {
                                    var var601: Int;
                                    var601 = parent7.get_bindings().third[16];
                                    var var611: Bool;
                                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var601 >= 0) {
                                        var611 = hxd.Key.isPressed(var601);
                                    } else {
                                        var611 = false;
                                    }
                                    var612 = var611;
                                } else {
                                    var612 = true;
                                }
                            } else {
                                var612 = true;
                            }
                        } else {
                            var612 = false;
                        }
                    } else {
                        var612 = true;
                    }
                } else {
                    var612 = false;
                }
                if (var612) {
                    var skipped: Int;
                    skipped = 0;
                    for (e in Saying.ALL) {
                        if (!e.destroyed && !(e.charId >= e.chars.length - 1)) {
                            if (e.skip() <= 3.0) {
                                skipped = 2;
                            } else {
                                skipped = 1;
                            }
                            var cd2: Cooldown;
                            cd2 = this.cd;
                            var var641: Float;
                            var641 = Math.ffloor(0.25 * this.cd.baseFps * 1000.0) / 1000.0;
                            var var61: CdInst;
                            var61 = cd2._getCdObject(37748736);
                            if (var61 != null && var641 < var61.frames && false) {
                                continue;
                            }
                            if (var641 <= 0.0) {
                                if (var61 != null) {
                                    cd2.cdList.remove(var61);
                                    var61.frames = 0.0;
                                    var61.cb = null;
                                    cd2.fastCheck.remove(var61.k);
                                }
                            } else {
                                cd2.fastCheck.set(37748736, true);
                                if (var61 != null) {
                                    var61.frames = var641;
                                } else {
                                    cd2.cdList.push(new CdInst(37748736, var641));
                                }
                            }
                            if (null != null) {
                                if (var641 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var var661: CdInst;
                                    var661 = cd2._getCdObject(37748736);
                                    if (var661 == null) {
                                        throw 'cannot bind onComplete(${37748736}): cooldown ${37748736} isn\'t running';
                                    }
                                    var661.cb = null;
                                }
                            }
                        }
                    }
                    if (skipped == 0 || skipped >= 2) {
                        var var687: Bool;
                        if (pr.Game.ME.hero != null) {
                            var hero2: en.Hero;
                            hero2 = pr.Game.ME.hero;
                            var687 = hero2.life > 0 && !hero2.destroyed;
                        } else {
                            var687 = false;
                        }
                        if (var687) {
                            var heroCd: tool.Cooldown;
                            heroCd = pr.Game.ME.hero.cd;
                            var var701: Float;
                            var701 = Math.ffloor(0.1 * pr.Game.ME.hero.cd.baseFps * 1000.0) / 1000.0;
                            var get2: tool.Cooldown.CdInst;
                            get2 = heroCd.fastCheck.get(538968064);
                            if (get2 != null && var701 < get2.frames && false) {
                            } else {
                                if (var701 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        heroCd.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        heroCd.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var701;
                                    } else {
                                        var cdInst: tool.Cooldown.CdInst;
                                        cdInst = new tool.Cooldown.CdInst(538968064, var701);
                                        heroCd.fastCheck.set(538968064, cdInst);
                                        heroCd.cdList.push(cdInst);
                                    }
                                }
                            }
                        }
                        this.cm.signal("next");
                    }
                }
            }
        }
        if (pr.Game.ME.hero != null) {
            if (pr.Game.ME.hero.affects[0].length > 0) {
                pr.Game.ME.hero.removeAllAffects(0);
            }
        }
    }

    public function onExit(): Bool {
        if (this.destroyed) {
            return true;
        }
        if (this.onSkip != null) {
            this.onSkip();
            this.destroyed = true;
            return true;
        }
        return false;
    }

    public static function __anon_8282(cb: __ClosureCtx_5491, freqS: Float): Void {
        if (pr.Game.ME.framesToSec(pr.Game.ME.ftime) - (switch (cb) { case __ClosureCtx_5491.Ctx(_, _, __param): __param; })[0] >= (switch (cb) { case __ClosureCtx_5491.Ctx(_, __param, _): __param; })) {
            (switch (cb) { case __ClosureCtx_5491.Ctx(__param, _, _): __param; })(freqS);
            var framesToSec2: Float = pr.Game.ME.framesToSec(pr.Game.ME.ftime);
            var var25: Array<Float> = (switch (cb) { case __ClosureCtx_5491.Ctx(_, _, __param): __param; });
            var25[0] = framesToSec2;
        }
    }

    public static function __anon_8300(e: __ClosureCtx_5497, spd: Process): Void {
        var dir2: Int = (switch (e) { case __ClosureCtx_5497.Ctx(__param, _, _, _, _, _): __param; }).dir;
        if (dir2 > 0 && ((switch (e) { case __ClosureCtx_5497.Ctx(__param, _, _, _, _, _): __param; }).cx + (switch (e) { case __ClosureCtx_5497.Ctx(__param, _, _, _, _, _): __param; }).xr) * 24.0 >= (switch (e) { case __ClosureCtx_5497.Ctx(_, _, _, _, __param, _): __param; })) {
            spd.destroyed = true;
            return;
        }
        var dir3: Int = (switch (e) { case __ClosureCtx_5497.Ctx(__param, _, _, _, _, _): __param; }).dir;
        if (dir3 < 0) {
            var var38: Float = (switch (e) { case __ClosureCtx_5497.Ctx(__param, _, _, _, _, _): __param; }).cx + (switch (e) { case __ClosureCtx_5497.Ctx(__param, _, _, _, _, _): __param; }).xr;
            if ((switch (e) { case __ClosureCtx_5497.Ctx(_, _, _, _, __param, _): __param; }) >= var38 * 24.0) {
                spd.destroyed = true;
                return;
            }
        }
        var var10: Array<Float> = (switch (e) { case __ClosureCtx_5497.Ctx(_, _, _, _, _, __param): __param; });
        var10[0] = var10[0] + pr.Game.ME.tmod;
        var var53: Float = (switch (e) { case __ClosureCtx_5497.Ctx(_, _, _, _, _, __param): __param; })[0];
        if (var53 >= 60.0 * (switch (e) { case __ClosureCtx_5497.Ctx(_, _, _, __param, _, _): __param; })) {
            spd.destroyed = true;
            return;
        }
        if ((switch (e) { case __ClosureCtx_5497.Ctx(_, _, __param, _, _, _): __param; })) {
            var cd2: tool.Cooldown = (switch (e) { case __ClosureCtx_5497.Ctx(__param, _, _, _, _, _): __param; }).cd;
            var var67: Float = Math.ffloor(3.0 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(222298112);
            if (get2 != null && var67 < get2.frames && false) {
            } else {
                if (var67 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var67;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(222298112, var67);
                        cd2.fastCheck.set(222298112, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        var var86: Float = (switch (e) { case __ClosureCtx_5497.Ctx(__param, _, _, _, _, _): __param; }).dir * (switch (e) { case __ClosureCtx_5497.Ctx(_, __param, _, _, _, _): __param; });
        var var94: Float = 0.85 + 0.15 * Math.sin(pr.Game.ME.ftime * 0.25);
        (switch (e) { case __ClosureCtx_5497.Ctx(__param, _, _, _, _, _): __param; }).dx = var86 * var94;
    }

    public static function __anon_8301(e: __ClosureCtx_5499, dir: Process): Void {
        var cx: Int = Std.int(((switch (e) { case __ClosureCtx_5499.Ctx(_, _, _, __param, _): __param; }) : Int) / 24);
        var xr: Float = ((switch (e) { case __ClosureCtx_5499.Ctx(_, _, _, __param, _): __param; }) - cx * 24) / 24.0;
        (switch (e) { case __ClosureCtx_5499.Ctx(__param, _, _, _, _): __param; }).setPosCase(cx, (switch (e) { case __ClosureCtx_5499.Ctx(__param, _, _, _, _): __param; }).cy, xr, (switch (e) { case __ClosureCtx_5499.Ctx(__param, _, _, _, _): __param; }).yr);
        (switch (e) { case __ClosureCtx_5499.Ctx(__param, _, _, _, _): __param; }).dx = 0.0;
        if ((switch (e) { case __ClosureCtx_5499.Ctx(_, __param, _, _, _): __param; }) != null) {
            var dir2: Null<Int> = (switch (e) { case __ClosureCtx_5499.Ctx(__param, _, _, _, _): __param; }).dir;
            if (dir2 == (switch (e) { case __ClosureCtx_5499.Ctx(_, __param, _, _, _): __param; })) {
                if ((switch (e) { case __ClosureCtx_5499.Ctx(_, _, __param, _, _): __param; }) != null) {
                    (switch (e) { case __ClosureCtx_5499.Ctx(_, _, __param, _, _): __param; })();
                } else {
                    (switch (e) { case __ClosureCtx_5499.Ctx(_, _, _, _, __param): __param; }).cm.signal("walk");
                }
            } else {
                (switch (e) { case __ClosureCtx_5499.Ctx(_, _, _, _, __param): __param; }).delayer.addMs(null, function() {
        var var1: Entity = (switch (e) { case __ClosureCtx_5499.Ctx(__param, _, _, _, _): __param; });
        var var12: Int = (var1.dir * -1 >= 0 ? 1 : -1);
        if (var1.onDirChange != null && var1.dir != var12) {
            var1.onDirChange(var12);
        }
        var1.dir = var12;
        if ((switch (e) { case __ClosureCtx_5499.Ctx(_, _, __param, _, _): __param; }) != null) {
            (switch (e) { case __ClosureCtx_5499.Ctx(_, _, __param, _, _): __param; })();
        } else {
            (switch (e) { case __ClosureCtx_5499.Ctx(_, _, _, _, __param): __param; }).cm.signal("walk");
        }
    }, 100.0);
            }
        } else {
            if ((switch (e) { case __ClosureCtx_5499.Ctx(_, _, __param, _, _): __param; }) != null) {
                (switch (e) { case __ClosureCtx_5499.Ctx(_, _, __param, _, _): __param; })();
            } else {
                (switch (e) { case __ClosureCtx_5499.Ctx(_, _, _, _, __param): __param; }).cm.signal("walk");
            }
        }
    }
}

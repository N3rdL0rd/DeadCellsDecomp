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
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.bars; }, function(_setV: Dynamic): Void { this.bars = cast(_setV, Float); }, cast 0, 1.0, TType.TEaseOut, 400.0);
        this.onResize();
        var cd2: Cooldown = this.cd;
        cd2._setCd(37748736, 0.4 * this.cd.baseFps, false, null);
    }

    public function closeAllSays(): Void {
        for (e in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 38538) : Array<Entity>)) {
            e.closeSay();
        }
    }

    public function disableBars(): Void {
        var tw2: Tweenie = this.tw;

        tw2.terminate_(function(): Dynamic { return this.bars; }, function(_setV: Dynamic): Void { this.bars = cast(_setV, Float); }, false);
        this.topBar.set_visible(this.bottomBar.set_visible(false));
        if (this.timeText != null) {
            var tw3: Tweenie = this.tw;
            var _tween: Tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.timeText.alpha; }, function(_setV: Dynamic): Void { this.timeText.alpha = cast(_setV, Float); }, null, 0.0, 200.0);
        }
    }

    public function hideBars(cb: (Void -> Void)): Void {
        if (this.bars <= 0.0 && cb != null) {
            cb();
            return;
        }
        if (this.bars > 0.0) {
            var tw: Tween = Main.ME.tw.create_(function(): Dynamic { return this.bars; }, function(_setV: Dynamic): Void { this.bars = cast(_setV, Float); }, null, 0.0, TType.TEaseIn, 600.0);
            var t: Tween = tw.update(this.updateBars);
            if (cb != null) {
                t.end(cb);
            }
        }
    }

    public function showGameTime(): Void {
        this.delayer.addS(null, function() {
        var displayMilliseconds: Null<Bool> = Main.ME.options.displayMilliseconds;
        if (displayMilliseconds == null) {
            displayMilliseconds = false;
        }
        this.timeText = Assets.makeText(GetText.inlineL113(Lang.t, "{Temps total de la partie@ST}\n::time::", { _time: Lang.ftime(pr.Game.ME.data.gameTimeS, false, displayMilliseconds) }), null, null, null);
        var t: Text = this.timeText;
        var h: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var y: Float = Std.int(h * 0.95 - this.timeText.get_textHeight() * 0.5);
        t.x = 0.0;
        t.y = y;
        var t2: Text = this.timeText;
        var w: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        t2.maxWidthWanted = w;
        t2.onResize();
        this.timeText.set_textAlign(h2d.Text.Align.Center);
        Main.ME.root.addChildAt(this.timeText, Const.ROOT_DP_MAX);
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.timeText.alpha; }, function(_setV: Dynamic): Void { this.timeText.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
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
            var timeText: Text = this.timeText;
            if (timeText != null && timeText.parent != null) {
                timeText.parent.removeChild(timeText);
            }
        }
        if (this.skipTip != null) {
            var skipTip: ControlLabel = this.skipTip;
            if (skipTip != null && skipTip.parent != null) {
                skipTip.parent.removeChild(skipTip);
            }
            this.skipTip = null;
        }
        if (pr.Game.ME.destroyed) {
            var topBar: h2d.Bitmap = this.topBar;
            if (topBar != null && topBar.parent != null) {
                topBar.parent.removeChild(topBar);
            }
            var bottomBar: h2d.Bitmap = this.bottomBar;
            if (bottomBar != null && bottomBar.parent != null) {
                bottomBar.parent.removeChild(bottomBar);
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
            var skipTip: ControlLabel = this.skipTip;
            if (skipTip != null && skipTip.parent != null) {
                skipTip.parent.removeChild(skipTip);
            }
            this.skipTip = null;
        }
        if (this.timeText != null) {
            var timeText2: Text = this.timeText;
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var value: Float = customStageHeight * 0.95;
            var y: Int = Std.int(value - this.timeText.get_textHeight() * 0.5);
            timeText2.x = 0.0;
            timeText2.y = y;
            var timeText3: Text = this.timeText;
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            timeText3.maxWidthWanted = customStageWidth;
            timeText3.onResize();
            this.timeText.onResize();
        }
    }

    public function repeat(cb: ((Float) -> Void), totalDurationS: Float, freqS: Float): Void {
        var v: Float = 0.0;
        var bytes: hl.Bytes = new hl.Bytes(8);
        var framesToSec: Float = pr.Game.ME.framesToSec(pr.Game.ME.ftime);
        bytes.setF64(0 << 3, framesToSec);
        var last: Array<Float> = cast hl.types.ArrayBase.allocF64(bytes, 1);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return v; }, function(_setV: Dynamic): Void { v = cast(_setV, Float); }, cast 0, 1.0, totalDurationS * 1000.0);
        var cb2: (Void -> Void) = () -> cb(0.0);
        var cb3: (Void -> Void) = () -> cb(1.0);
        _tween.start(cb2).updateT(function(value: Float): Void {
            if (pr.Game.ME.framesToSec(pr.Game.ME.ftime) - last[0] >= freqS) {
                cb(value);
                last[0] = pr.Game.ME.framesToSec(pr.Game.ME.ftime);
            }
        }).end(cb3);
    }

    public function heroWalkUntilEntity(h: en.Hero, e: Entity, distPx: Float = 0.0, timeLimitS: Float = 2.0, onEnd: (Void -> Void)): Void {
        if (h.collisionMode == CollisionMode.Ladder || h.collisionMode == CollisionMode.WallGrab) {
            throw "game cinematic cannot be launch when the hero is climbing";
        }
        var bytes: hl.Bytes = new hl.Bytes(24);
        var input = 0 << 3;
        bytes.setF64(input, (e.cx + e.xr) * 24.0 - distPx);
        var n: Int = 0 + 1;
        bytes.setF64(n << 3, (e.cx + e.xr) * 24.0 + distPx);
        bytes.setF64(n + 1 << 3, (e.cx + e.xr) * 24.0);
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper(cast hl.types.ArrayBase.allocF64(bytes, 3));
        var lMap: LevelMap = h._level.map;
        var cy: Int = h.cy;
        var item3: Float;
        for (i in 0...dh.elementsCount) {
            var flag: Bool;
            if (!dh.all[i].out) {
                var item: Float;
                item = cast(dh.all[i].item, Float);
                var n2: Int;
                n2 = Std.int(item / 24.0);
                item3 = (item - n2 * 24) / 24.0;
                var hasColl: Bool;
                if (!(lMap.hasColl(n2, cy))) {
                    var n3: Int;
                    n3 = (item3 > 0.5 ? n2 + 1 : n2 - 1);
                    hasColl = lMap.hasColl(n3, cy);
                } else {
                    hasColl = true;
                }
                if (!hasColl) {
                    flag = !(lMap.hasColl(n2, cy + 1));
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (flag) {
                dh.all[i].out = true;
            }
        }
        for (i2 in 0...dh.elementsCount) {
            if (!dh.all[i2].out) {
                var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                all = dh.all[i2];
                var score: Float;
                score = all.score;
                item3 = cast(dh.all[i2].item, Float);
                all.score = score + (Math.abs(Math.abs(item3 - (e.cx + e.xr) * 24.0) - distPx) * -1.0 + Math.abs((h.cx + h.xr) * 24.0 - item3) * -0.5);
            }
        }
        var v: Null<Float> = (cast dh : tool.DecisionHelper<Null<Float>>).getBest();
        if (v == null) {
            this.cm.signal("walk");
            return;
        }
        var dir: Null<Int> = null;
        item3 = (e.cx + e.xr) * 24.0;
        if (item3 < cast(v, Float)) {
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
        var value: Float = (h.cx + h.xr) * 24.0 - px;
        var spdMul: Float = ((value < 0.0 ? -value : value) >= 36.0 ? 1.5 : 1.0);
        this.walkUntil(h, px, dir, h.runSpd * spdMul, spdMul <= 1.0, timeLimitS, onEnd);
    }

    public function walkUntil(e: Entity, px: Float, dir: Null<Int>, spd: Float, walking: Bool, timeLimitS: Float = 2.0, onEnd: (Void -> Void)): Void {
        var px1: Int = Std.int(px);
        var dir3: Int = ((px1 > (e.cx + e.xr) * 24.0 ? 1 : -1) >= 0 ? 1 : -1);
        if (e.onDirChange != null && e.dir != dir3) {
            e.onDirChange(dir3);
        }
        @:bypassAccessor e.dir = dir3;
        var bytes: hl.Bytes = new hl.Bytes(8);
        bytes.setF64(0 << 3, 0.0);
        var frames: Array<Float> = cast hl.types.ArrayBase.allocF64(bytes, 1);
        super.createChildProcess(function(proc: Process): Void {
            if ((e.dir > 0 && (e.cx + e.xr) * 24.0 >= px1) || (e.dir < 0 && px1 >= (e.cx + e.xr) * 24.0)) {
                proc.destroyed = true;
                return;
            }
            frames[0] += pr.Game.ME.tmod;
            if (frames[0] >= 60.0 * timeLimitS) {
                proc.destroyed = true;
                return;
            }
            if (walking) {
                e.cd._setF(222298112, 3.0, false);
            }
            e.dx = e.dir * spd * (0.85 + 0.15 * Math.sin(pr.Game.ME.ftime * 0.25));
        }, function(proc: Process): Void {
            var cx: Int = Std.int(px1 / 24);
            var xr: Float = (px1 - cx * 24) / 24.0;
            e.setPosCase(cx, e.cy, xr, e.yr);
            e.dx = 0.0;
            if (dir == null || e.dir == dir) {
                if (onEnd != null) {
                    onEnd();
                } else {
                    this.cm.signal("walk");
                }
            } else {
                this.delayer.addMs(null, function(): Void {
                    var ent: Entity = e;
                    var dir2: Int = (ent.dir * -1 >= 0 ? 1 : -1);
                    if (ent.onDirChange != null && ent.dir != dir2) {
                        ent.onDirChange(dir2);
                    }
                    @:bypassAccessor ent.dir = dir2;
                    if (onEnd != null) {
                        onEnd();
                    } else {
                        this.cm.signal("walk");
                    }
                }, 100.0);
            }
        }, null);
    }

    public function heroPlayAnim(h: en.Hero, animId: String): Void {
        h.spr.get_anim().play(animId, null, null).onEnd(() -> this.cm.signal("heroAnim"));
    }

    public function updateBars(): Void {
        var topBar2: h2d.Bitmap = this.topBar;
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        topBar2.scaleX = customStageWidth;
        var topBar3: h2d.Bitmap = this.topBar;
        var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        topBar3.scaleY = customStageHeight * 0.1 * this.bars;
        var bottomBar2: h2d.Bitmap = this.bottomBar;
        bottomBar2.scaleX = this.topBar.scaleX;
        var bottomBar3: h2d.Bitmap = this.bottomBar;
        bottomBar3.scaleY = this.topBar.scaleY;
        var bottomBar4: h2d.Bitmap = this.bottomBar;
        var customStageHeight2: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        bottomBar4.y = customStageHeight2 - this.bottomBar.scaleY;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.updateBars();
        if (this.skipTip != null) {
            var skipTip2: ControlLabel = this.skipTip;
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value: Float = customStageWidth * 0.95;
            var n: Int = Std.int(value) - this.skipTip.get_outerWidth();
            var pixelScale2: Int = Std.int(Main.ME.pixelScale);
            skipTip2.x = n - pixelScale2;
            var skipTip3: ControlLabel = this.skipTip;
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var value2: Float = customStageHeight * 0.95;
            var n2: Int = Std.int(value2) - this.skipTip.get_outerHeight();
            var pixelScale3: Int = Std.int(Main.ME.pixelScale);
            skipTip3.y = n2 - pixelScale3;
        }
    }

    public override function update(): Void {
        var omitted: Null<Int> = null;
        super.update();
        this.cm.update(this.tmod);
        if (Main.ME.options.skipCinematics && this.onSkip != null && this.allowAutoSkipOption) {
            this.onSkip();
            this.destroyed = true;
        }
        if (pr.Game.ME.controller != null) {
            if (this.onSkip != null) {
                if (this.skipTip == null && !ui.Console.ME.flags.exists(ui.Console.HIDE_UI)) {
                    this.skipTip = new ControlLabel([16], GetText.inlineL113(Lang.t, "::key::(MAINTENU) Passer", { _key: "" }), false, null, false, null);
                    this.skipTip.alpha = 0.4;
                    Main.ME.root.addChildAt(this.skipTip, Const.ROOT_DP_MAX);
                }
                var controller4: tool.Controller.ControllerAccess = pr.Game.ME.controller;
                var isDown: Bool = controller4.isDown(16);
                if (isDown) {
                    this.skipFrames += this.tmod;
                    var t: Float = 48.0;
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
                var answer: Answering = Answering.CURRENT;
                var controller5: tool.Controller.ControllerAccess = pr.Game.ME.controller;
                var isPressed: Bool = controller5.isPressed(11);
                if (isPressed) {
                    answer.selectYes();
                } else {
                    var controller2: tool.Controller.ControllerAccess = pr.Game.ME.controller;
                    var isPressed2: Bool = controller2.isPressed(13);
                    if (isPressed2) {
                        answer.selectNo();
                    } else {
                        var controller3: tool.Controller.ControllerAccess = pr.Game.ME.controller;
                        var isPressed3: Bool = controller3.isPressed(14);
                        if (isPressed3 && answer.hasSelection()) {
                            this.cm.signal("next");
                            answer.validate();
                        }
                    }
                }
            } else {
                var isPressed4: Bool;
                if (!this.cd.fastCheck.exists(37748736)) {
                    var controller6: tool.Controller.ControllerAccess = pr.Game.ME.controller;
                    var isPressed5: Bool = controller6.isPressed(14);
                    if (!isPressed5) {
                        var controller7: tool.Controller.ControllerAccess = pr.Game.ME.controller;
                        isPressed4 = controller7.isPressed(16);
                    } else {
                        isPressed4 = true;
                    }
                } else {
                    isPressed4 = false;
                }
                if (isPressed4) {
                    var skipped: Int = 0;
                    for (e in Saying.ALL) {
                        if (!e.destroyed && !(e.charId >= e.chars.length - 1)) {
                            if (e.skip() <= 3.0) {
                                skipped = 2;
                            } else {
                                skipped = 1;
                            }
                            var cd2: Cooldown = this.cd;
                            var frames: Float = Math.ffloor(0.25 * this.cd.baseFps * 1000.0) / 1000.0;
                            var getCdObject: CdInst = cd2._getCdObject(37748736);
                            if (getCdObject != null && frames < getCdObject.frames && false) {
                                continue;
                            }
                            if (frames <= 0.0) {
                                if (getCdObject != null) {
                                    cd2.cdList.remove(getCdObject);
                                    getCdObject.frames = 0.0;
                                    getCdObject.cb = null;
                                    cd2.fastCheck.remove(getCdObject.k);
                                }
                            } else {
                                cd2.fastCheck.set(37748736, true);
                                if (getCdObject != null) {
                                    getCdObject.frames = frames;
                                } else {
                                    cd2.cdList.push(new CdInst(37748736, frames));
                                }
                            }
                            if (omitted != null) {
                                if (frames <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var getCdObject2: CdInst = cd2._getCdObject(37748736);
                                    if (getCdObject2 == null) {
                                        throw 'cannot bind onComplete(${37748736}): cooldown ${37748736} isn\'t running';
                                    }
                                    getCdObject2.cb = null;
                                }
                            }
                        }
                    }
                    if (skipped == 0 || skipped >= 2) {
                        var flag: Bool;
                        if (pr.Game.ME.hero != null) {
                            var hero: en.Hero = pr.Game.ME.hero;
                            flag = hero.life > 0 && !hero.destroyed;
                        } else {
                            flag = false;
                        }
                        if (flag) {
                            var value: Float;
                            pr.Game.ME.hero.cd._setF(538968064, 0.1 * pr.Game.ME.hero.cd.baseFps, false);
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
}

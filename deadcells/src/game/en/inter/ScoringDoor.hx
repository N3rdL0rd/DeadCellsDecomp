// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.__ClosureCtx_10465;
import tool.Cooldown.__ClosureCtx_10467;

class ScoringDoor extends en.Interactive {
    public static var __eclids: Array<Int> = [50700, 47977, 38538];

    public var glowDoor: HSprite;
    public var leftTriangle: HSprite;
    public var rightTriangle: HSprite;
    public var bg: HSprite;
    public var leftDoor: HSprite;
    public var rightDoor: HSprite;
    public var circleClock: HSprite;
    public var minutesClock: HSprite;
    public var hourClock: HSprite;
    public var offsetDoorGlowAlpha: Float = 0.3;
    public var speedClock: Int = 2;
    @:s public var isOpening: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 96.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.common, "dailyRunDoor", 0.5, cast 1, Const.DP_ROOM_BACK, true, null, Assets.common.getNormalMapFromGroup("dailyRunDoor"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        this.drawDoor();
    }

    public function drawDoor(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "dailyRunDoorGlow", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.glowDoor = hSprite;
        this._level.scroller.addChildAt(this.glowDoor, this.curLayer);
        var n: Null<Int> = 0;
        var centerFactorX2: Null<Float> = cast 0;
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "dailyRunDoorBack", n, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.bg = hSprite2;
        super.setGlowColor(296110, null, null, this.bg);
        this._level.scroller.addChildAt(this.bg, this.curLayer - 1);
        var bg2: HSprite = this.bg;
        bg2.scaleX = 4.5;
        var bg3: HSprite = this.bg;
        bg3.scaleY = 4.6;
        var n2: Null<Int> = 0;
        var centerFactorX3: Null<Float> = cast 0;
        var centerFactorY2: Null<Float> = cast 1;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "dailyRunDoorLeft", n2, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY2, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (__dcNs != null) {
            hSprite3.smooth = __dcNs;
        }
        this.leftDoor = hSprite3;
        this._level.scroller.addChildAt(this.leftDoor, this.curLayer - 1);
        var n3: Null<Int> = 0;
        var centerFactorX4: Null<Float> = cast 1;
        var centerFactorY3: Null<Float> = cast 1;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.common, "dailyRunDoorRight", n3, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX4, Float);
        pivot5.centerFactorY = cast(centerFactorY3, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (__dcNs != null) {
            hSprite4.smooth = __dcNs;
        }
        this.rightDoor = hSprite4;
        this._level.scroller.addChildAt(this.rightDoor, this.curLayer - 1);
        var n4: Null<Int> = 0;
        var centerFactorX5: Null<Float> = cast 0;
        var centerFactorY4: Null<Float> = cast 0;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.common, "dailyRunDoorBackTriangle", n4, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(centerFactorX5, Float);
        pivot6.centerFactorY = cast(centerFactorY4, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (__dcNs != null) {
            hSprite5.smooth = __dcNs;
        }
        this.leftTriangle = hSprite5;
        var leftTriangle2: HSprite = this.leftTriangle;
        leftTriangle2.scaleX = 2.0;
        var leftTriangle3: HSprite = this.leftTriangle;
        leftTriangle3.scaleY = 0.0;
        super.setGlowColor(296110, null, null, this.leftTriangle);
        this.rightDoor.addChild(this.leftTriangle);
        var n5: Null<Int> = 0;
        var centerFactorX6: Null<Float> = cast 0;
        var centerFactorY5: Null<Float> = cast 0;
        if (centerFactorY5 == null) {
            centerFactorY5 = 0.0;
        }
        if (centerFactorX6 == null) {
            centerFactorX6 = 0.0;
        }
        if (n5 == null) {
            n5 = 0;
        }
        var hSprite6: HSprite = new HSprite(Assets.common, "dailyRunDoorBackTriangle", n5, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite6);
        }
        var pivot7: SpritePivot = hSprite6.pivot;
        pivot7.centerFactorX = cast(centerFactorX6, Float);
        pivot7.centerFactorY = cast(centerFactorY5, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (__dcNs != null) {
            hSprite6.smooth = __dcNs;
        }
        this.rightTriangle = hSprite6;
        var rightTriangle2: HSprite = this.rightTriangle;
        rightTriangle2.scaleX = -2.0;
        var rightTriangle3: HSprite = this.rightTriangle;
        rightTriangle3.scaleY = 0.0;
        super.setGlowColor(296110, null, null, this.rightTriangle);
        this.leftDoor.addChild(this.rightTriangle);
        var centerFactorX7: Null<Float> = 0.5;
        var centerFactorY6: Null<Float> = 0.5;
        if (centerFactorY6 == null) {
            centerFactorY6 = 0.0;
        }
        if (centerFactorX7 == null) {
            centerFactorX7 = 0.0;
        }
        var hSprite7: HSprite = new HSprite(Assets.common, "dailyRunDoorClock", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite7);
        }
        var pivot8: SpritePivot = hSprite7.pivot;
        pivot8.centerFactorX = cast(centerFactorX7, Float);
        pivot8.centerFactorY = cast(centerFactorY6, Float);
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        if (__dcNs != null) {
            hSprite7.smooth = __dcNs;
        }
        this.circleClock = hSprite7;
        this._level.scroller.addChildAt(this.circleClock, this.curLayer - 1);
        var centerFactorX8: Null<Float> = 0.5;
        var centerFactorY7: Null<Float> = cast 1;
        if (centerFactorY7 == null) {
            centerFactorY7 = 0.0;
        }
        if (centerFactorX8 == null) {
            centerFactorX8 = 0.0;
        }
        var hSprite8: HSprite = new HSprite(Assets.common, "dailyRunDoorHandSmall", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite8);
        }
        var pivot9: SpritePivot = hSprite8.pivot;
        pivot9.centerFactorX = cast(centerFactorX8, Float);
        pivot9.centerFactorY = cast(centerFactorY7, Float);
        pivot9.usingFactor = true;
        pivot9.isUndefined = false;
        if (__dcNs != null) {
            hSprite8.smooth = __dcNs;
        }
        this.minutesClock = hSprite8;
        this._level.scroller.addChildAt(this.minutesClock, this.curLayer - 1);
        var centerFactorX9: Null<Float> = 0.5;
        var centerFactorY8: Null<Float> = cast 1;
        if (centerFactorY8 == null) {
            centerFactorY8 = 0.0;
        }
        if (centerFactorX9 == null) {
            centerFactorX9 = 0.0;
        }
        var hSprite9: HSprite = new HSprite(Assets.common, "dailyRunDoorHandBig", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite9);
        }
        var pivot10: SpritePivot = hSprite9.pivot;
        pivot10.centerFactorX = cast(centerFactorX9, Float);
        pivot10.centerFactorY = cast(centerFactorY8, Float);
        pivot10.usingFactor = true;
        pivot10.isUndefined = false;
        if (__dcNs != null) {
            hSprite9.smooth = __dcNs;
        }
        this.hourClock = hSprite9;
        this._level.scroller.addChildAt(this.hourClock, this.curLayer - 1);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.glowDoor != null) {
            this.glowDoor.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.leftTriangle != null) {
            this.leftTriangle.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.rightTriangle != null) {
            this.rightTriangle.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.bg != null) {
            this.bg.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.leftDoor != null) {
            this.leftDoor.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.rightDoor != null) {
            this.rightDoor.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.circleClock != null) {
            this.circleClock.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.minutesClock != null) {
            this.minutesClock.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hourClock != null) {
            this.hourClock.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Utiliser", null), null, null);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        var user: User;
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        super.onActivate(by, longPress);
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        if (user.itemMeta.hasPermanentItem("ScoringKey")) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> gc.heroWalkUntil(by, (this.cx + this.xr) * 24.0 - 20.0, 1, (null:Void->Void)), 0, null);
            gc.cm.__add(function() {}, 0, "walk");
            gc.cm.__add(function() { by.spr.get_anim().play("knocking", null, null).loop(null); }, 0, null);
            gc.cm.__add(function(): Void {
            gc.cm.__addParallel(function() { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.8, null, null); }, 300, null);
        }, 0, null);
            gc.cm.__add(function(): Void {
            gc.cm.__addParallel(() -> this._level.viewport.shakeS(0.0, 0.5, 0.25), 300, null);
        }, 0, null);
            gc.cm.__add(function(): Void {
            gc.cm.__addParallel(() -> this._level.fx.knockDoor((by.cx + by.xr) * 24.0 + by.dir * 20, (by.cy + by.yr) * 24.0 - 60.0, -by.dir), 300, null);
        }, 0, null);
            gc.cm.__add(function(): Void {
            gc.cm.__addParallel(function() { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.6, null, null); }, 550, null);
        }, 0, null);
            gc.cm.__add(function(): Void {
            gc.cm.__addParallel(() -> this._level.viewport.shakeS(0.0, 0.5, 0.25), 550, null);
        }, 0, null);
            gc.cm.__add(function(): Void {
            gc.cm.__addParallel(() -> this._level.fx.knockDoor((by.cx + by.xr) * 24.0 + by.dir * 20, (by.cy + by.yr) * 24.0 - 60.0, -by.dir), 550, null);
        }, 0, null);
            gc.cm.__add(function(): Void {
            gc.cm.__addParallel(function() { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.6, null, null); }, 800, null);
        }, 0, null);
            gc.cm.__add(function(): Void {
            gc.cm.__addParallel(() -> this._level.viewport.shakeS(0.0, 0.5, 0.25), 800, null);
        }, 0, null);
            gc.cm.__add(function(): Void {
            gc.cm.__addParallel(() -> this._level.fx.knockDoor((by.cx + by.xr) * 24.0 + by.dir * 20, (by.cy + by.yr) * 24.0 - 60.0, -by.dir), 800, null);
        }, 0, null);
            gc.cm.__add(function() {}, 800, null);
            gc.cm.__add(function() { this.isOpening = true; }, 0, null);
            gc.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.circleClock.alpha; }, function(_setV:Dynamic) { this.circleClock.alpha = cast(_setV, Float); }, null, 0.0, TType.TBurnOut, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.minutesClock.alpha; }, function(_setV:Dynamic) { this.minutesClock.alpha = cast(_setV, Float); }, null, 0.0, TType.TBurnOut, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.hourClock.alpha; }, function(_setV:Dynamic) { this.hourClock.alpha = cast(_setV, Float); }, null, 0.0, TType.TBurnOut, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {}, 1000, null);
            gc.cm.__add(function() { Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_iron2.wav", hxd.res.Sound); }) : hxd.res.Sound), null); }, 0, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.leftTriangle.scaleY; }, function(_setV: Dynamic) {
        var arg0LeftTriangle: HSprite = this.leftTriangle;
        arg0LeftTriangle.scaleY = cast(_setV, Float);
        }, null, 1.5, TType.TBurnOut, 500.0);
    }, 0, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.rightTriangle.scaleY; }, function(_setV: Dynamic) {
        var arg0RightTriangle: HSprite = this.rightTriangle;
        arg0RightTriangle.scaleY = cast(_setV, Float);
        }, null, 1.5, TType.TBurnOut, 500.0);
    }, 0, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.rightDoor.scaleX; }, function(_setV: Dynamic) {
        var arg0RightDoor: HSprite = this.rightDoor;
        arg0RightDoor.scaleX = cast(_setV, Float);
        }, null, 0.5, TType.TBurnOut, 500.0);
    }, 0, null);
            gc.cm.__add(function(): Void {
            var tw2: Tweenie = this.tw;

            var _tween: Tween = tw2.create_(function(): Dynamic { return this.leftDoor.scaleX; }, function(this_: Dynamic) {
            var leftDoor: HSprite = this.leftDoor;
            leftDoor.scaleX = cast(this_, Float);
        }, null, 0.5, TType.TBurnOut, 500.0);
            _tween.end(() -> gc.cm.signal("endOpening"));
        }, 0, null);
            gc.cm.__add(function() {}, 0, "endOpening");
            gc.cm.__add(() -> this._level.viewport.shakeS(1.0, 0.0, 1.0), 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(() -> gc.heroWalkUntil(by, (this.cx + this.xr) * 24.0, 1, (null:Void->Void)), 0, null);
            gc.cm.__add(function() {}, 0, "walk");
            gc.cm.__add(function() { by.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye; }, 0, null);
            gc.cm.__add(function() { by.spr.get_anim().play("walkOut", null, null); }, 0, null);
            gc.cm.__add(function() {}, 300, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var byTw: Tweenie = by.tw;
        var _tween:Tween = byTw.create_(function():Dynamic { return by.sprAlpha; }, function(_setV:Dynamic) { by.set_sprAlpha(cast(_setV, Float)); }, (1:Float), 0.0, null, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(function() { by.heroHead.cineHeadMode = tool.HeadMode.None; }, 0, null);
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(() -> gc.cm.__addParallel(function() { Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/daily_doorclose.wav", hxd.res.Sound); }) : hxd.res.Sound), null); }, 300, null), 0, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.leftTriangle.scaleY; }, function(_setV: Dynamic) {
        var arg0LeftTriangle: HSprite = this.leftTriangle;
        arg0LeftTriangle.scaleY = cast(_setV, Float);
        }, null, 0.0, TType.TBurnOut, 500.0);
    }, 0, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.rightTriangle.scaleY; }, function(_setV: Dynamic) {
        var arg0RightTriangle: HSprite = this.rightTriangle;
        arg0RightTriangle.scaleY = cast(_setV, Float);
        }, null, 0.0, TType.TBurnOut, 500.0);
    }, 0, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.rightDoor.scaleX; }, function(_setV: Dynamic) {
        var arg0RightDoor: HSprite = this.rightDoor;
        arg0RightDoor.scaleX = cast(_setV, Float);
        }, null, 1.0, TType.TBurnOut, 500.0);
    }, 0, null);
            gc.cm.__add(function(): Void {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function():Dynamic { return this.leftDoor.scaleX; }, function(this_: Dynamic) {
            var leftDoor: HSprite = this.leftDoor;
            leftDoor.scaleX = cast(this_, Float);
        }, null, 1.0, TType.TBurnOut, 500.0);
            _tween.end(() -> gc.cm.signal("endOpening"));
        }, 0, null);
            gc.cm.__add(function() {}, 0, "endOpening");
            gc.cm.__add(() -> this._level.viewport.shakeS(1.0, 0.0, 1.0), 0, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.circleClock.alpha; }, function(_setV:Dynamic) { this.circleClock.alpha = cast(_setV, Float); }, null, 1.0, TType.TBurnOut, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.minutesClock.alpha; }, function(_setV:Dynamic) { this.minutesClock.alpha = cast(_setV, Float); }, null, 1.0, TType.TBurnOut, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {
        var user: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.hourClock.alpha; }, function(_setV:Dynamic) { this.hourClock.alpha = cast(_setV, Float); }, null, 1.0, TType.TBurnOut, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {}, 1000, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.onDisposeCb = function() {
        var launchMode: LaunchMode;
        Main.ME.writeSave();
        var me: Main = Main.ME;
        me.launchGame(this._level.game.isScoring() ? LaunchMode.LoadSave : LaunchMode.NewScoringGame, null, null);
    };
        } else {
            this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_lock1.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            var inlineL113: String = GetText.inlineL113(Lang.t, "Impossible de l'ouvrir...", null);
            if (by.life > 0 && !by.destroyed) {
                by.say(inlineL113, null, null, null);
                if (by.lastSay != null) {
                    byCd = by.cd;
                    byCd2 = by.cd;
                    get2 = by.cd.fastCheck.get(226492416);
                    byCd._setF(226492416, (get2 == null ? 0.0 : get2.frames) / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var glowDoor: libs.heaps.slib.HSprite = this.glowDoor;
        glowDoor.posChanged = true;
        var x: Float;
        if (this.spr != null) {
            x = this.spr.x;
        } else {
            x = (this.cx + this.xr) * 24.0;
        }
        @:bypassAccessor glowDoor.x = x;
        glowDoor.posChanged = true;
        var y: Float;
        if (this.spr != null) {
            y = this.spr.y;
        } else {
            y = (this.cy + this.yr) * 24.0;
        }
        @:bypassAccessor glowDoor.y = y;
        if (!this.isOpening) {
            var value: Float = 1.0 - this.offsetDoorGlowAlpha;
            var value2: Float = Math.cos(Std.int(pr.Game.ME.ftime) / 20.0) * this.offsetDoorGlowAlpha;
            this.circleClock.alpha = this.minutesClock.alpha = this.hourClock.alpha = this.glowDoor.alpha = value + value2;
        }
        var bg2: libs.heaps.slib.HSprite = this.bg;
        bg2.posChanged = true;
        @:bypassAccessor bg2.x = this.spr.x - this.bg.scaleX * 0.5 * 24.0;
        bg2.posChanged = true;
        @:bypassAccessor bg2.y = this.spr.y - this.bg.scaleY * 24.0;
        var leftTriangle: libs.heaps.slib.HSprite = this.leftTriangle;
        var rightDoor2: libs.heaps.slib.HSprite = this.rightDoor;
        var iPoint: h2d.col.IPoint;
        if (!rightDoor2.destroyed && rightDoor2.lib != null && rightDoor2.groupName != null && rightDoor2.frameData != null) {
            var frameData2: libs.heaps.slib.FrameData = rightDoor2.frameData;
            rightDoor2.rawTile.setPosition(frameData2.x, frameData2.y);
            rightDoor2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot2: libs.heaps.slib.SpritePivot = rightDoor2.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                @:bypassAccessor iPoint.x = -Std.int(rightDoor2.pivot.coordX + realX2);
                @:bypassAccessor iPoint.y = -Std.int(rightDoor2.pivot.coordY + realY2);
            } else {
                var pivot3: libs.heaps.slib.SpritePivot;
                pivot3 = rightDoor2.pivot;
                if (!pivot3.isUndefined && pivot3.usingFactor) {
                    @:bypassAccessor iPoint.x = -Std.int(realWid2 * rightDoor2.pivot.centerFactorX + realX2);
                    @:bypassAccessor iPoint.y = -Std.int(realHei2 * rightDoor2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = rightDoor2.rawTile.width;
            var rawTileHeight: Float = rightDoor2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot4: libs.heaps.slib.SpritePivot = rightDoor2.pivot;
            if (!pivot4.isUndefined && !pivot4.usingFactor) {
                @:bypassAccessor iPoint.x = -Std.int(rightDoor2.pivot.coordX);
                @:bypassAccessor iPoint.y = -Std.int(rightDoor2.pivot.coordY);
            } else {
                var pivot5: libs.heaps.slib.SpritePivot;
                pivot5 = rightDoor2.pivot;
                if (!pivot5.isUndefined && pivot5.usingFactor) {
                    @:bypassAccessor iPoint.x = -Std.int(rawTileWidth * rightDoor2.pivot.centerFactorX);
                    @:bypassAccessor iPoint.y = -Std.int(rawTileHeight * rightDoor2.pivot.centerFactorY);
                }
            }
        }
        rightDoor2.rawTile.dx = iPoint.x;
        rightDoor2.rawTile.dy = iPoint.y;
        var x2: Float = -rightDoor2.rawTile.width - 1;
        var rightDoor3: libs.heaps.slib.HSprite = this.rightDoor;
        var iPoint2: h2d.col.IPoint;
        if (!rightDoor3.destroyed && rightDoor3.lib != null && rightDoor3.groupName != null && rightDoor3.frameData != null) {
            var frameData3: libs.heaps.slib.FrameData = rightDoor3.frameData;
            rightDoor3.rawTile.setPosition(frameData3.x, frameData3.y);
            rightDoor3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var pivot6: libs.heaps.slib.SpritePivot = rightDoor3.pivot;
            if (!pivot6.isUndefined && !pivot6.usingFactor) {
                @:bypassAccessor iPoint2.x = -Std.int(rightDoor3.pivot.coordX + realX3);
                @:bypassAccessor iPoint2.y = -Std.int(rightDoor3.pivot.coordY + realY3);
            } else {
                var pivot7: libs.heaps.slib.SpritePivot;
                pivot7 = rightDoor3.pivot;
                if (!pivot7.isUndefined && pivot7.usingFactor) {
                    @:bypassAccessor iPoint2.x = -Std.int(realWid3 * rightDoor3.pivot.centerFactorX + realX3);
                    @:bypassAccessor iPoint2.y = -Std.int(realHei3 * rightDoor3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = rightDoor3.rawTile.width;
            var rawTileHeight2: Float = rightDoor3.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var pivot8: libs.heaps.slib.SpritePivot = rightDoor3.pivot;
            if (!pivot8.isUndefined && !pivot8.usingFactor) {
                @:bypassAccessor iPoint2.x = -Std.int(rightDoor3.pivot.coordX);
                @:bypassAccessor iPoint2.y = -Std.int(rightDoor3.pivot.coordY);
            } else {
                var pivot9: libs.heaps.slib.SpritePivot;
                pivot9 = rightDoor3.pivot;
                if (!pivot9.isUndefined && pivot9.usingFactor) {
                    @:bypassAccessor iPoint2.x = -Std.int(rawTileWidth2 * rightDoor3.pivot.centerFactorX);
                    @:bypassAccessor iPoint2.y = -Std.int(rawTileHeight2 * rightDoor3.pivot.centerFactorY);
                }
            }
        }
        rightDoor3.rawTile.dx = iPoint2.x;
        rightDoor3.rawTile.dy = iPoint2.y;
        leftTriangle.posChanged = true;
        @:bypassAccessor leftTriangle.x = x2;
        leftTriangle.posChanged = true;
        @:bypassAccessor leftTriangle.y = -rightDoor3.rawTile.height;
        var rightTriangle: libs.heaps.slib.HSprite = this.rightTriangle;
        var rightDoor4: libs.heaps.slib.HSprite = this.rightDoor;
        var iPoint3: h2d.col.IPoint;
        if (!rightDoor4.destroyed && rightDoor4.lib != null && rightDoor4.groupName != null && rightDoor4.frameData != null) {
            var frameData4: libs.heaps.slib.FrameData = rightDoor4.frameData;
            rightDoor4.rawTile.setPosition(frameData4.x, frameData4.y);
            rightDoor4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            iPoint3 = new h2d.col.IPoint();
            var pivot10: libs.heaps.slib.SpritePivot = rightDoor4.pivot;
            if (!pivot10.isUndefined && !pivot10.usingFactor) {
                @:bypassAccessor iPoint3.x = -Std.int(rightDoor4.pivot.coordX + realX4);
                @:bypassAccessor iPoint3.y = -Std.int(rightDoor4.pivot.coordY + realY4);
            } else {
                var pivot11: libs.heaps.slib.SpritePivot;
                pivot11 = rightDoor4.pivot;
                if (!pivot11.isUndefined && pivot11.usingFactor) {
                    @:bypassAccessor iPoint3.x = -Std.int(realWid4 * rightDoor4.pivot.centerFactorX + realX4);
                    @:bypassAccessor iPoint3.y = -Std.int(realHei4 * rightDoor4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = rightDoor4.rawTile.width;
            var rawTileHeight3: Float = rightDoor4.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            var pivot12: libs.heaps.slib.SpritePivot = rightDoor4.pivot;
            if (!pivot12.isUndefined && !pivot12.usingFactor) {
                @:bypassAccessor iPoint3.x = -Std.int(rightDoor4.pivot.coordX);
                @:bypassAccessor iPoint3.y = -Std.int(rightDoor4.pivot.coordY);
            } else {
                var pivot13: libs.heaps.slib.SpritePivot;
                pivot13 = rightDoor4.pivot;
                if (!pivot13.isUndefined && pivot13.usingFactor) {
                    @:bypassAccessor iPoint3.x = -Std.int(rawTileWidth3 * rightDoor4.pivot.centerFactorX);
                    @:bypassAccessor iPoint3.y = -Std.int(rawTileHeight3 * rightDoor4.pivot.centerFactorY);
                }
            }
        }
        rightDoor4.rawTile.dx = iPoint3.x;
        rightDoor4.rawTile.dy = iPoint3.y;
        var x3: Float = rightDoor4.rawTile.width + 1;
        var rightDoor5: libs.heaps.slib.HSprite = this.rightDoor;
        var iPoint4: h2d.col.IPoint;
        if (!rightDoor5.destroyed && rightDoor5.lib != null && rightDoor5.groupName != null && rightDoor5.frameData != null) {
            var frameData5: libs.heaps.slib.FrameData = rightDoor5.frameData;
            rightDoor5.rawTile.setPosition(frameData5.x, frameData5.y);
            rightDoor5.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            iPoint4 = new h2d.col.IPoint();
            var pivot14: libs.heaps.slib.SpritePivot = rightDoor5.pivot;
            if (!pivot14.isUndefined && !pivot14.usingFactor) {
                @:bypassAccessor iPoint4.x = -Std.int(rightDoor5.pivot.coordX + realX5);
                @:bypassAccessor iPoint4.y = -Std.int(rightDoor5.pivot.coordY + realY5);
            } else {
                var pivot15: libs.heaps.slib.SpritePivot;
                pivot15 = rightDoor5.pivot;
                if (!pivot15.isUndefined && pivot15.usingFactor) {
                    @:bypassAccessor iPoint4.x = -Std.int(realWid5 * rightDoor5.pivot.centerFactorX + realX5);
                    @:bypassAccessor iPoint4.y = -Std.int(realHei5 * rightDoor5.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = rightDoor5.rawTile.width;
            var rawTileHeight4: Float = rightDoor5.rawTile.height;
            iPoint4 = new h2d.col.IPoint();
            var pivot16: libs.heaps.slib.SpritePivot = rightDoor5.pivot;
            if (!pivot16.isUndefined && !pivot16.usingFactor) {
                @:bypassAccessor iPoint4.x = -Std.int(rightDoor5.pivot.coordX);
                @:bypassAccessor iPoint4.y = -Std.int(rightDoor5.pivot.coordY);
            } else {
                var pivot17: libs.heaps.slib.SpritePivot;
                pivot17 = rightDoor5.pivot;
                if (!pivot17.isUndefined && pivot17.usingFactor) {
                    @:bypassAccessor iPoint4.x = -Std.int(rawTileWidth4 * rightDoor5.pivot.centerFactorX);
                    @:bypassAccessor iPoint4.y = -Std.int(rawTileHeight4 * rightDoor5.pivot.centerFactorY);
                }
            }
        }
        rightDoor5.rawTile.dx = iPoint4.x;
        rightDoor5.rawTile.dy = iPoint4.y;
        rightTriangle.posChanged = true;
        @:bypassAccessor rightTriangle.x = x3;
        rightTriangle.posChanged = true;
        @:bypassAccessor rightTriangle.y = -rightDoor5.rawTile.height;
        var leftDoor2: libs.heaps.slib.HSprite = this.leftDoor;
        var value3: Float;
        if (this.spr != null) {
            value3 = this.spr.x;
        } else {
            value3 = (this.cx + this.xr) * 24.0;
        }
        var leftDoor3: libs.heaps.slib.HSprite = this.leftDoor;
        var iPoint5: h2d.col.IPoint;
        if (!leftDoor3.destroyed && leftDoor3.lib != null && leftDoor3.groupName != null && leftDoor3.frameData != null) {
            var frameData6: libs.heaps.slib.FrameData = leftDoor3.frameData;
            leftDoor3.rawTile.setPosition(frameData6.x, frameData6.y);
            leftDoor3.rawTile.setSize(frameData6.wid, frameData6.hei);
            var realX6: Float = frameData6.realX;
            var realY6: Float = frameData6.realY;
            var realWid6: Float = frameData6.realWid;
            var realHei6: Float = frameData6.realHei;
            iPoint5 = new h2d.col.IPoint();
            var pivot18: libs.heaps.slib.SpritePivot = leftDoor3.pivot;
            if (!pivot18.isUndefined && !pivot18.usingFactor) {
                @:bypassAccessor iPoint5.x = -Std.int(leftDoor3.pivot.coordX + realX6);
                @:bypassAccessor iPoint5.y = -Std.int(leftDoor3.pivot.coordY + realY6);
            } else {
                var pivot19: libs.heaps.slib.SpritePivot;
                pivot19 = leftDoor3.pivot;
                if (!pivot19.isUndefined && pivot19.usingFactor) {
                    @:bypassAccessor iPoint5.x = -Std.int(realWid6 * leftDoor3.pivot.centerFactorX + realX6);
                    @:bypassAccessor iPoint5.y = -Std.int(realHei6 * leftDoor3.pivot.centerFactorY + realY6);
                }
            }
        } else {
            var rawTileWidth5: Float = leftDoor3.rawTile.width;
            var rawTileHeight5: Float = leftDoor3.rawTile.height;
            iPoint5 = new h2d.col.IPoint();
            var pivot20: libs.heaps.slib.SpritePivot = leftDoor3.pivot;
            if (!pivot20.isUndefined && !pivot20.usingFactor) {
                @:bypassAccessor iPoint5.x = -Std.int(leftDoor3.pivot.coordX);
                @:bypassAccessor iPoint5.y = -Std.int(leftDoor3.pivot.coordY);
            } else {
                var pivot21: libs.heaps.slib.SpritePivot;
                pivot21 = leftDoor3.pivot;
                if (!pivot21.isUndefined && pivot21.usingFactor) {
                    @:bypassAccessor iPoint5.x = -Std.int(rawTileWidth5 * leftDoor3.pivot.centerFactorX);
                    @:bypassAccessor iPoint5.y = -Std.int(rawTileHeight5 * leftDoor3.pivot.centerFactorY);
                }
            }
        }
        leftDoor3.rawTile.dx = iPoint5.x;
        leftDoor3.rawTile.dy = iPoint5.y;
        leftDoor2.posChanged = true;
        @:bypassAccessor leftDoor2.x = value3 - leftDoor3.rawTile.width;
        leftDoor2.posChanged = true;
        var y2: Float;
        if (this.spr != null) {
            y2 = this.spr.y;
        } else {
            y2 = (this.cy + this.yr) * 24.0;
        }
        @:bypassAccessor leftDoor2.y = y2;
        var rightDoor6: libs.heaps.slib.HSprite = this.rightDoor;
        var value4: Float;
        if (this.spr != null) {
            value4 = this.spr.x;
        } else {
            value4 = (this.cx + this.xr) * 24.0;
        }
        var rightDoor7: libs.heaps.slib.HSprite = this.rightDoor;
        var iPoint6: h2d.col.IPoint;
        if (!rightDoor7.destroyed && rightDoor7.lib != null && rightDoor7.groupName != null && rightDoor7.frameData != null) {
            var frameData7: libs.heaps.slib.FrameData = rightDoor7.frameData;
            rightDoor7.rawTile.setPosition(frameData7.x, frameData7.y);
            rightDoor7.rawTile.setSize(frameData7.wid, frameData7.hei);
            var realX7: Float = frameData7.realX;
            var realY7: Float = frameData7.realY;
            var realWid7: Float = frameData7.realWid;
            var realHei7: Float = frameData7.realHei;
            iPoint6 = new h2d.col.IPoint();
            var pivot22: libs.heaps.slib.SpritePivot = rightDoor7.pivot;
            if (!pivot22.isUndefined && !pivot22.usingFactor) {
                @:bypassAccessor iPoint6.x = -Std.int(rightDoor7.pivot.coordX + realX7);
                @:bypassAccessor iPoint6.y = -Std.int(rightDoor7.pivot.coordY + realY7);
            } else {
                var pivot23: libs.heaps.slib.SpritePivot;
                pivot23 = rightDoor7.pivot;
                if (!pivot23.isUndefined && pivot23.usingFactor) {
                    @:bypassAccessor iPoint6.x = -Std.int(realWid7 * rightDoor7.pivot.centerFactorX + realX7);
                    @:bypassAccessor iPoint6.y = -Std.int(realHei7 * rightDoor7.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = rightDoor7.rawTile.width;
            var rawTileHeight6: Float = rightDoor7.rawTile.height;
            iPoint6 = new h2d.col.IPoint();
            var pivot24: libs.heaps.slib.SpritePivot = rightDoor7.pivot;
            if (!pivot24.isUndefined && !pivot24.usingFactor) {
                @:bypassAccessor iPoint6.x = -Std.int(rightDoor7.pivot.coordX);
                @:bypassAccessor iPoint6.y = -Std.int(rightDoor7.pivot.coordY);
            } else {
                var pivot25: libs.heaps.slib.SpritePivot;
                pivot25 = rightDoor7.pivot;
                if (!pivot25.isUndefined && pivot25.usingFactor) {
                    @:bypassAccessor iPoint6.x = -Std.int(rawTileWidth6 * rightDoor7.pivot.centerFactorX);
                    @:bypassAccessor iPoint6.y = -Std.int(rawTileHeight6 * rightDoor7.pivot.centerFactorY);
                }
            }
        }
        rightDoor7.rawTile.dx = iPoint6.x;
        rightDoor7.rawTile.dy = iPoint6.y;
        rightDoor6.posChanged = true;
        @:bypassAccessor rightDoor6.x = value4 + rightDoor7.rawTile.width;
        rightDoor6.posChanged = true;
        var y3: Float;
        if (this.spr != null) {
            y3 = this.spr.y;
        } else {
            y3 = (this.cy + this.yr) * 24.0;
        }
        @:bypassAccessor rightDoor6.y = y3;
        var circleClock: libs.heaps.slib.HSprite = this.circleClock;
        circleClock.posChanged = true;
        @:bypassAccessor circleClock.x = (this.cx + this.xr) * 24.0;
        circleClock.posChanged = true;
        @:bypassAccessor circleClock.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var minutesClock2: libs.heaps.slib.HSprite = this.minutesClock;
        minutesClock2.posChanged = true;
        @:bypassAccessor minutesClock2.x = (this.cx + this.xr) * 24.0;
        minutesClock2.posChanged = true;
        @:bypassAccessor minutesClock2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var hourClock2: libs.heaps.slib.HSprite = this.hourClock;
        hourClock2.posChanged = true;
        @:bypassAccessor hourClock2.x = (this.cx + this.xr) * 24.0;
        hourClock2.posChanged = true;
        @:bypassAccessor hourClock2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var minutesClock3: libs.heaps.slib.HSprite = this.minutesClock;
        var rotation: Float = minutesClock3.rotation + super.get_tmod() / 10.0 * this.speedClock;
        minutesClock3.posChanged = true;
        @:bypassAccessor minutesClock3.rotation = rotation;
        var hourClock3: libs.heaps.slib.HSprite = this.hourClock;
        var rotation2: Float = hourClock3.rotation + super.get_tmod() / 120.0 * this.speedClock;
        hourClock3.posChanged = true;
        @:bypassAccessor hourClock3.rotation = rotation2;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ScoringDoor.__eclids;
    }
}

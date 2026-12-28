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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ScoringDoor);

    public var glowDoor: HSprite;
    public var leftTriangle: HSprite;
    public var rightTriangle: HSprite;
    public var bg: HSprite;
    public var leftDoor: HSprite;
    public var rightDoor: HSprite;
    public var circleClock: HSprite;
    public var minutesClock: HSprite;
    public var hourClock: HSprite;
    public var offsetDoorGlowAlpha: Float;
    public var speedClock: Int;
    public var isOpening: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.isOpening = false;
        this.speedClock = 2;
        this.offsetDoorGlowAlpha = 0.3;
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
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        var __dcNs: Null<Bool> = null;
        var var2: Null<Float> = 0.5;
        var var5: Null<Float> = cast 1;
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var2 == null) {
            var2 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "dailyRunDoorGlow", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var2, Float);
        pivot2.centerFactorY = cast(var5, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.glowDoor = hSprite;
        this._level.scroller.addChildAt(this.glowDoor, this.curLayer);
        var var22: Null<Int> = 0;
        var var83: Null<Float> = cast 0;
        if (var83 == null) {
            var83 = 0.0;
        }
        if (var22 == null) {
            var22 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "dailyRunDoorBack", var22, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var83, Float);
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
        bg2.posChanged = true;
        bg2.scaleX = 4.5;
        var bg3: HSprite = this.bg;
        bg3.posChanged = true;
        bg3.scaleY = 4.6;
        var var107: Null<Int> = 0;
        var var109: Null<Float> = cast 0;
        var var31: Null<Float> = cast 1;
        if (var31 == null) {
            var31 = 0.0;
        }
        if (var109 == null) {
            var109 = 0.0;
        }
        if (var107 == null) {
            var107 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "dailyRunDoorLeft", var107, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var109, Float);
        pivot4.centerFactorY = cast(var31, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (__dcNs != null) {
            hSprite3.smooth = __dcNs;
        }
        this.leftDoor = hSprite3;
        this._level.scroller.addChildAt(this.leftDoor, this.curLayer - 1);
        var var127: Null<Int> = 0;
        var var129: Null<Float> = cast 1;
        var var37: Null<Float> = cast 1;
        if (var37 == null) {
            var37 = 0.0;
        }
        if (var129 == null) {
            var129 = 0.0;
        }
        if (var127 == null) {
            var127 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.common, "dailyRunDoorRight", var127, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var129, Float);
        pivot5.centerFactorY = cast(var37, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (__dcNs != null) {
            hSprite4.smooth = __dcNs;
        }
        this.rightDoor = hSprite4;
        this._level.scroller.addChildAt(this.rightDoor, this.curLayer - 1);
        var var147: Null<Int> = 0;
        var var149: Null<Float> = cast 0;
        var var44: Null<Float> = cast 0;
        if (var44 == null) {
            var44 = 0.0;
        }
        if (var149 == null) {
            var149 = 0.0;
        }
        if (var147 == null) {
            var147 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.common, "dailyRunDoorBackTriangle", var147, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var149, Float);
        pivot6.centerFactorY = cast(var44, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (__dcNs != null) {
            hSprite5.smooth = __dcNs;
        }
        this.leftTriangle = hSprite5;
        var leftTriangle2: HSprite = this.leftTriangle;
        leftTriangle2.posChanged = true;
        leftTriangle2.scaleX = 2.0;
        var leftTriangle3: HSprite = this.leftTriangle;
        leftTriangle3.posChanged = true;
        leftTriangle3.scaleY = 0.0;
        super.setGlowColor(296110, null, null, this.leftTriangle);
        this.rightDoor.addChild(this.leftTriangle);
        var var174: Null<Int> = 0;
        var var176: Null<Float> = cast 0;
        var var51: Null<Float> = cast 0;
        if (var51 == null) {
            var51 = 0.0;
        }
        if (var176 == null) {
            var176 = 0.0;
        }
        if (var174 == null) {
            var174 = 0;
        }
        var hSprite6: HSprite = new HSprite(Assets.common, "dailyRunDoorBackTriangle", var174, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite6);
        }
        var pivot7: SpritePivot = hSprite6.pivot;
        pivot7.centerFactorX = cast(var176, Float);
        pivot7.centerFactorY = cast(var51, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (__dcNs != null) {
            hSprite6.smooth = __dcNs;
        }
        this.rightTriangle = hSprite6;
        var rightTriangle2: HSprite = this.rightTriangle;
        rightTriangle2.posChanged = true;
        rightTriangle2.scaleX = -2.0;
        var rightTriangle3: HSprite = this.rightTriangle;
        rightTriangle3.posChanged = true;
        rightTriangle3.scaleY = 0.0;
        super.setGlowColor(296110, null, null, this.rightTriangle);
        this.leftDoor.addChild(this.rightTriangle);
        var var203: Null<Float> = 0.5;
        var var58: Null<Float> = 0.5;
        if (var58 == null) {
            var58 = 0.0;
        }
        if (var203 == null) {
            var203 = 0.0;
        }
        var hSprite7: HSprite = new HSprite(Assets.common, "dailyRunDoorClock", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite7);
        }
        var pivot8: SpritePivot = hSprite7.pivot;
        pivot8.centerFactorX = cast(var203, Float);
        pivot8.centerFactorY = cast(var58, Float);
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        if (__dcNs != null) {
            hSprite7.smooth = __dcNs;
        }
        this.circleClock = hSprite7;
        this._level.scroller.addChildAt(this.circleClock, this.curLayer - 1);
        var var223: Null<Float> = 0.5;
        var var64: Null<Float> = cast 1;
        if (var64 == null) {
            var64 = 0.0;
        }
        if (var223 == null) {
            var223 = 0.0;
        }
        var hSprite8: HSprite = new HSprite(Assets.common, "dailyRunDoorHandSmall", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite8);
        }
        var pivot9: SpritePivot = hSprite8.pivot;
        pivot9.centerFactorX = cast(var223, Float);
        pivot9.centerFactorY = cast(var64, Float);
        pivot9.usingFactor = true;
        pivot9.isUndefined = false;
        if (__dcNs != null) {
            hSprite8.smooth = __dcNs;
        }
        this.minutesClock = hSprite8;
        this._level.scroller.addChildAt(this.minutesClock, this.curLayer - 1);
        var var242: Null<Float> = 0.5;
        var var70: Null<Float> = cast 1;
        if (var70 == null) {
            var70 = 0.0;
        }
        if (var242 == null) {
            var242 = 0.0;
        }
        var hSprite9: HSprite = new HSprite(Assets.common, "dailyRunDoorHandBig", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite9);
        }
        var pivot10: SpritePivot = hSprite9.pivot;
        pivot10.centerFactorX = cast(var242, Float);
        pivot10.centerFactorY = cast(var70, Float);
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
        var var6: User;
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        super.onActivate(by, longPress);
        if (this._level == null) {
            var6 = null;
        } else {
            var6 = this._level.game.user;
        }
        if (var6.itemMeta.hasPermanentItem("ScoringKey")) {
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
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.circleClock.alpha; }, function(_setV:Dynamic) { this.circleClock.alpha = cast(_setV, Float); }, null, 0.0, TType.TBurnOut, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.minutesClock.alpha; }, function(_setV:Dynamic) { this.minutesClock.alpha = cast(_setV, Float); }, null, 0.0, TType.TBurnOut, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.hourClock.alpha; }, function(_setV:Dynamic) { this.hourClock.alpha = cast(_setV, Float); }, null, 0.0, TType.TBurnOut, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {}, 1000, null);
            gc.cm.__add(function() { Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_iron2.wav", hxd.res.Sound); }) : hxd.res.Sound), null); }, 0, null);
            gc.cm.__add(function() {
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.leftTriangle.scaleY; }, function(_setV: Dynamic) {
        var arg0LeftTriangle: HSprite = this.leftTriangle;
        arg0LeftTriangle.posChanged = true;
        arg0LeftTriangle.scaleY = cast(_setV, Float);
        }, null, 1.5, TType.TBurnOut, 500.0);
    }, 0, null);
            gc.cm.__add(function() {
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.rightTriangle.scaleY; }, function(_setV: Dynamic) {
        var arg0RightTriangle: HSprite = this.rightTriangle;
        arg0RightTriangle.posChanged = true;
        arg0RightTriangle.scaleY = cast(_setV, Float);
        }, null, 1.5, TType.TBurnOut, 500.0);
    }, 0, null);
            gc.cm.__add(function() {
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.rightDoor.scaleX; }, function(_setV: Dynamic) {
        var arg0RightDoor: HSprite = this.rightDoor;
        arg0RightDoor.posChanged = true;
        arg0RightDoor.scaleX = cast(_setV, Float);
        }, null, 0.5, TType.TBurnOut, 500.0);
    }, 0, null);
            gc.cm.__add(function(): Void {
            var tw2: Tweenie = this.tw;
        
        
        
        

            var _tween: Tween = tw2.create_(function(): Dynamic { return this.leftDoor.scaleX; }, function(this_: Dynamic) {
            var leftDoor2: HSprite = this.leftDoor;
            leftDoor2.posChanged = true;
            leftDoor2.scaleX = cast(this_, Float);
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
        var var6: ((Float) -> Void);
        var byTw: Tweenie = by.tw;
        var _tween:Tween = byTw.create_(function():Dynamic { return by.sprAlpha; }, function(_setV:Dynamic) { by.set_sprAlpha(cast(_setV, Float)); }, (1:Float), 0.0, null, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(function() { by.heroHead.cineHeadMode = tool.HeadMode.None; }, 0, null);
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(() -> gc.cm.__addParallel(function() { Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/daily_doorclose.wav", hxd.res.Sound); }) : hxd.res.Sound), null); }, 300, null), 0, null);
            gc.cm.__add(function() {
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.leftTriangle.scaleY; }, function(_setV: Dynamic) {
        var arg0LeftTriangle: HSprite = this.leftTriangle;
        arg0LeftTriangle.posChanged = true;
        arg0LeftTriangle.scaleY = cast(_setV, Float);
        }, null, 0.0, TType.TBurnOut, 500.0);
    }, 0, null);
            gc.cm.__add(function() {
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.rightTriangle.scaleY; }, function(_setV: Dynamic) {
        var arg0RightTriangle: HSprite = this.rightTriangle;
        arg0RightTriangle.posChanged = true;
        arg0RightTriangle.scaleY = cast(_setV, Float);
        }, null, 0.0, TType.TBurnOut, 500.0);
    }, 0, null);
            gc.cm.__add(function() {
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.rightDoor.scaleX; }, function(_setV: Dynamic) {
        var arg0RightDoor: HSprite = this.rightDoor;
        arg0RightDoor.posChanged = true;
        arg0RightDoor.scaleX = cast(_setV, Float);
        }, null, 1.0, TType.TBurnOut, 500.0);
    }, 0, null);
            gc.cm.__add(function(): Void {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function():Dynamic { return this.leftDoor.scaleX; }, function(this_: Dynamic) {
            var leftDoor2: HSprite = this.leftDoor;
            leftDoor2.posChanged = true;
            leftDoor2.scaleX = cast(this_, Float);
        }, null, 1.0, TType.TBurnOut, 500.0);
            _tween.end(() -> gc.cm.signal("endOpening"));
        }, 0, null);
            gc.cm.__add(function() {}, 0, "endOpening");
            gc.cm.__add(() -> this._level.viewport.shakeS(1.0, 0.0, 1.0), 0, null);
            gc.cm.__add(function() {
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.circleClock.alpha; }, function(_setV:Dynamic) { this.circleClock.alpha = cast(_setV, Float); }, null, 1.0, TType.TBurnOut, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.minutesClock.alpha; }, function(_setV:Dynamic) { this.minutesClock.alpha = cast(_setV, Float); }, null, 1.0, TType.TBurnOut, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween:Tween = arg0Tw.create_(function():Dynamic { return this.hourClock.alpha; }, function(_setV:Dynamic) { this.hourClock.alpha = cast(_setV, Float); }, null, 1.0, TType.TBurnOut, (1000:Float));
    }, 0, null);
            gc.cm.__add(function() {}, 1000, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.onDisposeCb = function() {
        var var5: LaunchMode;
        Main.ME.writeSave();
        var var11: Main = Main.ME;
        var11.launchGame(this._level.game.isScoring() ? LaunchMode.LoadSave : LaunchMode.NewScoringGame, null, null);
    };
        } else {
            this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_lock1.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            var var264: String = GetText.inlineL113(Lang.t, "Impossible de l'ouvrir...", null);
            if (by.life > 0 && !by.destroyed) {
                by.say(var264, null, null, null);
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
        var glowDoor2: libs.heaps.slib.HSprite = this.glowDoor;
        glowDoor2.posChanged = true;
        var var5: Float;
        if (this.spr != null) {
            var5 = this.spr.x;
        } else {
            var5 = (this.cx + this.xr) * 24.0;
        }
        glowDoor2.x = var5;
        glowDoor2.posChanged = true;
        var var36: Float;
        if (this.spr != null) {
            var36 = this.spr.y;
        } else {
            var36 = (this.cy + this.yr) * 24.0;
        }
        glowDoor2.y = var36;
        if (!this.isOpening) {
            var var45: Float = 1.0 - this.offsetDoorGlowAlpha;
            var var51: Float = Math.cos(Std.int(pr.Game.ME.ftime) / 20.0) * this.offsetDoorGlowAlpha;
            this.circleClock.alpha = this.minutesClock.alpha = this.hourClock.alpha = this.glowDoor.alpha = var45 + var51;
        }
        var bg2: libs.heaps.slib.HSprite = this.bg;
        bg2.posChanged = true;
        bg2.x = this.spr.x - this.bg.scaleX * 0.5 * 24.0;
        bg2.posChanged = true;
        bg2.y = this.spr.y - this.bg.scaleY * 24.0;
        var leftTriangle2: libs.heaps.slib.HSprite = this.leftTriangle;
        var rightDoor2: libs.heaps.slib.HSprite = this.rightDoor;
        var var20: h2d.col.IPoint;
        if (!rightDoor2.destroyed && rightDoor2.lib != null && rightDoor2.groupName != null && rightDoor2.frameData != null) {
            var frameData2: libs.heaps.slib.FrameData = rightDoor2.frameData;
            rightDoor2.rawTile.setPosition(frameData2.x, frameData2.y);
            rightDoor2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var20 = new h2d.col.IPoint();
            var pivot2: libs.heaps.slib.SpritePivot = rightDoor2.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                var20.x = -Std.int(rightDoor2.pivot.coordX + realX2);
                var20.y = -Std.int(rightDoor2.pivot.coordY + realY2);
            } else {
                var pivot3: libs.heaps.slib.SpritePivot;
                pivot3 = rightDoor2.pivot;
                if (!pivot3.isUndefined && pivot3.usingFactor) {
                    var20.x = -Std.int(realWid2 * rightDoor2.pivot.centerFactorX + realX2);
                    var20.y = -Std.int(realHei2 * rightDoor2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = rightDoor2.rawTile.width;
            var rawTileHeight: Float = rightDoor2.rawTile.height;
            var20 = new h2d.col.IPoint();
            var pivot4: libs.heaps.slib.SpritePivot = rightDoor2.pivot;
            if (!pivot4.isUndefined && !pivot4.usingFactor) {
                var20.x = -Std.int(rightDoor2.pivot.coordX);
                var20.y = -Std.int(rightDoor2.pivot.coordY);
            } else {
                var pivot5: libs.heaps.slib.SpritePivot;
                pivot5 = rightDoor2.pivot;
                if (!pivot5.isUndefined && pivot5.usingFactor) {
                    var20.x = -Std.int(rawTileWidth * rightDoor2.pivot.centerFactorX);
                    var20.y = -Std.int(rawTileHeight * rightDoor2.pivot.centerFactorY);
                }
            }
        }
        rightDoor2.rawTile.dx = var20.x;
        rightDoor2.rawTile.dy = var20.y;
        var var153: Float = -rightDoor2.rawTile.width - 1;
        var rightDoor3: libs.heaps.slib.HSprite = this.rightDoor;
        var var174: h2d.col.IPoint;
        if (!rightDoor3.destroyed && rightDoor3.lib != null && rightDoor3.groupName != null && rightDoor3.frameData != null) {
            var frameData3: libs.heaps.slib.FrameData = rightDoor3.frameData;
            rightDoor3.rawTile.setPosition(frameData3.x, frameData3.y);
            rightDoor3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var174 = new h2d.col.IPoint();
            var pivot6: libs.heaps.slib.SpritePivot = rightDoor3.pivot;
            if (!pivot6.isUndefined && !pivot6.usingFactor) {
                var174.x = -Std.int(rightDoor3.pivot.coordX + realX3);
                var174.y = -Std.int(rightDoor3.pivot.coordY + realY3);
            } else {
                var pivot7: libs.heaps.slib.SpritePivot;
                pivot7 = rightDoor3.pivot;
                if (!pivot7.isUndefined && pivot7.usingFactor) {
                    var174.x = -Std.int(realWid3 * rightDoor3.pivot.centerFactorX + realX3);
                    var174.y = -Std.int(realHei3 * rightDoor3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = rightDoor3.rawTile.width;
            var rawTileHeight2: Float = rightDoor3.rawTile.height;
            var174 = new h2d.col.IPoint();
            var pivot8: libs.heaps.slib.SpritePivot = rightDoor3.pivot;
            if (!pivot8.isUndefined && !pivot8.usingFactor) {
                var174.x = -Std.int(rightDoor3.pivot.coordX);
                var174.y = -Std.int(rightDoor3.pivot.coordY);
            } else {
                var pivot9: libs.heaps.slib.SpritePivot;
                pivot9 = rightDoor3.pivot;
                if (!pivot9.isUndefined && pivot9.usingFactor) {
                    var174.x = -Std.int(rawTileWidth2 * rightDoor3.pivot.centerFactorX);
                    var174.y = -Std.int(rawTileHeight2 * rightDoor3.pivot.centerFactorY);
                }
            }
        }
        rightDoor3.rawTile.dx = var174.x;
        rightDoor3.rawTile.dy = var174.y;
        leftTriangle2.posChanged = true;
        leftTriangle2.x = var153;
        leftTriangle2.posChanged = true;
        leftTriangle2.y = -rightDoor3.rawTile.height;
        var rightTriangle2: libs.heaps.slib.HSprite = this.rightTriangle;
        var rightDoor4: libs.heaps.slib.HSprite = this.rightDoor;
        var var267: h2d.col.IPoint;
        if (!rightDoor4.destroyed && rightDoor4.lib != null && rightDoor4.groupName != null && rightDoor4.frameData != null) {
            var frameData4: libs.heaps.slib.FrameData = rightDoor4.frameData;
            rightDoor4.rawTile.setPosition(frameData4.x, frameData4.y);
            rightDoor4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var267 = new h2d.col.IPoint();
            var pivot10: libs.heaps.slib.SpritePivot = rightDoor4.pivot;
            if (!pivot10.isUndefined && !pivot10.usingFactor) {
                var267.x = -Std.int(rightDoor4.pivot.coordX + realX4);
                var267.y = -Std.int(rightDoor4.pivot.coordY + realY4);
            } else {
                var pivot11: libs.heaps.slib.SpritePivot;
                pivot11 = rightDoor4.pivot;
                if (!pivot11.isUndefined && pivot11.usingFactor) {
                    var267.x = -Std.int(realWid4 * rightDoor4.pivot.centerFactorX + realX4);
                    var267.y = -Std.int(realHei4 * rightDoor4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = rightDoor4.rawTile.width;
            var rawTileHeight3: Float = rightDoor4.rawTile.height;
            var267 = new h2d.col.IPoint();
            var pivot12: libs.heaps.slib.SpritePivot = rightDoor4.pivot;
            if (!pivot12.isUndefined && !pivot12.usingFactor) {
                var267.x = -Std.int(rightDoor4.pivot.coordX);
                var267.y = -Std.int(rightDoor4.pivot.coordY);
            } else {
                var pivot13: libs.heaps.slib.SpritePivot;
                pivot13 = rightDoor4.pivot;
                if (!pivot13.isUndefined && pivot13.usingFactor) {
                    var267.x = -Std.int(rawTileWidth3 * rightDoor4.pivot.centerFactorX);
                    var267.y = -Std.int(rawTileHeight3 * rightDoor4.pivot.centerFactorY);
                }
            }
        }
        rightDoor4.rawTile.dx = var267.x;
        rightDoor4.rawTile.dy = var267.y;
        var var338: Float = rightDoor4.rawTile.width + 1;
        var rightDoor5: libs.heaps.slib.HSprite = this.rightDoor;
        var var359: h2d.col.IPoint;
        if (!rightDoor5.destroyed && rightDoor5.lib != null && rightDoor5.groupName != null && rightDoor5.frameData != null) {
            var frameData5: libs.heaps.slib.FrameData = rightDoor5.frameData;
            rightDoor5.rawTile.setPosition(frameData5.x, frameData5.y);
            rightDoor5.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            var359 = new h2d.col.IPoint();
            var pivot14: libs.heaps.slib.SpritePivot = rightDoor5.pivot;
            if (!pivot14.isUndefined && !pivot14.usingFactor) {
                var359.x = -Std.int(rightDoor5.pivot.coordX + realX5);
                var359.y = -Std.int(rightDoor5.pivot.coordY + realY5);
            } else {
                var pivot15: libs.heaps.slib.SpritePivot;
                pivot15 = rightDoor5.pivot;
                if (!pivot15.isUndefined && pivot15.usingFactor) {
                    var359.x = -Std.int(realWid5 * rightDoor5.pivot.centerFactorX + realX5);
                    var359.y = -Std.int(realHei5 * rightDoor5.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = rightDoor5.rawTile.width;
            var rawTileHeight4: Float = rightDoor5.rawTile.height;
            var359 = new h2d.col.IPoint();
            var pivot16: libs.heaps.slib.SpritePivot = rightDoor5.pivot;
            if (!pivot16.isUndefined && !pivot16.usingFactor) {
                var359.x = -Std.int(rightDoor5.pivot.coordX);
                var359.y = -Std.int(rightDoor5.pivot.coordY);
            } else {
                var pivot17: libs.heaps.slib.SpritePivot;
                pivot17 = rightDoor5.pivot;
                if (!pivot17.isUndefined && pivot17.usingFactor) {
                    var359.x = -Std.int(rawTileWidth4 * rightDoor5.pivot.centerFactorX);
                    var359.y = -Std.int(rawTileHeight4 * rightDoor5.pivot.centerFactorY);
                }
            }
        }
        rightDoor5.rawTile.dx = var359.x;
        rightDoor5.rawTile.dy = var359.y;
        rightTriangle2.posChanged = true;
        rightTriangle2.x = var338;
        rightTriangle2.posChanged = true;
        rightTriangle2.y = -rightDoor5.rawTile.height;
        var leftDoor2: libs.heaps.slib.HSprite = this.leftDoor;
        var var435: Float;
        if (this.spr != null) {
            var435 = this.spr.x;
        } else {
            var435 = (this.cx + this.xr) * 24.0;
        }
        var leftDoor3: libs.heaps.slib.HSprite = this.leftDoor;
        var var461: h2d.col.IPoint;
        if (!leftDoor3.destroyed && leftDoor3.lib != null && leftDoor3.groupName != null && leftDoor3.frameData != null) {
            var frameData6: libs.heaps.slib.FrameData = leftDoor3.frameData;
            leftDoor3.rawTile.setPosition(frameData6.x, frameData6.y);
            leftDoor3.rawTile.setSize(frameData6.wid, frameData6.hei);
            var realX6: Float = frameData6.realX;
            var realY6: Float = frameData6.realY;
            var realWid6: Float = frameData6.realWid;
            var realHei6: Float = frameData6.realHei;
            var461 = new h2d.col.IPoint();
            var pivot18: libs.heaps.slib.SpritePivot = leftDoor3.pivot;
            if (!pivot18.isUndefined && !pivot18.usingFactor) {
                var461.x = -Std.int(leftDoor3.pivot.coordX + realX6);
                var461.y = -Std.int(leftDoor3.pivot.coordY + realY6);
            } else {
                var pivot19: libs.heaps.slib.SpritePivot;
                pivot19 = leftDoor3.pivot;
                if (!pivot19.isUndefined && pivot19.usingFactor) {
                    var461.x = -Std.int(realWid6 * leftDoor3.pivot.centerFactorX + realX6);
                    var461.y = -Std.int(realHei6 * leftDoor3.pivot.centerFactorY + realY6);
                }
            }
        } else {
            var rawTileWidth5: Float = leftDoor3.rawTile.width;
            var rawTileHeight5: Float = leftDoor3.rawTile.height;
            var461 = new h2d.col.IPoint();
            var pivot20: libs.heaps.slib.SpritePivot = leftDoor3.pivot;
            if (!pivot20.isUndefined && !pivot20.usingFactor) {
                var461.x = -Std.int(leftDoor3.pivot.coordX);
                var461.y = -Std.int(leftDoor3.pivot.coordY);
            } else {
                var pivot21: libs.heaps.slib.SpritePivot;
                pivot21 = leftDoor3.pivot;
                if (!pivot21.isUndefined && pivot21.usingFactor) {
                    var461.x = -Std.int(rawTileWidth5 * leftDoor3.pivot.centerFactorX);
                    var461.y = -Std.int(rawTileHeight5 * leftDoor3.pivot.centerFactorY);
                }
            }
        }
        leftDoor3.rawTile.dx = var461.x;
        leftDoor3.rawTile.dy = var461.y;
        leftDoor2.posChanged = true;
        leftDoor2.x = var435 - leftDoor3.rawTile.width;
        leftDoor2.posChanged = true;
        var var536: Float;
        if (this.spr != null) {
            var536 = this.spr.y;
        } else {
            var536 = (this.cy + this.yr) * 24.0;
        }
        leftDoor2.y = var536;
        var rightDoor6: libs.heaps.slib.HSprite = this.rightDoor;
        var var545: Float;
        if (this.spr != null) {
            var545 = this.spr.x;
        } else {
            var545 = (this.cx + this.xr) * 24.0;
        }
        var rightDoor7: libs.heaps.slib.HSprite = this.rightDoor;
        var var571: h2d.col.IPoint;
        if (!rightDoor7.destroyed && rightDoor7.lib != null && rightDoor7.groupName != null && rightDoor7.frameData != null) {
            var frameData7: libs.heaps.slib.FrameData = rightDoor7.frameData;
            rightDoor7.rawTile.setPosition(frameData7.x, frameData7.y);
            rightDoor7.rawTile.setSize(frameData7.wid, frameData7.hei);
            var realX7: Float = frameData7.realX;
            var realY7: Float = frameData7.realY;
            var realWid7: Float = frameData7.realWid;
            var realHei7: Float = frameData7.realHei;
            var571 = new h2d.col.IPoint();
            var pivot22: libs.heaps.slib.SpritePivot = rightDoor7.pivot;
            if (!pivot22.isUndefined && !pivot22.usingFactor) {
                var571.x = -Std.int(rightDoor7.pivot.coordX + realX7);
                var571.y = -Std.int(rightDoor7.pivot.coordY + realY7);
            } else {
                var pivot23: libs.heaps.slib.SpritePivot;
                pivot23 = rightDoor7.pivot;
                if (!pivot23.isUndefined && pivot23.usingFactor) {
                    var571.x = -Std.int(realWid7 * rightDoor7.pivot.centerFactorX + realX7);
                    var571.y = -Std.int(realHei7 * rightDoor7.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = rightDoor7.rawTile.width;
            var rawTileHeight6: Float = rightDoor7.rawTile.height;
            var571 = new h2d.col.IPoint();
            var pivot24: libs.heaps.slib.SpritePivot = rightDoor7.pivot;
            if (!pivot24.isUndefined && !pivot24.usingFactor) {
                var571.x = -Std.int(rightDoor7.pivot.coordX);
                var571.y = -Std.int(rightDoor7.pivot.coordY);
            } else {
                var pivot25: libs.heaps.slib.SpritePivot;
                pivot25 = rightDoor7.pivot;
                if (!pivot25.isUndefined && pivot25.usingFactor) {
                    var571.x = -Std.int(rawTileWidth6 * rightDoor7.pivot.centerFactorX);
                    var571.y = -Std.int(rawTileHeight6 * rightDoor7.pivot.centerFactorY);
                }
            }
        }
        rightDoor7.rawTile.dx = var571.x;
        rightDoor7.rawTile.dy = var571.y;
        rightDoor6.posChanged = true;
        rightDoor6.x = var545 + rightDoor7.rawTile.width;
        rightDoor6.posChanged = true;
        var var646: Float;
        if (this.spr != null) {
            var646 = this.spr.y;
        } else {
            var646 = (this.cy + this.yr) * 24.0;
        }
        rightDoor6.y = var646;
        var circleClock2: libs.heaps.slib.HSprite = this.circleClock;
        circleClock2.posChanged = true;
        circleClock2.x = (this.cx + this.xr) * 24.0;
        circleClock2.posChanged = true;
        circleClock2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var minutesClock2: libs.heaps.slib.HSprite = this.minutesClock;
        minutesClock2.posChanged = true;
        minutesClock2.x = (this.cx + this.xr) * 24.0;
        minutesClock2.posChanged = true;
        minutesClock2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var hourClock2: libs.heaps.slib.HSprite = this.hourClock;
        hourClock2.posChanged = true;
        hourClock2.x = (this.cx + this.xr) * 24.0;
        hourClock2.posChanged = true;
        hourClock2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var minutesClock3: libs.heaps.slib.HSprite = this.minutesClock;
        var var717: Float = minutesClock3.rotation + super.get_tmod() / 10.0 * this.speedClock;
        minutesClock3.posChanged = true;
        minutesClock3.rotation = var717;
        var hourClock3: libs.heaps.slib.HSprite = this.hourClock;
        var var727: Float = hourClock3.rotation + super.get_tmod() / 120.0 * this.speedClock;
        hourClock3.posChanged = true;
        hourClock3.rotation = var727;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ScoringDoor.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ScoringDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isOpening ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isOpening");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ScoringDoor.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.offsetDoorGlowAlpha = 0.3;
        this.speedClock = 2;
        this.isOpening = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isOpening = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public static function __anon_24439(): Void {
    }

    public static function __anon_24441(gc: __ClosureCtx_10467): Void {
        (switch (gc) { case __ClosureCtx_10467.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_10467.Ctx(_, __param): __param; })._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.8, null, null), 300, null);
    }

    public static function __anon_24443(gc: __ClosureCtx_10467): Void {
        (switch (gc) { case __ClosureCtx_10467.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_10467.Ctx(_, __param): __param; })._level.viewport.shakeS(0.0, 0.5, 0.25), 300, null);
    }

    public static function __anon_24445(by: __ClosureCtx_10465): Void {
        (switch (by) { case __ClosureCtx_10465.Ctx(_, __param, _): __param; }).cm.__addParallel(() -> (switch (by) { case __ClosureCtx_10465.Ctx(_, _, __param): __param; })._level.fx.knockDoor(((switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).cx + (switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).xr) * 24.0 + (switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).dir * 20, ((switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).cy + (switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).yr) * 24.0 - 60.0, -(switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).dir), 300, null);
    }

    public static function __anon_24447(gc: __ClosureCtx_10467): Void {
        (switch (gc) { case __ClosureCtx_10467.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_10467.Ctx(_, __param): __param; })._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.6, null, null), 550, null);
    }

    public static function __anon_24449(gc: __ClosureCtx_10467): Void {
        (switch (gc) { case __ClosureCtx_10467.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_10467.Ctx(_, __param): __param; })._level.viewport.shakeS(0.0, 0.5, 0.25), 550, null);
    }

    public static function __anon_24451(by: __ClosureCtx_10465): Void {
        (switch (by) { case __ClosureCtx_10465.Ctx(_, __param, _): __param; }).cm.__addParallel(() -> (switch (by) { case __ClosureCtx_10465.Ctx(_, _, __param): __param; })._level.fx.knockDoor(((switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).cx + (switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).xr) * 24.0 + (switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).dir * 20, ((switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).cy + (switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).yr) * 24.0 - 60.0, -(switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).dir), 550, null);
    }

    public static function __anon_24453(gc: __ClosureCtx_10467): Void {
        (switch (gc) { case __ClosureCtx_10467.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_10467.Ctx(_, __param): __param; })._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.6, null, null), 800, null);
    }

    public static function __anon_24455(gc: __ClosureCtx_10467): Void {
        (switch (gc) { case __ClosureCtx_10467.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_10467.Ctx(_, __param): __param; })._level.viewport.shakeS(0.0, 0.5, 0.25), 800, null);
    }

    public static function __anon_24457(by: __ClosureCtx_10465): Void {
        (switch (by) { case __ClosureCtx_10465.Ctx(_, __param, _): __param; }).cm.__addParallel(() -> (switch (by) { case __ClosureCtx_10465.Ctx(_, _, __param): __param; })._level.fx.knockDoor(((switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).cx + (switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).xr) * 24.0 + (switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).dir * 20, ((switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).cy + (switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).yr) * 24.0 - 60.0, -(switch (by) { case __ClosureCtx_10465.Ctx(__param, _, _): __param; }).dir), 800, null);
    }

    public static function __anon_24459(): Void {
    }

    public static function __anon_24471(): Void {
    }

    public static function __anon_24482(gc: __ClosureCtx_10467): Void {
        var tw2: Tweenie = (switch (gc) { case __ClosureCtx_10467.Ctx(_, __param): __param; }).tw;
        
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (gc) { case __ClosureCtx_10467.Ctx(_, __param): __param; }).leftDoor.scaleX; }, function(this_: Dynamic) {
        var leftDoor2: HSprite = (switch (gc) { case __ClosureCtx_10467.Ctx(_, __param): __param; }).leftDoor;
        leftDoor2.posChanged = true;
        leftDoor2.scaleX = cast(this_, Float);
    }, null, 0.5, TType.TBurnOut, 500.0);
        _tween.end(() -> (switch (gc) { case __ClosureCtx_10467.Ctx(__param, _): __param; }).cm.signal("endOpening"));
    }

    public static function __anon_24486(): Void {
    }

    public static function __anon_24488(): Void {
    }

    public static function __anon_24490(): Void {
    }

    public static function __anon_24493(): Void {
    }

    public static function __anon_24497(): Void {
    }

    public static function __anon_24499(): Void {
    }

    public static function __anon_24511(gc: __ClosureCtx_10467): Void {
        var tw2: Tweenie = (switch (gc) { case __ClosureCtx_10467.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (gc) { case __ClosureCtx_10467.Ctx(_, __param): __param; }).leftDoor.scaleX;
        var var5: (Void -> Float) = (var4 == null ? null : () -> cast(var4(), Float));
        
        

        var _tween: Tween = tw2.create_(var5, function(this_: Dynamic) {
        var leftDoor2: HSprite = (switch (gc) { case __ClosureCtx_10467.Ctx(_, __param): __param; }).leftDoor;
        leftDoor2.posChanged = true;
        leftDoor2.scaleX = cast(this_, Float);
    }, null, 1.0, TType.TBurnOut, 500.0);
        _tween.end(() -> (switch (gc) { case __ClosureCtx_10467.Ctx(__param, _): __param; }).cm.signal("endOpening"));
    }

    public static function __anon_24515(): Void {
    }

    public static function __anon_24526(): Void {
    }
}

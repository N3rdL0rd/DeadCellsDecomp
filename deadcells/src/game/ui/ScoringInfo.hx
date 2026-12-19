// This file has been completely decompiled.
package ui;

import ui.HUD;
import tool.ScoringMode;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Process;
import ui.Text;

class ScoringInfo extends Process {
    public static var ME: ScoringInfo;

    public var killed: Bool;
    public var wrapper: h2d.Object<Dynamic>;
    public var leftPart: h2d.Object<Dynamic>;
    public var comboBG: HSprite;
    public var textComboNum: h2d.Text;
    public var textCombo: Text;
    public var fxNovaCombo: HSprite;
    public var rightPart: h2d.Object<Dynamic>;
    public var scoreBG: HSprite;
    public var textScore: h2d.Text;
    public var textTime: Text;
    public var fxNovaTime: HSprite;
    public var previousMultCombo: Int;
    public var previousTime: Int;
    public var isHidden: Bool;
    public var warningValue: Array<Int>;

    public function new(hud: HUD) {
        this.warningValue = [120, 60, 30, 20, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0];
        this.isHidden = true;
        this.previousTime = 999999;
        this.previousMultCombo = 0;
        this.killed = false;
        var var8: Null<Bool> = true;
        if (var8 == null) {
            var8 = false;
        }
        if (ScoringInfo.ME != null) {
            ScoringInfo.ME.kill(var8);
        }
        super(hud);
        ScoringInfo.ME = this;
        super.createRootInLayers(hud.root, Const.ROOT_DP_HUD);
        this.wrapper = new h2d.Object<Dynamic>(this.root);
        this.leftPart = new h2d.Object<Dynamic>(this.wrapper);
        var leftPart2: h2d.Object<Dynamic> = this.leftPart;
        var hSprite: HSprite = new HSprite(Assets.ui, "combo", 0, null);
        if (leftPart2 != null) {
            leftPart2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.comboBG = hSprite;
        this.textComboNum = new h2d.Text(Assets.fontOnlyNum16, this.leftPart);
        this.textComboNum.set_textColor(8770815);
        this.textCombo = Assets.makeText(null, null, true, this.leftPart);
        this.textCombo.set_text(GetText.inlineL113(Lang.t, "Bonus", null));
        this.textCombo.set_textColor(895743);
        this.rightPart = new h2d.Object<Dynamic>(this.wrapper);
        var rightPart2: h2d.Object<Dynamic> = this.rightPart;
        var hSprite2: HSprite = new HSprite(Assets.ui, "score", 0, null);
        if (rightPart2 != null) {
            rightPart2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.scoreBG = hSprite2;
        this.textScore = new h2d.Text(Assets.fontOnlyNum16, this.rightPart);
        this.textScore.set_textColor(8770815);
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        var hSprite3: HSprite = new HSprite(Assets.fx, "fxStrongGlow", 0, null);
        if (wrapper2 != null) {
            wrapper2.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite3.smooth = zzSmooth2;
        }
        this.fxNovaCombo = hSprite3;
        this.fxNovaCombo.blendMode = h2d.BlendMode.Add;
        var fxNovaComboPivot: SpritePivot = this.fxNovaCombo.pivot;
        fxNovaComboPivot.centerFactorX = 0.5;
        fxNovaComboPivot.centerFactorY = 0.5;
        fxNovaComboPivot.usingFactor = true;
        fxNovaComboPivot.isUndefined = false;
        var fxNovaComboColor: h3d.Vector = this.fxNovaCombo.color;
        var var42: Null<Float> = 1.0;
        if (var42 == null) {
            var42 = 1.0;
        }
        var var44: Int = Std.int(cast(var42, Float) * 255.0) << 24 | 8770815;
        fxNovaComboColor.x = (var44 >> 16 & 255) / 255.0;
        fxNovaComboColor.y = (var44 >> 8 & 255) / 255.0;
        fxNovaComboColor.z = (var44 & 255) / 255.0;
        fxNovaComboColor.w = (var44 >>> 24) / 255.0;
        var fxNovaCombo2: HSprite = this.fxNovaCombo;
        fxNovaCombo2.posChanged = true;
        fxNovaCombo2.scaleX = 0.0;
        fxNovaCombo2.posChanged = true;
        fxNovaCombo2.scaleY = 0.0;
        var wrapper3: h2d.Object<Dynamic> = this.wrapper;
        var hSprite4: HSprite = new HSprite(Assets.fx, "fxStrongGlow", 0, null);
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite4.smooth = zzSmooth3;
        }
        this.fxNovaTime = hSprite4;
        this.fxNovaTime.blendMode = h2d.BlendMode.Add;
        var fxNovaTimePivot: SpritePivot = this.fxNovaTime.pivot;
        fxNovaTimePivot.centerFactorX = 0.5;
        fxNovaTimePivot.centerFactorY = 0.5;
        fxNovaTimePivot.usingFactor = true;
        fxNovaTimePivot.isUndefined = false;
        var fxNovaTimeColor: h3d.Vector = this.fxNovaTime.color;
        var var167: Null<Float> = 1.0;
        if (var167 == null) {
            var167 = 1.0;
        }
        var var177: Int = Std.int(cast(var167, Float) * 255.0) << 24 | 15863053;
        fxNovaTimeColor.x = (var177 >> 16 & 255) / 255.0;
        fxNovaTimeColor.y = (var177 >> 8 & 255) / 255.0;
        fxNovaTimeColor.z = (var177 & 255) / 255.0;
        fxNovaTimeColor.w = (var177 >>> 24) / 255.0;
        var fxNovaTime2: HSprite = this.fxNovaTime;
        fxNovaTime2.posChanged = true;
        fxNovaTime2.scaleX = 0.0;
        fxNovaTime2.posChanged = true;
        fxNovaTime2.scaleY = 0.0;
        this.textTime = Assets.makeText(null, null, true, this.rightPart);
        this.onResize();
    }

    public function kill(instant: Bool = false): Void {
        if (this.killed) {
            return;
        }
        this.killed = true;
        if (instant) {
            this.root.alpha = 0.0;
            this.destroyed = true;
        } else {
            var tw2: Tweenie = this.tw;
            var var9: (Void -> Dynamic) = () -> this.root.y;
            var var10: (Void -> Float);
            if (var9 == null) {
                var10 = null;
            } else {
                var10 = () -> cast(var9(), Float);
            }
            var var11: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Root: h2d.Layers = this.root;
        arg0Root.posChanged = true;
        arg0Root.y = cast(_setV, Float);
    };
            var var12: ((Float) -> Void);
            var12 = var11;
            var _tween: Tween = Tweenie.inlineL357(tw2, var10, var12, null, this.root.y - 20.0, cast 1000);
            var tw3: Tweenie = this.tw;
            var var28: (Void -> Dynamic) = () -> this.root.alpha;
            var var29: (Void -> Float);
            if (var28 == null) {
                var29 = null;
            } else {
                var29 = () -> cast(var28(), Float);
            }
            var var30: ((Dynamic) -> Void) = (_setV) -> this.root.alpha = cast(_setV, Float);
            var var31: ((Float) -> Void);
            var31 = var30;
            _tween = Tweenie.inlineL357(tw3, var29, var31, null, 0.0, cast 1000);
            _tween.end(this.destroy);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (ScoringInfo.ME == this) {
            ScoringInfo.ME = null;
        }
    }

    public function checkCombo(): Void {
        var _tween: Tween;
        if (pr.Game.ME.scoring.hasBonusPoints()) {
            if (this.isHidden) {
                this.isHidden = false;
                var tw2: Tweenie;
                tw2 = this.tw;
                var wrapperX: Float;
                wrapperX = this.wrapper.x;
                var bounds: h2d.col.Bounds;
                bounds = this.leftPart.getBounds(null, null);
                var var12: (Void -> Dynamic);
                var12 = () -> this.wrapper.x;
                var var13: (Void -> Float);
                if (var12 == null) {
                    var13 = null;
                } else {
                    var13 = () -> cast(var12(), Float);
                }
                var var14: ((Dynamic) -> Void);
                var14 = function(_setV: Dynamic) {
        var arg0Wrapper: h2d.Object<Dynamic> = this.wrapper;
        arg0Wrapper.posChanged = true;
        arg0Wrapper.x = cast(_setV, Float);
    };
                var var15: ((Float) -> Void);
                var15 = var14;
                _tween = Tweenie.inlineL357(tw2, var13, var15, null, wrapperX + (bounds.xMax - bounds.xMin), 200.0);
                _tween.end(() -> this.fxCombo());
                this.previousMultCombo = pr.Game.ME.scoring.getBonusPoints();
            } else {
                var bonusPoints: Int;
                bonusPoints = pr.Game.ME.scoring.getBonusPoints();
                if (this.previousMultCombo < bonusPoints) {
                    this.fxCombo();
                }
                this.previousMultCombo = pr.Game.ME.scoring.getBonusPoints();
            }
        } else {
            if (!this.isHidden && !pr.Game.ME.scoring.hasBonusPoints()) {
                this.isHidden = true;
                var tw3: Tweenie;
                tw3 = this.tw;
                var wrapperX2: Float;
                wrapperX2 = this.wrapper.x;
                var bounds2: h2d.col.Bounds;
                bounds2 = this.leftPart.getBounds(null, null);
                var var57: (Void -> Dynamic);
                var57 = () -> this.wrapper.x;
                var var58: (Void -> Float);
                if (var57 == null) {
                    var58 = null;
                } else {
                    var58 = () -> cast(var57(), Float);
                }
                var var59: ((Dynamic) -> Void);
                var59 = function(_setV: Dynamic) {
        var arg0Wrapper: h2d.Object<Dynamic> = this.wrapper;
        arg0Wrapper.posChanged = true;
        arg0Wrapper.x = cast(_setV, Float);
    };
                var var60: ((Float) -> Void);
                var60 = var59;
                _tween = Tweenie.inlineL357(tw3, var58, var60, null, wrapperX2 - (bounds2.xMax - bounds2.xMin), 200.0);
            }
        }
    }

    public function fxCombo(): Void {
        var t: Float = 0.3;
        var tw2: Tweenie = this.tw;
        var var5: (Void -> Dynamic) = () -> this.fxNovaCombo.scaleX;
        var var6: (Void -> Float);
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0FxNovaCombo: HSprite = this.fxNovaCombo;
        arg0FxNovaCombo.posChanged = true;
        arg0FxNovaCombo.scaleX = cast(_setV, Float);
    };
        var var8: ((Float) -> Void);
        var8 = var7;
        var _tween: Tween = Tweenie.inlineL357(tw2, var6, var8, this.get_pixelScale(), 2.0 * this.get_pixelScale(), t * 1000.0);
        var tw3: Tweenie = this.tw;
        var var45: (Void -> Dynamic) = () -> this.fxNovaCombo.scaleY;
        var var46: (Void -> Float);
        if (var45 == null) {
            var46 = null;
        } else {
            var46 = () -> cast(var45(), Float);
        }
        var var47: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0FxNovaCombo: HSprite = this.fxNovaCombo;
        arg0FxNovaCombo.posChanged = true;
        arg0FxNovaCombo.scaleY = cast(_setV, Float);
    };
        var var48: ((Float) -> Void);
        var48 = var47;
        _tween = Tweenie.inlineL357(tw3, var46, var48, this.get_pixelScale(), 2.0 * this.get_pixelScale(), t * 1000.0);
        var tw4: Tweenie = this.tw;
        var var62: (Void -> Dynamic) = () -> this.fxNovaCombo.alpha;
        var var63: (Void -> Float);
        if (var62 == null) {
            var63 = null;
        } else {
            var63 = () -> cast(var62(), Float);
        }
        var var64: ((Dynamic) -> Void) = (_setV) -> this.fxNovaCombo.alpha = cast(_setV, Float);
        var var65: ((Float) -> Void);
        var65 = var64;
        _tween = Tweenie.inlineL357(tw4, var63, var65, 0.75, 0.0, t * 1000.0);
        var spr: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(this.leftPart);
        var var77: Float = 22.0 * this.get_pixelScale();
        var var81: Float = 20.0 * this.get_pixelScale();
        spr.posChanged = true;
        spr.x = var77;
        spr.posChanged = true;
        spr.y = var81;
        var text: h2d.Text = new h2d.Text(Assets.fontOnlyNum16, spr);
        var var83: String = "+" + pr.Game.ME.scoring.getBonusPoints();
        text.set_text(var83);
        var pixelScale: Float = Std.int(this.get_pixelScale());
        text.posChanged = true;
        text.scaleX = pixelScale;
        text.posChanged = true;
        text.scaleY = pixelScale;
        var var97: Float = -text.get_textWidth() * text.scaleX * 0.5;
        var var104: Float = -text.get_textHeight() * text.scaleY * 0.5;
        text.posChanged = true;
        text.x = var97;
        text.posChanged = true;
        text.y = var104;
        t = 0.3;
        var tw5: Tweenie = this.tw;
        var var108: (Void -> Dynamic) = () -> spr.scaleX;
        var var109: (Void -> Float);
        if (var108 == null) {
            var109 = null;
        } else {
            var109 = () -> cast(var108(), Float);
        }
        var var110: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        spr.posChanged = true;
        spr.scaleX = cast(_setV, Float);
    };
        var var111: ((Float) -> Void);
        var111 = var110;
        _tween = Tweenie.inlineL357(tw5, var109, var111, null, 2.0, t * 1000.0);
        var tw6: Tweenie = this.tw;
        var var119: (Void -> Dynamic) = () -> spr.scaleY;
        var var120: (Void -> Float);
        if (var119 == null) {
            var120 = null;
        } else {
            var120 = () -> cast(var119(), Float);
        }
        var var121: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        spr.posChanged = true;
        spr.scaleY = cast(_setV, Float);
    };
        var var122: ((Float) -> Void);
        var122 = var121;
        _tween = Tweenie.inlineL357(tw6, var120, var122, null, 2.0, t * 1000.0);
        var tw7: Tweenie = this.tw;
        var var131: (Void -> Dynamic) = () -> spr.alpha;
        var var132: (Void -> Float);
        if (var131 == null) {
            var132 = null;
        } else {
            var132 = () -> cast(var131(), Float);
        }
        var var133: ((Dynamic) -> Void) = (_setV) -> spr.alpha = cast(_setV, Float);
        var var134: ((Float) -> Void);
        var134 = var133;
        _tween = Tweenie.inlineL357(tw7, var132, var134, cast 1, 0.0, t * 1000.0);
        _tween.end(() -> {
        if (spr != null && spr.parent != null) {
            spr.parent.removeChild(spr);
        }
        if (text != null && text.parent != null) {
            text.parent.removeChild(text);
        }
        return;
    });
    }

    public function fxTime(): Void {
        this.previousTime = Std.int(pr.Game.ME.scoring.getTimeLeftS());
        var t: Float = 0.3;
        var tw2: Tweenie = this.tw;
        var var10: (Void -> Dynamic) = () -> this.fxNovaTime.scaleX;
        var var11: (Void -> Float);
        if (var10 == null) {
            var11 = null;
        } else {
            var11 = () -> cast(var10(), Float);
        }
        var var12: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0FxNovaTime: HSprite = this.fxNovaTime;
        arg0FxNovaTime.posChanged = true;
        arg0FxNovaTime.scaleX = cast(_setV, Float);
    };
        var var13: ((Float) -> Void);
        var13 = var12;
        var _tween: Tween = Tweenie.inlineL357(tw2, var11, var13, this.get_pixelScale() * 0.5, this.get_pixelScale(), t * 1000.0);
        var tw3: Tweenie = this.tw;
        var var44: (Void -> Dynamic) = () -> this.fxNovaTime.scaleY;
        var var45: (Void -> Float);
        if (var44 == null) {
            var45 = null;
        } else {
            var45 = () -> cast(var44(), Float);
        }
        var var46: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0FxNovaTime: HSprite = this.fxNovaTime;
        arg0FxNovaTime.posChanged = true;
        arg0FxNovaTime.scaleY = cast(_setV, Float);
    };
        var var47: ((Float) -> Void);
        var47 = var46;
        _tween = Tweenie.inlineL357(tw3, var45, var47, this.get_pixelScale() * 0.5, this.get_pixelScale(), t * 1000.0);
        var tw4: Tweenie = this.tw;
        var var61: (Void -> Dynamic) = () -> this.fxNovaTime.alpha;
        var var62: (Void -> Float);
        if (var61 == null) {
            var62 = null;
        } else {
            var62 = () -> cast(var61(), Float);
        }
        var var63: ((Dynamic) -> Void) = (_setV) -> this.fxNovaTime.alpha = cast(_setV, Float);
        var var64: ((Float) -> Void);
        var64 = var63;
        _tween = Tweenie.inlineL357(tw4, var62, var64, 0.75, 0.0, t * 1000.0);
        var spr: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(this.rightPart);
        var var76: Float = 23.0 * this.get_pixelScale();
        var var80: Float = 37.0 * this.get_pixelScale();
        spr.posChanged = true;
        spr.x = var76;
        spr.posChanged = true;
        spr.y = var80;
        var text: h2d.Text = new h2d.Text(Assets.fontOnlyNum16, spr);
        var dTime2: String = Lang.dTime(pr.Game.ME.scoring.getTimeLeftS());
        text.set_text(dTime2);
        var pixelScale: Float = Std.int(this.get_pixelScale());
        text.posChanged = true;
        text.scaleX = pixelScale;
        text.posChanged = true;
        text.scaleY = pixelScale;
        var var98: Float = -text.get_textWidth() * text.scaleX * 0.5;
        var var105: Float = -text.get_textHeight() * text.scaleY * 0.5;
        text.posChanged = true;
        text.x = var98;
        text.posChanged = true;
        text.y = var105;
        t = 0.3;
        var tw5: Tweenie = this.tw;
        var var109: (Void -> Dynamic) = () -> spr.scaleX;
        var var110: (Void -> Float);
        if (var109 == null) {
            var110 = null;
        } else {
            var110 = () -> cast(var109(), Float);
        }
        var var111: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        spr.posChanged = true;
        spr.scaleX = cast(_setV, Float);
    };
        var var112: ((Float) -> Void);
        var112 = var111;
        _tween = Tweenie.inlineL357(tw5, var110, var112, null, 2.0, t * 1000.0);
        var tw6: Tweenie = this.tw;
        var var120: (Void -> Dynamic) = () -> spr.scaleY;
        var var121: (Void -> Float);
        if (var120 == null) {
            var121 = null;
        } else {
            var121 = () -> cast(var120(), Float);
        }
        var var122: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        spr.posChanged = true;
        spr.scaleY = cast(_setV, Float);
    };
        var var123: ((Float) -> Void);
        var123 = var122;
        _tween = Tweenie.inlineL357(tw6, var121, var123, null, 2.0, t * 1000.0);
        var tw7: Tweenie = this.tw;
        var var132: (Void -> Dynamic) = () -> spr.alpha;
        var var133: (Void -> Float);
        if (var132 == null) {
            var133 = null;
        } else {
            var133 = () -> cast(var132(), Float);
        }
        var var134: ((Dynamic) -> Void) = (_setV) -> spr.alpha = cast(_setV, Float);
        var var135: ((Float) -> Void);
        var135 = var134;
        _tween = Tweenie.inlineL357(tw7, var133, var135, cast 1, 0.0, t * 1000.0);
        _tween.end(() -> {
        if (spr != null && spr.parent != null) {
            spr.parent.removeChild(spr);
        }
        if (text != null && text.parent != null) {
            text.parent.removeChild(text);
        }
        return;
    });
    }

    public override function onResize(): Void {
        super.onResize();
        var comboBG2: HSprite = this.comboBG;
        var pixelScale: Float = this.get_pixelScale();
        comboBG2.posChanged = true;
        comboBG2.scaleX = pixelScale;
        comboBG2.posChanged = true;
        comboBG2.scaleY = pixelScale;
        var textComboNum2: h2d.Text = this.textComboNum;
        var pixelScale2: Float = Std.int(this.get_pixelScale());
        textComboNum2.posChanged = true;
        textComboNum2.scaleX = pixelScale2;
        textComboNum2.posChanged = true;
        textComboNum2.scaleY = pixelScale2;
        this.textCombo.onResize();
        var scoreBG2: HSprite = this.scoreBG;
        var pixelScale3: Float = this.get_pixelScale();
        scoreBG2.posChanged = true;
        scoreBG2.scaleX = pixelScale3;
        scoreBG2.posChanged = true;
        scoreBG2.scaleY = pixelScale3;
        var textScore2: h2d.Text = this.textScore;
        var pixelScale4: Float = Std.int(this.get_pixelScale());
        textScore2.posChanged = true;
        textScore2.scaleX = pixelScale4;
        textScore2.posChanged = true;
        textScore2.scaleY = pixelScale4;
        this.textTime.onResize();
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        var var131: Float;
        if (this.isHidden) {
            var comboBG3: HSprite = this.comboBG;
            var var19: h2d.col.IPoint;
            if (!comboBG3.destroyed && comboBG3.lib != null && comboBG3.groupName != null && comboBG3.frameData != null) {
                var frameData2: FrameData;
                frameData2 = comboBG3.frameData;
                comboBG3.rawTile.setPosition(frameData2.x, frameData2.y);
                comboBG3.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float;
                realX2 = frameData2.realX;
                var realY2: Float;
                realY2 = frameData2.realY;
                var realWid2: Float;
                realWid2 = frameData2.realWid;
                var realHei2: Float;
                realHei2 = frameData2.realHei;
                var19 = new h2d.col.IPoint();
                if (!comboBG3.pivot.isUndefined && !comboBG3.pivot.usingFactor) {
                    var19.x = -Std.int(comboBG3.pivot.coordX + realX2);
                    var19.y = -Std.int(comboBG3.pivot.coordY + realY2);
                } else {
                    if (!comboBG3.pivot.isUndefined && comboBG3.pivot.usingFactor) {
                        var19.x = -Std.int(realWid2 * comboBG3.pivot.centerFactorX + realX2);
                        var19.y = -Std.int(realHei2 * comboBG3.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = comboBG3.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = comboBG3.rawTile.height;
                var19 = new h2d.col.IPoint();
                if (!comboBG3.pivot.isUndefined && !comboBG3.pivot.usingFactor) {
                    var19.x = -Std.int(comboBG3.pivot.coordX);
                    var19.y = -Std.int(comboBG3.pivot.coordY);
                } else {
                    if (!comboBG3.pivot.isUndefined && comboBG3.pivot.usingFactor) {
                        var19.x = -Std.int(rawTileWidth * comboBG3.pivot.centerFactorX);
                        var19.y = -Std.int(rawTileHeight * comboBG3.pivot.centerFactorY);
                    }
                }
            }
            comboBG3.rawTile.dx = var19.x;
            comboBG3.rawTile.dy = var19.y;
            var131 = -comboBG3.rawTile.width * this.comboBG.scaleX * this.wrapper.scaleX;
        } else {
            var131 = 0.0;
        }
        var var136: Float = var131 + 4.0 * this.get_pixelScale();
        var var141: Int = Std.int(this.get_pixelScale() * 4.0);
        wrapper2.posChanged = true;
        wrapper2.x = var136;
        wrapper2.posChanged = true;
        wrapper2.y = var141;
        var rightPart2: h2d.Object<Dynamic> = this.rightPart;
        var comboBG4: HSprite = this.comboBG;
        var var166: h2d.col.IPoint;
        if (!comboBG4.destroyed && comboBG4.lib != null && comboBG4.groupName != null && comboBG4.frameData != null) {
            var frameData3: FrameData = comboBG4.frameData;
            comboBG4.rawTile.setPosition(frameData3.x, frameData3.y);
            comboBG4.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var166 = new h2d.col.IPoint();
            if (!comboBG4.pivot.isUndefined && !comboBG4.pivot.usingFactor) {
                var166.x = -Std.int(comboBG4.pivot.coordX + realX3);
                var166.y = -Std.int(comboBG4.pivot.coordY + realY3);
            } else {
                if (!comboBG4.pivot.isUndefined && comboBG4.pivot.usingFactor) {
                    var166.x = -Std.int(realWid3 * comboBG4.pivot.centerFactorX + realX3);
                    var166.y = -Std.int(realHei3 * comboBG4.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = comboBG4.rawTile.width;
            var rawTileHeight2: Float = comboBG4.rawTile.height;
            var166 = new h2d.col.IPoint();
            if (!comboBG4.pivot.isUndefined && !comboBG4.pivot.usingFactor) {
                var166.x = -Std.int(comboBG4.pivot.coordX);
                var166.y = -Std.int(comboBG4.pivot.coordY);
            } else {
                if (!comboBG4.pivot.isUndefined && comboBG4.pivot.usingFactor) {
                    var166.x = -Std.int(rawTileWidth2 * comboBG4.pivot.centerFactorX);
                    var166.y = -Std.int(rawTileHeight2 * comboBG4.pivot.centerFactorY);
                }
            }
        }
        comboBG4.rawTile.dx = var166.x;
        comboBG4.rawTile.dy = var166.y;
        rightPart2.posChanged = true;
        rightPart2.x = comboBG4.rawTile.width * this.comboBG.scaleX;
        rightPart2.posChanged = true;
        rightPart2.y = 0.0;
        var fxNovaCombo2: HSprite = this.fxNovaCombo;
        var leftPartX: Float = this.leftPart.x;
        var comboBG5: HSprite = this.comboBG;
        var var265: h2d.col.IPoint;
        if (!comboBG5.destroyed && comboBG5.lib != null && comboBG5.groupName != null && comboBG5.frameData != null) {
            var frameData4: FrameData = comboBG5.frameData;
            comboBG5.rawTile.setPosition(frameData4.x, frameData4.y);
            comboBG5.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var265 = new h2d.col.IPoint();
            if (!comboBG5.pivot.isUndefined && !comboBG5.pivot.usingFactor) {
                var265.x = -Std.int(comboBG5.pivot.coordX + realX4);
                var265.y = -Std.int(comboBG5.pivot.coordY + realY4);
            } else {
                if (!comboBG5.pivot.isUndefined && comboBG5.pivot.usingFactor) {
                    var265.x = -Std.int(realWid4 * comboBG5.pivot.centerFactorX + realX4);
                    var265.y = -Std.int(realHei4 * comboBG5.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = comboBG5.rawTile.width;
            var rawTileHeight3: Float = comboBG5.rawTile.height;
            var265 = new h2d.col.IPoint();
            if (!comboBG5.pivot.isUndefined && !comboBG5.pivot.usingFactor) {
                var265.x = -Std.int(comboBG5.pivot.coordX);
                var265.y = -Std.int(comboBG5.pivot.coordY);
            } else {
                if (!comboBG5.pivot.isUndefined && comboBG5.pivot.usingFactor) {
                    var265.x = -Std.int(rawTileWidth3 * comboBG5.pivot.centerFactorX);
                    var265.y = -Std.int(rawTileHeight3 * comboBG5.pivot.centerFactorY);
                }
            }
        }
        comboBG5.rawTile.dx = var265.x;
        comboBG5.rawTile.dy = var265.y;
        var var338: Float = leftPartX + comboBG5.rawTile.width * this.comboBG.scaleX * 0.5;
        var leftPartY: Float = this.leftPart.y;
        var comboBG6: HSprite = this.comboBG;
        var var361: h2d.col.IPoint;
        if (!comboBG6.destroyed && comboBG6.lib != null && comboBG6.groupName != null && comboBG6.frameData != null) {
            var frameData5: FrameData = comboBG6.frameData;
            comboBG6.rawTile.setPosition(frameData5.x, frameData5.y);
            comboBG6.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            var361 = new h2d.col.IPoint();
            if (!comboBG6.pivot.isUndefined && !comboBG6.pivot.usingFactor) {
                var361.x = -Std.int(comboBG6.pivot.coordX + realX5);
                var361.y = -Std.int(comboBG6.pivot.coordY + realY5);
            } else {
                if (!comboBG6.pivot.isUndefined && comboBG6.pivot.usingFactor) {
                    var361.x = -Std.int(realWid5 * comboBG6.pivot.centerFactorX + realX5);
                    var361.y = -Std.int(realHei5 * comboBG6.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = comboBG6.rawTile.width;
            var rawTileHeight4: Float = comboBG6.rawTile.height;
            var361 = new h2d.col.IPoint();
            if (!comboBG6.pivot.isUndefined && !comboBG6.pivot.usingFactor) {
                var361.x = -Std.int(comboBG6.pivot.coordX);
                var361.y = -Std.int(comboBG6.pivot.coordY);
            } else {
                if (!comboBG6.pivot.isUndefined && comboBG6.pivot.usingFactor) {
                    var361.x = -Std.int(rawTileWidth4 * comboBG6.pivot.centerFactorX);
                    var361.y = -Std.int(rawTileHeight4 * comboBG6.pivot.centerFactorY);
                }
            }
        }
        comboBG6.rawTile.dx = var361.x;
        comboBG6.rawTile.dy = var361.y;
        fxNovaCombo2.posChanged = true;
        fxNovaCombo2.x = var338;
        fxNovaCombo2.posChanged = true;
        fxNovaCombo2.y = leftPartY + comboBG6.rawTile.height * this.comboBG.scaleY * 0.5;
        var fxNovaTime2: HSprite = this.fxNovaTime;
        var var443: Float = this.rightPart.x + 23.0 * this.get_pixelScale();
        var var450: Float = this.rightPart.y + 37.0 * this.get_pixelScale();
        fxNovaTime2.posChanged = true;
        fxNovaTime2.x = var443;
        fxNovaTime2.posChanged = true;
        fxNovaTime2.y = var450;
    }

    public override function update(): Void {
        super.update();
        this.checkCombo();
        if (pr.Game.ME.scoring.hasBonusPoints()) {
            this.textComboNum.set_text("+" + pr.Game.ME.scoring.getBonusPoints());
        }
        this.textScore.set_text(Std.string(pr.Game.ME.scoring.exploScore.get()));
        this.textTime.set_text(Lang.dTime(pr.Game.ME.scoring.getTimeLeftS()));
        if (Std.int(pr.Game.ME.scoring.getTimeLeftS()) < this.previousTime) {
            for (v in this.warningValue) {
                var var65: pr.Game;
                var65 = pr.Game.ME;
                var scoring2: ScoringMode;
                scoring2 = var65.scoring;
                if (Std.int(var65.scoring.getTimeLeftS()) == v) {
                    if (v == 120) {
                        Audio.ME.playJingle((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/daily_voice21.wav", hxd.res.Sound) : hxd.res.Sound));
                    }
                    if (v == 60) {
                        Audio.ME.playJingle((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/daily_voice11.wav", hxd.res.Sound) : hxd.res.Sound));
                    }
                    this.fxTime();
                    break;
                }
            }
        }
        this.textTime.set_textColor((pr.Game.ME.scoring.getTimeLeftS() <= 30.0 ? 15863053 : 16094725));
        var textCombo2: Text = this.textCombo;
        var var98: Float = 23.0 * this.get_pixelScale() - this.textCombo.get_textWidth() * this.textCombo.scaleX * 0.5;
        var var108: Float = 44.0 * this.get_pixelScale() - this.textCombo.get_textHeight() * this.textCombo.scaleY;
        textCombo2.posChanged = true;
        textCombo2.x = var98;
        textCombo2.posChanged = true;
        textCombo2.y = var108;
        var textComboNum2: h2d.Text = this.textComboNum;
        var var123: Float = 22.0 * this.get_pixelScale() - this.textComboNum.get_textWidth() * this.textComboNum.scaleX * 0.5;
        var var136: Float = 20.0 * this.get_pixelScale() - this.textComboNum.get_textHeight() * this.textComboNum.scaleY * 0.5;
        textComboNum2.posChanged = true;
        textComboNum2.x = var123;
        textComboNum2.posChanged = true;
        textComboNum2.y = var136;
        var textScore2: h2d.Text = this.textScore;
        var var152: Float = 33.0 * this.get_pixelScale() - this.textScore.get_textWidth() * this.textScore.scaleX * 0.5;
        var var165: Float = 14.0 * this.get_pixelScale() - this.textScore.get_textHeight() * this.textScore.scaleY * 0.5;
        textScore2.posChanged = true;
        textScore2.x = var152;
        textScore2.posChanged = true;
        textScore2.y = var165;
        var textTime2: Text = this.textTime;
        var var181: Float = 23.0 * this.get_pixelScale() - this.textTime.get_textWidth() * this.textTime.scaleX * 0.5;
        var var194: Float = 38.0 * this.get_pixelScale() - this.textTime.get_textHeight() * this.textTime.scaleY * 0.5;
        textTime2.posChanged = true;
        textTime2.x = var181;
        textTime2.posChanged = true;
        textTime2.y = var194;
    }
}

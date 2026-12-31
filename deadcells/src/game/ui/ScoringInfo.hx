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
    public var wrapper: h2d.Object;
    public var leftPart: h2d.Object;
    public var comboBG: HSprite;
    public var textComboNum: h2d.Text;
    public var textCombo: Text;
    public var fxNovaCombo: HSprite;
    public var rightPart: h2d.Object;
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
        var flag: Null<Bool> = true;
        if (flag == null) {
            flag = false;
        }
        if (ScoringInfo.ME != null) {
            ScoringInfo.ME.kill(flag);
        }
        super(hud);
        ScoringInfo.ME = this;
        super.createRootInLayers(hud.root, Const.ROOT_DP_HUD);
        this.wrapper = new h2d.Object(this.root);
        this.leftPart = new h2d.Object(this.wrapper);
        var zzSmooth0: Null<Bool> = null;
        var leftPart: h2d.Object = this.leftPart;
        var hSprite: HSprite = new HSprite(Assets.ui, "combo", 0);
        if (leftPart != null) {
            leftPart.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.comboBG = hSprite;
        this.textComboNum = new h2d.Text(Assets.fontOnlyNum16, this.leftPart);
        this.textComboNum.set_textColor(8770815);
        this.textCombo = Assets.makeText(null, null, true, this.leftPart);
        this.textCombo.set_text(GetText.inlineL113(Lang.t, "Bonus", null));
        this.textCombo.set_textColor(895743);
        this.rightPart = new h2d.Object(this.wrapper);
        var zzSmooth1: Null<Bool> = null;
        var rightPart: h2d.Object = this.rightPart;
        var hSprite2: HSprite = new HSprite(Assets.ui, "score", 0);
        if (rightPart != null) {
            rightPart.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.scoreBG = hSprite2;
        this.textScore = new h2d.Text(Assets.fontOnlyNum16, this.rightPart);
        this.textScore.set_textColor(8770815);
        var zzSmooth2: Null<Bool> = null;
        var wrapper2: h2d.Object = this.wrapper;
        var hSprite3: HSprite = new HSprite(Assets.fx, "fxStrongGlow", 0);
        if (wrapper2 != null) {
            wrapper2.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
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
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 8770815;
        fxNovaComboColor.x = (n >> 16 & 255) / 255.0;
        fxNovaComboColor.y = (n >> 8 & 255) / 255.0;
        fxNovaComboColor.z = (n & 255) / 255.0;
        fxNovaComboColor.w = (n >>> 24) / 255.0;
        var fxNovaCombo: HSprite = this.fxNovaCombo;
        fxNovaCombo.scaleX = 0.0;
        fxNovaCombo.scaleY = 0.0;
        var zzSmooth3: Null<Bool> = null;
        var wrapper3: h2d.Object = this.wrapper;
        var hSprite4: HSprite = new HSprite(Assets.fx, "fxStrongGlow", 0);
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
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
        var value2: Null<Float> = 1.0;
        if (value2 == null) {
            value2 = 1.0;
        }
        var n2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 15863053;
        fxNovaTimeColor.x = (n2 >> 16 & 255) / 255.0;
        fxNovaTimeColor.y = (n2 >> 8 & 255) / 255.0;
        fxNovaTimeColor.z = (n2 & 255) / 255.0;
        fxNovaTimeColor.w = (n2 >>> 24) / 255.0;
        var fxNovaTime: HSprite = this.fxNovaTime;
        fxNovaTime.scaleX = 0.0;
        fxNovaTime.scaleY = 0.0;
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

            var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.root.y; }, function(_setV: Dynamic) {
        var arg0Root: h2d.Layers = this.root;
        arg0Root.y = cast(_setV, Float);
    }, null, this.root.y - 20.0, cast 1000);
            var tw3: Tweenie = this.tw;

            _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.root.alpha; }, function(_setV: Dynamic): Void { this.root.alpha = cast(_setV, Float); }, null, 0.0, cast 1000);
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

                _tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.wrapper.x; }, function(_setV: Dynamic) {
        var arg0Wrapper: h2d.Object = this.wrapper;
        arg0Wrapper.x = cast(_setV, Float);
    }, null, wrapperX + (bounds.xMax - bounds.xMin), 200.0);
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

                _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.wrapper.x; }, function(_setV: Dynamic) {
        var arg0Wrapper: h2d.Object = this.wrapper;
        arg0Wrapper.x = cast(_setV, Float);
    }, null, wrapperX2 - (bounds2.xMax - bounds2.xMin), 200.0);
            }
        }
    }

    public function fxCombo(): Void {
        var t: Float = 0.3;
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fxNovaCombo.scaleX; }, function(_setV: Dynamic) {
        var arg0FxNovaCombo: HSprite = this.fxNovaCombo;
        arg0FxNovaCombo.scaleX = cast(_setV, Float);
    }, this.get_pixelScale(), 2.0 * this.get_pixelScale(), t * 1000.0);
        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fxNovaCombo.scaleY; }, function(_setV: Dynamic) {
        var arg0FxNovaCombo: HSprite = this.fxNovaCombo;
        arg0FxNovaCombo.scaleY = cast(_setV, Float);
    }, this.get_pixelScale(), 2.0 * this.get_pixelScale(), t * 1000.0);
        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fxNovaCombo.alpha; }, function(_setV: Dynamic): Void { this.fxNovaCombo.alpha = cast(_setV, Float); }, 0.75, 0.0, t * 1000.0);
        var spr: h2d.Object = new h2d.Object(this.leftPart);
        var x: Float = 22.0 * this.get_pixelScale();
        var y: Float = 20.0 * this.get_pixelScale();
        spr.x = x;
        spr.y = y;
        var text: h2d.Text = new h2d.Text(Assets.fontOnlyNum16, spr);
        var str: String = "+" + pr.Game.ME.scoring.getBonusPoints();
        text.set_text(str);
        var pixelScale: Float = Std.int(this.get_pixelScale());
        text.scaleX = pixelScale;
        text.scaleY = pixelScale;
        var x2: Float = -text.get_textWidth() * text.scaleX * 0.5;
        var y2: Float = -text.get_textHeight() * text.scaleY * 0.5;
        text.x = x2;
        text.y = y2;
        var t2: Float = 0.3;
        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return spr.scaleX; }, function(_setV: Dynamic) {
        spr.scaleX = cast(_setV, Float);
    }, null, 2.0, t2 * 1000.0);
        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return spr.scaleY; }, function(_setV: Dynamic) {
        spr.scaleY = cast(_setV, Float);
    }, null, 2.0, t2 * 1000.0);
        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return spr.alpha; }, function(_setV: Dynamic): Void { spr.alpha = cast(_setV, Float); }, cast 1, 0.0, t2 * 1000.0);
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
        Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fxNovaTime.scaleX; }, function(_setV: Dynamic) {
        var arg0FxNovaTime: HSprite = this.fxNovaTime;
        arg0FxNovaTime.scaleX = cast(_setV, Float);
    }, this.get_pixelScale() * 0.5, this.get_pixelScale(), t * 1000.0);
        Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fxNovaTime.scaleY; }, function(_setV: Dynamic) {
        var arg0FxNovaTime: HSprite = this.fxNovaTime;
        arg0FxNovaTime.scaleY = cast(_setV, Float);
    }, this.get_pixelScale() * 0.5, this.get_pixelScale(), t * 1000.0);
        Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fxNovaTime.alpha; }, function(_setV: Dynamic): Void { this.fxNovaTime.alpha = cast(_setV, Float); }, 0.75, 0.0, t * 1000.0);
        var spr: h2d.Object = new h2d.Object(this.rightPart);
        var x: Float = 23.0 * this.get_pixelScale();
        var y: Float = 37.0 * this.get_pixelScale();
        spr.x = x;
        spr.y = y;
        var text: h2d.Text = new h2d.Text(Assets.fontOnlyNum16, spr);
        text.set_text(Lang.dTime(pr.Game.ME.scoring.getTimeLeftS()));
        var pixelScale: Float = Std.int(this.get_pixelScale());
        text.scaleX = pixelScale;
        text.scaleY = pixelScale;
        var x2: Float = -text.get_textWidth() * text.scaleX * 0.5;
        var y2: Float = -text.get_textHeight() * text.scaleY * 0.5;
        text.x = x2;
        text.y = y2;
        t = 0.3;
        Tweenie.inlineL357(this.tw, function(): Dynamic { return spr.scaleX; }, function(_setV: Dynamic) {
        spr.scaleX = cast(_setV, Float);
    }, null, 2.0, t * 1000.0);
        Tweenie.inlineL357(this.tw, function(): Dynamic { return spr.scaleY; }, function(_setV: Dynamic) {
        spr.scaleY = cast(_setV, Float);
    }, null, 2.0, t * 1000.0);
        Tweenie.inlineL357(this.tw, function(): Dynamic { return spr.alpha; }, function(_setV: Dynamic): Void { spr.alpha = cast(_setV, Float); }, cast 1, 0.0, t * 1000.0).end(() -> {
        if (spr != null && spr.parent != null) {
            spr.parent.removeChild(spr);
        }
        if (text != null && text.parent != null) {
            text.parent.removeChild(text);
        }
        return;
    });
    }

    public override function onResize(): Void { super.onResize(); var comboBG2: HSprite = this.comboBG; var pixelScale: Float = this.get_pixelScale(); comboBG2.scaleX = pixelScale; comboBG2.scaleY = pixelScale; var textComboNum: h2d.Text = this.textComboNum; var pixelScale2: Int = Std.int(this.get_pixelScale()); textComboNum.scaleX = pixelScale2; textComboNum.scaleY = pixelScale2; this.textCombo.onResize(); var scoreBG2: HSprite = this.scoreBG; var pixelScale3: Float = this.get_pixelScale(); scoreBG2.scaleX = pixelScale3; scoreBG2.scaleY = pixelScale3; var textScore: h2d.Text = this.textScore; var pixelScale4: Int = Std.int(this.get_pixelScale()); textScore.scaleX = pixelScale4; textScore.scaleY = pixelScale4; this.textTime.onResize(); var wrapper: h2d.Object = this.wrapper; var value: Float; if (this.isHidden) { var comboBG3: HSprite = this.comboBG; var iPoint: h2d.col.IPoint; if (!comboBG3.destroyed && comboBG3.lib != null && comboBG3.groupName != null && comboBG3.frameData != null) { var frameData2: FrameData = comboBG3.frameData; comboBG3.rawTile.setPosition(frameData2.x, frameData2.y); comboBG3.rawTile.setSize(frameData2.wid, frameData2.hei); var realX2: Float = frameData2.realX; var realY2: Float = frameData2.realY; var realWid2: Float = frameData2.realWid; var realHei2: Float = frameData2.realHei; iPoint = new h2d.col.IPoint(); if (comboBG3.pivot.isUsingCoord()) { iPoint.x = -Std.int(comboBG3.pivot.coordX + realX2); iPoint.y = -Std.int(comboBG3.pivot.coordY + realY2); } else { if (comboBG3.pivot.isUsingFactor()) { iPoint.x = -Std.int(realWid2 * comboBG3.pivot.centerFactorX + realX2); iPoint.y = -Std.int(realHei2 * comboBG3.pivot.centerFactorY + realY2); } } } else { var rawTileWidth: Float = comboBG3.rawTile.width; var rawTileHeight: Float = comboBG3.rawTile.height; iPoint = new h2d.col.IPoint(); if (comboBG3.pivot.isUsingCoord()) { iPoint.x = -Std.int(comboBG3.pivot.coordX); iPoint.y = -Std.int(comboBG3.pivot.coordY); } else { if (comboBG3.pivot.isUsingFactor()) { iPoint.x = -Std.int(rawTileWidth * comboBG3.pivot.centerFactorX); iPoint.y = -Std.int(rawTileHeight * comboBG3.pivot.centerFactorY); } } } comboBG3.rawTile.dx = iPoint.x; comboBG3.rawTile.dy = iPoint.y; value = -comboBG3.rawTile.width * this.comboBG.scaleX * this.wrapper.scaleX; } else { value = 0.0; } var x: Float = value + 4.0 * this.get_pixelScale(); var y: Int = Std.int(this.get_pixelScale() * 4.0); wrapper.x = x; wrapper.y = y; var rightPart: h2d.Object = this.rightPart; var comboBG4: HSprite = this.comboBG; var iPoint2: h2d.col.IPoint; if (!comboBG4.destroyed && comboBG4.lib != null && comboBG4.groupName != null && comboBG4.frameData != null) { var frameData3: FrameData = comboBG4.frameData; comboBG4.rawTile.setPosition(frameData3.x, frameData3.y); comboBG4.rawTile.setSize(frameData3.wid, frameData3.hei); var realX3: Float = frameData3.realX; var realY3: Float = frameData3.realY; var realWid3: Float = frameData3.realWid; var realHei3: Float = frameData3.realHei; iPoint2 = new h2d.col.IPoint(); if (comboBG4.pivot.isUsingCoord()) { iPoint2.x = -Std.int(comboBG4.pivot.coordX + realX3); iPoint2.y = -Std.int(comboBG4.pivot.coordY + realY3); } else { if (comboBG4.pivot.isUsingFactor()) { iPoint2.x = -Std.int(realWid3 * comboBG4.pivot.centerFactorX + realX3); iPoint2.y = -Std.int(realHei3 * comboBG4.pivot.centerFactorY + realY3); } } } else { var rawTileWidth2: Float = comboBG4.rawTile.width; var rawTileHeight2: Float = comboBG4.rawTile.height; iPoint2 = new h2d.col.IPoint(); if (comboBG4.pivot.isUsingCoord()) { iPoint2.x = -Std.int(comboBG4.pivot.coordX); iPoint2.y = -Std.int(comboBG4.pivot.coordY); } else { if (comboBG4.pivot.isUsingFactor()) { iPoint2.x = -Std.int(rawTileWidth2 * comboBG4.pivot.centerFactorX); iPoint2.y = -Std.int(rawTileHeight2 * comboBG4.pivot.centerFactorY); } } } comboBG4.rawTile.dx = iPoint2.x; comboBG4.rawTile.dy = iPoint2.y; rightPart.x = comboBG4.rawTile.width * this.comboBG.scaleX; rightPart.y = 0.0; var fxNovaCombo: HSprite = this.fxNovaCombo; var leftPartX: Float = this.leftPart.x; var comboBG5: HSprite = this.comboBG; var iPoint3: h2d.col.IPoint; if (!comboBG5.destroyed && comboBG5.lib != null && comboBG5.groupName != null && comboBG5.frameData != null) { var frameData4: FrameData = comboBG5.frameData; comboBG5.rawTile.setPosition(frameData4.x, frameData4.y); comboBG5.rawTile.setSize(frameData4.wid, frameData4.hei); var realX4: Float = frameData4.realX; var realY4: Float = frameData4.realY; var realWid4: Float = frameData4.realWid; var realHei4: Float = frameData4.realHei; iPoint3 = new h2d.col.IPoint(); if (comboBG5.pivot.isUsingCoord()) { iPoint3.x = -Std.int(comboBG5.pivot.coordX + realX4); iPoint3.y = -Std.int(comboBG5.pivot.coordY + realY4); } else { if (comboBG5.pivot.isUsingFactor()) { iPoint3.x = -Std.int(realWid4 * comboBG5.pivot.centerFactorX + realX4); iPoint3.y = -Std.int(realHei4 * comboBG5.pivot.centerFactorY + realY4); } } } else { var rawTileWidth3: Float = comboBG5.rawTile.width; var rawTileHeight3: Float = comboBG5.rawTile.height; iPoint3 = new h2d.col.IPoint(); if (comboBG5.pivot.isUsingCoord()) { iPoint3.x = -Std.int(comboBG5.pivot.coordX); iPoint3.y = -Std.int(comboBG5.pivot.coordY); } else { if (comboBG5.pivot.isUsingFactor()) { iPoint3.x = -Std.int(rawTileWidth3 * comboBG5.pivot.centerFactorX); iPoint3.y = -Std.int(rawTileHeight3 * comboBG5.pivot.centerFactorY); } } } comboBG5.rawTile.dx = iPoint3.x; comboBG5.rawTile.dy = iPoint3.y; var x2: Float = leftPartX + comboBG5.rawTile.width * this.comboBG.scaleX * 0.5; var leftPartY: Float = this.leftPart.y; var comboBG6: HSprite = this.comboBG; var iPoint4: h2d.col.IPoint; if (!comboBG6.destroyed && comboBG6.lib != null && comboBG6.groupName != null && comboBG6.frameData != null) { var frameData5: FrameData = comboBG6.frameData; comboBG6.rawTile.setPosition(frameData5.x, frameData5.y); comboBG6.rawTile.setSize(frameData5.wid, frameData5.hei); var realX5: Float = frameData5.realX; var realY5: Float = frameData5.realY; var realWid5: Float = frameData5.realWid; var realHei5: Float = frameData5.realHei; iPoint4 = new h2d.col.IPoint(); if (comboBG6.pivot.isUsingCoord()) { iPoint4.x = -Std.int(comboBG6.pivot.coordX + realX5); iPoint4.y = -Std.int(comboBG6.pivot.coordY + realY5); } else { if (comboBG6.pivot.isUsingFactor()) { iPoint4.x = -Std.int(realWid5 * comboBG6.pivot.centerFactorX + realX5); iPoint4.y = -Std.int(realHei5 * comboBG6.pivot.centerFactorY + realY5); } } } else { var rawTileWidth4: Float = comboBG6.rawTile.width; var rawTileHeight4: Float = comboBG6.rawTile.height; iPoint4 = new h2d.col.IPoint(); if (comboBG6.pivot.isUsingCoord()) { iPoint4.x = -Std.int(comboBG6.pivot.coordX); iPoint4.y = -Std.int(comboBG6.pivot.coordY); } else { if (comboBG6.pivot.isUsingFactor()) { iPoint4.x = -Std.int(rawTileWidth4 * comboBG6.pivot.centerFactorX); iPoint4.y = -Std.int(rawTileHeight4 * comboBG6.pivot.centerFactorY); } } } comboBG6.rawTile.dx = iPoint4.x; comboBG6.rawTile.dy = iPoint4.y; fxNovaCombo.x = x2; fxNovaCombo.y = leftPartY + comboBG6.rawTile.height * this.comboBG.scaleY * 0.5; var fxNovaTime: HSprite = this.fxNovaTime; var x3: Float = this.rightPart.x + 23.0 * this.get_pixelScale(); var y2: Float = this.rightPart.y + 37.0 * this.get_pixelScale(); fxNovaTime.x = x3; fxNovaTime.y = y2; }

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
                var me: pr.Game;
                me = pr.Game.ME;
                var scoring: ScoringMode;
                scoring = me.scoring;
                if (Std.int(me.scoring.getTimeLeftS()) == v) {
                    if (v == 120) {
                        Audio.ME.playJingle((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/daily_voice21.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    }
                    if (v == 60) {
                        Audio.ME.playJingle((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/daily_voice11.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    }
                    this.fxTime();
                    break;
                }
            }
        }
        this.textTime.set_textColor((pr.Game.ME.scoring.getTimeLeftS() <= 30.0 ? 15863053 : 16094725));
        var textCombo: Text = this.textCombo;
        var x: Float = 23.0 * this.get_pixelScale() - this.textCombo.get_textWidth() * this.textCombo.scaleX * 0.5;
        var y: Float = 44.0 * this.get_pixelScale() - this.textCombo.get_textHeight() * this.textCombo.scaleY;
        textCombo.x = x;
        textCombo.y = y;
        var textComboNum: h2d.Text = this.textComboNum;
        var x2: Float = 22.0 * this.get_pixelScale() - this.textComboNum.get_textWidth() * this.textComboNum.scaleX * 0.5;
        var y2: Float = 20.0 * this.get_pixelScale() - this.textComboNum.get_textHeight() * this.textComboNum.scaleY * 0.5;
        textComboNum.x = x2;
        textComboNum.y = y2;
        var textScore: h2d.Text = this.textScore;
        var x3: Float = 33.0 * this.get_pixelScale() - this.textScore.get_textWidth() * this.textScore.scaleX * 0.5;
        var y3: Float = 14.0 * this.get_pixelScale() - this.textScore.get_textHeight() * this.textScore.scaleY * 0.5;
        textScore.x = x3;
        textScore.y = y3;
        var textTime: Text = this.textTime;
        var x4: Float = 23.0 * this.get_pixelScale() - this.textTime.get_textWidth() * this.textTime.scaleX * 0.5;
        var y4: Float = 38.0 * this.get_pixelScale() - this.textTime.get_textHeight() * this.textTime.scaleY * 0.5;
        textTime.x = x4;
        textTime.y = y4;
    }
}

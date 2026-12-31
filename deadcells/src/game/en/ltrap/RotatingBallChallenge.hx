// This file has been completely decompiled.
package en.ltrap;

import level.LevelAudio.Event;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;

class RotatingBallChallenge extends en.ltrap.RotatingBall {
    @:generated public static var __eclids: Array<Int> = [9167, 21092, 41441, 38538];

    @:s public var useOnChallenge: Bool = true;

    public function new(lvl: pr.Level, x: Int, y: Int, syncGroup: Int, radiusCase: Null<Float> = 3.5, newSpeed: Null<Float> = 1.0, forcedDir: Null<Int>, useOnChallenge: Bool = true) {
        super(lvl, x, y, syncGroup, radiusCase);
        this.bRadius = 16.799999999999997 * (cast(radiusCase, Float) / 4.0);
        this.useOnChallenge = useOnChallenge;
        super.overrideOnScreenPadding(Std.int(100.0 * (cast(radiusCase, Float) / 5.0)));
        if (forcedDir != null) {
            var dir: Int = (cast(forcedDir, Int) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
        }
        this.speed = cast(newSpeed, Float);
        this.angOffset = 0.0;
    }

    public override function init(): Void {
        super.init();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var s: Event = audioRecv.playEventAt((cast loader.loadCache("sfx/env/bank_trap_ball_loop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius, null, null, null);
        var fadeOutTime: Null<Float> = null;
        s.holdWhile(() -> true, true, fadeOutTime, null);
    }

    public override function setChainSprite(): Void {
        var value: Float = this.radius / Assets.gameElements.getTile("chain").width;
        var n: Int;
        if (value > 0.0) {
            var n2: Int = Std.int(value + 0.5);
            n = (n2 < value ? n2 + 1 : n2);
        } else {
            if (value < 0.0) {
                var n3: Int;
                n3 = Std.int(value - 0.5);
                n = (n3 < value ? n3 + 1 : n3);
            } else {
                n = 0;
            }
        }
        var chains: Array<libs.heaps.slib.HSprite> = ([] : Array<libs.heaps.slib.HSprite>);
        if (n > 0) {
            chains[n - 1] = cast null;
        }
        this.chains = cast chains;
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            var n4: Null<Int>;
            n4 = 0;
            var centerFactorX: Null<Float>;
            centerFactorX = (0 : Float);
            var centerFactorY: Null<Float>;
            centerFactorY = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n4 == null) {
                n4 = 0;
            }
            var e: libs.heaps.slib.HSprite;
            e = new libs.heaps.slib.HSprite(Assets.gameElements, "chain", n4, null);
            if (null != null) {
                null.addChild(e);
            }
            var ePivot: libs.heaps.slib.SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(centerFactorX, Float);
            ePivot.centerFactorY = cast(centerFactorY, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            var value2: Float;
            value2 = this.radius / this.chains.length;
            var iPoint: h2d.col.IPoint;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var eFrameData: libs.heaps.slib.FrameData;
                eFrameData = e.frameData;
                e.rawTile.setPosition(eFrameData.x, eFrameData.y);
                e.rawTile.setSize(eFrameData.wid, eFrameData.hei);
                var realX2: Float;
                realX2 = eFrameData.realX;
                var realY2: Float;
                realY2 = eFrameData.realY;
                var realWid: Float;
                realWid = eFrameData.realWid;
                var realHei: Float;
                realHei = eFrameData.realHei;
                iPoint = new h2d.col.IPoint();
                var ePivot2: libs.heaps.slib.SpritePivot;
                ePivot2 = e.pivot;
                if (!ePivot2.isUndefined && !ePivot2.usingFactor) {
                    iPoint.x = -Std.int(e.pivot.coordX + realX2);
                    iPoint.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    var ePivot3: libs.heaps.slib.SpritePivot;
                    ePivot3 = e.pivot;
                    if (!ePivot3.isUndefined && ePivot3.usingFactor) {
                        iPoint.x = -Std.int(realWid * e.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei * e.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = e.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = e.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var ePivot4: libs.heaps.slib.SpritePivot;
                ePivot4 = e.pivot;
                if (!ePivot4.isUndefined && !ePivot4.usingFactor) {
                    iPoint.x = -Std.int(e.pivot.coordX);
                    iPoint.y = -Std.int(e.pivot.coordY);
                } else {
                    var ePivot5: libs.heaps.slib.SpritePivot;
                    ePivot5 = e.pivot;
                    if (!ePivot5.isUndefined && ePivot5.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                    }
                }
            }
            var eRawTile: h2d.Tile;
            eRawTile = e.rawTile;
            e.rawTile.dx = iPoint.x;
            var eRawTile2: h2d.Tile;
            eRawTile2 = e.rawTile;
            e.rawTile.dy = iPoint.y;
            var eRawTile3: h2d.Tile;
            eRawTile3 = e.rawTile;
            var scaleX: Float;
            scaleX = value2 / e.rawTile.width;
            e.scaleX = scaleX;
            e.scaleY = scaleX;
            this._level.scroller.addChildAt(e, this.curLayer);
            this.chains[i] = e;
        }
    }

    public override function setBallSprite(): Void {
        var n: Int = Std.int(this.radius / 24.0);
        switch (n) {
            case 8:
                var n2: Null<Int> = 0;
                var centerFactorX: Null<Float> = 0.5;
                var centerFactorY: Null<Float> = 0.5;
                var rtSpriteSmooth16: Null<Bool> = null;
                var rtSpriteParent16: h2d.Object = null;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (n2 == null) {
                    n2 = 0;
                }
                var hSprite3: HSprite = new HSprite(Assets.gameElements, "spikeBallBankMedium", n2);
                if (rtSpriteParent16 != null) {
                    rtSpriteParent16.addChild(hSprite3);
                }
                var pivot4: SpritePivot = hSprite3.pivot;
                pivot4.centerFactorX = cast(centerFactorX, Float);
                pivot4.centerFactorY = cast(centerFactorY, Float);
                pivot4.usingFactor = true;
                pivot4.isUndefined = false;
                if (rtSpriteSmooth16 != null) {
                    hSprite3.smooth = rtSpriteSmooth16;
                }
                this.ball = hSprite3;
                var n3: Null<Int> = 0;
                var centerFactorX2: Null<Float> = 0.5;
                var centerFactorY2: Null<Float> = 0.5;
                var rtSpriteSmooth42: Null<Bool> = null;
                var ball3: h2d.Object = this.ball;
                if (centerFactorY2 == null) {
                    centerFactorY2 = 0.0;
                }
                if (centerFactorX2 == null) {
                    centerFactorX2 = 0.0;
                }
                if (n3 == null) {
                    n3 = 0;
                }
                var hSprite4: HSprite = new HSprite(Assets.gameElements, "spikeBallBankMedium0_glow", n3);
                if (ball3 != null) {
                    ball3.addChild(hSprite4);
                }
                var pivot5: SpritePivot = hSprite4.pivot;
                pivot5.centerFactorX = cast(centerFactorX2, Float);
                pivot5.centerFactorY = cast(centerFactorY2, Float);
                pivot5.usingFactor = true;
                pivot5.isUndefined = false;
                if (rtSpriteSmooth42 != null) {
                    hSprite4.smooth = rtSpriteSmooth42;
                }
            case 12:
                var n4: Null<Int> = 0;
                var centerFactorX3: Null<Float> = 0.5;
                var centerFactorY3: Null<Float> = 0.5;
                var rtSpriteSmooth67: Null<Bool> = null;
                var rtSpriteParent67: h2d.Object = null;
                if (centerFactorY3 == null) {
                    centerFactorY3 = 0.0;
                }
                if (centerFactorX3 == null) {
                    centerFactorX3 = 0.0;
                }
                if (n4 == null) {
                    n4 = 0;
                }
                var hSprite5: HSprite = new HSprite(Assets.gameElements, "spikeBallBankBig", n4);
                if (rtSpriteParent67 != null) {
                    rtSpriteParent67.addChild(hSprite5);
                }
                var pivot6: SpritePivot = hSprite5.pivot;
                pivot6.centerFactorX = cast(centerFactorX3, Float);
                pivot6.centerFactorY = cast(centerFactorY3, Float);
                pivot6.usingFactor = true;
                pivot6.isUndefined = false;
                if (rtSpriteSmooth67 != null) {
                    hSprite5.smooth = rtSpriteSmooth67;
                }
                this.ball = hSprite5;
                var n5: Null<Int> = 0;
                var centerFactorX4: Null<Float> = 0.5;
                var centerFactorY4: Null<Float> = 0.5;
                var rtSpriteSmooth93: Null<Bool> = null;
                var ball4: h2d.Object = this.ball;
                if (centerFactorY4 == null) {
                    centerFactorY4 = 0.0;
                }
                if (centerFactorX4 == null) {
                    centerFactorX4 = 0.0;
                }
                if (n5 == null) {
                    n5 = 0;
                }
                var hSprite6: HSprite = new HSprite(Assets.gameElements, "spikeBallBankBig0_glow", n5);
                if (ball4 != null) {
                    ball4.addChild(hSprite6);
                }
                var pivot7: SpritePivot = hSprite6.pivot;
                pivot7.centerFactorX = cast(centerFactorX4, Float);
                pivot7.centerFactorY = cast(centerFactorY4, Float);
                pivot7.usingFactor = true;
                pivot7.isUndefined = false;
                if (rtSpriteSmooth93 != null) {
                    hSprite6.smooth = rtSpriteSmooth93;
                }
            default:
                var n6: Null<Int> = 0;
                var centerFactorX5: Null<Float> = 0.5;
                var centerFactorY5: Null<Float> = 0.5;
                var rtSpriteSmooth118: Null<Bool> = null;
                var rtSpriteParent118: h2d.Object = null;
                if (centerFactorY5 == null) {
                    centerFactorY5 = 0.0;
                }
                if (centerFactorX5 == null) {
                    centerFactorX5 = 0.0;
                }
                if (n6 == null) {
                    n6 = 0;
                }
                var hSprite: HSprite = new HSprite(Assets.gameElements, "spikeBallBank", n6);
                if (rtSpriteParent118 != null) {
                    rtSpriteParent118.addChild(hSprite);
                }
                var pivot2: SpritePivot = hSprite.pivot;
                pivot2.centerFactorX = cast(centerFactorX5, Float);
                pivot2.centerFactorY = cast(centerFactorY5, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (rtSpriteSmooth118 != null) {
                    hSprite.smooth = rtSpriteSmooth118;
                }
                this.ball = hSprite;
                var n7: Null<Int> = 0;
                var centerFactorX6: Null<Float> = 0.5;
                var centerFactorY6: Null<Float> = 0.5;
                var rtSpriteSmooth144: Null<Bool> = null;
                var ball2: h2d.Object = this.ball;
                if (centerFactorY6 == null) {
                    centerFactorY6 = 0.0;
                }
                if (centerFactorX6 == null) {
                    centerFactorX6 = 0.0;
                }
                if (n7 == null) {
                    n7 = 0;
                }
                var hSprite2: HSprite = new HSprite(Assets.gameElements, "spikeBallBank0_glow", n7);
                if (ball2 != null) {
                    ball2.addChild(hSprite2);
                }
                var pivot3: SpritePivot = hSprite2.pivot;
                pivot3.centerFactorX = cast(centerFactorX6, Float);
                pivot3.centerFactorY = cast(centerFactorY6, Float);
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                if (rtSpriteSmooth144 != null) {
                    hSprite2.smooth = rtSpriteSmooth144;
                }
        }
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: 6619114 }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.ball.addShader(glowShader) : GlowKey);
        this._level.scroller.addChildAt(this.ball, this.curLayer);
        var ball5: HSprite = this.ball;
        var value: Float = this.bRadius * 2.0;
        var ball6: HSprite = this.ball;
        var offset: h2d.col.IPoint;
        if (!ball6.destroyed && ball6.lib != null && ball6.groupName != null && ball6.frameData != null) {
            var frameData: FrameData = ball6.frameData;
            ball6.rawTile.setPosition(frameData.x, frameData.y);
            ball6.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            offset = new h2d.col.IPoint();
            var pivot1: SpritePivot = ball6.pivot;
            if (!pivot1.isUndefined && !pivot1.usingFactor) {
                offset.x = -Std.int(ball6.pivot.coordX + realX2);
                offset.y = -Std.int(ball6.pivot.coordY + realY2);
            } else {
                var pivot2: SpritePivot = ball6.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                offset.x = -Std.int(realWid * ball6.pivot.centerFactorX + realX2);
                offset.y = -Std.int(realHei * ball6.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = ball6.rawTile.width;
            var rawTileHeight: Float = ball6.rawTile.height;
            offset = new h2d.col.IPoint();
            var pivot3: SpritePivot = ball6.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                offset.x = -Std.int(ball6.pivot.coordX);
                offset.y = -Std.int(ball6.pivot.coordY);
            } else {
                var pivot4: SpritePivot = ball6.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                offset.x = -Std.int(rawTileWidth * ball6.pivot.centerFactorX);
                offset.y = -Std.int(rawTileHeight * ball6.pivot.centerFactorY);
                }
            }
        }
        ball6.rawTile.dx = offset.x;
        ball6.rawTile.dy = offset.y;
        var scaleX: Float = value / ball6.rawTile.width;
        ball5.scaleX = scaleX;
        ball5.scaleY = scaleX;
    }

    public override function setBloodSprite(): Void {
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var libGroup3: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var libGroup4: LibGroup;
        var frameData2: FrameData;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName6: String;
        var libGroup5: LibGroup;
        var lib7: SpriteLib;
        var groupName7: String;
        var libGroup6: LibGroup;
        var frameData3: FrameData;
        var n: Int = Std.int(this.radius / 24.0);
        switch (n) {
            case 8:
                var ball3: HSprite = this.ball;
                                ball3.set(null, "spikeBallBloodBankMedium");
            case 12:
                var ball4: HSprite = this.ball;
                                ball4.set(null, "spikeBallBloodBankBig");
            default:
                var ball2: HSprite = this.ball;
                                ball2.set(null, "spikeBallBloodBank");
        }
    }

    public override function onHitHero(h: en.Hero): Void {
        super.onHitHero(h);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(952107008, 0.25 * this.cd.baseFps, false);
        if (!this.useOnChallenge) {
            return;
        }
        var challengeRoom: en.MIChallengeRoom = (pr.Level.inlineL41(this._level.entitiesByClass, 37352) : Array<en.MIChallengeRoom>)[0];
        if (challengeRoom != null) {
            challengeRoom.endChallenge();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.RotatingBallChallenge.__eclids;
    }
}

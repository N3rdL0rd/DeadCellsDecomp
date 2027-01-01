// This file has been completely decompiled.
package en.ltrap;

import level.LevelAudio.Event;
import libs.heaps.slib.SpriteLib;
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
        var s: Event = this._level.lAudio.playEventAt(hxd.Res.sfx.env.bank_trap_ball_loop, (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius, null, null, null);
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
            var e: libs.heaps.slib.HSprite = Assets.gameElements.h_get("chain", 0, 0, 0.5);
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
                var hSprite3: HSprite = Assets.gameElements.h_get("spikeBallBankMedium", 0, 0.5, 0.5);
                this.ball = hSprite3;
                var hSprite4: HSprite = Assets.gameElements.h_get("spikeBallBankMedium0_glow", 0, 0.5, 0.5, this.ball);
            case 12:
                var hSprite5: HSprite = Assets.gameElements.h_get("spikeBallBankBig", 0, 0.5, 0.5);
                this.ball = hSprite5;
                var hSprite6: HSprite = Assets.gameElements.h_get("spikeBallBankBig0_glow", 0, 0.5, 0.5, this.ball);
            default:
                var hSprite: HSprite = Assets.gameElements.h_get("spikeBallBank", 0, 0.5, 0.5);
                this.ball = hSprite;
                var hSprite2: HSprite = Assets.gameElements.h_get("spikeBallBank0_glow", 0, 0.5, 0.5, this.ball);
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
        cd2.setF("hitSomething", 0.25 * this.cd.baseFps, false);
        if (!this.useOnChallenge) {
            return;
        }
        var challengeRoom: en.MIChallengeRoom = this._level.getEntities(en.MIChallengeRoom)[0];
        if (challengeRoom != null) {
            challengeRoom.endChallenge();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.RotatingBallChallenge.__eclids;
    }
}

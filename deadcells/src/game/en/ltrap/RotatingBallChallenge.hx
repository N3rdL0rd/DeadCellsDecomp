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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.RotatingBallChallenge);
    public static var __eclids: Array<Int> = [9167, 21092, 41441, 38538];

    public var useOnChallenge: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, syncGroup: Int, radiusCase: Null<Float> = 3.5, newSpeed: Null<Float> = 1.0, forcedDir: Null<Int>, useOnChallenge: Bool = true) {
        this.useOnChallenge = true;
        super(lvl, x, y, syncGroup, radiusCase);
        this.bRadius = 16.799999999999997 * (cast(radiusCase, Float) / 4.0);
        this.useOnChallenge = useOnChallenge;
        super.overrideOnScreenPadding(Std.int(100.0 * (cast(radiusCase, Float) / 5.0)));
        if (forcedDir != null) {
            var var29: Int = (cast(forcedDir, Int) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var29) {
                this.onDirChange(var29);
            }
            this.dir = var29;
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
        var var49: Float = this.radius / Assets.gameElements.getTile("chain").width;
        var var14: Int;
        if (var49 > 0.0) {
            var var52: Int = Std.int(var49 + 0.5);
            var14 = (var52 < var49 ? var52 + 1 : var52);
        } else {
            if (var49 < 0.0) {
                var var57: Int;
                var57 = Std.int(var49 - 0.5);
                var14 = (var57 < var49 ? var57 + 1 : var57);
            } else {
                var14 = 0;
            }
        }
        var var17: Array<libs.heaps.slib.HSprite> = ([] : Array<libs.heaps.slib.HSprite>);
        if (var14 > 0) {
            var17[var14 - 1] = cast null;
        }
        this.chains = cast var17;
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            var var24: Null<Int>;
            var24 = 0;
            var var25: Null<Float>;
            var25 = (0 : Float);
            var var26: Null<Float>;
            var26 = 0.5;
            if (var26 == null) {
                var26 = 0.0;
            }
            if (var25 == null) {
                var25 = 0.0;
            }
            if (var24 == null) {
                var24 = 0;
            }
            var e: libs.heaps.slib.HSprite;
            e = new libs.heaps.slib.HSprite(Assets.gameElements, "chain", var24, null);
            if (null != null) {
                null.addChild(e);
            }
            var ePivot: libs.heaps.slib.SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var25, Float);
            ePivot.centerFactorY = cast(var26, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            var var85: Float;
            var85 = this.radius / this.chains.length;
            var var41: h2d.col.IPoint;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var eFrameData: libs.heaps.slib.FrameData;
                eFrameData = e.frameData;
                e.rawTile.setPosition(eFrameData.x, eFrameData.y);
                e.rawTile.setSize(eFrameData.wid, eFrameData.hei);
                var realX2: Float;
                realX2 = eFrameData.realX;
                var realY2: Float;
                realY2 = eFrameData.realY;
                var realWid2: Float;
                realWid2 = eFrameData.realWid;
                var realHei2: Float;
                realHei2 = eFrameData.realHei;
                var41 = new h2d.col.IPoint();
                var ePivot2: libs.heaps.slib.SpritePivot;
                ePivot2 = e.pivot;
                if (!ePivot2.isUndefined && !ePivot2.usingFactor) {
                    var41.x = -Std.int(e.pivot.coordX + realX2);
                    var41.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    var ePivot3: libs.heaps.slib.SpritePivot;
                    ePivot3 = e.pivot;
                    if (!ePivot3.isUndefined && ePivot3.usingFactor) {
                        var41.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                        var41.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = e.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = e.rawTile.height;
                var41 = new h2d.col.IPoint();
                var ePivot4: libs.heaps.slib.SpritePivot;
                ePivot4 = e.pivot;
                if (!ePivot4.isUndefined && !ePivot4.usingFactor) {
                    var41.x = -Std.int(e.pivot.coordX);
                    var41.y = -Std.int(e.pivot.coordY);
                } else {
                    var ePivot5: libs.heaps.slib.SpritePivot;
                    ePivot5 = e.pivot;
                    if (!ePivot5.isUndefined && ePivot5.usingFactor) {
                        var41.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                        var41.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                    }
                }
            }
            var eRawTile: h2d.Tile;
            eRawTile = e.rawTile;
            e.rawTile.dx = var41.x;
            var eRawTile2: h2d.Tile;
            eRawTile2 = e.rawTile;
            e.rawTile.dy = var41.y;
            var eRawTile3: h2d.Tile;
            eRawTile3 = e.rawTile;
            var var163: Float;
            var163 = var85 / e.rawTile.width;
            e.posChanged = true;
            e.scaleX = var163;
            e.posChanged = true;
            e.scaleY = var163;
            this._level.scroller.addChildAt(e, this.curLayer);
            this.chains[i] = e;
        }
    }

    public override function setBallSprite(): Void {
        var var4: Int = Std.int(this.radius / 24.0);
        switch (var4) {
            case 8:
                var var82: Null<Int> = 0;
                var var84: Null<Float> = 0.5;
                var var86: Null<Float> = 0.5;
                var rtSpriteSmooth16: Null<Bool> = null;
                var rtSpriteParent16: h2d.Object<Dynamic> = null;
                if (var86 == null) {
                    var86 = 0.0;
                }
                if (var84 == null) {
                    var84 = 0.0;
                }
                if (var82 == null) {
                    var82 = 0;
                }
                var hSprite3: HSprite = new HSprite(Assets.gameElements, "spikeBallBankMedium", var82);
                if (rtSpriteParent16 != null) {
                    rtSpriteParent16.addChild(hSprite3);
                }
                var pivot4: SpritePivot = hSprite3.pivot;
                pivot4.centerFactorX = cast(var84, Float);
                pivot4.centerFactorY = cast(var86, Float);
                pivot4.usingFactor = true;
                pivot4.isUndefined = false;
                if (rtSpriteSmooth16 != null) {
                    hSprite3.smooth = rtSpriteSmooth16;
                }
                this.ball = hSprite3;
                var var105: Null<Int> = 0;
                var var107: Null<Float> = 0.5;
                var var109: Null<Float> = 0.5;
                var rtSpriteSmooth42: Null<Bool> = null;
                var ball3: h2d.Object<Dynamic> = this.ball;
                if (var109 == null) {
                    var109 = 0.0;
                }
                if (var107 == null) {
                    var107 = 0.0;
                }
                if (var105 == null) {
                    var105 = 0;
                }
                var hSprite4: HSprite = new HSprite(Assets.gameElements, "spikeBallBankMedium0_glow", var105);
                if (ball3 != null) {
                    ball3.addChild(hSprite4);
                }
                var pivot5: SpritePivot = hSprite4.pivot;
                pivot5.centerFactorX = cast(var107, Float);
                pivot5.centerFactorY = cast(var109, Float);
                pivot5.usingFactor = true;
                pivot5.isUndefined = false;
                if (rtSpriteSmooth42 != null) {
                    hSprite4.smooth = rtSpriteSmooth42;
                }
            case 12:
                var var129: Null<Int> = 0;
                var var131: Null<Float> = 0.5;
                var var133: Null<Float> = 0.5;
                var rtSpriteSmooth67: Null<Bool> = null;
                var rtSpriteParent67: h2d.Object<Dynamic> = null;
                if (var133 == null) {
                    var133 = 0.0;
                }
                if (var131 == null) {
                    var131 = 0.0;
                }
                if (var129 == null) {
                    var129 = 0;
                }
                var hSprite5: HSprite = new HSprite(Assets.gameElements, "spikeBallBankBig", var129);
                if (rtSpriteParent67 != null) {
                    rtSpriteParent67.addChild(hSprite5);
                }
                var pivot6: SpritePivot = hSprite5.pivot;
                pivot6.centerFactorX = cast(var131, Float);
                pivot6.centerFactorY = cast(var133, Float);
                pivot6.usingFactor = true;
                pivot6.isUndefined = false;
                if (rtSpriteSmooth67 != null) {
                    hSprite5.smooth = rtSpriteSmooth67;
                }
                this.ball = hSprite5;
                var var152: Null<Int> = 0;
                var var154: Null<Float> = 0.5;
                var var156: Null<Float> = 0.5;
                var rtSpriteSmooth93: Null<Bool> = null;
                var ball4: h2d.Object<Dynamic> = this.ball;
                if (var156 == null) {
                    var156 = 0.0;
                }
                if (var154 == null) {
                    var154 = 0.0;
                }
                if (var152 == null) {
                    var152 = 0;
                }
                var hSprite6: HSprite = new HSprite(Assets.gameElements, "spikeBallBankBig0_glow", var152);
                if (ball4 != null) {
                    ball4.addChild(hSprite6);
                }
                var pivot7: SpritePivot = hSprite6.pivot;
                pivot7.centerFactorX = cast(var154, Float);
                pivot7.centerFactorY = cast(var156, Float);
                pivot7.usingFactor = true;
                pivot7.isUndefined = false;
                if (rtSpriteSmooth93 != null) {
                    hSprite6.smooth = rtSpriteSmooth93;
                }
            default:
                var var5: Null<Int> = 0;
                var var6: Null<Float> = 0.5;
                var var7: Null<Float> = 0.5;
                var rtSpriteSmooth118: Null<Bool> = null;
                var rtSpriteParent118: h2d.Object<Dynamic> = null;
                if (var7 == null) {
                    var7 = 0.0;
                }
                if (var6 == null) {
                    var6 = 0.0;
                }
                if (var5 == null) {
                    var5 = 0;
                }
                var hSprite: HSprite = new HSprite(Assets.gameElements, "spikeBallBank", var5);
                if (rtSpriteParent118 != null) {
                    rtSpriteParent118.addChild(hSprite);
                }
                var pivot2: SpritePivot = hSprite.pivot;
                pivot2.centerFactorX = cast(var6, Float);
                pivot2.centerFactorY = cast(var7, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (rtSpriteSmooth118 != null) {
                    hSprite.smooth = rtSpriteSmooth118;
                }
                this.ball = hSprite;
                var var64: Null<Int> = 0;
                var var66: Null<Float> = 0.5;
                var var24: Null<Float> = 0.5;
                var rtSpriteSmooth144: Null<Bool> = null;
                var ball2: h2d.Object<Dynamic> = this.ball;
                if (var24 == null) {
                    var24 = 0.0;
                }
                if (var66 == null) {
                    var66 = 0.0;
                }
                if (var64 == null) {
                    var64 = 0;
                }
                var hSprite2: HSprite = new HSprite(Assets.gameElements, "spikeBallBank0_glow", var64);
                if (ball2 != null) {
                    ball2.addChild(hSprite2);
                }
                var pivot3: SpritePivot = hSprite2.pivot;
                pivot3.centerFactorX = cast(var66, Float);
                pivot3.centerFactorY = cast(var24, Float);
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
        var var184: Float = this.bRadius * 2.0;
        var ball6: HSprite = this.ball;
        var offset: h2d.col.IPoint;
        if (!ball6.destroyed && ball6.lib != null && ball6.groupName != null && ball6.frameData != null) {
            var frameData2: FrameData = ball6.frameData;
            ball6.rawTile.setPosition(frameData2.x, frameData2.y);
            ball6.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            offset = new h2d.col.IPoint();
            var pivot1: SpritePivot = ball6.pivot;
            if (!pivot1.isUndefined && !pivot1.usingFactor) {
                offset.x = -Std.int(ball6.pivot.coordX + realX2);
                offset.y = -Std.int(ball6.pivot.coordY + realY2);
            } else {
                var pivot2: SpritePivot = ball6.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                offset.x = -Std.int(realWid2 * ball6.pivot.centerFactorX + realX2);
                offset.y = -Std.int(realHei2 * ball6.pivot.centerFactorY + realY2);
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
        var var262: Float = var184 / ball6.rawTile.width;
        ball5.posChanged = true;
        ball5.scaleX = var262;
        ball5.posChanged = true;
        ball5.scaleY = var262;
    }

    public override function setBloodSprite(): Void {
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var17: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var54: LibGroup;
        var var22: FrameData;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var123: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var128: LibGroup;
        var var131: FrameData;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName6: String;
        var var208: LibGroup;
        var lib7: SpriteLib;
        var groupName7: String;
        var var213: LibGroup;
        var var216: FrameData;
        var var4: Int = Std.int(this.radius / 24.0);
        switch (var4) {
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

    public override function getCLID(): Int {
        return en.ltrap.RotatingBallChallenge.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.useOnChallenge ? 1 : 0);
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
        schema.fieldsNames.push("useOnChallenge");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.RotatingBallChallenge.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.useOnChallenge = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.useOnChallenge = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.RotatingBallChallenge.__eclids;
    }
}

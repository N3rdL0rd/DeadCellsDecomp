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
        var var14: Int;
        var var57: Int;
        var var24: Null<Int>;
        var var25: Null<Float>;
        var var26: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var var85: Float;
        var eFrameData: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var41: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var eRawTile: h2d.Tile;
        var eRawTile2: h2d.Tile;
        var eRawTile3: h2d.Tile;
        var var163: Float;
        var var49: Float = this.radius / Assets.gameElements.getTile("chain", 0, (null : libs.heaps.slib.TileFlipMode)).width;
        if (var49 > 0.0) {
            var var52: Int = Std.int(var49 + 0.5);
            var14 = (var52 < var49 ? var52 + 1 : var52);
        } else {
            if (var49 < 0.0) {
                var57 = Std.int(var49 - 0.5);
                var14 = (var57 < var49 ? var57 + 1 : var57);
            } else {
                var14 = 0;
            }
        }
        var var17: Array<HSprite> = ([] : Array<HSprite>);
        if (var14 > 0) {
            var17[var14 - 1] = cast null;
        }
        this.chains = var17;
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            var24 = 0;
            var25 = cast 0;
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
            e = new HSprite(Assets.gameElements, "chain", var24, null);
            if (null != null) {
                null.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var25, Float);
            ePivot.centerFactorY = cast(var26, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            var85 = this.radius / this.chains.length;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                eFrameData = e.frameData;
                e.rawTile.setPosition(eFrameData.x, eFrameData.y);
                e.rawTile.setSize(eFrameData.wid, eFrameData.hei);
                realX2 = eFrameData.realX;
                realY2 = eFrameData.realY;
                realWid2 = eFrameData.realWid;
                realHei2 = eFrameData.realHei;
                var41 = new h2d.col.IPoint();
                if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                    var41.x = -Std.int(e.pivot.coordX + realX2);
                    var41.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                        var41.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                        var41.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                rawTileWidth = e.rawTile.width;
                rawTileHeight = e.rawTile.height;
                var41 = new h2d.col.IPoint();
                if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                    var41.x = -Std.int(e.pivot.coordX);
                    var41.y = -Std.int(e.pivot.coordY);
                } else {
                    if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                        var41.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                        var41.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                    }
                }
            }
            eRawTile = e.rawTile;
            e.rawTile.dx = var41.x;
            eRawTile2 = e.rawTile;
            e.rawTile.dy = var41.y;
            eRawTile3 = e.rawTile;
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
        var var49: h2d.col.IPoint;
        var var4: Int = Std.int(this.radius / 24.0);
        switch (var4) {
            case 8:
                var var82: Null<Int> = 0;
                var var84: Null<Float> = 0.5;
                var var86: Null<Float> = 0.5;
                if (var86 == null) {
                    var86 = 0.0;
                }
                if (var84 == null) {
                    var84 = 0.0;
                }
                if (var82 == null) {
                    var82 = 0;
                }
                var hSprite3: HSprite = new HSprite(Assets.gameElements, "spikeBallBankMedium", var82, null);
                if (null != null) {
                    null.addChild(hSprite3);
                }
                var pivot4: SpritePivot = hSprite3.pivot;
                pivot4.centerFactorX = cast(var84, Float);
                pivot4.centerFactorY = cast(var86, Float);
                pivot4.usingFactor = true;
                pivot4.isUndefined = false;
                if (null != null) {
                    hSprite3.smooth = null;
                }
                this.ball = hSprite3;
                var var105: Null<Int> = 0;
                var var107: Null<Float> = 0.5;
                var var109: Null<Float> = 0.5;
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
                var hSprite4: HSprite = new HSprite(Assets.gameElements, "spikeBallBankMedium0_glow", var105, null);
                if (ball3 != null) {
                    ball3.addChild(hSprite4);
                }
                var pivot5: SpritePivot = hSprite4.pivot;
                pivot5.centerFactorX = cast(var107, Float);
                pivot5.centerFactorY = cast(var109, Float);
                pivot5.usingFactor = true;
                pivot5.isUndefined = false;
                if (null != null) {
                    hSprite4.smooth = null;
                }
            case 12:
                var var129: Null<Int> = 0;
                var var131: Null<Float> = 0.5;
                var var133: Null<Float> = 0.5;
                if (var133 == null) {
                    var133 = 0.0;
                }
                if (var131 == null) {
                    var131 = 0.0;
                }
                if (var129 == null) {
                    var129 = 0;
                }
                var hSprite5: HSprite = new HSprite(Assets.gameElements, "spikeBallBankBig", var129, null);
                if (null != null) {
                    null.addChild(hSprite5);
                }
                var pivot6: SpritePivot = hSprite5.pivot;
                pivot6.centerFactorX = cast(var131, Float);
                pivot6.centerFactorY = cast(var133, Float);
                pivot6.usingFactor = true;
                pivot6.isUndefined = false;
                if (null != null) {
                    hSprite5.smooth = null;
                }
                this.ball = hSprite5;
                var var152: Null<Int> = 0;
                var var154: Null<Float> = 0.5;
                var var156: Null<Float> = 0.5;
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
                var hSprite6: HSprite = new HSprite(Assets.gameElements, "spikeBallBankBig0_glow", var152, null);
                if (ball4 != null) {
                    ball4.addChild(hSprite6);
                }
                var pivot7: SpritePivot = hSprite6.pivot;
                pivot7.centerFactorX = cast(var154, Float);
                pivot7.centerFactorY = cast(var156, Float);
                pivot7.usingFactor = true;
                pivot7.isUndefined = false;
                if (null != null) {
                    hSprite6.smooth = null;
                }
            default:
                var var5: Null<Int> = 0;
                var var6: Null<Float> = 0.5;
                var var7: Null<Float> = 0.5;
                if (var7 == null) {
                    var7 = 0.0;
                }
                if (var6 == null) {
                    var6 = 0.0;
                }
                if (var5 == null) {
                    var5 = 0;
                }
                var hSprite: HSprite = new HSprite(Assets.gameElements, "spikeBallBank", var5, null);
                if (null != null) {
                    null.addChild(hSprite);
                }
                var pivot2: SpritePivot = hSprite.pivot;
                pivot2.centerFactorX = cast(var6, Float);
                pivot2.centerFactorY = cast(var7, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (null != null) {
                    hSprite.smooth = null;
                }
                this.ball = hSprite;
                var var64: Null<Int> = 0;
                var var66: Null<Float> = 0.5;
                var var24: Null<Float> = 0.5;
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
                var hSprite2: HSprite = new HSprite(Assets.gameElements, "spikeBallBank0_glow", var64, null);
                if (ball2 != null) {
                    ball2.addChild(hSprite2);
                }
                var pivot3: SpritePivot = hSprite2.pivot;
                pivot3.centerFactorX = cast(var66, Float);
                pivot3.centerFactorY = cast(var24, Float);
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                if (null != null) {
                    hSprite2.smooth = null;
                }
        }
        var var33: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var33[0] = cast { inner: 6619114 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var33);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.ball.addShader(glowShader) : GlowKey);
        this._level.scroller.addChildAt(this.ball, this.curLayer);
        var ball5: HSprite = this.ball;
        var var184: Float = this.bRadius * 2.0;
        var ball6: HSprite = this.ball;
        if (!ball6.destroyed && ball6.lib != null && ball6.groupName != null && ball6.frameData != null) {
            var frameData2: FrameData = ball6.frameData;
            ball6.rawTile.setPosition(frameData2.x, frameData2.y);
            ball6.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var49 = new h2d.col.IPoint();
            if (!ball6.pivot.isUndefined && !ball6.pivot.usingFactor) {
                var49.x = -Std.int(ball6.pivot.coordX + realX2);
                var49.y = -Std.int(ball6.pivot.coordY + realY2);
            } else {
                if (!ball6.pivot.isUndefined && ball6.pivot.usingFactor) {
                    var49.x = -Std.int(realWid2 * ball6.pivot.centerFactorX + realX2);
                    var49.y = -Std.int(realHei2 * ball6.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = ball6.rawTile.width;
            var rawTileHeight: Float = ball6.rawTile.height;
            var49 = new h2d.col.IPoint();
            if (!ball6.pivot.isUndefined && !ball6.pivot.usingFactor) {
                var49.x = -Std.int(ball6.pivot.coordX);
                var49.y = -Std.int(ball6.pivot.coordY);
            } else {
                if (!ball6.pivot.isUndefined && ball6.pivot.usingFactor) {
                    var49.x = -Std.int(rawTileWidth * ball6.pivot.centerFactorX);
                    var49.y = -Std.int(rawTileHeight * ball6.pivot.centerFactorY);
                }
            }
        }
        ball6.rawTile.dx = var49.x;
        ball6.rawTile.dy = var49.y;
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
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (ball3.allocated && ball3.lib != null) {
                        ball3.lib.removeChild(ball3);
                    }
                    ball3.lib = null;
                    if (ball3.allocated) {
                        ball3.lib.addChild(ball3);
                    }
                    if (ball3.pivot.isUndefined) {
                        pivot3 = ball3.pivot;
                        pivot3.centerFactorX = ball3.lib.defaultCenterX;
                        pivot3.centerFactorY = ball3.lib.defaultCenterY;
                        pivot3.usingFactor = true;
                        pivot3.isUndefined = false;
                    }
                }
                if (ball3.groupName != "spikeBallBloodBankMedium") {
                    ball3.groupName = "spikeBallBloodBankMedium";
                }
                if (!ball3.destroyed && ball3.lib != null && ball3.groupName != null) {
                    lib4 = ball3.lib;
                    groupName4 = ball3.groupName;
                    if (groupName4 == null) {
                        var123 = lib4.currentGroup;
                    } else {
                        var123 = lib4.groups.get(groupName4);
                    }
                    ball3.group = var123;
                    lib5 = ball3.lib;
                    groupName5 = ball3.groupName;
                    if (groupName5 == null) {
                        var128 = lib5.currentGroup;
                    } else {
                        var128 = lib5.groups.get(groupName5);
                    }
                    if (var128 == null) {
                        var131 = null;
                    } else {
                        var131 = var128.frames[0];
                    }
                    ball3.frameData = var131;
                    if (ball3.frameData == null) {
                        throw 'Unknown frame: ${ball3.groupName}(${0})';
                    }
                    if (ball3.rawTile == null) {
                        ball3.rawTile = ball3.lib.pages[ball3.frameData.page].clone();
                    } else {
                        ball3.rawTile.setTexture(ball3.lib.pages[ball3.frameData.page].innerTex);
                    }
                    if (ball3.lastPage != ball3.frameData.page && ball3.onPageChange != null) {
                        ball3.onPageChange();
                    }
                    ball3.lastPage = ball3.frameData.page;
                    ball3.setFrame(0);
                } else {
                    ball3.setEmptyTexture();
                }
            case 12:
                var ball4: HSprite = this.ball;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (ball4.allocated && ball4.lib != null) {
                        ball4.lib.removeChild(ball4);
                    }
                    ball4.lib = null;
                    if (ball4.allocated) {
                        ball4.lib.addChild(ball4);
                    }
                    if (ball4.pivot.isUndefined) {
                        pivot4 = ball4.pivot;
                        pivot4.centerFactorX = ball4.lib.defaultCenterX;
                        pivot4.centerFactorY = ball4.lib.defaultCenterY;
                        pivot4.usingFactor = true;
                        pivot4.isUndefined = false;
                    }
                }
                if (ball4.groupName != "spikeBallBloodBankBig") {
                    ball4.groupName = "spikeBallBloodBankBig";
                }
                if (!ball4.destroyed && ball4.lib != null && ball4.groupName != null) {
                    lib6 = ball4.lib;
                    groupName6 = ball4.groupName;
                    if (groupName6 == null) {
                        var208 = lib6.currentGroup;
                    } else {
                        var208 = lib6.groups.get(groupName6);
                    }
                    ball4.group = var208;
                    lib7 = ball4.lib;
                    groupName7 = ball4.groupName;
                    if (groupName7 == null) {
                        var213 = lib7.currentGroup;
                    } else {
                        var213 = lib7.groups.get(groupName7);
                    }
                    if (var213 == null) {
                        var216 = null;
                    } else {
                        var216 = var213.frames[0];
                    }
                    ball4.frameData = var216;
                    if (ball4.frameData == null) {
                        throw 'Unknown frame: ${ball4.groupName}(${0})';
                    }
                    if (ball4.rawTile == null) {
                        ball4.rawTile = ball4.lib.pages[ball4.frameData.page].clone();
                    } else {
                        ball4.rawTile.setTexture(ball4.lib.pages[ball4.frameData.page].innerTex);
                    }
                    if (ball4.lastPage != ball4.frameData.page && ball4.onPageChange != null) {
                        ball4.onPageChange();
                    }
                    ball4.lastPage = ball4.frameData.page;
                    ball4.setFrame(0);
                } else {
                    ball4.setEmptyTexture();
                }
            default:
                var ball2: HSprite = this.ball;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (ball2.allocated && ball2.lib != null) {
                        ball2.lib.removeChild(ball2);
                    }
                    ball2.lib = null;
                    if (ball2.allocated) {
                        ball2.lib.addChild(ball2);
                    }
                    if (ball2.pivot.isUndefined) {
                        pivot2 = ball2.pivot;
                        pivot2.centerFactorX = ball2.lib.defaultCenterX;
                        pivot2.centerFactorY = ball2.lib.defaultCenterY;
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                    }
                }
                if (ball2.groupName != "spikeBallBloodBank") {
                    ball2.groupName = "spikeBallBloodBank";
                }
                if (!ball2.destroyed && ball2.lib != null && ball2.groupName != null) {
                    lib3 = ball2.lib;
                    groupName2 = ball2.groupName;
                    if (groupName2 == null) {
                        var17 = lib3.currentGroup;
                    } else {
                        var17 = lib3.groups.get(groupName2);
                    }
                    ball2.group = var17;
                    lib2 = ball2.lib;
                    groupName3 = ball2.groupName;
                    if (groupName3 == null) {
                        var54 = lib2.currentGroup;
                    } else {
                        var54 = lib2.groups.get(groupName3);
                    }
                    if (var54 == null) {
                        var22 = null;
                    } else {
                        var22 = var54.frames[0];
                    }
                    ball2.frameData = var22;
                    if (ball2.frameData == null) {
                        throw 'Unknown frame: ${ball2.groupName}(${0})';
                    }
                    if (ball2.rawTile == null) {
                        ball2.rawTile = ball2.lib.pages[ball2.frameData.page].clone();
                    } else {
                        ball2.rawTile.setTexture(ball2.lib.pages[ball2.frameData.page].innerTex);
                    }
                    if (ball2.lastPage != ball2.frameData.page && ball2.onPageChange != null) {
                        ball2.onPageChange();
                    }
                    ball2.lastPage = ball2.frameData.page;
                    ball2.setFrame(0);
                } else {
                    ball2.setEmptyTexture();
                }
        }
    }

    public override function onHitHero(h: en.Hero): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onHitHero(h);
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.25 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(952107008);
        if (get2 == null || !(var24 < get2.frames) || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(952107008, var24);
                    cd2.fastCheck.set(952107008, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (!this.useOnChallenge) {
            return;
        }
        var challengeRoom: en.MIChallengeRoom = (pr.Level.inlineL41(this._level.entitiesByClass, 37352) : Array<Dynamic>)[0];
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

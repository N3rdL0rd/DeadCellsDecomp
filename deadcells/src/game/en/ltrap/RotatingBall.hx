// This file has been completely decompiled.
package en.ltrap;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class RotatingBall extends en.LevelTrap {
    public static var __eclids: Array<Int> = [21092, 41441, 38538];

    @:s public var ang: Float;
    @:s public var angOffset: Float;
    @:s public var bRadius: Float;
    @:s public var syncGroup: Int;
    @:s public var speed: Float;
    public var ball: HSprite;
    public var chains: Array<HSprite>;

    public function new(lvl: pr.Level, x: Int, y: Int, syncGroup: Int, radiusCase: Null<Float> = 3.5) {
        super(lvl, x, y);
        if (Math.isFinite(syncGroup)) {
            this.syncGroup = syncGroup;
        }
        this.speed = 1.0;
        var dir: Int = ((syncGroup % 2 == 0 ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.bRadius = 16.799999999999997;
        this.ang = 0.0;
        this.angOffset = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.radius = 24.0 * cast(radiusCase, Float);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "fixation", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        this.setChainSprite();
        this.setBallSprite();
        this._level.scroller.over(this.spr);
    }

    public function setChainSprite(): Void {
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
        var chains: Array<HSprite> = ([] : Array<HSprite>);
        if (n > 0) {
            chains[n - 1] = cast null;
        }
        this.chains = chains;
        for (i in 0...this.chains.length) {
            var n4: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.0;
            var centerFactorY: Null<Float> = 0.5;
            var __dcNs: Null<Bool> = null;
            var __dcNp: Null<h2d.Object> = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n4 == null) {
                n4 = 0;
            }
            var e: HSprite;
            e = new HSprite(Assets.gameElements, "chain", n4, null);
            if (__dcNp != null) {
                __dcNp.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(centerFactorX, Float);
            ePivot.centerFactorY = cast(centerFactorY, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (__dcNs != null) {
                e.smooth = __dcNs;
            }
            var value2: Float;
            value2 = this.radius / this.chains.length;
            var iPoint: h2d.col.IPoint;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var eFrameData: FrameData;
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
                if (e.pivot.isUsingCoord()) {
                    iPoint.x = -Std.int(e.pivot.coordX + realX2);
                    iPoint.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    if (e.pivot.isUsingFactor()) {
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
                if (e.pivot.isUsingCoord()) {
                    iPoint.x = -Std.int(e.pivot.coordX);
                    iPoint.y = -Std.int(e.pivot.coordY);
                } else {
                    if (e.pivot.isUsingFactor()) {
                        iPoint.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                    }
                }
            }
            e.rawTile.dx = iPoint.x;
            e.rawTile.dy = iPoint.y;
            var scaleX: Float;
            scaleX = value2 / e.rawTile.width;
            e.scaleX = scaleX;
            e.scaleY = scaleX;
            this._level.scroller.addChildAt(e, this.curLayer);
            this.chains[i] = e;
        }
    }

    public function setBallSprite(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, (Main.ME != null && Main.ME.options.noBlood == false ? "spikeBall" : "spikeBall_noblood"), n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.ball = hSprite;
        this._level.scroller.addChildAt(this.ball, this.curLayer);
        var ball3: HSprite = this.ball;
        var value: Float = this.bRadius * 2.0;
        var ball2: HSprite = this.ball;
        var iPoint: h2d.col.IPoint;
        if (!ball2.destroyed && ball2.lib != null && ball2.groupName != null && ball2.frameData != null) {
            var frameData: FrameData = ball2.frameData;
            ball2.rawTile.setPosition(frameData.x, frameData.y);
            ball2.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            if (ball2.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(ball2.pivot.coordX + realX2);
                iPoint.y = -Std.int(ball2.pivot.coordY + realY2);
            } else {
                if (ball2.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid * ball2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * ball2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = ball2.rawTile.width;
            var rawTileHeight: Float = ball2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (ball2.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(ball2.pivot.coordX);
                iPoint.y = -Std.int(ball2.pivot.coordY);
            } else {
                if (ball2.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth * ball2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * ball2.pivot.centerFactorY);
                }
            }
        }
        ball2.rawTile.dx = iPoint.x;
        ball2.rawTile.dy = iPoint.y;
        var scaleX: Float = value / ball2.rawTile.width;
        ball3.scaleX = scaleX;
        ball3.scaleY = scaleX;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.ball != null) {
            this.ball.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.chains != null) {
            for (s in this.chains) {
                s.set_visible(!this.isOutOfGame && this.visible);
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var ball: HSprite = this.ball;
        if (ball != null && ball.parent != null) {
            ball.parent.removeChild(ball);
        }
        for (e in this.chains) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var value: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius;
            var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius;
            var value3: Float = (e1.cx + e1.xr) * 24.0;
            var value4: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var value5: Float = Math.sqrt((value3 - value) * (value3 - value) + (value4 - value2) * (value4 - value2));
            if (this.bRadius + e1.radius >= value5 && !e1.cd._hasSetF(926941184, (cast 1) * e1.cd.baseFps, false)) {
                var values: Array<Float> = [15.0];
                var rand: libs.Rand = null;
                var value6: Float;
                if (values.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        value6 = values[0];
                    } else {
                        var value7: Float = values[0];
                        var value8: Float;
                        if (rand == null) {
                            value8 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                            rand.seed = seed;
                            value8 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var value9: Float = value7 * value8;
                        value6 = (Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) : value9);
                    }
                } else {
                    if (rand == null) {
                        var value10: Float = values[0];
                        var value11: Float = values[1];
                        value6 = value10 + Math.random() * (value11 - value10);
                    } else {
                        var value12: Float = values[0];
                        var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                        rand.seed = seed2;
                        var value13: Float = values[1];
                        value6 = value12 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (value13 - value12);
                    }
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, value6, null);
                a.addTag(19);
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    e1.cancelVelocities();
                    if (Std.is(e1, en.Hero) || Std.is(e1, pow.PolloPower)) {
                        var hero: en.Hero = (Std.is(e1, pow.PolloPower) ? (cast e1 : pow.PolloPower).pHero : (cast e1 : en.Hero));
                        this.onHitHero(hero);
                    }
                    e1.setAffectS(8, 0.15);
                    var dir: Int = (e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    e1.bump(dir * 0.35, -0.15, null);
                    if (Std.is(e1, en.Hero)) {
                        Boot.ME.slowMo(0.4, 0.3, null, null);
                        this.cd._setF(931135488, this.cd.baseFps, false);
                        if (!this.cd._hasSetF(1000341504, 99999.0 * this.cd.baseFps, false) && Main.ME != null && Main.ME.options.noBlood == false) {
                            this.setBloodSprite();
                        }
                    }
                }
            }
        }
    }

    public function setBloodSprite(): Void {
        var ball: HSprite = this.ball;
                ball.set(null, "spikeBallBlood");
    }

    public function onHitHero(h: en.Hero): Void {
        h.cancelMainSkills(null);
    }

    public override function postUpdate(): Void {
        var e: HSprite;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.x = (this.cx + this.xr) * 24.0;
        spr.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var ang: Float = this.dir * pr.Game.ME.ftime * 0.035 * (this.speed * (Main.ME.options.assistMode.easyTrap ? 0.75 : 1.0)) + this.syncGroup * 1.57 + this.angOffset;
        while (ang < -3.141592653589793) {
            ang += 6.283185307179586;
        }
        while (ang > 3.141592653589793) {
            ang -= 6.283185307179586;
        }
        this.ang = ang;
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            e = this.chains[i];
            value = this.cx + this.xr;
            value2 = Math.cos(this.ang) * i * this.radius / this.chains.length;
            e.x = value * 24.0 + value2;
            value3 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            value4 = Math.sin(this.ang) * i * this.radius / this.chains.length;
            e.y = value3 + value4;
            e.rotation = this.ang;
        }
        var ball2: HSprite = this.ball;
        var x: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius;
        ball2.x = x;
        var ball3: HSprite = this.ball;
        var y: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius;
        ball3.y = y;
        var ball4: HSprite = this.ball;
        var rotation: Float = 1.57 + this.ang + 0.1 * Math.cos(pr.Game.ME.ftime * 0.1);
        ball4.rotation = rotation;
        this._level.fx.tailBall(this, (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius, 16711680, this.cd.fastCheck.exists(931135488), 0.4, null);
    }

    public override function _isOnScreen(): Bool {
        var value: Float = (this.cx + this.xr) * 24.0 - this.radius;
        var ball2: HSprite = this.ball;
        var iPoint: h2d.col.IPoint;
        if (!ball2.destroyed && ball2.lib != null && ball2.groupName != null && ball2.frameData != null) {
            var frameData2: FrameData = ball2.frameData;
            ball2.rawTile.setPosition(frameData2.x, frameData2.y);
            ball2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot1: libs.heaps.slib.SpritePivot = ball2.pivot;
            if (!pivot1.isUndefined && !pivot1.usingFactor) {
                iPoint.x = -Std.int(ball2.pivot.coordX + realX2);
                iPoint.y = -Std.int(ball2.pivot.coordY + realY2);
            } else {
                var pivot2: libs.heaps.slib.SpritePivot = ball2.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * ball2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * ball2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = ball2.rawTile.width;
            var rawTileHeight: Float = ball2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot3: libs.heaps.slib.SpritePivot = ball2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(ball2.pivot.coordX);
                iPoint.y = -Std.int(ball2.pivot.coordY);
            } else {
                var pivot4: libs.heaps.slib.SpritePivot = ball2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * ball2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * ball2.pivot.centerFactorY);
                }
            }
        }
        ball2.rawTile.dx = iPoint.x;
        ball2.rawTile.dy = iPoint.y;
        var x: Float = value - ball2.rawTile.width / 2.0;
        var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.radius;
        var ball3: HSprite = this.ball;
        if (!ball3.destroyed && ball3.lib != null && ball3.groupName != null && ball3.frameData != null) {
            var frameData3: FrameData = ball3.frameData;
            ball3.rawTile.setPosition(frameData3.x, frameData3.y);
            ball3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot5: libs.heaps.slib.SpritePivot = ball3.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                iPoint.x = -Std.int(ball3.pivot.coordX + realX3);
                iPoint.y = -Std.int(ball3.pivot.coordY + realY3);
            } else {
                var pivot6: libs.heaps.slib.SpritePivot = ball3.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    iPoint.x = -Std.int(realWid3 * ball3.pivot.centerFactorX + realX3);
                    iPoint.y = -Std.int(realHei3 * ball3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = ball3.rawTile.width;
            var rawTileHeight2: Float = ball3.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot7: libs.heaps.slib.SpritePivot = ball3.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                iPoint.x = -Std.int(ball3.pivot.coordX);
                iPoint.y = -Std.int(ball3.pivot.coordY);
            } else {
                var pivot8: libs.heaps.slib.SpritePivot = ball3.pivot;
                if (!pivot8.isUndefined && pivot8.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth2 * ball3.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight2 * ball3.pivot.centerFactorY);
                }
            }
        }
        ball3.rawTile.dx = iPoint.x;
        ball3.rawTile.dy = iPoint.y;
        var y: Float = value2 - ball3.rawTile.height / 2.0;
        var radius2: Float = this.radius;
        var ball4: HSprite = this.ball;
        if (!ball4.destroyed && ball4.lib != null && ball4.groupName != null && ball4.frameData != null) {
            var frameData4: FrameData = ball4.frameData;
            ball4.rawTile.setPosition(frameData4.x, frameData4.y);
            ball4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot9: libs.heaps.slib.SpritePivot = ball4.pivot;
            if (!pivot9.isUndefined && !pivot9.usingFactor) {
                iPoint.x = -Std.int(ball4.pivot.coordX + realX4);
                iPoint.y = -Std.int(ball4.pivot.coordY + realY4);
            } else {
                var pivot10: libs.heaps.slib.SpritePivot = ball4.pivot;
                if (!pivot10.isUndefined && pivot10.usingFactor) {
                    iPoint.x = -Std.int(realWid4 * ball4.pivot.centerFactorX + realX4);
                    iPoint.y = -Std.int(realHei4 * ball4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = ball4.rawTile.width;
            var rawTileHeight3: Float = ball4.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot11: libs.heaps.slib.SpritePivot = ball4.pivot;
            if (!pivot11.isUndefined && !pivot11.usingFactor) {
                iPoint.x = -Std.int(ball4.pivot.coordX);
                iPoint.y = -Std.int(ball4.pivot.coordY);
            } else {
                var pivot12: libs.heaps.slib.SpritePivot = ball4.pivot;
                if (!pivot12.isUndefined && pivot12.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth3 * ball4.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight3 * ball4.pivot.centerFactorY);
                }
            }
        }
        ball4.rawTile.dx = iPoint.x;
        ball4.rawTile.dy = iPoint.y;
        var w: Float = (radius2 + ball4.rawTile.width / 2.0) * 2.0;
        var radius3: Float = this.radius;
        var ball5: HSprite = this.ball;
        if (!ball5.destroyed && ball5.lib != null && ball5.groupName != null && ball5.frameData != null) {
            var frameData5: FrameData = ball5.frameData;
            ball5.rawTile.setPosition(frameData5.x, frameData5.y);
            ball5.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot13: libs.heaps.slib.SpritePivot = ball5.pivot;
            if (!pivot13.isUndefined && !pivot13.usingFactor) {
                iPoint.x = -Std.int(ball5.pivot.coordX + realX5);
                iPoint.y = -Std.int(ball5.pivot.coordY + realY5);
            } else {
                var pivot14: libs.heaps.slib.SpritePivot = ball5.pivot;
                if (!pivot14.isUndefined && pivot14.usingFactor) {
                    iPoint.x = -Std.int(realWid5 * ball5.pivot.centerFactorX + realX5);
                    iPoint.y = -Std.int(realHei5 * ball5.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = ball5.rawTile.width;
            var rawTileHeight4: Float = ball5.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot15: libs.heaps.slib.SpritePivot = ball5.pivot;
            if (!pivot15.isUndefined && !pivot15.usingFactor) {
                iPoint.x = -Std.int(ball5.pivot.coordX);
                iPoint.y = -Std.int(ball5.pivot.coordY);
            } else {
                var pivot16: libs.heaps.slib.SpritePivot = ball5.pivot;
                if (!pivot16.isUndefined && pivot16.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth4 * ball5.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight4 * ball5.pivot.centerFactorY);
                }
            }
        }
        ball5.rawTile.dx = iPoint.x;
        ball5.rawTile.dy = iPoint.y;
        var h: Float = (radius3 + ball5.rawTile.height / 2.0) * 2.0;
        var viewport: Viewport = this._level.viewport;
        if (viewport.x + (viewport.wid >> 1) + 24.0 < x) {
            return false;
        }
        if (x + w < viewport.x - (viewport.wid >> 1) - 24.0) {
            return false;
        }
        if (viewport.y + (viewport.hei >> 1) + 24.0 < y) {
            return false;
        }
        if (y + h < viewport.y - (viewport.hei >> 1) - 24.0) {
            return false;
        }
        return true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.RotatingBall.__eclids;
    }
}

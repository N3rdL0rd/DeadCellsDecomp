// This file has been completely decompiled.
package en.ltrap;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class Pulley extends en.LevelTrap {
    public static var __eclids: Array<Int> = [29422, 41441, 38538];

    @:s public var ang: Float;
    @:s public var bRadius: Float;
    @:s public var heightChainLeft: Float;
    @:s public var heightChainRight: Float;
    @:s public var maxLengthChain: Float;
    @:s public var triggerPlate: en.inter.PulleyAttachPoint;
    @:s public var initialized: Bool = false;
    @:s public var heroXOnRope: Float;
    public var chainRightStartPointY: Float;
    @:s public var isTemplateFlipped: Bool;
    @:s public var endHeroPull: Bool = false;
    @:s public var triggeredFromHero: Bool = false;
    @:s public var directionPlacement: Int;
    public var startWeightChainLenght: Float = 1.5;
    @:s public var triggered: Bool = false;
    public var hit: Bool = false;
    @:s public var end: Bool = false;
    public var aAcceleration: Float = 0.5;
    public var globalAlpha: Float;
    public var startingAng: Float;
    public var endingAng: Float;
    public var offsetGearLeftY: Int;
    public var offsetGearRightY: Int;
    public var ball: en.SuspendedWeight;
    @:s public var ballId: Int;
    public var gearLeft: HSprite;
    public var gearRight: HSprite;
    public var wood: HSprite;
    public var chainLeft: en.ltrap.Pulley.PulleyChain;
    public var chainRight: en.ltrap.Pulley.PulleyChain;
    public var initChainLeftSegments: Bool = false;
    public var initChainRightSegments: Bool = false;
    public var hitArea: tool.Area;
    public var cullingBounds: h2d.col.Bounds;

    public function new(lvl: pr.Level, x: Int, y: Int, _isTemplateFlipped: Bool, dir: Int, heightCase: Null<Int> = 4) {
        super(lvl, x, y);
        this.bRadius = 21.6;
        this.isTemplateFlipped = _isTemplateFlipped;
        super.set_team(this._level.teamProp);
        this.directionPlacement = dir;
        if (this.directionPlacement == 1) {
            this.heightChainLeft = 24 * (cast(heightCase, Int) + 1);
            this.heightChainRight = 24.0 * this.startWeightChainLenght;
            this.maxLengthChain = this.heightChainLeft;
        } else {
            this.heightChainLeft = 24.0 * this.startWeightChainLenght;
            this.heightChainRight = 24 * (cast(heightCase, Int) + 1);
            this.maxLengthChain = this.heightChainRight;
        }
    }

    public function get_chainLeftEndPointX(): Float {
        if (this.directionPlacement == 1) {
            var gearLeftX: Float = this.gearLeft.x;
            var gearLeft: HSprite = this.gearLeft;
            var iPoint: h2d.col.IPoint;
            if (!gearLeft.destroyed && gearLeft.lib != null && gearLeft.groupName != null && gearLeft.frameData != null) {
                var frameData: FrameData;
                frameData = gearLeft.frameData;
                gearLeft.rawTile.setPosition(frameData.x, frameData.y);
                gearLeft.rawTile.setSize(frameData.wid, frameData.hei);
                var realX2: Float;
                realX2 = frameData.realX;
                var realY2: Float;
                realY2 = frameData.realY;
                var realWid: Float;
                realWid = frameData.realWid;
                var realHei: Float;
                realHei = frameData.realHei;
                iPoint = new h2d.col.IPoint();
                var piv: SpritePivot = gearLeft.pivot;
                if (!piv.isUndefined && !piv.usingFactor) {
                    iPoint.x = -Std.int(gearLeft.pivot.coordX + realX2);
                    iPoint.y = -Std.int(gearLeft.pivot.coordY + realY2);
                } else {
                    var piv2: SpritePivot = gearLeft.pivot;
                    if (!piv2.isUndefined && piv2.usingFactor) {
                        iPoint.x = -Std.int(realWid * gearLeft.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei * gearLeft.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = gearLeft.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = gearLeft.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var piv3: SpritePivot = gearLeft.pivot;
                if (!piv3.isUndefined && !piv3.usingFactor) {
                    iPoint.x = -Std.int(gearLeft.pivot.coordX);
                    iPoint.y = -Std.int(gearLeft.pivot.coordY);
                } else {
                    var piv4: SpritePivot = gearLeft.pivot;
                    if (!piv4.isUndefined && piv4.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * gearLeft.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * gearLeft.pivot.centerFactorY);
                    }
                }
            }
            gearLeft.rawTile.dx = iPoint.x;
            gearLeft.rawTile.dy = iPoint.y;
            return gearLeftX - gearLeft.rawTile.width / 2.0 + 4.0;
        }
        var randX: Int = (this.chainRight.mode != tool.ChainMode.ForwardKinematic ? 0 : -2 + Std.random(5));
        var ball: en.SuspendedWeight = this.ball;
        return (ball.cx + ball.xr) * 24.0 + randX;
    }

    public function get_chainLeftEndPointY(): Float {
        if (this.directionPlacement == 1) {
            if (this.end && !this.endHeroPull && this.triggeredFromHero) {
                var hero: en.Hero;
                hero = pr.Game.ME.hero;
                return (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5;
            }
            return (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.heightChainLeft;
        }
        var ball: en.SuspendedWeight = this.ball;
        return (ball.cy + ball.yr) * 24.0 - ball.hei * 0.5 - this.ball.hei / 2.0 + 2.0;
    }

    public function get_chainLeftStartPointX(): Float {
        var gearLeftX: Float = this.gearLeft.x;
        var gearLeft: HSprite = this.gearLeft;
        var iPoint: h2d.col.IPoint;
        if (!gearLeft.destroyed && gearLeft.lib != null && gearLeft.groupName != null && gearLeft.frameData != null) {
            var frameData: FrameData = gearLeft.frameData;
            gearLeft.rawTile.setPosition(frameData.x, frameData.y);
            gearLeft.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot: libs.heaps.slib.SpritePivot = gearLeft.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                iPoint.x = -Std.int(gearLeft.pivot.coordX + realX2);
                iPoint.y = -Std.int(gearLeft.pivot.coordY + realY2);
            } else {
                var pivot2: libs.heaps.slib.SpritePivot = gearLeft.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid * gearLeft.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * gearLeft.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = gearLeft.rawTile.width;
            var rawTileHeight: Float = gearLeft.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot3: libs.heaps.slib.SpritePivot = gearLeft.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(gearLeft.pivot.coordX);
                iPoint.y = -Std.int(gearLeft.pivot.coordY);
            } else {
                var pivot4: libs.heaps.slib.SpritePivot = gearLeft.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * gearLeft.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * gearLeft.pivot.centerFactorY);
                }
            }
        }
        gearLeft.rawTile.dx = iPoint.x;
        gearLeft.rawTile.dy = iPoint.y;
        return gearLeftX - gearLeft.rawTile.width / 2.0 + 4.0;
    }

    public function get_chainLeftStartPointY(): Float {
        return this.gearLeft.y;
    }

    public function get_chainRightEndPointX(): Float {
        if (this.directionPlacement == 1) {
            var randX: Int = (this.chainRight.mode != tool.ChainMode.ForwardKinematic ? 0 : -2 + Std.random(5));
            var ball: en.SuspendedWeight = this.ball;
            return (ball.cx + ball.xr) * 24.0 + randX;
        }
        var gearRightX: Float = this.gearRight.x;
        var gearRight: HSprite = this.gearRight;
        var iPoint: h2d.col.IPoint;
        if (!gearRight.destroyed && gearRight.lib != null && gearRight.groupName != null && gearRight.frameData != null) {
            var frameData: FrameData = gearRight.frameData;
            gearRight.rawTile.setPosition(frameData.x, frameData.y);
            gearRight.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot: libs.heaps.slib.SpritePivot = gearRight.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                iPoint.x = -Std.int(gearRight.pivot.coordX + realX2);
                iPoint.y = -Std.int(gearRight.pivot.coordY + realY2);
            } else {
                var pivot2: libs.heaps.slib.SpritePivot = gearRight.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid * gearRight.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * gearRight.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = gearRight.rawTile.width;
            var rawTileHeight: Float = gearRight.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot3: libs.heaps.slib.SpritePivot = gearRight.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(gearRight.pivot.coordX);
                iPoint.y = -Std.int(gearRight.pivot.coordY);
            } else {
                var pivot4: libs.heaps.slib.SpritePivot = gearRight.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * gearRight.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * gearRight.pivot.centerFactorY);
                }
            }
        }
        gearRight.rawTile.dx = iPoint.x;
        gearRight.rawTile.dy = iPoint.y;
        return gearRightX + gearRight.rawTile.width / 2.0 - 4.0;
    }

    public function get_chainRightEndPointY(): Float {
        if (this.directionPlacement == 1) {
            var ball: en.SuspendedWeight = this.ball;
            return (ball.cy + ball.yr) * 24.0 - ball.hei * 0.5 - this.ball.hei / 2.0 + 2.0;
        }
        if (this.end && !this.endHeroPull && this.triggeredFromHero) {
            var hero: en.Hero = pr.Game.ME.hero;
            return (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5;
        }
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.heightChainRight;
    }

    public function get_chainRightStartPointX(): Float {
        var gearRightX: Float = this.gearRight.x;
        var gearRight: HSprite = this.gearRight;
        var iPoint: h2d.col.IPoint;
        if (!gearRight.destroyed && gearRight.lib != null && gearRight.groupName != null && gearRight.frameData != null) {
            var frameData: FrameData = gearRight.frameData;
            gearRight.rawTile.setPosition(frameData.x, frameData.y);
            gearRight.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot: libs.heaps.slib.SpritePivot = gearRight.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                iPoint.x = -Std.int(gearRight.pivot.coordX + realX2);
                iPoint.y = -Std.int(gearRight.pivot.coordY + realY2);
            } else {
                var pivot2: libs.heaps.slib.SpritePivot = gearRight.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid * gearRight.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * gearRight.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = gearRight.rawTile.width;
            var rawTileHeight: Float = gearRight.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot3: libs.heaps.slib.SpritePivot = gearRight.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(gearRight.pivot.coordX);
                iPoint.y = -Std.int(gearRight.pivot.coordY);
            } else {
                var pivot4: libs.heaps.slib.SpritePivot = gearRight.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * gearRight.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * gearRight.pivot.centerFactorY);
                }
            }
        }
        gearRight.rawTile.dx = iPoint.x;
        gearRight.rawTile.dy = iPoint.y;
        return gearRightX + gearRight.rawTile.width / 2.0 - 4.0;
    }

    public function get_chainRightStartPointY(): Float {
        return this.gearRight.y;
    }

    public function get_ballCenterX(): Float {
        if (this.ball == null) {
            return (this.cx + this.xr) * 24.0;
        }
        var ball: en.SuspendedWeight = this.ball;
        return (ball.cx + ball.xr) * 24.0;
    }

    public override function init(): Void {
        super.init();
        this.ang = Math.PI / 2.0;
        this.startingAng = this.ang;
        this.globalAlpha = 1.0;
        var distToFloorY: Int = this._level.map.getGroundY(this.cx - 2 * this.directionPlacement, this.cy) - this.cy;
        if (!this.triggered || this.triggeredFromHero && !this.endHeroPull) {
            this.hitArea = new tool.Area(24.0, 24 * distToFloorY / 2.0);
            this.hitArea.setRelativePos(this, -48 * this.directionPlacement, 24.0 * (distToFloorY / 2.0));
            this.hitArea.heiPx = distToFloorY * 24.0;
            this.triggered = false;
        }
        if (this.directionPlacement == 1) {
            this.offsetGearLeftY = 0;
            this.offsetGearRightY = -15;
        } else {
            this.offsetGearLeftY = -15;
            this.offsetGearRightY = 0;
        }
        this.cullingBounds = new h2d.col.Bounds();
        var cullingBounds: h2d.col.Bounds = this.cullingBounds;
        var xMin: Float = this.cx * 24 - 100.0;
        var yMin: Float = this.cy * 24;
        var heightChainLeft: Float = this.heightChainLeft;
        var heightChainRight: Float = this.heightChainRight;
        cullingBounds.xMin = xMin;
        cullingBounds.yMin = yMin;
        cullingBounds.xMax = xMin + 200.0;
        var heightChainLeft3: Float = (heightChainRight < heightChainLeft ? heightChainLeft : heightChainRight);
        cullingBounds.yMax = yMin + heightChainLeft3;
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.gameElements, "fixation", 0.5, 1.25, Const.DP_FOREGROUND, null, null, null);
        this.chainLeft = new en.ltrap.Pulley.PulleyChain();
        this.chainLeft.init(this._level, 1, null, null);
        this.chainLeft.getEndX = () -> this.get_chainLeftEndPointX();
        this.chainLeft.getEndY = () -> this.get_chainLeftEndPointY();
        this.chainLeft.getStartX = () -> this.get_chainLeftStartPointX();
        this.chainLeft.getStartY = () -> this.get_chainLeftStartPointY();
        this.chainRight = new en.ltrap.Pulley.PulleyChain();
        this.chainRight.init(this._level, 1, null, null);
        this.chainRight.getStartX = () -> this.get_chainRightStartPointX();
        this.chainRight.getStartY = () -> this.get_chainRightStartPointY();
        this.chainRight.getEndX = () -> this.get_chainRightEndPointX();
        this.chainRight.getEndY = () -> this.get_chainRightEndPointY();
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
        var hSprite: HSprite = new HSprite(Assets.gameElements, "gear", n);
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
        this.gearLeft = hSprite;
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "gear", n2);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.gearRight = hSprite2;
        var room: Room = this._level.map.getRoomAt(this.cx, this.cy);
        var markersOfType: Array<Marker> = this._level.map.getRoomAt(this.cx, this.cy).getMarkersOfType("BgWall");
        var markerBgWall: Marker = markersOfType[0];
        var flag: Bool;
        if (room != null && markerBgWall != null) {
            var cx2: Int = this.cx;
            var cy: Int = this.cy;
            flag = cx2 >= room.x + markerBgWall.cx && cx2 < room.x + markerBgWall.cx + markerBgWall.width && cy >= room.y + markerBgWall.cy && cy < room.y + markerBgWall.cy + markerBgWall.height;
        } else {
            flag = false;
        }
        if (flag) {
            if (this.directionPlacement < 0) {
                var n3: Null<Int> = 0;
                var centerFactorX3: Null<Float> = 0.5;
                var centerFactorY3: Null<Float> = 0.5;
                if (centerFactorY3 == null) {
                    centerFactorY3 = 0.0;
                }
                if (centerFactorX3 == null) {
                    centerFactorX3 = 0.0;
                }
                if (n3 == null) {
                    n3 = 0;
                }
                var hSprite3: HSprite = new HSprite(Assets.gameElements, "pulleyInteriorLeft", n3);
                if (__dcNp != null) {
                    __dcNp.addChild(hSprite3);
                }
                var pivot4: SpritePivot = hSprite3.pivot;
                pivot4.centerFactorX = cast(centerFactorX3, Float);
                pivot4.centerFactorY = cast(centerFactorY3, Float);
                pivot4.usingFactor = true;
                pivot4.isUndefined = false;
                if (__dcNs != null) {
                    hSprite3.smooth = __dcNs;
                }
                this.wood = hSprite3;
            } else {
                var n4: Null<Int> = 0;
                var centerFactorX4: Null<Float> = 0.5;
                var centerFactorY4: Null<Float> = 0.5;
                if (centerFactorY4 == null) {
                    centerFactorY4 = 0.0;
                }
                if (centerFactorX4 == null) {
                    centerFactorX4 = 0.0;
                }
                if (n4 == null) {
                    n4 = 0;
                }
                var hSprite4: HSprite = new HSprite(Assets.gameElements, "pulleyInteriorRight", n4);
                if (__dcNp != null) {
                    __dcNp.addChild(hSprite4);
                }
                var pivot5: SpritePivot = hSprite4.pivot;
                pivot5.centerFactorX = cast(centerFactorX4, Float);
                pivot5.centerFactorY = cast(centerFactorY4, Float);
                pivot5.usingFactor = true;
                pivot5.isUndefined = false;
                if (__dcNs != null) {
                    hSprite4.smooth = __dcNs;
                }
                this.wood = hSprite4;
            }
        }
        if (!this.initialized) {
            var suspendedWeight: en.SuspendedWeight = new en.SuspendedWeight(this._level, this.cx, this.cy, null);
            suspendedWeight.init();
            this.ball = suspendedWeight;
            this.ballId = this.ball.__uid;
            this.initialized = true;
        } else {
            var foundWeight: Bool = false;
            for (sw in (cast pr.Level.inlineL41(this._level.entitiesByClass, 39158) : Array<en.SuspendedWeight>)) {
                if (sw.__uid == this.ballId) {
                    this.ball = sw;
                    foundWeight = true;
                    break;
                }
            }
            if (!foundWeight) {
                var suspendedWeight2: en.SuspendedWeight = new en.SuspendedWeight(this._level, this.cx, this.cy, null);
                suspendedWeight2.init();
                this.ball = suspendedWeight2;
                this.ballId = this.ball.__uid;
                this.initialized = true;
            }
        }
        this._level.scroller.addChildAt(this.gearLeft, Const.DP_ROOM_MAIN_BACK);
        this._level.scroller.addChildAt(this.gearRight, Const.DP_ROOM_MAIN_BACK);
        if (this.wood != null) {
            this._level.scroller.addChildAt(this.wood, Const.DP_ROOM_MAIN_BACK);
        }
        this._level.scroller.over(this.spr);
    }

    public function trigger(cx: Int, cy: Int, fromHero: Bool = true): Void {
        if (this.triggered) {
            return;
        }
        if (fromHero) {
            var audioRecv1 = this._level.lAudio;
            var loader1: hxd.res.Loader = hxd.Res.get_loader();
            var e: Event = audioRecv1.playEventAt((cast loader1.loadCache("sfx/inter/pulley_gear.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8, null, null);
            e.holdWhile(function(): Bool {
        if (!this.end) {
            if (this.life > 0) {
                return !this.destroyed;
            }
            return false;
        }
        return false;
    }, true, 0.6, null);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/inter/pulley_gear.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            var heroXOnRope: Float = (this.directionPlacement == 1 ? this.get_chainLeftEndPointX() - 10.0 : this.get_chainRightEndPointX() - 10.0);
            this.heroXOnRope = heroXOnRope;
            pr.Game.ME.hero.setPosPixel(this.heroXOnRope, cy * 24);
            var hero: en.Hero = pr.Game.ME.hero;
            if (hero.onDirChange != null && hero.dir != 1) {
                hero.onDirChange(1);
            }
            @:bypassAccessor hero.dir = 1;
            pr.Game.ME.hero.startHoldPull();
        }
    }

    public function trigger_execute(fromHero: Bool = true, cx: Int, cy: Int): Void {
        if (this.triggered) {
            return;
        }
        this.triggeredFromHero = fromHero;
        this.triggered = true;
        this.ball.trigger();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(924844032, 0.05 * this.cd.baseFps, false);
        this._level.fx.triggerTrapSparks((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
        this.triggerPlate.active = false;
        if (fromHero) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/env/lighthouse_rope.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            var heroXOnRope: Float = (this.directionPlacement == 1 ? this.get_chainLeftEndPointX() - 10.0 : this.get_chainRightEndPointX() - 10.0);
            this.heroXOnRope = heroXOnRope;
            var hero: en.Hero = pr.Game.ME.hero;
            pr.Game.ME.hero.setPosPixel(this.heroXOnRope, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5);
            pr.Game.ME.hero.lockControlsS(0.8);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "triggerCD") {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.ang; }, function(_setV: Dynamic): Void { this.ang = cast(_setV, Float); }, null, this.endingAng, TType.TBurnIn, 100.0);
            var tween: Tween = _tween;
            _tween.onUpdateT = function(t: Float) {
        if (this.triggered && t > 0.7) {
        }
    };
            _tween.onEnd = function() {
        this.end = true;
        if (this.triggeredFromHero) {
            pr.Game.ME.hero.setAffectS(4, 99999.0);
        }
        this.setDepth(Const.DP_ROOM_MAIN_BACK);
    };
        }
    }

    public override function dispose(): Void {
        super.dispose();
        this.ball.destroy();
        var gearLeft: HSprite = this.gearLeft;
        if (gearLeft != null && gearLeft.parent != null) {
            gearLeft.parent.removeChild(gearLeft);
        }
        var gearRight: HSprite = this.gearRight;
        if (gearRight != null && gearRight.parent != null) {
            gearRight.parent.removeChild(gearRight);
        }
        if (this.chainRight != null) {
            this.chainRight.dispose();
        }
        this.chainRight = null;
        if (this.chainLeft != null) {
            this.chainLeft.dispose();
        }
        this.chainLeft = null;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.end) {
            this.updatePulleyForce();
        }
            var flag: Bool;
        if (this.hitArea != null) {
            var hitArea: tool.Area = this.hitArea;
            var hero2: en.Hero = pr.Game.ME.hero;
            if (hero2.life > 0 && !hero2.destroyed) {
                if (hero2.useRectHitbox) {
                    if (hitArea.isCircle) {
                        var value: Float;
                        if (hitArea.relativeTo == null) {
                            value = hitArea.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = hitArea.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (hero2.cx + hero2.xr) * 24.0 - hero2.radius - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (hitArea.relativeTo == null) {
                                value2 = hitArea.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = hitArea.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            flag2 = value2 < (hero2.cx + hero2.xr) * 24.0 + hero2.radius + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value3: Float;
                            if (hitArea.relativeTo == null) {
                                value3 = hitArea.y;
                            } else {
                                if (hitArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = hitArea.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = hitArea.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + hitArea.y;
                                }
                            }
                            flag3 = value3 >= (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 - hero2.hei * 0.5 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value4: Float;
                            if (hitArea.relativeTo == null) {
                                value4 = hitArea.y;
                            } else {
                                if (hitArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = hitArea.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = hitArea.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + hitArea.y;
                                }
                            }
                            flag = value4 < (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 + hero2.hei * 0.5 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value5: Float;
                        if (hitArea.relativeTo == null) {
                            value5 = hitArea.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = hitArea.relativeTo;
                            value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value5 >= (hero2.cx + hero2.xr) * 24.0 - hero2.radius - hitArea.widPx * 0.5) {
                            var value6: Float;
                            if (hitArea.relativeTo == null) {
                                value6 = hitArea.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = hitArea.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            flag4 = value6 < (hero2.cx + hero2.xr) * 24.0 + hero2.radius + hitArea.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value7: Float;
                            if (hitArea.relativeTo == null) {
                                value7 = hitArea.y;
                            } else {
                                if (hitArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = hitArea.relativeTo;
                                    value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = hitArea.relativeTo;
                                    value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + hitArea.y;
                                }
                            }
                            flag5 = value7 >= (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 - hero2.hei * 0.5 - hitArea.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value8: Float;
                            if (hitArea.relativeTo == null) {
                                value8 = hitArea.y;
                            } else {
                                if (hitArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = hitArea.relativeTo;
                                    value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = hitArea.relativeTo;
                                    value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + hitArea.y;
                                }
                            }
                            flag = value8 < (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 + hero2.hei * 0.5 + hitArea.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (hitArea.isCircle) {
                        var value9: Float;
                        if (hitArea.relativeTo == null) {
                            value9 = hitArea.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = hitArea.relativeTo;
                            value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                        }
                        var value10: Float;
                        if (hitArea.relativeTo == null) {
                            value10 = hitArea.y;
                        } else {
                            if (hitArea.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = hitArea.relativeTo;
                                value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = hitArea.relativeTo;
                                value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + hitArea.y;
                            }
                        }
                        var value11: Float;
                        value11 = (hero2.cx + hero2.xr) * 24.0;
                        var value12: Float;
                        value12 = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5;
                        flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (hitArea.widPx / 24.0 * 24.0 * 0.5 + hero2.radius) * (hitArea.widPx / 24.0 * 24.0 * 0.5 + hero2.radius);
                    } else {
                        var value13: Float;
                        if (hitArea.relativeTo == null) {
                            value13 = hitArea.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = hitArea.relativeTo;
                            value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                        }
                        var flag7: Bool;
                        if ((hero2.cx + hero2.xr) * 24.0 >= value13 - hitArea.widPx * 0.5 - hero2.radius * 0.75) {
                            var value14: Float;
                            if (hitArea.relativeTo == null) {
                                value14 = hitArea.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = hitArea.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            flag7 = (hero2.cx + hero2.xr) * 24.0 < value14 + hitArea.widPx * 0.5 + hero2.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        var flag8: Bool;
                        if (flag7) {
                            var value15: Float;
                            if (hitArea.relativeTo == null) {
                                value15 = hitArea.y;
                            } else {
                                if (hitArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = hitArea.relativeTo;
                                    value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = hitArea.relativeTo;
                                    value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + hitArea.y;
                                }
                            }
                            flag8 = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 >= value15 - hitArea.heiPx * 0.5 - hero2.radius * 0.75;
                        } else {
                            flag8 = false;
                        }
                        if (flag8) {
                            var value16: Float;
                            if (hitArea.relativeTo == null) {
                                value16 = hitArea.y;
                            } else {
                                if (hitArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = hitArea.relativeTo;
                                    value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = hitArea.relativeTo;
                                    value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + hitArea.y;
                                }
                            }
                            flag = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 < value16 + hitArea.heiPx * 0.5 + hero2.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
            var flag9: Bool;
        if (flag && this.triggered == false && this.end == false) {
            var hero3: en.Hero = pr.Game.ME.hero;
            var hasColl: Bool;
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = hero3;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (hero3._level == null ? null : hero3._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag9 = (cast hero3 : Entity).sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || (cast hero3 : Entity).sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            } else {
                var n2: Int;
                n2 = Std.int((hero3.cx + hero3.xr) * 24.0 / 24.0);
                var n3: Int;
                n3 = Std.int(((hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5) / 24.0);
                var n4: Int;
                n4 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n5: Int;
                n5 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var n9: Int;
                    n9 = n5;
                    var levelMap2: LevelMap = (hero3._level == null ? null : hero3._level.map);
                    var levelMap3: LevelMap;
                    var flag6: Bool;
                    if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                        if (rtFlag) {
                            if (hero3._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = hero3._level.map;
                            }
                            if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                        var rtIndex = n3 - 1;
                                        flag6 = n2 >= 0 && n2 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n2 + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag6 = true;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = false;
                        }
                    } else {
                        flag6 = true;
                    }
                    var flag10: Bool;
                    if (!flag6) {
                        var levelMap4: LevelMap = (hero3._level == null ? null : hero3._level.map);
                        var rtLimit2: Int;
                        rtLimit2 = cast(rtLimit, Int);
                        var n10: Int;
                        n10 = n2 + n3 * levelMap4.wid;
                        if (n10 >= levelMap4.fastSpots.length) {
                            flag10 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n10];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag10 = true; } else { flag10 = false; }
                        }
                    } else {
                        flag10 = true;
                    }
                    var flag11: Bool;
                    if (flag10) {
                        var levelMap5: LevelMap = (hero3._level == null ? null : hero3._level.map);
                        var levelMap6: LevelMap;
                        var flag12: Bool;
                        if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                if (hero3._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = hero3._level.map;
                                }
                                if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                    if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n4, n5 + 1)) {
                                            var rtIndex = n5 - 1;
                                            flag12 = n4 >= 0 && n4 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n4 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag12 = true;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = false;
                                }
                            } else {
                                flag12 = false;
                            }
                        } else {
                            flag12 = true;
                        }
                        var flag13: Bool;
                        if (!flag12) {
                            var levelMap7: LevelMap = (hero3._level == null ? null : hero3._level.map);
                            var rtLimit3: Int;
                            rtLimit3 = cast(rtLimit, Int);
                            var n11: Int;
                            n11 = n4 + n5 * levelMap7.wid;
                            if (n11 >= levelMap7.fastSpots.length) {
                                flag13 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n11];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag13 = true; } else { flag13 = false; }
                            }
                        } else {
                            flag13 = true;
                        }
                        flag11 = !flag13;
                    } else {
                        flag11 = true;
                    }
                    if (flag11) {
                        flag9 = false;
                    } else {
                        var n12: Int;
                        n12 = n5 - n3;
                        var n13: Int;
                        n13 = n4 - n2;
                        var n14: Int;
                        n14 = (n12 < 0 ? -n12 : n12);
                        var n15: Int;
                        n15 = (n13 < 0 ? -n13 : n13);
                        var flag14: Bool;
                        flag14 = n14 > n15;
                        if (flag14) {
                            n6 = n3;
                            n7 = n2;
                            n8 = n5;
                            n9 = n4;
                        }
                        if (n8 < n6) {
                            var n16: Int;
                            n16 = n6;
                            n6 = n8;
                            n8 = n16;
                            var n17: Int;
                            n17 = n7;
                            n7 = n9;
                            n9 = n17;
                        }
                        var n18: Int;
                        n18 = n8 - n6;
                        var n19: Int;
                        n19 = n9 - n7;
                        var n20: Int;
                        var n21: Int = (n19 < 0 ? -n19 : n19);
                        n20 = Math.floor(n21);
                        var n22: Int;
                        n22 = Math.floor(n18 / 2.0);
                        var n: Int;
                        n = n7;
                        var n23: Int;
                        n23 = (n7 < n9 ? 1 : -1);
                        var flag15: Bool;
                        flag15 = true;
                        if (flag14) {
                            var n24: Int;
                            for (i in n6...(n8 + 1)) {
                                var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap9: LevelMap;
                                var flag16: Bool;
                                if (!(n >= 0 && n < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n >= 0 && n < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner._level.map;
                                        }
                                        if (n >= 0 && n < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag16 = n >= 0 && n < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag16 = true;
                                                }
                                            } else {
                                                flag16 = false;
                                            }
                                        } else {
                                            flag16 = false;
                                        }
                                    } else {
                                        flag16 = false;
                                    }
                                } else {
                                    flag16 = true;
                                }
                                var flag17: Bool;
                                if (!flag16) {
                                    var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit, Int);
                                    var wid4: Int;
                                    var n25: Int;
                                    n25 = n + i * levelMap10.wid;
                                    if (n25 >= levelMap10.fastSpots.length) {
                                        flag17 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n25];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag17 = true; } else { flag17 = false; }
                                    }
                                } else {
                                    flag17 = true;
                                }
                                if (!flag17) {
                                    flag15 = false;
                                    break;
                                }
                                var n26: Int;
                                n26 = n22 - n20;
                                n22 = n26;
                                if (n26 < 0) {
                                    n += n23;
                                    n22 += n18;
                                }
                            }
                        } else {
                            var n27: Int;
                            for (i2 in n6...(n8 + 1)) {
                                var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap12: LevelMap;
                                var flag18: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n >= 0 && n < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n >= 0 && n < levelMap11.hei ? levelMap11.collisions[i2 + n * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n >= 0 && n < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n + 1)) {
                                                    var rtIndex = n - 1;
                                                    flag18 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag18 = true;
                                                }
                                            } else {
                                                flag18 = false;
                                            }
                                        } else {
                                            flag18 = false;
                                        }
                                    } else {
                                        flag18 = false;
                                    }
                                } else {
                                    flag18 = true;
                                }
                                var flag19: Bool;
                                if (!flag18) {
                                    var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit5: Int;
                                    rtLimit5 = cast(rtLimit, Int);
                                    var wid7: Int;
                                    var n28: Int;
                                    n28 = i2 + n * levelMap13.wid;
                                    if (n28 >= levelMap13.fastSpots.length) {
                                        flag19 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n28];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag19 = true; } else { flag19 = false; }
                                    }
                                } else {
                                    flag19 = true;
                                }
                                if (!flag19) {
                                    flag15 = false;
                                    break;
                                }
                                var n29: Int;
                                n29 = n22 - n20;
                                n22 = n29;
                                if (n29 < 0) {
                                    n += n23;
                                    n22 += n18;
                                }
                            }
                        }
                        flag9 = flag15;
                    }
                } else {
                    var n30: Int;
                    n30 = n2;
                    var n31: Int;
                    n31 = n3;
                    var n32: Int;
                    n32 = n4;
                    var n33: Int;
                    n33 = n5;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? hero3.isPositionEmptyWithoutOneWay : hero3.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                        flag9 = false;
                    } else {
                        var n34: Int;
                        n34 = n5 - n3;
                        var n35: Int;
                        n35 = n4 - n2;
                        var n36: Int;
                        n36 = (n34 < 0 ? -n34 : n34);
                        var n37: Int;
                        n37 = (n35 < 0 ? -n35 : n35);
                        var flag20: Bool;
                        flag20 = n36 > n37;
                        if (flag20) {
                            n30 = n3;
                            n31 = n2;
                            n32 = n5;
                            n33 = n4;
                        }
                        if (n32 < n30) {
                            var n38: Int;
                            n38 = n30;
                            n30 = n32;
                            n32 = n38;
                            var n39: Int;
                            n39 = n31;
                            n31 = n33;
                            n33 = n39;
                        }
                        var n40: Int;
                        n40 = n32 - n30;
                        var n41: Int;
                        n41 = n33 - n31;
                        var n42: Int;
                        var n43: Int = (n41 < 0 ? -n41 : n41);
                        n42 = Math.floor(n43);
                        var n44: Int;
                        n44 = Math.floor(n40 / 2.0);
                        var n45: Int;
                        n45 = n31;
                        var n46: Int;
                        n46 = (n31 < n33 ? 1 : -1);
                        var flag21: Bool;
                        flag21 = true;
                        if (flag20) {
                            var n47: Int;
                            for (i3 in n30...(n32 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n45, i3)) {
                                    flag21 = false;
                                    break;
                                }
                                var n48: Int;
                                n48 = n44 - n42;
                                n44 = n48;
                                if (n48 < 0) {
                                    n45 += n46;
                                    n44 += n40;
                                }
                            }
                        } else {
                            var n49: Int;
                            for (i4 in n30...(n32 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                                    flag21 = false;
                                    break;
                                }
                                var n50: Int;
                                n50 = n44 - n42;
                                n44 = n50;
                                if (n50 < 0) {
                                    n45 += n46;
                                    n44 += n40;
                                }
                            }
                        }
                        flag9 = flag21;
                    }
                }
            }
        } else {
            flag9 = false;
        }
        if (flag9 && pr.Game.ME.hero.collisionMode != CollisionMode.Ladder) {
            if (this.directionPlacement == 1) {
                this.trigger(Math.ceil(this.get_chainLeftStartPointX() / 24.0 - 1.0), pr.Game.ME.hero.cy);
            } else {
                this.trigger(Math.ceil(this.get_chainRightStartPointX() / 24.0 - 1.0), pr.Game.ME.hero.cy);
            }
            this.trigger_execute(true, this.triggerPlate.cx, pr.Game.ME.hero.cy);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var minus: Int;
        var lastSegmentLenght: Int;
        if (this.chainRight != null) {
            this.chainRight.update();
            if (this.directionPlacement == -1) {
                minus = 2;
            } else {
                minus = 0;
            }
            var ballDy: Float = this.ball.dy;
            if (0.0 < (ballDy < 0.0 ? -ballDy : ballDy) || !this.initChainRightSegments) {
                var ballDy2: Float;
                ballDy2 = this.ball.dy;
                if ((ballDy2 < 0.0 ? -ballDy2 : ballDy2) > 0.0) {
                    lastSegmentLenght = 0;
                } else {
                    lastSegmentLenght = Std.int(this.heightChainRight % this.chainRight.segmentLength);
                }
                this.chainRight.updateNbSegments(Std.int(Math.floor(this.heightChainRight / this.chainRight.segmentLength) - minus), lastSegmentLenght);
                this.initChainRightSegments = true;
            }
        }
        if (this.chainLeft != null) {
            this.chainLeft.update();
            if (this.directionPlacement == 1) {
                minus = 2;
            } else {
                minus = 0;
            }
            var ballDy3: Float = this.ball.dy;
            if (0.0 < (ballDy3 < 0.0 ? -ballDy3 : ballDy3) || !this.initChainLeftSegments) {
                var ballDy4: Float;
                ballDy4 = this.ball.dy;
                if ((ballDy4 < 0.0 ? -ballDy4 : ballDy4) > 0.0) {
                    lastSegmentLenght = 0;
                } else {
                    lastSegmentLenght = Std.int(this.heightChainLeft % this.chainLeft.segmentLength);
                }
                this.chainLeft.updateNbSegments(Std.int(Math.floor(this.heightChainLeft / this.chainLeft.segmentLength) - minus), lastSegmentLenght);
                this.initChainLeftSegments = true;
            }
        }
        var spr: HSprite = this.spr;
        spr.x = (this.cx + this.xr) * 24.0;
        spr.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this.hit) {
            this.updateGlobalAlpha();
        }
        if (this.end) {
            this.ball.detached = true;
            if (this.cd.fastCheck.exists(-1595932672) && this.aAcceleration > 0.1 && !this.cd._hasSetF(423624704, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.pulley(pr.Game.ME.hero, this);
            }
        } else {
            if (this.directionPlacement == 1) {
                var ball2: en.SuspendedWeight;
                ball2 = this.ball;
                var value: Float;
                if (this.directionPlacement == 1) {
                    var gearRightX: Float;
                    gearRightX = this.gearRight.x;
                    var gearRight2: HSprite;
                    gearRight2 = this.gearRight;
                    var iPoint: h2d.col.IPoint;
                    if (!gearRight2.destroyed && gearRight2.lib != null && gearRight2.groupName != null && gearRight2.frameData != null) {
                        var frameData2: FrameData;
                        frameData2 = gearRight2.frameData;
                        gearRight2.rawTile.setPosition(frameData2.x, frameData2.y);
                        gearRight2.rawTile.setSize(frameData2.wid, frameData2.hei);
                        var realX2: Float;
                        realX2 = frameData2.realX;
                        var realY2: Float;
                        realY2 = frameData2.realY;
                        var realWid2: Float;
                        realWid2 = frameData2.realWid;
                        var realHei2: Float;
                        realHei2 = frameData2.realHei;
                        iPoint = new h2d.col.IPoint();
                        var checkedPivot = gearRight2.pivot;
                        if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
                            iPoint.x = -Std.int(gearRight2.pivot.coordX + realX2);
                            iPoint.y = -Std.int(gearRight2.pivot.coordY + realY2);
                        } else {
                            var checkedPivot2 = gearRight2.pivot;
                            if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
                                iPoint.x = -Std.int(realWid2 * gearRight2.pivot.centerFactorX + realX2);
                                iPoint.y = -Std.int(realHei2 * gearRight2.pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        var rawTileWidth: Float;
                        rawTileWidth = gearRight2.rawTile.width;
                        var rawTileHeight: Float;
                        rawTileHeight = gearRight2.rawTile.height;
                        iPoint = new h2d.col.IPoint();
                        var checkedPivot3 = gearRight2.pivot;
                        if (!checkedPivot3.isUndefined && !checkedPivot3.usingFactor) {
                            iPoint.x = -Std.int(gearRight2.pivot.coordX);
                            iPoint.y = -Std.int(gearRight2.pivot.coordY);
                        } else {
                            var checkedPivot4 = gearRight2.pivot;
                            if (!checkedPivot4.isUndefined && checkedPivot4.usingFactor) {
                                iPoint.x = -Std.int(rawTileWidth * gearRight2.pivot.centerFactorX);
                                iPoint.y = -Std.int(rawTileHeight * gearRight2.pivot.centerFactorY);
                            }
                        }
                    }
                    gearRight2.rawTile.dx = iPoint.x;
                    gearRight2.rawTile.dy = iPoint.y;
                    value = gearRightX + gearRight2.rawTile.width / 2.0 - 4.0;
                } else {
                    var gearLeftX: Float;
                    gearLeftX = this.gearLeft.x;
                    var gearLeft2: HSprite;
                    gearLeft2 = this.gearLeft;
                    var iPoint2: h2d.col.IPoint;
                    if (!gearLeft2.destroyed && gearLeft2.lib != null && gearLeft2.groupName != null && gearLeft2.frameData != null) {
                        var frameData3: FrameData;
                        frameData3 = gearLeft2.frameData;
                        gearLeft2.rawTile.setPosition(frameData3.x, frameData3.y);
                        gearLeft2.rawTile.setSize(frameData3.wid, frameData3.hei);
                        var realX3: Float;
                        realX3 = frameData3.realX;
                        var realY3: Float;
                        realY3 = frameData3.realY;
                        var realWid3: Float;
                        realWid3 = frameData3.realWid;
                        var realHei3: Float;
                        realHei3 = frameData3.realHei;
                        iPoint2 = new h2d.col.IPoint();
                        var checkedPivot5 = gearLeft2.pivot;
                        if (!checkedPivot5.isUndefined && !checkedPivot5.usingFactor) {
                            iPoint2.x = -Std.int(gearLeft2.pivot.coordX + realX3);
                            iPoint2.y = -Std.int(gearLeft2.pivot.coordY + realY3);
                        } else {
                            var checkedPivot6 = gearLeft2.pivot;
                            if (!checkedPivot6.isUndefined && checkedPivot6.usingFactor) {
                                iPoint2.x = -Std.int(realWid3 * gearLeft2.pivot.centerFactorX + realX3);
                                iPoint2.y = -Std.int(realHei3 * gearLeft2.pivot.centerFactorY + realY3);
                            }
                        }
                    } else {
                        var rawTileWidth2: Float;
                        rawTileWidth2 = gearLeft2.rawTile.width;
                        var rawTileHeight2: Float;
                        rawTileHeight2 = gearLeft2.rawTile.height;
                        iPoint2 = new h2d.col.IPoint();
                        var checkedPivot7 = gearLeft2.pivot;
                        if (!checkedPivot7.isUndefined && !checkedPivot7.usingFactor) {
                            iPoint2.x = -Std.int(gearLeft2.pivot.coordX);
                            iPoint2.y = -Std.int(gearLeft2.pivot.coordY);
                        } else {
                            var checkedPivot8 = gearLeft2.pivot;
                            if (!checkedPivot8.isUndefined && checkedPivot8.usingFactor) {
                                iPoint2.x = -Std.int(rawTileWidth2 * gearLeft2.pivot.centerFactorX);
                                iPoint2.y = -Std.int(rawTileHeight2 * gearLeft2.pivot.centerFactorY);
                            }
                        }
                    }
                    gearLeft2.rawTile.dx = iPoint2.x;
                    gearLeft2.rawTile.dy = iPoint2.y;
                    value = gearLeftX - gearLeft2.rawTile.width / 2.0 + 4.0;
                }
                var value2: Float;
                value2 = value;
                ball2.setPosPixel(value2, ((this.directionPlacement == 1 ? this.get_chainRightStartPointY() + this.startWeightChainLenght * 24.0 : this.get_chainLeftStartPointY() + this.startWeightChainLenght * 24.0)) + this.ball.hei);
            } else {
                var ball3: en.SuspendedWeight;
                ball3 = this.ball;
                var value3: Float;
                if (this.directionPlacement == 1) {
                    var gearRightX2: Float;
                    gearRightX2 = this.gearRight.x;
                    var gearRight3: HSprite;
                    gearRight3 = this.gearRight;
                    var iPoint3: h2d.col.IPoint;
                    if (!gearRight3.destroyed && gearRight3.lib != null && gearRight3.groupName != null && gearRight3.frameData != null) {
                        var frameData4: FrameData;
                        frameData4 = gearRight3.frameData;
                        gearRight3.rawTile.setPosition(frameData4.x, frameData4.y);
                        gearRight3.rawTile.setSize(frameData4.wid, frameData4.hei);
                        var realX4: Float;
                        realX4 = frameData4.realX;
                        var realY4: Float;
                        realY4 = frameData4.realY;
                        var realWid4: Float;
                        realWid4 = frameData4.realWid;
                        var realHei4: Float;
                        realHei4 = frameData4.realHei;
                        iPoint3 = new h2d.col.IPoint();
                        var checkedPivot9 = gearRight3.pivot;
                        if (!checkedPivot9.isUndefined && !checkedPivot9.usingFactor) {
                            iPoint3.x = -Std.int(gearRight3.pivot.coordX + realX4);
                            iPoint3.y = -Std.int(gearRight3.pivot.coordY + realY4);
                        } else {
                            var checkedPivot10 = gearRight3.pivot;
                            if (!checkedPivot10.isUndefined && checkedPivot10.usingFactor) {
                                iPoint3.x = -Std.int(realWid4 * gearRight3.pivot.centerFactorX + realX4);
                                iPoint3.y = -Std.int(realHei4 * gearRight3.pivot.centerFactorY + realY4);
                            }
                        }
                    } else {
                        var rawTileWidth3: Float;
                        rawTileWidth3 = gearRight3.rawTile.width;
                        var rawTileHeight3: Float;
                        rawTileHeight3 = gearRight3.rawTile.height;
                        iPoint3 = new h2d.col.IPoint();
                        var checkedPivot11 = gearRight3.pivot;
                        if (!checkedPivot11.isUndefined && !checkedPivot11.usingFactor) {
                            iPoint3.x = -Std.int(gearRight3.pivot.coordX);
                            iPoint3.y = -Std.int(gearRight3.pivot.coordY);
                        } else {
                            var checkedPivot12 = gearRight3.pivot;
                            if (!checkedPivot12.isUndefined && checkedPivot12.usingFactor) {
                                iPoint3.x = -Std.int(rawTileWidth3 * gearRight3.pivot.centerFactorX);
                                iPoint3.y = -Std.int(rawTileHeight3 * gearRight3.pivot.centerFactorY);
                            }
                        }
                    }
                    gearRight3.rawTile.dx = iPoint3.x;
                    gearRight3.rawTile.dy = iPoint3.y;
                    value3 = gearRightX2 + gearRight3.rawTile.width / 2.0 - 4.0;
                } else {
                    var gearLeftX2: Float;
                    gearLeftX2 = this.gearLeft.x;
                    var gearLeft3: HSprite;
                    gearLeft3 = this.gearLeft;
                    var iPoint4: h2d.col.IPoint;
                    if (!gearLeft3.destroyed && gearLeft3.lib != null && gearLeft3.groupName != null && gearLeft3.frameData != null) {
                        var frameData5: FrameData;
                        frameData5 = gearLeft3.frameData;
                        gearLeft3.rawTile.setPosition(frameData5.x, frameData5.y);
                        gearLeft3.rawTile.setSize(frameData5.wid, frameData5.hei);
                        var realX5: Float;
                        realX5 = frameData5.realX;
                        var realY5: Float;
                        realY5 = frameData5.realY;
                        var realWid5: Float;
                        realWid5 = frameData5.realWid;
                        var realHei5: Float;
                        realHei5 = frameData5.realHei;
                        iPoint4 = new h2d.col.IPoint();
                        var checkedPivot13 = gearLeft3.pivot;
                        if (!checkedPivot13.isUndefined && !checkedPivot13.usingFactor) {
                            iPoint4.x = -Std.int(gearLeft3.pivot.coordX + realX5);
                            iPoint4.y = -Std.int(gearLeft3.pivot.coordY + realY5);
                        } else {
                            var checkedPivot14 = gearLeft3.pivot;
                            if (!checkedPivot14.isUndefined && checkedPivot14.usingFactor) {
                                iPoint4.x = -Std.int(realWid5 * gearLeft3.pivot.centerFactorX + realX5);
                                iPoint4.y = -Std.int(realHei5 * gearLeft3.pivot.centerFactorY + realY5);
                            }
                        }
                    } else {
                        var rawTileWidth4: Float;
                        rawTileWidth4 = gearLeft3.rawTile.width;
                        var rawTileHeight4: Float;
                        rawTileHeight4 = gearLeft3.rawTile.height;
                        iPoint4 = new h2d.col.IPoint();
                        var checkedPivot15 = gearLeft3.pivot;
                        if (!checkedPivot15.isUndefined && !checkedPivot15.usingFactor) {
                            iPoint4.x = -Std.int(gearLeft3.pivot.coordX);
                            iPoint4.y = -Std.int(gearLeft3.pivot.coordY);
                        } else {
                            var checkedPivot16 = gearLeft3.pivot;
                            if (!checkedPivot16.isUndefined && checkedPivot16.usingFactor) {
                                iPoint4.x = -Std.int(rawTileWidth4 * gearLeft3.pivot.centerFactorX);
                                iPoint4.y = -Std.int(rawTileHeight4 * gearLeft3.pivot.centerFactorY);
                            }
                        }
                    }
                    gearLeft3.rawTile.dx = iPoint4.x;
                    gearLeft3.rawTile.dy = iPoint4.y;
                    value3 = gearLeftX2 - gearLeft3.rawTile.width / 2.0 + 4.0;
                }
                var value4: Float;
                value4 = value3;
                ball3.setPosPixel(value4, ((this.directionPlacement == 1 ? this.get_chainRightStartPointY() + this.startWeightChainLenght * 24.0 : this.get_chainLeftStartPointY() + this.startWeightChainLenght * 24.0)) + this.ball.hei);
            }
        }
        var gearLeft4: HSprite = this.gearLeft;
        gearLeft4.x = (this.cx + this.xr) * 24.0 - 24.0;
        var gearLeft5: HSprite = this.gearLeft;
        gearLeft5.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.offsetGearLeftY;
        var gearRight4: HSprite = this.gearRight;
        gearRight4.x = (this.cx + this.xr) * 24.0 + 24.0;
        var gearRight5: HSprite = this.gearRight;
        gearRight5.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.offsetGearRightY;
        if (this.wood != null) {
            var wood2: HSprite = this.wood;
            wood2.x = (this.cx + this.xr) * 24.0;
            var wood3: HSprite = this.wood;
            wood3.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 8.0;
        }
    }

    public override function _isOnScreen(): Bool {
        var viewport: Viewport = this._level.viewport;
        var cullingBounds: h2d.col.Bounds = this.cullingBounds;
        if (cullingBounds == null) {
            return false;
        }
        var xMin: Float = cullingBounds.xMin;
        var yMin: Float = cullingBounds.yMin;
        if (!(viewport.x + (viewport.wid >> 1) + (cast 100) < xMin) && !(xMin + (cullingBounds.xMax - cullingBounds.xMin) < viewport.x - (viewport.wid >> 1) - (cast 100))) {
            if (!(viewport.y + (viewport.hei >> 1) + (cast 100) < yMin) && !(yMin + (cullingBounds.yMax - cullingBounds.yMin) < viewport.y - (viewport.hei >> 1) - (cast 100))) {
                return true;
            }
            return false;
        }
        return false;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        var isVisible: Bool = !this.isOutOfGame && this.visible;
        if (this.wood != null) {
            this.wood.set_visible(isVisible);
        }
        this.gearLeft.set_visible(isVisible);
        this.gearRight.set_visible(isVisible);
        this.chainLeft.setVisible(isVisible);
        this.chainRight.setVisible(isVisible);
    }

    public function updateGlobalAlpha(): Void {
        this.spr.alpha = this.globalAlpha;
    }

    public function updatePulleyForce(): Void {
        if (this.endHeroPull == false) {
            this.aAcceleration += this.gravity / 24.0;
            var gearLeft2: HSprite = this.gearLeft;
            gearLeft2.rotation += this.aAcceleration;
            var gearRight2: HSprite = this.gearRight;
            gearRight2.rotation += this.aAcceleration;
            if (!this.endHeroPull && this.triggeredFromHero) {
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                hero2.dy -= this.aAcceleration / 5.0;
                var viewport: Viewport;
                viewport = this._level.viewport;
                var cd2: Cooldown;
                cd2 = viewport.cd;
                cd2._setF(226492416, 1.5 * viewport.cd.baseFps, true, null);
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3._setF(-1595932672, 0.2 * this.cd.baseFps, false);
                if (pr.Game.ME.hero.cd != null) {
                    var heroCd: tool.Cooldown;
                    heroCd = pr.Game.ME.hero.cd;
                    heroCd._setF(-1845493760, 0.2 * pr.Game.ME.hero.cd.baseFps, false);
                    var heroCd2: tool.Cooldown;
                    heroCd2 = pr.Game.ME.hero.cd;
                    heroCd2._setF(1231028224, 0.2 * pr.Game.ME.hero.cd.baseFps, false);
                    var heroCd3: tool.Cooldown;
                    heroCd3 = pr.Game.ME.hero.cd;
                    heroCd3._setF(538968064, 0.2 * pr.Game.ME.hero.cd.baseFps, false);
                    pr.Game.ME.hero.setAffectS(5, 0.3);
                }
                var hero3: en.Hero;
                hero3 = pr.Game.ME.hero;
                pr.Game.ME.hero.setPosPixel(this.heroXOnRope, (hero3.cy + hero3.yr) * 24.0);
            }
            if (pr.Game.ME.hero.cy < this.cy && !this.endHeroPull && this.triggeredFromHero) {
                pr.Game.ME.hero.removeAllAffects(4);
                pr.Game.ME.hero.removeAllAffects(80);
                var hero4: en.Hero;
                hero4 = pr.Game.ME.hero;
                var heroDy: Float;
                heroDy = pr.Game.ME.hero.dy;
                hero4.dy = -1.3 + heroDy / 6.0;
                pr.Game.ME.hero.collisionMode = CollisionMode.Normal;
                this.spr.get_anim().stopWithStateAnims();
                this.endHeroPull = true;
                if (pr.Game.ME.hero.cd != null) {
                    var heroCd4: tool.Cooldown;
                    heroCd4 = pr.Game.ME.hero.cd;
                    heroCd4._unsetK(538968064);
                    var heroCd5: tool.Cooldown;
                    heroCd5 = pr.Game.ME.hero.cd;
                    heroCd5._unsetK(1231028224);
                }
            }
        } else {
            this.aAcceleration *= 0.975;
            if (this.aAcceleration > 0.01) {
                var gearLeft3: HSprite;
                gearLeft3 = this.gearLeft;
                gearLeft3.rotation += this.aAcceleration;
                var gearRight3: HSprite;
                gearRight3 = this.gearRight;
                gearRight3.rotation += this.aAcceleration;
            }
        }
        if (this.triggeredFromHero) {
            this.heightChainLeft = this.get_chainLeftEndPointY() - this.get_chainLeftStartPointY();
            this.heightChainRight = this.get_chainRightEndPointY() - this.get_chainRightStartPointY();
        } else {
            var oldHeightChainRight: Float = this.heightChainRight;
            var oldHeightChainLeft: Float = this.heightChainLeft;
            if (this.directionPlacement == 1) {
                var ball2: en.SuspendedWeight;
                ball2 = this.ball;
                this.heightChainRight = Math.min(this.maxLengthChain, (ball2.cy + ball2.yr) * 24.0 - ball2.hei * 0.5 - this.gearRight.y);
            } else {
                var ball3: en.SuspendedWeight;
                ball3 = this.ball;
                this.heightChainLeft = Math.min(this.maxLengthChain, (ball3.cy + ball3.yr) * 24.0 - ball3.hei * 0.5 - this.gearLeft.y);
            }
            var diffChangeHeightRight: Float = this.heightChainRight - oldHeightChainRight;
            var diffChangeHeightLeft: Float = this.heightChainLeft - oldHeightChainLeft;
            if (this.directionPlacement == 1) {
                this.heightChainLeft -= Math.max(0.0, diffChangeHeightRight);
            } else {
                this.heightChainRight -= Math.max(0.0, diffChangeHeightLeft);
            }
        }
        this.chainLeft.updateNbSegments(Math.floor(this.heightChainLeft / 12.0), Std.int(this.heightChainLeft % 12.0));
        this.chainRight.updateNbSegments(Math.floor(this.heightChainRight / 12.0), Std.int(this.heightChainRight % 12.0));
        if (this.heightChainRight >= this.maxLengthChain && this.directionPlacement == 1) {
            this.chainRight.setMode(tool.ChainMode.ForwardKinematic);
            this.chainRight.gravity = 0.065 * 2.0;
        }
        if (this.heightChainLeft >= this.maxLengthChain && this.directionPlacement == -1) {
            this.chainLeft.setMode(tool.ChainMode.ForwardKinematic);
            this.chainLeft.gravity = 0.065 * 2.0;
        }
    }

    public function overrideSuspendedWeightSource(_source: Entity): Void {
        if (this.ball != null) {
            this.ball.overrideSource(_source);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.Pulley.__eclids;
    }
}

class PulleyChain extends tool.Chain {
    public function new() {
        super(Assets.gameElements, "ropeTile", false, null, 2);
    }

    public override function createSegment(_lastSegmentLength: Null<Int>): tool.Chain.ChainSegment {
        if (_lastSegmentLength != null) {
            return new tool.Chain.ChainSegment(this, cast(_lastSegmentLength, Int), this.lib, "ropeTile", 2);
        }
        return new tool.Chain.ChainSegment(this, this.segmentLength, this.lib, "ropeTile", 2);
    }
}

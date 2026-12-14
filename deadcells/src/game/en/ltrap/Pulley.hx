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
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class Pulley extends en.LevelTrap {
    public static var __eclids: Array<Int> = [29422, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.Pulley);

    public var ang: Float;
    public var bRadius: Float;
    public var heightChainLeft: Float;
    public var heightChainRight: Float;
    public var maxLengthChain: Float;
    public var triggerPlate: en.inter.PulleyAttachPoint;
    public var initialized: Bool;
    public var heroXOnRope: Float;
    public var chainRightStartPointY: Float;
    public var isTemplateFlipped: Bool;
    public var endHeroPull: Bool;
    public var triggeredFromHero: Bool;
    public var directionPlacement: Int;
    public var startWeightChainLenght: Float;
    public var triggered: Bool;
    public var hit: Bool;
    public var end: Bool;
    public var aAcceleration: Float;
    public var globalAlpha: Float;
    public var startingAng: Float;
    public var endingAng: Float;
    public var offsetGearLeftY: Int;
    public var offsetGearRightY: Int;
    public var ball: en.SuspendedWeight;
    public var ballId: Int;
    public var gearLeft: HSprite;
    public var gearRight: HSprite;
    public var wood: HSprite;
    public var chainLeft: en.ltrap.Pulley.PulleyChain;
    public var chainRight: en.ltrap.Pulley.PulleyChain;
    public var initChainLeftSegments: Bool;
    public var initChainRightSegments: Bool;
    public var hitArea: tool.Area;
    public var cullingBounds: h2d.col.Bounds;

    public function new(lvl: pr.Level, x: Int, y: Int, _isTemplateFlipped: Bool, dir: Int, heightCase: Null<Int> = 4) {
        this.initChainRightSegments = false;
        this.initChainLeftSegments = false;
        this.aAcceleration = 0.5;
        this.end = false;
        this.hit = false;
        this.triggered = false;
        this.startWeightChainLenght = 1.5;
        this.triggeredFromHero = false;
        this.endHeroPull = false;
        this.initialized = false;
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
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var15: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var randX: Int;
        if (this.directionPlacement == 1) {
            var gearLeftX: Float = this.gearLeft.x;
            var gearLeft2: HSprite = this.gearLeft;
            if (!gearLeft2.destroyed && gearLeft2.lib != null && gearLeft2.groupName != null && gearLeft2.frameData != null) {
                frameData2 = gearLeft2.frameData;
                gearLeft2.rawTile.setPosition(frameData2.x, frameData2.y);
                gearLeft2.rawTile.setSize(frameData2.wid, frameData2.hei);
                realX2 = frameData2.realX;
                realY2 = frameData2.realY;
                realWid2 = frameData2.realWid;
                realHei2 = frameData2.realHei;
                var15 = new h2d.col.IPoint();
                if (!gearLeft2.pivot.isUndefined && !gearLeft2.pivot.usingFactor) {
                    var15.x = -Std.int(gearLeft2.pivot.coordX + realX2);
                    var15.y = -Std.int(gearLeft2.pivot.coordY + realY2);
                } else {
                    if (!gearLeft2.pivot.isUndefined && gearLeft2.pivot.usingFactor) {
                        var15.x = -Std.int(realWid2 * gearLeft2.pivot.centerFactorX + realX2);
                        var15.y = -Std.int(realHei2 * gearLeft2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                rawTileWidth = gearLeft2.rawTile.width;
                rawTileHeight = gearLeft2.rawTile.height;
                var15 = new h2d.col.IPoint();
                if (!gearLeft2.pivot.isUndefined && !gearLeft2.pivot.usingFactor) {
                    var15.x = -Std.int(gearLeft2.pivot.coordX);
                    var15.y = -Std.int(gearLeft2.pivot.coordY);
                } else {
                    if (!gearLeft2.pivot.isUndefined && gearLeft2.pivot.usingFactor) {
                        var15.x = -Std.int(rawTileWidth * gearLeft2.pivot.centerFactorX);
                        var15.y = -Std.int(rawTileHeight * gearLeft2.pivot.centerFactorY);
                    }
                }
            }
            gearLeft2.rawTile.dx = var15.x;
            gearLeft2.rawTile.dy = var15.y;
            return gearLeftX - gearLeft2.rawTile.width / 2.0 + 4.0;
        }
        if (this.chainRight.mode != tool.ChainMode.ForwardKinematic) {
            randX = 0;
        } else {
            randX = -2 + Std.random(5);
        }
        var ball2: en.SuspendedWeight = this.ball;
        return (ball2.cx + ball2.xr) * 24.0 + randX;
    }

    public function get_chainLeftEndPointY(): Float {
        var hero2: en.Hero;
        if (this.directionPlacement == 1) {
            if (this.end && !this.endHeroPull && this.triggeredFromHero) {
                hero2 = pr.Game.ME.hero;
                return (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5;
            }
            return (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.heightChainLeft;
        }
        var ball2: en.SuspendedWeight = this.ball;
        return (ball2.cy + ball2.yr) * 24.0 - ball2.hei * 0.5 - this.ball.hei / 2.0 + 2.0;
    }

    public function get_chainLeftStartPointX(): Float {
        var var15: h2d.col.IPoint;
        var gearLeftX: Float = this.gearLeft.x;
        var gearLeft2: HSprite = this.gearLeft;
        if (!gearLeft2.destroyed && gearLeft2.lib != null && gearLeft2.groupName != null && gearLeft2.frameData != null) {
            var frameData2: FrameData = gearLeft2.frameData;
            gearLeft2.rawTile.setPosition(frameData2.x, frameData2.y);
            gearLeft2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var15 = new h2d.col.IPoint();
            if (!gearLeft2.pivot.isUndefined && !gearLeft2.pivot.usingFactor) {
                var15.x = -Std.int(gearLeft2.pivot.coordX + realX2);
                var15.y = -Std.int(gearLeft2.pivot.coordY + realY2);
            } else {
                if (!gearLeft2.pivot.isUndefined && gearLeft2.pivot.usingFactor) {
                    var15.x = -Std.int(realWid2 * gearLeft2.pivot.centerFactorX + realX2);
                    var15.y = -Std.int(realHei2 * gearLeft2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = gearLeft2.rawTile.width;
            var rawTileHeight: Float = gearLeft2.rawTile.height;
            var15 = new h2d.col.IPoint();
            if (!gearLeft2.pivot.isUndefined && !gearLeft2.pivot.usingFactor) {
                var15.x = -Std.int(gearLeft2.pivot.coordX);
                var15.y = -Std.int(gearLeft2.pivot.coordY);
            } else {
                if (!gearLeft2.pivot.isUndefined && gearLeft2.pivot.usingFactor) {
                    var15.x = -Std.int(rawTileWidth * gearLeft2.pivot.centerFactorX);
                    var15.y = -Std.int(rawTileHeight * gearLeft2.pivot.centerFactorY);
                }
            }
        }
        gearLeft2.rawTile.dx = var15.x;
        gearLeft2.rawTile.dy = var15.y;
        return gearLeftX - gearLeft2.rawTile.width / 2.0 + 4.0;
    }

    public function get_chainLeftStartPointY(): Float {
        return this.gearLeft.y;
    }

    public function get_chainRightEndPointX(): Float {
        var randX: Int;
        var var19: h2d.col.IPoint;
        if (this.directionPlacement == 1) {
            if (this.chainRight.mode != tool.ChainMode.ForwardKinematic) {
                randX = 0;
            } else {
                randX = -2 + Std.random(5);
            }
            var ball2: en.SuspendedWeight = this.ball;
            return (ball2.cx + ball2.xr) * 24.0 + randX;
        }
        var gearRightX: Float = this.gearRight.x;
        var gearRight2: HSprite = this.gearRight;
        if (!gearRight2.destroyed && gearRight2.lib != null && gearRight2.groupName != null && gearRight2.frameData != null) {
            var frameData2: FrameData = gearRight2.frameData;
            gearRight2.rawTile.setPosition(frameData2.x, frameData2.y);
            gearRight2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var19 = new h2d.col.IPoint();
            if (!gearRight2.pivot.isUndefined && !gearRight2.pivot.usingFactor) {
                var19.x = -Std.int(gearRight2.pivot.coordX + realX2);
                var19.y = -Std.int(gearRight2.pivot.coordY + realY2);
            } else {
                if (!gearRight2.pivot.isUndefined && gearRight2.pivot.usingFactor) {
                    var19.x = -Std.int(realWid2 * gearRight2.pivot.centerFactorX + realX2);
                    var19.y = -Std.int(realHei2 * gearRight2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = gearRight2.rawTile.width;
            var rawTileHeight: Float = gearRight2.rawTile.height;
            var19 = new h2d.col.IPoint();
            if (!gearRight2.pivot.isUndefined && !gearRight2.pivot.usingFactor) {
                var19.x = -Std.int(gearRight2.pivot.coordX);
                var19.y = -Std.int(gearRight2.pivot.coordY);
            } else {
                if (!gearRight2.pivot.isUndefined && gearRight2.pivot.usingFactor) {
                    var19.x = -Std.int(rawTileWidth * gearRight2.pivot.centerFactorX);
                    var19.y = -Std.int(rawTileHeight * gearRight2.pivot.centerFactorY);
                }
            }
        }
        gearRight2.rawTile.dx = var19.x;
        gearRight2.rawTile.dy = var19.y;
        return gearRightX + gearRight2.rawTile.width / 2.0 - 4.0;
    }

    public function get_chainRightEndPointY(): Float {
        if (this.directionPlacement == 1) {
            var ball2: en.SuspendedWeight = this.ball;
            return (ball2.cy + ball2.yr) * 24.0 - ball2.hei * 0.5 - this.ball.hei / 2.0 + 2.0;
        }
        if (this.end && !this.endHeroPull && this.triggeredFromHero) {
            var hero2: en.Hero = pr.Game.ME.hero;
            return (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5;
        }
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.heightChainRight;
    }

    public function get_chainRightStartPointX(): Float {
        var var15: h2d.col.IPoint;
        var gearRightX: Float = this.gearRight.x;
        var gearRight2: HSprite = this.gearRight;
        if (!gearRight2.destroyed && gearRight2.lib != null && gearRight2.groupName != null && gearRight2.frameData != null) {
            var frameData2: FrameData = gearRight2.frameData;
            gearRight2.rawTile.setPosition(frameData2.x, frameData2.y);
            gearRight2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var15 = new h2d.col.IPoint();
            if (!gearRight2.pivot.isUndefined && !gearRight2.pivot.usingFactor) {
                var15.x = -Std.int(gearRight2.pivot.coordX + realX2);
                var15.y = -Std.int(gearRight2.pivot.coordY + realY2);
            } else {
                if (!gearRight2.pivot.isUndefined && gearRight2.pivot.usingFactor) {
                    var15.x = -Std.int(realWid2 * gearRight2.pivot.centerFactorX + realX2);
                    var15.y = -Std.int(realHei2 * gearRight2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = gearRight2.rawTile.width;
            var rawTileHeight: Float = gearRight2.rawTile.height;
            var15 = new h2d.col.IPoint();
            if (!gearRight2.pivot.isUndefined && !gearRight2.pivot.usingFactor) {
                var15.x = -Std.int(gearRight2.pivot.coordX);
                var15.y = -Std.int(gearRight2.pivot.coordY);
            } else {
                if (!gearRight2.pivot.isUndefined && gearRight2.pivot.usingFactor) {
                    var15.x = -Std.int(rawTileWidth * gearRight2.pivot.centerFactorX);
                    var15.y = -Std.int(rawTileHeight * gearRight2.pivot.centerFactorY);
                }
            }
        }
        gearRight2.rawTile.dx = var15.x;
        gearRight2.rawTile.dy = var15.y;
        return gearRightX + gearRight2.rawTile.width / 2.0 - 4.0;
    }

    public function get_chainRightStartPointY(): Float {
        return this.gearRight.y;
    }

    public function get_ballCenterX(): Float {
        if (this.ball == null) {
            return (this.cx + this.xr) * 24.0;
        }
        var ball2: en.SuspendedWeight = this.ball;
        return (ball2.cx + ball2.xr) * 24.0;
    }

    public override function init(): Void {
        var var66: Float;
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
        var cullingBounds2: h2d.col.Bounds = this.cullingBounds;
        var var59: Float = this.cx * 24 - 100.0;
        var var63: Float = this.cy * 24;
        var heightChainLeft2: Float = this.heightChainLeft;
        var heightChainRight2: Float = this.heightChainRight;
        cullingBounds2.xMin = var59;
        cullingBounds2.yMin = var63;
        cullingBounds2.xMax = var59 + 200.0;
        if (heightChainRight2 < heightChainLeft2) {
            var66 = heightChainLeft2;
        } else {
            var66 = heightChainRight2;
        }
        cullingBounds2.yMax = var63 + var66;
    }

    public override function initGfx(): Void {
        var var45: Bool;
        var var134: Null<Int>;
        var var136: Null<Float>;
        var var49: Null<Float>;
        var hSprite3: HSprite;
        var pivot4: SpritePivot;
        var var151: Null<Int>;
        var var153: Null<Float>;
        var var155: Null<Float>;
        var hSprite4: HSprite;
        var pivot5: SpritePivot;
        var suspendedWeight2: en.SuspendedWeight;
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
        var hSprite: HSprite = new HSprite(Assets.gameElements, "gear", var82, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var84, Float);
        pivot2.centerFactorY = cast(var86, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.gearLeft = hSprite;
        var var99: Null<Int> = 0;
        var var101: Null<Float> = 0.5;
        var var30: Null<Float> = 0.5;
        if (var30 == null) {
            var30 = 0.0;
        }
        if (var101 == null) {
            var101 = 0.0;
        }
        if (var99 == null) {
            var99 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "gear", var99, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var101, Float);
        pivot3.centerFactorY = cast(var30, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.gearRight = hSprite2;
        var room: Room = this._level.map.getRoomAt(this.cx, this.cy);
        var markersOfType: Array<Marker> = this._level.map.getRoomAt(this.cx, this.cy).getMarkersOfType("BgWall");
        var var39: Int = markersOfType.length;
        var markerBgWall: Marker = markersOfType[0];
        if (room != null && markerBgWall != null) {
            var cx2: Int = this.cx;
            var39 = this.cy;
            var45 = cx2 >= room.x + markerBgWall.cx && cx2 < room.x + markerBgWall.cx + markerBgWall.width && var39 >= room.y + markerBgWall.cy && var39 < room.y + markerBgWall.cy + markerBgWall.height;
        } else {
            var45 = false;
        }
        if (var45) {
            if (this.directionPlacement < 0) {
                var134 = 0;
                var136 = 0.5;
                var49 = 0.5;
                if (var49 == null) {
                    var49 = 0.0;
                }
                if (var136 == null) {
                    var136 = 0.0;
                }
                if (var134 == null) {
                    var134 = 0;
                }
                hSprite3 = new HSprite(Assets.gameElements, "pulleyInteriorLeft", var134, null);
                if (null != null) {
                    null.addChild(hSprite3);
                }
                pivot4 = hSprite3.pivot;
                pivot4.centerFactorX = cast(var136, Float);
                pivot4.centerFactorY = cast(var49, Float);
                pivot4.usingFactor = true;
                pivot4.isUndefined = false;
                if (null != null) {
                    hSprite3.smooth = null;
                }
                this.wood = hSprite3;
            } else {
                var151 = 0;
                var153 = 0.5;
                var155 = 0.5;
                if (var155 == null) {
                    var155 = 0.0;
                }
                if (var153 == null) {
                    var153 = 0.0;
                }
                if (var151 == null) {
                    var151 = 0;
                }
                hSprite4 = new HSprite(Assets.gameElements, "pulleyInteriorRight", var151, null);
                if (null != null) {
                    null.addChild(hSprite4);
                }
                pivot5 = hSprite4.pivot;
                pivot5.centerFactorX = cast(var153, Float);
                pivot5.centerFactorY = cast(var155, Float);
                pivot5.usingFactor = true;
                pivot5.isUndefined = false;
                if (null != null) {
                    hSprite4.smooth = null;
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
                suspendedWeight2 = new en.SuspendedWeight(this._level, this.cx, this.cy, null);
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
        var var71: Float;
        if (this.triggered) {
            return;
        }
        if (fromHero) {
            var e: Event = this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/pulley_gear.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8, null, null);
            e.holdWhile(function(): Bool {
        if (!this.end) {
            if (this.life > 0) {
                return !this.destroyed;
            }
            return false;
        }
        return false;
    }, true, 0.6, null);
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/pulley_gear.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            if (this.directionPlacement == 1) {
                var71 = this.get_chainLeftEndPointX() - 10.0;
            } else {
                var71 = this.get_chainRightEndPointX() - 10.0;
            }
            this.heroXOnRope = var71;
            pr.Game.ME.hero.setPosPixel(this.heroXOnRope, cy * 24);
            var hero2: en.Hero = pr.Game.ME.hero;
            if (hero2.onDirChange != null && hero2.dir != 1) {
                hero2.onDirChange(1);
            }
            hero2.dir = 1;
            pr.Game.ME.hero.startHoldPull();
        }
    }

    public function trigger_execute(fromHero: Bool = true, cx: Int, cy: Int): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var96: Float;
        if (this.triggered) {
            return;
        }
        this.triggeredFromHero = fromHero;
        this.triggered = true;
        this.ball.trigger();
        var cd2: tool.Cooldown = this.cd;
        var var43: Float = Math.ffloor(0.05 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(924844032);
        if (get2 == null || var43 >= get2.frames || !false) {
            if (var43 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var43;
                } else {
                    cdInst = new tool.Cooldown.CdInst(924844032, var43);
                    cd2.fastCheck.set(924844032, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.fx.triggerTrapSparks((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
        this.triggerPlate.active = false;
        if (fromHero) {
            this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/lighthouse_rope.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            if (this.directionPlacement == 1) {
                var96 = this.get_chainLeftEndPointX() - 10.0;
            } else {
                var96 = this.get_chainRightEndPointX() - 10.0;
            }
            this.heroXOnRope = var96;
            var hero2: en.Hero = pr.Game.ME.hero;
            pr.Game.ME.hero.setPosPixel(this.heroXOnRope, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5);
            pr.Game.ME.hero.lockControlsS(0.8);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        super.onCooldownEnd(k, subIndex);
        if (k == "triggerCD") {
            var tw2: Tweenie = this.tw;
            var var7: (Void -> Dynamic) = () -> this.ang;
            if (var7 == null) {
                var8 = null;
            } else {
                var8 = () -> cast(var7(), Float);
            }
            var var9: ((Dynamic) -> Void) = (_setV) -> this.ang = cast(_setV, Float);
            var10 = var9;
            var _tween: Tween = tw2.create_(var8, var10, null, this.endingAng, TType.TBurnIn, 100.0);
            var tween: Tween = _tween;
            _tween.onUpdateT = function(t: Float) {
        if (this.triggered && t > 0.7) {
        }
    };
            _tween.onEnd = function() {
        this.end = true;
        if (this.triggeredFromHero) {
            pr.Game.ME.hero.setAffectS(4, 99999.0, 0.0, null);
        }
        this.setDepth(Const.DP_ROOM_MAIN_BACK);
    };
        }
    }

    public override function dispose(): Void {
        super.dispose();
        this.ball.destroy();
        var gearLeft2: HSprite = this.gearLeft;
        if (gearLeft2 != null && gearLeft2.parent != null) {
            gearLeft2.parent.removeChild(gearLeft2);
        }
        var gearRight2: HSprite = this.gearRight;
        if (gearRight2 != null && gearRight2.parent != null) {
            gearRight2.parent.removeChild(gearRight2);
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
        var var13: Float;
        var relativeTo2: Entity;
        var var103: Float;
        var relativeTo3: Entity;
        var var18: Bool;
        var var134: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var23: Bool;
        var var191: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var75: Bool;
        var var253: Float;
        var relativeTo8: Entity;
        var var279: Float;
        var relativeTo9: Entity;
        var var304: Bool;
        var var306: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var359: Bool;
        var var361: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var12: Float;
        var relativeTo14: Entity;
        var var433: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var475: Float;
        var var485: Float;
        var var512: Float;
        var relativeTo17: Entity;
        var var542: Float;
        var relativeTo18: Entity;
        var var570: Bool;
        var var573: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var628: Bool;
        var var631: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var709: Bool;
        var var29: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var722: Bool;
        var var731: Int;
        var var744: Int;
        var var753: Int;
        var var766: Int;
        var var767: Int;
        var var40: Int;
        var var41: Int;
        var var42: Int;
        var var769: LevelMap;
        var var33: LevelMap;
        var var48: Bool;
        var var855: LevelMap;
        var var857: Int;
        var var860: Int;
        var var50: Bool;
        var var51: SpotFlags;
        var var868: Int;
        var var874: LevelMap;
        var var46: LevelMap;
        var var52: Bool;
        var var965: LevelMap;
        var var967: Int;
        var var970: Int;
        var var53: Bool;
        var var975: SpotFlags;
        var var979: Int;
        var var984: Bool;
        var var987: Int;
        var var988: Int;
        var var990: Int;
        var var992: Int;
        var var993: Bool;
        var var994: Int;
        var var995: Int;
        var var996: Int;
        var var997: Int;
        var var999: Int;
        var var1003: Int;
        var var57: Int;
        var var58: Int;
        var var1004: Bool;
        var var60: Int;
        var var1007: LevelMap;
        var wid2: Int;
        var var1026: Bool;
        var wid3: Int;
        var var1040: LevelMap;
        var var66: Bool;
        var var1094: LevelMap;
        var var1096: Int;
        var wid4: Int;
        var var1099: Int;
        var var68: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var1104: SpotFlags;
        var var1108: Int;
        var var1114: Int;
        var var1120: Int;
        var var1123: LevelMap;
        var wid5: Int;
        var var1145: Bool;
        var wid6: Int;
        var var1159: LevelMap;
        var var1214: Bool;
        var var1216: LevelMap;
        var var1218: Int;
        var wid7: Int;
        var var1221: Int;
        var var1224: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1227: SpotFlags;
        var var1231: Int;
        var var1237: Int;
        var var1241: Int;
        var var1242: Int;
        var var1243: Int;
        var var1244: Int;
        var var69: ((Int, Int) -> Bool);
        var var1248: Int;
        var var1249: Int;
        var var1251: Int;
        var var1253: Int;
        var var1254: Bool;
        var var1255: Int;
        var var1256: Int;
        var var1257: Int;
        var var1258: Int;
        var var1262: Int;
        var var1266: Int;
        var var1267: Int;
        var var1268: Int;
        var var1269: Bool;
        var var1272: Int;
        var var1276: Int;
        var var1282: Int;
        var var1286: Int;
        super.fixedUpdate();
        if (this.end) {
            this.updatePulleyForce();
        }
        if (this.hitArea != null) {
            var hitArea2: tool.Area = this.hitArea;
            var hero2: en.Hero = pr.Game.ME.hero;
            if (hero2.life > 0 && !hero2.destroyed) {
                if (hero2.useRectHitbox) {
                    if (hitArea2.isCircle) {
                        if (hitArea2.relativeTo == null) {
                            var13 = hitArea2.x;
                        } else {
                            relativeTo2 = hitArea2.relativeTo;
                            var13 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                        }
                        if (var13 >= (hero2.cx + hero2.xr) * 24.0 - hero2.radius - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (hitArea2.relativeTo == null) {
                                var103 = hitArea2.x;
                            } else {
                                relativeTo3 = hitArea2.relativeTo;
                                var103 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            var18 = var103 < (hero2.cx + hero2.xr) * 24.0 + hero2.radius + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var18 = false;
                        }
                        if (var18) {
                            if (hitArea2.relativeTo == null) {
                                var134 = hitArea2.y;
                            } else {
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = hitArea2.relativeTo;
                                    var134 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    relativeTo5 = hitArea2.relativeTo;
                                    var134 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var23 = var134 >= (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 - hero2.hei * 0.5 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var23 = false;
                        }
                        if (var23) {
                            if (hitArea2.relativeTo == null) {
                                var191 = hitArea2.y;
                            } else {
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = hitArea2.relativeTo;
                                    var191 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    relativeTo7 = hitArea2.relativeTo;
                                    var191 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var75 = var191 < (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 + hero2.hei * 0.5 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var75 = false;
                        }
                    } else {
                        if (hitArea2.relativeTo == null) {
                            var253 = hitArea2.x;
                        } else {
                            relativeTo8 = hitArea2.relativeTo;
                            var253 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                        }
                        if (var253 >= (hero2.cx + hero2.xr) * 24.0 - hero2.radius - hitArea2.widPx * 0.5) {
                            if (hitArea2.relativeTo == null) {
                                var279 = hitArea2.x;
                            } else {
                                relativeTo9 = hitArea2.relativeTo;
                                var279 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            var304 = var279 < (hero2.cx + hero2.xr) * 24.0 + hero2.radius + hitArea2.widPx * 0.5;
                        } else {
                            var304 = false;
                        }
                        if (var304) {
                            if (hitArea2.relativeTo == null) {
                                var306 = hitArea2.y;
                            } else {
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = hitArea2.relativeTo;
                                    var306 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    relativeTo11 = hitArea2.relativeTo;
                                    var306 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var359 = var306 >= (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 - hero2.hei * 0.5 - hitArea2.heiPx * 0.5;
                        } else {
                            var359 = false;
                        }
                        if (var359) {
                            if (hitArea2.relativeTo == null) {
                                var361 = hitArea2.y;
                            } else {
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = hitArea2.relativeTo;
                                    var361 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    relativeTo13 = hitArea2.relativeTo;
                                    var361 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var75 = var361 < (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 + hero2.hei * 0.5 + hitArea2.heiPx * 0.5;
                        } else {
                            var75 = false;
                        }
                    }
                } else {
                    if (hitArea2.isCircle) {
                        if (hitArea2.relativeTo == null) {
                            var12 = hitArea2.x;
                        } else {
                            relativeTo14 = hitArea2.relativeTo;
                            var12 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                        }
                        if (hitArea2.relativeTo == null) {
                            var433 = hitArea2.y;
                        } else {
                            if (hitArea2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = hitArea2.relativeTo;
                                var433 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                            } else {
                                relativeTo16 = hitArea2.relativeTo;
                                var433 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + hitArea2.y;
                            }
                        }
                        var475 = (hero2.cx + hero2.xr) * 24.0;
                        var485 = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5;
                        var75 = (var12 - var475) * (var12 - var475) + (var433 - var485) * (var433 - var485) <= (hitArea2.widPx / 24.0 * 24.0 * 0.5 + hero2.radius) * (hitArea2.widPx / 24.0 * 24.0 * 0.5 + hero2.radius);
                    } else {
                        if (hitArea2.relativeTo == null) {
                            var512 = hitArea2.x;
                        } else {
                            relativeTo17 = hitArea2.relativeTo;
                            var512 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                        }
                        if ((hero2.cx + hero2.xr) * 24.0 >= var512 - hitArea2.widPx * 0.5 - hero2.radius * 0.75) {
                            if (hitArea2.relativeTo == null) {
                                var542 = hitArea2.x;
                            } else {
                                relativeTo18 = hitArea2.relativeTo;
                                var542 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            var570 = (hero2.cx + hero2.xr) * 24.0 < var542 + hitArea2.widPx * 0.5 + hero2.radius * 0.75;
                        } else {
                            var570 = false;
                        }
                        if (var570) {
                            if (hitArea2.relativeTo == null) {
                                var573 = hitArea2.y;
                            } else {
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = hitArea2.relativeTo;
                                    var573 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    relativeTo20 = hitArea2.relativeTo;
                                    var573 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var628 = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 >= var573 - hitArea2.heiPx * 0.5 - hero2.radius * 0.75;
                        } else {
                            var628 = false;
                        }
                        if (var628) {
                            if (hitArea2.relativeTo == null) {
                                var631 = hitArea2.y;
                            } else {
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = hitArea2.relativeTo;
                                    var631 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    relativeTo22 = hitArea2.relativeTo;
                                    var631 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var75 = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 < var631 + hitArea2.heiPx * 0.5 + hero2.radius * 0.75;
                        } else {
                            var75 = false;
                        }
                    }
                }
            } else {
                var75 = false;
            }
        } else {
            var75 = false;
        }
        if (var75 && this.triggered == false && this.end == false) {
            var hero3: en.Hero = pr.Game.ME.hero;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var709 = false;
            } else {
                if (hero3._level == null) {
                    var29 = null;
                } else {
                    var29 = hero3._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                var709 = cx2 < 0 || cx2 >= var29.wid || cy2 < 0 || cy2 >= var29.hei || var29.collisions[cx2 + cy2 * var29.wid] & 1 != 0;
            }
            if (var709) {
                var722 = hero3.sightCheckCase(this.cx - 1, this.cy, false, null) || hero3.sightCheckCase(this.cx + 1, this.cy, false, null);
            } else {
                var731 = Std.int((hero3.cx + hero3.xr) * 24.0 / 24.0);
                var744 = Std.int(((hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5) / 24.0);
                var753 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var766 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (null != null) {
                    var767 = var731;
                    var40 = var744;
                    var41 = var753;
                    var42 = var766;
                    if (hero3._level == null) {
                        var769 = null;
                    } else {
                        var769 = hero3._level.map;
                    }
                    if (var731 >= 0 && var731 < var769.wid && var744 >= 0 && var744 < var769.hei) {
                        if (var731 < 0 || var731 >= var769.wid || var744 < 0 || var744 >= var769.hei || var769.collisions[var731 + var744 * var769.wid] & 1 != 0 && var769.collisions[var731 + var744 * var769.wid] & 4 == 0) {
                            if (false) {
                                if (hero3._level == null) {
                                    var33 = null;
                                } else {
                                    var33 = hero3._level.map;
                                }
                                if (var731 >= 0 && var731 < var33.wid && var744 >= 0 && var744 < var33.hei) {
                                    if (var33.collisions[var731 + var744 * var33.wid] & 8 != 0) {
                                        if (var731 < 0 || var731 >= var33.wid || var744 + 1 < 0 || var744 + 1 >= var33.hei || var33.collisions[var731 + (var744 + 1) * var33.wid] & 1 != 0) {
                                            var48 = var731 >= 0 && var731 < var33.wid && var744 - 1 >= 0 && var744 - 1 < var33.hei && var33.collisions[var731 + (var744 - 1) * var33.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        } else {
                            var48 = true;
                        }
                    } else {
                        if (false) {
                            if (hero3._level == null) {
                                var33 = null;
                            } else {
                                var33 = hero3._level.map;
                            }
                            if (var731 >= 0 && var731 < var33.wid && var744 >= 0 && var744 < var33.hei) {
                                if (var33.collisions[var731 + var744 * var33.wid] & 8 != 0) {
                                    if (var731 < 0 || var731 >= var33.wid || var744 + 1 < 0 || var744 + 1 >= var33.hei || var33.collisions[var731 + (var744 + 1) * var33.wid] & 1 != 0) {
                                        var48 = var731 >= 0 && var731 < var33.wid && var744 - 1 >= 0 && var744 - 1 < var33.hei && var33.collisions[var731 + (var744 - 1) * var33.wid] & 512 != 0;
                                    } else {
                                        var48 = true;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        } else {
                            var48 = false;
                        }
                    }
                    if (!var48) {
                        if (hero3._level == null) {
                            var855 = null;
                        } else {
                            var855 = hero3._level.map;
                        }
                        var857 = cast(null, Int);
                        var860 = var731 + var744 * var855.wid;
                        if (var860 >= var855.fastSpots.length) {
                            var50 = false;
                        } else {
                            var51 = var855.fastSpots[var860];
                            if (var51 != null) {
                                if (var857 > 31) {
                                    var868 = var51.high;
                                } else {
                                    var868 = var51.low;
                                }
                                var50 = var868 & 1 << var857 != 0;
                            } else {
                                var50 = false;
                            }
                        }
                    } else {
                        var50 = true;
                    }
                    if (var50) {
                        if (hero3._level == null) {
                            var874 = null;
                        } else {
                            var874 = hero3._level.map;
                        }
                        if (var753 >= 0 && var753 < var874.wid && var766 >= 0 && var766 < var874.hei) {
                            if (var753 < 0 || var753 >= var874.wid || var766 < 0 || var766 >= var874.hei || var874.collisions[var753 + var766 * var874.wid] & 1 != 0 && var874.collisions[var753 + var766 * var874.wid] & 4 == 0) {
                                if (false) {
                                    if (hero3._level == null) {
                                        var46 = null;
                                    } else {
                                        var46 = hero3._level.map;
                                    }
                                    if (var753 >= 0 && var753 < var46.wid && var766 >= 0 && var766 < var46.hei) {
                                        if (var46.collisions[var753 + var766 * var46.wid] & 8 != 0) {
                                            if (var753 < 0 || var753 >= var46.wid || var766 + 1 < 0 || var766 + 1 >= var46.hei || var46.collisions[var753 + (var766 + 1) * var46.wid] & 1 != 0) {
                                                var52 = var753 >= 0 && var753 < var46.wid && var766 - 1 >= 0 && var766 - 1 < var46.hei && var46.collisions[var753 + (var766 - 1) * var46.wid] & 512 != 0;
                                            } else {
                                                var52 = true;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                } else {
                                    var52 = false;
                                }
                            } else {
                                var52 = true;
                            }
                        } else {
                            if (false) {
                                if (hero3._level == null) {
                                    var46 = null;
                                } else {
                                    var46 = hero3._level.map;
                                }
                                if (var753 >= 0 && var753 < var46.wid && var766 >= 0 && var766 < var46.hei) {
                                    if (var46.collisions[var753 + var766 * var46.wid] & 8 != 0) {
                                        if (var753 < 0 || var753 >= var46.wid || var766 + 1 < 0 || var766 + 1 >= var46.hei || var46.collisions[var753 + (var766 + 1) * var46.wid] & 1 != 0) {
                                            var52 = var753 >= 0 && var753 < var46.wid && var766 - 1 >= 0 && var766 - 1 < var46.hei && var46.collisions[var753 + (var766 - 1) * var46.wid] & 512 != 0;
                                        } else {
                                            var52 = true;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                } else {
                                    var52 = false;
                                }
                            } else {
                                var52 = false;
                            }
                        }
                        if (!var52) {
                            if (hero3._level == null) {
                                var965 = null;
                            } else {
                                var965 = hero3._level.map;
                            }
                            var967 = cast(null, Int);
                            var970 = var753 + var766 * var965.wid;
                            if (var970 >= var965.fastSpots.length) {
                                var53 = false;
                            } else {
                                var975 = var965.fastSpots[var970];
                                if (var975 != null) {
                                    if (var967 > 31) {
                                        var979 = var975.high;
                                    } else {
                                        var979 = var975.low;
                                    }
                                    var53 = var979 & 1 << var967 != 0;
                                } else {
                                    var53 = false;
                                }
                            }
                        } else {
                            var53 = true;
                        }
                        var984 = !var53;
                    } else {
                        var984 = true;
                    }
                    if (var984) {
                        var722 = false;
                    } else {
                        var987 = var766 - var744;
                        var988 = var753 - var731;
                        var990 = (var987 < 0 ? -var987 : var987);
                        var992 = (var988 < 0 ? -var988 : var988);
                        var993 = var990 > var992;
                        if (var990 > var992) {
                            var767 = var744;
                            var40 = var731;
                            var41 = var766;
                            var42 = var753;
                        }
                        if (var41 < var767) {
                            var994 = var767;
                            var767 = var41;
                            var41 = var994;
                            var995 = var40;
                            var40 = var42;
                            var42 = var995;
                        }
                        var996 = var41 - var767;
                        var997 = var42 - var40;
                        var999 = Math.floor((var42 - var40 < 0 ? -var997 : var997));
                        var1003 = Math.floor(var996 / 2.0);
                        var57 = var40;
                        var58 = (var40 < var42 ? 1 : -1);
                        var1004 = true;
                        if (var993) {
                            var60 = var41 + 1;
                            for (var1005 in var767...var60) {
                                if (hero3._level == null) {
                                    var1007 = null;
                                } else {
                                    var1007 = hero3._level.map;
                                }
                                if (var57 >= 0 && var57 < var1007.wid && var1005 >= 0 && var1005 < var1007.hei) {
                                    if (var57 >= 0 && var57 < var1007.wid && var1005 >= 0 && var1005 < var1007.hei) {
                                        wid2 = var1007.wid;
                                        var1026 = var1007.collisions[var57 + var1005 * var1007.wid] & 1 != 0;
                                    } else {
                                        var1026 = true;
                                    }
                                    if (var1026) {
                                        wid3 = var1007.wid;
                                        if (var1007.collisions[var57 + var1005 * var1007.wid] & 4 == 0) {
                                            if (false) {
                                                if (hero3._level == null) {
                                                    var1040 = null;
                                                } else {
                                                    var1040 = hero3._level.map;
                                                }
                                                if (var57 >= 0 && var57 < var1040.wid && var1005 >= 0 && var1005 < var1040.hei) {
                                                    if (var1040.collisions[var57 + var1005 * var1040.wid] & 8 != 0) {
                                                        if (var57 < 0 || var57 >= var1040.wid || var1005 + 1 < 0 || var1005 + 1 >= var1040.hei || var1040.collisions[var57 + (var1005 + 1) * var1040.wid] & 1 != 0) {
                                                            var66 = var57 >= 0 && var57 < var1040.wid && var1005 - 1 >= 0 && var1005 - 1 < var1040.hei && var1040.collisions[var57 + (var1005 - 1) * var1040.wid] & 512 != 0;
                                                        } else {
                                                            var66 = true;
                                                        }
                                                    } else {
                                                        var66 = false;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = false;
                                            }
                                        } else {
                                            var66 = true;
                                        }
                                    } else {
                                        var66 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (hero3._level == null) {
                                            var1040 = null;
                                        } else {
                                            var1040 = hero3._level.map;
                                        }
                                        if (var57 >= 0 && var57 < var1040.wid && var1005 >= 0 && var1005 < var1040.hei) {
                                            if (var1040.collisions[var57 + var1005 * var1040.wid] & 8 != 0) {
                                                if (var57 < 0 || var57 >= var1040.wid || var1005 + 1 < 0 || var1005 + 1 >= var1040.hei || var1040.collisions[var57 + (var1005 + 1) * var1040.wid] & 1 != 0) {
                                                    var66 = var57 >= 0 && var57 < var1040.wid && var1005 - 1 >= 0 && var1005 - 1 < var1040.hei && var1040.collisions[var57 + (var1005 - 1) * var1040.wid] & 512 != 0;
                                                } else {
                                                    var66 = true;
                                                }
                                            } else {
                                                var66 = false;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    } else {
                                        var66 = false;
                                    }
                                }
                                if (!var66) {
                                    if (hero3._level == null) {
                                        var1094 = null;
                                    } else {
                                        var1094 = hero3._level.map;
                                    }
                                    var1096 = cast(null, Int);
                                    wid4 = var1094.wid;
                                    var1099 = var57 + var1005 * var1094.wid;
                                    if (var1099 >= var1094.fastSpots.length) {
                                        var68 = false;
                                    } else {
                                        fastSpots2 = cast var1094.fastSpots;
                                        var1104 = var1094.fastSpots[var1099];
                                        if (var1104 != null) {
                                            if (var1096 > 31) {
                                                var1108 = var1104.high;
                                            } else {
                                                var1108 = var1104.low;
                                            }
                                            var68 = var1108 & 1 << var1096 != 0;
                                        } else {
                                            var68 = false;
                                        }
                                    }
                                } else {
                                    var68 = true;
                                }
                                if (!var68) {
                                    var1004 = false;
                                    break;
                                }
                                var1114 = var1003 - var999;
                                var1003 = var1114;
                                if (var1114 < 0) {
                                    var57 += var58;
                                    var1003 += var996;
                                }
                            }
                        } else {
                            var1120 = var41 + 1;
                            for (var1121 in var767...var1120) {
                                if (hero3._level == null) {
                                    var1123 = null;
                                } else {
                                    var1123 = hero3._level.map;
                                }
                                if (var1121 >= 0 && var1121 < var1123.wid && var57 >= 0 && var57 < var1123.hei) {
                                    if (var1121 >= 0 && var1121 < var1123.wid && var57 >= 0 && var57 < var1123.hei) {
                                        wid5 = var1123.wid;
                                        var1145 = var1123.collisions[var1121 + var57 * var1123.wid] & 1 != 0;
                                    } else {
                                        var1145 = true;
                                    }
                                    if (var1145) {
                                        wid6 = var1123.wid;
                                        if (var1123.collisions[var1121 + var57 * var1123.wid] & 4 == 0) {
                                            if (false) {
                                                if (hero3._level == null) {
                                                    var1159 = null;
                                                } else {
                                                    var1159 = hero3._level.map;
                                                }
                                                if (var1121 >= 0 && var1121 < var1159.wid && var57 >= 0 && var57 < var1159.hei) {
                                                    if (var1159.collisions[var1121 + var57 * var1159.wid] & 8 != 0) {
                                                        if (var1121 < 0 || var1121 >= var1159.wid || var57 + 1 < 0 || var57 + 1 >= var1159.hei || var1159.collisions[var1121 + (var57 + 1) * var1159.wid] & 1 != 0) {
                                                            var1214 = var1121 >= 0 && var1121 < var1159.wid && var57 - 1 >= 0 && var57 - 1 < var1159.hei && var1159.collisions[var1121 + (var57 - 1) * var1159.wid] & 512 != 0;
                                                        } else {
                                                            var1214 = true;
                                                        }
                                                    } else {
                                                        var1214 = false;
                                                    }
                                                } else {
                                                    var1214 = false;
                                                }
                                            } else {
                                                var1214 = false;
                                            }
                                        } else {
                                            var1214 = true;
                                        }
                                    } else {
                                        var1214 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (hero3._level == null) {
                                            var1159 = null;
                                        } else {
                                            var1159 = hero3._level.map;
                                        }
                                        if (var1121 >= 0 && var1121 < var1159.wid && var57 >= 0 && var57 < var1159.hei) {
                                            if (var1159.collisions[var1121 + var57 * var1159.wid] & 8 != 0) {
                                                if (var1121 < 0 || var1121 >= var1159.wid || var57 + 1 < 0 || var57 + 1 >= var1159.hei || var1159.collisions[var1121 + (var57 + 1) * var1159.wid] & 1 != 0) {
                                                    var1214 = var1121 >= 0 && var1121 < var1159.wid && var57 - 1 >= 0 && var57 - 1 < var1159.hei && var1159.collisions[var1121 + (var57 - 1) * var1159.wid] & 512 != 0;
                                                } else {
                                                    var1214 = true;
                                                }
                                            } else {
                                                var1214 = false;
                                            }
                                        } else {
                                            var1214 = false;
                                        }
                                    } else {
                                        var1214 = false;
                                    }
                                }
                                if (!var1214) {
                                    if (hero3._level == null) {
                                        var1216 = null;
                                    } else {
                                        var1216 = hero3._level.map;
                                    }
                                    var1218 = cast(null, Int);
                                    wid7 = var1216.wid;
                                    var1221 = var1121 + var57 * var1216.wid;
                                    if (var1221 >= var1216.fastSpots.length) {
                                        var1224 = false;
                                    } else {
                                        fastSpots3 = cast var1216.fastSpots;
                                        var1227 = var1216.fastSpots[var1221];
                                        if (var1227 != null) {
                                            if (var1218 > 31) {
                                                var1231 = var1227.high;
                                            } else {
                                                var1231 = var1227.low;
                                            }
                                            var1224 = var1231 & 1 << var1218 != 0;
                                        } else {
                                            var1224 = false;
                                        }
                                    }
                                } else {
                                    var1224 = true;
                                }
                                if (!var1224) {
                                    var1004 = false;
                                    break;
                                }
                                var1237 = var1003 - var999;
                                var1003 = var1237;
                                if (var1237 < 0) {
                                    var57 += var58;
                                    var1003 += var996;
                                }
                            }
                        }
                        var722 = var1004;
                    }
                } else {
                    var1241 = var731;
                    var1242 = var744;
                    var1243 = var753;
                    var1244 = var766;
                    if (false) {
                        var69 = hero3.isPositionEmptyWithoutOneWay;
                    } else {
                        var69 = hero3.isPositionEmpty;
                    }
                    if (var69(var731, var744) && var69(var753, var766)) {
                        var1248 = var766 - var744;
                        var1249 = var753 - var731;
                        var1251 = (var1248 < 0 ? -var1248 : var1248);
                        var1253 = (var1249 < 0 ? -var1249 : var1249);
                        var1254 = var1251 > var1253;
                        if (var1251 > var1253) {
                            var1241 = var744;
                            var1242 = var731;
                            var1243 = var766;
                            var1244 = var753;
                        }
                        if (var1243 < var1241) {
                            var1255 = var1241;
                            var1241 = var1243;
                            var1243 = var1255;
                            var1256 = var1242;
                            var1242 = var1244;
                            var1244 = var1256;
                        }
                        var1257 = var1243 - var1241;
                        var1258 = var1244 - var1242;
                        var1262 = Math.floor((var1244 - var1242 < 0 ? -var1258 : var1258));
                        var1266 = Math.floor(var1257 / 2.0);
                        var1267 = var1242;
                        var1268 = (var1242 < var1244 ? 1 : -1);
                        var1269 = true;
                        if (var1254) {
                            var1272 = var1243 + 1;
                            for (var1273 in var1241...var1272) {
                                if (!var69(var1267, var1273)) {
                                    var1269 = false;
                                    break;
                                }
                                var1276 = var1266 - var1262;
                                var1266 = var1276;
                                if (var1276 < 0) {
                                    var1267 += var1268;
                                    var1266 += var1257;
                                }
                            }
                        } else {
                            var1282 = var1243 + 1;
                            for (var1283 in var1241...var1282) {
                                if (!var69(var1283, var1267)) {
                                    var1269 = false;
                                    break;
                                }
                                var1286 = var1266 - var1262;
                                var1266 = var1286;
                                if (var1286 < 0) {
                                    var1267 += var1268;
                                    var1266 += var1257;
                                }
                            }
                        }
                        var722 = var1269;
                    } else {
                        var722 = false;
                    }
                }
            }
        } else {
            var722 = false;
        }
        if (var722 && pr.Game.ME.hero.collisionMode != CollisionMode.Ladder) {
            if (this.directionPlacement == 1) {
                this.trigger(Math.ceil(this.get_chainLeftStartPointX() / 24.0 - 1.0), pr.Game.ME.hero.cy);
            } else {
                this.trigger(Math.ceil(this.get_chainRightStartPointX() / 24.0 - 1.0), pr.Game.ME.hero.cy);
            }
            this.trigger_execute(true, this.triggerPlate.cx, pr.Game.ME.hero.cy);
        }
    }

    public override function postUpdate(): Void {
        var minus: Int;
        var ballDy2: Float;
        var lastSegmentLenght: Int;
        var ballDy4: Float;
        var cd2: tool.Cooldown;
        var var135: Float;
        var var20: Bool;
        var var143: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var159: Bool;
        var ball2: en.SuspendedWeight;
        var gearRightX: Float;
        var gearRight2: HSprite;
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var36: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var var249: Float;
        var gearLeftX: Float;
        var gearLeft2: HSprite;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var272: h2d.col.IPoint;
        var rawTileWidth2: Float;
        var rawTileHeight2: Float;
        var var345: Float;
        var var352: Float;
        var ball3: en.SuspendedWeight;
        var gearRightX2: Float;
        var gearRight3: HSprite;
        var frameData4: FrameData;
        var realX4: Float;
        var realY4: Float;
        var realWid4: Float;
        var realHei4: Float;
        var var384: h2d.col.IPoint;
        var rawTileWidth3: Float;
        var rawTileHeight3: Float;
        var var458: Float;
        var gearLeftX2: Float;
        var gearLeft3: HSprite;
        var frameData5: FrameData;
        var realX5: Float;
        var realY5: Float;
        var realWid5: Float;
        var realHei5: Float;
        var var481: h2d.col.IPoint;
        var rawTileWidth4: Float;
        var rawTileHeight4: Float;
        var var555: Float;
        var var562: Float;
        super.postUpdate();
        if (this.chainRight != null) {
            this.chainRight.update();
            if (this.directionPlacement == -1) {
                minus = 2;
            } else {
                minus = 0;
            }
            var ballDy: Float = this.ball.dy;
            if (0.0 < (ballDy < 0.0 ? -ballDy : ballDy) || !this.initChainRightSegments) {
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
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.x = (this.cx + this.xr) * 24.0;
        spr2.posChanged = true;
        spr2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this.hit) {
            this.updateGlobalAlpha();
        }
        if (this.end) {
            this.ball.detached = true;
            if (this.cd.fastCheck.exists(-1595932672) && this.aAcceleration > 0.1) {
                cd2 = this.cd;
                var135 = 0.03 * this.cd.baseFps;
                if (cd2.fastCheck.exists(423624704)) {
                    var20 = true;
                } else {
                    var143 = Math.ffloor(var135 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(423624704);
                    if (get2 == null || var143 >= get2.frames || !false) {
                        if (var143 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var143;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(423624704, var143);
                                cd2.fastCheck.set(423624704, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var20 = false;
                }
                var159 = !var20;
            } else {
                var159 = false;
            }
            if (var159) {
                this._level.fx.pulley(pr.Game.ME.hero, this);
            }
        } else {
            if (this.directionPlacement == 1) {
                ball2 = this.ball;
                if (this.directionPlacement == 1) {
                    gearRightX = this.gearRight.x;
                    gearRight2 = this.gearRight;
                    if (!gearRight2.destroyed && gearRight2.lib != null && gearRight2.groupName != null && gearRight2.frameData != null) {
                        frameData2 = gearRight2.frameData;
                        gearRight2.rawTile.setPosition(frameData2.x, frameData2.y);
                        gearRight2.rawTile.setSize(frameData2.wid, frameData2.hei);
                        realX2 = frameData2.realX;
                        realY2 = frameData2.realY;
                        realWid2 = frameData2.realWid;
                        realHei2 = frameData2.realHei;
                        var36 = new h2d.col.IPoint();
                        if (!gearRight2.pivot.isUndefined && !gearRight2.pivot.usingFactor) {
                            var36.x = -Std.int(gearRight2.pivot.coordX + realX2);
                            var36.y = -Std.int(gearRight2.pivot.coordY + realY2);
                        } else {
                            if (!gearRight2.pivot.isUndefined && gearRight2.pivot.usingFactor) {
                                var36.x = -Std.int(realWid2 * gearRight2.pivot.centerFactorX + realX2);
                                var36.y = -Std.int(realHei2 * gearRight2.pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        rawTileWidth = gearRight2.rawTile.width;
                        rawTileHeight = gearRight2.rawTile.height;
                        var36 = new h2d.col.IPoint();
                        if (!gearRight2.pivot.isUndefined && !gearRight2.pivot.usingFactor) {
                            var36.x = -Std.int(gearRight2.pivot.coordX);
                            var36.y = -Std.int(gearRight2.pivot.coordY);
                        } else {
                            if (!gearRight2.pivot.isUndefined && gearRight2.pivot.usingFactor) {
                                var36.x = -Std.int(rawTileWidth * gearRight2.pivot.centerFactorX);
                                var36.y = -Std.int(rawTileHeight * gearRight2.pivot.centerFactorY);
                            }
                        }
                    }
                    gearRight2.rawTile.dx = var36.x;
                    gearRight2.rawTile.dy = var36.y;
                    var249 = gearRightX + gearRight2.rawTile.width / 2.0 - 4.0;
                } else {
                    gearLeftX = this.gearLeft.x;
                    gearLeft2 = this.gearLeft;
                    if (!gearLeft2.destroyed && gearLeft2.lib != null && gearLeft2.groupName != null && gearLeft2.frameData != null) {
                        frameData3 = gearLeft2.frameData;
                        gearLeft2.rawTile.setPosition(frameData3.x, frameData3.y);
                        gearLeft2.rawTile.setSize(frameData3.wid, frameData3.hei);
                        realX3 = frameData3.realX;
                        realY3 = frameData3.realY;
                        realWid3 = frameData3.realWid;
                        realHei3 = frameData3.realHei;
                        var272 = new h2d.col.IPoint();
                        if (!gearLeft2.pivot.isUndefined && !gearLeft2.pivot.usingFactor) {
                            var272.x = -Std.int(gearLeft2.pivot.coordX + realX3);
                            var272.y = -Std.int(gearLeft2.pivot.coordY + realY3);
                        } else {
                            if (!gearLeft2.pivot.isUndefined && gearLeft2.pivot.usingFactor) {
                                var272.x = -Std.int(realWid3 * gearLeft2.pivot.centerFactorX + realX3);
                                var272.y = -Std.int(realHei3 * gearLeft2.pivot.centerFactorY + realY3);
                            }
                        }
                    } else {
                        rawTileWidth2 = gearLeft2.rawTile.width;
                        rawTileHeight2 = gearLeft2.rawTile.height;
                        var272 = new h2d.col.IPoint();
                        if (!gearLeft2.pivot.isUndefined && !gearLeft2.pivot.usingFactor) {
                            var272.x = -Std.int(gearLeft2.pivot.coordX);
                            var272.y = -Std.int(gearLeft2.pivot.coordY);
                        } else {
                            if (!gearLeft2.pivot.isUndefined && gearLeft2.pivot.usingFactor) {
                                var272.x = -Std.int(rawTileWidth2 * gearLeft2.pivot.centerFactorX);
                                var272.y = -Std.int(rawTileHeight2 * gearLeft2.pivot.centerFactorY);
                            }
                        }
                    }
                    gearLeft2.rawTile.dx = var272.x;
                    gearLeft2.rawTile.dy = var272.y;
                    var249 = gearLeftX - gearLeft2.rawTile.width / 2.0 + 4.0;
                }
                var345 = var249;
                if (this.directionPlacement == 1) {
                    var352 = this.get_chainRightStartPointY() + this.startWeightChainLenght * 24.0;
                } else {
                    var352 = this.get_chainLeftStartPointY() + this.startWeightChainLenght * 24.0;
                }
                ball2.setPosPixel(var345, var352 + this.ball.hei);
            } else {
                ball3 = this.ball;
                if (this.directionPlacement == 1) {
                    gearRightX2 = this.gearRight.x;
                    gearRight3 = this.gearRight;
                    if (!gearRight3.destroyed && gearRight3.lib != null && gearRight3.groupName != null && gearRight3.frameData != null) {
                        frameData4 = gearRight3.frameData;
                        gearRight3.rawTile.setPosition(frameData4.x, frameData4.y);
                        gearRight3.rawTile.setSize(frameData4.wid, frameData4.hei);
                        realX4 = frameData4.realX;
                        realY4 = frameData4.realY;
                        realWid4 = frameData4.realWid;
                        realHei4 = frameData4.realHei;
                        var384 = new h2d.col.IPoint();
                        if (!gearRight3.pivot.isUndefined && !gearRight3.pivot.usingFactor) {
                            var384.x = -Std.int(gearRight3.pivot.coordX + realX4);
                            var384.y = -Std.int(gearRight3.pivot.coordY + realY4);
                        } else {
                            if (!gearRight3.pivot.isUndefined && gearRight3.pivot.usingFactor) {
                                var384.x = -Std.int(realWid4 * gearRight3.pivot.centerFactorX + realX4);
                                var384.y = -Std.int(realHei4 * gearRight3.pivot.centerFactorY + realY4);
                            }
                        }
                    } else {
                        rawTileWidth3 = gearRight3.rawTile.width;
                        rawTileHeight3 = gearRight3.rawTile.height;
                        var384 = new h2d.col.IPoint();
                        if (!gearRight3.pivot.isUndefined && !gearRight3.pivot.usingFactor) {
                            var384.x = -Std.int(gearRight3.pivot.coordX);
                            var384.y = -Std.int(gearRight3.pivot.coordY);
                        } else {
                            if (!gearRight3.pivot.isUndefined && gearRight3.pivot.usingFactor) {
                                var384.x = -Std.int(rawTileWidth3 * gearRight3.pivot.centerFactorX);
                                var384.y = -Std.int(rawTileHeight3 * gearRight3.pivot.centerFactorY);
                            }
                        }
                    }
                    gearRight3.rawTile.dx = var384.x;
                    gearRight3.rawTile.dy = var384.y;
                    var458 = gearRightX2 + gearRight3.rawTile.width / 2.0 - 4.0;
                } else {
                    gearLeftX2 = this.gearLeft.x;
                    gearLeft3 = this.gearLeft;
                    if (!gearLeft3.destroyed && gearLeft3.lib != null && gearLeft3.groupName != null && gearLeft3.frameData != null) {
                        frameData5 = gearLeft3.frameData;
                        gearLeft3.rawTile.setPosition(frameData5.x, frameData5.y);
                        gearLeft3.rawTile.setSize(frameData5.wid, frameData5.hei);
                        realX5 = frameData5.realX;
                        realY5 = frameData5.realY;
                        realWid5 = frameData5.realWid;
                        realHei5 = frameData5.realHei;
                        var481 = new h2d.col.IPoint();
                        if (!gearLeft3.pivot.isUndefined && !gearLeft3.pivot.usingFactor) {
                            var481.x = -Std.int(gearLeft3.pivot.coordX + realX5);
                            var481.y = -Std.int(gearLeft3.pivot.coordY + realY5);
                        } else {
                            if (!gearLeft3.pivot.isUndefined && gearLeft3.pivot.usingFactor) {
                                var481.x = -Std.int(realWid5 * gearLeft3.pivot.centerFactorX + realX5);
                                var481.y = -Std.int(realHei5 * gearLeft3.pivot.centerFactorY + realY5);
                            }
                        }
                    } else {
                        rawTileWidth4 = gearLeft3.rawTile.width;
                        rawTileHeight4 = gearLeft3.rawTile.height;
                        var481 = new h2d.col.IPoint();
                        if (!gearLeft3.pivot.isUndefined && !gearLeft3.pivot.usingFactor) {
                            var481.x = -Std.int(gearLeft3.pivot.coordX);
                            var481.y = -Std.int(gearLeft3.pivot.coordY);
                        } else {
                            if (!gearLeft3.pivot.isUndefined && gearLeft3.pivot.usingFactor) {
                                var481.x = -Std.int(rawTileWidth4 * gearLeft3.pivot.centerFactorX);
                                var481.y = -Std.int(rawTileHeight4 * gearLeft3.pivot.centerFactorY);
                            }
                        }
                    }
                    gearLeft3.rawTile.dx = var481.x;
                    gearLeft3.rawTile.dy = var481.y;
                    var458 = gearLeftX2 - gearLeft3.rawTile.width / 2.0 + 4.0;
                }
                var555 = var458;
                if (this.directionPlacement == 1) {
                    var562 = this.get_chainRightStartPointY() + this.startWeightChainLenght * 24.0;
                } else {
                    var562 = this.get_chainLeftStartPointY() + this.startWeightChainLenght * 24.0;
                }
                ball3.setPosPixel(var555, var562 + this.ball.hei);
            }
        }
        var gearLeft4: HSprite = this.gearLeft;
        gearLeft4.posChanged = true;
        gearLeft4.x = (this.cx + this.xr) * 24.0 - 24.0;
        var gearLeft5: HSprite = this.gearLeft;
        gearLeft5.posChanged = true;
        gearLeft5.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.offsetGearLeftY;
        var gearRight4: HSprite = this.gearRight;
        gearRight4.posChanged = true;
        gearRight4.x = (this.cx + this.xr) * 24.0 + 24.0;
        var gearRight5: HSprite = this.gearRight;
        gearRight5.posChanged = true;
        gearRight5.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.offsetGearRightY;
        if (this.wood != null) {
            var wood2: HSprite = this.wood;
            wood2.posChanged = true;
            wood2.x = (this.cx + this.xr) * 24.0;
            var wood3: HSprite = this.wood;
            wood3.posChanged = true;
            wood3.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 8.0;
        }
    }

    public override function _isOnScreen(): Bool {
        var viewport2: Viewport = this._level.viewport;
        var cullingBounds2: h2d.col.Bounds = this.cullingBounds;
        if (cullingBounds2 == null) {
            return false;
        }
        var xMin2: Float = cullingBounds2.xMin;
        var yMin2: Float = cullingBounds2.yMin;
        if (!(viewport2.x + (viewport2.wid >> 1) + (cast 100) < xMin2) && !(xMin2 + (cullingBounds2.xMax - cullingBounds2.xMin) < viewport2.x - (viewport2.wid >> 1) - (cast 100))) {
            if (!(viewport2.y + (viewport2.hei >> 1) + (cast 100) < yMin2) && !(yMin2 + (cullingBounds2.yMax - cullingBounds2.yMin) < viewport2.y - (viewport2.hei >> 1) - (cast 100))) {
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
        var hero2: en.Hero;
        var viewport2: Viewport;
        var cd2: Cooldown;
        var var74: Float;
        var var16: CdInst;
        var var91: CdInst;
        var cd3: tool.Cooldown;
        var var110: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var heroCd: tool.Cooldown;
        var var147: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var heroCd2: tool.Cooldown;
        var var182: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var heroCd3: tool.Cooldown;
        var var217: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var hero3: en.Hero;
        var hero4: en.Hero;
        var heroDy: Float;
        var heroCd4: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var heroCd5: tool.Cooldown;
        var get7: tool.Cooldown.CdInst;
        var gearLeft3: HSprite;
        var gearRight3: HSprite;
        var ball2: en.SuspendedWeight;
        var ball3: en.SuspendedWeight;
        if (this.endHeroPull == false) {
            this.aAcceleration += this.gravity / 24.0;
            var gearLeft2: HSprite = this.gearLeft;
            gearLeft2.posChanged = true;
            gearLeft2.rotation += this.aAcceleration;
            var gearRight2: HSprite = this.gearRight;
            gearRight2.posChanged = true;
            gearRight2.rotation += this.aAcceleration;
            if (!this.endHeroPull && this.triggeredFromHero) {
                hero2 = pr.Game.ME.hero;
                hero2.dy -= this.aAcceleration / 5.0;
                viewport2 = this._level.viewport;
                cd2 = viewport2.cd;
                var74 = Math.ffloor(1.5 * viewport2.cd.baseFps * 1000.0) / 1000.0;
                var16 = cd2._getCdObject(226492416);
                if (var16 == null || var74 >= var16.frames || !false) {
                    if (var74 <= 0.0) {
                        if (var16 != null) {
                            cd2.cdList.remove(var16);
                            var16.frames = 0.0;
                            var16.cb = null;
                            cd2.fastCheck.remove(var16.k);
                        }
                    } else {
                        cd2.fastCheck.set(226492416, true);
                        if (var16 != null) {
                            var16.frames = var74;
                        } else {
                            cd2.cdList.push(new CdInst(226492416, var74));
                        }
                    }
                    if (null != null) {
                        if (var74 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var91 = cd2._getCdObject(226492416);
                            if (var91 == null) {
                                throw 'cannot bind onComplete(${226492416}): cooldown ${226492416} isn\'t running';
                            }
                            var91.cb = null;
                        }
                    }
                }
                cd3 = this.cd;
                var110 = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd3.fastCheck.get(-1595932672);
                if (get2 == null || var110 >= get2.frames || !false) {
                    if (var110 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd3.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd3.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var110;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1595932672, var110);
                            cd3.fastCheck.set(-1595932672, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }
                if (pr.Game.ME.hero.cd != null) {
                    heroCd = pr.Game.ME.hero.cd;
                    var147 = Math.ffloor(0.2 * pr.Game.ME.hero.cd.baseFps * 1000.0) / 1000.0;
                    get3 = heroCd.fastCheck.get(-1845493760);
                    if (get3 == null || var147 >= get3.frames || !false) {
                        if (var147 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                heroCd.cdList.remove(get3);
                                get3.frames = 0.0;
                                heroCd.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var147;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(-1845493760, var147);
                                heroCd.fastCheck.set(-1845493760, cdInst2);
                                heroCd.cdList.push(cdInst2);
                            }
                        }
                    }
                    heroCd2 = pr.Game.ME.hero.cd;
                    var182 = Math.ffloor(0.2 * pr.Game.ME.hero.cd.baseFps * 1000.0) / 1000.0;
                    get4 = heroCd2.fastCheck.get(1231028224);
                    if (get4 == null || var182 >= get4.frames || !false) {
                        if (var182 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                heroCd2.cdList.remove(get4);
                                get4.frames = 0.0;
                                heroCd2.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var182;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(1231028224, var182);
                                heroCd2.fastCheck.set(1231028224, cdInst3);
                                heroCd2.cdList.push(cdInst3);
                            }
                        }
                    }
                    heroCd3 = pr.Game.ME.hero.cd;
                    var217 = Math.ffloor(0.2 * pr.Game.ME.hero.cd.baseFps * 1000.0) / 1000.0;
                    get5 = heroCd3.fastCheck.get(538968064);
                    if (get5 == null || var217 >= get5.frames || !false) {
                        if (var217 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                heroCd3.cdList.remove(get5);
                                get5.frames = 0.0;
                                heroCd3.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var217;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(538968064, var217);
                                heroCd3.fastCheck.set(538968064, cdInst4);
                                heroCd3.cdList.push(cdInst4);
                            }
                        }
                    }
                    pr.Game.ME.hero.setAffectS(5, 0.3, 0.0, null);
                }
                hero3 = pr.Game.ME.hero;
                pr.Game.ME.hero.setPosPixel(this.heroXOnRope, (hero3.cy + hero3.yr) * 24.0);
            }
            if (pr.Game.ME.hero.cy < this.cy && !this.endHeroPull && this.triggeredFromHero) {
                pr.Game.ME.hero.removeAllAffects(4);
                pr.Game.ME.hero.removeAllAffects(80);
                hero4 = pr.Game.ME.hero;
                heroDy = pr.Game.ME.hero.dy;
                hero4.dy = -1.3 + heroDy / 6.0;
                pr.Game.ME.hero.collisionMode = CollisionMode.Normal;
                this.spr.get_anim().stopWithStateAnims();
                this.endHeroPull = true;
                if (pr.Game.ME.hero.cd != null) {
                    heroCd4 = pr.Game.ME.hero.cd;
                    get6 = heroCd4.fastCheck.get(538968064);
                    if (get6 != null) {
                        heroCd4.cdList.remove(get6);
                        get6.frames = 0.0;
                        heroCd4.fastCheck.remove(get6.k);
                    }
                    heroCd5 = pr.Game.ME.hero.cd;
                    get7 = heroCd5.fastCheck.get(1231028224);
                    if (get7 != null) {
                        heroCd5.cdList.remove(get7);
                        get7.frames = 0.0;
                        heroCd5.fastCheck.remove(get7.k);
                    }
                }
            }
        } else {
            this.aAcceleration *= 0.975;
            if (this.aAcceleration > 0.01) {
                gearLeft3 = this.gearLeft;
                gearLeft3.posChanged = true;
                gearLeft3.rotation += this.aAcceleration;
                gearRight3 = this.gearRight;
                gearRight3.posChanged = true;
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
                ball2 = this.ball;
                this.heightChainRight = Math.min(this.maxLengthChain, (ball2.cy + ball2.yr) * 24.0 - ball2.hei * 0.5 - this.gearRight.y);
            } else {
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

    public override function getCLID(): Int {
        return en.ltrap.Pulley.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var ang2: Float = this.ang;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), ang2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, ang2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var bRadius2: Float = this.bRadius;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), bRadius2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, bRadius2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var heightChainLeft2: Float = this.heightChainLeft;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), heightChainLeft2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, heightChainLeft2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var heightChainRight2: Float = this.heightChainRight;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), heightChainRight2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, heightChainRight2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var maxLengthChain2: Float = this.maxLengthChain;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), maxLengthChain2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, maxLengthChain2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        __ctx.addKnownRef(this.triggerPlate);
        var var142: Int = (this.initialized ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out7.b);
        var pos2: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos2 + 1;
        b2[pos2] = var142;
        var heroXOnRope2: Float = this.heroXOnRope;
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
            (@:privateAccess out8.__expand(0));
        }
        if ((@:privateAccess out8.pos) & 3 == 0) {
            (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), heroXOnRope2);
        } else {
            var bytesAlignBuffer6: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer6.setF32(0, heroXOnRope2);
            ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out8.pos += 4;
        var var179: Int = (this.isTemplateFlipped ? 1 : 0);
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
            (@:privateAccess out9.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out9.b);
        var pos3: Int = (@:privateAccess out9.pos);
        @:privateAccess out9.pos = pos3 + 1;
        b3[pos3] = var179;
        var var189: Int = (this.endHeroPull ? 1 : 0);
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
            (@:privateAccess out10.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out10.b);
        var pos4: Int = (@:privateAccess out10.pos);
        @:privateAccess out10.pos = pos4 + 1;
        b4[pos4] = var189;
        var var199: Int = (this.triggeredFromHero ? 1 : 0);
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
            (@:privateAccess out11.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out11.b);
        var pos5: Int = (@:privateAccess out11.pos);
        @:privateAccess out11.pos = pos5 + 1;
        b5[pos5] = var199;
        var directionPlacement2: Int = this.directionPlacement;
        if (directionPlacement2 >= 0 && directionPlacement2 < 128) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out12.b);
            var pos6: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos6 + 1;
            b6[pos6] = directionPlacement2;
        } else {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out13.b);
            var pos7: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos7 + 1;
            b7[pos7] = 128;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), directionPlacement2);
            @:privateAccess out14.pos += 4;
        }
        var var239: Int = (this.triggered ? 1 : 0);
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
            (@:privateAccess out15.__expand(0));
        }
        var b8: hl.Bytes = (@:privateAccess out15.b);
        var pos8: Int = (@:privateAccess out15.pos);
        @:privateAccess out15.pos = pos8 + 1;
        b8[pos8] = var239;
        var var249: Int = (this.end ? 1 : 0);
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
            (@:privateAccess out16.__expand(0));
        }
        var b9: hl.Bytes = (@:privateAccess out16.b);
        var pos9: Int = (@:privateAccess out16.pos);
        @:privateAccess out16.pos = pos9 + 1;
        b9[pos9] = var249;
        var ballId2: Int = this.ballId;
        if (ballId2 >= 0 && ballId2 < 128) {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out17.b);
            var pos10: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos10 + 1;
            b10[pos10] = ballId2;
        } else {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out18.b);
            var pos11: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos11 + 1;
            b11[pos11] = 128;
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                (@:privateAccess out19.__expand(0));
            }
            (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), ballId2);
            @:privateAccess out19.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("ang");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bRadius");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("heightChainLeft");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("heightChainRight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("maxLengthChain");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("triggerPlate");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.PulleyAttachPoint"));
        schema.fieldsNames.push("initialized");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("heroXOnRope");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("isTemplateFlipped");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("endHeroPull");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("triggeredFromHero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("directionPlacement");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("triggered");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("end");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("ballId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.Pulley.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.initialized = false;
        this.endHeroPull = false;
        this.triggeredFromHero = false;
        this.startWeightChainLenght = 1.5;
        this.triggered = false;
        this.hit = false;
        this.end = false;
        this.aAcceleration = 0.5;
        this.initChainLeftSegments = false;
        this.initChainRightSegments = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ang = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bRadius = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.heightChainLeft = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.heightChainRight = float4;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.maxLengthChain = float5;
        this.triggerPlate = (cast __ctx.getRef(en.inter.PulleyAttachPoint, en.inter.PulleyAttachPoint.__clid) : en.inter.PulleyAttachPoint);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.initialized = input2.get(inPos2) != 0;
        var float6: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.heroXOnRope = float6;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.isTemplateFlipped = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.endHeroPull = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.triggeredFromHero = input5.get(inPos5) != 0;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var76: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var78: Int = input6.get(inPos6);
        if (var78 == 128) {
            var78 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.directionPlacement = var78;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        __ctx.inPos = inPos7 + 1;
        this.triggered = input7.get(inPos7) != 0;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        __ctx.inPos = inPos8 + 1;
        this.end = input8.get(inPos8) != 0;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var101: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var103: Int = input9.get(inPos9);
        if (var103 == 128) {
            var103 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.ballId = var103;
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

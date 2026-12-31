// This file has been completely decompiled.
package en.inter;

import level.ColType;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import en.inter.BridgeLever;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class PurpleBridge extends en.Interactive {
    public static var __eclids: Array<Int> = [4310, 47977, 38538];

    @:s public var gapLength: Int;
    @:s public var isBridgeUp: Bool;
    public var bridgeSpr: HSprite;
    public var mechaSpr: Array<HSprite>;
    public var chain: tool.Chain;
    public var chainEndPoint: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        super.setPosCase(x, y, cast 0, null);
        this.collisionMode = CollisionMode.None;
        this.hasGravity = false;
        this.onScreenPadding = 480;
        this.triggerability = Triggerability.Always;
        var user: User = (this._level == null ? null : this._level.game.user);
        var story: tool.StoryManager = user.story;
        var counter: Null<Int> = (story.counters.exists("activatedGardenBridge") ? story.counters.get("activatedGardenBridge") : 0);
        this.isBridgeUp = counter != 1;
        this.detectGap();
        this.setBridgeCollisions();
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var leverMarker: Marker = roomAt.getMarker("CustomSpot", "bridgeLever", false);
        (new BridgeLever(this._level, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + leverMarker.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + leverMarker.cy)).init();
    }

    public override function init(): Void {
        super.init();
        var chainEndPointMarker: Marker = (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).getMarker("CustomSpot", "chainEndPoint", false);
        this.chainEndPoint = new tool.CPoint((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + chainEndPointMarker.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + chainEndPointMarker.cy);
        this.chain = new tool.Chain(null, "chainSegment", (null : Null<h3d.mat.Texture>));
        this.chain.canCollide = false;
        this.chain.gravity = 0.065 * 0.4;
        this.chain.mode = tool.ChainMode.InverseKinematic;
        this.chain.init(this._level, 1, null, null);
        this.chain.getStartX = () -> (this.chainEndPoint.cx + 0.5) * 24.0;
        this.chain.getStartY = () -> (this.chainEndPoint.cy + 0.5) * 24.0;
        this.chain.getEndX = () -> this.bridgeSpr.x - Math.cos(this.bridgeSpr.rotation) * this.gapLength * 24.0;
        this.chain.getEndY = () -> this.bridgeSpr.y - Math.sin(this.bridgeSpr.rotation) * this.gapLength * 24.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.bridgeSpr = new HSprite(this._level.slib, "pontLevisTile");
        var bridgeSprPivot: SpritePivot = this.bridgeSpr.pivot;
        bridgeSprPivot.centerFactorX = 1.0;
        bridgeSprPivot.centerFactorY = 0.5;
        bridgeSprPivot.usingFactor = true;
        bridgeSprPivot.isUndefined = false;
        this._level.scroller.addChildAt(this.bridgeSpr, Const.DP_FOREGROUND_BG);
        var bridgeSpr2: HSprite = this.bridgeSpr;
        var iPoint: h2d.col.IPoint;
        if (!bridgeSpr2.destroyed && bridgeSpr2.lib != null && bridgeSpr2.groupName != null && bridgeSpr2.frameData != null) {
            var frameData2: FrameData = bridgeSpr2.frameData;
            bridgeSpr2.rawTile.setPosition(frameData2.x, frameData2.y);
            bridgeSpr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            if (bridgeSpr2.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(bridgeSpr2.pivot.coordX + realX2);
                iPoint.y = -Std.int(bridgeSpr2.pivot.coordY + realY2);
            } else {
                if (bridgeSpr2.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid2 * bridgeSpr2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * bridgeSpr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bridgeSpr2.rawTile.width;
            var rawTileHeight: Float = bridgeSpr2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (bridgeSpr2.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(bridgeSpr2.pivot.coordX);
                iPoint.y = -Std.int(bridgeSpr2.pivot.coordY);
            } else {
                if (bridgeSpr2.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth * bridgeSpr2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * bridgeSpr2.pivot.centerFactorY);
                }
            }
        }
        bridgeSpr2.rawTile.dx = iPoint.x;
        bridgeSpr2.rawTile.dy = iPoint.y;
        var offsetX: Int = bridgeSpr2.rawTile.width;
        var endBridge: HSprite = new HSprite(this._level.slib, "pontLevisEnd", this.bridgeSpr);
        var endBridgePivot: SpritePivot = endBridge.pivot;
        endBridgePivot.centerFactorX = 1.0;
        endBridgePivot.centerFactorY = 0.5;
        endBridgePivot.usingFactor = true;
        endBridgePivot.isUndefined = false;
        var value: Float = (this.gapLength + 0.5) * 24.0;
        var iPoint2: h2d.col.IPoint;
        if (!endBridge.destroyed && endBridge.lib != null && endBridge.groupName != null && endBridge.frameData != null) {
            var endBridgeFrameData: FrameData = endBridge.frameData;
            endBridge.rawTile.setPosition(endBridgeFrameData.x, endBridgeFrameData.y);
            endBridge.rawTile.setSize(endBridgeFrameData.wid, endBridgeFrameData.hei);
            var realX3: Float = endBridgeFrameData.realX;
            var realY3: Float = endBridgeFrameData.realY;
            var realWid3: Float = endBridgeFrameData.realWid;
            var realHei3: Float = endBridgeFrameData.realHei;
            iPoint2 = new h2d.col.IPoint();
            if (endBridge.pivot.isUsingCoord()) {
                iPoint2.x = -Std.int(endBridge.pivot.coordX + realX3);
                iPoint2.y = -Std.int(endBridge.pivot.coordY + realY3);
            } else {
                if (endBridge.pivot.isUsingFactor()) {
                    iPoint2.x = -Std.int(realWid3 * endBridge.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * endBridge.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = endBridge.rawTile.width;
            var rawTileHeight2: Float = endBridge.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            if (endBridge.pivot.isUsingCoord()) {
                iPoint2.x = -Std.int(endBridge.pivot.coordX);
                iPoint2.y = -Std.int(endBridge.pivot.coordY);
            } else {
                if (endBridge.pivot.isUsingFactor()) {
                    iPoint2.x = -Std.int(rawTileWidth2 * endBridge.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * endBridge.pivot.centerFactorY);
                }
            }
        }
        endBridge.rawTile.dx = iPoint2.x;
        endBridge.rawTile.dy = iPoint2.y;
        var endPosX: Float = value - endBridge.rawTile.width;
        while (true) {
            var offsetX2: Float = offsetX;
            if (!(offsetX2 < endPosX)) {
                break;
            }
            var middleBridge: HSprite = new HSprite(this._level.slib, "pontLevisTile", this.bridgeSpr);
            var middleBridgePivot: SpritePivot = middleBridge.pivot;
            middleBridgePivot.centerFactorX = 1.0;
            middleBridgePivot.centerFactorY = 0.5;
            middleBridgePivot.usingFactor = true;
            middleBridgePivot.isUndefined = false;
            middleBridge.x = -offsetX;
            var iPoint3: h2d.col.IPoint;
            if (!middleBridge.destroyed && middleBridge.lib != null && middleBridge.groupName != null && middleBridge.frameData != null) {
                var middleBridgeFrameData: FrameData = middleBridge.frameData;
                middleBridge.rawTile.setPosition(middleBridgeFrameData.x, middleBridgeFrameData.y);
                middleBridge.rawTile.setSize(middleBridgeFrameData.wid, middleBridgeFrameData.hei);
                var realX4: Float = middleBridgeFrameData.realX;
                var realY4: Float = middleBridgeFrameData.realY;
                var realWid4: Float = middleBridgeFrameData.realWid;
                var realHei4: Float = middleBridgeFrameData.realHei;
                iPoint3 = new h2d.col.IPoint();
                if (middleBridge.pivot.isUsingCoord()) {
                    iPoint3.x = -Std.int(middleBridge.pivot.coordX + realX4);
                    iPoint3.y = -Std.int(middleBridge.pivot.coordY + realY4);
                } else {
                    if (middleBridge.pivot.isUsingFactor()) {
                        iPoint3.x = -Std.int(realWid4 * middleBridge.pivot.centerFactorX + realX4);
                        iPoint3.y = -Std.int(realHei4 * middleBridge.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                var rawTileWidth3: Float = middleBridge.rawTile.width;
                var rawTileHeight3: Float = middleBridge.rawTile.height;
                iPoint3 = new h2d.col.IPoint();
                if (middleBridge.pivot.isUsingCoord()) {
                    iPoint3.x = -Std.int(middleBridge.pivot.coordX);
                    iPoint3.y = -Std.int(middleBridge.pivot.coordY);
                } else {
                    if (middleBridge.pivot.isUsingFactor()) {
                        iPoint3.x = -Std.int(rawTileWidth3 * middleBridge.pivot.centerFactorX);
                        iPoint3.y = -Std.int(rawTileHeight3 * middleBridge.pivot.centerFactorY);
                    }
                }
            }
            middleBridge.rawTile.dx = iPoint3.x;
            middleBridge.rawTile.dy = iPoint3.y;
            offsetX += middleBridge.rawTile.width;
        }
        endBridge.x = -endPosX;
        var bridgeSpr3: HSprite = this.bridgeSpr;
        var value2: Float = this.cx + this.xr;
        var value3: Float = this.cy + this.yr;
        var bridgeSpr4: HSprite = this.bridgeSpr;
        var iPoint4: h2d.col.IPoint;
        if (!bridgeSpr4.destroyed && bridgeSpr4.lib != null && bridgeSpr4.groupName != null && bridgeSpr4.frameData != null) {
            var frameData3: FrameData = bridgeSpr4.frameData;
            bridgeSpr4.rawTile.setPosition(frameData3.x, frameData3.y);
            bridgeSpr4.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX5: Float = frameData3.realX;
            var realY5: Float = frameData3.realY;
            var realWid5: Float = frameData3.realWid;
            var realHei5: Float = frameData3.realHei;
            iPoint4 = new h2d.col.IPoint();
            if (bridgeSpr4.pivot.isUsingCoord()) {
                iPoint4.x = -Std.int(bridgeSpr4.pivot.coordX + realX5);
                iPoint4.y = -Std.int(bridgeSpr4.pivot.coordY + realY5);
            } else {
                if (bridgeSpr4.pivot.isUsingFactor()) {
                    iPoint4.x = -Std.int(realWid5 * bridgeSpr4.pivot.centerFactorX + realX5);
                    iPoint4.y = -Std.int(realHei5 * bridgeSpr4.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = bridgeSpr4.rawTile.width;
            var rawTileHeight4: Float = bridgeSpr4.rawTile.height;
            iPoint4 = new h2d.col.IPoint();
            if (bridgeSpr4.pivot.isUsingCoord()) {
                iPoint4.x = -Std.int(bridgeSpr4.pivot.coordX);
                iPoint4.y = -Std.int(bridgeSpr4.pivot.coordY);
            } else {
                if (bridgeSpr4.pivot.isUsingFactor()) {
                    iPoint4.x = -Std.int(rawTileWidth4 * bridgeSpr4.pivot.centerFactorX);
                    iPoint4.y = -Std.int(rawTileHeight4 * bridgeSpr4.pivot.centerFactorY);
                }
            }
        }
        bridgeSpr4.rawTile.dx = iPoint4.x;
        bridgeSpr4.rawTile.dy = iPoint4.y;
        bridgeSpr3.x = value2 * 24.0 + 12.0;
        bridgeSpr3.y = value3 * 24.0 + bridgeSpr4.rawTile.height * 0.4;
        var bridgeSpr5: HSprite = this.bridgeSpr;
        bridgeSpr5.scaleX = -this.dir;
        var bridgeSpr6: HSprite = this.bridgeSpr;
        bridgeSpr6.rotation = (this.isBridgeUp ? Math.PI / 2.0 : 0.0);
        this.mechaSpr = ([] : Array<HSprite>);
        this.mechaSpr.push(new HSprite(this._level.slib, "pontLevisMechanismeZ_A_back"));
        this.mechaSpr.push(new HSprite(this._level.slib, "pontLevisMechanismeZ_B"));
        this.mechaSpr.push(new HSprite(this._level.slib, "pontLevisMechanismeZ_C"));
        this.mechaSpr.push(new HSprite(this._level.slib, "pontLevisMechanismeZ_D"));
        this.mechaSpr.push(new HSprite(this._level.slib, "pontLevisMechanismeZ_E_front"));
        for (spr in this.mechaSpr) {
            this._level.scroller.addChildAt(spr, Const.DP_FOREGROUND);
            var sprPivot: SpritePivot;
            sprPivot = spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 0.5;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
            spr.x = this.bridgeSpr.x;
            spr.y = this.bridgeSpr.y;
        }
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.bridgeSpr != null) {
            var bridgeSpr: HSprite = this.bridgeSpr;
            if (bridgeSpr != null && bridgeSpr.parent != null) {
                bridgeSpr.parent.removeChild(bridgeSpr);
            }
        }
        for (spr in this.mechaSpr) {
            if (spr != null && spr.parent != null) {
                spr.parent.removeChild(spr);
            }
        }
        var mechaSpr: Array<HSprite> = cast this.mechaSpr;
        mechaSpr.splice(0, mechaSpr.length);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.chain != null) {
            this.chain.tense();
            var flag: Bool;
            if (this.cd.fastCheck.exists(1140850688)) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var flag2: Bool;
                if (cd2.fastCheck.exists(1142947840)) {
                    flag2 = true;
                } else {
                    cd2._setF(1142947840, 5.0, false);
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = true;
            }
            if (flag) {
                this.chain.straighten();
            }
            this.chain.update();
        }
    }

    public function detectGap(): Void {
        var leftLength: Int = this.getGapLength(-1);
        var rightLength: Int = this.getGapLength(1);
        if (rightLength < leftLength) {
            if (this.onDirChange != null && this.dir != -1) {
                this.onDirChange(-1);
            }
            @:bypassAccessor this.dir = -1;
            this.gapLength = leftLength;
        } else {
            if (this.onDirChange != null && this.dir != 1) {
                this.onDirChange(1);
            }
            @:bypassAccessor this.dir = 1;
            this.gapLength = rightLength;
        }
    }

    public function getGapLength(gapDir: Int): Int {
        var curCx: Int = this.cx;
        var gapCy: Int = this.cy + 1;
        while (true) {
            if ((this._level == null ? null : this._level.map).hasColl(curCx + gapDir, gapCy) || curCx * gapDir >= (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x * gapDir) {
                break;
            }
            curCx += gapDir;
        }
        if (curCx * gapDir >= (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x * gapDir) {
            return 0;
        }
        return (curCx - this.cx) * gapDir;
    }

    public function setBridgeCollisions(): Void {
        for (i in 0...this.gapLength) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            levelMap.setCell(this.cx, this.cy - i, this.isBridgeUp ? ColType.Invisible : ColType.Empty);
            var levelMap2: LevelMap;
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            levelMap2.setCell(this.cx + (i + 1) * this.dir, this.cy + 1, this.isBridgeUp ? ColType.Empty : ColType.Invisible);
        }
        this._level.needReparsePlatforms(new tool.CPoint(this.cx + this.gapLength * this.dir, this.cy));
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        var isBridgeUp: Bool = this.isBridgeUp;
        this.isBridgeUp = !isBridgeUp;
        this.setBridgeCollisions();
        var i: Int = 1;
        for (spr in this.mechaSpr) {
            var value: Float;
            value = 5 + i;
            var value2: Float;
            if (i % 2 == 0) {
                value2 = -Math.PI / 2.0;
            } else {
                value2 = Math.PI / 2.0;
            }
            var rotFactor: Float;
            rotFactor = value * value2 * (this.isBridgeUp ? -1.0 : 1.0);
            var tw2: Tweenie;
            tw2 = this.tw;

            var _tween: Tween;
            _tween = tw2.create_(function(): Dynamic { return spr.rotation; }, function(_setV: Dynamic) {
        spr.rotation = cast(_setV, Float);
    }, null, spr.rotation + rotFactor, TType.TBurnOut, 3000.0);
            i++;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1145044992, this.cd.baseFps, false);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "bridgeMoveStart") {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.bridgeSpr.rotation; }, function(_setV: Dynamic): Void {
                var spr: HSprite = this.bridgeSpr;
                spr.rotation = cast(_setV, Float);
            }, null, (this.isBridgeUp ? Math.PI / 2.0 : 0.0), TType.TEaseIn, 2000.0);
            _tween.onEnd = function() {
                this._level.viewport.shakeS(0.0, 3.0, 0.6);
                var endPosX: Float = this.bridgeSpr.x + this.dir * this.gapLength * 24;
                this._level.fx.bridgeSmoke(endPosX, (this.cy + this.yr) * 24.0 - 2.4000000000000004, 48.0, 12434877, this.dir, null);
                this.cd._setF(1140850688, this.cd.baseFps, false);
            };
            _tween.onUpdateT = function(t: Float): Void {
                var sparksDelay: Int = (t < 0.1 ? 10 : (t < 0.3 ? 4 : (t < 0.6 ? 2 : 1)));
                if (!this.cd._hasSetF(1147142144, sparksDelay, false)) {
                    this._level.fx.bridgeSparks(this.bridgeSpr.x, this.bridgeSpr.y, 36.0, 16732416);
                }
            };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.PurpleBridge.__eclids;
    }
}

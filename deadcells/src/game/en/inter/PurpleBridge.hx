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
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class PurpleBridge extends en.Interactive {
    public static var __eclids: Array<Int> = [4310, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.PurpleBridge);

    public var gapLength: Int;
    public var isBridgeUp: Bool;
    public var bridgeSpr: HSprite;
    public var mechaSpr: Array<HSprite>;
    public var chain: tool.Chain;
    public var chainEndPoint: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        var var16: User;
        var var18: Null<Int>;
        var var24: Room;
        var var25: LevelMap;
        var var44: Room;
        var var46: LevelMap;
        var var54: Room;
        var var56: LevelMap;
        super(lvl, x, y);
        super.setPosCase(x, y, cast 0, null);
        this.collisionMode = CollisionMode.None;
        this.hasGravity = false;
        this.onScreenPadding = 480;
        this.triggerability = Triggerability.Always;
        if (this._level == null) {
            var16 = null;
        } else {
            var16 = this._level.game.user;
        }
        var story2: tool.StoryManager = var16.story;
        if (story2.counters.exists("activatedGardenBridge")) {
            var18 = story2.counters.get("activatedGardenBridge");
        } else {
            var18 = 0;
        }
        this.isBridgeUp = var18 != 1;
        this.detectGap();
        this.setBridgeCollisions();
        if (this._level == null) {
            var24 = null;
        } else {
            if (this._level == null) {
                var25 = null;
            } else {
                var25 = this._level.map;
            }
            var24 = var25.getRoomAt(this.cx, this.cy);
        }
        var leverMarker: Marker = var24.getMarker("CustomSpot", "bridgeLever", false);
        var var43: pr.Level = this._level;
        if (this._level == null) {
            var44 = null;
        } else {
            if (this._level == null) {
                var46 = null;
            } else {
                var46 = this._level.map;
            }
            var44 = var46.getRoomAt(this.cx, this.cy);
        }
        var var52: Int = var44.x + leverMarker.cx;
        if (this._level == null) {
            var54 = null;
        } else {
            if (this._level == null) {
                var56 = null;
            } else {
                var56 = this._level.map;
            }
            var54 = var56.getRoomAt(this.cx, this.cy);
        }
        (new BridgeLever(var43, var52, var54.y + leverMarker.cy)).init();
    }

    public override function init(): Void {
        var var3: Room;
        var var5: LevelMap;
        var var28: Room;
        var var30: LevelMap;
        var var35: Room;
        var var37: LevelMap;
        super.init();
        if (this._level == null) {
            var3 = null;
        } else {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            var3 = var5.getRoomAt(this.cx, this.cy);
        }
        var chainEndPointMarker: Marker = var3.getMarker("CustomSpot", "chainEndPoint", false);
        if (this._level == null) {
            var28 = null;
        } else {
            if (this._level == null) {
                var30 = null;
            } else {
                var30 = this._level.map;
            }
            var28 = var30.getRoomAt(this.cx, this.cy);
        }
        var var6: Int = var28.x + chainEndPointMarker.cx;
        if (this._level == null) {
            var35 = null;
        } else {
            if (this._level == null) {
                var37 = null;
            } else {
                var37 = this._level.map;
            }
            var35 = var37.getRoomAt(this.cx, this.cy);
        }
        this.chainEndPoint = new tool.CPoint(var6, var35.y + chainEndPointMarker.cy);
        this.chain = new tool.Chain(null, "chainSegment", false, null);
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
        var var22: h2d.col.IPoint;
        var var155: h2d.col.IPoint;
        var var256: h2d.col.IPoint;
        var var362: h2d.col.IPoint;
        var var445: Float;
        var sprPivot: SpritePivot;
        super.initGfx();
        this.bridgeSpr = new HSprite(this._level.slib, "pontLevisTile", 0, null);
        var bridgeSprPivot: SpritePivot = this.bridgeSpr.pivot;
        bridgeSprPivot.centerFactorX = 1.0;
        bridgeSprPivot.centerFactorY = 0.5;
        bridgeSprPivot.usingFactor = true;
        bridgeSprPivot.isUndefined = false;
        this._level.scroller.addChildAt(this.bridgeSpr, Const.DP_FOREGROUND_BG);
        var bridgeSpr2: HSprite = this.bridgeSpr;
        if (!bridgeSpr2.destroyed && bridgeSpr2.lib != null && bridgeSpr2.groupName != null && bridgeSpr2.frameData != null) {
            var frameData2: FrameData = bridgeSpr2.frameData;
            bridgeSpr2.rawTile.setPosition(frameData2.x, frameData2.y);
            bridgeSpr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var22 = new h2d.col.IPoint();
            if (!bridgeSpr2.pivot.isUndefined && !bridgeSpr2.pivot.usingFactor) {
                var22.x = -Std.int(bridgeSpr2.pivot.coordX + realX2);
                var22.y = -Std.int(bridgeSpr2.pivot.coordY + realY2);
            } else {
                if (!bridgeSpr2.pivot.isUndefined && bridgeSpr2.pivot.usingFactor) {
                    var22.x = -Std.int(realWid2 * bridgeSpr2.pivot.centerFactorX + realX2);
                    var22.y = -Std.int(realHei2 * bridgeSpr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bridgeSpr2.rawTile.width;
            var rawTileHeight: Float = bridgeSpr2.rawTile.height;
            var22 = new h2d.col.IPoint();
            if (!bridgeSpr2.pivot.isUndefined && !bridgeSpr2.pivot.usingFactor) {
                var22.x = -Std.int(bridgeSpr2.pivot.coordX);
                var22.y = -Std.int(bridgeSpr2.pivot.coordY);
            } else {
                if (!bridgeSpr2.pivot.isUndefined && bridgeSpr2.pivot.usingFactor) {
                    var22.x = -Std.int(rawTileWidth * bridgeSpr2.pivot.centerFactorX);
                    var22.y = -Std.int(rawTileHeight * bridgeSpr2.pivot.centerFactorY);
                }
            }
        }
        bridgeSpr2.rawTile.dx = var22.x;
        bridgeSpr2.rawTile.dy = var22.y;
        var offsetX: Int = bridgeSpr2.rawTile.width;
        var endBridge: HSprite = new HSprite(this._level.slib, "pontLevisEnd", this.bridgeSpr);
        var endBridgePivot: SpritePivot = endBridge.pivot;
        endBridgePivot.centerFactorX = 1.0;
        endBridgePivot.centerFactorY = 0.5;
        endBridgePivot.usingFactor = true;
        endBridgePivot.isUndefined = false;
        var var136: Float = (this.gapLength + 0.5) * 24.0;
        if (!endBridge.destroyed && endBridge.lib != null && endBridge.groupName != null && endBridge.frameData != null) {
            var endBridgeFrameData: FrameData = endBridge.frameData;
            endBridge.rawTile.setPosition(endBridgeFrameData.x, endBridgeFrameData.y);
            endBridge.rawTile.setSize(endBridgeFrameData.wid, endBridgeFrameData.hei);
            var realX3: Float = endBridgeFrameData.realX;
            var realY3: Float = endBridgeFrameData.realY;
            var realWid3: Float = endBridgeFrameData.realWid;
            var realHei3: Float = endBridgeFrameData.realHei;
            var155 = new h2d.col.IPoint();
            if (!endBridge.pivot.isUndefined && !endBridge.pivot.usingFactor) {
                var155.x = -Std.int(endBridge.pivot.coordX + realX3);
                var155.y = -Std.int(endBridge.pivot.coordY + realY3);
            } else {
                if (!endBridge.pivot.isUndefined && endBridge.pivot.usingFactor) {
                    var155.x = -Std.int(realWid3 * endBridge.pivot.centerFactorX + realX3);
                    var155.y = -Std.int(realHei3 * endBridge.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = endBridge.rawTile.width;
            var rawTileHeight2: Float = endBridge.rawTile.height;
            var155 = new h2d.col.IPoint();
            if (!endBridge.pivot.isUndefined && !endBridge.pivot.usingFactor) {
                var155.x = -Std.int(endBridge.pivot.coordX);
                var155.y = -Std.int(endBridge.pivot.coordY);
            } else {
                if (!endBridge.pivot.isUndefined && endBridge.pivot.usingFactor) {
                    var155.x = -Std.int(rawTileWidth2 * endBridge.pivot.centerFactorX);
                    var155.y = -Std.int(rawTileHeight2 * endBridge.pivot.centerFactorY);
                }
            }
        }
        endBridge.rawTile.dx = var155.x;
        endBridge.rawTile.dy = var155.y;
        var endPosX: Float = var136 - endBridge.rawTile.width;
        while (true) {
            var var224: Float = offsetX;
            if (!(var224 < endPosX)) {
                break;
            }
            var middleBridge: HSprite = new HSprite(this._level.slib, "pontLevisTile", this.bridgeSpr);
            var middleBridgePivot: SpritePivot = middleBridge.pivot;
            middleBridgePivot.centerFactorX = 1.0;
            middleBridgePivot.centerFactorY = 0.5;
            middleBridgePivot.usingFactor = true;
            middleBridgePivot.isUndefined = false;
            middleBridge.posChanged = true;
            middleBridge.x = -offsetX;
            if (!middleBridge.destroyed && middleBridge.lib != null && middleBridge.groupName != null && middleBridge.frameData != null) {
                var middleBridgeFrameData: FrameData = middleBridge.frameData;
                middleBridge.rawTile.setPosition(middleBridgeFrameData.x, middleBridgeFrameData.y);
                middleBridge.rawTile.setSize(middleBridgeFrameData.wid, middleBridgeFrameData.hei);
                var realX4: Float = middleBridgeFrameData.realX;
                var realY4: Float = middleBridgeFrameData.realY;
                var realWid4: Float = middleBridgeFrameData.realWid;
                var realHei4: Float = middleBridgeFrameData.realHei;
                var256 = new h2d.col.IPoint();
                if (!middleBridge.pivot.isUndefined && !middleBridge.pivot.usingFactor) {
                    var256.x = -Std.int(middleBridge.pivot.coordX + realX4);
                    var256.y = -Std.int(middleBridge.pivot.coordY + realY4);
                } else {
                    if (!middleBridge.pivot.isUndefined && middleBridge.pivot.usingFactor) {
                        var256.x = -Std.int(realWid4 * middleBridge.pivot.centerFactorX + realX4);
                        var256.y = -Std.int(realHei4 * middleBridge.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                var rawTileWidth3: Float = middleBridge.rawTile.width;
                var rawTileHeight3: Float = middleBridge.rawTile.height;
                var256 = new h2d.col.IPoint();
                if (!middleBridge.pivot.isUndefined && !middleBridge.pivot.usingFactor) {
                    var256.x = -Std.int(middleBridge.pivot.coordX);
                    var256.y = -Std.int(middleBridge.pivot.coordY);
                } else {
                    if (!middleBridge.pivot.isUndefined && middleBridge.pivot.usingFactor) {
                        var256.x = -Std.int(rawTileWidth3 * middleBridge.pivot.centerFactorX);
                        var256.y = -Std.int(rawTileHeight3 * middleBridge.pivot.centerFactorY);
                    }
                }
            }
            middleBridge.rawTile.dx = var256.x;
            middleBridge.rawTile.dy = var256.y;
            offsetX += middleBridge.rawTile.width;
        }
        endBridge.posChanged = true;
        endBridge.x = -endPosX;
        var bridgeSpr3: HSprite = this.bridgeSpr;
        var var331: Float = this.cx + this.xr;
        var var339: Float = this.cy + this.yr;
        var bridgeSpr4: HSprite = this.bridgeSpr;
        if (!bridgeSpr4.destroyed && bridgeSpr4.lib != null && bridgeSpr4.groupName != null && bridgeSpr4.frameData != null) {
            var frameData3: FrameData = bridgeSpr4.frameData;
            bridgeSpr4.rawTile.setPosition(frameData3.x, frameData3.y);
            bridgeSpr4.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX5: Float = frameData3.realX;
            var realY5: Float = frameData3.realY;
            var realWid5: Float = frameData3.realWid;
            var realHei5: Float = frameData3.realHei;
            var362 = new h2d.col.IPoint();
            if (!bridgeSpr4.pivot.isUndefined && !bridgeSpr4.pivot.usingFactor) {
                var362.x = -Std.int(bridgeSpr4.pivot.coordX + realX5);
                var362.y = -Std.int(bridgeSpr4.pivot.coordY + realY5);
            } else {
                if (!bridgeSpr4.pivot.isUndefined && bridgeSpr4.pivot.usingFactor) {
                    var362.x = -Std.int(realWid5 * bridgeSpr4.pivot.centerFactorX + realX5);
                    var362.y = -Std.int(realHei5 * bridgeSpr4.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = bridgeSpr4.rawTile.width;
            var rawTileHeight4: Float = bridgeSpr4.rawTile.height;
            var362 = new h2d.col.IPoint();
            if (!bridgeSpr4.pivot.isUndefined && !bridgeSpr4.pivot.usingFactor) {
                var362.x = -Std.int(bridgeSpr4.pivot.coordX);
                var362.y = -Std.int(bridgeSpr4.pivot.coordY);
            } else {
                if (!bridgeSpr4.pivot.isUndefined && bridgeSpr4.pivot.usingFactor) {
                    var362.x = -Std.int(rawTileWidth4 * bridgeSpr4.pivot.centerFactorX);
                    var362.y = -Std.int(rawTileHeight4 * bridgeSpr4.pivot.centerFactorY);
                }
            }
        }
        bridgeSpr4.rawTile.dx = var362.x;
        bridgeSpr4.rawTile.dy = var362.y;
        bridgeSpr3.posChanged = true;
        bridgeSpr3.x = var331 * 24.0 + 12.0;
        bridgeSpr3.posChanged = true;
        bridgeSpr3.y = var339 * 24.0 + bridgeSpr4.rawTile.height * 0.4;
        var bridgeSpr5: HSprite = this.bridgeSpr;
        bridgeSpr5.posChanged = true;
        bridgeSpr5.scaleX = -this.dir;
        var bridgeSpr6: HSprite = this.bridgeSpr;
        bridgeSpr6.posChanged = true;
        if (this.isBridgeUp) {
            var445 = Math.PI / 2.0;
        } else {
            var445 = 0.0;
        }
        bridgeSpr6.rotation = var445;
        this.mechaSpr = ([] : Array<HSprite>);
        this.mechaSpr.push(new HSprite(this._level.slib, "pontLevisMechanismeZ_A_back", 0, null));
        this.mechaSpr.push(new HSprite(this._level.slib, "pontLevisMechanismeZ_B", 0, null));
        this.mechaSpr.push(new HSprite(this._level.slib, "pontLevisMechanismeZ_C", 0, null));
        this.mechaSpr.push(new HSprite(this._level.slib, "pontLevisMechanismeZ_D", 0, null));
        this.mechaSpr.push(new HSprite(this._level.slib, "pontLevisMechanismeZ_E_front", 0, null));
        for (spr in this.mechaSpr) {
            this._level.scroller.addChildAt(spr, Const.DP_FOREGROUND);
            sprPivot = spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 0.5;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
            spr.posChanged = true;
            spr.x = this.bridgeSpr.x;
            spr.posChanged = true;
            spr.y = this.bridgeSpr.y;
        }
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.bridgeSpr != null) {
            var bridgeSpr2: HSprite = this.bridgeSpr;
            if (bridgeSpr2 != null && bridgeSpr2.parent != null) {
                bridgeSpr2.parent.removeChild(bridgeSpr2);
            }
        }
        for (spr in this.mechaSpr) {
            if (spr != null && spr.parent != null) {
                spr.parent.removeChild(spr);
            }
        }
        var mechaSpr2: Array<HSprite> = cast this.mechaSpr;
        mechaSpr2.splice(0, mechaSpr2.length);
    }

    public override function postUpdate(): Void {
        var cd2: tool.Cooldown;
        var var7: Bool;
        var var23: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var39: Bool;
        super.postUpdate();
        if (this.chain != null) {
            this.chain.tense();
            if (this.cd.fastCheck.exists(1140850688)) {
                cd2 = this.cd;
                if (cd2.fastCheck.exists(1142947840)) {
                    var7 = true;
                } else {
                    var23 = Math.ffloor(5.0 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(1142947840);
                    if (get2 == null || var23 >= get2.frames || !false) {
                        if (var23 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var23;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1142947840, var23);
                                cd2.fastCheck.set(1142947840, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var7 = false;
                }
                var39 = !var7;
            } else {
                var39 = true;
            }
            if (var39) {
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
            this.dir = -1;
            this.gapLength = leftLength;
        } else {
            if (this.onDirChange != null && this.dir != 1) {
                this.onDirChange(1);
            }
            this.dir = 1;
            this.gapLength = rightLength;
        }
    }

    public function getGapLength(gapDir: Int): Int {
        var var6: LevelMap;
        var var14: Room;
        var var10: LevelMap;
        var var40: Room;
        var var42: LevelMap;
        var curCx: Int = this.cx;
        var gapCy: Int = this.cy + 1;
        while (true) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            if (curCx + gapDir < 0 || curCx + gapDir >= var6.wid || gapCy < 0 || gapCy >= var6.hei || var6.collisions[curCx + gapDir + gapCy * var6.wid] & 1 != 0) {
                break;
            }
            if (this._level == null) {
                var14 = null;
            } else {
                if (this._level == null) {
                    var10 = null;
                } else {
                    var10 = this._level.map;
                }
                var14 = var10.getRoomAt(this.cx, this.cy);
            }
            if (curCx * gapDir >= var14.x * gapDir) {
                break;
            }
            curCx += gapDir;
        }
        if (this._level == null) {
            var40 = null;
        } else {
            if (this._level == null) {
                var42 = null;
            } else {
                var42 = this._level.map;
            }
            var40 = var42.getRoomAt(this.cx, this.cy);
        }
        if (curCx * gapDir >= var40.x * gapDir) {
            return 0;
        }
        return (curCx - this.cx) * gapDir;
    }

    public function setBridgeCollisions(): Void {
        var var6: LevelMap;
        var cx2: Int;
        var var14: Int;
        var var10: ColType;
        var var16: LevelMap;
        var var22: Int;
        var var25: Int;
        var var27: ColType;
        var gapLength2: Int = this.gapLength;
        for (i in 0...gapLength2) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            cx2 = this.cx;
            var14 = this.cy - i;
            if (this.isBridgeUp) {
                var10 = ColType.Invisible;
            } else {
                var10 = ColType.Empty;
            }
            var6.setCell(cx2, var14, var10);
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
            var22 = this.cx + (i + 1) * this.dir;
            var25 = this.cy + 1;
            if (this.isBridgeUp) {
                var27 = ColType.Empty;
            } else {
                var27 = ColType.Invisible;
            }
            var16.setCell(var22, var25, var27);
        }
        this._level.needReparsePlatforms(new tool.CPoint(this.cx + this.gapLength * this.dir, this.cy));
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        var var13: Float;
        var var39: Float;
        var rotFactor: Float;
        var tw2: Tweenie;
        var var19: (Void -> Dynamic);
        var var20: (Void -> Float);
        var var21: ((Dynamic) -> Void);
        var var22: ((Float) -> Void);
        var _tween: Tween;
        var cdInst: tool.Cooldown.CdInst;
        var isBridgeUp2: Bool = this.isBridgeUp;
        this.isBridgeUp = !isBridgeUp2;
        this.setBridgeCollisions();
        var i: Int = 1;
        for (spr in this.mechaSpr) {
            var13 = 5 + i;
            if (i % 2 == 0) {
                var39 = -Math.PI / 2.0;
            } else {
                var39 = Math.PI / 2.0;
            }
            rotFactor = var13 * var39 * (this.isBridgeUp ? -1.0 : 1.0);
            tw2 = this.tw;
            var19 = () -> spr.rotation;
            if (var19 == null) {
                var20 = null;
            } else {
                var20 = () -> cast(var19(), Float);
            }
            var21 = function(_setV: Dynamic) {
        spr.posChanged = true;
        spr.rotation = cast(_setV, Float);
    };
            var22 = var21;
            _tween = tw2.create_(var20, var22, null, spr.rotation + rotFactor, TType.TBurnOut, 3000.0);
            i++;
        }
        var cd2: tool.Cooldown = this.cd;
        var var54: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1145044992);
        if (get2 == null || var54 >= get2.frames || !false) {
            if (var54 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var54;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1145044992, var54);
                    cd2.fastCheck.set(1145044992, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var var20: Float;
        super.onCooldownEnd(k, idx);
        if (k == "bridgeMoveStart") {
            var tw2: Tweenie = this.tw;
            var var7: (Void -> Dynamic) = () -> this.bridgeSpr.rotation;
            if (var7 == null) {
                var8 = null;
            } else {
                var8 = () -> cast(var7(), Float);
            }
            var var9: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0BridgeSpr: HSprite = this.bridgeSpr;
        arg0BridgeSpr.posChanged = true;
        arg0BridgeSpr.rotation = cast(_setV, Float);
    };
            var10 = var9;
            if (this.isBridgeUp) {
                var20 = Math.PI / 2.0;
            } else {
                var20 = 0.0;
            }
            var _tween: Tween = tw2.create_(var8, var10, null, var20, TType.TEaseIn, 2000.0);
            var bridgeMovementTw: Tween = _tween;
            _tween.onEnd = function() {
        var cdInst: tool.Cooldown.CdInst;
        this._level.viewport.shakeS(0.0, 3.0, 0.6);
        var endPosX: Float = this.bridgeSpr.x + this.dir * this.gapLength * 24;
        this._level.fx.bridgeSmoke(endPosX, (this.cy + this.yr) * 24.0 - 2.4000000000000004, 48.0, 12434877, this.dir, null);
        var arg0Cd: tool.Cooldown = this.cd;
        var var43: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1140850688);
        if (get2 == null || var43 >= get2.frames || !false) {
            if (var43 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var43;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1140850688, var43);
                    arg0Cd.fastCheck.set(1140850688, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    };
            _tween.onUpdateT = function(t: Float) {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var sparksDelay: Int = (t < 0.1 ? 10 : (t < 0.3 ? 4 : (t < 0.6 ? 2 : 1)));
        var arg0Cd: tool.Cooldown = this.cd;
        if (arg0Cd.fastCheck.exists(1147142144)) {
            var10 = true;
        } else {
            var var24: Float = Math.ffloor(sparksDelay * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1147142144);
            if (get2 == null || var24 >= get2.frames || !false) {
                if (var24 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var24;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1147142144, var24);
                        arg0Cd.fastCheck.set(1147142144, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            this._level.fx.bridgeSparks(this.bridgeSpr.x, this.bridgeSpr.y, 36.0, 16732416);
        }
    };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.PurpleBridge.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.PurpleBridge.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var gapLength2: Int = this.gapLength;
        if (gapLength2 >= 0 && gapLength2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = gapLength2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), gapLength2);
            @:privateAccess out4.pos += 4;
        }
        var var35: Int = (this.isBridgeUp ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var35;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("gapLength");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isBridgeUp");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.PurpleBridge.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var9: Int = input2.get(inPos2);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.gapLength = var9;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.isBridgeUp = input3.get(inPos3) != 0;
    }
}

// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoZone;
import level.JunkMode;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.disp.AnimatedPaintingType;
import level.BiomeDisp;
import libs.Rand;
import libs.RandDeck;
import libs.StdUtils.ArrayStd;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import shader.Foggy;
import shader.ReflectIgnored;

class DookuCastle extends BiomeDisp {
    public var maxParallaxY: Int;
    public var animatedPaintingsDeck: RandDeck<level.disp.AnimatedPaintingType>;
    public var sbLevelBackAdd: HSpriteBatch;
    public var alcovePositions: Array<{ var x: Float; var y: Float; }>;
    public var suspendedLightsInf: Array<{ var frame: Int; var lightConf: String; }>;
    public var bigRoomsBounds: Array<{ var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; }>;
    public var roofTilesWidths: Array<{ var name: String; var wid: Int; }>;
    public var towerTilesWidths: Array<{ var name: String; var wid: Int; }>;
    public var customParallaxElements: Array<{ var posX: Int; var posY: Int; var speedX: Float; var speedY: Float; var sprite: HSprite; }>;

    public function new(p: pr.Level, map: LevelMap) {
        this.customParallaxElements = ([] : Array<{ var posX: Int; var posY: Int; var speedX: Float; var speedY: Float; var sprite: HSprite; }>);
        var nativeArray: hl.NativeArray<{ var name: String; var wid: Int; }> = new hl.NativeArray<{ var name: String; var wid: Int; }>(3);
        nativeArray[0] = cast { name: "WallRoofBig", wid: 3 };
        nativeArray[1] = cast { name: "WallRoofMedium", wid: 2 };
        nativeArray[2] = cast { name: "WallRoofSmall", wid: 1 };
        this.towerTilesWidths = cast hl.types.ArrayObj.alloc(nativeArray);
        var nativeArray2: hl.NativeArray<{ var name: String; var wid: Int; }> = new hl.NativeArray<{ var name: String; var wid: Int; }>(3);
        nativeArray2[0] = cast { name: "roofBig", wid: 3 };
        nativeArray2[1] = cast { name: "roofMedium", wid: 2 };
        nativeArray2[2] = cast { name: "roofSmall", wid: 1 };
        this.roofTilesWidths = cast hl.types.ArrayObj.alloc(nativeArray2);
        this.bigRoomsBounds = ([] : Array<{ var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; }>);
        var nativeArray3: hl.NativeArray<{ var frame: Int; var lightConf: String; }> = new hl.NativeArray<{ var frame: Int; var lightConf: String; }>(2);
        nativeArray3[0] = cast { frame: 0, lightConf: "DookuCastleTorch" };
        nativeArray3[1] = cast { frame: 4, lightConf: "DookuCastleTorch" };
        this.suspendedLightsInf = cast hl.types.ArrayObj.alloc(nativeArray3);
        this.alcovePositions = ([] : Array<{ var x: Float; var y: Float; }>);
        this.maxParallaxY = 0;
        super(p, map, (cast Data.level.byId.get("DookuCastle") : Rows.LevelRow2).parallax);
        Assets.loadAtlas(DynamicLoadAtlas.FxBuer);
        Assets.loadAtlas(DynamicLoadAtlas.FxMedusa);
        this.floorStampOffset = 5;
        this.junkMode = JunkMode.InsideOutside;
        this.fxTorch = "fxTorchDoubleBlue";
        this.fxCauldron = "fxTorchPurple";
        this.fxBrasero = "fxTorchYellow";
        this.fxTorchEmitterColor = 9239547;
        this.torchConfLightId = "DookuCastleTorch";
        var value: Float = 1e+20;
        var value2: Float = 1e+20;
        var value3: Float = -1e+20;
        var value4: Float = -1e+20;
        var flag: Bool = true;
        for (room in this.level.map.rooms) {
            for (marker in (cast room.markers : Array<Marker>)) {
                if (marker.kind == "CustomSpot" && marker.customId == "maxParallaxScroll") {
                    var n: Int;
                    n = room.x + marker.cx;
                    var n2: Int;
                    n2 = room.y + marker.cy;
                    if (flag || n < value) {
                        value = n;
                    }
                    if (flag || n2 < value2) {
                        value2 = n2;
                    }
                    if (flag || value3 < n + marker.width) {
                        value3 = n + marker.width;
                    }
                    if (flag || value4 < n2 + marker.height) {
                        value4 = n2 + marker.height;
                    }
                    flag = false;
                }
            }
        }
        this.maxParallaxY = Std.int(value2 * 24.0);
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbLevelBackAdd = new HSpriteBatch(levelSlib.pages[0], null);
        this.sbLevelBackAdd.hasRotationScale = true;
        this.sbLevelBackAdd.blendMode = h2d.BlendMode.Add;
        (cast this.sbLevelBackAdd.addShader(new ReflectIgnored()) : ReflectIgnored);
        this.level.scroller.addChildAt(this.sbLevelBackAdd, Const.DP_ROOM_BACK_FX);
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxBuer);
        Assets.disposeAtlas(DynamicLoadAtlas.FxMedusa);
        var sbLevelBackAdd: HSpriteBatch = this.sbLevelBackAdd;
        if (sbLevelBackAdd != null && sbLevelBackAdd.parent != null) {
            sbLevelBackAdd.parent.removeChild(sbLevelBackAdd);
        }
    }

    public override function fillDecks(): Void {
        super.fillDecks();
        this.fillAnimatedPaintingsDeck();
    }

    public function fillAnimatedPaintingsDeck(): Void {
        this.animatedPaintingsDeck = new RandDeck(this.rng.random);
        this.animatedPaintingsDeck.push(AnimatedPaintingType.Carmilla(0.1));
        this.animatedPaintingsDeck.push(AnimatedPaintingType.Medusa(0.8, 5.0));
        this.animatedPaintingsDeck.push(AnimatedPaintingType.RandomLoopAnim("animatedPainting/wallJunk_PaintingStorm", 0.2, 5.0, 0.5, true));
        this.animatedPaintingsDeck.push(AnimatedPaintingType.LoopAnim("animatedPainting/wallJunk_PaintingSuccubus", 0.15, true));
        this.animatedPaintingsDeck.shuffle();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var vp: Viewport = this.level.viewport;
        for (e in this.customParallaxElements) {
            if (e.speedX < 1.0 || e.speedY < 1.0) {
                var ePosX: Int;
                ePosX = e.posX;
                var eSprite: HSprite;
                eSprite = e.sprite;
                var iPoint: h2d.col.IPoint;
                if (!eSprite.destroyed && eSprite.lib != null && eSprite.groupName != null && eSprite.frameData != null) {
                    var frameData2: FrameData;
                    frameData2 = eSprite.frameData;
                    eSprite.rawTile.setPosition(frameData2.x, frameData2.y);
                    eSprite.rawTile.setSize(frameData2.wid, frameData2.hei);
                    var realX2: Float;
                    realX2 = frameData2.realX;
                    var realY2: Float;
                    realY2 = frameData2.realY;
                    var realWid2: Float;
                    realWid2 = frameData2.realWid;
                    var realHei2: Float;
                    realHei2 = frameData2.realHei;
                    iPoint = new h2d.col.IPoint();
                    var pivot: libs.heaps.slib.SpritePivot;
                    pivot = eSprite.pivot;
                    if (!pivot.isUndefined && !pivot.usingFactor) {
                        iPoint.x = -Std.int(eSprite.pivot.coordX + realX2);
                        iPoint.y = -Std.int(eSprite.pivot.coordY + realY2);
                    } else {
                        var pivot2: libs.heaps.slib.SpritePivot;
                        pivot2 = eSprite.pivot;
                        if (!pivot2.isUndefined && pivot2.usingFactor) {
                            iPoint.x = -Std.int(realWid2 * eSprite.pivot.centerFactorX + realX2);
                            iPoint.y = -Std.int(realHei2 * eSprite.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth: Float;
                    rawTileWidth = eSprite.rawTile.width;
                    var rawTileHeight: Float;
                    rawTileHeight = eSprite.rawTile.height;
                    iPoint = new h2d.col.IPoint();
                    var pivot: libs.heaps.slib.SpritePivot;
                    pivot = eSprite.pivot;
                    if (!pivot.isUndefined && !pivot.usingFactor) {
                        iPoint.x = -Std.int(eSprite.pivot.coordX);
                        iPoint.y = -Std.int(eSprite.pivot.coordY);
                    } else {
                        var pivot2: libs.heaps.slib.SpritePivot;
                        pivot2 = eSprite.pivot;
                        if (!pivot2.isUndefined && pivot2.usingFactor) {
                            iPoint.x = -Std.int(rawTileWidth * eSprite.pivot.centerFactorX);
                            iPoint.y = -Std.int(rawTileHeight * eSprite.pivot.centerFactorY);
                        }
                    }
                }
                eSprite.rawTile.dx = iPoint.x;
                eSprite.rawTile.dy = iPoint.y;
                var xmid: Float;
                xmid = ePosX + eSprite.rawTile.width * 0.5;
                var ePosY: Int;
                ePosY = e.posY;
                var eSprite2: HSprite;
                eSprite2 = e.sprite;
                var iPoint2: h2d.col.IPoint;
                if (!eSprite2.destroyed && eSprite2.lib != null && eSprite2.groupName != null && eSprite2.frameData != null) {
                    var frameData3: FrameData;
                    frameData3 = eSprite2.frameData;
                    eSprite2.rawTile.setPosition(frameData3.x, frameData3.y);
                    eSprite2.rawTile.setSize(frameData3.wid, frameData3.hei);
                    var realX3: Float;
                    realX3 = frameData3.realX;
                    var realY3: Float;
                    realY3 = frameData3.realY;
                    var realWid3: Float;
                    realWid3 = frameData3.realWid;
                    var realHei3: Float;
                    realHei3 = frameData3.realHei;
                    iPoint2 = new h2d.col.IPoint();
                    var pivot3: libs.heaps.slib.SpritePivot;
                    pivot3 = eSprite2.pivot;
                    if (!pivot3.isUndefined && !pivot3.usingFactor) {
                        iPoint2.x = -Std.int(eSprite2.pivot.coordX + realX3);
                        iPoint2.y = -Std.int(eSprite2.pivot.coordY + realY3);
                    } else {
                        var pivot4: libs.heaps.slib.SpritePivot;
                        pivot4 = eSprite2.pivot;
                        if (!pivot4.isUndefined && pivot4.usingFactor) {
                            iPoint2.x = -Std.int(realWid3 * eSprite2.pivot.centerFactorX + realX3);
                            iPoint2.y = -Std.int(realHei3 * eSprite2.pivot.centerFactorY + realY3);
                        }
                    }
                } else {
                    var rawTileWidth2: Float;
                    rawTileWidth2 = eSprite2.rawTile.width;
                    var rawTileHeight2: Float;
                    rawTileHeight2 = eSprite2.rawTile.height;
                    iPoint2 = new h2d.col.IPoint();
                    var pivot3: libs.heaps.slib.SpritePivot;
                    pivot3 = eSprite2.pivot;
                    if (!pivot3.isUndefined && !pivot3.usingFactor) {
                        iPoint2.x = -Std.int(eSprite2.pivot.coordX);
                        iPoint2.y = -Std.int(eSprite2.pivot.coordY);
                    } else {
                        var pivot4: libs.heaps.slib.SpritePivot;
                        pivot4 = eSprite2.pivot;
                        if (!pivot4.isUndefined && pivot4.usingFactor) {
                            iPoint2.x = -Std.int(rawTileWidth2 * eSprite2.pivot.centerFactorX);
                            iPoint2.y = -Std.int(rawTileHeight2 * eSprite2.pivot.centerFactorY);
                        }
                    }
                }
                eSprite2.rawTile.dx = iPoint2.x;
                eSprite2.rawTile.dy = iPoint2.y;
                var ymid: Float;
                ymid = ePosY + eSprite2.rawTile.height * 0.5;
                var dx: Float;
                dx = (vp.x - xmid) * (1.0 - e.speedX);
                var dy: Float;
                dy = (vp.y - ymid) * (1.0 - e.speedY);
                var eSprite3: HSprite;
                eSprite3 = e.sprite;
                eSprite3.x = e.posX + dx;
                eSprite3.y = e.posY + dy;
            }
        }
    }

    public override function renderParallaxes(): Void {
        if (this.parallaxInfo == null) {
            return;
        }
        var parallaxes: Array<Rows.LevelParallaxRow> = cast this.parallaxInfo.copy();
        parallaxes.reverse();
        for (inf in parallaxes) {
            if (inf.visible) {
                super.renderParallax(inf, null);
            }
        }
    }

    public override function decorateRoom(r: Room): Void {
        var n: Int;
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int = r.x + m.cx;
            var mcy: Int = r.y + m.cy;
            var mCustomId: String = m.customId;
            switch (mCustomId) {
                case "BigRoom":
                    var lmap2: LevelMap = this.lmap;
                    var rX: Int = r.x;
                    var rY: Int = r.y;
                    var rWid: Int = r.wid;
                    for (i in 0...r.hei) {
                        for (i2 in 0...rWid) {
                            var n2: Int = rX + i2;
                            var n3: Int = rY + i;
                            lmap2.decoGrid[n2 + n3 * lmap2.wid] = (lmap2.decoGrid[n2 + n3 * lmap2.wid] : Int) | 32;
                        }
                    }
                    var lmap3: LevelMap = this.lmap;
                    var n4: Int = r.x + m.cx;
                    var n5: Int = r.y + m.cy;
                    var mWidth: Int = m.width;
                    for (i3 in 0...m.height) {
                        for (i4 in 0...mWidth) {
                            var n6: Int = n4 + i4 + (n5 + i3) * lmap3.wid;
                            var decoGrid: Array<Int> = lmap3.decoGrid;
                            var flag: Int = 32;
                        decoGrid[n6] = (decoGrid[n6] : Int) & ~flag;
                        }
                    }
                    var lmap4: LevelMap = this.lmap;
                    var n7: Int = r.x + m.cx;
                    var n8: Int = r.y + m.cy;
                    var mWidth2: Int = m.width;
                    for (i5 in 0...m.height) {
                        for (i6 in 0...mWidth2) {
                            var n9: Int = n7 + i6;
                            var n10: Int = n8 + i5;
                            lmap4.decoGrid[n9 + n10 * lmap4.wid] = (lmap4.decoGrid[n9 + n10 * lmap4.wid] : Int) | 18;
                        }
                    }
                    this.createHoles(r, false, true);
                case "bigWindow":
                    this.placeWindow(mcx, mcy + m.height - 1, m.height, m.width, "windowBigBot", 2, "windowBigMid", 1, "windowBigTop", 6, null);
                case "column", "columnCorners", "columnLCorner", "columnNoTop", "columnRCorner":
                    var id: String = m.customId;
                    if (r.flags.toInt() & 4 != 0 && id != null) {
                        switch (id) {
                            case "columnLCorner":
                                id = "columnRCorner";
                            case "columnRCorner":
                                id = "columnLCorner";
                        }
                    }
                    var top: String = (id != "columnNoTop" ? "columnTileTop" : null);
                    var leftCorner: String = (id != "columnLCorner" && id != "columnCorners" ? null : "columnTileCornerLeft");
                    var rightCorner: String = (id != "columnRCorner" && id != "columnCorners" ? null : "columnTileCornerRight");
                    var group: StaticGeometryGroup = null;
                    if (m.layerId != null) {
                        group = this.getGeometryGroupFromLayer(m.layerId);
                    }
                    var value: Float = m.width / 2.0;
                    if (value >= 0.0) {
                        n = Std.int(value);
                    } else {
                        var value2: Int = Std.int(value);
                        n = (value == value2 ? value2 : value2 - 1);
                    }
                    this.placeColumn(mcx + n - 4, mcy - 1, mcy + m.height - 1, m.height - 1, "columnTileBase", "columnTile", "columnTileBeforeTop", top, leftCorner, rightCorner, group);
                case "mediumWindow":
                    this.placeWindow(mcx, mcy + m.height - 1, m.height, m.width, "windowBot", 2, "windowMid", 1, "windowTop", 4, null);
                case "roof":
                    this.placeRoof(mcx, mcy + m.height, m.height, m.width, m.layerId);
                case "smallWindow":
                    this.placeWindow(mcx, mcy + m.height - 1, m.height, m.width, "windowSmallBot", 2, "windowSmallMid", 1, "windowSmallTop", 3, null);
                default:
                    continue;
            }
        }
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        for (bigRoomBounds in this.bigRoomsBounds) {
            this.addBigRoomBackground(bigRoomBounds.xmin, bigRoomBounds.xmax, bigRoomBounds.ymin, bigRoomBounds.ymax);
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 == 0 && z.flags & 256 == 0) {
            if (z.hasGround) {
                if (z.flags & 16 == 0 && z.flags & 8 != 0) {
                    if (z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5) {
                        var rng2: Rand;
                        rng2 = this.rng;
                        var seed: Float;
                        seed = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = seed;
                        if (((Std.int(seed) & 1073741823) : Int) % 2 * 2 - 1 > 0) {
                            this.addAlcoves(z);
                        } else {
                            this.addSmallWindows(z);
                        }
                        return;
                    }
                    if (z.xmax - z.xmin >= 4 && z.ymax - z.ymin >= 5) {
                        this.addSmallWindows(z);
                        return;
                    }
                } else {
                    if (z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5) {
                        var rng3: Rand;
                        rng3 = this.rng;
                        var seed2: Float;
                        seed2 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = seed2;
                        if (((Std.int(seed2) & 1073741823) : Int) % 2 * 2 - 1 > 0) {
                            this.addAlcoves(z, true);
                        }
                    }
                }
            }
            if (!z.hasGround) {
                if (z.hasCeiling && z.flags & 262144 == 0 && z.ymax - z.ymin > 4) {
                    var flag: Bool;
                    if (z.flags & 16 == 0) {
                        var rng4: Rand;
                        rng4 = this.rng;
                        var seed3: Float;
                        seed3 = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = seed3;
                        flag = ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.75;
                    } else {
                        flag = true;
                    }
                    if (flag) {
                        this.addSuspendedCages(z);
                    }
                }
                if (z.flags & 16 == 0 && z.flags & 8 != 0) {
                }
            }
            return;
        }
    }

    public function addAlcoves(z: DecoZone, outside: Bool = false): Void {
        var floorY: Int = z.ymax * 24;
        var margin: Int = 2;
        var toFill: Int = z.xmax - z.xmin;
        var curX: Int = z.xmin;
        var tile: h2d.Tile;
        var x: Float;
        var y: Float;
        var alcovesToPlace: Array<{ var tile: h2d.Tile; var x: Float; var y: Float; }> = ([] : Array<{ var tile: h2d.Tile; var x: Float; var y: Float; }>);
        var alcove: { var tile: h2d.Tile; var x: Float; var y: Float; };
        while (toFill > 0) {
            var tileName: String = (outside ? "socle" : "alcove");
            tile = this.level.slib.getTileRandom(tileName, 0.5, 1.0, this.rng.random, null);
            var curWid: Int = Math.ceil(tile.width / 24.0);
            if (toFill - curWid - margin <= 0) {
                break;
            }
            toFill -= margin;
            var n: Int = curX + margin;
            curX = n;
            var px: Float = n * 24 + curWid / 2.0 * 24.0;
            alcovesToPlace.push({ tile: tile, x: px, y: floorY });
            toFill -= curWid;
            curX += curWid;
        }
        var value: Float = toFill / 2.0 * 24.0;
        var alcovesToPlaceLength: Int = alcovesToPlace.length;
        for (i in 0...alcovesToPlaceLength) {
            alcove = alcovesToPlace[i];
            x = alcove.x + value;
            y = alcove.y;
            var flag: Bool;
            if (!outside) {
                var rng: Rand;
                rng = this.rng;
                var seed: Float;
                seed = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed;
                flag = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.1;
            } else {
                flag = false;
            }
            if (flag && this.animatedPaintingsDeck.size > 0) {
                this.addAnimatedPainting(x, y);
            } else {
                tile = alcove.tile;
                var t: h2d.Tile;
                t = super.addPixelTile(this.groupBackWallProps, tile, x, y, 786432, 262144, null, null, null, null);
                if (t == null) {
                    continue;
                }
                this.alcovePositions.push({ x: x, y: y });
                if (outside) {
                    continue;
                }
                var torchY: Float;
                torchY = y - tile.height + 48.0;
                var torchX: Float;
                if (i == 0) {
                    torchX = x - tile.width / 2.0 - margin * 24;
                    this.addTorch(torchX, torchY, null);
                }
                if (i == alcovesToPlace.length - 1) {
                    torchX = x + tile.width / 2.0 + margin * 24;
                    this.addTorch(torchX, torchY, null);
                }
            }
        }
    }

    public function addStatuesToAlcoves(): Void {
        var rng2: Rand;
        var seed: Float;
        var seed2: Float;
        var frame: Int;
        var rng3: Rand;
        var levelSlib: SpriteLib;
        var groups: haxe.ds.StringMap<LibGroup>;
        var get2: Dynamic;
        var libGroup: LibGroup;
        var frames: Array<Dynamic>;
        var tile: h2d.Tile;
        var ref: hl.Ref<Int>;
        var bytes: hl.Bytes;
        var str: String;
        var fireFxSprName: String;
        var levelSlib3: SpriteLib;
        var levelSlib2: SpriteLib;
        var sbLevelBackAdd: HSpriteBatch;
        var ref2: hl.Ref<Int>;
        var bytes2: hl.Bytes;
        var str2: String;
        var str3: String;
        var tile2: h2d.Tile;
        var pages: Array<h2d.Tile>;
        var tile3: h2d.Tile;
        var fireFx: HSpriteBE;
        var fireFxPivot: SpritePivot;
        var fireFxPivot2: SpritePivot;
        var animManager: AnimManager;
        var lightOffsetX: Int;
        var lightOffsetY: Int;
        for (alcovePos in this.alcovePositions) {
            rng2 = this.rng;
            seed = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed;
            seed2 = ((Std.int(seed) & 1073741823) : Int) % 10007;
            seed2 /= 10007.0;
            if (seed2 < 0.5) {
                frame = 4;
            } else {
                rng3 = this.rng;
                levelSlib = this.level.slib;
                var seed3 = 0;
                if (seed3 < 0 || !levelSlib.groups.exists("alcovestatue") || (levelSlib.groups.get("alcovestatue") : LibGroup).frames.length <= seed3) {
                    throw "Unknown group " + "alcovestatue";
                }
                var value = (levelSlib.groups.get("alcovestatue") : LibGroup).frames.length;
                seed2 = rng3.seed * 16807.0;
                seed2 %= 2147483647.0;
                rng3.seed = seed2;
                seed3 = Std.int(seed2);
                seed3 = seed3 & 1073741823;
                seed3 = seed3 % value;
                frame = seed3;
            }
            tile = this.level.slib.getTile("alcovestatue", frame, 0.5, 1.0, null);
            super.addPixelTile(this.groupBackWallProps, tile, alcovePos.x, alcovePos.y, null, null, null, null, null, null);
            str = "alcovestatue_" + frame;
            fireFxSprName = str + "_fx";
            levelSlib3 = this.level.slib;
            var value = 0;
            if (fireFxSprName != null && value >= 0 && levelSlib3.groups.exists(fireFxSprName) && (levelSlib3.groups.get(fireFxSprName) : LibGroup).frames.length > value) {
                levelSlib2 = this.level.slib;
                sbLevelBackAdd = this.sbLevelBackAdd;
                str2 = "alcovestatue_" + frame;
                str3 = str2 + "_fx";
                if (sbLevelBackAdd.tile.isDisposed() && levelSlib2.pages.length == 1) {
                    sbLevelBackAdd.tile.setTexture(levelSlib2.pages[0].innerTex);
                }
                fireFx = new HSpriteBE(sbLevelBackAdd, levelSlib2, str3, 0);
                fireFxPivot = fireFx.pivot;
                fireFxPivot.centerFactorX = 0.0;
                fireFxPivot.centerFactorY = 0.0;
                fireFxPivot.usingFactor = true;
                fireFxPivot.isUndefined = false;
                fireFx.updateTile();
                if (fireFx._animManager == null) {
                    fireFx._animManager = new AnimManager(fireFx);
                    if (fireFx.batch != null) {
                        fireFx.batch.hasUpdate = true;
                    }
                    if (fireFx.onAnimManAlloc != null) {
                        fireFx.onAnimManAlloc(fireFx._animManager);
                    }
                }
                fireFx._animManager.play(str3, 99999, null);
                this.lightFX.push(fireFx);
                fireFxPivot2 = fireFx.pivot;
                fireFxPivot2.centerFactorX = 0.5;
                fireFxPivot2.centerFactorY = 1.0;
                fireFxPivot2.usingFactor = true;
                fireFxPivot2.isUndefined = false;
                fireFx.updateTile();
                fireFx.x = alcovePos.x;
                fireFx.y = alcovePos.y;
                if (fireFx._animManager == null) {
                    fireFx._animManager = new AnimManager(fireFx);
                    if (fireFx.batch != null) {
                        fireFx.batch.hasUpdate = true;
                    }
                    if (fireFx.onAnimManAlloc != null) {
                        fireFx.onAnimManAlloc(fireFx._animManager);
                    }
                }
                animManager = fireFx._animManager;
                if (!animManager.destroyed && animManager.stack.length > 0) {
                    animManager.stack[animManager.stack.length - 1].speed = 0.5;
                }
                fireFx.a = 0.5;
                if (fireFx._animManager == null) {
                    fireFx._animManager = new AnimManager(fireFx);
                    if (fireFx.batch != null) {
                        fireFx.batch.hasUpdate = true;
                    }
                    if (fireFx.onAnimManAlloc != null) {
                        fireFx.onAnimManAlloc(fireFx._animManager);
                    }
                }
                fireFx._animManager.unsync();
                lightOffsetX = (frame == 2 ? 4 : 0);
                lightOffsetY = switch (frame) {
                    case 0: -58;
                    case 2: -57;
                    case 3: -106;
                    default: 0;
                }
                super.addDecoLight(alcovePos.x + lightOffsetX, alcovePos.y + lightOffsetY, "DookuCastleAlcove");
            }
        }
    }

    public function addSmallWindows(z: DecoZone): Void {
        var floorY: Int = z.ymax;
        var margin: Int = 2;
        var toFill: Int = z.xmax - z.xmin;
        var curX: Int = z.xmin;
        var windowsToPlace: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
        while (toFill > 0) {
            toFill -= margin;
            curX += margin;
            var wid: Int = 4;
            if (toFill - wid <= 0) {
                break;
            }
            windowsToPlace.push({ x: curX, y: floorY - 1 });
            toFill -= wid;
            curX += wid;
        }
        var centerOffset: Int = Std.int(toFill / 2);
        for (window in windowsToPlace) {
            this.placeWindow(window.x + centerOffset, window.y, z.ymax - z.ymin + 1, 4, "windowSmallBot", 2, "windowSmallMid", 1, "windowSmallTop", 3, 262144);
        }
    }

    public function addSuspendedCages(z: DecoZone): Void {
        var n: Int = Math.ceil((z.xmax - z.xmin) / 2.0) - 1;
        if (n == 0) {
            n = 1;
        }
        var dx: Float = (z.xmax - z.xmin) * 24 / (n + 1);
        var dy: Float = (z.ymax - z.ymin - 1) * 24 / (n + 1);
        var list: Array<Int> = ([] : Array<Int>);
        for (i in 0...n) {
            var rng2: Rand = this.rng;
            var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed;
            list.push(Std.int((i + 1) * dy + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 24.0));
        }
        var heights: Array<Int> = list;
        Lib.shuffleArray((cast heights : Array<Dynamic>), this.rng.random);
        var hasLight: Bool = false;
        for (i in 0...n) {
            var px: Int = Std.int(z.xmin * 24 + dx * (i + 1));
            var ymax: Int = z.ymin * 24 + cast(heights.pop(), Int);
            var cx: Int = Std.int(px / 24);
            var cymax: Int = Std.int(ymax / 24);
            var dy1: Int = 0;
            while (true) {
                if (!(z.ymin < cymax + dy1 && (this.lmap.hasColl(cx, cymax + dy1) || this.lmap.hasColl(cx, cymax + dy1 + 1) || this.lmap.hasColl(cx, cymax + dy1 + 2) || this.lmap.hasColl(cx, cymax + dy1 + 3) || this.lmap.hasColl(cx, cymax + dy1 + 4)))) {
                    break;
                }
                dy1--;
            }
            if (z.ymin >= cymax + dy1) {
                continue;
            }
            ymax += dy1 * 24;
            var lightConf: String = null;
            var levelSlib: SpriteLib = this.level.slib;
            var rngRandom: ((Int) -> Int) = this.rng.random;
            if (0 < 0 || !levelSlib.groups.exists("chainBot") || (levelSlib.groups.get("chainBot") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "chainBot";
            }
            var rngRandom2: ((Int) -> Int) = (rngRandom == null ? Std.random : rngRandom);
            var get2: LibGroup = levelSlib.groups.get("chainBot");
            var frame: Int = rngRandom2(get2.frames.length);
            if (!hasLight) {
                for (suspendedLightInf in this.suspendedLightsInf) {
                    if (frame == suspendedLightInf.frame) {
                        lightConf = suspendedLightInf.lightConf;
                        break;
                    }
                }
            }
            if (lightConf != null) {
                var rng3: Rand = this.rng;
                var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = seed2;
                var level2: pr.Level = this.level;
                var value: Float = px + (-12.0 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * 24.0);
                var ymax2: Float = ymax;
                (new en.deco.SuspendedLight(level2, value, ymax2, lightConf, "fxCandleChandelierDookuCastle", "chainTile", "chainBot", false, frame)).init();
                hasLight = true;
            } else {
                var rng4: Rand = this.rng;
                var seed3: Float = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = seed3;
                var level3: pr.Level = this.level;
                var value2: Float = px + (-12.0 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 24.0);
                var ymax3: Float = ymax;
                (new en.deco.SuspendedCage(level3, value2, ymax3, "chainTile", "chainBot", false, frame)).init();
            }
        }
    }

    public function addAnimatedPainting(x: Float, floorY: Float): Void {
        var painting: AnimatedPaintingType = this.animatedPaintingsDeck.pop();
        this.animatedPaintingsDeck.remove(painting);
        var y: Float = floorY - 72.0;
        var hasNorm: Bool;
        var speed: Float;
        var group: String;
        switch (painting) {
            case LoopAnim(enumParam272, enumParam271, enumParam270):
                hasNorm = enumParam270;
                speed = enumParam271;
                group = enumParam272;
                var en_: en.deco.paintings.LoopPainting = new en.deco.paintings.LoopPainting(this.level, 0, 0, enumParam272, enumParam271, enumParam270);
                en_.init();
                en_.setPosPixel(x, y);
            case RandomLoopAnim(enumParam275, minDelayS, maxDelayS, enumParam274, enumParam273):
                hasNorm = enumParam273;
                speed = enumParam274;
                group = enumParam275;
                var en_1: en.deco.paintings.RandomLoopPainting = new en.deco.paintings.RandomLoopPainting(this.level, 0, 0, enumParam275, minDelayS, maxDelayS, enumParam274, enumParam273);
                en_1.init();
                en_1.setPosPixel(x, y);
            case Medusa(enumParam276, resetDistCase):
                speed = enumParam276;
                var en_2: en.deco.paintings.MedusaPainting = new en.deco.paintings.MedusaPainting(this.level, 0, 0, enumParam276, resetDistCase);
                en_2.init();
                en_2.setPosPixel(x, y);
            case Carmilla(enumParam277):
                speed = enumParam277;
                var en_3: en.deco.paintings.CarmillaPainting = new en.deco.paintings.CarmillaPainting(this.level, 0, 0, enumParam277);
                en_3.init();
                en_3.setPosPixel(x, y);
        }
        var cx: Int = Std.int(x / 24.0);
        var cy: Int = Std.int(y / 24.0);
        var floorCy: Int = Std.int(floorY / 24.0) - 1;
        var lmap2: LevelMap = this.lmap;
        var n: Int = cx + -1 + floorCy * lmap2.wid;
        var decoGrid2: Array<Int> = lmap2.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid2[n];
        decoGrid2[n] = varrmw | 524288;
        var lmap3: LevelMap = this.lmap;
        var n2: Int = cx + -1 + (cy + -1) * lmap3.wid;
        var decoGrid3: Array<Int> = lmap3.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid3[n2];
        decoGrid3[n2] = varrmw | 262144;
        var lmap4: LevelMap = this.lmap;
        var n3: Int = cx + -1 + cy * lmap4.wid;
        var decoGrid4: Array<Int> = lmap4.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid4[n3];
        decoGrid4[n3] = varrmw | 262144;
        var lmap5: LevelMap = this.lmap;
        var n4: Int = cx + -1 + (cy + 1) * lmap5.wid;
        var decoGrid5: Array<Int> = lmap5.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid5[n4];
        decoGrid5[n4] = varrmw | 262144;
        var lmap6: LevelMap = this.lmap;
        var n5: Int = cx + floorCy * lmap6.wid;
        var decoGrid6: Array<Int> = lmap6.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid6[n5];
        decoGrid6[n5] = varrmw | 524288;
        var lmap7: LevelMap = this.lmap;
        var n6: Int = cx + (cy + -1) * lmap7.wid;
        var decoGrid7: Array<Int> = lmap7.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid7[n6];
        decoGrid7[n6] = varrmw | 262144;
        var lmap8: LevelMap = this.lmap;
        var n7: Int = cx + cy * lmap8.wid;
        var decoGrid8: Array<Int> = lmap8.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid8[n7];
        decoGrid8[n7] = varrmw | 262144;
        var lmap9: LevelMap = this.lmap;
        var n8: Int = cx + (cy + 1) * lmap9.wid;
        var decoGrid9: Array<Int> = lmap9.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid9[n8];
        decoGrid9[n8] = varrmw | 262144;
        var lmap10: LevelMap = this.lmap;
        var n9: Int = cx + 1 + floorCy * lmap10.wid;
        var decoGrid10: Array<Int> = lmap10.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid10[n9];
        decoGrid10[n9] = varrmw | 524288;
        var lmap11: LevelMap = this.lmap;
        var n10: Int = cx + 1 + (cy + -1) * lmap11.wid;
        var decoGrid11: Array<Int> = lmap11.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid11[n10];
        decoGrid11[n10] = varrmw | 262144;
        var lmap12: LevelMap = this.lmap;
        var n11: Int = cx + 1 + cy * lmap12.wid;
        var decoGrid12: Array<Int> = lmap12.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid12[n11];
        decoGrid12[n11] = varrmw | 262144;
        var lmap13: LevelMap = this.lmap;
        var n12: Int = cx + 1 + (cy + 1) * lmap13.wid;
        var decoGrid13: Array<Int> = lmap13.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid13[n12];
        decoGrid13[n12] = varrmw | 262144;
    }

    public override function renderBackWalls(): Void {
        this.moveHauntedArmorsToAlcoves();
        this.addStatuesToAlcoves();
        super.renderBackWalls();
        this.renderFrise();
    }

    public override function renderWallTransitions(): Void {
        this.renderCrenels();
        var n: Int = this.lmap.wid * this.lmap.hei;
        var list: Array<Bool> = [];
        if (n > 0) {
            list[n - 1] = cast(null, Bool);
        }
        var hg: Array<Bool> = list;
        var lmapHei: Int = this.lmap.hei;
        for (y in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (x in 0...lmapWid) {
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var decoGrid3: Int = (x >= 0 && x < lmap4.wid && y >= 0 && y < lmap4.hei ? lmap4.decoGrid[x + y * lmap4.wid] : 0);
                var flag: Bool;
                if (decoGrid3 & 8 == 0) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var decoGrid4: Int = (x >= 0 && x < lmap2.wid && y >= 0 && y < lmap2.hei ? lmap2.decoGrid[x + y * lmap2.wid] : 0);
                    if (decoGrid4 & 64 != 0) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var decoGrid5: Int = (x >= 0 && x < lmap3.wid && y >= 0 && y < lmap3.hei ? lmap3.decoGrid[x + y * lmap3.wid] : 0);
                        flag = decoGrid5 & 128 != 0;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
                var n2: Int;
                n2 = x + y * this.lmap.wid;
                hg[n2] = flag;
            }
        }
        var isHole: ((Int, Int, Array<Bool>) -> Bool) = function(cx: Int, cy: Int, holeGrid: Array<Bool>): Bool {
        if (cx < 0 || cx >= this.lmap.wid || cy < 0 || cy >= this.lmap.hei) {
            return false;
        }
        return holeGrid[cx + cy * this.lmap.wid];
    };
        var n3: Int = 0;
        var lmapHei2: Int = this.lmap.hei;
        while (n3 < lmapHei2) {
            var cy: Int = n3;
            var ty: Int = cy;
            n3++;
            var lmapWid2: Int = this.lmap.wid;
            for (cx in 0...lmapWid2) {
                var sample: Int;
                sample = 0;
                sample = sample | (isHole(cx - 1, cy - 1, hg) ? 1 : 0);
                sample = sample | (isHole(cx, cy - 1, hg) ? 1 : 0) << 1;
                sample = sample | (isHole(cx - 1, cy, hg) ? 1 : 0) << 2;
                sample = sample | (isHole(cx, cy, hg) ? 1 : 0) << 3;
                var tname: String;
                tname = "";
                var tx: Int;
                tx = cx;
                var px: Float;
                px = 0.0;
                switch (sample) {
                    case 1, 4, 5, 7:
                        tname = "wallTr";
                        tx++;
                        px = 1.0;
                    case 2, 8, 10, 11:
                        tname = "wallTrLeft";
                        tx--;
                    default:
                        continue;
                }
                super.addTile(this.groupBackWallProps, tname, tx, cy, 0.0, 0.0, px, null, null, null, null, null, null, null);
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var wid: Int;
                wid = lmap5.wid;
                var n4: Int;
                n4 = tx + cy * lmap5.wid;
                var decoGrid: Array<Int>;
                decoGrid = lmap5.decoGrid;
                var varrmw: Int;
                varrmw = decoGrid[n4];
                decoGrid[n4] = varrmw | 262144;
            }
        }
    }

    public function renderFrise(): Void {
        var lmapWid: Int;
        var lmap: LevelMap;
        var df: Int;
        var canPlace: Bool;
        var tileToAdd: String;
        var collRight: Bool;
        var collLeft: Bool;
        var canPlaceFrise: ((Int, Int) -> Bool) = function(cx: Int, cy: Int): Bool {
        var arg0Lmap: LevelMap = this.lmap;
        var df: Int = (cx >= 0 && cx < arg0Lmap.wid && cy >= 0 && cy < arg0Lmap.hei ? arg0Lmap.decoGrid[cx + cy * arg0Lmap.wid] : 0);
        return df & 512 != 0 || df & 1073741824 != 0;
    };
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                lmap = this.lmap;
                if (cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei) {
                    df = lmap.decoGrid[cx + cy * lmap.wid];
                } else {
                    df = 0;
                }
                if (df & 24 == 8 && canPlaceFrise(cx, cy)) {
                    canPlace = true;
                    tileToAdd = "frieze";
                    collRight = canPlaceFrise(cx + 1, cy);
                    collLeft = canPlaceFrise(cx - 1, cy);
                    canPlace = collRight || collLeft;
                    if (!canPlace) {
                        continue;
                    }
                    if (!collRight) {
                        tileToAdd = "friezecornerRight";
                    } else {
                        if (!collLeft) {
                            tileToAdd = "friezecornerLeft";
                        }
                    }
                    super.addTile(this.groupBackWalls, tileToAdd, cx, cy, null, null, null, null, null, null, null, null, null, null);
                }
            }
        }
    }

    public function renderCrenels(): Void {
        var canPlaceCrenelAt: ((Int, Int) -> { var canPlace: Bool; var isNextToWall: Bool; var isOnSlope: Bool; }) = function(cx: Int, cy: Int): { var canPlace: Bool; var isNextToWall: Bool; var isOnSlope: Bool; } {
        var dfBot: Int;
        var dfLeft: Int;
        var dfBotLeft: Int;
        var dfRight: Int;
        var dfBotRight: Int;
        var arg0Lmap: LevelMap = this.lmap;
        var df: Int = (cx >= 0 && cx < arg0Lmap.wid && cy >= 0 && cy < arg0Lmap.hei ? arg0Lmap.decoGrid[cx + cy * arg0Lmap.wid] : 0);
        var arg0Lmap2: LevelMap = this.lmap;
        var y1: Int = cy + 1;
        dfBot = (cx >= 0 && cx < arg0Lmap2.wid && y1 >= 0 && y1 < arg0Lmap2.hei ? arg0Lmap2.decoGrid[cx + y1 * arg0Lmap2.wid] : 0);
        var arg0Lmap3: LevelMap = this.lmap;
        var x1: Int = cx - 1;
        dfLeft = (x1 >= 0 && x1 < arg0Lmap3.wid && cy >= 0 && cy < arg0Lmap3.hei ? arg0Lmap3.decoGrid[x1 + cy * arg0Lmap3.wid] : 0);
        var arg0Lmap4: LevelMap = this.lmap;
        var x1b: Int = cx - 1;
        var y1b: Int = cy + 1;
        dfBotLeft = (x1b >= 0 && x1b < arg0Lmap4.wid && y1b >= 0 && y1b < arg0Lmap4.hei ? arg0Lmap4.decoGrid[x1b + y1b * arg0Lmap4.wid] : 0);
        var arg0Lmap5: LevelMap = this.lmap;
        var x2: Int = cx + 1;
        dfRight = (x2 >= 0 && x2 < arg0Lmap5.wid && cy >= 0 && cy < arg0Lmap5.hei ? arg0Lmap5.decoGrid[x2 + cy * arg0Lmap5.wid] : 0);
        var arg0Lmap6: LevelMap = this.lmap;
        var x2b: Int = cx + 1;
        var y1c: Int = cy + 1;
        dfBotRight = (x2b >= 0 && x2b < arg0Lmap6.wid && y1c >= 0 && y1c < arg0Lmap6.hei ? arg0Lmap6.decoGrid[x2b + y1c * arg0Lmap6.wid] : 0);
        var crenelCond: { var canPlace: Bool; var isNextToWall: Bool; var isOnSlope: Bool; } = { canPlace: false, isOnSlope: false, isNextToWall: false };
        var isInInvisible: Bool = df & 256 != 0;
        var isOnFrontOfBgWall: Bool = df & 8 != 0;
        var isOnSolid: Bool = df & 512 != 0 && df & 2048 == 0;
        var isOnBgWall: Bool = dfBot & 8 != 0 && df & 64 == 0;
        var isBehindSlope: Bool = df & 1073741824 != 0;
        crenelCond.canPlace = !isInInvisible && !isOnFrontOfBgWall && (isOnSolid || isOnBgWall) && df & 1 == 0;
        crenelCond.isOnSlope = !isOnFrontOfBgWall && isBehindSlope;
        var wallLeft: Bool = dfLeft & 64 != 0 || dfLeft & 8 != 0 || dfLeft & 1073741824 != 0 || dfBotLeft & 1073741824 != 0;
        var wallRight: Bool = dfRight & 64 != 0 || dfRight & 8 != 0 || dfRight & 1073741824 != 0 || dfBotRight & 1073741824 != 0;
        crenelCond.isNextToWall = wallLeft || wallRight;
        return crenelCond;
    };
        for (cy in 0...this.lmap.hei) {
            for (cx in 0...this.lmap.wid) {
                var crenelCond: { var canPlace: Bool; var isNextToWall: Bool; var isOnSlope: Bool; } = canPlaceCrenelAt(cx, cy);
                if (!crenelCond.canPlace && !crenelCond.isOnSlope) {
                    continue;
                }
                var nextToWall: Bool;
                nextToWall = crenelCond.isNextToWall;
                var onSlope: Bool;
                onSlope = crenelCond.isOnSlope;
                var tile: String;
                tile = "crenelMid";
                var end: String;
                end = null;
                var endOffset: Int;
                endOffset = 0;
                var tileCx: Int;
                tileCx = cx;
                var tileCy: Int;
                tileCy = cy + 1;
                var tilePivotX: Float;
                tilePivotX = 0.0;
                var tilePivotY: Float;
                tilePivotY = 1.0;
                var widthLeft: Int;
                widthLeft = 7;
                var n: Int;
                n = widthLeft + 1;
                for (i in 1...n) {
                    var cond: { var canPlace: Bool; var isNextToWall: Bool; var isOnSlope: Bool; } = canPlaceCrenelAt(cx + i, cy);
                    if (cond.isNextToWall) {
                        nextToWall = true;
                    }
                    if (!cond.canPlace) {
                        widthLeft = i;
                        break;
                    }
                }
                if (!nextToWall && !onSlope) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var xx: Int = cx - 1;
                    var decoGrid3: Int = (xx >= 0 && xx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[xx + cy * lmap2.wid] : 0);
                    if (decoGrid3 & 1 == 0) {
                        if (widthLeft < 2) {
                            tile = "crenelSmallLeft";
                            widthLeft = 1;
                            tileCx++;
                            tilePivotX = 1.0;
                        } else {
                            tile = "crenelMediumLeft";
                            widthLeft = 2;
                            tileCx += 2;
                            tilePivotX = 1.0;
                        }
                    } else {
                        switch (widthLeft) {
                            case 1:
                                tile = "crenelSmallRight";
                            case 2:
                                tile = "crenelMediumRight";
                            case 3:
                                tile = "crenelMid";
                                end = "crenelSmallRight";
                                endOffset = 2;
                            case 4:
                                tile = "crenelMid";
                                end = "crenelMediumRight";
                                endOffset = 2;
                            case 5:
                                tile = "crenelBig";
                                end = "crenelSmallRight";
                                endOffset = 4;
                            case 6:
                                tile = "crenelBig";
                                end = "crenelMediumRight";
                                endOffset = 4;
                            case 7:
                                tile = "crenelBig";
                                widthLeft = 4;
                        }
                    }
                } else {
                    if (!onSlope) {
                        if (widthLeft >= 4) {
                            tile = "crenelBig";
                            widthLeft = 4;
                        } else {
                            if (widthLeft >= 2) {
                                tile = "crenelMid";
                                widthLeft = 2;
                            } else {
                                tile = "crenelSmall";
                                widthLeft = 1;
                            }
                        }
                    } else {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var xx2: Int = cx + 1;
                        var decoGrid4: Int = (xx2 >= 0 && xx2 < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[xx2 + cy * lmap3.wid] : 0);
                        if (decoGrid4 & 64 != 0) {
                            tile = "crenelSlopeLeft";
                        } else {
                            tile = "crenelSlopeRight";
                        }
                        widthLeft = 1;
                    }
                }
                super.addTile(this.groupBackWallProps, tile, tileCx, tileCy, 0.0, 0.0, tilePivotX, tilePivotY, null, null, null, null, null, null);
                if (end != null) {
                    super.addTile(this.groupBackWallProps, end, tileCx + endOffset, tileCy, 0.0, 0.0, tilePivotX, tilePivotY, null, null, null, null, null, null);
                }
                for (i in 0...widthLeft) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var wid: Int;
                    wid = lmap4.wid;
                    var n2: Int;
                    n2 = cx + i + cy * lmap4.wid;
                    var decoGrid: Array<Int>;
                    decoGrid = lmap4.decoGrid;
                    var varrmw: Int;
                    varrmw = decoGrid[n2];
                    decoGrid[n2] = varrmw | 1;
                }
            }
        }
        var lmap5: LevelMap = this.lmap;
        for (i2 in 0...lmap5.hei) {
            for (i3 in 0...lmap5.wid) {
                var df: Int = ((i3 >= 0 && i3 < lmap5.wid && i2 >= 0 && i2 < lmap5.hei ? lmap5.decoGrid[i3 + i2 * lmap5.wid] : 0) & -2);
            }
        }
    }

    public override function createHoleGrid(r: Room, rGrid: Array<Bool>): Array<Bool> {
        for (y in 0...r.hei) {
            for (x in 0...r.wid) {
                var lmap: LevelMap = this.lmap;
                var cx: Int = r.x + x;
                var cy: Int = r.y + y;
                var idx: Int = x + y * r.wid;
                var len: Int = rGrid.length;
                var v: Int = (cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei) ? lmap.decoGrid[cx + cy * lmap.wid] : 0;
                rGrid[idx] = v & 32 == 0;
            }
        }
        return rGrid;
    }

    public override function addHoleBackground(room: Room, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        if (this.roomIsPartOfBigRoom(room)) {
            this.computeBigRoomCoords(xmin, xmax, ymin, ymax);
            return;
        }
        super.addHoleBackground(room, xmin, xmax, ymin, ymax);
    }

    public function roomIsPartOfBigRoom(room: Room): Bool {
        var roomRGroup: Int = room.rGroup;
        switch (roomRGroup) {
            case 122, 123, 124:
            default:
                return false;
        }
        return true;
    }

    public function computeBigRoomCoords(xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        var makeNewBigRoomBounds: (Void -> { var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; }) = function(): { var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; } {
            this.bigRoomsBounds.push({ xmin: xmin, xmax: xmax, ymin: ymin, ymax: ymax });
            return this.bigRoomsBounds[this.bigRoomsBounds.length - 1];
        };
        if (this.bigRoomsBounds.length == 0) {
            makeNewBigRoomBounds();
        }
        var curBigRoom: { var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; } = this.bigRoomsBounds[0];
        var hasFoundCorrespondingBigRoom: Bool = false;
        for (bigRoomBounds in this.bigRoomsBounds) {
            if (ymin == bigRoomBounds.ymin) {
                curBigRoom = bigRoomBounds;
                hasFoundCorrespondingBigRoom = true;
                break;
            }
        }
        if (!hasFoundCorrespondingBigRoom) {
            curBigRoom = makeNewBigRoomBounds();
        }
        if (xmin < curBigRoom.xmin) {
            curBigRoom.xmin = xmin;
        }
        if (curBigRoom.xmax < xmax) {
            curBigRoom.xmax = xmax;
        }
        if (curBigRoom.ymax < ymax) {
            curBigRoom.ymax = ymax;
        }
    }

    public function addBigRoomBackground(xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        var BG_SPEED_X: Float = 0.85;
        var BG_SPEED_Y: Float = 1.0;
        var BG_SATURATION: Float = -0.5;
        var BG_LIGHTNESS: Float = -0.12;
        var BG_CONTRAST: Float = -0.3;
        var BG_COLOR: Int = 3736933;
        var BG_COLOR_ALPHA: Float = 0.25;
        var roomWidth: Int = (xmax - xmin) * 24;
        var roomHeight: Int = (ymax - ymin) * 24;
        var roomX: Int = xmin * 24;
        var roomY: Int = ymin * 24;
        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
        bounds.xMin = roomX;
        bounds.yMin = roomY;
        bounds.xMax = (roomX : Float) + roomWidth;
        bounds.yMax = (roomY : Float) + roomHeight;
        var roomBounds: h2d.col.Bounds = bounds;
        var bg: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/dookuCastle/wallWindowScroller.png", hxd.res.Image) : hxd.res.Image).toTile(), BG_SPEED_X, BG_SPEED_Y, true, null, null);
        bg.adjustColor({ saturation: BG_SATURATION, lightness: BG_LIGHTNESS, contrast: BG_CONTRAST, gain: { color: BG_COLOR, alpha: BG_COLOR_ALPHA } });
        var curStatueX: Int = xmin;
        while (curStatueX < xmax) {
            var lerpVal: Float = 0.25;
            var speedX: Float = BG_SPEED_X + (1.0 - BG_SPEED_X) * lerpVal;
            var speedY: Float = BG_SPEED_Y + (1.0 - BG_SPEED_Y) * lerpVal;
            var statueParallax: { var posX: Int; var posY: Int; var speedX: Float; var speedY: Float; var sprite: HSprite; } = this.addCustomParallaxElement("statue", curStatueX * 24, ymax * 24, speedX, speedY);
            var spritePivot: SpritePivot = statueParallax.sprite.pivot;
            spritePivot.centerFactorX = 0.5;
            spritePivot.centerFactorY = 1.0;
            spritePivot.usingFactor = true;
            spritePivot.isUndefined = false;
            curStatueX += 12;
        }
        var curColumnX: Float = xmin;
        while (curColumnX < xmax) {
            this.placeColumn(Std.int(curColumnX), ymin - 1, ymax - 1, ymax - ymin - 1, "columnTileBase", "columnTile", "columnTileBeforeTop", "columnTileTop", null, null, this.groupBackProps);
            curColumnX += 9.0;
        }
        curColumnX = xmin - 4.5;
        var columnLayerCount: Int = 2;
        for (i in 1...columnLayerCount) {
            var columnName: String;
            columnName = (i == 1 ? "columnFullMid" : "columnFull");
            while (curColumnX < xmax) {
                var lerpVal: Float = i / columnLayerCount;
                var speedX: Float = BG_SPEED_X + (1.0 - BG_SPEED_X) * lerpVal;
                var speedY: Float = BG_SPEED_Y + (1.0 - BG_SPEED_Y) * lerpVal;
                var columnParallax: { var posX: Int; var posY: Int; var speedX: Float; var speedY: Float; var sprite: HSprite; } = this.addCustomParallaxElement(columnName, Std.int(curColumnX * 24.0), ymin * 24, speedX, speedY);
                var columnParallaxSprite: HSprite = columnParallax.sprite;
                columnParallaxSprite.adjustColor({ saturation: BG_SATURATION + (0.0 - BG_SATURATION) * lerpVal, lightness: BG_LIGHTNESS + (0.0 - BG_LIGHTNESS) * lerpVal, contrast: BG_CONTRAST + (0.0 - BG_CONTRAST) * lerpVal, gain: { color: BG_COLOR, alpha: BG_COLOR_ALPHA + (0.0 - BG_COLOR_ALPHA) * lerpVal } });
                curColumnX += 9.0;
            }
            curColumnX = xmin - 4;
        }
        var fogTile: h2d.Tile = this.level.slib.getTile("bigRoomFog");
        var fogParallax: ParallaxGroup = new ParallaxGroup(fogTile, roomBounds, this.level.viewport, null, null, null, null, null, null, null);
        fogParallax.hfill([fogTile], ymax * 24 - fogTile.height, null, null, null, null, null);
        fogParallax.autoScrollX = -0.05;
        var tex: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        tex.set_wrap(h3d.mat.Data.Wrap.Repeat);
        var smokeShader: Foggy = new Foggy(tex);
        (cast fogParallax.addShader(smokeShader) : Foggy);
        this.level.scroller.addChildAt(fogParallax, Const.DP_BACKGROUND);
    }

    public function placeWindow(cx: Int, cy: Int, hei: Int, wid: Int, nameBot: String, botHei: Int, nameMid: String, midHei: Int, nameTop: String, topHei: Int, abortFlags: Null<Int>): Void {
        if (abortFlags != null) {
            var y: Int = cy;
            var n: Int = cy + hei;
            while (y < n) {
                y++;
                var x: Int;
                x = cx;
                var n2: Int;
                n2 = cx + wid;
                while (x < n2) {
                    x++;
                    var lmap: LevelMap;
                    lmap = this.lmap;
                    var decoGrid: Int = (cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei ? lmap.decoGrid[cx + cy * lmap.wid] : 0);
                    if (decoGrid & cast(abortFlags, Int) != 0) {
                        return;
                    }
                }
            }
        }
        super.addTile(this.groupBackWalls, nameBot, cx, cy, 0.0, 1.0, 0.0, 1.0, 262160, null, null, null, null, null);
        super.addDecoLight((cx + wid / 1.5) * 24.0, (cy - botHei / 2.0) * 24.0, "DookuCastleWindow");
        var remainingHei: Int = hei - botHei;
        cy -= botHei;
        while (remainingHei >= topHei + midHei) {
            super.addTile(this.groupBackWalls, nameMid, cx, cy, 0.0, 1.0, 0.0, 1.0, 262160, null, null, null, null, null);
            var value: Float = (cx + wid / 1.5) * 24.0;
            var cy2: Float = cy;
            super.addDecoLight(value, (cy2 - midHei / 2.0) * 24.0, "DookuCastleWindow");
            remainingHei -= midHei;
            cy -= midHei;
        }
        super.addTile(this.groupBackWalls, nameTop, cx, cy, 0.0, 1.0, 0.0, 1.0, 262160, null, null, null, null, null);
        super.addDecoLight((cx + wid / 1.5) * 24.0, (cy - topHei / 2.0) * 24.0, "DookuCastleWindow");
    }

    public function placeColumn(cx: Int, cyTop: Int, cyBot: Int, hei: Int, nameBot: String, nameMid: String, nameBeforeTop: String, nameTop: String, nameLeftCorner: String, nameRightCorner: String, overrideGroup: StaticGeometryGroup): Void {
        var group: StaticGeometryGroup = (overrideGroup == null ? this.groupBackWallProps : overrideGroup);
        if (nameLeftCorner != null && nameTop != null) {
            super.addTile(group, nameLeftCorner, cx, cyTop, 0.0, 1.0, 1.0, 0.0, 262144, null, null, null, null, null);
        }
        var topHei: Int = 0;
        var topWid: Int = 0;
        if (nameTop != null) {
            var topTile: h2d.Tile = super.addTile(group, nameTop, cx, cyTop, 0.0, 1.0, 0.0, 0.0, 262144, null, null, null, null, null);
            topHei = Math.ceil(topTile.height / 24.0);
            topWid = Math.ceil(topTile.width / 24.0);
        }
        if (nameRightCorner != null && nameTop != null) {
            super.addTile(group, nameRightCorner, cx + topWid, cyTop, 0.0, 1.0, 0.0, 0.0, 262144, null, null, null, null, null);
        }
        cyTop += topHei;
        var beforeTopTile: h2d.Tile = super.addTile(group, nameBeforeTop, cx, cyTop, 0.0, 1.0, 0.0, 0.0, 262144, null, null, null, null, null);
        var beforeTopHei: Int = Math.ceil(beforeTopTile.height / 24.0);
        var botTile: h2d.Tile = super.addTile(group, nameBot, cx, cyBot, 0.0, 1.0, 0.0, 1.0, 262144, null, null, null, null, null);
        var botHei: Int = Math.ceil(botTile.height / 24.0);
        var remainingHei: Int = hei - botHei;
        cyBot -= botHei;
        while (remainingHei >= topHei + beforeTopHei) {
            var midTile: h2d.Tile = super.addTile(group, nameMid, cx, cyBot, 0.0, 1.0, 0.0, 1.0, 262144, null, null, null, null, null);
            var midHei: Int = Math.ceil(midTile.height / 24.0);
            remainingHei -= midHei;
            cyBot -= midHei;
        }
    }

    public function placeRoof(cx: Int, cy: Int, hei: Int, wid: Int, layer: String): Void {
        var groupBackWalls: StaticGeometryGroup;
        var offsetCy: Int;
        var remainingWid: Int;
        if (wid < 4) {
            wid = 4;
        }
        var group: StaticGeometryGroup = this.groupBackWalls;
        if (layer != null) {
            if (layer == null) {
                groupBackWalls = this.groupBackWalls;
            } else {
                if (layer == "MainBackProps") {
                    groupBackWalls = this.groupBackWallProps;
                } else {
                    groupBackWalls = this.groupBackWalls;
                }
            }
            group = groupBackWalls;
        }
        for (offsetCy in 0...hei - 1) {
            var offsetCx: Int = 0;
            var newCy: Int = cy - offsetCy;
            var tileWid: Int = 2;
            super.addTile(group, "WallRoofLeft", cx + tileWid, newCy, 0.0, 0.0, 1.0, 1.0, 262144, null, null, null, null, null);
            remainingWid = wid - tileWid;
            offsetCx += tileWid;
            tileWid = 2;
            super.addTile(group, "WallRoofRight", cx + wid - tileWid, newCy, 0.0, 0.0, 0.0, 1.0, 262144, null, null, null, null, null);
            remainingWid -= tileWid;
            if (remainingWid <= 0) {
                continue;
            }
            var middleTiles: Array<{ var name: String; var wid: Int; }> = ([] : Array<{ var name: String; var wid: Int; }>);
            while (remainingWid > 0) {
                for (towerTile in this.towerTilesWidths) {
                    if (remainingWid < towerTile.wid) {
                        continue;
                    }
                    middleTiles.push(towerTile);
                    remainingWid -= towerTile.wid;
                    break;
                }
            }
            var shuffled: Array<{ var name: String; var wid: Int; }> = cast ArrayStd.shuffle((cast middleTiles : Array<Dynamic>), null);
            for (tile in middleTiles) {
                super.addTile(group, tile.name, cx + offsetCx, newCy, 0.0, 0.0, 0.0, 1.0, 262144, null, null, null, null, null);
                offsetCx += tile.wid;
            }
        }
        var offsetCx: Int = 0;
        offsetCy = hei - 1;
        var newCy1: Int = cy - offsetCy;
        var tileWid: Int = 2;
        super.addTile(group, "roofLeft", cx + tileWid, newCy1, 0.0, 0.0, 1.0, 1.0, 262144, null, null, null, null, null);
        remainingWid = wid - tileWid;
        offsetCx += tileWid;
        tileWid = 2;
        super.addTile(group, "roofRight", cx + wid - tileWid, newCy1, 0.0, 0.0, 0.0, 1.0, 262144, null, null, null, null, null);
        remainingWid -= tileWid;
        if (remainingWid <= 0) {
            return;
        }
        var middleTiles: Array<{ var name: String; var wid: Int; }> = ([] : Array<{ var name: String; var wid: Int; }>);
        while (remainingWid > 0) {
            for (roofTile in this.roofTilesWidths) {
                if (remainingWid < roofTile.wid) {
                    continue;
                }
                middleTiles.push(roofTile);
                remainingWid -= roofTile.wid;
                break;
            }
        }
        var shuffled: Array<{ var name: String; var wid: Int; }> = cast ArrayStd.shuffle((cast middleTiles : Array<Dynamic>), null);
            for (tile in middleTiles) {
            super.addTile(group, tile.name, cx + offsetCx, newCy1, 0.0, 0.0, 0.0, 1.0, 262144, null, null, null, null, null);
            offsetCx += tile.wid;
        }
    }

    public function addCustomParallaxElement(name: String, posX: Int, posY: Int, speedX: Float, speedY: Float): { var posX: Int; var posY: Int; var speedX: Float; var speedY: Float; var sprite: HSprite; } {
        var levelSlib: SpriteLib = this.level.slib;
        var rtChooser:Int->Int = null;
        var rtParent:Null<h2d.Object> = null;
        var rtFirst = 0;
        if (name == null || rtFirst < 0 || !levelSlib.groups.exists(name) || (levelSlib.groups.get(name) : LibGroup).frames.length <= rtFirst) {
            throw "Unknown group " + name;
        }
        var currentGroup: LibGroup = (name == null ? levelSlib.currentGroup : levelSlib.groups.get(name));
        var n: Null<Int> = (rtChooser == null ? Std.random : rtChooser)(currentGroup.frames.length);
        var rtSmooth:Null<Bool> = null;
        if (n == null) {
            n = 0;
        }
        var sprite: HSprite = new HSprite(levelSlib, name, n);
        if (rtParent != null) {
            rtParent.addChild(sprite);
        }
        var spritePivot: SpritePivot = sprite.pivot;
        spritePivot.centerFactorX = 0.0;
        spritePivot.centerFactorY = 0.0;
        spritePivot.usingFactor = true;
        spritePivot.isUndefined = false;
        if (rtSmooth != null) {
            sprite.smooth = rtSmooth;
        }
        sprite.x = posX;
        sprite.y = posY;
        var element: { var posX: Int; var posY: Int; var speedX: Float; var speedY: Float; var sprite: HSprite; } = { sprite: sprite, posX: posX, posY: posY, speedX: speedX, speedY: speedY };
        this.customParallaxElements.push(element);
        this.level.scroller.addChildAt(sprite, Const.DP_BACKGROUND);
        return element;
    }

    public function moveHauntedArmorsToAlcoves(): Void {
        var hauntedArmors: Array<en.mob.HauntedArmor> = pr.Level.inlineL41(this.level.entitiesByClass, 62075);
        for (e in hauntedArmors) {
            var closestX: Float;
            closestX = (e.cx + e.xr) * 24.0;
            var closestY: Float;
            closestY = (e.cy + e.yr) * 24.0;
            var smallestDist: Float;
            smallestDist = 99999.0;
            var closestAlcoveIndex: Int;
            closestAlcoveIndex = 0;
            var alcovePositionsLength: Int;
            alcovePositionsLength = this.alcovePositions.length;
            for (i in 0...alcovePositionsLength) {
                var alcovePos: { var x: Float; var y: Float; };
                alcovePos = this.alcovePositions[i];
                var alcovePosX: Float;
                alcovePosX = alcovePos.x;
                var alcovePosY: Float;
                alcovePosY = alcovePos.y;
                var value: Float;
                value = (e.cx + e.xr) * 24.0;
                var value2: Float;
                value2 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                var dist: Float;
                dist = Math.sqrt((value - alcovePosX) * (value - alcovePosX) + (value2 - alcovePosY) * (value2 - alcovePosY));
                if (dist < smallestDist) {
                    smallestDist = dist;
                    closestX = alcovePos.x;
                    closestY = alcovePos.y;
                    closestAlcoveIndex = i;
                }
            }
            e.setPosPixel(closestX, closestY - 1.0);
            this.alcovePositions.splice(closestAlcoveIndex, 1);
        }
    }

    public override function getParallaxScrollMaxY(inf: Rows.LevelParallaxRow): Null<Int> {
        return this.maxParallaxY;
    }

    public function getGeometryGroupFromLayer(layer: String): StaticGeometryGroup {
        var group: StaticGeometryGroup;
        if (layer == null) {
            group = this.groupBackProps;
        } else {
            group = switch (layer) {
                case "BackgroundFar": this.groupBackWalls;
                case "BackgroundNear": this.groupBackWalls;
                case "MainAction": this.groupMainPropsTop;
                case "MainBack": this.groupBackProps;
                case "MainBackProps": this.groupBackWallProps;
                case "MainBackWalls": this.groupBackWalls;
                case "MainFrontWalls": this.groupFrontWalls;
                case "MainFrontWallsFX": this.groupFrontWallProps;
                case "MainProps": this.groupMainProps;
                default: this.groupBackProps;
            }
        }
        return group;
    }
}

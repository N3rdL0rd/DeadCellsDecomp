// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.Room;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;

class CastleAlchemy extends Castle {
    public var smokes: Array<{ var roomWidth: Int; var roomX: Int; var shelf: { var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; }; var speed: Float; var sprites: Array<DynElem>; var width: Int; }>;
    public var shelvesScroll: Array<{ var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; }>;

    public function new(p: pr.Level, m: LevelMap, biome: String) {
        this.shelvesScroll = ([] : Array<{ var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; }>);
        this.smokes = ([] : Array<{ var roomWidth: Int; var roomX: Int; var shelf: { var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; }; var speed: Float; var sprites: Array<DynElem>; var width: Int; }>);
        super(p, m, biome);
        this.fxTorch = "fxTorchRed";
    }

    public override function decorateRoom(r: Room): Void {
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "LandmarkAlchemy" && this.landmarksActivated) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var rX: Int;
                rX = r.x;
                var rY: Int;
                rY = r.y;
                var rWid: Int;
                rWid = r.wid;
                for (i in 0...r.hei) {
                    for (i2 in 0...rWid) {
                        var n: Int;
                        n = rX + i2;
                        var n2: Int;
                        n2 = rY + i;
                        lmap2.decoGrid[n + n2 * lmap2.wid] = (lmap2.decoGrid[n + n2 * lmap2.wid] : Int) | 32;
                    }
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var n3: Int;
                n3 = r.x + m.cx;
                var n4: Int;
                n4 = r.y + m.cy;
                var mWidth: Int;
                mWidth = m.width;
                for (i3 in 0...m.height) {
                    for (i4 in 0...mWidth) {
                        var n5: Int;
                        n5 = n3 + i4 + (n4 + i3) * lmap3.wid;
                        var decoGrid: Array<Int>;
                        decoGrid = lmap3.decoGrid;
                        var flag: Int = 32;
                        decoGrid[n5] = (decoGrid[n5] : Int) & ~flag;
                    }
                }
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var n6: Int;
                n6 = r.x + m.cx;
                var n7: Int;
                n7 = r.y + m.cy;
                var mWidth2: Int;
                mWidth2 = m.width;
                for (i5 in 0...m.height) {
                    for (i6 in 0...mWidth2) {
                        var n8: Int;
                        n8 = n6 + i6;
                        var n9: Int;
                        n9 = n7 + i5;
                        lmap4.decoGrid[n8 + n9 * lmap4.wid] = (lmap4.decoGrid[n8 + n9 * lmap4.wid] : Int) | 18;
                    }
                }
                this.createHoles(r, false, true);
            } else {
                if (m.customId == "RockStampL" && this.landmarksActivated) {
                    for (x in m.cx...m.cx + m.width) {
                        for (y in m.cy...m.cy + m.height) {
                            this.addTile(this.groupBackWallProps, "rockStamp", Std.int(x + r.x), Std.int(y + r.y), 1.0, 0.0, 1.0, 0.0, 262144, null, null, null, null, null);
                        }
                    }
                } else {
                    if (m.customId == "RockStampR" && this.landmarksActivated) {
                        var n10: Int;
                        n10 = m.cx + m.width;
                        for (x in m.cx...n10) {
                            var n11: Int;
                            n11 = m.cy + m.height;
                            for (y in m.cy...n11) {
                                this.addTile(this.groupBackWallProps, "rockStamp", Std.int(x + r.x), Std.int(y + r.y), 0.0, 0.0, 0.0, 0.0, 262144, null, null, null, null, null);
                            }
                        }
                    }
                }
            }
        }
        super.decorateRoom(r);
    }

    public override function getSpecificJunkName(): String {
        return "flask";
    }

    public override function getSpecificJunkGlowName(): String {
        return "flaskGlow";
    }

    public override function addHoleBackground(room: Room, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        super.addHoleBackground(room, xmin, xmax, ymin, ymax);
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var e: h2d.Bitmap = new h2d.Bitmap(this.level.slib.getTile("parallaxBg"), p);
        e.y = -1.0;
        var pVwid: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        e.scaleX = ((pBounds.xMax - pBounds.xMin - pVwid) * p.scrollX + pVwid) / e.tile.width;
        var pVhei: Float = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        e.scaleY = ((pBounds2.yMax - pBounds2.yMin - pVhei) * p.scrollY + pVhei) / e.tile.height;
        var roomWidth: Int = (xmax - xmin) * 24;
        var roomHeight: Int = room.hei * 24;
        var roomX: Int = xmin * 24;
        var roomY: Int = ymax * 24;
        var tile: h2d.Tile = null;
        var sprite: Dynamic = null;
        var name: String = null;
        var smokeSpeeds: Array<Int> = [4, 6, 8, 10, 12, 14, 16];
        var smokeLayers: Array<Bool> = [false, false, false, false, true, true, true];
        var movementRatio: Float = 0.5;
        var layerCount: Int = 7;
        var smokeLayerID: Int = layerCount - 1;
        for (i in 0...layerCount) {
            var maxDelta = Std.int(movementRatio * roomWidth * (layerCount - 1 - i) / layerCount);
            name = "parallaxMonster" + (layerCount - 1 - i) + "Left";
            tile = this.level.slib.getTile(name);
            this.addShelvesScroller(Std.int(roomX + roomWidth * 0.5 - tile.width + 20.0 - (i + 1) * 20), Std.int(roomY - tile.height), maxDelta, name, roomX, roomWidth);
            name = "parallaxMonster" + (layerCount - 1 - i) + "Right";
            tile = this.level.slib.getTile(name);
            var shelf = this.addShelvesScroller(Std.int(roomX + roomWidth * 0.5 - 20.0 + (i + 1) * 20), Std.int(roomY - tile.height), maxDelta, name, roomX, roomWidth);
            if (smokeLayers[i]) {
                name = "parallaxMonsterSmoke" + smokeLayerID;
                tile = this.level.slib.getTile(name);
                var count = Math.ceil(roomWidth / tile.width) + 1;
                var array: Array<HSprite> = ([] : Array<HSprite>);
                var count2: Int = count;
                for (j in 0...count) {
                    var smoke: { var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; };
                    smoke = this.addShelvesScroller(Std.int(roomX + j * tile.width), Std.int(roomY - tile.height), 0, name, roomX, roomWidth);
                    array.push(smoke.sprite);
                }
                this.smokes.push( { speed: smokeSpeeds[i], width: tile.width, sprites: cast array, roomX: roomX, roomWidth: roomWidth, shelf: shelf });
            }
            smokeLayerID--;
        }
        var bgAddMask: h2d.Mask = new h2d.Mask(room.wid * 24, room.hei * 24, null);
        bgAddMask.x = (room.x * 24);
        bgAddMask.y = (room.y * 24);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(assetsFx2.pages[0], bgAddMask);
        hSpriteBatch.hasRotationScale = true;
        hSpriteBatch.blendMode = h2d.BlendMode.Add;
        hSpriteBatch.x = (-room.x * 24);
        hSpriteBatch.y = (-room.y) * 24;
        this.level.scroller.addChildAt(bgAddMask, Const.DP_BACKGROUND);
        var addColor: Int = -15033612;
        var assetsFx: SpriteLib = Assets.fx;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (hSpriteBatch.tile.isDisposed() && assetsFx.pages.length == 1) {
            hSpriteBatch.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var be: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx, "fxRadial", 0);
        var bePivot: SpritePivot = be.pivot;
        bePivot.centerFactorX = cast(centerFactorX, Float);
        bePivot.centerFactorY = cast(centerFactorY, Float);
        bePivot.usingFactor = true;
        bePivot.isUndefined = false;
        be.updateTile();
        be.x = (xmin + xmax) * 24 * 0.5;
        be.y = ymin * 24;
        be.scaleX = (xmax - xmin) * 24 / be.t.width;
        be.scaleY = (ymax - ymin) * 24 / be.t.height * 1.5;
        var rtChannelWeight170: Float = 1.0;
        var value: Float = (((16777215 : UInt) >>> 16) : UInt);
        var value2: Float = value + (((addColor >>> 16) : UInt) - value) * rtChannelWeight170;
        be.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
        var value3: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var value4: Float = value3 + (((addColor >>> 8 & 255) : UInt) - value3) * rtChannelWeight170;
        be.g = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
        var value5: Float = (((16777215 : UInt) & 255) : UInt);
        var value6: Float = value5 + (((addColor & 255) : UInt) - value5) * rtChannelWeight170;
        be.b = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
        var value7 = (xmax - xmin) * 4;
        var rays: Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }> = ([] : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>);
            for (i in 0...value7) {
            var assetsFx3: SpriteLib = Assets.fx;
            var centerFactorX2: Null<Float> = 0.5;
            var centerFactorY2: Null<Float> = 0.0;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            if (hSpriteBatch.tile.isDisposed() && assetsFx3.pages.length == 1) {
                hSpriteBatch.tile.setTexture(assetsFx3.pages[0].innerTex);
            }
            var be1: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx3, "fxGodray", 0);
            var be1Pivot: SpritePivot = be1.pivot;
            be1Pivot.centerFactorX = cast(centerFactorX2, Float);
            be1Pivot.centerFactorY = cast(centerFactorY2, Float);
            be1Pivot.usingFactor = true;
            be1Pivot.isUndefined = false;
            be1.updateTile();
            var rng2: Rand = this.rng;
            var seed2: Float = rng2.seed;
            var seed: Float = (seed2 * 16807.0) % 2147483647.0;
            rng2.seed = seed;
            var cx: Float = xmin + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * ((xmax : Float) - (xmin : Float));
            var rng3: Rand = this.rng;
            var seed3: Float = rng3.seed;
            var seed8: Float = (seed3 * 16807.0) % 2147483647.0;
            rng3.seed = seed8;
            var z: Float = 0.65 + ((Std.int(seed8) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
            var cy: Float = ymin - (ymax - ymin) * (1.0 - z);
            be1.x = cx * 24.0;
            be1.y = cy * 24.0;
            var rng4: Rand = this.rng;
            var seed4: Float = rng4.seed;
            var seed9: Float = (seed4 * 16807.0) % 2147483647.0;
            rng4.seed = seed9;
            be1.scaleX = (z + 0.1) * (0.5 + ((Std.int(seed9) & 1073741823) : Int) % 10007 / 10007.0 * 0.5);
            var rng5: Rand = this.rng;
            var seed5: Float = rng5.seed;
            var seed10: Float = (seed5 * 16807.0) % 2147483647.0;
            rng5.seed = seed10;
            var value8: Float = (ymax - cy) * 24.0;
            var be1T: h2d.Tile = be1.t;
            be1.scaleY = value8 / be1T.height * (0.5 + ((Std.int(seed10) & 1073741823) : Int) % 10007 / 10007.0 * 0.25);
            var rtChannelWeight233: Float = 1.0;
            var value9: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value10: Float = (((addColor >>> 16) : UInt) - value9) * rtChannelWeight233;
            var value11: Float = value9 + value10;
            be1.r = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) / 255.0;
            var value12: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value13: Float = value12 + (((addColor >>> 8 & 255) : UInt) - value12) * rtChannelWeight233;
            be1.g = Std.int((value13 > 0.0 ? value13 + 0.5 : (value13 < 0.0 ? value13 - 0.5 : 0.0))) / 255.0;
            var value14: Float = (((16777215 : UInt) & 255) : UInt);
            var value15: Float = (((addColor & 255) : UInt) - value14) * rtChannelWeight233;
            var value16: Float = value14 + value15;
            be1.b = Std.int((value16 > 0.0 ? value16 + 0.5 : (value16 < 0.0 ? value16 - 0.5 : 0.0))) / 255.0;
            var rng6: Rand = this.rng;
            var seed6: Float = rng6.seed;
            var seed11: Float = (seed6 * 16807.0) % 2147483647.0;
            rng6.seed = seed11;
            var value17: Float = ((Std.int(seed11) & 1073741823) : Int) % 10007 / 10007.0 * 6.28;
            var rng7: Rand = this.rng;
            var seed7: Float = rng7.seed;
            var seed12: Float = (seed7 * 16807.0) % 2147483647.0;
            rng7.seed = seed12;
            rays.push({ be: be1, t: value17, x: be1.x, y: be1.y, z: z, speed: 1.0 + ((Std.int(seed12) & 1073741823) : Int) % 10007 / 10007.0 });
        }
        this.godRays.push(cast { room: room, mask: bgAddMask, rays: rays });
    }

    public function addShelvesScroller(posX: Int, posY: Int, maxDelta: Int, name: String, roomX: Int, roomWidth: Int): { var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; } {
        var tile: h2d.Tile = this.level.slib.getTile(name);
        var sprite: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(this.level.slib, name, 0, null);
        if (null != null) {
            null.addChild(sprite);
        }
        var spritePivot: libs.heaps.slib.SpritePivot = sprite.pivot;
        spritePivot.centerFactorX = 0.0;
        spritePivot.centerFactorY = 0.0;
        spritePivot.usingFactor = true;
        spritePivot.isUndefined = false;
        if (null != null) {
            sprite.smooth = null;
        }
        sprite.x = posX;
        sprite.y = posY;
        var shelf: { var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: libs.heaps.slib.HSprite; var xmin: Int; var ymin: Int; } = { xmin: posX, maxDelta: maxDelta, ymin: posY, sprite: sprite, roomX: roomX, roomWidth: roomWidth, delta: (0 : Float) };
        this.shelvesScroll.push(shelf);
        this.level.scroller.addChildAt(sprite, Const.DP_BACKGROUND);
        return shelf;
    }

    public override function renderBackground(): Void {
        super.renderBackground();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var vp: Viewport = this.level.viewport;
        var delta: Float;
        var roomX: Int;
        var roomWidth: Int;
        for (e1 in this.shelvesScroll) {
            var maxDelta: Float;
            if (e1.maxDelta != 0.0) {
                var viewportHalfWidth: Float;
                viewportHalfWidth = vp.wid * 0.5;
                var viewportCenterX: Float;
                viewportCenterX = vp.x;
                var roomHalfWidth: Float;
                roomHalfWidth = e1.roomWidth * 0.5;
                var roomCenterX: Float;
                roomCenterX = e1.roomX + roomHalfWidth;
                maxDelta = roomHalfWidth + viewportHalfWidth;
                delta = viewportCenterX - roomCenterX;
                var lastPos: Float;
                lastPos = e1.sprite.x;
                var e1Sprite: HSprite;
                e1Sprite = e1.sprite;
                e1Sprite.x = e1.xmin + delta / maxDelta * e1.maxDelta * 0.5;
                e1Sprite.y = e1.ymin;
                e1.delta = lastPos - e1.sprite.x;
            }
        }
        for (smoke in this.smokes) {
            var value: Float;
            value = smoke.speed * this.tmod / 60.0 + smoke.shelf.delta;
            var width: Int;
            width = smoke.width;
            roomX = smoke.roomX;
            roomWidth = smoke.roomWidth;
            var sprite: HSprite = null;
            for (sprite_it in (cast smoke.sprites : Array<HSprite>)) {
                sprite = sprite_it;
                sprite.x = value + sprite.x;
                sprite.y = sprite.y;
            }
            for (sprite in (cast smoke.sprites : Array<HSprite>)) {
                if (sprite.x + width < roomX) {
                    var maxX: Float;
                    maxX = 0.0;
                    for (s in (cast smoke.sprites : Array<HSprite>)) {
                        if (s != sprite && maxX < s.x + width) {
                            maxX = s.x + width;
                        }
                    }
                    sprite.x = maxX;
                    sprite.y = sprite.y;
                } else {
                    if (roomX + roomWidth < sprite.x) {
                        var minX: Float;
                        minX = 2147483647.0;
                        for (s in (cast smoke.sprites : Array<HSprite>)) {
                            if (s != sprite && s.x < minX) {
                                minX = s.x;
                            }
                        }
                        sprite.x = minX - width;
                        sprite.y = sprite.y;
                    }
                }
            }
        }
        vp = this.level.viewport;
        for (gr in this.godRays) {
            var levelViewport: Viewport;
            levelViewport = this.level.viewport;
            var value2: Float;
            value2 = (gr.room.x : Int) * 24;
            var value3: Float;
            value3 = (gr.room.y : Int) * 24;
            var wid: Int;
            wid = levelViewport.wid;
            gr.mask.set_visible(!(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < value2) && !(value2 + (gr.room.wid : Int) * 24 < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < value3) && !(value3 + (gr.room.hei : Int) * 24 < levelViewport.y - (levelViewport.hei >> 1) - (cast 100)));
            if (gr.mask.visible) {
                var grRoom: Room;
                grRoom = gr.room;
                var value4: Float;
                value4 = (gr.room.x + grRoom.x + grRoom.wid) * 24 * 0.5;
                var grRoom2: Room;
                grRoom2 = gr.room;
                var value5: Float;
                value5 = (gr.room.y + grRoom2.y + grRoom2.hei) * 24 * 0.5;
                for (e in (cast gr.rays : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>)) {
                    var value6: Float;
                    value6 = Math.cos(e.t + this.ftime / 60.0 * e.speed);
                    e.be.a = (value6 + 1.0) * 0.5 * 0.1;
                    var value7: Float;
                    value7 = (vp.x - value4) * (1.0 - e.z);
                    var value8: Float;
                    value8 = (vp.y - value5) * (1.0 - e.z);
                    e.be.x = e.x + value7;
                    e.be.y = e.y + value8;
                }
            }
        }
    }

    public override function addAlcoves(zone: DecoZone, _size: Int, _postFix: String, _maxCount: Int): Void {
        if (zone.xmax - zone.xmin < 6) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("shelf" + _postFix, 0.0, 1.0, this.rng.random, null);
        var floorY: Int = zone.ymax * 24;
        var lightY: Int = floorY - 72;
        var posX: Int = zone.xmin;
        var tWidth: Int = Std.int(tile.width / 24.0);
        var tHeight: Int = Std.int(tile.height / 24.0);
        while (zone.xmax >= posX + tWidth) {
            var tileNameSuffix: String = "";
            var rng: Rand = this.rng;
            var roll: Float = rng.random(10007);
            roll /= 10007.0;
            var tileName: String;
            if (roll < 0.5) {
                tileName = "Shelf";
            } else {
                tileName = "Alcove";
                tileNameSuffix = "Small";
            }
            var levelSlib: SpriteLib = this.level.slib;
            var str: String = '${tileName.toLowerCase()}$_postFix';
            var rngRandom: ((Int) -> Int) = this.rng.random;
            var spriteFrame: Int = 0;
            if (str == null || spriteFrame < 0 || !levelSlib.groups.exists(str) || (levelSlib.groups.get(str) : LibGroup).frames.length <= spriteFrame) {
                throw "Unknown group " + str;
            }
            var currentGroup: LibGroup = (str == null ? levelSlib.currentGroup : levelSlib.groups.get(str));
            var frame: Int = (rngRandom == null ? Std.random : rngRandom)(currentGroup.frames.length);
            var px: Int = posX * 24;
            var frameTile: h2d.Tile = this.level.slib.getTile('${tileName.toLowerCase()}$_postFix', frame, 0.0, 1.0, null);
            if (this.lmap.hasZoneDecoFlag(DecoFlag.WallUsed, posX, zone.ymin, tWidth, tHeight) || this.lmap.hasZoneDecoFlag(DecoFlag.OnOneWay, posX, zone.ymin, tWidth, tHeight)) {
                posX += tWidth;
                continue;
            }
                var groupBackWallProps: StaticGeometryGroup = this.groupBackWallProps;
                groupBackWallProps.add(posX * 24, floorY, frameTile);
                {
                var lmap: LevelMap = this.lmap;
                var wallUsed: DecoFlag = DecoFlag.WallUsed;
                var y0: Int = zone.ymin;
                for (i in 0...tHeight) {
                    for (i2 in 0...tWidth) {
                        var n: Int;
                        n = y0 + i;
                        var n2: Int;
                        n2 = posX + i2 + n * lmap.wid;
                        var decoGrid: Array<Int>;
                        decoGrid = lmap.decoGrid;
                        var n3: Int;
                        n3 = 1 << Type.enumIndex(wallUsed);
                        var varrmw: Int;
                        varrmw = decoGrid[n2];
                        decoGrid[n2] = varrmw | n3;
                    }
                }
                }
                var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
                if (fxLevelCandle != null) {
                    var sbAlcovesTorches: HSpriteBatch;
                    sbAlcovesTorches = this.sbAlcovesTorches;
                    var str2: String = 'fxCandle$tileName$tileNameSuffix${_postFix}_' + frame;
                    if (sbAlcovesTorches.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                        sbAlcovesTorches.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                    }
                    var fx: HSpriteBE;
                    fx = new HSpriteBE(sbAlcovesTorches, fxLevelCandle, str2, 0);
                    var fxPivot: SpritePivot;
                    fxPivot = fx.pivot;
                    fxPivot.centerFactorX = 0.0;
                    fxPivot.centerFactorY = 0.0;
                    fxPivot.usingFactor = true;
                    fxPivot.isUndefined = false;
                    fx.updateTile();
                    if (fx._animManager == null) {
                        fx._animManager = new AnimManager(fx);
                        if (fx.batch != null) {
                            fx.batch.hasUpdate = true;
                        }
                        if (fx.onAnimManAlloc != null) {
                            fx.onAnimManAlloc(fx._animManager);
                        }
                    }
                    fx._animManager.play(str2, 99999, null);
                    var fxPivot2: SpritePivot;
                    fxPivot2 = fx.pivot;
                    fxPivot2.centerFactorX = 0.0;
                    fxPivot2.centerFactorY = 1.0;
                    fxPivot2.usingFactor = true;
                    fxPivot2.isUndefined = false;
                    fx.updateTile();
                    fx.x = px;
                    fx.y = floorY;
                    if (fx._animManager == null) {
                        fx._animManager = new AnimManager(fx);
                        if (fx.batch != null) {
                            fx.batch.hasUpdate = true;
                        }
                        if (fx.onAnimManAlloc != null) {
                            fx.onAnimManAlloc(fx._animManager);
                        }
                    }
                    var animManager: AnimManager;
                    animManager = fx._animManager;
                    if (!animManager.destroyed && animManager.stack.length > 0) {
                        var stack: Array<AnimInstance>;
                        stack = cast animManager.stack;
                        stack[animManager.stack.length - 1].speed = 0.25;
                    }
                    super.addDecoLight(px + frameTile.width * 0.5, floorY - 24, "CastleAlcoveLight");
                }
                if (tileName == "Alcove") {
                    var frame2: Null<Int>;
                    frame2 = frame;
                    var centerFactorX: Null<Float>;
                    centerFactorX = 0.0;
                    var centerFactorY: Null<Float>;
                    centerFactorY = cast 1;
                    var rtSpriteSmooth: Null<Bool> = null;
                    var rtSpriteParent: h2d.Object = null;
                    if (centerFactorY == null) {
                        centerFactorY = 0.0;
                    }
                    if (centerFactorX == null) {
                        centerFactorX = 0.0;
                    }
                    if (frame2 == null) {
                        frame2 = 0;
                    }
                    var glow: HSprite;
                    glow = new HSprite(this.level.slib, "alcoveGlow" + _postFix, frame2);
                    if (rtSpriteParent != null) {
                        rtSpriteParent.addChild(glow);
                    }
                    var glowPivot: SpritePivot;
                    glowPivot = glow.pivot;
                    glowPivot.centerFactorX = cast(centerFactorX, Float);
                    glowPivot.centerFactorY = cast(centerFactorY, Float);
                    glowPivot.usingFactor = true;
                    glowPivot.isUndefined = false;
                    if (rtSpriteSmooth != null) {
                        glow.smooth = rtSpriteSmooth;
                    }
                    glow.x = px;
                    glow.y = floorY;
                    glow.blendMode = h2d.BlendMode.Add;
                    glow.alpha = (Math.random() > 0.5 ? 0.9 : 1.0);
                    this.level.scroller.addChildAt(glow, Const.DP_ROOM_WALLS);
                    this.alcoveGlows.push(glow);
                    posX += tWidth;
                }
                if (posX + 0.5 < zone.xmax) {
                    var lightX: Float;
                    lightX = (posX + 0.5) * 24.0;
                    super.addTorch(lightX, lightY, this.torchBack);
                    posX++;
                }
        }
    }

    public override function getFloorJunkNames(): String {
        return "alchemyFloorJunk";
    }

    public override function getWallJunkNames(): String {
        return "alchemyWallJunk";
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        this.level.fx.biomeOssuary(13575390);
    }
}

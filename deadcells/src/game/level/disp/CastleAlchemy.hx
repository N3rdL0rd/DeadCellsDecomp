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
                for (var18 in 0...r.hei) {
                    for (var21 in 0...rWid) {
                        var var22: Int;
                        var22 = rX + var21;
                        var var23: Int;
                        var23 = rY + var18;
                        lmap2.decoGrid[var22 + var23 * lmap2.wid] = (lmap2.decoGrid[var22 + var23 * lmap2.wid] : Int) | 32;
                    }
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var66: Int;
                var66 = r.x + m.cx;
                var var69: Int;
                var69 = r.y + m.cy;
                var mWidth: Int;
                mWidth = m.width;
                for (var73 in 0...m.height) {
                    for (var76 in 0...mWidth) {
                        var var81: Int;
                        var81 = var66 + var76 + (var69 + var73) * lmap3.wid;
                        var decoGrid2: Array<Int>;
                        decoGrid2 = lmap3.decoGrid;
                        var flag: Int = 32;
                        decoGrid2[var81] = (decoGrid2[var81] : Int) & ~flag;
                    }
                }
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var var99: Int;
                var99 = r.x + m.cx;
                var var102: Int;
                var102 = r.y + m.cy;
                var mWidth2: Int;
                mWidth2 = m.width;
                for (var106 in 0...m.height) {
                    for (var109 in 0...mWidth2) {
                        var var110: Int;
                        var110 = var99 + var109;
                        var var111: Int;
                        var111 = var102 + var106;
                        lmap4.decoGrid[var110 + var111 * lmap4.wid] = (lmap4.decoGrid[var110 + var111 * lmap4.wid] : Int) | 18;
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
                        var var160: Int;
                        var160 = m.cx + m.width;
                        for (x in m.cx...var160) {
                            var var164: Int;
                            var164 = m.cy + m.height;
                            for (y in m.cy...var164) {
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
        e.posChanged = true;
        e.y = -1.0;
        var pVwid: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleX = ((pBounds.xMax - pBounds.xMin - pVwid) * p.scrollX + pVwid) / e.tile.width;
        var pVhei: Float = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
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
                var var51: Int = count;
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
        bgAddMask.posChanged = true;
        bgAddMask.x = (room.x * 24);
        bgAddMask.posChanged = true;
        bgAddMask.y = (room.y * 24);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(assetsFx2.pages[0], bgAddMask);
        hSpriteBatch.hasRotationScale = true;
        hSpriteBatch.blendMode = h2d.BlendMode.Add;
        hSpriteBatch.posChanged = true;
        hSpriteBatch.x = (-room.x * 24);
        hSpriteBatch.posChanged = true;
        hSpriteBatch.y = (-room.y) * 24;
        this.level.scroller.addChildAt(bgAddMask, Const.DP_BACKGROUND);
        var addColor: Int = -15033612;
        var assetsFx: SpriteLib = Assets.fx;
        var var297: Null<Float> = 0.5;
        var var299: Null<Float> = 0.5;
        if (var299 == null) {
            var299 = 0.0;
        }
        if (var297 == null) {
            var297 = 0.0;
        }
        if (hSpriteBatch.tile.isDisposed() && assetsFx.pages.length == 1) {
            hSpriteBatch.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var be: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx, "fxRadial", 0);
        var bePivot: SpritePivot = be.pivot;
        bePivot.centerFactorX = cast(var297, Float);
        bePivot.centerFactorY = cast(var299, Float);
        bePivot.usingFactor = true;
        bePivot.isUndefined = false;
        be.updateTile();
        be.x = (xmin + xmax) * 24 * 0.5;
        be.y = ymin * 24;
        be.scaleX = (xmax - xmin) * 24 / be.t.width;
        be.scaleY = (ymax - ymin) * 24 / be.t.height * 1.5;
        var rtChannelWeight170: Float = 1.0;
        var var349: Float = (((16777215 : UInt) >>> 16) : UInt);
        var var355: Float = var349 + (((addColor >>> 16) : UInt) - var349) * rtChannelWeight170;
        be.r = Std.int((var355 > 0.0 ? var355 + 0.5 : (var355 < 0.0 ? var355 - 0.5 : 0.0))) / 255.0;
        var var370: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var var377: Float = var370 + (((addColor >>> 8 & 255) : UInt) - var370) * rtChannelWeight170;
        be.g = Std.int((var377 > 0.0 ? var377 + 0.5 : (var377 < 0.0 ? var377 - 0.5 : 0.0))) / 255.0;
        var var389: Float = (((16777215 : UInt) & 255) : UInt);
        var var394: Float = var389 + (((addColor & 255) : UInt) - var389) * rtChannelWeight170;
        be.b = Std.int((var394 > 0.0 ? var394 + 0.5 : (var394 < 0.0 ? var394 - 0.5 : 0.0))) / 255.0;
        var var42 = (xmax - xmin) * 4;
        var rays: Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }> = ([] : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>);
            for (i in 0...var42) {
            var assetsFx3: SpriteLib = Assets.fx;
            var var412: Null<Float> = 0.5;
            var var414: Null<Float> = 0.0;
            if (var414 == null) {
                var414 = 0.0;
            }
            if (var412 == null) {
                var412 = 0.0;
            }
            if (hSpriteBatch.tile.isDisposed() && assetsFx3.pages.length == 1) {
                hSpriteBatch.tile.setTexture(assetsFx3.pages[0].innerTex);
            }
            var be1: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx3, "fxGodray", 0);
            var be1Pivot: SpritePivot = be1.pivot;
            be1Pivot.centerFactorX = cast(var412, Float);
            be1Pivot.centerFactorY = cast(var414, Float);
            be1Pivot.usingFactor = true;
            be1Pivot.isUndefined = false;
            be1.updateTile();
            var rng2: Rand = this.rng;
            var seed2: Float = rng2.seed;
            var var441: Float = (seed2 * 16807.0) % 2147483647.0;
            rng2.seed = var441;
            var cx: Float = xmin + ((Std.int(var441) & 1073741823) : Int) % 10007 / 10007.0 * ((xmax : Float) - (xmin : Float));
            var rng3: Rand = this.rng;
            var seed3: Float = rng3.seed;
            var var459: Float = (seed3 * 16807.0) % 2147483647.0;
            rng3.seed = var459;
            var z: Float = 0.65 + ((Std.int(var459) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
            var cy: Float = ymin - (ymax - ymin) * (1.0 - z);
            be1.x = cx * 24.0;
            be1.y = cy * 24.0;
            var rng4: Rand = this.rng;
            var seed4: Float = rng4.seed;
            var var485: Float = (seed4 * 16807.0) % 2147483647.0;
            rng4.seed = var485;
            be1.scaleX = (z + 0.1) * (0.5 + ((Std.int(var485) & 1073741823) : Int) % 10007 / 10007.0 * 0.5);
            var rng5: Rand = this.rng;
            var seed5: Float = rng5.seed;
            var var504: Float = (seed5 * 16807.0) % 2147483647.0;
            rng5.seed = var504;
            var var508: Float = (ymax - cy) * 24.0;
            var be1T: h2d.Tile = be1.t;
            be1.scaleY = var508 / be1T.height * (0.5 + ((Std.int(var504) & 1073741823) : Int) % 10007 / 10007.0 * 0.25);
            var rtChannelWeight233: Float = 1.0;
            var var529: Float = (((16777215 : UInt) >>> 16) : UInt);
            var var534: Float = (((addColor >>> 16) : UInt) - var529) * rtChannelWeight233;
            var var535: Float = var529 + var534;
            be1.r = Std.int((var535 > 0.0 ? var535 + 0.5 : (var535 < 0.0 ? var535 - 0.5 : 0.0))) / 255.0;
            var var549: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var var556: Float = var549 + (((addColor >>> 8 & 255) : UInt) - var549) * rtChannelWeight233;
            be1.g = Std.int((var556 > 0.0 ? var556 + 0.5 : (var556 < 0.0 ? var556 - 0.5 : 0.0))) / 255.0;
            var var568: Float = (((16777215 : UInt) & 255) : UInt);
            var var572: Float = (((addColor & 255) : UInt) - var568) * rtChannelWeight233;
            var var573: Float = var568 + var572;
            be1.b = Std.int((var573 > 0.0 ? var573 + 0.5 : (var573 < 0.0 ? var573 - 0.5 : 0.0))) / 255.0;
            var rng6: Rand = this.rng;
            var seed6: Float = rng6.seed;
            var var586: Float = (seed6 * 16807.0) % 2147483647.0;
            rng6.seed = var586;
            var var594: Float = ((Std.int(var586) & 1073741823) : Int) % 10007 / 10007.0 * 6.28;
            var rng7: Rand = this.rng;
            var seed7: Float = rng7.seed;
            var var601: Float = (seed7 * 16807.0) % 2147483647.0;
            rng7.seed = var601;
            rays.push({ be: be1, t: var594, x: be1.x, y: be1.y, z: z, speed: 1.0 + ((Std.int(var601) & 1073741823) : Int) % 10007 / 10007.0 });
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
        sprite.posChanged = true;
        sprite.x = posX;
        sprite.posChanged = true;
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
                e1Sprite.posChanged = true;
                e1Sprite.x = e1.xmin + delta / maxDelta * e1.maxDelta * 0.5;
                e1Sprite.posChanged = true;
                e1Sprite.y = e1.ymin;
                e1.delta = lastPos - e1.sprite.x;
            }
        }
        for (smoke in this.smokes) {
            var var73: Float;
            var73 = smoke.speed * this.tmod / 60.0 + smoke.shelf.delta;
            var width: Int;
            width = smoke.width;
            roomX = smoke.roomX;
            roomWidth = smoke.roomWidth;
            var sprite: HSprite = null;
            for (sprite_it in (cast smoke.sprites : Array<HSprite>)) {
                sprite = sprite_it;
                sprite.posChanged = true;
                var spriteX: Float;
                spriteX = sprite.x;
                sprite.x = var73 + spriteX;
                sprite.posChanged = true;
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
                    sprite.posChanged = true;
                    sprite.x = maxX;
                    sprite.posChanged = true;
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
                        sprite.posChanged = true;
                        sprite.x = minX - width;
                        sprite.posChanged = true;
                        sprite.y = sprite.y;
                    }
                }
            }
        }
        vp = this.level.viewport;
        for (gr in this.godRays) {
            var levelViewport: Viewport;
            levelViewport = this.level.viewport;
            var var131: Float;
            var131 = (gr.room.x : Int) * 24;
            var var136: Float;
            var136 = (gr.room.y : Int) * 24;
            var wid2: Int;
            wid2 = levelViewport.wid;
            gr.mask.set_visible(!(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < var131) && !(var131 + (gr.room.wid : Int) * 24 < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < var136) && !(var136 + (gr.room.hei : Int) * 24 < levelViewport.y - (levelViewport.hei >> 1) - (cast 100)));
            if (gr.mask.visible) {
                var grRoom: Room;
                grRoom = gr.room;
                var var194: Float;
                var194 = (gr.room.x + grRoom.x + grRoom.wid) * 24 * 0.5;
                var grRoom2: Room;
                grRoom2 = gr.room;
                var var205: Float;
                var205 = (gr.room.y + grRoom2.y + grRoom2.hei) * 24 * 0.5;
                for (e in (cast gr.rays : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>)) {
                    var var217: Float;
                    var217 = Math.cos(e.t + this.ftime / 60.0 * e.speed);
                    e.be.a = (var217 + 1.0) * 0.5 * 0.1;
                    var var229: Float;
                    var229 = (vp.x - var194) * (1.0 - e.z);
                    var var235: Float;
                    var235 = (vp.y - var205) * (1.0 - e.z);
                    e.be.x = e.x + var229;
                    e.be.y = e.y + var235;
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
            var rng2: Rand = this.rng;
            var var31: Float = rng2.random(10007);
            var31 /= 10007.0;
            var tileName: String;
            if (var31 < 0.5) {
                tileName = "Shelf";
            } else {
                tileName = "Alcove";
                tileNameSuffix = "Small";
            }
            var levelSlib: SpriteLib = this.level.slib;
            var var117: String = '${tileName.toLowerCase()}$_postFix';
            var rngRandom: ((Int) -> Int) = this.rng.random;
            var spriteFrame: Int = 0;
            if (var117 == null || spriteFrame < 0 || !levelSlib.groups.exists(var117) || (levelSlib.groups.get(var117) : LibGroup).frames.length <= spriteFrame) {
                throw "Unknown group " + var117;
            }
            var var124: LibGroup = (var117 == null ? levelSlib.currentGroup : levelSlib.groups.get(var117));
            var frame: Int = (rngRandom == null ? Std.random : rngRandom)(var124.frames.length);
            var px: Int = posX * 24;
            var frameTile: h2d.Tile = this.level.slib.getTile('${tileName.toLowerCase()}$_postFix', frame, 0.0, 1.0, null);
            if (this.lmap.hasZoneDecoFlag(DecoFlag.WallUsed, posX, zone.ymin, tWidth, tHeight) || this.lmap.hasZoneDecoFlag(DecoFlag.OnOneWay, posX, zone.ymin, tWidth, tHeight)) {
                posX += tWidth;
                continue;
            }
                var groupBackWallProps2: StaticGeometryGroup = this.groupBackWallProps;
                groupBackWallProps2.add(posX * 24, floorY, frameTile);
                {
                var lmap2: LevelMap = this.lmap;
                var var142: DecoFlag = DecoFlag.WallUsed;
                var y0: Int = zone.ymin;
                for (var50 in 0...tHeight) {
                    for (var56 in 0...tWidth) {
                        var var58: Int;
                        var58 = y0 + var50;
                        var var144: Int;
                        var144 = posX + var56 + var58 * lmap2.wid;
                        var decoGrid2: Array<Int>;
                        decoGrid2 = lmap2.decoGrid;
                        var var147: Int;
                        var147 = 1 << Type.enumIndex(var142);
                        var varrmw0: Int;
                        varrmw0 = decoGrid2[var144];
                        decoGrid2[var144] = varrmw0 | var147;
                    }
                }
                }
                var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
                if (fxLevelCandle != null) {
                    var sbAlcovesTorches2: HSpriteBatch;
                    sbAlcovesTorches2 = this.sbAlcovesTorches;
                    var var164: String = 'fxCandle$tileName$tileNameSuffix${_postFix}_' + frame;
                    if (sbAlcovesTorches2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                        sbAlcovesTorches2.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                    }
                    var fx: HSpriteBE;
                    fx = new HSpriteBE(sbAlcovesTorches2, fxLevelCandle, var164, 0);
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
                    fx._animManager.play(var164, 99999, null);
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
                    var var197: AnimManager;
                    var197 = fx._animManager;
                    if (!var197.destroyed && var197.stack.length > 0) {
                        var stack2: Array<AnimInstance>;
                        stack2 = cast var197.stack;
                        stack2[var197.stack.length - 1].speed = 0.25;
                    }
                    super.addDecoLight(px + frameTile.width * 0.5, floorY - 24, "CastleAlcoveLight");
                }
                if (tileName == "Alcove") {
                    var var215: Null<Int>;
                    var215 = frame;
                    var var84: Null<Float>;
                    var84 = 0.0;
                    var var85: Null<Float>;
                    var85 = cast 1;
                    var rtSpriteSmooth149: Null<Bool> = null;
                    var rtSpriteParent149: h2d.Object<Dynamic> = null;
                    if (var85 == null) {
                        var85 = 0.0;
                    }
                    if (var84 == null) {
                        var84 = 0.0;
                    }
                    if (var215 == null) {
                        var215 = 0;
                    }
                    var glow: HSprite;
                    glow = new HSprite(this.level.slib, "alcoveGlow" + _postFix, var215);
                    if (rtSpriteParent149 != null) {
                        rtSpriteParent149.addChild(glow);
                    }
                    var glowPivot: SpritePivot;
                    glowPivot = glow.pivot;
                    glowPivot.centerFactorX = cast(var84, Float);
                    glowPivot.centerFactorY = cast(var85, Float);
                    glowPivot.usingFactor = true;
                    glowPivot.isUndefined = false;
                    if (rtSpriteSmooth149 != null) {
                        glow.smooth = rtSpriteSmooth149;
                    }
                    glow.posChanged = true;
                    glow.x = px;
                    glow.posChanged = true;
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

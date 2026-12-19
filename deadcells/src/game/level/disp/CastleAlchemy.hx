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
    public var smokes: Array<{ var roomWidth: Int; var roomX: Int; var shelf: { var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; }; var speed: Float; var sprites: Array<Dynamic>; var width: Int; }>;
    public var shelvesScroll: Array<{ var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; }>;

    public function new(p: pr.Level, m: LevelMap, biome: String) {
        this.shelvesScroll = ([] : Array<{ var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; }>);
        this.smokes = ([] : Array<{ var roomWidth: Int; var roomX: Int; var shelf: { var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; }; var speed: Float; var sprites: Array<Dynamic>; var width: Int; }>);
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
                var rHei: Int;
                rHei = r.hei;
                for (var18 in 0...rHei) {
                    for (var21 in 0...rWid) {
                        var var22: Int;
                        var22 = rX + var21;
                        var var23: Int;
                        var23 = rY + var18;
                        lmap2.decoGrid[var22 + var23 * lmap2.wid] = lmap2.decoGrid[var22 + var23 * lmap2.wid] | 32;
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
                var mHeight: Int;
                mHeight = m.height;
                for (var73 in 0...mHeight) {
                    for (var76 in 0...mWidth) {
                        var var81: Int;
                        var81 = var66 + var76 + (var69 + var73) * lmap3.wid;
                        var decoGrid2: Array<Int>;
                        decoGrid2 = lmap3.decoGrid;
                        decoGrid2[var81] = decoGrid2[var81] & (32 ^ -1);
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
                var mHeight2: Int;
                mHeight2 = m.height;
                for (var106 in 0...mHeight2) {
                    for (var109 in 0...mWidth2) {
                        var var110: Int;
                        var110 = var99 + var109;
                        var var111: Int;
                        var111 = var102 + var106;
                        lmap4.decoGrid[var110 + var111 * lmap4.wid] = lmap4.decoGrid[var110 + var111 * lmap4.wid] | 18;
                    }
                }
                super.createHoles(r, false, true);
            } else {
                if (m.customId == "RockStampL" && this.landmarksActivated) {
                    var var137: Int;
                    var137 = m.cx + m.width;
                    for (x in m.cx...var137) {
                        var var141: Int;
                        var141 = m.cy + m.height;
                        for (y in m.cy...var141) {
                            super.addTile(this.groupBackWallProps, "rockStamp", Std.int(x + r.x), Std.int(y + r.y), 1.0, 0.0, 1.0, 0.0, 262144, null, null, null, null, null);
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
                                super.addTile(this.groupBackWallProps, "rockStamp", Std.int(x + r.x), Std.int(y + r.y), 0.0, 0.0, 0.0, 0.0, 262144, null, null, null, null, null);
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
        var e: h2d.Bitmap = new h2d.Bitmap(this.level.slib.getTile("parallaxBg", 0, (null : libs.heaps.slib.TileFlipMode)), p);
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
        var smokeLayers: Array<Dynamic> = [false, false, false, false, true, true, true];
        var movementRatio: Float = 0.5;
        var layerCount: Int = 7;
        var smokeLayerID: Int = layerCount - 1;
        var i: Int;
        var var42: Int;
        var var48: Int;
        for (i in 0...layerCount) {
            var var177: Float;
            var177 = movementRatio * roomWidth;
            var42 = 1;
            var var41: Int;
            var41 = layerCount - var42;
            var var182: Float;
            var182 = var177 * (var41 - i) / layerCount;
            var maxDelta: Int;
            maxDelta = Std.int(var182);
            var var44: Int;
            var44 = 1;
            var42 = layerCount - var44;
            var42 -= i;
            var var183: hl.Ref<Int>;
            var183 = new hl.Ref(var42);
            var var184: hl.Bytes;
            var184 = Native.n6267_itos(var42, var183);
            var var185: String;
            var185 = "parallaxMonster" + (@:privateAccess String.__alloc__(var184, var42));
            name = var185 + "Left";
            tile = this.level.slib.getTile(name, 0, (null : libs.heaps.slib.TileFlipMode));
            var var196: Float;
            var196 = roomX + roomWidth * 0.5;
            var42 = tile.width;
            var var197: Float;
            var197 = var42;
            var var198: Float;
            var198 = var196 - var197;
            var44 = 1;
            var42 = i + var44;
            var44 = 20;
            var42 *= var44;
            var var201: Float;
            var201 = var42;
            var42 = Std.int(var198 + 20.0 - var201);
            var48 = tile.height;
            var44 = roomY - var48;
            var var203: Float;
            var203 = var44;
            var48 = Std.int(var203);
            this.addShelvesScroller(var42, var48, maxDelta, name, roomX, roomWidth);
            var48 = 1;
            var44 = layerCount - var48;
            var44 -= i;
            var var205: hl.Ref<Int>;
            var205 = new hl.Ref(var44);
            var var206: hl.Bytes;
            var206 = Native.n6267_itos(var44, var205);
            var var208: String;
            var208 = "parallaxMonster" + (@:privateAccess String.__alloc__(var206, var44));
            name = var208 + "Right";
            tile = this.level.slib.getTile(name, 0, (null : libs.heaps.slib.TileFlipMode));
            var var220: Float;
            var220 = roomX + roomWidth * 0.5 - 20.0;
            var48 = 1;
            var44 = i + var48;
            var48 = 20;
            var44 *= var48;
            var var221: Float;
            var221 = var44;
            var44 = Std.int(var220 + var221);
            var tileHeight: Int;
            tileHeight = tile.height;
            var48 = roomY - tile.height;
            var var223: Float;
            var223 = var48;
            var shelf: { var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; };
            shelf = this.addShelvesScroller(var44, Std.int(var223), maxDelta, name, roomX, roomWidth);
            if (smokeLayers[i]) {
                var48 = smokeLayerID;
                var var230: hl.Ref<Int>;
                var230 = new hl.Ref(var48);
                var var231: hl.Bytes;
                var231 = Native.n6267_itos(var48, var230);
                name = "parallaxMonsterSmoke" + (@:privateAccess String.__alloc__(var231, var48));
                tile = this.level.slib.getTile(name, 0, (null : libs.heaps.slib.TileFlipMode));
                var48 = tile.width;
                var var241: Float;
                var241 = var48;
                var48 = Math.ceil(roomWidth / var241);
                var count: Int;
                count = var48 + 1;
                var array: Array<HSprite>;
                array = ([] : Array<HSprite>);
                var var51: Int;
                var51 = count;
                for (j in 0...count) {
                    var smoke: { var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; };
                    smoke = this.addShelvesScroller(Std.int(roomX + j * tile.width), Std.int(roomY - tile.height), 0, name, roomX, roomWidth);
                    array.push(smoke.sprite);
                }
                this.smokes.push(cast { speed: smokeSpeeds[i], width: tile.width, sprites: array, roomX: roomX, roomWidth: roomWidth, shelf: shelf });
            }
            smokeLayerID--;
        }
        var bgAddMask: h2d.Mask = new h2d.Mask(room.wid * 24, room.hei * 24, null);
        bgAddMask.posChanged = true;
        var var267: Int = room.x * 24;
        bgAddMask.x = var267;
        bgAddMask.posChanged = true;
        var var271: Int = room.y * 24;
        bgAddMask.y = var271;
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(assetsFx2.pages[0], bgAddMask);
        hSpriteBatch.hasRotationScale = true;
        hSpriteBatch.blendMode = h2d.BlendMode.Add;
        hSpriteBatch.posChanged = true;
        var var285: Int = -room.x * 24;
        hSpriteBatch.x = var285;
        hSpriteBatch.posChanged = true;
        var var289: Int = -room.y;
        hSpriteBatch.y = var289 * 24;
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
        var var349: Float = 16777215 >>> 16;
        var var355: Float = var349 + ((addColor >>> 16) - var349) * 1.0;
        be.r = Std.int((var355 > 0.0 ? var355 + 0.5 : (var355 < 0.0 ? var355 - 0.5 : 0.0))) / 255.0;
        var var370: Float = 16777215 >>> 8 & 255;
        var var377: Float = var370 + ((addColor >>> 8 & 255) - var370) * 1.0;
        be.g = Std.int((var377 > 0.0 ? var377 + 0.5 : (var377 < 0.0 ? var377 - 0.5 : 0.0))) / 255.0;
        var var389: Float = 16777215 & 255;
        var var394: Float = var389 + ((addColor & 255) - var389) * 1.0;
        be.b = Std.int((var394 > 0.0 ? var394 + 0.5 : (var394 < 0.0 ? var394 - 0.5 : 0.0))) / 255.0;
        var rays: Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }> = ([] : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>);
        i = 0;
        var42 = (xmax - xmin) * 4;
        while (i < var42) {
            i++;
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
                var tile2: h2d.Tile = hSpriteBatch.tile;
                var pages2: Array<h2d.Tile> = cast assetsFx3.pages;
                var48 = 0;
                var var426: h2d.Tile = pages2[var48];
                tile2.setTexture(var426.innerTex);
            }
            var48 = 0;
            var be1: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx3, "fxGodray", var48);
            var be1Pivot: SpritePivot = be1.pivot;
            be1Pivot.centerFactorX = cast(var412, Float);
            be1Pivot.centerFactorY = cast(var414, Float);
            be1Pivot.usingFactor = true;
            be1Pivot.isUndefined = false;
            be1.updateTile();
            var rng2: Rand = this.rng;
            var seed2: Float = rng2.seed;
            var var441: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var441;
            var cx: Float = xmin + ((Std.int(var441) & 1073741823) : Int) % 10007 / 10007.0 * (xmax - xmin);
            var rng3: Rand = this.rng;
            var seed3: Float = rng3.seed;
            var var459: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var459;
            var z: Float = 0.65 + ((Std.int(var459) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
            var cy: Float = ymin - (ymax - ymin) * (1.0 - z);
            be1.x = cx * 24.0;
            be1.y = cy * 24.0;
            var rng4: Rand = this.rng;
            var seed4: Float = rng4.seed;
            var var485: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var485;
            be1.scaleX = (z + 0.1) * (0.5 + ((Std.int(var485) & 1073741823) : Int) % 10007 / 10007.0 * 0.5);
            var rng5: Rand = this.rng;
            var seed5: Float = rng5.seed;
            var var504: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var504;
            var var508: Float = (ymax - cy) * 24.0;
            var be1T: h2d.Tile = be1.t;
            be1.scaleY = var508 / be1.t.height * (0.5 + ((Std.int(var504) & 1073741823) : Int) % 10007 / 10007.0 * 0.25);
            var var529: Float = 16777215 >>> 16;
            var var534: Float = ((addColor >>> 16) - var529) * 1.0;
            var var535: Float = var529 + var534;
            be1.r = Std.int((var529 + var534 > 0.0 ? var535 + 0.5 : (var535 < 0.0 ? var535 - 0.5 : 0.0))) / 255.0;
            var var549: Float = 16777215 >>> 8 & 255;
            var var556: Float = var549 + ((addColor >>> 8 & 255) - var549) * 1.0;
            be1.g = Std.int((var556 > 0.0 ? var556 + 0.5 : (var556 < 0.0 ? var556 - 0.5 : 0.0))) / 255.0;
            var var568: Float = 16777215 & 255;
            var var572: Float = ((addColor & 255) - var568) * 1.0;
            var var573: Float = var568 + var572;
            be1.b = Std.int((var568 + var572 > 0.0 ? var573 + 0.5 : (var573 < 0.0 ? var573 - 0.5 : 0.0))) / 255.0;
            var rng6: Rand = this.rng;
            var seed6: Float = rng6.seed;
            var var586: Float = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = var586;
            var var594: Float = ((Std.int(var586) & 1073741823) : Int) % 10007 / 10007.0;
            var rng7: Rand = this.rng;
            var seed7: Float = rng7.seed;
            var var601: Float = (rng7.seed * 16807.0) % 2147483647.0;
            rng7.seed = var601;
            var var93: { var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; } = cast {};
            var93.be = be1;
            var93.t = var594 * 6.28;
            var be1X: Float = be1.x;
            var93.x = be1.x;
            var be1Y: Float = be1.y;
            var93.y = be1.y;
            var93.z = z;
            var93.speed = 1.0 + ((Std.int(var601) & 1073741823) : Int) % 10007 / 10007.0;
            rays.push(var93);
        }
        this.godRays.push(cast { room: room, mask: bgAddMask, rays: rays });
    }

    public function addShelvesScroller(posX: Int, posY: Int, maxDelta: Int, name: String, roomX: Int, roomWidth: Int): { var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; } {
        var tile: h2d.Tile = this.level.slib.getTile(name, 0, (null : libs.heaps.slib.TileFlipMode));
        var sprite: HSprite = new HSprite(this.level.slib, name, 0, null);
        if (null != null) {
            null.addChild(sprite);
        }
        var spritePivot: SpritePivot = sprite.pivot;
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
        var shelf: { var delta: Float; var maxDelta: Int; var roomWidth: Int; var roomX: Int; var sprite: HSprite; var xmin: Int; var ymin: Int; } = { xmin: posX, maxDelta: maxDelta, ymin: posY, sprite: sprite, roomX: roomX, roomWidth: roomWidth, delta: cast 0 };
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
            var var105: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var105;
            var var31: Float = ((Std.int(var105) & 1073741823) : Int) % 10007;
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
            if (var117 == null || 0 < 0 || !levelSlib.groups.exists(var117) || (levelSlib.groups.get(var117) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + var117;
            }
            var var124: LibGroup;
            if (var117 == null) {
                var124 = levelSlib.currentGroup;
            } else {
                var124 = levelSlib.groups.get(var117);
            }
            var frame: Int = (rngRandom == null ? Std.random : rngRandom)(var124.frames.length);
            var px: Int = posX * 24;
            tile = this.level.slib.getTile('${tileName.toLowerCase()}$_postFix', frame, 0.0, 1.0, null);
            var hasZoneDecoFlag2: Bool;
            hasZoneDecoFlag2 = this.lmap.hasZoneDecoFlag(DecoFlag.WallUsed, posX, zone.ymin, tWidth, tHeight);
            var var47: Int;
            if (!hasZoneDecoFlag2 && !this.lmap.hasZoneDecoFlag(DecoFlag.OnOneWay, posX, zone.ymin, tWidth, tHeight)) {
                var groupBackWallProps2: StaticGeometryGroup = this.groupBackWallProps;
                var47 = posX * 24;
                groupBackWallProps2.add(var47, floorY, tile);
                var lmap2: LevelMap = this.lmap;
                var var142: DecoFlag = DecoFlag.WallUsed;
                var47 = zone.ymin;
                for (var50 in 0...tHeight) {
                    for (var56 in 0...tWidth) {
                        var var58: Int;
                        var58 = var47 + var50;
                        var var144: Int;
                        var144 = posX + var56 + var58 * lmap2.wid;
                        var decoGrid2: Array<Int>;
                        decoGrid2 = lmap2.decoGrid;
                        var var147: Int;
                        var147 = 1 << Type.enumIndex(var142);
                        decoGrid2[var144] = decoGrid2[var144] | var147;
                    }
                }
                var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
                if (fxLevelCandle != null) {
                    var sbAlcovesTorches2: HSpriteBatch;
                    sbAlcovesTorches2 = this.sbAlcovesTorches;
                    var var160: String;
                    var160 = 'fxCandle$tileName$tileNameSuffix${_postFix}_';
                    var47 = frame;
                    var var161: hl.Ref<Int>;
                    var161 = new hl.Ref(var47);
                    var var162: hl.Bytes;
                    var162 = Native.n6267_itos(var47, var161);
                    var var164: String;
                    var164 = var160 + (@:privateAccess String.__alloc__(var162, var47));
                    if (sbAlcovesTorches2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                        var tile2: h2d.Tile;
                        tile2 = sbAlcovesTorches2.tile;
                        var fxLevelCandlePages: Array<h2d.Tile>;
                        fxLevelCandlePages = cast fxLevelCandle.pages;
                        var47 = 0;
                        var var68: h2d.Tile;
                        var68 = fxLevelCandlePages[var47];
                        tile2.setTexture(var68.innerTex);
                    }
                    var47 = 0;
                    var fx: HSpriteBE;
                    fx = new HSpriteBE(sbAlcovesTorches2, fxLevelCandle, var164, var47);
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
                        var var48: Int;
                        var48 = var197.stack.length;
                        var48 = var197.stack.length - 1;
                        stack2[var48].speed = 0.25;
                    }
                    super.addDecoLight(px + tile.width * 0.5, floorY - 24, "CastleAlcoveLight");
                }
                if (tileName == "Alcove") {
                    var var215: Null<Int>;
                    var215 = frame;
                    var var84: Null<Float>;
                    var84 = 0.0;
                    var var85: Null<Float>;
                    var85 = cast 1;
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
                    glow = new HSprite(this.level.slib, "alcoveGlow" + _postFix, var215, null);
                    if (null != null) {
                        null.addChild(glow);
                    }
                    var glowPivot: SpritePivot;
                    glowPivot = glow.pivot;
                    glowPivot.centerFactorX = cast(var84, Float);
                    glowPivot.centerFactorY = cast(var85, Float);
                    glowPivot.usingFactor = true;
                    glowPivot.isUndefined = false;
                    if (null != null) {
                        glow.smooth = null;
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
            } else {
                var47 = posX + tWidth;
                posX = var47;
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

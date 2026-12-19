// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Room;
import level.BiomeDisp;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.tilemap.CornerType;
import shader.GlowKey;

class Prison extends BiomeDisp {
    public var godRays: Array<{ var mask: h2d.Mask; var rays: Array<DynElem>; var room: Room; }>;
    public var bigHoleBgTex: h3d.mat.Texture;
    public var bigHoleFgTex: h3d.mat.Texture;
    public var smallHoleBgTex: Array<h3d.mat.Texture>;
    public var smallHoleFgTex: Array<h3d.mat.Texture>;
    public var biome: String;
    public var bigDoorTiles: Array<{ var space: Int; var tile: String; }>;
    public var smallDoorTiles: Array<{ var space: Int; var tile: String; }>;

    public function new(p: pr.Level, map: LevelMap, biome: String) {
        this.godRays = ([] : Array<{ var mask: h2d.Mask; var rays: Array<DynElem>; var room: Room; }>);
        super(p, map, null);
        this.biome = biome;
        switch (biome) {
            case "PrisonCorrupt":
                this.bigHoleBgTex = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/prisonStartScrollerA.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                this.bigHoleFgTex = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/prisonStartScrollerB.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                var var69: hl.NativeArray<{ var space: Int; var tile: String; }> = new hl.NativeArray<{ var space: Int; var tile: String; }>(1);
                var69[0] = cast { tile: "bigDoor", space: 5 };
                this.bigDoorTiles = cast hl.types.ArrayObj.alloc(var69);
                var var76: hl.NativeArray<{ var space: Int; var tile: String; }> = new hl.NativeArray<{ var space: Int; var tile: String; }>(1);
                var76[0] = cast { tile: "smallDoor", space: 3 };
                this.smallDoorTiles = cast hl.types.ArrayObj.alloc(var76);
                this.fxTorch = "fxTorchYellow";
                this.fxCauldron = "fxTorchYellow";
                this.fxBrasero = "fxTorchYellow";
            case "PrisonDepths":
                this.bigHoleBgTex = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/prisonScrollerA.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                this.bigHoleFgTex = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/prisonScrollerB.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                var var99: hl.NativeArray<{ var space: Int; var tile: String; }> = new hl.NativeArray<{ var space: Int; var tile: String; }>(2);
                var99[0] = cast { tile: "bigDoor", space: 6 };
                var99[1] = cast { tile: "prisonBigAlcove", space: 6 };
                this.bigDoorTiles = cast hl.types.ArrayObj.alloc(var99);
                var var111: hl.NativeArray<{ var space: Int; var tile: String; }> = new hl.NativeArray<{ var space: Int; var tile: String; }>(1);
                var111[0] = cast { tile: "smallDoor", space: 4 };
                this.smallDoorTiles = cast hl.types.ArrayObj.alloc(var111);
                var toTexture4: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/archeSmallBg_0.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                var toTexture2: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/archeSmallBg_1.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                var var128: hl.NativeArray<h3d.mat.Texture> = new hl.NativeArray<h3d.mat.Texture>(3);
                var128[0] = toTexture4;
                var128[1] = toTexture2;
                var loadCache2: hxd.res.Image = (cast loader.loadCache("scroller/prison/archeSmallBg_2.png", hxd.res.Image) : hxd.res.Image);
                var128[2] = loadCache2.toTexture();
                this.smallHoleBgTex = cast hl.types.ArrayObj.alloc(var128);
                var toTexture5: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/archeSmallFg_0.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                var toTexture3: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/archeSmallFg_1.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                var loader2: hxd.res.Loader = hxd.Res.get_loader();
                var var148: hl.NativeArray<h3d.mat.Texture> = new hl.NativeArray<h3d.mat.Texture>(3);
                var148[0] = toTexture5;
                var148[1] = toTexture3;
                var loadCache3: hxd.res.Image = (cast loader2.loadCache("scroller/prison/archeSmallFg_2.png", hxd.res.Image) : hxd.res.Image);
                var148[2] = loadCache3.toTexture();
                this.smallHoleFgTex = cast hl.types.ArrayObj.alloc(var148);
                this.fxTorch = "fxTorchTurquoise";
                this.fxCauldron = "fxTorchYellow";
                this.fxBrasero = "fxTorchYellow";
            case "PrisonStart", "SkinningBiome":
                Assets.loadAtlas(DynamicLoadAtlas.CustomHead);
                Assets.loadAtlas(DynamicLoadAtlas.FxBuer);
                Assets.loadAtlas(DynamicLoadAtlas.FxGoldGorger);
                Assets.loadAtlas(DynamicLoadAtlas.FxMedusa);
                Assets.loadAtlas(DynamicLoadAtlas.FxTick);
                Assets.loadAtlas(DynamicLoadAtlas.FxLibrarian);
                this.bigHoleBgTex = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/prisonStartScrollerA.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                this.bigHoleFgTex = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/prisonStartScrollerB.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                var var179: hl.NativeArray<{ var space: Int; var tile: String; }> = new hl.NativeArray<{ var space: Int; var tile: String; }>(1);
                var179[0] = cast { tile: "bigDoor", space: 5 };
                this.bigDoorTiles = cast hl.types.ArrayObj.alloc(var179);
                var var187: hl.NativeArray<{ var space: Int; var tile: String; }> = new hl.NativeArray<{ var space: Int; var tile: String; }>(1);
                var187[0] = cast { tile: "smallDoor", space: 3 };
                this.smallDoorTiles = cast hl.types.ArrayObj.alloc(var187);
                this.fxTorch = "fxTorchTurquoise";
                this.fxCauldron = "fxTorchYellow";
                this.fxBrasero = "fxTorchYellow";
            default:
                throw "unhandled biome";
        }
        var var198: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var198[0] = cast { inner: 13466880, outer: 5515264 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var198);
        this.groupBackWallProps.addShader(new GlowKey(colorsData));
        if (biome == "PrisonCorrupt") {
            var var204: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var204[0] = cast { inner: 13466880, outer: 5515264, animationTextureMask: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture() };
            colorsData = cast hl.types.ArrayObj.alloc(var204);
            this.groupMainProps.addShader(new GlowKey(colorsData));
        }
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.8;
        var threshold: Float = 0.66;
        var flags: Int = 16777216;
        var var56: Int = this.lmap.hei >> 1;
        for (y in 0...var56) {
            var var58: Int;
            var58 = this.lmap.wid >> 1;
            for (x in 0...var58) {
                var cx: Int;
                cx = x << 1;
                var cy: Int;
                cy = y << 1;
                var v: Float;
                v = 1.0 - Math.pow((this.lmap.blurredCols[cx + cy * this.lmap.wid] - 0.5) * 2.0, 1.5);
                if (v <= 0.1) {
                    continue;
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var100: Bool;
                if (cx < 0 || cx >= lmap3.wid || cy < 0 || cy >= lmap3.hei || lmap3.collisions[cx + cy * lmap3.wid] & 225 == 1) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var100 = !(cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei && lmap2.collisions[cx + cy * lmap2.wid] & 64 != 0);
                } else {
                    var100 = false;
                }
                var var27: Bool;
                if (var100) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var27 = cx + 1 < 0 || cx + 1 >= lmap4.wid || cy < 0 || cy >= lmap4.hei || lmap4.collisions[cx + 1 + cy * lmap4.wid] & 225 == 1;
                } else {
                    var27 = false;
                }
                var var138: Bool;
                if (var27) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var138 = !(cx + 1 >= 0 && cx + 1 < lmap5.wid && cy >= 0 && cy < lmap5.hei && lmap5.collisions[cx + 1 + cy * lmap5.wid] & 64 != 0);
                } else {
                    var138 = false;
                }
                var var30: Bool;
                if (var138) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var30 = cx < 0 || cx >= lmap6.wid || cy + 1 < 0 || cy + 1 >= lmap6.hei || lmap6.collisions[cx + (cy + 1) * lmap6.wid] & 225 == 1;
                } else {
                    var30 = false;
                }
                var var177: Bool;
                if (var30) {
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var177 = !(cx >= 0 && cx < lmap7.wid && cy + 1 >= 0 && cy + 1 < lmap7.hei && lmap7.collisions[cx + (cy + 1) * lmap7.wid] & 64 != 0);
                } else {
                    var177 = false;
                }
                var var32: Bool;
                if (var177) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var var180: Int;
                    var180 = cx + 1;
                    var32 = var180 < 0 || var180 >= lmap8.wid || cy + 1 < 0 || cy + 1 >= lmap8.hei || lmap8.collisions[var180 + (cy + 1) * lmap8.wid] & 225 == 1;
                } else {
                    var32 = false;
                }
                var var219: Bool;
                if (var32) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    var var200: Int;
                    var200 = cx + 1;
                    var219 = !(var200 >= 0 && var200 < lmap9.wid && cy + 1 >= 0 && cy + 1 < lmap9.hei && lmap9.collisions[var200 + (cy + 1) * lmap9.wid] & 64 != 0);
                } else {
                    var219 = false;
                }
                if (var219 && threshold < (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.5) {
                    var t: h2d.Tile;
                    t = this.level.slib.getTileRandom("stoneStamp", cast 0, cast 0, this.rng.random, null);
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var235: Float;
                    var235 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var235;
                    if (((Std.int(var235) & 1073741823) : Int) % 2 == 0) {
                        t.flipX();
                        t.dx = -Std.int(0.0 * t.width);
                        t.dy = -Std.int(0.0 * t.height);
                    }
                    super.addPixelTile(this.groupFrontWallProps, t, cx * 24, cy * 24, flags, flags, null, null, null, null);
                }
            }
        }
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        if (r.rType == "TubeEntrance") {
            var spawn: Marker = r.getMarker("TubeSpawn", null);
            var ceil: Int = this.lmap.getCeilY(r.x + spawn.cx, r.y + spawn.cy, null, null);
            super.addTile(this.groupFrontWalls, "spawnerRoof", r.x + spawn.cx, ceil, 0.5, cast 0, 0.5, cast 0, null, null, null, null, null, null);
            super.addTile(this.groupMainProps, "spawnerRoofDeco", r.x + spawn.cx, ceil, 0.5, cast 0, 0.5, cast 0, null, null, null, null, null, null);
        }
        if (r.rType == "FlaskRoom") {
            var up: Marker = r.getMarker("FlaskAlcove", null, false);
            if (up != null) {
                var var120: Int;
                var120 = (r.x + up.cx) * 24;
                var gy: Int;
                gy = (r.y + up.cy) * 24 - 2;
                super.addPixelTile(this.groupFrontWallProps, this.level.slib.getTile("groundCells", 0, 0.5, 0.0, null), var120, gy, 16777216, null, null, null, null, null);
                var var134: Null<Float>;
                var134 = 0.5;
                var var135: Null<Float>;
                var135 = 0.0;
                if (var135 == null) {
                    var135 = 0.0;
                }
                if (var134 == null) {
                    var134 = 0.0;
                }
                var fx: HSprite;
                fx = new HSprite(this.level.slib, "groundCellsAdd", 0, null);
                if (null != null) {
                    null.addChild(fx);
                }
                var fxPivot: SpritePivot;
                fxPivot = fx.pivot;
                fxPivot.centerFactorX = cast(var134, Float);
                fxPivot.centerFactorY = cast(var135, Float);
                fxPivot.usingFactor = true;
                fxPivot.isUndefined = false;
                if (null != null) {
                    fx.smooth = null;
                }
                fx.blendMode = h2d.BlendMode.Add;
                this.level.scroller.addChildAt(fx, Const.DP_FOREGROUND_FX);
                fx.posChanged = true;
                fx.x = var120;
                fx.posChanged = true;
                fx.y = gy;
                super.addCauldronBrasero(Std.int((r.x + up.cx - 8) * 24), (r.y + up.cy + 1) * 24, true, null);
                super.addCauldronBrasero(Std.int((r.x + up.cx + 9) * 24), (r.y + up.cy + 1) * 24, true, null);
            }
        }
        var var183: Bool;
        if (r.rTemplate == "GardenerCorridor" && pr.Game.ME != null && pr.Game.ME.user != null) {
            var userStory: tool.StoryManager = pr.Game.ME.user.story;
            var var179: Null<Int>;
            if (userStory.counters.exists("greenhouseReached")) {
                var179 = userStory.counters.get("greenhouseReached");
            } else {
                var179 = 0;
            }
            var183 = var179 == 1;
        } else {
            var183 = false;
        }
        if (var183 && pr.Game.ME.user.itemMeta.hasRevealedItem("RoyalGardener")) {
            var marker: Marker = r.getMarker("CustomDeco", "gardenerGoneTrace");
            if (marker != null) {
                var var196: Int;
                var196 = (r.x + marker.cx) * 24;
                var var200: Int;
                var200 = (r.y + marker.cy + 1) * 24;
                var tile: h2d.Tile;
                tile = this.level.slib.getTile("gardenerGonePathSprite", 0, 0.0, 1.0, null);
                super.addPixelTile(this.groupMainProps, tile, var196, var200, 786432, null, null, null, null, null);
            }
        }
        var var219: Int = r.x + r.wid;
        for (cx in r.x...var219) {
            var var221: Int;
            var221 = r.y + r.hei;
            for (cy in r.y...var221) {
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var df: Int;
                if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                    df = lmap5.decoGrid[cx + cy * lmap5.wid];
                } else {
                    df = 0;
                }
                if (df & 512 != 0 && df & 49152 != 0 && df & 2097152 == 0) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var var248: Int;
                    if (cx - 1 >= 0 && cx - 1 < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                        var248 = lmap2.decoGrid[cx - 1 + cy * lmap2.wid];
                    } else {
                        var248 = 0;
                    }
                    var hasLeftSpace: Bool;
                    if (var248 & 512 != 0) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var var265: Int;
                        if (cx - 1 >= 0 && cx - 1 < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                            var265 = lmap3.decoGrid[cx - 1 + cy * lmap3.wid];
                        } else {
                            var265 = 0;
                        }
                        hasLeftSpace = var265 & 131072 == 0;
                    } else {
                        hasLeftSpace = false;
                    }
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var var285: Int;
                    if (cx + 1 >= 0 && cx + 1 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                        var285 = lmap6.decoGrid[cx + 1 + cy * lmap6.wid];
                    } else {
                        var285 = 0;
                    }
                    var hasRightSpace: Bool;
                    if (var285 & 512 != 0) {
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        var var302: Int;
                        if (cx + 1 >= 0 && cx + 1 < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                            var302 = lmap4.decoGrid[cx + 1 + cy * lmap4.wid];
                        } else {
                            var302 = 0;
                        }
                        hasRightSpace = var302 & 131072 == 0;
                    } else {
                        hasRightSpace = false;
                    }
                    if (!hasLeftSpace && !hasRightSpace) {
                        continue;
                    }
                    var var324: Int;
                    if (hasLeftSpace && hasRightSpace) {
                        var rng2: Rand;
                        rng2 = this.rng;
                        var var314: Float;
                        var314 = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var314;
                        var324 = ((Std.int(var314) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        var324 = (hasLeftSpace ? -1 : 1);
                    }
                    var px: Float;
                    px = cx + var324 + 0.5;
                    px *= 24.0;
                    var py: Int;
                    py = (cy + 1) * 24;
                    var mdist: Int;
                    mdist = 96;
                    mdist *= mdist;
                    var skip: Bool;
                    skip = false;
                    for (p in this.lightPoints) {
                        var pCx: Float;
                        pCx = p.cx;
                        var pCy: Float;
                        pCy = p.cy;
                        if ((pCx - px) * (pCx - px) + (pCy - py) * (pCy - py) < mdist) {
                            skip = true;
                            break;
                        }
                    }
                    if (skip) {
                        continue;
                    }
                    var lp: tool.CPoint;
                    lp = new tool.CPoint(Std.int(px), py);
                    var rng3: Rand;
                    rng3 = this.rng;
                    var var353: Float;
                    var353 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var353;
                    if (((Std.int(var353) & 1073741823) : Int) % 2 > 0 && this.biome == "PrisonDepths") {
                        this.addMushroom(lp.cx, lp.cy);
                    } else {
                        super.addCandle(lp.cx, lp.cy);
                    }
                    this.lightPoints.push(lp);
                }
            }
        }
        if (this.biome != "PrisonStart" && this.biome != "PrisonCorrupt") {
            this.createHoles(r, true);
        }
    }

    public override function createHoles(r: Room, stamps: Bool, forceHoles: Bool = false, addBackground: Bool = true): Void {
        if (this.biome != "PrisonDepths") {
            if (++this.holeCpt % 2 != 0) {
                return;
            }
        }
        super.createHoles(r, stamps, forceHoles, addBackground);
    }

    public override function createHoleGrid(r: Room, rGrid: Array<Bool>): Array<Bool> {
        var nholes: Int = (this.biome == "PrisonDepths" ? 8 : 5);
        return this.holeGen.build(r.wid, r.hei, 0.02, nholes, this.level.map.seed + r.id, rGrid);
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        if (z.flags & 16 == 0 && z.hasGround && z.xmax - z.xmin >= 3) {
            if (z.xmax - z.xmin < z.ymax - z.ymin && z.xmax - z.xmin < 6 && z.ymax - z.ymin < 12) {
                var rng2: Rand;
                rng2 = this.rng;
                var var52: Float;
                var52 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var52;
                if (((Std.int(var52) & 1073741823) : Int) % 2 * 2 - 1 > 0) {
                    this.addShelves(z);
                }
            } else {
                var big: Bool;
                big = z.ymax - z.ymin > 4 && z.xmax - z.xmin > 6;
                if (big) {
                    if (this.smallHoleBgTex != null && z.xmax - z.xmin < 12 && this.smallHoleBgTex.length > 0) {
                        this.addSmallArch(z);
                    } else {
                        this.addBigDoors(z);
                    }
                } else {
                    if (z.ymax - z.ymin > 2) {
                        this.addSmallDoors(z);
                    }
                }
            }
        } else {
            if (!z.hasGround && z.xmax - z.xmin < z.ymax - z.ymin && z.ymax - z.ymin > 2 && z.xmax - z.xmin >= 2) {
                var var10: Bool;
                if (z.hasCeiling && z.flags & 262144 == 0) {
                    if (z.flags & 16 == 0) {
                        var rng3: Rand;
                        rng3 = this.rng;
                        var var111: Float;
                        var111 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = var111;
                        var10 = ((Std.int(var111) & 1073741823) : Int) % 10007 / 10007.0 < 0.75;
                    } else {
                        var10 = true;
                    }
                } else {
                    var10 = false;
                }
                if (var10) {
                    var n: Int;
                    n = z.xmax - z.xmin - 1;
                    if (n == 0) {
                        n = 1;
                    }
                    var dx: Float;
                    dx = (z.xmax - z.xmin) * 24 / (n + 1);
                    var dy: Float;
                    dy = (z.ymax - z.ymin) * 24 / (n + 1);
                    var var13: Array<Int>;
                    var13 = ([] : Array<Int>);
                    for (i in 0...n) {
                        var rng4: Rand;
                        rng4 = this.rng;
                        var seed2: Float;
                        seed2 = rng4.seed;
                        var var153: Float;
                        var153 = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = var153;
                        var13.push(Std.int((i + 1) * dy + ((Std.int(var153) & 1073741823) : Int) % 10007 / 10007.0 * 24.0));
                    }
                    var heights: Array<Int>;
                    heights = var13;
                    Lib.shuffleArray((cast heights : Array<Dynamic>), this.rng.random);
                    for (i in 0...n) {
                        var px: Int;
                        px = Std.int(z.xmin * 24 + dx * (i + 1));
                        this.addSuspendedCage(px, z.ymin * 24, cast(heights.pop(), Int));
                    }
                } else {
                    if (z.flags & 16 == 0) {
                        this.addWindows(z);
                    }
                }
            }
        }
    }

    public function addBigDoors(z: DecoZone): Void {
        var r: Room = z.rooms[0];
        if (r == null) {
            return;
        }
        var d: { var space: Int; var tile: String; } = (r.rType == "Boss" ? { tile: "alcovePillar", space: 8 } : this.rng.arrayPick((cast this.bigDoorTiles : Array<Dynamic>)));
        var ndoors: Int = Std.int((z.xmax - z.xmin) / d.space);
        if (ndoors == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTile(d.tile, 0, 0.5, 1.0, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - ndoors * tile.width) / (ndoors + 1);
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 72;
        for (i in 0...ndoors) {
            tile = this.level.slib.getTileRandom(d.tile, 0.5, 1.0, this.rng.random, null);
            var var35: Float;
            var35 = z.xmin * 24;
            var tileWidth: Int;
            tileWidth = tile.width;
            var var37: Float;
            var37 = margin + tile.width;
            var37 *= i + 1;
            var tileWidth2: Int;
            tileWidth2 = tile.width;
            var doorX: Int;
            doorX = Std.int(var35 + var37 - (tile.width >> 1));
            super.addPixelTile(this.groupBackWallProps, tile, doorX, floorY, 262144, null, null, null, null, null);
            var var51: Bool;
            if (d.tile == "prisonBigAlcove") {
                var rng2: Rand;
                rng2 = this.rng;
                var levelSlib: SpriteLib;
                levelSlib = this.level.slib;
                if (0 < 0 || !levelSlib.groups.exists("railing") || (levelSlib.groups.get("railing") : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + "railing";
                }
                var groups2: haxe.ds.StringMap<LibGroup>;
                groups2 = levelSlib.groups;
                var get2: Dynamic;
                get2 = levelSlib.groups.get("railing");
                var var116: LibGroup;
                var116 = get2;
                var frames2: Array<Dynamic>;
                frames2 = var116.frames;
                var framesLength: Int;
                framesLength = var116.frames.length;
                var37 = rng2.seed;
                var37 = rng2.seed * 16807.0;
                var37 %= 2147483647.0;
                rng2.seed = var37;
                var51 = ((Std.int(var37) & 1073741823) : Int) % ((framesLength + 1) : Int) > 0;
            } else {
                var51 = false;
            }
            if (var51) {
                var rt: h2d.Tile;
                rt = this.level.slib.getTileRandom("railing", 0.5, 1.0, this.rng.random, null);
                super.addPixelTile(this.groupBackWallProps, rt, doorX, floorY, null, null, null, null, null, null);
            }
            if (r.rType == "Boss") {
                if (i < ndoors - 1) {
                    var px: Int;
                    px = doorX + (Std.int(tile.width + margin) >> 1);
                    super.addBrasero(px, floorY);
                    this.addBanner(px, floorY - 240, 144);
                }
                super.addLantern(doorX, lightY - 96);
            } else {
                var lightX: Int;
                if (i < ndoors - 1) {
                    lightX = doorX + (Std.int(tile.width + margin) >> 1);
                    this.addWallLight(r, lightX, lightY);
                }
                if (ndoors == 1) {
                    var var184: Int;
                    var184 = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                    var rng3: Rand;
                    rng3 = this.rng;
                    var var190: Float;
                    var190 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var190;
                    lightX = doorX + var184 * (((Std.int(var190) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                    this.addWallLight(r, lightX, lightY);
                }
            }
        }
    }

    public function addSmallDoors(z: DecoZone): Void {
        var d: { var space: Int; var tile: String; } = this.rng.arrayPick((cast this.smallDoorTiles : Array<Dynamic>));
        var ndoors: Int = Std.int((z.xmax - z.xmin) / d.space);
        if (ndoors == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTile(d.tile, 0, 0.5, 1.0, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - ndoors * tile.width) / (ndoors + 1);
        var floorY: Int = z.ymax * 24;
        for (i in 0...ndoors) {
            var doorX: Int;
            doorX = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            super.addPixelTile(this.groupBackWallProps, tile, doorX, floorY, 262144, null, null, null, null, null);
        }
    }

    public function addShelves(z: DecoZone): Void {
        var var3: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(2);
        var3[0] = this.level.slib.getTile("shelf", 0, (null : libs.heaps.slib.TileFlipMode));
        var3[1] = this.level.slib.getTile("shelf", 1, (null : libs.heaps.slib.TileFlipMode));
        var tiles: Array<h2d.Tile> = cast hl.types.ArrayObj.alloc(var3);
        var twid: Float = 0.0;
        var thei: Float = 0.0;
        for (t in tiles) {
            t.dx = -Std.int(0.5 * t.width);
            t.dy = -Std.int(0.5 * t.height);
            if (twid < t.width) {
                twid = t.width;
            }
            if (thei < t.height) {
                thei = t.height;
            }
        }
        twid *= 1.25;
        var nh: Int = Math.floor((z.xmax - z.xmin) * 24 / twid);
        var nv: Int = Math.floor(((z.ymax - z.ymin) * 24 - thei * 2.0) / thei);
        if (nh == 0) {
            nh = 1;
        }
        if (nv == 0) {
            nv = 1;
        }
        twid = (z.xmax - z.xmin) * 24 / nh;
        var var109: Float = (z.ymax - z.ymin) * 24 - thei * 2.0;
        thei = var109 / nv;
        for (i in 0...nh) {
            for (j in 0...nv) {
                var groupBackWallProps2: StaticGeometryGroup;
                groupBackWallProps2 = this.groupBackWallProps;
                var rng2: Rand;
                rng2 = this.rng;
                var tilesLength: Int;
                tilesLength = tiles.length;
                var seed2: Float;
                seed2 = rng2.seed;
                var var118: Float;
                var118 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var118;
                super.addPixelTile(groupBackWallProps2, tiles[((Std.int(var118) & 1073741823) : Int) % tilesLength], Std.int(z.xmin * 24 + (i + 0.5) * twid), Std.int(z.ymin * 24 + (j + 1.5) * thei), 262144, 262144, null, null, null, null);
            }
        }
    }

    public function addBanner(px: Float, py: Float, phei: Int): Void {
        var px1: Int = Std.int(px);
        var py1: Int = Std.int(py);
        var top: h2d.Tile = this.groupBackWallProps.getTile("bannerRoomTop", 0, 0.5, 0.0, null);
        var mid: h2d.Tile = this.groupBackWallProps.getTile("bannerRoomTiled", 0, 0.5, 0.0, null);
        var bot: h2d.Tile = this.groupBackWallProps.getTile("bannerRoomBot", 0, 0.5, 0.0, null);
        var flags: Int = 262144;
        var ymax: Int = py1 + phei - bot.height;
        super.addPixelTile(this.groupBackWallProps, top, px1, py1, flags, null, null, null, null, null);
        py1 += top.height;
        while (true) {
            var var50: Float = px1;
            var var51: Float = py1;
            super.addPixelTile(this.groupBackWallProps, mid, var50, var51, flags, null, null, null, null, null);
            var var60: Int;
            var60 = py1 + mid.height;
            py1 = var60;
            if (var60 >= ymax) {
                break;
            }
        }
        super.addPixelTile(this.groupBackWallProps, bot, px1, py1, flags, null, null, null, null, null);
    }

    public function addSuspendedCage(px: Int, py: Int, phei: Int): Void {
        var ymax: Int = py + phei;
        var rng2: Rand = this.rng;
        var var23: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var23;
        var level2: pr.Level = this.level;
        var var30: Float = ((Std.int(var23) & 1073741823) : Int) % 10007 / 10007.0 * 24.0;
        (new en.deco.SuspendedCage(level2, px + (-12.0 + var30), ymax, "chainTile", "chainBot", false, null)).init();
    }

    public function addWindows(z: DecoZone): Void {
        var tile: h2d.Tile = this.level.slib.getTile("prionSmallWindow", 0, 0.5, 0.5, null);
        var px: Int = Std.int((z.xmax + z.xmin) * 0.5 * 24.0);
        var n: Int = Math.floor((z.ymax - z.ymin) * 24 / (tile.height * 1.25));
        if (n == 0) {
            n = 1;
        }
        var dy: Float = (z.ymax - z.ymin) * 24 / n;
        var flags: Int = 262144;
        for (i in 0...n) {
            var py: Int;
            py = Std.int(z.ymin * 24 + dy * (i + 0.5));
            super.addPixelTile(this.groupBackWallProps, tile, px, py, flags, flags, null, null, null, null);
        }
    }

    public function addWallLight(r: Room, px: Float, py: Float): Void {
        super.addTorch(px, py, null);
    }

    public function addMushroom(px: Int, py: Int): Void {
        var levelSlib: SpriteLib = this.level.slib;
        var rngRandom: ((Int) -> Int) = this.rng.random;
        if (0 < 0 || !levelSlib.groups.exists("glowingMushroom") || (levelSlib.groups.get("glowingMushroom") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "glowingMushroom";
        }
        var f: Int = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("glowingMushroom") : LibGroup).frames.length);
        var t: h2d.Tile = this.level.slib.getTile("glowingMushroom", f, 0.5, 1.0, null);
        super.addPixelTile(this.groupMainProps, t, px, py, null, null, null, null, null, null);
        var assetsFx: SpriteLib = Assets.fx;
        var sbAddProps2: HSpriteBatch = this.sbAddProps;
        var var64: Null<Int> = f;
        var var39: Null<Float> = 0.5;
        var var40: Null<Float> = 1.0;
        if (var40 == null) {
            var40 = 0.0;
        }
        if (var39 == null) {
            var39 = 0.0;
        }
        if (var64 == null) {
            var64 = 0;
        }
        if (sbAddProps2.tile.isDisposed() && assetsFx.pages.length == 1) {
            sbAddProps2.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sbAddProps2, assetsFx, "fxMushroom", var64);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = cast(var39, Float);
        pivot2.centerFactorY = cast(var40, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        hSpriteBE.x = px;
        hSpriteBE.y = py;
        super.addDecoLight(px, py - 1, "Mushroom");
    }

    public override function addHoleBackground(r: Room, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        super.addHoleBackground(r, xmin, xmax, ymin, ymax);
        super.addBgScroller(xmin, xmax, ymin, ymax, h2d.Tile.fromTexture(this.bigHoleBgTex), 0.5, null, true, null, null);
        super.addBgScroller(xmin, xmax, ymin, ymax, h2d.Tile.fromTexture(this.bigHoleFgTex), 0.75, null, true, null, null);
        var fo0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/fog.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.85, cast 1, true, null, null);
        fo0.blendMode = h2d.BlendMode.Add;
        fo0.alpha = 0.25;
        var bgAddMask: h2d.Mask = new h2d.Mask(r.wid * 24, r.hei * 24, null);
        bgAddMask.posChanged = true;
        var var93: Int = r.x * 24;
        bgAddMask.x = var93;
        bgAddMask.posChanged = true;
        var var98: Int = r.y * 24;
        bgAddMask.y = var98;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(assetsFx.pages[0], bgAddMask);
        hSpriteBatch.hasRotationScale = true;
        hSpriteBatch.blendMode = h2d.BlendMode.Add;
        hSpriteBatch.posChanged = true;
        var var113: Int = -r.x * 24;
        hSpriteBatch.x = var113;
        hSpriteBatch.posChanged = true;
        var var119: Int = -r.y * 24;
        hSpriteBatch.y = var119;
        this.level.scroller.addChildAt(bgAddMask, Const.DP_BACKGROUND);
        var addColor: Int = (this.biome == "PrisonHub" ? -209647 : -15033612);
        var assetsFx2: SpriteLib = Assets.fx;
        var var125: Null<Float> = 0.5;
        var var127: Null<Float> = 0.5;
        if (var127 == null) {
            var127 = 0.0;
        }
        if (var125 == null) {
            var125 = 0.0;
        }
        if (hSpriteBatch.tile.isDisposed() && assetsFx2.pages.length == 1) {
            hSpriteBatch.tile.setTexture(assetsFx2.pages[0].innerTex);
        }
        var be: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx2, "fxRadial", 0);
        var bePivot: SpritePivot = be.pivot;
        bePivot.centerFactorX = cast(var125, Float);
        bePivot.centerFactorY = cast(var127, Float);
        bePivot.usingFactor = true;
        bePivot.isUndefined = false;
        be.updateTile();
        be.x = (xmin + xmax) * 24 * 0.5;
        be.y = ymin * 24;
        be.scaleX = (xmax - xmin) * 24 / be.t.width;
        be.scaleY = (ymax - ymin) * 24 / be.t.height * 1.5;
        var var179: Float = 16777215 >>> 16;
        var var45: Float = var179 + ((((addColor >>> 16 : UInt))) - var179) * 1.0;
        be.r = Std.int((var45 > 0.0 ? var45 + 0.5 : (var45 < 0.0 ? var45 - 0.5 : 0.0))) / 255.0;
        var var197: Float = 16777215 >>> 8 & 255;
        var var204: Float = var197 + ((((addColor >>> 8 & 255 : UInt))) - var197) * 1.0;
        be.g = Std.int((var204 > 0.0 ? var204 + 0.5 : (var204 < 0.0 ? var204 - 0.5 : 0.0))) / 255.0;
        var var216: Float = 16777215 & 255;
        var var221: Float = var216 + (((addColor & 255 : UInt)) - var216) * 1.0;
        be.b = Std.int((var221 > 0.0 ? var221 + 0.5 : (var221 < 0.0 ? var221 - 0.5 : 0.0))) / 255.0;
        var nrays: Int = (xmax - xmin) * 4;
        var rays: Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }> = ([] : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>);
        var i: Int = 0;
        while (i < nrays) {
            i++;
            var assetsFx3: SpriteLib = Assets.fx;
            var var238: Null<Float> = 0.5;
            var var240: Null<Float> = 0.0;
            if (var240 == null) {
                var240 = 0.0;
            }
            if (var238 == null) {
                var238 = 0.0;
            }
            if (hSpriteBatch.tile.isDisposed() && assetsFx3.pages.length == 1) {
                hSpriteBatch.tile.setTexture(assetsFx3.pages[0].innerTex);
            }
            var be1: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx3, "fxGodray", 0);
            var be1Pivot: SpritePivot = be1.pivot;
            be1Pivot.centerFactorX = cast(var238, Float);
            be1Pivot.centerFactorY = cast(var240, Float);
            be1Pivot.usingFactor = true;
            be1Pivot.isUndefined = false;
            be1.updateTile();
            var rng2: Rand = this.rng;
            var seed2: Float = rng2.seed;
            var var267: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var267;
            var cx: Float = xmin + ((Std.int(var267) & 1073741823) : Int) % 10007 / 10007.0 * (xmax - xmin);
            var rng3: Rand = this.rng;
            var seed3: Float = rng3.seed;
            var var284: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var284;
            var z: Float = 0.65 + ((Std.int(var284) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
            var cy: Float = ymin - (ymax - ymin) * (1.0 - z);
            be1.x = cx * 24.0;
            be1.y = cy * 24.0;
            var rng4: Rand = this.rng;
            var seed4: Float = rng4.seed;
            var var310: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var310;
            be1.scaleX = (z + 0.1) * (0.5 + ((Std.int(var310) & 1073741823) : Int) % 10007 / 10007.0 * 0.5);
            var rng5: Rand = this.rng;
            var seed5: Float = rng5.seed;
            var var329: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var329;
            var var333: Float = (ymax - cy) * 24.0;
            var be1T: h2d.Tile = be1.t;
            be1.scaleY = var333 / be1.t.height * (0.5 + ((Std.int(var329) & 1073741823) : Int) % 10007 / 10007.0 * 0.75);
            var var354: Float = 16777215 >>> 16;
            var var359: Float = ((((addColor >>> 16 : UInt))) - var354) * 1.0;
            var var360: Float = var354 + var359;
            be1.r = Std.int((var354 + var359 > 0.0 ? var360 + 0.5 : (var360 < 0.0 ? var360 - 0.5 : 0.0))) / 255.0;
            var var374: Float = 16777215 >>> 8 & 255;
            var var381: Float = var374 + ((((addColor >>> 8 & 255 : UInt))) - var374) * 1.0;
            be1.g = Std.int((var381 > 0.0 ? var381 + 0.5 : (var381 < 0.0 ? var381 - 0.5 : 0.0))) / 255.0;
            var var393: Float = 16777215 & 255;
            var var397: Float = (((addColor & 255 : UInt)) - var393) * 1.0;
            var var398: Float = var393 + var397;
            be1.b = Std.int((var393 + var397 > 0.0 ? var398 + 0.5 : (var398 < 0.0 ? var398 - 0.5 : 0.0))) / 255.0;
            var rng6: Rand = this.rng;
            var seed6: Float = rng6.seed;
            var var411: Float = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = var411;
            var var419: Float = ((Std.int(var411) & 1073741823) : Int) % 10007 / 10007.0;
            var rng7: Rand = this.rng;
            var seed7: Float = rng7.seed;
            var var426: Float = (rng7.seed * 16807.0) % 2147483647.0;
            rng7.seed = var426;
            var var70: { var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; } = cast {};
            var70.be = be1;
            var70.t = var419 * 6.28;
            var be1X: Float = be1.x;
            var70.x = be1.x;
            var be1Y: Float = be1.y;
            var70.y = be1.y;
            var70.z = z;
            var70.speed = 1.0 + ((Std.int(var426) & 1073741823) : Int) % 10007 / 10007.0;
            rays.push(var70);
        }
        this.godRays.push(cast { room: r, mask: bgAddMask, rays: rays });
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var vp: Viewport = this.level.viewport;
        for (gr in this.godRays) {
            var levelViewport: Viewport;
            levelViewport = this.level.viewport;
            var var14: Float;
            var14 = (gr.room.x : Int) * 24;
            var var15: Float;
            var15 = (gr.room.y : Int) * 24;
            var wid2: Int;
            wid2 = levelViewport.wid;
            gr.mask.set_visible(!(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < var14) && !(var14 + (gr.room.wid : Int) * 24 < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < var15) && !(var15 + (gr.room.hei : Int) * 24 < levelViewport.y - (levelViewport.hei >> 1) - (cast 100)));
            if (gr.mask.visible) {
                var grRoom: Room;
                grRoom = gr.room;
                var xmid: Float;
                xmid = (gr.room.x + grRoom.x + grRoom.wid) * 24 * 0.5;
                var grRoom2: Room;
                grRoom2 = gr.room;
                var ymid: Float;
                ymid = (gr.room.y + grRoom2.y + grRoom2.hei) * 24 * 0.5;
                for (e in (cast gr.rays : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>)) {
                    var var112: Float;
                    var112 = Math.cos(e.t + this.ftime / 60.0 * e.speed);
                    e.be.a = (var112 + 1.0) * 0.5 * 0.1;
                    var dx: Float;
                    dx = (vp.x - xmid) * (1.0 - e.z);
                    var dy: Float;
                    dy = (vp.y - ymid) * (1.0 - e.z);
                    e.be.x = e.x + dx;
                    e.be.y = e.y + dy;
                }
            }
        }
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        super.renderFrontCorner(type, cx, cy, wid, hei, stonePF);
        if (this.biome == "PrisonStart" || this.biome == "PrisonDepths") {
            var var16: Bool;
            if (!stonePF) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var9: Int;
                var9 = cx + cy * lmap2.wid;
                if (var9 >= lmap2.fastSpots.length) {
                    var16 = false;
                } else {
                    var var17: SpotFlags;
                    var17 = lmap2.fastSpots[var9];
                    var spotK: Int = 5;
                    if (var17 != null && (spotK > 31 ? var17.high : var17.low) & 1 << spotK != 0) { var16 = true; } else { var16 = false; }
                }
            } else {
                var16 = true;
            }
            if (var16) {
                return;
            }
            var tname: String = "web";
            var tname1: String;
            var var132: String;
            if (wid >= 2 && hei >= 2) {
                tname1 = tname + "Big";
                var132 = tname1;
            } else {
                var var131: String;
                if (wid >= 2) {
                    tname1 = tname + "Medium";
                    var131 = tname1;
                } else {
                    tname = tname + "Small";
                    var131 = tname;
                }
                var132 = var131;
            }
            switch (type) {
                case TopLeft:
                    super.addTile(this.groupBackProps, var132 + "TR", cx, cy, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
                case TopRight:
                    super.addTile(this.groupBackProps, var132 + "TL", cx, cy, 1.0, 0.0, 1.0, 0.0, null, null, null, null, null, null);
                case BotRight:
                    super.addTile(this.groupBackProps, var132 + "BL", cx, cy, 1.0, 1.0, 1.0, 1.0, null, null, null, null, null, null);
                case BotLeft:
                    super.addTile(this.groupBackProps, var132 + "BR", cx, cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
            }
        }
    }

    public function addSmallArch(z: DecoZone): Void {
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5);
        var cy: Int = z.ymax - 1;
        super.addTile(this.groupBackWallProps, "archeSmall", cx, cy, 0.5, 1.0, 0.5, 1.0, 262160, null, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var arg0Rng: Rand = this.rng;
        var smallHoleBgTexLength: Int = this.smallHoleBgTex.length;
        var var37: Float = (arg0Rng.seed * 16807.0) % 2147483647.0;
        arg0Rng.seed = var37;
        var i: Int = ((Std.int(var37) & 1073741823) : Int) % smallHoleBgTexLength;
        this.addBgScroller(xmin, xmax, ymin, ymax, h2d.Tile.fromTexture(this.smallHoleBgTex[i]), 0.9, 1.0, true, null, null);
        this.addBgScroller(xmin, xmax, ymin, ymax, h2d.Tile.fromTexture(this.smallHoleFgTex[i]), 0.925, 1.0, true, null, null);
        var fg0: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/fog.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.95, null, true, null, null);
        fg0.blendMode = h2d.BlendMode.Add;
    }, null, null, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var var12: Bool;
        if (pr.Game.ME.hero != null) {
            var heroHeroHead: tool.HeroHead = pr.Game.ME.hero.heroHead;
            var var11: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<{ var blendMode: Int; var fxFlags: Int; var movingCount: Int; var particleConf: String; var staticCount: Int; var tickRate: Float; }>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
            if (Main.ME.user.heroHeadSkin == null && heroHeroHead.forcedCustomHead == null) {
                var11 = null;
            } else {
                if (heroHeroHead._customHeadInfoCache == null) {
                    heroHeroHead._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (heroHeroHead.forcedCustomHead == null) {
                    var11 = heroHeroHead._customHeadInfoCache;
                } else {
                    var11 = heroHeroHead.forcedCustomHead;
                }
            }
            var12 = var11.atlas != "customHead";
        } else {
            var12 = false;
        }
        if (var12) {
            Assets.disposeAtlas(DynamicLoadAtlas.CustomHead);
        }
        Assets.disposeAtlas(DynamicLoadAtlas.FxBuer);
        Assets.disposeAtlas(DynamicLoadAtlas.FxGoldGorger);
        Assets.disposeAtlas(DynamicLoadAtlas.FxMedusa);
        Assets.disposeAtlas(DynamicLoadAtlas.FxTick);
        Assets.disposeAtlas(DynamicLoadAtlas.FxLibrarian);
    }
}

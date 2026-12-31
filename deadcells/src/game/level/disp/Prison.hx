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
                this.bigHoleBgTex = (cast hxd.Res.get_loader().loadCache("scroller/prison/prisonStartScrollerA.png", hxd.res.Image) : hxd.res.Image).toTexture();
                this.bigHoleFgTex = (cast hxd.Res.get_loader().loadCache("scroller/prison/prisonStartScrollerB.png", hxd.res.Image) : hxd.res.Image).toTexture();
                this.bigDoorTiles = [{ tile: "bigDoor", space: 5 }];
                this.smallDoorTiles = [{ tile: "smallDoor", space: 3 }];
                this.fxTorch = "fxTorchYellow";
                this.fxCauldron = "fxTorchYellow";
                this.fxBrasero = "fxTorchYellow";
            case "PrisonDepths":
                this.bigHoleBgTex = (cast hxd.Res.get_loader().loadCache("scroller/prison/prisonScrollerA.png", hxd.res.Image) : hxd.res.Image).toTexture();
                this.bigHoleFgTex = (cast hxd.Res.get_loader().loadCache("scroller/prison/prisonScrollerB.png", hxd.res.Image) : hxd.res.Image).toTexture();
                this.bigDoorTiles = [{ tile: "bigDoor", space: 6 }, { tile: "prisonBigAlcove", space: 6 }];
                this.smallDoorTiles = [{ tile: "smallDoor", space: 4 }];
                var texBg0:h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("scroller/prison/archeSmallBg_0.png", hxd.res.Image) : hxd.res.Image).toTexture();
                var texBg1:h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("scroller/prison/archeSmallBg_1.png", hxd.res.Image) : hxd.res.Image).toTexture();
                var loaderBg:hxd.res.Loader = hxd.Res.get_loader();
                this.smallHoleBgTex = [texBg0, texBg1, (cast loaderBg.loadCache("scroller/prison/archeSmallBg_2.png", hxd.res.Image) : hxd.res.Image).toTexture()];
                var texFg0:h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("scroller/prison/archeSmallFg_0.png", hxd.res.Image) : hxd.res.Image).toTexture();
                var texFg1:h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("scroller/prison/archeSmallFg_1.png", hxd.res.Image) : hxd.res.Image).toTexture();
                var loaderFg:hxd.res.Loader = hxd.Res.get_loader();
                this.smallHoleFgTex = [texFg0, texFg1, (cast loaderFg.loadCache("scroller/prison/archeSmallFg_2.png", hxd.res.Image) : hxd.res.Image).toTexture()];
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
                this.bigHoleBgTex = (cast hxd.Res.get_loader().loadCache("scroller/prison/prisonStartScrollerA.png", hxd.res.Image) : hxd.res.Image).toTexture();
                this.bigHoleFgTex = (cast hxd.Res.get_loader().loadCache("scroller/prison/prisonStartScrollerB.png", hxd.res.Image) : hxd.res.Image).toTexture();
                this.bigDoorTiles = [{ tile: "bigDoor", space: 5 }];
                this.smallDoorTiles = [{ tile: "smallDoor", space: 3 }];
                this.fxTorch = "fxTorchTurquoise";
                this.fxCauldron = "fxTorchYellow";
                this.fxBrasero = "fxTorchYellow";
            default:
                throw "unhandled biome";
        }
        var colorsData:Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: 13466880, outer: 5515264 }];
        this.groupBackWallProps.addShader(new GlowKey(colorsData));
        if (biome == "PrisonCorrupt") {
            colorsData = [{ inner: 13466880, outer: 5515264, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() }];
            this.groupMainProps.addShader(new GlowKey(colorsData));
        }
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.8;
        var threshold: Float = 0.66;
        var flags: Int = 16777216;
        for (y in 0...(this.lmap.hei >> 1)) {
            for (x in 0...(this.lmap.wid >> 1)) {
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
                var flag: Bool;
                var rtSolid = cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.collisions[cx + cy * lmap3.wid] & 225 == 1 : true;
                if (rtSolid) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    flag = !(cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei && lmap2.collisions[cx + cy * lmap2.wid] & 64 != 0);
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var rtcx = cx + 1;
                    flag2 = rtcx >= 0 && rtcx < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.collisions[rtcx + cy * lmap4.wid] & 225 == 1 : true;
                } else {
                    flag2 = false;
                }
                var flag3: Bool;
                if (flag2) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var rtcx = cx + 1;
                    flag3 = !(rtcx >= 0 && rtcx < lmap5.wid && cy >= 0 && cy < lmap5.hei && lmap5.collisions[rtcx + cy * lmap5.wid] & 64 != 0);
                } else {
                    flag3 = false;
                }
                var flag4: Bool;
                if (flag3) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var rtcy = cy + 1;
                    flag4 = cx >= 0 && cx < lmap6.wid && rtcy >= 0 && rtcy < lmap6.hei ? lmap6.collisions[cx + rtcy * lmap6.wid] & 225 == 1 : true;
                } else {
                    flag4 = false;
                }
                var flag5: Bool;
                if (flag4) {
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var rtcy = cy + 1;
                    flag5 = !(cx >= 0 && cx < lmap7.wid && rtcy >= 0 && rtcy < lmap7.hei && lmap7.collisions[cx + rtcy * lmap7.wid] & 64 != 0);
                } else {
                    flag5 = false;
                }
                var flag6: Bool;
                if (flag5) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var n: Int;
                    n = cx + 1;
                    var rtcy = cy + 1;
                    flag6 = n >= 0 && n < lmap8.wid && rtcy >= 0 && rtcy < lmap8.hei ? lmap8.collisions[n + rtcy * lmap8.wid] & 225 == 1 : true;
                } else {
                    flag6 = false;
                }
                var flag7: Bool;
                if (flag6) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    var n2: Int;
                    n2 = cx + 1;
                    var rtcy = cy + 1;
                    flag7 = !(n2 >= 0 && n2 < lmap9.wid && rtcy >= 0 && rtcy < lmap9.hei && lmap9.collisions[n2 + rtcy * lmap9.wid] & 64 != 0);
                } else {
                    flag7 = false;
                }
                if (flag7) {
                    var rtNoise = (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.5;
                    if (threshold < rtNoise) {
                        var t: h2d.Tile;
                        t = this.level.slib.getTileRandom("stoneStamp", cast 0, cast 0, this.rng.random, null);
                        var rng: Rand;
                        rng = this.rng;
                        var seed: Float;
                        seed = (rng.seed * 16807.0) % 2147483647.0;
                        rng.seed = seed;
                        if (((Std.int(seed) & 1073741823) : Int) % 2 == 0) {
                            t.flipX();
                            t.dx = -Std.int(0.0 * t.width);
                            t.dy = -Std.int(0.0 * t.height);
                        }
                        super.addPixelTile(this.groupFrontWallProps, t, cx * 24, cy * 24, flags, flags, null, null, null, null);
                    }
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
                var x: Int;
                x = (r.x + up.cx) * 24;
                var gy: Int;
                gy = (r.y + up.cy) * 24 - 2;
                super.addPixelTile(this.groupFrontWallProps, this.level.slib.getTile("groundCells", 0, 0.5, 0.0, null), x, gy, 16777216, null, null, null, null, null);
                var centerFactorX: Null<Float>;
                centerFactorX = 0.5;
                var centerFactorY: Null<Float>;
                centerFactorY = 0.0;
                var rtSpriteSmooth: Null<Bool> = null;
                var rtSpriteParent: h2d.Object = null;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                var fx: HSprite;
                fx = new HSprite(this.level.slib, "groundCellsAdd", 0, null);
                if (rtSpriteParent != null) {
                    rtSpriteParent.addChild(fx);
                }
                var fxPivot: SpritePivot;
                fxPivot = fx.pivot;
                fxPivot.centerFactorX = cast(centerFactorX, Float);
                fxPivot.centerFactorY = cast(centerFactorY, Float);
                fxPivot.usingFactor = true;
                fxPivot.isUndefined = false;
                if (rtSpriteSmooth != null) {
                    fx.smooth = rtSpriteSmooth;
                }
                fx.blendMode = h2d.BlendMode.Add;
                this.level.scroller.addChildAt(fx, Const.DP_FOREGROUND_FX);
                fx.x = x;
                fx.y = gy;
                super.addCauldronBrasero(Std.int((r.x + up.cx - 8) * 24), (r.y + up.cy + 1) * 24);
                super.addCauldronBrasero(Std.int((r.x + up.cx + 9) * 24), (r.y + up.cy + 1) * 24);
            }
        }
        var flag: Bool;
        if (r.rTemplate == "GardenerCorridor" && pr.Game.ME != null && pr.Game.ME.user != null) {
            var userStory: tool.StoryManager = pr.Game.ME.user.story;
            var counter: Null<Int>;
            counter = (userStory.counters.exists("greenhouseReached") ? userStory.counters.get("greenhouseReached") : 0);
            flag = counter == 1;
        } else {
            flag = false;
        }
        if (flag && pr.Game.ME.user.itemMeta.hasRevealedItem("RoyalGardener")) {
            var marker: Marker = r.getMarker("CustomDeco", "gardenerGoneTrace");
            if (marker != null) {
                var n: Int;
                n = (r.x + marker.cx) * 24;
                var n2: Int;
                n2 = (r.y + marker.cy + 1) * 24;
                var tile: h2d.Tile;
                tile = this.level.slib.getTile("gardenerGonePathSprite", 0, 0.0, 1.0, null);
                super.addPixelTile(this.groupMainProps, tile, n, n2, 786432, null, null, null, null, null);
            }
        }
        for (cx in r.x...r.x + r.wid) {
            for (cy in r.y...r.y + r.hei) {
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var df: Int;
                df = (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei ? lmap5.decoGrid[cx + cy * lmap5.wid] : 0);
                if (df & 512 == 0 || df & 49152 == 0 || df & 2097152 != 0) {
                    continue;
                }
                {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var x_var248: Int = cx - 1;
                    var decoGrid: Int = (x_var248 >= 0 && x_var248 < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[x_var248 + cy * lmap2.wid] : 0);
                    var hasLeftSpace: Bool;
                    if (decoGrid & 512 != 0) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var x_var265: Int = cx - 1;
                    var decoGrid2: Int = (x_var265 >= 0 && x_var265 < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[x_var265 + cy * lmap3.wid] : 0);
                        hasLeftSpace = decoGrid2 & 131072 == 0;
                    } else {
                        hasLeftSpace = false;
                    }
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var x_var285: Int = cx + 1;
                    var decoGrid3: Int = (x_var285 >= 0 && x_var285 < lmap6.wid && cy >= 0 && cy < lmap6.hei ? lmap6.decoGrid[x_var285 + cy * lmap6.wid] : 0);
                    var hasRightSpace: Bool;
                    if (decoGrid3 & 512 != 0) {
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        var x_var302: Int = cx + 1;
                    var decoGrid4: Int = (x_var302 >= 0 && x_var302 < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.decoGrid[x_var302 + cy * lmap4.wid] : 0);
                        hasRightSpace = decoGrid4 & 131072 == 0;
                    } else {
                        hasRightSpace = false;
                    }
                    if (!hasLeftSpace && !hasRightSpace) {
                        continue;
                    }
                    var n3: Int;
                    if (hasLeftSpace && hasRightSpace) {
                        var rng2: Rand;
                        rng2 = this.rng;
                        n3 = rng2.random(2) * 2 - 1;
                    } else {
                        n3 = (hasLeftSpace ? -1 : 1);
                    }
                    var px: Float;
                    px = cx + n3 + 0.5;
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
                    lp = new tool.CPoint(Std.int(px), Std.int(py));
                    var rng3: Rand;
                    rng3 = this.rng;
                    if (rng3.random(2) > 0 && this.biome == "PrisonDepths") {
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
                var seed3: Float;
                seed3 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = seed3;
                if (((Std.int(seed3) & 1073741823) : Int) % 2 * 2 - 1 > 0) {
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
                var flag: Bool;
                if (z.hasCeiling && z.flags & 262144 == 0) {
                    if (z.flags & 16 == 0) {
                        var rng3: Rand;
                        rng3 = this.rng;
                        var seed4: Float;
                        seed4 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = seed4;
                        flag = ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 < 0.75;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
                if (flag) {
                    var n: Int;
                    n = z.xmax - z.xmin - 1;
                    if (n == 0) {
                        n = 1;
                    }
                    var dx: Float;
                    dx = (z.xmax - z.xmin) * 24 / (n + 1);
                    var dy: Float;
                    dy = (z.ymax - z.ymin) * 24 / (n + 1);
                    var list: Array<Int>;
                    list = ([] : Array<Int>);
                    for (i in 0...n) {
                        var rng4: Rand;
                        rng4 = this.rng;
                        var seed: Float;
                        seed = rng4.seed;
                        var seed5: Float;
                        seed5 = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = seed5;
                        list.push(Std.int((i + 1) * dy + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * 24.0));
                    }
                    var heights: Array<Int>;
                    heights = list;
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
            var value: Float = z.xmin * 24;
            var seed: Float = margin + tile.width;
            seed *= i + 1;
            var doorX: Int = Std.int(value + seed - (tile.width >> 1));
            super.addPixelTile(this.groupBackWallProps, tile, doorX, floorY, 262144, null, null, null, null, null);
            var flag: Bool;
            if (d.tile == "prisonBigAlcove") {
                var rng2: Rand = this.rng;
                var levelSlib: SpriteLib = this.level.slib;
                if (0 < 0 || !levelSlib.groups.exists("railing") || (levelSlib.groups.get("railing") : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + "railing";
                }
                var group: LibGroup = levelSlib.groups.get("railing");
                var framesLength: Int = group.frames.length;
                seed = rng2.seed;
                seed = rng2.seed * 16807.0;
                seed %= 2147483647.0;
                rng2.seed = seed;
                flag = ((Std.int(seed) & 1073741823) : Int) % (framesLength + 1) > 0;
            } else {
                flag = false;
            }
            if (flag) {
                var rt: h2d.Tile = this.level.slib.getTileRandom("railing", 0.5, 1.0, this.rng.random, null);
                super.addPixelTile(this.groupBackWallProps, rt, doorX, floorY, null, null, null, null, null, null);
            }
            if (r.rType == "Boss") {
                if (i < ndoors - 1) {
                    var px: Int = doorX + (Std.int(tile.width + margin) >> 1);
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
                    var n: Int = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                    var rng3: Rand = this.rng;
                    var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = seed2;
                    lightX = doorX + n * (((Std.int(seed2) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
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
        var nativeArray: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(2);
        nativeArray[0] = this.level.slib.getTile("shelf", 0, (null : libs.heaps.slib.TileFlipMode));
        nativeArray[1] = this.level.slib.getTile("shelf", 1, (null : libs.heaps.slib.TileFlipMode));
        var tiles: Array<h2d.Tile> = cast hl.types.ArrayObj.alloc(nativeArray);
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
        var value: Float = (z.ymax - z.ymin) * 24 - thei * 2.0;
        thei = value / nv;
        for (i in 0...nh) {
            for (j in 0...nv) {
                var groupBackWallProps: StaticGeometryGroup;
                groupBackWallProps = this.groupBackWallProps;
                var rng: Rand;
                rng = this.rng;
                var tilesLength: Int;
                tilesLength = tiles.length;
                var seed: Float;
                seed = rng.seed;
                var seed3: Float;
                seed3 = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed3;
                super.addPixelTile(groupBackWallProps, tiles[((Std.int(seed3) & 1073741823) : Int) % tilesLength], Std.int(z.xmin * 24 + (i + 0.5) * twid), Std.int(z.ymin * 24 + (j + 1.5) * thei), 262144, 262144, null, null, null, null);
            }
        }
    }

    public function addBanner(px: Float, py: Float, phei: Int): Void {
        var px1: Int = Std.int(px);
        var py1: Int = Std.int(py);
        var top: h2d.Tile = this.groupBackWallProps.getTile("bannerRoomTop", 0, 0.5, (null : Null<Float>), (null : Null<Bool>));
        var mid: h2d.Tile = this.groupBackWallProps.getTile("bannerRoomTiled", 0, 0.5, (null : Null<Float>), (null : Null<Bool>));
        var bot: h2d.Tile = this.groupBackWallProps.getTile("bannerRoomBot", 0, 0.5, (null : Null<Float>), (null : Null<Bool>));
        var flags: Int = 262144;
        var ymax: Int = py1 + phei - bot.height;
        super.addPixelTile(this.groupBackWallProps, top, px1, py1, flags, null, null, null, null, null);
        py1 += top.height;
        while (true) {
            super.addPixelTile(this.groupBackWallProps, mid, px1, py1, flags, null, null, null, null, null);
            py1 += mid.height;
            if (py1 >= ymax) {
                break;
            }
        }
        super.addPixelTile(this.groupBackWallProps, bot, px1, py1, flags, null, null, null, null, null);
    }

    public function addSuspendedCage(px: Int, py: Int, phei: Int): Void {
        var ymax: Int = py + phei;
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var level2: pr.Level = this.level;
        var value: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 24.0;
        (new en.deco.SuspendedCage(level2, px + (-12.0 + value), ymax, "chainTile", "chainBot", false, null)).init();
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
        if ((0 : Int) < (0 : Int) || !levelSlib.groups.exists("glowingMushroom") || (levelSlib.groups.get("glowingMushroom") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "glowingMushroom";
        }
        var f: Int = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("glowingMushroom") : LibGroup).frames.length);
        var t: h2d.Tile = this.level.slib.getTile("glowingMushroom", f, 0.5, 1.0, null);
        super.addPixelTile(this.groupMainProps, t, px, py, null, null, null, null, null, null);
        var assetsFx: SpriteLib = Assets.fx;
        var sbAddProps: HSpriteBatch = this.sbAddProps;
        var n: Null<Int> = f;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 1.0;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        if (sbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
            sbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sbAddProps, assetsFx, "fxMushroom", n);
        var pivot: SpritePivot = hSpriteBE.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        hSpriteBE.updateTile();
        hSpriteBE.x = px;
        hSpriteBE.y = py;
        super.addDecoLight(px, py - 1, "Mushroom");
    }

    public override function addHoleBackground(r: Room, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        super.addHoleBackground(r, xmin, xmax, ymin, ymax);
        super.addBgScroller(xmin, xmax, ymin, ymax, h2d.Tile.fromTexture(this.bigHoleBgTex), 0.5, null, (null : Null<Float>), null);
        super.addBgScroller(xmin, xmax, ymin, ymax, h2d.Tile.fromTexture(this.bigHoleFgTex), 0.75, null, (null : Null<Float>), null);
        var fo0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/fog.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.85, cast 1, (null : Null<Float>), null);
        fo0.blendMode = h2d.BlendMode.Add;
        fo0.alpha = 0.25;
        var bgAddMask: h2d.Mask = new h2d.Mask(r.wid * 24, r.hei * 24, null);
        bgAddMask.x = r.x * 24;
        bgAddMask.y = r.y * 24;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(assetsFx.pages[0], bgAddMask);
        hSpriteBatch.hasRotationScale = true;
        hSpriteBatch.blendMode = h2d.BlendMode.Add;
        hSpriteBatch.x = -r.x * 24;
        hSpriteBatch.y = -r.y * 24;
        this.level.scroller.addChildAt(bgAddMask, Const.DP_BACKGROUND);
        var addColor: Int = (this.biome == "PrisonHub" ? -209647 : -15033612);
        var assetsFx2: SpriteLib = Assets.fx;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (hSpriteBatch.tile.isDisposed() && assetsFx2.pages.length == 1) {
            hSpriteBatch.tile.setTexture(assetsFx2.pages[0].innerTex);
        }
        var be: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx2, "fxRadial", 0);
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
        var rtChannelWeight52: Float = 1.0;
        var value: Float = (((16777215 : UInt) >>> 16) : UInt);
        be.r = libs.MLib.round(value + (((addColor >>> 16) : UInt) - value) * rtChannelWeight52) / 255.0;
        var value2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        be.g = libs.MLib.round(value2 + (((addColor >>> 8 & 255) : UInt) - value2) * rtChannelWeight52) / 255.0;
        var value3: Float = (((16777215 : UInt) & 255) : UInt);
        be.b = libs.MLib.round(value3 + (((addColor & 255) : UInt) - value3) * rtChannelWeight52) / 255.0;
        var nrays: Int = (xmax - xmin) * 4;
        var rays: Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }> = ([] : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>);
        for (i in 0...nrays) {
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
            var cx: Float = (xmin : Float) + rng2.rand() * ((xmax : Float) - (xmin : Float));
            var rng3: Rand = this.rng;
            var z: Float = 0.65 + rng3.rand() * 0.25;
            var cy: Float = ymin - (ymax - ymin) * (1.0 - z);
            be1.x = cx * 24.0;
            be1.y = cy * 24.0;
            var rng4: Rand = this.rng;
            be1.scaleX = (z + 0.1) * (0.5 + rng4.rand() * 0.5);
            var rng5: Rand = this.rng;
            var seed: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = seed;
            var value4: Float = (ymax - cy) * 24.0;
            be1.scaleY = value4 / be1.t.height * (0.5 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.75);
            var rtChannelWeight110: Float = 1.0;
            var value5: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value6: Float = (((addColor >>> 16) : UInt) - value5) * rtChannelWeight110;
            be1.r = libs.MLib.round(value5 + value6) / 255.0;
            var value7: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            be1.g = libs.MLib.round(value7 + (((addColor >>> 8 & 255) : UInt) - value7) * rtChannelWeight110) / 255.0;
            var value8: Float = (((16777215 : UInt) & 255) : UInt);
            var value9: Float = (((addColor & 255) : UInt) - value8) * rtChannelWeight110;
            be1.b = libs.MLib.round(value8 + value9) / 255.0;
            var rng6: Rand = this.rng;
            var rand: Float = rng6.rand();
            var rng7: Rand = this.rng;
            var seed2: Float = (rng7.seed * 16807.0) % 2147483647.0;
            rng7.seed = seed2;
            rays.push({ be: be1, t: rand * 6.28, x: be1.x, y: be1.y, z: z, speed: 1.0 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 });
        }
        this.godRays.push(cast { room: r, mask: bgAddMask, rays: rays });
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var vp: Viewport = this.level.viewport;
        for (gr in this.godRays) {
            var levelViewport: Viewport;
            levelViewport = this.level.viewport;
            var value: Float;
            value = (gr.room.x : Int) * 24;
            var value2: Float;
            value2 = (gr.room.y : Int) * 24;
            var wid: Int;
            wid = levelViewport.wid;
            gr.mask.set_visible(!(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < value) && !(value + (gr.room.wid : Int) * 24 < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < value2) && !(value2 + (gr.room.hei : Int) * 24 < levelViewport.y - (levelViewport.hei >> 1) - (cast 100)));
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
                    var value3: Float;
                    value3 = Math.cos(e.t + this.ftime / 60.0 * e.speed);
                    e.be.a = (value3 + 1.0) * 0.5 * 0.1;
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
            var flag:Bool;
            if (!stonePF) {
                var spotK:Int = 5;
                var lmap:LevelMap;
                lmap = this.lmap;
                var n:Int;
                n = cx + cy * lmap.wid;
                if (n >= lmap.fastSpots.length) {
                    flag = false;
                } else {
                    var fastSpot:SpotFlags;
                    fastSpot = lmap.fastSpots[n];
                    flag = fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0;
                }
            } else {
                flag = true;
            }
            if (flag) {
                return;
            }
            var tname:String = "web";
            if (wid >= 2 && hei >= 2) {
                tname = tname + "Big";
            } else {
                if (wid >= 2) {
                    tname = tname + "Medium";
                } else {
                    tname = tname + "Small";
                }
            }
            switch (type) {
                case TopLeft:
                    super.addTile(this.groupBackProps, tname + "TR", cx, cy, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
                case TopRight:
                    super.addTile(this.groupBackProps, tname + "TL", cx, cy, 1.0, 0.0, 1.0, 0.0, null, null, null, null, null, null);
                case BotRight:
                    super.addTile(this.groupBackProps, tname + "BL", cx, cy, 1.0, 1.0, 1.0, 1.0, null, null, null, null, null, null);
                case BotLeft:
                    super.addTile(this.groupBackProps, tname + "BR", cx, cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
            }
        }
    }

    public function addSmallArch(z: DecoZone): Void {
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5);
        var cy: Int = z.ymax - 1;
        super.addTile(this.groupBackWallProps, "archeSmall", cx, cy, 0.5, 1.0, 0.5, 1.0, 262160, null, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var arg0Rng: Rand = this.rng;
        var smallHoleBgTexLength: Int = this.smallHoleBgTex.length;
        var seed: Float = (arg0Rng.seed * 16807.0) % 2147483647.0;
        arg0Rng.seed = seed;
        var i: Int = ((Std.int(seed) & 1073741823) : Int) % smallHoleBgTexLength;
        this.addBgScroller(xmin, xmax, ymin, ymax, h2d.Tile.fromTexture(this.smallHoleBgTex[i]), 0.9, 1.0, true, null, null);
        this.addBgScroller(xmin, xmax, ymin, ymax, h2d.Tile.fromTexture(this.smallHoleFgTex[i]), 0.925, 1.0, true, null, null);
        var fg0: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/prison/fog.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.95, null, true, null, null);
        fg0.blendMode = h2d.BlendMode.Add;
    }, null, null, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var flag: Bool;
        if (pr.Game.ME.hero != null) {
            var heroHeroHead: tool.HeroHead = pr.Game.ME.hero.heroHead;
            var customHeadInfoCache: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
            if (Main.ME.user.heroHeadSkin == null && heroHeroHead.forcedCustomHead == null) {
                customHeadInfoCache = null;
            } else {
                if (heroHeroHead._customHeadInfoCache == null) {
                    heroHeroHead._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (heroHeroHead.forcedCustomHead == null) {
                    customHeadInfoCache = heroHeroHead._customHeadInfoCache;
                } else {
                    customHeadInfoCache = heroHeroHead.forcedCustomHead;
                }
            }
            flag = customHeadInfoCache.atlas != "customHead";
        } else {
            flag = false;
        }
        if (flag) {
            Assets.disposeAtlas(DynamicLoadAtlas.CustomHead);
        }
        Assets.disposeAtlas(DynamicLoadAtlas.FxBuer);
        Assets.disposeAtlas(DynamicLoadAtlas.FxGoldGorger);
        Assets.disposeAtlas(DynamicLoadAtlas.FxMedusa);
        Assets.disposeAtlas(DynamicLoadAtlas.FxTick);
        Assets.disposeAtlas(DynamicLoadAtlas.FxLibrarian);
    }
}

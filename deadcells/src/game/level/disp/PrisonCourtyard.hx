// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoZone;
import level.JunkMode;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.BiomeDisp;
import libs.Rand;
import libs.RandDeck;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import light.Scatterer;
import shader.Foggy;

enum __ClosureCtx_18735 {
    Ctx(arg0: ParallaxGroup, arg1: Array<Dynamic>, arg2: Array<Dynamic>, arg3: PrisonCourtyard);
}

class PrisonCourtyard extends BiomeDisp {
    public var biome: String;
    public var cloudGroups: Array<ParallaxGroup>;
    public var smallDoorTiles: Array<{ var space: Int; var tile: String; }>;
    public var horizonY: Int;

    public function new(p: pr.Level, map: LevelMap, biome: String) {
        super(p, map, null);
        this.biome = biome;
        this.junkMode = JunkMode.InsideOutside;
        this.fxTorch = "fxTorchYellow";
        this.fxCauldron = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
        var var8: hl.NativeArray<{ var space: Int; var tile: String; }> = new hl.NativeArray<{ var space: Int; var tile: String; }>(1);
        var8[0] = cast { tile: "smallDoor", space: 3 };
        this.smallDoorTiles = cast hl.types.ArrayObj.alloc(var8);
    }

    public override function render(): Void {
        var lmapHei: Int;
        var lmap3: LevelMap;
        var wid2: Int;
        var c: Int;
        var lmap2: LevelMap;
        var var32: Int;
        var var18: Bool;
        var var19: SpotFlags;
        var var37: Int;
        this.horizonY = 0;
        var lmapWid: Int = this.lmap.wid;
        for (cx in 0...lmapWid) {
            lmapHei = this.lmap.hei;
            for (cy in 1...lmapHei) {
                lmap3 = this.lmap;
                wid2 = lmap3.wid;
                c = lmap3.collisions[cx + cy * lmap3.wid];
                if (c & 2 == 0) {
                    lmap2 = this.lmap;
                    var32 = cx + cy * lmap2.wid;
                    if (var32 >= lmap2.fastSpots.length) {
                        var18 = false;
                    } else {
                        var19 = lmap2.fastSpots[var32];
                        if (var19 != null) {
                            if (31 < 17) {
                                var37 = var19.high;
                            } else {
                                var37 = var19.low;
                            }
                            var18 = var37 & 1 << 17 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    var18 = true;
                }
                if (var18) {
                    if (this.horizonY < cy) {
                        this.horizonY = cy;
                    }
                    break;
                }
            }
        }
        this.horizonY = (this.horizonY - 3) * 24;
        this.renderBackground();
        super.render();
    }

    public override function decorateZone(z: DecoZone): Void {
        var rng3: Rand;
        var var66: Float;
        var var9: Bool;
        super.decorateZone(z);
        if (z.gFlags & 64 != 0 || z.gFlags & 8 == 0 || z.flags & 16 != 0 || !z.hasGround) {
            return;
        }
        var underHorizon: Bool = (z.ymax - 4) * 24 >= this.horizonY;
        if (z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5) {
            var rng2: Rand = this.rng;
            var var38: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var38;
            if (((Std.int(var38) & 1073741823) : Int) % 100 < 50) {
                this.addAlcoves(z);
            } else {
                this.addParrallaxAlcove(z, underHorizon);
            }
        } else {
            if (z.xmax - z.xmin >= 5 && z.ymax - z.ymin >= 3) {
                this.addSmallDoors(z);
            } else {
                if (z.xmax - z.xmin >= 2 && z.ymax - z.ymin >= 5) {
                    rng3 = this.rng;
                    var66 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var66;
                    var9 = ((Std.int(var66) & 1073741823) : Int) % 100 < 50;
                } else {
                    var9 = false;
                }
                if (var9) {
                    super.addTorch((z.xmax + z.xmin) * 0.5 * 24.0, (z.ymax - 3) * 24, null);
                } else {
                    if (z.xmax - z.xmin >= 3 && z.ymax - z.ymin >= 3) {
                        this.addBarrelLantern(z);
                    }
                }
            }
        }
    }

    public function addBarrelLantern(z: DecoZone): Void {
        var rng2: Rand = this.rng;
        var var33: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var33;
        var alt: Bool = ((Std.int(var33) & 1073741823) : Int) % 100 < 50;
        var t: h2d.Tile = this.level.slib.getTile((alt ? "lampB" : "lampA"), 0, 0.5, 1.0, null);
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Int = z.ymax * 24;
        super.addPixelTile(this.groupMainProps, t, px, py, 786432, null, null, null, null, null);
        super.addLantern(px + (alt ? 4 : -11), py + (alt ? -39 : -36), true);
    }

    public function addSmallDoors(z: DecoZone): Void {
        var cx: Float;
        var doorX: Int;
        var rng2: Rand;
        var var88: Float;
        var var35: Bool;
        var var109: Int;
        var rng3: Rand;
        var var115: Float;
        var lightX: Int;
        var var152: Int;
        var decoGrid2: Array<Int>;
        var var155: Int;
        var d: { var space: Int; var tile: String; } = this.rng.arrayPick((cast this.smallDoorTiles : Array<Dynamic>));
        var ndoors: Int = Std.int((z.xmax - z.xmin) / d.space);
        if (ndoors == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTile(d.tile, 0, 0.5, 1.0, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - ndoors * tile.width) / (ndoors + 1);
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 72;
        for (i in 0...ndoors) {
            cx = (margin + tile.width) * (i + 1) - (tile.width >> 1);
            doorX = Std.int(z.xmin * 24 + cx);
            if (ndoors == 1) {
                rng2 = this.rng;
                var88 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var88;
                var35 = ((Std.int(var88) & 1073741823) : Int) % 100 < 75;
            } else {
                var35 = false;
            }
            if (var35) {
                var109 = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                rng3 = this.rng;
                var115 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var115;
                lightX = doorX + var109 * (((Std.int(var115) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                super.addTorch(lightX, lightY, null);
            } else {
                if (i < ndoors - 1) {
                    lightX = doorX + (Std.int(tile.width + margin) >> 1);
                    super.addTorch(lightX, lightY, null);
                }
            }
            super.addPixelTile(this.groupBackWallProps, tile, doorX, floorY, 262144, null, null, null, null, null);
        }
        var lmap2: LevelMap = this.lmap;
        var var49: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var var142: Int = z.xmax - z.xmin;
        var var146: Int = z.ymax - z.ymin;
        for (var147 in 0...var146) {
            for (var150 in 0...var142) {
                var152 = zXmin + var150 + (zYmin + var147) * lmap2.wid;
                decoGrid2 = lmap2.decoGrid;
                var155 = 1 << Type.enumIndex(var49);
                decoGrid2[var152] = decoGrid2[var152] | var155;
            }
        }
    }

    public function addAlcoves(z: DecoZone): Void {
        var frame: Null<Int>;
        var var37: Float;
        var tileWidth: Int;
        var var94: Float;
        var tileWidth2: Int;
        var px: Int;
        var var121: Int;
        var decoGrid2: Array<Int>;
        var var125: Int;
        var size: Int = 7;
        var nalcoves: Int = Std.int((z.xmax - z.xmin) / size);
        if (nalcoves == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTile("alcove", 0, 0.5, 1.0, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nalcoves * tile.width) / (nalcoves + 1);
        var floorY: Int = z.ymax * 24;
        var nframes: Int = (this.level.slib.groups.get("alcove") : LibGroup).anim.length;
        var frameDeck: RandDeck = new RandDeck(this.rng.random);
        for (i in 0...nframes) {
            frameDeck.push(i);
        }
        for (i in 0...nalcoves) {
            frame = frameDeck.pop();
            tile = this.level.slib.getTile("alcove", frame, 0.5, 1.0, null);
            var37 = z.xmin * 24;
            tileWidth = tile.width;
            var94 = var37 + (margin + tile.width) * (i + 1);
            tileWidth2 = tile.width;
            px = Std.int(var94 - (tile.width >> 1));
            if (frame == 1) {
                super.addLantern(px - 16, floorY - 94, true);
            }
            super.addPixelTile(this.groupBackWallProps, tile, px, floorY, 262144, null, null, null, null, null);
        }
        var lmap2: LevelMap = this.lmap;
        var var51: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var var114: Int = z.xmax - z.xmin;
        var var118: Int = z.ymax - z.ymin;
        for (var119 in 0...var118) {
            for (var54 in 0...var114) {
                var121 = zXmin + var54 + (zYmin + var119) * lmap2.wid;
                decoGrid2 = lmap2.decoGrid;
                var125 = 1 << Type.enumIndex(var51);
                decoGrid2[var121] = decoGrid2[var121] | var125;
            }
        }
    }

    public function addParrallaxAlcove(z: DecoZone, withParallax: Bool): Void {
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5);
        var cy: Int = z.ymax - 1;
        super.addTile(this.groupBackWallProps, "archeParallax", cx, cy, 0.5, 1.0, 0.5, 1.0, 262160, null, (this_, xmin, xmax, ymin, ymax, pxmin, pxmax, pymin) -> {
        if (withParallax) {
            var toTile2: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/courtyard/archeSmallBg_0.png", hxd.res.Image) : hxd.res.Image).toTile();
            this.addBgScroller(this_, xmin, xmax, ymin, toTile2, 0.75, 1.0, true, null, null);
            var toTile3: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/courtyard/archeSmallFg_0.png", hxd.res.Image) : hxd.res.Image).toTile();
            this.addBgScroller(this_, xmin, xmax, ymin, toTile3, 0.85, 1.0, true, null, null);
            var toTile4: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/courtyard/fog.png", hxd.res.Image) : hxd.res.Image).toTile();
            var fo: h2d.Bitmap = this.addBgScroller(this_, xmin, xmax, ymin, toTile4, 0.9, 1.0, true, null, null);
            fo.blendMode = h2d.BlendMode.Add;
            fo.alpha = 0.25;
        }
        return;
    }, null, null, null);
    }

    public function renderBackground(): Void {
        var horizonY2: Int;
        this.cloudGroups = ([] : Array<ParallaxGroup>);
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var tfog: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        tfog.set_wrap(h3d.mat.Wrap.Repeat);
        var cloudShader: Foggy = new Foggy(tfog);
        cloudShader.speed__ = 0.033;
        cloudShader.contrib__ = 0.75;
        cloudShader.constModified = true;
        cloudShader.mode__ = 2;
        cloudShader.alpha__ = 0.5;
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var scat: Scatterer = new Scatterer(p);
        super.applyScatterConf(scat, this.lmap.biome.scatterConf);
        var sky: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/sky", 0, cast 0, cast 0, null), scat);
        var pVwid: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        var wid: Float = (pBounds.xMax - pBounds.xMin - pVwid) * p.scrollX + pVwid;
        var pVhei: Float = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        var hei: Float = (pBounds2.yMax - pBounds2.yMin - pVhei) * p.scrollY + pVhei;
        sky.posChanged = true;
        sky.scaleX = wid / sky.tile.width;
        sky.posChanged = true;
        sky.scaleY = hei / sky.tile.height;
        sky.blendMode = h2d.BlendMode.None;
        var p1: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.5, 1.0);
        p1.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p1, "BackgroundFar");
        var levelSlib: SpriteLib = this.level.slib;
        var var130: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var horizonY2: Int = 0;
        for (var54_it in (levelSlib.groups.get("bg/bgFar") : LibGroup).anim) {
            horizonY2 = var54_it;
            var130.push(this.level.slib.getTile("bg/bgFar", horizonY2, 0.0, 1.0, null));
        }
        p1.hfill(var130, this.horizonY, null, null, 1.0, this.rng.random, null);
        p1 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.55, 1.0);
        p1.blendMode = h2d.BlendMode.Alpha;
        var p1Color: h3d.Vector = p1.color;
        var cloudColor2: h3d.Vector = this.cloudColor;
        p1Color.x = cloudColor2.x;
        p1Color.y = cloudColor2.y;
        p1Color.z = cloudColor2.z;
        p1Color.w = cloudColor2.w;
        (cast p1.addShader(cloudShader) : Foggy);
        this.cloudGroups.push(p1);
        var levelSlib2: SpriteLib = this.level.slib;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var horizonY2: Int = 0;
        for (var54_it in (levelSlib2.groups.get("bg/fog") : LibGroup).anim) {
            horizonY2 = var54_it;
            tiles.push(this.level.slib.getTile("bg/fog", horizonY2, 0.0, 0.8, null));
        }
        p1.hfill(tiles, this.horizonY, null, null, null, this.rng.random, null);
        p1 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.6, 1.0);
        p1.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p1, "BackgroundNear");
        var levelSlib3: SpriteLib = this.level.slib;
        var var186: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var horizonY2: Int = 0;
        for (var54_it in (levelSlib3.groups.get("bg/bgNearD") : LibGroup).anim) {
            horizonY2 = var54_it;
            var186.push(this.level.slib.getTile("bg/bgNearD", horizonY2, 0.0, 1.0, null));
        }
        var botTiles: Array<h2d.Tile> = var186;
        var levelSlib4: SpriteLib = this.level.slib;
        var topTiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var horizonY2: Int = 0;
        for (var54_it in (levelSlib4.groups.get("bg/bgNearDTile") : LibGroup).anim) {
            horizonY2 = var54_it;
            topTiles.push(this.level.slib.getTile("bg/bgNearDTile", horizonY2, 0.0, 1.0, null));
        }
        p1.hfill(botTiles, this.horizonY, null, null, 1.0, this.rng.random, (__anon_33120).bind(__ClosureCtx_18735.Ctx(p1, botTiles, topTiles, this), _, _, _));
        var p2: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.65, 1.0);
        p2.blendMode = h2d.BlendMode.Alpha;
        var p2Color: h3d.Vector = p2.color;
        var cloudColor3: h3d.Vector = this.cloudColor;
        p2Color.x = cloudColor3.x;
        p2Color.y = cloudColor3.y;
        p2Color.z = cloudColor3.z;
        p2Color.w = cloudColor3.w;
        (cast p2.addShader(cloudShader) : Foggy);
        this.cloudGroups.push(p2);
        var levelSlib5: SpriteLib = this.level.slib;
        tiles = ([] : Array<h2d.Tile>);
        var horizonY2: Int = 0;
        for (var54_it in (levelSlib5.groups.get("bg/fog") : LibGroup).anim) {
            horizonY2 = var54_it;
            tiles.push(this.level.slib.getTile("bg/fog", horizonY2, 0.0, 0.75, null));
        }
        p2.hfill(tiles, this.horizonY, null, null, null, this.rng.random, null);
        p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.7, 1.0);
        p2.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p2, "BackgroundNear");
        var levelSlib6: SpriteLib = this.level.slib;
        var var272: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var horizonY2: Int = 0;
        for (var54_it in (levelSlib6.groups.get("bg/bgNearC") : LibGroup).anim) {
            horizonY2 = var54_it;
            var272.push(this.level.slib.getTile("bg/bgNearC", horizonY2, 0.0, 1.0, null));
        }
        var botTiles1: Array<h2d.Tile> = var272;
        var levelSlib7: SpriteLib = this.level.slib;
        var topTiles1: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var horizonY2: Int = 0;
        for (var54_it in (levelSlib7.groups.get("bg/bgNearCTile") : LibGroup).anim) {
            horizonY2 = var54_it;
            topTiles1.push(this.level.slib.getTile("bg/bgNearCTile", horizonY2, 0.0, 1.0, null));
        }
        p2.hfill(botTiles1, this.horizonY, null, null, 1.0, this.rng.random, (p, botTiles, topTiles) -> {
        var bounds2: h2d.col.Bounds = p2.bounds;
        var var36: Float = p2.vhei / (bounds2.yMax - bounds2.yMin);
        var var37: ParallaxGroup = p2;
        var var12: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(1);
        var12[0] = topTiles1[topTiles];
        var37.vfill(cast hl.types.ArrayObj.alloc(var12), p, botTiles - botTiles1[topTiles].height * ((1.0 - var36) * p2.scrollY + var36), this.lmap.bounds.yMin, null, this.rng.random, null);
        return;
    });
        var p3: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.75, 1.0);
        p3.blendMode = h2d.BlendMode.Alpha;
        var p3Color: h3d.Vector = p3.color;
        var cloudColor4: h3d.Vector = this.cloudColor;
        p3Color.x = cloudColor4.x;
        p3Color.y = cloudColor4.y;
        p3Color.z = cloudColor4.z;
        p3Color.w = cloudColor4.w;
        (cast p3.addShader(cloudShader) : Foggy);
        this.cloudGroups.push(p3);
        var levelSlib8: SpriteLib = this.level.slib;
        tiles = ([] : Array<h2d.Tile>);
        var horizonY2: Int = 0;
        for (var54_it in (levelSlib8.groups.get("bg/fog") : LibGroup).anim) {
            horizonY2 = var54_it;
            tiles.push(this.level.slib.getTile("bg/fog", horizonY2, 0.0, 0.7, null));
        }
        p3.hfill(tiles, this.horizonY, null, null, null, this.rng.random, null);
        p3 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.8, 1.0);
        p3.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p3, "BackgroundNear");
        var levelSlib9: SpriteLib = this.level.slib;
        var var360: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var horizonY2: Int = 0;
        for (var54_it in (levelSlib9.groups.get("bg/bgNearB") : LibGroup).anim) {
            horizonY2 = var54_it;
            var360.push(this.level.slib.getTile("bg/bgNearB", horizonY2, 0.0, 1.0, null));
        }
        var botTiles2: Array<h2d.Tile> = var360;
        var levelSlib10: SpriteLib = this.level.slib;
        var topTiles2: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var horizonY2: Int = 0;
        for (var54_it in (levelSlib10.groups.get("bg/bgNearBTile") : LibGroup).anim) {
            horizonY2 = var54_it;
            topTiles2.push(this.level.slib.getTile("bg/bgNearBTile", horizonY2, 0.0, 1.0, null));
        }
        p3.hfill(botTiles2, this.horizonY, null, null, 1.0, this.rng.random, (p, botTiles, topTiles) -> {
        var bounds2: h2d.col.Bounds = p3.bounds;
        var var36: Float = p3.vhei / (bounds2.yMax - bounds2.yMin);
        var var37: ParallaxGroup = p3;
        var var12: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(1);
        var12[0] = topTiles2[topTiles];
        var37.vfill(cast hl.types.ArrayObj.alloc(var12), p, botTiles - botTiles2[topTiles].height * ((1.0 - var36) * p3.scrollY + var36), this.lmap.bounds.yMin, null, this.rng.random, null);
        return;
    });
        var p4: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.85, 1.0);
        p4.blendMode = h2d.BlendMode.Alpha;
        var p4Color: h3d.Vector = p4.color;
        var cloudColor5: h3d.Vector = this.cloudColor;
        p4Color.x = cloudColor5.x;
        p4Color.y = cloudColor5.y;
        p4Color.z = cloudColor5.z;
        p4Color.w = cloudColor5.w;
        (cast p4.addShader(cloudShader) : Foggy);
        this.cloudGroups.push(p4);
        var levelSlib11: SpriteLib = this.level.slib;
        tiles = ([] : Array<h2d.Tile>);
        var horizonY2: Int = 0;
        for (var54_it in (levelSlib11.groups.get("bg/fog") : LibGroup).anim) {
            horizonY2 = var54_it;
            tiles.push(this.level.slib.getTile("bg/fog", horizonY2, 0.0, 0.65, null));
        }
        p4.hfill(tiles, this.horizonY, null, null, null, this.rng.random, null);
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var e: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/" + "linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode)), p);
        e.posChanged = true;
        e.y = -1.0;
        var var96: Float = p.vwid;
        var pBounds3: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleX = ((pBounds3.xMax - pBounds3.xMin - var96) * p.scrollX + var96) / e.tile.width;
        var96 = p.vhei;
        var pBounds4: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleY = ((pBounds4.yMax - pBounds4.yMin - var96) * p.scrollY + var96) / e.tile.height;
        e.posChanged = true;
        e.scaleY *= 0.4;
        var eColor: h3d.Vector = e.color;
        eColor.x = 0.9686274509803922;
        eColor.y = 0.47058823529411764;
        eColor.z = 0.06666666666666667;
        eColor.w = 1.0;
        e.alpha = 0.3;
        e.blendMode = h2d.BlendMode.Add;
        p4 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.9, 1.0);
        p4.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p4, "BackgroundNear");
        var levelSlib12: SpriteLib = this.level.slib;
        botTiles = ([] : Array<h2d.Tile>);
        for (var100 in (levelSlib12.groups.get("bg/bgNearA") : LibGroup).anim) {
            botTiles.push(this.level.slib.getTile("bg/bgNearA", var100, 0.0, 1.0, null));
        }
        p4.hfill(botTiles, this.horizonY, null, null, 1.0, this.rng.random, null);
        horizonY2 = this.horizonY;
        var tile2: h2d.Tile = atlas.getTile("bg/" + "bgBot", 0, cast 0, cast 0, null);
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var var103: Int = Math.ceil(lmapBounds.xMax - lmapBounds.xMin);
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        p4.parallaxAddScaleTo(0.0, horizonY2, tile2, var103, Math.ceil(lmapBounds2.yMax - lmapBounds2.yMin - this.horizonY));
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var pBounds5: h2d.col.Bounds = p.bounds;
        p.posChanged = true;
        p.x = 0.0;
        p.posChanged = true;
        p.y = pBounds5.yMax - pBounds5.yMin;
        t = atlas.getTile("bg/" + "linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode));
        t.flipY();
        t.dx = -Std.int(0.0 * t.width);
        t.dy = -Std.int(1.0 * t.height);
        var e1: h2d.Bitmap = new h2d.Bitmap(t, p);
        var pVwid2: Float = p.vwid;
        var pBounds6: h2d.col.Bounds = p.bounds;
        e1.posChanged = true;
        e1.scaleX = ((pBounds6.xMax - pBounds6.xMin - pVwid2) * p.scrollX + pVwid2) / e1.tile.width;
        var pVhei2: Float = p.vhei;
        var pBounds7: h2d.col.Bounds = p.bounds;
        e1.posChanged = true;
        e1.scaleY = ((pBounds7.yMax - pBounds7.yMin - pVhei2) * p.scrollY + pVhei2) / e1.tile.height;
        e1.posChanged = true;
        e1.scaleY *= 0.5;
        var e1Color: h3d.Vector = e1.color;
        e1Color.x = 0.0;
        e1Color.y = 0.011764705882352941;
        e1Color.z = 0.43137254901960786;
        e1Color.w = 1.0;
        e1.alpha = 0.6;
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        t = atlas.getTile("bg/" + "sun", 0, (null : libs.heaps.slib.TileFlipMode));
        var e11: h2d.Bitmap = new h2d.Bitmap(t, p);
        e11.blendMode = h2d.BlendMode.Add;
        e11.alpha = 0.5;
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        this.level.fx.prisonCourtyard(this.biomeFxColor);
    }

    public override function reloadRenderConf(): Void {
        var cbColor: h3d.Vector;
        var cloudColor2: h3d.Vector;
        var x2: Float;
        var y2: Float;
        var z2: Float;
        super.reloadRenderConf();
        if (this.cloudGroups != null) {
            for (cb in this.cloudGroups) {
                cbColor = cb.color;
                cloudColor2 = this.cloudColor;
                x2 = cloudColor2.x;
                cbColor.x = cloudColor2.x;
                y2 = cloudColor2.y;
                cbColor.y = cloudColor2.y;
                z2 = cloudColor2.z;
                cbColor.z = cloudColor2.z;
                cbColor.w = cloudColor2.w;
            }
        }
    }

    public static function __anon_33120(p: __ClosureCtx_18735, botTiles: Float, topTiles: Float, this_: Int): Void {
        var bounds2: h2d.col.Bounds = (switch (p) { case __ClosureCtx_18735.Ctx(__param, _, _, _): __param; }).bounds;
        var var36: Float = (switch (p) { case __ClosureCtx_18735.Ctx(__param, _, _, _): __param; }).vhei / (bounds2.yMax - bounds2.yMin);
        var var37: ParallaxGroup = (switch (p) { case __ClosureCtx_18735.Ctx(__param, _, _, _): __param; });
        var var12: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(1);
        var12[0] = (switch (p) { case __ClosureCtx_18735.Ctx(_, _, __param, _): __param; })[this_];
        var37.vfill(cast hl.types.ArrayObj.alloc(var12), botTiles, topTiles - (switch (p) { case __ClosureCtx_18735.Ctx(_, __param, _, _): __param; })[this_].height * ((1.0 - var36) * (switch (p) { case __ClosureCtx_18735.Ctx(__param, _, _, _): __param; }).scrollY + var36), (switch (p) { case __ClosureCtx_18735.Ctx(_, _, _, __param): __param; }).lmap.bounds.yMin, null, (switch (p) { case __ClosureCtx_18735.Ctx(_, _, _, __param): __param; }).rng.random, null);
    }
}

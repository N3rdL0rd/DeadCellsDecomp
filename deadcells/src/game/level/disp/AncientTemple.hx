// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.Room;
import level.BiomeDisp;
import libs.Rand;
import libs.RandDeck;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import light.PointLight;
import shader.GlowKey;

class AncientTemple extends BiomeDisp {
    public var biome: String;
    public var glowShader: GlowKey;
    public var bgGlowShader: GlowKey;
    public var sprGc: Array<h2d.Object>;
    public var groundFoliageDeck: RandDeck<h2d.Tile>;
    public var altColors: Bool;
    public var lightFxs: Array<HSpriteBE>;
    public var torchLights: Array<PointLight>;
    public var fxBgBatch: HSpriteBatch;
    public var godRays: Array<{ var mask: h2d.Mask; var rays: Array<DynElem>; var room: Room; }>;

    public function new(p: pr.Level, m: LevelMap, biome: String) {
        this.godRays = ([] : Array<{ var mask: h2d.Mask; var rays: Array<DynElem>; var room: Room; }>);
        super(p, m, null);
        this.biome = biome;
        var glowAnimationMask: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        this.glowShader = new GlowKey([{ inner: 15554833, outer: 15026451, animationTextureMask: glowAnimationMask }]);
        this.bgGlowShader = new GlowKey([{ inner: 15554833, outer: 15026451, animationTextureMask: glowAnimationMask, animationSpeed: 0.049999999999999996, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) }]);
        this.groupBackWalls.addShader(this.glowShader);
        this.groupBackWallProps.addShader(this.glowShader);
        this.groupBackProps.addShader(this.glowShader);
        this.groupMainProps.addShader(this.glowShader);
        this.groupGameplayProps.addShader(this.glowShader);
        this.sprGc = ([] : Array<h2d.Object>);
        this.lightFxs = ([] : Array<HSpriteBE>);
        this.torchLights = ([] : Array<PointLight>);
        this.groundFoliageDeck = new RandDeck(this.rng.random);
        var groups: haxe.ds.StringMap<LibGroup> = this.level.slib.groups;
        var k: { function hasNext(): Bool; function next(): String; } = groups.keys();
        while (k.hasNext()) {
            var k1: String;
            k1 = k.next();
            var frames: Array<FrameData> = (groups.get(k1) : LibGroup).frames;
            if (k1.indexOf("foliageGround", null) == 0) {
                for (i in 0...frames.length) {
                    if (frames[i] != null) {
                        this.groundFoliageDeck.push(this.level.slib.getTile(k1, i, 0.0, 1.0, null));
                    }
                }
            }
        }
        this.fxBgBatch = this.level.fx.createExternalBatch();
        this.level.scroller.addChildAt(this.fxBgBatch, Const.DP_ROOM_WALLS_BG);
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        if (r.flags.toInt() & 32 != 0) {
            super.createHoles(r, true);
        }
    }

    public override function render(): Void {
        super.render();
        this.renderBackground();
        for (e in (cast pr.Level.inlineL41(this.level.entitiesByClass, 20446) : Array<en.inter.exit.BgDoor>)) {
            if (e.destColor == null) {
                (cast e.spr.addShader(this.glowShader) : GlowKey);
            }
        }
        this.setAltColor(this.altColors);
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        {
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.8;
        var threshold: Float = 0.66;
        var flags: Int = 16777216;
        inline function isFlagged(lm: LevelMap, px: Int, py: Int): Bool {
            return px >= 0 && px < lm.wid && py >= 0 && py < lm.hei && lm.collisions[px + py * lm.wid] & 64 != 0;
        }
        for (y in 0...this.lmap.hei >> 1) {
            for (x in 0...this.lmap.wid >> 1) {
                var cx: Int = x << 1;
                var cy: Int = y << 1;
                var v: Float = 1.0 - Math.pow((this.lmap.blurredCols[cx + cy * this.lmap.wid] - 0.5) * 2.0, 1.5);
                if (v <= 0.1) {
                    continue;
                }
                if (this.lmap.hasCollEq(cx, cy, 225, 1) && !isFlagged(this.lmap, cx, cy) && this.lmap.hasCollEq(cx + 1, cy, 225, 1) && !isFlagged(this.lmap, cx + 1, cy) && this.lmap.hasCollEq(cx, cy + 1, 225, 1) && !isFlagged(this.lmap, cx, cy + 1) && this.lmap.hasCollEq(cx + 1, cy + 1, 225, 1) && !isFlagged(this.lmap, cx + 1, cy + 1)) {
                    var noise: Float = (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.5;
                    if (threshold < noise) {
                    var t: h2d.Tile = this.level.slib.getTileRandom("stampWallFront", cast 0, cast 0, this.rng.random, null);
                    var rng: Rand = this.rng;
                    if (rng.random(2) == 0) {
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
        for (dp in this.lmap.listDecoPlatforms(4, 512, 2263042)) {
            super.hfill(this.groupFrontWalls, this.groundFoliageDeck, dp.cx, dp.cy, dp.wid, 0.7);
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        if (z.hasGround && z.ymax - z.ymin >= 2 && z.xmax - z.xmin >= 2) {
            var thei: Int = Std.int(Math.min(z.ymax - z.ymin, 3.0));
            var remainingWid: Int = z.xmax - z.xmin;
            var xmin: Int = z.xmin;
            var xmax: Int = z.xmax;
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            var leftFirst: Bool = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 > 0.5;
            if (leftFirst) {
                var min2: Int;
                min2 = Std.int(Math.min(remainingWid, 3.0));
                var flag: Bool;
                if (min2 >= 2) {
                    var lmap2: LevelMap;
                    lmap2 = (this : level.LevelDisp).lmap;
                    var zXmin: Int;
                    zXmin = z.xmin;
                    var n: Int;
                    n = z.ymax - thei;
                    var decoGrid: Int = (zXmin >= 0 && zXmin < lmap2.wid && n >= 0 && n < lmap2.hei ? lmap2.decoGrid[zXmin + n * lmap2.wid] : 0);
                    flag = decoGrid & 65536 != 0;
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var lmap3: LevelMap;
                    lmap3 = (this : level.LevelDisp).lmap;
                    var zXmin2: Int;
                    zXmin2 = z.xmin;
                    var n2: Int;
                    n2 = z.ymax - 1;
                    var decoGrid2: Int = (zXmin2 >= 0 && zXmin2 < lmap3.wid && n2 >= 0 && n2 < lmap3.hei ? lmap3.decoGrid[zXmin2 + n2 * lmap3.wid] : 0);
                    flag2 = decoGrid2 & 65536 != 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var str: String;
                    str = 'rockLeft${(z.flags & 16 != 0 ? "Hole" : "")}${(min2 > 2 ? "Big" : "Medium")}';
                    super.addTile((this : level.LevelDisp).groupBackProps, str, z.xmin, z.ymax - 1, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmin + 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    var xmin1: Int;
                    xmin1 = xmin + min2;
                    remainingWid -= min2 + 1;
                }
                var min3: Int;
                min3 = Std.int(Math.min(remainingWid, 3.0));
                var flag3: Bool;
                if (min3 >= 2) {
                    var lmap4: LevelMap;
                    lmap4 = (this : level.LevelDisp).lmap;
                    var n3: Int;
                    n3 = z.xmax - 1;
                    var n4: Int;
                    n4 = z.ymax - thei;
                    var decoGrid3: Int = (n3 >= 0 && n3 < lmap4.wid && n4 >= 0 && n4 < lmap4.hei ? lmap4.decoGrid[n3 + n4 * lmap4.wid] : 0);
                    flag3 = decoGrid3 & 65536 != 0;
                } else {
                    flag3 = false;
                }
                var flag4: Bool;
                if (flag3) {
                    var lmap5: LevelMap;
                    lmap5 = (this : level.LevelDisp).lmap;
                    var n5: Int;
                    n5 = z.xmax - 1;
                    var n6: Int;
                    n6 = z.ymax - 1;
                    var decoGrid4: Int = (n5 >= 0 && n5 < lmap5.wid && n6 >= 0 && n6 < lmap5.hei ? lmap5.decoGrid[n5 + n6 * lmap5.wid] : 0);
                    flag4 = decoGrid4 & 65536 != 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var str2: String;
                    str2 = 'rockRight${(z.flags & 16 != 0 ? "Hole" : "")}${(min3 > 2 ? "Big" : "Medium")}';
                    super.addTile((this : level.LevelDisp).groupBackProps, str2, z.xmax - 1, z.ymax - 1, 1.0, 1.0, 1.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmax - 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    var xmax1: Int;
                    xmax1 = xmax - min3;
                    remainingWid -= min3 + 1;
                }
            } else {
                var min4: Int;
                min4 = Std.int(Math.min(remainingWid, 3.0));
                var flag5: Bool;
                if (min4 >= 2) {
                    var lmap6: LevelMap;
                    lmap6 = (this : level.LevelDisp).lmap;
                    var n7: Int;
                    n7 = z.xmax - 1;
                    var n8: Int;
                    n8 = z.ymax - thei;
                    var decoGrid5: Int = (n7 >= 0 && n7 < lmap6.wid && n8 >= 0 && n8 < lmap6.hei ? lmap6.decoGrid[n7 + n8 * lmap6.wid] : 0);
                    flag5 = decoGrid5 & 65536 != 0;
                } else {
                    flag5 = false;
                }
                var flag6: Bool;
                if (flag5) {
                    var lmap7: LevelMap;
                    lmap7 = (this : level.LevelDisp).lmap;
                    var n9: Int;
                    n9 = z.xmax - 1;
                    var n10: Int;
                    n10 = z.ymax - 1;
                    var decoGrid6: Int = (n9 >= 0 && n9 < lmap7.wid && n10 >= 0 && n10 < lmap7.hei ? lmap7.decoGrid[n9 + n10 * lmap7.wid] : 0);
                    flag6 = decoGrid6 & 65536 != 0;
                } else {
                    flag6 = false;
                }
                if (flag6) {
                    var str3: String;
                    str3 = 'rockRight${(z.flags & 16 != 0 ? "Hole" : "")}${(min4 > 2 ? "Big" : "Medium")}';
                    super.addTile((this : level.LevelDisp).groupBackProps, str3, z.xmax - 1, z.ymax - 1, 1.0, 1.0, 1.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmax - 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    xmax -= min4;
                    remainingWid -= min4 + 1;
                }
                var min5: Int;
                min5 = Std.int(Math.min(remainingWid, 3.0));
                var flag7: Bool;
                if (min5 >= 2) {
                    var lmap8: LevelMap;
                    lmap8 = (this : level.LevelDisp).lmap;
                    var zXmin3: Int;
                    zXmin3 = z.xmin;
                    var n11: Int;
                    n11 = z.ymax - thei;
                    var decoGrid7: Int = (zXmin3 >= 0 && zXmin3 < lmap8.wid && n11 >= 0 && n11 < lmap8.hei ? lmap8.decoGrid[zXmin3 + n11 * lmap8.wid] : 0);
                    flag7 = decoGrid7 & 65536 != 0;
                } else {
                    flag7 = false;
                }
                var flag8: Bool;
                if (flag7) {
                    var lmap9: LevelMap;
                    lmap9 = (this : level.LevelDisp).lmap;
                    var zXmin4: Int;
                    zXmin4 = z.xmin;
                    var n12: Int;
                    n12 = z.ymax - 1;
                    var decoGrid8: Int = (zXmin4 >= 0 && zXmin4 < lmap9.wid && n12 >= 0 && n12 < lmap9.hei ? lmap9.decoGrid[zXmin4 + n12 * lmap9.wid] : 0);
                    flag8 = decoGrid8 & 65536 != 0;
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    var str4: String;
                    str4 = 'rockLeft${(z.flags & 16 != 0 ? "Hole" : "")}${(min5 > 2 ? "Big" : "Medium")}';
                    super.addTile((this : level.LevelDisp).groupBackProps, str4, z.xmin, z.ymax - 1, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmin + 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    xmin += min5;
                    remainingWid -= min5 + 1;
                }
            }
            if (z.flags & 16 == 0 && z.flags & 262144 == 0) {
                if (z.flags & 2048 == 0 && remainingWid >= 10) {
                    this.addAlcoves(z);
                } else {
                    if (remainingWid >= 3 && z.ymax - z.ymin >= 5) {
                        var lightY: Int;
                        lightY = z.ymax * 24 - 72;
                        this.addLightHole((z.xmax + z.xmin) * 0.5 * 24.0, lightY);
                    }
                }
            }
        }
    }

    public function addAlcoves(z: DecoZone): Void {
        var size: Int = 8;
        var nalcoves: Int = Std.int((z.xmax - z.xmin) / size);
        if (nalcoves == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nalcoves * tile.width) / (nalcoves + 1);
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 72;
        for (i in 0...nalcoves) {
            tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
            var value: Float;
            value = z.xmin * 24;
            var tileWidth: Int;
            tileWidth = tile.width;
            var value2: Float;
            value2 = value + (margin + tile.width) * (i + 1);
            var tileWidth2: Int;
            tileWidth2 = tile.width;
            var px: Int;
            px = Std.int(value2 - (tile.width >> 1));
            this.groupBackWallProps.add(px, floorY, tile);
            var lightX: Int;
            if (i < nalcoves - 1) {
                lightX = px + (Std.int(tile.width + margin) >> 1);
                this.addLightHole(lightX, lightY);
            }
            if (nalcoves == 1) {
                var n: Int;
                n = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                var rng: Rand;
                rng = this.rng;
                var seed: Float;
                seed = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed;
                lightX = px + n * (((Std.int(seed) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                this.addLightHole(lightX, lightY);
            }
        }
        var lmap: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var n2: Int = z.xmax - z.xmin;
        var n3: Int = z.ymax - z.ymin;
        for (i2 in 0...n3) {
            for (i3 in 0...n2) {
                var n4: Int;
                n4 = zXmin + i3 + (zYmin + i2) * lmap.wid;
                var decoGrid: Array<Int>;
                decoGrid = lmap.decoGrid;
                var n5: Int;
                n5 = 1 << Type.enumIndex(wallUsed);
                var varrmw: Int;
                varrmw = decoGrid[n4];
                decoGrid[n4] = varrmw | n5;
            }
        }
    }

    public function addLightHole(px: Float, py: Float): Void {
        var lmap2: LevelMap = this.lmap;
        var n: Int = Std.int(px / 24.0);
        var n2: Int = Std.int(py / 24.0) - 1;
        var decoGrid: Int = (n >= 0 && n < lmap2.wid && n2 >= 0 && n2 < lmap2.hei ? lmap2.decoGrid[n + n2 * lmap2.wid] : 0);
        if (decoGrid & 262144 != 0) {
            return;
        }
        var lmap3: LevelMap = this.lmap;
        var n3: Int = Std.int(px / 24.0);
        var n4: Int = Std.int(py / 24.0) - 1;
        var decoGrid2: Int = (n3 >= 0 && n3 < lmap3.wid && n4 >= 0 && n4 < lmap3.hei ? lmap3.decoGrid[n3 + n4 * lmap3.wid] : 0);
        if (decoGrid2 & 64 != 0) {
            return;
        }
        var px1: Int = Std.int(px);
        var py1: Int = Std.int(py);
        this.lightPoints.push(new tool.CPoint(px1, py1));
        var t: h2d.Tile = this.level.slib.getTile("torchAT", 0, 0.5, 0.5, null);
        super.addPixelTile(this.groupBackWallProps, t, px1, py1, 262144, null, null, null, null, null);
        var l: PointLight = super.addDecoLight(px1, py1, "Torch");
        var assetsFx: SpriteLib = Assets.fx;
        var sbAddProps: HSpriteBatch = this.sbAddProps;
        var n5: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n5 == null) {
            n5 = 0;
        }
        if (sbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
            sbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sbAddProps, assetsFx, "torchATFxBlue", n5);
        var pivot: SpritePivot = hSpriteBE.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        hSpriteBE.updateTile();
        hSpriteBE.x = px1;
        hSpriteBE.y = py1;
        hSpriteBE.a = 0.5;
        this.lightFxs.push(hSpriteBE);
        this.torchLights.push(l);
        this.level.lAudio.addAmbientPoint((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/temple_lightloop.wav", hxd.res.Sound); }) : hxd.res.Sound), px1, py1, 0.1);
    }

    public override function createHoleGrid(r: Room, rGrid: Array<Bool>): Array<Bool> {
        for (y in 0...r.hei) {
            for (x in 0...r.wid) {
                var lmap: LevelMap = this.lmap;
                var cx: Int = r.x + x;
                var cy: Int = r.y + y;
                rGrid[x + y * r.wid] = (((cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei) ? lmap.decoGrid[cx + cy * lmap.wid] : 0) & 32) == 0;
            }
        }
        return rGrid;
    }

    public override function addHoleBackground(r: Room, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        super.addHoleBackground(r, xmin, xmax, ymin, ymax);
        var tbg: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ancientTemple/archeBigD_0.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        tbg.scaleToSize((xmax - xmin) * 24, (ymax - ymin) * 24);
        tbg.dx = -Std.int(1.0 * tbg.width);
        tbg.dy = -Std.int(0.0 * tbg.height);
        var bg: h2d.Bitmap = new h2d.Bitmap(tbg, null);
        bg.blendMode = h2d.BlendMode.None;
        bg.x = xmax * 24;
        bg.y = ymin * 24;
        this.sprGc.push(bg);
        this.level.scroller.addChildAt(bg, Const.DP_BACKGROUND);
        var fo3: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ancientTemple/smokeD.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.55, null, true, -0.25, null);
        var bg1: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ancientTemple/archeBigC_0.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.5, null, (null : Null<Float>), null);
        var fo2: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ancientTemple/smokeC.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.55, null, true, -0.35, null);
        var bg0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ancientTemple/archeBigB_0.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.6, null, (null : Null<Float>), null);
        var fo1: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ancientTemple/smokeB.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.75, null, true, -0.4, null);
        var fg0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ancientTemple/archeBigA_0.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.7, null, (null : Null<Float>), null);
        var fo0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ancientTemple/smokeA.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.75, null, true, -0.5, null);
        var fo4: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ancientTemple/smokeZ.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.75, null, true, -0.6, null);
        fo0.blendMode = fo1.blendMode = fo2.blendMode = fo3.blendMode = fo4.blendMode = h2d.BlendMode.Add;
        (cast bg1.addShader(this.bgGlowShader) : GlowKey);
        (cast bg0.addShader(this.bgGlowShader) : GlowKey);
        (cast fg0.addShader(this.bgGlowShader) : GlowKey);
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
        var addColor: Int = -15033612;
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
        var rtChannelWeight71: Float = 1.0;
        var value: Float = (((16777215 : UInt) >>> 16) : UInt);
        be.r = libs.MLib.round(value + (((addColor >>> 16) : UInt) - value) * rtChannelWeight71) / 255.0;
        var value2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        be.g = libs.MLib.round(value2 + (((addColor >>> 8 & 255) : UInt) - value2) * rtChannelWeight71) / 255.0;
        var value3: Float = (((16777215 : UInt) & 255) : UInt);
        be.b = libs.MLib.round(value3 + (((addColor & 255) : UInt) - value3) * rtChannelWeight71) / 255.0;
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
            be1.scaleY = value4 / be1.t.height * (0.5 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.25);
            var rtChannelWeight129: Float = 1.0;
            var value5: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value6: Float = (((addColor >>> 16) : UInt) - value5) * rtChannelWeight129;
            be1.r = libs.MLib.round(value5 + value6) / 255.0;
            var value7: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            be1.g = libs.MLib.round(value7 + (((addColor >>> 8 & 255) : UInt) - value7) * rtChannelWeight129) / 255.0;
            var value8: Float = (((16777215 : UInt) & 255) : UInt);
            var value9: Float = (((addColor & 255) : UInt) - value8) * rtChannelWeight129;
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

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        if (this.level.atManager != null && this.level.atManager.isOpened) {
            this.level.fx.biomeAncientTemple(this.biomeFxColor);
            var levelFx7: Fx = this.level.fx;
            var viewport2: Viewport = levelFx7.viewport;
            var value: Float = viewport2.realX - viewport2.wid * 0.5 - 200.0;
            var viewport3: Viewport = levelFx7.viewport;
            var value2: Float = viewport3.realX + viewport3.wid * 0.5 + 200.0;
            var px: Float = value + Math.random() * (value2 - value) + levelFx7.viewport.dx * 65.0;
            var levelFx: Fx = this.level.fx;
            var viewport5: Viewport = levelFx.viewport;
            var value3: Float = viewport5.realY - viewport5.hei * 0.5 - 200.0;
            var viewport4: Viewport = levelFx.viewport;
            var value4: Float = viewport4.realY + viewport4.hei * 0.5 + 200.0;
            var py: Float = value3 + Math.random() * (value4 - value3) + levelFx.viewport.dy * 65.0;
            var p: HParticle = this.level.fx.allocExternal(this.fxBgBatch, this.level.fx.getTile("foliageParallaxC"), px, py, (null : { var __alloc: Int; }));
            var levelFx8: Fx = this.level.fx;
            var animYr: Float = (1.0 + Math.random()) * -1.0;
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(animYr * pT.height);
            p.animXr = 0.5;
            p.animYr = animYr;
            var value5: Float = 0.7 + Math.random() * 0.20000000000000007;
            var levelFx9: Fx = this.level.fx;
            var value6: Float = 0.2 + Math.random() * 0.09999999999999998;
            var levelFx10: Fx = this.level.fx;
            p.setFadeS(value5, value6, 0.4 + Math.random() * 0.29999999999999993);
            var levelFx2: Fx = this.level.fx;
            p.dx = (1.0 + Math.random()) * -1.0;
            var levelFx3: Fx = this.level.fx;
            p.dy = 1.5 + Math.random() * 1.5;
            var levelFx4: Fx = this.level.fx;
            p.gx = Math.random() * 0.005 * (Std.random(2) * 2 - 1);
            var levelFx5: Fx = this.level.fx;
            p.gy = Math.random() * 0.005 * (Std.random(2) * 2 - 1);
            var levelFx6: Fx = this.level.fx;
            p.set_lifeS(2.0 + Math.random() * 0.5);
            p.data0 = 0.0;
            p.onUpdate = this.level.fx._ash;
            var levelFx11: Fx = this.level.fx;
            var viewport6: Viewport = levelFx11.viewport;
            var value7: Float = viewport6.realX - viewport6.wid * 0.5 - 200.0;
            var viewport7: Viewport = levelFx11.viewport;
            var value8: Float = viewport7.realX + viewport7.wid * 0.5 + 200.0;
            px = value7 + Math.random() * (value8 - value7) + levelFx11.viewport.dx * 65.0;
            var levelFx12: Fx = this.level.fx;
            var viewport8: Viewport = levelFx12.viewport;
            var value9: Float = viewport8.realY - viewport8.hei * 0.5 - 200.0;
            var viewport9: Viewport = levelFx12.viewport;
            var value10: Float = viewport9.realY + viewport9.hei * 0.5 + 200.0;
            py = value9 + Math.random() * (value10 - value9) + levelFx12.viewport.dy * 65.0;
            p = this.level.fx.allocExternal(this.fxBgBatch, this.level.fx.getTile("foliageParallaxC"), px, py, (null : { var __alloc: Int; }));
            var levelFx13: Fx = this.level.fx;
            var animYr2: Float = (1.0 + Math.random()) * -1.0;
            var pT2: h2d.Tile = p.t;
            pT2.dx = -Std.int(0.5 * pT2.width);
            pT2.dy = -Std.int(animYr2 * pT2.height);
            p.animXr = 0.5;
            p.animYr = animYr2;
            var value11: Float = 0.7 + Math.random() * 0.20000000000000007;
            var levelFx14: Fx = this.level.fx;
            var value12: Float = 0.2 + Math.random() * 0.09999999999999998;
            var levelFx15: Fx = this.level.fx;
            p.setFadeS(value11, value12, 0.4 + Math.random() * 0.29999999999999993);
            var levelFx16: Fx = this.level.fx;
            p.dx = (1.0 + Math.random()) * -1.0;
            var levelFx17: Fx = this.level.fx;
            p.dy = 1.5 + Math.random() * 1.5;
            var levelFx18: Fx = this.level.fx;
            p.gx = Math.random() * 0.005 * (Std.random(2) * 2 - 1);
            var levelFx19: Fx = this.level.fx;
            p.gy = Math.random() * 0.005 * (Std.random(2) * 2 - 1);
            var levelFx20: Fx = this.level.fx;
            p.set_lifeS(2.0 + Math.random() * 0.5);
            p.data0 = 0.0;
            p.onUpdate = this.level.fx._ash;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var fxBgBatch: HSpriteBatch = this.fxBgBatch;
        if (fxBgBatch != null && fxBgBatch.parent != null) {
            fxBgBatch.parent.removeChild(fxBgBatch);
        }
        for (spr in this.sprGc) {
            if (spr != null && spr.parent != null) {
                spr.parent.removeChild(spr);
            }
        }
    }

    public function renderBackground(): Void {
        var atlas: SpriteLib = this.level.slib;
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var e: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/" + "linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode)), p);
        e.y = -1.0;
        var pVwid: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        e.scaleX = ((pBounds.xMax - pBounds.xMin - pVwid) * p.scrollX + pVwid) / e.tile.width;
        var pVhei: Float = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        e.scaleY = ((pBounds2.yMax - pBounds2.yMin - pVhei) * p.scrollY + pVhei) / e.tile.height;
        e.scaleY *= 0.4;
        var eColor: h3d.Vector = e.color;
        eColor.x = 0.3254901960784314;
        eColor.y = 0.06274509803921569;
        eColor.z = 0.4;
        eColor.w = 1.0;
        e.alpha = 0.55;
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var pBounds3: h2d.col.Bounds = p.bounds;
        p.x = 0.0;
        p.y = pBounds3.yMax - pBounds3.yMin;
        var t: h2d.Tile = atlas.getTile("bg/" + "linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode));
        t.flipY();
        t.dx = -Std.int(0.0 * t.width);
        t.dy = -Std.int(1.0 * t.height);
        var e1: h2d.Bitmap = new h2d.Bitmap(t, p);
        var pVwid2: Float = p.vwid;
        var pBounds4: h2d.col.Bounds = p.bounds;
        e1.scaleX = ((pBounds4.xMax - pBounds4.xMin - pVwid2) * p.scrollX + pVwid2) / e1.tile.width;
        var pVhei2: Float = p.vhei;
        var pBounds5: h2d.col.Bounds = p.bounds;
        e1.scaleY = ((pBounds5.yMax - pBounds5.yMin - pVhei2) * p.scrollY + pVhei2) / e1.tile.height;
        e1.scaleY *= 0.33;
        var e1Color: h3d.Vector = e1.color;
        e1Color.x = 0.9568627450980393;
        e1Color.y = 0.054901960784313725;
        e1Color.z = 0.30980392156862746;
        e1Color.w = 1.0;
        e1.alpha = 0.0;
    }

    public function switchColors(isAltColors: Bool): Void {
        this.altColors = isAltColors;
        this.setAltColor(this.altColors);
    }

    public function setAltColor(v: Bool): Void {
        var glowColor: Int = 1149674;
        var camFogTop: Int = 1149674;
        var camFogBot: Int = 1149674;
        var groundSmoke: Int = 1149674;
        var lightFxTile: String = "torchATFxBlue";
        var lightColor: Int = 1149674;
        this.biomeFxColor = 1149674;
        var scrollerShadowColor: h3d.Vector = this.level.scroller.shadowColor;
        scrollerShadowColor.x = 0.06666666666666667;
        scrollerShadowColor.y = 0.5411764705882353;
        scrollerShadowColor.z = 0.9176470588235294;
        scrollerShadowColor.w = 1.0;
        if (this.altColors) {
            glowColor = 15352081;
            camFogTop = 15352081;
            camFogBot = 15352081;
            groundSmoke = 15352081;
            lightFxTile = "torchATFxOrange";
            lightColor = 15352081;
            this.biomeFxColor = 15352081;
            var scrollerShadowColor2: h3d.Vector = this.level.scroller.shadowColor;
            scrollerShadowColor2.x = 0.9176470588235294;
            scrollerShadowColor2.y = 0.2549019607843137;
            scrollerShadowColor2.z = 0.06666666666666667;
            scrollerShadowColor2.w = 1.0;
        }
        var glowAnimationMask: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("perlinNoise.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: glowColor, animationTextureMask: glowAnimationMask }];
        this.glowShader.setGlowDatas(colorsData);
        this.glowShader.setGlowDatas(colorsData);
        colorsData = [{ inner: glowColor, animationTextureMask: glowAnimationMask, animationSpeed: 0.049999999999999996, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) }];
        this.bgGlowShader.setGlowDatas(colorsData);
        this.bgGlowShader.setGlowDatas(colorsData);
        var camFogShaderTopColor__: h3d.Vector = this.camFogShader.topColor;
        camFogShaderTopColor__.x = (camFogTop >> 16 & 255) / 255.0;
        camFogShaderTopColor__.y = (camFogTop >> 8 & 255) / 255.0;
        camFogShaderTopColor__.z = (camFogTop & 255) / 255.0;
        camFogShaderTopColor__.w = (camFogTop >>> 24) / 255.0;
        var camFogShaderBotColor__: h3d.Vector = this.camFogShader.botColor;
        camFogShaderBotColor__.x = (camFogBot >> 16 & 255) / 255.0;
        camFogShaderBotColor__.y = (camFogBot >> 8 & 255) / 255.0;
        camFogShaderBotColor__.z = (camFogBot & 255) / 255.0;
        camFogShaderBotColor__.w = (camFogBot >>> 24) / 255.0;
        var dat: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = (cast this.lmap.biome);
        var topAlpha: Float = 0.0;
        var botAlpha: Float = 0.0;
        if (dat.camEffects != null) {
            if (dat.camEffects.camFogTopAlpha != null) {
                topAlpha = cast(dat.camEffects.camFogTopAlpha, Float);
            }
            if (dat.camEffects.camFogBotAlpha != null) {
                botAlpha = cast(dat.camEffects.camFogBotAlpha, Float);
            }
        }
        this.camFogShader.topColor.w = topAlpha;
        this.camFogShader.botColor.w = botAlpha;
        var tgSmokeColor: h3d.Vector = this.tgSmoke.color;
        var n: Int = -16777216 | groundSmoke;
        tgSmokeColor.x = (n >> 16 & 255) / 255.0;
        tgSmokeColor.y = (n >> 8 & 255) / 255.0;
        tgSmokeColor.z = (n & 255) / 255.0;
        tgSmokeColor.w = (n >>> 24) / 255.0;
        for (fx in this.lightFxs) {
            var assetsFx: SpriteLib = Assets.fx;
            var rpFrame = 0;
            var changed: Bool = false;
            if (assetsFx != null && fx.lib != assetsFx) {
                changed = true;
                if (lightFxTile == null) {
                    fx.groupName = null;
                    fx.group = null;
                    fx.frameData = null;
                }
                if (fx.allocated && fx.lib != null) {
                    fx.lib.removeChild(fx);
                }
                fx.lib = assetsFx;
                if (fx.allocated) {
                    fx.lib.addChild(fx);
                }
                if (fx.pivot.isUndefined) {
                    var pivot: libs.heaps.slib.SpritePivot;
                    pivot = fx.pivot;
                    pivot.centerFactorX = fx.lib.defaultCenterX;
                    pivot.centerFactorY = fx.lib.defaultCenterY;
                    pivot.usingFactor = true;
                    pivot.isUndefined = false;
                    fx.updateTile();
                }
            }
            if (lightFxTile != null && lightFxTile != fx.groupName) {
                changed = true;
                fx.groupName = lightFxTile;
            }
            if (rpFrame != fx.frame) {
                changed = true;
                fx.frame = rpFrame;
            }
            if (!fx.destroyed && fx.groupName != null && changed) {
                var lib3: libs.heaps.slib.AnimManager.SpriteLib = fx.lib;
                var groupName2: String = fx.groupName;
                var currentGroup: libs.heaps.slib.SpriteLib.LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                fx.group = currentGroup;
                var lib2: libs.heaps.slib.AnimManager.SpriteLib = fx.lib;
                var groupName3: String = fx.groupName;
                var currentGroup2: libs.heaps.slib.SpriteLib.LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                fx.frameData = (currentGroup2 == null ? null : currentGroup2.frames[rpFrame]);
                if (fx.frameData == null) {
                    throw 'Unknown frame: ${fx.groupName}($rpFrame)';
                }
                fx.updateTile();
                if (fx.onFrameChange != null) {
                    fx.onFrameChange();
                }
            }
        }
        for (l in this.torchLights) {
            l.setColor(lightColor);
        }
    }
}

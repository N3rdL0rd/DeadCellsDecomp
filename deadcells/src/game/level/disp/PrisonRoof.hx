// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoPlatform;
import level.DecoTypes.DecoZone;
import level.JunkMode;
import level.LevelMap;
import level.Room;
import level.BiomeDisp;
import libs.Rand;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import light.Scatterer;
import shader.GlowKey;
import shader.LScatContrib;

enum __ClosureCtx_18747 {
    Ctx(arg0: ParallaxGroup, arg1: Array<Dynamic>, arg2: PrisonRoof);
}

class PrisonRoof extends BiomeDisp {
    public var horizonY: Array<Int>;
    public var horizonMean: Float;
    public var perlin: hxd.Perlin;
    public var sbFlags: HSpriteBatch;
    public var cloudGroups: Array<ParallaxGroup>;

    public function new(p: pr.Level, map: LevelMap) {
        super(p, map, null);
        this.junkMode = JunkMode.OnlyInside;
        this.fxTorch = "fxTorchTurquoise";
        this.fxCauldron = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
        var lmapWid: Int = this.lmap.wid;
        var var10: Array<Int> = ([] : Array<Int>);
        if (lmapWid > 0) {
            var10[lmapWid - 1] = cast(null, Int);
        }
        this.horizonY = var10;
        var found: Bool;
        var cy: Int;
        if (this.level.map.infos.group == 1) {
            var lmapWid2: Int = this.lmap.wid;
            for (cx in 0...lmapWid2) {
                found = false;
                var lmapHei: Int;
                lmapHei = this.lmap.hei;
                for (cy in 0...lmapHei) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var23: Bool = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.collisions[cx + cy * lmap3.wid] & 1 != 0 : true);
                    var var27: Bool;
                    if (!var23) {
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        var27 = lmap2.hasColl(cx, cy + 1);
                    } else {
                        var27 = false;
                    }
                    if (var27) {
                        this.horizonY[cx] = cy;
                        found = true;
                        break;
                    }
                }
                if (!found) {
                    this.horizonY[cx] = -1;
                }
            }
        } else {
            var lmapWid3: Int = this.lmap.wid;
            for (cx in 0...lmapWid3) {
                var min: Int;
                min = 9999;
                var max: Int;
                max = -1;
                found = false;
                var lmapHei2: Int;
                lmapHei2 = this.lmap.hei;
                for (cy in 0...lmapHei2) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var var145: Bool;
                    if (!(lmap4.hasColl(cx, cy))) {
                        var lmap5: LevelMap;
                        lmap5 = this.lmap;
                        var145 = lmap5.hasColl(cx, cy + 1);
                    } else {
                        var145 = false;
                    }
                    if (var145) {
                        var r: Room;
                        r = this.lmap.getRoomAt(cx, cy);
                        if (r != null && r.flags.value & 8 != 0) {
                            found = true;
                            if (cy < min) {
                                min = cy;
                            }
                            if (max < cy) {
                                max = cy;
                            }
                        }
                    }
                }
                if (found) {
                    this.horizonY[cx] = min + max >> 1;
                } else {
                    this.horizonY[cx] = -1;
                }
            }
        }
        this.horizonMean = 0.0;
        var cpt: Int = 0;
        var lmapWid4: Int = this.lmap.wid;
        for (cx in 0...lmapWid4) {
            cy = this.horizonY[cx];
            if (cy < 0) {
                continue;
            }
            this.horizonMean += cy;
            cpt++;
        }
        this.horizonMean = this.horizonMean * 24.0 / cpt;
        this.perlin = new hxd.Perlin();
        var get2: SpriteLib = Assets.lib.get("atlas/flag.atlas");
        if (get2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbFlags = new HSpriteBatch(get2.pages[0], null);
        this.sbFlags.blendMode = h2d.BlendMode.None;
        this.level.scroller.addChildAt(this.sbFlags, Const.DP_ROOM_BACK);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var sbFlags2: HSpriteBatch = this.sbFlags;
        if (sbFlags2 != null && sbFlags2.parent != null) {
            sbFlags2.parent.removeChild(sbFlags2);
        }
    }

    public override function decorateLevel(): Void {
        this.decorateSides();
        this.decorateInvisibleCollRoofs();
        this.addCrenels();
        this.addFences();
    }

    public override function render(): Void {
        super.render();
        this.renderBackground();
    }

    public override function decorateZone(z: DecoZone): Void {
        if (z.gFlags & 64 != 0) {
            var cw: Int = 3;
            var ch: Int = 4;
            var chSpace: Float = 1.0;
            var cvSpace:Float=1.0;
            if (z.xmax-z.xmin < cw || z.ymax-z.ymin < ch) return;
            var nh = Math.floor((z.xmax - z.xmin - chSpace) / (cw + chSpace));
            var nv: Int = Math.floor((z.ymax - z.ymin - cvSpace) / (ch + cvSpace));
            if (nh == 0 || nv == 0) {
                return;
            }
            chSpace = (z.xmax - z.xmin - cw * nh) / (nh + 1);
            cvSpace = (z.ymax - z.ymin - ch * nv) / (nv + 1);
            var scale: Float = 0.5;
            for (i in 0...nv) {
                var cy: Float = z.ymin + (ch + cvSpace) * i + cvSpace;
                for (j in 0...nh) {
                    var cx: Float = z.xmin + (cw + chSpace) * j + chSpace;
                    var p: Float = (this.perlin.perlin(this.level.map.seed, (cx + cw * 0.5) * scale, (cy + ch * 0.5) * scale, 4) + 1.0) * 0.5;
                    if (p < 0.5) {
                        continue;
                    }
                    var rng3: Rand = this.rng;
                    var var33:Null<Bool> = true;
                    if (var33 == null) {
                        var33 = false;
                    }
                    var seed2: Float = rng3.seed;
                    var var159: Float = (seed2 * 16807.0) % 2147483647.0;
                    rng3.seed = var159;
                    var var169: Float = ((Std.int(var159) & 1073741823) : Int) % 10007 / 10007.0 * (chSpace / 2.0);
                    var var183: Int;
                    if (cast(var33, Bool)) {
                        var var175: Float = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = var175;
                        var183 = ((Std.int(var175) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        var183 = 1;
                    }
                    var offX: Float = var169 * var183;
                    super.addTile(this.groupFrontWallProps, "stampWindow", Std.int(cx + offX), Std.int(cy), null, null, null, null, null, null, null, null, null, null);
                }
            }
            return;
        }
        var var50: Bool;
        if (!z.hasGround && z.ymax - z.ymin > z.xmax - z.xmin && z.ymax - z.ymin > 2 && z.xmax - z.xmin >= 2 && z.gFlags & 8 != 0 && z.hasCeiling) {
            if (z.flags & 16 == 0) {
                var rng5: Rand = this.rng;
                var var216: Float = (rng5.seed * 16807.0) % 2147483647.0;
                rng5.seed = var216;
                var50 = ((Std.int(var216) & 1073741823) : Int) % 10007 / 10007.0 < 0.75;
            } else {
                var50 = true;
            }
        } else {
            var50 = false;
        }
        if (var50) {
            var var4100: Int = z.xmax - z.xmin - 1;
            if(var4100==0) var4100=1;
            var var241: Float = (z.xmax - z.xmin) * 24 / (var4100 + 1);
            var var251: Float = (z.ymax - z.ymin) * 24 / (var4100 + 1);
            var var51: Array<Int> = ([] : Array<Int>);
            for (i1 in 0...var4100) {
                var rng6: Rand = this.rng;
                var seed3: Float = rng6.seed;
                var var262: Float = (seed3 * 16807.0) % 2147483647.0;
                rng6.seed = var262;
                var51.push(Std.int((i1 + 1) * var251 + ((Std.int(var262) & 1073741823) : Int) % 10007 / 10007.0 * 24.0));
            }
            var heights: Array<Int> = var51;
            Lib.shuffleArray((cast heights : Array<Dynamic>), this.rng.random);
            for (i1 in 0...var4100) {
                var px: Int = Std.int(z.xmin * 24 + var241 * (i1 + 1));
                this.addSuspendedCage(px, z.ymin * 24, cast(heights.pop(), Int));
            }
        }
        if (z.gFlags & 8 == 0 || z.flags & 16 != 0) {
            var var56: Bool;
            if (z.hasGround && z.xmax - z.xmin > 5 && z.flags & 264 == 0) {
                var rng7: Rand = this.rng;
                var var318: Float = (rng7.seed * 16807.0) % 2147483647.0;
                rng7.seed = var318;
                var56 = ((Std.int(var318) & 1073741823) : Int) % 10007 / 10007.0 < 1.6;
            } else {
                var56 = false;
            }
            if (var56) {
                var rng8: Rand = this.rng;
                var var331: Int = z.xmax - z.xmin;
                var var336: Float = (rng8.seed * 16807.0) % 2147483647.0;
                rng8.seed = var336;
                var var342: Int = z.xmin + ((Std.int(var336) & 1073741823) : Int) % var331;
                if (this.isTransparent(var342, z.ymax - 7, 3, 7, null) && !super.hasObjectNear("flag", var342, z.ymax, 10.0)) {
                    super.addObject("smallFlag", var342, z.ymax);
                    var get2: SpriteLib = Assets.lib.get("atlas/flag.atlas");
                    var sbFlags2: HSpriteBatch = this.sbFlags;
                    if (sbFlags2.tile.isDisposed() && get2.pages.length == 1) {
                        sbFlags2.tile.setTexture(get2.pages[0].innerTex);
                    }
                    var be: HSpriteBE = new HSpriteBE(sbFlags2, get2, "flagSmall", 0);
                    var bePivot: SpritePivot = be.pivot;
                    bePivot.centerFactorX = 0.0;
                    bePivot.centerFactorY = 0.0;
                    bePivot.usingFactor = true;
                    bePivot.isUndefined = false;
                    be.updateTile();
                    be.x = var342 * 24;
                    be.y = z.ymax * 24 - be.frameData.realHei;
                    if (be._animManager == null) {
                        be._animManager = new AnimManager(be);
                        if (be.batch != null) {
                            be.batch.hasUpdate = true;
                        }
                        if (be.onAnimManAlloc != null) {
                            be.onAnimManAlloc(be._animManager);
                        }
                    }
                    be._animManager.play("flagSmall", null, null).loop(null);
                    if (be._animManager == null) {
                        be._animManager = new AnimManager(be);
                        if (be.batch != null) {
                            be.batch.hasUpdate = true;
                        }
                        if (be.onAnimManAlloc != null) {
                            be.onAnimManAlloc(be._animManager);
                        }
                    }
                    var var401: AnimManager = be._animManager;
                    var rng4: Rand = this.rng;
                    var var406: Float = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var406;
                    var var418: Float = 0.3 + ((Std.int(var406) & 1073741823) : Int) % 10007 / 10007.0 * 0.15000000000000002;
                    if (!var401.destroyed && var401.stack.length > 0) {
                        var401.stack[var401.stack.length - 1].speed = var418;
                    }
                    if (be._animManager == null) {
                        be._animManager = new AnimManager(be);
                        if (be.batch != null) {
                            be.batch.hasUpdate = true;
                        }
                        if (be.onAnimManAlloc != null) {
                            be.onAnimManAlloc(be._animManager);
                        }
                    }
                    be._animManager.onEachLoop(() -> {
                        if (be._animManager == null) {
                            be._animManager = new AnimManager(be);
                            if (be.batch != null) {
                                be.batch.hasUpdate = true;
                            }
                            if (be.onAnimManAlloc != null) {
                                be.onAnimManAlloc(be._animManager);
                            }
                        }
                        var var33: AnimManager = be._animManager;
                        var rng2: Rand = this.rng;
                        var var36: Float = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var36;
                        var var44: Float = 0.3 + ((Std.int(var36) & 1073741823) : Int) % 10007 / 10007.0 * 0.15000000000000002;
                        if (!var33.destroyed && var33.stack.length > 0) {
                            var33.stack[var33.stack.length - 1].speed = var44;
                        }
                        return;
                    });
                    if (be._animManager == null) {
                        be._animManager = new AnimManager(be);
                        if (be.batch != null) {
                            be.batch.hasUpdate = true;
                        }
                        if (be.onAnimManAlloc != null) {
                            be.onAnimManAlloc(be._animManager);
                        }
                    }
                    be._animManager.unsync();
                    this.level.lAudio.addAmbientPoint((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/flag.wav", hxd.res.Sound); }) : hxd.res.Sound), be.x, be.y, null);
                }
            }
            return;
        }
        var validForAlcove: Bool = false;
        if (z.hasGround && z.ymax - z.ymin > 4 && z.xmax - z.xmin > 6) {
            var lmap3: LevelMap = this.lmap;
            var zXmin: Int = z.xmin;
            var var470: Int = z.ymin - 1;
            var hasCeiling = zXmin>=0 && zXmin<lmap3.wid && var470>=0 && var470<lmap3.hei ? lmap3.collisions[zXmin+var470*lmap3.wid]&225==1:true;
            validForAlcove = true;
            if (z.xmax - z.xmin < 14) {
                for (x in z.xmin + 1...z.xmax) {
                    var lmap2: LevelMap = this.lmap;
                    var var497: Int = z.ymin - 1;
                    if ((x>=0 && x<lmap2.wid && var497>=0 && var497<lmap2.hei ? lmap2.collisions[x+var497*lmap2.wid]&225==1 : true) != hasCeiling) {
                        validForAlcove = false;
                        break;
                    }
                }
            }
        }
        if (validForAlcove) {
            this.addAlcove(z);
        } else {
            if (z.xmax - z.xmin >= 3 && z.ymax - z.ymin >= 5) {
                var nw: Int = Std.int((z.xmax - z.xmin + 2) / 5.0);
                var var544: Int = z.xmin + Std.int((z.xmax - z.xmin - nw * 5) * 0.5 + 1.0);
                if (z.ymax - z.ymin >= 7) {
                    var nh = Std.int((z.ymax - z.ymin + 1) / 8.0);
                    var var572: Int = z.ymin + Std.int((z.ymax - z.ymin - 1 - nh * 8) * 0.5 + 1.0);
                    for (x in 0...nw) {
                        for (y in 0...nh) {
                            super.addTile(this.groupBackWallProps, "windowRoof", var544 + x * 5, var572 + y * 8, 0.0, 0.0, 0.0, 0.0, 262160, 262144, null, null, null, null);
                        }
                    }
                } else {
                    var nh = Std.int((z.ymax - z.ymin + 1) / 6.0);
                    var var623: Int = z.ymin + Std.int((z.ymax - z.ymin - 1 - nh * 6) * 0.5 + 1.0);
                    for (x in 0...nw) {
                        for (y in 0...nh) {
                            var t: h2d.Tile = super.addTile(this.groupBackWallProps, "windowRoofSmall", var544 + x * 5, var623 + y * 6, 0.0, 0.0, 0.0, 0.0, 262160, 262144, null, null, null, null);
                            if (t != null && z.hasGround) {
                                var var658: Float = var544 + x * 5 + 3.5;
                                var lightY: Int = var623 + y * 6 + 2;
                                if (z.xmax >= var658) {
                                    super.addTorch(var658 * 24.0, lightY * 24, null);
                                }
                            }
                        }
                    }
                }
            }
        }
        z.updateFlags(this.lmap);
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

    public function isCorrupt(): Bool {
        return this.level.map.id == "PrisonRoofCorrupt";
    }

    public function addAlcove(z: DecoZone): Void {
        var ndoors: Int = Std.int((z.xmax - z.xmin) / (cast 7));
        var tile: h2d.Tile = this.level.slib.getTile("alcoveBench", 0, 0.5, 1.0, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - ndoors * tile.width) / (ndoors + 1);
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 72;
        for (i in 0...ndoors) {
            var doorX: Int;
            doorX = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            this.groupBackWallProps.add(doorX, floorY, tile);
            if (this.isCorrupt()) {
                super.addDecoLight(doorX - 36, floorY - 72, "PrisonRoof_L2Alcove");
                super.addDecoLight(doorX + 36, floorY - 72, "PrisonRoof_L2Alcove");
            } else {
                super.addDecoLight(doorX - 36, floorY - 72, "PrisonRoofAlcove");
                super.addDecoLight(doorX + 36, floorY - 72, "PrisonRoofAlcove");
            }
            var cx: Int;
            cx = Std.int(doorX / 24) - 2;
            var var34: Int;
            var34 = cx + 5;
            for (x in cx...var34) {
                var zYmax: Int;
                zYmax = z.ymax;
                for (y in z.ymax - 5...zYmax) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var wid2: Int;
                    wid2 = lmap2.wid;
                    var var39: Int;
                    var39 = x + y * lmap2.wid;
                    var decoGrid2: Array<Int>;
                    decoGrid2 = lmap2.decoGrid;
                    var varrmw0: Int;
                    varrmw0 = decoGrid2[var39];
                    decoGrid2[var39] = varrmw0 | 262144;
                }
                var var128: Int;
                var128 = z.ymax - 1;
                for (y in z.ymax - 4...var128) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var wid3: Int;
                    wid3 = lmap3.wid;
                    var var132: Int;
                    var132 = x + y * lmap3.wid;
                    var decoGrid3: Array<Int>;
                    decoGrid3 = lmap3.decoGrid;
                    var varrmw0: Int;
                    varrmw0 = decoGrid3[var132];
                    decoGrid3[var132] = varrmw0 | 16;
                }
            }
            var lightX: Int;
            if (i < ndoors - 1) {
                lightX = doorX + (Std.int(tile.width + margin) >> 1);
                super.addTorch(lightX, lightY, null);
            }
            if (ndoors == 1 && z.xmax - z.xmin > 7) {
                var var174: Int;
                var174 = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                var rng2: Rand;
                rng2 = this.rng;
                var var179: Float;
                var179 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var179;
                lightX = doorX + var174 * (((Std.int(var179) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                super.addTorch(lightX, lightY, null);
            }
        }
    }

    public function renderBackground(): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        this.cloudGroups = ([] : Array<ParallaxGroup>);
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var horizonTierSize: Float;
        if (this.horizonMean < (lmapBounds.yMax - lmapBounds.yMin) * 0.5) {
            horizonTierSize = this.horizonMean * 0.5;
        } else {
            var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
            horizonTierSize = (lmapBounds2.yMax - lmapBounds2.yMin - this.horizonMean) * 0.5;
        }
        var horizonT1: Float = this.horizonMean - horizonTierSize;
        var horizonT2: Float = this.horizonMean;
        var horizonT3: Float = this.horizonMean + horizonTierSize;
        var scrollY: Float = 0.2;
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, scrollY);
        var rpKey20 = "bg/" + "sky";
        var sky: h2d.Bitmap = new h2d.Bitmap(atlas.getTile(rpKey20, 0), p);
        {
        var var24: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        sky.posChanged = true;
        sky.scaleX = ((pBounds.xMax - pBounds.xMin - var24) * p.scrollX + var24) / sky.tile.width;
        }
        {
        var var24 = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        sky.posChanged = true;
        sky.scaleY = ((pBounds2.yMax - pBounds2.yMin - var24) * p.scrollY + var24) / sky.tile.height;
        }
        sky.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(sky, "BackgroundFar");
        var p = super.createParallax(Const.DP_BACKGROUND, 0.0, scrollY);
        {
        var sunX: Float = (this.level.map.infos.group == 1 ? 0.6 : 0.25);
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds4.xMax - lmapBounds4.xMin) * sunX;
        p.posChanged = true;
        p.y = horizonT1;
        var scat: Scatterer;
        var sun: h2d.Bitmap;
        if (this.isCorrupt()) {
            scat = new Scatterer(p);
            var rpKey43 = "bg/" + "sun";
            sun = new h2d.Bitmap(atlas.getTile(rpKey43, 0, 0.5, 0.5, null), scat);
            super.applyScatterConf(scat, this.lmap.biome.scatterConf);
            var sunColor: h3d.Vector = sun.color;
            sunColor.x = 0.12549019607843137;
            sunColor.y = 1.0;
            sunColor.z = 0.807843137254902;
            sunColor.w = 1.0;
            sun.blendMode = h2d.BlendMode.None;
        } else {
            scat = new Scatterer(p);
            var rpKey53 = "bg/" + "sun";
            sun = new h2d.Bitmap(atlas.getTile(rpKey53, 0, 0.5, 0.5, null), scat);
            super.applyScatterConf(scat, this.lmap.biome.scatterConf);
            var sunColor2: h3d.Vector = sun.color;
            sunColor2.x = 1.0;
            sunColor2.y = 0.9176470588235294;
            sunColor2.z = 0.7098039215686275;
            sunColor2.w = 1.0;
            sun.blendMode = h2d.BlendMode.None;
        }
        }
        var tiles: Array<h2d.Tile>;
        if (this.isCorrupt()) {
            var rpX:Null<Float> = null; var rpY:Null<Float> = null;
            var var216: String = "bg/" + "cloudTopC";
            var tiles1: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
            for (var55 in (var216 == null ? atlas.currentGroup : atlas.groups.get(var216)).anim) {
                tiles1.push(atlas.getTile(var216, var55, rpX, rpY, null));
            }
            var pC: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.25, 0.2);
            pC.hfill(tiles1, 0.0, null, null, null, this.rng.random, null);
            var rpX:Null<Float> = null; var rpY:Null<Float> = null;
            var var233: String = "bg/" + "cloudTopB";
            var tiles = ([] : Array<h2d.Tile>);
            for (var55 in (var233 == null ? atlas.currentGroup : atlas.groups.get(var233)).anim) {
                tiles.push(atlas.getTile(var233, var55, rpX, rpY, null));
            }
            var pB: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.35, 0.3);
            pB.hfill(tiles, 0.0, null, null, null, this.rng.random, null);
            var rpX:Null<Float> = null; var rpY:Null<Float> = null;
            var var257: String = "bg/" + "cloudTopA";
            var tiles = ([] : Array<h2d.Tile>);
            for (var55 in (var257 == null ? atlas.currentGroup : atlas.groups.get(var257)).anim) {
                tiles.push(atlas.getTile(var257, var55, rpX, rpY, null));
            }
            var pA: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.45, 0.4);
            pA.hfill(tiles, 0.0, null, null, null, this.rng.random, null);
        }
        var p2: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.05, scrollY);
        p2.blendMode = h2d.BlendMode.Alpha;
        (cast p2.addShader(new LScatContrib(0.25)) : LScatContrib);
        super.applyLayerConf(p2, "BackgroundFar", true);
        var var288: String = "bg/" + "cloudTile";
        var var291: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var55 in (var288 == null ? atlas.currentGroup : atlas.groups.get(var288)).anim) {
            var291.push(atlas.getTile(var288, var55, 0.0, 1.0, null));
        }
        p2.hfill(var291, horizonT3, null, null, null, this.rng.random, null);
        if (this.level.map.infos.group != 1) {
            var p1: ParallaxBatch = super.createParallaxBatch(t, Const.DP_BACKGROUND);
            p1.hasRotationScale = true;
            p1.blendMode = h2d.BlendMode.None;
            super.applyLayerConf(p1, "BackgroundFar");
            var l: ParallaxLayer = p1.createLayer(0, 0.0, scrollY);
            var rpKey110 = "bg/" + "water";
            var e: ParallaxElement = l.alloc(atlas.getTile(rpKey110, 0));
            var lmapBounds5: h2d.col.Bounds = this.lmap.bounds;
            var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
            e.scaleTo(lmapBounds5.xMax - lmapBounds5.xMin, lmapBounds3.yMax - lmapBounds3.yMin);
            e.setPosition(0.0, horizonT3);
            var l = p1.createLayer(2, 0.06, scrollY);
            var var334: String = "bg/" + "horizonB";
            var var337: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
            for (var94 in (var334 == null ? atlas.currentGroup : atlas.groups.get(var334)).anim) {
                var337.push(atlas.getTile(var334, var94, 0.0, 1.0, null));
            }
            l.hfill(var337, horizonT3, null, null, null, this.rng.random, null);
            var l = p1.createLayer(3, 0.065, scrollY);
            var var357: String = "bg/" + "horizonA";
            var var360: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
            for (var94 in (var357 == null ? atlas.currentGroup : atlas.groups.get(var357)).anim) {
                var360.push(atlas.getTile(var357, var94, 0.0, 1.0, null));
            }
            l.hfill(var360, horizonT3, null, null, null, this.rng.random, null);
            var l = p1.createLayer(5, 0.1, scrollY);
        var rpRock = "bg/" + "rock_d";
            var tl: h2d.Tile = atlas.getTile(rpRock, 0, 0.0, 1.0, null);
            tl.dy += 60;
            var tr: h2d.Tile = tl.clone();
            tr.flipX();
            var el: ParallaxElement = l.alloc(tl);
            var er: ParallaxElement = l.alloc(tr);
            el.setPosition(0.0, horizonT3);
            var lmapBounds6: h2d.col.Bounds = this.lmap.bounds;
            er.setPosition(lmapBounds6.xMax - lmapBounds6.xMin, horizonT3);
            var l = p1.createLayer(6, 0.12, scrollY);
            var tl = atlas.getTile("bg/" + "rock_c", 0, 0.0, 1.0, null);
            tl.dy += 60;
            var tr = tl.clone();
            tr.flipX();
            var el = l.alloc(tl);
            var er = l.alloc(tr);
            el.setPosition(0.0, horizonT3);
            var lmapBounds7: h2d.col.Bounds = this.lmap.bounds;
            er.setPosition(lmapBounds7.xMax - lmapBounds7.xMin, horizonT3);
            var l = p1.createLayer(7, 0.14, scrollY);
            var tl = atlas.getTile("bg/" + "rock_b", 0, 0.0, 1.0, null);
            tl.dy += 60;
            var tr = tl.clone();
            tr.flipX();
            var el = l.alloc(tl);
            var er = l.alloc(tr);
            el.setPosition(0.0, horizonT3);
            var lmapBounds8: h2d.col.Bounds = this.lmap.bounds;
            er.setPosition(lmapBounds8.xMax - lmapBounds8.xMin, horizonT3);
            var l = p1.createLayer(8, 0.16, scrollY);
            var tl = atlas.getTile("bg/" + "rock_a", 0, 0.0, 1.0, null);
            tl.dy += 60;
            var tr = tl.clone();
            tr.flipX();
            var el = l.alloc(tl);
            var er = l.alloc(tr);
            el.setPosition(0.0, horizonT3);
            var lmapBounds9: h2d.col.Bounds = this.lmap.bounds;
            er.setPosition(lmapBounds9.xMax - lmapBounds9.xMin, horizonT3);
        }
        var p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.4, 0.4);
        p2.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p2, "BackgroundNear");
        if (this.isCorrupt()) {
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: 1174761, outer: 1546446 }];
            var glowShader = (cast p2.getShader(GlowKey) : GlowKey);
            if (glowShader == null) {
                glowShader = new GlowKey(null);
                (cast p2.addShader(glowShader) : GlowKey);
            }
            glowShader.setGlowDatas(colorsData);
        }
        var rpTop:Array<h2d.Tile>;
        {
        var var436: String = "bg/" + "farTower";
        var var439: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var111 in (var436 == null ? atlas.currentGroup : atlas.groups.get(var436)).anim) {
            var439.push(atlas.getTile(var436, var111, 0.0, 1.0, null));
        }
            rpTop = var439;
        }
        var rpX:Null<Float> = null; var rpY:Null<Float> = null;
        var var455: String = "bg/" + "farTower_tile";
        var var64: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var111 in (var455 == null ? atlas.currentGroup : atlas.groups.get(var455)).anim) {
            var64.push(atlas.getTile(var455, var111, rpX, rpY, null));
        }
        this.addTowers(p2, rpTop, var64, 0.5);
        var rpX:Null<Float> = null; var rpY:Null<Float> = null;
        var var472: String = "bg/" + "fog";
        var tiles = ([] : Array<h2d.Tile>);
        for (var111 in (var472 == null ? atlas.currentGroup : atlas.groups.get(var472)).anim) {
            tiles.push(atlas.getTile(var472, var111, rpX, rpY, null));
        }
        var p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.45, 0.45);
        p2.blendMode = h2d.BlendMode.Add;
        var p2Color: h3d.Vector = p2.color;
        var cloudColor2: h3d.Vector = this.cloudColor;
        p2Color.x = cloudColor2.x;
        p2Color.y = cloudColor2.y;
        p2Color.z = cloudColor2.z;
        p2Color.w = cloudColor2.w;
        this.cloudGroups.push(p2);
        p2.hfill(tiles, horizonT1, null, null, null, this.rng.random, null);
        var p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.5, 0.5);
        p2.blendMode = h2d.BlendMode.Add;
        var p2Color2: h3d.Vector = p2.color;
        var cloudColor3: h3d.Vector = this.cloudColor;
        p2Color2.x = cloudColor3.x;
        p2Color2.y = cloudColor3.y;
        p2Color2.z = cloudColor3.z;
        p2Color2.w = cloudColor3.w;
        this.cloudGroups.push(p2);
        p2.hfill(tiles, horizonT2, null, null, null, this.rng.random, null);
        var p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.5, 0.5);
        p2.blendMode = h2d.BlendMode.Add;
        var p2Color3: h3d.Vector = p2.color;
        var cloudColor4: h3d.Vector = this.cloudColor;
        p2Color3.x = cloudColor4.x;
        p2Color3.y = cloudColor4.y;
        p2Color3.z = cloudColor4.z;
        p2Color3.w = cloudColor4.w;
        this.cloudGroups.push(p2);
        p2.hfill(tiles, horizonT3, null, null, null, this.rng.random, null);
        var e1: h2d.Bitmap;
        var var127: Float;
        if (this.isCorrupt()) {
            var p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
            var rpKey247 = "bg/" + "linearGradientAlpha";
            var e1 = new h2d.Bitmap(atlas.getTile(rpKey247, 0), p);
            e1.posChanged = true;
            e1.y = -1.0;
        {
            var var127 = p.vwid;
            var pBounds3: h2d.col.Bounds = p.bounds;
            e1.posChanged = true;
            e1.scaleX = ((pBounds3.xMax - pBounds3.xMin - var127) * p.scrollX + var127) / e1.tile.width;
        }
        {
            var var127 = p.vhei;
            var pBounds4: h2d.col.Bounds = p.bounds;
            e1.posChanged = true;
            e1.scaleY = ((pBounds4.yMax - pBounds4.yMin - var127) * p.scrollY + var127) / e1.tile.height;
        }
            e1.posChanged = true;
            e1.scaleY *= 0.4;
            var e1Color: h3d.Vector = e1.color;
            e1Color.x = 0.06666666666666667;
            e1Color.y = 0.12549019607843137;
            e1Color.z = 0.23137254901960785;
            e1Color.w = 1.0;
            e1.alpha = 0.65;
        } else {
            var p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
            var rpKey268 = "bg/" + "linearGradientAlpha";
            var e1 = new h2d.Bitmap(atlas.getTile(rpKey268, 0), p);
            e1.posChanged = true;
            e1.y = -1.0;
        {
            var var127 = p.vwid;
            var pBounds5: h2d.col.Bounds = p.bounds;
            e1.posChanged = true;
            e1.scaleX = ((pBounds5.xMax - pBounds5.xMin - var127) * p.scrollX + var127) / e1.tile.width;
        }
        {
            var var127 = p.vhei;
            var pBounds6: h2d.col.Bounds = p.bounds;
            e1.posChanged = true;
            e1.scaleY = ((pBounds6.yMax - pBounds6.yMin - var127) * p.scrollY + var127) / e1.tile.height;
        }
            e1.posChanged = true;
            e1.scaleY *= 0.33;
            var e1Color2: h3d.Vector = e1.color;
            e1Color2.x = 0.7843137254901961;
            e1Color2.y = 0.00784313725490196;
            e1Color2.z = 0.15294117647058825;
            e1Color2.w = 1.0;
            e1.alpha = 0.5;
        }
        var p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.6, 0.6);
        p2.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p2, "BackgroundNear");
        if (this.isCorrupt()) {
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: 1174761, outer: 1546446 }];
            var glowShader = (cast p2.getShader(GlowKey) : GlowKey);
            if (glowShader == null) {
                glowShader = new GlowKey(null);
                (cast p2.addShader(glowShader) : GlowKey);
            }
            glowShader.setGlowDatas(colorsData);
        }
        var rpTop:Array<h2d.Tile>;
        {
        var var588: String = "bg/" + "tower";
        var var591: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var131 in (var588 == null ? atlas.currentGroup : atlas.groups.get(var588)).anim) {
            var591.push(atlas.getTile(var588, var131, 0.0, 1.0, null));
        }
            rpTop = var591;
        }
        var rpX:Null<Float> = null; var rpY:Null<Float> = null;
        var var607: String = "bg/" + "tower_tile";
        var var610: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var131 in (var607 == null ? atlas.currentGroup : atlas.groups.get(var607)).anim) {
            var610.push(atlas.getTile(var607, var131, rpX, rpY, null));
        }
        this.addTowers(p2, rpTop, var610, 0.66);
        var rpX:Null<Float> = null; var rpY:Null<Float> = null;
        var var625: String = "bg/" + "fog";
        var tiles = ([] : Array<h2d.Tile>);
        for (var131 in (var625 == null ? atlas.currentGroup : atlas.groups.get(var625)).anim) {
            tiles.push(atlas.getTile(var625, var131, rpX, rpY, null));
        }
        var p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.65, 0.65);
        p2.blendMode = h2d.BlendMode.Add;
        var p2Color4: h3d.Vector = p2.color;
        var cloudColor5: h3d.Vector = this.cloudColor;
        p2Color4.x = cloudColor5.x;
        p2Color4.y = cloudColor5.y;
        p2Color4.z = cloudColor5.z;
        p2Color4.w = cloudColor5.w;
        this.cloudGroups.push(p2);
        p2.hfill(tiles, horizonT1, null, null, null, this.rng.random, null);
        var p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.7, 0.7);
        p2.blendMode = h2d.BlendMode.Add;
        var p2Color5: h3d.Vector = p2.color;
        var cloudColor6: h3d.Vector = this.cloudColor;
        p2Color5.x = cloudColor6.x;
        p2Color5.y = cloudColor6.y;
        p2Color5.z = cloudColor6.z;
        p2Color5.w = cloudColor6.w;
        this.cloudGroups.push(p2);
        p2.hfill(tiles, horizonT2, null, null, null, this.rng.random, null);
        var p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.75, 0.75);
        p2.blendMode = h2d.BlendMode.Add;
        var p2Color6: h3d.Vector = p2.color;
        var cloudColor7: h3d.Vector = this.cloudColor;
        p2Color6.x = cloudColor7.x;
        p2Color6.y = cloudColor7.y;
        p2Color6.z = cloudColor7.z;
        p2Color6.w = cloudColor7.w;
        this.cloudGroups.push(p2);
        p2.hfill(tiles, horizonT3, null, null, null, this.rng.random, null);
        var p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 1.0, 1.0);
        p2.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p2, "BackgroundNear");
        var rpKey358 = "bg/" + "towerWall4";
        var topTiles: Array<h2d.Tile> = [atlas.getTile(rpKey358, 0, 0.0, 1.0, null)];
        var rpKey359 = "bg/" + "towerWall4_tile";
        var botTiles: Array<h2d.Tile> = [atlas.getTile(rpKey359, 0)];
        var list: Array<DecoPlatform> = this.lmap.listDecoPlatforms(0, 67108864, 0);
        for (plat in list) {
            if (plat.cx == 0 || plat.cx + plat.wid >= this.lmap.wid) { continue; }
                var xmin: Int = plat.cx * 24;
                var xmax: Int = xmin + plat.wid * 24;
                var var727: Int = (plat.cy - (Std.int(cast 8) >> 1)) * 24;
                var var730: h2d.Tile = topTiles[0];
                var y = var727 + var730.height;
                p2.hfill(topTiles, y, (xmin : Float), (xmax : Float), null, this.rng.random, (function(__a0: Float, __a1: Float, __a2: Int): Void {
                    p2.vfill(cast botTiles, __a0, __a1, null, null, this.rng.random, null);
                }));
        }
        var p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var pBounds7: h2d.col.Bounds = p.bounds;
        p.posChanged = true;
        p.x = 0.0;
        p.posChanged = true;
        p.y = pBounds7.yMax - pBounds7.yMin;
        var rpKey384 = "bg/" + "linearGradientAlpha";
        var t = atlas.getTile(rpKey384, 0);
        t.flipY();
        t.dx = -Std.int(0.0 * t.width);
        t.dy = -Std.int(1.0 * t.height);
        var e11: h2d.Bitmap;
        if (this.isCorrupt()) {
            var e11 = new h2d.Bitmap(t, p);
            var pVwid: Float = p.vwid;
            var pBounds8: h2d.col.Bounds = p.bounds;
            e11.posChanged = true;
            e11.scaleX = ((pBounds8.xMax - pBounds8.xMin - pVwid) * p.scrollX + pVwid) / e11.tile.width;
            var pVhei: Float = p.vhei;
            var pBounds9: h2d.col.Bounds = p.bounds;
            e11.posChanged = true;
            e11.scaleY = ((pBounds9.yMax - pBounds9.yMin - pVhei) * p.scrollY + pVhei) / e11.tile.height;
            e11.posChanged = true;
            e11.scaleY *= 0.45;
            var e11Color: h3d.Vector = e11.color;
            e11Color.x = 0.6901960784313725;
            e11Color.y = 0.16862745098039217;
            e11Color.z = 0.8;
            e11Color.w = 1.0;
            e11.alpha = 0.3;
        } else {
            var e11 = new h2d.Bitmap(t, p);
            var pVwid2: Float = p.vwid;
            var pBounds10: h2d.col.Bounds = p.bounds;
            e11.posChanged = true;
            e11.scaleX = ((pBounds10.xMax - pBounds10.xMin - pVwid2) * p.scrollX + pVwid2) / e11.tile.width;
            var pVhei2: Float = p.vhei;
            var pBounds11: h2d.col.Bounds = p.bounds;
            e11.posChanged = true;
            e11.scaleY = ((pBounds11.yMax - pBounds11.yMin - pVhei2) * p.scrollY + pVhei2) / e11.tile.height;
            e11.posChanged = true;
            e11.scaleY *= 0.33;
            var e11Color2: h3d.Vector = e11.color;
            e11Color2.x = 0.0;
            e11Color2.y = 0.011764705882352941;
            e11Color2.z = 0.43137254901960786;
            e11Color2.w = 1.0;
            e11.alpha = 0.66;
        }
    }

    public function addTowers(p: ParallaxGroup, capTiles: Array<h2d.Tile>, botTiles: Array<h2d.Tile>, density: Float): Void {
        var pVwid: Float = p.vwid;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var totalWid: Float = (lmapBounds.xMax - lmapBounds.xMin - pVwid) * p.scrollX + pVwid;
        var totalTiles: Float = 0.0;
        var indices: Array<Int> = ([] : Array<Int>);
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        var pscale: Float = (lmapBounds2.xMax - lmapBounds2.xMin) / totalWid;
        var target: Float = totalWid * density;
        var i: Int = 0;
        while (totalTiles < target) {
            var idx: Int = i % (capTiles.length : Int);
            indices.push(idx);
            totalTiles += capTiles[idx].width;
            i++;
        }
        Lib.shuffleArray((cast indices : Array<Dynamic>), this.rng.random);
        var spaces: Array<Float> = ([] : Array<Float>);
        var totalSpace: Float = totalWid - totalTiles;
        var var73: Int = indices.length + 1;
        var mean: Float = totalSpace / var73;
        var std: Float = mean * 0.25;
        var t: Float = 0.0;
        i = 0;
        while (i < var73) {
            i++;
            var rng2: Rand = this.rng;
            var var34: Null<Bool> = true;
            if (var34 == null) {
                var34 = false;
            }
            var seed2: Float = rng2.seed;
            var var80: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var80;
            var var85: Float = ((Std.int(var80) & 1073741823) : Int) % 10007 / 10007.0;
            var var99: Int;
            if (cast(var34, Bool)) {
                var var91: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var91;
                var99 = ((Std.int(var91) & 1073741823) : Int) % 2 * 2 - 1;
            } else {
                var99 = 1;
            }
            var v1: Float = mean + var85 * std * var99;
            spaces.push(v1);
            t += v1;
        }
        var scale: Float = t / totalSpace;
        for (i in 0...var73) {
            spaces[i] = spaces[i] * scale;
        }
        var px: Float = 0.0;
        var indicesLength: Int = indices.length;
        for (i in 0...indicesLength) {
            var ti: Int;
            ti = indices[i];
            var tc: h2d.Tile;
            tc = capTiles[ti];
            var tb: h2d.Tile;
            tb = botTiles[ti];
            px += spaces[i] * pscale;
            var cxMin: Int;
            cxMin = Math.floor(px / 24.0);
            var cxMax: Int;
            cxMax = Math.floor((px + tc.width) / 24.0);
            if (cxMin < 0) {
                cxMin = 0;
            }
            if (this.lmap.wid < cxMax) {
                cxMax = this.lmap.wid;
            }
            var py: Float;
            py = 0.0;
            var cpt: Int;
            cpt = 0;
            for (cx in cxMin...cxMax) {
                var v: Int;
                v = this.horizonY[cx];
                if (v < 0) {
                    continue;
                }
                py += v;
                cpt++;
            }
            if (cpt == 0) {
                continue;
            }
            var rng3: Rand;
            rng3 = this.rng;
            var seed3: Float;
            seed3 = rng3.seed;
            var var154: Float;
            var154 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var154;
            var var158: Float;
            var158 = py * 24.0 / cpt;
            py = var158 + ((Std.int(var154) & 1073741823) : Int) % 10007 / 10007.0 * (tc.height >> 1) + (tc.height >> 1);
            p.parallaxAdd(px, py, tc);
            p.vfill([tb], px, py, null, null, this.rng.random, null);
            px += tc.width * pscale;
        }
    }

    public function isTransparent(cx: Int, cy: Int, wid: Int, hei: Int, dir: Null<Int> = 1): Bool {
        for (x in 0...wid) {
            for (y in 0...hei) {
                var tx: Int;
                tx = cx + x * cast(dir, Int);
                var ty: Int;
                ty = cy + y;
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var28: Int = (tx >= 0 && tx < lmap2.wid && ty >= 0 && ty < lmap2.hei ? lmap2.decoGrid[tx + ty * lmap2.wid] : 0);
                if (var28 & 16712 != 0) {
                    return false;
                }
            }
        }
        return true;
    }

    public function decorateSides(): Void {
        var walls: Array<{ var cx: Int; var cy: Int; var dir: Int; var h: Int; }> = this.lmap.listWalls(6);
        for (w in walls) {
            if (w.cy == 0 || !this.isTransparent(w.cx + 1, w.cy - 5, 7, 12, w.dir)) {
                continue;
            }
            if (w.dir > 0) {
                super.addTile(this.groupFrontWallProps, "jailAnchorLeft", w.cx + w.dir, w.cy + 1, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
            } else {
                super.addTile(this.groupFrontWallProps, "jailAnchorRight", w.cx + w.dir, w.cy + 1, 1.0, 0.0, 1.0, 0.0, null, null, null, null, null, null);
            }
            (new en.deco.RoofJail(this.level, (w.cx + 4 * w.dir) * 24, (w.cy + 6) * 24 - 42)).init();
        }
    }

    public function decorateInvisibleCollRoofs(): Void {
        var list: Array<DecoPlatform> = this.lmap.listDecoPlatforms(4, 768, 0, 0, 163850);
        for (pf in list) {
            var size: Int;
            var cx: Int;
            if (pf.wid > 10) {
                super.addTile(this.groupFrontWallProps, "collisionLeftBig", pf.cx - 2, pf.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                super.addTile(this.groupFrontWallProps, "collisionRightBig", pf.cx + pf.wid + 1, pf.cy, cast 1, cast 1, cast 1, cast 1, null, null, null, null, null, null);
                size = 5;
            } else {
                super.addTile(this.groupFrontWallProps, "collisionLeftSmall", pf.cx - 2, pf.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                super.addTile(this.groupFrontWallProps, "collisionRightSmall", pf.cx + pf.wid + 1, pf.cy, cast 1, cast 1, cast 1, cast 1, null, null, null, null, null, null);
                size = 2;
            }
            cx = pf.cx + size;
            var xmax: Int;
            xmax = pf.cx + pf.wid - size;
            while (cx < xmax) {
                if (xmax - cx > 2) {
                    super.addTile(this.groupFrontWallProps, "collisionTile3", cx, pf.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                    cx += 3;
                } else {
                    super.addTile(this.groupFrontWallProps, "collisionTile1", cx, pf.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                    cx++;
                }
            }
        }
    }

    public function addCrenels(): Void {
        var list: Array<DecoPlatform> = this.lmap.listDecoPlatforms(4, 512, 0, 0, 147722);
        for (pf in list) {
            var lmap4: LevelMap = this.lmap;
            var pfCx: Int = pf.cx;
            var pfCy: Int = pf.cy;
            if (!((pfCx >= 0 && pfCx < lmap4.wid && pfCy >= 0 && pfCy < lmap4.hei ? lmap4.decoGrid[pfCx + pfCy * lmap4.wid] : 0) & 2048 == 0 && this.isTransparent(pf.cx - 1, pf.cy, 2, 3, -1))) continue;
            var lmap2: LevelMap = this.lmap;
            var var103: Int = pf.cx + pf.wid - 1;
            var pfCy2: Int = pf.cy;
            if (!((var103 >= 0 && var103 < lmap2.wid && pfCy2 >= 0 && pfCy2 < lmap2.hei ? lmap2.decoGrid[var103 + pfCy2 * lmap2.wid] : 0) & 2048 == 0 && this.isTransparent(pf.cx + pf.wid, pf.cy, 2, 3, 1))) continue;
            var valid = true;
            for (cx in pf.cx...pf.cx + pf.wid) {
                var lmap3: LevelMap = this.lmap;
                var var31 = pf.cy + 1;
                var var123: Int = (cx >= 0 && cx < lmap3.wid && var31 >= 0 && var31 < lmap3.hei ? lmap3.decoGrid[cx + var31 * lmap3.wid] : 0);
                if (var123 & 1048576 != 0) {
                    valid = false;
                    break;
                }
            }
            if (!valid) {
                continue;
            }
            var var36: Bool;
            var var139: Bool;
            if (pf.wid > 13 && this.isTransparent(pf.cx, pf.cy - 14, pf.wid, 15, null)) {
                var lmap5: LevelMap = this.lmap;
                var pfCx2: Int = pf.cx;
                var var27 = pf.cy;
                if (pfCx2 >= 0 && pfCx2 < lmap5.wid && var27 >= 0 && var27 < lmap5.hei) {
                    var36 = (lmap5.collisions[pfCx2 + var27 * lmap5.wid] & 1) != 0;
                } else {
                    var36 = true;
                }
                var139 = !var36;
            } else {
                var139 = false;
            }
            if (var139) {
                this.addArch(pf.cx, pf.cy - 14, pf.wid, 15);
            } else {
                super.disableDecoratorAt(pf.cx, pf.cy, pf.wid, 1);
                super.addTile(this.groupBackWalls, "crenelLeft", pf.cx - 1, pf.cy + 2, cast 0, 1.0, cast 0, 1.0, null, null, null, null, null, null);
                var cx = pf.cx + 1;
                while (cx < pf.cx + pf.wid - 1) {
                    super.addTile(this.groupBackWalls, "crenel", cx, pf.cy, cast 0, 1.0, cast 0, 1.0, null, null, null, null, null, null);
                    cx += 2;
                }
                if (pf.flags & 2048 == 0) {
                    var cx = pf.cx;
                    while (cx < pf.cx + pf.wid - 1) {
                        super.addTile(this.groupFrontWalls, "crenelFront", cx, pf.cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                        cx += 3;
                    }
                }
                super.addTile(this.groupBackWalls, "crenelRight", pf.cx + pf.wid, pf.cy + 2, 1.0, 1.0, 1.0, 1.0, null, null, null, null, null, null);
                if (this.isTransparent(pf.cx + pf.wid - 1, pf.cy - 7, 13, 8, null) && !super.hasObjectNear("flag", pf.cx, pf.cy, 17.0)) {
                    super.addObject("flag", pf.cx, pf.cy);
                    var get2: SpriteLib = Assets.lib.get("atlas/flag.atlas");
                    var sbFlags2: HSpriteBatch = this.sbFlags;
                    if (sbFlags2.tile.isDisposed() && get2.pages.length == 1) {
                        sbFlags2.tile.setTexture(get2.pages[0].innerTex);
                    }
                    var be: HSpriteBE = new HSpriteBE(sbFlags2, get2, "flag", 0);
                    var bePivot: SpritePivot = be.pivot;
                    bePivot.centerFactorX = 0.0;
                    bePivot.centerFactorY = 0.0;
                    bePivot.usingFactor = true;
                    bePivot.isUndefined = false;
                    be.updateTile();
                    be.x = (pf.cx + pf.wid - 2) * 24;
                    be.y = (pf.cy + 1) * 24 - be.frameData.realHei;
                    if (be._animManager == null) {
                        be._animManager = new AnimManager(be);
                        if (be.batch != null) {
                            be.batch.hasUpdate = true;
                        }
                        if (be.onAnimManAlloc != null) {
                            be.onAnimManAlloc(be._animManager);
                        }
                    }
                    be._animManager.play("flag", null, null).loop(null);
                    if (be._animManager == null) {
                        be._animManager = new AnimManager(be);
                        if (be.batch != null) {
                            be.batch.hasUpdate = true;
                        }
                        if (be.onAnimManAlloc != null) {
                            be.onAnimManAlloc(be._animManager);
                        }
                    }
                    var var295: AnimManager = be._animManager;
                    var rng3: Rand = this.rng;
                    var var299: Float = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var299;
                    var var309: Float = 0.25 + ((Std.int(var299) & 1073741823) : Int) % 10007 / 10007.0 * 0.15000000000000002;
                    if (!var295.destroyed && var295.stack.length > 0) {
                        var295.stack[var295.stack.length - 1].speed = var309;
                    }
                    if (be._animManager == null) {
                        be._animManager = new AnimManager(be);
                        if (be.batch != null) {
                            be.batch.hasUpdate = true;
                        }
                        if (be.onAnimManAlloc != null) {
                            be.onAnimManAlloc(be._animManager);
                        }
                    }
                    be._animManager.onEachLoop(() -> {
                        if (be._animManager == null) {
                            be._animManager = new AnimManager(be);
                            if (be.batch != null) {
                                be.batch.hasUpdate = true;
                            }
                            if (be.onAnimManAlloc != null) {
                                be.onAnimManAlloc(be._animManager);
                            }
                        }
                        var var33: AnimManager = be._animManager;
                        var rng2: Rand = this.rng;
                        var var36: Float = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var36;
                        var var44: Float = 0.25 + ((Std.int(var36) & 1073741823) : Int) % 10007 / 10007.0 * 0.15000000000000002;
                        if (!var33.destroyed && var33.stack.length > 0) {
                            var33.stack[var33.stack.length - 1].speed = var44;
                        }
                        return;
                    });
                    if (be._animManager == null) {
                        be._animManager = new AnimManager(be);
                        if (be.batch != null) {
                            be.batch.hasUpdate = true;
                        }
                        if (be.onAnimManAlloc != null) {
                            be.onAnimManAlloc(be._animManager);
                        }
                    }
                    be._animManager.unsync();
                    this.level.lAudio.addAmbientPoint((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/flag.wav", hxd.res.Sound); }) : hxd.res.Sound), be.x, be.y, null);
                }
            }
        }
    }

    public function addFences(): Void {
        var list: Array<DecoPlatform> = this.lmap.listDecoPlatforms(4, 512, 182282, 0, 256);
        for (pf in list) {
            var cx: Int;
            cx = pf.cx;
            super.addTile(this.groupBackWallProps, "stoneFenceLeft", cx, pf.cy + 1, cast 0, 1.0, cast 0, 1.0, null, null, null, null, null, null);
            while (cx < pf.cx + pf.wid - 5) {
                cx += 2;
                super.addTile(this.groupBackWallProps, "stoneFence", cx, pf.cy + 1, cast 0, 1.0, cast 0, 1.0, null, null, null, null, null, null);
            }
            cx += 2;
            super.addTile(this.groupBackWallProps, "stoneFenceRight", cx, pf.cy + 1, cast 0, 1.0, cast 0, 1.0, null, null, null, null, null, null);
            cx = pf.cx + 1;
            while (cx < pf.cx + pf.wid - 1) {
                var rng2: Rand;
                rng2 = this.rng;
                var var107: Float;
                var107 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var107;
                if (((Std.int(var107) & 1073741823) : Int) % 10007 / 10007.0 < 0.4) {
                    super.addTile(this.groupFrontWallProps, "stoneFenceFront", cx, pf.cy + 1, cast 0, 1.0, cast 0, 1.0, null, null, null, null, null, null);
                }
                cx += 2;
            }
        }
    }

    public function addArch(cx: Int, cy: Int, w: Int, h: Int): Void {
        var end: Int = cx + w - w % 4;
        var tx: Int = cx;
        var hasNotBroken: Bool = false;
        while (tx < end) {
            var ty: Int;
            ty = cy + (end - tx >> 1) - 2;
            if (cy + h - 3 < ty) {
                tx += 4;
            } else {
                var canBreak: Bool = true;
                var broken: Bool = false;
                var wasBroken: Bool = false;
                if (tx == cx) {
                    super.addTile(this.groupBackWalls, "bridgeTopLeft", tx, ty, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
                } else {
                    if (tx + 4 >= end) {
                        if (!hasNotBroken) {
                            canBreak = false;
                        }
                        super.addTile(this.groupBackWalls, "bridgeTopRight", tx, ty, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
                    } else {
                        super.addTile(this.groupBackWalls, "bridgeTop", tx, ty, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
                    }
                }
                ty += 6;
                while (ty < cy + h - 3) {
                    var var33: Bool;
                    if (!broken && canBreak) {
                        var rng2: Rand;
                        rng2 = this.rng;
                        var var90: Float;
                        var90 = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var90;
                        var33 = ((Std.int(var90) & 1073741823) : Int) % 10007 / 10007.0 < 0.4;
                    } else {
                        var33 = false;
                    }
                    if (var33) {
                        super.addTile(this.groupBackWalls, "bridgeBodyBroken", tx + 1, ty, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
                        wasBroken = true;
                        broken = true;
                    } else {
                        var var35: Bool;
                        if (broken) {
                            var rng3: Rand;
                            rng3 = this.rng;
                            var var124: Float;
                            var124 = (rng3.seed * 16807.0) % 2147483647.0;
                            rng3.seed = var124;
                            var35 = ((Std.int(var124) & 1073741823) : Int) % 10007 / 10007.0 < 0.4;
                        } else {
                            var35 = false;
                        }
                        if (var35) {
                            super.addTile(this.groupBackWalls, "bridgeBodyBot", tx + 1, ty, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
                            broken = false;
                            canBreak = false;
                        } else {
                            if (!broken) {
                                super.addTile(this.groupBackWalls, "bridgeBody", tx + 1, ty, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
                            }
                        }
                    }
                    ty += 2;
                }
                if (broken) {
                    var rng4: Rand;
                    rng4 = this.rng;
                    var var181: Float;
                    var181 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var181;
                    if (((Std.int(var181) & 1073741823) : Int) % 10007 / 10007.0 < 0.6) {
                        super.addTile(this.groupBackWalls, "bridgeBot", tx + 1, cy + h - 3, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
                    }
                } else {
                    super.addTile(this.groupBackWalls, "bridgeEnd", tx + 1, cy + h - 3, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
                }
                if (!wasBroken) {
                    hasNotBroken = true;
                }
                tx += 4;
            }
        }
    }

    public override function renderFloorStamps(): Void {
        super.addFloorStamps("floorStamp", null, null);
        var list: Array<DecoPlatform> = this.lmap.listDecoPlatforms(10, 512, 34816, 0, 264);
        for (pf in list) {
            var valid: Bool;
            valid = true;
            var var43: Int;
            var43 = pf.cx + pf.wid;
            for (cx in pf.cx...var43) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var45: Int;
                var45 = pf.cy + 2;
                var var52: Int = (cx >= 0 && cx < lmap2.wid && var45 >= 0 && var45 < lmap2.hei ? lmap2.decoGrid[cx + var45 * lmap2.wid] : 0);
                if (var52 & 192 != 64) {
                    valid = false;
                    break;
                }
            }
            if (!valid) {
                continue;
            }
            super.addTile(this.groupFrontWallProps, "floorExtStampLeft", pf.cx, pf.cy + 1, null, null, null, null, null, null, null, null, null, null);
            super.addTile(this.groupFrontWallProps, "floorExtStampRight", pf.cx + pf.wid - 2, pf.cy + 1, null, null, null, null, null, null, null, null, null, null);
            var x: Int;
            x = 2;
            while (x < pf.wid - 2) {
                if ((pf.wid : Int) % 2 == 1 && x % 2 == 0 && x >= pf.wid >> 1) {
                    super.addTile(this.groupFrontWallProps, "floorExtStampSmall", pf.cx + x, pf.cy + 1, null, null, null, null, null, null, null, null, null, null);
                    x++;
                } else {
                    super.addTile(this.groupFrontWallProps, "floorExtStamp", pf.cx + x, pf.cy + 1, null, null, null, null, null, null, null, null, null, null);
                    x += 2;
                }
            }
        }
    }

    public override function reloadRenderConf(): Void {
        super.reloadRenderConf();
        if (this.cloudGroups != null) {
            for (cb in this.cloudGroups) {
                var cbColor: h3d.Vector;
                cbColor = cb.color;
                var cloudColor2: h3d.Vector;
                cloudColor2 = this.cloudColor;
                cbColor.x = cloudColor2.x;
                cbColor.y = cloudColor2.y;
                cbColor.z = cloudColor2.z;
                cbColor.w = cloudColor2.w;
            }
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        if (this.isCorrupt()) {
            this.level.fx.biomeClockTower();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var vp: Viewport = this.level.viewport;
        var var4: h2d.SpriteBatch.BatchElement = this.sbFlags.first;
        while (var4 != null) {
            var be: h2d.SpriteBatch.BatchElement = var4;
            var4 = be.next;
            var var18: Float = be.x + be.t.dx;
            var var22: Float = be.y + be.t.dy;
            be.visible = !(vp.x + (vp.wid >> 1) + (cast 100) < var18) && !(var18 + be.t.width < vp.x - (vp.wid >> 1) - (cast 100)) && !(vp.y + (vp.hei >> 1) + (cast 100) < var22) && !(var22 + be.t.height < vp.y - (vp.hei >> 1) - (cast 100));
        }
    }

    public static function __anon_33144(p: ParallaxGroup, __cx1: Array<Dynamic>, __cx2: PrisonRoof, botTiles: Float, this_: Float, x: Int): Void {
        p.vfill(cast __cx1, botTiles, this_, null, null, __cx2.rng.random, null);
    }
}

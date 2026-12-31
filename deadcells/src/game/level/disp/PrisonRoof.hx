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
        var horizonY: Array<Int> = ([] : Array<Int>);
        if (lmapWid > 0) {
            horizonY[lmapWid - 1] = cast(null, Int);
        }
        this.horizonY = horizonY;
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
                    var flag: Bool = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.collisions[cx + cy * lmap3.wid] & 1 != 0 : true);
                    var hasColl: Bool;
                    if (!flag) {
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        hasColl = lmap2.hasColl(cx, cy + 1);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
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
                    var hasColl2: Bool;
                    if (!(lmap4.hasColl(cx, cy))) {
                        var lmap5: LevelMap;
                        lmap5 = this.lmap;
                        hasColl2 = lmap5.hasColl(cx, cy + 1);
                    } else {
                        hasColl2 = false;
                    }
                    if (hasColl2) {
                        var r: Room;
                        r = this.lmap.getRoomAt(cx, cy);
                        if (r != null && r.flags.toInt() & 8 != 0) {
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
        var sbFlags: HSpriteBatch = this.sbFlags;
        if (sbFlags != null && sbFlags.parent != null) {
            sbFlags.parent.removeChild(sbFlags);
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
                    var flag:Null<Bool> = true;
                    if (flag == null) {
                        flag = false;
                    }
                    var seed2: Float = rng3.seed;
                    var seed: Float = (seed2 * 16807.0) % 2147483647.0;
                    rng3.seed = seed;
                    var value: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * (chSpace / 2.0);
                    var n: Int;
                    if (cast(flag, Bool)) {
                        var seed4: Float = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = seed4;
                        n = ((Std.int(seed4) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        n = 1;
                    }
                    var offX: Float = value * n;
                    super.addTile(this.groupFrontWallProps, "stampWindow", Std.int(cx + offX), Std.int(cy), null, null, null, null, null, null, null, null, null, null);
                }
            }
            return;
        }
        var flag2: Bool;
        if (!z.hasGround && z.ymax - z.ymin > z.xmax - z.xmin && z.ymax - z.ymin > 2 && z.xmax - z.xmin >= 2 && z.gFlags & 8 != 0 && z.hasCeiling) {
            if (z.flags & 16 == 0) {
                var rng5: Rand = this.rng;
                var seed5: Float = (rng5.seed * 16807.0) % 2147483647.0;
                rng5.seed = seed5;
                flag2 = ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 < 0.75;
            } else {
                flag2 = true;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            var n2: Int = z.xmax - z.xmin - 1;
            if(n2==0) n2=1;
            var value2: Float = (z.xmax - z.xmin) * 24 / (n2 + 1);
            var value3: Float = (z.ymax - z.ymin) * 24 / (n2 + 1);
            var list: Array<Int> = ([] : Array<Int>);
            for (i1 in 0...n2) {
                var rng6: Rand = this.rng;
                var seed3: Float = rng6.seed;
                var seed6: Float = (seed3 * 16807.0) % 2147483647.0;
                rng6.seed = seed6;
                list.push(Std.int((i1 + 1) * value3 + ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 * 24.0));
            }
            var heights: Array<Int> = list;
            Lib.shuffleArray((cast heights : Array<Dynamic>), this.rng.random);
            for (i1 in 0...n2) {
                var px: Int = Std.int(z.xmin * 24 + value2 * (i1 + 1));
                this.addSuspendedCage(px, z.ymin * 24, cast(heights.pop(), Int));
            }
        }
        if (z.gFlags & 8 == 0 || z.flags & 16 != 0) {
            var flag3: Bool;
            if (z.hasGround && z.xmax - z.xmin > 5 && z.flags & 264 == 0) {
                var rng7: Rand = this.rng;
                var seed7: Float = (rng7.seed * 16807.0) % 2147483647.0;
                rng7.seed = seed7;
                flag3 = ((Std.int(seed7) & 1073741823) : Int) % 10007 / 10007.0 < 1.6;
            } else {
                flag3 = false;
            }
            if (flag3) {
                var rng8: Rand = this.rng;
                var n3: Int = z.xmax - z.xmin;
                var seed8: Float = (rng8.seed * 16807.0) % 2147483647.0;
                rng8.seed = seed8;
                var n4: Int = z.xmin + ((Std.int(seed8) & 1073741823) : Int) % n3;
                if (this.isTransparent(n4, z.ymax - 7, 3, 7, null) && !super.hasObjectNear("flag", n4, z.ymax, 10.0)) {
                    super.addObject("smallFlag", n4, z.ymax);
                    var get2: SpriteLib = Assets.lib.get("atlas/flag.atlas");
                    var sbFlags: HSpriteBatch = this.sbFlags;
                    if (sbFlags.tile.isDisposed() && get2.pages.length == 1) {
                        sbFlags.tile.setTexture(get2.pages[0].innerTex);
                    }
                    var be: HSpriteBE = new HSpriteBE(sbFlags, get2, "flagSmall", 0);
                    var bePivot: SpritePivot = be.pivot;
                    bePivot.centerFactorX = 0.0;
                    bePivot.centerFactorY = 0.0;
                    bePivot.usingFactor = true;
                    bePivot.isUndefined = false;
                    be.updateTile();
                    be.x = n4 * 24;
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
                    var animManager: AnimManager = be._animManager;
                    var rng4: Rand = this.rng;
                    var seed9: Float = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = seed9;
                    var speed: Float = 0.3 + ((Std.int(seed9) & 1073741823) : Int) % 10007 / 10007.0 * 0.15000000000000002;
                    if (!animManager.destroyed && animManager.stack.length > 0) {
                        animManager.stack[animManager.stack.length - 1].speed = speed;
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
                        var flag: AnimManager = be._animManager;
                        var rng2: Rand = this.rng;
                        var seed10: Float = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = seed10;
                        var speed2: Float = 0.3 + ((Std.int(seed10) & 1073741823) : Int) % 10007 / 10007.0 * 0.15000000000000002;
                        if (!flag.destroyed && flag.stack.length > 0) {
                            flag.stack[flag.stack.length - 1].speed = speed2;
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
            var n5: Int = z.ymin - 1;
            var hasCeiling = zXmin>=0 && zXmin<lmap3.wid && n5>=0 && n5<lmap3.hei ? lmap3.collisions[zXmin+n5*lmap3.wid]&225==1:true;
            validForAlcove = true;
            if (z.xmax - z.xmin < 14) {
                for (x in z.xmin + 1...z.xmax) {
                    var lmap2: LevelMap = this.lmap;
                    var n6: Int = z.ymin - 1;
                    if ((x>=0 && x<lmap2.wid && n6>=0 && n6<lmap2.hei ? lmap2.collisions[x+n6*lmap2.wid]&225==1 : true) != hasCeiling) {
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
                var n7: Int = z.xmin + Std.int((z.xmax - z.xmin - nw * 5) * 0.5 + 1.0);
                if (z.ymax - z.ymin >= 7) {
                    var nh = Std.int((z.ymax - z.ymin + 1) / 8.0);
                    var n8: Int = z.ymin + Std.int((z.ymax - z.ymin - 1 - nh * 8) * 0.5 + 1.0);
                    for (x in 0...nw) {
                        for (y in 0...nh) {
                            super.addTile(this.groupBackWallProps, "windowRoof", n7 + x * 5, n8 + y * 8, 0.0, 0.0, 0.0, 0.0, 262160, 262144, null, null, null, null);
                        }
                    }
                } else {
                    var nh = Std.int((z.ymax - z.ymin + 1) / 6.0);
                    var n9: Int = z.ymin + Std.int((z.ymax - z.ymin - 1 - nh * 6) * 0.5 + 1.0);
                    for (x in 0...nw) {
                        for (y in 0...nh) {
                            var t: h2d.Tile = super.addTile(this.groupBackWallProps, "windowRoofSmall", n7 + x * 5, n9 + y * 6, 0.0, 0.0, 0.0, 0.0, 262160, 262144, null, null, null, null);
                            if (t != null && z.hasGround) {
                                var value4: Float = n7 + x * 5 + 3.5;
                                var lightY: Int = n9 + y * 6 + 2;
                                if (z.xmax >= value4) {
                                    super.addTorch(value4 * 24.0, lightY * 24, null);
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
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var level2: pr.Level = this.level;
        var value: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 24.0;
        (new en.deco.SuspendedCage(level2, px + (-12.0 + value), ymax, "chainTile", "chainBot", false, null)).init();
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
            var n: Int;
            n = cx + 5;
            for (x in cx...n) {
                var zYmax: Int;
                zYmax = z.ymax;
                for (y in z.ymax - 5...zYmax) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var wid2: Int;
                    wid2 = lmap2.wid;
                    var n2: Int;
                    n2 = x + y * lmap2.wid;
                    var decoGrid2: Array<Int>;
                    decoGrid2 = lmap2.decoGrid;
                    var varrmw: Int;
                    varrmw = decoGrid2[n2];
                    decoGrid2[n2] = varrmw | 262144;
                }
                var n3: Int;
                n3 = z.ymax - 1;
                for (y in z.ymax - 4...n3) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var wid3: Int;
                    wid3 = lmap3.wid;
                    var n4: Int;
                    n4 = x + y * lmap3.wid;
                    var decoGrid3: Array<Int>;
                    decoGrid3 = lmap3.decoGrid;
                    var varrmw: Int;
                    varrmw = decoGrid3[n4];
                    decoGrid3[n4] = varrmw | 16;
                }
            }
            var lightX: Int;
            if (i < ndoors - 1) {
                lightX = doorX + (Std.int(tile.width + margin) >> 1);
                super.addTorch(lightX, lightY, null);
            }
            if (ndoors == 1 && z.xmax - z.xmin > 7) {
                var n5: Int;
                n5 = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                var rng: Rand;
                rng = this.rng;
                var seed: Float;
                seed = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed;
                lightX = doorX + n5 * (((Std.int(seed) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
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
        var vwid: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        sky.scaleX = ((pBounds.xMax - pBounds.xMin - vwid) * p.scrollX + vwid) / sky.tile.width;
        }
        {
        var vwid = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        sky.scaleY = ((pBounds2.yMax - pBounds2.yMin - vwid) * p.scrollY + vwid) / sky.tile.height;
        }
        sky.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(sky, "BackgroundFar");
        var p = super.createParallax(Const.DP_BACKGROUND, 0.0, scrollY);
        {
        var sunX: Float = (this.level.map.infos.group == 1 ? 0.6 : 0.25);
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        p.x = (lmapBounds4.xMax - lmapBounds4.xMin) * sunX;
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
            var str: String = "bg/" + "cloudTopC";
            var tiles1: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
            for (item in (str == null ? atlas.currentGroup : atlas.groups.get(str)).anim) {
                tiles1.push(atlas.getTile(str, item, rpX, rpY, null));
            }
            var pC: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.25, 0.2);
            pC.hfill(tiles1, 0.0, null, null, null, this.rng.random, null);
            var rpX:Null<Float> = null; var rpY:Null<Float> = null;
            var str2: String = "bg/" + "cloudTopB";
            var tiles = ([] : Array<h2d.Tile>);
            for (item in (str2 == null ? atlas.currentGroup : atlas.groups.get(str2)).anim) {
                tiles.push(atlas.getTile(str2, item, rpX, rpY, null));
            }
            var pB: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.35, 0.3);
            pB.hfill(tiles, 0.0, null, null, null, this.rng.random, null);
            var rpX:Null<Float> = null; var rpY:Null<Float> = null;
            var str3: String = "bg/" + "cloudTopA";
            var tiles = ([] : Array<h2d.Tile>);
            for (item in (str3 == null ? atlas.currentGroup : atlas.groups.get(str3)).anim) {
                tiles.push(atlas.getTile(str3, item, rpX, rpY, null));
            }
            var pA: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.45, 0.4);
            pA.hfill(tiles, 0.0, null, null, null, this.rng.random, null);
        }
        var p2: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.05, scrollY);
        p2.blendMode = h2d.BlendMode.Alpha;
        (cast p2.addShader(new LScatContrib(0.25)) : LScatContrib);
        super.applyLayerConf(p2, "BackgroundFar", true);
        var str4: String = "bg/" + "cloudTile";
        var tiles2: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item in (str4 == null ? atlas.currentGroup : atlas.groups.get(str4)).anim) {
            tiles2.push(atlas.getTile(str4, item, 0.0, 1.0, null));
        }
        p2.hfill(tiles2, horizonT3, null, null, null, this.rng.random, null);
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
            var str5: String = "bg/" + "horizonB";
            var tiles3: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
            for (item2 in (str5 == null ? atlas.currentGroup : atlas.groups.get(str5)).anim) {
                tiles3.push(atlas.getTile(str5, item2, 0.0, 1.0, null));
            }
            l.hfill(tiles3, horizonT3, null, null, null, this.rng.random, null);
            var l = p1.createLayer(3, 0.065, scrollY);
            var str6: String = "bg/" + "horizonA";
            var tiles4: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
            for (item2 in (str6 == null ? atlas.currentGroup : atlas.groups.get(str6)).anim) {
                tiles4.push(atlas.getTile(str6, item2, 0.0, 1.0, null));
            }
            l.hfill(tiles4, horizonT3, null, null, null, this.rng.random, null);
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
        var str7: String = "bg/" + "farTower";
        var tiles5: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item3 in (str7 == null ? atlas.currentGroup : atlas.groups.get(str7)).anim) {
            tiles5.push(atlas.getTile(str7, item3, 0.0, 1.0, null));
        }
            rpTop = tiles5;
        }
        var rpX:Null<Float> = null; var rpY:Null<Float> = null;
        var str8: String = "bg/" + "farTower_tile";
        var tiles6: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item3 in (str8 == null ? atlas.currentGroup : atlas.groups.get(str8)).anim) {
            tiles6.push(atlas.getTile(str8, item3, rpX, rpY, null));
        }
        this.addTowers(p2, rpTop, tiles6, 0.5);
        var rpX:Null<Float> = null; var rpY:Null<Float> = null;
        var str9: String = "bg/" + "fog";
        var tiles = ([] : Array<h2d.Tile>);
        for (item3 in (str9 == null ? atlas.currentGroup : atlas.groups.get(str9)).anim) {
            tiles.push(atlas.getTile(str9, item3, rpX, rpY, null));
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
        var vwid2: Float;
        if (this.isCorrupt()) {
            var p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
            var rpKey247 = "bg/" + "linearGradientAlpha";
            var e1 = new h2d.Bitmap(atlas.getTile(rpKey247, 0), p);
            e1.y = -1.0;
        {
            var vwid2 = p.vwid;
            var pBounds3: h2d.col.Bounds = p.bounds;
            e1.scaleX = ((pBounds3.xMax - pBounds3.xMin - vwid2) * p.scrollX + vwid2) / e1.tile.width;
        }
        {
            var vwid2 = p.vhei;
            var pBounds4: h2d.col.Bounds = p.bounds;
            e1.scaleY = ((pBounds4.yMax - pBounds4.yMin - vwid2) * p.scrollY + vwid2) / e1.tile.height;
        }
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
            e1.y = -1.0;
        {
            var vwid2 = p.vwid;
            var pBounds5: h2d.col.Bounds = p.bounds;
            e1.scaleX = ((pBounds5.xMax - pBounds5.xMin - vwid2) * p.scrollX + vwid2) / e1.tile.width;
        }
        {
            var vwid2 = p.vhei;
            var pBounds6: h2d.col.Bounds = p.bounds;
            e1.scaleY = ((pBounds6.yMax - pBounds6.yMin - vwid2) * p.scrollY + vwid2) / e1.tile.height;
        }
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
        var str10: String = "bg/" + "tower";
        var tiles7: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item4 in (str10 == null ? atlas.currentGroup : atlas.groups.get(str10)).anim) {
            tiles7.push(atlas.getTile(str10, item4, 0.0, 1.0, null));
        }
            rpTop = tiles7;
        }
        var rpX:Null<Float> = null; var rpY:Null<Float> = null;
        var str11: String = "bg/" + "tower_tile";
        var tiles8: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item4 in (str11 == null ? atlas.currentGroup : atlas.groups.get(str11)).anim) {
            tiles8.push(atlas.getTile(str11, item4, rpX, rpY, null));
        }
        this.addTowers(p2, rpTop, tiles8, 0.66);
        var rpX:Null<Float> = null; var rpY:Null<Float> = null;
        var str12: String = "bg/" + "fog";
        var tiles = ([] : Array<h2d.Tile>);
        for (item4 in (str12 == null ? atlas.currentGroup : atlas.groups.get(str12)).anim) {
            tiles.push(atlas.getTile(str12, item4, rpX, rpY, null));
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
                var n: Int = (plat.cy - (Std.int(cast 8) >> 1)) * 24;
                var topTile: h2d.Tile = topTiles[0];
                var y = n + topTile.height;
                p2.hfill(topTiles, y, (xmin : Float), (xmax : Float), null, this.rng.random, (function(value: Float, __a1: Float, __a2: Int): Void {
                    p2.vfill(cast botTiles, value, __a1, null, null, this.rng.random, null);
                }));
        }
        var p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var pBounds7: h2d.col.Bounds = p.bounds;
        p.x = 0.0;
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
            e11.scaleX = ((pBounds8.xMax - pBounds8.xMin - pVwid) * p.scrollX + pVwid) / e11.tile.width;
            var pVhei: Float = p.vhei;
            var pBounds9: h2d.col.Bounds = p.bounds;
            e11.scaleY = ((pBounds9.yMax - pBounds9.yMin - pVhei) * p.scrollY + pVhei) / e11.tile.height;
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
            e11.scaleX = ((pBounds10.xMax - pBounds10.xMin - pVwid2) * p.scrollX + pVwid2) / e11.tile.width;
            var pVhei2: Float = p.vhei;
            var pBounds11: h2d.col.Bounds = p.bounds;
            e11.scaleY = ((pBounds11.yMax - pBounds11.yMin - pVhei2) * p.scrollY + pVhei2) / e11.tile.height;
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
        var n: Int = indices.length + 1;
        var mean: Float = totalSpace / n;
        var std: Float = mean * 0.25;
        var t: Float = 0.0;
        i = 0;
        while (i < n) {
            i++;
            var rng2: Rand = this.rng;
            var flag: Null<Bool> = true;
            if (flag == null) {
                flag = false;
            }
            var seed2: Float = rng2.seed;
            var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed;
            var value: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
            var n2: Int;
            if (cast(flag, Bool)) {
                var seed4: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = seed4;
                n2 = ((Std.int(seed4) & 1073741823) : Int) % 2 * 2 - 1;
            } else {
                n2 = 1;
            }
            var v1: Float = mean + value * std * n2;
            spaces.push(v1);
            t += v1;
        }
        var scale: Float = t / totalSpace;
        for (i in 0...n) {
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
            var seed5: Float;
            seed5 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = seed5;
            var value2: Float;
            value2 = py * 24.0 / cpt;
            py = value2 + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * (tc.height >> 1) + (tc.height >> 1);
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
                var lmap: LevelMap;
                lmap = this.lmap;
                var decoGrid: Int = (tx >= 0 && tx < lmap.wid && ty >= 0 && ty < lmap.hei ? lmap.decoGrid[tx + ty * lmap.wid] : 0);
                if (decoGrid & 16712 != 0) {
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
            var n: Int = pf.cx + pf.wid - 1;
            var pfCy2: Int = pf.cy;
            if (!((n >= 0 && n < lmap2.wid && pfCy2 >= 0 && pfCy2 < lmap2.hei ? lmap2.decoGrid[n + pfCy2 * lmap2.wid] : 0) & 2048 == 0 && this.isTransparent(pf.cx + pf.wid, pf.cy, 2, 3, 1))) continue;
            var valid = true;
            for (cx in pf.cx...pf.cx + pf.wid) {
                var lmap3: LevelMap = this.lmap;
                var value = pf.cy + 1;
                var decoGrid: Int = (cx >= 0 && cx < lmap3.wid && value >= 0 && value < lmap3.hei ? lmap3.decoGrid[cx + value * lmap3.wid] : 0);
                if (decoGrid & 1048576 != 0) {
                    valid = false;
                    break;
                }
            }
            if (!valid) {
                continue;
            }
            var seed: Bool;
            var flag: Bool;
            if (pf.wid > 13 && this.isTransparent(pf.cx, pf.cy - 14, pf.wid, 15, null)) {
                var lmap5: LevelMap = this.lmap;
                var pfCx2: Int = pf.cx;
                var cy = pf.cy;
                if (pfCx2 >= 0 && pfCx2 < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                    seed = (lmap5.collisions[pfCx2 + cy * lmap5.wid] & 1) != 0;
                } else {
                    seed = true;
                }
                flag = !seed;
            } else {
                flag = false;
            }
            if (flag) {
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
                    var sbFlags: HSpriteBatch = this.sbFlags;
                    if (sbFlags.tile.isDisposed() && get2.pages.length == 1) {
                        sbFlags.tile.setTexture(get2.pages[0].innerTex);
                    }
                    var be: HSpriteBE = new HSpriteBE(sbFlags, get2, "flag", 0);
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
                    var animManager: AnimManager = be._animManager;
                    var rng3: Rand = this.rng;
                    var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = seed2;
                    var speed: Float = 0.25 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * 0.15000000000000002;
                    if (!animManager.destroyed && animManager.stack.length > 0) {
                        animManager.stack[animManager.stack.length - 1].speed = speed;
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
                        var animManager2: AnimManager = be._animManager;
                        var rng2: Rand = this.rng;
                        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = seed;
                        var speed2: Float = 0.25 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.15000000000000002;
                        if (!animManager2.destroyed && animManager2.stack.length > 0) {
                            animManager2.stack[animManager2.stack.length - 1].speed = speed2;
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
                var rng: Rand;
                rng = this.rng;
                var seed: Float;
                seed = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed;
                if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.4) {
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
                    var flag: Bool;
                    if (!broken && canBreak) {
                        var rng2: Rand;
                        rng2 = this.rng;
                        var seed: Float;
                        seed = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = seed;
                        flag = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.4;
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        super.addTile(this.groupBackWalls, "bridgeBodyBroken", tx + 1, ty, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
                        wasBroken = true;
                        broken = true;
                    } else {
                        var flag2: Bool;
                        if (broken) {
                            var rng3: Rand;
                            rng3 = this.rng;
                            var seed2: Float;
                            seed2 = (rng3.seed * 16807.0) % 2147483647.0;
                            rng3.seed = seed2;
                            flag2 = ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.4;
                        } else {
                            flag2 = false;
                        }
                        if (flag2) {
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
                    var seed3: Float;
                    seed3 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = seed3;
                    if (((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.6) {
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
            var n: Int;
            n = pf.cx + pf.wid;
            for (cx in pf.cx...n) {
                var lmap: LevelMap;
                lmap = this.lmap;
                var n2: Int;
                n2 = pf.cy + 2;
                var decoGrid: Int = (cx >= 0 && cx < lmap.wid && n2 >= 0 && n2 < lmap.hei ? lmap.decoGrid[cx + n2 * lmap.wid] : 0);
                if (decoGrid & 192 != 64) {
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
                var cloudColor: h3d.Vector;
                cloudColor = this.cloudColor;
                cbColor.x = cloudColor.x;
                cbColor.y = cloudColor.y;
                cbColor.z = cloudColor.z;
                cbColor.w = cloudColor.w;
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
        var batchElement: h2d.SpriteBatch.BatchElement = this.sbFlags.first;
        while (batchElement != null) {
            var be: h2d.SpriteBatch.BatchElement = batchElement;
            batchElement = be.next;
            var value: Float = be.x + be.t.dx;
            var value2: Float = be.y + be.t.dy;
            be.visible = !(vp.x + (vp.wid >> 1) + (cast 100) < value) && !(value + be.t.width < vp.x - (vp.wid >> 1) - (cast 100)) && !(vp.y + (vp.hei >> 1) + (cast 100) < value2) && !(value2 + be.t.height < vp.y - (vp.hei >> 1) - (cast 100));
        }
    }
}

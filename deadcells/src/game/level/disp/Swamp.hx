// This file has been completely decompiled.
package level.disp;

import level.ColType;
import level.DecoTypes.DecoZone;
import level.JunkMode;
import level.LevelMap;
import level.LevelMap.CollisionData;
import level.LevelTypes.Marker;
import level.Room;
import level.disp.InsectType;
import level.disp.Swamp.Zone as Pkg_level_disp_Swamp_Zone;
import libs.Delayer;
import libs.Rand;
import libs.RandMap;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.tilemap.Compare;
import libs.tilemap.Corner;
import libs.tilemap.CornerType;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.Segment;
import libs.tilemap.SplitMode;
import light.LightedLayers;
import light.TopFx;
import light.Water;
import shader.Foggy;
import shader.GlowKey;
import shader.RedirectToDisplace;
import shader.Reflected;
import shader.SSReflection;
import steam.Api;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_18895;
import level.BiomeDisp;
import libs.heaps.Emitter;

class Zone {
    public var left: Int;
    public var right: Int;
    public var waterLevel: Int;
    public var depth: Int;

    public function new(left: Int, right: Int, waterLevel: Int, depth: Int) {
        this.left = left;
        this.right = right;
        this.waterLevel = waterLevel;
        this.depth = depth;
    }
}

class Swamp extends BiomeDisp {
    public var sbWaterFx: HSpriteBatch;
    public var sbPollenFx: HSpriteBatch;
    public var sbDisplaceFx: HSpriteBatch;
    public var waterZones: Array<Pkg_level_disp_Swamp_Zone>;
    public var parallaxVFillName: String;
    public var reflectedShaders: Array<Reflected>;
    public var lowerWaterLevel: Float;
    public var toUpdate: Array<ParallaxGroup>;
    public var insectPoints: Array<tool.FPoint>;
    public var flyingInsects: Array<{ var cd: Float; var dx: Float; var dy: Float; var hbe: HSpriteBE; var type: InsectType; }>;
    public var meatFlies: Array<en.deco.SuspendedCage>;
    public var glowShader: GlowKey;
    public var waters: Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }>;
    public var waterX: Float;
    public var waterY: Float;
    public var waterSurfaceY: Float;
    public var waterHeight: Float;
    public var swampSeq: Int;

    public function new(p: pr.Level, map: LevelMap) {
        this.swampSeq = 0;
        super(p, map, (cast Data.level.byId.get("Swamp") : Rows.LevelRow2).parallax);
        Assets.loadAtlas(DynamicLoadAtlas.FxTick);
        var s: TopFx = new TopFx(null);
        this.level.scroller.addChildAt(s, Const.DP_ROOM_MAIN_FX);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbWaterFx = new HSpriteBatch(assetsFx.pages[0], s);
        this.sbWaterFx.hasRotationScale = true;
        this.sbPollenFx = this.level.fx.createExternalBatch();
        this.level.scroller.addChildAt(this.sbPollenFx, Const.DP_ROOM_WALLS_BG);
        var ctx: h2d.Object = new h2d.Object(null);
        this.level.scroller.addChildAt(ctx, Const.DP_ROOM_WALLS_FX);
        var assetsFxDisplace: SpriteLib = Assets.fxDisplace;
        if (assetsFxDisplace.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbDisplaceFx = new HSpriteBatch(assetsFxDisplace.pages[0], ctx);
        this.sbDisplaceFx.hasRotationScale = true;
        this.sbDisplaceFx.smooth = true;
        (cast this.sbDisplaceFx.addShader(new RedirectToDisplace()) : RedirectToDisplace);
        this.fxTorch = "fxTorchTurquoise";
        this.fxCauldron = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
        this.initZones();
        this.reflectedShaders = new Array();
        this.toUpdate = new Array();
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        nativeArray[0] = cast { inner: cast(this.lmap.infos.props.propsInnerGlow, Int), outer: this.lmap.infos.props.propsOuterGlow };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        this.glowShader = new GlowKey(colorsData);
        this.groupBackWallProps.addShader(this.glowShader);
        this.junkMode = JunkMode.InsideOutside;
        this.oneWayLightWallOffset = 0.1;
        this.insectPoints = new Array();
        this.flyingInsects = new Array();
        this.meatFlies = new Array();
        this.flipPlantsVertically = false;
    }

    public function getTreeBase(r: Room): Room {
        for (c in r.children) {
            if (c.rGroup == 72) {
                return c;
            }
            if (c.rType != "Teleport") {
                var base: Room;
                base = this.getTreeBase(c);
                if (base != null) {
                    return base;
                }
            }
        }
        return null;
    }

    public override function render(): Void {
        var cx: Int;
        for (r in this.lmap.rooms) {
            if (r.rGroup != 73 && r.rGroup != 53) {
                continue;
            }
            var parent: Room;
            parent = r.parent;
            while (true) {
                if (parent.rGroup != 73 && parent.rGroup != 53 || parent.rType == "Teleport") {
                    break;
                }
                parent = parent.parent;
            }
            var child: Room;
            child = this.getTreeBase(r);
            for (dx in 0...16) {
                var n: Int;
                n = r.y + r.hei;
                for (cy in r.y...n) {
                    cx = (r.x : Int) - dx;
                    if (parent.rGroup == 72 && parent.children.length == 1 && this.lmap.getRoomAt(cx, cy) == null) {
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        var fromColType2: Int;
                        fromColType2 = CollisionData.fromColType(ColType.Plain);
                        lmap2.collisions[cx + cy * lmap2.wid] = fromColType2;
                    }
                    cx = r.x + r.wid + dx;
                    if (child != null && (child.rType != "Combat" || child.rType != "Lore") && this.lmap.getRoomAt(cx, cy) == null) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var fromColType3: Int;
                        fromColType3 = CollisionData.fromColType(ColType.Plain);
                        lmap3.collisions[cx + cy * lmap3.wid] = fromColType3;
                    }
                }
            }
        }
        var leftmostTree: Room = null;
        var maxDist: Int = -1;
        for (room in this.lmap.rooms) {
            if (room.rGroup == 72 && maxDist < room.spawnDistance) {
                maxDist = room.spawnDistance;
                leftmostTree = room;
            }
        }
        if (leftmostTree != null) {
            var n2: Int = leftmostTree.x + leftmostTree.wid - 10;
            for (cx in 0...n2) {
                var lmapHei: Int;
                lmapHei = this.lmap.hei;
                for (cy in 0...lmapHei) {
                    if (this.lmap.getRoomAt(cx, cy) == null) {
                        if (cx >= this.waterZones[0].left) {
                            if (cy >= this.waterZones[0].waterLevel) {
                                continue;
                            }
                        }
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        var fromColType4: Int;
                        fromColType4 = CollisionData.fromColType(ColType.Plain);
                        lmap4.collisions[cx + cy * lmap4.wid] = fromColType4;
                    }
                }
            }
        }
        super.render();
        if (this.waterZones.length > 0) {
            this.renderBackground();
            this.renderForeground();
        }
    }

    public function addFountain(cx: Int, cy: Int): Void {
        this.waterX = (cx + 0.15) * 24.0;
        this.waterY = (cy + 0.2) * 24.0;
        for (zone in this.waterZones) {
            if (cx >= zone.left && zone.right >= cx) {
                this.waterSurfaceY = (zone.waterLevel : Int) * 24;
            }
        }
        var bmp: h2d.Bitmap;
        var waters: Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }> = ([] : Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }>);
        waters[0] = cast null;
        this.waters = waters;
        this.waterHeight = this.waterSurfaceY - this.waterY;
        for (i in 0...this.waters.length) {
            var t: h2d.Tile = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
            t.dx = -Std.int(0.5 * t.width);
            t.dy = -Std.int(0.0 * t.height);
            t.setSize(t.width, Std.int(this.waterHeight));
            bmp = new h2d.Bitmap(t, null);
            bmp.set_tileWrap(true);
            bmp.alpha = 0.8;
            var bmpColor: h3d.Vector = bmp.color;
            var level2: pr.Level = this.level;
            var lmapBiome = this.lmap.biome;
            var water: Int = lmapBiome.water;
            var n: Int = Std.int(255.0);
            var n2: Int = n << 24 | water;
            bmpColor.x = (n2 >> 16 & 255) / 255.0;
            bmpColor.y = (n2 >> 8 & 255) / 255.0;
            bmpColor.z = (n2 & 255) / 255.0;
            bmpColor.w = (n2 >>> 24) / 255.0;
            this.level.scroller.addChildAt(bmp, Const.DP_ROOM_WALLS_BG);
            this.waters[i] = { bmp: bmp, spd: (this.waterHeight >= 144.0 ? 1.5 : 1.0) * (i == 0 ? 1.5 + Math.random() : 1.5 + Math.random() * 0.5), off: i * 20 + Math.random() * 5.0 * (Std.random(2) * 2 - 1) };
        }
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        for (cx in r.x...r.x + r.wid) {
            for (cy in r.y...r.y + r.hei) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var df: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
                if (df & 512 == 0 || df & 49152 == 0 || df & 2097152 != 0) {
                    continue;
                }
                {
                    var checkSpace: ((Int, Int) -> Bool);
                    checkSpace = function(x: Int, y: Int): Bool {
        var decoGrid: Int;
        var flag: Bool;
        var decoGrid2: Int;
        var lmap2: Bool;
        var decoGrid3: Int;
        var arg0Lmap: LevelMap = this.lmap;
        var decoGrid4: Int = (x >= 0 && x < arg0Lmap.wid && y >= 0 && y < arg0Lmap.hei ? arg0Lmap.decoGrid[x + y * arg0Lmap.wid] : 0);
        if (decoGrid4 & 512 != 0) {
            var arg0Lmap2: LevelMap = this.lmap;
            if (x >= 0 && x < arg0Lmap2.wid && y >= 0 && y < arg0Lmap2.hei) {
                decoGrid = arg0Lmap2.decoGrid[x + y * arg0Lmap2.wid];
            } else {
                decoGrid = 0;
            }
            flag = decoGrid & 131072 == 0;
        } else {
            flag = false;
        }
        if (flag) {
            var arg0Lmap3: LevelMap = this.lmap;
            if (x >= 0 && x < arg0Lmap3.wid && y >= 0 && y < arg0Lmap3.hei) {
                decoGrid2 = arg0Lmap3.decoGrid[x + y * arg0Lmap3.wid];
            } else {
                decoGrid2 = 0;
            }
            lmap2 = decoGrid2 & 16384 == 0;
        } else {
            lmap2 = false;
        }
        if (lmap2) {
            var arg0Lmap4: LevelMap = this.lmap;
            if (x >= 0 && x < arg0Lmap4.wid && y >= 0 && y < arg0Lmap4.hei) {
                decoGrid3 = arg0Lmap4.decoGrid[x + y * arg0Lmap4.wid];
            } else {
                decoGrid3 = 0;
            }
        } else {
            return false;
        }
        return decoGrid3 & 32768 == 0;
    };
                    var hasLeftSpace: Bool;
                    hasLeftSpace = checkSpace(cx - 1, cy);
                    var hasRightSpace: Bool;
                    hasRightSpace = checkSpace(cx + 1, cy);
                    if (!hasLeftSpace && !hasRightSpace) {
                        continue;
                    }
                    var n: Int;
                    if (hasLeftSpace && hasRightSpace) {
                        var rng: Rand;
                        rng = this.rng;
                        n = rng.random(2) * 2 - 1;
                    } else {
                        n = (hasLeftSpace ? -1 : 1);
                    }
                    var px: Float = cx + n + 0.5;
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
                    super.addCandle(lp.cx, lp.cy);
                    this.lightPoints.push(lp);
                }
            }
        }
        if (r.rGroup == 53) {
            for (m in r.getMarkersOfType("CustomDeco")) {
                var mcx: Int;
                mcx = r.x + m.cx;
                var n2: Int;
                n2 = r.y + m.cy;
                if (m.customId == "sludge") {
                    this.addFountain(mcx, n2 - 1);
                }
            }
        }
        if (r.rGroup != 72 && r.rTemplate != "SwEntranceTransition") {
            return;
        }
        for (cx in r.x...r.x + r.wid) {
            for (cy in r.y...r.y + r.hei) {
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var decoGrid5: Int = (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei ? lmap5.decoGrid[cx + cy * lmap5.wid] : 0);
                var flag2: Bool;
                if (decoGrid5 & 8192 != 0) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var x_var162: Int = cx - 1;
                    var decoGrid6: Int = (x_var162 >= 0 && x_var162 < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[x_var162 + cy * lmap3.wid] : 0);
                    flag2 = decoGrid6 & 256 != 0;
                } else {
                    flag2 = false;
                }
                var flag3: Bool;
                if (flag2) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var gy1: Int = cy + 1;
                    var decoGrid7: Int = (cx >= 0 && cx < lmap6.wid && gy1 >= 0 && gy1 < lmap6.hei ? lmap6.decoGrid[cx + gy1 * lmap6.wid] : 0);
                    flag3 = decoGrid7 & 256 != 0;
                } else {
                    flag3 = false;
                }
                var t: h2d.Tile;
                if (flag3) {
                    t = this.level.slib.getTileRandom("Swamp_treebase", cast 0, cast 1, this.rng.random, null);
                    super.addPixelTile(this.groupBackProps, t, cx * 24, (cy + 2) * 24, null, null, null, null, null, null);
                }
                var lmap7: LevelMap;
                lmap7 = this.lmap;
                var decoGrid8: Int = (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei ? lmap7.decoGrid[cx + cy * lmap7.wid] : 0);
                var flag4: Bool;
                if (decoGrid8 & 8192 != 0) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var x_var227: Int = cx + 1;
                    var decoGrid9: Int = (x_var227 >= 0 && x_var227 < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.decoGrid[x_var227 + cy * lmap4.wid] : 0);
                    flag4 = decoGrid9 & 256 != 0;
                } else {
                    flag4 = false;
                }
                var flag5: Bool;
                if (flag4) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var gy2: Int = cy + 1;
                    var decoGrid10: Int = (cx >= 0 && cx < lmap8.wid && gy2 >= 0 && gy2 < lmap8.hei ? lmap8.decoGrid[cx + gy2 * lmap8.wid] : 0);
                    flag5 = decoGrid10 & 256 != 0;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    t = this.level.slib.getTileRandom("Swamp_treebase", cast 0, cast 1, this.rng.random, null);
                    t.flipX();
                    super.addPixelTile(this.groupBackProps, t, (cx + 1) * 24, (cy + 2) * 24, null, null, null, null, null, null);
                }
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        var flag: Bool;
        if (z.gFlags & 64 == 0) {
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            flag = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 > 0.4;
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        var levelViewport: Viewport = this.level.viewport;
        var flag2: Bool;
        if (z.xmax * 24 >= levelViewport.realX - levelViewport.wid * 0.5) {
            var levelViewport2: Viewport = this.level.viewport;
            flag2 = z.xmin * 24 <= levelViewport2.realX + levelViewport2.wid * 0.5;
        } else {
            flag2 = false;
        }
        if (flag2) {
            return;
        }
        if (this.lmap.infos.group != 1 && z.ymax - z.ymin >= 4 && z.xmax - z.xmin >= 5 && z.flags & 8 != 0 && z.flags & 16 == 0 && z.flags & 262144 == 0 && z.flags & 2048 == 0) {
            this.addTreeHole(z);
        }
    }

    public override function decorateLevel(): Void {
        var cy: Int;
        var n2: Int;
        var cx: Int;
        var t: h2d.Tile;
        var levelFx: Fx;
        var e: Emitter;
        var emitters: Array<Emitter>;
        var fn: (Void -> Bool);
        var cx2: Float;
        var tWidth: Int;
        var hasRoof: Bool;
        var rectWid: Int;
        var lmap2: LevelMap;
        var n3: Int;
        var n4: Int;
        var hasColl: Bool;
        var lmap3: LevelMap;
        var n5: Int;
        var n6: Int;
        var flag: Bool;
        var rng2: Rand;
        var value: Int;
        var seed: Float;
        var n: Int;
        var value2: Float;
        var dx: Float;
        var seed2: Float;
        var dy: Float;
        var value3: Array<Int>;
        var rng3: Rand;
        var value4: Float;
        var heights: Array<Int>;
        var px: Int;
        var rectX: Float;
        var px1: Float;
        var value5: Int;
        var i1: Int;
        var rectHei: Int;
        var py: Int;
        super.decorateLevel();
        for (zone in this.waterZones) {
            cy = (zone.waterLevel : Int) - 2;
            n2 = Math.ceil(((zone.right : Int) - (zone.left : Int)) / 6.0);
            for (x in 0...n2) {
                cx = Std.int(zone.left + x * 6);
                t = super.addTile(this.groupGameplayProps, "floorTile", cx, cy, cast 0, 0.5, cast 0, 0.5, null, null, null, null, null, null);
                levelFx = this.level.fx;
                var rtxe: Null<Float> = null;
                var rtye: Null<Float> = null;
                var rttickSe: Null<Float> = null;
                e = new Emitter("waterPool", 60);
                if (rtxe != null) e.x = rtxe;
                if (rtye != null) e.y = rtye;
                if (rttickSe != null) e.tickS = rttickSe;
                e.padding = 100;
                emitters = cast levelFx.emitters;
                levelFx.emitters.push(e);
                e.activeCond = () -> {
                    var viewport = levelFx.viewport;
                    var x2 = e.x;
                    var y2 = e.y;
                    var padding = e.padding;
                    if (viewport.x + (viewport.wid >> 1) + padding < x2) return false;
                    if (viewport.x - (viewport.wid >> 1) - padding > x2 + e.wid) return false;
                    if (viewport.y + (viewport.hei >> 1) + padding < y2) return false;
                    if (viewport.y - (viewport.hei >> 1) - padding > y2 + e.hei) return false;
                    return true;
                };
                cx2 = cx;
                cx2 -= 1.5;
                cx2 *= 24.0;
                e.x = cx2;
                e.y = (cy + 2) * 24 + 2;
                e.setSize(72.0, 5.0);
                e.tickS = 0.25;
                tWidth = t.width;
                cx2 = t.width;
                e.wid = cx2;
                e.onUpdate = () -> this.level.fx.waterShore(this.sbWaterFx, e);
            }
        }
        var selector: Selector = new Selector(8, 262280, Compare.Equal, null, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(selector, SplitMode.Vertical);
        var rect: Rectangle = null;
        for (rect_it in rects) {
            rect = rect_it;
            if (rect.hei > 8 && rect.wid >= 4 && this.lmap.getRoomAt(rect.x, rect.y).rType != "Shop") {
                hasRoof = true;
                rectWid = rect.wid;
                for (i in 0...rectWid) {
                    if (hasRoof) {
                        lmap2 = this.lmap;
                        n3 = rect.x + i;
                        n4 = rect.y - 1;
                        hasColl = lmap2.hasColl(n3, n4);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        lmap3 = this.lmap;
                        n5 = rect.x + i;
                        n6 = rect.y - 1;
                        if (n5 >= 0 && n5 < lmap3.wid && n6 >= 0 && n6 < lmap3.hei) {
                            if (n5 >= 0 && n5 < lmap3.wid && n6 >= 0 && n6 < lmap3.hei) {
                                if (lmap3.collisions[n5 + n6 * lmap3.wid] & 8 != 0) {
                                    if (lmap3.hasColl(n5, n6 + 1)) {
                                        flag = n5 >= 0 && n5 < lmap3.wid && n6 - 1 >= 0 && n6 - 1 < lmap3.hei && lmap3.collisions[n5 + (n6 - 1) * lmap3.wid] & 512 != 0;
                                    } else {
                                        flag = true;
                                    }
                                } else {
                                    flag = false;
                                }
                            } else {
                                flag = false;
                            }
                        } else {
                            flag = false;
                        }
                        hasRoof = !flag;
                    } else {
                        hasRoof = false;
                    }
                    if (!hasRoof) {
                        break;
                    }
                }
                if (!hasRoof) {
                    continue;
                }
                var rng2 = this.rng;
                var value = rect.wid - 1;
                var seed = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = seed;
                var n = 2 + ((Std.int(seed) & 1073741823) : Int) % ((value - 2 + 1) : Int);
                var dx = (rect.wid * 24 : Float) / (n + 1);
                var dy = rect.hei * 0.5 * 24.0 / (n + 1);
                var value3 = ([] : Array<Int>);
                for (i in 0...n) {
                    var rng3 = this.rng;
                    var seed2 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = seed2;
                    value4 = i + 1;
                    value4 *= dy;
                    value4 += ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * 24.0;
                    value3.push(Std.int(value4) + 2);
                }
                heights = value3;
                Lib.shuffleArray((cast heights : Array<Dynamic>), this.rng.random);
                for (i in 0...n) {
                    seed2 = rect.x * 24;
                    seed2 += dx * (i + 1);
                    var px = Std.int(seed2);
                    this.addSuspendedCage(px, rect.y * 24, cast(heights.pop(), Int));
                }
            }
        }
        selector = new Selector(8, 262168, Compare.Equal, null, null);
        rects = this.lmap.parser.getCoveringRectangles(selector, SplitMode.Vertical);
        var rectangles: Array<Rectangle> = ([] : Array<Rectangle>);
        for (rect2 in rects) {
            if (rect2.hei >= 4 && rect2.hei <= 15 && rect2.wid >= 3) {
                rectangles.push(rect2);
            }
        }
        for (rect in rectangles) {
            var px1 = (rect.x + rect.wid * 0.5) * 24.0;
            var value5 = rect.y * 24;
            t = this.level.slib.getTileRandom("topPillarSwamp", 0.5, cast 0, this.rng.random, null);
            super.addPixelTile(this.groupBackWallProps, t, px1, value5, 262144, null, null, null, null, null);
            var i1 = 1;
            var rectHei = rect.hei;
            while (i1 < rectHei) {
                i1++;
                value5 += 24;
                t = this.level.slib.getTileRandom("pillarSwamp", 0.5, cast 0, this.rng.random, null);
                super.addPixelTile(this.groupBackWallProps, t, px1, value5, 262144, null, null, null, null, null);
            }
        }
    }

    public override function renderFloorStamps(): Void {
        super.addCeilingStamps("stampCeiling", null, null);
        super.addFloorStamps("floorStamp", null, null);
    }

    public override function update(): Void {
        if (!this.cd.fastCheck.exists(675282944)) {
            var cd2: Cooldown = this.cd;
            cd2._setCd(675282944, Math.POSITIVE_INFINITY * this.cd.baseFps, false, null);
            var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
            if (installMaskCacheDirty) {
                var installMask: Int;
                installMask = 0;
                var n: Int;
                n = 1;
                for (allEnum in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                        installMask = installMask | n;
                    }
                    n = n << 1;
                }
                tool.DLC.installMask = installMask;
                tool.DLC.installMaskCacheDirty = installMaskCacheDirty = false;
            }
            var badSeed: tool.DLCId = tool.DLCId.BadSeed;
            switch (badSeed) {
                case RiseOfTheGiant:
                    installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                case Purple:
                    installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
            }
            if (!installMaskCacheDirty) {
                var delayer: Delayer;
                delayer = this.delayer;
                var fn: (Void -> Void);
                fn = function() {
        var installMaskCacheDirty2: Bool = tool.DLC.installMaskCacheDirty;
        if (installMaskCacheDirty2) {
            var installMask2: Int = 0;
            var n2: Int = 1;
            for (allEnum2 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum2))) {
                    installMask2 = installMask2 | n2;
                }
                n2 = n2 << 1;
            }
            tool.DLC.installMask = installMask2;
            installMaskCacheDirty2 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var badSeed2: tool.DLCId = tool.DLCId.BadSeed;
        switch (badSeed2) {
            case RiseOfTheGiant:
                installMaskCacheDirty2 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                installMaskCacheDirty2 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                installMaskCacheDirty2 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                installMaskCacheDirty2 = tool.DLC.installMask & 8 != 0;
            case Purple:
                installMaskCacheDirty2 = tool.DLC.installMask & 16 != 0;
        }
        if (!installMaskCacheDirty2) {
            this.spawnPirates();
        }
    };
                var fn2:(Void -> Float) = null;
                delayer.addS(null, fn, 10.0 + 10.0 * (fn2 == null ? Math.random() : fn2()));
            }
        }
        super.update();
    }

    public override function postUpdate(): Void {
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        var flag4: Bool;
        var lmapInfos: Rows.LevelRow2;
        var props: Rows.LevelRowProps;
        super.postUpdate();
        for (insect in this.flyingInsects) {
            insect.hbe.visible = false;
            var cd: Float = insect.cd - 1.0;
            insect.cd = cd;
            if (cd > 0.0) {
                continue;
            }
            if (insect.cd == 0.0) {
                this.resetInsect(insect);
            }
            insect.hbe.visible = true;
            insect.dy = Math.sin(Math.PI * insect.cd / 100.0) * 0.5;
            var x: Float = insect.hbe.x + insect.dx * this.tmod;
            var y: Float = insect.hbe.y + insect.dy * this.tmod;
            var insectHbe: HSpriteBE = insect.hbe;
            insectHbe.x = x;
            insectHbe.y = y;
            if (insect.dx > 0.0) {
                var levelViewport: Viewport = this.level.viewport;
                flag = x > levelViewport.realX + levelViewport.wid * 0.5 + 50.0;
            } else {
                flag = false;
            }
            if (!flag) {
                if (insect.dx < 0.0) {
                    var levelViewport3: Viewport = this.level.viewport;
                    flag2 = x < levelViewport3.realX - levelViewport3.wid * 0.5 - 50.0;
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = true;
            }
            if (flag2) {
                insect.cd = 50 + Std.random(351);
            }
        }
        if (this.waterZones.length <= 0) {
            return;
        }
        var i: Int = 0;
        var oldReflect: Float = this.level.scroller.reflectFarY;
        while (i < this.waterZones.length) {
            var prev: Pkg_level_disp_Swamp_Zone = (i > 0 ? this.waterZones[i - 1] : null);
            var zone: Pkg_level_disp_Swamp_Zone = this.waterZones[i];
            var next: Pkg_level_disp_Swamp_Zone = (i < this.waterZones.length - 1 ? this.waterZones[i + 1] : null);
            var vx: Float = this.level.viewport.x;
            var vy: Float = this.level.viewport.y;
            i++;
            if ((prev == null || vx >= zone.left * 24 - ((zone.left * 24 : Float) - prev.right * 24) / 2.0) && (next == null || vx < next.left * 24 - ((next.left * 24 : Float) - zone.right * 24) / 2.0)) {
            this.level.scroller.reflectFarY = zone.waterLevel * 24;
            this.level.scroller.reflectedDefaultY = zone.waterLevel * 24;
            this.level.scroller.reflectNearY = (zone.waterLevel * 24 : Float) + zone.depth * 24;
            for (p in this.toUpdate) {
                p.x = 0.0;
                p.y = zone.waterLevel * 24 - this.lowerWaterLevel;
            }
            break;
            }
        }
        for (shader_ in this.reflectedShaders) {
            var shader_ReflectY__: Float = shader_.reflectY;
            var levelScroller: LightedLayers = this.level.scroller;
            shader_.reflectY = shader_ReflectY__ + (levelScroller.reflectFarY - oldReflect);
        }
        this.lmap.viewportRect.yMax = 99999;
        for (i in 0...this.waterZones.length) {
            var levelViewport4: Viewport = this.level.viewport;
            if (levelViewport4.realX - levelViewport4.wid * 0.5 >= this.waterZones[i].left * 24) {
                var levelViewport2: Viewport = this.level.viewport;
                flag3 = levelViewport2.realX + levelViewport2.wid * 0.5 <= this.waterZones[i].right * 24;
            } else {
                flag3 = false;
            }
            if (flag3) {
                this.lmap.viewportRect.yMax = Math.floor(this.level.scroller.reflectNearY / 24.0);
            }
        }
        var i2: Int = 0;
        var cd2: Cooldown = this.cd;
        var cdf: Cooldown = this.cd;
        var frames: Float = (0.6 + Math.random() * 0.30000000000000004) * cdf.baseFps;
        if (cd2.fastCheck.exists(679477248)) {
            flag4 = true;
        } else {
            cd2._setCd(679477248, frames, false, null);
            flag4 = false;
        }
        if (!flag4) {
            for (p1 in this.insectPoints) {
                var levelFx: Fx = this.level.fx;
                levelFx.swampInsects(p1.x, p1.y, cast(this.lmap.infos.props.propsInnerGlow, Int));
            }
        }
        var i1: Int = 0;
        if (this.waters != null) {
            for (e in this.waters) {
                var eBmp: h2d.Bitmap = e.bmp;
                eBmp.x = this.waterX + 1.0;
                eBmp.y = this.waterY + 24.0;
                e.bmp.tile.setPosition(0, Std.int(e.off + this.ftime * -e.spd));
                var eBmp2: h2d.Bitmap = e.bmp;
                var scaleX: Float = 1.0 + 0.18 * Math.cos(e.off + this.ftime * 0.1);
                eBmp2.scaleX = scaleX;
                var eBmp3: h2d.Bitmap = e.bmp;
                var rotation: Float = -1.57 + Math.atan2(this.waterSurfaceY - this.waterY, 2.0);
                eBmp3.rotation = rotation;
                i1++;
            }
        }
    }

    public override function parallaxHFill(p: ParallaxGroup, tiles: Array<h2d.Tile>, inf: Rows.LevelParallaxRow, rng: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void), y: Float = 0.0, randomAdditionalTile: h2d.Tile): Void {
        this.parallaxVFillName = inf.name == "TreeE" ? null : inf.tileName;
        super.parallaxHFill(p, cast tiles, inf, rng, onAdd, this.lowerWaterLevel, null);
    }

    public override function getParallaxOnAddCallback(p: ParallaxGroup, tiles: Array<h2d.Tile>, inf: Rows.LevelParallaxRow): ((Float, Null<Float>, Int) -> Void) {
        var fn: ((Float, Float, Int) -> Void) = (function(value: Float, __a1: Float, __a2: Int): Void {
            var vTiles: Array<h2d.Tile> = cast tiles;
            var props2: Rows.LevelParallaxRowProps = inf.props;
            if (props2.vFillAngle != null) {
                vTiles = [this.level.slib.getTile(this.parallaxVFillName, __a2, 0.0, 1.0, null)];
            } else {
                if (this.parallaxVFillName != null) {
                    var str: String;
                    str = '${this.parallaxVFillName}_${__a2}_Top';
                    var this2: Swamp;
                    this2 = this;
                    var levelSlib: SpriteLib;
                    levelSlib = this.level.slib;
                    var tiles2: Array<h2d.Tile>;
                    tiles2 = ([] : Array<h2d.Tile>);
                    for (item in (str == null ? levelSlib.currentGroup : levelSlib.groups.get(str)).anim) {
                        tiles2.push(this2.level.slib.getTile(str, item, 0.0, 1.0, null));
                    }
                    vTiles = cast tiles2;
                }
            }
            var props3: Rows.LevelParallaxRowProps = inf.props;
            var xOffset: Float = (props3.vFillAngle != null ? -tiles[__a2].height * Math.tan(cast(inf.props.vFillAngle, Float) * 0.01745329238) : 0.0);
            p.vfill(vTiles, value, __a1 - tiles[__a2].height, p.bounds.yMin, null, this.rng.random, null, xOffset);
        });
        var fn2: ((Float, Null<Float>, Int) -> Void);
        fn2 = fn;
        return fn2;
    }

    public override function initCloudShader(): Void {
        super.initCloudShader();
        this.cloudShader.speed = 0.033;
        this.cloudShader.contrib = 0.75;
        var cloudShader: Foggy = this.cloudShader;
        cloudShader.mode = 2;
        this.cloudShader.alpha = 0.5;
    }

    public override function onAddParallax(inf: Rows.LevelParallaxRow, p: Parallax, pg: ParallaxGroup): Void {
        super.onAddParallax(inf, p, pg);
        if ((inf.reflected || inf.isCloud || inf.name == "Frontfog") && pg != null && this.waterZones.length > 0) {
            this.toUpdate.push(pg);
        }
    }

    public override function getStampWallThreshold(): Float {
        return 1.0;
    }

    public override function onAddWallJunk(junk: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, x: Float, y: Float, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        var junkId: Int = junk.id;
        switch (junkId) {
            case 2, 3, 6:
                this.insectPoints.push(new tool.FPoint(x, y + junk.tile.height * 0.75));
                super.addDecoLight(x, y + junk.tile.height * 0.75, "SwampLamps");
        }
    }

    public override function isValidForPlants(cx: Int, cy: Int): Bool {
        var lmap2: LevelMap = this.lmap;
        var decoGrid: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
        var ref: Int = decoGrid & 268452032;
        var flag: Bool;
        if (ref == 64) {
            var lmap3: LevelMap = this.lmap;
            flag = !(cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei && lmap3.collisions[cx + cy * lmap3.wid] & 64 != 0);
        } else {
            flag = false;
        }
        return flag || ref == 192;
    }

    public override function updateBiomeFx(): Void {
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        var flag4: Bool;
        var flag5: Bool;
        var n: Int;
        var flag6: Bool;
        var flag7: Bool;
        var flag8: Bool;
        var flag9: Bool;
        super.updateBiomeFx();
        var cd2: Cooldown = this.cd;
        var cd90: Cooldown = this.cd;
        var value: Float = (0.5 + Math.random() * 0.4) * cd90.baseFps;
        if (cd2.fastCheck.exists(683671552)) {
            flag = true;
        } else {
            cd2._setCd(683671552, value, false, null);
            flag = false;
        }
        if (!flag) {
            var swampSeq: Int = ++this.swampSeq;
            var z: Float = (swampSeq % 2 == 0 ? 0.3 + Math.random() * 0.2 : 0.1 + Math.random() * 0.1);
            var levelFx: Fx = this.level.fx;
            var value2: Null<Float> = cast 24;
            if (value2 == null) {
                value2 = 200.0;
            }
            var viewport2: Viewport = levelFx.viewport;
            var value3: Float = viewport2.realX - viewport2.wid * 0.5 - cast(value2, Float);
            var viewport3: Viewport = levelFx.viewport;
            var value4: Float = viewport3.realX + viewport3.wid * 0.5 + cast(value2, Float);
            var px: Float = value3 + Math.random() * (value4 - value3) + levelFx.viewport.dx * 65.0;
            var levelViewport: Viewport = this.level.viewport;
            var py: Float = levelViewport.realY - levelViewport.hei * 0.5 - 24.0 + this.level.viewport.dy * 65.0;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var p: HParticle = this.level.fx.allocExternal(this.sbPollenFx, assetsFxTile._Swamp_Pollen[Std.random(assetsFxTile._Swamp_Pollen.length)], px, py, (null : { var __alloc: Int; }));
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            p.setFadeS(0.7 + Math.random() * 0.30000000000000004, 0.0, 10.0 + Math.random() * 2.5);
            p.scaleX = p.scaleY = 0.5;
            p.dx = (0.1 + Math.random() * 0.19999999999999998) * -1.0;
            p.dy = 0.3 + Math.random() * 0.10000000000000003;
            p.gx = Math.random() * 0.005;
            p.gy = Math.random() * 0.005;
            p.dr = Math.PI * 0.01;
            p.set_lifeS(2.5 + Math.random() * 2.5);
            p.data0 = z;
            p.onUpdate = this.level.fx._parallax;
        }
        var cd3: Cooldown = this.cd;
        var value5: Float = 0.1 * this.cd.baseFps;
        if (cd3.fastCheck.exists(687865856)) {
            flag2 = true;
        } else {
            cd3._setCd(687865856, value5, false, null);
            flag2 = false;
        }
        if (!flag2) {
            var i: Int = 0;
            while (i < 10) {
                i++;
                var levelViewport2: Viewport = this.level.viewport;
                var value6: Float = levelViewport2.realX - levelViewport2.wid * 0.5 - 300.0;
                var levelViewport3: Viewport = this.level.viewport;
                var hiX: Float = levelViewport3.realX + levelViewport3.wid * 0.5 + 300.0;
                var x: Float = value6 + Math.random() * (hiX - value6);
                var levelScroller: LightedLayers = this.level.scroller;
                var value7: Float = levelScroller.reflectFarY - 24.0;
                var levelScroller2: LightedLayers = this.level.scroller;
                var value8: Float = levelScroller2.reflectNearY - 10.0;
                var value9: Float = Math.random() * (value8 - value7);
                var y: Float = value7 + value9;
                var levelViewport4: Viewport = this.level.viewport;
                var value10: Float = x - levelViewport4.x;
                var value11: Float = (value10 < 0.0 ? -value10 : value10);
                if ((levelViewport4.wid >> 1) + 240 >= value11) {
                    var value12: Float = y - levelViewport4.y;
                    flag3 = (value12 < 0.0 ? -value12 : value12) <= ((levelViewport4.hei >> 1) + 240 : Float);
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    this.level.fx.swampInsects(x, y, 0);
                }
            }
        }
        var cd4: Cooldown = this.cd;
        var value13: Float = 0.2 * this.cd.baseFps;
        if (cd4.fastCheck.exists(692060160)) {
            flag4 = true;
        } else {
            cd4._setCd(692060160, value13, false, null);
            flag4 = false;
        }
        if (!flag4) {
            var levelViewport5: Viewport = this.level.viewport;
            flag5 = this.level.scroller.reflectFarY - 300.0 <= levelViewport5.realY + levelViewport5.hei * 0.5;
        } else {
            flag5 = false;
        }
        if (flag5) {
            var k: Int = 0;
            var value14: Float = this.level.viewport.wid / 24.0;
            if (value14 > 0.0) {
                var n2: Int = Std.int(value14 + 0.5);
                n = (n2 < value14 ? n2 + 1 : n2);
            } else {
                if (value14 < 0.0) {
                    var n3: Int = Std.int(value14 - 0.5);
                    n = (n3 < value14 ? n3 + 1 : n3);
                } else {
                    n = 0;
                }
            }
            while (k < n) {
                var i: Int = k;
                k++;
                var levelViewport6: Viewport = this.level.viewport;
                var cx: Int = Std.int((levelViewport6.realX - levelViewport6.wid * 0.5) / 24.0) + i;
                var levelScroller3: LightedLayers = this.level.scroller;
                var cy: Int = Std.int(levelScroller3.reflectFarY / 24.0) - 1;
                var lmap2: LevelMap = this.lmap;
                if (!(lmap2.hasCollEq(cx, cy, 225, 1))) {
                    var lmap3: LevelMap = this.lmap;
                    flag6 = !(lmap3.hasCollEq(cx - 1, cy, 225, 1));
                } else {
                    flag6 = false;
                }
                if (flag6) {
                    var lmap4: LevelMap = this.lmap;
                    flag7 = !(lmap4.hasCollEq(cx + 1, cy, 225, 1));
                } else {
                    flag7 = false;
                }
                if (flag7) {
                    this.level.fx.dispSwamp((cx + 0.5) * 24.0, cy * 24, this.sbDisplaceFx);
                }
            }
        }
        var cd5: Cooldown = this.cd;
        var value15: Float = 0.5 * this.cd.baseFps;
        if (cd5.fastCheck.exists(696254464)) {
            flag8 = true;
        } else {
            cd5._setCd(696254464, value15, false, null);
            flag8 = false;
        }
        if (!flag8) {
            for (meat in this.meatFlies) {
                var rtParticleValue155: Float = meat.x;
                var rtParticleValue156: Float = meat.y;
                var levelViewport7: Viewport = this.level.viewport;
                var value16: Float = rtParticleValue155 - levelViewport7.x;
                var value17: Float = (value16 < 0.0 ? -value16 : value16);
                if ((levelViewport7.wid >> 1) + 240 >= value17) {
                    var value18: Float = rtParticleValue156 - levelViewport7.y;
                    flag9 = (value18 < 0.0 ? -value18 : value18) <= ((levelViewport7.hei >> 1) + 240 : Float);
                } else {
                    flag9 = false;
                }
                if (flag9) {
                    this.level.fx.swampInsects(rtParticleValue155, rtParticleValue156, 0);
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxTick);
        var sbPollenFx: HSpriteBatch = this.sbPollenFx;
        if (sbPollenFx != null && sbPollenFx.parent != null) {
            sbPollenFx.parent.removeChild(sbPollenFx);
        }
        var sbWaterFx: HSpriteBatch = this.sbWaterFx;
        if (sbWaterFx != null && sbWaterFx.parent != null) {
            sbWaterFx.parent.removeChild(sbWaterFx);
        }
        var sbDisplaceFx: HSpriteBatch = this.sbDisplaceFx;
        if (sbDisplaceFx != null && sbDisplaceFx.parent != null) {
            sbDisplaceFx.parent.removeChild(sbDisplaceFx);
        }
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        var str: String;
        var currentGroup: LibGroup;
        var t: h2d.Tile;
        switch (type) {
            case TopLeft:
                str = "topLeft";
            case TopRight:
                str = "topRight";
            case BotRight:
                str = "botRight";
            case BotLeft:
                str = "botLeft";
        }
        var tname: String = "blackBeam_" + str;
        var levelSlib: SpriteLib = this.level.slib;
        if (tname == null) {
            currentGroup = levelSlib.currentGroup;
        } else {
            currentGroup = levelSlib.groups.get(tname);
        }
        var frames: Array<FrameData> = cast currentGroup.frames;
        var validFrames: Array<Int> = ([] : Array<Int>);
        var width: Float = wid * 24;
        var height: Float = hei * 24;
        for (f in 0...frames.length) {
            if (width >= frames[f].realWid) {
                if (height >= frames[f].realHei) {
                    validFrames.push(f);
                }
            }
        }
        if (validFrames.length == 0) {
            return;
        }
        var last: Int = validFrames.length - 1;
        var f: Int = validFrames[Std.random(last + 1)];
        switch (type) {
            case TopLeft:
                t = this.level.slib.getTile(tname, f, 0.0, 0.0, null);
            case TopRight:
                t = this.level.slib.getTile(tname, f, 1.0, 0.0, null);
                cx++;
            case BotRight:
                t = this.level.slib.getTile(tname, f, 1.0, 1.0, null);
                cx++;
                cy++;
            case BotLeft:
                t = this.level.slib.getTile(tname, f, 0.0, 1.0, null);
                cy++;
        }
        super.addPixelTile(this.groupBackWallProps, t, cx * 24, cy * 24, null, null, null, null, null, null);
    }

    public function addWater(): Void {
        var w: Water = new Water(null);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Data.Wrap.Repeat);
        w.shader.normal = t;
        var wShader: SSReflection = w.shader;
        wShader.applyNoiseOnOriginalColor = true;
        this.level.scroller.hasReflectBg = false;
        this.level.scroller.addChildAt(w, Const.DP_FOREGROUND_BG);
        for (zone in this.waterZones) {
            var tile: h2d.Tile = (cast hxd.Res.get_loader().loadCache("textures/swampWaterGradient.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
            tile.setSize((Math.ceil(((zone.right : Int) - (zone.left : Int)) * 24)), tile.height);
            var g: h2d.Bitmap = new h2d.Bitmap(tile, w);
            g.x = (zone.left : Int) * 24;
            g.y = (zone.waterLevel : Int) * 24;
            g.scaleY = ((zone.depth : Int) * 24) / tile.height;
            g.set_tileWrap(true);
            g.blendMode = h2d.BlendMode.None;
            (cast g.addShader(w.shader) : SSReflection);
            var levelFx: Fx = this.level.fx;
            var ex: Null<Float> = null;
            var ey: Null<Float> = null;
            var etick: Null<Float> = null;
            var e: Emitter = new Emitter("waterWave", 60);
            if (ex != null) {
                e.x = ex;
            }
            if (ey != null) {
                e.y = ey;
            }
            if (etick != null) {
                e.tickS = etick;
            }
            e.padding = 100;
            var emitters: Array<Emitter> = cast levelFx.emitters;
            levelFx.emitters.push(e);
            e.activeCond = () -> {
        var viewport: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding: Int = e.padding;
        if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e.wid) {
            return false;
        }
        if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e.hei) {
            return false;
        }
        return true;
    };
            var wid3: Null<Float> = (((zone.right : Int) - (zone.left : Int)) * 24 : Float);
            var hei3: Null<Float> = ((zone.depth : Int) * 24 : Float);
            e.x = (zone.left : Int) * 24;
            e.y = (zone.waterLevel : Int) * 24;
            if (wid3 != null) {
                e.wid = cast(wid3, Float);
            }
            if (hei3 != null) {
                e.hei = cast(hei3, Float);
            }
            if (hei3 == null && wid3 != null) {
                e.hei = cast(wid3, Float);
            }
            e.tickS = 0.25;
            e.onUpdate = () -> {
        for (i in 0...15) {
            var emitter: Emitter = e;
            var x2: Float = emitter.x;
            var value: Float = emitter.x - 100.0;
            var x3: Float = e.x;
            var emitter2: Emitter = e;
            var wid: Float = emitter2.wid;
            var emitters: Float = x3 + emitter2.wid;
            var value2: Float = Math.random() * (emitters - 1.0 + 100.0 - value);
            var x: Float = value + value2;
            var y2: Float = e.y;
            var y3: Float = e.y;
            var levelFx: Emitter = e;
            var hei: Float = levelFx.hei;
            var value3: Float = y3 + levelFx.hei;
            var value4: Float = Math.random() * (value3 - 1.0 - y2);
            var y: Float = y2 + value4;
            var wid3: Emitter = e;
            var value5: Float = y - wid3.y;
            var emitter3: Emitter = e;
            var z: Float = value5 / emitter3.hei;
            var this2: Swamp = this;
            this2.level.fx.waterWave(this.sbWaterFx, x, y, z);
        }
        return;
    };
            var levelFx2: Fx = this.level.fx;
            var ex2: Null<Float> = null;
            var ey2: Null<Float> = null;
            var etick2: Null<Float> = null;
            var e1: Emitter = new Emitter("waterHalo", 60);
            if (ex2 != null) {
                e1.x = ex2;
            }
            if (ey2 != null) {
                e1.y = ey2;
            }
            if (etick2 != null) {
                e1.tickS = etick2;
            }
            e1.padding = 100;
            levelFx2.emitters.push(e1);
            e1.activeCond = () -> {
        var viewport: Viewport = levelFx2.viewport;
        var x2: Float = e1.x;
        var y2: Float = e1.y;
        var padding: Int = e1.padding;
        if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e1.wid) {
            return false;
        }
        if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e1.hei) {
            return false;
        }
        return true;
    };
            var wid4: Null<Float> = (((zone.right : Int) - (zone.left : Int)) * 24 : Float);
            var hei4: Null<Float> = ((zone.depth : Int) * 24 : Float);
            e1.x = (zone.left : Int) * 24;
            e1.y = (zone.waterLevel : Int) * 24;
            if (wid4 != null) {
                e1.wid = cast(wid4, Float);
            }
            if (hei4 != null) {
                e1.hei = cast(hei4, Float);
            }
            if (hei4 == null && wid4 != null) {
                e1.hei = cast(wid4, Float);
            }
            e1.tickS = 0.25;
            e1.onUpdate = () -> {
        var value6: Float = e1.x - 100.0;
        var emitter2: Float = e1.x + e1.wid;
        var x: Float = value6 + Math.random() * (emitter2 - 1.0 + 100.0 - value6);
        var y2: Float = e1.y;
        var levelFx: Float = e1.y + e1.hei;
        var y: Float = y2 + Math.random() * (levelFx - 1.0 - y2);
        var z: Float = (y - e1.y) / e1.hei;
        this.level.fx.waterHalo(this.sbWaterFx, x, y, z, null);
        return;
    };
            var levelFx3: Fx = this.level.fx;
            var ex3: Null<Float> = null;
            var ey3: Null<Float> = null;
            var etick3: Null<Float> = null;
            var e2: Emitter = new Emitter("bubbles", 60);
            if (ex3 != null) {
                e2.x = ex3;
            }
            if (ey3 != null) {
                e2.y = ey3;
            }
            if (etick3 != null) {
                e2.tickS = etick3;
            }
            e2.padding = 100;
            levelFx3.emitters.push(e2);
            e2.activeCond = () -> {
        var viewport: Viewport = levelFx3.viewport;
        var x2: Float = e2.x;
        var y2: Float = e2.y;
        var padding: Int = e2.padding;
        if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e2.wid) {
            return false;
        }
        if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e2.hei) {
            return false;
        }
        return true;
    };
            var wid5: Null<Float> = (((zone.right : Int) - (zone.left : Int)) * 24 : Float);
            var hei5: Null<Float> = ((zone.depth : Int) * 24 : Float);
            e2.x = (zone.left : Int) * 24;
            e2.y = (zone.waterLevel : Int) * 24;
            if (wid5 != null) {
                e2.wid = cast(wid5, Float);
            }
            if (hei5 != null) {
                e2.hei = cast(hei5, Float);
            }
            if (hei5 == null && wid5 != null) {
                e2.hei = cast(wid5, Float);
            }
            e2.tickS = 0.05;
            e2.onUpdate = () -> {
        var value: Float = e2.x - 100.0;
        var emitters: Float = e2.x + e2.wid;
        var x: Float = value + Math.random() * (emitters - 1.0 + 100.0 - value);
        var y2: Float = e2.y;
        var value3: Float = e2.y + e2.hei;
        var y: Float = y2 + Math.random() * (value3 - 1.0 - y2);
        var z: Float = (y - e2.y) / e2.hei;
        this.level.fx.waterBubbles(this.sbWaterFx, x, y, z, 16768299);
        return;
    };
        }
    }

    public function renderBackground(): Void {
	var atlas: SpriteLib = this.level.slib;
	var tile: { var angleSize: Int; var tileName: String; };
	if (atlas.pages.length > 1) {
		throw "Cannot access tile when there is multiple pages";
	}
	var t: h2d.Tile = atlas.pages[0];
	var p: ParallaxBatch = super.createParallaxBatch(t, Const.DP_ROOM_WALLS);
	p.blendMode = h2d.BlendMode.None;
	super.applyLayerConf(p, "MainBackWalls");
	for (zone in this.waterZones) {
		var this2: Swamp = this;
		var levelSlib: SpriteLib = this.level.slib;
		var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
		for (item in (levelSlib.groups.get("floorTileParalax") : LibGroup).anim) {
			tiles.push(this2.level.slib.getTile("floorTileParalax", item, 0.0, 0.5, null));
		}
		var l: ParallaxLayer = p.createLayer(0, 0.95, 1.0);
		var left: Float = (zone.left : Int) * 24;
		var value: Float = (zone.waterLevel : Int) * 24;
		value -= 48.0;
		l.hfill(tiles, value, left, ((zone.right : Int) * 24 : Float), 1.0, this.rng.random, null);
	}
	this.createInsects(InsectType.Small, 5);
	if (this.waterZones.length > 0) {
		this.addWater();
	}
	var nativeArray: hl.NativeArray<{ var angleSize: Int; var tileName: String; }> = new hl.NativeArray<{ var angleSize: Int; var tileName: String; }>(2);
	nativeArray[0] = cast { tileName: "Swamp_convexBot_big", angleSize: 8 };
	nativeArray[1] = cast { tileName: "Swamp_convexBot_medium", angleSize: 6 };
	var cornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = cast hl.types.ArrayObj.alloc(nativeArray);
	var innerSel: Selector = new Selector(0, 72, Compare.NotEqual, 0, null);
	var outerSel: Selector = new Selector(0, 328, Compare.Equal, 64, null);
	var corners: Array<Corner> = this.lmap.parser.getCorners(innerSel, outerSel, true);
	for (c in corners) {
		if (c.type == CornerType.TopRight || c.type == CornerType.TopLeft) {
			continue;
		}
		var dir: Int = (c.type == CornerType.BotRight ? 1 : -1);
		var i: Int = 0;
		while (i < cornerTiles.length) {
			if (cornerTiles[i].angleSize <= c.wid && cornerTiles[i].angleSize <= c.hei) {
				break;
			}
			i++;
		}
		if (i >= cornerTiles.length) {
			continue;
		}
		tile = cornerTiles[i + Std.random(cornerTiles.length - 1 - i + 1)];
		t = this.level.slib.getTileRandom(tile.tileName, cast 0, cast 0, this.rng.random, null);
		var dx: Int = (dir > 0 ? -tile.angleSize : tile.angleSize);
		var dy: Int = -tile.angleSize;
		if (dir < 0) {
			t.flipX();
		}
		var px: Int = (c.x + dx) * 24;
		var py: Int = (c.y + dy) * 24;
		var xmin: Int = Math.floor((px + t.dx) / 24.0);
		var ymin: Int = Math.floor((py + t.dy) / 24.0);
		var xmax: Int = Math.ceil((px + t.dx + t.width) / 24.0);
		var ymax: Int = Math.ceil((py + t.dy + t.height) / 24.0);
		var xminIgnore: Int = (dir > 0 ? xmin : xmax - tile.angleSize);
		var xmaxIgnore: Int = (dir > 0 ? xmin + tile.angleSize : xmax);
		var yminIgnore: Int = ymin;
		var ymaxIgnore: Int = ymin + tile.angleSize;
		for (cy in ymin...ymax) {
			for (cx in xmin...xmax) {
				if (cx >= xminIgnore && cx < xmaxIgnore && cy >= yminIgnore && cy < ymaxIgnore) {
					continue;
				}
				var lmap: LevelMap = this.lmap;
				var wid: Int = lmap.wid;
				var n: Int = cx + cy * lmap.wid;
				var decoGrid: Array<Int> = lmap.decoGrid;
				var varrmw: Int = decoGrid[n];
				decoGrid[n] = varrmw | 2;
			}
		}
		super.addPixelTile(this.groupFrontWalls, t, px, py, null, null, null, null, null, null);
	}
	this.addWallDeco(3);
	this.addWallDeco(1);
	var perlin: hxd.Perlin = new hxd.Perlin();
	var scale: Float = 0.5;
	var threshold: Float = 0.25;
	var selector: Selector = new Selector(64, 285475008, Compare.Equal, null, null);
	var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(selector, SplitMode.MinRects);
	for (rect in rects) {
		for (x in 0...rect.wid) {
			for (y in 0...rect.hei) {
				var p: Float = (perlin.perlin(this.level.map.seed, x * scale, y * scale, 4) + 1.0) * 0.5;
				if (p < threshold) {
					var px: Int = (rect.x + x) * 24;
					var py: Int = (rect.y + y) * 24;
					t = this.level.slib.getTileRandom("wallStampBranch", cast 0, cast 0, this.rng.random, null);
					super.addPixelTile(this.groupFrontWallProps, t, px, py, 262144, 262152, 64, null, null, null);
				}
			}
		}
	}
}

    public function addWallDeco(dir: Int): Void {
        var rmap: RandMap;
        var th: Float;
        var i: Int;
        var data: Float;
        var px: Int;
        var py: Int;
        var t: h2d.Tile;
        var hei: Int;
        var noise_freqs: Array<Float> = [1.0, 2.0, 4.0, 8.0, 16.0, 32.0];
        var noise_weights: Array<Float> = [0.2, 0.5, 1.0, 0.7, 0.5, 0.4];
        var density: Float = 0.25;
        var outsideSel: Selector = new Selector(0, 262474, Compare.Equal, null, null);
        var wallSel: Selector = new Selector(64, 64, Compare.Equal, null, null);
        var segs: Array<Segment> = this.lmap.parser.getTransitionSegments(dir, wallSel, outsideSel);
        for (s in segs) {
            rmap = new RandMap(s.b.y - s.a.y, noise_freqs, noise_weights, this.rng.rand);
            th = rmap.getDensityThreshold(density);
            i = 0;
            while (i < s.b.y - s.a.y) {
                data = rmap.data[i];
                if (data >= th) {
                    px = s.a.x * 24;
                    py = (s.a.y + i) * 24;
                    t = this.level.slib.getTileRandom((Math.random() >= 0.7 ? "sideCabin" : "sideBranch"), cast 1, cast 0, this.rng.random, null);
                    if (dir == 1) {
                        t.flipX();
                    }
                    hei = Math.ceil(t.height / 24.0);
                    if (s.b.y - s.a.y - i < hei) {
                        break;
                    }
                    super.addPixelTile(this.groupBackWallProps, t, px, py, 262144, null, null, null, null, null);
                    i += hei;
                } else {
                    i++;
                }
            }
        }
    }

    public function renderForeground(): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var self: Swamp = this;
        var levelSlib: SpriteLib = this.level.slib;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item in (levelSlib.groups.get("waterJunk/waterJunk") : LibGroup).anim) {
            tiles.push(self.level.slib.getTile("waterJunk/waterJunk", item, 0.0, 1.0, null));
        }
        var waterJunk: Array<h2d.Tile> = tiles;
        var nlayers: Int = 3;
        var p: ParallaxBatch = super.createParallaxBatch(t, Const.DP_FOREGROUND);
        p.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p, "MainFrontWalls");
        for (i in 0...nlayers) {
            var sx: Float = 1.0 + i * 0.1;
            var l: ParallaxLayer = p.createLayer(0, sx, 1.0);
            for (zone in this.waterZones) {
                var n: Int = (zone.waterLevel + 1 + i) * 24;
                var rng2: Rand = this.rng;
                var flag: Null<Bool> = true;
                if (flag == null) {
                    flag = false;
                }
                var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = seed;
                var value: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 6.0;
                var seed2: Float;
                var n2: Int;
                if (cast(flag, Bool)) {
                    seed2 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = seed2;
                    n2 = ((Std.int(seed2) & 1073741823) : Int) % 2 * 2 - 1;
                } else {
                    n2 = 1;
                }
                var y: Float = n + value * n2;
                var rng3: Rand = this.rng;
                var seed3: Float = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = seed3;
                var from: Int = (3 + ((Std.int(seed3) & 1073741823) : Int) % 5 + zone.left) * 24;
                var rng4: Rand = this.rng;
                var seed4: Float = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = seed4;
                var to: Int = (((Std.int(seed4) & 1073741823) : Int) % 5 + zone.right) * 24;
                var randMin: Int = -10;
                var randMax: Int = 150;
                l.hfillRand(waterJunk, y, from, to, randMin, randMax, this.rng.random);
            }
        }
        var self2: Swamp = this;
        var levelSlib2: SpriteLib = this.level.slib;
        var tiles2: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item2 in (levelSlib2.groups.get("waterRock") : LibGroup).anim) {
            tiles2.push(self2.level.slib.getTile("waterRock", item2, 0.0, 1.0, null));
        }
        var rocks: Array<h2d.Tile> = tiles2;
        var self3: Swamp = this;
        var levelSlib3: SpriteLib = this.level.slib;
        var tiles3: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item3 in (levelSlib3.groups.get("boat") : LibGroup).anim) {
            tiles3.push(self3.level.slib.getTile("boat", item3, 0.0, 1.0, null));
        }
        var rocksAndBoats: Array<h2d.Tile> = rocks.concat(tiles3);
        nlayers = 3;
        for (i in 0...nlayers) {
            p = super.createParallaxBatch(t, Const.DP_FOREGROUND);
            p.blendMode = h2d.BlendMode.None;
            var s: Reflected = new Reflected((this.waterZones[this.waterZones.length - 1].waterLevel + i + 1) * 24);
            (cast p.addShader(s) : Reflected);
            this.reflectedShaders.push(s);
            super.applyLayerConf(p, "MainFrontWalls");
            var sx: Float = 1.0 + i * 0.1;
            var l: ParallaxLayer = p.createLayer(0, sx, 1.0);
            for (zone in this.waterZones) {
                var y: Int = (zone.waterLevel + i + 1) * 24;
                var rng5: Rand = this.rng;
                var seed5: Float = (rng5.seed * 16807.0) % 2147483647.0;
                rng5.seed = seed5;
                var from: Int = (3 + ((Std.int(seed5) & 1073741823) : Int) % 5 + zone.left) * 24;
                var rng6: Rand = this.rng;
                var seed6: Float = (rng6.seed * 16807.0) % 2147483647.0;
                rng6.seed = seed6;
                var to: Int = (((Std.int(seed6) & 1073741823) : Int) % 5 + zone.right) * 24;
                l.hfill((i > 0 ? rocksAndBoats : rocks), y + 3, from, to, 0.1 * (nlayers - i) / (nlayers - 1), this.rng.random, null);
            }
        }
        this.createInsects(InsectType.Big, 1);
        this.createInsects(InsectType.Medium, 3);
    }

    public function initZones(): Void {
        var waterZones: Array<Pkg_level_disp_Swamp_Zone> = ([] : Array<Pkg_level_disp_Swamp_Zone>);
        for (r in this.lmap.rooms) {
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "ReflectWater") {
                    waterZones.push(new Pkg_level_disp_Swamp_Zone(r.x + m.cx, r.x + m.cx + m.width, r.y + m.cy, m.height));
                }
            }
        }
        this.waterZones = waterZones;
        this.waterZones.sort((z1, z2) -> z1.left - z2.left);
        var i: Int = 1;
        while (i < this.waterZones.length) {
            var cur: Pkg_level_disp_Swamp_Zone;
            cur = this.waterZones[i];
            var prev: Pkg_level_disp_Swamp_Zone;
            prev = this.waterZones[i - 1];
            if (cur.waterLevel == prev.waterLevel && cur.left == prev.right - 1) {
                cur.left = prev.left;
                this.waterZones.remove(prev);
            } else {
                i++;
            }
        }
        for (zone in this.waterZones) {
            this.lowerWaterLevel = Math.max(this.lowerWaterLevel, zone.waterLevel * 24);
        }
        if (this.waterZones.length > 0) {
            this.level.scroller.reflectFarY = this.waterZones[i - 1].waterLevel * 24;
        }
    }

    public function addSuspendedCage(px: Int, py: Int, phei: Int): Void {
        var ymax: Int = py + phei;
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var level2: pr.Level = this.level;
        var value: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 24.0;
        var cage: en.deco.SuspendedCage = new en.deco.SuspendedCage(level2, px + (-12.0 + value), ymax, "chainTile", "chainBot", false, null);
        cage.init();
        if (cage.dc.frame >= 3) {
            this.meatFlies.push(cage);
        }
    }

    public function addTreeHole(z: DecoZone): Void {
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5);
        var cy: Int = z.ymax - 1;
        var big: Bool = z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 6;
        var tile: h2d.Tile = super.addTile(this.groupBackWallProps, (big ? "treeHole" : "treeHoleSmall"), cx, cy, 0.5, 1.0, 0.5, 1.0, 262160, null, null, null, null, null);
        var xr: Float = 0.0;
        var yr: Float = 0.0;
        var glowName: String = (big ? "treeHoleGlow" : "treeHoleGlowSmall");
        var beGlow: HSpriteBE = super.addFX(glowName, cx, cy, xr, yr);
        beGlow.x = (cx + 0.5) * 24.0 - tile.width * 0.5;
        beGlow.y = (cy + 1) * 24 - tile.height;
        beGlow.a = 0.25;
        var rayName: String = (big ? "treeHoleRay" : "treeHoleRaySmall");
        var beRay: HSpriteBE = super.addFX(rayName, cx, cy, xr, yr);
        beRay.x = (cx + 0.5) * 24.0 - tile.width * 0.5;
        beRay.y = (cy + 1) * 24 - tile.height;
        beRay.a = 0.15;
        var lx: Float = (cx + (big ? 0.5 : 0.0)) * 24.0;
        var ly: Float = (cy + (big ? -1.5 : -1.0)) * 24.0;
        super.addDecoLight(lx, ly, (big ? "SwampTreeHole" : "SwampTreeHoleSmall"));
    }

    public function createInsects(type: InsectType, count: Int): Void {
        var str: String = "";
        var group2: String;
        var group: String;
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            str = "Cannot access tile when there is multiple pages";
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(levelSlib.pages[0], null);
        hSpriteBatch.hasRotationScale = true;
        var levelScroller: LightedLayers = this.level.scroller;
        var enumIndex: Int = Type.enumIndex(type);
        switch (enumIndex) {
            case 0:
                enumIndex = Const.DP_FOREGROUND;
            case 1:
                enumIndex = Const.DP_FOREGROUND;
            case 2:
                enumIndex = Const.DP_BACKGROUND;
        }
        levelScroller.addChildAt(hSpriteBatch, enumIndex);
        var i: Int = 0;
        while (i < count) {
            i++;
            switch (type) {
                case Big:
                    group = "insectBig";
                    group2 = group;
                case Medium:
                    group = "insectMedium";
                    group2 = group;
                case Small:
                    group = "insectSmall";
                    group2 = group;
                default:
                    group2 = str;
            }
            var levelSlib2: SpriteLib = this.level.slib;
            if (hSpriteBatch.tile.isDisposed() && levelSlib2.pages.length == 1) {
                hSpriteBatch.tile.setTexture(levelSlib2.pages[0].innerTex);
            }
            var hbe: HSpriteBE = new HSpriteBE(hSpriteBatch, levelSlib2, group2, 0);
            var hbePivot: SpritePivot = hbe.pivot;
            hbePivot.centerFactorX = 0.0;
            hbePivot.centerFactorY = 0.0;
            hbePivot.usingFactor = true;
            hbePivot.isUndefined = false;
            hbe.updateTile();
            if (hbe._animManager == null) {
                hbe._animManager = new AnimManager(hbe);
                if (hbe.batch != null) {
                    hbe.batch.hasUpdate = true;
                }
                if (hbe.onAnimManAlloc != null) {
                    hbe.onAnimManAlloc(hbe._animManager);
                }
            }
            var animManager: AnimManager = hbe._animManager;
            var play: AnimManager = hbe._animManager.play(group2, null, null);
            play.loop(null);
            if (hbe._animManager == null) {
                hbe._animManager = new AnimManager(hbe);
                if (hbe.batch != null) {
                    hbe.batch.hasUpdate = true;
                }
                if (hbe.onAnimManAlloc != null) {
                    hbe.onAnimManAlloc(hbe._animManager);
                }
            }
            var animManager2: AnimManager = hbe._animManager;
            hbe._animManager.genSpeed = 1.0;
            var hbePivot2: SpritePivot = hbe.pivot;
            hbePivot2.centerFactorX = 0.5;
            hbePivot2.centerFactorY = 0.5;
            hbePivot2.usingFactor = true;
            hbePivot2.isUndefined = false;
            hbe.updateTile();
            var insect: { var cd: Float; var dx: Float; var dy: Float; var hbe: HSpriteBE; var type: InsectType; } = { type: type, hbe: hbe, dx: 1.0, dy: 0.0, cd: 0.0 };
            this.resetInsect(insect);
            this.flyingInsects.push(insect);
        }
    }

    public function resetInsect(insect: { var cd: Float; var dx: Float; var dy: Float; var hbe: HSpriteBE; var type: InsectType; }): Void {
        var n: Int = 2 * Std.random(2) - 1;
        var value: Float;
        switch (insect.type) {
            case Big:
                value = 6.6 + Math.random() * 0.6000000000000005;
            case Medium:
                value = 4.8 + Math.random() * 0.7000000000000002;
            case Small:
                value = 2.9 + Math.random() * 0.3999999999999999;
        }
        insect.dx = n * value;
        insect.dy = 0.0;
        var insectHbe: HSpriteBE = insect.hbe;
        var x: Float;
        if (insect.dx > 0.0) {
            var levelViewport: Viewport = this.level.viewport;
            x = levelViewport.realX - levelViewport.wid * 0.5 - 50.0;
        } else {
            var levelViewport2: Viewport = this.level.viewport;
            x = levelViewport2.realX + levelViewport2.wid * 0.5 + 50.0;
        }
        var levelViewport3: Viewport = this.level.viewport;
        var value2: Float = levelViewport3.realY - levelViewport3.hei * 0.5;
        var viewportHei: Int = this.level.viewport.hei;
        var value3: Float = 0.2 + Math.random() * 0.39999999999999997;
        insectHbe.x = x;
        insectHbe.y = value2 + viewportHei * value3;
        insect.hbe.scaleX = (insect.dx > 0.0 ? -1.0 : 1.0);
    }
}

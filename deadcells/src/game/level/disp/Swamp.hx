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
        super(p, map, (cast Data.level.byId.get("Swamp") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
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
        var ctx: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(null);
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
        var var86: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var86[0] = cast { inner: cast(this.lmap.infos.props.propsInnerGlow, Int), outer: this.lmap.infos.props.propsOuterGlow };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var86);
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
        var base: Room;
        for (c in r.children) {
            if (c.rGroup == 72) {
                return c;
            }
            if (c.rType != "Teleport") {
                base = this.getTreeBase(c);
                if (base != null) {
                    return base;
                }
            }
        }
        return null;
    }

    public override function render(): Void {
        var parent: Room;
        var child: Room;
        var var38: Int;
        var cx: Int;
        var lmap2: LevelMap;
        var fromColType2: Int;
        var lmap3: LevelMap;
        var fromColType3: Int;
        var lmapHei: Int;
        var lmap4: LevelMap;
        var fromColType4: Int;
        for (r in this.lmap.rooms) {
            if (r.rGroup != 73 && r.rGroup != 53) {
                continue;
            }
            parent = r.parent;
            while (true) {
                if (parent.rGroup != 73 && parent.rGroup != 53 || parent.rType == "Teleport") {
                    break;
                }
                parent = parent.parent;
            }
            child = this.getTreeBase(r);
            for (dx in 0...16) {
                var38 = r.y + r.hei;
                for (cy in r.y...var38) {
                    cx = (r.x : Int) - dx;
                    if (parent.rGroup == 72 && parent.children.length == 1 && this.lmap.getRoomAt(cx, cy) == null) {
                        lmap2 = this.lmap;
                        fromColType2 = CollisionData.fromColType(ColType.Plain);
                        lmap2.collisions[cx + cy * lmap2.wid] = fromColType2;
                    }
                    cx = r.x + r.wid + dx;
                    if (child != null && (child.rType != "Combat" || child.rType != "Lore") && this.lmap.getRoomAt(cx, cy) == null) {
                        lmap3 = this.lmap;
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
            var var85: Int = leftmostTree.x + leftmostTree.wid - 10;
            for (cx in 0...var85) {
                lmapHei = this.lmap.hei;
                for (cy in 0...lmapHei) {
                    if (this.lmap.getRoomAt(cx, cy) == null) {
                        if (cx >= this.waterZones[0].left) {
                            if (cy >= this.waterZones[0].waterLevel) {
                                continue;
                            }
                        }
                        lmap4 = this.lmap;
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
        var t: h2d.Tile;
        var tWidth: Int;
        var tHeight: Int;
        var bmp: h2d.Bitmap;
        var bmpColor: h3d.Vector;
        var level2: pr.Level;
        var lmapBiome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<Dynamic>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<Dynamic>; @:optional var lightColors: Array<Dynamic>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; };
        var water2: Int;
        var var82: Int;
        var waters2: Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }>;
        var var109: { var bmp: h2d.Bitmap; var off: Float; var spd: Float; };
        var var112: Float;
        var var115: Float;
        this.waterX = (cx + 0.15) * 24.0;
        this.waterY = (cy + 0.2) * 24.0;
        for (zone in this.waterZones) {
            if (cx >= zone.left && zone.right >= cx) {
                this.waterSurfaceY = (zone.waterLevel : Int) * 24;
            }
        }
        var var54: Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }> = ([] : Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }>);
        var54[0] = null;
        this.waters = var54;
        this.waterHeight = this.waterSurfaceY - this.waterY;
        var watersLength: Int = this.waters.length;
        for (i in 0...watersLength) {
            t = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
            tWidth = t.width;
            t.dx = -Std.int(0.5 * t.width);
            tHeight = t.height;
            t.dy = -Std.int(0.0 * t.height);
            t.setSize(t.width, Std.int(this.waterHeight));
            bmp = new h2d.Bitmap(t, null);
            bmp.set_tileWrap(true);
            bmp.alpha = 0.8;
            bmpColor = bmp.color;
            level2 = this.level;
            lmapBiome = this.lmap.biome;
            water2 = lmapBiome.water;
            var82 = Std.int(255.0) << 24 | lmapBiome.water;
            bmpColor.x = (var82 >> 16 & 255) / 255.0;
            bmpColor.y = (var82 >> 8 & 255) / 255.0;
            bmpColor.z = (var82 & 255) / 255.0;
            bmpColor.w = (var82 >>> 24) / 255.0;
            this.level.scroller.addChildAt(bmp, Const.DP_ROOM_WALLS_BG);
            waters2 = cast this.waters;
            var109 = cast {};
            var109.bmp = bmp;
            var112 = (this.waterHeight >= 144.0 ? 1.5 : 1.0);
            if (i == 0) {
                var115 = 1.5 + Math.random();
            } else {
                var115 = 1.5 + Math.random() * 0.5;
            }
            var109.spd = var112 * var115;
            var109.off = i * 20 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
            waters2[i] = var109;
        }
    }

    public override function decorateRoom(r: Room): Void {
        var var58: Int;
        var lmap2: LevelMap;
        var df: Int;
        var checkSpace: ((Int, Int) -> Bool);
        var hasLeftSpace: Bool;
        var hasRightSpace: Bool;
        var rng2: Rand;
        var var22: Float;
        var var87: Int;
        var px: Float;
        var py: Int;
        var mdist: Int;
        var skip: Bool;
        var pCx: Float;
        var pCy: Float;
        var lp: tool.CPoint;
        var mcx: Int;
        var var118: Int;
        var var133: Int;
        var lmap5: LevelMap;
        var var144: Int;
        var lmap3: LevelMap;
        var var162: Int;
        var var19: Bool;
        var lmap6: LevelMap;
        var var181: Int;
        var var20: Bool;
        var t: h2d.Tile;
        var lmap7: LevelMap;
        var var209: Int;
        var lmap4: LevelMap;
        var var227: Int;
        var var234: Bool;
        var lmap8: LevelMap;
        var var247: Int;
        var var56: Bool;
        super.decorateRoom(r);
        var var57: Int = r.x + r.wid;
        for (cx in r.x...var57) {
            var58 = r.y + r.hei;
            for (cy in r.y...var58) {
                lmap2 = this.lmap;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    df = lmap2.decoGrid[cx + cy * lmap2.wid];
                } else {
                    df = 0;
                }
                if (df & 512 != 0 && df & 49152 != 0 && df & 2097152 == 0) {
                    checkSpace = function(x: Int, y: Int): Bool {
        var var17: Int;
        var var32: Int;
        var var10: Bool;
        var var49: Int;
        var lmap2: Bool;
        var var66: Int;
        var arg0Lmap: LevelMap = this.lmap;
        if (x >= 0 && x < arg0Lmap.wid && y >= 0 && y < arg0Lmap.hei) {
            var17 = arg0Lmap.decoGrid[x + y * arg0Lmap.wid];
        } else {
            var17 = 0;
        }
        if (var17 & 512 != 0) {
            var arg0Lmap2: LevelMap = this.lmap;
            if (x >= 0 && x < arg0Lmap2.wid && y >= 0 && y < arg0Lmap2.hei) {
                var32 = arg0Lmap2.decoGrid[x + y * arg0Lmap2.wid];
            } else {
                var32 = 0;
            }
            var10 = var32 & 131072 == 0;
        } else {
            var10 = false;
        }
        if (var10) {
            var arg0Lmap3: LevelMap = this.lmap;
            if (x >= 0 && x < arg0Lmap3.wid && y >= 0 && y < arg0Lmap3.hei) {
                var49 = arg0Lmap3.decoGrid[x + y * arg0Lmap3.wid];
            } else {
                var49 = 0;
            }
            lmap2 = var49 & 16384 == 0;
        } else {
            lmap2 = false;
        }
        if (lmap2) {
            var arg0Lmap4: LevelMap = this.lmap;
            if (x >= 0 && x < arg0Lmap4.wid && y >= 0 && y < arg0Lmap4.hei) {
                var66 = arg0Lmap4.decoGrid[x + y * arg0Lmap4.wid];
            } else {
                var66 = 0;
            }
        } else {
            return false;
        }
        return var66 & 32768 == 0;
    };
                    hasLeftSpace = checkSpace(cx - 1, cy);
                    hasRightSpace = checkSpace(cx + 1, cy);
                    if (!hasLeftSpace && !hasRightSpace) {
                        continue;
                    }
                    if (hasLeftSpace && hasRightSpace) {
                        rng2 = this.rng;
                        var22 = rng2.seed;
                        var22 = rng2.seed * 16807.0;
                        var22 %= 2147483647.0;
                        rng2.seed = var22;
                        var87 = ((Std.int(var22) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        var87 = (hasLeftSpace ? -1 : 1);
                    }
                    var22 = cx + var87;
                    px = var22 + 0.5;
                    px *= 24.0;
                    py = (cy + 1) * 24;
                    mdist = 96;
                    mdist *= mdist;
                    skip = false;
                    for (p in this.lightPoints) {
                        pCx = p.cx;
                        pCy = p.cy;
                        if ((pCx - px) * (pCx - px) + (pCy - py) * (pCy - py) < mdist) {
                            skip = true;
                            break;
                        }
                    }
                    if (skip) {
                        continue;
                    }
                    lp = new tool.CPoint(Std.int(px), py);
                    super.addCandle(lp.cx, lp.cy);
                    this.lightPoints.push(lp);
                }
            }
        }
        if (r.rGroup == 53) {
            for (m in r.getMarkersOfType("CustomDeco")) {
                mcx = r.x + m.cx;
                var118 = r.y + m.cy;
                if (m.customId == "sludge") {
                    this.addFountain(mcx, var118 - 1);
                }
            }
        }
        if (r.rGroup != 72 && r.rTemplate != "SwEntranceTransition") {
            return;
        }
        var var129: Int = r.x + r.wid;
        for (cx in r.x...var129) {
            var133 = r.y + r.hei;
            for (cy in r.y...var133) {
                lmap5 = this.lmap;
                if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                    var144 = lmap5.decoGrid[cx + cy * lmap5.wid];
                } else {
                    var144 = 0;
                }
                if (var144 & 8192 != 0) {
                    lmap3 = this.lmap;
                    if (cx - 1 >= 0 && cx - 1 < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                        var162 = lmap3.decoGrid[cx - 1 + cy * lmap3.wid];
                    } else {
                        var162 = 0;
                    }
                    var19 = var162 & 256 != 0;
                } else {
                    var19 = false;
                }
                if (var19) {
                    lmap6 = this.lmap;
                    if (cx >= 0 && cx < lmap6.wid && cy + 1 >= 0 && cy + 1 < lmap6.hei) {
                        var181 = lmap6.decoGrid[cx + (cy + 1) * lmap6.wid];
                    } else {
                        var181 = 0;
                    }
                    var20 = var181 & 256 != 0;
                } else {
                    var20 = false;
                }
                if (var20) {
                    t = this.level.slib.getTileRandom("Swamp_treebase", cast 0, cast 1, this.rng.random, null);
                    super.addPixelTile(this.groupBackProps, t, cx * 24, (cy + 2) * 24, null, null, null, null, null, null);
                }
                lmap7 = this.lmap;
                if (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                    var209 = lmap7.decoGrid[cx + cy * lmap7.wid];
                } else {
                    var209 = 0;
                }
                if (var209 & 8192 != 0) {
                    lmap4 = this.lmap;
                    if (cx + 1 >= 0 && cx + 1 < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        var227 = lmap4.decoGrid[cx + 1 + cy * lmap4.wid];
                    } else {
                        var227 = 0;
                    }
                    var234 = var227 & 256 != 0;
                } else {
                    var234 = false;
                }
                if (var234) {
                    lmap8 = this.lmap;
                    if (cx >= 0 && cx < lmap8.wid && cy + 1 >= 0 && cy + 1 < lmap8.hei) {
                        var247 = lmap8.decoGrid[cx + (cy + 1) * lmap8.wid];
                    } else {
                        var247 = 0;
                    }
                    var56 = var247 & 256 != 0;
                } else {
                    var56 = false;
                }
                if (var56) {
                    t = this.level.slib.getTileRandom("Swamp_treebase", cast 0, cast 1, this.rng.random, null);
                    t.flipX();
                    super.addPixelTile(this.groupBackProps, t, (cx + 1) * 24, (cy + 2) * 24, null, null, null, null, null, null);
                }
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        var var8: Bool;
        var var14: Bool;
        super.decorateZone(z);
        if (z.gFlags & 64 == 0) {
            var rng2: Rand = this.rng;
            var var21: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var21;
            var8 = ((Std.int(var21) & 1073741823) : Int) % 10007 / 10007.0 > 0.4;
        } else {
            var8 = true;
        }
        if (var8) {
            return;
        }
        var levelViewport: Viewport = this.level.viewport;
        if (z.xmax * 24 >= levelViewport.realX - levelViewport.wid * 0.5) {
            var levelViewport2: Viewport = this.level.viewport;
            var14 = z.xmin * 24 <= levelViewport2.realX + levelViewport2.wid * 0.5;
        } else {
            var14 = false;
        }
        if (var14) {
            return;
        }
        if (this.lmap.infos.group != 1 && z.ymax - z.ymin >= 4 && z.xmax - z.xmin >= 5 && z.flags & 8 != 0 && z.flags & 16 == 0 && z.flags & 262144 == 0 && z.flags & 2048 == 0) {
            this.addTreeHole(z);
        }
    }

    public override function decorateLevel(): Void {
        var cy: Int;
        var var78: Int;
        var cx: Int;
        var t: h2d.Tile;
        var levelFx: Fx;
        var e: Emitter;
        var emitters2: Array<Emitter>;
        var var35: (Void -> Bool);
        var var14: Float;
        var tWidth: Int;
        var hasRoof: Bool;
        var rectWid: Int;
        var lmap2: LevelMap;
        var var117: Int;
        var var120: Int;
        var var51: Bool;
        var lmap3: LevelMap;
        var var137: Int;
        var var140: Int;
        var var55: Bool;
        var rng2: Rand;
        var var200: Int;
        var var203: Float;
        var n: Int;
        var var37: Float;
        var dx: Float;
        var var59: Float;
        var dy: Float;
        var var225: Array<Int>;
        var rng3: Rand;
        var var60: Float;
        var heights: Array<Int>;
        var px: Int;
        var rectX: Float;
        var px1: Float;
        var var288: Int;
        var i1: Int;
        var rectHei: Int;
        var py: Int;
        super.decorateLevel();
        for (zone in this.waterZones) {
            cy = (zone.waterLevel : Int) - 2;
            var78 = Math.ceil(((zone.right : Int) - (zone.left : Int)) / 6.0);
            for (x in 0...var78) {
                cx = Std.int(zone.left + x * 6);
                t = super.addTile(this.groupGameplayProps, "floorTile", cx, cy, cast 0, 0.5, cast 0, 0.5, null, null, null, null, null, null);
                levelFx = this.level.fx;
                e = new Emitter("waterPool", 60);
                if (null != null) {
                    e.x = cast(null, Float);
                }
                if (null != null) {
                    e.y = cast(null, Float);
                }
                if (null != null) {
                    e.tickS = cast(null, Float);
                }
                e.padding = 100;
                emitters2 = cast levelFx.emitters;
                levelFx.emitters.push(e);
                var35 = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
                e.activeCond = var35;
                var14 = cx;
                var14 -= 1.5;
                var14 *= 24.0;
                e.x = var14;
                e.y = (cy + 2) * 24 + 2;
                e.setSize(72.0, 5.0);
                e.tickS = 0.25;
                tWidth = t.width;
                var14 = t.width;
                e.wid = var14;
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
                        var117 = rect.x + i;
                        var120 = rect.y - 1;
                        var51 = var117 < 0 || var117 >= lmap2.wid || var120 < 0 || var120 >= lmap2.hei || lmap2.collisions[var117 + var120 * lmap2.wid] & 1 != 0;
                    } else {
                        var51 = false;
                    }
                    if (var51) {
                        lmap3 = this.lmap;
                        var137 = rect.x + i;
                        var140 = rect.y - 1;
                        if (var137 >= 0 && var137 < lmap3.wid && var140 >= 0 && var140 < lmap3.hei) {
                            if (var137 >= 0 && var137 < lmap3.wid && var140 >= 0 && var140 < lmap3.hei) {
                                if (lmap3.collisions[var137 + var140 * lmap3.wid] & 8 != 0) {
                                    if (var137 < 0 || var137 >= lmap3.wid || var140 + 1 < 0 || var140 + 1 >= lmap3.hei || lmap3.collisions[var137 + (var140 + 1) * lmap3.wid] & 1 != 0) {
                                        var55 = var137 >= 0 && var137 < lmap3.wid && var140 - 1 >= 0 && var140 - 1 < lmap3.hei && lmap3.collisions[var137 + (var140 - 1) * lmap3.wid] & 512 != 0;
                                    } else {
                                        var55 = true;
                                    }
                                } else {
                                    var55 = false;
                                }
                            } else {
                                var55 = false;
                            }
                        } else {
                            var55 = false;
                        }
                        hasRoof = !var55;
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
                rng2 = this.rng;
                var200 = rect.wid - 1;
                var203 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var203;
                n = 2 + ((Std.int(var203) & 1073741823) : Int) % ((var200 - 2 + 1) : Int);
                var14 = rect.wid * 24;
                var37 = n + 1;
                dx = var14 / var37;
                var37 = rect.hei;
                var37 *= 0.5;
                var37 *= 24.0;
                var59 = n + 1;
                dy = var37 / var59;
                var225 = ([] : Array<Int>);
                for (i in 0...n) {
                    rng3 = this.rng;
                    var59 = rng3.seed;
                    var59 = rng3.seed * 16807.0;
                    var59 %= 2147483647.0;
                    rng3.seed = var59;
                    var60 = i + 1;
                    var60 *= dy;
                    var60 += ((Std.int(var59) & 1073741823) : Int) % 10007 / 10007.0 * 24.0;
                    var225.push(Std.int(var60) + 2);
                }
                heights = var225;
                Lib.shuffleArray((cast heights : Array<Dynamic>), this.rng.random);
                for (i in 0...n) {
                    var59 = rect.x * 24;
                    var59 += dx * (i + 1);
                    px = Std.int(var59);
                    this.addSuspendedCage(px, rect.y * 24, cast(heights.pop(), Int));
                }
            }
        }
        selector = new Selector(8, 262168, Compare.Equal, null, null);
        rects = this.lmap.parser.getCoveringRectangles(selector, SplitMode.Vertical);
        var var66: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var48 in rects) {
            if (var48.hei >= 4 && var48.hei <= 15 && var48.wid >= 3) {
                var66.push(var48);
            }
        }
        for (rect in var66) {
            rectX = rect.x;
            var14 = rect.wid;
            var14 *= 0.5;
            px1 = (rectX + var14) * 24.0;
            var288 = rect.y;
            var288 = rect.y * 24;
            t = this.level.slib.getTileRandom("topPillarSwamp", 0.5, cast 0, this.rng.random, null);
            var60 = var288;
            super.addPixelTile(this.groupBackWallProps, t, px1, var60, 262144, null, null, null, null, null);
            i1 = 1;
            rectHei = rect.hei;
            while (i1 < rectHei) {
                i1++;
                py = var288 + 24;
                t = this.level.slib.getTileRandom("pillarSwamp", 0.5, cast 0, this.rng.random, null);
                super.addPixelTile(this.groupBackWallProps, t, px1, py, 262144, null, null, null, null, null);
            }
        }
    }

    public override function renderFloorStamps(): Void {
        super.addCeilingStamps("stampCeiling", null, null);
        super.addFloorStamps("floorStamp", null, null);
    }

    public override function update(): Void {
        var var58: CdInst;
        var var71: Int;
        var var23: Int;
        var delayer2: Delayer;
        var var113: (Void -> Void);
        var var116: Float;
        if (!this.cd.fastCheck.exists(675282944)) {
            var cd2: Cooldown = this.cd;
            var var39: Float = Math.ffloor(Math.POSITIVE_INFINITY * this.cd.baseFps * 1000.0) / 1000.0;
            var var13: CdInst = cd2._getCdObject(675282944);
            if (var13 == null || var39 >= var13.frames || !false) {
                if (var39 <= 0.0) {
                    if (var13 != null) {
                        cd2.cdList.remove(var13);
                        var13.frames = 0.0;
                        var13.cb = null;
                        cd2.fastCheck.remove(var13.k);
                    }
                } else {
                    cd2.fastCheck.set(675282944, true);
                    if (var13 != null) {
                        var13.frames = var39;
                    } else {
                        cd2.cdList.push(new CdInst(675282944, var39));
                    }
                }
                if (null != null) {
                    if (var39 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var58 = cd2._getCdObject(675282944);
                        if (var58 == null) {
                            throw 'cannot bind onComplete(${675282944}): cooldown ${675282944} isn\'t running';
                        }
                        var58.cb = null;
                    }
                }
            }
            var var70: Bool = tool.DLC.installMaskCacheDirty;
            if (var70) {
                var71 = 0;
                var23 = 1;
                for (var29 in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(var29))) {
                        var71 = var71 | var23;
                    }
                    var23 = var23 << 1;
                }
                tool.DLC.installMask = var71;
                var70 = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            var var82: Int = Type.enumIndex(tool.DLCId.BadSeed);
            switch (var82) {
                case 0:
                    var70 = tool.DLC.installMask & 1 != 0;
                case 1:
                    var70 = tool.DLC.installMask & 2 != 0;
                case 2:
                    var70 = tool.DLC.installMask & 4 != 0;
                case 3:
                    var70 = tool.DLC.installMask & 8 != 0;
                case 4:
                    var70 = tool.DLC.installMask & 16 != 0;
            }
            if (!var70) {
                delayer2 = this.delayer;
                var113 = function() {
        var var2: Bool = tool.DLC.installMaskCacheDirty;
        if (var2) {
            var var4: Int = 0;
            var var5: Int = 1;
            for (var12 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var12))) {
                    var4 = var4 | var5;
                }
                var5 = var5 << 1;
            }
            tool.DLC.installMask = var4;
            var2 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var24: Int = Type.enumIndex(tool.DLCId.BadSeed);
        switch (var24) {
            case 0:
                var2 = tool.DLC.installMask & 1 != 0;
            case 1:
                var2 = tool.DLC.installMask & 2 != 0;
            case 2:
                var2 = tool.DLC.installMask & 4 != 0;
            case 3:
                var2 = tool.DLC.installMask & 8 != 0;
            case 4:
                var2 = tool.DLC.installMask & 16 != 0;
        }
        if (!var2) {
            this.spawnPirates();
        }
    };
                if (null == null) {
                    var116 = Math.random();
                } else {
                    var116 = (null : () -> Dynamic)();
                }
                delayer2.addS(null, var113, 10.0 + 10.0 * var116);
            }
        }
        super.update();
    }

    public override function postUpdate(): Void {
        var var56: Float;
        var x: Float;
        var y: Float;
        var insectHbe: HSpriteBE;
        var levelViewport: Viewport;
        var var18: Bool;
        var levelViewport3: Viewport;
        var var22: Bool;
        var prev: Pkg_level_disp_Swamp_Zone;
        var next: Pkg_level_disp_Swamp_Zone;
        var shader_ReflectY__: Float;
        var levelScroller: LightedLayers;
        var reflectFarY2: Float;
        var levelViewport4: Viewport;
        var wid2: Int;
        var levelViewport2: Viewport;
        var var248: Bool;
        var var266: Bool;
        var var292: CdInst;
        var levelFx: Fx;
        var lmapInfos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var props2: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var eBmp: h2d.Bitmap;
        var eBmp2: h2d.Bitmap;
        var var346: Float;
        var eBmp3: h2d.Bitmap;
        var var356: Float;
        super.postUpdate();
        for (insect in this.flyingInsects) {
            insect.hbe.visible = false;
            var56 = insect.cd - 1.0;
            insect.cd = var56;
            if (var56 > 0.0) {
                continue;
            }
            if (insect.cd == 0.0) {
                this.resetInsect(insect);
            }
            insect.hbe.visible = true;
            insect.dy = Math.sin(Math.PI * insect.cd / 100.0) * 0.5;
            x = insect.hbe.x + insect.dx * this.tmod;
            y = insect.hbe.y + insect.dy * this.tmod;
            insectHbe = insect.hbe;
            insectHbe.x = x;
            insectHbe.y = y;
            if (insect.dx > 0.0) {
                levelViewport = this.level.viewport;
                var18 = x > levelViewport.realX + levelViewport.wid * 0.5 + 50.0;
            } else {
                var18 = false;
            }
            if (!var18) {
                if (insect.dx < 0.0) {
                    levelViewport3 = this.level.viewport;
                    var22 = x < levelViewport3.realX - levelViewport3.wid * 0.5 - 50.0;
                } else {
                    var22 = false;
                }
            } else {
                var22 = true;
            }
            if (var22) {
                insect.cd = 50 + Std.random(351);
            }
        }
        if (this.waterZones.length <= 0) {
            return;
        }
        var i: Int = 0;
        var oldReflect: Float = this.level.scroller.reflectFarY;
        while (i < this.waterZones.length) {
            if (i > 0) {
                prev = this.waterZones[i - 1];
            } else {
                prev = null;
            }
            var zone: Pkg_level_disp_Swamp_Zone = this.waterZones[i];
            if (i < this.waterZones.length - 1) {
                next = this.waterZones[i + 1];
            } else {
                next = null;
            }
            x = this.level.viewport.x;
            y = this.level.viewport.y;
            i++;
            if (prev != null && !(x >= zone.left * 24 - (zone.left * 24 - prev.right * 24) / 2.0) || next != null && !(x < next.left * 24 - (next.left * 24 - zone.right * 24) / 2.0)) {
                continue;
            }
            this.level.scroller.reflectFarY = zone.waterLevel * 24;
            this.level.scroller.reflectedDefaultY = zone.waterLevel * 24;
            this.level.scroller.reflectNearY = zone.waterLevel * 24 + zone.depth * 24;
            for (p in this.toUpdate) {
                p.posChanged = true;
                p.x = 0.0;
                p.posChanged = true;
                p.y = zone.waterLevel * 24 - this.lowerWaterLevel;
            }
            break;
        }
        for (shader_ in this.reflectedShaders) {
            shader_ReflectY__ = shader_.reflectY__;
            levelScroller = this.level.scroller;
            reflectFarY2 = levelScroller.reflectFarY;
            shader_.reflectY__ = shader_ReflectY__ + (levelScroller.reflectFarY - oldReflect);
        }
        this.lmap.viewportRect.yMax = 99999;
        var waterZonesLength: Int = this.waterZones.length;
        for (i in 0...waterZonesLength) {
            levelViewport4 = this.level.viewport;
            wid2 = levelViewport4.wid;
            if (levelViewport4.realX - levelViewport4.wid * 0.5 >= this.waterZones[i].left * 24) {
                levelViewport2 = this.level.viewport;
                var248 = levelViewport2.realX + levelViewport2.wid * 0.5 <= this.waterZones[i].right * 24;
            } else {
                var248 = false;
            }
            if (var248) {
                this.lmap.viewportRect.yMax = Math.floor(this.level.scroller.reflectNearY / 24.0);
            }
        }
        var i1: Int = 0;
        var cd2: Cooldown = this.cd;
        var var263: Float = (0.6 + Math.random() * 0.30000000000000004) * this.cd.baseFps;
        if (cd2.fastCheck.exists(679477248)) {
            var266 = true;
        } else {
            var var271: Float = Math.ffloor(var263 * 1000.0) / 1000.0;
            var var39: CdInst = cd2._getCdObject(679477248);
            if (var39 == null || var271 >= var39.frames || !false) {
                if (var271 <= 0.0) {
                    if (var39 != null) {
                        cd2.cdList.remove(var39);
                        var39.frames = 0.0;
                        var39.cb = null;
                        cd2.fastCheck.remove(var39.k);
                    }
                } else {
                    cd2.fastCheck.set(679477248, true);
                    if (var39 != null) {
                        var39.frames = var271;
                    } else {
                        cd2.cdList.push(new CdInst(679477248, var271));
                    }
                }
                if (null != null) {
                    if (var271 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var292 = cd2._getCdObject(679477248);
                        if (var292 == null) {
                            throw 'cannot bind onComplete(${679477248}): cooldown ${679477248} isn\'t running';
                        }
                        var292.cb = null;
                    }
                }
            }
            var266 = false;
        }
        if (!var266) {
            for (p1 in this.insectPoints) {
                levelFx = this.level.fx;
                lmapInfos = this.lmap.infos;
                props2 = lmapInfos.props;
                levelFx.swampInsects(p1.x, p1.y, cast(lmapInfos.props.propsInnerGlow, Int));
            }
        }
        i1 = 0;
        if (this.waters != null) {
            for (e in this.waters) {
                eBmp = e.bmp;
                eBmp.posChanged = true;
                eBmp.x = this.waterX + 1.0;
                eBmp.posChanged = true;
                eBmp.y = this.waterY + 24.0;
                e.bmp.tile.setPosition(0, Std.int(e.off + this.ftime * -e.spd));
                eBmp2 = e.bmp;
                var346 = Math.cos(e.off + this.ftime * 0.1);
                eBmp2.posChanged = true;
                eBmp2.scaleX = 1.0 + 0.18 * var346;
                eBmp3 = e.bmp;
                var356 = Math.atan2(this.waterSurfaceY - this.waterY, 2.0);
                eBmp3.posChanged = true;
                eBmp3.rotation = -1.57 + var356;
                i1++;
            }
        }
    }

    public override function parallaxHFill(p: ParallaxGroup, tiles: Array<Dynamic>, inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, rng: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void), y: Float = 0.0, randomAdditionalTile: h2d.Tile): Void {
        var var14: String;
        if (inf.name == "TreeE") {
            var14 = null;
        } else {
            var14 = inf.tileName;
        }
        this.parallaxVFillName = var14;
        super.parallaxHFill(p, cast tiles, inf, rng, onAdd, this.lowerWaterLevel, null);
    }

    public override function getParallaxOnAddCallback(p: ParallaxGroup, tiles: Array<Dynamic>, inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): ((Float, Null<Float>, Int) -> Void) {
        var var6: ((Float, Null<Float>, Int) -> Void);
        var var4: ((Float, Float, Int) -> Void) = (function(__a0: Float, __a1: Float, __a2: Int): Void { __anon_33361(p, cast tiles, inf, this, __a0, __a1, __a2); });
        var6 = var4;
        return var6;
    }

    public override function initCloudShader(): Void {
        super.initCloudShader();
        this.cloudShader.speed__ = 0.033;
        this.cloudShader.contrib__ = 0.75;
        var cloudShader2: Foggy = this.cloudShader;
        cloudShader2.constModified = true;
        cloudShader2.mode__ = 2;
        this.cloudShader.alpha__ = 0.5;
    }

    public override function onAddParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, p: Parallax, pg: ParallaxGroup): Void {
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
        var var17: Int;
        var var37: Bool;
        var lmap2: LevelMap = this.lmap;
        if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
            var17 = lmap2.decoGrid[cx + cy * lmap2.wid];
        } else {
            var17 = 0;
        }
        var ref: Int = var17 & 268452032;
        if (ref == 64) {
            var lmap3: LevelMap = this.lmap;
            var37 = !(cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei && lmap3.collisions[cx + cy * lmap3.wid] & 64 != 0);
        } else {
            var37 = false;
        }
        return var37 || ref == 192;
    }

    public override function updateBiomeFx(): Void {
        var var11: Bool;
        var var100: CdInst;
        var z: Float;
        var var54: Bool;
        var var253: CdInst;
        var i: Int;
        var levelViewport2: Viewport;
        var wid2: Int;
        var var278: Float;
        var levelViewport3: Viewport;
        var realX2: Float;
        var wid3: Int;
        var wid4: Float;
        var var291: Float;
        var x: Float;
        var levelScroller: LightedLayers;
        var reflectFarY2: Float;
        var var295: Float;
        var levelScroller2: LightedLayers;
        var reflectNearY2: Float;
        var var300: Float;
        var var303: Float;
        var y: Float;
        var levelViewport4: Viewport;
        var x2: Float;
        var var307: Float;
        var var309: Float;
        var wid5: Int;
        var var316: Float;
        var var58: Bool;
        var var334: Bool;
        var var364: CdInst;
        var var61: Bool;
        var var403: Int;
        var var406: Int;
        var var410: Int;
        var levelViewport6: Viewport;
        var wid6: Int;
        var cx: Int;
        var levelScroller3: LightedLayers;
        var reflectFarY3: Float;
        var cy: Int;
        var lmap2: LevelMap;
        var lmap3: LevelMap;
        var var463: Bool;
        var lmap4: LevelMap;
        var var483: Bool;
        var var502: Bool;
        var var532: CdInst;
        var levelViewport7: Viewport;
        var x3: Float;
        var var557: Float;
        var var559: Float;
        var wid7: Int;
        var var567: Float;
        var var576: Bool;
        super.updateBiomeFx();
        var cd2: Cooldown = this.cd;
        var var77: Float = (0.5 + Math.random() * 0.4) * this.cd.baseFps;
        if (cd2.fastCheck.exists(683671552)) {
            var11 = true;
        } else {
            var var81: Float = Math.ffloor(var77 * 1000.0) / 1000.0;
            var var14: CdInst = cd2._getCdObject(683671552);
            if (var14 == null || var81 >= var14.frames || !false) {
                if (var81 <= 0.0) {
                    if (var14 != null) {
                        cd2.cdList.remove(var14);
                        var14.frames = 0.0;
                        var14.cb = null;
                        cd2.fastCheck.remove(var14.k);
                    }
                } else {
                    cd2.fastCheck.set(683671552, true);
                    if (var14 != null) {
                        var14.frames = var81;
                    } else {
                        cd2.cdList.push(new CdInst(683671552, var81));
                    }
                }
                if (null != null) {
                    if (var81 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var100 = cd2._getCdObject(683671552);
                        if (var100 == null) {
                            throw 'cannot bind onComplete(${683671552}): cooldown ${683671552} isn\'t running';
                        }
                        var100.cb = null;
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            var var113: Int = this.swampSeq + 1;
            this.swampSeq = var113;
            if (var113 % 2 == 0) {
                z = 0.3 + Math.random() * 0.2;
            } else {
                z = 0.1 + Math.random() * 0.1;
            }
            var levelFx: Fx = this.level.fx;
            var var26: Null<Float> = cast 24;
            if (var26 == null) {
                var26 = 200.0;
            }
            var viewport2: Viewport = levelFx.viewport;
            var var133: Float = viewport2.realX - viewport2.wid * 0.5 - cast(var26, Float);
            var viewport3: Viewport = levelFx.viewport;
            var var140: Float = viewport3.realX + viewport3.wid * 0.5 + cast(var26, Float);
            var px: Float = var133 + Math.random() * (var140 - var133) + levelFx.viewport.dx * 65.0;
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
        var var220: Float = 0.1 * this.cd.baseFps;
        if (cd3.fastCheck.exists(687865856)) {
            var54 = true;
        } else {
            var var229: Float = Math.ffloor(var220 * 1000.0) / 1000.0;
            var var232: CdInst = cd3._getCdObject(687865856);
            if (var232 == null || var229 >= var232.frames || !false) {
                if (var229 <= 0.0) {
                    if (var232 != null) {
                        cd3.cdList.remove(var232);
                        var232.frames = 0.0;
                        var232.cb = null;
                        cd3.fastCheck.remove(var232.k);
                    }
                } else {
                    cd3.fastCheck.set(687865856, true);
                    if (var232 != null) {
                        var232.frames = var229;
                    } else {
                        cd3.cdList.push(new CdInst(687865856, var229));
                    }
                }
                if (null != null) {
                    if (var229 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var253 = cd3._getCdObject(687865856);
                        if (var253 == null) {
                            throw 'cannot bind onComplete(${687865856}): cooldown ${687865856} isn\'t running';
                        }
                        var253.cb = null;
                    }
                }
            }
            var54 = false;
        }
        if (!var54) {
            i = 0;
            while (i < 10) {
                i++;
                levelViewport2 = this.level.viewport;
                wid2 = levelViewport2.wid;
                var278 = levelViewport2.realX - levelViewport2.wid * 0.5 - 300.0;
                levelViewport3 = this.level.viewport;
                realX2 = levelViewport3.realX;
                wid3 = levelViewport3.wid;
                wid4 = levelViewport3.wid;
                var291 = Math.random() * (realX2 + wid4 * 0.5 + 300.0 - var278);
                x = var278 + var291;
                levelScroller = this.level.scroller;
                reflectFarY2 = levelScroller.reflectFarY;
                var295 = levelScroller.reflectFarY - 24.0;
                levelScroller2 = this.level.scroller;
                reflectNearY2 = levelScroller2.reflectNearY;
                var300 = levelScroller2.reflectNearY - 10.0;
                var303 = Math.random() * (var300 - var295);
                y = var295 + var303;
                levelViewport4 = this.level.viewport;
                x2 = levelViewport4.x;
                var307 = x - levelViewport4.x;
                var309 = (var307 < 0.0 ? -var307 : var307);
                wid5 = levelViewport4.wid;
                if ((levelViewport4.wid >> 1) + 240 >= var309) {
                    var316 = y - levelViewport4.y;
                    var58 = (var316 < 0.0 ? -var316 : var316) <= ((levelViewport4.hei >> 1) + 240 : Float);
                } else {
                    var58 = false;
                }
                if (var58) {
                    this.level.fx.swampInsects(x, y, 0);
                }
            }
        }
        var cd4: Cooldown = this.cd;
        var var330: Float = 0.2 * this.cd.baseFps;
        if (cd4.fastCheck.exists(692060160)) {
            var334 = true;
        } else {
            var var340: Float = Math.ffloor(var330 * 1000.0) / 1000.0;
            var var343: CdInst = cd4._getCdObject(692060160);
            if (var343 == null || var340 >= var343.frames || !false) {
                if (var340 <= 0.0) {
                    if (var343 != null) {
                        cd4.cdList.remove(var343);
                        var343.frames = 0.0;
                        var343.cb = null;
                        cd4.fastCheck.remove(var343.k);
                    }
                } else {
                    cd4.fastCheck.set(692060160, true);
                    if (var343 != null) {
                        var343.frames = var340;
                    } else {
                        cd4.cdList.push(new CdInst(692060160, var340));
                    }
                }
                if (null != null) {
                    if (var340 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var364 = cd4._getCdObject(692060160);
                        if (var364 == null) {
                            throw 'cannot bind onComplete(${692060160}): cooldown ${692060160} isn\'t running';
                        }
                        var364.cb = null;
                    }
                }
            }
            var334 = false;
        }
        if (!var334) {
            var levelViewport5: Viewport = this.level.viewport;
            var61 = this.level.scroller.reflectFarY - 300.0 <= levelViewport5.realY + levelViewport5.hei * 0.5;
        } else {
            var61 = false;
        }
        if (var61) {
            var var399: Float = this.level.viewport.wid / 24.0;
            if (var399 > 0.0) {
                var403 = Std.int(var399 + 0.5);
                var406 = (var403 < var399 ? var403 + 1 : var403);
            } else {
                if (var399 < 0.0) {
                    var410 = Std.int(var399 - 0.5);
                    var406 = (var410 < var399 ? var410 + 1 : var410);
                } else {
                    var406 = 0;
                }
            }
            for (i in 0...var406) {
                levelViewport6 = this.level.viewport;
                wid6 = levelViewport6.wid;
                cx = Std.int((levelViewport6.realX - levelViewport6.wid * 0.5) / 24.0) + i;
                levelScroller3 = this.level.scroller;
                reflectFarY3 = levelScroller3.reflectFarY;
                cy = Std.int(levelScroller3.reflectFarY / 24.0) - 1;
                lmap2 = this.lmap;
                if (!(cx < 0 || cx >= lmap2.wid || cy < 0 || cy >= lmap2.hei || lmap2.collisions[cx + cy * lmap2.wid] & 225 == 1)) {
                    lmap3 = this.lmap;
                    var463 = !(cx - 1 < 0 || cx - 1 >= lmap3.wid || cy < 0 || cy >= lmap3.hei || lmap3.collisions[cx - 1 + cy * lmap3.wid] & 225 == 1);
                } else {
                    var463 = false;
                }
                if (var463) {
                    lmap4 = this.lmap;
                    var483 = !(cx + 1 < 0 || cx + 1 >= lmap4.wid || cy < 0 || cy >= lmap4.hei || lmap4.collisions[cx + 1 + cy * lmap4.wid] & 225 == 1);
                } else {
                    var483 = false;
                }
                if (var483) {
                    this.level.fx.dispSwamp((cx + 0.5) * 24.0, cy * 24, this.sbDisplaceFx);
                }
            }
        }
        var cd5: Cooldown = this.cd;
        var var498: Float = 0.5 * this.cd.baseFps;
        if (cd5.fastCheck.exists(696254464)) {
            var502 = true;
        } else {
            var var508: Float = Math.ffloor(var498 * 1000.0) / 1000.0;
            var var511: CdInst = cd5._getCdObject(696254464);
            if (var511 == null || var508 >= var511.frames || !false) {
                if (var508 <= 0.0) {
                    if (var511 != null) {
                        cd5.cdList.remove(var511);
                        var511.frames = 0.0;
                        var511.cb = null;
                        cd5.fastCheck.remove(var511.k);
                    }
                } else {
                    cd5.fastCheck.set(696254464, true);
                    if (var511 != null) {
                        var511.frames = var508;
                    } else {
                        cd5.cdList.push(new CdInst(696254464, var508));
                    }
                }
                if (null != null) {
                    if (var508 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var532 = cd5._getCdObject(696254464);
                        if (var532 == null) {
                            throw 'cannot bind onComplete(${696254464}): cooldown ${696254464} isn\'t running';
                        }
                        var532.cb = null;
                    }
                }
            }
            var502 = false;
        }
        if (!var502) {
            for (meat in this.meatFlies) {
                x = meat.x;
                y = meat.y;
                levelViewport7 = this.level.viewport;
                x3 = levelViewport7.x;
                var557 = x - levelViewport7.x;
                var559 = (var557 < 0.0 ? -var557 : var557);
                wid7 = levelViewport7.wid;
                if ((levelViewport7.wid >> 1) + 240 >= var559) {
                    var567 = y - levelViewport7.y;
                    var576 = (var567 < 0.0 ? -var567 : var567) <= ((levelViewport7.hei >> 1) + 240 : Float);
                } else {
                    var576 = false;
                }
                if (var576) {
                    this.level.fx.swampInsects(x, y, 0);
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxTick);
        var sbPollenFx2: HSpriteBatch = this.sbPollenFx;
        if (sbPollenFx2 != null && sbPollenFx2.parent != null) {
            sbPollenFx2.parent.removeChild(sbPollenFx2);
        }
        var sbWaterFx2: HSpriteBatch = this.sbWaterFx;
        if (sbWaterFx2 != null && sbWaterFx2.parent != null) {
            sbWaterFx2.parent.removeChild(sbWaterFx2);
        }
        var sbDisplaceFx2: HSpriteBatch = this.sbDisplaceFx;
        if (sbDisplaceFx2 != null && sbDisplaceFx2.parent != null) {
            sbDisplaceFx2.parent.removeChild(sbDisplaceFx2);
        }
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        var var9: String = "";
        var var15: LibGroup;
        var f: Int;
        var realWid2: Float;
        var t: h2d.Tile = cast null;
        switch (type) {
            case TopLeft:
                var9 = "topLeft";
            case TopRight:
                var9 = "topRight";
            case BotRight:
                var9 = "botRight";
            case BotLeft:
                var9 = "botLeft";
        }
        var tname: String = "blackBeam_" + var9;
        var levelSlib: SpriteLib = this.level.slib;
        if (tname == null) {
            var15 = levelSlib.currentGroup;
        } else {
            var15 = levelSlib.groups.get(tname);
        }
        var frames: Array<FrameData> = cast var15.frames;
        var validFrames: Array<Int> = ([] : Array<Int>);
        var width: Float = wid * 24;
        var height: Float = hei * 24;
        var framesLength: Int = frames.length;
        for (f in 0...framesLength) {
            realWid2 = frames[f].realWid;
            if (width >= realWid2) {
                if (height >= frames[f].realHei) {
                    validFrames.push(f);
                }
            }
        }
        if (validFrames.length == 0) {
            return;
        }
        var random2: Int = Std.random(validFrames.length - 1 + 1);
        if ((random2 : UInt) >= (validFrames.length : UInt)) {
            f = 0;
        } else {
            f = validFrames[random2];
        }
        switch (type) {
            case TopLeft:
                t = this.level.slib.getTile(tname, f, (null : libs.heaps.slib.TileFlipMode));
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
        var tile: h2d.Tile;
        var var70: Int;
        var tileHeight: Int;
        var g: h2d.Bitmap;
        var var86: Float;
        var tileHeight2: Int;
        var levelFx: Fx;
        var e: Emitter;
        var emitters2: Array<Emitter>;
        var var36: Null<Float>;
        var var40: Null<Float>;
        var levelFx2: Fx;
        var e1: Emitter;
        var emitters3: Array<Emitter>;
        var var45: Null<Float>;
        var var47: Null<Float>;
        var levelFx3: Fx;
        var e2: Emitter;
        var emitters4: Array<Emitter>;
        var var51: Null<Float>;
        var var52: Null<Float>;
        var w: Water = new Water(null);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Wrap.Repeat);
        w.shader.normal__ = t;
        var wShader: SSReflection = w.shader;
        wShader.constModified = true;
        wShader.applyNoiseOnOriginalColor__ = true;
        this.level.scroller.hasReflectBg = false;
        this.level.scroller.addChildAt(w, Const.DP_FOREGROUND_BG);
        for (zone in this.waterZones) {
            tile = (cast hxd.Res.get_loader().loadCache("textures/swampWaterGradient.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
            var70 = Math.ceil(((zone.right : Int) - (zone.left : Int)) * 24);
            tileHeight = tile.height;
            tile.setSize(var70, tile.height);
            g = new h2d.Bitmap(tile, w);
            g.posChanged = true;
            g.x = (zone.left : Int) * 24;
            g.posChanged = true;
            g.y = (zone.waterLevel : Int) * 24;
            g.posChanged = true;
            var86 = (zone.depth : Int) * 24;
            tileHeight2 = tile.height;
            g.scaleY = var86 / tile.height;
            g.set_tileWrap(true);
            g.blendMode = h2d.BlendMode.None;
            (cast g.addShader(w.shader) : SSReflection);
            levelFx = this.level.fx;
            e = new Emitter("waterWave", 60);
            if (null != null) {
                e.x = cast(null, Float);
            }
            if (null != null) {
                e.y = cast(null, Float);
            }
            if (null != null) {
                e.tickS = cast(null, Float);
            }
            e.padding = 100;
            emitters2 = cast levelFx.emitters;
            levelFx.emitters.push(e);
            e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
            var36 = (((zone.right : Int) - (zone.left : Int)) * 24 : Float);
            var40 = ((zone.depth : Int) * 24 : Float);
            e.x = (zone.left : Int) * 24;
            e.y = (zone.waterLevel : Int) * 24;
            if (var36 != null) {
                e.wid = cast(var36, Float);
            }
            if (var40 != null) {
                e.hei = cast(var40, Float);
            }
            if (var40 == null && var36 != null) {
                e.hei = cast(var36, Float);
            }
            e.tickS = 0.25;
            e.onUpdate = () -> {
        var i: Int = 0;
        while (i < 15) {
            i++;
            var var5: Emitter = e;
            var x2: Float = var5.x;
            var var17: Float = var5.x - 100.0;
            var x3: Float = e.x;
            var var20: Emitter = e;
            var wid2: Float = var20.wid;
            var emitters2: Float = x3 + var20.wid;
            var var26: Float = Math.random() * (emitters2 - 1.0 + 100.0 - var17);
            var x: Float = var17 + var26;
            var y2: Float = e.y;
            var y3: Float = e.y;
            var levelFx: Emitter = e;
            var hei2: Float = levelFx.hei;
            var var32: Float = y3 + levelFx.hei;
            var var35: Float = Math.random() * (var32 - 1.0 - y2);
            var y: Float = y2 + var35;
            var var36: Emitter = e;
            var y4: Float = var36.y;
            var var38: Float = y - var36.y;
            var var39: Emitter = e;
            var hei3: Float = var39.hei;
            var z: Float = var38 / var39.hei;
            var var15: Swamp = this;
            var level2: pr.Level = var15.level;
            var15.level.fx.waterWave(this.sbWaterFx, x, y, z);
        }
        return;
    };
            levelFx2 = this.level.fx;
            e1 = new Emitter("waterHalo", 60);
            if (null != null) {
                e1.x = cast(null, Float);
            }
            if (null != null) {
                e1.y = cast(null, Float);
            }
            if (null != null) {
                e1.tickS = cast(null, Float);
            }
            e1.padding = 100;
            emitters3 = cast levelFx2.emitters;
            levelFx2.emitters.push(e1);
            e1.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx2.viewport;
        var x2: Float = e1.x;
        var y2: Float = e1.y;
        var padding2: Int = e1.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e1.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e1.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
            var45 = (((zone.right : Int) - (zone.left : Int)) * 24 : Float);
            var47 = ((zone.depth : Int) * 24 : Float);
            e1.x = (zone.left : Int) * 24;
            e1.y = (zone.waterLevel : Int) * 24;
            if (var45 != null) {
                e1.wid = cast(var45, Float);
            }
            if (var47 != null) {
                e1.hei = cast(var47, Float);
            }
            if (var47 == null && var45 != null) {
                e1.hei = cast(var45, Float);
            }
            e1.tickS = 0.25;
            e1.onUpdate = () -> {
        var var16: Float = e1.x - 100.0;
        var var20: Float = e1.x + e1.wid;
        var x: Float = var16 + Math.random() * (var20 - 1.0 + 100.0 - var16);
        var y2: Float = e1.y;
        var levelFx: Float = e1.y + e1.hei;
        var y: Float = y2 + Math.random() * (levelFx - 1.0 - y2);
        var z: Float = (y - e1.y) / e1.hei;
        this.level.fx.waterHalo(this.sbWaterFx, x, y, z, null);
        return;
    };
            levelFx3 = this.level.fx;
            e2 = new Emitter("bubbles", 60);
            if (null != null) {
                e2.x = cast(null, Float);
            }
            if (null != null) {
                e2.y = cast(null, Float);
            }
            if (null != null) {
                e2.tickS = cast(null, Float);
            }
            e2.padding = 100;
            emitters4 = cast levelFx3.emitters;
            levelFx3.emitters.push(e2);
            e2.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx3.viewport;
        var x2: Float = e2.x;
        var y2: Float = e2.y;
        var padding2: Int = e2.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e2.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e2.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
            var51 = (((zone.right : Int) - (zone.left : Int)) * 24 : Float);
            var52 = ((zone.depth : Int) * 24 : Float);
            e2.x = (zone.left : Int) * 24;
            e2.y = (zone.waterLevel : Int) * 24;
            if (var51 != null) {
                e2.wid = cast(var51, Float);
            }
            if (var52 != null) {
                e2.hei = cast(var52, Float);
            }
            if (var52 == null && var51 != null) {
                e2.hei = cast(var51, Float);
            }
            e2.tickS = 0.05;
            e2.onUpdate = () -> {
        var var17: Float = e2.x - 100.0;
        var emitters2: Float = e2.x + e2.wid;
        var x: Float = var17 + Math.random() * (emitters2 - 1.0 + 100.0 - var17);
        var y2: Float = e2.y;
        var var32: Float = e2.y + e2.hei;
        var y: Float = y2 + Math.random() * (var32 - 1.0 - y2);
        var z: Float = (y - e2.y) / e2.hei;
        this.level.fx.waterBubbles(this.sbWaterFx, x, y, z, 16768299);
        return;
    };
        }
    }

    public function renderBackground(): Void {
        var levelSlib: SpriteLib;
        var tiles: Array<h2d.Tile>;
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: Dynamic;
        var var26: LibGroup;
        var l: ParallaxLayer;
        var left: Float;
        var var39: Float;
        var dir: Int;
        var i: Int;
        var tile: { var angleSize: Int; var tileName: String; };
        var dx: Int;
        var dy: Int;
        var px: Int;
        var py: Int;
        var xmin: Int;
        var ymin: Int;
        var xmax: Int;
        var ymax: Int;
        var xminIgnore: Int;
        var xmaxIgnore: Int;
        var yminIgnore: Int;
        var ymaxIgnore: Int;
        var lmap2: LevelMap;
        var wid2: Int;
        var var80: Int;
        var decoGrid2: Array<Int>;
        var rectWid: Int;
        var rectHei: Int;
        var mapSeed: Int;
        var var262: Float;
        var var93: Float;
        var perlin2: Float;
        var var271: Int;
        var var275: Int;
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var p: ParallaxBatch = super.createParallaxBatch(t, Const.DP_ROOM_WALLS);
        p.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p, "MainBackWalls");
        for (zone in this.waterZones) {
            levelSlib = this.level.slib;
            tiles = ([] : Array<h2d.Tile>);
            groups2 = levelSlib.groups;
            get2 = levelSlib.groups.get("floorTileParalax");
            var26 = get2;
            for (var113 in var26.anim) {
                tiles.push(this.level.slib.getTile("floorTileParalax", var113, 0.0, 0.5, null));
            }
            l = p.createLayer(0, 0.95, 1.0);
            left = (zone.left : Int) * 24;
            var39 = (zone.waterLevel : Int) * 24;
            var39 -= 48.0;
            l.hfill(tiles, var39, left, ((zone.right : Int) * 24 : Float), 1.0, this.rng.random, null);
        }
        this.createInsects(InsectType.Small, 5);
        if (this.waterZones.length > 0) {
            this.addWater();
        }
        var var137: hl.NativeArray<{ var angleSize: Int; var tileName: String; }> = new hl.NativeArray<{ var angleSize: Int; var tileName: String; }>(2);
        var137[0] = cast { tileName: "Swamp_convexBot_big", angleSize: 8 };
        var137[1] = cast { tileName: "Swamp_convexBot_medium", angleSize: 6 };
        var cornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = cast hl.types.ArrayObj.alloc(var137);
        var innerSel: Selector = new Selector(0, 72, Compare.NotEqual, 0, null);
        var outerSel: Selector = new Selector(0, 328, Compare.Equal, 64, null);
        var corners: Array<Corner> = this.lmap.parser.getCorners(innerSel, outerSel, true);
        for (c in corners) {
            if (c.type != CornerType.TopRight && c.type != CornerType.TopLeft) {
                dir = (c.type == CornerType.BotRight ? 1 : -1);
                i = 0;
                while (i < cornerTiles.length) {
                    if (c.wid >= cornerTiles[i].angleSize) {
                        if (c.hei >= cornerTiles[i].angleSize) {
                            break;
                        }
                    }
                    i++;
                }
                if (i >= cornerTiles.length) {
                    continue;
                }
                tile = cornerTiles[i + Std.random(cornerTiles.length - 1 - i + 1)];
                t = this.level.slib.getTileRandom(tile.tileName, cast 0, cast 0, this.rng.random, null);
                if (dir > 0) {
                    dx = -tile.angleSize;
                } else {
                    dx = tile.angleSize;
                }
                dy = -tile.angleSize;
                if (dir < 0) {
                    t.flipX();
                }
                px = (c.x + dx) * 24;
                py = (c.y + dy) * 24;
                xmin = Math.floor((px + t.dx) / 24.0);
                ymin = Math.floor((py + t.dy) / 24.0);
                xmax = Math.ceil((px + t.dx + t.width) / 24.0);
                ymax = Math.ceil((py + t.dy + t.height) / 24.0);
                if (dir > 0) {
                    xminIgnore = xmin;
                } else {
                    xminIgnore = xmax - tile.angleSize;
                }
                if (dir > 0) {
                    xmaxIgnore = xmin + tile.angleSize;
                } else {
                    xmaxIgnore = xmax;
                }
                yminIgnore = ymin;
                ymaxIgnore = ymin + tile.angleSize;
                for (cy in ymin...ymax) {
                    for (cx in xmin...xmax) {
                        if (cx >= xminIgnore && cx < xmaxIgnore && cy >= ymin && cy < ymaxIgnore) {
                            continue;
                        }
                        lmap2 = this.lmap;
                        wid2 = lmap2.wid;
                        var80 = cx + cy * lmap2.wid;
                        decoGrid2 = lmap2.decoGrid;
                        decoGrid2[var80] = decoGrid2[var80] | 2;
                    }
                }
                super.addPixelTile(this.groupFrontWalls, t, px, py, null, null, null, null, null, null);
            }
        }
        this.addWallDeco(3);
        this.addWallDeco(1);
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.5;
        var threshold: Float = 0.25;
        var selector: Selector = new Selector(64, 285475008, Compare.Equal, null, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(selector, SplitMode.MinRects);
        for (rect in rects) {
            rectWid = rect.wid;
            for (x in 0...rectWid) {
                rectHei = rect.hei;
                for (y in 0...rectHei) {
                    mapSeed = this.level.map.seed;
                    var262 = x * scale;
                    var93 = y;
                    var93 *= scale;
                    perlin2 = perlin.perlin(mapSeed, var262, var93, 4);
                    if ((perlin2 + 1.0) * 0.5 < threshold) {
                        var271 = (rect.x + x) * 24;
                        var275 = (rect.y + y) * 24;
                        t = this.level.slib.getTileRandom("wallStampBranch", cast 0, cast 0, this.rng.random, null);
                        super.addPixelTile(this.groupFrontWallProps, t, var271, var275, 262144, 262152, 64, null, null, null);
                    }
                }
            }
        }
    }

    public function addWallDeco(dir: Int): Void {
        var rmap: RandMap;
        var th: Float;
        var i: Int;
        var var29: Float;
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
                var29 = rmap.data[i];
                if (var29 >= th) {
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
        var var38: Float;
        var sx: Float;
        var l: ParallaxLayer;
        var var106: Int;
        var rng2: Rand;
        var var50: Null<Bool>;
        var var39: Float;
        var var55: Float;
        var var122: Int;
        var y: Float;
        var rng3: Rand;
        var seed2: Float;
        var var129: Float;
        var from: Int;
        var rng4: Rand;
        var seed3: Float;
        var var142: Float;
        var to: Int;
        var randMin: Int;
        var randMax: Int;
        var var166: Int;
        var reflected: Reflected;
        var var237: Int;
        var rng5: Rand;
        var seed4: Float;
        var var243: Float;
        var var250: Int;
        var rng6: Rand;
        var seed5: Float;
        var var258: Float;
        var var265: Int;
        var var268: Array<h2d.Tile>;
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var levelSlib: SpriteLib = this.level.slib;
        var var88: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var92 in (levelSlib.groups.get("waterJunk/waterJunk") : LibGroup).anim) {
            var88.push(this.level.slib.getTile("waterJunk/waterJunk", var92, 0.0, 1.0, null));
        }
        var waterJunk: Array<h2d.Tile> = var88;
        var nlayers: Int = 3;
        var p: ParallaxBatch = super.createParallaxBatch(t, Const.DP_FOREGROUND);
        p.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p, "MainFrontWalls");
        for (i in 0...nlayers) {
            var38 = i;
            var38 *= 0.1;
            sx = 1.0 + var38;
            l = p.createLayer(0, sx, 1.0);
            for (zone in this.waterZones) {
                var106 = (zone.waterLevel + 1 + i) * 24;
                rng2 = this.rng;
                var50 = true;
                if (var50 == null) {
                    var50 = false;
                }
                var38 = rng2.seed;
                var38 = rng2.seed * 16807.0;
                var38 %= 2147483647.0;
                rng2.seed = var38;
                var39 = ((Std.int(var38) & 1073741823) : Int) % 10007;
                var39 /= 10007.0;
                var39 *= 6.0;
                if (cast(var50, Bool)) {
                    var55 = rng2.seed;
                    var55 = rng2.seed * 16807.0;
                    var55 %= 2147483647.0;
                    rng2.seed = var55;
                    var122 = ((Std.int(var55) & 1073741823) : Int) % 2 * 2 - 1;
                } else {
                    var122 = 1;
                }
                var55 = var106;
                y = var55 + var39 * var122;
                rng3 = this.rng;
                seed2 = rng3.seed;
                var129 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var129;
                from = (3 + ((Std.int(var129) & 1073741823) : Int) % 5 + zone.left) * 24;
                rng4 = this.rng;
                seed3 = rng4.seed;
                var142 = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = var142;
                to = (((Std.int(var142) & 1073741823) : Int) % 5 + zone.right) * 24;
                randMin = -10;
                randMax = 150;
                l.hfillRand(waterJunk, y, (from : Float), (to : Float), randMin, randMax, this.rng.random);
            }
        }
        var levelSlib2: SpriteLib = this.level.slib;
        var var159: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var var160: Int = 0;
        var anim2: Array<Int> = (levelSlib2.groups.get("waterRock") : LibGroup).anim;
        while (var160 < anim2.length) {
            if ((var160 : UInt) >= (anim2.length : UInt)) {
                var166 = 0;
            } else {
                var166 = anim2[var160];
            }
            var160++;
            var159.push(this.level.slib.getTile("waterRock", var166, 0.0, 1.0, null));
        }
        var rocks: Array<h2d.Tile> = var159;
        var levelSlib3: SpriteLib = this.level.slib;
        var var69: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var186 in (levelSlib3.groups.get("boat") : LibGroup).anim) {
            var69.push(this.level.slib.getTile("boat", var186, 0.0, 1.0, null));
        }
        var rocksAndBoats: Array<h2d.Tile> = cast rocks.concat(var69);
        nlayers = 3;
        for (i in 0...nlayers) {
            p = super.createParallaxBatch(t, Const.DP_FOREGROUND);
            p.blendMode = h2d.BlendMode.None;
            reflected = new Reflected((this.waterZones[this.waterZones.length - 1].waterLevel + i + 1) * 24);
            (cast p.addShader(reflected) : Reflected);
            this.reflectedShaders.push(reflected);
            super.applyLayerConf(p, "MainFrontWalls");
            sx = 1.0 + i * 0.1;
            l = p.createLayer(0, sx, 1.0);
            for (zone in this.waterZones) {
                var237 = (zone.waterLevel + i + 1) * 24;
                rng5 = this.rng;
                seed4 = rng5.seed;
                var243 = (rng5.seed * 16807.0) % 2147483647.0;
                rng5.seed = var243;
                var250 = 3 + ((Std.int(var243) & 1073741823) : Int) % 5 + zone.left;
                rng6 = this.rng;
                seed5 = rng6.seed;
                var258 = (rng6.seed * 16807.0) % 2147483647.0;
                rng6.seed = var258;
                var265 = ((Std.int(var258) & 1073741823) : Int) % 5 + zone.right;
                if (i > 0) {
                    var268 = rocksAndBoats;
                } else {
                    var268 = rocks;
                }
                l.hfill(var268, var237 + 3, (var250 * 24 : Float), (var265 * 24 : Float), 0.1 * (nlayers - i) / (nlayers - 1), this.rng.random, null);
            }
        }
        this.createInsects(InsectType.Big, 1);
        this.createInsects(InsectType.Medium, 3);
    }

    public function initZones(): Void {
        var var21: ((Dynamic, Dynamic) -> Int);
        var cur: Pkg_level_disp_Swamp_Zone;
        var prev: Pkg_level_disp_Swamp_Zone;
        var lowerWaterLevel2: Float;
        var var1: Array<Pkg_level_disp_Swamp_Zone> = ([] : Array<Pkg_level_disp_Swamp_Zone>);
        for (r in this.lmap.rooms) {
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "ReflectWater") {
                    var1.push(new Pkg_level_disp_Swamp_Zone(r.x + m.cx, r.x + m.cx + m.width, r.y + m.cy, m.height));
                }
            }
        }
        this.waterZones = var1;
        var waterZones2: Array<Pkg_level_disp_Swamp_Zone> = cast this.waterZones;
        if (((z1, z2) -> z1.left - z2.left) == null) {
            var21 = null;
        } else {
            var21 = (z1, z2) -> z1.left - z2.left;
        }
        waterZones2.sort(var21);
        var i: Int = 1;
        while (i < this.waterZones.length) {
            cur = this.waterZones[i];
            prev = this.waterZones[i - 1];
            if (cur.waterLevel == prev.waterLevel && cur.left == prev.right - 1) {
                cur.left = prev.left;
                this.waterZones.remove(prev);
            } else {
                i++;
            }
        }
        for (zone in this.waterZones) {
            lowerWaterLevel2 = this.lowerWaterLevel;
            this.lowerWaterLevel = Math.max(lowerWaterLevel2, (zone.waterLevel : Int) * 24);
        }
        if (this.waterZones.length > 0) {
            this.level.scroller.reflectFarY = this.waterZones[i - 1].waterLevel * 24;
        }
    }

    public function addSuspendedCage(px: Int, py: Int, phei: Int): Void {
        var ymax: Int = py + phei;
        var rng2: Rand = this.rng;
        var var25: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var25;
        var level2: pr.Level = this.level;
        var var32: Float = ((Std.int(var25) & 1073741823) : Int) % 10007 / 10007.0 * 24.0;
        var cage: en.deco.SuspendedCage = new en.deco.SuspendedCage(level2, px + (-12.0 + var32), ymax, "chainTile", "chainBot", false, null);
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
        var var10: String = "";
        var var101: String;
        var group: String;
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            var10 = "Cannot access tile when there is multiple pages";
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(levelSlib.pages[0], null);
        hSpriteBatch.hasRotationScale = true;
        var levelScroller: LightedLayers = this.level.scroller;
        var var39: Int = Type.enumIndex(type);
        switch (var39) {
            case 0:
                var39 = Const.DP_FOREGROUND;
            case 1:
                var39 = Const.DP_FOREGROUND;
            case 2:
                var39 = Const.DP_BACKGROUND;
        }
        levelScroller.addChildAt(hSpriteBatch, var39);
        var i: Int = 0;
        while (i < count) {
            i++;
            switch (type) {
                case Big:
                    group = "insectBig";
                    var101 = group;
                case Medium:
                    group = "insectMedium";
                    var101 = group;
                case Small:
                    group = "insectSmall";
                    var101 = group;
                default:
                    var101 = var10;
            }
            var levelSlib2: SpriteLib = this.level.slib;
            if (hSpriteBatch.tile.isDisposed() && levelSlib2.pages.length == 1) {
                hSpriteBatch.tile.setTexture(levelSlib2.pages[0].innerTex);
            }
            var hbe: HSpriteBE = new HSpriteBE(hSpriteBatch, levelSlib2, var101, 0);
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
            var var68: AnimManager = hbe._animManager;
            var play2: AnimManager = hbe._animManager.play(var101, null, null);
            play2.loop(null);
            if (hbe._animManager == null) {
                hbe._animManager = new AnimManager(hbe);
                if (hbe.batch != null) {
                    hbe.batch.hasUpdate = true;
                }
                if (hbe.onAnimManAlloc != null) {
                    hbe.onAnimManAlloc(hbe._animManager);
                }
            }
            var var81: AnimManager = hbe._animManager;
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
        var var6: Float = 0.0;
        var var45: Float;
        var var19: Int = 2 * Std.random(2) - 1;
        var var20: Int = Type.enumIndex(insect.type);
        switch (var20) {
            case 0:
                var6 = 6.6 + Math.random() * 0.6000000000000005;
            case 1:
                var6 = 4.8 + Math.random() * 0.7000000000000002;
            case 2:
                var6 = 2.9 + Math.random() * 0.3999999999999999;
        }
        insect.dx = var19 * var6;
        insect.dy = 0.0;
        var insectHbe: HSpriteBE = insect.hbe;
        if (insect.dx > 0.0) {
            var levelViewport: Viewport = this.level.viewport;
            var45 = levelViewport.realX - levelViewport.wid * 0.5 - 50.0;
        } else {
            var levelViewport2: Viewport = this.level.viewport;
            var45 = levelViewport2.realX + levelViewport2.wid * 0.5 + 50.0;
        }
        var levelViewport3: Viewport = this.level.viewport;
        var var63: Float = levelViewport3.realY - levelViewport3.hei * 0.5;
        var viewportHei: Int = this.level.viewport.hei;
        var var69: Float = 0.2 + Math.random() * 0.39999999999999997;
        insectHbe.x = var45;
        insectHbe.y = var63 + viewportHei * var69;
        insect.hbe.scaleX = (insect.dx > 0.0 ? -1.0 : 1.0);
    }

    public static function __anon_33361(p: ParallaxGroup, __cx1: Array<Dynamic>, __cx2: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, __cx3: Swamp, tiles: Float, inf: Float, this_: Int): Void {
        var var62: String;
        var var63: Swamp;
        var levelSlib2: SpriteLib;
        var var68: Array<h2d.Tile>;
        var var29: LibGroup;
        var xOffset: Float;
        var vTiles: Array<h2d.Tile> = cast __cx1;
        var props2: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; } = __cx2.props;
        if (props2.vFillAngle != null) {
            var var10: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(1);
            var levelSlib: SpriteLib = __cx3.level.slib;
            var var50: Swamp = __cx3;
            var10[0] = levelSlib.getTile(var50.parallaxVFillName, this_, 0.0, 1.0, null);
            vTiles = cast hl.types.ArrayObj.alloc(var10);
        } else {
            if (__cx3.parallaxVFillName != null) {
                var62 = '${__cx3.parallaxVFillName}_${this_}_Top';
                var63 = __cx3;
                levelSlib2 = __cx3.level.slib;
                var68 = ([] : Array<h2d.Tile>);
                if (var62 == null) {
                    var29 = levelSlib2.currentGroup;
                } else {
                    var29 = levelSlib2.groups.get(var62);
                }
                for (var33 in var29.anim) {
                    var68.push(var63.level.slib.getTile(var62, var33, 0.0, 1.0, null));
                }
                vTiles = cast var68;
            }
        }
        var props3: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; } = __cx2.props;
        if (props3.vFillAngle != null) {
            xOffset = -__cx1[this_].height * Math.tan(cast(__cx2.props.vFillAngle, Float) * 0.01745329238);
        } else {
            xOffset = 0.0;
        }
        p.vfill(vTiles, tiles, inf - __cx1[this_].height, p.bounds.yMin, null, __cx3.rng.random, null, xOffset);
    }
}

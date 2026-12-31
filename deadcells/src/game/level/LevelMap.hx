// This file has been completely decompiled.
package level;

import level.ColType;
import level.DecoFlag;
import level.DecoTypes.DecoPlatform;
import level.DecoTypes.DecoTransition;
import level.DecoTypes.DecoZone;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import level.RoomLoot;
import libs.tilemap.Compare;
import libs.tilemap.Data.Selector;
import libs.tilemap.Parser;
import libs.tilemap.Polygon;
import libs.tilemap.Segment;

class LevelMap implements hxbit.Serializable {
    @:s public var fastSpots: haxe.ds.Vector<SpotFlags>;
    @:s public var collisions: haxe.ds.Vector<Int>;
    @:s public var groundYr: haxe.ds.Vector<Float>;
    @:s public var rooms: Array<Room>;
    @:s public var wid: Int;
    @:s public var hei: Int;
    @:s public var id: String;
    @:s public var viewportRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
    @:s public var dynamicViewportRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
    public var infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: Rows.ItemRowIcon; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Data.Level_mobs>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: Rows.LevelRowProps; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
    @:s public var mobDmgTier: Int;
    @:s public var mobLifeTier: Int;
    @:s public var lootLevel: Int;
    public var biome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<{ @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; }>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; };
    @:s public var forcedBiome: String;
    @:s public var seed: Int;
    public var decoGrid: Array<Int>;
    public var spots: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var platforms: Array<Platform>;
    public var bounds: h2d.col.Bounds;
    public var parser: Parser;
    public var platformGrid: Array<Platform>;
    public var cellToRoom: Array<Int>;
    public var initDone: Bool = false;
    public var blurredCols: Array<Float>;

    public function new(user: User, ldat: Rows.LevelRow2, wid: Int, hei: Int) {
        this.set_infos(ldat);
        var lootInf: Rows.LevelRow2 = (cast this.infos);
        var bonusLootLevel: Int = 0;
        if (ldat.id == "Bank") {
            if (user.game.data.bankReplacedLevel == null) {
                user.game.data.bankReplacedLevel = "SewerShort";
                tool.log.LogUtils.logError("Bank replaced level couldn't be deserialized from save.", cast { fileName: "src/level/LevelMap.hx", lineNumber: 178, className: "level.LevelMap", methodName: "new" });
            }
            lootInf = Data.level.byId.get(user.game.data.bankReplacedLevel);
            bonusLootLevel = ldat.baseLootLevel;
        }
        this.lootLevel = lootInf.baseLootLevel + user.br_getExtraLootLevel() + bonusLootLevel;
        this.wid = wid;
        this.hei = hei;
        this.rooms = ([] : Array<Room>);
        var tierInf: Rows.LevelRow2 = ldat;
        if (ldat.id == "Bank") {
            tierInf = Data.level.byId.get(user.game.data.bankReplacedLevel);
        }
        this.mobDmgTier = Cdb.getMobTier(tierInf.id, user.br_numActivated());
        this.mobLifeTier = Cdb.getMobTier(tierInf.id, user.br_numActivated(), true);
        if (ldat.id == "Bank" && user.game.data.bankReplacedLevel != "PrisonCorrupt" && user.game.data.bankReplacedLevel != "PrisonDepths") {
            this.mobDmgTier += Cdb.getMobTier("Bank", user.br_numActivated());
            this.mobLifeTier += Cdb.getMobTier("Bank", user.br_numActivated(), true);
        }
        var allowInfamousMobScaling: Bool = true;
        allowInfamousMobScaling = tool.mod.script.ScriptManager.get_instance().doesAllowInfamousMobScaling();
        if (pr.Game.ME != null && this.mobDmgTier != 0 && allowInfamousMobScaling) {
            var h: en.Hero = pr.Game.ME.hero;
            var mobDmgTier2: Int = this.mobDmgTier;
            this.mobDmgTier = Const.getAdjustedMobTier(mobDmgTier2, h.brutalityTier + h.tacticTier + h.survivalTier);
        }
        var var119: Int = wid * hei;
        var var35: Array<Int> = ([] : Array<Int>);
        if (var119 > 0) {
            var35[var119 - 1] = cast(null, Int);
        }
        this.collisions = cast var35;
        var var131: Int = wid * hei;
        var var39: Array<Float> = ([] : Array<Float>);
        if (var131 > 0) {
            var39[var131 - 1] = cast(null, Float);
        }
        this.groundYr = cast var39;
        var collisionsLength: Int = this.collisions.length;
        for (i in 0...collisionsLength) {
            this.collisions[i] = 0;
            this.groundYr[i] = 1.0;
        }
        for (cx in 0...wid) {
            for (cy in 0...hei) {
                this.setCell(cx, cy, ColType.Plain);
            }
        }
    }

    public function set_infos(ldat: Rows.LevelRow2): Rows.LevelRow2 {
        this.id = ldat.id;
        var customLevelInfo: Rows.LevelRow2 = tool.mod.script.ScriptManager.get_instance().getCustomLevelInfo(ldat);
        untyped this.infos = customLevelInfo;
        return customLevelInfo;
    }

    public function setCell(cx: Int, cy: Int, type: ColType): Void {
        if (cx < 0 || cx >= this.wid || cy < 0 || cy >= this.hei) {
            throw "out of bounds cell";
        }
        this.collisions[cx + cy * this.wid] = CollisionData.fromColType(type);
    }

    public function getGroundYr(cx: Int, cy: Int, xr: Float = 0.5, yr: Float = 0.5): Float {
        if (cx < 0 || cx >= this.wid || cy < 0 || cy >= this.hei) {
            return 1.0;
        }
        if (this.collisions[cx + cy * this.wid] & 512 != 0) {
            var targetYr: Float = (this.collisions[cx + cy * this.wid] & 1024 != 0 ? xr : 1.0 - xr);
            if (cy + 1 < this.hei) {
                if (this.collisions[cx + (cy + 1) * this.wid] & 128 != 0 || yr != 1.0) {
                    return targetYr;
                }
            }
        }
        return this.groundYr[cx + cy * this.wid];
    }

    public function init(): Void {
        if (this.initDone) {
            return;
        }
        this.initDone = true;
        this.set_infos(Data.level.byId.get(this.id));
        var var9: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<{ @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; }>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = (this.forcedBiome != null ? Data.biome.byId.get(this.forcedBiome) : (this.infos : Data.Level).biome);
        this.biome = var9;
        this.platforms = new Array();
        var var48: Int = this.wid * this.hei;
        var var50: Array<Platform> = ([] : Array<Platform>);
        if (var48 > 0) {
            var50[var48 - 1] = cast null;
        }
        this.platformGrid = var50;
        var var18: Float = this.wid * 24;
        var var61: Int = this.hei * 24;
        var bounds2: h2d.col.Bounds = new h2d.col.Bounds();
        bounds2.xMin = 0.0;
        bounds2.yMin = 0.0;
        bounds2.xMax = var18;
        bounds2.yMax = var61;
        this.bounds = bounds2;
        var var65: Int = this.wid * this.hei;
        var var22: Array<Int> = ([] : Array<Int>);
        if (var65 > 0) {
            var22[var65 - 1] = cast(null, Int);
        }
        this.cellToRoom = var22;
        var cellToRoomLength: Int = this.cellToRoom.length;
        for (i in 0...cellToRoomLength) {
            this.cellToRoom[i] = -1;
        }
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            var var89: Int;
            var89 = r.x + r.wid;
            for (cx in r.x...var89) {
                var var92: Int;
                var92 = r.y + r.hei;
                for (cy in r.y...var92) {
                    this.cellToRoom[cx + cy * this.wid] = r.id;
                }
            }
        }
        var wid2: Int = this.wid;
        for (cx1 in 0...wid2) {
            var hei2: Int;
            hei2 = this.hei;
            for (cy1 in 0...hei2) {
                var var35: Bool;
                if (cy1 >= 2) {
                    if (this.collisions[cx1 + cy1 * this.wid] & 16 != 0) {
                        if (this.collisions[cx1 + (cy1 - 2) * this.wid] & 16 == 0) {
                            var35 = cx1 < 0 || cx1 >= this.wid || cy1 - 1 < 0 || cy1 - 1 >= this.hei || this.collisions[cx1 + (cy1 - 1) * this.wid] & 1 != 0;
                        } else {
                            var35 = false;
                        }
                    } else {
                        var35 = false;
                    }
                } else {
                    var35 = false;
                }
                var var36: Bool = (var35 ? cx1 < 0 || cx1 >= this.wid || cy1 - 2 < 0 || cy1 - 2 >= this.hei || this.collisions[cx1 + (cy1 - 2) * this.wid] & 1 != 0 : false);
                if (var36) {
                    var ly: Int;
                    ly = cy1;
                    while (this.collisions[cx1 + ly * this.wid] & 16 != 0) {
                        var d: Int;
                        d = this.collisions[cx1 + ly * this.wid];
                        d = d & -17;
                        var collisions2: Array<Int>;
                        collisions2 = cast this.collisions;
                        var var190: Int;
                        var190 = cx1 + ly * this.wid;
                        collisions2[var190] = d;
                        ly++;
                    }
                }
                if (cy1 < this.hei - 1) {
                    if (this.collisions[cx1 + cy1 * this.wid] & 512 != 0) {
                        if (this.collisions[cx1 + (cy1 + 1) * this.wid] & 1 == 0) {
                            var c: Int;
                            c = this.collisions[cx1 + (cy1 + 1) * this.wid];
                            var c1: Int;
                            c1 = c | 1 | 8 | 128 | 2;
                            c = c1;
                            this.collisions[cx1 + (cy1 + 1) * this.wid] = c1;
                        }
                    }
                }
            }
        }
        this.addCollisionOneWayUnderWall();
        this.addCollisionsAboveDoors();
        this.initSpots();
        this.parseAllPlatforms();
        this.initPlatformOccupation();
    }

    public function topWallTopDist(x: Int, y: Int, dir: Int): Int {
        var d: Int = 0;
        while (y - d > 0) {
            var var20: Int = y - d - 1;
            var var13: Bool;
            if (x >= 0 && x < this.wid && var20 >= 0 && var20 < this.hei) {
                if (this.collisions[x + var20 * this.wid] & 8 != 0) {
                    if (this.hasColl(x, var20 + 1)) {
                        var13 = ({ var probeY: Int = var20 - 1; x >= 0 && x < this.wid && probeY >= 0 && probeY < this.hei && this.collisions[x + probeY * this.wid] & 512 != 0; });
                    } else {
                        var13 = true;
                    }
                } else {
                    var13 = false;
                }
            } else {
                var13 = false;
            }
            if (var13) {
                return d + 1;
            }
            if (this.hasColl(x, y - d - 1) || !this.hasColl(x + dir, y - d - 1) || ({ var nx: Int = x + dir; var ny: Int = y - d - 1; nx >= 0 && nx < this.wid && ny >= 0 && ny < this.hei && this.collisions[nx + ny * this.wid] & 32 != 0; })) {
                return d;
            }
            d++;
        }
        return d;
    }

    public function initSpots(forced: Bool = false): Void {
        this.spots = new haxe.ds.IntMap<Dynamic>();
        var k: Int = 0;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 1;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 2;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 3;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 4;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 5;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 6;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 7;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 8;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 9;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 10;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 11;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 12;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 13;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 14;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 15;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 16;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 17;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 18;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 19;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 20;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 21;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 22;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 23;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 24;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 25;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 26;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 27;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 28;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 29;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 30;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 31;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 32;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        if (this.fastSpots != null && forced == false) {
            for (cx in 0...this.wid) {
                for (cy in 0...this.hei) {
                    var v: SpotFlags = this.fastSpots[cx + cy * this.wid];
                    for (k in [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32]) {
                        if (v != null) {
                            var var391: Int = (k > 31 ? v.high : v.low);
                            if (var391 & 1 << k != 0) {
                                (this.spots.get(k) : Array<tool.CPoint>).push(new tool.CPoint(cx, cy));
                            }
                        }
                    }
                }
            }
        } else {
            var var403: Int = this.wid * this.hei;
            var var407: Array<SpotFlags> = ([] : Array<SpotFlags>);
            if (var403 > 0) {
                var407[var403 - 1] = cast null;
            }
            this.fastSpots = cast var407;
            for (cx in 0...this.wid) {
                for (cy in 0...this.hei) {
                    if (this.collisions[cx + cy * this.wid] & 16 != 0) {
                        this.addSpot(0, cx, cy);
                        if (this.collisions[cx + (cy - 1) * this.wid] & 16 == 0) {
                            this.addSpot(0, cx, cy - 1);
                            this.addSpot(1, cx, cy - 2);
                            var c: Int = this.collisions[cx + (cy - 1) * this.wid];
                            c = c | 8;
                            var collisions2: Array<Int> = cast this.collisions;
                            collisions2[cx + (cy - 1) * this.wid] = c;
                        }
                        if (this.collisions[cx + (cy + 1) * this.wid] & 16 == 0) {
                            this.addSpot(2, cx, cy);
                        }
                    }
                    if (this.collisions[cx + cy * this.wid] & 512 != 0 && cy < this.hei - 1) {
                        this.addSpot(21, cx, cy + 1);
                    }
                    var var13: Bool;
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        var13 = this.collisions[cx + cy * this.wid] & 1 != 0;
                    } else {
                        var13 = true;
                    }
                    var var546: Bool;
                    if (!var13) {
                        var var528: Int = cy + 1;
                        var546 = !(cx >= 0 && cx < this.wid && var528 >= 0 && var528 < this.hei ? this.collisions[cx + var528 * this.wid] & 1 != 0 : true);
                    } else {
                        var546 = false;
                    }
                    if (var546) {
                        var var548: Int = cx - 1;
                        var var565: Bool;
                        if (var548 >= 0 && var548 < this.wid && cy >= 0 && cy < this.hei) {
                            var565 = this.collisions[var548 + cy * this.wid] & 1 != 0;
                        } else {
                            var565 = true;
                        }
                        var var583: Bool;
                        if (var565) {
                            var var567: Int = cx - 1;
                            var583 = !(var567 >= 0 && var567 < this.wid && cy >= 0 && cy < this.hei && this.collisions[var567 + cy * this.wid] & 32 != 0);
                        } else {
                            var583 = false;
                        }
                        var var643 = if (var583 && this.topWallTopDist(cx, cy, -1) >= 2) {
                            var var588: Int = cx + 1;
                            if ((var588 >= 0 && var588 < this.wid && cy >= 0 && cy < this.hei ? this.collisions[var588 + cy * this.wid] & 1 != 0 : true)) {
                                var var607: Int = cx + 1;
                                var var609: Int = cy + 1;
                                if (!(var607 >= 0 && var607 < this.wid && var609 >= 0 && var609 < this.hei ? this.collisions[var607 + var609 * this.wid] & 1 != 0 : true)) {
                                    var var626: Int = cx + 1;
                                    var var628: Int = cy - 1;
                                    !(var626 >= 0 && var626 < this.wid && var628 >= 0 && var628 < this.hei ? this.collisions[var626 + var628 * this.wid] & 1 != 0 : true);
                                } else {
                                    false;
                                }
                            } else {
                                true;
                            }
                        } else {
                            false;
                        };
                        if (var643) {
                            this.addSpot(19, cx, cy);
                        }
                        var var648: Int = cx + 1;
                        var var665: Bool;
                        if (var648 >= 0 && var648 < this.wid && cy >= 0 && cy < this.hei) {
                            var665 = this.collisions[var648 + cy * this.wid] & 1 != 0;
                        } else {
                            var665 = true;
                        }
                        var var684: Bool;
                        if (var665) {
                            var var667: Int = cx + 1;
                            var684 = !(var667 >= 0 && var667 < this.wid && cy >= 0 && cy < this.hei && this.collisions[var667 + cy * this.wid] & 32 != 0);
                        } else {
                            var684 = false;
                        }
                        var var747 = if (var684 && this.topWallTopDist(cx, cy, 1) >= 2) {
                            var var689: Int = cx - 1;
                            if ((var689 >= 0 && var689 < this.wid && cy >= 0 && cy < this.hei ? this.collisions[var689 + cy * this.wid] & 1 != 0 : true)) {
                                var var708: Int = cx - 1;
                                var var710: Int = cy + 1;
                                if (!(var708 >= 0 && var708 < this.wid && var710 >= 0 && var710 < this.hei ? this.collisions[var708 + var710 * this.wid] & 1 != 0 : true)) {
                                    var var729: Int = cx - 1;
                                    var var731: Int = cy - 1;
                                    !(var729 >= 0 && var729 < this.wid && var731 >= 0 && var731 < this.hei ? this.collisions[var729 + var731 * this.wid] & 1 != 0 : true);
                                } else {
                                    false;
                                }
                            } else {
                                true;
                            }
                        } else {
                            false;
                        };
                        if (var747) {
                            this.addSpot(20, cx, cy);
                        }
                    }
                }
            }
            for(r in this.rooms){
                if (r == null) {
                    continue;
                }
                for (m in (cast r.markers : Array<Marker>)) {
                    if (!(m.cx >= 0 && m.cx < r.wid && m.cy >= 0 && m.cy < r.hei)) continue; {
                        var mKind: String = m.kind;
                        switch (mKind) {
                            case "AutoRetractableSpikes", "Spikes":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        var var977: Int = r.x + m.cx + x;
                                        var var983: Int = r.y + m.cy + y + 1;
                                        var var1000: Bool;
                                        if (var977 >= 0 && var977 < this.wid && var983 >= 0 && var983 < this.hei) {
                                            var1000 = this.collisions[var977 + var983 * this.wid] & 1 != 0;
                                        } else {
                                            var1000 = true;
                                        }
                                        var var1027: Bool;
                                        if (!var1000) {
                                            var var1004: Int = r.x + m.cx + x;
                                            var var1010: Int = r.y + m.cy + y - 1;
                                            if (var1004 >= 0 && var1004 < this.wid && var1010 >= 0 && var1010 < this.hei) {
                                                var1027 = this.collisions[var1004 + var1010 * this.wid] & 1 != 0;
                                            } else {
                                                var1027 = true;
                                            }
                                        } else {
                                            var1027 = true;
                                        }
                                        var var1054: Bool;
                                        if (!var1027) {
                                            var var1033: Int = r.x + m.cx + x - 1;
                                            var var1037: Int = r.y + m.cy + y;
                                            if (var1033 >= 0 && var1033 < this.wid && var1037 >= 0 && var1037 < this.hei) {
                                                var1054 = this.collisions[var1033 + var1037 * this.wid] & 1 != 0;
                                            } else {
                                                var1054 = true;
                                            }
                                        } else {
                                            var1054 = true;
                                        }
                                        var var1081: Bool;
                                        if (!var1054) {
                                            var var1060: Int = r.x + m.cx + x + 1;
                                            var var1064: Int = r.y + m.cy + y;
                                            if (var1060 >= 0 && var1060 < this.wid && var1064 >= 0 && var1064 < this.hei) {
                                                var1081 = this.collisions[var1060 + var1064 * this.wid] & 1 != 0;
                                            } else {
                                                var1081 = true;
                                            }
                                        } else {
                                            var1081 = true;
                                        }
                                        if (var1081) {
                                            this.addSpot(17, r.x + m.cx + x, r.y + m.cy + y);
                                        }
                                    }
                                }
                            case "BossDoor", "CardLockedDoor", "Door", "KeyLockedDoor", "MoneyDoor", "TimedDoor", "TriggeredDoor", "TwitchDoor", "ATDoorOrange", "ATMDoor":
                                this.addSpot(3, r.x + m.cx, r.y + m.cy);
                                this.addSpot(4, r.x + m.cx, r.y + m.cy);
                                this.addSpot(4, r.x + m.cx, r.y + m.cy - 1);
                                this.addSpot(4, r.x + m.cx, r.y + m.cy - 2);
                            case "BreakableGround":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(22, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "BreakableTile":
                                for (x in -1...(m.width + 1)) {
                                    for (y in -1...(m.height + 1)) {
                                        this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y);
                                        this.addSpot(30, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "BreakableWall":
                                for (x in -1...(m.width + 1)) {
                                    for (y in -1...(m.height + 1)) {
                                        this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "DisableMobGen":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(26, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "DisableWallGrab":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(21, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "Elevator":
                                for (x in 0...m.width) {
                                    for (y in 1...((m.height : Int) - 1)) {
                                        this.addSpot(23, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "FakeSpawnCeiling":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(32, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "Lava":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(27, r.x + m.cx + x, r.y + m.cy + y);
                                        this.addSpot(26, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "NoLoot":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "NoMinimap":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(24, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "FakeBlackWall", "SecretBlackWall":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(26, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "SpecialEquipment":
                                if(r.rType=="TeleportGate") this.addSpot(3,r.x + m.cx + (m.width >> 1),r.y + m.cy + m.height - 1);
                            case "UnstablePF":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(23, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "Water":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        var var1330: Int = r.x + m.cx + x;
                                        var var1334: Int = r.y + m.cy + y;
                                        var var1351: Bool;
                                        if (var1330 >= 0 && var1330 < this.wid && var1334 >= 0 && var1334 < this.hei) {
                                            var1351 = this.collisions[var1330 + var1334 * this.wid] & 1 != 0;
                                        } else {
                                            var1351 = true;
                                        }
                                        if (!var1351) {
                                            this.addSpot(5, r.x + m.cx + x, r.y + m.cy + y);
                                        }
                                    }
                                }
                            default:
                                continue;
                        }
                    }
                }
            }
            for (r in this.rooms) {
                if (r == null) {
                    continue;
                }
                for (m in (cast r.markers : Array<Marker>)) {
                    if (!(m.cx >= 0 && m.cx < r.wid && m.cy >= 0 && m.cy < r.hei)) continue; {
                        var mKind2: String = m.kind;
                        switch (mKind2) {
                            case "AutoRetractableSpikes", "Spikes":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        var spotK: Int = 17;
                                        var var1464: Int = r.x + m.cx + x;
                                        var var1468: Int = r.y + m.cy + y;
                                        var var1471: Int = var1464 + var1468 * this.wid;
                                        var var1473: Bool;
                                        if (var1471 >= this.fastSpots.length) {
                                            var1473 = false;
                                        } else {
                                            var var1476: SpotFlags = this.fastSpots[var1471];
                                            if (var1476 != null && (spotK > 31 ? var1476.high : var1476.low) & 1 << spotK != 0) { var1473 = true; } else { var1473 = false; }
                                        }
                                        if (var1473) {
                                            this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y);
                                        }
                                    }
                                }
                            case "BreakableGround", "BreakableOneWay", "BreakableTile", "UnstablePF":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y - 1);
                                    }
                                }
                            case "Elevator", "FakeBlackWall", "NoMinimap", "Water":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "MultiPressurePlate", "SinglePressurePlate":
                                for (x in -1...(m.width + 1)) {
                                    for (y in -1...(m.height + 1)) {
                                        this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            default:
                                continue;
                        }
                    }
                }
            }
            for (cx in 0...this.wid) {
                for (cy in 0...this.hei) {
                    var var1567: Bool;
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        var1567 = this.collisions[cx + cy * this.wid] & 1 != 0;
                    } else {
                        var1567 = true;
                    }
                    if (var1567) {
                        var var1569: Int = cy + 1;
                        var var1586: Bool;
                        if (cx >= 0 && cx < this.wid && var1569 >= 0 && var1569 < this.hei) {
                            var1586 = this.collisions[cx + var1569 * this.wid] & 1 != 0;
                        } else {
                            var1586 = true;
                        }
                        var var1608: Bool;
                        if (!var1586) {
                            var spotK2: Int = 0;                        var var1592: Int = cx + (cy + 1) * this.wid;
                            var var1595: Bool;
                            if (var1592 >= this.fastSpots.length) {
                                var1595 = false;
                            } else {
                                var var1598: SpotFlags = this.fastSpots[var1592];
                                if (var1598 != null && (spotK2 > 31 ? var1598.high : var1598.low) & 1 << spotK2 != 0) { var1595 = true; } else { var1595 = false; }
                            }
                            var1608 = !var1595;
                        } else {
                            var1608 = false;
                        }
                        var var1631: Bool;
                        if (var1608) {
                            var spotK3: Int = 3;                        var var1615: Int = cx + (cy + 3) * this.wid;
                            var var1618: Bool;
                            if (var1615 >= this.fastSpots.length) {
                                var1618 = false;
                            } else {
                                var var1621: SpotFlags = this.fastSpots[var1615];
                                if (var1621 != null && (spotK3 > 31 ? var1621.high : var1621.low) & 1 << spotK3 != 0) { var1618 = true; } else { var1618 = false; }
                            }
                            var1631 = !var1618;
                        } else {
                            var1631 = false;
                        }
                        if (var1631) {
                            this.addSpot(6, cx, cy + 1);
                        }
                    } else {
                        var var1639: Int = cy + 1;
                        var var1656: Bool;
                        if (cx >= 0 && cx < this.wid && var1639 >= 0 && var1639 < this.hei) {
                            var1656 = this.collisions[cx + var1639 * this.wid] & 1 != 0;
                        } else {
                            var1656 = true;
                        }
                        if (!var1656) {
                            var var1658: Int = cx + 1;
                            var var1675: Bool;
                            if (var1658 >= 0 && var1658 < this.wid && cy >= 0 && cy < this.hei) {
                                var1675 = this.collisions[var1658 + cy * this.wid] & 1 != 0;
                            } else {
                                var1675 = true;
                            }
                            var var1696: Bool;
                            if (!var1675) {
                                var var1677: Int = cx + 1;
                                var y=cy + 1;                            if (var1677 >= 0 && var1677 < this.wid && y >= 0 && y < this.hei) {
                                    var1696 = this.collisions[var1677 + y * this.wid] & 1 != 0;
                                } else {
                                    var1696 = true;
                                }
                            } else {
                                var1696 = false;
                            }
                            if (var1696 && this.getGroundY(cx, cy + 1) - cy >= 2) {
                                this.addSpot(7, cx + 1, cy);
                                for (d in 0...3) {
                                    var var1710: Int = cx + 1;
                                    var var1713: Int = cy + 1 + d;
                                    var var1730: Bool;
                                    if (var1710 >= 0 && var1710 < this.wid && var1713 >= 0 && var1713 < this.hei) {
                                        var1730 = this.collisions[var1710 + var1713 * this.wid] & 1 != 0;
                                    } else {
                                        var1730 = true;
                                    }
                                    var var1751: Bool;
                                    if (!var1730) {
                                        var var1732: Int = cx + 1;
                                        var var1735: Int = cy + 2 + d;
                                        if (var1732 >= 0 && var1732 < this.wid && var1735 >= 0 && var1735 < this.hei) {
                                            var1751 = this.collisions[var1732 + var1735 * this.wid] & 1 != 0;
                                        } else {
                                            var1751 = true;
                                        }
                                    } else {
                                        var1751 = false;
                                    }
                                    if (var1751) {
                                        break;
                                    }
                                    this.addSpot(15, cx, cy + 1 + d);
                                }
                            }
                            var var1759: Int = cx - 1;
                            var var1776: Bool;
                            if (var1759 >= 0 && var1759 < this.wid && cy >= 0 && cy < this.hei) {
                                var1776 = this.collisions[var1759 + cy * this.wid] & 1 != 0;
                            } else {
                                var1776 = true;
                            }
                            var var1797: Bool;
                            if (!var1776) {
                                var var1778: Int = cx - 1;
                                var y=cy + 1;                            if (var1778 >= 0 && var1778 < this.wid && y >= 0 && y < this.hei) {
                                    var1797 = this.collisions[var1778 + y * this.wid] & 1 != 0;
                                } else {
                                    var1797 = true;
                                }
                            } else {
                                var1797 = false;
                            }
                            if (var1797 && this.getGroundY(cx, cy + 1) - cy >= 2) {
                                this.addSpot(8, cx - 1, cy);
                                for (d in 0...3) {
                                    var var1811: Int = cx - 1;
                                    var var1814: Int = cy + 1 + d;
                                    var var1831: Bool;
                                    if (var1811 >= 0 && var1811 < this.wid && var1814 >= 0 && var1814 < this.hei) {
                                        var1831 = this.collisions[var1811 + var1814 * this.wid] & 1 != 0;
                                    } else {
                                        var1831 = true;
                                    }
                                    var var1852: Bool;
                                    if (!var1831) {
                                        var var1833: Int = cx - 1;
                                        var var1836: Int = cy + 2 + d;
                                        if (var1833 >= 0 && var1833 < this.wid && var1836 >= 0 && var1836 < this.hei) {
                                            var1852 = this.collisions[var1833 + var1836 * this.wid] & 1 != 0;
                                        } else {
                                            var1852 = true;
                                        }
                                    } else {
                                        var1852 = false;
                                    }
                                    if (var1852) {
                                        break;
                                    }
                                    this.addSpot(14, cx, cy + 1 + d);
                                }
                            }
                        }
                        var var1860: Int = cy + 1;
                        var var1877: Bool;
                        if (cx >= 0 && cx < this.wid && var1860 >= 0 && var1860 < this.hei) {
                            var1877 = this.collisions[cx + var1860 * this.wid] & 1 != 0;
                        } else {
                            var1877 = true;
                        }
                        if (var1877) {
                            var var1879: Int = cx - 1;
                            var var1896: Bool;
                            if (var1879 >= 0 && var1879 < this.wid && cy >= 0 && cy < this.hei) {
                                var1896 = this.collisions[var1879 + cy * this.wid] & 1 != 0;
                            } else {
                                var1896 = true;
                            }
                            var var1918: Bool;
                            if (var1896) {
                                var var1898: Int = cx - 1;
                                var var1900: Int = cy - 1;
                                var1918 = !(var1898 >= 0 && var1898 < this.wid && var1900 >= 0 && var1900 < this.hei ? this.collisions[var1898 + var1900 * this.wid] & 1 != 0 : true);
                            } else {
                                var1918 = false;
                            }
                            var var1956: Bool;
                            if (var1918 && !(cx>=0 && cx<this.wid && cy>=0 && cy<this.hei && this.collisions[cx+cy*this.wid]&512!=0)) {
                                var var1936 = cx - 1; var y=cy-1;
                                var1956 = !(var1936 >= 0 && var1936 < this.wid && y >= 0 && y < this.hei && this.collisions[var1936 + y * this.wid] & 512 != 0);
                            } else {
                                var1956 = false;
                            }
                            if (var1956) {
                                this.addSpot(9, cx, cy);
                            }
                            var var1961: Int = cx + 1;
                            var var1978: Bool;
                            if (var1961 >= 0 && var1961 < this.wid && cy >= 0 && cy < this.hei) {
                                var1978 = this.collisions[var1961 + cy * this.wid] & 1 != 0;
                            } else {
                                var1978 = true;
                            }
                            var var2000: Bool;
                            if (var1978) {
                                var var1980: Int = cx + 1;
                                var var1982: Int = cy - 1;
                                var2000 = !(var1980 >= 0 && var1980 < this.wid && var1982 >= 0 && var1982 < this.hei ? this.collisions[var1980 + var1982 * this.wid] & 1 != 0 : true);
                            } else {
                                var2000 = false;
                            }
                            var var2038: Bool;
                            if (var2000 && !(cx>=0 && cx<this.wid && cy>=0 && cy<this.hei && this.collisions[cx+cy*this.wid]&512!=0)) {
                                var var2018 = cx + 1; var y=cy-1;
                                var2038 = !(var2018 >= 0 && var2018 < this.wid && y >= 0 && y < this.hei && this.collisions[var2018 + y * this.wid] & 512 != 0);
                            } else {
                                var2038 = false;
                            }
                            if (var2038) {
                                this.addSpot(10, cx, cy);
                            }
                        }
                        var var2043: Int = cy + 1;
                        var var2060: Bool;
                        if (cx >= 0 && cx < this.wid && var2043 >= 0 && var2043 < this.hei) {
                            var2060 = this.collisions[cx + var2043 * this.wid] & 1 != 0;
                        } else {
                            var2060 = true;
                        }
                        if (var2060) {
                            this.addSpot(11, cx, cy);
                            var var2065: Int = cy - 1;
                            var var2082: Bool;
                            if (cx >= 0 && cx < this.wid && var2065 >= 0 && var2065 < this.hei) {
                                var2082 = this.collisions[cx + var2065 * this.wid] & 1 != 0;
                            } else {
                                var2082 = true;
                            }
                            var var2101: Bool;
                            if (!var2082) {
                                var y=cy - 2;                            if (cx >= 0 && cx < this.wid && y >= 0 && y < this.hei) {
                                    var2101 = this.collisions[cx + y * this.wid] & 1 != 0;
                                } else {
                                    var2101 = true;
                                }
                            } else {
                                var2101 = false;
                            }
                            if (var2101) {
                                this.addSpot(16, cx, cy);
                                this.addSpot(16, cx, cy - 1);
                            }
                        }
                        if (this.hasMarker("FatalFall", cx, cy)) {
                            this.addSpot(12, cx, cy);
                        }
                    }
                }
            }
            var addFatalFall: ((Int, Int) -> Void) = function(lx: Int, rx: Int) {
                var maxY: Int = 0;
                for (cx in ({var start=lx-1;start<0?0:start;})...({var lim=rx+2;var end=this.wid;end<lim?end:lim;})) {
                    var cy=this.hei-1;
                    while (maxY < cy) {
                        var var54: Bool;
                        if ((cx>=0 && cx<this.wid && cy>=0 && cy<this.hei ? this.collisions[cx+cy*this.wid]&1 !=0 : true)) {
                            var above = cy-1;var54=!(cx>=0 && cx<this.wid && above>=0 && above<this.hei ? this.collisions[cx+above*this.wid]&1 !=0 : true);
                        } else {
                            var54 = false;
                        }
                        if (var54) {
                            maxY = cy;
                            break;
                        }
                        cy--;
                    }
                }
                for (cx1 in lx...(rx+1)) {
                    var cy1: Int = maxY + Std.int(cast 8);
                    this.addSpot(12, cx1, cy1);
                    this.addSpot(12, cx1, cy1 + 1);
                    this.addSpot(12, cx1, cy1 + 2);
                }
            };
            var sx: Int = -1;
            for (cx in 0...this.wid) {
                var hei5: Int = this.hei;
                var var2119: Int = hei5 - 1;
                var var2136: Bool;
                if (cx >= 0 && cx < this.wid && var2119 >= 0 && var2119 < this.hei) {
                    var2136 = this.collisions[cx + var2119 * this.wid] & 1 != 0;
                } else {
                    var2136 = true;
                }
                if (var2136) {
                    if (sx > -1) {
                        addFatalFall(sx, cx - 1);
                        sx = -1;
                    }
                } else {
                    if (sx < 0) {
                        sx = cx;
                    }
                }
            }
            if (sx > -1) {
                addFatalFall(sx, this.wid - 1);
            }
        }
    }

    public function addCollisionOneWayUnderWall(): Void {
        var wid2: Int = this.wid;
        for (cx in 0...wid2) {
            var hei2: Int;
            hei2 = this.hei;
            for (cy in 0...hei2) {
                var var13: Bool;
                if (this.collisions[cx + cy * this.wid] & 8 != 0) {
                    var13 = this.hasColl(cx, cy - 1);
                } else {
                    var13 = false;
                }
                var var58: Bool;
                if (var13) {
                    var58 = !(cx >= 0 && cx < this.wid && cy - 2 >= 0 && cy - 2 < this.hei && this.collisions[cx + (cy - 2) * this.wid] & 512 != 0);
                } else {
                    var58 = false;
                }
                if (var58) {
                    var d: Int;
                    d = this.collisions[cx + cy * this.wid];
                    d = d | 1;
                    d = d & -129;
                    d = d & -3;
                    d = d & -9;
                    this.collisions[cx + cy * this.wid] = d;
                }
            }
        }
    }

    public function addCollisionsAboveDoors(): Void {
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            for (m in (cast r.markers : Array<Marker>)) {
                var cx: Int;
                cx = r.x + m.cx;
                var cy: Int;
                cy = r.y + m.cy;
                var mKind: String;
                mKind = m.kind;
                var h: Int;
                switch (mKind) {
                    case "ATDoorOrange", "ATMDoor", "BossDoor", "CardLockedDoor", "KeyLockedDoor", "MoneyDoor", "TimedDoor", "TriggeredDoor", "TwitchDoor":
                        h = 4;
                    case "Door":
                        h = 3;
                    default:
                        h = 0;
                }
                if (h > 0) {
                    var y: Int;
                    y = cy - h;
                    while (y >= 0) {
                        var stop: Bool;
                        stop = cx < 0 || cx >= this.wid || y < 0 || y >= this.hei || this.collisions[cx + y * this.wid] & 1 != 0;
                        if (stop) {
                            break;
                        }
                        var d: Int;
                        d = this.collisions[cx + y * this.wid];
                        d = d | 1;
                        this.collisions[cx + y * this.wid] = d;
                        y--;
                    }
                }
            }
        }
    }

    public function computeCollisionMarkers(): Void {
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "OverrideColOutside" && r.flags.toInt() & 8 != 0) {
                    var mCustomId: String;
                    mCustomId = m.customId;
                    var colType: ColType;
                    if (mCustomId == null) {
                        colType = ColType.Empty;
                    } else {
                        colType = switch (mCustomId) {
                            case "Empty": ColType.Empty;
                            case "Invisible": ColType.Invisible;
                            case "Ladder": ColType.Ladder;
                            case "OneWay": ColType.OneWay;
                            case "Plain": ColType.Plain;
                            case "RollZone": ColType.RollZone;
                            default: ColType.Empty;
                        }
                    }
                    var mWidth: Int;
                    mWidth = m.width;
                    for (xOff in 0...mWidth) {
                        var mHeight: Int;
                        mHeight = m.height;
                        for (yOff in 0...mHeight) {
                            var cx: Int;
                            cx = r.x + m.cx + xOff;
                            var cy: Int;
                            cy = r.y + m.cy + yOff;
                            var fromColType2: Int;
                            fromColType2 = CollisionData.fromColType(colType);
                            this.collisions[cx + cy * this.wid] = fromColType2;
                        }
                    }
                }
            }
        }
    }

    public function initDecoFlags(): Void {
        var var1402: Int;
        var var1422: Int;
        var var42: Int = this.wid * this.hei;
        var var4: Array<Int> = ([] : Array<Int>);
        if (var42 > 0) {
            var4[var42 - 1] = cast(null, Int);
        }
        this.decoGrid = var4;
        this.parser = new Parser(this.decoGrid, this.wid, this.hei);
        for (i1 in 0...this.decoGrid.length) {
            this.decoGrid[i1] = 0;
        }
        var cx: Int;
        for (cx in 0...this.wid) {
            for (cy in 0...this.hei) {
                if (this.collisions[cx + cy * this.wid] & 16 != 0) {
                    if (this.collisions[cx + cy * this.wid] & 32 == 0) {
                        var var87: Int = cx + cy * this.wid;
                        var decoGrid2: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid2[var87];
                        decoGrid2[var87] = varrmw0 | 16384;
                        if (this.collisions[cx + (cy - 1) * this.wid] & 16 == 0) {
                            var var117: Int = cx + (cy - 1) * this.wid;
                            var decoGrid3: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid3[var117];
                            decoGrid3[var117] = varrmw0 | 16384;
                            var var134: Int = cx + (cy - 1) * this.wid;
                            var decoGrid4: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid4[var134];
                            decoGrid4[var134] = varrmw0 | 128;
                            var var151: Int = cx + (cy - 2) * this.wid;
                            var decoGrid5: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid5[var151];
                            decoGrid5[var151] = varrmw0 | 32768;
                        }
                    }
                }
            }
        }
        var cy1: Int;
        for(r in this.rooms){
            if (r == null) {
                continue;
            }
            for (m in (cast r.markers : Array<Marker>)) {
                switch(m.kind){
                    case "ATDoorOrange", "ATMDoor", "BossDoor", "CardLockedDoor", "Door", "KeyLockedDoor":
                        var var276: Int = r.x + m.cx;
                        var var279: Int = r.y + m.cy;
                        var var282: Int = var276 + var279 * this.wid;
                        var decoGrid6: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid6[var282];
                        decoGrid6[var282] = varrmw0 | 131072;
                        var var297: Int = r.x + m.cx;
                        var var300: Int = r.y + m.cy;
                        var var305: Int = var297 + (var300 - 1) * this.wid;
                        var decoGrid7: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid7[var305];
                        decoGrid7[var305] = varrmw0 | 131072;
                        var var320: Int = r.x + m.cx;
                        var var323: Int = r.y + m.cy;
                        var var328: Int = var320 + (var323 - 2) * this.wid;
                        var decoGrid8: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid8[var328];
                        decoGrid8[var328] = varrmw0 | 131072;
                    case "BreakableGround":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var var348: Int = r.x + m.cx + x;
                                var var351: Int = r.y + m.cy + y;
                                var var354: Int = var348 + var351 * this.wid;
                                var decoGrid9: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid9[var354];
                                decoGrid9[var354] = varrmw0 | 262144;
                            }
                        }
                        for (x in 0...m.width) {
                            var var371: Int = r.x + m.cx + x;
                            var var374: Int = r.y + m.cy;
                            var var379: Int = var371 + (var374 - 1) * this.wid;
                            var decoGrid10: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid10[var379];
                            decoGrid10[var379] = varrmw0 | 512;
                            var var395: Int = r.x + m.cx + x;
                            var var398: Int = r.y + m.cy;
                            var var403: Int = var395 + (var398 - 1) * this.wid;
                            var decoGrid11: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid11[var403];
                            decoGrid11[var403] = varrmw0 | 2;
                            var var419: Int = r.x + m.cx + x;
                            var var422: Int = r.y + m.cy;
                            var var427: Int = var419 + (var422 - 1) * this.wid;
                            var decoGrid12: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid12[var427];
                            decoGrid12[var427] = varrmw0 | 134217728;
                        }
                    case "BreakableOneWay":
                        for (x in 0...m.width) {
                            var var445: Int = r.x + m.cx + x;
                            var var448: Int = r.y + m.cy;
                            var var453: Int = var445 + (var448 - 1) * this.wid;
                            var decoGrid13: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid13[var453];
                            decoGrid13[var453] = varrmw0 | 524288;
                            var var469: Int = r.x + m.cx + x;
                            var var472: Int = r.y + m.cy;
                            var var475: Int = var469 + var472 * this.wid;
                            var decoGrid14: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid14[var475];
                            decoGrid14[var475] = varrmw0 | 524288;
                        }
                    case "BreakableTile":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var var495: Int = r.x + m.cx + x;
                                var var499: Int = r.y + m.cy + y;
                                var var502: Int = var495 + var499 * this.wid;
                                var decoGrid15: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid15[var502];
                                decoGrid15[var502] = varrmw0 | 32;
                                var var518: Int = r.x + m.cx + x;
                                var var522: Int = r.y + m.cy + y;
                                var var525: Int = var518 + var522 * this.wid;
                                var decoGrid16: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid16[var525];
                                decoGrid16[var525] = varrmw0 | 64;
                                var var541: Int = r.x + m.cx + x;
                                var var545: Int = r.y + m.cy + y;
                                var var548: Int = var541 + var545 * this.wid;
                                var decoGrid17: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid17[var548];
                                decoGrid17[var548] = varrmw0 | 262144;
                                var var564: Int = r.x + m.cx + x;
                                var var568: Int = r.y + m.cy + y;
                                var var571: Int = var564 + var568 * this.wid;
                                var decoGrid18: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid18[var571];
                                decoGrid18[var571] = varrmw0 | 2;
                                var var587: Int = r.x + m.cx + x;
                                var var591: Int = r.y + m.cy + y;
                                var var594: Int = var587 + var591 * this.wid;
                                var decoGrid19: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid19[var594];
                                decoGrid19[var594] = varrmw0 | 268435456;
                            }
                        }
                    case "CarnivorousPlant":
                        var var611: Int = r.x + m.cx - 1;
                        var var614: Int = r.y + m.cy;
                        var var619: Int = var611 + (var614 - 1) * this.wid;
                        var decoGrid20: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid20[var619];
                        decoGrid20[var619] = varrmw0 | 2;
                        var var634: Int = r.x + m.cx;
                        var var637: Int = r.y + m.cy;
                        var var642: Int = var634 + (var637 - 1) * this.wid;
                        var decoGrid21: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid21[var642];
                        decoGrid21[var642] = varrmw0 | 2;
                        var var659: Int = r.x + m.cx + 1;
                        var var662: Int = r.y + m.cy;
                        var var667: Int = var659 + (var662 - 1) * this.wid;
                        var decoGrid22: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid22[var667];
                        decoGrid22[var667] = varrmw0 | 2;
                    case "CustomDeco":
                        if(m.customId=="noHoles"){
                            for (x in 0...m.width) {
                                for (y in 0...m.height) {
                                    var var688: Int = r.x + m.cx + x;
                                    var var692: Int = r.y + m.cy + y;
                                    var var695: Int = var688 + var692 * this.wid;
                                    var decoGrid23: Array<Int> = this.decoGrid;
                                    var varrmw0: Int = decoGrid23[var695];
                                    decoGrid23[var695] = varrmw0 | 32;
                                }
                            }}
                    case "FakeBlackWall":
                        for (x in 0...m.width + 2) {
                            for (y in 0...m.height + 2) {
                                var var721: Int = r.x + m.cx + x - 1;
                                var var725: Int = r.y + m.cy + y;
                                var var730: Int = var721 + (var725 - 1) * this.wid;
                                var decoGrid24: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid24[var730];
                                decoGrid24[var730] = varrmw0 | 268435456;
                            }
                        }
                    case "FlipPF", "UnstablePF":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var var750: Int = r.x + m.cx + x;
                                var var754: Int = r.y + m.cy + y;
                                var var759: Int = var750 + (var754 - 1) * this.wid;
                                var decoGrid25: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid25[var759];
                                decoGrid25[var759] = varrmw0 | 524288;
                            }
                        }
                    case "Lava":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var var779: Int = r.x + m.cx + x;
                                var var783: Int = r.y + m.cy + y;
                                var var786: Int = var779 + var783 * this.wid;
                                var decoGrid26: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid26[var786];
                                decoGrid26[var786] = varrmw0 | 2;
                            }
                        }
                    case "SecretBlackWall":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var var806: Int = r.x + m.cx + x;
                                var var810: Int = r.y + m.cy + y;
                                var var813: Int = var806 + var810 * this.wid;
                                var decoGrid27: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid27[var813];
                                decoGrid27[var813] = varrmw0 | 64;
                            }
                        }
                        for (x in 0...m.width + 2) {
                            for (y in 0...m.height + 2) {
                                var var839: Int = r.x + m.cx + x - 1;
                                var var843: Int = r.y + m.cy + y;
                                var var848: Int = var839 + (var843 - 1) * this.wid;
                                var decoGrid28: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid28[var848];
                                decoGrid28[var848] = varrmw0 | 268435456;
                            }
                        }
                    case "Water":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var var868: Int = r.x + m.cx + x;
                                var var872: Int = r.y + m.cy + y;
                                var var875: Int = var868 + var872 * this.wid;
                                var decoGrid29: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid29[var875];
                                decoGrid29[var875] = varrmw0 | 2097152;
                            }
                        }
                }
            }
            for (kind in (cast r.loots : Array<RoomLoot>)) {
                switch ((kind : RoomLoot)) {
                    case FreeItem(enumParam1845, enumParam1844, i, onAltar):
                        var iKind: tool.InventItemKind = i.kind;
                        var var27: String;
                        switch (iKind) {
                            case Weapon(enumParam1846):
                                var27 = enumParam1846;
                            case Active(enumParam1847):
                                var27 = enumParam1847;
                            case Talisman(enumParam1848):
                                var27 = enumParam1848;
                            case BagItem(enumParam1849):
                                var27 = enumParam1849;
                            case __D_Passive:
                                var27 = null;
                            case Consumable(enumParam1850):
                                var27 = enumParam1850;
                            case PreciousLoot(enumParam1851):
                                var27 = enumParam1851;
                            case Meta(enumParam1852):
                                var27 = enumParam1852;
                            case Perk(enumParam1853):
                                var27 = enumParam1853;
                            case Skin(enumParam1854):
                                var27 = enumParam1854;
                            case Head(enumParam1855):
                                var27 = enumParam1855;
                            case Aspect(enumParam1856):
                                var27 = enumParam1856;
                            case BossRushStatueUnlock(enumParam1857):
                                var27 = enumParam1857;
                        }
                        if (var27 == null) {
                            if (onAltar) {
                                var var912: Int = enumParam1845 + enumParam1844 * this.wid;
                                var decoGrid30: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid30[var912];
                                decoGrid30[var912] = varrmw0 | 2;
                                var var929: Int = enumParam1845 + (enumParam1844 - 1) * this.wid;
                                var decoGrid31: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid31[var929];
                                decoGrid31[var929] = varrmw0 | 2;
                            }
                        } else {
                            switch (var27) {
                                case "AnyUp", "BrutalityUp", "QuarterUp", "SurvivalUp", "TacticUp":
                                    var var1006: Int = enumParam1845 + enumParam1844 * this.wid;
                                    var decoGrid34: Array<Int> = this.decoGrid;
                                    var varrmw0: Int = decoGrid34[var1006];
                                    decoGrid34[var1006] = varrmw0 | 2;
                                    var var1023: Int = enumParam1845 + (enumParam1844 - 1) * this.wid;
                                    var decoGrid35: Array<Int> = this.decoGrid;
                                    var varrmw0: Int = decoGrid35[var1023];
                                    decoGrid35[var1023] = varrmw0 | 2;
                                default:
                                    if(onAltar){
                                        var var974: Int = enumParam1845 + enumParam1844 * this.wid;
                                        var decoGrid32: Array<Int> = this.decoGrid;
                                        var varrmw0: Int = decoGrid32[var974];
                                        decoGrid32[var974] = varrmw0 | 2;
                                        var var991: Int = enumParam1845 + (enumParam1844 - 1) * this.wid;
                                        var decoGrid33: Array<Int> = this.decoGrid;
                                        var varrmw0: Int = decoGrid33[var991];
                                        decoGrid33[var991] = varrmw0 | 2;}
                            }
                        }
                    default:
                }
            }
        }
        for (cx1 in 0...this.wid) {
            for (cy in 0...this.hei) {
                var var29: Bool;
                if (cx1 >= 0 && cx1 < this.wid && cy >= 0 && cy < this.hei) {
                    var29 = this.collisions[cx1 + cy * this.wid] & 1 != 0;
                } else {
                    var29 = true;
                }
                var var1074: Bool;
                if (!var29) {
                    var var1057: Int = cy + 1;
                    var1074=!(cx1>=0 && cx1<this.wid && var1057>=0 && var1057<this.hei ? this.collisions[cx1+var1057*this.wid]&1!=0:true);
                } else {
                    var1074 = false;
                }
                if (var1074) {
                    var var1076: Int = cx1 + 1;
                    var var1093: Bool;
                    if (var1076 >= 0 && var1076 < this.wid && cy >= 0 && cy < this.hei) {
                        var1093 = this.collisions[var1076 + cy * this.wid] & 1 != 0;
                    } else {
                        var1093 = true;
                    }
                    var var33: Bool;
                    if (!var1093) {
                        var var1095: Int = cx1 + 1;
                        var boundary=cy + 1;                    if (var1095 >= 0 && var1095 < this.wid && boundary >= 0 && boundary < this.hei) {
                            var33 = this.collisions[var1095 + boundary * this.wid] & 1 != 0;
                        } else {
                            var33 = true;
                        }
                    } else {
                        var33 = false;
                    }
                    if (var33 && this.getGroundY(cx1, cy + 1) - cy >= 2) {
                        var var1123: Int = cx1 + 1 + cy * this.wid;
                        var decoGrid36: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid36[var1123];
                        decoGrid36[var1123] = varrmw0 | 1024;
                    }
                    var var1137: Int = cx1 - 1;
                    var var1154: Bool;
                    if (var1137 >= 0 && var1137 < this.wid && cy >= 0 && cy < this.hei) {
                        var1154 = this.collisions[var1137 + cy * this.wid] & 1 != 0;
                    } else {
                        var1154 = true;
                    }
                    var var34: Bool;
                    if (!var1154) {
                        var var1156: Int = cx1 - 1;
                        var boundary=cy + 1;                    if (var1156 >= 0 && var1156 < this.wid && boundary >= 0 && boundary < this.hei) {
                            var34 = this.collisions[var1156 + boundary * this.wid] & 1 != 0;
                        } else {
                            var34 = true;
                        }
                    } else {
                        var34 = false;
                    }
                    if (var34 && this.getGroundY(cx1, cy + 1) - cy >= 2) {
                        var var1183: Int = cx1 - 1 + cy * this.wid;
                        var decoGrid37: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid37[var1183];
                        decoGrid37[var1183] = varrmw0 | 1024;
                    }
                }
            }
        }
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            for(cx in r.x...(r.x+r.wid)){
                for(cy in r.y...(r.y+r.hei)){
                    var var1226: Bool;
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        var1226 = this.collisions[cx + cy * this.wid] & 225 == 1;
                    } else {
                        var1226 = true;
                    }
                    var var1280: Bool;
                    if (var1226) {
                        var1280 = if (cx>=0 && cx<this.wid && cy>=0 && cy<this.hei) { if(this.collisions[cx+cy*this.wid]&8!=0) {
                                var below = cy+1; if ((cx>=0 && cx<this.wid && below>=0 && below<this.hei ? this.collisions[cx+below*this.wid]&1!=0:true)) {
                                    var above = cy-1; cx>=0 && cx<this.wid && above>=0 && above<this.hei && this.collisions[cx+above*this.wid]&512!=0;
                                } else true;
                            } else false;  } else false;
                    } else {
                        var1280 = true;
                    }
                    var bgWall = var1280 || (cx>=0 && cx<this.wid && cy>=0 && cy<this.hei ? this.decoGrid[cx+cy*this.wid]:0)&16384!=0 || (cx>=0 && cx<this.wid && cy>=0 && cy<this.hei && this.collisions[cx+cy*this.wid]&64!=0);
                    if (r.flags.toInt() & 8 != 0 && r.flags.toInt() & 16 == 0) {
                        var transp: Bool = true;
                        for (m in r.getMarkersOfType("BgWall")) {
                            if (cx >= r.x + m.cx && cy >= r.y + m.cy && cx < r.x + m.cx + m.width && cy < r.y + m.cy + m.height) {
                                transp = false;
                            }
                        }
                        if (transp) {
                            bgWall = false;
                        }
                    } else {
                        if (bgWall) {
                            for (m in r.getMarkersOfType("NoBgWall")) {
                                if (cx >= r.x + m.cx && cy >= r.y + m.cy && cx < r.x + m.cx + m.width && cy < r.y + m.cy + m.height) {
                                    bgWall = false;
                                }
                            }
                        }
                    }
                    if (bgWall) {
                        var var1373: Int = cx + cy * this.wid;
                        var decoGrid38: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid38[var1373];
                        decoGrid38[var1373] = varrmw0 | 8;
                    }
                }
            }
        }
        for (cx1 in 0...this.wid) {
            for (cy1 in 0...this.hei) {
                var spotK4: Int = 12;
                var var1393: Int = cx1 + cy1 * this.wid;
                var var1396: Bool;
                if (var1393 >= this.fastSpots.length) {
                    var1396 = false;
                } else {
                    var var37: SpotFlags = this.fastSpots[var1393];
                    if (var37 != null && (spotK4 > 31 ? var37.high : var37.low) & 1 << spotK4 != 0) { var1396 = true; } else { var1396 = false; }
                }
                var var1428: Bool;
                if (var1396) {
                    var spotK5: Int = 12;
                    var var1412: Int = cx1 + (cy1 - 1) * this.wid;
                    var var1415: Bool;
                    if (var1412 >= this.fastSpots.length) {
                        var1415 = false;
                    } else {
                        var var1418: SpotFlags = this.fastSpots[var1412];
                        if (var1418 != null && (spotK5 > 31 ? var1418.high : var1418.low) & 1 << spotK5 != 0) { var1415 = true; } else { var1415 = false; }
                    }
                    var1428 = !var1415;
                } else {
                    var1428 = false;
                }
                if (var1428) {
                    var var1432: Int = cx1 + cy1 * this.wid;
                    var decoGrid39: Array<Int> = this.decoGrid;
                    var varrmw0: Int = decoGrid39[var1432];
                    decoGrid39[var1432] = varrmw0 | 67108864;
                }
                var var1461: Bool;
                if (cx1 >= 0 && cx1 < this.wid && cy1 >= 0 && cy1 < this.hei) {
                    var1461 = this.collisions[cx1 + cy1 * this.wid] & 225 == 1;
                } else {
                    var1461 = true;
                }
                if (var1461) {
                    var var1464: Int = cx1 + cy1 * this.wid;
                    var decoGrid40: Array<Int> = this.decoGrid;
                    var varrmw0: Int = decoGrid40[var1464];
                    decoGrid40[var1464] = varrmw0 | 64;
                    var var1530: Bool;
                    var hit2 = if (cx1>=0 && cx1<this.wid && cy1>=0 && cy1<this.hei) { if(this.collisions[cx1+cy1*this.wid]&8!=0) {
                            var below = cy1+1; if ((cx1>=0 && cx1<this.wid && below>=0 && below<this.hei ? this.collisions[cx1+below*this.wid]&1!=0:true)) {
                                var above = cy1-1; cx1>=0 && cx1<this.wid && above>=0 && above<this.hei && this.collisions[cx1+above*this.wid]&512!=0;
                            } else true;
                        } else false;  } else false;var1530=hit2;
                    if (var1530) {
                        var var1533: Int = cx1 + cy1 * this.wid;
                        var decoGrid41: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid41[var1533];
                        decoGrid41[var1533] = varrmw0 | 128;
                    }
                } else {
                    var flags = this.collisions[cx1+cy1*this.wid]; if (flags&160!=0 && flags&256==0){
                        var var1563: Int = cx1 + cy1 * this.wid;
                        var decoGrid42: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid42[var1563];
                        decoGrid42[var1563] = varrmw0 | 256;
                    } else {
                        var var1596: Bool;
                        if (cy1 < this.hei - 1) {
                            var var1586: Int = this.collisions[cx1 + (cy1 + 1) * this.wid];
                            var1596 = var1586 & 160 != 0 && var1586 & 256 == 0;
                        } else {
                            var1596 = false;
                        }
                        if (var1596) {
                            var var1599: Int = cx1 + cy1 * this.wid;
                            var decoGrid43: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid43[var1599];
                            decoGrid43[var1599] = varrmw0 | 8192;
                        }
                    }
                    if(cy1 < this.hei-1 && cx1>=0 && cx1<this.wid && cy1>=0 && cy1<this.hei && this.collisions[cx1+cy1*this.wid]&512!=0){
                        var var1633: Int = cx1 + cy1 * this.wid;
                        var decoGrid44: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid44[var1633];
                        decoGrid44[var1633] = varrmw0 | 1073741824;
                    } else {
                        var var1667:Bool;if(cy1<this.hei-1){var nxt=cy1+1;var1667=(cx1>=0 && cx1<this.wid && nxt>=0 && nxt<this.hei ? this.collisions[cx1+nxt*this.wid]&225==1:true);} else var1667=false;
                        if (var1667) {
                            var var1670 = cx1 + cy1 * this.wid;
                            var var1671 = this.decoGrid;
                            var var1673 = var1671[var1670];
                            var1671[var1670] = var1673 | 512;
                            var var1684 = cy1 + 1;
                            var hit4 = if (cx1>=0 && cx1<this.wid && var1684>=0 && var1684<this.hei) { if(this.collisions[cx1+var1684*this.wid]&8!=0) {
                                    var below = var1684+1; if ((cx1>=0 && cx1<this.wid && below>=0 && below<this.hei ? this.collisions[cx1+below*this.wid]&1!=0:true)) {
                                        var above = var1684-1; cx1>=0 && cx1<this.wid && above>=0 && above<this.hei && this.collisions[cx1+above*this.wid]&512!=0;
                                    } else true;
                                } else false;  } else false;var var39=hit4;
                            if (var39) {
                                var var1738 = cx1 + cy1 * this.wid;
                                var var1739 = this.decoGrid;
                                var varrmw0: Int = var1739[var1738];
                                var1739[var1738] = varrmw0 | 2048;
                            }
                            var var1752 = cy1 + 2;
                            var var1769=(cx1>=0 && cx1<this.wid && var1752>=0 && var1752<this.hei ? this.collisions[cx1+var1752*this.wid]&1!=0:true);
                            var var41:Bool;                            if (!var1769) {
                                var var1771 = cy1 + 2;
                                var var1781:Int;                                if (cx1 >= 0 && cx1 < this.wid && var1771 >= 0 && var1771 < this.hei) {
                                    var1781 = this.decoGrid[cx1 + var1771 * this.wid];
                                } else {
                                    var1781 = 0;
                                }
                                var41 = var1781 & 8 == 0;
                            } else {
                                var41 = false;
                            }
                            if (var41) {
                                var var1792 = cx1 + (cy1 + 1) * this.wid;
                                var var1793 = this.decoGrid;
                                var varrmw0: Int = var1793[var1792];
                                var1793[var1792] = varrmw0 | 1048576;
                            }
                        }
                    }
                    var var1824: Bool;
                    if (cy1 > 0) {
                        var boundary=cy1 - 1;                    if (cx1 >= 0 && cx1 < this.wid && boundary >= 0 && boundary < this.hei) {
                            var1824 = this.collisions[cx1 + boundary * this.wid] & 225 == 1;
                        } else {
                            var1824 = true;
                        }
                    } else {
                        var1824 = false;
                    }
                    if (var1824) {
                        var var1827: Int = cx1 + cy1 * this.wid;
                        var decoGrid45: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid45[var1827];
                        decoGrid45[var1827] = varrmw0 | 4194304;
                        var var1841: Int = cy1 - 1;
                        var var1895: Bool;
                        var hit3 = if (cx1>=0 && cx1<this.wid && var1841>=0 && var1841<this.hei) { if(this.collisions[cx1+var1841*this.wid]&8!=0) {
                                var below = var1841+1; if ((cx1>=0 && cx1<this.wid && below>=0 && below<this.hei ? this.collisions[cx1+below*this.wid]&1!=0:true)) {
                                    var above = var1841-1; cx1>=0 && cx1<this.wid && above>=0 && above<this.hei && this.collisions[cx1+above*this.wid]&512!=0;
                                } else true;
                            } else false;  } else false;var1895=hit3;
                        if (var1895) {
                            var var1898: Int = cx1 + cy1 * this.wid;
                            var decoGrid46: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid46[var1898];
                            decoGrid46[var1898] = varrmw0 | 4096;
                        }
                    }
                    var var1912: Int = cx1 + 1;
                    var var1929: Bool;
                    if (var1912 >= 0 && var1912 < this.wid && cy1 >= 0 && cy1 < this.hei) {
                        var1929 = this.collisions[var1912 + cy1 * this.wid] & 225 == 1;
                    } else {
                        var1929 = true;
                    }
                    var var1948: Bool;
                    if (!var1929) {
                        var boundary=cx1 - 1;                    if (boundary >= 0 && boundary < this.wid && cy1 >= 0 && cy1 < this.hei) {
                            var1948 = this.collisions[boundary + cy1 * this.wid] & 225 == 1;
                        } else {
                            var1948 = true;
                        }
                    } else {
                        var1948 = true;
                    }
                    if (var1948) {
                        var var1951: Int = cx1 + cy1 * this.wid;
                        var decoGrid47: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid47[var1951];
                        decoGrid47[var1951] = varrmw0 | 65536;
                    }
                }
            }
        }
    }

    public function parseAllPlatforms(): Void {
        this.platforms = ([] : Array<Platform>);
        for (cx in 0...this.wid) {
            for (cy in 0...this.hei) {
                var coll=(cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei ? this.collisions[cx+cy*this.wid] & 1 != 0 : true);var blocked = if(!coll) {var yy=cy-1;(cx >= 0 && cx < this.wid && yy >= 0 && yy < this.hei && this.collisions[cx+yy*this.wid] & 512 != 0);}else true; if(blocked)continue;
                var below = cy<this.hei-1 ? {var yy=cy+1;(cx >= 0 && cx < this.wid && yy >= 0 && yy < this.hei ? this.collisions[cx+yy*this.wid] & 257 == 1 : true);} : false;
                var connected:Bool;
                if(below && !(cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei && this.collisions[cx+cy*this.wid] & 512 != 0)) {
                    var previousX=cx-1;
                    var collision = (previousX >= 0 && previousX < this.wid && cy >= 0 && cy < this.hei ? this.collisions[previousX+cy*this.wid] & 257 == 1 : true);
                    var leftOpen:Bool;
                    if(collision) {
                        var x=cx-1; var y=cy-1;
                        var above=(x >= 0 && x < this.wid && y >= 0 && y < this.hei && this.collisions[x+y*this.wid] & 512 != 0);
                        var y1=y+1;
                        var ledge=(x >= 0 && x < this.wid && y1 >= 0 && y1 < this.hei && this.collisions[x+(y+1)*this.wid] & 8 != 0);
                        var side:Bool;
                        if(above) {
                            if(this.collisions[x+y*this.wid] & 1024 != 0) {
                                var x1=x-1;
                                side=(x1 >= 0 && x1 < this.wid && y >= 0 && y < this.hei && this.collisions[x-1+y*this.wid] & 8 != 0);
                            } else {
                                var x1=x+1;
                                side=(x1 >= 0 && x1 < this.wid && y >= 0 && y < this.hei && this.collisions[x+1+y*this.wid] & 8 != 0);
                            }
                        } else side=false;
                        leftOpen=!(above && (ledge || side));
                    } else leftOpen=false;
                    var candidate:Bool;
                    if(!leftOpen) {
                        var x=cx-1;var y=cy+1;
                        candidate=!(x >= 0 && x < this.wid && y >= 0 && y < this.hei ? this.collisions[x+y*this.wid] & 257 == 1 : true);
                    }else candidate=true;
                    var isSpot:Bool;
                    if(!candidate) {
                        var bit = 3;
                        var idx = cx-1+cy*this.wid;
                        if(idx >= this.fastSpots.length) isSpot=false;
                        else {
                            var spot:SpotFlags=this.fastSpots[idx];
                            isSpot=spot != null && (bit>31?spot.high:spot.low) & 1 << bit != 0;
                        }
                    }else isSpot=true;
                    if(!isSpot) {
                        var x = cx-1;
                        connected=(x >= 0 && x < this.wid && cy >= 0 && cy < this.hei && this.collisions[x+cy*this.wid] & 512 != 0);
                    }else connected=true;
                }else connected=false;
                if(connected) {
                    this.platforms.push(this.parsePlatform(cx, cy));
                }
            }
        }
        for (i in 0...this.platformGrid.length) {
            this.platformGrid[i] = null;
        }
        for (pf in this.platforms) {
            for (cx in pf.left...(pf.left+pf.wid-1+1)) {
                this.platformGrid[cx+pf.walkY*this.wid]=pf;this.platformGrid[cx+(pf.walkY+1)*this.wid]=pf;
            }
        }
        this.updateGroundYrs();
    }

    public function updateGroundYrs(): Void {
        for (pf in this.platforms) {
            for (x in pf.left...pf.left + pf.wid - 1 + 1) {
                this.groundYr[x + pf.walkY * this.wid] = 1.0;
            }
        }
    }

    public function parsePlatformAt(doorX: Int, doorY: Int): Bool {
        var oldPlatforms: Array<Platform> = ([] : Array<Platform>);
        var cx: Int = doorX - 1;
        var pf: Platform = this.platformGrid[cx + doorY * this.wid];
        if (pf != null && oldPlatforms.indexOf(pf, null) < 0) {
            oldPlatforms.push(pf);
        }
        pf = this.platformGrid[doorX + doorY * this.wid];
        if (pf != null && oldPlatforms.indexOf(pf, null) < 0) {
            oldPlatforms.push(pf);
        }
        cx = doorX + 1;
        pf = this.platformGrid[cx + doorY * this.wid];
        if (pf != null && oldPlatforms.indexOf(pf, null) < 0) {
            oldPlatforms.push(pf);
        }
        var left: Int;
        var right: Int;
        if (oldPlatforms.length > 0) {
            left = oldPlatforms[0].left;
            var var74: Platform = oldPlatforms[0];
            right = var74.left + var74.wid - 1;
            var oldPlatformsLength: Int = oldPlatforms.length;
            for (i in 1...oldPlatformsLength) {
                pf = oldPlatforms[i];
                if (pf.left < left) {
                    left = pf.left;
                }
                if (right < pf.left + pf.wid - 1) {
                    right = pf.left + pf.wid - 1;
                }
            }
        } else {
            left = doorX;
            right = doorX;
        }
        var newPlatforms: Array<Platform> = ([] : Array<Platform>);
        var cy: Int = doorY;
        for (cx in left...(right+1)) {
            var coll=(cx >= 0 && cx < this.wid && doorY >= 0 && doorY < this.hei ? this.collisions[cx+doorY*this.wid] & 1 != 0 : true); if(coll || (cx >= 0 && cx < this.wid && doorY >= 0 && doorY < this.hei && this.collisions[cx+doorY*this.wid] & 512 != 0)) continue;
            var below = doorY<this.hei-1 ? {var yy=doorY+1;(cx >= 0 && cx < this.wid && yy >= 0 && yy < this.hei ? this.collisions[cx+yy*this.wid] & 1 != 0 : true);} : false;
            var connected:Bool;
            if(below && !(cx >= 0 && cx < this.wid && doorY >= 0 && doorY < this.hei && this.collisions[cx+doorY*this.wid] & 512 != 0)) {
                var previousX=cx-1;
                var collision = (previousX >= 0 && previousX < this.wid && doorY >= 0 && doorY < this.hei ? this.collisions[previousX+doorY*this.wid] & 1 != 0 : true);
                var leftOpen:Bool;
                if(collision) {
                    var x=cx-1; var y=doorY-1;
                    var above=(x >= 0 && x < this.wid && y >= 0 && y < this.hei && this.collisions[x+y*this.wid] & 512 != 0);
                    var y1=y+1;
                    var ledge=(x >= 0 && x < this.wid && y1 >= 0 && y1 < this.hei && this.collisions[x+(y+1)*this.wid] & 8 != 0);
                    var side:Bool;
                    if(above) {
                        if(this.collisions[x+y*this.wid] & 1024 != 0) {
                            var x1=x-1;
                            side=(x1 >= 0 && x1 < this.wid && y >= 0 && y < this.hei && this.collisions[x-1+y*this.wid] & 8 != 0);
                        } else {
                            var x1=x+1;
                            side=(x1 >= 0 && x1 < this.wid && y >= 0 && y < this.hei && this.collisions[x+1+y*this.wid] & 8 != 0);
                        }
                    } else side=false;
                    leftOpen=!(above && (ledge || side));
                } else leftOpen=false;
                var candidate:Bool;
                if(!leftOpen) {
                    var x=cx-1;var y=doorY+1;
                    candidate=!(x >= 0 && x < this.wid && y >= 0 && y < this.hei ? this.collisions[x+y*this.wid] & 1 != 0 : true);
                }else candidate=true;
                var isSpot:Bool;
                if(!candidate) {
                    var bit = 3;
                    var idx = cx-1+doorY*this.wid;
                    if(idx >= this.fastSpots.length) isSpot=false;
                    else {
                        var spot:SpotFlags=this.fastSpots[idx];
                        isSpot=spot != null && (bit>31?spot.high:spot.low) & 1 << bit != 0;
                    }
                }else isSpot=true;
                if(!isSpot) {
                    var x = cx-1;
                    connected=(x >= 0 && x < this.wid && doorY >= 0 && doorY < this.hei && this.collisions[x+doorY*this.wid] & 512 != 0);
                }else connected=true;
            }else connected=false;
            if(connected) {
                newPlatforms.push(this.parsePlatform(cx, doorY));
            }
        }
        for(cx in left...(right+1)) {
            for(y in cy...(cy+1)) {
                this.platformGrid[cx+y*this.wid]=null;
            }
        }
        for(pf in oldPlatforms) {
            this.platforms.remove(pf);
        }
        for (pf in newPlatforms) {
            this.platforms.push(pf);
            for(cx in pf.left...(pf.left+pf.wid-1+1)) {
                this.platformGrid[cx+pf.walkY*this.wid]=pf;this.platformGrid[cx+(pf.walkY+1)*this.wid]=pf;
            }
        }
        this.updateGroundYrs();
        return true;
    }

    public function hasMobStatue(): Bool {
        var mobs: Array<Data.Level_mobs> = this.infos.mobs;
        var i: Int = 0;
        while (i < mobs.length) {
            var m: Rows.LevelMobsRow = mobs[i++];
            if (cast(m.props.inStone, Bool)) {
                return true;
            }
        }
        return false;
    }

    public function hasZoneDecoFlag(f: DecoFlag, cx: Int, cy: Int, width: Int, height: Int, onEveryTile: Bool = false): Bool {
        var var9: Int = cx + width;
        for (x in cx...var9) {
            var var12: Int;
            var12 = cy + height;
            for (y in cy...var12) {
                var var25: Int = (x >= 0 && x < this.wid && y >= 0 && y < this.hei ? this.decoGrid[x + y * this.wid] : 0);
                if (var25 & 1 << Type.enumIndex(f) != 0) {
                    if (!onEveryTile) {
                        return true;
                    }
                } else {
                    if (onEveryTile) {
                        return false;
                    }
                }
            }
        }
        return onEveryTile;
    }

    public function hasZoneAnyDecoFlag(f: Int, cx: Int, cy: Int, width: Int, height: Int): Bool {
        var var7: Int = cx + width;
        for (x in cx...var7) {
            var var10: Int;
            var10 = cy + height;
            for (y in cy...var10) {
                var var23: Int = (x >= 0 && x < this.wid && y >= 0 && y < this.hei ? this.decoGrid[x + y * this.wid] : 0);
                if (var23 & f != 0) {
                    return true;
                }
            }
        }
        return false;
    }

    public function removeSpot(k: Int, cx: Int, cy: Int): Void {
        var ar: Array<tool.CPoint> = this.spots.get(k);
        if (ar != null) {
            for (c in ar) {
                if (c.cx == cx && c.cy == cy) {
                    ar.remove(c);
                    break;
                }
            }
        }
        var spotFlags: SpotFlags = this.fastSpots[cx + cy * this.wid];
        if (spotFlags != null) {
            if (k > 31) {
                spotFlags.high = spotFlags.high & -1 - (1 << k);
            } else {
                spotFlags.low = spotFlags.low & -1 - (1 << k);
            }
        }
    }

    public function checkCollRect(cx: Int, cy: Int, wid: Int, hei: Int, wantedColl: Bool): Bool {
        var var7: Int = cx + wid;
        for (x in cx...var7) {
            var var10: Int;
            var10 = cy + hei;
            for (y in cy...var10) {
                var var18: Bool;
                if ((this.hasColl(x, y)) == wantedColl) {
                    if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                        if (this.collisions[x + y * this.wid] & 32 != 0) {
                            var18 = true;
                        } else if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                            if (this.collisions[x + y * this.wid] & 64 != 0) {
                                var18 = true;
                            } else if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                if (this.collisions[x + y * this.wid] & 8 != 0) {
                                    if (this.hasColl(x, y + 1)) {
                                        var18 = x >= 0 && x < this.wid && y - 1 >= 0 && y - 1 < this.hei && this.collisions[x + (y - 1) * this.wid] & 512 != 0;
                                    } else {
                                        var18 = true;
                                    }
                                } else {
                                    var18 = false;
                                }
                            } else {
                                var18 = false;
                            }
                        } else {
                            if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                if (this.collisions[x + y * this.wid] & 8 != 0) {
                                    if (this.hasColl(x, y + 1)) {
                                        var18 = x >= 0 && x < this.wid && y - 1 >= 0 && y - 1 < this.hei && this.collisions[x + (y - 1) * this.wid] & 512 != 0;
                                    } else {
                                        var18 = true;
                                    }
                                } else {
                                    var18 = false;
                                }
                            } else {
                                var18 = false;
                            }
                        }
                    } else {
                        if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                            if (this.collisions[x + y * this.wid] & 64 == 0) {
                                if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                    if (this.collisions[x + y * this.wid] & 8 != 0) {
                                        if (this.hasColl(x, y + 1)) {
                                            var18 = x >= 0 && x < this.wid && y - 1 >= 0 && y - 1 < this.hei && this.collisions[x + (y - 1) * this.wid] & 512 != 0;
                                        } else {
                                            var18 = true;
                                        }
                                    } else {
                                        var18 = false;
                                    }
                                } else {
                                    var18 = false;
                                }
                            } else {
                                var18 = true;
                            }
                        } else {
                            if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                if (this.collisions[x + y * this.wid] & 8 != 0) {
                                    if (this.hasColl(x, y + 1)) {
                                        var18 = x >= 0 && x < this.wid && y - 1 >= 0 && y - 1 < this.hei && this.collisions[x + (y - 1) * this.wid] & 512 != 0;
                                    } else {
                                        var18 = true;
                                    }
                                } else {
                                    var18 = false;
                                }
                            } else {
                                var18 = false;
                            }
                        }
                    }
                } else {
                    var18 = true;
                }
                if (var18) {
                    return false;
                }
            }
        }
        return true;
    }

    public function getRoomAt(cx: Int, cy: Int): Room {
        var id: Int = (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei ? this.cellToRoom[cx + cy * this.wid] : -1);
        if (id < 0) {
            return null;
        }
        return this.rooms[id];
    }

    public function getRoomById(id: Int): Room {
        for (r in this.rooms) {
            if (r.id == id) {
                return r;
            }
        }
        return null;
    }

    public function addSpot(k: Int, cx: Float, cy: Float): Void {
        var cx1: Int = Std.int(cx);
        var cy1: Int = Std.int(cy);
        (this.spots.get(k) : Array<tool.CPoint>).push(new tool.CPoint(cx1, cy1));
        if (this.fastSpots[cx1 + cy1 * this.wid] == null) {
            this.fastSpots[cx1 + cy1 * this.wid] = new SpotFlags();
        }
        var spotFlags: SpotFlags = this.fastSpots[cx1 + cy1 * this.wid];
        if (k > 31) {
            spotFlags.high = spotFlags.high | 1 << k;
        } else {
            spotFlags.low = spotFlags.low | 1 << k;
        }
    }

    public function getSpots(k: Int): Array<tool.CPoint> {
        if (this.spots.exists(k)) {
            return this.spots.get(k);
        }
        return ([] : Array<tool.CPoint>);
    }

    public function getGroundY(cx: Int, cy: Int): Int {
        while (true) {
            var y1: Int = cy + 1;
            var bad: Bool = this.hasColl(cx, y1);
            if (bad) {
                break;
            }
            cy++;
        }
        return cy;
    }

    public function getCeilY(cx: Int, cy: Int, ignoreOneWay: Null<Bool> = false, ignoreFakeCeil: Null<Bool> = true): Int {
        var hasCollision: Bool;
        if (this.hasColl(cx, cy - 1)) {
            var var14: Bool;
            if (cast(ignoreOneWay, Bool)) {
                var var39: Int;
                var39 = cy - 1;
                if (cx >= 0 && cx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                    if (this.collisions[cx + var39 * this.wid] & 8 != 0) {
                        if (this.hasColl(cx, var39 + 1)) {
                            var14 = ({ var probeY: Int = var39 - 1; cx >= 0 && cx < this.wid && probeY >= 0 && probeY < this.hei && this.collisions[cx + probeY * this.wid] & 512 != 0; });
                        } else {
                            var14 = true;
                        }
                    } else {
                        var14 = false;
                    }
                } else {
                    var14 = false;
                }
            } else {
                var14 = false;
            }
            hasCollision = !var14;
        } else {
            hasCollision = false;
        }
        var hasFakeCeil: Bool;
        if (!cast(ignoreFakeCeil, Bool)) {
            var spotBit0: Int = 32;
            var var97: Int = cx + (cy - 1) * this.wid;
            if (var97 >= this.fastSpots.length) {
                hasFakeCeil = false;
            } else {
                var var18: SpotFlags;
                var18 = this.fastSpots[var97];
                var var108: Bool;
                if (var18 != null) {
                    var var103: Int = (31 < spotBit0 ? var18.high : var18.low);
                    var108 = var103 & 1 << spotBit0 != 0;
                } else {
                    var108 = false;
                }
                hasFakeCeil = var108;
            }
        } else {
            hasFakeCeil = false;
        }
        while (!hasCollision) {
            if (hasFakeCeil) {
                break;
            }
            cy--;
            if (this.hasColl(cx, cy - 1)) {
                var var21: Bool;
                if (cast(ignoreOneWay, Bool)) {
                    var var131: Int;
                    var131 = cy - 1;
                    if (cx >= 0 && cx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                        if (this.collisions[cx + var131 * this.wid] & 8 != 0) {
                            if (this.hasColl(cx, var131 + 1)) {
                                var21 = ({ var probeY: Int = var131 - 1; cx >= 0 && cx < this.wid && probeY >= 0 && probeY < this.hei && this.collisions[cx + probeY * this.wid] & 512 != 0; });
                            } else {
                                var21 = true;
                            }
                        } else {
                            var21 = false;
                        }
                    } else {
                        var21 = false;
                    }
                } else {
                    var21 = false;
                }
                hasCollision = !var21;
            } else {
                hasCollision = false;
            }
            if (!cast(ignoreFakeCeil, Bool)) {
                var spotBit1: Int = 32;
                var var192: Int = cx + (cy - 1) * this.wid;
                if (var192 >= this.fastSpots.length) {
                    hasFakeCeil = false;
                } else {
                    var var198: SpotFlags;
                    var198 = this.fastSpots[var192];
                    var var207: Bool;
                    if (var198 != null) {
                        var var202: Int = (31 < spotBit1 ? var198.high : var198.low);
                        var207 = var202 & 1 << spotBit1 != 0;
                    } else {
                        var207 = false;
                    }
                    hasFakeCeil = var207;
                }
            } else {
                hasFakeCeil = false;
            }
        }
        return cy;
    }

    public function toCeilY(cx: Int, cy: Int, ignoreOneWay: Null<Bool> = false): Int {
        return cy - this.getCeilY(cx, cy, ignoreOneWay, null);
    }

    public function getLeftWall(cx: Int, cy: Int, ignoreOneWay: Null<Bool> = false): Int {
        while (true) {
            var var13: Bool;
            if (this.hasColl(cx - 1, cy)) {
                if (cast(ignoreOneWay, Bool)) {
                    var var31: Int;
                    var31 = cx - 1;
                    if (cx - 1 >= 0 && cx - 1 < this.wid && cy >= 0 && cy < this.hei) {
                        if (this.collisions[var31 + cy * this.wid] & 8 != 0) {
                            if (this.hasColl(var31, cy + 1)) {
                                var13 = var31 >= 0 && var31 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var31 + (cy - 1) * this.wid] & 512 != 0;
                            } else {
                                var13 = true;
                            }
                        } else {
                            var13 = false;
                        }
                    } else {
                        var13 = false;
                    }
                } else {
                    var13 = false;
                }
            } else {
                var13 = true;
            }
            if (!var13) {
                break;
            }
            cx--;
        }
        return cx;
    }

    public function getRightWall(cx: Int, cy: Int, ignoreOneWay: Null<Bool> = false): Int {
        while (true) {
            var var13: Bool;
            if (this.hasColl(cx + 1, cy)) {
                if (cast(ignoreOneWay, Bool)) {
                    var var31: Int;
                    var31 = cx + 1;
                    if (cx + 1 >= 0 && cx + 1 < this.wid && cy >= 0 && cy < this.hei) {
                        if (this.collisions[var31 + cy * this.wid] & 8 != 0) {
                            if (this.hasColl(var31, cy + 1)) {
                                var13 = var31 >= 0 && var31 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var31 + (cy - 1) * this.wid] & 512 != 0;
                            } else {
                                var13 = true;
                            }
                        } else {
                            var13 = false;
                        }
                    } else {
                        var13 = false;
                    }
                } else {
                    var13 = false;
                }
            } else {
                var13 = true;
            }
            if (!var13) {
                break;
            }
            cx++;
        }
        return cx;
    }

    public function getWaterSurfaceY(cx: Int, cy: Int): Float {
        var r: Room = this.getRoomAt(cx, cy);
        for (m in r.markers) {
            if (m.kind != "Water" || cx < r.x + m.cx || cx >= r.x + m.cx + m.width || cy < r.y + m.cy || cy >= r.y + m.cy + m.height) {
                continue;
            }
            return (r.y + m.cy + m.yr) * 24.0;
        }
        return 0.0;
    }

    public function hasMarker(mk: String, cx: Int, cy: Int): Bool {
        var r: Room = this.getRoomAt(cx, cy);
        if (r == null) {
            return false;
        }
        var rx: Int = cx - r.x;
        var ry: Int = cy - r.y;
        for (m in r.markers) {
            if (m.kind == mk && rx >= m.cx && rx < m.cx + m.width && ry >= m.cy && ry < m.cy + m.height) {
                return true;
            }
        }
        return false;
    }

    public function isRoomRevealedAt(cx: Int, cy: Int): Bool {
        var r: Room = this.getRoomAt(cx, cy);
        if (r != null) {
            return r.revealed;
        }
        return true;
    }

    public function revealRoomAt(cx: Int, cy: Int): Bool {
        if (this.isRoomRevealedAt(cx, cy)) {
            return false;
        }
        var r: Room = this.getRoomAt(cx, cy);
        r.revealed = true;
        return true;
    }

    public function getRoomPlatforms(rid: Int, exclusives: Bool): Array<Platform> {
        var a: Array<Platform> = ([] : Array<Platform>);
        for (p in this.platforms) {
            var var19: Bool;
            if (exclusives) {
                var pLMap: LevelMap;
                pLMap = p.lMap;
                var pLeft: Int;
                pLeft = p.left;
                var pWalkY: Int;
                pWalkY = p.walkY;
                var var31: Int = (pLeft >= 0 && pLeft < pLMap.wid && pWalkY >= 0 && pWalkY < pLMap.hei ? pLMap.cellToRoom[pLeft + pWalkY * pLMap.wid] : -1);
                if (var31 == rid) {
                    var pLMap2: LevelMap;
                    pLMap2 = p.lMap;
                    var var38: Int;
                    var38 = p.left + p.wid - 1;
                    var pWalkY2: Int;
                    pWalkY2 = p.walkY;
                    var var47: Int = (var38 >= 0 && var38 < pLMap2.wid && pWalkY2 >= 0 && pWalkY2 < pLMap2.hei ? pLMap2.cellToRoom[var38 + pWalkY2 * pLMap2.wid] : -1);
                    var19 = var47 == rid;
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
            if (!var19 && (exclusives || !p.overlapsRoom(rid))) {
                continue;
            }
            a.push(p);
        }
        return a;
    }

    public function countRoomPlatforms(rid: Int, exclusives: Bool): Int {
        var n: Int = 0;
        for (p in this.platforms) {
            var var18: Bool;
            if (exclusives) {
                var pLMap: LevelMap;
                pLMap = p.lMap;
                var pLeft: Int;
                pLeft = p.left;
                var pWalkY: Int;
                pWalkY = p.walkY;
                var var28: Int = (pLeft >= 0 && pLeft < pLMap.wid && pWalkY >= 0 && pWalkY < pLMap.hei ? pLMap.cellToRoom[pLeft + pWalkY * pLMap.wid] : -1);
                if (var28 == rid) {
                    var pLMap2: LevelMap;
                    pLMap2 = p.lMap;
                    var var35: Int;
                    var35 = p.left + p.wid - 1;
                    var pWalkY2: Int;
                    pWalkY2 = p.walkY;
                    var var44: Int = (var35 >= 0 && var35 < pLMap2.wid && pWalkY2 >= 0 && pWalkY2 < pLMap2.hei ? pLMap2.cellToRoom[var35 + pWalkY2 * pLMap2.wid] : -1);
                    var18 = var44 == rid;
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
            if (!var18 && (exclusives || !p.overlapsRoom(rid))) {
                continue;
            }
            n++;
        }
        return n;
    }

    public function initPlatformOccupation(): Void {
		for (r in this.rooms) {
			if (r == null) {
				continue;
			}
			for (m in (cast r.markers : Array<Marker>)) {
				if ((cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: Rows.ItemRowIcon; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).pfOccupationDist != null) {
					for (dx in -cast((cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: Rows.ItemRowIcon; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).pfOccupationDist, Int)...m.width + cast((cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: Rows.ItemRowIcon; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).pfOccupationDist, Int)) {
						for (dy in -cast((cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: Rows.ItemRowIcon; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).pfOccupationDist, Int)...m.height + cast((cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: Rows.ItemRowIcon; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).pfOccupationDist, Int)) {
							this.addPlatformOccupation(m.cx + r.x + dx, m.cy + r.y + dy, 0);
						}
					}
				}
			}
		}
	}

    public function addPlatformOccupation(cx: Int, cy: Int, dist: Null<Int> = 1): Void {
        if (cast(dist, Int) < 0) {
            return;
        }
        var pf: Platform = this.platformGrid[cx + cy * this.wid];
        if (pf != null) {
            pf.addOccupation(cx, dist);
        } else {
            var left: Platform = this.platformGrid[cx - 1 + cy * this.wid];
            if (left != null) {
                left.addOccupation(cx - 1, cast(dist, Int) - 1);
            }
            var right: Platform = this.platformGrid[cx + 1 + cy * this.wid];
            if (right != null) {
                right.addOccupation(cx + 1, cast(dist, Int) - 1);
            }
        }
    }

    public function parsePlatform(cx: Int, cy: Int): Platform {
        var wid: Int = 1;
        while (true) {
            var var6: Int = cx + wid;
            var var38: Bool = (cx + wid >= 0 && cx + wid < this.wid && cy >= 0 && cy < this.hei ? this.collisions[var6 + cy * this.wid] & 257 == 1 : true);
            var var127: Bool;
            if (var38) {
                var var39: Int = cx + wid;
                var var41: Int = cy - 1;
                var var56: Bool = var39 >= 0 && var39 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var39 + var41 * this.wid] & 512 != 0;
                var var14: Bool = var39 >= 0 && var39 < this.wid && var41 + 1 >= 0 && var41 + 1 < this.hei && this.collisions[var39 + (var41 + 1) * this.wid] & 8 != 0;
                var var17: Bool;
                if (var56) {
                    if (this.collisions[var39 + var41 * this.wid] & 1024 != 0) {
                        var17 = var39 - 1 >= 0 && var39 - 1 < this.wid && var41 >= 0 && var41 < this.hei && this.collisions[var39 - 1 + var41 * this.wid] & 8 != 0;
                    } else {
                        var17 = var39 + 1 >= 0 && var39 + 1 < this.wid && var41 >= 0 && var41 < this.hei && this.collisions[var39 + 1 + var41 * this.wid] & 8 != 0;
                    }
                } else {
                    var17 = false;
                }
                var127 = var56 && (var14 || var17);
            } else {
                var127 = true;
            }
            var var148: Bool;
            if (var127) {
                var var129: Int = cx + wid;
                var148 = this.hasCollEq(var129, cy + 1, 257, 1);
            } else {
                var148 = false;
            }
            var var164: Bool;
            if (var148) {
                var var153: Int = cx + wid + cy * this.wid;
                var var16: Bool;
                if (var153 >= this.fastSpots.length) {
                    var16 = false;
                } else {
                    var var21: SpotFlags;
                    var21 = this.fastSpots[var153];
                    var spotK12: Int = 3;
                    if (var21 != null && (spotK12 > 31 ? var21.high : var21.low) & 1 << spotK12 != 0) { var16 = true; } else { var16 = false; }
                }
                var164 = !var16;
            } else {
                var164 = false;
            }
            if (!var164) {
                break;
            }
            wid++;
        }
        var pf: Platform = new Platform(this, cx, cy, wid);
        var r: Room = this.getRoomAt(cx, cy);
        if (r != null) {
            r.addPlatform(pf);
        }
        var var173: Int = pf.left + pf.wid - 1 + 1;
        for (cx2 in pf.left...var173) {
            var var178: Int;
            var178 = cx2 + pf.walkY * this.wid;
            var var181: Bool;
            if (var178 >= this.fastSpots.length) {
                var181 = false;
            } else {
                var var184: SpotFlags;
                var184 = this.fastSpots[var178];
                var spotK13: Int = 5;
                if (var184 != null && (spotK13 > 31 ? var184.high : var184.low) & 1 << spotK13 != 0) { var181 = true; } else { var181 = false; }
            }
            if (var181) {
                pf.addOccupation(cx2, null);
            }
        }
        return pf;
    }

    public function buildBlurredCols(): Void {
        var hei2: Int;
        var reduce: Int = 1;
        var p: hxd.Pixels = hxd.Pixels.alloc(this.wid, this.hei, h3d.mat.Texture.nativeFormat);
        var wid2: Int = this.wid;
        for (cx in 0...wid2) {
            hei2 = this.hei;
            for (cy in 0...hei2) {
                p.setPixel(cx, cy, (this.hasColl(cx, cy) ? -1 : -16777216));
            }
        }
        var tsrc: h3d.mat.Texture = h3d.mat.Texture.fromPixels(p, null);
        var trdx: h3d.mat.Texture = new h3d.mat.Texture(this.wid >> reduce, this.hei >> reduce, [h3d.mat.Data.TextureFlags.Target], null, null);
        var tout: h3d.mat.Texture = new h3d.mat.Texture(this.wid, this.hei, [h3d.mat.Data.TextureFlags.Target], null, null);
        h3d.pass.Copy.run(tsrc, trdx, null, null);
        var blur: h3d.pass.Blur = new h3d.pass.Blur(cast 4, cast 1, cast 0, cast 1);
        blur.apply(Boot.ME.s2d.ctx, trdx, tout);
        Boot.ME.s2d.ctx.engine.clear(0, null, null);
        var v: haxe.ds.Vector<Int> = tout.capturePixels().toVector();
        var var96: Int = this.wid * this.hei;
        var var49: Array<Float> = ([] : Array<Float>);
        if (var96 > 0) {
            var49[var96 - 1] = cast(null, Float);
        }
        var out: Array<Float> = var49;
        var vLength: Int = v.length;
        for (i in 0...vLength) {
            out[i] = (v[i] & 255) / 256.0;
        }
        tsrc.dispose();
        trdx.dispose();
        tout.dispose();
        this.blurredCols = out;
    }

    public function listWalls(minHeight: Int, visibleCheck: Bool = true): Array<{ var cx: Int; var cy: Int; var dir: Int; var h: Int; }> {
        var r: Array<{ var cx: Int; var cy: Int; var dir: Int; var h: Int; }> = ([] : Array<{ var cx: Int; var cy: Int; var dir: Int; var h: Int; }>);
        var curL: { var cx: Int; var cy: Int; var dir: Int; var h: Int; } = null;
        var curR: { var cx: Int; var cy: Int; var dir: Int; var h: Int; } = null;
        var wid2: Int = this.wid;
        for (cx in 0...wid2) {
            var hei2: Int;
            hei2 = this.hei;
            for (cy in 0...hei2) {
                var hasCol: Bool;
                if (visibleCheck) {
                    hasCol = this.hasCollEq(cx, cy, 225, 1);
                } else {
                    hasCol = this.hasColl(cx, cy);
                }
                var var71: Bool;
                if (hasCol && visibleCheck) {
                    var71 = !(this.hasCollEq(cx - 1, cy, 225, 1));
                } else {
                    var71 = !(this.hasColl(cx - 1, cy));
                }
                if (var71) {
                    if (curL == null) {
                        curL = { cx: cx, cy: cy, h: 1, dir: -1 };
                    } else {
                        curL.h++;
                    }
                } else {
                    if (curL != null) {
                        if (curL.h >= minHeight) {
                            r.push(curL);
                        }
                        curL = null;
                    }
                }
                var var116: Bool;
                if (hasCol && visibleCheck) {
                    var116 = !(this.hasCollEq(cx + 1, cy, 225, 1));
                } else {
                    var116 = !(this.hasColl(cx + 1, cy));
                }
                if (var116) {
                    if (curR == null) {
                        curR = { cx: cx, cy: cy, h: 1, dir: 1 };
                    } else {
                        curR.h++;
                    }
                } else {
                    if (curR != null) {
                        if (curR.h >= minHeight) {
                            r.push(curR);
                        }
                        curR = null;
                    }
                }
            }
        }
        if (curL != null && curL.h >= minHeight) {
            r.push(curL);
        }
        if (curR != null && curR.h >= minHeight) {
            r.push(curR);
        }
        return r;
    }

    public function listDecoPlatforms(minWidth: Int, req: Int = 512, excl: Int = 2, split: Int = 0, invalidate: Int = 0): Array<DecoPlatform> {
        var r: Array<DecoPlatform> = ([] : Array<DecoPlatform>);
        var mask: Int = req | excl;
        var hei2: Int = this.hei;
        for (cy in 0...hei2) {
            var sx: Int;
            sx = -1;
            var all: Int;
            all = 0;
            var curSplit: Int;
            curSplit = 0;
            var wid2: Int;
            wid2 = this.wid;
            for (cx in 0...wid2) {
                var f: Int;
                f = this.decoGrid[cx + cy * this.wid];
                if (f & mask == req) {
                    if (f & split != curSplit && sx > -1) {
                        var var38: Int;
                        var38 = cx - sx;
                        if (cx - sx >= minWidth && all & invalidate == 0) {
                            r.push(new DecoPlatform(sx, cy, var38, all));
                        }
                        sx = -1;
                        all = 0;
                    }
                    if (sx < 0) {
                        sx = cx;
                        curSplit = f & split;
                    }
                    all = all | f;
                } else {
                    if (sx > -1) {
                        var var47: Int;
                        var47 = cx - sx;
                        if (cx - sx >= minWidth && all & invalidate == 0) {
                            r.push(new DecoPlatform(sx, cy, var47, all));
                        }
                        sx = -1;
                        all = 0;
                    }
                }
            }
            if (sx > -1) {
                var var56: Int;
                var56 = this.wid - sx;
                if (var56 >= minWidth && all & invalidate == 0) {
                    r.push(new DecoPlatform(sx, cy, var56, all));
                }
                sx = -1;
                all = 0;
            }
        }
        return r;
    }

    public function listWallTransitions(innerSel: Selector, outerSel: Selector, borderSel: Selector, upInnerSel: Selector, upOuterSel: Selector): Array<DecoTransition> {
        var result: Array<DecoTransition> = ([] : Array<DecoTransition>);
        var leftTransitions: Array<DecoTransition> = ([] : Array<DecoTransition>);
        var rightTransitions: Array<DecoTransition> = ([] : Array<DecoTransition>);
        var segs: Array<Segment> = this.parser.getTransitionSegments(3, innerSel, outerSel);
        var s: Segment = null;
        var topSize: Int;
        var botSize: Int;
        var size: Int;
        for (s_it in segs) {
            s = s_it;
            topSize = this.parser.scanTransition(s.a.x, s.a.y, 1, borderSel, innerSel);
            botSize = this.parser.scanTransition(s.a.x, s.b.y, 1, innerSel, borderSel);
            if (topSize < botSize) {
                size = topSize;
            } else {
                size = botSize;
            }
            var aX: Int;
            aX = s.a.x;
            var var57: Int;
            var57 = s.b.y - 1;
            var var64: Int = (aX >= 0 && aX < this.wid && var57 >= 0 && var57 < this.hei ? this.decoGrid[aX + var57 * this.wid] : 0);
            if (var64 & 131072 != 0 && size > 1) {
                size = 1;
            }
            if (size > 0) {
                var t: DecoTransition;
                t = new DecoTransition(s.a.x, s.a.y, size, s.b.y - s.a.y, Direction.Right);
                result.push(t);
                leftTransitions.push(t);
            }
        }
        segs = this.parser.getTransitionSegments(1, innerSel, outerSel);
        var s: Segment = null;
        for (s_it in segs) {
            s = s_it;
            topSize = this.parser.scanTransition(s.a.x - 1, s.a.y, 3, borderSel, innerSel);
            botSize = this.parser.scanTransition(s.a.x - 1, s.b.y, 3, innerSel, borderSel);
            if (topSize < botSize) {
                size = topSize;
            } else {
                size = botSize;
            }
            var var108: Int;
            var108 = s.a.x - 1;
            var var112: Int;
            var112 = s.b.y - 1;
            var var122: Int = (var108 >= 0 && var108 < this.wid && var112 >= 0 && var112 < this.hei ? this.decoGrid[var108 + var112 * this.wid] : 0);
            if (var122 & 131072 != 0 && size > 1) {
                size = 1;
            }
            if (size > 0) {
                var t1: DecoTransition;
                t1 = new DecoTransition(s.a.x - size, s.a.y, size, s.b.y - s.a.y, Direction.Left);
                result.push(t1);
                rightTransitions.push(t1);
            }
        }
        segs = this.parser.getTransitionSegments(2, innerSel, outerSel);
        var s: Segment = null;
        var leftSize: Int;
        var rightSize: Int;
        for (s_it in segs) {
            s = s_it;
            leftSize = this.parser.scanTransition(s.a.x, s.a.y - 1, 0, borderSel, innerSel);
            rightSize = this.parser.scanTransition(s.b.x, s.a.y - 1, 0, innerSel, borderSel);
            if (leftSize < rightSize) {
                size = leftSize;
            } else {
                size = rightSize;
            }
            if (size > 0) {
                result.push(new DecoTransition(s.a.x, s.a.y - size, s.b.x - s.a.x, size, Direction.Up));
            }
        }
        segs = this.parser.getTransitionSegments(0, upInnerSel, upOuterSel);
        for (s in segs) {
            leftSize = this.parser.scanTransition(s.a.x, s.a.y, 2, borderSel, upInnerSel);
            rightSize = this.parser.scanTransition(s.b.x, s.a.y, 2, upInnerSel, borderSel);
            if (leftSize < rightSize) {
                size = leftSize;
            } else {
                size = rightSize;
            }
            if (size > 0) {
                result.push(new DecoTransition(s.a.x, s.a.y, s.b.x - s.a.x, size, Direction.Down));
            }
        }
        for (lt in leftTransitions) {
            for (rt in rightTransitions) {
                if (rt.xmin >= lt.xmin && rt.xmin < lt.xmax) {
                    var ltXmin: Int;
                    ltXmin = lt.xmin;
                    var var232: Int;
                    var232 = rt.xmax - rt.xmin >> 1;
                    rt.xmin = lt.xmax = ltXmin + var232;
                }
            }
        }
        return result;
    }

    public function maxHist(stack: CustomStack, row: Array<Int>, rect: h2d.col.Bounds): Int {
        var maxArea: Int = 0;
        var i: Int = 0;
        while (i < row.length) {
            if (stack.length == 0 || row[stack.v[stack.length - 1]] <= row[i]) {
                var var38: Int = i;
                i++;
                if (stack.length + 1 > stack.v.length) {
                    var var48: Int = stack.v.length * 3 >> 1;
                    var var53: Array<Int> = ([] : Array<Int>);
                    if (var48 > 0) {
                        var53[var48 - 1] = cast(null, Int);
                    }
                    (cast var53 : hl.types.ArrayBase).blit(0, cast stack.v, 0, stack.length);
                    stack.v = var53;
                }
                stack.v[stack.length++] = var38;
            } else {
                stack.length--;
                var var81: Int = row[stack.v[stack.length]];
                var var85: Int = 0;
                var var86: Int = i;
                if (stack.length != 0) {
                    var var99: Int = stack.v[stack.length - 1] + 1;
                    var85 = var99;
                    var86 = i - var99;
                }
                var varArea: Int = var81 * var86;
                if (maxArea < varArea) {
                    maxArea = varArea;
                    var var18: Float = -var81 + 1;
                    rect.xMin = var85;
                    rect.yMin = var18;
                    rect.xMax = (var85 : Float) + var86;
                    rect.yMax = var18 + var81;
                }
            }
        }
        while (stack.length != 0) {
            stack.length--;
            var var120: Int = row[stack.v[stack.length]];
            var var124: Int = 0;
            var var125: Int = i;
            if (stack.length != 0) {
                var var138: Int = stack.v[stack.length - 1] + 1;
                var124 = var138;
                var125 = i - var138;
            }
            var varArea2: Int = var120 * var125;
            if (maxArea < varArea2) {
                maxArea = varArea2;
                var var144: Float = -var120 + 1;
                rect.xMin = var124;
                rect.yMin = var144;
                rect.xMax = (var124 : Float) + var125;
                rect.yMax = var144 + var120;
            }
        }
        return maxArea;
    }

    public function findBiggestRect(req: Int, excl: Int, tmpStack: CustomStack, tmpRow: Array<Int>, maxRect: h2d.col.Bounds): Int {
        var mask: Int = req | excl;
        var maxArea: Int = 0;
        var tmpRect: h2d.col.Bounds = new h2d.col.Bounds();
        var wid2: Int = this.wid;
        for (cx in 0...wid2) {
            tmpRow[cx] = 0;
        }
        var hei2: Int = this.hei;
        for (cy in 0...hei2) {
            var wid3: Int;
            wid3 = this.wid;
            for (cx in 0...wid3) {
                var var34: Int = (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei ? this.decoGrid[cx + cy * this.wid] : 0);
                if (var34 & mask == req) {
                    var varrmw0: Int;
                    varrmw0 = tmpRow[cx];
                    tmpRow[cx] = varrmw0 + 1;
                } else {
                    tmpRow[cx] = 0;
                }
            }
            var area: Int;
            area = this.maxHist(tmpStack, tmpRow, tmpRect);
            if (maxArea < area) {
                maxArea = area;
                maxRect.load(tmpRect);
                maxRect.xMin += 0.0;
                maxRect.xMax += 0.0;
                maxRect.yMin += cy;
                maxRect.yMax += cy;
            }
        }
        return maxArea;
    }

    public function listDecoZones(req: Int, minArea: Int, excl: Int = 2): Array<DecoZone> {
        for (var8 in 0...this.hei) {
            for (var11 in 0...this.wid) {
                var flags: Int = (var11 >= 0 && var11 < this.wid && var8 >= 0 && var8 < this.hei ? this.decoGrid[var11 + var8 * this.wid] : 0);
                flags &= ~1;
            }
        }
        excl = excl | 1;
        var result: Array<DecoZone> = ([] : Array<DecoZone>);
        var tmpStack: CustomStack = new CustomStack();
        var rowLen: Int = this.wid;
        var var63: Array<Int> = ([] : Array<Int>);
        if (rowLen > 0) {
            var63[rowLen - 1] = cast(null, Int);
        }
        var tmpRow: Array<Int> = var63;
        while (true) {
            var maxRect: h2d.col.Bounds = new h2d.col.Bounds();
            var maxArea: Int = this.findBiggestRect(req, excl, tmpStack, tmpRow, maxRect);
            if (maxArea < minArea) {
                break;
            }
            var cx: Int = Std.int(maxRect.xMin);
            var cy: Int = Std.int(maxRect.yMin);
            var cw: Int = Std.int(maxRect.xMax - maxRect.xMin);
            var ch: Int = Std.int(maxRect.yMax - maxRect.yMin);
            var var31: DecoFlag = DecoFlag.Tmp;
            for (var77 in 0...ch) {
                for (var34 in 0...cw) {
                    var var79: Int;
                    var79 = cx + var34 + (cy + var77) * this.wid;
                    var grid: Array<Int> = this.decoGrid;
                    var bit: Int = 1 << Type.enumIndex(var31);
                    var merged: Int = grid[var79] | bit;
                    grid[var79] = merged;
                }
            }
            var z: DecoZone = new DecoZone(null, null, null, null);
            z.xmin = cx;
            z.ymin = cy;
            z.xmax = cx + cw;
            z.ymax = cy + ch;
            result.push(z);
            if ((result.length : Int) % 15 == 0) {
                Boot.tryRender();
            }
        }
        for (r in result) {
            r.init(this);
        }
        return result;
    }

    public function getCollisionPolygons(): Array<Polygon> {
        var parser: Parser = new Parser(cast this.collisions, this.wid, this.hei);
        var mask: Int = 253;
        return parser.getCollisionPolygons(new Selector(1, mask, Compare.Equal, null, null));
    }

    public inline function hasColl(cx: Int, cy: Int): Bool {
        if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
            return this.collisions[cx + cy * this.wid] & 1 != 0;
        }
        return true;
    }

    public inline function hasCollMask(cx: Int, cy: Int, mask: Int): Bool {
        if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
            return this.collisions[cx + cy * this.wid] & mask != 0;
        }
        return true;
    }

    extern public inline function isSlope(cx: Int, cy: Int): Bool {
        return cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei && this.collisions[cx + cy * this.wid] & 512 != 0;
    }

    public inline function hasCollEq(cx: Int, cy: Int, mask: Int, v: Int): Bool {
        if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
            return this.collisions[cx + cy * this.wid] & mask == v;
        }
        return true;
    }
}

abstract CollisionData(Dynamic) from Dynamic to Dynamic {
    public static function fromColType(type: ColType): Int {
        var var1: Int = Type.enumIndex(type);
        switch (var1) {
            case 0:
                var1 = 0;
            case 1:
                var1 = 3;
            case 2:
                var1 = 11;
            case 3:
                var1 = 16;
            case 4:
                var1 = 65;
            case 5:
                var1 = 35;
            case 6:
                var1 = 512;
            case 7:
                var1 = 1536;
        }
        return var1;
    }
}

class CustomStack {
    public var v: Array<Int>;
    public var length: Int;

    public function new() {
        var var1: Array<Int> = ([] : Array<Int>);
        var1[127] = cast(null, Int);
        this.v = var1;
    }
}

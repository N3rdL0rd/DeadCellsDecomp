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
            var mobDmgTier: Int = this.mobDmgTier;
            this.mobDmgTier = Const.getAdjustedMobTier(mobDmgTier, h.brutalityTier + h.tacticTier + h.survivalTier);
        }
        var n: Int = wid * hei;
        var collisions: Array<Int> = ([] : Array<Int>);
        if (n > 0) {
            collisions[n - 1] = cast(null, Int);
        }
        this.collisions = cast collisions;
        var n2: Int = wid * hei;
        var groundYr: Array<Float> = ([] : Array<Float>);
        if (n2 > 0) {
            groundYr[n2 - 1] = cast(null, Float);
        }
        this.groundYr = cast groundYr;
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
        var biome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<{ @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; }>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = (this.forcedBiome != null ? Data.biome.byId.get(this.forcedBiome) : (this.infos : Data.Level).biome);
        this.biome = biome;
        this.platforms = new Array();
        var n: Int = this.wid * this.hei;
        var platformGrid: Array<Platform> = ([] : Array<Platform>);
        if (n > 0) {
            platformGrid[n - 1] = cast null;
        }
        this.platformGrid = platformGrid;
        var xMax: Float = this.wid * 24;
        var yMax: Int = this.hei * 24;
        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
        bounds.xMin = 0.0;
        bounds.yMin = 0.0;
        bounds.xMax = xMax;
        bounds.yMax = yMax;
        this.bounds = bounds;
        var n2: Int = this.wid * this.hei;
        var cellToRoom: Array<Int> = ([] : Array<Int>);
        if (n2 > 0) {
            cellToRoom[n2 - 1] = cast(null, Int);
        }
        this.cellToRoom = cellToRoom;
        var cellToRoomLength: Int = this.cellToRoom.length;
        for (i in 0...cellToRoomLength) {
            this.cellToRoom[i] = -1;
        }
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            var n3: Int;
            n3 = r.x + r.wid;
            for (cx in r.x...n3) {
                var n4: Int;
                n4 = r.y + r.hei;
                for (cy in r.y...n4) {
                    this.cellToRoom[cx + cy * this.wid] = r.id;
                }
            }
        }
        var wid: Int = this.wid;
        for (cx in 0...wid) {
            var hei: Int;
            hei = this.hei;
            for (cy in 0...hei) {
                var flag: Bool;
                if (cy >= 2) {
                    if (this.collisions[cx + cy * this.wid] & 16 != 0) {
                        if (this.collisions[cx + (cy - 2) * this.wid] & 16 == 0) {
                            flag = cx < 0 || cx >= this.wid || cy - 1 < 0 || cy - 1 >= this.hei || this.collisions[cx + (cy - 1) * this.wid] & 1 != 0;
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                var flag2: Bool = (flag ? cx < 0 || cx >= this.wid || cy - 2 < 0 || cy - 2 >= this.hei || this.collisions[cx + (cy - 2) * this.wid] & 1 != 0 : false);
                if (flag2) {
                    var ly: Int;
                    ly = cy;
                    while (this.collisions[cx + ly * this.wid] & 16 != 0) {
                        var d: Int;
                        d = this.collisions[cx + ly * this.wid];
                        d = d & -17;
                        var collisions: Array<Int>;
                        collisions = cast this.collisions;
                        var cellIdx: Int;
                        cellIdx = cx + ly * this.wid;
                        collisions[cellIdx] = d;
                        ly++;
                    }
                }
                if (cy < this.hei - 1) {
                    if (this.collisions[cx + cy * this.wid] & 512 != 0) {
                        if (this.collisions[cx + (cy + 1) * this.wid] & 1 == 0) {
                            var c: Int;
                            c = this.collisions[cx + (cy + 1) * this.wid];
                            var c1: Int;
                            c1 = c | 1 | 8 | 128 | 2;
                            c = c1;
                            this.collisions[cx + (cy + 1) * this.wid] = c1;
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
            var prevDiff: Int = y - d - 1;
            var flag: Bool;
            if (x >= 0 && x < this.wid && prevDiff >= 0 && prevDiff < this.hei) {
                if (this.collisions[x + prevDiff * this.wid] & 8 != 0) {
                    if (this.hasColl(x, prevDiff + 1)) {
                        flag = ({ var probeY: Int = prevDiff - 1; x >= 0 && x < this.wid && probeY >= 0 && probeY < this.hei && this.collisions[x + probeY * this.wid] & 512 != 0; });
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag) {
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
                            var high: Int = (k > 31 ? v.high : v.low);
                            if (high & 1 << k != 0) {
                                (this.spots.get(k) : Array<tool.CPoint>).push(new tool.CPoint(cx, cy));
                            }
                        }
                    }
                }
            }
        } else {
            var n: Int = this.wid * this.hei;
            var fastSpots: Array<SpotFlags> = ([] : Array<SpotFlags>);
            if (n > 0) {
                fastSpots[n - 1] = cast null;
            }
            this.fastSpots = cast fastSpots;
            for (cx in 0...this.wid) {
                for (cy in 0...this.hei) {
                    if (this.collisions[cx + cy * this.wid] & 16 != 0) {
                        this.addSpot(0, cx, cy);
                        if (this.collisions[cx + (cy - 1) * this.wid] & 16 == 0) {
                            this.addSpot(0, cx, cy - 1);
                            this.addSpot(1, cx, cy - 2);
                            var c: Int = this.collisions[cx + (cy - 1) * this.wid];
                            c = c | 8;
                            var collisions: Array<Int> = cast this.collisions;
                            collisions[cx + (cy - 1) * this.wid] = c;
                        }
                        if (this.collisions[cx + (cy + 1) * this.wid] & 16 == 0) {
                            this.addSpot(2, cx, cy);
                        }
                    }
                    if (this.collisions[cx + cy * this.wid] & 512 != 0 && cy < this.hei - 1) {
                        this.addSpot(21, cx, cy + 1);
                    }
                    var flag: Bool;
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        flag = this.collisions[cx + cy * this.wid] & 1 != 0;
                    } else {
                        flag = true;
                    }
                    var noCollBit: Bool;
                    if (!flag) {
                        var belowCy: Int = cy + 1;
                        noCollBit = !(cx >= 0 && cx < this.wid && belowCy >= 0 && belowCy < this.hei ? this.collisions[cx + belowCy * this.wid] & 1 != 0 : true);
                    } else {
                        noCollBit = false;
                    }
                    if (noCollBit) {
                        var leftCx: Int = cx - 1;
                        var flag4: Bool;
                        if (leftCx >= 0 && leftCx < this.wid && cy >= 0 && cy < this.hei) {
                            flag4 = this.collisions[leftCx + cy * this.wid] & 1 != 0;
                        } else {
                            flag4 = true;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var leftCx: Int = cx - 1;
                            flag5 = !(leftCx >= 0 && leftCx < this.wid && cy >= 0 && cy < this.hei && this.collisions[leftCx + cy * this.wid] & 32 != 0);
                        } else {
                            flag5 = false;
                        }
                        var value = if (flag5 && this.topWallTopDist(cx, cy, -1) >= 2) {
                            var rightCx: Int = cx + 1;
                            if ((rightCx >= 0 && rightCx < this.wid && cy >= 0 && cy < this.hei ? this.collisions[rightCx + cy * this.wid] & 1 != 0 : true)) {
                                var rightCx: Int = cx + 1;
                                var belowCy: Int = cy + 1;
                                if (!(rightCx >= 0 && rightCx < this.wid && belowCy >= 0 && belowCy < this.hei ? this.collisions[rightCx + belowCy * this.wid] & 1 != 0 : true)) {
                                    var rightCx: Int = cx + 1;
                                    var aboveCy: Int = cy - 1;
                                    !(rightCx >= 0 && rightCx < this.wid && aboveCy >= 0 && aboveCy < this.hei ? this.collisions[rightCx + aboveCy * this.wid] & 1 != 0 : true);
                                } else {
                                    false;
                                }
                            } else {
                                true;
                            }
                        } else {
                            false;
                        };
                        if (value) {
                            this.addSpot(19, cx, cy);
                        }
                        var rightCx: Int = cx + 1;
                        var flag6: Bool;
                        if (rightCx >= 0 && rightCx < this.wid && cy >= 0 && cy < this.hei) {
                            flag6 = this.collisions[rightCx + cy * this.wid] & 1 != 0;
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var rightCx: Int = cx + 1;
                            flag7 = !(rightCx >= 0 && rightCx < this.wid && cy >= 0 && cy < this.hei && this.collisions[rightCx + cy * this.wid] & 32 != 0);
                        } else {
                            flag7 = false;
                        }
                        var value2 = if (flag7 && this.topWallTopDist(cx, cy, 1) >= 2) {
                            var leftCx: Int = cx - 1;
                            if ((leftCx >= 0 && leftCx < this.wid && cy >= 0 && cy < this.hei ? this.collisions[leftCx + cy * this.wid] & 1 != 0 : true)) {
                                var leftCx: Int = cx - 1;
                                var belowCy: Int = cy + 1;
                                if (!(leftCx >= 0 && leftCx < this.wid && belowCy >= 0 && belowCy < this.hei ? this.collisions[leftCx + belowCy * this.wid] & 1 != 0 : true)) {
                                    var leftCx: Int = cx - 1;
                                    var aboveCy: Int = cy - 1;
                                    !(leftCx >= 0 && leftCx < this.wid && aboveCy >= 0 && aboveCy < this.hei ? this.collisions[leftCx + aboveCy * this.wid] & 1 != 0 : true);
                                } else {
                                    false;
                                }
                            } else {
                                true;
                            }
                        } else {
                            false;
                        };
                        if (value2) {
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
                                        var n17: Int = r.x + m.cx + x;
                                        var n18: Int = r.y + m.cy + y + 1;
                                        var flag8: Bool;
                                        if (n17 >= 0 && n17 < this.wid && n18 >= 0 && n18 < this.hei) {
                                            flag8 = this.collisions[n17 + n18 * this.wid] & 1 != 0;
                                        } else {
                                            flag8 = true;
                                        }
                                        var flag9: Bool;
                                        if (!flag8) {
                                            var n19: Int = r.x + m.cx + x;
                                            var n20: Int = r.y + m.cy + y - 1;
                                            if (n19 >= 0 && n19 < this.wid && n20 >= 0 && n20 < this.hei) {
                                                flag9 = this.collisions[n19 + n20 * this.wid] & 1 != 0;
                                            } else {
                                                flag9 = true;
                                            }
                                        } else {
                                            flag9 = true;
                                        }
                                        var flag10: Bool;
                                        if (!flag9) {
                                            var n21: Int = r.x + m.cx + x - 1;
                                            var n22: Int = r.y + m.cy + y;
                                            if (n21 >= 0 && n21 < this.wid && n22 >= 0 && n22 < this.hei) {
                                                flag10 = this.collisions[n21 + n22 * this.wid] & 1 != 0;
                                            } else {
                                                flag10 = true;
                                            }
                                        } else {
                                            flag10 = true;
                                        }
                                        var flag11: Bool;
                                        if (!flag10) {
                                            var n23: Int = r.x + m.cx + x + 1;
                                            var n24: Int = r.y + m.cy + y;
                                            if (n23 >= 0 && n23 < this.wid && n24 >= 0 && n24 < this.hei) {
                                                flag11 = this.collisions[n23 + n24 * this.wid] & 1 != 0;
                                            } else {
                                                flag11 = true;
                                            }
                                        } else {
                                            flag11 = true;
                                        }
                                        if (flag11) {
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
                                        var n25: Int = r.x + m.cx + x;
                                        var n26: Int = r.y + m.cy + y;
                                        var flag12: Bool;
                                        if (n25 >= 0 && n25 < this.wid && n26 >= 0 && n26 < this.hei) {
                                            flag12 = this.collisions[n25 + n26 * this.wid] & 1 != 0;
                                        } else {
                                            flag12 = true;
                                        }
                                        if (!flag12) {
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
                                        var n27: Int = r.x + m.cx + x;
                                        var n28: Int = r.y + m.cy + y;
                                        var cellIdx: Int = n27 + n28 * this.wid;
                                        var flag13: Bool;
                                        if (cellIdx >= this.fastSpots.length) {
                                            flag13 = false;
                                        } else {
                                            var fastSpot: SpotFlags = this.fastSpots[cellIdx];
                                            if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag13 = true; } else { flag13 = false; }
                                        }
                                        if (flag13) {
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
                    var flag14: Bool;
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        flag14 = this.collisions[cx + cy * this.wid] & 1 != 0;
                    } else {
                        flag14 = true;
                    }
                    if (flag14) {
                        var belowCy: Int = cy + 1;
                        var flag15: Bool;
                        if (cx >= 0 && cx < this.wid && belowCy >= 0 && belowCy < this.hei) {
                            flag15 = this.collisions[cx + belowCy * this.wid] & 1 != 0;
                        } else {
                            flag15 = true;
                        }
                        var flag16: Bool;
                        if (!flag15) {
                            var spotK2: Int = 0;                        var cellIdx: Int = cx + (cy + 1) * this.wid;
                            var flag17: Bool;
                            if (cellIdx >= this.fastSpots.length) {
                                flag17 = false;
                            } else {
                                var fastSpot2: SpotFlags = this.fastSpots[cellIdx];
                                if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag17 = true; } else { flag17 = false; }
                            }
                            flag16 = !flag17;
                        } else {
                            flag16 = false;
                        }
                        var flag18: Bool;
                        if (flag16) {
                            var spotK3: Int = 3;                        var cellIdx: Int = cx + (cy + 3) * this.wid;
                            var flag19: Bool;
                            if (cellIdx >= this.fastSpots.length) {
                                flag19 = false;
                            } else {
                                var fastSpot3: SpotFlags = this.fastSpots[cellIdx];
                                if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag19 = true; } else { flag19 = false; }
                            }
                            flag18 = !flag19;
                        } else {
                            flag18 = false;
                        }
                        if (flag18) {
                            this.addSpot(6, cx, cy + 1);
                        }
                    } else {
                        var belowCy: Int = cy + 1;
                        var flag20: Bool;
                        if (cx >= 0 && cx < this.wid && belowCy >= 0 && belowCy < this.hei) {
                            flag20 = this.collisions[cx + belowCy * this.wid] & 1 != 0;
                        } else {
                            flag20 = true;
                        }
                        if (!flag20) {
                            var rightCx: Int = cx + 1;
                            var flag21: Bool;
                            if (rightCx >= 0 && rightCx < this.wid && cy >= 0 && cy < this.hei) {
                                flag21 = this.collisions[rightCx + cy * this.wid] & 1 != 0;
                            } else {
                                flag21 = true;
                            }
                            var flag22: Bool;
                            if (!flag21) {
                                var rightCx: Int = cx + 1;
                                var y=cy + 1;                            if (rightCx >= 0 && rightCx < this.wid && y >= 0 && y < this.hei) {
                                    flag22 = this.collisions[rightCx + y * this.wid] & 1 != 0;
                                } else {
                                    flag22 = true;
                                }
                            } else {
                                flag22 = false;
                            }
                            if (flag22 && this.getGroundY(cx, cy + 1) - cy >= 2) {
                                this.addSpot(7, cx + 1, cy);
                                for (d in 0...3) {
                                    var rightCx: Int = cx + 1;
                                    var n37: Int = cy + 1 + d;
                                    var flag23: Bool;
                                    if (rightCx >= 0 && rightCx < this.wid && n37 >= 0 && n37 < this.hei) {
                                        flag23 = this.collisions[rightCx + n37 * this.wid] & 1 != 0;
                                    } else {
                                        flag23 = true;
                                    }
                                    var flag24: Bool;
                                    if (!flag23) {
                                        var rightCx: Int = cx + 1;
                                        var n39: Int = cy + 2 + d;
                                        if (rightCx >= 0 && rightCx < this.wid && n39 >= 0 && n39 < this.hei) {
                                            flag24 = this.collisions[rightCx + n39 * this.wid] & 1 != 0;
                                        } else {
                                            flag24 = true;
                                        }
                                    } else {
                                        flag24 = false;
                                    }
                                    if (flag24) {
                                        break;
                                    }
                                    this.addSpot(15, cx, cy + 1 + d);
                                }
                            }
                            var leftCx: Int = cx - 1;
                            var flag25: Bool;
                            if (leftCx >= 0 && leftCx < this.wid && cy >= 0 && cy < this.hei) {
                                flag25 = this.collisions[leftCx + cy * this.wid] & 1 != 0;
                            } else {
                                flag25 = true;
                            }
                            var flag26: Bool;
                            if (!flag25) {
                                var leftCx: Int = cx - 1;
                                var y=cy + 1;                            if (leftCx >= 0 && leftCx < this.wid && y >= 0 && y < this.hei) {
                                    flag26 = this.collisions[leftCx + y * this.wid] & 1 != 0;
                                } else {
                                    flag26 = true;
                                }
                            } else {
                                flag26 = false;
                            }
                            if (flag26 && this.getGroundY(cx, cy + 1) - cy >= 2) {
                                this.addSpot(8, cx - 1, cy);
                                for (d in 0...3) {
                                    var leftCx: Int = cx - 1;
                                    var n43: Int = cy + 1 + d;
                                    var flag27: Bool;
                                    if (leftCx >= 0 && leftCx < this.wid && n43 >= 0 && n43 < this.hei) {
                                        flag27 = this.collisions[leftCx + n43 * this.wid] & 1 != 0;
                                    } else {
                                        flag27 = true;
                                    }
                                    var flag28: Bool;
                                    if (!flag27) {
                                        var leftCx: Int = cx - 1;
                                        var n45: Int = cy + 2 + d;
                                        if (leftCx >= 0 && leftCx < this.wid && n45 >= 0 && n45 < this.hei) {
                                            flag28 = this.collisions[leftCx + n45 * this.wid] & 1 != 0;
                                        } else {
                                            flag28 = true;
                                        }
                                    } else {
                                        flag28 = false;
                                    }
                                    if (flag28) {
                                        break;
                                    }
                                    this.addSpot(14, cx, cy + 1 + d);
                                }
                            }
                        }
                        var belowCy2: Int = cy + 1;
                        var flag29: Bool;
                        if (cx >= 0 && cx < this.wid && belowCy2 >= 0 && belowCy2 < this.hei) {
                            flag29 = this.collisions[cx + belowCy2 * this.wid] & 1 != 0;
                        } else {
                            flag29 = true;
                        }
                        if (flag29) {
                            var leftCx: Int = cx - 1;
                            var flag30: Bool;
                            if (leftCx >= 0 && leftCx < this.wid && cy >= 0 && cy < this.hei) {
                                flag30 = this.collisions[leftCx + cy * this.wid] & 1 != 0;
                            } else {
                                flag30 = true;
                            }
                            var noCollBit: Bool;
                            if (flag30) {
                                var leftCx: Int = cx - 1;
                                var aboveCy: Int = cy - 1;
                                noCollBit = !(leftCx >= 0 && leftCx < this.wid && aboveCy >= 0 && aboveCy < this.hei ? this.collisions[leftCx + aboveCy * this.wid] & 1 != 0 : true);
                            } else {
                                noCollBit = false;
                            }
                            var flag32: Bool;
                            if (noCollBit && !(cx>=0 && cx<this.wid && cy>=0 && cy<this.hei && this.collisions[cx+cy*this.wid]&512!=0)) {
                                var leftCx = cx - 1; var y=cy-1;
                                flag32 = !(leftCx >= 0 && leftCx < this.wid && y >= 0 && y < this.hei && this.collisions[leftCx + y * this.wid] & 512 != 0);
                            } else {
                                flag32 = false;
                            }
                            if (flag32) {
                                this.addSpot(9, cx, cy);
                            }
                            var rightCx: Int = cx + 1;
                            var flag33: Bool;
                            if (rightCx >= 0 && rightCx < this.wid && cy >= 0 && cy < this.hei) {
                                flag33 = this.collisions[rightCx + cy * this.wid] & 1 != 0;
                            } else {
                                flag33 = true;
                            }
                            var noCollBit2: Bool;
                            if (flag33) {
                                var rightCx: Int = cx + 1;
                                var aboveCy: Int = cy - 1;
                                noCollBit2 = !(rightCx >= 0 && rightCx < this.wid && aboveCy >= 0 && aboveCy < this.hei ? this.collisions[rightCx + aboveCy * this.wid] & 1 != 0 : true);
                            } else {
                                noCollBit2 = false;
                            }
                            var flag35: Bool;
                            if (noCollBit2 && !(cx>=0 && cx<this.wid && cy>=0 && cy<this.hei && this.collisions[cx+cy*this.wid]&512!=0)) {
                                var rightCx = cx + 1; var y=cy-1;
                                flag35 = !(rightCx >= 0 && rightCx < this.wid && y >= 0 && y < this.hei && this.collisions[rightCx + y * this.wid] & 512 != 0);
                            } else {
                                flag35 = false;
                            }
                            if (flag35) {
                                this.addSpot(10, cx, cy);
                            }
                        }
                        var belowCy3: Int = cy + 1;
                        var flag36: Bool;
                        if (cx >= 0 && cx < this.wid && belowCy3 >= 0 && belowCy3 < this.hei) {
                            flag36 = this.collisions[cx + belowCy3 * this.wid] & 1 != 0;
                        } else {
                            flag36 = true;
                        }
                        if (flag36) {
                            this.addSpot(11, cx, cy);
                            var aboveCy: Int = cy - 1;
                            var flag37: Bool;
                            if (cx >= 0 && cx < this.wid && aboveCy >= 0 && aboveCy < this.hei) {
                                flag37 = this.collisions[cx + aboveCy * this.wid] & 1 != 0;
                            } else {
                                flag37 = true;
                            }
                            var flag38: Bool;
                            if (!flag37) {
                                var y=cy - 2;                            if (cx >= 0 && cx < this.wid && y >= 0 && y < this.hei) {
                                    flag38 = this.collisions[cx + y * this.wid] & 1 != 0;
                                } else {
                                    flag38 = true;
                                }
                            } else {
                                flag38 = false;
                            }
                            if (flag38) {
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
                        var flag3: Bool;
                        if ((cx>=0 && cx<this.wid && cy>=0 && cy<this.hei ? this.collisions[cx+cy*this.wid]&1 !=0 : true)) {
                            var above = cy-1;flag3=!(cx>=0 && cx<this.wid && above>=0 && above<this.hei ? this.collisions[cx+above*this.wid]&1 !=0 : true);
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            maxY = cy;
                            break;
                        }
                        cy--;
                    }
                }
                for (cx in lx...(rx+1)) {
                    var cy: Int = maxY + Std.int(cast 8);
                    this.addSpot(12, cx, cy);
                    this.addSpot(12, cx, cy + 1);
                    this.addSpot(12, cx, cy + 2);
                }
            };
            var sx: Int = -1;
            for (cx in 0...this.wid) {
                var hei: Int = this.hei;
                var prevHei: Int = hei - 1;
                var flag39: Bool;
                if (cx >= 0 && cx < this.wid && prevHei >= 0 && prevHei < this.hei) {
                    flag39 = this.collisions[cx + prevHei * this.wid] & 1 != 0;
                } else {
                    flag39 = true;
                }
                if (flag39) {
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
        var wid: Int = this.wid;
        for (cx in 0...wid) {
            var hei: Int;
            hei = this.hei;
            for (cy in 0...hei) {
                var hasColl: Bool;
                if (this.collisions[cx + cy * this.wid] & 8 != 0) {
                    hasColl = this.hasColl(cx, cy - 1);
                } else {
                    hasColl = false;
                }
                var flag: Bool;
                if (hasColl) {
                    flag = !(cx >= 0 && cx < this.wid && cy - 2 >= 0 && cy - 2 < this.hei && this.collisions[cx + (cy - 2) * this.wid] & 512 != 0);
                } else {
                    flag = false;
                }
                if (flag) {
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
                            var fromColType: Int;
                            fromColType = CollisionData.fromColType(colType);
                            this.collisions[cx + cy * this.wid] = fromColType;
                        }
                    }
                }
            }
        }
    }

    public function initDecoFlags(): Void {
        var n: Int;
        var n2: Int;
        var n3: Int = this.wid * this.hei;
        var decoGrid: Array<Int> = ([] : Array<Int>);
        if (n3 > 0) {
            decoGrid[n3 - 1] = cast(null, Int);
        }
        this.decoGrid = decoGrid;
        this.parser = new Parser(this.decoGrid, this.wid, this.hei);
        for (i in 0...this.decoGrid.length) {
            this.decoGrid[i] = 0;
        }
        var cx: Int;
        for (cx in 0...this.wid) {
            for (cy in 0...this.hei) {
                if (this.collisions[cx + cy * this.wid] & 16 != 0) {
                    if (this.collisions[cx + cy * this.wid] & 32 == 0) {
                        var cellIdx: Int = cx + cy * this.wid;
                        var decoGrid2: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid2[cellIdx];
                        decoGrid2[cellIdx] = varrmw | 16384;
                        if (this.collisions[cx + (cy - 1) * this.wid] & 16 == 0) {
                            var cellIdx: Int = cx + (cy - 1) * this.wid;
                            var decoGrid3: Array<Int> = this.decoGrid;
                            var varrmw: Int = decoGrid3[cellIdx];
                            decoGrid3[cellIdx] = varrmw | 16384;
                            var cellIdx2: Int = cx + (cy - 1) * this.wid;
                            var decoGrid4: Array<Int> = this.decoGrid;
                            var varrmw: Int = decoGrid4[cellIdx2];
                            decoGrid4[cellIdx2] = varrmw | 128;
                            var cellIdx3: Int = cx + (cy - 2) * this.wid;
                            var decoGrid5: Array<Int> = this.decoGrid;
                            var varrmw: Int = decoGrid5[cellIdx3];
                            decoGrid5[cellIdx3] = varrmw | 32768;
                        }
                    }
                }
            }
        }
        var cy: Int;
        for(r in this.rooms){
            if (r == null) {
                continue;
            }
            for (m in (cast r.markers : Array<Marker>)) {
                switch(m.kind){
                    case "ATDoorOrange", "ATMDoor", "BossDoor", "CardLockedDoor", "Door", "KeyLockedDoor":
                        var n8: Int = r.x + m.cx;
                        var n9: Int = r.y + m.cy;
                        var cellIdx: Int = n8 + n9 * this.wid;
                        var decoGrid6: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid6[cellIdx];
                        decoGrid6[cellIdx] = varrmw | 131072;
                        var n11: Int = r.x + m.cx;
                        var n12: Int = r.y + m.cy;
                        var cellIdx2: Int = n11 + (n12 - 1) * this.wid;
                        var decoGrid7: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid7[cellIdx2];
                        decoGrid7[cellIdx2] = varrmw | 131072;
                        var n14: Int = r.x + m.cx;
                        var n15: Int = r.y + m.cy;
                        var cellIdx3: Int = n14 + (n15 - 2) * this.wid;
                        var decoGrid8: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid8[cellIdx3];
                        decoGrid8[cellIdx3] = varrmw | 131072;
                    case "BreakableGround":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var n17: Int = r.x + m.cx + x;
                                var n18: Int = r.y + m.cy + y;
                                var cellIdx: Int = n17 + n18 * this.wid;
                                var decoGrid9: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid9[cellIdx];
                                decoGrid9[cellIdx] = varrmw | 262144;
                            }
                        }
                        for (x in 0...m.width) {
                            var n20: Int = r.x + m.cx + x;
                            var n21: Int = r.y + m.cy;
                            var cellIdx: Int = n20 + (n21 - 1) * this.wid;
                            var decoGrid10: Array<Int> = this.decoGrid;
                            var varrmw: Int = decoGrid10[cellIdx];
                            decoGrid10[cellIdx] = varrmw | 512;
                            var n23: Int = r.x + m.cx + x;
                            var n24: Int = r.y + m.cy;
                            var cellIdx2: Int = n23 + (n24 - 1) * this.wid;
                            var decoGrid11: Array<Int> = this.decoGrid;
                            var varrmw: Int = decoGrid11[cellIdx2];
                            decoGrid11[cellIdx2] = varrmw | 2;
                            var n26: Int = r.x + m.cx + x;
                            var n27: Int = r.y + m.cy;
                            var cellIdx3: Int = n26 + (n27 - 1) * this.wid;
                            var decoGrid12: Array<Int> = this.decoGrid;
                            var varrmw: Int = decoGrid12[cellIdx3];
                            decoGrid12[cellIdx3] = varrmw | 134217728;
                        }
                    case "BreakableOneWay":
                        for (x in 0...m.width) {
                            var n29: Int = r.x + m.cx + x;
                            var n30: Int = r.y + m.cy;
                            var cellIdx: Int = n29 + (n30 - 1) * this.wid;
                            var decoGrid13: Array<Int> = this.decoGrid;
                            var varrmw: Int = decoGrid13[cellIdx];
                            decoGrid13[cellIdx] = varrmw | 524288;
                            var n32: Int = r.x + m.cx + x;
                            var n33: Int = r.y + m.cy;
                            var cellIdx2: Int = n32 + n33 * this.wid;
                            var decoGrid14: Array<Int> = this.decoGrid;
                            var varrmw: Int = decoGrid14[cellIdx2];
                            decoGrid14[cellIdx2] = varrmw | 524288;
                        }
                    case "BreakableTile":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var n35: Int = r.x + m.cx + x;
                                var n36: Int = r.y + m.cy + y;
                                var cellIdx: Int = n35 + n36 * this.wid;
                                var decoGrid15: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid15[cellIdx];
                                decoGrid15[cellIdx] = varrmw | 32;
                                var n38: Int = r.x + m.cx + x;
                                var n39: Int = r.y + m.cy + y;
                                var cellIdx2: Int = n38 + n39 * this.wid;
                                var decoGrid16: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid16[cellIdx2];
                                decoGrid16[cellIdx2] = varrmw | 64;
                                var n41: Int = r.x + m.cx + x;
                                var n42: Int = r.y + m.cy + y;
                                var cellIdx3: Int = n41 + n42 * this.wid;
                                var decoGrid17: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid17[cellIdx3];
                                decoGrid17[cellIdx3] = varrmw | 262144;
                                var n44: Int = r.x + m.cx + x;
                                var n45: Int = r.y + m.cy + y;
                                var cellIdx4: Int = n44 + n45 * this.wid;
                                var decoGrid18: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid18[cellIdx4];
                                decoGrid18[cellIdx4] = varrmw | 2;
                                var n47: Int = r.x + m.cx + x;
                                var n48: Int = r.y + m.cy + y;
                                var cellIdx5: Int = n47 + n48 * this.wid;
                                var decoGrid19: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid19[cellIdx5];
                                decoGrid19[cellIdx5] = varrmw | 268435456;
                            }
                        }
                    case "CarnivorousPlant":
                        var n50: Int = r.x + m.cx - 1;
                        var n51: Int = r.y + m.cy;
                        var cellIdx4: Int = n50 + (n51 - 1) * this.wid;
                        var decoGrid20: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid20[cellIdx4];
                        decoGrid20[cellIdx4] = varrmw | 2;
                        var n53: Int = r.x + m.cx;
                        var n54: Int = r.y + m.cy;
                        var cellIdx5: Int = n53 + (n54 - 1) * this.wid;
                        var decoGrid21: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid21[cellIdx5];
                        decoGrid21[cellIdx5] = varrmw | 2;
                        var n56: Int = r.x + m.cx + 1;
                        var n57: Int = r.y + m.cy;
                        var cellIdx6: Int = n56 + (n57 - 1) * this.wid;
                        var decoGrid22: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid22[cellIdx6];
                        decoGrid22[cellIdx6] = varrmw | 2;
                    case "CustomDeco":
                        if(m.customId=="noHoles"){
                            for (x in 0...m.width) {
                                for (y in 0...m.height) {
                                    var n59: Int = r.x + m.cx + x;
                                    var n60: Int = r.y + m.cy + y;
                                    var cellIdx: Int = n59 + n60 * this.wid;
                                    var decoGrid23: Array<Int> = this.decoGrid;
                                    var varrmw: Int = decoGrid23[cellIdx];
                                    decoGrid23[cellIdx] = varrmw | 32;
                                }
                            }}
                    case "FakeBlackWall":
                        for (x in 0...m.width + 2) {
                            for (y in 0...m.height + 2) {
                                var n62: Int = r.x + m.cx + x - 1;
                                var n63: Int = r.y + m.cy + y;
                                var cellIdx: Int = n62 + (n63 - 1) * this.wid;
                                var decoGrid24: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid24[cellIdx];
                                decoGrid24[cellIdx] = varrmw | 268435456;
                            }
                        }
                    case "FlipPF", "UnstablePF":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var n65: Int = r.x + m.cx + x;
                                var n66: Int = r.y + m.cy + y;
                                var cellIdx: Int = n65 + (n66 - 1) * this.wid;
                                var decoGrid25: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid25[cellIdx];
                                decoGrid25[cellIdx] = varrmw | 524288;
                            }
                        }
                    case "Lava":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var n68: Int = r.x + m.cx + x;
                                var n69: Int = r.y + m.cy + y;
                                var cellIdx: Int = n68 + n69 * this.wid;
                                var decoGrid26: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid26[cellIdx];
                                decoGrid26[cellIdx] = varrmw | 2;
                            }
                        }
                    case "SecretBlackWall":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var n71: Int = r.x + m.cx + x;
                                var n72: Int = r.y + m.cy + y;
                                var cellIdx: Int = n71 + n72 * this.wid;
                                var decoGrid27: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid27[cellIdx];
                                decoGrid27[cellIdx] = varrmw | 64;
                            }
                        }
                        for (x in 0...m.width + 2) {
                            for (y in 0...m.height + 2) {
                                var n74: Int = r.x + m.cx + x - 1;
                                var n75: Int = r.y + m.cy + y;
                                var cellIdx: Int = n74 + (n75 - 1) * this.wid;
                                var decoGrid28: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid28[cellIdx];
                                decoGrid28[cellIdx] = varrmw | 268435456;
                            }
                        }
                    case "Water":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var n77: Int = r.x + m.cx + x;
                                var n78: Int = r.y + m.cy + y;
                                var cellIdx: Int = n77 + n78 * this.wid;
                                var decoGrid29: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid29[cellIdx];
                                decoGrid29[cellIdx] = varrmw | 2097152;
                            }
                        }
                }
            }
            for (kind in (cast r.loots : Array<RoomLoot>)) {
                switch ((kind : RoomLoot)) {
                    case FreeItem(cx, cy, i, onAltar):
                        var iKind: tool.InventItemKind = i.kind;
                        var kindId: String;
                        switch (iKind) {
                            case Weapon(id):
                                kindId = id;
                            case Active(id):
                                kindId = id;
                            case Talisman(id):
                                kindId = id;
                            case BagItem(id):
                                kindId = id;
                            case __D_Passive:
                                kindId = null;
                            case Consumable(id):
                                kindId = id;
                            case PreciousLoot(id):
                                kindId = id;
                            case Meta(id):
                                kindId = id;
                            case Perk(id):
                                kindId = id;
                            case Skin(id):
                                kindId = id;
                            case Head(id):
                                kindId = id;
                            case Aspect(id):
                                kindId = id;
                            case BossRushStatueUnlock(id):
                                kindId = id;
                        }
                        if (kindId == null) {
                            if (onAltar) {
                                var cellIdx: Int = cx + cy * this.wid;
                                var decoGrid30: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid30[cellIdx];
                                decoGrid30[cellIdx] = varrmw | 2;
                                var cellIdx2: Int = cx + (cy - 1) * this.wid;
                                var decoGrid31: Array<Int> = this.decoGrid;
                                var varrmw: Int = decoGrid31[cellIdx2];
                                decoGrid31[cellIdx2] = varrmw | 2;
                            }
                        } else {
                            switch (kindId) {
                                case "AnyUp", "BrutalityUp", "QuarterUp", "SurvivalUp", "TacticUp":
                                    var cellIdx: Int = cx + cy * this.wid;
                                    var decoGrid34: Array<Int> = this.decoGrid;
                                    var varrmw: Int = decoGrid34[cellIdx];
                                    decoGrid34[cellIdx] = varrmw | 2;
                                    var cellIdx2: Int = cx + (cy - 1) * this.wid;
                                    var decoGrid35: Array<Int> = this.decoGrid;
                                    var varrmw: Int = decoGrid35[cellIdx2];
                                    decoGrid35[cellIdx2] = varrmw | 2;
                                default:
                                    if(onAltar){
                                        var cellIdx: Int = cx + cy * this.wid;
                                        var decoGrid32: Array<Int> = this.decoGrid;
                                        var varrmw: Int = decoGrid32[cellIdx];
                                        decoGrid32[cellIdx] = varrmw | 2;
                                        var cellIdx2: Int = cx + (cy - 1) * this.wid;
                                        var decoGrid33: Array<Int> = this.decoGrid;
                                        var varrmw: Int = decoGrid33[cellIdx2];
                                        decoGrid33[cellIdx2] = varrmw | 2;}
                            }
                        }
                    default:
                }
            }
        }
        for (cx in 0...this.wid) {
            for (cy in 0...this.hei) {
                var flag: Bool;
                if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                    flag = this.collisions[cx + cy * this.wid] & 1 != 0;
                } else {
                    flag = true;
                }
                var noCollBit: Bool;
                if (!flag) {
                    var belowCy: Int = cy + 1;
                    noCollBit=!(cx>=0 && cx<this.wid && belowCy>=0 && belowCy<this.hei ? this.collisions[cx+belowCy*this.wid]&1!=0:true);
                } else {
                    noCollBit = false;
                }
                if (noCollBit) {
                    var rightCx: Int = cx + 1;
                    var flag5: Bool;
                    if (rightCx >= 0 && rightCx < this.wid && cy >= 0 && cy < this.hei) {
                        flag5 = this.collisions[rightCx + cy * this.wid] & 1 != 0;
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (!flag5) {
                        var rightCx: Int = cx + 1;
                        var boundary=cy + 1;                    if (rightCx >= 0 && rightCx < this.wid && boundary >= 0 && boundary < this.hei) {
                            flag6 = this.collisions[rightCx + boundary * this.wid] & 1 != 0;
                        } else {
                            flag6 = true;
                        }
                    } else {
                        flag6 = false;
                    }
                    if (flag6 && this.getGroundY(cx, cy + 1) - cy >= 2) {
                        var idx: Int = cx + 1 + cy * this.wid;
                        var decoGrid36: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid36[idx];
                        decoGrid36[idx] = varrmw | 1024;
                    }
                    var leftCx: Int = cx - 1;
                    var flag7: Bool;
                    if (leftCx >= 0 && leftCx < this.wid && cy >= 0 && cy < this.hei) {
                        flag7 = this.collisions[leftCx + cy * this.wid] & 1 != 0;
                    } else {
                        flag7 = true;
                    }
                    var flag2: Bool;
                    if (!flag7) {
                        var leftCx: Int = cx - 1;
                        var boundary=cy + 1;                    if (leftCx >= 0 && leftCx < this.wid && boundary >= 0 && boundary < this.hei) {
                            flag2 = this.collisions[leftCx + boundary * this.wid] & 1 != 0;
                        } else {
                            flag2 = true;
                        }
                    } else {
                        flag2 = false;
                    }
                    if (flag2 && this.getGroundY(cx, cy + 1) - cy >= 2) {
                        var idx: Int = cx - 1 + cy * this.wid;
                        var decoGrid37: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid37[idx];
                        decoGrid37[idx] = varrmw | 1024;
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
                    var flag8: Bool;
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        flag8 = this.collisions[cx + cy * this.wid] & 225 == 1;
                    } else {
                        flag8 = true;
                    }
                    var flag9: Bool;
                    if (flag8) {
                        flag9 = if (cx>=0 && cx<this.wid && cy>=0 && cy<this.hei) { if(this.collisions[cx+cy*this.wid]&8!=0) {
                                var below = cy+1; if ((cx>=0 && cx<this.wid && below>=0 && below<this.hei ? this.collisions[cx+below*this.wid]&1!=0:true)) {
                                    var above = cy-1; cx>=0 && cx<this.wid && above>=0 && above<this.hei && this.collisions[cx+above*this.wid]&512!=0;
                                } else true;
                            } else false;  } else false;
                    } else {
                        flag9 = true;
                    }
                    var bgWall = flag9 || (cx>=0 && cx<this.wid && cy>=0 && cy<this.hei ? this.decoGrid[cx+cy*this.wid]:0)&16384!=0 || (cx>=0 && cx<this.wid && cy>=0 && cy<this.hei && this.collisions[cx+cy*this.wid]&64!=0);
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
                        var cellIdx: Int = cx + cy * this.wid;
                        var decoGrid38: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid38[cellIdx];
                        decoGrid38[cellIdx] = varrmw | 8;
                    }
                }
            }
        }
        for (cx in 0...this.wid) {
            for (cy in 0...this.hei) {
                var spotK4: Int = 12;
                var cellIdx: Int = cx + cy * this.wid;
                var flag10: Bool;
                if (cellIdx >= this.fastSpots.length) {
                    flag10 = false;
                } else {
                    var fastSpot: SpotFlags = this.fastSpots[cellIdx];
                    if (fastSpot != null && (spotK4 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK4 != 0) { flag10 = true; } else { flag10 = false; }
                }
                var flag11: Bool;
                if (flag10) {
                    var spotK5: Int = 12;
                    var cellIdx: Int = cx + (cy - 1) * this.wid;
                    var flag12: Bool;
                    if (cellIdx >= this.fastSpots.length) {
                        flag12 = false;
                    } else {
                        var fastSpot2: SpotFlags = this.fastSpots[cellIdx];
                        if (fastSpot2 != null && (spotK5 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK5 != 0) { flag12 = true; } else { flag12 = false; }
                    }
                    flag11 = !flag12;
                } else {
                    flag11 = false;
                }
                if (flag11) {
                    var cellIdx: Int = cx + cy * this.wid;
                    var decoGrid39: Array<Int> = this.decoGrid;
                    var varrmw: Int = decoGrid39[cellIdx];
                    decoGrid39[cellIdx] = varrmw | 67108864;
                }
                var flag13: Bool;
                if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                    flag13 = this.collisions[cx + cy * this.wid] & 225 == 1;
                } else {
                    flag13 = true;
                }
                if (flag13) {
                    var cellIdx: Int = cx + cy * this.wid;
                    var decoGrid40: Array<Int> = this.decoGrid;
                    var varrmw: Int = decoGrid40[cellIdx];
                    decoGrid40[cellIdx] = varrmw | 64;
                    var hit5: Bool;
                    var hit2 = if (cx>=0 && cx<this.wid && cy>=0 && cy<this.hei) { if(this.collisions[cx+cy*this.wid]&8!=0) {
                            var below = cy+1; if ((cx>=0 && cx<this.wid && below>=0 && below<this.hei ? this.collisions[cx+below*this.wid]&1!=0:true)) {
                                var above = cy-1; cx>=0 && cx<this.wid && above>=0 && above<this.hei && this.collisions[cx+above*this.wid]&512!=0;
                            } else true;
                        } else false;  } else false;hit5=hit2;
                    if (hit5) {
                        var cellIdx: Int = cx + cy * this.wid;
                        var decoGrid41: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid41[cellIdx];
                        decoGrid41[cellIdx] = varrmw | 128;
                    }
                } else {
                    var flags = this.collisions[cx+cy*this.wid]; if (flags&160!=0 && flags&256==0){
                        var cellIdx: Int = cx + cy * this.wid;
                        var decoGrid42: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid42[cellIdx];
                        decoGrid42[cellIdx] = varrmw | 256;
                    } else {
                        var flag14: Bool;
                        if (cy < this.hei - 1) {
                            var collision: Int = this.collisions[cx + (cy + 1) * this.wid];
                            flag14 = collision & 160 != 0 && collision & 256 == 0;
                        } else {
                            flag14 = false;
                        }
                        if (flag14) {
                            var cellIdx: Int = cx + cy * this.wid;
                            var decoGrid43: Array<Int> = this.decoGrid;
                            var varrmw: Int = decoGrid43[cellIdx];
                            decoGrid43[cellIdx] = varrmw | 8192;
                        }
                    }
                    if(cy < this.hei-1 && cx>=0 && cx<this.wid && cy>=0 && cy<this.hei && this.collisions[cx+cy*this.wid]&512!=0){
                        var cellIdx: Int = cx + cy * this.wid;
                        var decoGrid44: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid44[cellIdx];
                        decoGrid44[cellIdx] = varrmw | 1073741824;
                    } else {
                        var flag15:Bool;if(cy<this.hei-1){var nxt=cy+1;flag15=(cx>=0 && cx<this.wid && nxt>=0 && nxt<this.hei ? this.collisions[cx+nxt*this.wid]&225==1:true);} else flag15=false;
                        if (flag15) {
                            var cellIdx = cx + cy * this.wid;
                            var decoGrid48 = this.decoGrid;
                            var decoGrid49 = decoGrid48[cellIdx];
                            decoGrid48[cellIdx] = decoGrid49 | 512;
                            var belowCy = cy + 1;
                            var hit4 = if (cx>=0 && cx<this.wid && belowCy>=0 && belowCy<this.hei) { if(this.collisions[cx+belowCy*this.wid]&8!=0) {
                                    var below = belowCy+1; if ((cx>=0 && cx<this.wid && below>=0 && below<this.hei ? this.collisions[cx+below*this.wid]&1!=0:true)) {
                                        var above = belowCy-1; cx>=0 && cx<this.wid && above>=0 && above<this.hei && this.collisions[cx+above*this.wid]&512!=0;
                                    } else true;
                                } else false;  } else false;var hit=hit4;
                            if (hit) {
                                var cellIdx = cx + cy * this.wid;
                                var decoGrid50 = this.decoGrid;
                                var varrmw: Int = decoGrid50[cellIdx];
                                decoGrid50[cellIdx] = varrmw | 2048;
                            }
                            var value4 = cy + 2;
                            var value5=(cx>=0 && cx<this.wid && value4>=0 && value4<this.hei ? this.collisions[cx+value4*this.wid]&1!=0:true);
                            var flag3:Bool;                            if (!value5) {
                                var value6 = cy + 2;
                                var decoGrid51:Int;                                if (cx >= 0 && cx < this.wid && value6 >= 0 && value6 < this.hei) {
                                    decoGrid51 = this.decoGrid[cx + value6 * this.wid];
                                } else {
                                    decoGrid51 = 0;
                                }
                                flag3 = decoGrid51 & 8 == 0;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var cellIdx = cx + (cy + 1) * this.wid;
                                var decoGrid52 = this.decoGrid;
                                var varrmw: Int = decoGrid52[cellIdx];
                                decoGrid52[cellIdx] = varrmw | 1048576;
                            }
                        }
                    }
                    var flag16: Bool;
                    if (cy > 0) {
                        var boundary=cy - 1;                    if (cx >= 0 && cx < this.wid && boundary >= 0 && boundary < this.hei) {
                            flag16 = this.collisions[cx + boundary * this.wid] & 225 == 1;
                        } else {
                            flag16 = true;
                        }
                    } else {
                        flag16 = false;
                    }
                    if (flag16) {
                        var cellIdx: Int = cx + cy * this.wid;
                        var decoGrid45: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid45[cellIdx];
                        decoGrid45[cellIdx] = varrmw | 4194304;
                        var aboveCy: Int = cy - 1;
                        var hit6: Bool;
                        var hit3 = if (cx>=0 && cx<this.wid && aboveCy>=0 && aboveCy<this.hei) { if(this.collisions[cx+aboveCy*this.wid]&8!=0) {
                                var below = aboveCy+1; if ((cx>=0 && cx<this.wid && below>=0 && below<this.hei ? this.collisions[cx+below*this.wid]&1!=0:true)) {
                                    var above = aboveCy-1; cx>=0 && cx<this.wid && above>=0 && above<this.hei && this.collisions[cx+above*this.wid]&512!=0;
                                } else true;
                            } else false;  } else false;hit6=hit3;
                        if (hit6) {
                            var cellIdx: Int = cx + cy * this.wid;
                            var decoGrid46: Array<Int> = this.decoGrid;
                            var varrmw: Int = decoGrid46[cellIdx];
                            decoGrid46[cellIdx] = varrmw | 4096;
                        }
                    }
                    var rightCx: Int = cx + 1;
                    var flag17: Bool;
                    if (rightCx >= 0 && rightCx < this.wid && cy >= 0 && cy < this.hei) {
                        flag17 = this.collisions[rightCx + cy * this.wid] & 225 == 1;
                    } else {
                        flag17 = true;
                    }
                    var flag18: Bool;
                    if (!flag17) {
                        var boundary=cx - 1;                    if (boundary >= 0 && boundary < this.wid && cy >= 0 && cy < this.hei) {
                            flag18 = this.collisions[boundary + cy * this.wid] & 225 == 1;
                        } else {
                            flag18 = true;
                        }
                    } else {
                        flag18 = true;
                    }
                    if (flag18) {
                        var cellIdx: Int = cx + cy * this.wid;
                        var decoGrid47: Array<Int> = this.decoGrid;
                        var varrmw: Int = decoGrid47[cellIdx];
                        decoGrid47[cellIdx] = varrmw | 65536;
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
            var oldPlatform: Platform = oldPlatforms[0];
            right = oldPlatform.left + oldPlatform.wid - 1;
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
                    var x=cx-1; var cy=doorY-1;
                    var above=(x >= 0 && x < this.wid && cy >= 0 && cy < this.hei && this.collisions[x+cy*this.wid] & 512 != 0);
                    var y1=cy+1;
                    var ledge=(x >= 0 && x < this.wid && y1 >= 0 && y1 < this.hei && this.collisions[x+(cy+1)*this.wid] & 8 != 0);
                    var side:Bool;
                    if(above) {
                        if(this.collisions[x+cy*this.wid] & 1024 != 0) {
                            var x1=x-1;
                            side=(x1 >= 0 && x1 < this.wid && cy >= 0 && cy < this.hei && this.collisions[x-1+cy*this.wid] & 8 != 0);
                        } else {
                            var x1=x+1;
                            side=(x1 >= 0 && x1 < this.wid && cy >= 0 && cy < this.hei && this.collisions[x+1+cy*this.wid] & 8 != 0);
                        }
                    } else side=false;
                    leftOpen=!(above && (ledge || side));
                } else leftOpen=false;
                var candidate:Bool;
                if(!leftOpen) {
                    var x=cx-1;var cy=doorY+1;
                    candidate=!(x >= 0 && x < this.wid && cy >= 0 && cy < this.hei ? this.collisions[x+cy*this.wid] & 1 != 0 : true);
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
            for(cy in cy...(cy+1)) {
                this.platformGrid[cx+cy*this.wid]=null;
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
        var n: Int = cx + width;
        for (x in cx...n) {
            var n2: Int;
            n2 = cy + height;
            for (y in cy...n2) {
                var decoGrid: Int = (x >= 0 && x < this.wid && y >= 0 && y < this.hei ? this.decoGrid[x + y * this.wid] : 0);
                if (decoGrid & 1 << Type.enumIndex(f) != 0) {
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
        var n: Int = cx + width;
        for (x in cx...n) {
            var n2: Int;
            n2 = cy + height;
            for (y in cy...n2) {
                var decoGrid: Int = (x >= 0 && x < this.wid && y >= 0 && y < this.hei ? this.decoGrid[x + y * this.wid] : 0);
                if (decoGrid & f != 0) {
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
        var n: Int = cx + wid;
        for (x in cx...n) {
            var n2: Int;
            n2 = cy + hei;
            for (y in cy...n2) {
                var flag: Bool;
                if ((this.hasColl(x, y)) == wantedColl) {
                    if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                        if (this.collisions[x + y * this.wid] & 32 != 0) {
                            flag = true;
                        } else if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                            if (this.collisions[x + y * this.wid] & 64 != 0) {
                                flag = true;
                            } else if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                if (this.collisions[x + y * this.wid] & 8 != 0) {
                                    if (this.hasColl(x, y + 1)) {
                                        flag = x >= 0 && x < this.wid && y - 1 >= 0 && y - 1 < this.hei && this.collisions[x + (y - 1) * this.wid] & 512 != 0;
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
                            if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                if (this.collisions[x + y * this.wid] & 8 != 0) {
                                    if (this.hasColl(x, y + 1)) {
                                        flag = x >= 0 && x < this.wid && y - 1 >= 0 && y - 1 < this.hei && this.collisions[x + (y - 1) * this.wid] & 512 != 0;
                                    } else {
                                        flag = true;
                                    }
                                } else {
                                    flag = false;
                                }
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                            if (this.collisions[x + y * this.wid] & 64 == 0) {
                                if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                    if (this.collisions[x + y * this.wid] & 8 != 0) {
                                        if (this.hasColl(x, y + 1)) {
                                            flag = x >= 0 && x < this.wid && y - 1 >= 0 && y - 1 < this.hei && this.collisions[x + (y - 1) * this.wid] & 512 != 0;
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
                                flag = true;
                            }
                        } else {
                            if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                if (this.collisions[x + y * this.wid] & 8 != 0) {
                                    if (this.hasColl(x, y + 1)) {
                                        flag = x >= 0 && x < this.wid && y - 1 >= 0 && y - 1 < this.hei && this.collisions[x + (y - 1) * this.wid] & 512 != 0;
                                    } else {
                                        flag = true;
                                    }
                                } else {
                                    flag = false;
                                }
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = true;
                }
                if (flag) {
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
        var cx2: Int = Std.int(cx);
        var cy2: Int = Std.int(cy);
        (this.spots.get(k) : Array<tool.CPoint>).push(new tool.CPoint(cx2, cy2));
        if (this.fastSpots[cx2 + cy2 * this.wid] == null) {
            this.fastSpots[cx2 + cy2 * this.wid] = new SpotFlags();
        }
        var spotFlags: SpotFlags = this.fastSpots[cx2 + cy2 * this.wid];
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
            var flag: Bool;
            if (cast(ignoreOneWay, Bool)) {
                var aboveCy: Int;
                aboveCy = cy - 1;
                if (cx >= 0 && cx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                    if (this.collisions[cx + aboveCy * this.wid] & 8 != 0) {
                        if (this.hasColl(cx, aboveCy + 1)) {
                            flag = ({ var probeY: Int = aboveCy - 1; cx >= 0 && cx < this.wid && probeY >= 0 && probeY < this.hei && this.collisions[cx + probeY * this.wid] & 512 != 0; });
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
            hasCollision = !flag;
        } else {
            hasCollision = false;
        }
        var hasFakeCeil: Bool;
        if (!cast(ignoreFakeCeil, Bool)) {
            var spotBit0: Int = 32;
            var cellIdx: Int = cx + (cy - 1) * this.wid;
            if (cellIdx >= this.fastSpots.length) {
                hasFakeCeil = false;
            } else {
                var fastSpot: SpotFlags;
                fastSpot = this.fastSpots[cellIdx];
                var flag2: Bool;
                if (fastSpot != null) {
                    var high: Int = (31 < spotBit0 ? fastSpot.high : fastSpot.low);
                    flag2 = high & 1 << spotBit0 != 0;
                } else {
                    flag2 = false;
                }
                hasFakeCeil = flag2;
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
                var flag3: Bool;
                if (cast(ignoreOneWay, Bool)) {
                    var aboveCy: Int;
                    aboveCy = cy - 1;
                    if (cx >= 0 && cx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                        if (this.collisions[cx + aboveCy * this.wid] & 8 != 0) {
                            if (this.hasColl(cx, aboveCy + 1)) {
                                flag3 = ({ var probeY: Int = aboveCy - 1; cx >= 0 && cx < this.wid && probeY >= 0 && probeY < this.hei && this.collisions[cx + probeY * this.wid] & 512 != 0; });
                            } else {
                                flag3 = true;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = false;
                }
                hasCollision = !flag3;
            } else {
                hasCollision = false;
            }
            if (!cast(ignoreFakeCeil, Bool)) {
                var spotBit1: Int = 32;
                var cellIdx: Int = cx + (cy - 1) * this.wid;
                if (cellIdx >= this.fastSpots.length) {
                    hasFakeCeil = false;
                } else {
                    var fastSpot2: SpotFlags;
                    fastSpot2 = this.fastSpots[cellIdx];
                    var flag4: Bool;
                    if (fastSpot2 != null) {
                        var high2: Int = (31 < spotBit1 ? fastSpot2.high : fastSpot2.low);
                        flag4 = high2 & 1 << spotBit1 != 0;
                    } else {
                        flag4 = false;
                    }
                    hasFakeCeil = flag4;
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
            var flag: Bool;
            if (this.hasColl(cx - 1, cy)) {
                if (cast(ignoreOneWay, Bool)) {
                    var leftCx: Int;
                    leftCx = cx - 1;
                    if (cx - 1 >= 0 && cx - 1 < this.wid && cy >= 0 && cy < this.hei) {
                        if (this.collisions[leftCx + cy * this.wid] & 8 != 0) {
                            if (this.hasColl(leftCx, cy + 1)) {
                                flag = leftCx >= 0 && leftCx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[leftCx + (cy - 1) * this.wid] & 512 != 0;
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
            } else {
                flag = true;
            }
            if (!flag) {
                break;
            }
            cx--;
        }
        return cx;
    }

    public function getRightWall(cx: Int, cy: Int, ignoreOneWay: Null<Bool> = false): Int {
        while (true) {
            var flag: Bool;
            if (this.hasColl(cx + 1, cy)) {
                if (cast(ignoreOneWay, Bool)) {
                    var rightCx: Int;
                    rightCx = cx + 1;
                    if (cx + 1 >= 0 && cx + 1 < this.wid && cy >= 0 && cy < this.hei) {
                        if (this.collisions[rightCx + cy * this.wid] & 8 != 0) {
                            if (this.hasColl(rightCx, cy + 1)) {
                                flag = rightCx >= 0 && rightCx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[rightCx + (cy - 1) * this.wid] & 512 != 0;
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
            } else {
                flag = true;
            }
            if (!flag) {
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
            var flag: Bool;
            if (exclusives) {
                var pLMap: LevelMap;
                pLMap = p.lMap;
                var pLeft: Int;
                pLeft = p.left;
                var pWalkY: Int;
                pWalkY = p.walkY;
                var cellToRoom: Int = (pLeft >= 0 && pLeft < pLMap.wid && pWalkY >= 0 && pWalkY < pLMap.hei ? pLMap.cellToRoom[pLeft + pWalkY * pLMap.wid] : -1);
                if (cellToRoom == rid) {
                    var pLMap2: LevelMap;
                    pLMap2 = p.lMap;
                    var n: Int;
                    n = p.left + p.wid - 1;
                    var pWalkY2: Int;
                    pWalkY2 = p.walkY;
                    var cellToRoom2: Int = (n >= 0 && n < pLMap2.wid && pWalkY2 >= 0 && pWalkY2 < pLMap2.hei ? pLMap2.cellToRoom[n + pWalkY2 * pLMap2.wid] : -1);
                    flag = cellToRoom2 == rid;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (!flag && (exclusives || !p.overlapsRoom(rid))) {
                continue;
            }
            a.push(p);
        }
        return a;
    }

    public function countRoomPlatforms(rid: Int, exclusives: Bool): Int {
        var n: Int = 0;
        for (p in this.platforms) {
            var flag: Bool;
            if (exclusives) {
                var pLMap: LevelMap;
                pLMap = p.lMap;
                var pLeft: Int;
                pLeft = p.left;
                var pWalkY: Int;
                pWalkY = p.walkY;
                var cellToRoom: Int = (pLeft >= 0 && pLeft < pLMap.wid && pWalkY >= 0 && pWalkY < pLMap.hei ? pLMap.cellToRoom[pLeft + pWalkY * pLMap.wid] : -1);
                if (cellToRoom == rid) {
                    var pLMap2: LevelMap;
                    pLMap2 = p.lMap;
                    var n2: Int;
                    n2 = p.left + p.wid - 1;
                    var pWalkY2: Int;
                    pWalkY2 = p.walkY;
                    var cellToRoom2: Int = (n2 >= 0 && n2 < pLMap2.wid && pWalkY2 >= 0 && pWalkY2 < pLMap2.hei ? pLMap2.cellToRoom[n2 + pWalkY2 * pLMap2.wid] : -1);
                    flag = cellToRoom2 == rid;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (!flag && (exclusives || !p.overlapsRoom(rid))) {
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
            var n: Int = cx + wid;
            var flag: Bool = (cx + wid >= 0 && cx + wid < this.wid && cy >= 0 && cy < this.hei ? this.collisions[n + cy * this.wid] & 257 == 1 : true);
            var flag2: Bool;
            if (flag) {
                var n2: Int = cx + wid;
                var aboveCy: Int = cy - 1;
                var tileTest: Bool = n2 >= 0 && n2 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[n2 + aboveCy * this.wid] & 512 != 0;
                var tileTest2: Bool = n2 >= 0 && n2 < this.wid && aboveCy + 1 >= 0 && aboveCy + 1 < this.hei && this.collisions[n2 + (aboveCy + 1) * this.wid] & 8 != 0;
                var tileTest3: Bool;
                if (tileTest) {
                    if (this.collisions[n2 + aboveCy * this.wid] & 1024 != 0) {
                        tileTest3 = n2 - 1 >= 0 && n2 - 1 < this.wid && aboveCy >= 0 && aboveCy < this.hei && this.collisions[n2 - 1 + aboveCy * this.wid] & 8 != 0;
                    } else {
                        tileTest3 = n2 + 1 >= 0 && n2 + 1 < this.wid && aboveCy >= 0 && aboveCy < this.hei && this.collisions[n2 + 1 + aboveCy * this.wid] & 8 != 0;
                    }
                } else {
                    tileTest3 = false;
                }
                flag2 = tileTest && (tileTest2 || tileTest3);
            } else {
                flag2 = true;
            }
            var hasCollEq: Bool;
            if (flag2) {
                var cx: Int = cx + wid;
                hasCollEq = this.hasCollEq(cx, cy + 1, 257, 1);
            } else {
                hasCollEq = false;
            }
            var flag6: Bool;
            if (hasCollEq) {
                var idx: Int = cx + wid + cy * this.wid;
                var flag7: Bool;
                if (idx >= this.fastSpots.length) {
                    flag7 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = this.fastSpots[idx];
                    var spotK12: Int = 3;
                    if (fastSpot != null && (spotK12 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK12 != 0) { flag7 = true; } else { flag7 = false; }
                }
                flag6 = !flag7;
            } else {
                flag6 = false;
            }
            if (!flag6) {
                break;
            }
            wid++;
        }
        var pf: Platform = new Platform(this, cx, cy, wid);
        var r: Room = this.getRoomAt(cx, cy);
        if (r != null) {
            r.addPlatform(pf);
        }
        var n6: Int = pf.left + pf.wid - 1 + 1;
        for (cx in pf.left...n6) {
            var cellIdx: Int;
            cellIdx = cx + pf.walkY * this.wid;
            var flag8: Bool;
            if (cellIdx >= this.fastSpots.length) {
                flag8 = false;
            } else {
                var fastSpot2: SpotFlags;
                fastSpot2 = this.fastSpots[cellIdx];
                var spotK13: Int = 5;
                if (fastSpot2 != null && (spotK13 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK13 != 0) { flag8 = true; } else { flag8 = false; }
            }
            if (flag8) {
                pf.addOccupation(cx, null);
            }
        }
        return pf;
    }

    public function buildBlurredCols(): Void {
        var hei: Int;
        var reduce: Int = 1;
        var p: hxd.Pixels = hxd.Pixels.alloc(this.wid, this.hei, h3d.mat.Texture.nativeFormat);
        var wid: Int = this.wid;
        for (cx in 0...wid) {
            hei = this.hei;
            for (cy in 0...hei) {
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
        var n: Int = this.wid * this.hei;
        var values: Array<Float> = ([] : Array<Float>);
        if (n > 0) {
            values[n - 1] = cast(null, Float);
        }
        var out: Array<Float> = values;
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
        var wid: Int = this.wid;
        for (cx in 0...wid) {
            var hei: Int;
            hei = this.hei;
            for (cy in 0...hei) {
                var hasCol: Bool;
                if (visibleCheck) {
                    hasCol = this.hasCollEq(cx, cy, 225, 1);
                } else {
                    hasCol = this.hasColl(cx, cy);
                }
                var flag: Bool;
                if (hasCol && visibleCheck) {
                    flag = !(this.hasCollEq(cx - 1, cy, 225, 1));
                } else {
                    flag = !(this.hasColl(cx - 1, cy));
                }
                if (flag) {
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
                var flag2: Bool;
                if (hasCol && visibleCheck) {
                    flag2 = !(this.hasCollEq(cx + 1, cy, 225, 1));
                } else {
                    flag2 = !(this.hasColl(cx + 1, cy));
                }
                if (flag2) {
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
        var hei: Int = this.hei;
        for (cy in 0...hei) {
            var sx: Int;
            sx = -1;
            var all: Int;
            all = 0;
            var curSplit: Int;
            curSplit = 0;
            var wid: Int;
            wid = this.wid;
            for (cx in 0...wid) {
                var f: Int;
                f = this.decoGrid[cx + cy * this.wid];
                if (f & mask == req) {
                    if (f & split != curSplit && sx > -1) {
                        var diff: Int;
                        diff = cx - sx;
                        if (cx - sx >= minWidth && all & invalidate == 0) {
                            r.push(new DecoPlatform(sx, cy, diff, all));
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
                        var diff: Int;
                        diff = cx - sx;
                        if (cx - sx >= minWidth && all & invalidate == 0) {
                            r.push(new DecoPlatform(sx, cy, diff, all));
                        }
                        sx = -1;
                        all = 0;
                    }
                }
            }
            if (sx > -1) {
                var diff: Int;
                diff = this.wid - sx;
                if (diff >= minWidth && all & invalidate == 0) {
                    r.push(new DecoPlatform(sx, cy, diff, all));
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
        for (s2 in segs) {
            s = s2;
            topSize = this.parser.scanTransition(s.a.x, s.a.y, 1, borderSel, innerSel);
            botSize = this.parser.scanTransition(s.a.x, s.b.y, 1, innerSel, borderSel);
            if (topSize < botSize) {
                size = topSize;
            } else {
                size = botSize;
            }
            var aX: Int;
            aX = s.a.x;
            var aboveBY: Int;
            aboveBY = s.b.y - 1;
            var decoGrid: Int = (aX >= 0 && aX < this.wid && aboveBY >= 0 && aboveBY < this.hei ? this.decoGrid[aX + aboveBY * this.wid] : 0);
            if (decoGrid & 131072 != 0 && size > 1) {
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
        for (s2 in segs) {
            s = s2;
            topSize = this.parser.scanTransition(s.a.x - 1, s.a.y, 3, borderSel, innerSel);
            botSize = this.parser.scanTransition(s.a.x - 1, s.b.y, 3, innerSel, borderSel);
            if (topSize < botSize) {
                size = topSize;
            } else {
                size = botSize;
            }
            var leftAX: Int;
            leftAX = s.a.x - 1;
            var aboveBY: Int;
            aboveBY = s.b.y - 1;
            var decoGrid2: Int = (leftAX >= 0 && leftAX < this.wid && aboveBY >= 0 && aboveBY < this.hei ? this.decoGrid[leftAX + aboveBY * this.wid] : 0);
            if (decoGrid2 & 131072 != 0 && size > 1) {
                size = 1;
            }
            if (size > 0) {
                var t: DecoTransition;
                t = new DecoTransition(s.a.x - size, s.a.y, size, s.b.y - s.a.y, Direction.Left);
                result.push(t);
                rightTransitions.push(t);
            }
        }
        segs = this.parser.getTransitionSegments(2, innerSel, outerSel);
        var s: Segment = null;
        var leftSize: Int;
        var rightSize: Int;
        for (s2 in segs) {
            s = s2;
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
                    var n4: Int;
                    n4 = rt.xmax - rt.xmin >> 1;
                    rt.xmin = lt.xmax = ltXmin + n4;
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
                var n: Int = i;
                i++;
                if (stack.length + 1 > stack.v.length) {
                    var n2: Int = stack.v.length * 3 >> 1;
                    var v: Array<Int> = ([] : Array<Int>);
                    if (n2 > 0) {
                        v[n2 - 1] = cast(null, Int);
                    }
                    (cast v : hl.types.ArrayBase).blit(0, cast stack.v, 0, stack.length);
                    stack.v = v;
                }
                stack.v[stack.length++] = n;
            } else {
                stack.length--;
                var row2: Int = row[stack.v[stack.length]];
                var xMin: Int = 0;
                var n3: Int = i;
                if (stack.length != 0) {
                    var xMin2: Int = stack.v[stack.length - 1] + 1;
                    xMin = xMin2;
                    n3 = i - xMin2;
                }
                var varArea: Int = row2 * n3;
                if (maxArea < varArea) {
                    maxArea = varArea;
                    var yMin: Float = -row2 + 1;
                    rect.xMin = xMin;
                    rect.yMin = yMin;
                    rect.xMax = (xMin : Float) + n3;
                    rect.yMax = yMin + row2;
                }
            }
        }
        while (stack.length != 0) {
            stack.length--;
            var row3: Int = row[stack.v[stack.length]];
            var xMin2: Int = 0;
            var n5: Int = i;
            if (stack.length != 0) {
                var xMin: Int = stack.v[stack.length - 1] + 1;
                xMin2 = xMin;
                n5 = i - xMin;
            }
            var varArea2: Int = row3 * n5;
            if (maxArea < varArea2) {
                maxArea = varArea2;
                var yMin2: Float = -row3 + 1;
                rect.xMin = xMin2;
                rect.yMin = yMin2;
                rect.xMax = (xMin2 : Float) + n5;
                rect.yMax = yMin2 + row3;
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
        var hei: Int = this.hei;
        for (cy in 0...hei) {
            var wid3: Int;
            wid3 = this.wid;
            for (cx in 0...wid3) {
                var decoGrid: Int = (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei ? this.decoGrid[cx + cy * this.wid] : 0);
                if (decoGrid & mask == req) {
                    var varrmw: Int;
                    varrmw = tmpRow[cx];
                    tmpRow[cx] = varrmw + 1;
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
        for (i in 0...this.hei) {
            for (i2 in 0...this.wid) {
                var flags: Int = (i2 >= 0 && i2 < this.wid && i >= 0 && i < this.hei ? this.decoGrid[i2 + i * this.wid] : 0);
                flags &= ~1;
            }
        }
        excl = excl | 1;
        var result: Array<DecoZone> = ([] : Array<DecoZone>);
        var tmpStack: CustomStack = new CustomStack();
        var rowLen: Int = this.wid;
        var tmpRow2: Array<Int> = ([] : Array<Int>);
        if (rowLen > 0) {
            tmpRow2[rowLen - 1] = cast(null, Int);
        }
        var tmpRow: Array<Int> = tmpRow2;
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
            var decoFlag: DecoFlag = DecoFlag.Tmp;
            for (i3 in 0...ch) {
                for (i4 in 0...cw) {
                    var idx: Int;
                    idx = cx + i4 + (cy + i3) * this.wid;
                    var grid: Array<Int> = this.decoGrid;
                    var bit: Int = 1 << Type.enumIndex(decoFlag);
                    var merged: Int = grid[idx] | bit;
                    grid[idx] = merged;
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
        var enumIndex: Int = Type.enumIndex(type);
        switch (enumIndex) {
            case 0:
                enumIndex = 0;
            case 1:
                enumIndex = 3;
            case 2:
                enumIndex = 11;
            case 3:
                enumIndex = 16;
            case 4:
                enumIndex = 65;
            case 5:
                enumIndex = 35;
            case 6:
                enumIndex = 512;
            case 7:
                enumIndex = 1536;
        }
        return enumIndex;
    }
}

class CustomStack {
    public var v: Array<Int>;
    public var length: Int;

    public function new() {
        var v: Array<Int> = ([] : Array<Int>);
        v[127] = cast(null, Int);
        this.v = v;
    }
}

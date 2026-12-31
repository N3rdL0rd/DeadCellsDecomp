// This file has been completely decompiled.
package level;

import level.LevelMap;
import level.Platform;
import level.Room;

import level.LevelTypes.Marker;
import level.LevelTypes.Mob;
import level.LevelTypes.SpotFlags;
import level.MobsGen.MobGenInfos as Pkg_level_MobsGen_MobGenInfos;
import level.MobsGen.MobPlatform as Pkg_level_MobsGen_MobPlatform;
import libs.Rand;
import libs.misc.Lib;

class MobPlatform extends Platform {
    public var room: Room;
    public var mobs: Array<MobGenInfos>;

    public function new(lMap: LevelMap, room: Room, left: Int, y: Int, wid: Int) {
        super(lMap, left, y, wid);
        this.room = room;
        this.mobs = ([] : Array<MobGenInfos>);
    }
}

class MobGenInfos {
    public var mobId: String;
    public var quantityFactor: Float;
    public var singleRoomRatio: Float;
    public var minCombatsBefore: Int;
    public var maxCombatsBefore: Int;
    public var minDiff: Int;
    public var maxDiff: Int;
    public var requiredLevel: String;
    public var requiredDepth: Array<Dynamic>;
    public var maxSpawn: Null<Int>;
    public var cdbProps: Rows.LevelMobsRowProps;
    public var minPackSize: Int;
    public var maxPackSize: Int;
    public var spawnWith: Array<{ var number: Dynamic; var type: String; }>;

    public function new(id: String, qty: Float = 1.0) {
        this.maxPackSize = -1;
        this.minPackSize = -1;
        this.maxSpawn = null;
        this.requiredDepth = null;
        this.requiredLevel = null;
        this.maxDiff = -1;
        this.minDiff = 0;
        this.maxCombatsBefore = -1;
        this.minCombatsBefore = 0;
        this.singleRoomRatio = -1.0;
        this.mobId = id;
        this.quantityFactor = qty;
        this.singleRoomRatio = -1.0;
        this.minCombatsBefore = 0;
        this.maxCombatsBefore = -1;
    }

    public static function fromCdb(data: Rows.LevelMobsRow): MobGenInfos {
        var mg: MobGenInfos = new MobGenInfos(data.mob, data.quantityFactor);
        var singleRoomRatio: Float;
        if (data.singleRoomRatio == null) {
            singleRoomRatio = -1.0;
        } else {
            singleRoomRatio = cast(data.singleRoomRatio, Float);
        }
        mg.singleRoomRatio = singleRoomRatio;
        mg.minCombatsBefore = data.minCombatRoomsBefore;
        var maxCombatRoomsBefore: Int;
        if (data.maxCombatRoomsBefore == null) {
            maxCombatRoomsBefore = -1;
        } else {
            maxCombatRoomsBefore = cast(data.maxCombatRoomsBefore, Int);
        }
        mg.maxCombatsBefore = maxCombatRoomsBefore;
        mg.minDiff = data.minDifficulty;
        var maxDifficulty: Int;
        if (data.maxDifficulty == null) {
            maxDifficulty = -1;
        } else {
            maxDifficulty = cast(data.maxDifficulty, Int);
        }
        mg.maxDiff = maxDifficulty;
        mg.requiredLevel = data.requiredLevel;
        mg.requiredDepth = data.requiredDepth;
        mg.maxSpawn = data.maxSpawn;
        if (data.packSize != null) {
            var typeof: Type.ValueType = Type.typeof(data.packSize);
            switch (typeof) {
                case TInt, TFloat:
                    mg.minPackSize = mg.maxPackSize = cast(data.packSize, Int);
                case TClass(enumParam54):
                    if (enumParam54 == hl.types.ArrayBase) {
                        mg.minPackSize = Std.int(cast(data.packSize[0], Float));
                        if (cast((data.packSize : Dynamic).length, Float) > 1.0) {
                            mg.maxPackSize = Std.int(cast(data.packSize[1], Float));
                        } else {
                            mg.maxPackSize = mg.minPackSize;
                        }
                    }
                default:
            }
        }
        mg.cdbProps = data.props;
        var spawnWith: Array<{ var number: Dynamic; var type: String; }>;
        if (data.spawnWith != null) {
            spawnWith = cast data.spawnWith.copy();
        } else {
            spawnWith = ([] : Array<{ var number: Dynamic; var type: String; }>);
        }
        mg.spawnWith = spawnWith;
        return mg;
    }

    public function setPack(min: Int, max: Null<Int>): Void {
        this.minPackSize = min;
        var maxPackSize: Int = (max == null ? min : cast(max, Int));
        this.maxPackSize = maxPackSize;
    }

    public function getPackCount(rndFunc: ((Int) -> Int)): Int {
        if (this.minPackSize < 0) {
            return 1;
        }
        if (this.maxPackSize < 0) {
            return this.minPackSize;
        }
        return this.minPackSize + rndFunc(this.maxPackSize - this.minPackSize);
    }

    public function setMaxSpawn(count: Int): Void {
        this.maxSpawn = count;
    }
}

class MobsGen {
    public static var LAST_LOG: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = [];
    public static var LAST_MIN: Int = 0;
    public static var LAST_TOTAL: Int = 0;
    public static var LAST_ELITES: Int = 0;
    public static var MIN_PLATFORM_WIDTH: Int = 4;

    public var user: User;
    public var lInfos: Rows.LevelRow2;
    public var maps: Array<LevelMap>;
    public var rooms: Array<Room>;
    public var rseed: Rand;
    public var minMobs: Float;
    public var totalMobCount: Float;
    public var bonusTotalMobCount: Int;
    public var platforms: Array<Pkg_level_MobsGen_MobPlatform>;
    public var pfPerMob: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var roomMaxMobs: haxe.ds.ObjectMap<Dynamic,Int>;
    public var pfMaxMobs: haxe.ds.IntMap<Float>;
    public var inStone: Bool;
    public var ltick: (Void -> Void);

    public function new(u: User, rseed: Rand, maps: Array<LevelMap>, inStone: Bool = false, loadingTick: (Void -> Void), bonusTotalMobCount: Int = 0) {
        this.user = u;
        this.ltick = (loadingTick == null ? function() {} : loadingTick);
        this.rseed = rseed;
        this.inStone = inStone;
        this.bonusTotalMobCount = bonusTotalMobCount;
        this.totalMobCount = 0.0;
        this.maps = maps;
        this.rooms = ([] : Array<Room>);
        this.lInfos = (cast maps[0].infos);
        for (map in maps) {
            for (r in map.rooms) {
                this.rooms.push(r);
            }
        }
        this.init();
    }

    public static function parsePlatforms(map: LevelMap, room: Room): Array<Pkg_level_MobsGen_MobPlatform> {
        var platforms: Array<Pkg_level_MobsGen_MobPlatform> = ([] : Array<Pkg_level_MobsGen_MobPlatform>);
        for (cx in room.x...room.x + room.wid) {
            for (cy in room.y...room.y + room.hei) {
                var flag: Bool;
                if (cx >= 0 && cx < map.wid && cy >= 0 && cy < map.hei) {
                    flag = map.collisions[cx + cy * map.wid] & 1 != 0;
                } else {
                    flag = true;
                }
                var flag2: Bool;
                if (!flag) {
                    flag2 = !(map.hasColl(cx, cy + 1));
                } else {
                    flag2 = true;
                }
                var flag3: Bool;
                if (!flag2) {
                    var bit: Int = 17;
                    var cellIdx: Int = cx + cy * map.wid;
                    if (cellIdx >= map.fastSpots.length) {
                        flag3 = false;
                    } else {
                        var fastSpot: SpotFlags = map.fastSpots[cellIdx];
                        if (fastSpot != null) {
                            var high: Int;
                            if (31 < bit) {
                                high = fastSpot.high;
                            } else {
                                high = fastSpot.low;
                            }
                            flag3 = high & 1 << bit != 0;
                        } else {
                            flag3 = false;
                        }
                    }
                } else {
                    flag3 = true;
                }
                if (flag3) {
                    continue;
                }
                var leftRoom: Room = map.getRoomAt(cx - 1, cy);
                var flag4: Bool;
                if (!(map.hasColl(cx - 1, cy))) {
                    var leftCx: Int = cx - 1;
                    flag4 = !(map.hasColl(leftCx, cy + 1));
                } else {
                    flag4 = true;
                }
                var flag5: Bool;
                if (!flag4) {
                    var bit: Int = 3;
                    var idx: Int = cx - 1 + cy * map.wid;
                    if (idx >= map.fastSpots.length) {
                        flag5 = false;
                    } else {
                        var fastSpot2: SpotFlags = map.fastSpots[idx];
                        if (fastSpot2 != null) {
                            var high2: Int;
                            if (31 < bit) {
                                high2 = fastSpot2.high;
                            } else {
                                high2 = fastSpot2.low;
                            }
                            flag5 = high2 & 1 << bit != 0;
                        } else {
                            flag5 = false;
                        }
                    }
                } else {
                    flag5 = true;
                }
                if (!flag5 && leftRoom != null && (leftRoom.id == room.id || leftRoom.rType == "Combat")) {
                    continue;
                }
                var wid: Int = 1;
                while (true) {
                    var flag6: Bool;
                    if (room.map.wid >= cx + wid) {
                        flag6 = !(cx + wid < 0 || cx + wid >= map.wid || cy < 0 || cy >= map.hei || map.collisions[cx + wid + cy * map.wid] & 1 != 0);
                    } else {
                        flag6 = false;
                    }
                    var hasColl: Bool;
                    if (flag6) {
                        var cx: Int = cx + wid;
                        hasColl = map.hasColl(cx, cy + 1);
                    } else {
                        hasColl = false;
                    }
                    var flag7: Bool;
                    if (hasColl) {
                        var bit: Int = 3;
                        var idx: Int = cx + wid + cy * map.wid;
                        var flag8: Bool;
                        if (idx >= map.fastSpots.length) {
                            flag8 = false;
                        } else {
                            var fastSpot3: SpotFlags = map.fastSpots[idx];
                            if (fastSpot3 != null) {
                                var high3: Int;
                                if (31 < bit) {
                                    high3 = fastSpot3.high;
                                } else {
                                    high3 = fastSpot3.low;
                                }
                                flag8 = high3 & 1 << bit != 0;
                            } else {
                                flag8 = false;
                            }
                        }
                        flag7 = !flag8;
                    } else {
                        flag7 = false;
                    }
                    if (!flag7) {
                        break;
                    }
                    var rightRoom: Room = map.getRoomAt(cx + wid, cy);
                    if (rightRoom == null || rightRoom.rType != "Combat") {
                        break;
                    }
                    wid++;
                }
                platforms.push(new Pkg_level_MobsGen_MobPlatform(map, room, cx, cy, wid));
            }
        }
        return platforms;
    }

    public function init(): Void {
        this.platforms = ([] : Array<Pkg_level_MobsGen_MobPlatform>);
        this.roomMaxMobs = new haxe.ds.ObjectMap<Dynamic,Int>();
        this.pfMaxMobs = new haxe.ds.IntMap<Float>();
        var totalSize: Int = 0;
        var nRooms: Int = 0;
        var lInfosMobDensity: Float = this.lInfos.mobDensity;
        var br_getExtraMobDensity: Float = (this.lInfos.group != 4 ? this.user.br_getExtraMobDensity() : 0.0);
        var density: Float = lInfosMobDensity + br_getExtraMobDensity;
        var n: Null<Int> = 13885163;
        if (n == null) {
            n = 16777215;
        }
        level.MobsGen.LAST_LOG.push({ str: "Max mobs per rooms:", icon: null, c: cast(n, Int) });
        for (map in this.maps) {
            for (r in (cast map.rooms : Array<Room>)) {
                if (this.lInfos.id == "AncientTemple" && !this.inStone && r.hasParents("ATInterRoom", false)) {
                    continue;
                }
                if (r == null) {
                    continue;
                }
                if (r.rType == "Combat") {
                    if (!this.inStone) {
                        r.mobs = ([] : Array<Mob>);
                    }
                    nRooms++;
                    var roomPfSize: Int = 0;
                    var roomPlatforms: Int = 0;
                    for (p in level.MobsGen.parsePlatforms(map, r)) {
                        if (p.wid < level.MobsGen.MIN_PLATFORM_WIDTH) {
                            continue;
                        }
                        var genFlag: Null<Int> = null;
                        var lootFlag: Null<Int> = null;
                        var n2: Null<Int> = 0;
                        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                        var metaFlag: Null<Int> = null;
                        var visualFlag: Null<Int> = null;
                        infosFlagsProps = map.infos.flagsProps;
                        var hasFlag: Bool;
                        if (genFlag != null) {
                            hasFlag = infosFlagsProps.genFlags & 1 << cast(genFlag, Int) != 0;
                        } else {
                            if (lootFlag != null) {
                                hasFlag = infosFlagsProps.lootFlags & 1 << cast(lootFlag, Int) != 0;
                            } else {
                                if (n2 != null) {
                                    hasFlag = infosFlagsProps.gameplayFlags & 1 << cast(n2, Int) != 0;
                                } else {
                                    if (metaFlag != null) {
                                        hasFlag = infosFlagsProps.metaFlags & 1 << cast(metaFlag, Int) != 0;
                                    } else {
                                        hasFlag = visualFlag != null ? infosFlagsProps.visualFlags & 1 << cast(visualFlag, Int) != 0 : true;
                                    }
                                }
                            }
                        }
                        var hasFlag2: Bool;
                        if (hasFlag) {
                            var spotK4: Int = 5;
                            var cellIdx: Int = p.left + p.walkY * (map.wid : Int);
                            if (cellIdx >= map.fastSpots.length) {
                                hasFlag2 = false;
                            } else {
                                var fastSpot: SpotFlags = map.fastSpots[cellIdx];
                                if (fastSpot != null && (spotK4 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK4 != 0) { hasFlag2 = true; } else { hasFlag2 = false; }
                            }
                        } else {
                            hasFlag2 = false;
                        }
                        if (hasFlag2) {
                            continue;
                        }
                        var spotK5: Int = 26;
                        var cellIdx: Int = p.left + p.walkY * (map.wid : Int);
                        var flag3: Bool;
                        if (cellIdx >= map.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot2: SpotFlags = map.fastSpots[cellIdx];
                            if (fastSpot2 != null && (spotK5 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK5 != 0) { flag3 = true; } else { flag3 = false; }
                        }
                        if (flag3) {
                            continue;
                        }
                        this.platforms.push(p);
                        var pfMaxMobs: haxe.Constraints.IMap<Dynamic, Dynamic> = this.pfMaxMobs;
                        var n5: Int = p.left + p.collY * 10000;
                        var value: Float = libs.MLib.round(p.wid / 6.0 * (0.6 + 0.4 * density));
                        (cast pfMaxMobs : haxe.ds.IntMap<Float>).set(n5, (value < 1.0 ? 1.0 : value));
                        totalSize += p.wid;
                        roomPfSize += p.wid;
                        roomPlatforms++;
                    }
                    var maxMobs: Float = 2.0 + roomPlatforms * 0.55 + roomPfSize / 30.0;
                    maxMobs *= density;
                    this.totalMobCount += maxMobs;
                    var value2: Float = (maxMobs > 0.0 ? maxMobs + 0.5 : (maxMobs < 0.0 ? maxMobs - 0.5 : 0.0));
                    var str2: String = Std.int(value2) + " max mobs in: " + Std.string(r);
                    var n6: Null<Int> = 8035266;
                    if (n6 == null) {
                        n6 = 16777215;
                    }
                    level.MobsGen.LAST_LOG.push({ str: Std.string(str2), icon: null, c: cast(n6, Int) });
                    this.roomMaxMobs.set(r, Std.int((maxMobs > 0.0 ? maxMobs + 0.5 : (maxMobs < 0.0 ? maxMobs - 0.5 : 0.0))));
                }
                this.ltick();
            }
        }
        this.minMobs = 0.0;
        var noFlag: Bool;
        if (this.lInfos.group != 1) {
            var genFlag1: Null<Int> = null;
            var lootFlag1: Null<Int> = null;
            var gameplayFlag: Null<Int> = null;
            var n7: Null<Int> = 0;
            var visualFlag1: Null<Int> = null;
            var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
            var hasFlag: Bool;
            if (genFlag1 != null) {
                hasFlag = lInfosFlagsProps.genFlags & 1 << cast(genFlag1, Int) != 0;
            } else {
                if (lootFlag1 != null) {
                    hasFlag = lInfosFlagsProps.lootFlags & 1 << cast(lootFlag1, Int) != 0;
                } else {
                    if (gameplayFlag != null) {
                        hasFlag = lInfosFlagsProps.gameplayFlags & 1 << cast(gameplayFlag, Int) != 0;
                    } else {
                        if (n7 != null) {
                            hasFlag = lInfosFlagsProps.metaFlags & 1 << cast(n7, Int) != 0;
                        } else {
                            hasFlag = visualFlag1 != null ? lInfosFlagsProps.visualFlags & 1 << cast(visualFlag1, Int) != 0 : true;
                        }
                    }
                }
            }
            noFlag = !hasFlag;
        } else {
            noFlag = false;
        }
        if (noFlag) {
            this.minMobs = Std.int(cast 60);
            if (this.lInfos.props.minPerfectKillsMobCount != null) {
                this.minMobs *= cast(this.lInfos.props.minPerfectKillsMobCount, Float);
            }
            this.minMobs += 2.0;
            var totalMobCount: Float = this.totalMobCount;
            var minMobs: Float = this.minMobs;
            var totalMobCount3: Float = (minMobs < totalMobCount ? totalMobCount : minMobs);
            this.totalMobCount = totalMobCount3;
        }
        level.MobsGen.LAST_MIN = Std.int(this.minMobs);
        if (this.bonusTotalMobCount > 0) {
            this.totalMobCount += this.bonusTotalMobCount;
            var str3: String = libs.MLib.round(this.bonusTotalMobCount) + " max mobs bonus added to total";
            var n8: Null<Int> = 6327748;
            if (n8 == null) {
                n8 = 16777215;
            }
            level.MobsGen.LAST_LOG.push({ str: Std.string(str3), icon: null, c: cast(n8, Int) });
        }
        level.MobsGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
        var str4: String = 'Platforms=${this.platforms.length} totalMobs=${libs.MLib.round(this.totalMobCount)} density=';
        var value3: Float = density * 100.0;
        var value4: Float;
        var shared: Int = 2;
        if (0 >= shared) {
            value4 = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0)));
        } else {
            var value5: Float = Math.pow(10.0, cast shared);
            value4 = libs.MLib.round(value3 * value5) / value5;
        }
        var n9: Null<Int> = 1943288;
        if (n9 == null) {
            n9 = 16777215;
        }
        level.MobsGen.LAST_LOG.push({ str: Std.string(str4 + value4 + "%"), icon: null, c: cast(n9, Int) });
        if (this.user.br_hasInfection()) {
            var n10: Null<Int> = 16742462;
            if (n10 == null) {
                n10 = 16777215;
            }
            level.MobsGen.LAST_LOG.push({ str: "Mobs are infected in this level", icon: null, c: cast(n10, Int) });
        }
        level.MobsGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
        var n11: Null<Int> = 14527197;
        if (n11 == null) {
            n11 = 16777215;
        }
        level.MobsGen.LAST_LOG.push({ str: "Level path :", icon: null, c: cast(n11, Int) });
    }

    public function filterAvailableMobs(m: Rows.LevelMobsRow): Bool {
        if (tool.DLC.mobIsPressHidden(m.mob)) {
            return false;
        }
        if (this.user.br_getDifficulty() < m.minDifficulty || (m.maxDifficulty != null && this.user.br_getDifficulty() > cast(m.maxDifficulty,Int))) return false;
        var flag: Bool;
        var flag2: Bool;
        if (m.requiredDepth != null) {
            if (pr.Game.ME != null && (pr.Game.ME.data.bankEntranceLevel == null || this.hasRequiredDepth((cast Data.level.byId.get(pr.Game.ME.data.bankEntranceLevel) : Rows.LevelRow2).worldDepth + 1, m.requiredDepth))) {
                var value =                         if (pr.Game.ME.data.gameTimePerLevel != null) {
                    var gameTimePerLevel:Array<{var id:String;var t:Float;}> = cast pr.Game.ME.data.gameTimePerLevel;
                    gameTimePerLevel[gameTimePerLevel.length - 1] != null;
                } else {
                    false;
                };
                if (value) {
                    var gameTimePerLevel2:Array<{var id:String;var t:Float;}> = cast pr.Game.ME.data.gameTimePerLevel;
                    flag = !this.hasRequiredDepth((cast Data.level.byId.get(gameTimePerLevel2[gameTimePerLevel2.length - 1].id) : Rows.LevelRow2).worldDepth + 1, m.requiredDepth);
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return false;
        }
        if ((m : Data.Level_mobs).requiredLevel != null) {
            if (pr.Game.ME != null) {
                var value2 = ([] : Array<{ var id: String; var t: Float; }>);
                for (item in pr.Game.ME.data.gameTimePerLevel) {
                    if (item.id == m.requiredLevel) {
                        value2.push(item);
                    }
                }
                flag2 = value2.length == 0;
            } else {
                flag2 = true;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            return false;
        }
        if (this.lInfos.dlc == "Purple" && (m : Data.Level_mobs).mob.dlc != "Purple") {
            var hasCompletedLevel = false;
            var levels = this.lInfos.nextLevels; var i = 0; while(i < levels.length) { var nl = levels[i++];
                if (this.user.userStats.hasSeenLevel(nl.level)) {
                    hasCompletedLevel = true;
                    break;
                }
            }
            if (!hasCompletedLevel) {
                return false;
            }
        }
        if (this.inStone) {
            return cast(m.props.inStone, Bool);
        }
        if (m.props.inStone != null) {
            return !cast(m.props.inStone, Bool);
        }
        return true;
    }

    public function getAvailableMobs(extraMobs: Array<Pkg_level_MobsGen_MobGenInfos>): Array<Pkg_level_MobsGen_MobGenInfos> {
        var self = this;
        var levelMobses: Array<Rows.LevelMobsRow> = ([] : Array<Rows.LevelMobsRow>);
        for (mob in (cast this.lInfos.mobs : Array<Rows.LevelMobsRow>)) {
            if (self.filterAvailableMobs(mob)) {
                levelMobses.push(mob);
            }
        }
        var mobsGen_MobGenInfoses: Array<Pkg_level_MobsGen_MobGenInfos> = ([] : Array<Pkg_level_MobsGen_MobGenInfos>);
        for (levelMobse in levelMobses) {
            mobsGen_MobGenInfoses.push(Pkg_level_MobsGen_MobGenInfos.fromCdb(levelMobse));
        }
        var avMobs: Array<Pkg_level_MobsGen_MobGenInfos> = mobsGen_MobGenInfoses;
        if (extraMobs != null) {
            avMobs = cast extraMobs.concat(mobsGen_MobGenInfoses);
        }
        return avMobs;
    }

    public function placeSingleRoomMobs(m: Pkg_level_MobsGen_MobGenInfos, singleRoomsUsed: haxe.ds.IntMap<Dynamic>): Bool {
        var dh: tool.DecisionHelper<Room> = new tool.DecisionHelper<Room>((cast this.rooms : Array<Room>));
        dh.remove(function(element1: Room) return singleRoomsUsed.exists(element1.id));
        dh.remove(function(element2: Room) return element2.countParents("Combat") < m.minCombatsBefore && (m.maxCombatsBefore < 0 || element2.countParents("Combat") > m.maxCombatsBefore));
        dh.remove(function(element3) return element3.rType != "Combat");
        dh.score(function(element4) return Std.int(cast(this.roomMaxMobs.get(element4), Int) * 0.5));
        dh.score(function(element5) {
            element5;
            var rseed: Rand = this.rseed;
            var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            return ((Std.int(seed) & 1073741823) : Int) % 4;
        });
        var r: Room = dh.getBest();
        if (r == null) {
            var n2: Null<Int> = 16711680;
            if (n2 == null) {
                n2 = 16777215;
            }
            level.MobsGen.LAST_LOG.push({ str: Std.string("ERROR: couldn't place single room mob " + m.mobId), icon: null, c: cast(n2, Int) });
            return false;
        }
        singleRoomsUsed.set(r.id, true);
        var str2: String = " Selected room: " + Std.string(r);
        var n3: Null<Int> = 65535;
        if (n3 == null) {
            n3 = 16777215;
        }
        level.MobsGen.LAST_LOG.push({ str: Std.string(str2), icon: null, c: cast(n3, Int) });
        var value: Float = cast(this.roomMaxMobs.get(r), Int) * 0.66;
        var singleRoomRatio: Float = (m.singleRoomRatio < 0.0 ? 1.0 : m.singleRoomRatio);
        var value2: Float = value * singleRoomRatio;
        var n: Int = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
        if (m.cdbProps != null && m.maxSpawn != null && cast(m.maxSpawn, Int) < n) {
            n = cast(m.maxSpawn, Int);
        }
        var placed: Int = 0;
        for (i in 0...n) {
            var pf: Pkg_level_MobsGen_MobPlatform = this.pickBestPlatform(m, r);
            if (pf == null) {
                return false;
            }
            pf.mobs.push(m);
            this.pfMaxMobs.set(pf.left + pf.collY * 10000, cast(this.pfMaxMobs.get(pf.left + pf.collY * 10000), Float) - (Data.mob.byId.get(m.mobId) : Rows.MobRow).pfCost);
            placed++;
        }
        this.totalMobCount -= placed;
        var ratio: Float = placed / n;
        var str3: String = m.mobId + " => " + placed + "/" + n + " IN " + Std.string(r);
        var mob: h2d.Tile = Assets.getMob(m.mobId);
        var n4: Null<Int> = (ratio <= 0.25 ? 16711680 : (ratio < 1.0 ? 16767232 : 65280));
        if (n4 == null) {
            n4 = 16777215;
        }
        var lastLog: Array<{ var c: Int; var icon: h2d.Tile; var str: String; }> = cast level.MobsGen.LAST_LOG;
        lastLog.push({ str: Std.string(str3 + ((placed < n ? " (WARNING: " + (n - placed) + " missing)" : ""))), icon: mob, c: cast(n4, Int) });
        return true;
    }

    public function placeClassicMobs(m: Pkg_level_MobsGen_MobGenInfos, quantitySum: Float): Bool {
        var rseed2: Rand = this.rseed;
        var seed: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = seed;
        var value: Float = this.totalMobCount * (0.95 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.10000000000000009) * m.quantityFactor / quantitySum;
        var n: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
        if (m.quantityFactor > 0.0 && n == 0) {
            n = 1;
        }
        if (m.maxSpawn != null && cast(m.maxSpawn, Int) < n) {
            n = cast(m.maxSpawn, Int);
        }
        if (n <= 0) {
            return false;
        }
        var placed: Int = 0;
        for (i in 0...n) {
            var flag: Bool;
            if (m.cdbProps != null && m.cdbProps.spawnChance != null) {
                var rseed3: Rand = this.rseed;
                var seed2: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = seed2;
                flag = ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 > cast(m.cdbProps.spawnChance, Float);
            } else {
                flag = false;
            }
            if (flag) {
                continue;
            }
            var pf: Pkg_level_MobsGen_MobPlatform = this.pickBestPlatform(m, null);
            if (pf == null) {
                break;
            }
            placed++;
            pf.mobs.push(m);
            this.pfMaxMobs.set(pf.left + pf.collY * 10000, cast(this.pfMaxMobs.get(pf.left + pf.collY * 10000), Float) - (Data.mob.byId.get(m.mobId) : Rows.MobRow).pfCost);
            if (m.spawnWith != null) {
                for (companion in m.spawnWith) {
                    var n2: Null<Int>;
                    if (companion.number == null) {
                        n2 = 1;
                    } else {
                        var typeof: Type.ValueType;
                        typeof = Type.typeof(companion.number);
                        switch (typeof) {
                            case TInt, TFloat:
                                n2 = companion.number;
                            case TClass(enumParam251):
                                if (enumParam251 == hl.types.ArrayBase) {
                                    if (cast((companion.number : Dynamic).length, Float) > 1.0) {
                                        var rseed4: Rand;
                                        rseed4 = this.rseed;
                                        var dyn: Int;
                                        dyn = cast(companion.number[0], Int);
                                        var dyn2: Int;
                                        dyn2 = cast(companion.number[1], Int);
                                        var seed3: Float;
                                        seed3 = (rseed4.seed * 16807.0) % 2147483647.0;
                                        rseed4.seed = seed3;
                                        n2 = dyn + ((Std.int(seed3) & 1073741823) : Int) % ((dyn2 - dyn + 1) : Int);
                                    } else {
                                        n2 = cast(companion.number[0], Int);
                                    }
                                } else {
                                    n2 = 1;
                                }
                            default:
                                n2 = 1;
                        }
                    }
                    var i: Int = 0;
                    while (i < cast(n2, Int)) {
                        i++;
                        var m2: Pkg_level_MobsGen_MobGenInfos;
                        m2 = new Pkg_level_MobsGen_MobGenInfos(companion.type, 1.0);
                        pf.mobs.push(m2);
                        this.pfMaxMobs.set(pf.left + pf.collY * 10000, cast(this.pfMaxMobs.get(pf.left + pf.collY * 10000), Float) - (Data.mob.byId.get(m2.mobId) : Rows.MobRow).pfCost);
                    }
                }
            }
        }
        var ratio: Float = placed / n;
        var logText: String = "" + m.mobId;
        if (m.spawnWith != null) {
            var list: Array<String> = ([] : Array<String>);
            for (item in m.spawnWith) {
                list.push(item.type);
            }
            var companionList: String = list.join(", ");
            if (m.spawnWith.length > 0) {
                logText += " (with " + companionList + ")";
            }
        }
        var str2: String = ' => $placed/$n';
        var str3: String = (placed < n ? " (WARNING: " + (n - placed) + " missing)" : "");
        logText = logText + str2 + str3;
        var mob: h2d.Tile = Assets.getMob(m.mobId);
        var n3: Null<Int>;
        n3 = (ratio <= 0.25 ? 16711680 : (ratio < 1.0 ? 16767232 : 65280));
        if (n3 == null) {
            n3 = 16777215;
        }
        level.MobsGen.LAST_LOG.push({ str: Std.string(logText), icon: mob, c: cast(n3, Int) });
        return true;
    }

    public function placeMobsOnPlatforms(avMobs: Array<Pkg_level_MobsGen_MobGenInfos>): Void {
        var quantitySum: Float = 0.0;
        var m: Pkg_level_MobsGen_MobGenInfos = null;
        for (m2 in avMobs) {
            m = m2;
            if (!(m.singleRoomRatio >= 0.0)) {
                quantitySum += m.quantityFactor;
            }
        }
        this.pfPerMob = new haxe.ds.StringMap<Dynamic>();
        var singleRoomsUsed: haxe.ds.IntMap<Dynamic> = new haxe.ds.IntMap<Dynamic>();
        for (m in avMobs) {
            var p: Array<Pkg_level_MobsGen_MobPlatform>;
            p = cast this.platforms.copy();
            Lib.shuffleArray((cast p : Array<Dynamic>), this.rseed.random);
            this.pfPerMob.set(m.mobId, p);
            if (m.singleRoomRatio >= 0.0) {
                this.placeSingleRoomMobs(m, singleRoomsUsed);
            } else {
                this.placeClassicMobs(m, quantitySum);
            }
            level.MobsGen.LAST_LOG.push({ str: "", icon: null, c: 16777215 });
        }
    }

    public function getLevelMaxDist(): Int {
        var levelMaxDist: Int = 0;
        for (r in this.rooms) {
            if (r.rType == "Combat") {
                var rSpawnDistance: Int;
                rSpawnDistance = r.spawnDistance;
                var levelMaxDist2: Int;
                levelMaxDist2 = rSpawnDistance < levelMaxDist ? levelMaxDist : rSpawnDistance;
                levelMaxDist = levelMaxDist2;
            }
        }
        return levelMaxDist;
    }

    public function fillPlacementData(placedMobs: Array<{ var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; }>, levelMaxDist: Int): Int {
	var realPlacedCount: Int = 0;
	level.MobsGen.LAST_LOG.push({ str: Std.string(this.platforms.length + " platforms"), icon: null, c: 16777215 });
	for (pf in this.platforms) {
		Lib.shuffleArray((cast pf.mobs : Array<Dynamic>), this.rseed.random);
		var idx: Int = 0;
		var gap: Float = ((pf.wid : Int) - 2) / pf.mobs.length;
		for (m in (cast pf.mobs : Array<Pkg_level_MobsGen_MobGenInfos>)) {
			var value: Float = Std.int(pf.left + pf.wid * 0.5) - ((pf.mobs.length : Int) - 1) * gap * 0.5 + idx * gap;
			var cx: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
			if (gap > 2.0) {
				var rseed: Rand = this.rseed;
				var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
				rseed.seed = seed;
				cx += -1 + ((Std.int(seed) & 1073741823) : Int) % 3;
			}
			var cy: Int = pf.walkY;
			var mobData: Dynamic = Data.mob.byId.get(m.mobId);
			var mobData2: Rows.MobRow;
			mobData2 = mobData;
			var genTags: Int = mobData2.genTags;
			if (mobData2.genTags & (1 << 4) != 0) {
				cy = pf.lMap.getCeilY(cx, cy, false, false);
			}
			var n: Int = m.getPackCount(this.rseed.random);
			var dmgTier: Int = pf.lMap.mobDmgTier;
			var lifeTier: Int = pf.lMap.mobLifeTier;
			if (this.lInfos.id == "AncientTemple") {
				var extraDmg: Null<Int> = Cdb.getExtraMobTierValue(this.lInfos.id, this.user.br_getDifficulty());
				var extraLife: Null<Int> = Cdb.getExtraMobTierValue(this.lInfos.id, this.user.br_getDifficulty(), true);
				var value2: Float = cast(extraDmg, Int) * 0.5;
				extraDmg = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
				var value3: Float = cast(extraLife, Int) * 0.5;
				extraLife = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0)));
				var r2: Room = null;
				for (r in (cast pf.room.map.rooms : Array<Room>)) {
					if (r.rType == "AncientTempleSwitch") {
						r2 = r;
						break;
					}
				}
				if (this.inStone && r2 != null) {
					var maxDist: Int = 0;
					for (r in this.rooms) {
						var calcDistanceCond: Int = r.calcDistanceCond((var1) -> var1 == r2);
						maxDist = calcDistanceCond < maxDist ? maxDist : calcDistanceCond;
					}
					var value4: Float = cast(extraDmg, Int) + cast(extraDmg, Int) * (pf.room.calcDistanceCond((var1) -> var1 == r2) / maxDist);
					dmgTier += Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0)));
					var value5: Float = cast(extraLife, Int) + cast(extraLife, Int) * (pf.room.calcDistanceCond((var1) -> var1 == r2) / maxDist);
					lifeTier += Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
				} else {
					var value6: Float = cast(extraDmg, Int) * (pf.room.spawnDistance / levelMaxDist);
					dmgTier += Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0)));
					var value7: Float = cast(extraLife, Int) * (pf.room.spawnDistance / levelMaxDist);
					lifeTier += Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0)));
				}
			} else {
				dmgTier = this.getDmgTier(pf.lMap, pf.room, levelMaxDist);
				lifeTier = this.getLifeTier(pf.lMap, pf.room, levelMaxDist);
			}
			for (i in 0...n) {
				var mob: Mob = new Mob(m.mobId, cx, cy, dmgTier, lifeTier, null);
				mob.inStone = m.cdbProps != null && cast(m.cdbProps.inStone, Bool);
				mob.inEgg = m.cdbProps != null && cast(m.cdbProps.inEgg, Bool);
				mob.outOfStoneInstantly = m.cdbProps != null && cast(m.cdbProps.outOfStoneInstantly, Bool);
				pf.room.mobs.push(mob);
				placedMobs.push({ pf: pf, m: mob, inf: Data.mob.byId.get(mob.kind) });
			}
			realPlacedCount++;
			idx++;
		}
	}
	return realPlacedCount;
}

    public function addBosses(placedMobs: Array<{ var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; }>, realPlacedCount: Int): Int {
        if (!this.inStone) {
            for (map in this.maps) {
                for (r in (cast map.rooms : Array<Room>)) {
                    var m: Marker;
                    m = r.getMarker("BossSpot", null, false);
                    if (m == null) {
                        continue;
                    }
                    var k: String;
                    k = m.mobId;
                    var dmgTier: Int;
                    dmgTier = map.mobDmgTier;
                    var lifeTier: Int;
                    lifeTier = map.mobLifeTier;
                    if (this.lInfos.group == 4) {
                        dmgTier += cast(Cdb.getExtraMobTierValue(this.lInfos.id, this.user.br_getDifficulty()), Int);
                        lifeTier += cast(Cdb.getExtraMobTierValue(this.lInfos.id, this.user.br_getDifficulty(), true), Int);
                    }
                    var mob: Mob;
                    mob = new Mob(k, r.x + m.cx, r.y + m.cy, dmgTier, lifeTier, null);
                    placedMobs.push({inf: Data.mob.byId.get(mob.kind), m: mob, pf: null});
                    realPlacedCount++;
                    this.totalMobCount += 1.0;
                    mob.boss = true;
                    r.mobs.push(mob);
                }
            }
        }
        return realPlacedCount;
    }

    public function eliteTransform(placedMobs: Array<{ var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; }>, isChallenge: Bool): Void {
        var rseed2: Rand = this.rseed;
        var seed: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = seed;
        var n: Int = (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < this.lInfos.eliteWanderChance ? 1 : 0);
        if (this.user.br_getDifficulty() > 0 && !isChallenge && this.lInfos.group != 4 && !cast(this.lInfos.props.noAdditionalElite, Bool)) {
            n += this.user.br_getExtraElites();
        }
        if (this.user.game != null && this.user.game.data.inventory.hasItem("P_CorruptedHealing") && !isChallenge && this.lInfos.group != 4 && !cast(this.lInfos.props.noAdditionalElite, Bool)) {
            n += Std.int(cast((cast Data.item.byId.get("P_CorruptedHealing") : Rows.ItemRow2).props.bonus, Float));
        }
        var n2: Null<Int> = 14196448;
        if (n2 == null) {
            n2 = 16777215;
        }
        level.MobsGen.LAST_LOG.push({ str: Std.string("Required elites: " + n), icon: null, c: cast(n2, Int) });
        var eliteSpots: Array<tool.CPoint> = new Array();
        level.MobsGen.LAST_ELITES = 0;
        while (n > 0) {
            var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast placedMobs : Array<Dynamic>));
            var m: { var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; };
            for (i in 0...dh.elementsCount) {
                var flag: Bool;
                if (!dh.all[i].out) {
                    var item3: { var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; };
                    item3 = dh.all[i].item;
                    flag = !(item3.inf.canBeElite && !item3.m.elite);
                } else {
                    flag = false;
                }
                if (flag) {
                    dh.all[i].out = true;
                }
            }
            dh.remove(function(element1) {
                var item4: { var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; };
                item4 = element1;
                return item4.pf.room.spawnDistance < (item4.pf.lMap.id != "PrisonDepths" && item4.pf.lMap.id != "PrisonCorrupt" ? 3 : 6);
            });
            dh.score(function(element2) {
                var item5: { var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; };
                item5 = element2;
                var rseed3: Rand = this.rseed;
                var seed2: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = seed2;
                var result: Float = ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0;
                for (eliteSpot in eliteSpots) {
                    var mCx3: Null<Float> = (item5.m.cx : Float);
                    var mCy: Null<Float> = (item5.m.cy : Float);
                    var dist: Float;
                    if (null != null) {
                        var cx3: Float = eliteSpot.cx;
                        var cy2: Float = eliteSpot.cy;
                        var cx2: Float = null.cx;
                        var cy3: Float = null.cy;
                        dist = Math.sqrt((cx3 - cx2) * (cx3 - cx2) + (cy2 - cy3) * (cy2 - cy3));
                    } else {
                        var cx4: Float = eliteSpot.cx;
                        var cy4: Float = eliteSpot.cy;
                        var mCx4: Float = cast(mCx3, Float);
                        var mCy4: Float = cast(mCy, Float);
                        dist = Math.sqrt((cx4 - mCx4) * (cx4 - mCx4) + (cy4 - mCy4) * (cy4 - mCy4));
                    }
                    if (dist <= 10.0) {
                        result += -100.0;
                    } else {
                        var mCx: Null<Float> = (item5.m.cx : Float);
                        var mCy2: Null<Float> = (item5.m.cy : Float);
                        var dist: Float;
                        if (null != null) {
                            var cx5: Float = eliteSpot.cx;
                            var cy5: Float = eliteSpot.cy;
                            var cx6: Float = null.cx;
                            var cy6: Float = null.cy;
                            dist = Math.sqrt((cx5 - cx6) * (cx5 - cx6) + (cy5 - cy6) * (cy5 - cy6));
                        } else {
                            var cx7: Float = eliteSpot.cx;
                            var cy7: Float = eliteSpot.cy;
                            var mCx5: Float = cast(mCx, Float);
                            var mCy5: Float = cast(mCy2, Float);
                            dist = Math.sqrt((cx7 - mCx5) * (cx7 - mCx5) + (cy7 - mCy5) * (cy7 - mCy5));
                        }
                        if (dist <= 20.0) {
                            result += -20.0;
                        } else {
                            var mCx2: Null<Float> = (item5.m.cx : Float);
                            var mCy3: Null<Float> = (item5.m.cy : Float);
                            var dist: Float;
                            if (null != null) {
                                var cx8: Float = eliteSpot.cx;
                                var cy8: Float = eliteSpot.cy;
                                var cx9: Float = null.cx;
                                var cy9: Float = null.cy;
                                dist = Math.sqrt((cx8 - cx9) * (cx8 - cx9) + (cy8 - cy9) * (cy8 - cy9));
                            } else {
                                var cx10: Float = eliteSpot.cx;
                                var cy10: Float = eliteSpot.cy;
                                var mCx6: Float = cast(mCx2, Float);
                                var mCy6: Float = cast(mCy3, Float);
                                dist = Math.sqrt((cx10 - mCx6) * (cx10 - mCx6) + (cy10 - mCy6) * (cy10 - mCy6));
                            }
                            if (dist <= 40.0) {
                                result += -5.0;
                            }
                        }
                    }
                }
                return result;
            });
            var best: Dynamic = dh.getBest();
            m = best;
            if (m != null) {
                var str2: String = 'Elite: ${m.m.kind} room=${Std.string(m.pf.room)}';
                var n3: Null<Int> = 12542413;
                if (n3 == null) {
                    n3 = 16777215;
                }
                level.MobsGen.LAST_LOG.push({ str: Std.string(str2), icon: null, c: cast(n3, Int) });
                m.m.elite = true;
                eliteSpots.push(new tool.CPoint(m.m.cx, m.m.cy));
                level.MobsGen.LAST_ELITES++;
            }
            n--;
        }
    }

    public function addElites(placedMobs: Array<{ var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; }>): Void {
        var genBit: Null<Int> = 11;
        var lootBit: Null<Int> = null;
        var gameplayBit: Null<Int> = null;
        var metaBit: Null<Int> = null;
        var visualBit: Null<Int> = null;
        var flags: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
        var ok: Bool;
        if (genBit != null) {
            ok = flags.genFlags & 1 << genBit != 0;
        } else if (lootBit != null) {
            ok = flags.lootFlags & 1 << lootBit != 0;
        } else if (gameplayBit != null) {
            ok = flags.gameplayFlags & 1 << gameplayBit != 0;
        } else if (metaBit != null) {
            ok = flags.metaFlags & 1 << metaBit != 0;
        } else {
            ok = visualBit != null ? flags.visualFlags & 1 << visualBit != 0 : true;
        }
        if (ok) {
            var mobsPerRooms = new haxe.ds.IntMap();
            var m: { var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; };
            var m: { var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; };
            for (m2 in placedMobs) {
                m = m2;
                var r: Room = m.pf.lMap.getRoomAt(m.m.cx, m.m.cy);
                if (r != null) {
                    if (mobsPerRooms.get(r.id) == null) {
                        mobsPerRooms.set(r.id, ([] : Array<{ var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; }>));
                    }
                    mobsPerRooms.get(r.id).push(m);
                }
            }
            for (roomMobs in mobsPerRooms) {
                var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast roomMobs : Array<Dynamic>));
                dh.keepOnly(function(element) {
                    var item: { var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; };
                    item = element;
                    return item.inf.canBeElite && !item.m.elite;
                });
                m = dh.getBest();
                if (m != null) {
                    var str2: String = 'Elite: ${m.m.kind} room=${Std.string(m.pf.room)}';
                    var n: Null<Int> = 12542413;
                    if (n == null) {
                        n = 16777215;
                    }
                    level.MobsGen.LAST_LOG.push({ str: Std.string(str2), icon: null, c: cast(n, Int) });
                    m.m.elite = true;
                    level.MobsGen.LAST_ELITES++;
                }
            }
        }
    }

    public function processRoomMarkers(levelMaxDist: Int): Void {
        var self = this;
        if (!this.inStone) {
            for (map in this.maps) {
                for (r in (cast map.rooms : Array<Room>)) {
                    var dmgTier: Int;
                    dmgTier = this.getDmgTier(map, r, levelMaxDist);
                    var lifeTier: Int;
                    lifeTier = this.getLifeTier(map, r, levelMaxDist);
                    for (m in (cast r.markers : Array<Marker>)) {
                        var mKind: String;
                        mKind = m.kind;
                        var id: String;
                        var cx: Int;
                        var cy: Int;
                        var mob: Mob;
                        var n: Null<Int>;
                        var mob2: Mob;
                        var n2: Null<Int>;
                        switch (mKind) {
                            case "EliteShrine":
                                id = m.mobId;
                                if (this.lInfos.group == 4 && r.rType == "Boss") {
                                    var ar: Array<String>;
                                    ar = ["Hammer", "Archer", "Grenader", "Hooker", "AxeThrower", "PirateChief", "Mage360"];
                                    id = this.rseed.arrayPick(cast ar);
                                }
                                if (id == null) {
                                    var levelMobses: Array<Rows.LevelMobsRow>;
                                    levelMobses = ([] : Array<Rows.LevelMobsRow>);
                                    var lInfosMobs: Array<Rows.LevelMobsRow>;
                                    lInfosMobs = cast this.lInfos.mobs;
                                    for (lInfosMob in lInfosMobs) {
                                        if (self.user.br_getDifficulty() >= lInfosMob.minDifficulty && (lInfosMob.maxDifficulty == null || self.user.br_getDifficulty() <= cast(lInfosMob.maxDifficulty, Int))) {
                                            levelMobses.push(lInfosMob);
                                        }
                                    }
                                    var avMobs: Array<Rows.LevelMobsRow>;
                                    avMobs = levelMobses;
                                    var mobMap: haxe.Constraints.IMap<Dynamic, Dynamic>;
                                    mobMap = new haxe.ds.StringMap<Dynamic>();
                                    for (m in avMobs) {
                                        mobMap.set(m.mob, true);
                                    }
                                    var all: Array<Rows.MobRow>;
                                    all = ([] : Array<Rows.MobRow>);
                                    var mobAll: Array<Rows.MobRow>;
                                    mobAll = (cast (Data.mob.all));
                                    for (item in mobAll) {
                                        if (mobMap.exists(item.id) && item.canBeElite && item.active) {
                                            all.push(item);
                                        }
                                    }
                                    if (all.length == 0) {
                                        return;
                                    }
                                    id = (cast this.rseed.arrayPick(cast all) : Rows.MobRow).id;
                                }
                                cx = r.x + m.cx + (m.width >> 1);
                                cy = r.y + m.cy + m.height - 1;
                                mob = new Mob(id, cx, cy, dmgTier, lifeTier, true);
                                mob.disableEliteSkill = m.customId == "noSkill";
                                mob.inShrine = true;
                                if (m.itemId != null) {
                                    mob.loots.push(LootType.InvItem(tool.InventItem.fromItem(m.itemId, null)));
                                }
                                r.mobs.push(mob);
                                level.MobsGen.LAST_ELITES++;
                                n = 12935935;
                                if (n == null) {
                                    n = 16777215;
                                }
                                level.MobsGen.LAST_LOG.push({ str: Std.string('Elite Jail $id at $cx,$cy'), icon: null, c: cast(n, Int) });
                            case "ForcedMob":
                                id = m.mobId;
                                if (id == null) {
                                    throw "missing mob id in ForcedMob in " + Std.string(r);
                                }
                                cx = r.x + m.cx + (m.width >> 1);
                                cy = r.y + m.cy + m.height - 1;
                                mob2 = new Mob(id, cx, cy, dmgTier, lifeTier, m.customId == "elite");
                                if (mob2.elite) {
                                    mob2.disableEliteSkill = true;
                                }
                                if (m.itemId != null) {
                                    mob2.loots.push(LootType.InvItem(tool.InventItem.fromItem(m.itemId, null)));
                                }
                                r.mobs.push(mob2);
                                if (mob2.elite) {
                                    level.MobsGen.LAST_ELITES++;
                                }
                                if (m.dir != 0) {
                                    @:bypassAccessor mob2.dir = m.dir;
                                }
                                n2 = 12935935;
                                if (n2 == null) {
                                    n2 = 16777215;
                                }
                                level.MobsGen.LAST_LOG.push({ str: Std.string('Forced mob $id at $cx,$cy'), icon: null, c: cast(n2, Int) });
                            default:
                                continue;
                        }
                    }
                }
            }
        }
    }

    public function generate(extraMobs: Array<Pkg_level_MobsGen_MobGenInfos>): Void {
        var isChallenge: Bool = this.lInfos.group == 3;
        if (isChallenge) {
            var n: Null<Int> = 65484;
            if (n == null) {
                n = 16777215;
            }
            level.MobsGen.LAST_LOG.push({ str: "CHALLENGE MODE", icon: null, c: cast(n, Int) });
        }
        if (this.lInfos.group == 4) {
            var n2: Null<Int> = 65484;
            if (n2 == null) {
                n2 = 16777215;
            }
            level.MobsGen.LAST_LOG.push({ str: "SCORING MODE", icon: null, c: cast(n2, Int) });
        }
        level.MobsGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
        var avMobs: Array<Pkg_level_MobsGen_MobGenInfos> = cast this.getAvailableMobs(extraMobs);
        this.placeMobsOnPlatforms(avMobs);
        var levelMaxDist: Int = this.getLevelMaxDist();
        var placedMobs: Array<{ var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; }> = ([] : Array<{ var inf: Rows.MobRow; var m: Mob; var pf: Pkg_level_MobsGen_MobPlatform; }>);
        var realPlacedCount: Int = this.fillPlacementData(placedMobs, levelMaxDist);
        realPlacedCount = this.addBosses(placedMobs, realPlacedCount);
        var totalMobCount2: Float = this.totalMobCount;
        var r: Float = realPlacedCount / Std.int((totalMobCount2 > 0.0 ? totalMobCount2 + 0.5 : (totalMobCount2 < 0.0 ? totalMobCount2 - 0.5 : 0.0)));
        if (this.inStone) {
            var totalMobCount3: Float = this.totalMobCount;
            var str2: String = 'Placed IN STONE =$realPlacedCount/${Std.int((totalMobCount3 > 0.0 ? totalMobCount3 + 0.5 : (totalMobCount3 < 0.0 ? totalMobCount3 - 0.5 : 0.0)))} (';
            var value: Float = Math.pow(10.0, 1.0);
            var value2: Float = r * 100.0 * value;
            var str3: String = str2 + (Std.int((r * 100.0 * value > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / value) + "%)";
            var n3: Null<Int>;
            if (r == 1.0) {
                n3 = 65280;
            } else {
                if (r > 0.8) {
                    n3 = 16762368;
                } else {
                    n3 = 16711680;
                }
            }
            if (n3 == null) {
                n3 = 16777215;
            }
            level.MobsGen.LAST_LOG.push({ str: Std.string(str3), icon: null, c: cast(n3, Int) });
        } else {
            var totalMobCount4: Float = this.totalMobCount;
            var str4: String = 'Placed=$realPlacedCount/${Std.int((totalMobCount4 > 0.0 ? totalMobCount4 + 0.5 : (totalMobCount4 < 0.0 ? totalMobCount4 - 0.5 : 0.0)))} (';
            var value3: Float = Math.pow(10.0, 1.0);
            var value4: Float = r * 100.0 * value3;
            var str5: String = str4 + (Std.int((r * 100.0 * value3 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / value3) + "%)";
            var n4: Null<Int>;
            if (r == 1.0) {
                n4 = 65280;
            } else {
                if (r > 0.8) {
                    n4 = 16762368;
                } else {
                    n4 = 16711680;
                }
            }
            if (n4 == null) {
                n4 = 16777215;
            }
            level.MobsGen.LAST_LOG.push({ str: Std.string(str5), icon: null, c: cast(n4, Int) });
        }
        level.MobsGen.LAST_LOG.push({ icon: null, str: "------------------------------------------------------", c: 4935796 });
        level.MobsGen.LAST_TOTAL = realPlacedCount;
        this.eliteTransform(placedMobs, isChallenge);
        this.addElites(placedMobs);
        this.processRoomMarkers(levelMaxDist);
    }

    public function hasRequiredDepth(levelDepth: Int, depthList: Array<Dynamic>): Bool {
        for (depth in depthList) {
            if (cast(depth, Float) == levelDepth) {
                return true;
            }
        }
        return false;
    }

    public function getDmgTier(map: LevelMap, room: Room, levelMaxDist: Int): Int {
        var dmgTier: Int = map.mobDmgTier;
        var dmgExtra: Int = 0;
        dmgExtra = cast(Cdb.getExtraMobTierValue(this.lInfos.id == "Bank" ? this.user.game.data.bankReplacedLevel : this.lInfos.id, this.user.br_getDifficulty()), Int);
        dmgExtra *= room.spawnDistance;
        var value: Float = dmgExtra / levelMaxDist;
        return dmgTier + Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
    }

    public function getLifeTier(map: LevelMap, room: Room, levelMaxDist: Int): Int {
        var lifeTier: Int = map.mobLifeTier;
        var lifeExtra: Int = 0;
        lifeExtra = cast(Cdb.getExtraMobTierValue(this.lInfos.id == "Bank" ? this.user.game.data.bankReplacedLevel : this.lInfos.id, this.user.br_getDifficulty(), true), Int);
        lifeExtra *= room.spawnDistance;
        var value: Float = lifeExtra / levelMaxDist;
        return lifeTier + Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
    }

    public function pickBestPlatform(lmob: Pkg_level_MobsGen_MobGenInfos, r: Room): Pkg_level_MobsGen_MobPlatform {
        var self = this;
        var mob: Rows.MobRow = Data.mob.byId.get(lmob.mobId);
        var mPlatforms: Array<Pkg_level_MobsGen_MobPlatform> = ([] : Array<Pkg_level_MobsGen_MobPlatform>);
        for (item in (cast this.pfPerMob.get(mob.id) : Array<Pkg_level_MobsGen_MobPlatform>)) {
            if (self.testMobConstraint(item, lmob)) {
                mPlatforms.push(item);
            }
        }
        this.pfPerMob.set(mob.id, mPlatforms);
        if (mPlatforms.length == 0) {
            return null;
        }
        var dh: tool.DecisionHelper<Pkg_level_MobsGen_MobPlatform> = new tool.DecisionHelper<Pkg_level_MobsGen_MobPlatform>((cast mPlatforms : Array<Pkg_level_MobsGen_MobPlatform>));
        if (r != null) {
            dh.remove(function(element1) return element1.room != r);
        }
        dh.score(function(element2) return element2.wid * 0.6);
        dh.score(function(element3) return this.countTotal(null, element3) * -10.0);
        if (!(mob.genTags & 1 << (8 : Int) != 0)) {
            if (mob.genTags & 1 << (0 : Int) != 0) {
                dh.score(function(element4) return element4.wid < 7 ? 10.0 : (element4.wid > 10 ? -5.0 : 0.0));
            } else {
                dh.score(function(element5) return element5.wid < 7 ? -15.0 : 0.0);
            }
        } else {
            dh.remove(function(element6) return (function(pf: Pkg_level_MobsGen_MobPlatform): Bool {
                var n: Int = pf.left + pf.wid - 1;
                for (cx in pf.left...n) {
                    if (pf.room.hasMarkerAt("Water", cx, pf.walkY)) {
                        return true;
                    }
                }
                return false;
            })(element6));
        }
        dh.score(function(element7) {
            element7;
            var rseed: Rand = this.rseed;
            return rseed.random(10);
        });
        return dh.getBest();
    }

    public function testMobConstraint(pf: Pkg_level_MobsGen_MobPlatform, lm: Pkg_level_MobsGen_MobGenInfos): Bool {
        var m: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: Rows.ItemRowIcon; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<Rows.MobRowNewSkillArea>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: Rows.MobRowNewSkillChargeAnim; var commonEffects: Array<Rows.MobRowNewSkillCommonEffects>; var cooldown: Float; var execAnim: Rows.MobRowNewSkillChargeAnim; var fx: Array<{ var allocMode: String; var color: Rows.MobNewSkillFxRowColor; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<Rows.MobRowNewSkillProjectile>; var props: Rows.MobRowNewSkillProps; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; var cannotBeNecromanced: Null<Bool>; var cannotBeShield: Null<Bool>; var cannotChangeDir: Null<Bool>; var cellLoot: Null<Int>; var cellRatioCount: Null<Float>; var chainSegmentCount: Null<Int>; var climbEndDist: Null<Int>; var color: Null<Int>; var color2: Null<Int>; var combatMusic: String; var combatMusicIntro: String; var delay: Null<Float>; var directHitBumpForce: Null<Float>; var directHitStunChance: Null<Float>; var directHitStunDuration: Null<Float>; var disableEliteSidekicks: Null<Bool>; var dmgSoftCap: Dynamic; var doNotScaleLife: Null<Bool>; var dontSpatialiseSounds: Null<Bool>; var duration: Null<Float>; var evolveThreshold: Dynamic; var fallResistance: Null<Float>; var far: Null<Float>; var fixedCD: Null<Float>; var gemDropSize: Null<Int>; var hideInStatPanel: Null<Bool>; var highlightOnKill: Null<Bool>; var idleAnimSpeed: Null<Float>; var immortalityDuration: Null<Float>; var immortalityLifeMul: Null<Float>; var insensitiveSpike: Null<Bool>; var isTrashMob: Null<Bool>; var lockAiPhase: Null<Float>; var maxSpeed: Null<Float>; var minSpeed: Null<Float>; var moveCD: Null<Float>; var movePauseMul: Null<Float>; var moveSpeedMul: Null<Float>; var near: Null<Float>; var noCollideHero: Null<Bool>; var noContactAttack: Null<Bool>; var noHitDistort: Null<Bool>; var obstruateDoors: Null<Bool>; var pickUpScale: Null<Float>; var prct: Null<Float>; var range: Null<Float>; var reducedGravityFactor: Null<Float>; var runFactor: Null<Float>; var sfxMaxDistance: Null<Float>; var speed: Null<Float>; var stunDurationAfterFall: Null<Float>; var walkAnimSpeed: Null<Float>; var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Rows.MobRowSkill>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(lm.mobId);
        if (pf.wid < m.minPfSize) {
            return false;
        }
        var n2: Int = pf.room.countParents("Combat");
        if (n2 < lm.minCombatsBefore) {
            return false;
        }
        if (lm.maxCombatsBefore >= 0 && lm.maxCombatsBefore < n2) {
            return false;
        }
        var n: Float = this.countTotal(pf.room, null);
        if (n >= cast(this.roomMaxMobs.get(pf.room), Int)) {
            return false;
        }
        var n3: Int = this.countKind(lm.mobId, pf.room, null);
        if (!(lm.singleRoomRatio >= 0.0) && m.maxPerRoom > 0 && n3 >= m.maxPerRoom) {
            return false;
        }
        n3 = this.countKind(lm.mobId, null, pf);
        if (!(lm.singleRoomRatio >= 0.0) && m.maxPerPlatform > 0 && n3 >= m.maxPerPlatform) {
            return false;
        }
        if (cast(this.pfMaxMobs.get(pf.left + pf.collY * 10000), Float) < (cast Data.mob.byId.get(lm.mobId) : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: Rows.ItemRowIcon; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<Rows.MobRowNewSkillArea>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: Rows.MobRowNewSkillChargeAnim; var commonEffects: Array<Rows.MobRowNewSkillCommonEffects>; var cooldown: Float; var execAnim: Rows.MobRowNewSkillChargeAnim; var fx: Array<{ var allocMode: String; var color: Rows.MobNewSkillFxRowColor; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<Rows.MobRowNewSkillProjectile>; var props: Rows.MobRowNewSkillProps; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; var cannotBeNecromanced: Null<Bool>; var cannotBeShield: Null<Bool>; var cannotChangeDir: Null<Bool>; var cellLoot: Null<Int>; var cellRatioCount: Null<Float>; var chainSegmentCount: Null<Int>; var climbEndDist: Null<Int>; var color: Null<Int>; var color2: Null<Int>; var combatMusic: String; var combatMusicIntro: String; var delay: Null<Float>; var directHitBumpForce: Null<Float>; var directHitStunChance: Null<Float>; var directHitStunDuration: Null<Float>; var disableEliteSidekicks: Null<Bool>; var dmgSoftCap: Dynamic; var doNotScaleLife: Null<Bool>; var dontSpatialiseSounds: Null<Bool>; var duration: Null<Float>; var evolveThreshold: Dynamic; var fallResistance: Null<Float>; var far: Null<Float>; var fixedCD: Null<Float>; var gemDropSize: Null<Int>; var hideInStatPanel: Null<Bool>; var highlightOnKill: Null<Bool>; var idleAnimSpeed: Null<Float>; var immortalityDuration: Null<Float>; var immortalityLifeMul: Null<Float>; var insensitiveSpike: Null<Bool>; var isTrashMob: Null<Bool>; var lockAiPhase: Null<Float>; var maxSpeed: Null<Float>; var minSpeed: Null<Float>; var moveCD: Null<Float>; var movePauseMul: Null<Float>; var moveSpeedMul: Null<Float>; var near: Null<Float>; var noCollideHero: Null<Bool>; var noContactAttack: Null<Bool>; var noHitDistort: Null<Bool>; var obstruateDoors: Null<Bool>; var pickUpScale: Null<Float>; var prct: Null<Float>; var range: Null<Float>; var reducedGravityFactor: Null<Float>; var runFactor: Null<Float>; var sfxMaxDistance: Null<Float>; var speed: Null<Float>; var stunDurationAfterFall: Null<Float>; var walkAnimSpeed: Null<Float>; var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Rows.MobRowSkill>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).pfCost) {
            return false;
        }
        if (m.genTags & 1 << 4 != 0) {
            var n2: Int = pf.left + pf.wid - 1 + 1;
            for (x in pf.left...n2) {
                var lm1: LevelMap = pf.lMap;
                var wy1: Int = pf.walkY;
                var room1: Int = (x >= 0 && x < lm1.wid && wy1 >= 0 && wy1 < lm1.hei ? lm1.cellToRoom[x + wy1 * lm1.wid] : -1);
                var lm2: LevelMap = pf.lMap;
                var cy1: Int = pf.lMap.getCeilY(x, pf.walkY, false, false);
                var room2: Int = (x >= 0 && x < lm2.wid && cy1 >= 0 && cy1 < lm2.hei ? lm2.cellToRoom[x + cy1 * lm2.wid] : -1);
                var ok: Bool;
                if (room1 == room2) {
                    var lm3: LevelMap = pf.lMap;
                    var idx: Int = x + pf.lMap.getCeilY(x, pf.walkY, false, false) * lm3.wid;
                    if (idx >= lm3.fastSpots.length) {
                        ok = false;
                    } else {
                        var sf: SpotFlags = lm3.fastSpots[idx];
                        var k: Int = 17;
                        ok = (sf != null && ((k > 31 ? sf.high : sf.low) & 1 << k) != 0);
                    }
                } else {
                    ok = true;
                }
                if (!ok && !pf.lMap.hasMarker("DisableMobGen", x, pf.lMap.getCeilY(x, pf.walkY, false, false))) {
                    continue;
                }
                return false;
            }
        }
        if (lm.cdbProps != null && lm.cdbProps.minDistBetweenThem != null) {
            var id: String = lm.mobId;
            for (pft in this.platforms) {
                if (pft == pf) {
                    continue;
                }
                for (m in pft.mobs) {
                    var tooClose: Bool;
                    if (m.mobId == id) {
                        var dx: Float = Std.int(pft.left + pft.wid * 0.5);
                        var dy: Float = pft.walkY;
                        var dx2: Float = Std.int(pf.left + pf.wid * 0.5);
                        var dy2: Float = pf.walkY;
                        tooClose = (dx - dx2) * (dx - dx2) + (dy - dy2) * (dy - dy2) < cast(lm.cdbProps.minDistBetweenThem, Float) * cast(lm.cdbProps.minDistBetweenThem, Float);
                    } else {
                        tooClose = false;
                    }
                    if (tooClose) {
                        return false;
                    }
                }
            }
        }
        if (m.minPfHeight > 0 && pf.minHeight < m.minPfHeight) {
            return false;
        }
        if (lm.cdbProps != null && lm.cdbProps.inDoor != null) {
            var cx: Int = Std.int(pf.left + pf.wid / 2.0);
            var roomMap: LevelMap = pf.room.map;
            var idx2: Int = cx + pf.walkY * roomMap.wid;
            var inDoor: Bool;
            if (idx2 >= roomMap.fastSpots.length) {
                inDoor = false;
            } else {
                var sf2: SpotFlags = roomMap.fastSpots[idx2];
                var k2: Int = 29;
                inDoor = (sf2 != null && ((k2 > 31 ? sf2.high : sf2.low) & 1 << k2) != 0);
            }
            if (lm.cdbProps.inDoor != inDoor) {
                return false;
            }
        }
        return true;
    }

    public function countTotal(room: Room, pf: Pkg_level_MobsGen_MobPlatform): Float {
        if (pf != null) {
            return pf.mobs.length;
        }
        var n: Float = 0.0;
        for (pf in this.platforms) {
            if (room == null || pf.room == room) {
            for (m in (cast pf.mobs : Array<Pkg_level_MobsGen_MobGenInfos>)) {
                n += (cast Data.mob.byId.get(m.mobId) : Rows.MobRow).pfCost;
            }
            }
        }
        return n;
    }

    public function countKind(k: String, room: Room, pf: Pkg_level_MobsGen_MobPlatform): Int {
        var n: Int = 0;
        if (pf != null) {
            for (m in pf.mobs) {
                if (m.mobId == k) {
                    n++;
                }
            }
        } else {
            for (pf in this.platforms) {
                if (pf.room != room) {
                    continue;
                }
                for (m in (cast pf.mobs : Array<Pkg_level_MobsGen_MobGenInfos>)) {
                    if (m.mobId == k) {
                        n++;
                    }
                }
            }
        }
        return n;
    }
}

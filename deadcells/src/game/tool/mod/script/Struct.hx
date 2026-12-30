// This file has been completely decompiled.
package tool.mod.script;

import level.MerchantType;
import level.RoomNode as Pkg_level_RoomNode;
import level.struct.ModedLevel;
import libs.Rand;
import libs.misc.Lib;

class Struct {

    public static function p_Init(_levelStruct: level.LevelStruct): Void {
        tool.mod.script.Struct.p_LevelStruct = _levelStruct;
        var structP_OnHeroChangeExitRoomID: Int = tool.mod.script.Struct.p_OnHeroChangeExitRoomID;
        if (structP_OnHeroChangeExitRoomID == -1) {
            tool.mod.script.Struct.p_OnHeroChangeExitRoomID = pr.ModEventManager.get_instance().onHeroEnteredExitRoom.register(tool.mod.script.Struct.p_OnHeroChangeExitRoom);
        }
        var structP_OnHeroDiesID: Int = tool.mod.script.Struct.p_OnHeroDiesID;
        if (structP_OnHeroDiesID == -1) {
            tool.mod.script.Struct.p_OnHeroDiesID = pr.ModEventManager.get_instance().onHeroDies.register(tool.mod.script.Struct.p_OnHeroDies);
        }
    }

    public static function p_Release(): Void {
        tool.mod.script.Struct.p_allRooms = ([] : Array<tool.mod.script.RoomNode>);
    }

    public static function p_OnHeroChangeExitRoom(_roomName: Dynamic): Void {
        var var1: String = (_roomName == null ? null : Std.string(_roomName));
        ModedLevel.nextLevel = var1;
    }

    public static function p_OnHeroDies(_dummy: Dynamic): Void {
        ModedLevel.nextLevel = "";
    }

    public static function get_allRooms(): Array<tool.mod.script.RoomNode> {
        tool.mod.script.Struct.p_RebuildAllRooms();
        return tool.mod.script.Struct.p_allRooms;
    }

    public static function applyDifficulty(): Void {
        if (tool.mod.script.Struct.p_LevelStruct.nodes.exists("Healing")) {
            var n: Pkg_level_RoomNode = tool.mod.script.Struct.p_LevelStruct.getId("Healing");
            var br_healFountainLockLevel2: Int = tool.mod.script.Struct.p_LevelStruct.user.br_healFountainLockLevel();
            var var9: Null<Int>;
            var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
            var var35: Bool;
            var var81: Null<Int>;
            var lInfosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
            var var96: Bool;
            switch (br_healFountainLockLevel2) {
                case 0:
                case 1:
                    var9 = 4;
                    lInfosFlagsProps = tool.mod.script.Struct.p_LevelStruct.lInfos.flagsProps;
                    if (var9 != null) {
                        var35 = lInfosFlagsProps.genFlags & 1 << cast(var9, Int) != 0;
                    } else {
                        if (null != null) {
                            var35 = lInfosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var35 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var35 = lInfosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var35 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (!var35) {
                        n.addGenData(cast { broken: (true : Null<Bool>) });
                        n.addGenData(cast { flaskRefill: (true : Null<Bool>) });
                    }
                case 2:
                    n.addGenData(cast { broken: (true : Null<Bool>) });
                    n.addGenData(cast { flaskRefill: (true : Null<Bool>) });
                case 3:
                    n.addGenData(cast { broken: (true : Null<Bool>) });
                    var81 = 5;
                    lInfosFlagsProps2 = tool.mod.script.Struct.p_LevelStruct.lInfos.flagsProps;
                    if (var81 != null) {
                        var96 = lInfosFlagsProps2.genFlags & 1 << cast(var81, Int) != 0;
                    } else {
                        if (null != null) {
                            var96 = lInfosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var96 = lInfosFlagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var96 = lInfosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var96 = null == null || lInfosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (var96) {
                        n.addGenData(cast { flaskRefill: (true : Null<Bool>) });
                    }
                case 4:
                    n.addGenData(cast { broken: (true : Null<Bool>) });
            }
        }
    }

    public static function p_RebuildAllRooms(): Void {
        for (levelRoomNode in tool.mod.script.Struct.p_LevelStruct.all) {
            if (levelRoomNode == null) {
                throw "A null room is present in struct.all";
            }
            var roomNode: tool.mod.script.RoomNode;
            roomNode = tool.mod.script.RoomNode.p_RoomMap.get(levelRoomNode);
            if (roomNode == null) {
                tool.mod.script.Struct.p_allRooms.push(new tool.mod.script.RoomNode(levelRoomNode));
            } else {
                if (tool.mod.script.Struct.p_allRooms.indexOf(roomNode, null) == -1) {
                    tool.mod.script.Struct.p_allRooms.push(roomNode);
                }
            }
        }
    }

    public static function createSpecificRoom(_roomName: String): tool.mod.script.RoomNode {
        var room: { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; } = Data.room.resolve(_roomName, true);
        if (room == null) {
            throw "createSpecificRoom : The Room called \"" + _roomName + "\" does not exist.";
        }
        return new tool.mod.script.RoomNode(tool.mod.script.Struct.p_LevelStruct.createNode(null, room.id, null, null));
    }

    public static function createRoomFromGroup(_groupName: String): tool.mod.script.RoomNode {
        return null;
    }

    public static function createRoomWithType(_typeName: String): tool.mod.script.RoomNode {
        if (_typeName == "DualTreasure") {
            _typeName = "MultiTreasure";
        }
        var rooms: Array<{ var color: Int; var id: String; }> = ([] : Array<{ var color: Int; var id: String; }>);
        for (var14 in (cast (cast (Data.roomType.all)) : Array<{ var color: Int; var id: String; }>)) {
            if (var14.id == _typeName) {
                rooms.push(var14);
            }
        }
        if (rooms == null || rooms.length == 0) {
            throw "createRoomWithType : The room type called \"" + _typeName + "\"does not exist.";
        }
        return new tool.mod.script.RoomNode(tool.mod.script.Struct.p_LevelStruct.createNode(_typeName, null, null, null));
    }

    public static function createRoomWithTypeFromGroup(_typeName: String, _groupName: String): tool.mod.script.RoomNode {
        var rooms: Array<{ var color: Int; var id: String; }> = ([] : Array<{ var color: Int; var id: String; }>);
        for (var14 in (cast (cast (Data.roomType.all)) : Array<{ var color: Int; var id: String; }>)) {
            if (var14.id == _typeName) {
                rooms.push(var14);
            }
        }
        if (rooms == null || rooms.length == 0) {
            throw "createRoomWithTypeFromGroup : The room type called \"" + _typeName + "\"does not exist.";
        }
        var groupID: Int = Data.room.sheet.props.separatorTitles.indexOf(_groupName, null);
        if (groupID == -1) {
            throw "createRoomWithTypeFromGroup : The room group called \"" + _groupName + "\" does not exist.";
        }
        return new tool.mod.script.RoomNode(tool.mod.script.Struct.p_LevelStruct.createNode(_typeName, null, groupID, null));
    }

    public static function createAndAddRoomsBetween(_typeName: String, _groupName: String, _count: Int, _startName: String, _ends: Array<String>, _minSpawnDistance: Int): Array<tool.mod.script.RoomNode> {
        var rooms: Array<{ var color: Int; var id: String; }> = ([] : Array<{ var color: Int; var id: String; }>);
        for (var18 in (cast (cast (Data.roomType.all)) : Array<{ var color: Int; var id: String; }>)) {
            if (var18.id == _typeName) {
                rooms.push(var18);
            }
        }
        if (rooms == null || rooms.length == 0) {
            throw "createAndAddRoomsBetween : The room type called \"" + _typeName + "\"does not exist.";
        }
        var groupID: Int;
        if (_groupName != "") {
            groupID = Data.room.sheet.props.separatorTitles.indexOf(_groupName, null);
            if (groupID == -1) {
                throw "createAndAddRoomsBetween : The room group called \"" + _groupName + "\" does not exist.";
            }
        } else {
            groupID = -1;
        }
        var roomsCreated: Array<Pkg_level_RoomNode>;
        if (groupID != -1) {
            roomsCreated = tool.mod.script.Struct.p_LevelStruct.addRooms(_typeName, null, groupID, _count, _startName, cast _ends, _minSpawnDistance);
        } else {
            roomsCreated = tool.mod.script.Struct.p_LevelStruct.addRooms(_typeName, null, null, _count, _startName, cast _ends, _minSpawnDistance);
        }
        var result: Array<tool.mod.script.RoomNode> = ([] : Array<tool.mod.script.RoomNode>);
        for (room in roomsCreated) {
            result.push(new tool.mod.script.RoomNode(room));
        }
        return result;
    }

    public static function createShopWithType(_merchantType: MerchantType): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(tool.mod.script.Struct.p_LevelStruct.createNode("Shop", null, null, null).addGenData(cast { forcedMerchantType: _merchantType }));
    }

    public static inline function createShop(): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(tool.mod.script.Struct.p_LevelStruct.createNode("Shop", null, null, null));
    }

    public static inline function createPerkShop(): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(tool.mod.script.Struct.p_LevelStruct.createNode(null, "PerkShop", null, null));
    }

    public static inline function createTimedBranch(_timedDoor: Null<Float>): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(tool.mod.script.Struct.p_LevelStruct.createTimedBranch(_timedDoor));
    }

    public static inline function createTimedBranchBefore(_roomNode: tool.mod.script.RoomNode, _timedDoor: Null<Float>): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(tool.mod.script.Struct.p_LevelStruct.createTimedBranchBefore(_roomNode.p_RoomNode, _timedDoor));
    }

    public static function createZChallengeAfter(roomName: String, needCross: Bool = false, _typeName: String, templateId: String, group: Null<Int>): Void {
        if (roomName == null) {
            throw "createZChallengeAfter : roomName == NULL";
        }
        var r: Pkg_level_RoomNode = tool.mod.script.Struct.p_LevelStruct.getId(roomName);
        if (r != null) {
            tool.mod.script.Struct.p_LevelStruct.createZChallengeAfter(r, needCross, _typeName, templateId, group);
        } else {
            throw "createZChallengeAfter : roomName : \"" + roomName + "\" does not exist.";
        }
    }

    public static function createTeleportBefore(_roomNode: tool.mod.script.RoomNode): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(tool.mod.script.Struct.p_LevelStruct.createTeleportBefore(_roomNode.p_RoomNode, null));
    }

    public static inline function createTeleportAfter(_roomNode: tool.mod.script.RoomNode): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(tool.mod.script.Struct.p_LevelStruct.createTeleportAfter(_roomNode.p_RoomNode, null));
    }

    public static function createRunicZDoor(_roomNode: tool.mod.script.RoomNode, _runesNeeded: Int, _rooms: Array<tool.mod.script.RoomNode>): Void {
        var rooms: Array<Pkg_level_RoomNode> = new Array();
        for (room in _rooms) {
            rooms.push(room.p_RoomNode);
        }
        tool.mod.script.Struct.p_LevelStruct.createRunicZDoor(null, _roomNode.p_RoomNode, _runesNeeded, null, null, null, rooms);
    }

    public static function createRunicZDoorWithCombatCount(_roomNode: tool.mod.script.RoomNode, _runesNeeded: Int, _combatRoomCount: Int, _rooms: Array<tool.mod.script.RoomNode>): Void {
        var rooms: Array<Pkg_level_RoomNode> = new Array();
        for (room in _rooms) {
            rooms.push(room.p_RoomNode);
        }
        tool.mod.script.Struct.p_LevelStruct.createRunicZDoor(null, _roomNode.p_RoomNode, _runesNeeded, null, _combatRoomCount, null, rooms);
    }

    public static function createSpecificExit(_targetLevelName: String, _exitRoomName: String): tool.mod.script.ExitNode {
        var id: String;
        var room: { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; } = Data.room.resolve(_exitRoomName, true);
        if (room == null) {
            throw "createSpecificExit : The exit room called \"" + _exitRoomName + "\" does not exist.";
        }
        var level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.resolve(_targetLevelName, true);
        if (level_ == null) {
            id = "ModedLevel";
        } else {
            id = level_.id;
        }
        var actualRoom: Pkg_level_RoomNode = tool.mod.script.Struct.p_LevelStruct.createExit(id, room.id, null, null);
        var exit: tool.mod.script.ExitNode = new tool.mod.script.ExitNode(actualRoom);
        exit.setName(_targetLevelName);
        return exit;
    }

    public static function createExitFromGroup(_targetLevelName: String, _exitGroupName: String): tool.mod.script.ExitNode {
        var whereIs: Int = Data.room.sheet.props.separatorTitles.indexOf(_exitGroupName, null);
        if (whereIs == -1) {
            throw "createExitFromGroup : The room group called \"" + _exitGroupName + "\" does not exist.";
        }
        var id: String;
        var level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.resolve(_targetLevelName, true);
        if (level_ == null) {
            id = "ModedLevel";
        } else {
            id = level_.id;
        }
        var actualRoom: Pkg_level_RoomNode = tool.mod.script.Struct.p_LevelStruct.createExit(id, null, cast(_exitGroupName, Int), null);
        var exit: tool.mod.script.ExitNode = new tool.mod.script.ExitNode(actualRoom);
        exit.setName(_targetLevelName);
        return exit;
    }

    public static function createExit(_targetLevelName: String): tool.mod.script.ExitNode {
        var level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.resolve(_targetLevelName, true);
        var id: String = (level_ == null ? "ModedLevel" : level_.id);
        var actualRoom: Pkg_level_RoomNode = tool.mod.script.Struct.p_LevelStruct.createExit(id, null, null, null);
        var exit: tool.mod.script.ExitNode = new tool.mod.script.ExitNode(actualRoom);
        exit.setName(_targetLevelName);
        return exit;
    }

    public static function createCross(_roomName: String): tool.mod.script.RoomNode {
        return tool.mod.script.Struct.createRoomWithTypeFromGroup("Corridor", "Common").setName(_roomName);
    }

    public static function getRoomByName(_roomName: String): tool.mod.script.RoomNode {
        var room: Pkg_level_RoomNode = tool.mod.script.Struct.p_LevelStruct.getId(_roomName);
        return tool.mod.script.RoomNode.p_RoomMap.get(room);
    }

    public static function changeNextLevelsExit(_exitToChange: String, _newExit: String, nextModdedLevel: String = ""): Void {
        var newLevel: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        newLevel.set(CdbKindsByName.getLevelKind(_newExit), nextModdedLevel);
        pr.Game.ME.nextLevelOverridenExit.set(CdbKindsByName.getLevelKind(_exitToChange), newLevel);
    }

    public static function isRandomBelow(_limit: Float): Bool {
        var p_LevelStructRng: Rand = tool.mod.script.Struct.p_LevelStruct.rng;
        var var13: Float = (p_LevelStructRng.seed * 16807.0) % 2147483647.0;
        p_LevelStructRng.seed = var13;
        return ((Std.int(var13) & 1073741823) : Int) % 10007 / 10007.0 < (_limit < 0.0 ? 0.0 : (_limit > 1.0 ? 1.0 : _limit));
    }

    public static function shuffleArray(_array: Array<Dynamic>): Void {
        Lib.shuffleArray(cast _array, tool.mod.script.Struct.p_LevelStruct.rng.random);
    }

    public static var p_allRooms: Array<tool.mod.script.RoomNode> = [];

    public static var p_LevelStruct: level.LevelStruct;

    public static var p_OnHeroChangeExitRoomID: Int = -1;

    public static var p_OnHeroDiesID: Int = -1;

}

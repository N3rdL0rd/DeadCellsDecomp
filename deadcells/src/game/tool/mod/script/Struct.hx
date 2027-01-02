// This file has been completely decompiled.
package tool.mod.script;

import level.MerchantType;
import level.RoomNode as LevelRoomNode;
import level.struct.ModedLevel;
import libs.Rand;
import libs.misc.Lib;

class Struct {
    public static function p_Init(_levelStruct: level.LevelStruct): Void {
        p_LevelStruct = _levelStruct;
        var structP_OnHeroChangeExitRoomID: Int = p_OnHeroChangeExitRoomID;
        if (structP_OnHeroChangeExitRoomID == -1) {
            p_OnHeroChangeExitRoomID = pr.ModEventManager.get_instance().onHeroEnteredExitRoom.register(p_OnHeroChangeExitRoom);
        }
        var structP_OnHeroDiesID: Int = p_OnHeroDiesID;
        if (structP_OnHeroDiesID == -1) {
            p_OnHeroDiesID = pr.ModEventManager.get_instance().onHeroDies.register(p_OnHeroDies);
        }
    }

    public static function p_Release(): Void {
        p_allRooms = ([] : Array<tool.mod.script.RoomNode>);
    }

    public static function p_OnHeroChangeExitRoom(_roomName: Dynamic): Void {
        var roomName: String = (_roomName == null ? null : Std.string(_roomName));
        ModedLevel.nextLevel = roomName;
    }

    public static function p_OnHeroDies(_dummy: Dynamic): Void {
        ModedLevel.nextLevel = "";
    }

    public static var allRooms(get, never): Array<tool.mod.script.RoomNode>;
    public static function get_allRooms(): Array<tool.mod.script.RoomNode> {
        p_RebuildAllRooms();
        return p_allRooms;
    }

    public static function applyDifficulty(): Void {
        if (p_LevelStruct.nodes.exists("Healing")) {
            var n: LevelRoomNode = p_LevelStruct.getId("Healing");
            var br_healFountainLockLevel: Int = p_LevelStruct.user.br_healFountainLockLevel();
            var n2: Null<Int>;
            var lInfosFlagsProps: Data.Level_flagsProps;
            var hasFlag: Bool;
            var n3: Null<Int>;
            var lInfosFlagsProps2: Data.Level_flagsProps;
            var hasFlag2: Bool;
            switch (br_healFountainLockLevel) {
                case 0:
                case 1:
                    n2 = 4;
                    lInfosFlagsProps = p_LevelStruct.lInfos.flagsProps;
                    if (n2 != null) {
                        hasFlag = lInfosFlagsProps.genFlags.toInt() & 1 << cast(n2, Int) != 0;
                    } else {
                        if (null != null) {
                            hasFlag = lInfosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                hasFlag = lInfosFlagsProps.gameplayFlags.toInt() & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    hasFlag = lInfosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0;
                                } else {
                                    hasFlag = null == null || lInfosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (!hasFlag) {
                        n.addGenData(cast { broken: (true : Null<Bool>) });
                        n.addGenData(cast { flaskRefill: (true : Null<Bool>) });
                    }
                case 2:
                    n.addGenData(cast { broken: (true : Null<Bool>) });
                    n.addGenData(cast { flaskRefill: (true : Null<Bool>) });
                case 3:
                    n.addGenData(cast { broken: (true : Null<Bool>) });
                    n3 = 5;
                    lInfosFlagsProps2 = p_LevelStruct.lInfos.flagsProps;
                    if (n3 != null) {
                        hasFlag2 = lInfosFlagsProps2.genFlags.toInt() & 1 << cast(n3, Int) != 0;
                    } else {
                        if (null != null) {
                            hasFlag2 = lInfosFlagsProps2.lootFlags.toInt() & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                hasFlag2 = lInfosFlagsProps2.gameplayFlags.toInt() & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    hasFlag2 = lInfosFlagsProps2.metaFlags.toInt() & 1 << cast(null, Int) != 0;
                                } else {
                                    hasFlag2 = null == null || lInfosFlagsProps2.visualFlags.toInt() & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (hasFlag2) {
                        n.addGenData(cast { flaskRefill: (true : Null<Bool>) });
                    }
                case 4:
                    n.addGenData(cast { broken: (true : Null<Bool>) });
            }
        }
    }

    public static function p_RebuildAllRooms(): Void {
        for (levelRoomNode in p_LevelStruct.all) {
            if (levelRoomNode == null) {
                throw "A null room is present in struct.all";
            }
            var roomNode: tool.mod.script.RoomNode = tool.mod.script.RoomNode.p_RoomMap.get(levelRoomNode);
            if (roomNode == null) {
                p_allRooms.push(new tool.mod.script.RoomNode(levelRoomNode));
            } else {
                if (p_allRooms.indexOf(roomNode, null) == -1) {
                    p_allRooms.push(roomNode);
                }
            }
        }
    }

    public static function createSpecificRoom(_roomName: String): tool.mod.script.RoomNode {
        var room = Data.room.resolve(_roomName, true);
        if (room == null) {
            throw "createSpecificRoom : The Room called \"" + _roomName + "\" does not exist.";
        }
        return new tool.mod.script.RoomNode(p_LevelStruct.createNode(null, room.id.toString(), null, null));
    }

    public static function createRoomFromGroup(_groupName: String): tool.mod.script.RoomNode {
        return null;
    }

    public static function createRoomWithType(_typeName: String): tool.mod.script.RoomNode {
        if (_typeName == "DualTreasure") {
            _typeName = "MultiTreasure";
        }
        var rooms: Array<Data.RoomType> = ([] : Array<Data.RoomType>);
        for (item in Data.roomType.all.castArray()) {
            if (item.id.toString() == _typeName) {
                rooms.push(item);
            }
        }
        if (rooms == null || rooms.length == 0) {
            throw "createRoomWithType : The room type called \"" + _typeName + "\"does not exist.";
        }
        return new tool.mod.script.RoomNode(p_LevelStruct.createNode(_typeName, null, null, null));
    }

    public static function createRoomWithTypeFromGroup(_typeName: String, _groupName: String): tool.mod.script.RoomNode {
        var rooms: Array<Data.RoomType> = ([] : Array<Data.RoomType>);
        for (item in Data.roomType.all.castArray()) {
            if (item.id.toString() == _typeName) {
                rooms.push(item);
            }
        }
        if (rooms == null || rooms.length == 0) {
            throw "createRoomWithTypeFromGroup : The room type called \"" + _typeName + "\"does not exist.";
        }
        var groupID: Int = Data.room.sheet.props.separatorTitles.indexOf(_groupName, null);
        if (groupID == -1) {
            throw "createRoomWithTypeFromGroup : The room group called \"" + _groupName + "\" does not exist.";
        }
        return new tool.mod.script.RoomNode(p_LevelStruct.createNode(_typeName, null, groupID, null));
    }

    public static function createAndAddRoomsBetween(_typeName: String, _groupName: String, _count: Int, _startName: String, _ends: Array<String>, _minSpawnDistance: Int): Array<tool.mod.script.RoomNode> {
        var rooms: Array<Data.RoomType> = ([] : Array<Data.RoomType>);
        for (item in Data.roomType.all.castArray()) {
            if (item.id.toString() == _typeName) {
                rooms.push(item);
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
        var roomsCreated: Array<LevelRoomNode>;
        if (groupID != -1) {
            roomsCreated = p_LevelStruct.addRooms(_typeName, null, groupID, _count, _startName, cast _ends, _minSpawnDistance);
        } else {
            roomsCreated = p_LevelStruct.addRooms(_typeName, null, null, _count, _startName, cast _ends, _minSpawnDistance);
        }
        var result: Array<tool.mod.script.RoomNode> = ([] : Array<tool.mod.script.RoomNode>);
        for (room in roomsCreated) {
            result.push(new tool.mod.script.RoomNode(room));
        }
        return result;
    }

    public static function createShopWithType(_merchantType: MerchantType): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(p_LevelStruct.createNode("Shop", null, null, null).addGenData(cast { forcedMerchantType: _merchantType }));
    }

    public static inline function createShop(): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(p_LevelStruct.createNode("Shop", null, null, null));
    }

    public static inline function createPerkShop(): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(p_LevelStruct.createNode(null, "PerkShop", null, null));
    }

    public static inline function createTimedBranch(_timedDoor: Null<Float>): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(p_LevelStruct.createTimedBranch(_timedDoor));
    }

    public static inline function createTimedBranchBefore(_roomNode: tool.mod.script.RoomNode, _timedDoor: Null<Float>): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(p_LevelStruct.createTimedBranchBefore(_roomNode.p_RoomNode, _timedDoor));
    }

    public static function createZChallengeAfter(roomName: String, needCross: Bool = false, _typeName: String, templateId: String, group: Null<Int>): Void {
        if (roomName == null) {
            throw "createZChallengeAfter : roomName == NULL";
        }
        var r: LevelRoomNode = p_LevelStruct.getId(roomName);
        if (r != null) {
            p_LevelStruct.createZChallengeAfter(r, needCross, _typeName, templateId, group);
        } else {
            throw "createZChallengeAfter : roomName : \"" + roomName + "\" does not exist.";
        }
    }

    public static function createTeleportBefore(_roomNode: tool.mod.script.RoomNode): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(p_LevelStruct.createTeleportBefore(_roomNode.p_RoomNode, null));
    }

    public static inline function createTeleportAfter(_roomNode: tool.mod.script.RoomNode): tool.mod.script.RoomNode {
        return new tool.mod.script.RoomNode(p_LevelStruct.createTeleportAfter(_roomNode.p_RoomNode, null));
    }

    public static function createRunicZDoor(_roomNode: tool.mod.script.RoomNode, _runesNeeded: Int, _rooms: Array<tool.mod.script.RoomNode>): Void {
        var rooms: Array<LevelRoomNode> = new Array();
        for (room in _rooms) {
            rooms.push(room.p_RoomNode);
        }
        p_LevelStruct.createRunicZDoor(null, _roomNode.p_RoomNode, _runesNeeded, null, null, null, rooms);
    }

    public static function createRunicZDoorWithCombatCount(_roomNode: tool.mod.script.RoomNode, _runesNeeded: Int, _combatRoomCount: Int, _rooms: Array<tool.mod.script.RoomNode>): Void {
        var rooms: Array<LevelRoomNode> = new Array();
        for (room in _rooms) {
            rooms.push(room.p_RoomNode);
        }
        p_LevelStruct.createRunicZDoor(null, _roomNode.p_RoomNode, _runesNeeded, null, _combatRoomCount, null, rooms);
    }

    public static function createSpecificExit(_targetLevelName: String, _exitRoomName: String): tool.mod.script.ExitNode {
        var id: String;
        var room = Data.room.resolve(_exitRoomName, true);
        if (room == null) {
            throw "createSpecificExit : The exit room called \"" + _exitRoomName + "\" does not exist.";
        }
        var level = Data.level.resolve(_targetLevelName, true);
        if (level == null) {
            id = "ModedLevel";
        } else {
            id = level.id.toString();
        }
        var actualRoom: LevelRoomNode = p_LevelStruct.createExit(id, room.id.toString(), null, null);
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
        var level = Data.level.resolve(_targetLevelName, true);
        if (level == null) {
            id = "ModedLevel";
        } else {
            id = level.id.toString();
        }
        var actualRoom: LevelRoomNode = p_LevelStruct.createExit(id, null, cast(_exitGroupName, Int), null);
        var exit: tool.mod.script.ExitNode = new tool.mod.script.ExitNode(actualRoom);
        exit.setName(_targetLevelName);
        return exit;
    }

    public static function createExit(_targetLevelName: String): tool.mod.script.ExitNode {
        var level = Data.level.resolve(_targetLevelName, true);
        var id: String = (level == null ? "ModedLevel" : level.id.toString());
        var actualRoom: LevelRoomNode = p_LevelStruct.createExit(id, null, null, null);
        var exit: tool.mod.script.ExitNode = new tool.mod.script.ExitNode(actualRoom);
        exit.setName(_targetLevelName);
        return exit;
    }

    public static function createCross(_roomName: String): tool.mod.script.RoomNode {
        return createRoomWithTypeFromGroup("Corridor", "Common").setName(_roomName);
    }

    public static function getRoomByName(_roomName: String): tool.mod.script.RoomNode {
        var room: LevelRoomNode = p_LevelStruct.getId(_roomName);
        return tool.mod.script.RoomNode.p_RoomMap.get(room);
    }

    public static function changeNextLevelsExit(_exitToChange: String, _newExit: String, nextModdedLevel: String = ""): Void {
        var newLevel: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        newLevel.set(CdbKindsByName.getLevelKind(_newExit), nextModdedLevel);
        pr.Game.ME.nextLevelOverridenExit.set(CdbKindsByName.getLevelKind(_exitToChange), newLevel);
    }

    public static function isRandomBelow(_limit: Float): Bool {
        var p_LevelStructRng: Rand = p_LevelStruct.rng;
        var seed: Float = (p_LevelStructRng.seed * 16807.0) % 2147483647.0;
        p_LevelStructRng.seed = seed;
        return ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < (_limit < 0.0 ? 0.0 : (_limit > 1.0 ? 1.0 : _limit));
    }

    public static function shuffleArray(_array: Array<Dynamic>): Void {
        Lib.shuffleArray(cast _array, p_LevelStruct.rng.random);
    }

    public static var p_allRooms: Array<tool.mod.script.RoomNode> = new Array();
    public static var p_LevelStruct: level.LevelStruct;
    public static var p_OnHeroChangeExitRoomID: Int = -1;
    public static var p_OnHeroDiesID: Int = -1;
}

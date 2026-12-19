// This file has been completely decompiled.
package tool.mod.script;

import level.LinkConstraint;
import level.RoomFlag;
import level.RoomNode as Pkg_level_RoomNode;
import level.ZDoorContentClue;

class RoomNode {
    public static function p_getRoomNodeFromLevelRoomNode(_levelRoomNode: Pkg_level_RoomNode): tool.mod.script.RoomNode {
        tool.mod.script.Struct.p_RebuildAllRooms();
        var res: tool.mod.script.RoomNode = tool.mod.script.RoomNode.p_RoomMap.get(_levelRoomNode);
        if (res == null) {
            throw "null room in roommap";
        }
        return res;
    }

    public var p_RoomNode: Pkg_level_RoomNode;

    public function new(_roomNode: Pkg_level_RoomNode) {
        this.p_RoomNode = _roomNode;
        tool.mod.script.RoomNode.p_RoomMap.set(_roomNode, this);
    }

    public static var p_RoomMap: haxe.ds.ObjectMap<Dynamic,tool.mod.script.RoomNode> = new haxe.ds.ObjectMap();

    public function get_parent(): tool.mod.script.RoomNode {
        tool.mod.script.Struct.p_RebuildAllRooms();
        return tool.mod.script.RoomNode.p_RoomMap.get(this.p_RoomNode.parent);
    }

    public function get_root(): tool.mod.script.RoomNode {
        tool.mod.script.Struct.p_RebuildAllRooms();
        return tool.mod.script.RoomNode.p_RoomMap.get(this.p_RoomNode.getRoot());
    }

    public function get_firstChild(): tool.mod.script.RoomNode {
        tool.mod.script.Struct.p_RebuildAllRooms();
        return tool.mod.script.RoomNode.p_RoomMap.get(this.p_RoomNode.children[0]);
    }

    public inline function get_constraint(): LinkConstraint {
        return this.p_RoomNode.parentLinkConstraint;
    }

    public inline function get_childrenCount(): Int {
        return this.p_RoomNode.children.length;
    }

    public inline function get_parentCount(): Int {
        return this.p_RoomNode.countParents();
    }

    public inline function get_type(): String {
        return this.p_RoomNode.rType;
    }

    public inline function get_group(): String {
        return Data.Room_group.NAMES[this.p_RoomNode.group];
    }

    public inline function get_spawnDistance(): Int {
        return this.p_RoomNode.spawnDistance;
    }

    public function addFlag(_flag: RoomFlag): tool.mod.script.RoomNode {
        this.p_RoomNode.addFlag(_flag);
        return this;
    }

    public function hasFlag(_flag: RoomFlag): Bool {
        return this.p_RoomNode.flags & 1 << Type.enumIndex(_flag) != 0;
    }

    public function isSpecificRoom(_roomName: String): Bool {
        var room: { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; } = Data.room.resolve(_roomName, true);
        if (room == null) {
            throw "isSpecificRoom : The room called \"" + _roomName + "\" does not exist.";
        }
        var p_RoomNode2: Pkg_level_RoomNode = this.p_RoomNode;
        return p_RoomNode2.forcedTemplate != null && p_RoomNode2.forcedTemplate.id == room.id;
    }

    public function setName(_roomName: String): tool.mod.script.RoomNode {
        this.p_RoomNode.setUID(_roomName);
        return this;
    }

    public inline function getName(): String {
        return this.p_RoomNode.uid;
    }

    public function setSubTeleport(_targetRoom: tool.mod.script.RoomNode): tool.mod.script.RoomNode {
        this.p_RoomNode.subTeleportTo = _targetRoom.p_RoomNode;
        return this;
    }

    public function chain(_node: tool.mod.script.RoomNode): tool.mod.script.RoomNode {
        _node.p_RoomNode.set_parent(this.p_RoomNode);
        return _node;
    }

    public function branchBetween(_start: String, _end: String, _minSpawnDistance: Null<Int>): tool.mod.script.RoomNode {
        this.p_RoomNode.branchBetween(_start, _end, _minSpawnDistance, null);
        return this;
    }

    public function branchBetweenMultipleEnds(_start: String, _ends: Array<Dynamic>, _minSpawnDistance: Int): tool.mod.script.RoomNode {
        this.p_RoomNode.branchBetween(_start, cast _ends, _minSpawnDistance, null);
        return this;
    }

    public function branchOrAddBetween(_start: String, _ends: Array<Dynamic>, _minSpawnDistance: Int): tool.mod.script.RoomNode {
        this.p_RoomNode.branchOrAddBetween(tool.mod.script.SeededRandom.p_getSeededRandom(), _start, cast _ends, _minSpawnDistance);
        return this;
    }

    public function addBefore(_roomName: String): tool.mod.script.RoomNode {
        this.p_RoomNode.addBefore(null, _roomName);
        return this;
    }

    public function addAfter(_roomName: String): tool.mod.script.RoomNode {
        this.p_RoomNode.addAfter(null, _roomName);
        return this;
    }

    public function addChild(_room: tool.mod.script.RoomNode): tool.mod.script.RoomNode {
        _room.p_RoomNode.set_parent(this.p_RoomNode);
        return this;
    }

    public function addBetween(_firstRoomName: String, _secondRoomName: String, _minSpawnDistance: Int): tool.mod.script.RoomNode {
        this.p_RoomNode.addBetween(_firstRoomName, _secondRoomName, _minSpawnDistance);
        return this;
    }

    public function addBetweenMultipleEnds(_firstRoomName: String, _secondRoomNames: Array<Dynamic>, _minSpawnDistance: Int): tool.mod.script.RoomNode {
        this.p_RoomNode.addBetween(_firstRoomName, cast _secondRoomNames, _minSpawnDistance);
        return this;
    }

    public function addZChild(_node: tool.mod.script.RoomNode): tool.mod.script.RoomNode {
        this.p_RoomNode.addZChild(_node.p_RoomNode, null);
        return this;
    }

    public function addZChildWithClue(_node: tool.mod.script.RoomNode, _clue: ZDoorContentClue): tool.mod.script.RoomNode {
        this.p_RoomNode.addZChild(_node.p_RoomNode, _clue);
        return this;
    }

    public function addZLink(_roomName: String): tool.mod.script.RoomNode {
        var p_RoomNode2: Pkg_level_RoomNode = this.p_RoomNode;
        var id2: Pkg_level_RoomNode = p_RoomNode2.struct.getId(_roomName);
        var struct2: level.LevelStruct = p_RoomNode2.struct;
        var zLinkId2: Int = struct2.zLinkId++;
        p_RoomNode2.zLinks.push({ id: zLinkId2, dest: id2, doorId: null, contentClue: null });
        id2.zLinks.push({ id: zLinkId2, dest: p_RoomNode2, doorId: null, contentClue: null });
        return this;
    }

    public inline function isMainLevel(): Bool {
        return !this.p_RoomNode.isInZBranch();
    }

    public function isMetaGate(): Bool {
        var p_RoomNode2: Pkg_level_RoomNode = this.p_RoomNode;
        return p_RoomNode2.rType == "LadderGate" || p_RoomNode2.rType == "TeleportGate" || p_RoomNode2.rType == "BreakableGroundGate" || p_RoomNode2.rType == "WallJumpGate" || p_RoomNode2.rType == "TimedDoor";
    }

    public inline function isParentOf(_node: tool.mod.script.RoomNode): Bool {
        return this.p_RoomNode.isParentOf(_node.p_RoomNode, null);
    }

    public inline function hasParentType(_type: String): Bool {
        return this.p_RoomNode.hasParentType(_type);
    }

    public inline function hasParentMetaGate(_includeSelf: Bool): Bool {
        return this.p_RoomNode.hasParentMetaGate(_includeSelf);
    }

    public function isChildOf(_node: tool.mod.script.RoomNode): Bool {
        if (_node == null) {
            return false;
        }
        return this.p_RoomNode.hasParent(_node.p_RoomNode, null);
    }

    public function calcTypeDistance(_typeName: String, _checkThis: Bool): Int {
        var rooms: Array<{ var color: Int; var id: String; }> = ([] : Array<{ var color: Int; var id: String; }>);
        for (var13 in (cast (cast (Data.roomType.all)) : Array<{ var color: Int; var id: String; }>)) {
            if (var13.id == _typeName) {
                rooms.push(var13);
            }
        }
        if (rooms == null || rooms.length == 0) {
            throw "calcTypeDistance : The room type called \"" + _typeName + "\"does not exist.";
        }
        return this.p_RoomNode.calcTypeDistance(_typeName, _checkThis);
    }

    public function setType(_typeName: String): Void {
        var rooms: Array<{ var color: Int; var id: String; }> = ([] : Array<{ var color: Int; var id: String; }>);
        for (var13 in (cast (cast (Data.roomType.all)) : Array<{ var color: Int; var id: String; }>)) {
            if (var13.id == _typeName) {
                rooms.push(var13);
            }
        }
        if (rooms == null || rooms.length == 0) {
            throw "calcTypeDistance : The room type called \"" + _typeName + "\"does not exist.";
        }
        this.p_RoomNode.rType = _typeName;
    }

    public function setGroup(_groupName: String): Void {
        var groupID: Int = Data.room.sheet.props.separatorTitles.indexOf(_groupName, null);
        if (groupID == -1) {
            throw "setGroup : The room group called \"" + _groupName + "\" does not exist.";
        }
        this.p_RoomNode.group = groupID;
    }

    public function setConstraint(_constraint: LinkConstraint): tool.mod.script.RoomNode {
        this.p_RoomNode.setConstraint(_constraint);
        return this;
    }

    public inline function setChildPriority(_priority: Int): Void {
        this.p_RoomNode.childPriority = _priority;
    }

    public function forceBiome(_biomeName: String): tool.mod.script.RoomNode {
        var biome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = Data.biome.resolve(_biomeName, true);
        if (biome == null) {
            throw "forceBiome : The biome called \"" + _biomeName + "\" does not exist.";
        }
        this.p_RoomNode.addGenData(cast { specificBiome: _biomeName });
        return this;
    }

    public function setAsZRoot(): tool.mod.script.RoomNode {
        this.p_RoomNode.set_isZRoot(true);
        return this;
    }

    public function setItemInWall(_itemName: String): tool.mod.script.RoomNode {
        var item: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.resolve(_itemName, true);
        if (item == null) {
            throw "setItemInWall : The item called \"" + _itemName + "\" does not exist.";
        }
        if (this.p_RoomNode.genData != null) {
            this.p_RoomNode.genData.itemInWall = _itemName;
        } else {
            this.p_RoomNode.addGenData(cast { itemInWall: _itemName });
        }
        return this;
    }

    public function countChildren(_conditionFunction: ((tool.mod.script.RoomNode) -> Bool)): Int {
        tool.mod.script.Struct.p_RebuildAllRooms();
        return this.p_RoomNode.countChildrenRec((_room) -> _conditionFunction(tool.mod.script.RoomNode.p_RoomMap.get(_room)));
    }

    public function calcDistanceToCondition(_conditionFunction: ((tool.mod.script.RoomNode) -> Bool), _checkThis: Bool): Int {
        tool.mod.script.Struct.p_RebuildAllRooms();
        return this.p_RoomNode.calcDistanceCond((_room) -> _conditionFunction(tool.mod.script.RoomNode.p_RoomMap.get(_room)), _checkThis);
    }

    public function searchParent(_conditionFunction: ((tool.mod.script.RoomNode) -> Bool)): tool.mod.script.RoomNode {
        tool.mod.script.Struct.p_RebuildAllRooms();
        var roomNode: Pkg_level_RoomNode = this.p_RoomNode.searchParent((_room) -> _conditionFunction(tool.mod.script.RoomNode.p_RoomMap.get(_room)));
        if (roomNode == null) {
            return null;
        }
        return tool.mod.script.RoomNode.p_RoomMap.get(roomNode);
    }

    public function getChild(_index: Int): tool.mod.script.RoomNode {
        tool.mod.script.Struct.p_RebuildAllRooms();
        if (_index >= this.p_RoomNode.children.length) {
            throw 'index out of bounds in RoomNode.getChild(index). childrenCount = ${this.get_childrenCount()}, index = $_index';
        }
        return tool.mod.script.RoomNode.p_RoomMap.get(this.p_RoomNode.children[_index]);
    }
}

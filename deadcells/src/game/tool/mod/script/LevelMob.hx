// This file has been completely decompiled.
package tool.mod.script;

class LevelMob {
    public var mobName: String;
    public var quantityFactor: Float;
    public var singleRoom: Bool;
    public var singleRoomRatio: Float;
    public var minCombatRoomsBefore: Int;
    public var maxCombatRoomsBefore: Int;
    public var minDifficulty: Int;
    public var maxDifficulty: Int;
    public var props: Dynamic;

    public function new() {
        this.props = {};
    }

    public function p_CopyInfoFrom(_cdbLevelMob: { @:optional var maxCombatRoomsBefore: Null<Int>; @:optional var maxDifficulty: Null<Int>; @:optional var maxSpawn: Null<Int>; var minCombatRoomsBefore: Int; var minDifficulty: Int; @:optional var mob: String; @:optional var packSize: Dynamic; @:optional var props: { @:optional var inDoor: Null<Bool>; @:optional var inEgg: Null<Bool>; @:optional var inStone: Null<Bool>; @:optional var minDistBetweenThem: Null<Float>; @:optional var outOfStoneInstantly: Null<Bool>; @:optional var spawnChance: Null<Float>; }; var quantityFactor: Float; @:optional var requiredDepth: Dynamic; @:optional var requiredLevel: String; var singleRoom: Bool; @:optional var singleRoomRatio: Null<Float>; @:optional var spawnWith: Array<Dynamic>; }): Void {
        this.mobName = _cdbLevelMob.mob;
        this.quantityFactor = _cdbLevelMob.quantityFactor;
        this.singleRoom = _cdbLevelMob.singleRoom;
        var var10: Float;
        if (_cdbLevelMob.singleRoomRatio == null) {
            var10 = -1.0;
        } else {
            var10 = cast(_cdbLevelMob.singleRoomRatio, Float);
        }
        this.singleRoomRatio = var10;
        this.minCombatRoomsBefore = _cdbLevelMob.minCombatRoomsBefore;
        this.maxCombatRoomsBefore = cast(_cdbLevelMob.maxCombatRoomsBefore, Int);
        this.minDifficulty = _cdbLevelMob.minDifficulty;
        var var15: Int;
        if (_cdbLevelMob.maxDifficulty == null) {
            var15 = 5;
        } else {
            var15 = cast(_cdbLevelMob.maxDifficulty, Int);
        }
        this.maxDifficulty = var15;
        this.props = _cdbLevelMob.props;
    }
}

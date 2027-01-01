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

    public function p_CopyInfoFrom(_cdbLevelMob: Data.Level_mobs): Void {
        this.mobName = _cdbLevelMob.mobId.toString();
        this.quantityFactor = _cdbLevelMob.quantityFactor;
        this.singleRoom = _cdbLevelMob.singleRoom;
        var singleRoomRatio: Float = (_cdbLevelMob.singleRoomRatio == null ? -1.0 : cast(_cdbLevelMob.singleRoomRatio, Float));
        this.singleRoomRatio = singleRoomRatio;
        this.minCombatRoomsBefore = _cdbLevelMob.minCombatRoomsBefore;
        this.maxCombatRoomsBefore = cast(_cdbLevelMob.maxCombatRoomsBefore, Int);
        this.minDifficulty = _cdbLevelMob.minDifficulty;
        var maxDifficulty: Int = (_cdbLevelMob.maxDifficulty == null ? 5 : cast(_cdbLevelMob.maxDifficulty, Int));
        this.maxDifficulty = maxDifficulty;
        this.props = _cdbLevelMob.props;
    }
}

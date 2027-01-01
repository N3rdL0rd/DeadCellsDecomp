// This file has been completely decompiled.
package tool.mod.script;

class LevelInfo {
    public var id: String;
    public var name: String;
    public var biome: String;
    public var transitionTo: Data.Level;
    public var worldDepth: Int;
    public var baseMobTier: Int;
    public var extraMobTier: Int;
    public var props: tool.mod.script.LevelProps;
    public var baseLootLevel: Int;
    public var cellBonus: Float;
    public var tripleUps: Int;
    public var doubleUps: Int;
    public var mobDensity: Float;
    public var eliteWanderChance: Float;
    public var eliteRoomChance: Float;
    public var flags: Int;
    public var flagsProps: Data.Level_flagsProps;
    public var lootFlags: Int;
    public var gold: Int;
    public var loreDescriptions: Array<Data.Level_loreDescriptions>;

    public function new(_cdbLevelInfo: Data.Level) {
        this.props = new tool.mod.script.LevelProps();
        if (_cdbLevelInfo != null) {
            this.p_CopyInfoFrom(_cdbLevelInfo);
        }
    }

    public function p_CopyInfoFrom(_cdbLevelInfo: Data.Level): Void {
        var difficulty = Data.difficulty.resolve("Normal", null);
        var levelSettings = difficulty.levelSettings;
        var i = 0;
        while (i < levelSettings.length) {
            var level = levelSettings[i++];
            var id2: String = level.level.id.toString();
            if (id2 == _cdbLevelInfo.id.toString()) {
                this.baseMobTier = level.mobAtkTier;
                this.extraMobTier = cast(level.extraAtkTiers, Int);
            }
        }
        this.id = _cdbLevelInfo.id.toString();
        this.name = _cdbLevelInfo.name;
        this.biome = _cdbLevelInfo.biomeId.toString();
        this.transitionTo = (cast (_cdbLevelInfo.transitionTo));
        this.worldDepth = _cdbLevelInfo.worldDepth;
        this.props.p_CopyPropsFrom(_cdbLevelInfo.props);
        this.baseLootLevel = _cdbLevelInfo.baseLootLevel;
        this.cellBonus = _cdbLevelInfo.cellBonus;
        this.tripleUps = _cdbLevelInfo.tripleUps;
        this.doubleUps = _cdbLevelInfo.doubleUps;
        this.mobDensity = _cdbLevelInfo.mobDensity;
        this.eliteWanderChance = _cdbLevelInfo.eliteWanderChance;
        this.eliteRoomChance = _cdbLevelInfo.eliteRoomChance;
        this.flagsProps = _cdbLevelInfo.flagsProps;
        this.flags = _cdbLevelInfo.flagsProps.genFlags.toInt();
        this.lootFlags = _cdbLevelInfo.flagsProps.lootFlags.toInt();
        this.gold = _cdbLevelInfo.minGold;
        this.loreDescriptions = _cdbLevelInfo.loreDescriptions;
    }
}

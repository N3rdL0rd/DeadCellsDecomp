// This file has been completely decompiled.
package tool.mod.script;

class LevelInfo {
    public var id: String;
    public var name: String;
    public var biome: String;
    public var transitionTo: Rows.LevelRow2;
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
    public var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
    public var lootFlags: Int;
    public var gold: Int;
    public var loreDescriptions: Array<DynElem>;

    public function new(_cdbLevelInfo: Rows.LevelRow2) {
        this.props = new tool.mod.script.LevelProps();
        if (_cdbLevelInfo != null) {
            this.p_CopyInfoFrom(_cdbLevelInfo);
        }
    }

    public function p_CopyInfoFrom(_cdbLevelInfo: Rows.LevelRow2): Void {
        var difficulty: Module.DifficultyInfo = Data.difficulty.resolve("Normal", null);
        var levelSettings = (cast difficulty.levelSettings : Array<{ var extraAtkTiers: Null<Int>; var extraLifeTier: Null<Int>; var level: String; var mobAtkTier: Int; var mobLifeTier: Null<Int>; }>);
        var i = 0;
        while (i < levelSettings.length) {
            var level_ = levelSettings[i++];
            var id2: String = (cast level_ : Data.Difficulty_levelSettings).level.id;
            if (id2 == _cdbLevelInfo.id) {
                this.baseMobTier = level_.mobAtkTier;
                this.extraMobTier = cast(level_.extraAtkTiers, Int);
            }
        }
        this.id = _cdbLevelInfo.id;
        this.name = _cdbLevelInfo.name;
        this.biome = _cdbLevelInfo.biome;
        this.transitionTo = (cast ((cast _cdbLevelInfo : Data.Level).transitionTo));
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
        this.flags = _cdbLevelInfo.flagsProps.genFlags;
        this.lootFlags = _cdbLevelInfo.flagsProps.lootFlags;
        this.gold = _cdbLevelInfo.minGold;
        this.loreDescriptions = cast _cdbLevelInfo.loreDescriptions;
    }
}

// This file has been completely decompiled.
package tool;

class BankTool {
    public static function getTransitionsFromBank(): Array<String> {
        var transitions: Array<String> = ([] : Array<String>);
        if (pr.Game.ME.data.bankEntranceLevel == null) {
            return transitions;
        }
        var bankLevel: Rows.LevelRow2 = cast Data.level.byId.get(pr.Game.ME.data.bankEntranceLevel);
        var nextLevels: Array<{ var gates: Int; var level: String; }> = cast bankLevel.nextLevels;
        for (nextLevel in nextLevels) {
            var nextLevelId: String;
            nextLevelId = nextLevel.level;
            var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataLevel = Data.level;
            var level: Rows.LevelRow2;
            level = dataLevel.byId.get(nextLevelId);
            for (exitTLevel in level.nextLevels) {
                var dataLevel2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataLevel2 = Data.level;
                var level: Rows.LevelRow2;
                level = dataLevel2.byId.get(exitTLevel.level);
                for (exitLevel in level.nextLevels) {
                    transitions.push((cast exitLevel : Data.Level_nextLevels).level.id);
                }
            }
        }
        return transitions;
    }

    public static function hasGeneratedBank(): Bool {
        return pr.Game.ME.data.bankReplacedLevel != null;
    }

    public static function getBankDepth(): Int {
        return (cast Data.level.byId.get(pr.Game.ME.data.bankReplacedLevel) : Rows.LevelRow2).mapDepth;
    }
}

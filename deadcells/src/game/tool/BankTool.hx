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
            var get2: Rows.LevelRow2;
            get2 = dataLevel.byId.get(nextLevelId);
            for (exitTLevel in get2.nextLevels) {
                var dataLevel2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataLevel2 = Data.level;
                var get3: Rows.LevelRow2;
                get3 = dataLevel2.byId.get(exitTLevel.level);
                for (exitLevel in get3.nextLevels) {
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

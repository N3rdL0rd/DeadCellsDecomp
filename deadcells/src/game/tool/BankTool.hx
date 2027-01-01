// This file has been completely decompiled.
package tool;

class BankTool {
    public static function getTransitionsFromBank(): Array<String> {
        var transitions: Array<String> = ([] : Array<String>);
        if (pr.Game.ME.data.bankEntranceLevel == null) {
            return transitions;
        }
        var bankLevel = Data.level.byId.get(pr.Game.ME.data.bankEntranceLevel);
        var nextLevels: Array<Data.Level_nextLevels> = bankLevel.nextLevels;
        for (nextLevel in nextLevels) {
            var nextLevelId: String;
            nextLevelId = nextLevel.levelId.toString();
            var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataLevel = Data.level;
            var level: Data.Level;
            level = dataLevel.byId.get(nextLevelId);
            for (exitTLevel in level.nextLevels.castArray()) {
                var dataLevel2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataLevel2 = Data.level;
                var level: Data.Level;
                level = dataLevel2.byId.get(exitTLevel.levelId.toString());
                for (exitLevel in level.nextLevels.castArray()) {
                    transitions.push(exitLevel.level.id.toString());
                }
            }
        }
        return transitions;
    }

    public static function hasGeneratedBank(): Bool {
        return pr.Game.ME.data.bankReplacedLevel != null;
    }

    public static function getBankDepth(): Int {
        return Data.level.byId.get(pr.Game.ME.data.bankReplacedLevel).mapDepth;
    }
}

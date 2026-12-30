// This file has been completely decompiled.
package tool.utils;

class GameUtils {
    public static function haveVisitedPurpleBiome(): Bool {
        var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        if (pr.Game.ME == null) {
            tool.log.LogUtils.logError("No game available to fetch run data from", cast { fileName: "src/tool/utils/GameUtils.hx", lineNumber: 6, className: "tool.utils.GameUtils", methodName: "haveVisitedPurpleBiome" });
            return false;
        }
        var var10: Array<{ var id: String; var t: Float; }> = ([] : Array<{ var id: String; var t: Float; }>);
        for (var17 in pr.Game.ME.data.gameTimePerLevel) {
            dataLevel = Data.level;
            byId2 = dataLevel.byId;
            if ((cast byId2.get(var17.id) : Rows.LevelRow2).group == 0 && (cast Data.level.byId.get(var17.id) : Rows.LevelRow2).dlc == "Purple") {
                var10.push(var17);
            }
        }
        return var10.length > 0;
    }

    public static function haveVisitedBiome(id: String): Bool {
        if (pr.Game.ME == null) {
            tool.log.LogUtils.logError("No game available to fetch run data from", cast { fileName: "src/tool/utils/GameUtils.hx", lineNumber: 20, className: "tool.utils.GameUtils", methodName: "haveVisitedBiome" });
            return false;
        }
        var var11: Array<{ var id: String; var t: Float; }> = ([] : Array<{ var id: String; var t: Float; }>);
        for (var18 in pr.Game.ME.data.gameTimePerLevel) {
            if (var18.id == id) {
                var11.push(var18);
            }
        }
        return var11.length > 0;
    }
}

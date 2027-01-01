// This file has been completely decompiled.
package tool.utils;

class GameUtils {
    public static function haveVisitedPurpleBiome(): Bool {
        var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId: haxe.ds.StringMap<Dynamic>;
        if (pr.Game.ME == null) {
            tool.log.LogUtils.logError("No game available to fetch run data from", cast { fileName: "src/tool/utils/GameUtils.hx", lineNumber: 6, className: "tool.utils.GameUtils", methodName: "haveVisitedPurpleBiome" });
            return false;
        }
        var list: Array<{ var id: String; var t: Float; }> = ([] : Array<{ var id: String; var t: Float; }>);
        for (item in pr.Game.ME.data.gameTimePerLevel) {
            dataLevel = Data.level;
            byId = dataLevel.byId;
            if ((cast byId.get(item.id) : Data.Level).group == Data.Level_group.MainLevels && Data.level.byId.get(item.id).dlcId == Data.DlcKind.Purple) {
                list.push(item);
            }
        }
        return list.length > 0;
    }

    public static function haveVisitedBiome(id: String): Bool {
        if (pr.Game.ME == null) {
            tool.log.LogUtils.logError("No game available to fetch run data from", cast { fileName: "src/tool/utils/GameUtils.hx", lineNumber: 20, className: "tool.utils.GameUtils", methodName: "haveVisitedBiome" });
            return false;
        }
        var list: Array<{ var id: String; var t: Float; }> = ([] : Array<{ var id: String; var t: Float; }>);
        for (item in pr.Game.ME.data.gameTimePerLevel) {
            if (item.id == id) {
                list.push(item);
            }
        }
        return list.length > 0;
    }
}

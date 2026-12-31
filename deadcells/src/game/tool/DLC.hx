// This file has been completely decompiled.
package tool;

import libs.data.GetText;
import steam.Api;

class DLC {
    public static var installMask: Int = 0;
    public static var installMaskCacheDirty: Bool = false;

    public static function getSteamId(id: tool.DLCId): Int {
        switch (id) {
            case RiseOfTheGiant:
                return 1046440;
            case BadSeed:
                return 1204130;
            case FatalFalls:
                return 1451460;
            case TheQueenAndTheSea:
                return 1580050;
            case Purple:
                return 2101430;
            default:
                return 0;
        }
    }

    public static function getDLCInfo(id: tool.DLCId): { var desc: String; var img: String; var kind: String; } {
        switch (id) {
            case RiseOfTheGiant:
                return { desc: Lang.t.get("Deux nouveaux niveaux, deux nouveaux boss et des tonnes de nouveau contenu à explorer et débloquer... Si vous êtes bon... très bon. Voici le plus grand défi auquel vous ferez face dans Dead Cells. Tuez. Mourez. Apprenez. Et mourez encore un peu.", null), img: "slot_ROTG", kind: Lang.t.get("DLC Gratuit", null) };
            case BadSeed:
                return { desc: Lang.t.get("Explorez un Arboretum luxuriant, pataugez au cœur d'un Marais suffoquant et affrontez un nouveau boss. Ce contenu conçu pour étendre l'univers de Dead Cells est accessible dès le début du jeu et rendra vos runs encore plus variées.", null), img: "slot_TBS", kind: Lang.t.get("Contenu Additionnel", null) };
            case FatalFalls:
                return { desc: Lang.t.get("DLC2_DESCRIPTION_TEXT", null), img: "slot_FF", kind: Lang.t.get("Contenu Additionnel", null) };
            case TheQueenAndTheSea:
                return { desc: Lang.t.get("DLC3_DESCRIPTION_TEXT", null), img: "slot_TQATS", kind: Lang.t.get("Contenu Additionnel", null) };
            case Purple:
                return { desc: Lang.t.get("DLCP_DESCRIPTION_TEXT", null), img: "slot_RTC", kind: Lang.t.get("Nouveau DLC", null) };
            default:
                return null;
        }
    }

    public static function getDLCName(id: tool.DLCId): String {
        switch (id) {
            case RiseOfTheGiant:
                return GetText.inlineL113(Lang.t, "Rise of The Giant", null);
            case BadSeed:
                return GetText.inlineL113(Lang.t, "The Bad Seed", null);
            case FatalFalls:
                return GetText.inlineL113(Lang.t, "Fatal Falls", null);
            case TheQueenAndTheSea:
                return GetText.inlineL113(Lang.t, "The Queen and the Sea", null);
            case Purple:
                return GetText.inlineL113(Lang.t, "DLCP_NAME_TEXT", null);
            default:
                return null;
        }
    }

    public static function getEnumFromCdbId(cdbId: String): tool.DLCId {
        switch (cdbId) {
            case "FatalFalls":
                return tool.DLCId.FatalFalls;
            case "Purple":
                return tool.DLCId.Purple;
            case "RiseOfTheGiant":
                return tool.DLCId.RiseOfTheGiant;
            case "TheBadSeed":
                return tool.DLCId.BadSeed;
            case "TheQueenAndTheSea":
                return tool.DLCId.TheQueenAndTheSea;
            default:
                return null;
        }
    }

    public static function getCdbIdFromEnum(id: tool.DLCId): String {
        switch (id) {
            case RiseOfTheGiant:
                return "RiseOfTheGiant";
            case BadSeed:
                return "TheBadSeed";
            case FatalFalls:
                return "FatalFalls";
            case TheQueenAndTheSea:
                return "TheQueenAndTheSea";
            case Purple:
                return "Purple";
            default:
                return null;
        }
    }

    public static function canShowStore(): Bool {
#if deadcells_no_steam
        return false;
#else
        return true;
#end
    }

    public static function showStore(id: tool.DLCId): Void {
#if !deadcells_no_steam
        Native.n34661_activate_overlay_store(tool.DLC.getSteamId(id), 0);
#end
    }

    public static function dlcIsPressHidden(dlc: String): Bool {
        var installMaskCacheDirty: Bool;
        if (dlc != null) {
            var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlc);
            installMaskCacheDirty = tool.DLC.installMaskCacheDirty;
            if (installMaskCacheDirty) {
                var installMask: Int;
                installMask = 0;
                var n: Int;
                n = 1;
                for (allEnum in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                        installMask = installMask | n;
                    }
                    n = n << 1;
                }
                tool.DLC.installMask = installMask;
                installMaskCacheDirty = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            switch (enumFromCdbId) {
                case RiseOfTheGiant:
                    installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                case Purple:
                    installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
            }
        } else {
            installMaskCacheDirty = true;
        }
        if (!installMaskCacheDirty && (cast Data.dlc.byId.get(dlc) : { var icon: Rows.ItemRowIcon; var id: String; var lockByDefault: Bool; var pressHidden: Bool; }).pressHidden) {
            return true;
        }
        return false;
    }

    public static function cdbIsPressHidden(inf: Dynamic): Bool {
        if (inf != null && (inf : Dynamic).dlc != null) {
            var infDlc: Dynamic = (inf : Dynamic).dlc;
            var infDlc2: String = (infDlc == null ? null : Std.string(infDlc));
            if (tool.DLC.dlcIsPressHidden(infDlc2)) {
                return true;
            }
        }
        return false;
    }

    public static function itemIsPressHidden(k: String): Bool {
        var inf: Rows.ItemRow2 = Data.item.byId.get(k);
        return tool.DLC.cdbIsPressHidden(cast inf);
    }

    public static function levelIsPressHidden(k: String): Bool {
        var inf: Rows.LevelRow2 = Data.level.byId.get(k);
        return tool.DLC.cdbIsPressHidden(cast inf);
    }

    public static function mobIsPressHidden(k: String): Bool {
        var inf: Rows.MobRow = Data.mob.byId.get(k);
        return tool.DLC.cdbIsPressHidden(cast inf);
    }
}

// This file has been completely decompiled.
import achievements.EAchievement;
import achievements.IAchievementManager;
import achievements.SteamAchievementManager;

class Achievements {
    public static var achievementManager: IAchievementManager;

    public static function init(): Void {
        Achievements.initManager();
    }

    public static function getAchievementIDfromLevelID(id: String): EAchievement {
        switch (id) {
            case "AncientTemple":
                return EAchievement.BIOME_REACHED_ANCIENTTEMPLE;
            case "Astrolab":
                return EAchievement.BIOME_REACHED_ASTROLAB;
            case "Bank":
                return EAchievement.BIOME_REACHED_BANK;
            case "BeholderPit":
                return EAchievement.BIOME_REACHED_BEHOLDERPIT;
            case "Bridge":
                return EAchievement.BIOME_REACHED_BRIDGE;
            case "Castle":
                return EAchievement.BIOME_REACHED_CASTLE;
            case "Cavern":
                return EAchievement.BIOME_REACHED_CAVERN;
            case "Cemetery":
                return EAchievement.BIOME_REACHED_CEMETERY;
            case "Cliff":
                return EAchievement.BIOME_REACHED_CLIFF;
            case "ClockTower":
                return EAchievement.BIOME_REACHED_CLOCKTOWER;
            case "Crypt":
                return EAchievement.BIOME_REACHED_CRYPT;
            case "DeathArena":
                return EAchievement.BIOME_REACHED_DEATH;
            case "Distillery":
                return EAchievement.BIOME_REACHED_DISTILLERY;
            case "DookuArena":
                return EAchievement.BIOME_REACHED_DOOKU;
            case "DookuCastle", "DookuCastleHard":
                return EAchievement.BIOME_REACHED_PCASTLE;
            case "GardenerStage":
                return EAchievement.BIOME_REACHED_GARDENER;
            case "Giant":
                return EAchievement.BIOME_REACHED_GIANT;
            case "Greenhouse":
                return EAchievement.BIOME_REACHED_GREENHOUSE;
            case "Lighthouse":
                return EAchievement.BIOME_REACHED_LIGHTHOUSE;
            case "Observatory":
                return EAchievement.BIOME_REACHED_OBSERVATORY;
            case "Ossuary":
                return EAchievement.BIOME_REACHED_OSSUARY;
            case "PrisonCorrupt":
                return EAchievement.BIOME_REACHED_PRISONCORRUPT;
            case "PrisonCourtyard":
                return EAchievement.BIOME_REACHED_COURTYARD;
            case "PrisonDepths":
                return EAchievement.BIOME_REACHED_PRISONDEPTH;
            case "PrisonRoof":
                return EAchievement.BIOME_REACHED_PRISONROOF;
            case "PurpleGarden":
                return EAchievement.BIOME_REACHED_PGARDEN;
            case "QueenArena":
                return EAchievement.BIOME_REACHED_QUEENARENA;
            case "SewerDepths":
                return EAchievement.BIOME_REACHED_SEWERSDEPTH;
            case "SewerShort":
                return EAchievement.BIOME_REACHED_SEWERS;
            case "Shipwreck":
                return EAchievement.BIOME_REACHED_SHIPWRECK;
            case "StiltVillage":
                return EAchievement.BIOME_REACHED_STILTVILLAGE;
            case "Swamp":
                return EAchievement.BIOME_REACHED_SWAMP;
            case "SwampHeart":
                return EAchievement.BIOME_REACHED_SWAMPHEART;
            case "Throne":
                return EAchievement.BIOME_REACHED_THRONE;
            case "TopClockTower":
                return EAchievement.BIOME_REACHED_TOPCLOCKTOWER;
            case "Tumulus":
                return EAchievement.BIOME_REACHED_TUMULUS;
            default:
                return null;
        }
    }

    public static function setAchievement(id: EAchievement, showLog: Bool = true): Void {
        if (Main.ME.user != null && Main.ME.user.activeMods != null && Main.ME.user.activeMods.length > 0) {
            return;
        }
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && !pr.Game.ME.data.cgData.allowAchievements(null)) {
            return;
        }
        if (pr.Game.ME != null && pr.Game.ME.isTraining()) {
            return;
        }
        if (Achievements.achievementManager == null) {
            return;
        }
        if (showLog && Achievements.achievementManager.shouldDisplayInGameNotification() && !Achievements.achievementManager.isUnlocked(id)) {
            Achievements.displayInGameAchievementNotification(id);
        }
        Achievements.achievementManager.unlock(id);
    }

    public static function hasAchievement(id: EAchievement): Bool {
        if (Achievements.achievementManager != null) {
            return Achievements.achievementManager.isUnlocked(id);
        }
        return false;
    }

    public static function initManager(): Void {
        var achievementsMapping: haxe.ds.EnumValueMap<Dynamic,Dynamic> = new haxe.ds.EnumValueMap<Dynamic,Dynamic>();
        var achievementsData: { var availableAchievements: Array<{ var id: Dynamic; var name: String; }>; } = null;
        Achievements.achievementManager = Achievements.createAchievementManager();
        if (Achievements.achievementManager == null) {
            return;
        }
        var configFilePath: String = Achievements.achievementManager.getConfigResourceName();
        if (configFilePath != null) {
            achievementsData = tool.utils.ResourceUtils.parseJsonFile(configFilePath);
        }
        if (achievementsData != null) {
            for (achievement in achievementsData.availableAchievements) {
                achievementsMapping.set((cast Type.createEnum(EAchievement, achievement.name, null) : EAchievement), achievement.id);
            }
        } else {
            for (enumObject in Type.allEnums(EAchievement)) {
                achievementsMapping.set(enumObject, Type.enumConstructor(enumObject));
            }
        }
        Achievements.achievementManager.init(achievementsMapping);
    }

    public static function createAchievementManager(): IAchievementManager {
        return new SteamAchievementManager();
    }

    public static function displayInGameAchievementNotification(id: EAchievement): Void {
        var tile: h2d.Tile;
        switch (id) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile = Assets.achievements.getTile("FEAT_ENDGAME_BOSSRUNE", 1, (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile = Assets.achievements.getTile("FEAT_ENDGAME_BOSSRUNE", 2, (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile = Assets.achievements.getTile("FEAT_ENDGAME_BOSSRUNE", 3, (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile = Assets.achievements.getTile("FEAT_ENDGAME_BOSSRUNE", 4, (null : libs.heaps.slib.TileFlipMode));
            default:
                tile = Assets.achievements.getTile(Std.string(id), (null : Null<Int>), (null : libs.heaps.slib.TileFlipMode));
        }
        pr.Game.ME.log.displayAchievements(Lang.getAchievementName(id), Lang.getAchievementDesc(id), tile);
    }







}

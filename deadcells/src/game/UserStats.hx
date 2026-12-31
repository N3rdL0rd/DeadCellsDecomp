// This file has been completely decompiled.
import achievements.EAchievement;

class MonsterStat implements hxbit.Serializable {
    @:s public var id: String;
    @:s public var killed: Int;
    @:s public var killedBy: Int;
    @:s public var elites: Int;

    public function new(id: String, killed: Int, killedBy: Int, elites: Int) {
        this.id = id;
        this.killed = killed;
        this.killedBy = killedBy;
        this.elites = elites;
    }
}

class BiomeStat implements hxbit.Serializable {
    @:s public var id: String;
    @:s public var reached: Int;

    public function new(id: String, reached: Int) {
        this.id = id;
        this.reached = reached;
    }
}

class UserStats implements hxbit.Serializable {
    @:s public var runs(default, set): Int;
    @:s public var scoringRuns: Int;
    @:s public var runsCompleted(default, set): Int;
    @:s public var greaterQuantityGold: Int;
    @:s public var greaterQuantityCell: Int;
    @:s public var teleportation: Int;
    @:s public var goldEarned: Int;
    @:s public var goldSpent: Int;
    @:s public var cellsEarned: Int;
    @:s public var cellsSpent: Int;
    @:s public var healUsed: Int;
    @:s public var curseSurvived(default, set): Int;
    @:s public var dailyRunWon: Int;
    @:s public var lastDailyRunWon: String;
    @:s public var weaponBlueprintBring: Int;
    @:s public var activeBlueprintBring: Int;
    @:s public var perksBlueprintBring: Int;
    @:s public var normalChestOpened: Int;
    @:s public var cursedChestOpened: Int;
    @:s public var secretPortalOpened: Int;
    @:s public var challengeSucceded: Int;
    @:s public var challengeFailed: Int;
    @:s public var biomes: Array<BiomeStat>;
    @:s public var perfectKillsChallSucceeded: Int;
    @:s public var perfectKillsChallFailed: Int;
    @:s public var timedDoorChallSucceeded: Int;
    @:s public var timedDoorChallFailed: Int;
    @:s public var monsters: Array<MonsterStat>;
    @:s public var deathByTrap: Int;
    @:s public var deathByTrapCL: Int;
    @:s public var deathByFatalFall: Int;
    @:s public var deathByInfection: Int;
    @:s public var deathBySuicide: Int;
    @:s public var cellsLost: Int;
    @:s public var invalidCdb: Bool = false;
    @:s public var biomesTransitions: Array<{ var from: String; var to: String; }>;
    @:s public var bossRushData: tool.bossRush.BossRushData;
    @:s public var speedrunData: tool.SpeedrunData;
    @:s public var incentivizedBiomesStats: Map<CdbKey, Float>;
    @:s public var statsDataVersion: Int;

    public function new() {
        this.set_runs(0);
        this.set_runsCompleted(0);
        this.greaterQuantityGold = 0;
        this.greaterQuantityCell = 0;
        this.teleportation = 0;
        this.goldEarned = 0;
        this.goldSpent = 0;
        this.cellsEarned = 0;
        this.cellsSpent = 0;
        this.healUsed = 0;
        this.set_curseSurvived(0);
        this.dailyRunWon = 0;
        this.lastDailyRunWon = null;
        this.weaponBlueprintBring = 0;
        this.activeBlueprintBring = 0;
        this.perksBlueprintBring = 0;
        this.normalChestOpened = 0;
        this.cursedChestOpened = 0;
        this.secretPortalOpened = 0;
        this.challengeSucceded = 0;
        this.biomes = ([] : Array<BiomeStat>);
        this.biomesTransitions = ([] : Array<{ var from: String; var to: String; }>);
        this.monsters = ([] : Array<MonsterStat>);
        this.deathByTrapCL = 0;
        this.deathByTrap = 0;
        this.deathByFatalFall = 0;
        this.deathByInfection = 0;
        this.deathBySuicide = 0;
        this.cellsLost = 0;
        this.statsDataVersion = 0;
        this.init();
    }

    public function init(): Void {
        var var19: Null<Int>;
        var flagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var26: Bool;
        var var68: Bool;
        if (this.bossRushData == null) {
            this.bossRushData = new tool.bossRush.BossRushData();
        }
        if (this.speedrunData == null) {
            this.speedrunData = new tool.SpeedrunData();
        }
        if (this.incentivizedBiomesStats == null) {
            this.incentivizedBiomesStats = new haxe.ds.StringMap();
        }
        var var7: Array<Rows.LevelRow2> = ([] : Array<Rows.LevelRow2>);
        for (var17 in (cast (cast (Data.level.all)) : Array<Rows.LevelRow2>)) {
            if (var17 != null && var17.group == 0) {
                var19 = 16;
                flagsProps2 = var17.flagsProps;
                if (var19 != null) {
                    var26 = flagsProps2.genFlags & 1 << cast(var19, Int) != 0;
                } else {
                    if (null != null) {
                        var26 = flagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var26 = flagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var26 = flagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var26 = null == null || flagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                var68 = !var26;
            } else {
                var68 = false;
            }
            if (var68) {
                var7.push(var17);
            }
        }
        for (lvl in var7) {
            if (!this.incentivizedBiomesStats.exists(lvl.id)) {
                this.incentivizedBiomesStats.set(lvl.id, 0.5);
            }
        }
    }

    public function set_runs(v: Int): Int {
        this.runs = v;
        return this.runs;
    }

    public function set_runsCompleted(v: Int): Int {
        this.runsCompleted = v;
        return this.runsCompleted;
    }

    public function set_curseSurvived(v: Int): Int {
        this.curseSurvived = v;
        return this.curseSurvived;
    }

    public function checkWeaponsUnlockedAchievement(): Void {
        var t: Int = 0;
        for (m in pr.Game.ME.user.itemMeta.itemProgress) {
            if (m != null) {
                if ((cast Data.item.byId.get(m.itemId) : Rows.ItemRow2) != null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var byId2: haxe.ds.StringMap<Dynamic>;
                byId2 = dataItem.byId;
                var get2: Dynamic;
                get2 = byId2.get(m.itemId);
                var var30: Rows.ItemRow2;
                var30 = get2;
                if (var30.group != 4 && var30.group != 5 && var30.group != 6 || !(cast Data.item.byId.get(m.itemId) : Rows.ItemRow2).droppable || (cast Data.item.byId.get(m.itemId) : Rows.ItemRow2).cellCost <= 0) {
                    continue;
                }
                t++;
                if (t >= 10) {
                    Achievements.setAchievement(EAchievement.EQUIP_UNLOCK_10_WEAPONS);
                    break;
                }
                }
            }
        }
    }

    public function get_weaponsUnlocked(): Int {
        var out: Int = 0;
        for (m in pr.Game.ME.user.itemMeta.itemProgress) {
            var var17: Rows.ItemRow2;
            var17 = Data.item.byId.get(m.itemId);
            if ((var17.group == 4 || var17.group == 5 || var17.group == 6) && m.unlocked) {
                out++;
            }
        }
        return out;
    }

    public function checkActivesUnlockedAchievement(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: Dynamic;
        var var18: Rows.ItemRow2;
        var t: Int = 0;
        for (m in pr.Game.ME.user.itemMeta.itemProgress) {
            dataItem = Data.item;
            byId2 = dataItem.byId;
            get2 = dataItem.byId.get(m.itemId);
            var18 = get2;
            if (var18.group != 0 && var18.group != 1 && var18.group != 2 && var18.group != 3 || !(cast Data.item.byId.get(m.itemId) : Rows.ItemRow2).droppable || (cast Data.item.byId.get(m.itemId) : Rows.ItemRow2).cellCost <= 0) {
                continue;
            }
            t++;
        }
        if (t >= 10) {
            Achievements.setAchievement(EAchievement.EQUIP_UNLOCK_10_ACTIVES);
        }
    }

    public function get_activesUnlocked(): Int {
        var out: Int = 0;
        for (m in pr.Game.ME.user.itemMeta.itemProgress) {
            var var17: Rows.ItemRow2;
            var17 = Data.item.byId.get(m.itemId);
            if ((var17.group == 0 || var17.group == 1 || var17.group == 2 || var17.group == 3) && m.unlocked) {
                out++;
            }
        }
        return out;
    }

    public function get_perksUnlocked(): Int {
        var out: Int = 0;
        for (m in pr.Game.ME.user.itemMeta.itemProgress) {
            if ((cast Data.item.byId.get(m.itemId) : Rows.ItemRow2).group == 12 && m.unlocked && (cast Data.item.byId.get(m.itemId) : Rows.ItemRow2).droppable) {
                out++;
            }
        }
        return out;
    }

    public function checkGreaterQuantityGold(): Void {
        if (pr.Game.ME != null && pr.Game.ME.data.money > this.greaterQuantityGold) {
            this.greaterQuantityGold = pr.Game.ME.data.money;
        }
    }

    public function checkGreaterQuantityCell(): Void {
        if (pr.Game.ME != null && pr.Game.ME.hero.cells > this.greaterQuantityCell) {
            this.greaterQuantityCell = pr.Game.ME.hero.cells;
        }
    }

    public function reachBiome(id: String, lastid: String): Void {
        var var315: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var lDat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: Rows.ItemRowIcon; var id: String; var index: Int; var loreDescriptions: Array<DynElem>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<DynElem>; var parallax: Array<DynElem>; var props: Rows.LevelRowProps; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<DynElem>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        switch (id) {
            case "AncientTemple":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_ANCIENTTEMPLE);
            case "Astrolab":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_ASTROLAB);
            case "Bank":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_BANK);
            case "BeholderPit":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_BEHOLDERPIT);
            case "BoatDock":
            case "PrisonStart":
            case "Bridge":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_BRIDGE);
            case "Castle":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_CASTLE);
            case "Cavern":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_CAVERN);
            case "Cemetery":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_CEMETERY);
            case "Cliff":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_CLIFF);
            case "ClockTower":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_CLOCKTOWER);
            case "Crypt":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_CRYPT);
            case "DeathArena":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_DEATH);
            case "Distillery":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_DISTILLERY);
                if (pr.Game.ME.hero != null && !pr.Game.ME.hero.weaponsManager.hasItemKindInMain("BarrelLauncher")) {
                    var heroCd: tool.Cooldown = pr.Game.ME.hero.cd;
                    heroCd._setF(775946240, 99999.0 * pr.Game.ME.hero.cd.baseFps, false);
                }
            case "DookuArena":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_DOOKU);
            case "DookuCastle", "DookuCastleHard":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_PCASTLE);
            case "GardenerStage":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_GARDENER);
            case "Giant":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_GIANT);
            case "Greenhouse":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_GREENHOUSE);
            case "Lighthouse":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_LIGHTHOUSE);
            case "Observatory":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_OBSERVATORY);
            case "Ossuary":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_OSSUARY);
            case "PrisonCorrupt":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_PRISONCORRUPT);
            case "PrisonCourtyard":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_COURTYARD);
            case "PrisonDepths":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_PRISONDEPTH);
            case "PrisonRoof":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_PRISONROOF);
            case "PurpleGarden":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_PGARDEN);
            case "QueenArena":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_QUEENARENA);
            case "SewerDepths":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_SEWERSDEPTH);
            case "SewerShort":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_SEWERS);
            case "Shipwreck":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_SHIPWRECK);
            case "StiltVillage":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_STILTVILLAGE);
            case "Swamp":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_SWAMP);
            case "SwampHeart":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_SWAMPHEART);
            case "T_Queen":
                if (pr.Game.ME.hero.hasSkin("beheadedServante", null)) {
                    Achievements.setAchievement(EAchievement.FEAT_SERVANT_COSTUME);
                }
            case "Throne":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_THRONE);
            case "TopClockTower":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_TOPCLOCKTOWER);
            case "Tumulus":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_TUMULUS);
        }
        if (lastid != null) {
            var done: Bool = false;
            for (link in this.biomesTransitions) {
                if (link.from == lastid && link.to == id) {
                    done = true;
                    break;
                }
            }
            if (!done) {
                lDat = Data.level.byId.get(lastid);
                if (lDat.nextLevels != null) {
                    var levels: Array<{ var gates: Int; var level: String; }> = cast lDat.nextLevels;
                    var i: Int = 0;
                    while (i < levels.length) {
                        var transition: Data.Level_nextLevels = levels[i++];
                        if (transition.level.nextLevels == null) {
                            continue;
                        }
                        var nexts: Array<{ var gates: Int; var level: String; }> = cast transition.level.nextLevels;
                        var j: Int = 0;
                        while (j < nexts.length) {
                            var next = nexts[j++];
                            if (id == next.level) {
                                this.biomesTransitions.push({ from: lastid, to: id });
                                break;
                            }
                        }
                    }
                }
            }
        }
        for (b in this.biomes) {
            if (id == b.id) {
                b.reached++;
                return;
            }
        }
        this.biomes.push(new BiomeStat(id, 1));
    }

    public function getReachedBiomeCount(id: String): Int {
        for (b in this.biomes) {
            if (id == b.id) {
                return b.reached;
            }
        }
        return 0;
    }

    public function mobKilled(id: String, isElite: Bool): Void {
        var b: Bool = true;
        for (m in this.monsters) {
            if (m.id == id) {
                m.killed++;
                if (isElite) {
                    m.elites++;
                }
                b = false;
                break;
            }
        }
        if (b) {
            var monsterStat: MonsterStat = new MonsterStat(id, 1, 0, (isElite ? 1 : 0));
            this.monsters.push(monsterStat);
        }
        var var26: Int = 0;
        for (var30 in this.monsters) {
            var26 += var30.elites;
        }
        if (var26 >= 100) {
            Achievements.setAchievement(EAchievement.FIGHT_BEAT_100_ELITES);
        }
    }

    public function killedByMob(id: String): Void {
        var m: MonsterStat;
        var m: MonsterStat;
        for (m_it in this.monsters) {
            m = m_it;
            if (m.id == id) {
                m.killedBy++;
                return;
            }
        }
        m = new MonsterStat(id, 0, 1, 0);
        this.monsters.push(m);
    }

    public function getKilledMobCount(mk: String): Int {
        for (m in this.monsters) {
            if (m.id == mk) {
                return m.killed;
            }
        }
        return 0;
    }

    public function hasSeenMob(mk: String): Bool {
        for (m in this.monsters) {
            if (m.id == mk && (m.killed > 0 || m.killedBy > 0)) {
                return true;
            }
        }
        return false;
    }

    public function hasKilledMob(mobKind: String): Bool {
        for (m in this.monsters) {
            if (m.id == mobKind && m.killed > 0) {
                return true;
            }
        }
        return false;
    }

    public function hasSeenLevel(lk: String): Bool {
        for (biomeStat in this.biomes) {
            if (biomeStat.id == lk) {
                return biomeStat.reached > 0;
            }
        }
        return false;
    }

    public function cleanBiomesStats(): Void {
        if (this.statsDataVersion >= 1) {
            return;
        }
        var secondPrisonStartStatIndex: Int = -1;
        var prisonStartStatCount: Int = 0;
        var biomesLength: Int = this.biomes.length;
        for (i in 0...biomesLength) {
            if (this.biomes[i].id == "PrisonStart") {
                if (prisonStartStatCount == 1) {
                    secondPrisonStartStatIndex = i;
                    break;
                }
                prisonStartStatCount++;
            }
        }
        if (secondPrisonStartStatIndex != -1) {
            this.biomes.splice(secondPrisonStartStatIndex, this.biomes.length - secondPrisonStartStatIndex);
        }
        this.statsDataVersion = 1;
    }

    public function checkAchievements(): Void {
        var var1: Int = 0;
        for (var7 in this.monsters) {
            var1 += var7.elites;
        }
        if (var1 >= 100) {
            Achievements.setAchievement(EAchievement.FIGHT_BEAT_100_ELITES, false);
        }
        this.checkWeaponsUnlockedAchievement();
        this.checkActivesUnlockedAchievement();
        this.checkMobKilledUnlockedAchievement();
        this.checkBiomeReachedUnlockedAchievement();
        if (pr.Game.ME.user.itemMeta.hasPermanentItem("LadderKey")) {
            Achievements.setAchievement(EAchievement.EXPLO_GETRUNE_VINE, false);
        }
        if (pr.Game.ME.user.itemMeta.hasPermanentItem("TeleportKey")) {
            Achievements.setAchievement(EAchievement.EXPLO_GETRUNE_TELEPORT, false);
        }
        if (pr.Game.ME.user.itemMeta.hasPermanentItem("ScoringKey")) {
            Achievements.setAchievement(EAchievement.EXPLO_GETRUNE_SCORING, false);
        }
        if (pr.Game.ME.user.itemMeta.hasPermanentItem("BreakableGroundKey")) {
            Achievements.setAchievement(EAchievement.EXPLO_GETRUNE_BREAKGROUND, false);
        }
        if (pr.Game.ME.user.itemMeta.hasPermanentItem("WallJumpKey")) {
            Achievements.setAchievement(EAchievement.EXPLO_GETRUNE_WALLGRAB, false);
        }
        for (id in pr.Game.ME.user.localAchievements) {
            Achievements.setAchievement(id, false);
        }
    }

    public function checkMobKilledUnlockedAchievement(): Void {
        if (pr.Game.ME.user.itemMeta.hasRevealedItemOrInCollector("ElbowBlades") || pr.Game.ME.user.itemMeta.hasRevealedItemOrInCollector("HeavyBow") || pr.Game.ME.user.itemMeta.hasRevealedItemOrInCollector("WreckingBall")) {
            Achievements.setAchievement(EAchievement.FIGHT_BEAT_AMAZONS);
        }
        if (this.hasKilledMob("Queen")) {
            Achievements.setAchievement(EAchievement.FIGHT_BEAT_QUEEN);
        }
        if (pr.Game.ME.hero.hasSkin(null, "FlawlessServante")) {
            Achievements.setAchievement(EAchievement.FIGHT_BEAT_AMAZONS_NODAMAGE);
        }
        if (pr.Game.ME.hero.hasSkin(null, "FlawlessQueen")) {
            Achievements.setAchievement(EAchievement.FIGHT_BEAT_QUEEN_NODAMAGE);
        }
        if (pr.Game.ME.user.itemMeta.hasRevealedItemOrInCollector("P_U28_PerkGoldShield") || pr.Game.ME.user.itemMeta.hasRevealedItemOrInCollector("P_U28_PerkGoldSpeed")) {
            Achievements.setAchievement(EAchievement.FIGHT_BEAT_MIMIC);
        }
    }

    public function checkBiomeReachedUnlockedAchievement(): Void {
        if (this.hasSeenLevel("Bank")) {
            Achievements.setAchievement(EAchievement.BIOME_REACHED_BANK);
        }
    }

    public function checkEndGameAchievements(by: en.Hero): Void {
        if (by == null) {
            return;
        }
        if (by.inventory.hasItem("StartSword") || by.inventory.hasItem("StartBow") || by.inventory.hasItem("StartShield")) {
            Achievements.setAchievement(EAchievement.FEAT_ENDGAME_STARTWEAPON);
        }
        if (by.inventory.hasItem("P_Yolo")) {
            Achievements.setAchievement(EAchievement.EQUIP_ENDGAME_YOLO);
        }
        if (by.inventory.hasItem("EvilSword")) {
            Achievements.setAchievement(EAchievement.EQUIP_ENDGAME_CURSEDSWORD);
        }
        if (pr.Game.ME.data.debt >= Std.int(cast 2000) * Std.int(cast 10)) {
            Achievements.setAchievement(EAchievement.FEAT_DEBT);
        }
        if (pr.Game.ME.user.br_numActivated() >= 1) {
            Achievements.setAchievement(EAchievement.FEAT_ENDGAME_BOSSRUNE_1);
        }
        if (pr.Game.ME.user.br_numActivated() >= 2) {
            Achievements.setAchievement(EAchievement.FEAT_ENDGAME_BOSSRUNE_2);
        }
        if (pr.Game.ME.user.br_numActivated() >= 3) {
            Achievements.setAchievement(EAchievement.FEAT_ENDGAME_BOSSRUNE_3);
        }
        if (pr.Game.ME.user.br_numActivated() >= 4) {
            Achievements.setAchievement(EAchievement.FEAT_ENDGAME_BOSSRUNE_4);
        }
        if ((by.inventory.hasItem("SpawnFriendlyHardy") || by.inventory.hasItem("ExplodeFriendlyHardy")) && !by.cd.fastCheck.exists(778043392)) {
            Achievements.setAchievement(EAchievement.FEAT_ENDGAME_NOKILL_MUSHROOM_BOI);
        }
    }
}

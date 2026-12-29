/** Value sets of switches that the compiler accepted without a default case. */
class SwitchCases {}

@:enum abstract PartCase(Int) from Int {
    var Case0 = 0;
    var Case1 = 1;
    var Case2 = 2;
}

@:enum abstract ScarfBlendModeCase(Int) from Int {
    var Case0 = 0;
    var Case1 = 1;
}

@:enum abstract BlendModeCase(Int) from Int {
    var Case0 = 0;
    var Case1 = 1;
    var Case2 = 2;
    var Case3 = 3;
    var Case4 = 4;
    var Case5 = 5;
    var Case6 = 6;
    var Case7 = 7;
    var Case8 = 8;
    var Case9 = 9;
    var Case10 = 10;
}

@:enum abstract IdCase(String) from String {
    var CaseBank = "Bank";
    var CaseCliff = "Cliff";
    var CaseCrypt = "Crypt";
    var CaseGiant = "Giant";
    var CaseSwamp = "Swamp";
    var CaseBridge = "Bridge";
    var CaseCastle = "Castle";
    var CaseCavern = "Cavern";
    var CaseCustom = "Custom";
    var CaseLabArt = "LabArt";
    var CaseT_Bank = "T_Bank";
    var CaseT_Roof = "T_Roof";
    var CaseThrone = "Throne";
    var CaseOssuary = "Ossuary";
    var CaseT_Cliff = "T_Cliff";
    var CaseT_Crypt = "T_Crypt";
    var CaseT_Giant = "T_Giant";
    var CaseT_Queen = "T_Queen";
    var CaseT_Swamp = "T_Swamp";
    var CaseTumulus = "Tumulus";
    var CaseAstrolab = "Astrolab";
    var CaseBoatDock = "BoatDock";
    var CaseCemetery = "Cemetery";
    var CaseDebugMat = "DebugMat";
    var CaseDebugRTC = "DebugRTC";
    var CaseDebugSeb = "DebugSeb";
    var CaseS_Castle = "S_Castle";
    var CaseT_Bridge = "T_Bridge";
    var CaseT_Castle = "T_Castle";
    var CaseT_Cavern = "T_Cavern";
    var CaseT_Throne = "T_Throne";
    var CaseChallenge = "Challenge";
    var CaseDebugGwen = "DebugGwen";
    var CaseS_Ossuary = "S_Ossuary";
    var CaseShipwreck = "Shipwreck";
    var CaseT_Ossuary = "T_Ossuary";
    var CaseT_Tumulus = "T_Tumulus";
    var CaseClockTower = "ClockTower";
    var CaseDeathArena = "DeathArena";
    var CaseDebugSkool = "DebugSkool";
    var CaseDebugTipyx = "DebugTipyx";
    var CaseDistillery = "Distillery";
    var CaseDookuArena = "DookuArena";
    var CaseGreenhouse = "Greenhouse";
    var CaseLighthouse = "Lighthouse";
    var CaseModedLevel = "ModedLevel";
    var CasePrisonRoof = "PrisonRoof";
    var CaseQueenArena = "QueenArena";
    var CaseSewerShort = "SewerShort";
    var CaseSwampHeart = "SwampHeart";
    var CaseT_Astrolab = "T_Astrolab";
    var CaseT_BoatDock = "T_BoatDock";
    var CaseT_Cemetery = "T_Cemetery";
    var CaseBeholderPit = "BeholderPit";
    var CaseBossRushHUB = "BossRushHUB";
    var CaseDebugDamien = "DebugDamien";
    var CaseDebugThomas = "DebugThomas";
    var CaseDookuCastle = "DookuCastle";
    var CaseObservatory = "Observatory";
    var CasePrisonStart = "PrisonStart";
    var CaseSewerDepths = "SewerDepths";
    var CaseT_Courtyard = "T_Courtyard";
    var CaseVerticalPit = "VerticalPit";
    var CaseIllegalLevel = "IllegalLevel";
    var CasePrisonDepths = "PrisonDepths";
    var CasePurpleGarden = "PurpleGarden";
    var CaseS_SewerShort = "S_SewerShort";
    var CaseStiltVillage = "StiltVillage";
    var CaseT_AfterSwamp = "T_AfterSwamp";
    var CaseT_ClockTower = "T_ClockTower";
    var CaseT_DeathArena = "T_DeathArena";
    var CaseT_Distillery = "T_Distillery";
    var CaseT_DookuArena = "T_DookuArena";
    var CaseT_Greenhouse = "T_Greenhouse";
    var CaseT_Lighthouse = "T_Lighthouse";
    var CaseT_SewerShort = "T_SewerShort";
    var CaseT_SwampHeart = "T_SwampHeart";
    var CaseTrainingDojo = "TrainingDojo";
    var CaseAncientTemple = "AncientTemple";
    var CaseCustomOutside = "CustomOutside";
    var CaseGardenerStage = "GardenerStage";
    var CasePrisonCorrupt = "PrisonCorrupt";
    var CaseRichterCastle = "RichterCastle";
    var CaseS_PrisonStart = "S_PrisonStart";
    var CaseS_SewerDepths = "S_SewerDepths";
    var CaseT_AfterBridge = "T_AfterBridge";
    var CaseT_BeholderPit = "T_BeholderPit";
    var CaseT_DookuCastle = "T_DookuCastle";
    var CaseT_Observatory = "T_Observatory";
    var CaseT_SewerDepths = "T_SewerDepths";
    var CaseTopClockTower = "TopClockTower";
    var CaseS_PrisonDepths = "S_PrisonDepths";
    var CaseT_AfterTumulus = "T_AfterTumulus";
    var CaseT_PrisonDepths = "T_PrisonDepths";
    var CaseT_PurpleGarden = "T_PurpleGarden";
    var CaseDookuCastleHard = "DookuCastleHard";
    var CasePrisonCourtyard = "PrisonCourtyard";
    var CaseS_AncientTemple = "S_AncientTemple";
    var CaseT_AncientTemple = "T_AncientTemple";
    var CaseT_GardenerStage = "T_GardenerStage";
    var CaseT_PrisonCorrupt = "T_PrisonCorrupt";
    var CaseT_TopClockTower = "T_TopClockTower";
    var CasePrisonRoofCorrupt = "PrisonRoofCorrupt";
    var CaseT_AfterDeathArena = "T_AfterDeathArena";
    var CaseT_DookuCastleHard = "T_DookuCastleHard";
    var CaseT_RoofAfterPrison = "T_RoofAfterPrison";
    var CaseS_AncientTempleAlt = "S_AncientTempleAlt";
    var CaseT_SwampAfterPrison = "T_SwampAfterPrison";
    var CaseT_ThroneAfterGiant = "T_ThroneAfterGiant";
    var CaseT_OssuaryAfterPrison = "T_OssuaryAfterPrison";
    var CaseT_ThroneAfterDistillery = "T_ThroneAfterDistillery";
    var CaseT_SewerDepthsAfterPrison = "T_SewerDepthsAfterPrison";
}

@:enum abstract KCase(String) from String {
    var CaseFly = "Fly";
    var CaseImp = "Imp";
    var CaseRat = "Rat";
    var CaseBuer = "Buer";
    var CaseBull = "Bull";
    var CaseTick = "Tick";
    var CaseWorm = "Worm";
    var CaseDeath = "Death";
    var CaseDecoy = "Decoy";
    var CaseDemon = "Demon";
    var CaseDooku = "Dooku";
    var CaseGiant = "Giant";
    var CaseGolem = "Golem";
    var CaseHarpy = "Harpy";
    var CaseMimic = "Mimic";
    var CaseNinja = "Ninja";
    var CaseNoMob = "NoMob";
    var CaseQueen = "Queen";
    var CaseS_Cat = "S_Cat";
    var CaseS_Fly = "S_Fly";
    var CaseSkull = "Skull";
    var CaseArcher = "Archer";
    var CaseBlobby = "Blobby";
    var CaseBomber = "Bomber";
    var CaseCurser = "Curser";
    var CaseFogger = "Fogger";
    var CaseHammer = "Hammer";
    var CaseHooker = "Hooker";
    var CaseHurler = "Hurler";
    var CaseLancer = "Lancer";
    var CaseMedusa = "Medusa";
    var CaseMerman = "Merman";
    var CaseRunner = "Runner";
    var CaseS_Worm = "S_Worm";
    var CaseShield = "Shield";
    var CaseSpiker = "Spiker";
    var CaseZombie = "Zombie";
    var CaseArbiter = "Arbiter";
    var CaseDuelist = "Duelist";
    var CaseMage360 = "Mage360";
    var CaseMorpher = "Morpher";
    var CasePitcher = "Pitcher";
    var CaseSamurai = "Samurai";
    var CaseScorpio = "Scorpio";
    var CaseShocker = "Shocker";
    var CaseSpawner = "Spawner";
    var CaseSpinner = "Spinner";
    var CaseStomper = "Stomper";
    var CaseBehemoth = "Behemoth";
    var CaseBeholder = "Beholder";
    var CaseComboter = "Comboter";
    var CaseDefender = "Defender";
    var CaseEnforcer = "Enforcer";
    var CaseFugitive = "Fugitive";
    var CaseGiantEye = "GiantEye";
    var CaseGrenader = "Grenader";
    var CaseMamaTick = "MamaTick";
    var CaseMariaCat = "MariaCat";
    var CaseMinimoth = "Minimoth";
    var CaseRampager = "Rampager";
    var CaseScreamer = "Screamer";
    var CaseShielder = "Shielder";
    var CaseWerewolf = "Werewolf";
    var CaseAnchorGuy = "AnchorGuy";
    var CaseAxeStatue = "AxeStatue";
    var CaseBatDasher = "BatDasher";
    var CaseCollector = "Collector";
    var CaseDeathMage = "DeathMage";
    var CaseFatZombie = "FatZombie";
    var CaseFlyZombie = "FlyZombie";
    var CaseGiantHand = "GiantHand";
    var CaseKingsHand = "KingsHand";
    var CaseLibrarian = "Librarian";
    var CaseNecromant = "Necromant";
    var CaseScarecrow = "Scarecrow";
    var CaseSewerTtcl = "SewerTtcl";
    var CaseShopMimic = "ShopMimic";
    var CaseSpawnling = "Spawnling";
    var CaseU28_Steal = "U28_Steal";
    var CaseAxeThrower = "AxeThrower";
    var CaseBackShield = "BackShield";
    var CaseBlowgunner = "Blowgunner";
    var CaseBoilerRoom = "BoilerRoom";
    var CaseBonePillar = "BonePillar";
    var CaseDookuBeast = "DookuBeast";
    var CaseFlyingCrow = "FlyingCrow";
    var CaseS_HeroWorm = "S_HeroWorm";
    var CaseSoreLooser = "SoreLooser";
    var CaseTimeKeeper = "TimeKeeper";
    var CaseWormZombie = "WormZombie";
    var CaseBatKamikaze = "BatKamikaze";
    var CaseBoneThrower = "BoneThrower";
    var CaseCrossbowMan = "CrossbowMan";
    var CaseDoomBringer = "DoomBringer";
    var CaseEarthquaker = "Earthquaker";
    var CaseKingsFinger = "KingsFinger";
    var CaseKunaiMaster = "KunaiMaster";
    var CaseOrbLauncher = "OrbLauncher";
    var CasePirateChief = "PirateChief";
    var CaseS_LilStaphy = "S_LilStaphy";
    var CaseS_ZombieFly = "S_ZombieFly";
    var CaseSpikedSatyr = "SpikedSatyr";
    var CaseAmazonBrutal = "AmazonBrutal";
    var CaseAmazonTactic = "AmazonTactic";
    var CaseBeholderTtcl = "BeholderTtcl";
    var CaseCastleKnight = "CastleKnight";
    var CaseGardenerBoss = "GardenerBoss";
    var CaseHauntedArmor = "HauntedArmor";
    var CaseJavelinSnake = "JavelinSnake";
    var CaseLancerPurple = "LancerPurple";
    var CaseMiniWerewolf = "MiniWerewolf";
    var CaseBootlegBowman = "BootlegBowman";
    var CaseBootlegRandom = "BootlegRandom";
    var CaseEliteSideKick = "EliteSideKick";
    var CaseFlyingShooter = "FlyingShooter";
    var CaseS_HeroChicken = "S_HeroChicken";
    var CaseS_WallEggWorm = "S_WallEggWorm";
    var CaseStompSkeleton = "StompSkeleton";
    var CaseTimeKeeperBot = "TimeKeeperBot";
    var CaseAmazonSurvival = "AmazonSurvival";
    var CaseLeapingDuelyst = "LeapingDuelyst";
    var CaseBatDasherPurple = "BatDasherPurple";
    var CaseBlackBoilerRoom = "BlackBoilerRoom";
    var CaseClusterGrenader = "ClusterGrenader";
    var CaseExplosiveBarrel = "ExplosiveBarrel";
    var CaseAdeleScytheGhost = "AdeleScytheGhost";
    var CaseAggressiveZombie = "AggressiveZombie";
    var CaseBootlegShovelman = "BootlegShovelman";
    var CaseBootlegSwordsman = "BootlegSwordsman";
    var CaseBootlegHomunculus = "BootlegHomunculus";
    var CaseGenericEliteInfos = "GenericEliteInfos";
    var CaseGoldenBatKamikaze = "GoldenBatKamikaze";
    var CaseThrowableMushroom = "ThrowableMushroom";
    var CaseU28_VacuumCleaner = "U28_VacuumCleaner";
    var CaseS_ProtectorMushroom = "S_ProtectorMushroom";
}

@:enum abstract BlendModeCase2(Int) from Int {
    var Case0 = 0;
    var Case1 = 1;
    var Case2 = 2;
    var Case3 = 3;
    var Case4 = 4;
    var Case5 = 5;
    var Case6 = 6;
    var Case7 = 7;
}

@:enum abstract IdxCase(Int) from Int {
    var Case1 = 1;
    var Case3 = 3;
}

@:enum abstract IdCase2(String) from String {
    var CaseCustom = "Custom";
    var CaseDefault = "Default";
}

@:enum abstract RoomRTypeCase(String) from String {
    var CaseLore = "Lore";
    var CaseTreasure = "Treasure";
    var CaseMultiTreasure = "MultiTreasure";
    var CaseTimedTreasure = "TimedTreasure";
    var CaseCursedTreasure = "CursedTreasure";
    var CaseSubLevelTreasure = "SubLevelTreasure";
}

@:enum abstract Var186Case(Int) from Int {
    var Case0 = 0;
    var Case1 = 1;
    var Case2 = 2;
    var Case3 = 3;
}

@:enum abstract TierCase(String) from String {
    var Brutality = "Brutality";
    var Survival = "Survival";
    var Tactic = "Tactic";
}

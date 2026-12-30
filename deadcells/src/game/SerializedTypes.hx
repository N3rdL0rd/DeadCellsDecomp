// This file has been completely decompiled.
enum Achievement_ID {
    BIOME_REACHED_COURTYARD;
    BIOME_REACHED_PRISONROOF;
    BIOME_REACHED_BRIDGE;
    BIOME_REACHED_OSSUARY;
    BIOME_REACHED_PRISONDEPTH;
    BIOME_REACHED_SEWERS;
    BIOME_REACHED_SEWERSDEPTH;
    BIOME_REACHED_STILTVILLAGE;
    BIOME_REACHED_CEMETERY;
    BIOME_REACHED_CRYPT;
    BIOME_REACHED_CLOCKTOWER;
    BIOME_REACHED_TOPCLOCKTOWER;
    BIOME_REACHED_ANCIENTTEMPLE;
    BIOME_REACHED_CASTLE;
    BIOME_REACHED_THRONE;
    EXPLO_GETRUNE_VINE;
    EXPLO_GETRUNE_SCORING;
    EXPLO_GETRUNE_TELEPORT;
    EXPLO_GETRUNE_BREAKGROUND;
    EXPLO_GETRUNE_WALLGRAB;
    EXPLO_FIRST_TIMEDDOOR;
    EXPLO_FIRST_RIFTCHALLENGE;
    EXPLO_FIRST_SECRETZONE;
    FEAT_KILLWITH_ELEVATOR;
    FEAT_KILLYOURSELF_ELEVATOR;
    FEAT_KILLYOURSELF_NOPE;
    FEAT_DEATH_LOST_100_CELLS;
    FEAT_DIVE_SPIKES;
    FEAT_ENDGAME_STARTWEAPON;
    FEAT_SURVIVE_CURSE;
    FEAT_COMPLETE_1_DAILYRUN;
    FIGHT_BEAT_100_ELITES;
    FIGHT_BEAT_BEHEMOTH;
    FIGHT_BEAT_BEHOLDER;
    FIGHT_BEAT_BERSERK;
    FIGHT_BEAT_KINGSHAND;
    FIGHT_BEAT_BEHEMOTH_NODAMAGE;
    FIGHT_BEAT_BEHOLDER_NODAMAGE;
    FIGHT_BEAT_BERSERK_NODAMAGE;
    FIGHT_BEAT_KINGSHAND_NODAMAGE;
    EQUIP_UNLOCK_10_WEAPONS;
    EQUIP_UNLOCK_10_ACTIVES;
    EQUIP_ENDGAME_YOLO;
    EQUIP_ENDGAME_CURSEDSWORD;
    EXPLO_GETBOSSRUNE_FIRST;
    EXPLO_GETBOSSRUNE_SECOND;
    EXPLO_GETBOSSRUNE_THIRD;
    EXPLO_GETBOSSRUNE_FOURTH;
    FEAT_ENDGAME_BOSSRUNE_1;
    FEAT_ENDGAME_BOSSRUNE_2;
    FEAT_ENDGAME_BOSSRUNE_3;
    FEAT_ENDGAME_BOSSRUNE_4;
    BIOME_REACHED_BEHOLDERPIT;
    EXPLO_GETBOSSRUNE_FIFTH;
    FIGHT_BEAT_GIANT;
    FIGHT_BEAT_COLLECTOR;
    BIOME_REACHED_CAVERN;
    BIOME_REACHED_ASTROLAB;
    BIOME_REACHED_GIANT;
    BIOME_REACHED_OBSERVATORY;
    FEAT_ENDGAME_BOSSRUNE_5;
    FIGHT_BEAT_GIANT_NODAMAGE;
    FIGHT_BEAT_COLLECTOR_NODAMAGE;
    FIGHT_BEAT_MAMATICK;
    FIGHT_BEAT_MAMATICK_NODAMAGE;
    FEAT_ENDGAME_NOKILL_MUSHROOM_BOI;
    FEAT_EXPLODE_MUSHROOM_BOI;
    FEAT_SACRIFICE_MUSHROOM_BOI;
    FEAT_PRISON_NOBREAK_DOOR;
    BIOME_REACHED_GREENHOUSE;
    BIOME_REACHED_SWAMP;
    BIOME_REACHED_SWAMPHEART;
    BIOME_REACHED_PRISONCORRUPT;
    BIOME_REACHED_DISTILLERY;
    FEAT_FINISHLEVEL_NOLAUNCHER;
    FEAT_KILLWITH_BARREL;
    BIOME_REACHED_GARDENER;
    BIOME_REACHED_CLIFF;
    BIOME_REACHED_TUMULUS;
    FIGHT_BEAT_GARDENER_NOBOUNCE;
    FIGHT_BEAT_GARDENER;
    FIGHT_BEAT_GARDENER_NODAMAGE;
    FEAT_NECROMANT_REVIVE_3_MOBS;
    FEAT_FLYINGSWORD_JEALOUSY;
    FEAT_LIGHTNING_WATER_KILL;
    FEAT_COMBO_SICKLES;
    FEAT_PENDULO_TRAP_KILL;
    FEAT_COSTUME_REQUIRED;
    BIOME_REACHED_SHIPWRECK;
    BIOME_REACHED_LIGHTHOUSE;
    BIOME_REACHED_QUEENARENA;
    FIGHT_BEAT_QUEEN;
    FIGHT_BEAT_QUEEN_NODAMAGE;
    FIGHT_BEAT_QUEEN_FALL;
    FIGHT_BEAT_QUEEN_CARDS;
    FIGHT_BEAT_QUEEN_COSTUME;
    FEAT_STAPHY_EVOLVE;
    FEAT_KILL_PIRATE_CANNON;
    FEAT_WRECKINGBALL_STRIKE;
    FEAT_HANDHOOK_SPIKES;
    FEAT_SHARK_WATER;
    FEAT_SERVANT_COSTUME;
    FEAT_TWO_PETS;
    FEAT_STAPHY_KILL_STAPHY;
    FIGHT_BEAT_AMAZONS;
    FIGHT_BEAT_AMAZONS_NODAMAGE;
}

enum CollisionMode {
    Normal;
    All;
    None;
    Ladder;
    Pully;
    WallGrab;
    IgnoreOneWay;
    IgnoreWalls;
}

enum Direction {
    Up;
    Down;
    Left;
    Right;
}

enum LinkType {
    Walk;
    CrossDoor;
    NarrowWalk;
    Fall;
    HighFall;
    Jump;
    HorizontalJump;
    HighJump;
}

enum LootType {
    @dropPrio(6) MoneyGold(arg0: Int);
    @dropPrio(6) MoneyGem(arg0: Int);
    @dropPrio(4) GenericCell;
    @dropPrio(5) GenericCellBonus;
    @dropPrio(1) Blueprint(arg0: String);
    @dropPrio(0) InvItem(arg0: tool.InventItem);
    @dropPrio(7) Ammo(arg0: tool.InventItem, arg1: String);
    @dropPrio(7) LeechDrop;
    @dropPrio(7) HealDrop(arg0: Float);
    @dropPrio(0) MoneyGoldCombo(arg0: Int);
    @dropPrio(0) MoneyGemCombo(arg0: Int);
    @dropPrio(3) Heart(arg0: Bool);
}

enum NpcId {
    Knight;
    Scribe;
    Collector;
    Docker;
    PlagueDoctor;
    SewerCreature;
    CryptDemon;
    Sign;
    Berserk;
    ScoringGuy;
    InternMerchant;
    Blacksmith;
    PerkMaster;
    SmallBlacksmith;
    ChallengeGuy;
    Tailor;
    GlitchedKnight;
    TickPriest;
    CollectorIntern;
    TrainingKnight;
    TrainingKnightBoss;
    AspectMaster;
    Fisherfish;
    Banker;
    PiggyBankKid;
    GuillainLibrarian;
    GuillainMimic;
    GuillainHidden;
    SoulKnightBug;
    BossRushNPC;
    Architect;
    SlayTheSpireNeow;
    AlucardNpc;
    RichterNpc;
    CollectorShanoa;
    Maria;
    TailorDaughter;
}

enum Triggerability {
    Never;
    Once;
    Always;
}

typedef LoreManagerRoom = level.Room;

@:forward abstract CdbRow<T>(T) from T to T {
}

abstract CdbKey(String) from String {
}

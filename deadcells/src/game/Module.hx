// This file has been completely decompiled.
typedef DifficultyInfo = {
    var aggressiveMobs: Bool;
    var approxUpMobTierRatio: Float;
    var bossExtraLife: Float;
    var carriedInfection: Bool;
    var cellDropMultiplier: Int;
    var difficultyLevel: Int;
    var eliteExtraLife: Float;
    var exitsLocked: Bool;
    var extraElitesPerLevel: Int;
    var extraLootLevel: Int;
    var extraMobDensity: Float;
    @:optional var forgeCaps: Dynamic;
    var fountainLockLevel: Int;
    var goldRatio: Float;
    @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; };
    @:optional var id: String;
    @:optional var levelSettings: Array<{ @:optional var extraAtkTiers: Null<Int>; @:optional var extraLifeTier: Null<Int>; @:optional var level: String; var mobAtkTier: Int; @:optional var mobLifeTier: Null<Int>; }>;
    var levelsWithCursedMobsCap: Int;
    var maxUpLevelForStartItems: Int;
    @:optional var minAmuletLevel: Null<Int>;
    @:optional var name: String;
};

class Data {
    public static var root: { var compress: Bool; var customTypes: Array<Dynamic>; var format: String; var sheets: Array<Dynamic>; };

    public static function loadFrom(path: String, allowReload: Bool = false): Void {
        Data.root = cdb.Parser.parseFrom(path, false);
        if (allowReload && Data.truelle != null) {
            Data.truelle.reload(Data.root);
        } else {
            Data.truelle = new cdb.Types.IndexId(Data.root, "truelle");
        }
        if (allowReload && Data.item != null) {
            Data.item.reload(Data.root);
        } else {
            Data.item = new cdb.Types.IndexId(Data.root, "item");
        }
        if (allowReload && Data.mob != null) {
            Data.mob.reload(Data.root);
        } else {
            Data.mob = new cdb.Types.IndexId(Data.root, "mob");
        }
        Data.weapon = new cdb.Types.Index(Data.root, "weapon");
        if (allowReload && Data.affix != null) {
            Data.affix.reload(Data.root);
        } else {
            Data.affix = new cdb.Types.IndexId(Data.root, "affix");
        }
        if (allowReload && Data.itemTag != null) {
            Data.itemTag.reload(Data.root);
        } else {
            Data.itemTag = new cdb.Types.IndexId(Data.root, "itemTag");
        }
        if (allowReload && Data.synergyTag != null) {
            Data.synergyTag.reload(Data.root);
        } else {
            Data.synergyTag = new cdb.Types.IndexId(Data.root, "synergyTag");
        }
        if (allowReload && Data.mobTag != null) {
            Data.mobTag.reload(Data.root);
        } else {
            Data.mobTag = new cdb.Types.IndexId(Data.root, "mobTag");
        }
        if (allowReload && Data.level != null) {
            Data.level.reload(Data.root);
        } else {
            Data.level = new cdb.Types.IndexId(Data.root, "level");
        }
        if (allowReload && Data.room != null) {
            Data.room.reload(Data.root);
        } else {
            Data.room = new cdb.Types.IndexId(Data.root, "room");
        }
        if (allowReload && Data.roomMarker != null) {
            Data.roomMarker.reload(Data.root);
        } else {
            Data.roomMarker = new cdb.Types.IndexId(Data.root, "roomMarker");
        }
        if (allowReload && Data.roomType != null) {
            Data.roomType.reload(Data.root);
        } else {
            Data.roomType = new cdb.Types.IndexId(Data.root, "roomType");
        }
        if (allowReload && Data.lightConf != null) {
            Data.lightConf.reload(Data.root);
        } else {
            Data.lightConf = new cdb.Types.IndexId(Data.root, "lightConf");
        }
        if (allowReload && Data.biome != null) {
            Data.biome.reload(Data.root);
        } else {
            Data.biome = new cdb.Types.IndexId(Data.root, "biome");
        }
        if (allowReload && Data.layer != null) {
            Data.layer.reload(Data.root);
        } else {
            Data.layer = new cdb.Types.IndexId(Data.root, "layer");
        }
        if (allowReload && Data.scatterConf != null) {
            Data.scatterConf.reload(Data.root);
        } else {
            Data.scatterConf = new cdb.Types.IndexId(Data.root, "scatterConf");
        }
        if (allowReload && Data.blueprintDrop != null) {
            Data.blueprintDrop.reload(Data.root);
        } else {
            Data.blueprintDrop = new cdb.Types.IndexId(Data.root, "blueprintDrop");
        }
        Data.dailyReward = new cdb.Types.Index(Data.root, "dailyReward");
        if (allowReload && Data.tier != null) {
            Data.tier.reload(Data.root);
        } else {
            Data.tier = new cdb.Types.IndexId(Data.root, "tier");
        }
        if (allowReload && Data.difficulty != null) {
            Data.difficulty.reload(Data.root);
        } else {
            Data.difficulty = new cdb.Types.IndexId(Data.root, "difficulty");
        }
        Data.backFrames = new cdb.Types.Index(Data.root, "backFrames");
        Data.loreRoom = new cdb.Types.Index(Data.root, "loreRoom");
        if (allowReload && Data.gui != null) {
            Data.gui.reload(Data.root);
        } else {
            Data.gui = new cdb.Types.IndexId(Data.root, "gui");
        }
        Data.skin = new cdb.Types.Index(Data.root, "skin");
        Data.customHead = new cdb.Types.Index(Data.root, "customHead");
        if (allowReload && Data.dlc != null) {
            Data.dlc.reload(Data.root);
        } else {
            Data.dlc = new cdb.Types.IndexId(Data.root, "dlc");
        }
        if (allowReload && Data.musicPack != null) {
            Data.musicPack.reload(Data.root);
        } else {
            Data.musicPack = new cdb.Types.IndexId(Data.root, "musicPack");
        }
        if (allowReload && Data.infectionRule != null) {
            Data.infectionRule.reload(Data.root);
        } else {
            Data.infectionRule = new cdb.Types.IndexId(Data.root, "infectionRule");
        }
        if (allowReload && Data.hero != null) {
            Data.hero.reload(Data.root);
        } else {
            Data.hero = new cdb.Types.IndexId(Data.root, "hero");
        }
        if (allowReload && Data.heroSkill != null) {
            Data.heroSkill.reload(Data.root);
        } else {
            Data.heroSkill = new cdb.Types.IndexId(Data.root, "heroSkill");
        }
        if (allowReload && Data.bossRush != null) {
            Data.bossRush.reload(Data.root);
        } else {
            Data.bossRush = new cdb.Types.IndexId(Data.root, "bossRush");
        }
        if (allowReload && Data.dookuInteraction != null) {
            Data.dookuInteraction.reload(Data.root);
        } else {
            Data.dookuInteraction = new cdb.Types.IndexId(Data.root, "dookuInteraction");
        }
        if (allowReload && Data.skillTrigger != null) {
            Data.skillTrigger.reload(Data.root);
        } else {
            Data.skillTrigger = new cdb.Types.IndexId(Data.root, "skillTrigger");
        }
        if (allowReload && Data.skillTarget != null) {
            Data.skillTarget.reload(Data.root);
        } else {
            Data.skillTarget = new cdb.Types.IndexId(Data.root, "skillTarget");
        }
        if (allowReload && Data.areaDir != null) {
            Data.areaDir.reload(Data.root);
        } else {
            Data.areaDir = new cdb.Types.IndexId(Data.root, "areaDir");
        }
        if (allowReload && Data.areaShape != null) {
            Data.areaShape.reload(Data.root);
        } else {
            Data.areaShape = new cdb.Types.IndexId(Data.root, "areaShape");
        }
        if (allowReload && Data.fxAllocMode != null) {
            Data.fxAllocMode.reload(Data.root);
        } else {
            Data.fxAllocMode = new cdb.Types.IndexId(Data.root, "fxAllocMode");
        }
        if (allowReload && Data.bulletType != null) {
            Data.bulletType.reload(Data.root);
        } else {
            Data.bulletType = new cdb.Types.IndexId(Data.root, "bulletType");
        }
        if (allowReload && Data.bulletTailType != null) {
            Data.bulletTailType.reload(Data.root);
        } else {
            Data.bulletTailType = new cdb.Types.IndexId(Data.root, "bulletTailType");
        }
        if (allowReload && Data.particleConf != null) {
            Data.particleConf.reload(Data.root);
        } else {
            Data.particleConf = new cdb.Types.IndexId(Data.root, "particleConf");
        }
    }

    public static function loadJson(json: String, allowReload: Bool = false): Void {
        Data.root = cdb.Parser.parseJson(json, false);
        if (allowReload && Data.truelle != null) {
            Data.truelle.reload(Data.root);
        } else {
            Data.truelle = new cdb.Types.IndexId(Data.root, "truelle");
        }
        if (allowReload && Data.item != null) {
            Data.item.reload(Data.root);
        } else {
            Data.item = new cdb.Types.IndexId(Data.root, "item");
        }
        if (allowReload && Data.mob != null) {
            Data.mob.reload(Data.root);
        } else {
            Data.mob = new cdb.Types.IndexId(Data.root, "mob");
        }
        Data.weapon = new cdb.Types.Index(Data.root, "weapon");
        if (allowReload && Data.affix != null) {
            Data.affix.reload(Data.root);
        } else {
            Data.affix = new cdb.Types.IndexId(Data.root, "affix");
        }
        if (allowReload && Data.itemTag != null) {
            Data.itemTag.reload(Data.root);
        } else {
            Data.itemTag = new cdb.Types.IndexId(Data.root, "itemTag");
        }
        if (allowReload && Data.synergyTag != null) {
            Data.synergyTag.reload(Data.root);
        } else {
            Data.synergyTag = new cdb.Types.IndexId(Data.root, "synergyTag");
        }
        if (allowReload && Data.mobTag != null) {
            Data.mobTag.reload(Data.root);
        } else {
            Data.mobTag = new cdb.Types.IndexId(Data.root, "mobTag");
        }
        if (allowReload && Data.level != null) {
            Data.level.reload(Data.root);
        } else {
            Data.level = new cdb.Types.IndexId(Data.root, "level");
        }
        if (allowReload && Data.room != null) {
            Data.room.reload(Data.root);
        } else {
            Data.room = new cdb.Types.IndexId(Data.root, "room");
        }
        if (allowReload && Data.roomMarker != null) {
            Data.roomMarker.reload(Data.root);
        } else {
            Data.roomMarker = new cdb.Types.IndexId(Data.root, "roomMarker");
        }
        if (allowReload && Data.roomType != null) {
            Data.roomType.reload(Data.root);
        } else {
            Data.roomType = new cdb.Types.IndexId(Data.root, "roomType");
        }
        if (allowReload && Data.lightConf != null) {
            Data.lightConf.reload(Data.root);
        } else {
            Data.lightConf = new cdb.Types.IndexId(Data.root, "lightConf");
        }
        if (allowReload && Data.biome != null) {
            Data.biome.reload(Data.root);
        } else {
            Data.biome = new cdb.Types.IndexId(Data.root, "biome");
        }
        if (allowReload && Data.layer != null) {
            Data.layer.reload(Data.root);
        } else {
            Data.layer = new cdb.Types.IndexId(Data.root, "layer");
        }
        if (allowReload && Data.scatterConf != null) {
            Data.scatterConf.reload(Data.root);
        } else {
            Data.scatterConf = new cdb.Types.IndexId(Data.root, "scatterConf");
        }
        if (allowReload && Data.blueprintDrop != null) {
            Data.blueprintDrop.reload(Data.root);
        } else {
            Data.blueprintDrop = new cdb.Types.IndexId(Data.root, "blueprintDrop");
        }
        Data.dailyReward = new cdb.Types.Index(Data.root, "dailyReward");
        if (allowReload && Data.tier != null) {
            Data.tier.reload(Data.root);
        } else {
            Data.tier = new cdb.Types.IndexId(Data.root, "tier");
        }
        if (allowReload && Data.difficulty != null) {
            Data.difficulty.reload(Data.root);
        } else {
            Data.difficulty = new cdb.Types.IndexId(Data.root, "difficulty");
        }
        Data.backFrames = new cdb.Types.Index(Data.root, "backFrames");
        Data.loreRoom = new cdb.Types.Index(Data.root, "loreRoom");
        if (allowReload && Data.gui != null) {
            Data.gui.reload(Data.root);
        } else {
            Data.gui = new cdb.Types.IndexId(Data.root, "gui");
        }
        Data.skin = new cdb.Types.Index(Data.root, "skin");
        Data.customHead = new cdb.Types.Index(Data.root, "customHead");
        if (allowReload && Data.dlc != null) {
            Data.dlc.reload(Data.root);
        } else {
            Data.dlc = new cdb.Types.IndexId(Data.root, "dlc");
        }
        if (allowReload && Data.musicPack != null) {
            Data.musicPack.reload(Data.root);
        } else {
            Data.musicPack = new cdb.Types.IndexId(Data.root, "musicPack");
        }
        if (allowReload && Data.infectionRule != null) {
            Data.infectionRule.reload(Data.root);
        } else {
            Data.infectionRule = new cdb.Types.IndexId(Data.root, "infectionRule");
        }
        if (allowReload && Data.hero != null) {
            Data.hero.reload(Data.root);
        } else {
            Data.hero = new cdb.Types.IndexId(Data.root, "hero");
        }
        if (allowReload && Data.heroSkill != null) {
            Data.heroSkill.reload(Data.root);
        } else {
            Data.heroSkill = new cdb.Types.IndexId(Data.root, "heroSkill");
        }
        if (allowReload && Data.bossRush != null) {
            Data.bossRush.reload(Data.root);
        } else {
            Data.bossRush = new cdb.Types.IndexId(Data.root, "bossRush");
        }
        if (allowReload && Data.dookuInteraction != null) {
            Data.dookuInteraction.reload(Data.root);
        } else {
            Data.dookuInteraction = new cdb.Types.IndexId(Data.root, "dookuInteraction");
        }
        if (allowReload && Data.skillTrigger != null) {
            Data.skillTrigger.reload(Data.root);
        } else {
            Data.skillTrigger = new cdb.Types.IndexId(Data.root, "skillTrigger");
        }
        if (allowReload && Data.skillTarget != null) {
            Data.skillTarget.reload(Data.root);
        } else {
            Data.skillTarget = new cdb.Types.IndexId(Data.root, "skillTarget");
        }
        if (allowReload && Data.areaDir != null) {
            Data.areaDir.reload(Data.root);
        } else {
            Data.areaDir = new cdb.Types.IndexId(Data.root, "areaDir");
        }
        if (allowReload && Data.areaShape != null) {
            Data.areaShape.reload(Data.root);
        } else {
            Data.areaShape = new cdb.Types.IndexId(Data.root, "areaShape");
        }
        if (allowReload && Data.fxAllocMode != null) {
            Data.fxAllocMode.reload(Data.root);
        } else {
            Data.fxAllocMode = new cdb.Types.IndexId(Data.root, "fxAllocMode");
        }
        if (allowReload && Data.bulletType != null) {
            Data.bulletType.reload(Data.root);
        } else {
            Data.bulletType = new cdb.Types.IndexId(Data.root, "bulletType");
        }
        if (allowReload && Data.bulletTailType != null) {
            Data.bulletTailType.reload(Data.root);
        } else {
            Data.bulletTailType = new cdb.Types.IndexId(Data.root, "bulletTailType");
        }
        if (allowReload && Data.particleConf != null) {
            Data.particleConf.reload(Data.root);
        } else {
            Data.particleConf = new cdb.Types.IndexId(Data.root, "particleConf");
        }
    }

    public static var truelle: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var item: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var mob: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var weapon: cdb.Types.Index<Dynamic>;
    public static var affix: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var itemTag: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var synergyTag: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var mobTag: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var level: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var room: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var roomMarker: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var roomType: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var lightConf: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var biome: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var layer: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var scatterConf: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var blueprintDrop: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var dailyReward: cdb.Types.Index<Dynamic>;
    public static var tier: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var difficulty: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var backFrames: cdb.Types.Index<Dynamic>;
    public static var loreRoom: cdb.Types.Index<Dynamic>;
    public static var gui: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var skin: cdb.Types.Index<Dynamic>;
    public static var customHead: cdb.Types.Index<Dynamic>;
    public static var dlc: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var musicPack: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var infectionRule: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var hero: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var heroSkill: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var bossRush: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var dookuInteraction: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var skillTrigger: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var skillTarget: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var areaDir: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var areaShape: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var fxAllocMode: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var bulletType: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var bulletTailType: cdb.Types.IndexId<Dynamic, Dynamic>;
    public static var particleConf: cdb.Types.IndexId<Dynamic, Dynamic>;
}

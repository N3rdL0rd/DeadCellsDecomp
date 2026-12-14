// This file has been completely decompiled.
package tool;

class GameData implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.GameData);

    public var gameSeed: Int;
    public var mainLevel: String;
    public var uniq: Int;
    public var curRunId: Int;
    public var itemPermaId: Int;
    public var tierDistribution: tool.TierDistribution;
    public var stopGameTime: Bool;
    public var gameTimeS: Float;
    public var gameTimePerLevel: Array<{ var id: String; var t: Float; }>;
    public var money: Int;
    public var heroInfection: Float;
    public var infectionTier: Int;
    public var legendaryMobBonus: Float;
    public var legendaryAltarBonus: Float;
    public var trapHitCount: Int;
    public var killCount: Int;
    public var maxKillCount: Int;
    public var corruptedHealingKillCount: Int;
    public var twitchNewVoteSystem: Bool;
    public var twitchBans: haxe.ds.StringMap<Bool>;
    public var twitchBossUser: String;
    public var twitchBossDisplayName: String;
    public var twitchChicken: Bool;
    public var twitchLevelsMods: Bool;
    public var twitchCommunityScroll: Bool;
    public var twitchChest: Bool;
    public var twitchTalismanAffix: Bool;
    public var twitchBoss: Bool;
    public var _twitchMode: Bool;
    public var isCustom: Bool;
    public var cgData: CustomGameData;
    public var inventory: tool.Inventory;
    public var blueprints: Array<String>;
    public var cells: Int;
    public var healings: Int;
    public var life: Int;
    public var maxLife: Int;
    public var tacticTier: Int;
    public var brutalityTier: Int;
    public var survivalTier: Int;
    public var curseCounter: Int;
    public var debt: Int;
    public var hasBankAppeared: Bool;
    public var bankEntranceLevel: String;
    public var bankReplacedLevel: String;
    public var continueCount: Int;
    public var perkResetCount: Int;
    public var gameFlags: haxe.ds.StringMap<Int>;
    public var currentIncentivizedLevel: String;
    public var currentCursedLevel: String;
    public var sUser: User;
    public var __uid: Int;

    public function new(user: User, seed: Int, lvl: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, isTwitch: Bool, isCustom: Bool) {
        var ii: tool.InventItem;
        var var158: Int;
        var var32: Int = hxbit.Serializer.SEQ << 24;
        var var35: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var35;
        this.__uid = var32 | var35;
        this.perkResetCount = 0;
        this.curseCounter = 0;
        this.survivalTier = 1;
        this.brutalityTier = 1;
        this.tacticTier = 1;
        this.maxLife = 1;
        this.life = 1;
        this.healings = 0;
        this.cells = 0;
        this.blueprints = ([] : Array<String>);
        this.uniq = 0;
        this.gameSeed = seed;
        this.mainLevel = lvl.id;
        this.curRunId = user.userStats.runs;
        this.itemPermaId = 0;
        this.legendaryMobBonus = 0.0;
        this.legendaryAltarBonus = 0.0;
        this.trapHitCount = 0;
        this.tierDistribution = new tool.TierDistribution();
        this.money = 0;
        this.heroInfection = 0.0;
        this.infectionTier = 0;
        this.killCount = 0;
        this.maxKillCount = 0;
        this.corruptedHealingKillCount = 0;
        this.trapHitCount = 0;
        this.isCustom = isCustom;
        if (isCustom) {
            this.cgData = CustomGameData.load(false, null);
            this.cgData.checkIntegrity(user);
            if (this.cgData.fixedSeed > -1) {
                this.gameSeed = this.cgData.fixedSeed;
            }
            if (this.cgData.startingMoney >= 0) {
                this.money = this.cgData.startingMoney;
            }
        }
        this._twitchMode = isTwitch;
        this.twitchNewVoteSystem = Main.ME.options.twitchNewVoteSystem;
        this.twitchChicken = Main.ME.options.twitchChicken;
        this.twitchBans = new haxe.ds.StringMap<Bool>();
        this.twitchLevelsMods = Main.ME.options.twitchLevelsMods;
        this.twitchCommunityScroll = Main.ME.options.twitchCommunityScroll;
        this.twitchChest = Main.ME.options.twitchChest;
        this.twitchTalismanAffix = Main.ME.options.twitchTalismanAffix;
        this.twitchBoss = Main.ME.options.twitchBoss;
        this.gameTimeS = 0.0;
        this.gameTimePerLevel = ([] : Array<{ var id: String; var t: Float; }>);
        this.gameFlags = new haxe.ds.StringMap<Int>();
        this.inventory = new tool.Inventory();
        this.inventory.add(tool.InventItem.fromItem((this._twitchMode && Std.int(cast 0) > 0 && this.twitchTalismanAffix ? "TwitchTalisman" : "PrisonerCloth"), null).addAffix("StartItem"));
        if (Main.ME.options.debug == null || lvl.group == 4 || this.cgData != null && this.cgData.hasCustomStartEquipment()) {
            if (lvl.group == 4 || this.cgData == null && !user.itemMeta.hasUnlockedItem("RandomCC") || this.cgData != null && !this.cgData.hasCustomStartEquipment() && (!user.itemMeta.hasUnlockedItem("RandomCC") || this.cgData.itemIsLocked("RandomCC"))) {
                ii = tool.InventItem.fromItem("StartSword", null);
                ii.addAffix("StartItem");
                this.inventory.add(ii);
            }
            if (lvl.group == 4) {
            }
        }
        for (k in user.itemMeta.permanentItems) {
            this.inventory.add(tool.InventItem.fromItem(k, null));
        }
        if (isCustom && this.cgData.numMaxPotions >= 0) {
            var158 = this.cgData.numMaxPotions;
        } else {
            var158 = user.itemMeta.getHealingsCount();
        }
        this.healings = var158;
    }

    public function getNextItemPermanentId(): Int {
        return this.itemPermaId++;
    }

    public function saveLevelGameTime(id: String): Void {
        for (l in this.gameTimePerLevel) {
            if (id == l.id) {
                l.t = this.gameTimeS;
                return;
            }
        }
        this.gameTimePerLevel.push(cast { id: id, t: this.gameTimeS });
    }

    public function onReload(): Void {
        tool.log.LogUtils.logInformation('Loaded game data, seed : ${this.gameSeed}, main level : ${this.mainLevel}', cast { fileName: "src/tool/GameData.hx", lineNumber: 282, className: "tool.GameData", methodName: "onReload" });
        this.inventory.onReload();
        if (this.sUser != null) {
            this.sUser.onReload();
        }
    }

    public function sync(game: pr.Game, lvl: String): Void {
        this.mainLevel = lvl;
        var heroBlueprints: Array<String> = cast game.hero.blueprints;
        this.blueprints = heroBlueprints.copy();
        var heroInventory: tool.Inventory = game.hero.inventory;
        this.inventory = heroInventory.clone();
        this.cells = game.hero.cells;
        var healBB: tool.mainSkills.blackboards.HealBlackBoard = (cast game.hero.mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.HealBlackBoard) : tool.mainSkills.blackboards.HealBlackBoard);
        this.healings = healBB.healings;
        this.life = game.hero.life;
        this.maxLife = game.hero.maxLife;
        this.tacticTier = game.hero.tacticTier;
        this.brutalityTier = game.hero.brutalityTier;
        this.survivalTier = game.hero.survivalTier;
        this.curseCounter = game.hero.curseCounter;
    }

    public function isLevelIncentivized(id: String): Bool {
        return this.currentIncentivizedLevel == id;
    }

    public function getCLID(): Int {
        return tool.GameData.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var out21: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out22: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out23: haxe.io.BytesBuffer;
        var out24: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var var283: Int;
        var var288: Int;
        var out25: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var out26: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out27: haxe.io.BytesBuffer;
        var pos20: Int;
        var b20: hl.Bytes;
        var pos21: Int;
        var pos22: Int;
        var id2: String;
        var out28: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos23: Int;
        var ofString3: haxe.io.Bytes;
        var length2: Int;
        var var334: Int;
        var out29: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos24: Int;
        var out30: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos25: Int;
        var out31: haxe.io.BytesBuffer;
        var pos26: Int;
        var b24: hl.Bytes;
        var pos27: Int;
        var pos28: Int;
        var t2: Float;
        var out32: haxe.io.BytesBuffer;
        var pos29: Int;
        var pos30: Int;
        var bytesAlignBuffer2: hl.Bytes;
        var var386: Single;
        var pos31: Int;
        var out56: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos46: Int;
        var out57: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos47: Int;
        var out58: haxe.io.BytesBuffer;
        var out59: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos48: Int;
        var ofString4: haxe.io.Bytes;
        var length3: Int;
        var var740: Int;
        var out60: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos49: Int;
        var out61: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos50: Int;
        var out62: haxe.io.BytesBuffer;
        var pos51: Int;
        var b44: hl.Bytes;
        var pos52: Int;
        var pos53: Int;
        var get2: Dynamic;
        var var777: Int;
        var out63: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos54: Int;
        var out65: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos56: Int;
        var out66: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos57: Int;
        var out67: haxe.io.BytesBuffer;
        var out69: haxe.io.BytesBuffer;
        var b50: hl.Bytes;
        var pos59: Int;
        var out70: haxe.io.BytesBuffer;
        var b51: hl.Bytes;
        var pos60: Int;
        var out71: haxe.io.BytesBuffer;
        var out81: haxe.io.BytesBuffer;
        var b61: hl.Bytes;
        var pos70: Int;
        var out82: haxe.io.BytesBuffer;
        var b62: hl.Bytes;
        var pos71: Int;
        var out83: haxe.io.BytesBuffer;
        var out84: haxe.io.BytesBuffer;
        var b63: hl.Bytes;
        var pos72: Int;
        var ofString7: haxe.io.Bytes;
        var length4: Int;
        var var1028: Int;
        var out85: haxe.io.BytesBuffer;
        var b64: hl.Bytes;
        var pos73: Int;
        var out86: haxe.io.BytesBuffer;
        var b65: hl.Bytes;
        var pos74: Int;
        var out87: haxe.io.BytesBuffer;
        var pos75: Int;
        var b66: hl.Bytes;
        var pos76: Int;
        var pos77: Int;
        var out117: haxe.io.BytesBuffer;
        var b87: hl.Bytes;
        var pos98: Int;
        var out118: haxe.io.BytesBuffer;
        var b88: hl.Bytes;
        var pos99: Int;
        var out119: haxe.io.BytesBuffer;
        var out121: haxe.io.BytesBuffer;
        var b90: hl.Bytes;
        var pos101: Int;
        var out122: haxe.io.BytesBuffer;
        var b91: hl.Bytes;
        var pos102: Int;
        var out123: haxe.io.BytesBuffer;
        var out131: haxe.io.BytesBuffer;
        var b97: hl.Bytes;
        var pos108: Int;
        var out132: haxe.io.BytesBuffer;
        var b98: hl.Bytes;
        var pos109: Int;
        var out133: haxe.io.BytesBuffer;
        var out134: haxe.io.BytesBuffer;
        var b99: hl.Bytes;
        var pos110: Int;
        var ofString10: haxe.io.Bytes;
        var length5: Int;
        var var1583: Int;
        var out135: haxe.io.BytesBuffer;
        var b100: hl.Bytes;
        var pos111: Int;
        var out136: haxe.io.BytesBuffer;
        var b101: hl.Bytes;
        var pos112: Int;
        var out137: haxe.io.BytesBuffer;
        var pos113: Int;
        var b102: hl.Bytes;
        var pos114: Int;
        var pos115: Int;
        var get3: Dynamic;
        var var1619: Int;
        var out138: haxe.io.BytesBuffer;
        var b103: hl.Bytes;
        var pos116: Int;
        var out139: haxe.io.BytesBuffer;
        var b104: hl.Bytes;
        var pos117: Int;
        var out140: haxe.io.BytesBuffer;
        var pos118: Int;
        var b105: hl.Bytes;
        var pos119: Int;
        var pos120: Int;
        var out142: haxe.io.BytesBuffer;
        var b107: hl.Bytes;
        var pos122: Int;
        var out143: haxe.io.BytesBuffer;
        var b108: hl.Bytes;
        var pos123: Int;
        var out144: haxe.io.BytesBuffer;
        var out146: haxe.io.BytesBuffer;
        var b110: hl.Bytes;
        var pos125: Int;
        var out147: haxe.io.BytesBuffer;
        var b111: hl.Bytes;
        var pos126: Int;
        var out148: haxe.io.BytesBuffer;
        var gameSeed2: Int = this.gameSeed;
        if (gameSeed2 >= 0 && gameSeed2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = gameSeed2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), gameSeed2);
            @:privateAccess out4.pos += 4;
        }
        var mainLevel2: String = this.mainLevel;
        if (mainLevel2 == null) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(mainLevel2, null);
            var var69: Int = ofString2.length + 1;
            if (var69 >= 0 && var69 < 128) {
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b5 = (@:privateAccess out6.b);
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = var69;
            } else {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = 128;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var69);
                @:privateAccess out8.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var uniq2: Int = this.uniq;
        if (uniq2 >= 0 && uniq2 < 128) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = uniq2;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = 128;
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), uniq2);
            @:privateAccess out11.pos += 4;
        }
        var curRunId2: Int = this.curRunId;
        if (curRunId2 >= 0 && curRunId2 < 128) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out12.b);
            var pos9: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos9 + 1;
            b9[pos9] = curRunId2;
        } else {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out13.b);
            var pos10: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos10 + 1;
            b10[pos10] = 128;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), curRunId2);
            @:privateAccess out14.pos += 4;
        }
        var itemPermaId2: Int = this.itemPermaId;
        if (itemPermaId2 >= 0 && itemPermaId2 < 128) {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out15.b);
            var pos11: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos11 + 1;
            b11[pos11] = itemPermaId2;
        } else {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out16.b);
            var pos12: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos12 + 1;
            b12[pos12] = 128;
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                (@:privateAccess out17.__expand(0));
            }
            (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), itemPermaId2);
            @:privateAccess out17.pos += 4;
        }
        __ctx.addKnownRef(this.tierDistribution);
        var var197: Int = (this.stopGameTime ? 1 : 0);
        var out18: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
            (@:privateAccess out18.__expand(0));
        }
        var b13: hl.Bytes = (@:privateAccess out18.b);
        var pos13: Int = (@:privateAccess out18.pos);
        @:privateAccess out18.pos = pos13 + 1;
        b13[pos13] = var197;
        var gameTimeS2: Float = this.gameTimeS;
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
            (@:privateAccess out19.__expand(0));
        }
        if ((@:privateAccess out19.pos) & 3 == 0) {
            (@:privateAccess out19.b).setF32((@:privateAccess out19.pos), gameTimeS2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, gameTimeS2);
            ((@:privateAccess out19.b)).blit((@:privateAccess out19.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out19.pos += 4;
        var gameTimePerLevel2: Array<{ var id: String; var t: Float; }> = cast this.gameTimePerLevel;
        if (gameTimePerLevel2 == null) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out20.b);
            var pos14: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos14 + 1;
            b14[pos14] = 0;
        } else {
            var var240: Int = gameTimePerLevel2.length + 1;
            if (var240 >= 0 && var240 < 128) {
                out21 = __ctx.out;
                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                    (@:privateAccess out21.__expand(0));
                }
                b15 = (@:privateAccess out21.b);
                pos15 = (@:privateAccess out21.pos);
                @:privateAccess out21.pos = pos15 + 1;
                b15[pos15] = var240;
            } else {
                out22 = __ctx.out;
                if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                    (@:privateAccess out22.__expand(0));
                }
                b16 = (@:privateAccess out22.b);
                pos16 = (@:privateAccess out22.pos);
                @:privateAccess out22.pos = pos16 + 1;
                b16[pos16] = 128;
                out23 = __ctx.out;
                if ((@:privateAccess out23.size) < (@:privateAccess out23.pos) + 4) {
                    (@:privateAccess out23.__expand(0));
                }
                (@:privateAccess out23.b).setI32((@:privateAccess out23.pos), var240);
                @:privateAccess out23.pos += 4;
            }
            for (var21 in gameTimePerLevel2) {
                if (var21 == null) {
                    out24 = __ctx.out;
                    if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                        (@:privateAccess out24.__expand(0));
                    }
                    b17 = (@:privateAccess out24.b);
                    pos17 = (@:privateAccess out24.pos);
                    @:privateAccess out24.pos = pos17 + 1;
                    b17[pos17] = 0;
                } else {
                    var283 = 0;
                    if (var21.id != null) {
                        var283 = var283 | 1;
                    }
                    var288 = var283 + 1;
                    if (var283 + 1 >= 0 && var283 + 1 < 128) {
                        out25 = __ctx.out;
                        if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                            (@:privateAccess out25.__expand(0));
                        }
                        b18 = (@:privateAccess out25.b);
                        pos18 = (@:privateAccess out25.pos);
                        @:privateAccess out25.pos = pos18 + 1;
                        b18[pos18] = var288;
                    } else {
                        out26 = __ctx.out;
                        if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                            (@:privateAccess out26.__expand(0));
                        }
                        b19 = (@:privateAccess out26.b);
                        pos19 = (@:privateAccess out26.pos);
                        @:privateAccess out26.pos = pos19 + 1;
                        b19[pos19] = 128;
                        out27 = __ctx.out;
                        pos20 = (@:privateAccess out27.pos);
                        if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
                            (@:privateAccess out27.__expand(0));
                        }
                        b20 = (@:privateAccess out27.b);
                        pos21 = (@:privateAccess out27.pos);
                        b20.setI32((@:privateAccess out27.pos), var288);
                        pos22 = (@:privateAccess out27.pos);
                        @:privateAccess out27.pos += 4;
                    }
                    if (var283 & 1 != 0) {
                        id2 = var21.id;
                        if (id2 == null) {
                            out28 = __ctx.out;
                            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                                (@:privateAccess out28.__expand(0));
                            }
                            b21 = (@:privateAccess out28.b);
                            pos23 = (@:privateAccess out28.pos);
                            @:privateAccess out28.pos = pos23 + 1;
                            b21[pos23] = 0;
                        } else {
                            ofString3 = haxe.io.Bytes.ofString(id2, null);
                            length2 = ofString3.length;
                            var334 = ofString3.length + 1;
                            if (var334 >= 0 && var334 < 128) {
                                out29 = __ctx.out;
                                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                                    (@:privateAccess out29.__expand(0));
                                }
                                b22 = (@:privateAccess out29.b);
                                pos24 = (@:privateAccess out29.pos);
                                @:privateAccess out29.pos = pos24 + 1;
                                b22[pos24] = var334;
                            } else {
                                out30 = __ctx.out;
                                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                                    (@:privateAccess out30.__expand(0));
                                }
                                b23 = (@:privateAccess out30.b);
                                pos25 = (@:privateAccess out30.pos);
                                @:privateAccess out30.pos = pos25 + 1;
                                b23[pos25] = 128;
                                out31 = __ctx.out;
                                pos26 = (@:privateAccess out31.pos);
                                if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                                    (@:privateAccess out31.__expand(0));
                                }
                                b24 = (@:privateAccess out31.b);
                                pos27 = (@:privateAccess out31.pos);
                                b24.setI32((@:privateAccess out31.pos), var334);
                                pos28 = (@:privateAccess out31.pos);
                                @:privateAccess out31.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                        }
                    }
                    t2 = var21.t;
                    out32 = __ctx.out;
                    pos29 = (@:privateAccess out32.pos);
                    if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
                        (@:privateAccess out32.__expand(0));
                    }
                    pos30 = (@:privateAccess out32.pos);
                    if ((@:privateAccess out32.pos) & 3 == 0) {
                        (@:privateAccess out32.b).setF32((@:privateAccess out32.pos), t2);
                    } else {
                        bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        var386 = t2;
                        bytesAlignBuffer2.setF32(0, var386);
                        ((@:privateAccess out32.b)).blit((@:privateAccess out32.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    pos31 = (@:privateAccess out32.pos);
                    @:privateAccess out32.pos += 4;
                }
            }
        }
        var money2: Int = this.money;
        if (money2 >= 0 && money2 < 128) {
            var out33: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                (@:privateAccess out33.__expand(0));
            }
            var b25: hl.Bytes = (@:privateAccess out33.b);
            var pos32: Int = (@:privateAccess out33.pos);
            @:privateAccess out33.pos = pos32 + 1;
            b25[pos32] = money2;
        } else {
            var out34: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                (@:privateAccess out34.__expand(0));
            }
            var b26: hl.Bytes = (@:privateAccess out34.b);
            var pos33: Int = (@:privateAccess out34.pos);
            @:privateAccess out34.pos = pos33 + 1;
            b26[pos33] = 128;
            var out35: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out35.size) < (@:privateAccess out35.pos) + 4) {
                (@:privateAccess out35.__expand(0));
            }
            (@:privateAccess out35.b).setI32((@:privateAccess out35.pos), money2);
            @:privateAccess out35.pos += 4;
        }
        var heroInfection2: Float = this.heroInfection;
        var out36: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out36.size) < (@:privateAccess out36.pos) + 4) {
            (@:privateAccess out36.__expand(0));
        }
        if ((@:privateAccess out36.pos) & 3 == 0) {
            (@:privateAccess out36.b).setF32((@:privateAccess out36.pos), heroInfection2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, heroInfection2);
            ((@:privateAccess out36.b)).blit((@:privateAccess out36.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out36.pos += 4;
        var infectionTier2: Int = this.infectionTier;
        if (infectionTier2 >= 0 && infectionTier2 < 128) {
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                (@:privateAccess out37.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out37.b);
            var pos34: Int = (@:privateAccess out37.pos);
            @:privateAccess out37.pos = pos34 + 1;
            b27[pos34] = infectionTier2;
        } else {
            var out38: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                (@:privateAccess out38.__expand(0));
            }
            var b28: hl.Bytes = (@:privateAccess out38.b);
            var pos35: Int = (@:privateAccess out38.pos);
            @:privateAccess out38.pos = pos35 + 1;
            b28[pos35] = 128;
            var out39: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out39.size) < (@:privateAccess out39.pos) + 4) {
                (@:privateAccess out39.__expand(0));
            }
            (@:privateAccess out39.b).setI32((@:privateAccess out39.pos), infectionTier2);
            @:privateAccess out39.pos += 4;
        }
        var legendaryMobBonus2: Float = this.legendaryMobBonus;
        var out40: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out40.size) < (@:privateAccess out40.pos) + 4) {
            (@:privateAccess out40.__expand(0));
        }
        if ((@:privateAccess out40.pos) & 3 == 0) {
            (@:privateAccess out40.b).setF32((@:privateAccess out40.pos), legendaryMobBonus2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, legendaryMobBonus2);
            ((@:privateAccess out40.b)).blit((@:privateAccess out40.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out40.pos += 4;
        var legendaryAltarBonus2: Float = this.legendaryAltarBonus;
        var out41: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out41.size) < (@:privateAccess out41.pos) + 4) {
            (@:privateAccess out41.__expand(0));
        }
        if ((@:privateAccess out41.pos) & 3 == 0) {
            (@:privateAccess out41.b).setF32((@:privateAccess out41.pos), legendaryAltarBonus2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, legendaryAltarBonus2);
            ((@:privateAccess out41.b)).blit((@:privateAccess out41.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out41.pos += 4;
        var trapHitCount2: Int = this.trapHitCount;
        if (trapHitCount2 >= 0 && trapHitCount2 < 128) {
            var out42: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                (@:privateAccess out42.__expand(0));
            }
            var b29: hl.Bytes = (@:privateAccess out42.b);
            var pos36: Int = (@:privateAccess out42.pos);
            @:privateAccess out42.pos = pos36 + 1;
            b29[pos36] = trapHitCount2;
        } else {
            var out43: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                (@:privateAccess out43.__expand(0));
            }
            var b30: hl.Bytes = (@:privateAccess out43.b);
            var pos37: Int = (@:privateAccess out43.pos);
            @:privateAccess out43.pos = pos37 + 1;
            b30[pos37] = 128;
            var out44: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out44.size) < (@:privateAccess out44.pos) + 4) {
                (@:privateAccess out44.__expand(0));
            }
            (@:privateAccess out44.b).setI32((@:privateAccess out44.pos), trapHitCount2);
            @:privateAccess out44.pos += 4;
        }
        var killCount2: Int = this.killCount;
        if (killCount2 >= 0 && killCount2 < 128) {
            var out45: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                (@:privateAccess out45.__expand(0));
            }
            var b31: hl.Bytes = (@:privateAccess out45.b);
            var pos38: Int = (@:privateAccess out45.pos);
            @:privateAccess out45.pos = pos38 + 1;
            b31[pos38] = killCount2;
        } else {
            var out46: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                (@:privateAccess out46.__expand(0));
            }
            var b32: hl.Bytes = (@:privateAccess out46.b);
            var pos39: Int = (@:privateAccess out46.pos);
            @:privateAccess out46.pos = pos39 + 1;
            b32[pos39] = 128;
            var out47: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                (@:privateAccess out47.__expand(0));
            }
            (@:privateAccess out47.b).setI32((@:privateAccess out47.pos), killCount2);
            @:privateAccess out47.pos += 4;
        }
        var maxKillCount2: Int = this.maxKillCount;
        if (maxKillCount2 >= 0 && maxKillCount2 < 128) {
            var out48: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                (@:privateAccess out48.__expand(0));
            }
            var b33: hl.Bytes = (@:privateAccess out48.b);
            var pos40: Int = (@:privateAccess out48.pos);
            @:privateAccess out48.pos = pos40 + 1;
            b33[pos40] = maxKillCount2;
        } else {
            var out49: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                (@:privateAccess out49.__expand(0));
            }
            var b34: hl.Bytes = (@:privateAccess out49.b);
            var pos41: Int = (@:privateAccess out49.pos);
            @:privateAccess out49.pos = pos41 + 1;
            b34[pos41] = 128;
            var out50: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out50.size) < (@:privateAccess out50.pos) + 4) {
                (@:privateAccess out50.__expand(0));
            }
            (@:privateAccess out50.b).setI32((@:privateAccess out50.pos), maxKillCount2);
            @:privateAccess out50.pos += 4;
        }
        var corruptedHealingKillCount2: Int = this.corruptedHealingKillCount;
        if (corruptedHealingKillCount2 >= 0 && corruptedHealingKillCount2 < 128) {
            var out51: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                (@:privateAccess out51.__expand(0));
            }
            var b35: hl.Bytes = (@:privateAccess out51.b);
            var pos42: Int = (@:privateAccess out51.pos);
            @:privateAccess out51.pos = pos42 + 1;
            b35[pos42] = corruptedHealingKillCount2;
        } else {
            var out52: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                (@:privateAccess out52.__expand(0));
            }
            var b36: hl.Bytes = (@:privateAccess out52.b);
            var pos43: Int = (@:privateAccess out52.pos);
            @:privateAccess out52.pos = pos43 + 1;
            b36[pos43] = 128;
            var out53: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out53.size) < (@:privateAccess out53.pos) + 4) {
                (@:privateAccess out53.__expand(0));
            }
            (@:privateAccess out53.b).setI32((@:privateAccess out53.pos), corruptedHealingKillCount2);
            @:privateAccess out53.pos += 4;
        }
        var var664: Int = (this.twitchNewVoteSystem ? 1 : 0);
        var out54: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
            (@:privateAccess out54.__expand(0));
        }
        var b37: hl.Bytes = (@:privateAccess out54.b);
        var pos44: Int = (@:privateAccess out54.pos);
        @:privateAccess out54.pos = pos44 + 1;
        b37[pos44] = var664;
        var twitchBans2: haxe.ds.StringMap<Dynamic> = this.twitchBans;
        if (twitchBans2 == null) {
            var out55: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                (@:privateAccess out55.__expand(0));
            }
            var b38: hl.Bytes = (@:privateAccess out55.b);
            var pos45: Int = (@:privateAccess out55.pos);
            @:privateAccess out55.pos = pos45 + 1;
            b38[pos45] = 0;
        } else {
            var var684: Array<String> = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = twitchBans2.keys();
            while (keys2.hasNext()) {
                var684.push(keys2.next());
            }
            var var690: Int = var684.length + 1;
            if (var690 >= 0 && var690 < 128) {
                out56 = __ctx.out;
                if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                    (@:privateAccess out56.__expand(0));
                }
                b39 = (@:privateAccess out56.b);
                pos46 = (@:privateAccess out56.pos);
                @:privateAccess out56.pos = pos46 + 1;
                b39[pos46] = var690;
            } else {
                out57 = __ctx.out;
                if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                    (@:privateAccess out57.__expand(0));
                }
                b40 = (@:privateAccess out57.b);
                pos47 = (@:privateAccess out57.pos);
                @:privateAccess out57.pos = pos47 + 1;
                b40[pos47] = 128;
                out58 = __ctx.out;
                if ((@:privateAccess out58.size) < (@:privateAccess out58.pos) + 4) {
                    (@:privateAccess out58.__expand(0));
                }
                (@:privateAccess out58.b).setI32((@:privateAccess out58.pos), var690);
                @:privateAccess out58.pos += 4;
            }
            for (var724 in var684) {
                if (var724 == null) {
                    out59 = __ctx.out;
                    if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                        (@:privateAccess out59.__expand(0));
                    }
                    b41 = (@:privateAccess out59.b);
                    pos48 = (@:privateAccess out59.pos);
                    @:privateAccess out59.pos = pos48 + 1;
                    b41[pos48] = 0;
                } else {
                    ofString4 = haxe.io.Bytes.ofString(var724, null);
                    length3 = ofString4.length;
                    var740 = ofString4.length + 1;
                    if (var740 >= 0 && var740 < 128) {
                        out60 = __ctx.out;
                        if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                            (@:privateAccess out60.__expand(0));
                        }
                        b42 = (@:privateAccess out60.b);
                        pos49 = (@:privateAccess out60.pos);
                        @:privateAccess out60.pos = pos49 + 1;
                        b42[pos49] = var740;
                    } else {
                        out61 = __ctx.out;
                        if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                            (@:privateAccess out61.__expand(0));
                        }
                        b43 = (@:privateAccess out61.b);
                        pos50 = (@:privateAccess out61.pos);
                        @:privateAccess out61.pos = pos50 + 1;
                        b43[pos50] = 128;
                        out62 = __ctx.out;
                        pos51 = (@:privateAccess out62.pos);
                        if ((@:privateAccess out62.size) < (@:privateAccess out62.pos) + 4) {
                            (@:privateAccess out62.__expand(0));
                        }
                        b44 = (@:privateAccess out62.b);
                        pos52 = (@:privateAccess out62.pos);
                        b44.setI32((@:privateAccess out62.pos), var740);
                        pos53 = (@:privateAccess out62.pos);
                        @:privateAccess out62.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                }
                get2 = twitchBans2.get(var724);
                var777 = (cast(get2, Bool) ? 1 : 0);
                out63 = __ctx.out;
                if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                    (@:privateAccess out63.__expand(0));
                }
                b45 = (@:privateAccess out63.b);
                pos54 = (@:privateAccess out63.pos);
                @:privateAccess out63.pos = pos54 + 1;
                b45[pos54] = var777;
            }
        }
        var twitchBossUser2: String = this.twitchBossUser;
        if (twitchBossUser2 == null) {
            var out64: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                (@:privateAccess out64.__expand(0));
            }
            var b46: hl.Bytes = (@:privateAccess out64.b);
            var pos55: Int = (@:privateAccess out64.pos);
            @:privateAccess out64.pos = pos55 + 1;
            b46[pos55] = 0;
        } else {
            var ofString5: haxe.io.Bytes = haxe.io.Bytes.ofString(twitchBossUser2, null);
            var var800: Int = ofString5.length + 1;
            if (var800 >= 0 && var800 < 128) {
                out65 = __ctx.out;
                if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                    (@:privateAccess out65.__expand(0));
                }
                b47 = (@:privateAccess out65.b);
                pos56 = (@:privateAccess out65.pos);
                @:privateAccess out65.pos = pos56 + 1;
                b47[pos56] = var800;
            } else {
                out66 = __ctx.out;
                if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
                    (@:privateAccess out66.__expand(0));
                }
                b48 = (@:privateAccess out66.b);
                pos57 = (@:privateAccess out66.pos);
                @:privateAccess out66.pos = pos57 + 1;
                b48[pos57] = 128;
                out67 = __ctx.out;
                if ((@:privateAccess out67.size) < (@:privateAccess out67.pos) + 4) {
                    (@:privateAccess out67.__expand(0));
                }
                (@:privateAccess out67.b).setI32((@:privateAccess out67.pos), var800);
                @:privateAccess out67.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
        }
        var twitchBossDisplayName2: String = this.twitchBossDisplayName;
        if (twitchBossDisplayName2 == null) {
            var out68: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                (@:privateAccess out68.__expand(0));
            }
            var b49: hl.Bytes = (@:privateAccess out68.b);
            var pos58: Int = (@:privateAccess out68.pos);
            @:privateAccess out68.pos = pos58 + 1;
            b49[pos58] = 0;
        } else {
            var ofString6: haxe.io.Bytes = haxe.io.Bytes.ofString(twitchBossDisplayName2, null);
            var var849: Int = ofString6.length + 1;
            if (var849 >= 0 && var849 < 128) {
                out69 = __ctx.out;
                if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                    (@:privateAccess out69.__expand(0));
                }
                b50 = (@:privateAccess out69.b);
                pos59 = (@:privateAccess out69.pos);
                @:privateAccess out69.pos = pos59 + 1;
                b50[pos59] = var849;
            } else {
                out70 = __ctx.out;
                if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                    (@:privateAccess out70.__expand(0));
                }
                b51 = (@:privateAccess out70.b);
                pos60 = (@:privateAccess out70.pos);
                @:privateAccess out70.pos = pos60 + 1;
                b51[pos60] = 128;
                out71 = __ctx.out;
                if ((@:privateAccess out71.size) < (@:privateAccess out71.pos) + 4) {
                    (@:privateAccess out71.__expand(0));
                }
                (@:privateAccess out71.b).setI32((@:privateAccess out71.pos), var849);
                @:privateAccess out71.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
        }
        var var885: Int = (this.twitchChicken ? 1 : 0);
        var out72: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
            (@:privateAccess out72.__expand(0));
        }
        var b52: hl.Bytes = (@:privateAccess out72.b);
        var pos61: Int = (@:privateAccess out72.pos);
        @:privateAccess out72.pos = pos61 + 1;
        b52[pos61] = var885;
        var var895: Int = (this.twitchLevelsMods ? 1 : 0);
        var out73: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
            (@:privateAccess out73.__expand(0));
        }
        var b53: hl.Bytes = (@:privateAccess out73.b);
        var pos62: Int = (@:privateAccess out73.pos);
        @:privateAccess out73.pos = pos62 + 1;
        b53[pos62] = var895;
        var var905: Int = (this.twitchCommunityScroll ? 1 : 0);
        var out74: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
            (@:privateAccess out74.__expand(0));
        }
        var b54: hl.Bytes = (@:privateAccess out74.b);
        var pos63: Int = (@:privateAccess out74.pos);
        @:privateAccess out74.pos = pos63 + 1;
        b54[pos63] = var905;
        var var915: Int = (this.twitchChest ? 1 : 0);
        var out75: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
            (@:privateAccess out75.__expand(0));
        }
        var b55: hl.Bytes = (@:privateAccess out75.b);
        var pos64: Int = (@:privateAccess out75.pos);
        @:privateAccess out75.pos = pos64 + 1;
        b55[pos64] = var915;
        var var925: Int = (this.twitchTalismanAffix ? 1 : 0);
        var out76: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
            (@:privateAccess out76.__expand(0));
        }
        var b56: hl.Bytes = (@:privateAccess out76.b);
        var pos65: Int = (@:privateAccess out76.pos);
        @:privateAccess out76.pos = pos65 + 1;
        b56[pos65] = var925;
        var var935: Int = (this.twitchBoss ? 1 : 0);
        var out77: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
            (@:privateAccess out77.__expand(0));
        }
        var b57: hl.Bytes = (@:privateAccess out77.b);
        var pos66: Int = (@:privateAccess out77.pos);
        @:privateAccess out77.pos = pos66 + 1;
        b57[pos66] = var935;
        var var945: Int = (this._twitchMode ? 1 : 0);
        var out78: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
            (@:privateAccess out78.__expand(0));
        }
        var b58: hl.Bytes = (@:privateAccess out78.b);
        var pos67: Int = (@:privateAccess out78.pos);
        @:privateAccess out78.pos = pos67 + 1;
        b58[pos67] = var945;
        var var955: Int = (this.isCustom ? 1 : 0);
        var out79: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
            (@:privateAccess out79.__expand(0));
        }
        var b59: hl.Bytes = (@:privateAccess out79.b);
        var pos68: Int = (@:privateAccess out79.pos);
        @:privateAccess out79.pos = pos68 + 1;
        b59[pos68] = var955;
        __ctx.addKnownRef(this.cgData);
        __ctx.addKnownRef(this.inventory);
        var blueprints2: Array<String> = cast this.blueprints;
        if (blueprints2 == null) {
            var out80: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                (@:privateAccess out80.__expand(0));
            }
            var b60: hl.Bytes = (@:privateAccess out80.b);
            var pos69: Int = (@:privateAccess out80.pos);
            @:privateAccess out80.pos = pos69 + 1;
            b60[pos69] = 0;
        } else {
            var var978: Int = blueprints2.length + 1;
            if (var978 >= 0 && var978 < 128) {
                out81 = __ctx.out;
                if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                    (@:privateAccess out81.__expand(0));
                }
                b61 = (@:privateAccess out81.b);
                pos70 = (@:privateAccess out81.pos);
                @:privateAccess out81.pos = pos70 + 1;
                b61[pos70] = var978;
            } else {
                out82 = __ctx.out;
                if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                    (@:privateAccess out82.__expand(0));
                }
                b62 = (@:privateAccess out82.b);
                pos71 = (@:privateAccess out82.pos);
                @:privateAccess out82.pos = pos71 + 1;
                b62[pos71] = 128;
                out83 = __ctx.out;
                if ((@:privateAccess out83.size) < (@:privateAccess out83.pos) + 4) {
                    (@:privateAccess out83.__expand(0));
                }
                (@:privateAccess out83.b).setI32((@:privateAccess out83.pos), var978);
                @:privateAccess out83.pos += 4;
            }
            for (var1012 in blueprints2) {
                if (var1012 == null) {
                    out84 = __ctx.out;
                    if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                        (@:privateAccess out84.__expand(0));
                    }
                    b63 = (@:privateAccess out84.b);
                    pos72 = (@:privateAccess out84.pos);
                    @:privateAccess out84.pos = pos72 + 1;
                    b63[pos72] = 0;
                } else {
                    ofString7 = haxe.io.Bytes.ofString(var1012, null);
                    length4 = ofString7.length;
                    var1028 = ofString7.length + 1;
                    if (var1028 >= 0 && var1028 < 128) {
                        out85 = __ctx.out;
                        if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                            (@:privateAccess out85.__expand(0));
                        }
                        b64 = (@:privateAccess out85.b);
                        pos73 = (@:privateAccess out85.pos);
                        @:privateAccess out85.pos = pos73 + 1;
                        b64[pos73] = var1028;
                    } else {
                        out86 = __ctx.out;
                        if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                            (@:privateAccess out86.__expand(0));
                        }
                        b65 = (@:privateAccess out86.b);
                        pos74 = (@:privateAccess out86.pos);
                        @:privateAccess out86.pos = pos74 + 1;
                        b65[pos74] = 128;
                        out87 = __ctx.out;
                        pos75 = (@:privateAccess out87.pos);
                        if ((@:privateAccess out87.size) < (@:privateAccess out87.pos) + 4) {
                            (@:privateAccess out87.__expand(0));
                        }
                        b66 = (@:privateAccess out87.b);
                        pos76 = (@:privateAccess out87.pos);
                        b66.setI32((@:privateAccess out87.pos), var1028);
                        pos77 = (@:privateAccess out87.pos);
                        @:privateAccess out87.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                }
            }
        }
        var cells2: Int = this.cells;
        if (cells2 >= 0 && cells2 < 128) {
            var out88: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out88.pos) == (@:privateAccess out88.size)) {
                (@:privateAccess out88.__expand(0));
            }
            var b67: hl.Bytes = (@:privateAccess out88.b);
            var pos78: Int = (@:privateAccess out88.pos);
            @:privateAccess out88.pos = pos78 + 1;
            b67[pos78] = cells2;
        } else {
            var out89: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                (@:privateAccess out89.__expand(0));
            }
            var b68: hl.Bytes = (@:privateAccess out89.b);
            var pos79: Int = (@:privateAccess out89.pos);
            @:privateAccess out89.pos = pos79 + 1;
            b68[pos79] = 128;
            var out90: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out90.size) < (@:privateAccess out90.pos) + 4) {
                (@:privateAccess out90.__expand(0));
            }
            (@:privateAccess out90.b).setI32((@:privateAccess out90.pos), cells2);
            @:privateAccess out90.pos += 4;
        }
        var healings2: Int = this.healings;
        if (healings2 >= 0 && healings2 < 128) {
            var out91: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                (@:privateAccess out91.__expand(0));
            }
            var b69: hl.Bytes = (@:privateAccess out91.b);
            var pos80: Int = (@:privateAccess out91.pos);
            @:privateAccess out91.pos = pos80 + 1;
            b69[pos80] = healings2;
        } else {
            var out92: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                (@:privateAccess out92.__expand(0));
            }
            var b70: hl.Bytes = (@:privateAccess out92.b);
            var pos81: Int = (@:privateAccess out92.pos);
            @:privateAccess out92.pos = pos81 + 1;
            b70[pos81] = 128;
            var out93: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out93.size) < (@:privateAccess out93.pos) + 4) {
                (@:privateAccess out93.__expand(0));
            }
            (@:privateAccess out93.b).setI32((@:privateAccess out93.pos), healings2);
            @:privateAccess out93.pos += 4;
        }
        var life2: Int = this.life;
        if (life2 >= 0 && life2 < 128) {
            var out94: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out94.pos) == (@:privateAccess out94.size)) {
                (@:privateAccess out94.__expand(0));
            }
            var b71: hl.Bytes = (@:privateAccess out94.b);
            var pos82: Int = (@:privateAccess out94.pos);
            @:privateAccess out94.pos = pos82 + 1;
            b71[pos82] = life2;
        } else {
            var out95: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                (@:privateAccess out95.__expand(0));
            }
            var b72: hl.Bytes = (@:privateAccess out95.b);
            var pos83: Int = (@:privateAccess out95.pos);
            @:privateAccess out95.pos = pos83 + 1;
            b72[pos83] = 128;
            var out96: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out96.size) < (@:privateAccess out96.pos) + 4) {
                (@:privateAccess out96.__expand(0));
            }
            (@:privateAccess out96.b).setI32((@:privateAccess out96.pos), life2);
            @:privateAccess out96.pos += 4;
        }
        var maxLife2: Int = this.maxLife;
        if (maxLife2 >= 0 && maxLife2 < 128) {
            var out97: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out97.pos) == (@:privateAccess out97.size)) {
                (@:privateAccess out97.__expand(0));
            }
            var b73: hl.Bytes = (@:privateAccess out97.b);
            var pos84: Int = (@:privateAccess out97.pos);
            @:privateAccess out97.pos = pos84 + 1;
            b73[pos84] = maxLife2;
        } else {
            var out98: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                (@:privateAccess out98.__expand(0));
            }
            var b74: hl.Bytes = (@:privateAccess out98.b);
            var pos85: Int = (@:privateAccess out98.pos);
            @:privateAccess out98.pos = pos85 + 1;
            b74[pos85] = 128;
            var out99: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out99.size) < (@:privateAccess out99.pos) + 4) {
                (@:privateAccess out99.__expand(0));
            }
            (@:privateAccess out99.b).setI32((@:privateAccess out99.pos), maxLife2);
            @:privateAccess out99.pos += 4;
        }
        var tacticTier2: Int = this.tacticTier;
        if (tacticTier2 >= 0 && tacticTier2 < 128) {
            var out100: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out100.pos) == (@:privateAccess out100.size)) {
                (@:privateAccess out100.__expand(0));
            }
            var b75: hl.Bytes = (@:privateAccess out100.b);
            var pos86: Int = (@:privateAccess out100.pos);
            @:privateAccess out100.pos = pos86 + 1;
            b75[pos86] = tacticTier2;
        } else {
            var out101: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                (@:privateAccess out101.__expand(0));
            }
            var b76: hl.Bytes = (@:privateAccess out101.b);
            var pos87: Int = (@:privateAccess out101.pos);
            @:privateAccess out101.pos = pos87 + 1;
            b76[pos87] = 128;
            var out102: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out102.size) < (@:privateAccess out102.pos) + 4) {
                (@:privateAccess out102.__expand(0));
            }
            (@:privateAccess out102.b).setI32((@:privateAccess out102.pos), tacticTier2);
            @:privateAccess out102.pos += 4;
        }
        var brutalityTier2: Int = this.brutalityTier;
        if (brutalityTier2 >= 0 && brutalityTier2 < 128) {
            var out103: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out103.pos) == (@:privateAccess out103.size)) {
                (@:privateAccess out103.__expand(0));
            }
            var b77: hl.Bytes = (@:privateAccess out103.b);
            var pos88: Int = (@:privateAccess out103.pos);
            @:privateAccess out103.pos = pos88 + 1;
            b77[pos88] = brutalityTier2;
        } else {
            var out104: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out104.pos) == (@:privateAccess out104.size)) {
                (@:privateAccess out104.__expand(0));
            }
            var b78: hl.Bytes = (@:privateAccess out104.b);
            var pos89: Int = (@:privateAccess out104.pos);
            @:privateAccess out104.pos = pos89 + 1;
            b78[pos89] = 128;
            var out105: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out105.size) < (@:privateAccess out105.pos) + 4) {
                (@:privateAccess out105.__expand(0));
            }
            (@:privateAccess out105.b).setI32((@:privateAccess out105.pos), brutalityTier2);
            @:privateAccess out105.pos += 4;
        }
        var survivalTier2: Int = this.survivalTier;
        if (survivalTier2 >= 0 && survivalTier2 < 128) {
            var out106: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
                (@:privateAccess out106.__expand(0));
            }
            var b79: hl.Bytes = (@:privateAccess out106.b);
            var pos90: Int = (@:privateAccess out106.pos);
            @:privateAccess out106.pos = pos90 + 1;
            b79[pos90] = survivalTier2;
        } else {
            var out107: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out107.pos) == (@:privateAccess out107.size)) {
                (@:privateAccess out107.__expand(0));
            }
            var b80: hl.Bytes = (@:privateAccess out107.b);
            var pos91: Int = (@:privateAccess out107.pos);
            @:privateAccess out107.pos = pos91 + 1;
            b80[pos91] = 128;
            var out108: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out108.size) < (@:privateAccess out108.pos) + 4) {
                (@:privateAccess out108.__expand(0));
            }
            (@:privateAccess out108.b).setI32((@:privateAccess out108.pos), survivalTier2);
            @:privateAccess out108.pos += 4;
        }
        var curseCounter2: Int = this.curseCounter;
        if (curseCounter2 >= 0 && curseCounter2 < 128) {
            var out109: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                (@:privateAccess out109.__expand(0));
            }
            var b81: hl.Bytes = (@:privateAccess out109.b);
            var pos92: Int = (@:privateAccess out109.pos);
            @:privateAccess out109.pos = pos92 + 1;
            b81[pos92] = curseCounter2;
        } else {
            var out110: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                (@:privateAccess out110.__expand(0));
            }
            var b82: hl.Bytes = (@:privateAccess out110.b);
            var pos93: Int = (@:privateAccess out110.pos);
            @:privateAccess out110.pos = pos93 + 1;
            b82[pos93] = 128;
            var out111: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out111.size) < (@:privateAccess out111.pos) + 4) {
                (@:privateAccess out111.__expand(0));
            }
            (@:privateAccess out111.b).setI32((@:privateAccess out111.pos), curseCounter2);
            @:privateAccess out111.pos += 4;
        }
        var debt2: Int = this.debt;
        if (debt2 >= 0 && debt2 < 128) {
            var out112: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                (@:privateAccess out112.__expand(0));
            }
            var b83: hl.Bytes = (@:privateAccess out112.b);
            var pos94: Int = (@:privateAccess out112.pos);
            @:privateAccess out112.pos = pos94 + 1;
            b83[pos94] = debt2;
        } else {
            var out113: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                (@:privateAccess out113.__expand(0));
            }
            var b84: hl.Bytes = (@:privateAccess out113.b);
            var pos95: Int = (@:privateAccess out113.pos);
            @:privateAccess out113.pos = pos95 + 1;
            b84[pos95] = 128;
            var out114: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out114.size) < (@:privateAccess out114.pos) + 4) {
                (@:privateAccess out114.__expand(0));
            }
            (@:privateAccess out114.b).setI32((@:privateAccess out114.pos), debt2);
            @:privateAccess out114.pos += 4;
        }
        var var1343: Int = (this.hasBankAppeared ? 1 : 0);
        var out115: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
            (@:privateAccess out115.__expand(0));
        }
        var b85: hl.Bytes = (@:privateAccess out115.b);
        var pos96: Int = (@:privateAccess out115.pos);
        @:privateAccess out115.pos = pos96 + 1;
        b85[pos96] = var1343;
        var bankEntranceLevel2: String = this.bankEntranceLevel;
        if (bankEntranceLevel2 == null) {
            var out116: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                (@:privateAccess out116.__expand(0));
            }
            var b86: hl.Bytes = (@:privateAccess out116.b);
            var pos97: Int = (@:privateAccess out116.pos);
            @:privateAccess out116.pos = pos97 + 1;
            b86[pos97] = 0;
        } else {
            var ofString8: haxe.io.Bytes = haxe.io.Bytes.ofString(bankEntranceLevel2, null);
            var var1366: Int = ofString8.length + 1;
            if (var1366 >= 0 && var1366 < 128) {
                out117 = __ctx.out;
                if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                    (@:privateAccess out117.__expand(0));
                }
                b87 = (@:privateAccess out117.b);
                pos98 = (@:privateAccess out117.pos);
                @:privateAccess out117.pos = pos98 + 1;
                b87[pos98] = var1366;
            } else {
                out118 = __ctx.out;
                if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                    (@:privateAccess out118.__expand(0));
                }
                b88 = (@:privateAccess out118.b);
                pos99 = (@:privateAccess out118.pos);
                @:privateAccess out118.pos = pos99 + 1;
                b88[pos99] = 128;
                out119 = __ctx.out;
                if ((@:privateAccess out119.size) < (@:privateAccess out119.pos) + 4) {
                    (@:privateAccess out119.__expand(0));
                }
                (@:privateAccess out119.b).setI32((@:privateAccess out119.pos), var1366);
                @:privateAccess out119.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
        }
        var bankReplacedLevel2: String = this.bankReplacedLevel;
        if (bankReplacedLevel2 == null) {
            var out120: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                (@:privateAccess out120.__expand(0));
            }
            var b89: hl.Bytes = (@:privateAccess out120.b);
            var pos100: Int = (@:privateAccess out120.pos);
            @:privateAccess out120.pos = pos100 + 1;
            b89[pos100] = 0;
        } else {
            var ofString9: haxe.io.Bytes = haxe.io.Bytes.ofString(bankReplacedLevel2, null);
            var var1415: Int = ofString9.length + 1;
            if (var1415 >= 0 && var1415 < 128) {
                out121 = __ctx.out;
                if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                    (@:privateAccess out121.__expand(0));
                }
                b90 = (@:privateAccess out121.b);
                pos101 = (@:privateAccess out121.pos);
                @:privateAccess out121.pos = pos101 + 1;
                b90[pos101] = var1415;
            } else {
                out122 = __ctx.out;
                if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                    (@:privateAccess out122.__expand(0));
                }
                b91 = (@:privateAccess out122.b);
                pos102 = (@:privateAccess out122.pos);
                @:privateAccess out122.pos = pos102 + 1;
                b91[pos102] = 128;
                out123 = __ctx.out;
                if ((@:privateAccess out123.size) < (@:privateAccess out123.pos) + 4) {
                    (@:privateAccess out123.__expand(0));
                }
                (@:privateAccess out123.b).setI32((@:privateAccess out123.pos), var1415);
                @:privateAccess out123.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
        }
        var continueCount2: Int = this.continueCount;
        if (continueCount2 >= 0 && continueCount2 < 128) {
            var out124: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
                (@:privateAccess out124.__expand(0));
            }
            var b92: hl.Bytes = (@:privateAccess out124.b);
            var pos103: Int = (@:privateAccess out124.pos);
            @:privateAccess out124.pos = pos103 + 1;
            b92[pos103] = continueCount2;
        } else {
            var out125: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                (@:privateAccess out125.__expand(0));
            }
            var b93: hl.Bytes = (@:privateAccess out125.b);
            var pos104: Int = (@:privateAccess out125.pos);
            @:privateAccess out125.pos = pos104 + 1;
            b93[pos104] = 128;
            var out126: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out126.size) < (@:privateAccess out126.pos) + 4) {
                (@:privateAccess out126.__expand(0));
            }
            (@:privateAccess out126.b).setI32((@:privateAccess out126.pos), continueCount2);
            @:privateAccess out126.pos += 4;
        }
        var perkResetCount2: Int = this.perkResetCount;
        if (perkResetCount2 >= 0 && perkResetCount2 < 128) {
            var out127: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out127.pos) == (@:privateAccess out127.size)) {
                (@:privateAccess out127.__expand(0));
            }
            var b94: hl.Bytes = (@:privateAccess out127.b);
            var pos105: Int = (@:privateAccess out127.pos);
            @:privateAccess out127.pos = pos105 + 1;
            b94[pos105] = perkResetCount2;
        } else {
            var out128: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                (@:privateAccess out128.__expand(0));
            }
            var b95: hl.Bytes = (@:privateAccess out128.b);
            var pos106: Int = (@:privateAccess out128.pos);
            @:privateAccess out128.pos = pos106 + 1;
            b95[pos106] = 128;
            var out129: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out129.size) < (@:privateAccess out129.pos) + 4) {
                (@:privateAccess out129.__expand(0));
            }
            (@:privateAccess out129.b).setI32((@:privateAccess out129.pos), perkResetCount2);
            @:privateAccess out129.pos += 4;
        }
        var gameFlags2: haxe.ds.StringMap<Dynamic> = this.gameFlags;
        if (gameFlags2 == null) {
            var out130: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                (@:privateAccess out130.__expand(0));
            }
            var b96: hl.Bytes = (@:privateAccess out130.b);
            var pos107: Int = (@:privateAccess out130.pos);
            @:privateAccess out130.pos = pos107 + 1;
            b96[pos107] = 0;
        } else {
            var var1525: Array<String> = ([] : Array<String>);
            var keys3: { function hasNext(): Bool; function next(): String; } = gameFlags2.keys();
            while (keys3.hasNext()) {
                var1525.push(keys3.next());
            }
            var var1533: Int = var1525.length + 1;
            if (var1533 >= 0 && var1533 < 128) {
                out131 = __ctx.out;
                if ((@:privateAccess out131.pos) == (@:privateAccess out131.size)) {
                    (@:privateAccess out131.__expand(0));
                }
                b97 = (@:privateAccess out131.b);
                pos108 = (@:privateAccess out131.pos);
                @:privateAccess out131.pos = pos108 + 1;
                b97[pos108] = var1533;
            } else {
                out132 = __ctx.out;
                if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                    (@:privateAccess out132.__expand(0));
                }
                b98 = (@:privateAccess out132.b);
                pos109 = (@:privateAccess out132.pos);
                @:privateAccess out132.pos = pos109 + 1;
                b98[pos109] = 128;
                out133 = __ctx.out;
                if ((@:privateAccess out133.size) < (@:privateAccess out133.pos) + 4) {
                    (@:privateAccess out133.__expand(0));
                }
                (@:privateAccess out133.b).setI32((@:privateAccess out133.pos), var1533);
                @:privateAccess out133.pos += 4;
            }
            for (var1567 in var1525) {
                if (var1567 == null) {
                    out134 = __ctx.out;
                    if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                        (@:privateAccess out134.__expand(0));
                    }
                    b99 = (@:privateAccess out134.b);
                    pos110 = (@:privateAccess out134.pos);
                    @:privateAccess out134.pos = pos110 + 1;
                    b99[pos110] = 0;
                } else {
                    ofString10 = haxe.io.Bytes.ofString(var1567, null);
                    length5 = ofString10.length;
                    var1583 = ofString10.length + 1;
                    if (var1583 >= 0 && var1583 < 128) {
                        out135 = __ctx.out;
                        if ((@:privateAccess out135.pos) == (@:privateAccess out135.size)) {
                            (@:privateAccess out135.__expand(0));
                        }
                        b100 = (@:privateAccess out135.b);
                        pos111 = (@:privateAccess out135.pos);
                        @:privateAccess out135.pos = pos111 + 1;
                        b100[pos111] = var1583;
                    } else {
                        out136 = __ctx.out;
                        if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
                            (@:privateAccess out136.__expand(0));
                        }
                        b101 = (@:privateAccess out136.b);
                        pos112 = (@:privateAccess out136.pos);
                        @:privateAccess out136.pos = pos112 + 1;
                        b101[pos112] = 128;
                        out137 = __ctx.out;
                        pos113 = (@:privateAccess out137.pos);
                        if ((@:privateAccess out137.size) < (@:privateAccess out137.pos) + 4) {
                            (@:privateAccess out137.__expand(0));
                        }
                        b102 = (@:privateAccess out137.b);
                        pos114 = (@:privateAccess out137.pos);
                        b102.setI32((@:privateAccess out137.pos), var1583);
                        pos115 = (@:privateAccess out137.pos);
                        @:privateAccess out137.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString10.b), 0, ofString10.length));
                }
                get3 = gameFlags2.get(var1567);
                var1619 = cast(get3, Int);
                if (var1619 >= 0 && var1619 < 128) {
                    out138 = __ctx.out;
                    if ((@:privateAccess out138.pos) == (@:privateAccess out138.size)) {
                        (@:privateAccess out138.__expand(0));
                    }
                    b103 = (@:privateAccess out138.b);
                    pos116 = (@:privateAccess out138.pos);
                    @:privateAccess out138.pos = pos116 + 1;
                    b103[pos116] = var1619;
                } else {
                    out139 = __ctx.out;
                    if ((@:privateAccess out139.pos) == (@:privateAccess out139.size)) {
                        (@:privateAccess out139.__expand(0));
                    }
                    b104 = (@:privateAccess out139.b);
                    pos117 = (@:privateAccess out139.pos);
                    @:privateAccess out139.pos = pos117 + 1;
                    b104[pos117] = 128;
                    out140 = __ctx.out;
                    pos118 = (@:privateAccess out140.pos);
                    if ((@:privateAccess out140.size) < (@:privateAccess out140.pos) + 4) {
                        (@:privateAccess out140.__expand(0));
                    }
                    b105 = (@:privateAccess out140.b);
                    pos119 = (@:privateAccess out140.pos);
                    b105.setI32((@:privateAccess out140.pos), var1619);
                    pos120 = (@:privateAccess out140.pos);
                    @:privateAccess out140.pos += 4;
                }
            }
        }
        var currentIncentivizedLevel2: String = this.currentIncentivizedLevel;
        if (currentIncentivizedLevel2 == null) {
            var out141: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out141.pos) == (@:privateAccess out141.size)) {
                (@:privateAccess out141.__expand(0));
            }
            var b106: hl.Bytes = (@:privateAccess out141.b);
            var pos121: Int = (@:privateAccess out141.pos);
            @:privateAccess out141.pos = pos121 + 1;
            b106[pos121] = 0;
        } else {
            var ofString11: haxe.io.Bytes = haxe.io.Bytes.ofString(currentIncentivizedLevel2, null);
            var var1664: Int = ofString11.length + 1;
            if (var1664 >= 0 && var1664 < 128) {
                out142 = __ctx.out;
                if ((@:privateAccess out142.pos) == (@:privateAccess out142.size)) {
                    (@:privateAccess out142.__expand(0));
                }
                b107 = (@:privateAccess out142.b);
                pos122 = (@:privateAccess out142.pos);
                @:privateAccess out142.pos = pos122 + 1;
                b107[pos122] = var1664;
            } else {
                out143 = __ctx.out;
                if ((@:privateAccess out143.pos) == (@:privateAccess out143.size)) {
                    (@:privateAccess out143.__expand(0));
                }
                b108 = (@:privateAccess out143.b);
                pos123 = (@:privateAccess out143.pos);
                @:privateAccess out143.pos = pos123 + 1;
                b108[pos123] = 128;
                out144 = __ctx.out;
                if ((@:privateAccess out144.size) < (@:privateAccess out144.pos) + 4) {
                    (@:privateAccess out144.__expand(0));
                }
                (@:privateAccess out144.b).setI32((@:privateAccess out144.pos), var1664);
                @:privateAccess out144.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString11.b), 0, ofString11.length));
        }
        var currentCursedLevel2: String = this.currentCursedLevel;
        if (currentCursedLevel2 == null) {
            var out145: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out145.pos) == (@:privateAccess out145.size)) {
                (@:privateAccess out145.__expand(0));
            }
            var b109: hl.Bytes = (@:privateAccess out145.b);
            var pos124: Int = (@:privateAccess out145.pos);
            @:privateAccess out145.pos = pos124 + 1;
            b109[pos124] = 0;
        } else {
            var ofString12: haxe.io.Bytes = haxe.io.Bytes.ofString(currentCursedLevel2, null);
            var var1713: Int = ofString12.length + 1;
            if (var1713 >= 0 && var1713 < 128) {
                out146 = __ctx.out;
                if ((@:privateAccess out146.pos) == (@:privateAccess out146.size)) {
                    (@:privateAccess out146.__expand(0));
                }
                b110 = (@:privateAccess out146.b);
                pos125 = (@:privateAccess out146.pos);
                @:privateAccess out146.pos = pos125 + 1;
                b110[pos125] = var1713;
            } else {
                out147 = __ctx.out;
                if ((@:privateAccess out147.pos) == (@:privateAccess out147.size)) {
                    (@:privateAccess out147.__expand(0));
                }
                b111 = (@:privateAccess out147.b);
                pos126 = (@:privateAccess out147.pos);
                @:privateAccess out147.pos = pos126 + 1;
                b111[pos126] = 128;
                out148 = __ctx.out;
                if ((@:privateAccess out148.size) < (@:privateAccess out148.pos) + 4) {
                    (@:privateAccess out148.__expand(0));
                }
                (@:privateAccess out148.b).setI32((@:privateAccess out148.pos), var1713);
                @:privateAccess out148.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString12.b), 0, ofString12.length));
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("gameSeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("mainLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("uniq");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("curRunId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("itemPermaId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tierDistribution");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.TierDistribution"));
        schema.fieldsNames.push("stopGameTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("gameTimeS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("gameTimePerLevel");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var8[0] = cast { name: "id", opt: false, type: hxbit.PropTypeDesc.PString };
        var8[1] = cast { name: "t", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)) : Dynamic)));
        schema.fieldsNames.push("money");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("heroInfection");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("infectionTier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("legendaryMobBonus");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("legendaryAltarBonus");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("trapHitCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("killCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("maxKillCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("corruptedHealingKillCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("twitchNewVoteSystem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("twitchBans");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PBool : Dynamic)));
        schema.fieldsNames.push("twitchBossUser");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("twitchBossDisplayName");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("twitchChicken");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("twitchLevelsMods");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("twitchCommunityScroll");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("twitchChest");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("twitchTalismanAffix");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("twitchBoss");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("_twitchMode");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isCustom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("cgData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("CustomGameData"));
        schema.fieldsNames.push("inventory");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Inventory"));
        schema.fieldsNames.push("blueprints");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("cells");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("healings");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("life");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("maxLife");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tacticTier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("brutalityTier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("survivalTier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("curseCounter");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("debt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hasBankAppeared");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("bankEntranceLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("bankReplacedLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("continueCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("perkResetCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("gameFlags");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("currentIncentivizedLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("currentCursedLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.GameData.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.uniq = 0;
        this.blueprints = ([] : Array<String>);
        this.cells = 0;
        this.healings = 0;
        this.life = 1;
        this.maxLife = 1;
        this.tacticTier = 1;
        this.brutalityTier = 1;
        this.survivalTier = 1;
        this.curseCounter = 0;
        this.perkResetCount = 0;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var v0: String;
        var var23: Array<{ var id: String; var t: Float; }>;
        var input9: haxe.io.Bytes;
        var inPos3: Int;
        var var28: Int;
        var var153: Int;
        var e0: { var id: String; var t: Float; };
        var var9: String;
        var input10: haxe.io.Bytes;
        var inPos11: Int;
        var var167: Int;
        var var169: Int;
        var var12: String;
        var float2: Float;
        var var37: haxe.ds.StringMap<Bool>;
        var input19: haxe.io.Bytes;
        var inPos20: Int;
        var var302: Int;
        var var304: Int;
        var k0: String;
        var input20: haxe.io.Bytes;
        var inPos21: Int;
        var var321: Int;
        var get2: Int;
        var v02: Bool;
        var var10: String;
        var var360: String;
        var var439: Array<String>;
        var input32: haxe.io.Bytes;
        var inPos4: Int;
        var var50: Int;
        var var448: Int;
        var e01: String;
        var var651: haxe.ds.StringMap<Int>;
        var input48: haxe.io.Bytes;
        var inPos48: Int;
        var var655: Int;
        var var657: Int;
        var input49: haxe.io.Bytes;
        var inPos49: Int;
        var var673: Int;
        var v01: Int;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var4: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var64: Int = input2.get(inPos2);
        if (var64 == 128) {
            var64 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.gameSeed = var64;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var73: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var75: Int = input3.get(inPos5);
        if (var75 == 128) {
            var75 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var75 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var75 - 1, null);
            __ctx.inPos += var75 - 1;
        }
        this.mainLevel = v0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var90: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var92: Int = input4.get(inPos6);
        if (var92 == 128) {
            var92 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.uniq = var92;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var102: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var104: Int = input5.get(inPos7);
        if (var104 == 128) {
            var104 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.curRunId = var104;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var114: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var116: Int = input6.get(inPos8);
        if (var116 == 128) {
            var116 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.itemPermaId = var116;
        this.tierDistribution = (cast __ctx.getRef(tool.TierDistribution, tool.TierDistribution.__clid) : tool.TierDistribution);
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        __ctx.inPos = inPos9 + 1;
        this.stopGameTime = input7.get(inPos9) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.gameTimeS = float;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var137: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var139: Int = input8.get(inPos10);
        if (var139 == 128) {
            var139 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var139 == 0) {
            var23 = null;
        } else {
            var23 = ([] : Array<{ var id: String; var t: Float; }>);
            var var150: Int = var139 - 1;
            for (var26 in 0...var150) {
                input9 = __ctx.input;
                inPos3 = __ctx.inPos;
                var28 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var153 = input9.get(inPos3);
                if (var153 == 128) {
                    var153 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var153 == 0) {
                    e0 = null;
                } else {
                    var9 = null;
                    if (var153 - 1 & 1 != 0) {
                        input10 = __ctx.input;
                        inPos11 = __ctx.inPos;
                        var167 = inPos11;
                        __ctx.inPos = inPos11 + 1;
                        var169 = input10.get(inPos11);
                        if (var169 == 128) {
                            var169 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var169 == 0) {
                            var12 = null;
                        } else {
                            var12 = __ctx.input.getString(__ctx.inPos, var169 - 1, null);
                            __ctx.inPos += var169 - 1;
                        }
                        var9 = var12;
                    }
                    float2 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    e0 = { id: var9, t: float2 };
                }
                var23[var26] = e0;
            }
        }
        this.gameTimePerLevel = var23;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        var var192: Int = inPos12;
        __ctx.inPos = inPos12 + 1;
        var var194: Int = input11.get(inPos12);
        if (var194 == 128) {
            var194 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.money = var194;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.heroInfection = float5;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        var var210: Int = inPos13;
        __ctx.inPos = inPos13 + 1;
        var var212: Int = input12.get(inPos13);
        if (var212 == 128) {
            var212 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.infectionTier = var212;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.legendaryMobBonus = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.legendaryAltarBonus = float4;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        var var232: Int = inPos14;
        __ctx.inPos = inPos14 + 1;
        var var234: Int = input13.get(inPos14);
        if (var234 == 128) {
            var234 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.trapHitCount = var234;
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var244: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var246: Int = input14.get(inPos15);
        if (var246 == 128) {
            var246 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.killCount = var246;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos16: Int = __ctx.inPos;
        var var256: Int = inPos16;
        __ctx.inPos = inPos16 + 1;
        var var258: Int = input15.get(inPos16);
        if (var258 == 128) {
            var258 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.maxKillCount = var258;
        var input16: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        var var268: Int = inPos17;
        __ctx.inPos = inPos17 + 1;
        var var270: Int = input16.get(inPos17);
        if (var270 == 128) {
            var270 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.corruptedHealingKillCount = var270;
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos18: Int = __ctx.inPos;
        __ctx.inPos = inPos18 + 1;
        this.twitchNewVoteSystem = input17.get(inPos18) != 0;
        var input18: haxe.io.Bytes = __ctx.input;
        var inPos19: Int = __ctx.inPos;
        var var287: Int = inPos19;
        __ctx.inPos = inPos19 + 1;
        var var289: Int = input18.get(inPos19);
        if (var289 == 128) {
            var289 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var297: Int = var289;
        if (var289 == 0) {
            var37 = null;
        } else {
            var37 = new haxe.ds.StringMap<Bool>();
            while (true) {
                var297--;
                if (var297 <= 0) {
                    break;
                }
                input19 = __ctx.input;
                inPos20 = __ctx.inPos;
                var302 = inPos20;
                __ctx.inPos = inPos20 + 1;
                var304 = input19.get(inPos20);
                if (var304 == 128) {
                    var304 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var304 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var304 - 1, null);
                    __ctx.inPos += var304 - 1;
                }
                input20 = __ctx.input;
                inPos21 = __ctx.inPos;
                var321 = inPos21;
                __ctx.inPos = inPos21 + 1;
                get2 = input20.get(inPos21);
                v02 = get2 != 0;
                var37.set(k0, v02);
            }
        }
        this.twitchBans = var37;
        var input21: haxe.io.Bytes = __ctx.input;
        var inPos22: Int = __ctx.inPos;
        var var328: Int = inPos22;
        __ctx.inPos = inPos22 + 1;
        var var330: Int = input21.get(inPos22);
        if (var330 == 128) {
            var330 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var330 == 0) {
            var10 = null;
        } else {
            var10 = __ctx.input.getString(__ctx.inPos, var330 - 1, null);
            __ctx.inPos += var330 - 1;
        }
        this.twitchBossUser = var10;
        var input22: haxe.io.Bytes = __ctx.input;
        var inPos23: Int = __ctx.inPos;
        var var348: Int = inPos23;
        __ctx.inPos = inPos23 + 1;
        var var350: Int = input22.get(inPos23);
        if (var350 == 128) {
            var350 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var350 == 0) {
            var360 = null;
        } else {
            var360 = __ctx.input.getString(__ctx.inPos, var350 - 1, null);
            __ctx.inPos += var350 - 1;
        }
        this.twitchBossDisplayName = var360;
        var input23: haxe.io.Bytes = __ctx.input;
        var inPos24: Int = __ctx.inPos;
        __ctx.inPos = inPos24 + 1;
        this.twitchChicken = input23.get(inPos24) != 0;
        var input24: haxe.io.Bytes = __ctx.input;
        var inPos25: Int = __ctx.inPos;
        __ctx.inPos = inPos25 + 1;
        this.twitchLevelsMods = input24.get(inPos25) != 0;
        var input25: haxe.io.Bytes = __ctx.input;
        var inPos26: Int = __ctx.inPos;
        __ctx.inPos = inPos26 + 1;
        this.twitchCommunityScroll = input25.get(inPos26) != 0;
        var input26: haxe.io.Bytes = __ctx.input;
        var inPos27: Int = __ctx.inPos;
        __ctx.inPos = inPos27 + 1;
        this.twitchChest = input26.get(inPos27) != 0;
        var input27: haxe.io.Bytes = __ctx.input;
        var inPos28: Int = __ctx.inPos;
        __ctx.inPos = inPos28 + 1;
        this.twitchTalismanAffix = input27.get(inPos28) != 0;
        var input28: haxe.io.Bytes = __ctx.input;
        var inPos29: Int = __ctx.inPos;
        __ctx.inPos = inPos29 + 1;
        this.twitchBoss = input28.get(inPos29) != 0;
        var input29: haxe.io.Bytes = __ctx.input;
        var inPos30: Int = __ctx.inPos;
        __ctx.inPos = inPos30 + 1;
        this._twitchMode = input29.get(inPos30) != 0;
        var input30: haxe.io.Bytes = __ctx.input;
        var inPos31: Int = __ctx.inPos;
        __ctx.inPos = inPos31 + 1;
        this.isCustom = input30.get(inPos31) != 0;
        this.cgData = (cast __ctx.getRef(CustomGameData, CustomGameData.__clid) : CustomGameData);
        this.inventory = (cast __ctx.getRef(tool.Inventory, tool.Inventory.__clid) : tool.Inventory);
        var input31: haxe.io.Bytes = __ctx.input;
        var inPos32: Int = __ctx.inPos;
        var var429: Int = inPos32;
        __ctx.inPos = inPos32 + 1;
        var var431: Int = input31.get(inPos32);
        if (var431 == 128) {
            var431 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var431 == 0) {
            var439 = null;
        } else {
            var439 = ([] : Array<String>);
            var var445: Int = var431 - 1;
            for (var48 in 0...var445) {
                input32 = __ctx.input;
                inPos4 = __ctx.inPos;
                var50 = inPos4;
                __ctx.inPos = inPos4 + 1;
                var448 = input32.get(inPos4);
                if (var448 == 128) {
                    var448 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var448 == 0) {
                    e01 = null;
                } else {
                    e01 = __ctx.input.getString(__ctx.inPos, var448 - 1, null);
                    __ctx.inPos += var448 - 1;
                }
                var439[var48] = e01;
            }
        }
        this.blueprints = var439;
        var input33: haxe.io.Bytes = __ctx.input;
        var inPos33: Int = __ctx.inPos;
        var var466: Int = inPos33;
        __ctx.inPos = inPos33 + 1;
        var var468: Int = input33.get(inPos33);
        if (var468 == 128) {
            var468 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cells = var468;
        var input34: haxe.io.Bytes = __ctx.input;
        var inPos34: Int = __ctx.inPos;
        var var478: Int = inPos34;
        __ctx.inPos = inPos34 + 1;
        var var480: Int = input34.get(inPos34);
        if (var480 == 128) {
            var480 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.healings = var480;
        var input35: haxe.io.Bytes = __ctx.input;
        var inPos35: Int = __ctx.inPos;
        var var490: Int = inPos35;
        __ctx.inPos = inPos35 + 1;
        var var492: Int = input35.get(inPos35);
        if (var492 == 128) {
            var492 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.life = var492;
        var input36: haxe.io.Bytes = __ctx.input;
        var inPos36: Int = __ctx.inPos;
        var var502: Int = inPos36;
        __ctx.inPos = inPos36 + 1;
        var var504: Int = input36.get(inPos36);
        if (var504 == 128) {
            var504 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.maxLife = var504;
        var input37: haxe.io.Bytes = __ctx.input;
        var inPos37: Int = __ctx.inPos;
        var var514: Int = inPos37;
        __ctx.inPos = inPos37 + 1;
        var var516: Int = input37.get(inPos37);
        if (var516 == 128) {
            var516 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tacticTier = var516;
        var input38: haxe.io.Bytes = __ctx.input;
        var inPos38: Int = __ctx.inPos;
        var var526: Int = inPos38;
        __ctx.inPos = inPos38 + 1;
        var var528: Int = input38.get(inPos38);
        if (var528 == 128) {
            var528 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.brutalityTier = var528;
        var input39: haxe.io.Bytes = __ctx.input;
        var inPos39: Int = __ctx.inPos;
        var var538: Int = inPos39;
        __ctx.inPos = inPos39 + 1;
        var var540: Int = input39.get(inPos39);
        if (var540 == 128) {
            var540 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.survivalTier = var540;
        var input40: haxe.io.Bytes = __ctx.input;
        var inPos40: Int = __ctx.inPos;
        var var550: Int = inPos40;
        __ctx.inPos = inPos40 + 1;
        var var552: Int = input40.get(inPos40);
        if (var552 == 128) {
            var552 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.curseCounter = var552;
        var input41: haxe.io.Bytes = __ctx.input;
        var inPos41: Int = __ctx.inPos;
        var var561: Int = inPos41;
        __ctx.inPos = inPos41 + 1;
        var var563: Int = input41.get(inPos41);
        if (var563 == 128) {
            var563 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.debt = var563;
        var input42: haxe.io.Bytes = __ctx.input;
        var inPos42: Int = __ctx.inPos;
        __ctx.inPos = inPos42 + 1;
        this.hasBankAppeared = input42.get(inPos42) != 0;
        var input43: haxe.io.Bytes = __ctx.input;
        var inPos43: Int = __ctx.inPos;
        var var579: Int = inPos43;
        __ctx.inPos = inPos43 + 1;
        var var581: Int = input43.get(inPos43);
        if (var581 == 128) {
            var581 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var581 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var581 - 1, null);
            __ctx.inPos += var581 - 1;
        }
        this.bankEntranceLevel = v0;
        var input44: haxe.io.Bytes = __ctx.input;
        var inPos44: Int = __ctx.inPos;
        var var597: Int = inPos44;
        __ctx.inPos = inPos44 + 1;
        var var599: Int = input44.get(inPos44);
        if (var599 == 128) {
            var599 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var599 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var599 - 1, null);
            __ctx.inPos += var599 - 1;
        }
        this.bankReplacedLevel = v0;
        var input45: haxe.io.Bytes = __ctx.input;
        var inPos45: Int = __ctx.inPos;
        var var617: Int = inPos45;
        __ctx.inPos = inPos45 + 1;
        var var619: Int = input45.get(inPos45);
        if (var619 == 128) {
            var619 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.continueCount = var619;
        var input46: haxe.io.Bytes = __ctx.input;
        var inPos46: Int = __ctx.inPos;
        var var629: Int = inPos46;
        __ctx.inPos = inPos46 + 1;
        var var631: Int = input46.get(inPos46);
        if (var631 == 128) {
            var631 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.perkResetCount = var631;
        var input47: haxe.io.Bytes = __ctx.input;
        var inPos47: Int = __ctx.inPos;
        var var641: Int = inPos47;
        __ctx.inPos = inPos47 + 1;
        var var643: Int = input47.get(inPos47);
        if (var643 == 128) {
            var643 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var650: Int = var643;
        if (var643 == 0) {
            var651 = null;
        } else {
            var651 = new haxe.ds.StringMap<Int>();
            while (true) {
                var650--;
                if (var650 <= 0) {
                    break;
                }
                input48 = __ctx.input;
                inPos48 = __ctx.inPos;
                var655 = inPos48;
                __ctx.inPos = inPos48 + 1;
                var657 = input48.get(inPos48);
                if (var657 == 128) {
                    var657 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var657 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var657 - 1, null);
                    __ctx.inPos += var657 - 1;
                }
                input49 = __ctx.input;
                inPos49 = __ctx.inPos;
                var673 = inPos49;
                __ctx.inPos = inPos49 + 1;
                v01 = input49.get(inPos49);
                if (v01 == 128) {
                    v01 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var651.set(k0, v01);
            }
        }
        this.gameFlags = var651;
        var input50: haxe.io.Bytes = __ctx.input;
        var inPos50: Int = __ctx.inPos;
        var var683: Int = inPos50;
        __ctx.inPos = inPos50 + 1;
        var var685: Int = input50.get(inPos50);
        if (var685 == 128) {
            var685 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var685 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var685 - 1, null);
            __ctx.inPos += var685 - 1;
        }
        this.currentIncentivizedLevel = v0;
        var input51: haxe.io.Bytes = __ctx.input;
        var inPos51: Int = __ctx.inPos;
        var var703: Int = inPos51;
        __ctx.inPos = inPos51 + 1;
        var var705: Int = input51.get(inPos51);
        if (var705 == 128) {
            var705 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var705 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var705 - 1, null);
            __ctx.inPos += var705 - 1;
        }
        this.currentCursedLevel = v0;
    }

    public static inline function inlineL300(v0: Int): Int {
        return v0 + 1;
    }
}

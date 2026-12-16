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
        var var283: Int;
        var var288: Int;
        var gameSeed2 = this.gameSeed;
        if (gameSeed2 >= 0 && gameSeed2 < 128) {
            var out2 = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            @:privateAccess {
                out2.b[out2.pos++] = gameSeed2;
            }
        } else {
            var out3 = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            @:privateAccess {
                out3.b[out3.pos++] = 128;
            }
            var out4 = __ctx.out;
            if ((@:privateAccess out4.pos) + 4 > (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), gameSeed2);
            @:privateAccess out4.pos += 4;
        }
        var mainLevel2 = this.mainLevel;
        if (mainLevel2 == null) {
            var out5 = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            @:privateAccess {
                out5.b[out5.pos++] = 0;
            }
        } else {
            var ofString2 = haxe.io.Bytes.ofString(mainLevel2, null);
            var var69 = ofString2.length + 1;
            if (var69 >= 0 && var69 < 128) {
                var out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                @:privateAccess {
                    out6.b[out6.pos++] = var69;
                }
            } else {
                var out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                @:privateAccess {
                    out7.b[out7.pos++] = 128;
                }
                var out8 = __ctx.out;
                if ((@:privateAccess out8.pos) + 4 > (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var69);
                @:privateAccess out8.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var uniq2 = this.uniq;
        if (uniq2 >= 0 && uniq2 < 128) {
            var out9 = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            @:privateAccess {
                out9.b[out9.pos++] = uniq2;
            }
        } else {
            var out10 = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            @:privateAccess {
                out10.b[out10.pos++] = 128;
            }
            var out11 = __ctx.out;
            if ((@:privateAccess out11.pos) + 4 > (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), uniq2);
            @:privateAccess out11.pos += 4;
        }
        var curRunId2 = this.curRunId;
        if (curRunId2 >= 0 && curRunId2 < 128) {
            var out12 = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            @:privateAccess {
                out12.b[out12.pos++] = curRunId2;
            }
        } else {
            var out13 = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            @:privateAccess {
                out13.b[out13.pos++] = 128;
            }
            var out14 = __ctx.out;
            if ((@:privateAccess out14.pos) + 4 > (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), curRunId2);
            @:privateAccess out14.pos += 4;
        }
        var itemPermaId2 = this.itemPermaId;
        if (itemPermaId2 >= 0 && itemPermaId2 < 128) {
            var out15 = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            @:privateAccess {
                out15.b[out15.pos++] = itemPermaId2;
            }
        } else {
            var out16 = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            @:privateAccess {
                out16.b[out16.pos++] = 128;
            }
            var out17 = __ctx.out;
            if ((@:privateAccess out17.pos) + 4 > (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), itemPermaId2);
            @:privateAccess out17.pos += 4;
        }
        __ctx.addKnownRef(this.tierDistribution);
        var var197 = (this.stopGameTime ? 1 : 0);
        var out18 = __ctx.out;
        if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
            (@:privateAccess out18.__expand(0));
        }
        @:privateAccess {
            out18.b[out18.pos++] = var197;
        }
        var gameTimeS2 = this.gameTimeS;
        var out19 = __ctx.out;
        if ((@:privateAccess out19.pos) + 4 > (@:privateAccess out19.size)) {
            (@:privateAccess out19.__expand(0));
        }
        if ((@:privateAccess out19.pos) & 3 == 0) {
            (@:privateAccess out19.b).setF32((@:privateAccess out19.pos), gameTimeS2);
        } else {
            var bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, gameTimeS2);
            ((@:privateAccess out19.b)).blit((@:privateAccess out19.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out19.pos += 4;
        var gameTimePerLevel2: Array<{ var id: String; var t: Float; }> = cast this.gameTimePerLevel;
        if (gameTimePerLevel2 == null) {
            var out20 = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            @:privateAccess {
                out20.b[out20.pos++] = 0;
            }
        } else {
            var var240 = gameTimePerLevel2.length + 1;
            if (var240 >= 0 && var240 < 128) {
                var out21 = __ctx.out;
                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                    (@:privateAccess out21.__expand(0));
                }
                @:privateAccess {
                    out21.b[out21.pos++] = var240;
                }
            } else {
                var out22 = __ctx.out;
                if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                    (@:privateAccess out22.__expand(0));
                }
                @:privateAccess {
                    out22.b[out22.pos++] = 128;
                }
                var out23 = __ctx.out;
                if ((@:privateAccess out23.pos) + 4 > (@:privateAccess out23.size)) {
                    (@:privateAccess out23.__expand(0));
                }
                (@:privateAccess out23.b).setI32((@:privateAccess out23.pos), var240);
                @:privateAccess out23.pos += 4;
            }
            for (var21 in gameTimePerLevel2) {
                if (var21 == null) {
                    var out24 = __ctx.out;
                    if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                        (@:privateAccess out24.__expand(0));
                    }
                    @:privateAccess {
                        out24.b[out24.pos++] = 0;
                    }
                } else {
                    var var283 = 0;
                    if (var21.id != null) {
                        var283 = var283 | 1;
                    }
                    var var288 = var283 + 1;
                    if (var288 >= 0 && var288 < 128) {
                        var out25 = __ctx.out;
                        if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                            (@:privateAccess out25.__expand(0));
                        }
                        @:privateAccess {
                            out25.b[out25.pos++] = var288;
                        }
                    } else {
                        var out26 = __ctx.out;
                        if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                            (@:privateAccess out26.__expand(0));
                        }
                        @:privateAccess {
                            out26.b[out26.pos++] = 128;
                        }
                        var out27 = __ctx.out;
                        if ((@:privateAccess out27.pos) + 4 > (@:privateAccess out27.size)) {
                            (@:privateAccess out27.__expand(0));
                        }
                        (@:privateAccess out27.b).setI32((@:privateAccess out27.pos), var288);
                        @:privateAccess out27.pos += 4;
                    }
                    if (var283 & 1 != 0) {
                        var id2 = var21.id;
                        if (id2 == null) {
                            var out28 = __ctx.out;
                            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                                (@:privateAccess out28.__expand(0));
                            }
                            @:privateAccess {
                                out28.b[out28.pos++] = 0;
                            }
                        } else {
                            var ofString3 = haxe.io.Bytes.ofString(id2, null);
                            var length2 = ofString3.length;
                            var var334 = length2 + 1;
                            if (var334 >= 0 && var334 < 128) {
                                var out29 = __ctx.out;
                                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                                    (@:privateAccess out29.__expand(0));
                                }
                                @:privateAccess {
                                    out29.b[out29.pos++] = var334;
                                }
                            } else {
                                var out30 = __ctx.out;
                                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                                    (@:privateAccess out30.__expand(0));
                                }
                                @:privateAccess {
                                    out30.b[out30.pos++] = 128;
                                }
                                var out31 = __ctx.out;
                                if ((@:privateAccess out31.pos) + 4 > (@:privateAccess out31.size)) {
                                    (@:privateAccess out31.__expand(0));
                                }
                                (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), var334);
                                @:privateAccess out31.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                        }
                    }
                    var t2 = var21.t;
                    var out32 = __ctx.out;
                    if ((@:privateAccess out32.pos) + 4 > (@:privateAccess out32.size)) {
                        (@:privateAccess out32.__expand(0));
                    }
                    if ((@:privateAccess out32.pos) & 3 == 0) {
                        (@:privateAccess out32.b).setF32((@:privateAccess out32.pos), t2);
                    } else {
                        var bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        var var386 = t2;
                        bytesAlignBuffer2.setF32(0, var386);
                        ((@:privateAccess out32.b)).blit((@:privateAccess out32.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out32.pos += 4;
                }
            }
        }
        var money2 = this.money;
        if (money2 >= 0 && money2 < 128) {
            var out33 = __ctx.out;
            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                (@:privateAccess out33.__expand(0));
            }
            @:privateAccess {
                out33.b[out33.pos++] = money2;
            }
        } else {
            var out34 = __ctx.out;
            if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                (@:privateAccess out34.__expand(0));
            }
            @:privateAccess {
                out34.b[out34.pos++] = 128;
            }
            var out35 = __ctx.out;
            if ((@:privateAccess out35.pos) + 4 > (@:privateAccess out35.size)) {
                (@:privateAccess out35.__expand(0));
            }
            (@:privateAccess out35.b).setI32((@:privateAccess out35.pos), money2);
            @:privateAccess out35.pos += 4;
        }
        var heroInfection2 = this.heroInfection;
        var out36 = __ctx.out;
        if ((@:privateAccess out36.pos) + 4 > (@:privateAccess out36.size)) {
            (@:privateAccess out36.__expand(0));
        }
        if ((@:privateAccess out36.pos) & 3 == 0) {
            (@:privateAccess out36.b).setF32((@:privateAccess out36.pos), heroInfection2);
        } else {
            var bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, heroInfection2);
            ((@:privateAccess out36.b)).blit((@:privateAccess out36.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out36.pos += 4;
        var infectionTier2 = this.infectionTier;
        if (infectionTier2 >= 0 && infectionTier2 < 128) {
            var out37 = __ctx.out;
            if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                (@:privateAccess out37.__expand(0));
            }
            @:privateAccess {
                out37.b[out37.pos++] = infectionTier2;
            }
        } else {
            var out38 = __ctx.out;
            if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                (@:privateAccess out38.__expand(0));
            }
            @:privateAccess {
                out38.b[out38.pos++] = 128;
            }
            var out39 = __ctx.out;
            if ((@:privateAccess out39.pos) + 4 > (@:privateAccess out39.size)) {
                (@:privateAccess out39.__expand(0));
            }
            (@:privateAccess out39.b).setI32((@:privateAccess out39.pos), infectionTier2);
            @:privateAccess out39.pos += 4;
        }
        var legendaryMobBonus2 = this.legendaryMobBonus;
        var out40 = __ctx.out;
        if ((@:privateAccess out40.pos) + 4 > (@:privateAccess out40.size)) {
            (@:privateAccess out40.__expand(0));
        }
        if ((@:privateAccess out40.pos) & 3 == 0) {
            (@:privateAccess out40.b).setF32((@:privateAccess out40.pos), legendaryMobBonus2);
        } else {
            var bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, legendaryMobBonus2);
            ((@:privateAccess out40.b)).blit((@:privateAccess out40.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out40.pos += 4;
        var legendaryAltarBonus2 = this.legendaryAltarBonus;
        var out41 = __ctx.out;
        if ((@:privateAccess out41.pos) + 4 > (@:privateAccess out41.size)) {
            (@:privateAccess out41.__expand(0));
        }
        if ((@:privateAccess out41.pos) & 3 == 0) {
            (@:privateAccess out41.b).setF32((@:privateAccess out41.pos), legendaryAltarBonus2);
        } else {
            var bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, legendaryAltarBonus2);
            ((@:privateAccess out41.b)).blit((@:privateAccess out41.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out41.pos += 4;
        var trapHitCount2 = this.trapHitCount;
        if (trapHitCount2 >= 0 && trapHitCount2 < 128) {
            var out42 = __ctx.out;
            if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                (@:privateAccess out42.__expand(0));
            }
            @:privateAccess {
                out42.b[out42.pos++] = trapHitCount2;
            }
        } else {
            var out43 = __ctx.out;
            if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                (@:privateAccess out43.__expand(0));
            }
            @:privateAccess {
                out43.b[out43.pos++] = 128;
            }
            var out44 = __ctx.out;
            if ((@:privateAccess out44.pos) + 4 > (@:privateAccess out44.size)) {
                (@:privateAccess out44.__expand(0));
            }
            (@:privateAccess out44.b).setI32((@:privateAccess out44.pos), trapHitCount2);
            @:privateAccess out44.pos += 4;
        }
        var killCount2 = this.killCount;
        if (killCount2 >= 0 && killCount2 < 128) {
            var out45 = __ctx.out;
            if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                (@:privateAccess out45.__expand(0));
            }
            @:privateAccess {
                out45.b[out45.pos++] = killCount2;
            }
        } else {
            var out46 = __ctx.out;
            if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                (@:privateAccess out46.__expand(0));
            }
            @:privateAccess {
                out46.b[out46.pos++] = 128;
            }
            var out47 = __ctx.out;
            if ((@:privateAccess out47.pos) + 4 > (@:privateAccess out47.size)) {
                (@:privateAccess out47.__expand(0));
            }
            (@:privateAccess out47.b).setI32((@:privateAccess out47.pos), killCount2);
            @:privateAccess out47.pos += 4;
        }
        var maxKillCount2 = this.maxKillCount;
        if (maxKillCount2 >= 0 && maxKillCount2 < 128) {
            var out48 = __ctx.out;
            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                (@:privateAccess out48.__expand(0));
            }
            @:privateAccess {
                out48.b[out48.pos++] = maxKillCount2;
            }
        } else {
            var out49 = __ctx.out;
            if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                (@:privateAccess out49.__expand(0));
            }
            @:privateAccess {
                out49.b[out49.pos++] = 128;
            }
            var out50 = __ctx.out;
            if ((@:privateAccess out50.pos) + 4 > (@:privateAccess out50.size)) {
                (@:privateAccess out50.__expand(0));
            }
            (@:privateAccess out50.b).setI32((@:privateAccess out50.pos), maxKillCount2);
            @:privateAccess out50.pos += 4;
        }
        var corruptedHealingKillCount2 = this.corruptedHealingKillCount;
        if (corruptedHealingKillCount2 >= 0 && corruptedHealingKillCount2 < 128) {
            var out51 = __ctx.out;
            if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                (@:privateAccess out51.__expand(0));
            }
            @:privateAccess {
                out51.b[out51.pos++] = corruptedHealingKillCount2;
            }
        } else {
            var out52 = __ctx.out;
            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                (@:privateAccess out52.__expand(0));
            }
            @:privateAccess {
                out52.b[out52.pos++] = 128;
            }
            var out53 = __ctx.out;
            if ((@:privateAccess out53.pos) + 4 > (@:privateAccess out53.size)) {
                (@:privateAccess out53.__expand(0));
            }
            (@:privateAccess out53.b).setI32((@:privateAccess out53.pos), corruptedHealingKillCount2);
            @:privateAccess out53.pos += 4;
        }
        var var664 = (this.twitchNewVoteSystem ? 1 : 0);
        var out54 = __ctx.out;
        if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
            (@:privateAccess out54.__expand(0));
        }
        @:privateAccess {
            out54.b[out54.pos++] = var664;
        }
        var twitchBans2 = this.twitchBans;
        if (twitchBans2 == null) {
            var out55 = __ctx.out;
            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                (@:privateAccess out55.__expand(0));
            }
            @:privateAccess {
                out55.b[out55.pos++] = 0;
            }
        } else {
            var var684 = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = twitchBans2.keys();
            while (keys2.hasNext()) {
                var nextKey = keys2.next();
                var684.push(nextKey);
            }
            var var684Copy = var684;
            var var690 = var684.length + 1;
            if (var690 >= 0 && var690 < 128) {
                var out56 = __ctx.out;
                if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                    (@:privateAccess out56.__expand(0));
                }
                @:privateAccess {
                    out56.b[out56.pos++] = var690;
                }
            } else {
                var out57 = __ctx.out;
                if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                    (@:privateAccess out57.__expand(0));
                }
                @:privateAccess {
                    out57.b[out57.pos++] = 128;
                }
                var out58 = __ctx.out;
                if ((@:privateAccess out58.pos) + 4 > (@:privateAccess out58.size)) {
                    (@:privateAccess out58.__expand(0));
                }
                (@:privateAccess out58.b).setI32((@:privateAccess out58.pos), var690);
                @:privateAccess out58.pos += 4;
            }
            for (var724 in var684Copy) {
                if (var724 == null) {
                    var out59 = __ctx.out;
                    if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                        (@:privateAccess out59.__expand(0));
                    }
                    @:privateAccess {
                        out59.b[out59.pos++] = 0;
                    }
                } else {
                    var ofString4 = haxe.io.Bytes.ofString(var724, null);
                    var length3 = ofString4.length;
                    var var740 = length3 + 1;
                    if (var740 >= 0 && var740 < 128) {
                        var out60 = __ctx.out;
                        if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                            (@:privateAccess out60.__expand(0));
                        }
                        @:privateAccess {
                            out60.b[out60.pos++] = var740;
                        }
                    } else {
                        var out61 = __ctx.out;
                        if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                            (@:privateAccess out61.__expand(0));
                        }
                        @:privateAccess {
                            out61.b[out61.pos++] = 128;
                        }
                        var out62 = __ctx.out;
                        if ((@:privateAccess out62.pos) + 4 > (@:privateAccess out62.size)) {
                            (@:privateAccess out62.__expand(0));
                        }
                        (@:privateAccess out62.b).setI32((@:privateAccess out62.pos), var740);
                        @:privateAccess out62.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                }
                var get2 = twitchBans2.get(var724);
                var var777 = (cast(get2, Bool) ? 1 : 0);
                var out63 = __ctx.out;
                if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                    (@:privateAccess out63.__expand(0));
                }
                @:privateAccess {
                    out63.b[out63.pos++] = var777;
                }
            }
        }
        var twitchBossUser2 = this.twitchBossUser;
        if (twitchBossUser2 == null) {
            var out64 = __ctx.out;
            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                (@:privateAccess out64.__expand(0));
            }
            @:privateAccess {
                out64.b[out64.pos++] = 0;
            }
        } else {
            var ofString5 = haxe.io.Bytes.ofString(twitchBossUser2, null);
            var var800 = ofString5.length + 1;
            if (var800 >= 0 && var800 < 128) {
                var out65 = __ctx.out;
                if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                    (@:privateAccess out65.__expand(0));
                }
                @:privateAccess {
                    out65.b[out65.pos++] = var800;
                }
            } else {
                var out66 = __ctx.out;
                if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
                    (@:privateAccess out66.__expand(0));
                }
                @:privateAccess {
                    out66.b[out66.pos++] = 128;
                }
                var out67 = __ctx.out;
                if ((@:privateAccess out67.pos) + 4 > (@:privateAccess out67.size)) {
                    (@:privateAccess out67.__expand(0));
                }
                (@:privateAccess out67.b).setI32((@:privateAccess out67.pos), var800);
                @:privateAccess out67.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
        }
        var twitchBossDisplayName2 = this.twitchBossDisplayName;
        if (twitchBossDisplayName2 == null) {
            var out68 = __ctx.out;
            if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                (@:privateAccess out68.__expand(0));
            }
            @:privateAccess {
                out68.b[out68.pos++] = 0;
            }
        } else {
            var ofString6 = haxe.io.Bytes.ofString(twitchBossDisplayName2, null);
            var var849 = ofString6.length + 1;
            if (var849 >= 0 && var849 < 128) {
                var out69 = __ctx.out;
                if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                    (@:privateAccess out69.__expand(0));
                }
                @:privateAccess {
                    out69.b[out69.pos++] = var849;
                }
            } else {
                var out70 = __ctx.out;
                if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                    (@:privateAccess out70.__expand(0));
                }
                @:privateAccess {
                    out70.b[out70.pos++] = 128;
                }
                var out71 = __ctx.out;
                if ((@:privateAccess out71.pos) + 4 > (@:privateAccess out71.size)) {
                    (@:privateAccess out71.__expand(0));
                }
                (@:privateAccess out71.b).setI32((@:privateAccess out71.pos), var849);
                @:privateAccess out71.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
        }
        var var885 = (this.twitchChicken ? 1 : 0);
        var out72 = __ctx.out;
        if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
            (@:privateAccess out72.__expand(0));
        }
        @:privateAccess {
            out72.b[out72.pos++] = var885;
        }
        var var895 = (this.twitchLevelsMods ? 1 : 0);
        var out73 = __ctx.out;
        if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
            (@:privateAccess out73.__expand(0));
        }
        @:privateAccess {
            out73.b[out73.pos++] = var895;
        }
        var var905 = (this.twitchCommunityScroll ? 1 : 0);
        var out74 = __ctx.out;
        if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
            (@:privateAccess out74.__expand(0));
        }
        @:privateAccess {
            out74.b[out74.pos++] = var905;
        }
        var var915 = (this.twitchChest ? 1 : 0);
        var out75 = __ctx.out;
        if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
            (@:privateAccess out75.__expand(0));
        }
        @:privateAccess {
            out75.b[out75.pos++] = var915;
        }
        var var925 = (this.twitchTalismanAffix ? 1 : 0);
        var out76 = __ctx.out;
        if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
            (@:privateAccess out76.__expand(0));
        }
        @:privateAccess {
            out76.b[out76.pos++] = var925;
        }
        var var935 = (this.twitchBoss ? 1 : 0);
        var out77 = __ctx.out;
        if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
            (@:privateAccess out77.__expand(0));
        }
        @:privateAccess {
            out77.b[out77.pos++] = var935;
        }
        var var945 = (this._twitchMode ? 1 : 0);
        var out78 = __ctx.out;
        if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
            (@:privateAccess out78.__expand(0));
        }
        @:privateAccess {
            out78.b[out78.pos++] = var945;
        }
        var var955 = (this.isCustom ? 1 : 0);
        var out79 = __ctx.out;
        if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
            (@:privateAccess out79.__expand(0));
        }
        @:privateAccess {
            out79.b[out79.pos++] = var955;
        }
        __ctx.addKnownRef(this.cgData);
        __ctx.addKnownRef(this.inventory);
        var blueprints2: Array<String> = cast this.blueprints;
        if (blueprints2 == null) {
            var out80 = __ctx.out;
            if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                (@:privateAccess out80.__expand(0));
            }
            @:privateAccess {
                out80.b[out80.pos++] = 0;
            }
        } else {
            var var978 = blueprints2.length + 1;
            if (var978 >= 0 && var978 < 128) {
                var out81 = __ctx.out;
                if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                    (@:privateAccess out81.__expand(0));
                }
                @:privateAccess {
                    out81.b[out81.pos++] = var978;
                }
            } else {
                var out82 = __ctx.out;
                if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                    (@:privateAccess out82.__expand(0));
                }
                @:privateAccess {
                    out82.b[out82.pos++] = 128;
                }
                var out83 = __ctx.out;
                if ((@:privateAccess out83.pos) + 4 > (@:privateAccess out83.size)) {
                    (@:privateAccess out83.__expand(0));
                }
                (@:privateAccess out83.b).setI32((@:privateAccess out83.pos), var978);
                @:privateAccess out83.pos += 4;
            }
            for (var1012 in blueprints2) {
                if (var1012 == null) {
                    var out84 = __ctx.out;
                    if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                        (@:privateAccess out84.__expand(0));
                    }
                    @:privateAccess {
                        out84.b[out84.pos++] = 0;
                    }
                } else {
                    var ofString7 = haxe.io.Bytes.ofString(var1012, null);
                    var length4 = ofString7.length;
                    var var1028 = length4 + 1;
                    if (var1028 >= 0 && var1028 < 128) {
                        var out85 = __ctx.out;
                        if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                            (@:privateAccess out85.__expand(0));
                        }
                        @:privateAccess {
                            out85.b[out85.pos++] = var1028;
                        }
                    } else {
                        var out86 = __ctx.out;
                        if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                            (@:privateAccess out86.__expand(0));
                        }
                        @:privateAccess {
                            out86.b[out86.pos++] = 128;
                        }
                        var out87 = __ctx.out;
                        if ((@:privateAccess out87.pos) + 4 > (@:privateAccess out87.size)) {
                            (@:privateAccess out87.__expand(0));
                        }
                        (@:privateAccess out87.b).setI32((@:privateAccess out87.pos), var1028);
                        @:privateAccess out87.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                }
            }
        }
        var cells2 = this.cells;
        if (cells2 >= 0 && cells2 < 128) {
            var out88 = __ctx.out;
            if ((@:privateAccess out88.pos) == (@:privateAccess out88.size)) {
                (@:privateAccess out88.__expand(0));
            }
            @:privateAccess {
                out88.b[out88.pos++] = cells2;
            }
        } else {
            var out89 = __ctx.out;
            if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                (@:privateAccess out89.__expand(0));
            }
            @:privateAccess {
                out89.b[out89.pos++] = 128;
            }
            var out90 = __ctx.out;
            if ((@:privateAccess out90.pos) + 4 > (@:privateAccess out90.size)) {
                (@:privateAccess out90.__expand(0));
            }
            (@:privateAccess out90.b).setI32((@:privateAccess out90.pos), cells2);
            @:privateAccess out90.pos += 4;
        }
        var healings2 = this.healings;
        if (healings2 >= 0 && healings2 < 128) {
            var out91 = __ctx.out;
            if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                (@:privateAccess out91.__expand(0));
            }
            @:privateAccess {
                out91.b[out91.pos++] = healings2;
            }
        } else {
            var out92 = __ctx.out;
            if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                (@:privateAccess out92.__expand(0));
            }
            @:privateAccess {
                out92.b[out92.pos++] = 128;
            }
            var out93 = __ctx.out;
            if ((@:privateAccess out93.pos) + 4 > (@:privateAccess out93.size)) {
                (@:privateAccess out93.__expand(0));
            }
            (@:privateAccess out93.b).setI32((@:privateAccess out93.pos), healings2);
            @:privateAccess out93.pos += 4;
        }
        var life2 = this.life;
        if (life2 >= 0 && life2 < 128) {
            var out94 = __ctx.out;
            if ((@:privateAccess out94.pos) == (@:privateAccess out94.size)) {
                (@:privateAccess out94.__expand(0));
            }
            @:privateAccess {
                out94.b[out94.pos++] = life2;
            }
        } else {
            var out95 = __ctx.out;
            if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                (@:privateAccess out95.__expand(0));
            }
            @:privateAccess {
                out95.b[out95.pos++] = 128;
            }
            var out96 = __ctx.out;
            if ((@:privateAccess out96.pos) + 4 > (@:privateAccess out96.size)) {
                (@:privateAccess out96.__expand(0));
            }
            (@:privateAccess out96.b).setI32((@:privateAccess out96.pos), life2);
            @:privateAccess out96.pos += 4;
        }
        var maxLife2 = this.maxLife;
        if (maxLife2 >= 0 && maxLife2 < 128) {
            var out97 = __ctx.out;
            if ((@:privateAccess out97.pos) == (@:privateAccess out97.size)) {
                (@:privateAccess out97.__expand(0));
            }
            @:privateAccess {
                out97.b[out97.pos++] = maxLife2;
            }
        } else {
            var out98 = __ctx.out;
            if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                (@:privateAccess out98.__expand(0));
            }
            @:privateAccess {
                out98.b[out98.pos++] = 128;
            }
            var out99 = __ctx.out;
            if ((@:privateAccess out99.pos) + 4 > (@:privateAccess out99.size)) {
                (@:privateAccess out99.__expand(0));
            }
            (@:privateAccess out99.b).setI32((@:privateAccess out99.pos), maxLife2);
            @:privateAccess out99.pos += 4;
        }
        var tacticTier2 = this.tacticTier;
        if (tacticTier2 >= 0 && tacticTier2 < 128) {
            var out100 = __ctx.out;
            if ((@:privateAccess out100.pos) == (@:privateAccess out100.size)) {
                (@:privateAccess out100.__expand(0));
            }
            @:privateAccess {
                out100.b[out100.pos++] = tacticTier2;
            }
        } else {
            var out101 = __ctx.out;
            if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                (@:privateAccess out101.__expand(0));
            }
            @:privateAccess {
                out101.b[out101.pos++] = 128;
            }
            var out102 = __ctx.out;
            if ((@:privateAccess out102.pos) + 4 > (@:privateAccess out102.size)) {
                (@:privateAccess out102.__expand(0));
            }
            (@:privateAccess out102.b).setI32((@:privateAccess out102.pos), tacticTier2);
            @:privateAccess out102.pos += 4;
        }
        var brutalityTier2 = this.brutalityTier;
        if (brutalityTier2 >= 0 && brutalityTier2 < 128) {
            var out103 = __ctx.out;
            if ((@:privateAccess out103.pos) == (@:privateAccess out103.size)) {
                (@:privateAccess out103.__expand(0));
            }
            @:privateAccess {
                out103.b[out103.pos++] = brutalityTier2;
            }
        } else {
            var out104 = __ctx.out;
            if ((@:privateAccess out104.pos) == (@:privateAccess out104.size)) {
                (@:privateAccess out104.__expand(0));
            }
            @:privateAccess {
                out104.b[out104.pos++] = 128;
            }
            var out105 = __ctx.out;
            if ((@:privateAccess out105.pos) + 4 > (@:privateAccess out105.size)) {
                (@:privateAccess out105.__expand(0));
            }
            (@:privateAccess out105.b).setI32((@:privateAccess out105.pos), brutalityTier2);
            @:privateAccess out105.pos += 4;
        }
        var survivalTier2 = this.survivalTier;
        if (survivalTier2 >= 0 && survivalTier2 < 128) {
            var out106 = __ctx.out;
            if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
                (@:privateAccess out106.__expand(0));
            }
            @:privateAccess {
                out106.b[out106.pos++] = survivalTier2;
            }
        } else {
            var out107 = __ctx.out;
            if ((@:privateAccess out107.pos) == (@:privateAccess out107.size)) {
                (@:privateAccess out107.__expand(0));
            }
            @:privateAccess {
                out107.b[out107.pos++] = 128;
            }
            var out108 = __ctx.out;
            if ((@:privateAccess out108.pos) + 4 > (@:privateAccess out108.size)) {
                (@:privateAccess out108.__expand(0));
            }
            (@:privateAccess out108.b).setI32((@:privateAccess out108.pos), survivalTier2);
            @:privateAccess out108.pos += 4;
        }
        var curseCounter2 = this.curseCounter;
        if (curseCounter2 >= 0 && curseCounter2 < 128) {
            var out109 = __ctx.out;
            if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                (@:privateAccess out109.__expand(0));
            }
            @:privateAccess {
                out109.b[out109.pos++] = curseCounter2;
            }
        } else {
            var out110 = __ctx.out;
            if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                (@:privateAccess out110.__expand(0));
            }
            @:privateAccess {
                out110.b[out110.pos++] = 128;
            }
            var out111 = __ctx.out;
            if ((@:privateAccess out111.pos) + 4 > (@:privateAccess out111.size)) {
                (@:privateAccess out111.__expand(0));
            }
            (@:privateAccess out111.b).setI32((@:privateAccess out111.pos), curseCounter2);
            @:privateAccess out111.pos += 4;
        }
        var debt2 = this.debt;
        if (debt2 >= 0 && debt2 < 128) {
            var out112 = __ctx.out;
            if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                (@:privateAccess out112.__expand(0));
            }
            @:privateAccess {
                out112.b[out112.pos++] = debt2;
            }
        } else {
            var out113 = __ctx.out;
            if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                (@:privateAccess out113.__expand(0));
            }
            @:privateAccess {
                out113.b[out113.pos++] = 128;
            }
            var out114 = __ctx.out;
            if ((@:privateAccess out114.pos) + 4 > (@:privateAccess out114.size)) {
                (@:privateAccess out114.__expand(0));
            }
            (@:privateAccess out114.b).setI32((@:privateAccess out114.pos), debt2);
            @:privateAccess out114.pos += 4;
        }
        var var1343 = (this.hasBankAppeared ? 1 : 0);
        var out115 = __ctx.out;
        if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
            (@:privateAccess out115.__expand(0));
        }
        @:privateAccess {
            out115.b[out115.pos++] = var1343;
        }
        var bankEntranceLevel2 = this.bankEntranceLevel;
        if (bankEntranceLevel2 == null) {
            var out116 = __ctx.out;
            if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                (@:privateAccess out116.__expand(0));
            }
            @:privateAccess {
                out116.b[out116.pos++] = 0;
            }
        } else {
            var ofString8 = haxe.io.Bytes.ofString(bankEntranceLevel2, null);
            var var1366 = ofString8.length + 1;
            if (var1366 >= 0 && var1366 < 128) {
                var out117 = __ctx.out;
                if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                    (@:privateAccess out117.__expand(0));
                }
                @:privateAccess {
                    out117.b[out117.pos++] = var1366;
                }
            } else {
                var out118 = __ctx.out;
                if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                    (@:privateAccess out118.__expand(0));
                }
                @:privateAccess {
                    out118.b[out118.pos++] = 128;
                }
                var out119 = __ctx.out;
                if ((@:privateAccess out119.pos) + 4 > (@:privateAccess out119.size)) {
                    (@:privateAccess out119.__expand(0));
                }
                (@:privateAccess out119.b).setI32((@:privateAccess out119.pos), var1366);
                @:privateAccess out119.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
        }
        var bankReplacedLevel2 = this.bankReplacedLevel;
        if (bankReplacedLevel2 == null) {
            var out120 = __ctx.out;
            if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                (@:privateAccess out120.__expand(0));
            }
            @:privateAccess {
                out120.b[out120.pos++] = 0;
            }
        } else {
            var ofString9 = haxe.io.Bytes.ofString(bankReplacedLevel2, null);
            var var1415 = ofString9.length + 1;
            if (var1415 >= 0 && var1415 < 128) {
                var out121 = __ctx.out;
                if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                    (@:privateAccess out121.__expand(0));
                }
                @:privateAccess {
                    out121.b[out121.pos++] = var1415;
                }
            } else {
                var out122 = __ctx.out;
                if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                    (@:privateAccess out122.__expand(0));
                }
                @:privateAccess {
                    out122.b[out122.pos++] = 128;
                }
                var out123 = __ctx.out;
                if ((@:privateAccess out123.pos) + 4 > (@:privateAccess out123.size)) {
                    (@:privateAccess out123.__expand(0));
                }
                (@:privateAccess out123.b).setI32((@:privateAccess out123.pos), var1415);
                @:privateAccess out123.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
        }
        var continueCount2 = this.continueCount;
        if (continueCount2 >= 0 && continueCount2 < 128) {
            var out124 = __ctx.out;
            if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
                (@:privateAccess out124.__expand(0));
            }
            @:privateAccess {
                out124.b[out124.pos++] = continueCount2;
            }
        } else {
            var out125 = __ctx.out;
            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                (@:privateAccess out125.__expand(0));
            }
            @:privateAccess {
                out125.b[out125.pos++] = 128;
            }
            var out126 = __ctx.out;
            if ((@:privateAccess out126.pos) + 4 > (@:privateAccess out126.size)) {
                (@:privateAccess out126.__expand(0));
            }
            (@:privateAccess out126.b).setI32((@:privateAccess out126.pos), continueCount2);
            @:privateAccess out126.pos += 4;
        }
        var perkResetCount2 = this.perkResetCount;
        if (perkResetCount2 >= 0 && perkResetCount2 < 128) {
            var out127 = __ctx.out;
            if ((@:privateAccess out127.pos) == (@:privateAccess out127.size)) {
                (@:privateAccess out127.__expand(0));
            }
            @:privateAccess {
                out127.b[out127.pos++] = perkResetCount2;
            }
        } else {
            var out128 = __ctx.out;
            if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                (@:privateAccess out128.__expand(0));
            }
            @:privateAccess {
                out128.b[out128.pos++] = 128;
            }
            var out129 = __ctx.out;
            if ((@:privateAccess out129.pos) + 4 > (@:privateAccess out129.size)) {
                (@:privateAccess out129.__expand(0));
            }
            (@:privateAccess out129.b).setI32((@:privateAccess out129.pos), perkResetCount2);
            @:privateAccess out129.pos += 4;
        }
        var gameFlags2 = this.gameFlags;
        if (gameFlags2 == null) {
            var out130 = __ctx.out;
            if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                (@:privateAccess out130.__expand(0));
            }
            @:privateAccess {
                out130.b[out130.pos++] = 0;
            }
        } else {
            var var1525 = ([] : Array<String>);
            var keys3: { function hasNext(): Bool; function next(): String; } = gameFlags2.keys();
            while (keys3.hasNext()) {
                var nextKey = keys3.next();
                var1525.push(nextKey);
            }
            var var1525Copy = var1525;
            var var1533 = var1525.length + 1;
            if (var1533 >= 0 && var1533 < 128) {
                var out131 = __ctx.out;
                if ((@:privateAccess out131.pos) == (@:privateAccess out131.size)) {
                    (@:privateAccess out131.__expand(0));
                }
                @:privateAccess {
                    out131.b[out131.pos++] = var1533;
                }
            } else {
                var out132 = __ctx.out;
                if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                    (@:privateAccess out132.__expand(0));
                }
                @:privateAccess {
                    out132.b[out132.pos++] = 128;
                }
                var out133 = __ctx.out;
                if ((@:privateAccess out133.pos) + 4 > (@:privateAccess out133.size)) {
                    (@:privateAccess out133.__expand(0));
                }
                (@:privateAccess out133.b).setI32((@:privateAccess out133.pos), var1533);
                @:privateAccess out133.pos += 4;
            }
            for (var1567 in var1525Copy) {
                if (var1567 == null) {
                    var out134 = __ctx.out;
                    if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                        (@:privateAccess out134.__expand(0));
                    }
                    @:privateAccess {
                        out134.b[out134.pos++] = 0;
                    }
                } else {
                    var ofString10 = haxe.io.Bytes.ofString(var1567, null);
                    var length5 = ofString10.length;
                    var var1583 = length5 + 1;
                    if (var1583 >= 0 && var1583 < 128) {
                        var out135 = __ctx.out;
                        if ((@:privateAccess out135.pos) == (@:privateAccess out135.size)) {
                            (@:privateAccess out135.__expand(0));
                        }
                        @:privateAccess {
                            out135.b[out135.pos++] = var1583;
                        }
                    } else {
                        var out136 = __ctx.out;
                        if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
                            (@:privateAccess out136.__expand(0));
                        }
                        @:privateAccess {
                            out136.b[out136.pos++] = 128;
                        }
                        var out137 = __ctx.out;
                        if ((@:privateAccess out137.pos) + 4 > (@:privateAccess out137.size)) {
                            (@:privateAccess out137.__expand(0));
                        }
                        (@:privateAccess out137.b).setI32((@:privateAccess out137.pos), var1583);
                        @:privateAccess out137.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString10.b), 0, ofString10.length));
                }
                var get3 = gameFlags2.get(var1567);
                var var1619 = cast(get3, Int);
                if (var1619 >= 0 && var1619 < 128) {
                    var out138 = __ctx.out;
                    if ((@:privateAccess out138.pos) == (@:privateAccess out138.size)) {
                        (@:privateAccess out138.__expand(0));
                    }
                    @:privateAccess {
                        out138.b[out138.pos++] = var1619;
                    }
                } else {
                    var out139 = __ctx.out;
                    if ((@:privateAccess out139.pos) == (@:privateAccess out139.size)) {
                        (@:privateAccess out139.__expand(0));
                    }
                    @:privateAccess {
                        out139.b[out139.pos++] = 128;
                    }
                    var out140 = __ctx.out;
                    if ((@:privateAccess out140.pos) + 4 > (@:privateAccess out140.size)) {
                        (@:privateAccess out140.__expand(0));
                    }
                    (@:privateAccess out140.b).setI32((@:privateAccess out140.pos), var1619);
                    @:privateAccess out140.pos += 4;
                }
            }
        }
        var currentIncentivizedLevel2 = this.currentIncentivizedLevel;
        if (currentIncentivizedLevel2 == null) {
            var out141 = __ctx.out;
            if ((@:privateAccess out141.pos) == (@:privateAccess out141.size)) {
                (@:privateAccess out141.__expand(0));
            }
            @:privateAccess {
                out141.b[out141.pos++] = 0;
            }
        } else {
            var ofString11 = haxe.io.Bytes.ofString(currentIncentivizedLevel2, null);
            var var1664 = ofString11.length + 1;
            if (var1664 >= 0 && var1664 < 128) {
                var out142 = __ctx.out;
                if ((@:privateAccess out142.pos) == (@:privateAccess out142.size)) {
                    (@:privateAccess out142.__expand(0));
                }
                @:privateAccess {
                    out142.b[out142.pos++] = var1664;
                }
            } else {
                var out143 = __ctx.out;
                if ((@:privateAccess out143.pos) == (@:privateAccess out143.size)) {
                    (@:privateAccess out143.__expand(0));
                }
                @:privateAccess {
                    out143.b[out143.pos++] = 128;
                }
                var out144 = __ctx.out;
                if ((@:privateAccess out144.pos) + 4 > (@:privateAccess out144.size)) {
                    (@:privateAccess out144.__expand(0));
                }
                (@:privateAccess out144.b).setI32((@:privateAccess out144.pos), var1664);
                @:privateAccess out144.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString11.b), 0, ofString11.length));
        }
        var currentCursedLevel2 = this.currentCursedLevel;
        if (currentCursedLevel2 == null) {
            var out145 = __ctx.out;
            if ((@:privateAccess out145.pos) == (@:privateAccess out145.size)) {
                (@:privateAccess out145.__expand(0));
            }
            @:privateAccess {
                out145.b[out145.pos++] = 0;
            }
        } else {
            var ofString12 = haxe.io.Bytes.ofString(currentCursedLevel2, null);
            var var1713 = ofString12.length + 1;
            if (var1713 >= 0 && var1713 < 128) {
                var out146 = __ctx.out;
                if ((@:privateAccess out146.pos) == (@:privateAccess out146.size)) {
                    (@:privateAccess out146.__expand(0));
                }
                @:privateAccess {
                    out146.b[out146.pos++] = var1713;
                }
            } else {
                var out147 = __ctx.out;
                if ((@:privateAccess out147.pos) == (@:privateAccess out147.size)) {
                    (@:privateAccess out147.__expand(0));
                }
                @:privateAccess {
                    out147.b[out147.pos++] = 128;
                }
                var out148 = __ctx.out;
                if ((@:privateAccess out148.pos) + 4 > (@:privateAccess out148.size)) {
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
                var var64: Int = __ctx.input.get(__ctx.inPos++);
        if (var64 == 128) {
            var64 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.gameSeed = var64;
                var var75: Int = __ctx.input.get(__ctx.inPos++);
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
                var var92: Int = __ctx.input.get(__ctx.inPos++);
        if (var92 == 128) {
            var92 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.uniq = var92;
                var var104: Int = __ctx.input.get(__ctx.inPos++);
        if (var104 == 128) {
            var104 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.curRunId = var104;
                var var116: Int = __ctx.input.get(__ctx.inPos++);
        if (var116 == 128) {
            var116 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.itemPermaId = var116;
        this.tierDistribution = (cast __ctx.getRef(tool.TierDistribution, tool.TierDistribution.__clid) : tool.TierDistribution);
                this.stopGameTime = __ctx.input.get(__ctx.inPos++) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.gameTimeS = float;
                var var139: Int = __ctx.input.get(__ctx.inPos++);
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
                                var153 = __ctx.input.get(__ctx.inPos++);
                if (var153 == 128) {
                    var153 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var153 == 0) {
                    e0 = null;
                } else {
                    var9 = null;
                    if (var153 - 1 & 1 != 0) {
                                                var169 = __ctx.input.get(__ctx.inPos++);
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
                var var194: Int = __ctx.input.get(__ctx.inPos++);
        if (var194 == 128) {
            var194 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.money = var194;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.heroInfection = float5;
                var var212: Int = __ctx.input.get(__ctx.inPos++);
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
                var var234: Int = __ctx.input.get(__ctx.inPos++);
        if (var234 == 128) {
            var234 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.trapHitCount = var234;
                var var246: Int = __ctx.input.get(__ctx.inPos++);
        if (var246 == 128) {
            var246 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.killCount = var246;
                var var258: Int = __ctx.input.get(__ctx.inPos++);
        if (var258 == 128) {
            var258 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.maxKillCount = var258;
                var var270: Int = __ctx.input.get(__ctx.inPos++);
        if (var270 == 128) {
            var270 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.corruptedHealingKillCount = var270;
                this.twitchNewVoteSystem = __ctx.input.get(__ctx.inPos++) != 0;
                var var289: Int = __ctx.input.get(__ctx.inPos++);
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
                                var304 = __ctx.input.get(__ctx.inPos++);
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
                                get2 = __ctx.input.get(__ctx.inPos++);
                v02 = get2 != 0;
                var37.set(k0, v02);
            }
        }
        this.twitchBans = var37;
                var var330: Int = __ctx.input.get(__ctx.inPos++);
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
                var var350: Int = __ctx.input.get(__ctx.inPos++);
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
                this.twitchChicken = __ctx.input.get(__ctx.inPos++) != 0;
                this.twitchLevelsMods = __ctx.input.get(__ctx.inPos++) != 0;
                this.twitchCommunityScroll = __ctx.input.get(__ctx.inPos++) != 0;
                this.twitchChest = __ctx.input.get(__ctx.inPos++) != 0;
                this.twitchTalismanAffix = __ctx.input.get(__ctx.inPos++) != 0;
                this.twitchBoss = __ctx.input.get(__ctx.inPos++) != 0;
                this._twitchMode = __ctx.input.get(__ctx.inPos++) != 0;
                this.isCustom = __ctx.input.get(__ctx.inPos++) != 0;
        this.cgData = (cast __ctx.getRef(CustomGameData, CustomGameData.__clid) : CustomGameData);
        this.inventory = (cast __ctx.getRef(tool.Inventory, tool.Inventory.__clid) : tool.Inventory);
                var var431: Int = __ctx.input.get(__ctx.inPos++);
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
                                var448 = __ctx.input.get(__ctx.inPos++);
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
                var var468: Int = __ctx.input.get(__ctx.inPos++);
        if (var468 == 128) {
            var468 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cells = var468;
                var var480: Int = __ctx.input.get(__ctx.inPos++);
        if (var480 == 128) {
            var480 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.healings = var480;
                var var492: Int = __ctx.input.get(__ctx.inPos++);
        if (var492 == 128) {
            var492 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.life = var492;
                var var504: Int = __ctx.input.get(__ctx.inPos++);
        if (var504 == 128) {
            var504 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.maxLife = var504;
                var var516: Int = __ctx.input.get(__ctx.inPos++);
        if (var516 == 128) {
            var516 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tacticTier = var516;
                var var528: Int = __ctx.input.get(__ctx.inPos++);
        if (var528 == 128) {
            var528 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.brutalityTier = var528;
                var var540: Int = __ctx.input.get(__ctx.inPos++);
        if (var540 == 128) {
            var540 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.survivalTier = var540;
                var var552: Int = __ctx.input.get(__ctx.inPos++);
        if (var552 == 128) {
            var552 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.curseCounter = var552;
                var var563: Int = __ctx.input.get(__ctx.inPos++);
        if (var563 == 128) {
            var563 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.debt = var563;
                this.hasBankAppeared = __ctx.input.get(__ctx.inPos++) != 0;
                var var581: Int = __ctx.input.get(__ctx.inPos++);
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
                var var599: Int = __ctx.input.get(__ctx.inPos++);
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
                var var619: Int = __ctx.input.get(__ctx.inPos++);
        if (var619 == 128) {
            var619 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.continueCount = var619;
                var var631: Int = __ctx.input.get(__ctx.inPos++);
        if (var631 == 128) {
            var631 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.perkResetCount = var631;
                var var643: Int = __ctx.input.get(__ctx.inPos++);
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
                                var657 = __ctx.input.get(__ctx.inPos++);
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
                                v01 = __ctx.input.get(__ctx.inPos++);
                if (v01 == 128) {
                    v01 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var651.set(k0, v01);
            }
        }
        this.gameFlags = var651;
                var var685: Int = __ctx.input.get(__ctx.inPos++);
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
                var var705: Int = __ctx.input.get(__ctx.inPos++);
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

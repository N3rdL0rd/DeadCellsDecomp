// This file has been completely decompiled.
import achievements.EAchievement;
class MonsterStat implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(MonsterStat);

    public var id: String;
    public var killed: Int;
    public var killedBy: Int;
    public var elites: Int;
    public var __uid: Int;

    public function new(id: String, killed: Int, killedBy: Int, elites: Int) {
        var var9: Int = hxbit.Serializer.SEQ << 24;
        var var12: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var12;
        this.__uid = var9 | var12;
        this.id = id;
        this.killed = killed;
        this.killedBy = killedBy;
        this.elites = elites;
    }

    public function getCLID(): Int {
        return MonsterStat.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var id2: String = this.id;
        if (id2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(id2, null);
            var var18: Int = ofString2.length + 1;
            if (var18 >= 0 && var18 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var18;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var18);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var killed2: Int = this.killed;
        if (killed2 >= 0 && killed2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = killed2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), killed2);
            @:privateAccess out8.pos += 4;
        }
        var killedBy2: Int = this.killedBy;
        if (killedBy2 >= 0 && killedBy2 < 128) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = killedBy2;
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
            (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), killedBy2);
            @:privateAccess out11.pos += 4;
        }
        var elites2: Int = this.elites;
        if (elites2 >= 0 && elites2 < 128) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out12.b);
            var pos9: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos9 + 1;
            b9[pos9] = elites2;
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
            (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), elites2);
            @:privateAccess out14.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("id");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("killed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("killedBy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("elites");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(MonsterStat.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var4: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var12: Int = input2.get(inPos2);
        if (var12 == 128) {
            var12 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var v0: String;
        if (var12 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var12 - 1, null);
            __ctx.inPos += var12 - 1;
        }
        this.id = v0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var27: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var29: Int = input3.get(inPos3);
        if (var29 == 128) {
            var29 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.killed = var29;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var39: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var41: Int = input4.get(inPos4);
        if (var41 == 128) {
            var41 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.killedBy = var41;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var51: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var53: Int = input5.get(inPos5);
        if (var53 == 128) {
            var53 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.elites = var53;
    }
}

class BiomeStat implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(BiomeStat);

    public var id: String;
    public var reached: Int;
    public var __uid: Int;

    public function new(id: String, reached: Int) {
        var var7: Int = hxbit.Serializer.SEQ << 24;
        var var10: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var10;
        this.__uid = var7 | var10;
        this.id = id;
        this.reached = reached;
    }

    public function getCLID(): Int {
        return BiomeStat.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var id2: String = this.id;
        if (id2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(id2, null);
            var var18: Int = ofString2.length + 1;
            if (var18 >= 0 && var18 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var18;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var18);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var reached2: Int = this.reached;
        if (reached2 >= 0 && reached2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = reached2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), reached2);
            @:privateAccess out8.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("id");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("reached");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(BiomeStat.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var4: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var11: Int = input2.get(inPos2);
        if (var11 == 128) {
            var11 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var v0: String;
        if (var11 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var11 - 1, null);
            __ctx.inPos += var11 - 1;
        }
        this.id = v0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var26: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var28: Int = input3.get(inPos3);
        if (var28 == 128) {
            var28 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.reached = var28;
    }
}

class UserStats implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(UserStats);

    public var runs: Int;
    public var scoringRuns: Int;
    public var runsCompleted: Int;
    public var greaterQuantityGold: Int;
    public var greaterQuantityCell: Int;
    public var teleportation: Int;
    public var goldEarned: Int;
    public var goldSpent: Int;
    public var cellsEarned: Int;
    public var cellsSpent: Int;
    public var healUsed: Int;
    public var curseSurvived: Int;
    public var dailyRunWon: Int;
    public var lastDailyRunWon: String;
    public var weaponBlueprintBring: Int;
    public var activeBlueprintBring: Int;
    public var perksBlueprintBring: Int;
    public var normalChestOpened: Int;
    public var cursedChestOpened: Int;
    public var secretPortalOpened: Int;
    public var challengeSucceded: Int;
    public var challengeFailed: Int;
    public var biomes: Array<BiomeStat>;
    public var perfectKillsChallSucceeded: Int;
    public var perfectKillsChallFailed: Int;
    public var timedDoorChallSucceeded: Int;
    public var timedDoorChallFailed: Int;
    public var monsters: Array<MonsterStat>;
    public var deathByTrap: Int;
    public var deathByTrapCL: Int;
    public var deathByFatalFall: Int;
    public var deathByInfection: Int;
    public var deathBySuicide: Int;
    public var cellsLost: Int;
    public var invalidCdb: Bool;
    public var biomesTransitions: Array<{ var from: String; var to: String; }>;
    public var bossRushData: tool.bossRush.BossRushData;
    public var speedrunData: tool.SpeedrunData;
    public var incentivizedBiomesStats: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var statsDataVersion: Int;
    public var __uid: Int;

    public function new() {
        var var10: Int = hxbit.Serializer.SEQ << 24;
        var var13: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var13;
        this.__uid = var10 | var13;
        this.invalidCdb = false;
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
            this.incentivizedBiomesStats = new haxe.ds.StringMap<Dynamic>();
        }
        var var7: Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<DynElem>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<DynElem>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<DynElem>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }> = ([] : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<DynElem>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<DynElem>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<DynElem>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>);
        for (var17 in (cast (cast (Data.level.all)) : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<DynElem>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<DynElem>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<DynElem>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>)) {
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
                if ((cast Data.item.byId.get(m.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; }) != null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var byId2: haxe.ds.StringMap<Dynamic>;
                byId2 = dataItem.byId;
                var get2: Dynamic;
                get2 = byId2.get(m.itemId);
                var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
                var30 = get2;
                if (var30.group != 4 && var30.group != 5 && var30.group != 6 || !(cast Data.item.byId.get(m.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; }).droppable || (cast Data.item.byId.get(m.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; }).cellCost <= 0) {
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
            var var17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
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
        var var18: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        var t: Int = 0;
        for (m in pr.Game.ME.user.itemMeta.itemProgress) {
            dataItem = Data.item;
            byId2 = dataItem.byId;
            get2 = dataItem.byId.get(m.itemId);
            var18 = get2;
            if (var18.group != 0 && var18.group != 1 && var18.group != 2 && var18.group != 3 || !(cast Data.item.byId.get(m.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; }).droppable || (cast Data.item.byId.get(m.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; }).cellCost <= 0) {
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
            var var17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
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
            if ((cast Data.item.byId.get(m.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; }).group == 12 && m.unlocked && (cast Data.item.byId.get(m.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; }).droppable) {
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
        var heroCd: tool.Cooldown;
        var var315: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var lDat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<DynElem>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<DynElem>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<DynElem>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        switch (id) {
            case "AncientTemple":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_ANCIENTTEMPLE);
            case "Astrolab":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_ASTROLAB);
            case "Bank":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_BANK);
            case "BeholderPit":
                Achievements.setAchievement(EAchievement.BIOME_REACHED_BEHOLDERPIT);
            case "BoatDock", "PrisonStart":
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
                    heroCd = pr.Game.ME.hero.cd;
                    var315 = Math.ffloor(99999.0 * pr.Game.ME.hero.cd.baseFps * 1000.0) / 1000.0;
                    get2 = heroCd.fastCheck.get(775946240);
                    if (get2 != null && var315 < get2.frames && false) {
                    } else {
                        if (var315 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                heroCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                heroCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var315;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(775946240, var315);
                                heroCd.fastCheck.set(775946240, cdInst);
                                heroCd.cdList.push(cdInst);
                            }
                        }
                    }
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
                    for (transition in lDat.nextLevels) {
                        if ((cast transition : Data.Level_nextLevels).level.nextLevels == null) {
                            continue;
                        }
                        for (next in (cast transition : Data.Level_nextLevels).level.nextLevels) {
                            if (id == next.level) {
                                this.biomesTransitions.push(cast { from: lastid, to: id });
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

    public function getCLID(): Int {
        return UserStats.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var runs2: Int = this.runs;
        if (runs2 >= 0 && runs2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = runs2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), runs2);
            @:privateAccess out4.pos += 4;
        }
        var scoringRuns2: Int = this.scoringRuns;
        if (scoringRuns2 >= 0 && scoringRuns2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = scoringRuns2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), scoringRuns2);
            @:privateAccess out7.pos += 4;
        }
        var runsCompleted2: Int = this.runsCompleted;
        if (runsCompleted2 >= 0 && runsCompleted2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = runsCompleted2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), runsCompleted2);
            @:privateAccess out10.pos += 4;
        }
        var greaterQuantityGold2: Int = this.greaterQuantityGold;
        if (greaterQuantityGold2 >= 0 && greaterQuantityGold2 < 128) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out11.b);
            var pos8: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos8 + 1;
            b8[pos8] = greaterQuantityGold2;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out12.b);
            var pos9: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos9 + 1;
            b9[pos9] = 128;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), greaterQuantityGold2);
            @:privateAccess out13.pos += 4;
        }
        var greaterQuantityCell2: Int = this.greaterQuantityCell;
        if (greaterQuantityCell2 >= 0 && greaterQuantityCell2 < 128) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out14.b);
            var pos10: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos10 + 1;
            b10[pos10] = greaterQuantityCell2;
        } else {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out15.b);
            var pos11: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos11 + 1;
            b11[pos11] = 128;
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                (@:privateAccess out16.__expand(0));
            }
            (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), greaterQuantityCell2);
            @:privateAccess out16.pos += 4;
        }
        var teleportation2: Int = this.teleportation;
        if (teleportation2 >= 0 && teleportation2 < 128) {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out17.b);
            var pos12: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos12 + 1;
            b12[pos12] = teleportation2;
        } else {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out18.b);
            var pos13: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos13 + 1;
            b13[pos13] = 128;
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                (@:privateAccess out19.__expand(0));
            }
            (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), teleportation2);
            @:privateAccess out19.pos += 4;
        }
        var goldEarned2: Int = this.goldEarned;
        if (goldEarned2 >= 0 && goldEarned2 < 128) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out20.b);
            var pos14: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos14 + 1;
            b14[pos14] = goldEarned2;
        } else {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out21.b);
            var pos15: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos15 + 1;
            b15[pos15] = 128;
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                (@:privateAccess out22.__expand(0));
            }
            (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), goldEarned2);
            @:privateAccess out22.pos += 4;
        }
        var goldSpent2: Int = this.goldSpent;
        if (goldSpent2 >= 0 && goldSpent2 < 128) {
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out23.b);
            var pos16: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos16 + 1;
            b16[pos16] = goldSpent2;
        } else {
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out24.b);
            var pos17: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos17 + 1;
            b17[pos17] = 128;
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                (@:privateAccess out25.__expand(0));
            }
            (@:privateAccess out25.b).setI32((@:privateAccess out25.pos), goldSpent2);
            @:privateAccess out25.pos += 4;
        }
        var cellsEarned2: Int = this.cellsEarned;
        if (cellsEarned2 >= 0 && cellsEarned2 < 128) {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out26.b);
            var pos18: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos18 + 1;
            b18[pos18] = cellsEarned2;
        } else {
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                (@:privateAccess out27.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out27.b);
            var pos19: Int = (@:privateAccess out27.pos);
            @:privateAccess out27.pos = pos19 + 1;
            b19[pos19] = 128;
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                (@:privateAccess out28.__expand(0));
            }
            (@:privateAccess out28.b).setI32((@:privateAccess out28.pos), cellsEarned2);
            @:privateAccess out28.pos += 4;
        }
        var cellsSpent2: Int = this.cellsSpent;
        if (cellsSpent2 >= 0 && cellsSpent2 < 128) {
            var out29: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                (@:privateAccess out29.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out29.b);
            var pos20: Int = (@:privateAccess out29.pos);
            @:privateAccess out29.pos = pos20 + 1;
            b20[pos20] = cellsSpent2;
        } else {
            var out30: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                (@:privateAccess out30.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out30.b);
            var pos21: Int = (@:privateAccess out30.pos);
            @:privateAccess out30.pos = pos21 + 1;
            b21[pos21] = 128;
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                (@:privateAccess out31.__expand(0));
            }
            (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), cellsSpent2);
            @:privateAccess out31.pos += 4;
        }
        var healUsed2: Int = this.healUsed;
        if (healUsed2 >= 0 && healUsed2 < 128) {
            var out32: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                (@:privateAccess out32.__expand(0));
            }
            var b22: hl.Bytes = (@:privateAccess out32.b);
            var pos22: Int = (@:privateAccess out32.pos);
            @:privateAccess out32.pos = pos22 + 1;
            b22[pos22] = healUsed2;
        } else {
            var out33: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                (@:privateAccess out33.__expand(0));
            }
            var b23: hl.Bytes = (@:privateAccess out33.b);
            var pos23: Int = (@:privateAccess out33.pos);
            @:privateAccess out33.pos = pos23 + 1;
            b23[pos23] = 128;
            var out34: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out34.size) < (@:privateAccess out34.pos) + 4) {
                (@:privateAccess out34.__expand(0));
            }
            (@:privateAccess out34.b).setI32((@:privateAccess out34.pos), healUsed2);
            @:privateAccess out34.pos += 4;
        }
        var curseSurvived2: Int = this.curseSurvived;
        if (curseSurvived2 >= 0 && curseSurvived2 < 128) {
            var out35: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                (@:privateAccess out35.__expand(0));
            }
            var b24: hl.Bytes = (@:privateAccess out35.b);
            var pos24: Int = (@:privateAccess out35.pos);
            @:privateAccess out35.pos = pos24 + 1;
            b24[pos24] = curseSurvived2;
        } else {
            var out36: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                (@:privateAccess out36.__expand(0));
            }
            var b25: hl.Bytes = (@:privateAccess out36.b);
            var pos25: Int = (@:privateAccess out36.pos);
            @:privateAccess out36.pos = pos25 + 1;
            b25[pos25] = 128;
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.size) < (@:privateAccess out37.pos) + 4) {
                (@:privateAccess out37.__expand(0));
            }
            (@:privateAccess out37.b).setI32((@:privateAccess out37.pos), curseSurvived2);
            @:privateAccess out37.pos += 4;
        }
        var dailyRunWon2: Int = this.dailyRunWon;
        if (dailyRunWon2 >= 0 && dailyRunWon2 < 128) {
            var out38: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                (@:privateAccess out38.__expand(0));
            }
            var b26: hl.Bytes = (@:privateAccess out38.b);
            var pos26: Int = (@:privateAccess out38.pos);
            @:privateAccess out38.pos = pos26 + 1;
            b26[pos26] = dailyRunWon2;
        } else {
            var out39: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                (@:privateAccess out39.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out39.b);
            var pos27: Int = (@:privateAccess out39.pos);
            @:privateAccess out39.pos = pos27 + 1;
            b27[pos27] = 128;
            var out40: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out40.size) < (@:privateAccess out40.pos) + 4) {
                (@:privateAccess out40.__expand(0));
            }
            (@:privateAccess out40.b).setI32((@:privateAccess out40.pos), dailyRunWon2);
            @:privateAccess out40.pos += 4;
        }
        var lastDailyRunWon2: String = this.lastDailyRunWon;
        if (lastDailyRunWon2 == null) {
            var out41: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                (@:privateAccess out41.__expand(0));
            }
            var b28: hl.Bytes = (@:privateAccess out41.b);
            var pos28: Int = (@:privateAccess out41.pos);
            @:privateAccess out41.pos = pos28 + 1;
            b28[pos28] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(lastDailyRunWon2, null);
            var var442: Int = ofString2.length + 1;
            if (var442 >= 0 && var442 < 128) {
                var out42: haxe.io.BytesBuffer;
                out42 = __ctx.out;
                if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                    (@:privateAccess out42.__expand(0));
                }
                var b29: hl.Bytes;
                b29 = (@:privateAccess out42.b);
                var pos29: Int;
                pos29 = (@:privateAccess out42.pos);
                @:privateAccess out42.pos = pos29 + 1;
                b29[pos29] = var442;
            } else {
                var out43: haxe.io.BytesBuffer;
                out43 = __ctx.out;
                if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                    (@:privateAccess out43.__expand(0));
                }
                var b30: hl.Bytes;
                b30 = (@:privateAccess out43.b);
                var pos30: Int;
                pos30 = (@:privateAccess out43.pos);
                @:privateAccess out43.pos = pos30 + 1;
                b30[pos30] = 128;
                var out44: haxe.io.BytesBuffer;
                out44 = __ctx.out;
                if ((@:privateAccess out44.size) < (@:privateAccess out44.pos) + 4) {
                    (@:privateAccess out44.__expand(0));
                }
                (@:privateAccess out44.b).setI32((@:privateAccess out44.pos), var442);
                @:privateAccess out44.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var weaponBlueprintBring2: Int = this.weaponBlueprintBring;
        if (weaponBlueprintBring2 >= 0 && weaponBlueprintBring2 < 128) {
            var out45: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                (@:privateAccess out45.__expand(0));
            }
            var b31: hl.Bytes = (@:privateAccess out45.b);
            var pos31: Int = (@:privateAccess out45.pos);
            @:privateAccess out45.pos = pos31 + 1;
            b31[pos31] = weaponBlueprintBring2;
        } else {
            var out46: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                (@:privateAccess out46.__expand(0));
            }
            var b32: hl.Bytes = (@:privateAccess out46.b);
            var pos32: Int = (@:privateAccess out46.pos);
            @:privateAccess out46.pos = pos32 + 1;
            b32[pos32] = 128;
            var out47: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                (@:privateAccess out47.__expand(0));
            }
            (@:privateAccess out47.b).setI32((@:privateAccess out47.pos), weaponBlueprintBring2);
            @:privateAccess out47.pos += 4;
        }
        var activeBlueprintBring2: Int = this.activeBlueprintBring;
        if (activeBlueprintBring2 >= 0 && activeBlueprintBring2 < 128) {
            var out48: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                (@:privateAccess out48.__expand(0));
            }
            var b33: hl.Bytes = (@:privateAccess out48.b);
            var pos33: Int = (@:privateAccess out48.pos);
            @:privateAccess out48.pos = pos33 + 1;
            b33[pos33] = activeBlueprintBring2;
        } else {
            var out49: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                (@:privateAccess out49.__expand(0));
            }
            var b34: hl.Bytes = (@:privateAccess out49.b);
            var pos34: Int = (@:privateAccess out49.pos);
            @:privateAccess out49.pos = pos34 + 1;
            b34[pos34] = 128;
            var out50: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out50.size) < (@:privateAccess out50.pos) + 4) {
                (@:privateAccess out50.__expand(0));
            }
            (@:privateAccess out50.b).setI32((@:privateAccess out50.pos), activeBlueprintBring2);
            @:privateAccess out50.pos += 4;
        }
        var perksBlueprintBring2: Int = this.perksBlueprintBring;
        if (perksBlueprintBring2 >= 0 && perksBlueprintBring2 < 128) {
            var out51: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                (@:privateAccess out51.__expand(0));
            }
            var b35: hl.Bytes = (@:privateAccess out51.b);
            var pos35: Int = (@:privateAccess out51.pos);
            @:privateAccess out51.pos = pos35 + 1;
            b35[pos35] = perksBlueprintBring2;
        } else {
            var out52: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                (@:privateAccess out52.__expand(0));
            }
            var b36: hl.Bytes = (@:privateAccess out52.b);
            var pos36: Int = (@:privateAccess out52.pos);
            @:privateAccess out52.pos = pos36 + 1;
            b36[pos36] = 128;
            var out53: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out53.size) < (@:privateAccess out53.pos) + 4) {
                (@:privateAccess out53.__expand(0));
            }
            (@:privateAccess out53.b).setI32((@:privateAccess out53.pos), perksBlueprintBring2);
            @:privateAccess out53.pos += 4;
        }
        var normalChestOpened2: Int = this.normalChestOpened;
        if (normalChestOpened2 >= 0 && normalChestOpened2 < 128) {
            var out54: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                (@:privateAccess out54.__expand(0));
            }
            var b37: hl.Bytes = (@:privateAccess out54.b);
            var pos37: Int = (@:privateAccess out54.pos);
            @:privateAccess out54.pos = pos37 + 1;
            b37[pos37] = normalChestOpened2;
        } else {
            var out55: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                (@:privateAccess out55.__expand(0));
            }
            var b38: hl.Bytes = (@:privateAccess out55.b);
            var pos38: Int = (@:privateAccess out55.pos);
            @:privateAccess out55.pos = pos38 + 1;
            b38[pos38] = 128;
            var out56: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out56.size) < (@:privateAccess out56.pos) + 4) {
                (@:privateAccess out56.__expand(0));
            }
            (@:privateAccess out56.b).setI32((@:privateAccess out56.pos), normalChestOpened2);
            @:privateAccess out56.pos += 4;
        }
        var cursedChestOpened2: Int = this.cursedChestOpened;
        if (cursedChestOpened2 >= 0 && cursedChestOpened2 < 128) {
            var out57: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                (@:privateAccess out57.__expand(0));
            }
            var b39: hl.Bytes = (@:privateAccess out57.b);
            var pos39: Int = (@:privateAccess out57.pos);
            @:privateAccess out57.pos = pos39 + 1;
            b39[pos39] = cursedChestOpened2;
        } else {
            var out58: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                (@:privateAccess out58.__expand(0));
            }
            var b40: hl.Bytes = (@:privateAccess out58.b);
            var pos40: Int = (@:privateAccess out58.pos);
            @:privateAccess out58.pos = pos40 + 1;
            b40[pos40] = 128;
            var out59: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out59.size) < (@:privateAccess out59.pos) + 4) {
                (@:privateAccess out59.__expand(0));
            }
            (@:privateAccess out59.b).setI32((@:privateAccess out59.pos), cursedChestOpened2);
            @:privateAccess out59.pos += 4;
        }
        var secretPortalOpened2: Int = this.secretPortalOpened;
        if (secretPortalOpened2 >= 0 && secretPortalOpened2 < 128) {
            var out60: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                (@:privateAccess out60.__expand(0));
            }
            var b41: hl.Bytes = (@:privateAccess out60.b);
            var pos41: Int = (@:privateAccess out60.pos);
            @:privateAccess out60.pos = pos41 + 1;
            b41[pos41] = secretPortalOpened2;
        } else {
            var out61: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                (@:privateAccess out61.__expand(0));
            }
            var b42: hl.Bytes = (@:privateAccess out61.b);
            var pos42: Int = (@:privateAccess out61.pos);
            @:privateAccess out61.pos = pos42 + 1;
            b42[pos42] = 128;
            var out62: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out62.size) < (@:privateAccess out62.pos) + 4) {
                (@:privateAccess out62.__expand(0));
            }
            (@:privateAccess out62.b).setI32((@:privateAccess out62.pos), secretPortalOpened2);
            @:privateAccess out62.pos += 4;
        }
        var challengeSucceded2: Int = this.challengeSucceded;
        if (challengeSucceded2 >= 0 && challengeSucceded2 < 128) {
            var out63: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                (@:privateAccess out63.__expand(0));
            }
            var b43: hl.Bytes = (@:privateAccess out63.b);
            var pos43: Int = (@:privateAccess out63.pos);
            @:privateAccess out63.pos = pos43 + 1;
            b43[pos43] = challengeSucceded2;
        } else {
            var out64: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                (@:privateAccess out64.__expand(0));
            }
            var b44: hl.Bytes = (@:privateAccess out64.b);
            var pos44: Int = (@:privateAccess out64.pos);
            @:privateAccess out64.pos = pos44 + 1;
            b44[pos44] = 128;
            var out65: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out65.size) < (@:privateAccess out65.pos) + 4) {
                (@:privateAccess out65.__expand(0));
            }
            (@:privateAccess out65.b).setI32((@:privateAccess out65.pos), challengeSucceded2);
            @:privateAccess out65.pos += 4;
        }
        var challengeFailed2: Int = this.challengeFailed;
        if (challengeFailed2 >= 0 && challengeFailed2 < 128) {
            var out66: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
                (@:privateAccess out66.__expand(0));
            }
            var b45: hl.Bytes = (@:privateAccess out66.b);
            var pos45: Int = (@:privateAccess out66.pos);
            @:privateAccess out66.pos = pos45 + 1;
            b45[pos45] = challengeFailed2;
        } else {
            var out67: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                (@:privateAccess out67.__expand(0));
            }
            var b46: hl.Bytes = (@:privateAccess out67.b);
            var pos46: Int = (@:privateAccess out67.pos);
            @:privateAccess out67.pos = pos46 + 1;
            b46[pos46] = 128;
            var out68: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out68.size) < (@:privateAccess out68.pos) + 4) {
                (@:privateAccess out68.__expand(0));
            }
            (@:privateAccess out68.b).setI32((@:privateAccess out68.pos), challengeFailed2);
            @:privateAccess out68.pos += 4;
        }
        var biomes2: Array<BiomeStat> = cast this.biomes;
        if (biomes2 == null) {
            var out69: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                (@:privateAccess out69.__expand(0));
            }
            var b47: hl.Bytes = (@:privateAccess out69.b);
            var pos47: Int = (@:privateAccess out69.pos);
            @:privateAccess out69.pos = pos47 + 1;
            b47[pos47] = 0;
        } else {
            var var736: Int = biomes2.length + 1;
            if (var736 >= 0 && var736 < 128) {
                var out70: haxe.io.BytesBuffer;
                out70 = __ctx.out;
                if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                    (@:privateAccess out70.__expand(0));
                }
                var b48: hl.Bytes;
                b48 = (@:privateAccess out70.b);
                var pos48: Int;
                pos48 = (@:privateAccess out70.pos);
                @:privateAccess out70.pos = pos48 + 1;
                b48[pos48] = var736;
            } else {
                var out71: haxe.io.BytesBuffer;
                out71 = __ctx.out;
                if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                    (@:privateAccess out71.__expand(0));
                }
                var b49: hl.Bytes;
                b49 = (@:privateAccess out71.b);
                var pos49: Int;
                pos49 = (@:privateAccess out71.pos);
                @:privateAccess out71.pos = pos49 + 1;
                b49[pos49] = 128;
                var out72: haxe.io.BytesBuffer;
                out72 = __ctx.out;
                if ((@:privateAccess out72.size) < (@:privateAccess out72.pos) + 4) {
                    (@:privateAccess out72.__expand(0));
                }
                (@:privateAccess out72.b).setI32((@:privateAccess out72.pos), var736);
                @:privateAccess out72.pos += 4;
            }
            for (var15 in biomes2) {
                __ctx.addKnownRef(var15);
            }
        }
        var perfectKillsChallSucceeded2: Int = this.perfectKillsChallSucceeded;
        if (perfectKillsChallSucceeded2 >= 0 && perfectKillsChallSucceeded2 < 128) {
            var out73: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                (@:privateAccess out73.__expand(0));
            }
            var b50: hl.Bytes = (@:privateAccess out73.b);
            var pos50: Int = (@:privateAccess out73.pos);
            @:privateAccess out73.pos = pos50 + 1;
            b50[pos50] = perfectKillsChallSucceeded2;
        } else {
            var out74: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                (@:privateAccess out74.__expand(0));
            }
            var b51: hl.Bytes = (@:privateAccess out74.b);
            var pos51: Int = (@:privateAccess out74.pos);
            @:privateAccess out74.pos = pos51 + 1;
            b51[pos51] = 128;
            var out75: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out75.size) < (@:privateAccess out75.pos) + 4) {
                (@:privateAccess out75.__expand(0));
            }
            (@:privateAccess out75.b).setI32((@:privateAccess out75.pos), perfectKillsChallSucceeded2);
            @:privateAccess out75.pos += 4;
        }
        var perfectKillsChallFailed2: Int = this.perfectKillsChallFailed;
        if (perfectKillsChallFailed2 >= 0 && perfectKillsChallFailed2 < 128) {
            var out76: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                (@:privateAccess out76.__expand(0));
            }
            var b52: hl.Bytes = (@:privateAccess out76.b);
            var pos52: Int = (@:privateAccess out76.pos);
            @:privateAccess out76.pos = pos52 + 1;
            b52[pos52] = perfectKillsChallFailed2;
        } else {
            var out77: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                (@:privateAccess out77.__expand(0));
            }
            var b53: hl.Bytes = (@:privateAccess out77.b);
            var pos53: Int = (@:privateAccess out77.pos);
            @:privateAccess out77.pos = pos53 + 1;
            b53[pos53] = 128;
            var out78: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out78.size) < (@:privateAccess out78.pos) + 4) {
                (@:privateAccess out78.__expand(0));
            }
            (@:privateAccess out78.b).setI32((@:privateAccess out78.pos), perfectKillsChallFailed2);
            @:privateAccess out78.pos += 4;
        }
        var timedDoorChallSucceeded2: Int = this.timedDoorChallSucceeded;
        if (timedDoorChallSucceeded2 >= 0 && timedDoorChallSucceeded2 < 128) {
            var out79: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
                (@:privateAccess out79.__expand(0));
            }
            var b54: hl.Bytes = (@:privateAccess out79.b);
            var pos54: Int = (@:privateAccess out79.pos);
            @:privateAccess out79.pos = pos54 + 1;
            b54[pos54] = timedDoorChallSucceeded2;
        } else {
            var out80: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                (@:privateAccess out80.__expand(0));
            }
            var b55: hl.Bytes = (@:privateAccess out80.b);
            var pos55: Int = (@:privateAccess out80.pos);
            @:privateAccess out80.pos = pos55 + 1;
            b55[pos55] = 128;
            var out81: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out81.size) < (@:privateAccess out81.pos) + 4) {
                (@:privateAccess out81.__expand(0));
            }
            (@:privateAccess out81.b).setI32((@:privateAccess out81.pos), timedDoorChallSucceeded2);
            @:privateAccess out81.pos += 4;
        }
        var timedDoorChallFailed2: Int = this.timedDoorChallFailed;
        if (timedDoorChallFailed2 >= 0 && timedDoorChallFailed2 < 128) {
            var out82: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                (@:privateAccess out82.__expand(0));
            }
            var b56: hl.Bytes = (@:privateAccess out82.b);
            var pos56: Int = (@:privateAccess out82.pos);
            @:privateAccess out82.pos = pos56 + 1;
            b56[pos56] = timedDoorChallFailed2;
        } else {
            var out83: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out83.pos) == (@:privateAccess out83.size)) {
                (@:privateAccess out83.__expand(0));
            }
            var b57: hl.Bytes = (@:privateAccess out83.b);
            var pos57: Int = (@:privateAccess out83.pos);
            @:privateAccess out83.pos = pos57 + 1;
            b57[pos57] = 128;
            var out84: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out84.size) < (@:privateAccess out84.pos) + 4) {
                (@:privateAccess out84.__expand(0));
            }
            (@:privateAccess out84.b).setI32((@:privateAccess out84.pos), timedDoorChallFailed2);
            @:privateAccess out84.pos += 4;
        }
        var monsters2: Array<MonsterStat> = cast this.monsters;
        if (monsters2 == null) {
            var out85: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                (@:privateAccess out85.__expand(0));
            }
            var b58: hl.Bytes = (@:privateAccess out85.b);
            var pos58: Int = (@:privateAccess out85.pos);
            @:privateAccess out85.pos = pos58 + 1;
            b58[pos58] = 0;
        } else {
            var var906: Int = monsters2.length + 1;
            if (var906 >= 0 && var906 < 128) {
                var out86: haxe.io.BytesBuffer;
                out86 = __ctx.out;
                if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                    (@:privateAccess out86.__expand(0));
                }
                var b59: hl.Bytes;
                b59 = (@:privateAccess out86.b);
                var pos59: Int;
                pos59 = (@:privateAccess out86.pos);
                @:privateAccess out86.pos = pos59 + 1;
                b59[pos59] = var906;
            } else {
                var out87: haxe.io.BytesBuffer;
                out87 = __ctx.out;
                if ((@:privateAccess out87.pos) == (@:privateAccess out87.size)) {
                    (@:privateAccess out87.__expand(0));
                }
                var b60: hl.Bytes;
                b60 = (@:privateAccess out87.b);
                var pos60: Int;
                pos60 = (@:privateAccess out87.pos);
                @:privateAccess out87.pos = pos60 + 1;
                b60[pos60] = 128;
                var out88: haxe.io.BytesBuffer;
                out88 = __ctx.out;
                if ((@:privateAccess out88.size) < (@:privateAccess out88.pos) + 4) {
                    (@:privateAccess out88.__expand(0));
                }
                (@:privateAccess out88.b).setI32((@:privateAccess out88.pos), var906);
                @:privateAccess out88.pos += 4;
            }
            for (var19 in monsters2) {
                __ctx.addKnownRef(var19);
            }
        }
        var deathByTrap2: Int = this.deathByTrap;
        if (deathByTrap2 >= 0 && deathByTrap2 < 128) {
            var out89: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                (@:privateAccess out89.__expand(0));
            }
            var b61: hl.Bytes = (@:privateAccess out89.b);
            var pos61: Int = (@:privateAccess out89.pos);
            @:privateAccess out89.pos = pos61 + 1;
            b61[pos61] = deathByTrap2;
        } else {
            var out90: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                (@:privateAccess out90.__expand(0));
            }
            var b62: hl.Bytes = (@:privateAccess out90.b);
            var pos62: Int = (@:privateAccess out90.pos);
            @:privateAccess out90.pos = pos62 + 1;
            b62[pos62] = 128;
            var out91: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out91.size) < (@:privateAccess out91.pos) + 4) {
                (@:privateAccess out91.__expand(0));
            }
            (@:privateAccess out91.b).setI32((@:privateAccess out91.pos), deathByTrap2);
            @:privateAccess out91.pos += 4;
        }
        var deathByTrapCL2: Int = this.deathByTrapCL;
        if (deathByTrapCL2 >= 0 && deathByTrapCL2 < 128) {
            var out92: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                (@:privateAccess out92.__expand(0));
            }
            var b63: hl.Bytes = (@:privateAccess out92.b);
            var pos63: Int = (@:privateAccess out92.pos);
            @:privateAccess out92.pos = pos63 + 1;
            b63[pos63] = deathByTrapCL2;
        } else {
            var out93: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out93.pos) == (@:privateAccess out93.size)) {
                (@:privateAccess out93.__expand(0));
            }
            var b64: hl.Bytes = (@:privateAccess out93.b);
            var pos64: Int = (@:privateAccess out93.pos);
            @:privateAccess out93.pos = pos64 + 1;
            b64[pos64] = 128;
            var out94: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out94.size) < (@:privateAccess out94.pos) + 4) {
                (@:privateAccess out94.__expand(0));
            }
            (@:privateAccess out94.b).setI32((@:privateAccess out94.pos), deathByTrapCL2);
            @:privateAccess out94.pos += 4;
        }
        var deathByFatalFall2: Int = this.deathByFatalFall;
        if (deathByFatalFall2 >= 0 && deathByFatalFall2 < 128) {
            var out95: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                (@:privateAccess out95.__expand(0));
            }
            var b65: hl.Bytes = (@:privateAccess out95.b);
            var pos65: Int = (@:privateAccess out95.pos);
            @:privateAccess out95.pos = pos65 + 1;
            b65[pos65] = deathByFatalFall2;
        } else {
            var out96: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                (@:privateAccess out96.__expand(0));
            }
            var b66: hl.Bytes = (@:privateAccess out96.b);
            var pos66: Int = (@:privateAccess out96.pos);
            @:privateAccess out96.pos = pos66 + 1;
            b66[pos66] = 128;
            var out97: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out97.size) < (@:privateAccess out97.pos) + 4) {
                (@:privateAccess out97.__expand(0));
            }
            (@:privateAccess out97.b).setI32((@:privateAccess out97.pos), deathByFatalFall2);
            @:privateAccess out97.pos += 4;
        }
        var deathByInfection2: Int = this.deathByInfection;
        if (deathByInfection2 >= 0 && deathByInfection2 < 128) {
            var out98: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                (@:privateAccess out98.__expand(0));
            }
            var b67: hl.Bytes = (@:privateAccess out98.b);
            var pos67: Int = (@:privateAccess out98.pos);
            @:privateAccess out98.pos = pos67 + 1;
            b67[pos67] = deathByInfection2;
        } else {
            var out99: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                (@:privateAccess out99.__expand(0));
            }
            var b68: hl.Bytes = (@:privateAccess out99.b);
            var pos68: Int = (@:privateAccess out99.pos);
            @:privateAccess out99.pos = pos68 + 1;
            b68[pos68] = 128;
            var out100: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out100.size) < (@:privateAccess out100.pos) + 4) {
                (@:privateAccess out100.__expand(0));
            }
            (@:privateAccess out100.b).setI32((@:privateAccess out100.pos), deathByInfection2);
            @:privateAccess out100.pos += 4;
        }
        var deathBySuicide2: Int = this.deathBySuicide;
        if (deathBySuicide2 >= 0 && deathBySuicide2 < 128) {
            var out101: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                (@:privateAccess out101.__expand(0));
            }
            var b69: hl.Bytes = (@:privateAccess out101.b);
            var pos69: Int = (@:privateAccess out101.pos);
            @:privateAccess out101.pos = pos69 + 1;
            b69[pos69] = deathBySuicide2;
        } else {
            var out102: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out102.pos) == (@:privateAccess out102.size)) {
                (@:privateAccess out102.__expand(0));
            }
            var b70: hl.Bytes = (@:privateAccess out102.b);
            var pos70: Int = (@:privateAccess out102.pos);
            @:privateAccess out102.pos = pos70 + 1;
            b70[pos70] = 128;
            var out103: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out103.size) < (@:privateAccess out103.pos) + 4) {
                (@:privateAccess out103.__expand(0));
            }
            (@:privateAccess out103.b).setI32((@:privateAccess out103.pos), deathBySuicide2);
            @:privateAccess out103.pos += 4;
        }
        var cellsLost2: Int = this.cellsLost;
        if (cellsLost2 >= 0 && cellsLost2 < 128) {
            var out104: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out104.pos) == (@:privateAccess out104.size)) {
                (@:privateAccess out104.__expand(0));
            }
            var b71: hl.Bytes = (@:privateAccess out104.b);
            var pos71: Int = (@:privateAccess out104.pos);
            @:privateAccess out104.pos = pos71 + 1;
            b71[pos71] = cellsLost2;
        } else {
            var out105: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out105.pos) == (@:privateAccess out105.size)) {
                (@:privateAccess out105.__expand(0));
            }
            var b72: hl.Bytes = (@:privateAccess out105.b);
            var pos72: Int = (@:privateAccess out105.pos);
            @:privateAccess out105.pos = pos72 + 1;
            b72[pos72] = 128;
            var out106: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out106.size) < (@:privateAccess out106.pos) + 4) {
                (@:privateAccess out106.__expand(0));
            }
            (@:privateAccess out106.b).setI32((@:privateAccess out106.pos), cellsLost2);
            @:privateAccess out106.pos += 4;
        }
        var var1129: Int = (this.invalidCdb ? 1 : 0);
        var out107: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out107.pos) == (@:privateAccess out107.size)) {
            (@:privateAccess out107.__expand(0));
        }
        var b73: hl.Bytes = (@:privateAccess out107.b);
        var pos73: Int = (@:privateAccess out107.pos);
        @:privateAccess out107.pos = pos73 + 1;
        b73[pos73] = var1129;
        var biomesTransitions2: Array<{ var from: String; var to: String; }> = cast this.biomesTransitions;
        if (biomesTransitions2 == null) {
            var out108: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                (@:privateAccess out108.__expand(0));
            }
            var b74: hl.Bytes = (@:privateAccess out108.b);
            var pos74: Int = (@:privateAccess out108.pos);
            @:privateAccess out108.pos = pos74 + 1;
            b74[pos74] = 0;
        } else {
            var var1150: Int = biomesTransitions2.length + 1;
            if (var1150 >= 0 && var1150 < 128) {
                var out109: haxe.io.BytesBuffer;
                out109 = __ctx.out;
                if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                    (@:privateAccess out109.__expand(0));
                }
                var b75: hl.Bytes;
                b75 = (@:privateAccess out109.b);
                var pos75: Int;
                pos75 = (@:privateAccess out109.pos);
                @:privateAccess out109.pos = pos75 + 1;
                b75[pos75] = var1150;
            } else {
                var out110: haxe.io.BytesBuffer;
                out110 = __ctx.out;
                if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                    (@:privateAccess out110.__expand(0));
                }
                var b76: hl.Bytes;
                b76 = (@:privateAccess out110.b);
                var pos76: Int;
                pos76 = (@:privateAccess out110.pos);
                @:privateAccess out110.pos = pos76 + 1;
                b76[pos76] = 128;
                var out111: haxe.io.BytesBuffer;
                out111 = __ctx.out;
                if ((@:privateAccess out111.size) < (@:privateAccess out111.pos) + 4) {
                    (@:privateAccess out111.__expand(0));
                }
                (@:privateAccess out111.b).setI32((@:privateAccess out111.pos), var1150);
                @:privateAccess out111.pos += 4;
            }
            for (var21 in biomesTransitions2) {
                if (var21 == null) {
                    var out112: haxe.io.BytesBuffer;
                    out112 = __ctx.out;
                    if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                        (@:privateAccess out112.__expand(0));
                    }
                    var b77: hl.Bytes;
                    b77 = (@:privateAccess out112.b);
                    var pos77: Int;
                    pos77 = (@:privateAccess out112.pos);
                    @:privateAccess out112.pos = pos77 + 1;
                    b77[pos77] = 0;
                } else {
                    var var1195: Int;
                    var1195 = 0;
                    if (var21.from != null) {
                        var1195 = var1195 | 1;
                    }
                    if (var21.to != null) {
                        var1195 = var1195 | 2;
                    }
                    var var1203: Int;
                    var1203 = var1195 + 1;
                    if (var1195 + 1 >= 0 && var1195 + 1 < 128) {
                        var out113: haxe.io.BytesBuffer;
                        out113 = __ctx.out;
                        if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                            (@:privateAccess out113.__expand(0));
                        }
                        var b78: hl.Bytes;
                        b78 = (@:privateAccess out113.b);
                        var pos78: Int;
                        pos78 = (@:privateAccess out113.pos);
                        @:privateAccess out113.pos = pos78 + 1;
                        b78[pos78] = var1203;
                    } else {
                        var out114: haxe.io.BytesBuffer;
                        out114 = __ctx.out;
                        if ((@:privateAccess out114.pos) == (@:privateAccess out114.size)) {
                            (@:privateAccess out114.__expand(0));
                        }
                        var b79: hl.Bytes;
                        b79 = (@:privateAccess out114.b);
                        var pos79: Int;
                        pos79 = (@:privateAccess out114.pos);
                        @:privateAccess out114.pos = pos79 + 1;
                        b79[pos79] = 128;
                        var out115: haxe.io.BytesBuffer;
                        out115 = __ctx.out;
                        var pos80: Int;
                        pos80 = (@:privateAccess out115.pos);
                        if ((@:privateAccess out115.size) < (@:privateAccess out115.pos) + 4) {
                            (@:privateAccess out115.__expand(0));
                        }
                        var b80: hl.Bytes;
                        b80 = (@:privateAccess out115.b);
                        var pos81: Int;
                        pos81 = (@:privateAccess out115.pos);
                        b80.setI32((@:privateAccess out115.pos), var1203);
                        var pos82: Int;
                        pos82 = (@:privateAccess out115.pos);
                        @:privateAccess out115.pos += 4;
                    }
                    if (var1195 & 1 != 0) {
                        var from2: String;
                        from2 = var21.from;
                        if (from2 == null) {
                            var out116: haxe.io.BytesBuffer;
                            out116 = __ctx.out;
                            if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                                (@:privateAccess out116.__expand(0));
                            }
                            var b81: hl.Bytes;
                            b81 = (@:privateAccess out116.b);
                            var pos83: Int;
                            pos83 = (@:privateAccess out116.pos);
                            @:privateAccess out116.pos = pos83 + 1;
                            b81[pos83] = 0;
                        } else {
                            var ofString3: haxe.io.Bytes;
                            ofString3 = haxe.io.Bytes.ofString(from2, null);
                            var length2: Int;
                            length2 = ofString3.length;
                            var var1249: Int;
                            var1249 = ofString3.length + 1;
                            if (var1249 >= 0 && var1249 < 128) {
                                var out117: haxe.io.BytesBuffer;
                                out117 = __ctx.out;
                                if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                                    (@:privateAccess out117.__expand(0));
                                }
                                var b82: hl.Bytes;
                                b82 = (@:privateAccess out117.b);
                                var pos84: Int;
                                pos84 = (@:privateAccess out117.pos);
                                @:privateAccess out117.pos = pos84 + 1;
                                b82[pos84] = var1249;
                            } else {
                                var out118: haxe.io.BytesBuffer;
                                out118 = __ctx.out;
                                if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                                    (@:privateAccess out118.__expand(0));
                                }
                                var b83: hl.Bytes;
                                b83 = (@:privateAccess out118.b);
                                var pos85: Int;
                                pos85 = (@:privateAccess out118.pos);
                                @:privateAccess out118.pos = pos85 + 1;
                                b83[pos85] = 128;
                                var out119: haxe.io.BytesBuffer;
                                out119 = __ctx.out;
                                var pos86: Int;
                                pos86 = (@:privateAccess out119.pos);
                                if ((@:privateAccess out119.size) < (@:privateAccess out119.pos) + 4) {
                                    (@:privateAccess out119.__expand(0));
                                }
                                var b84: hl.Bytes;
                                b84 = (@:privateAccess out119.b);
                                var pos87: Int;
                                pos87 = (@:privateAccess out119.pos);
                                b84.setI32((@:privateAccess out119.pos), var1249);
                                var pos88: Int;
                                pos88 = (@:privateAccess out119.pos);
                                @:privateAccess out119.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                        }
                    }
                    if (var1195 & 2 != 0) {
                        var to2: String;
                        to2 = var21.to;
                        if (to2 == null) {
                            var out120: haxe.io.BytesBuffer;
                            out120 = __ctx.out;
                            if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                                (@:privateAccess out120.__expand(0));
                            }
                            var b85: hl.Bytes;
                            b85 = (@:privateAccess out120.b);
                            var pos89: Int;
                            pos89 = (@:privateAccess out120.pos);
                            @:privateAccess out120.pos = pos89 + 1;
                            b85[pos89] = 0;
                        } else {
                            var ofString4: haxe.io.Bytes;
                            ofString4 = haxe.io.Bytes.ofString(to2, null);
                            var length3: Int;
                            length3 = ofString4.length;
                            var var1301: Int;
                            var1301 = ofString4.length + 1;
                            if (var1301 >= 0 && var1301 < 128) {
                                var out121: haxe.io.BytesBuffer;
                                out121 = __ctx.out;
                                if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                                    (@:privateAccess out121.__expand(0));
                                }
                                var b86: hl.Bytes;
                                b86 = (@:privateAccess out121.b);
                                var pos90: Int;
                                pos90 = (@:privateAccess out121.pos);
                                @:privateAccess out121.pos = pos90 + 1;
                                b86[pos90] = var1301;
                            } else {
                                var out122: haxe.io.BytesBuffer;
                                out122 = __ctx.out;
                                if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                                    (@:privateAccess out122.__expand(0));
                                }
                                var b87: hl.Bytes;
                                b87 = (@:privateAccess out122.b);
                                var pos91: Int;
                                pos91 = (@:privateAccess out122.pos);
                                @:privateAccess out122.pos = pos91 + 1;
                                b87[pos91] = 128;
                                var out123: haxe.io.BytesBuffer;
                                out123 = __ctx.out;
                                var pos92: Int;
                                pos92 = (@:privateAccess out123.pos);
                                if ((@:privateAccess out123.size) < (@:privateAccess out123.pos) + 4) {
                                    (@:privateAccess out123.__expand(0));
                                }
                                var b88: hl.Bytes;
                                b88 = (@:privateAccess out123.b);
                                var pos93: Int;
                                pos93 = (@:privateAccess out123.pos);
                                b88.setI32((@:privateAccess out123.pos), var1301);
                                var pos94: Int;
                                pos94 = (@:privateAccess out123.pos);
                                @:privateAccess out123.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                        }
                    }
                }
            }
        }
        __ctx.addKnownRef(this.bossRushData);
        __ctx.addKnownRef(this.speedrunData);
        var incentivizedBiomesStats2: haxe.Constraints.IMap<Dynamic, Dynamic> = this.incentivizedBiomesStats;
        if (incentivizedBiomesStats2 == null) {
            var out124: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
                (@:privateAccess out124.__expand(0));
            }
            var b89: hl.Bytes = (@:privateAccess out124.b);
            var pos95: Int = (@:privateAccess out124.pos);
            @:privateAccess out124.pos = pos95 + 1;
            b89[pos95] = 0;
        } else {
            var var1349: Array<String> = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = incentivizedBiomesStats2.keys();
            while (keys2.hasNext()) {
                var1349.push(keys2.next());
            }
            var var1355: Int = var1349.length + 1;
            if (var1355 >= 0 && var1355 < 128) {
                var out125: haxe.io.BytesBuffer;
                out125 = __ctx.out;
                if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                    (@:privateAccess out125.__expand(0));
                }
                var b90: hl.Bytes;
                b90 = (@:privateAccess out125.b);
                var pos96: Int;
                pos96 = (@:privateAccess out125.pos);
                @:privateAccess out125.pos = pos96 + 1;
                b90[pos96] = var1355;
            } else {
                var out126: haxe.io.BytesBuffer;
                out126 = __ctx.out;
                if ((@:privateAccess out126.pos) == (@:privateAccess out126.size)) {
                    (@:privateAccess out126.__expand(0));
                }
                var b91: hl.Bytes;
                b91 = (@:privateAccess out126.b);
                var pos97: Int;
                pos97 = (@:privateAccess out126.pos);
                @:privateAccess out126.pos = pos97 + 1;
                b91[pos97] = 128;
                var out127: haxe.io.BytesBuffer;
                out127 = __ctx.out;
                if ((@:privateAccess out127.size) < (@:privateAccess out127.pos) + 4) {
                    (@:privateAccess out127.__expand(0));
                }
                (@:privateAccess out127.b).setI32((@:privateAccess out127.pos), var1355);
                @:privateAccess out127.pos += 4;
            }
            for (var1389 in var1349) {
                if (var1389 == null) {
                    var out128: haxe.io.BytesBuffer;
                    out128 = __ctx.out;
                    if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                        (@:privateAccess out128.__expand(0));
                    }
                    var b92: hl.Bytes;
                    b92 = (@:privateAccess out128.b);
                    var pos98: Int;
                    pos98 = (@:privateAccess out128.pos);
                    @:privateAccess out128.pos = pos98 + 1;
                    b92[pos98] = 0;
                } else {
                    var ofString5: haxe.io.Bytes;
                    ofString5 = haxe.io.Bytes.ofString(var1389, null);
                    var length4: Int;
                    length4 = ofString5.length;
                    var var1405: Int;
                    var1405 = ofString5.length + 1;
                    if (var1405 >= 0 && var1405 < 128) {
                        var out129: haxe.io.BytesBuffer;
                        out129 = __ctx.out;
                        if ((@:privateAccess out129.pos) == (@:privateAccess out129.size)) {
                            (@:privateAccess out129.__expand(0));
                        }
                        var b93: hl.Bytes;
                        b93 = (@:privateAccess out129.b);
                        var pos99: Int;
                        pos99 = (@:privateAccess out129.pos);
                        @:privateAccess out129.pos = pos99 + 1;
                        b93[pos99] = var1405;
                    } else {
                        var out130: haxe.io.BytesBuffer;
                        out130 = __ctx.out;
                        if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                            (@:privateAccess out130.__expand(0));
                        }
                        var b94: hl.Bytes;
                        b94 = (@:privateAccess out130.b);
                        var pos100: Int;
                        pos100 = (@:privateAccess out130.pos);
                        @:privateAccess out130.pos = pos100 + 1;
                        b94[pos100] = 128;
                        var out131: haxe.io.BytesBuffer;
                        out131 = __ctx.out;
                        var pos101: Int;
                        pos101 = (@:privateAccess out131.pos);
                        if ((@:privateAccess out131.size) < (@:privateAccess out131.pos) + 4) {
                            (@:privateAccess out131.__expand(0));
                        }
                        var b95: hl.Bytes;
                        b95 = (@:privateAccess out131.b);
                        var pos102: Int;
                        pos102 = (@:privateAccess out131.pos);
                        b95.setI32((@:privateAccess out131.pos), var1405);
                        var pos103: Int;
                        pos103 = (@:privateAccess out131.pos);
                        @:privateAccess out131.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                }
                var get2: Dynamic;
                get2 = incentivizedBiomesStats2.get(var1389);
                var var31: Float;
                var31 = cast(get2, Float);
                var out132: haxe.io.BytesBuffer;
                out132 = __ctx.out;
                var pos104: Int;
                pos104 = (@:privateAccess out132.pos);
                if ((@:privateAccess out132.size) < (@:privateAccess out132.pos) + 4) {
                    (@:privateAccess out132.__expand(0));
                }
                var pos105: Int;
                pos105 = (@:privateAccess out132.pos);
                if ((@:privateAccess out132.pos) & 3 == 0) {
                    (@:privateAccess out132.b).setF32((@:privateAccess out132.pos), var31);
                } else {
                    var bytesAlignBuffer: hl.Bytes;
                    bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                    var var1455: Single;
                    var1455 = var31;
                    bytesAlignBuffer.setF32(0, var1455);
                    ((@:privateAccess out132.b)).blit((@:privateAccess out132.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                }
                var pos106: Int;
                pos106 = (@:privateAccess out132.pos);
                @:privateAccess out132.pos += 4;
            }
        }
        var statsDataVersion2: Int = this.statsDataVersion;
        if (statsDataVersion2 >= 0 && statsDataVersion2 < 128) {
            var out133: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out133.pos) == (@:privateAccess out133.size)) {
                (@:privateAccess out133.__expand(0));
            }
            var b96: hl.Bytes = (@:privateAccess out133.b);
            var pos107: Int = (@:privateAccess out133.pos);
            @:privateAccess out133.pos = pos107 + 1;
            b96[pos107] = statsDataVersion2;
        } else {
            var out134: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                (@:privateAccess out134.__expand(0));
            }
            var b97: hl.Bytes = (@:privateAccess out134.b);
            var pos108: Int = (@:privateAccess out134.pos);
            @:privateAccess out134.pos = pos108 + 1;
            b97[pos108] = 128;
            var out135: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out135.size) < (@:privateAccess out135.pos) + 4) {
                (@:privateAccess out135.__expand(0));
            }
            (@:privateAccess out135.b).setI32((@:privateAccess out135.pos), statsDataVersion2);
            @:privateAccess out135.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("runs");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("scoringRuns");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("runsCompleted");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("greaterQuantityGold");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("greaterQuantityCell");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("teleportation");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("goldEarned");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("goldSpent");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cellsEarned");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cellsSpent");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("healUsed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("curseSurvived");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("dailyRunWon");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("lastDailyRunWon");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("weaponBlueprintBring");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("activeBlueprintBring");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("perksBlueprintBring");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("normalChestOpened");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cursedChestOpened");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("secretPortalOpened");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("challengeSucceded");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("challengeFailed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("biomes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("BiomeStat") : Dynamic)));
        schema.fieldsNames.push("perfectKillsChallSucceeded");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("perfectKillsChallFailed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("timedDoorChallSucceeded");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("timedDoorChallFailed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("monsters");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("MonsterStat") : Dynamic)));
        schema.fieldsNames.push("deathByTrap");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("deathByTrapCL");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("deathByFatalFall");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("deathByInfection");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("deathBySuicide");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cellsLost");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("invalidCdb");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("biomesTransitions");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var8[0] = cast { name: "from", opt: false, type: hxbit.PropTypeDesc.PString };
        var8[1] = cast { name: "to", opt: false, type: hxbit.PropTypeDesc.PString };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)) : Dynamic)));
        schema.fieldsNames.push("bossRushData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.bossRush.BossRushData"));
        schema.fieldsNames.push("speedrunData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.SpeedrunData"));
        schema.fieldsNames.push("incentivizedBiomesStats");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("statsDataVersion");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(UserStats.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.invalidCdb = false;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var4: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var75: Int = input2.get(inPos2);
        if (var75 == 128) {
            var75 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.set_runs(var75);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var85: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var87: Int = input3.get(inPos4);
        if (var87 == 128) {
            var87 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.scoringRuns = var87;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var96: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var98: Int = input4.get(inPos5);
        if (var98 == 128) {
            var98 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.set_runsCompleted(var98);
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var108: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var110: Int = input5.get(inPos6);
        if (var110 == 128) {
            var110 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.greaterQuantityGold = var110;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var119: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var121: Int = input6.get(inPos7);
        if (var121 == 128) {
            var121 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.greaterQuantityCell = var121;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var130: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var132: Int = input7.get(inPos8);
        if (var132 == 128) {
            var132 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.teleportation = var132;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var141: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var143: Int = input8.get(inPos9);
        if (var143 == 128) {
            var143 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.goldEarned = var143;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var152: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var154: Int = input9.get(inPos10);
        if (var154 == 128) {
            var154 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.goldSpent = var154;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        var var163: Int = inPos11;
        __ctx.inPos = inPos11 + 1;
        var var165: Int = input10.get(inPos11);
        if (var165 == 128) {
            var165 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cellsEarned = var165;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        var var174: Int = inPos12;
        __ctx.inPos = inPos12 + 1;
        var var176: Int = input11.get(inPos12);
        if (var176 == 128) {
            var176 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cellsSpent = var176;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        var var185: Int = inPos13;
        __ctx.inPos = inPos13 + 1;
        var var187: Int = input12.get(inPos13);
        if (var187 == 128) {
            var187 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.healUsed = var187;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        var var196: Int = inPos14;
        __ctx.inPos = inPos14 + 1;
        var var198: Int = input13.get(inPos14);
        if (var198 == 128) {
            var198 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.set_curseSurvived(var198);
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var208: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var210: Int = input14.get(inPos15);
        if (var210 == 128) {
            var210 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.dailyRunWon = var210;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos16: Int = __ctx.inPos;
        var var219: Int = inPos16;
        __ctx.inPos = inPos16 + 1;
        var var221: Int = input15.get(inPos16);
        if (var221 == 128) {
            var221 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var21: String;
        if (var221 == 0) {
            var21 = null;
        } else {
            var21 = __ctx.input.getString(__ctx.inPos, var221 - 1, null);
            __ctx.inPos += var221 - 1;
        }
        this.lastDailyRunWon = var21;
        var input16: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        var var236: Int = inPos17;
        __ctx.inPos = inPos17 + 1;
        var var238: Int = input16.get(inPos17);
        if (var238 == 128) {
            var238 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.weaponBlueprintBring = var238;
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos18: Int = __ctx.inPos;
        var var247: Int = inPos18;
        __ctx.inPos = inPos18 + 1;
        var var249: Int = input17.get(inPos18);
        if (var249 == 128) {
            var249 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.activeBlueprintBring = var249;
        var input18: haxe.io.Bytes = __ctx.input;
        var inPos19: Int = __ctx.inPos;
        var var258: Int = inPos19;
        __ctx.inPos = inPos19 + 1;
        var var260: Int = input18.get(inPos19);
        if (var260 == 128) {
            var260 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.perksBlueprintBring = var260;
        var input19: haxe.io.Bytes = __ctx.input;
        var inPos20: Int = __ctx.inPos;
        var var269: Int = inPos20;
        __ctx.inPos = inPos20 + 1;
        var var271: Int = input19.get(inPos20);
        if (var271 == 128) {
            var271 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.normalChestOpened = var271;
        var input20: haxe.io.Bytes = __ctx.input;
        var inPos21: Int = __ctx.inPos;
        var var280: Int = inPos21;
        __ctx.inPos = inPos21 + 1;
        var var282: Int = input20.get(inPos21);
        if (var282 == 128) {
            var282 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cursedChestOpened = var282;
        var input21: haxe.io.Bytes = __ctx.input;
        var inPos22: Int = __ctx.inPos;
        var var291: Int = inPos22;
        __ctx.inPos = inPos22 + 1;
        var var293: Int = input21.get(inPos22);
        if (var293 == 128) {
            var293 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.secretPortalOpened = var293;
        var input22: haxe.io.Bytes = __ctx.input;
        var inPos23: Int = __ctx.inPos;
        var var302: Int = inPos23;
        __ctx.inPos = inPos23 + 1;
        var var304: Int = input22.get(inPos23);
        if (var304 == 128) {
            var304 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.challengeSucceded = var304;
        var input23: haxe.io.Bytes = __ctx.input;
        var inPos24: Int = __ctx.inPos;
        var var313: Int = inPos24;
        __ctx.inPos = inPos24 + 1;
        var var315: Int = input23.get(inPos24);
        if (var315 == 128) {
            var315 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.challengeFailed = var315;
        var input24: haxe.io.Bytes = __ctx.input;
        var inPos25: Int = __ctx.inPos;
        var var324: Int = inPos25;
        __ctx.inPos = inPos25 + 1;
        var var326: Int = input24.get(inPos25);
        if (var326 == 128) {
            var326 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var34: Array<BiomeStat>;
        if (var326 == 0) {
            var34 = null;
        } else {
            var34 = ([] : Array<BiomeStat>);
            var var337: Int = var326 - 1;
            for (var37 in 0...var337) {
                var e0: BiomeStat;
                e0 = (cast __ctx.getRef(BiomeStat, BiomeStat.__clid) : BiomeStat);
                var34[var37] = e0;
            }
        }
        this.biomes = var34;
        var input25: haxe.io.Bytes = __ctx.input;
        var inPos26: Int = __ctx.inPos;
        var var341: Int = inPos26;
        __ctx.inPos = inPos26 + 1;
        var var343: Int = input25.get(inPos26);
        if (var343 == 128) {
            var343 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.perfectKillsChallSucceeded = var343;
        var input26: haxe.io.Bytes = __ctx.input;
        var inPos27: Int = __ctx.inPos;
        var var353: Int = inPos27;
        __ctx.inPos = inPos27 + 1;
        var var355: Int = input26.get(inPos27);
        if (var355 == 128) {
            var355 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.perfectKillsChallFailed = var355;
        var input27: haxe.io.Bytes = __ctx.input;
        var inPos28: Int = __ctx.inPos;
        var var365: Int = inPos28;
        __ctx.inPos = inPos28 + 1;
        var var367: Int = input27.get(inPos28);
        if (var367 == 128) {
            var367 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.timedDoorChallSucceeded = var367;
        var input28: haxe.io.Bytes = __ctx.input;
        var inPos29: Int = __ctx.inPos;
        var var377: Int = inPos29;
        __ctx.inPos = inPos29 + 1;
        var var379: Int = input28.get(inPos29);
        if (var379 == 128) {
            var379 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.timedDoorChallFailed = var379;
        var input29: haxe.io.Bytes = __ctx.input;
        var inPos30: Int = __ctx.inPos;
        var var389: Int = inPos30;
        __ctx.inPos = inPos30 + 1;
        var var391: Int = input29.get(inPos30);
        if (var391 == 128) {
            var391 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var400: Array<MonsterStat>;
        if (var391 == 0) {
            var400 = null;
        } else {
            var400 = ([] : Array<MonsterStat>);
            var var406: Int = var391 - 1;
            for (var45 in 0...var406) {
                var e01: MonsterStat;
                e01 = (cast __ctx.getRef(MonsterStat, MonsterStat.__clid) : MonsterStat);
                var400[var45] = e01;
            }
        }
        this.monsters = var400;
        var input30: haxe.io.Bytes = __ctx.input;
        var inPos31: Int = __ctx.inPos;
        var var411: Int = inPos31;
        __ctx.inPos = inPos31 + 1;
        var var413: Int = input30.get(inPos31);
        if (var413 == 128) {
            var413 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.deathByTrap = var413;
        var input31: haxe.io.Bytes = __ctx.input;
        var inPos32: Int = __ctx.inPos;
        var var423: Int = inPos32;
        __ctx.inPos = inPos32 + 1;
        var var425: Int = input31.get(inPos32);
        if (var425 == 128) {
            var425 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.deathByTrapCL = var425;
        var input32: haxe.io.Bytes = __ctx.input;
        var inPos33: Int = __ctx.inPos;
        var var435: Int = inPos33;
        __ctx.inPos = inPos33 + 1;
        var var437: Int = input32.get(inPos33);
        if (var437 == 128) {
            var437 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.deathByFatalFall = var437;
        var input33: haxe.io.Bytes = __ctx.input;
        var inPos34: Int = __ctx.inPos;
        var var447: Int = inPos34;
        __ctx.inPos = inPos34 + 1;
        var var449: Int = input33.get(inPos34);
        if (var449 == 128) {
            var449 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.deathByInfection = var449;
        var input34: haxe.io.Bytes = __ctx.input;
        var inPos35: Int = __ctx.inPos;
        var var459: Int = inPos35;
        __ctx.inPos = inPos35 + 1;
        var var461: Int = input34.get(inPos35);
        if (var461 == 128) {
            var461 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.deathBySuicide = var461;
        var input35: haxe.io.Bytes = __ctx.input;
        var inPos36: Int = __ctx.inPos;
        var var471: Int = inPos36;
        __ctx.inPos = inPos36 + 1;
        var var473: Int = input35.get(inPos36);
        if (var473 == 128) {
            var473 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cellsLost = var473;
        var input36: haxe.io.Bytes = __ctx.input;
        var inPos37: Int = __ctx.inPos;
        __ctx.inPos = inPos37 + 1;
        this.invalidCdb = input36.get(inPos37) != 0;
        var input37: haxe.io.Bytes = __ctx.input;
        var inPos38: Int = __ctx.inPos;
        var var488: Int = inPos38;
        __ctx.inPos = inPos38 + 1;
        var var490: Int = input37.get(inPos38);
        if (var490 == 128) {
            var490 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var498: Array<{ var from: String; var to: String; }>;
        if (var490 == 0) {
            var498 = null;
        } else {
            var498 = ([] : Array<{ var from: String; var to: String; }>);
            var var504: Int = var490 - 1;
            for (var55 in 0...var504) {
                var input38: haxe.io.Bytes;
                input38 = __ctx.input;
                var inPos3: Int;
                inPos3 = __ctx.inPos;
                var var57: Int;
                var57 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var var507: Int;
                var507 = input38.get(inPos3);
                if (var507 == 128) {
                    var507 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var e02: { var from: String; var to: String; };
                if (var507 == 0) {
                    e02 = null;
                } else {
                    var var515: Int;
                    var515 = var507 - 1;
                    var var516: String;
                    var516 = null;
                    var var23: String;
                    var23 = null;
                    if (var515 & 1 != 0) {
                        var input39: haxe.io.Bytes;
                        input39 = __ctx.input;
                        var inPos39: Int;
                        inPos39 = __ctx.inPos;
                        var var522: Int;
                        var522 = inPos39;
                        __ctx.inPos = inPos39 + 1;
                        var var524: Int;
                        var524 = input39.get(inPos39);
                        if (var524 == 128) {
                            var524 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var var63: String;
                        if (var524 == 0) {
                            var63 = null;
                        } else {
                            var63 = __ctx.input.getString(__ctx.inPos, var524 - 1, null);
                            __ctx.inPos += var524 - 1;
                        }
                        var23 = var63;
                    }
                    if (var515 & 2 != 0) {
                        var input40: haxe.io.Bytes;
                        input40 = __ctx.input;
                        var inPos40: Int;
                        inPos40 = __ctx.inPos;
                        var var543: Int;
                        var543 = inPos40;
                        __ctx.inPos = inPos40 + 1;
                        var var545: Int;
                        var545 = input40.get(inPos40);
                        if (var545 == 128) {
                            var545 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var var555: String;
                        if (var545 == 0) {
                            var555 = null;
                        } else {
                            var555 = __ctx.input.getString(__ctx.inPos, var545 - 1, null);
                            __ctx.inPos += var545 - 1;
                        }
                        var516 = var555;
                    }
                    e02 = { from: var23, to: var516 };
                }
                var498[var55] = e02;
            }
        }
        this.biomesTransitions = var498;
        this.bossRushData = (cast __ctx.getRef(tool.bossRush.BossRushData, tool.bossRush.BossRushData.__clid) : tool.bossRush.BossRushData);
        this.speedrunData = (cast __ctx.getRef(tool.SpeedrunData, tool.SpeedrunData.__clid) : tool.SpeedrunData);
        var input41: haxe.io.Bytes = __ctx.input;
        var inPos41: Int = __ctx.inPos;
        var var570: Int = inPos41;
        __ctx.inPos = inPos41 + 1;
        var var572: Int = input41.get(inPos41);
        if (var572 == 128) {
            var572 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var580: Int = var572;
        var var70: haxe.Constraints.IMap<Dynamic, Dynamic>;
        if (var572 == 0) {
            var70 = null;
        } else {
            var70 = new haxe.ds.StringMap<Dynamic>();
            while (true) {
                var580--;
                if (var580 <= 0) {
                    break;
                }
                var input42: haxe.io.Bytes;
                input42 = __ctx.input;
                var inPos42: Int;
                inPos42 = __ctx.inPos;
                var var585: Int;
                var585 = inPos42;
                __ctx.inPos = inPos42 + 1;
                var var587: Int;
                var587 = input42.get(inPos42);
                if (var587 == 128) {
                    var587 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var k0: String;
                if (var587 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var587 - 1, null);
                    __ctx.inPos += var587 - 1;
                }
                var v0: Float;
                v0 = __ctx.input.getFloat(__ctx.inPos);
                __ctx.inPos += 4;
                var70.set(k0, v0);
            }
        }
        this.incentivizedBiomesStats = var70;
        var input43: haxe.io.Bytes = __ctx.input;
        var inPos43: Int = __ctx.inPos;
        var var610: Int = inPos43;
        __ctx.inPos = inPos43 + 1;
        var var612: Int = input43.get(inPos43);
        if (var612 == 128) {
            var612 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.statsDataVersion = var612;
    }
}

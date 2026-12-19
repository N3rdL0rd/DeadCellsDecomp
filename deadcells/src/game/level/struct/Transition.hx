// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.T_AfterBridge;
import level.struct.T_AfterDeathArena;
import level.struct.T_AfterSwamp;
import level.struct.T_AfterTumulus;
import level.struct.T_Bank;
import libs.Rand;

class Transition extends level.LevelStruct {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public function get_bankChance(): Float {
        return (this.lInfos.worldDepth + 1) / (cast 7);
    }

    public override function applyDifficulty(): Void {
        super.applyDifficulty();
        if (this.nodes.exists("Healing")) {
            var n: RoomNode = super.getId("Healing");
            var br_healFountainLockLevel2: Int = this.user.br_healFountainLockLevel();
            var var8: Null<Int>;
            var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
            var var28: Bool;
            var var74: Null<Int>;
            var lInfosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
            var var87: Bool;
            switch (br_healFountainLockLevel2) {
                case 0:
                case 1:
                    var8 = 4;
                    lInfosFlagsProps = this.lInfos.flagsProps;
                    if (var8 != null) {
                        var28 = lInfosFlagsProps.genFlags & 1 << cast(var8, Int) != 0;
                    } else {
                        if (null != null) {
                            var28 = lInfosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var28 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var28 = lInfosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var28 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (!var28) {
                        n.addGenData({ broken: true });
                        n.addGenData({ flaskRefill: true });
                    }
                case 2:
                    n.addGenData({ broken: true });
                    n.addGenData({ flaskRefill: true });
                case 3:
                    n.addGenData({ broken: true });
                    var74 = 5;
                    lInfosFlagsProps2 = this.lInfos.flagsProps;
                    if (var74 != null) {
                        var87 = lInfosFlagsProps2.genFlags & 1 << cast(var74, Int) != 0;
                    } else {
                        if (null != null) {
                            var87 = lInfosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var87 = lInfosFlagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var87 = lInfosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var87 = null == null || lInfosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (var87) {
                        n.addGenData({ flaskRefill: true });
                    }
                case 4:
                    n.addGenData({ broken: true });
            }
        }
    }

    public override function buildZChallengeDoors(): Void {
        super.buildZChallengeDoors();
        var r: RoomNode = super.getId("start");
        if (r != null) {
            super.createZChallengeAfter(super.getId("start"), false, null, null, null);
        }
    }

    public override function buildSecondaryRooms(): Void {
        super.buildSecondaryRooms();
        var var3: Null<Int> = 6;
        var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
        var var10: Bool;
        if (var3 != null) {
            var10 = lInfosFlagsProps.genFlags & 1 << cast(var3, Int) != 0;
        } else {
            if (null != null) {
                var10 = lInfosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var10 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var10 = lInfosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var10 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var10) {
            super.createNode("Blacksmith", null, null, null).addBefore(super.getId("Collector"), null);
        } else {
            var userStory: tool.StoryManager = this.user.story;
            var var66: Null<Int> = (userStory.counters.exists("sawForge") ? userStory.counters.get("sawForge") : 0);
            if (var66 == 1) {
                super.createNode("SmallBlacksmith", null, null, null).addAfter(super.getId("Collector"), null);
            }
        }
        if (this.checkForBank()) {
            this.user.game.data.hasBankAppeared = true;
            if (Std.is(this, T_Bank)) {
                return;
            }
            if (!Std.is(this, T_AfterBridge) && !Std.is(this, T_AfterDeathArena) && !Std.is(this, T_AfterSwamp)) {
                if (Std.is(this, T_AfterTumulus)) {
                    super.createNode("BankEntrance", null, null, null).addAfter(super.getId("elevatorExit"), null);
                    return;
                }
                super.createNode("BankEntrance", null, null, null).addAfter(super.getId("Healing"), null);
            } else {
                super.createNode("BankEntrance", null, null, null).addBefore(super.getId("exit"), null);
                return;
            }
        }
    }

    public override function finalize(): Void {
        super.finalize();
        this.addTwitchDoorBeforeExits();
    }

    public function addTwitchDoorBeforeExits(): Void {
        if (pr.Game.ME == null || !pr.Game.ME.data._twitchMode) {
            return;
        }
        var all2: Array<RoomNode> = cast this.all;
        for (r in all2) {
            if (r.rType == "Exit") {
                this.createTwitchDoor().addBefore(r, null);
            }
        }
    }

    public function createTwitchDoor(): RoomNode {
        return super.createNode("TwitchDoor", null, 1, null);
    }

    public function checkForBank(): Bool {
        var var8: Null<Int>;
        var var43: Bool;
        var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
        var all2: Array<Dynamic>;
        var dataLevel2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var39: Bool;
        var dataLevel3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var get2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        if (!(1.0 < this.get_bankChance())) {
            var userStory: tool.StoryManager = pr.Game.ME.user.story;
            if (userStory.counters.exists("BankUnlockPopUp")) {
                var8 = userStory.counters.get("BankUnlockPopUp");
            } else {
                var8 = 0;
            }
            var43 = var8 != 1;
        } else {
            var43 = true;
        }
        if (var43) {
            return false;
        }
        var seenALevelFromNextDepth: Bool = false;
        var nextLevel: { var gates: Int; var level: String; } = null;
        for (nextLevel_it in this.lInfos.nextLevels) {
            nextLevel = nextLevel_it;
            dataLevel = Data.level;
            all2 = dataLevel.all;
            for (lvl in (cast (cast (dataLevel.all)) : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>)) {
                dataLevel2 = Data.level;
                byId2 = dataLevel2.byId;
                if (lvl.worldDepth == (cast dataLevel2.byId.get(nextLevel.level) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).worldDepth && lvl.group == 0 && this.user.userStats.hasSeenLevel(lvl.id)) {
                    seenALevelFromNextDepth = true;
                }
            }
        }
        if (seenALevelFromNextDepth == false) {
            return false;
        }
        var shouldSpawn: Bool = false;
        var bankChance: Float = this.get_bankChance();
        var rng2: Rand = this.rng;
        var var70: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var70;
        if (((Std.int(var70) & 1073741823) : Int) % 10007 / 10007.0 < (bankChance < 0.0 ? 0.0 : (bankChance > 1.0 ? 1.0 : bankChance)) && !this.user.game.data.hasBankAppeared) {
            var var84: Null<Int> = 14;
            var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
            if (var84 != null) {
                var39 = lInfosFlagsProps.genFlags & 1 << cast(var84, Int) != 0;
            } else {
                if (null != null) {
                    var39 = lInfosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var39 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var39 = lInfosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var39 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var39 = false;
        }
        if (var39) {
            for (nextLevel in this.lInfos.nextLevels) {
                dataLevel3 = Data.level;
                byId3 = dataLevel3.byId;
                get2 = dataLevel3.byId.get(nextLevel.level);
                for (nextLevelTransition in get2.nextLevels) {
                    if (this.user.userStats.hasSeenLevel(nextLevelTransition.level)) {
                        shouldSpawn = true;
                    }
                }
            }
        }
        return shouldSpawn;
    }
}

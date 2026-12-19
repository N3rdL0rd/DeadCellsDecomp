// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import level.ZDoorType;
import libs.Rand;
import steam.Api;

class PrisonStart extends level.LevelStruct {
    public var ldTool: Bool;
    public var friendLoreRoomGenerated: Bool;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        this.friendLoreRoomGenerated = false;
        this.ldTool = false;
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        if (cast(this.user.story.getNpcProgress(NpcId.Knight), Int) <= 1 && !this.ldTool) {
            super.createNode(null, "PrisonTube1", null, "start");
        } else {
            var userStory2: tool.StoryManager = this.user.story;
            var var54: Null<Int> = (userStory2.counters.exists("kingKilled") ? userStory2.counters.get("kingKilled") : 0);
            var var67: Bool;
            if (var54 != 1) {
                var userStory: tool.StoryManager;
                userStory = this.user.story;
                var var63: Null<Int> = (userStory.counters.exists("kickedBackByBerserk") ? userStory.counters.get("kickedBackByBerserk") : 0);
                var67 = var63 == 1;
            } else {
                var67 = true;
            }
            if (var67) {
                super.createNode(null, "PrisonTube2NoSkel", null, "tube");
            } else {
                super.createNode(null, "PrisonTube2", null, "tube");
            }
            var id: RoomNode = super.getId("tube");
            super.createNode(null, "PrisonFlaskRoom", null, "start").set_parent(id);
            this.buildPrisonHUBZDoor();
        }
        var id2: RoomNode = super.getId("start");
        var createCross2: RoomNode = super.createCross("exitCross");
        createCross2.set_parent(id2);
        super.createExit("T_Courtyard", "PrisonStartExit", null, "eCourt").set_parent(createCross2);
        var ladderGateNode: RoomNode;
        if (this.user.itemMeta.hasPermanentItem("WallJumpKey") && !this.user.itemMeta.hasPermanentItem("LadderKey")) {
            ladderGateNode = super.createNode(null, "LadderGate1", null, "gSewer");
        } else {
            ladderGateNode = super.createNode("LadderGate", null, null, "gSewer");
        }
        ladderGateNode.set_parent(super.getId("exitCross"));
        super.createExit("T_SewerShort", null, null, "eSewer").set_parent(ladderGateNode);
        var var119: Bool = tool.DLC.installMaskCacheDirty;
        if (var119) {
            var var120: Int = 0;
            var var121: Int = 1;
            for (var30 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var30))) {
                    var120 = var120 | var121;
                }
                var121 = var121 << 1;
            }
            tool.DLC.installMask = var120;
            var119 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var131: tool.DLCId = tool.DLCId.Purple;
        switch (var131) {
            case RiseOfTheGiant:
                var119 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var119 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var119 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var119 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var119 = tool.DLC.installMask & 16 != 0;
        
        }
        if (var119 && cast(this.user.story.getNpcProgress(NpcId.Knight), Int) > 1) {
            var id3: RoomNode = super.getId("exitCross");
            var createNode2: RoomNode = super.createNode(null, "PurpleCorridor", null, "PCorridor");
            createNode2.set_parent(id3);
            super.createExit("T_PurpleGarden", null, null, "ePurpleGarden").set_parent(createNode2);
        }
        var branchOrAddBetween2: RoomNode = super.createCross("exitCrossGreenhouse").branchOrAddBetween(this.rng, "exitCross", (["eCourt"] : Array<String>), null);
        var createNode3: RoomNode = super.createNode("TeleportGate", null, null, "gGreenhouse");
        createNode3.set_parent(branchOrAddBetween2);
        super.createExit("T_Greenhouse", null, null, "eGreenhouse").set_parent(createNode3);
        var rng2: Rand = this.rng;
        var var206: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var206;
        if (((Std.int(var206) & 1073741823) : Int) % 10007 / 10007.0 < 0.05) {
            super.createNode("MultiTreasure", null, null, null).branchOrAddBetween(this.rng, "start", (["eCourt", "gSewer"] : Array<String>), 2);
        } else {
            super.createNode("Treasure", null, null, null).branchOrAddBetween(this.rng, "start", (["eCourt", "gSewer"] : Array<String>), 2);
        }
        super.createNode("Shop", null, null, null).branchOrAddBetween(this.rng, "exitCross", (["eCourt"] : Array<String>), null);
        var rng3: Rand = this.rng;
        var var270: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var270;
        if (((Std.int(var270) & 1073741823) : Int) % 10007 / 10007.0 < 0.7) {
            super.createNode("BuyableTreasure", null, null, null).branchOrAddBetween(this.rng, "exitCross", (["eCourt"] : Array<String>), null);
        }
        var rng4: Rand = this.rng;
        var var298: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = var298;
        if (((Std.int(var298) & 1073741823) : Int) % 10007 / 10007.0 < 0.2) {
            super.createNode("BuyableTreasure", null, null, null).branchOrAddBetween(this.rng, "start", (["eCourt"] : Array<String>), null);
        }
        var rng5: Rand = this.rng;
        var var326: Float = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = var326;
        if (((Std.int(var326) & 1073741823) : Int) % 10007 / 10007.0 < 0.05) {
            super.createNode("Treasure", null, null, null).branchOrAddBetween(this.rng, "start", (["eCourt", "eSewer"] : Array<String>), 3);
        }
        var rng6: Rand = this.rng;
        var var357: Float = (rng6.seed * 16807.0) % 2147483647.0;
        rng6.seed = var357;
        var var377: Bool;
        if (((Std.int(var357) & 1073741823) : Int) % 10007 / 10007.0 < 0.35) {
            var userStory3: tool.StoryManager = this.user.story;
            var var373: Null<Int> = (userStory3.counters.exists("newGame") ? userStory3.counters.get("newGame") : 0);
            var377 = cast(var373, Int) >= 2;
        } else {
            var377 = false;
        }
        if (var377) {
            super.createNode("BuyableTreasure", null, null, null).branchOrAddBetween(this.rng, "start", (["eCourt", "eSewer"] : Array<String>), 3);
        }
        for (node in super.createCursedChestNodes(0.01)) {
            node.group = 1;
            node.addBetween("start", "exitCross", null);
        }
        super.createNode(null, "GardenerCorridor", null, null).addBefore(null, "eGreenhouse");
        var userStory4: tool.StoryManager = this.user.story;
        var var424: Null<Int> = (userStory4.counters.exists("greenhouseReached") ? userStory4.counters.get("greenhouseReached") : 0);
        super.createNode(null, (var424 == 1 ? "GreenhouseEntranceOpen" : "GreenhouseEntrance"), null, "ghEntrance").addBefore(null, "eGreenhouse");
        if (this.nodes.exists("tube")) {
            return super.getId("tube");
        }
        return super.getId("start");
    }

    public function buildPrisonHUBZDoor(): Void {
        var createNodePrisonHUB: ((String, String, Null<Int>, String) -> RoomNode) = function(type: String, templateId: String, group: Null<Int>, id: String): RoomNode {
        var node: RoomNode = this.createNode(type, templateId, group, id);
        node.addGenData({ forcePauseTimer: true });
        node.addFlag(RoomFlag.NoLoot);
        return node;
    };
        var entrance: RoomNode = createNodePrisonHUB(null, "PZEntrance", null, null);
        super.getId("start").addZChild(entrance, null);
        var skinningDoor: RoomNode = createNodePrisonHUB(null, "PZTailor", null, null).addAfter(entrance, null);
        var d: RoomNode = createNodePrisonHUB(null, "GenericZDoor_LongLR", null, null).addGenData({ zDoorType: ZDoorType.Conditional, specificBiome: "SkinningBiome" });
        createNodePrisonHUB(null, "SkinningRoom", null, null).addAfter(d, null);
        skinningDoor.addGenData({ zDoorType: ZDoorType.Conditional }).addZChild(d, null);
        var trainingDoor: RoomNode = createNodePrisonHUB(null, "PZTraining", null, null).addAfter(skinningDoor, null);
        var userStory: tool.StoryManager = this.user.story;
        var var63: Null<Int> = (userStory.counters.exists("BRUnlockPopUp") ? userStory.counters.get("BRUnlockPopUp") : 0);
        if (var63 == 1 || pr.Game.ME != null && cast(pr.Game.ME.getBiomeVisitCount("Throne"), Int) > 0 || cast(pr.Game.ME.getBiomeVisitCount("QueenArena"), Int) > 0) {
            var bossRushDoor: RoomNode = createNodePrisonHUB(null, "PZBossRush", null, null).addAfter(trainingDoor, null);
            var bossRushEntrance: RoomNode = createNodePrisonHUB(null, "BossRushEntrance", null, null).addGenData({ zDoorType: ZDoorType.Conditional, specificBiome: "BossRushZone" });
            var node: RoomNode = createNodePrisonHUB(null, "BossRushStatue", null, null).addAfter(bossRushEntrance, null);
            node = createNodePrisonHUB(null, "BossRushDoorSS", null, null).addAfter(node, null);
            node = createNodePrisonHUB(null, "BossRushDoorSH", null, null).addAfter(node, null);
            node = createNodePrisonHUB(null, "BossRushDoorLS", null, null).addAfter(node, null);
            node = createNodePrisonHUB(null, "BossRushDoorLH", null, null).addAfter(node, null);
            bossRushDoor.addGenData({ zDoorType: ZDoorType.Conditional }).addZChild(bossRushEntrance, null);
            var subTp: RoomNode = createNodePrisonHUB(null, "PZReturn", null, null).addAfter(bossRushDoor, null);
        }
    }

    public override function buildSecondaryRooms(): Void {
        super.addRooms("Combat", null, 15, 1, "start", "exitCross", null);
        var rng2: Rand = this.rng;
        var var25: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var25;
        if (((Std.int(var25) & 1073741823) : Int) % 10007 / 10007.0 < 0.4) {
            super.addRooms("Combat", null, 7, 1, "exitCross", (["eCourt", "gSewer"] : Array<String>), null);
        } else {
            super.addRooms("Combat", null, 15, 1, "start", "exitCross", null);
        }
        super.addRooms("Combat", null, 15, 1, "start", "eCourt", null);
        var rng3: Rand = this.rng;
        var var69: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var69;
        if (((Std.int(var69) & 1073741823) : Int) % 10007 / 10007.0 < 0.6) {
            super.addRooms("Combat", null, 6, 1, "exitCross", (["eCourt", "gSewer"] : Array<String>), null);
        }
        super.addRooms("Combat", null, 15, 1, "exitCross", (["eCourt"] : Array<String>), null);
        super.addRooms("Combat", null, 15, 1, "exitCross", (["eCourt", "gSewer"] : Array<String>), null);
        if (this.user.br_getDifficulty() >= 4) {
            super.addRooms("Combat", null, 15, 1, "start", "exitCross", null);
        }
        super.createNode("Combat", null, 15, null).addBefore(null, "eSewer");
    }

    public override function buildTriggeredDoors(cRooms: Array<RoomNode>): Void {
        super.buildTriggeredDoors(cRooms);
        var var8: Bool;
        if (cRooms.length > 0) {
            var rng2: Rand = this.rng;
            var var14: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var14;
            var8 = ((Std.int(var14) & 1073741823) : Int) % 100 < 40;
        } else {
            var8 = false;
        }
        if (var8) {
            (this.rng.arrayPick((cast cRooms : Array<Dynamic>)) : RoomNode).group = 4;
        }
    }

    public override function addTeleports(): Void {
        var structure = this;
        super.addTeleports();
        var var3: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (var10.parent != null && !var10.isInZBranch() && !var10.isParentOf(structure.getId("start"), true)) {
                var3.push(var10);
            }
        }
        var targets: Array<RoomNode> = var3;
        for (r in targets) {
            if (r.calcTypeDistance("Teleport", true) > 1) {
                super.createTeleportBefore(r, null);
            }
        }
    }

    public override function finalize(): Void {
        super.finalize();
        var userStory: tool.StoryManager = this.user.story;
        var var5: Null<Int>;
        if (userStory.counters.exists("kickedBackByBerserk")) {
            var5 = userStory.counters.get("kickedBackByBerserk");
        } else {
            var5 = 0;
        }
        var glitching: Bool = var5 == 1;
        if (glitching) {
            super.getId("start").npcs.push(NpcId.GlitchedKnight);
        } else {
            if (cast(this.user.story.getNpcProgress(NpcId.Knight), Int) < 3) {
                super.getId("start").npcs.push(NpcId.Knight);
            } else {
                if (cast(this.user.story.getNpcProgress(NpcId.Knight), Int) < 5) {
                    super.getId("eCourt").npcs.push(NpcId.Knight);
                }
            }
        }
        var var12: Bool = tool.DLC.installMaskCacheDirty;
        if (var12) {
            var var70: Int = 0;
            var var71: Int = 1;
            for (var23 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var23))) {
                    var70 = var70 | var71;
                }
                var71 = var71 << 1;
            }
            tool.DLC.installMask = var70;
            var12 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var82: tool.DLCId = tool.DLCId.Purple;
        switch (var82) {
            case RiseOfTheGiant:
                var12 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var12 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var12 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var12 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var12 = tool.DLC.installMask & 16 != 0;
        
        }
        var var129: Bool;
        if (var12 && cast(this.user.story.getNpcProgress(NpcId.Knight), Int) > 1) {
            var userStory2: tool.StoryManager = this.user.story;
            var var125: Null<Int>;
            if (userStory2.counters.exists("killedDookuBeast")) {
                var125 = userStory2.counters.get("killedDookuBeast");
            } else {
                var125 = 0;
            }
            var129 = var125 != 1;
        } else {
            var129 = false;
        }
        if (var129) {
            if (cast(this.user.story.getNpcProgress(NpcId.AlucardNpc), Int) >= 2) {
                super.getId("start").npcs.push(NpcId.AlucardNpc);
            }
            if (this.user.story.getNpcProgress(NpcId.RichterNpc) == 0) {
                super.getId("PCorridor").npcs.push(NpcId.RichterNpc);
            }
        }
        if (cast(this.user.story.getNpcProgress(NpcId.Knight), Int) >= 2 || glitching || this.ldTool) {
            super.getId("start").npcs.push(NpcId.Scribe);
        }
        if (cast(this.user.story.getNpcProgress(NpcId.Knight), Int) > 1 && cast(this.user.story.getNpcProgress(NpcId.Knight), Int) < 3) {
            super.createNode(null, "PrisonDLCPTriggerBeforeGiantDoor", null, "DLCPTrigger").addAfter(null, "start");
        }
        if (cast(this.user.story.getNpcProgress(NpcId.Knight), Int) >= 3 || this.ldTool) {
            var door: RoomNode = super.createNode(null, "PrisonMonsterDoor", null, "monster").addAfter(null, "start");
            var userStory3: tool.StoryManager = this.user.story;
            var var203: Null<Int>;
            if (userStory3.counters.exists("cavernDoorOpened")) {
                var203 = userStory3.counters.get("cavernDoorOpened");
            } else {
                var203 = 0;
            }
            var var30: RoomNode;
            if (var203 == 1) {
                var30 = super.createNode(null, "GiantEscapedEmpty", null, null);
            } else {
                var30 = super.createNode(null, "GiantEscaped", null, null);
            }
            door.addZChild(var30, null);
        }
        if (this.user.itemMeta.hasUnlockedItem("PokebombUnlock") && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.itemIsLocked("PokebombUnlock"))) {
            var minRoom: String = (this.nodes.exists("monster") ? "monster" : "start");
            var branchBetween2: RoomNode = super.createNode(null, "SpecializedShopEntrance", null, null).addGenData({ forcePauseTimer: true }).branchBetween(minRoom, (["eCourt", "eSewer"] : Array<String>), 1, null);
            var addGenData2: RoomNode = super.createNode(null, "SpecializedShopPoke", null, null).addGenData({ forcePauseTimer: true });
            addGenData2.set_parent(branchBetween2);
            var addGenData3: RoomNode = super.createNode(null, "SpecializedShopMap", null, null).addGenData({ forcePauseTimer: true });
            addGenData3.set_parent(addGenData2);
            var r: RoomNode = addGenData3;
            if (!this.user.itemMeta.hasRevealedItem("PrisonerGold")) {
                var addGenData4: RoomNode;
                addGenData4 = super.createNode(null, "SpecializedShopSkin", null, null).addGenData({ forcePauseTimer: true });
                addGenData4.set_parent(addGenData3);
                r = addGenData4;
            }
            super.createNode("Teleport", null, null, "specShopTeleport").addGenData({ forcePauseTimer: true }).set_parent(r);
        }
        if (this.user.itemMeta.hasUnlockedItem("ArmoryUnlock") && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.itemIsLocked("ArmoryUnlock"))) {
            super.createNode(null, "PrisonArmory", null, "armory").addAfter(null, "start").addGenData({ forcePauseTimer: true });
        }
    }

    public override function allowLoreRoomBefore(r: RoomNode): Bool {
        return (r.forcedTemplate == null || r.forcedTemplate.id != "SpecializedShopPoke") && (r.forcedTemplate == null || r.forcedTemplate.id != "SpecializedShopMap") && (!this.nodes.exists("specShopTeleport") || r != super.getId("specShopTeleport")) && (!this.nodes.exists("monster") || r != super.getId("monster")) && !super.getId("gGreenhouse").isParentOf(r, null) && (this.nodes.exists("PCorridor") && !super.getId("PCorridor").isParentOf(r, null) || !this.nodes.exists("PCorridor")) && super.allowLoreRoomBefore(r);
    }

    public override function removeEliteRoomBefore(rn: RoomNode): Bool {
        if (!rn.isInZBranch() && rn.spawnDistance >= 2 && rn.parent != null && rn.flags & 8 == 0 && !super.getId("gGreenhouse").isParentOf(rn, null)) {
            if (this.nodes.exists("PCorridor")) {
                return super.getId("PCorridor").isParentOf(rn, null);
            }
            return false;
        }
        return true;
    }

    public override function canGenerateThisLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }): Bool {
        var generate: Bool = false;
        var loreRoom: String = lore.room;
        if (loreRoom != null) {
            switch (loreRoom) {
                case "BlasphemousRoom":
                    if (!this.user.itemMeta.hasRevealedItem("FaceFlask") && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
                case "CurseofTheDeadGodsRoom":
                    if (!this.user.itemMeta.hasRevealedItem("MachetePistol") && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
                case "GuacameleeRoom":
                    if (!this.user.itemMeta.hasRevealedItem("PolloPower") && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
                case "HLRoom":
                    if (this.user.itemMeta.hasPermanentItem("TeleportKey") && (!this.user.itemMeta.hasRevealedItem("FreemanSkin") || !this.user.itemMeta.hasRevealedItem("Crowbar"))) {
                        generate = true;
                    }
                case "HollowKnightRoom":
                    if (!this.user.itemMeta.hasRevealedItem("PureNail") && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
                case "HotlineMiamiRoom":
                    if (!this.user.itemMeta.hasRevealedItem("BaseballBat") && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
                case "HyperLightDrifterRoom":
                    if (!this.user.itemMeta.hasRevealedItem("HardLightSword") && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
                case "KatanaZeroRoom":
                    if (!this.user.itemMeta.hasRevealedItem("ThrowableStuff") && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
                case "LegacyBugRoom":
                    if ((!this.user.itemMeta.hasRevealedItem("MagicBow") || !this.user.itemMeta.hasRevealedItem("SoulKnight")) && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
                case "NunchuckPanRoom":
                    if (this.user.game.canSpawnEvents() && (!this.user.itemMeta.hasRevealedItem("NunchuckPan") || !this.user.itemMeta.hasRevealedItem("Bobby"))) {
                        generate = true;
                    }
                case "RiskOfRainRoom":
                    if (!this.user.itemMeta.hasRevealedItem("LaserGlaive") && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
                case "ShovelKnightRoom":
                    if (!this.user.itemMeta.hasRevealedItem("KingScepter") && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
                case "SkulRoom":
                    if (!this.user.itemMeta.hasRevealedItem("SkulBone") && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
                case "SlayTheSpireRoom":
                    if (!this.user.itemMeta.hasRevealedItem("DiverseDeckJuggernaut") && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
                case "TerrariaRoom":
                    if (!this.user.itemMeta.hasRevealedItem("Starfury") && !this.friendLoreRoomGenerated) {
                        generate = true;
                        this.friendLoreRoomGenerated = true;
                    }
            }
        }
        if (generate) {
            return super.canGenerateThisLoreRoom(lore);
        }
        return false;
    }

    public override function buildLoreRooms(): Void {
        if (this.user.userStats.runs > 1) {
            super.buildLoreRooms();
        }
    }

    public override function buildEssentialLoreRooms(): Void {
        var loreRooms = (cast (cast (Data.loreRoom.all)) : Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }>);
        var loreIdx: Int = 0;
        while (loreIdx < loreRooms.length) {
            var r = loreRooms[loreIdx++];
            var rRoom: String = r.room;
            if (rRoom != null) {
                switch (rRoom) {
                    case "BlasphemousRoom", "CurseofTheDeadGodsRoom", "GuacameleeRoom", "HLRoom", "HollowKnightRoom", "HotlineMiamiRoom", "HyperLightDrifterRoom", "KatanaZeroRoom", "LegacyBugRoom", "NunchuckPanRoom", "RiskOfRainRoom", "ShovelKnightRoom", "SkulRoom", "SlayTheSpireRoom", "TerrariaRoom":
                        if (this.user.game.canSpawnEvents() && this.canGenerateThisLoreRoom(r)) {
                            super.addLoreRoom(r, null);
                        }
                    default:
                }
            }
        }
    }
}

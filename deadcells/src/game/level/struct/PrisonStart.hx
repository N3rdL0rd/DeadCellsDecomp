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

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        this.friendLoreRoomGenerated = false;
        this.ldTool = false;
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        if (cast(this.user.story.getNpcProgress(NpcId.Knight), Int) <= 1 && !this.ldTool) {
            super.createNode(null, "PrisonTube1", null, "start");
        } else {
            var userStory2: tool.StoryManager = this.user.story;
            var counter: Null<Int> = (userStory2.counters.exists("kingKilled") ? userStory2.counters.get("kingKilled") : 0);
            var flag: Bool;
            if (counter != 1) {
                var userStory: tool.StoryManager;
                userStory = this.user.story;
                var counter2: Null<Int> = (userStory.counters.exists("kickedBackByBerserk") ? userStory.counters.get("kickedBackByBerserk") : 0);
                flag = counter2 == 1;
            } else {
                flag = true;
            }
            if (flag) {
                super.createNode(null, "PrisonTube2NoSkel", null, "tube");
            } else {
                super.createNode(null, "PrisonTube2", null, "tube");
            }
            var id: RoomNode = super.getId("tube");
            super.createNode(null, "PrisonFlaskRoom", null, "start").set_parent(id);
            this.buildPrisonHUBZDoor();
        }
        var id2: RoomNode = super.getId("start");
        var createCross: RoomNode = super.createCross("exitCross");
        createCross.set_parent(id2);
        super.createExit("T_Courtyard", "PrisonStartExit", null, "eCourt").set_parent(createCross);
        var ladderGateNode: RoomNode;
        if (this.user.itemMeta.hasPermanentItem("WallJumpKey") && !this.user.itemMeta.hasPermanentItem("LadderKey")) {
            ladderGateNode = super.createNode(null, "LadderGate1", null, "gSewer");
        } else {
            ladderGateNode = super.createNode("LadderGate", null, null, "gSewer");
        }
        ladderGateNode.set_parent(super.getId("exitCross"));
        super.createExit("T_SewerShort", null, null, "eSewer").set_parent(ladderGateNode);
        var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
        if (installMaskCacheDirty) {
            var installMask: Int = 0;
            var n: Int = 1;
            for (allEnum in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                    installMask = installMask | n;
                }
                n = n << 1;
            }
            tool.DLC.installMask = installMask;
            installMaskCacheDirty = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var purple: tool.DLCId = tool.DLCId.Purple;
        switch (purple) {
            case RiseOfTheGiant:
                installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
            case Purple:
                installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
        }
        if (installMaskCacheDirty && cast(this.user.story.getNpcProgress(NpcId.Knight), Int) > 1) {
            var id3: RoomNode = super.getId("exitCross");
            var createNode2: RoomNode = super.createNode(null, "PurpleCorridor", null, "PCorridor");
            createNode2.set_parent(id3);
            super.createExit("T_PurpleGarden", null, null, "ePurpleGarden").set_parent(createNode2);
        }
        var branchOrAddBetween: RoomNode = super.createCross("exitCrossGreenhouse").branchOrAddBetween(this.rng, "exitCross", (["eCourt"] : Array<String>), null);
        var createNode3: RoomNode = super.createNode("TeleportGate", null, null, "gGreenhouse");
        createNode3.set_parent(branchOrAddBetween);
        super.createExit("T_Greenhouse", null, null, "eGreenhouse").set_parent(createNode3);
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.05) {
            super.createNode("MultiTreasure", null, null, null).branchOrAddBetween(this.rng, "start", (["eCourt", "gSewer"] : Array<String>), 2);
        } else {
            super.createNode("Treasure", null, null, null).branchOrAddBetween(this.rng, "start", (["eCourt", "gSewer"] : Array<String>), 2);
        }
        super.createNode("Shop", null, null, null).branchOrAddBetween(this.rng, "exitCross", (["eCourt"] : Array<String>), null);
        var rng3: Rand = this.rng;
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.7) {
            super.createNode("BuyableTreasure", null, null, null).branchOrAddBetween(this.rng, "exitCross", (["eCourt"] : Array<String>), null);
        }
        var rng4: Rand = this.rng;
        var seed3: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = seed3;
        if (((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.2) {
            super.createNode("BuyableTreasure", null, null, null).branchOrAddBetween(this.rng, "start", (["eCourt"] : Array<String>), null);
        }
        var rng5: Rand = this.rng;
        var seed4: Float = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = seed4;
        if (((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 < 0.05) {
            super.createNode("Treasure", null, null, null).branchOrAddBetween(this.rng, "start", (["eCourt", "eSewer"] : Array<String>), 3);
        }
        var rng6: Rand = this.rng;
        var seed5: Float = (rng6.seed * 16807.0) % 2147483647.0;
        rng6.seed = seed5;
        var flag2: Bool;
        if (((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 < 0.35) {
            var userStory3: tool.StoryManager = this.user.story;
            var counter3: Null<Int> = (userStory3.counters.exists("newGame") ? userStory3.counters.get("newGame") : 0);
            flag2 = cast(counter3, Int) >= 2;
        } else {
            flag2 = false;
        }
        if (flag2) {
            super.createNode("BuyableTreasure", null, null, null).branchOrAddBetween(this.rng, "start", (["eCourt", "eSewer"] : Array<String>), 3);
        }
        for (node in super.createCursedChestNodes(0.01)) {
            node.group = 1;
            node.addBetween("start", "exitCross", null);
        }
        super.createNode(null, "GardenerCorridor", null, null).addBefore(null, "eGreenhouse");
        var userStory4: tool.StoryManager = this.user.story;
        var counter4: Null<Int> = (userStory4.counters.exists("greenhouseReached") ? userStory4.counters.get("greenhouseReached") : 0);
        super.createNode(null, (counter4 == 1 ? "GreenhouseEntranceOpen" : "GreenhouseEntrance"), null, "ghEntrance").addBefore(null, "eGreenhouse");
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
        var counter: Null<Int> = (userStory.counters.exists("BRUnlockPopUp") ? userStory.counters.get("BRUnlockPopUp") : 0);
        if (counter == 1 || pr.Game.ME != null && cast(pr.Game.ME.getBiomeVisitCount("Throne"), Int) > 0 || cast(pr.Game.ME.getBiomeVisitCount("QueenArena"), Int) > 0) {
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
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.4) {
            super.addRooms("Combat", null, 7, 1, "exitCross", (["eCourt", "gSewer"] : Array<String>), null);
        } else {
            super.addRooms("Combat", null, 15, 1, "start", "exitCross", null);
        }
        super.addRooms("Combat", null, 15, 1, "start", "eCourt", null);
        var rng3: Rand = this.rng;
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.6) {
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
        var flag: Bool;
        if (cRooms.length > 0) {
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            flag = ((Std.int(seed) & 1073741823) : Int) % 100 < 40;
        } else {
            flag = false;
        }
        if (flag) {
            (this.rng.arrayPick((cast cRooms : Array<Dynamic>)) : RoomNode).group = 4;
        }
    }

    public override function addTeleports(): Void {
        var structure = this;
        super.addTeleports();
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.parent != null && !item.isInZBranch() && !item.isParentOf(structure.getId("start"), true)) {
                roomNodes.push(item);
            }
        }
        var targets: Array<RoomNode> = roomNodes;
        for (r in targets) {
            if (r.calcTypeDistance("Teleport", true) > 1) {
                super.createTeleportBefore(r, null);
            }
        }
    }

    public override function finalize(): Void {
        super.finalize();
        var userStory: tool.StoryManager = this.user.story;
        var glitching: Bool = (userStory.counters.exists("kickedBackByBerserk") ? cast(userStory.counters.get("kickedBackByBerserk"), Null<Int>) : 0) == 1;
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
        var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
        if (installMaskCacheDirty) {
            var installMask: Int = 0;
            var n: Int = 1;
            for (allEnum in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                    installMask = installMask | n;
                }
                n = n << 1;
            }
            tool.DLC.installMask = installMask;
            installMaskCacheDirty = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var purple: tool.DLCId = tool.DLCId.Purple;
        switch (purple) {
            case RiseOfTheGiant:
                installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
            case Purple:
                installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
        }
        var flag: Bool;
        if (installMaskCacheDirty && cast(this.user.story.getNpcProgress(NpcId.Knight), Int) > 1) {
            var userStory2: tool.StoryManager = this.user.story;
            flag = (userStory2.counters.exists("killedDookuBeast") ? cast(userStory2.counters.get("killedDookuBeast"), Null<Int>) : 0) != 1;
        } else {
            flag = false;
        }
        if (flag) {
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
            door.addZChild((userStory3.counters.exists("cavernDoorOpened") ? cast(userStory3.counters.get("cavernDoorOpened"), Null<Int>) : 0) == 1 ? super.createNode(null, "GiantEscapedEmpty", null, null) : super.createNode(null, "GiantEscaped", null, null), null);
        }
        if (this.user.itemMeta.hasUnlockedItem("PokebombUnlock") && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.itemIsLocked("PokebombUnlock"))) {
            var minRoom: String = (this.nodes.exists("monster") ? "monster" : "start");
            var branchBetween: RoomNode = super.createNode(null, "SpecializedShopEntrance", null, null).addGenData({ forcePauseTimer: true }).branchBetween(minRoom, (["eCourt", "eSewer"] : Array<String>), 1, null);
            var addGenData2: RoomNode = super.createNode(null, "SpecializedShopPoke", null, null).addGenData({ forcePauseTimer: true });
            addGenData2.set_parent(branchBetween);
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

    public override function canGenerateThisLoreRoom(lore: Rows.LoreRoomRow): Bool {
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
        var loreRooms = (cast (cast (Data.loreRoom.all)) : Array<Rows.LoreRoomRow>);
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

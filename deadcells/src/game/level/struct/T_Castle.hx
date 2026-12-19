// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import level.struct.Transition;
import libs.Rand;
import steam.Api;

class T_Castle extends Transition {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "EntranceDown", null, "start");
        var createNode3: RoomNode = super.createNode("Collector", null, null, null);
        createNode3.set_parent(createNode2);
        var createNode4: RoomNode = super.createNode(null, "PerkShop", null, null);
        createNode4.set_parent(createNode3);
        var createNode5: RoomNode = super.createNode("Healing", null, null, null);
        createNode5.set_parent(createNode4);
        {
            var exitNode: RoomNode = super.createExit("Castle", "Exit_LR", null, "exit");
            exitNode.set_parent(createNode5);
        }
        var userStory: tool.StoryManager = this.user.story;
        var var56: Null<Int>;
        if (userStory.counters.exists("metHotK")) {
            var56 = userStory.counters.get("metHotK");
        } else {
            var56 = 0;
        }
        var var68: Bool;
        if (var56 != 1) {
            var userStory2: tool.StoryManager = this.user.story;
            var var64: Null<Int>;
            if (userStory2.counters.exists("kingKilled")) {
                var64 = userStory2.counters.get("kingKilled");
            } else {
                var64 = 0;
            }
            var68 = var64 == 1;
        } else {
            var68 = true;
        }
        var metHotk: Bool = var68 || this.user.userStats.getReachedBiomeCount("Throne") > 0;
        var userStory3: tool.StoryManager = this.user.story;
        var var79: Null<Int>;
        if (userStory3.counters.exists("killedDookuBeast")) {
            var79 = userStory3.counters.get("killedDookuBeast");
        } else {
            var79 = 0;
        }
        var purpleQuestDone: Bool = var79 == 1;
        if (metHotk || purpleQuestDone) {
            var corridor: RoomNode = super.createNode("Corridor", null, null, null).addBefore(super.getId("exit"), null);
            if (metHotk) {
                {
                    var exitNode: RoomNode = super.createExit("Distillery", null, null, null);
                    exitNode.set_parent(corridor);
                }
            }
            if (purpleQuestDone && !tool.utils.GameUtils.haveVisitedBiome("DookuCastle")) {
                this.createZDoorToDookuCastle().set_parent(corridor);
            }
        }
        var var100: Bool = tool.DLC.installMaskCacheDirty;
        if (var100) {
            var var101: Int = 0;
            var var102: Int = 1;
            for (var31 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var31))) {
                    var101 = var101 | var102;
                }
                var102 = var102 << 1;
            }
            tool.DLC.installMask = var101;
            var100 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var112: Int = Type.enumIndex(tool.DLCId.TheQueenAndTheSea);
        switch (var112) {
            case 0:
                var100 = tool.DLC.installMask & 1 != 0;
            case 1:
                var100 = tool.DLC.installMask & 2 != 0;
            case 2:
                var100 = tool.DLC.installMask & 4 != 0;
            case 3:
                var100 = tool.DLC.installMask & 8 != 0;
            case 4:
                var100 = tool.DLC.installMask & 16 != 0;
        }
        if (var100) {
            this.createZDoorToShipwreck().addBefore(super.getId("exit"), null);
        }
        return super.getId("start");
    }

    public function createZDoorToShipwreck(): RoomNode {
        var startBranch: RoomNode = super.createNode(null, "GenericZDoor_LongLR", null, null);
        var dockRoom: RoomNode = super.createExit("Shipwreck", "DockToShipwreck", null, null).addFlag(RoomFlag.Outside);
        dockRoom.set_parent(startBranch);
        startBranch.addGenData({ specificBiome: "Cliff" });
        var zDoor: RoomNode = super.createNode(null, "CastleTransitionToDock", null, null);
        zDoor.addZChild(startBranch, null);
        return zDoor;
    }

    public function createZDoorToDookuCastle(): RoomNode {
        var startNode: RoomNode = super.createNode(null, "GenericZDoor_LR", null, null);
        var exit: RoomNode = super.createExit("DookuCastleHard", "CastleDookuArena", null, null);
        exit.set_parent(startNode);
        startNode.addGenData({ specificBiome: "DookuCastle" });
        var zDoor: RoomNode = super.createNode("GenericZDoor", null, null, null);
        zDoor.addZChild(startNode, null);
        return zDoor;
    }

    public override function addTeleports(): Void {
    }
}

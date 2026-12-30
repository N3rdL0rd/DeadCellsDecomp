// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import level.struct.Transition;
import libs.Rand;
import steam.Api;

class T_Castle extends Transition {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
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
        var var56: Null<Int> = (userStory.counters.exists("metHotK") ? userStory.counters.get("metHotK") : 0);
        var var68: Bool;
        if (var56 != 1) {
            var userStory2: tool.StoryManager = this.user.story;
            var var64: Null<Int> = (userStory2.counters.exists("kingKilled") ? userStory2.counters.get("kingKilled") : 0);
            var68 = var64 == 1;
        } else {
            var68 = true;
        }
        var metHotk: Bool = var68 || this.user.userStats.getReachedBiomeCount("Throne") > 0;
        var userStory3: tool.StoryManager = this.user.story;
        var var79: Null<Int> = (userStory3.counters.exists("killedDookuBeast") ? userStory3.counters.get("killedDookuBeast") : 0);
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
        var var112: tool.DLCId = tool.DLCId.TheQueenAndTheSea;
        switch (var112) {
            case RiseOfTheGiant:
                var100 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var100 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var100 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var100 = tool.DLC.installMask & 8 != 0;
            case Purple:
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

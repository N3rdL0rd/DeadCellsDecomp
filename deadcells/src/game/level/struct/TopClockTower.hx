// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;
import steam.Api;

class TopClockTower extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode("Entrance", null, null, "start");
        var createNode3: RoomNode = super.createNode(null, "BossTimeKeeper", 15, "end");
        createNode3.set_parent(createNode2);
        super.createExit("T_Castle", null, null, "eCastle").set_parent(createNode3);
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
        if (installMaskCacheDirty && cast(this.user.story.getNpcProgress(NpcId.AlucardNpc), Int) > 2) {
            if (!tool.utils.GameUtils.haveVisitedBiome("DookuCastle")) {
                super.createExit("T_DookuCastleHard", "PurpleCastleExit", null, "eDooku").addAfter(null, "end");
            } else {
                var userStory: tool.StoryManager;
                userStory = this.user.story;
                var counter: Null<Int> = (userStory.counters.exists("alucardInClockTowerWithoutDoor") ? userStory.counters.get("alucardInClockTowerWithoutDoor") : 0);
                if (counter != 1) {
                    super.createNode(null, "LinearRoom", null, null).addAfter(null, "end");
                }
            }
        }
        return this.nodes.get("start");
    }

    public override function finalize(): Void {
        var counter: Null<Int>;
        var flag: Bool;
        var userStory2: tool.StoryManager;
        var counter2: Null<Int>;
        super.finalize();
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
        if (installMaskCacheDirty && cast(this.user.story.getNpcProgress(NpcId.AlucardNpc), Int) >= 3) {
            var userStory: tool.StoryManager = this.user.story;
            if (userStory.counters.exists("killedDookuBeast")) {
                counter = userStory.counters.get("killedDookuBeast");
            } else {
                counter = 0;
            }
            flag = counter != 1;
        } else {
            flag = false;
        }
        if (flag) {
            if (!tool.utils.GameUtils.haveVisitedBiome("DookuCastle")) {
                super.getId("eDooku").npcs.push(NpcId.AlucardNpc);
            } else {
                userStory2 = this.user.story;
                if (userStory2.counters.exists("alucardInClockTowerWithoutDoor")) {
                    counter2 = userStory2.counters.get("alucardInClockTowerWithoutDoor");
                } else {
                    counter2 = 0;
                }
                if (counter2 != 1) {
                    super.getId("eCastle").npcs.push(NpcId.AlucardNpc);
                }
            }
        }
    }

    public override function addTeleports(): Void {
    }
}

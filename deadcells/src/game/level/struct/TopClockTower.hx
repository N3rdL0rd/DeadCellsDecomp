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
        var var10: Bool = tool.DLC.installMaskCacheDirty;
        if (var10) {
            var var37: Int = 0;
            var var12: Int = 1;
            for (var19 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var19))) {
                    var37 = var37 | var12;
                }
                var12 = var12 << 1;
            }
            tool.DLC.installMask = var37;
            var10 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var46: tool.DLCId = tool.DLCId.Purple;
        switch (var46) {
            case RiseOfTheGiant:
                var10 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var10 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var10 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var10 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var10 = tool.DLC.installMask & 16 != 0;
        
        }
        if (var10 && cast(this.user.story.getNpcProgress(NpcId.AlucardNpc), Int) > 2) {
            if (!tool.utils.GameUtils.haveVisitedBiome("DookuCastle")) {
                super.createExit("T_DookuCastleHard", "PurpleCastleExit", null, "eDooku").addAfter(null, "end");
            } else {
                var userStory: tool.StoryManager;
                userStory = this.user.story;
                var var96: Null<Int> = (userStory.counters.exists("alucardInClockTowerWithoutDoor") ? userStory.counters.get("alucardInClockTowerWithoutDoor") : 0);
                if (var96 != 1) {
                    super.createNode(null, "LinearRoom", null, null).addAfter(null, "end");
                }
            }
        }
        return this.nodes.get("start");
    }

    public override function finalize(): Void {
        var var70: Null<Int>;
        var var73: Bool;
        var userStory2: tool.StoryManager;
        var var88: Null<Int>;
        super.finalize();
        var var2: Bool = tool.DLC.installMaskCacheDirty;
        if (var2) {
            var var4: Int = 0;
            var var5: Int = 1;
            for (var12 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var12))) {
                    var4 = var4 | var5;
                }
                var5 = var5 << 1;
            }
            tool.DLC.installMask = var4;
            var2 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var33: tool.DLCId = tool.DLCId.Purple;
        switch (var33) {
            case RiseOfTheGiant:
                var2 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var2 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var2 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var2 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var2 = tool.DLC.installMask & 16 != 0;
        
        }
        if (var2 && cast(this.user.story.getNpcProgress(NpcId.AlucardNpc), Int) >= 3) {
            var userStory: tool.StoryManager = this.user.story;
            if (userStory.counters.exists("killedDookuBeast")) {
                var70 = userStory.counters.get("killedDookuBeast");
            } else {
                var70 = 0;
            }
            var73 = var70 != 1;
        } else {
            var73 = false;
        }
        if (var73) {
            if (!tool.utils.GameUtils.haveVisitedBiome("DookuCastle")) {
                super.getId("eDooku").npcs.push(NpcId.AlucardNpc);
            } else {
                userStory2 = this.user.story;
                if (userStory2.counters.exists("alucardInClockTowerWithoutDoor")) {
                    var88 = userStory2.counters.get("alucardInClockTowerWithoutDoor");
                } else {
                    var88 = 0;
                }
                if (var88 != 1) {
                    super.getId("eCastle").npcs.push(NpcId.AlucardNpc);
                }
            }
        }
    }

    public override function addTeleports(): Void {
    }
}

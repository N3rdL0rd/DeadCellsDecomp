// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.CursedLevel;
import libs.Rand;
import steam.Api;

class PrisonDepths extends CursedLevel {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function getEntranceRoomKind(): String {
        return "PrisonDepthsEntrance";
    }

    public override function getExitLevelKind(): String {
        return "T_OssuaryAfterPrison";
    }

    public override function getZExitLevelKind(): String {
        return "T_SewerDepthsAfterPrison";
    }

    public override function finalizeCursedLevel(): Void {
        var userStory: tool.StoryManager = this.user.story;
        var var5: Null<Int>;
        if (userStory.counters.exists("greenhouseReached")) {
            var5 = userStory.counters.get("greenhouseReached");
        } else {
            var5 = 0;
        }
        var hasFlag: Bool = var5 == 1;
        var var11: Bool = tool.DLC.installMaskCacheDirty;
        if (var11) {
            var var31: Int = 0;
            var var13: Int = 1;
            for (var20 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var20))) {
                    var31 = var31 | var13;
                }
                var13 = var13 << 1;
            }
            tool.DLC.installMask = var31;
            var11 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var41: tool.DLCId = tool.DLCId.BadSeed;
        switch (var41) {
            case RiseOfTheGiant:
                var11 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var11 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var11 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var11 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var11 = tool.DLC.installMask & 16 != 0;
        
        }
        if (var11 && hasFlag) {
            var addBefore2: RoomNode = super.createCross(null).addBefore(null, "exit");
            super.createExit("T_SwampAfterPrison", null, null, null).set_parent(addBefore2);
        }
    }
}

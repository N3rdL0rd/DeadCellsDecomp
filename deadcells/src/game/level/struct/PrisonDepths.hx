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
        var counter: Null<Int>;
        if (userStory.counters.exists("greenhouseReached")) {
            counter = userStory.counters.get("greenhouseReached");
        } else {
            counter = 0;
        }
        var hasFlag: Bool = counter == 1;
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
        var badSeed: tool.DLCId = tool.DLCId.BadSeed;
        switch (badSeed) {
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
        if (installMaskCacheDirty && hasFlag) {
            var addBefore: RoomNode = super.createCross(null).addBefore(null, "exit");
            super.createExit("T_SwampAfterPrison", null, null, null).set_parent(addBefore);
        }
    }
}

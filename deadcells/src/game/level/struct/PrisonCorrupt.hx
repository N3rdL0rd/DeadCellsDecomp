// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.CursedLevel;
import libs.Rand;
import steam.Api;

class PrisonCorrupt extends CursedLevel {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function getEntranceRoomKind(): String {
        return "PCEntrance";
    }

    public override function getExitLevelKind(): String {
        return "T_SewerDepthsAfterPrison";
    }

    public override function getZExitLevelKind(): String {
        return "T_RoofAfterPrison";
    }

    public override function finalizeCursedLevel(): Void {
        var story: tool.StoryManager = pr.Game.ME.user.story;
        var var6: Bool = tool.DLC.installMaskCacheDirty;
        if (var6) {
            var var8: Int = 0;
            var var9: Int = 1;
            for (var16 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var16))) {
                    var8 = var8 | var9;
                }
                var9 = var9 << 1;
            }
            tool.DLC.installMask = var8;
            var6 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var36: tool.DLCId = tool.DLCId.Purple;
        switch (var36) {
            case RiseOfTheGiant:
                var6 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var6 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var6 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var6 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var6 = tool.DLC.installMask & 16 != 0;
        
        }
        if (var6 && cast(story.getNpcProgress(NpcId.AlucardNpc), Int) >= 2) {
            var addBefore2: RoomNode = super.createCross(null).addBefore(null, "exit");
            super.createExit("T_DookuCastle", null, null, null).set_parent(addBefore2);
        }
    }
}

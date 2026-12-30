// This file has been completely decompiled.
package en.inter.zdoor;

import cine.PurpleTeleport;
import cine.PurpleTeleportLevelTransition;
import level.LevelMap;

class PurpleTeleportZDoor extends en.inter.ZDoor {
    @:generated public static var __eclids: Array<Int> = [28460, 3929, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int) {
        super(lvl, x, y, destMap, linkId);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.spr.set_visible(false);
        super.set_sprAlpha(0.0);
    }

    public override function enter(h: en.Hero): Void {
        new PurpleTeleport(h, this, function() {
            PurpleTeleportLevelTransition.gotoSub(this.destMap, this.linkId);
        });
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.PurpleTeleportZDoor.__eclids;
    }
}

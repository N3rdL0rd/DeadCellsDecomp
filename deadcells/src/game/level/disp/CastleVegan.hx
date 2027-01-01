// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoFlags;
import level.LevelMap;
import level.Room;
import level.disp.Castle;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class CastleVegan extends Castle {
    public function new(p: pr.Level, m: LevelMap, biome: String) {
        super(p, m, biome);
        this.fxTorch = "fxTorchRed";
    }

    public override function decorateRoom(r: Room): Void {
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "LandmarkVegan" && this.landmarksActivated) {
                super.addTile(this.groupBackWallProps, "landmarkVegan", r.x + m.cx, r.y + m.cy, 0.0, 0.0, 0.0, 0.0, DecoFlags.mask(WallUsed), null, null, null, null, null);
                var glow: HSprite = this.level.slib.h_get("landmarkVeganGlow", 0.0, 0);
                glow.x = (r.x + m.cx) * 24;
                glow.y = (r.y + m.cy) * 24;
                glow.blendMode = h2d.BlendMode.Add;
                this.level.scroller.addChildAt(glow, Const.DP_ROOM_WALLS_FX);
            }
        }
        super.decorateRoom(r);
    }

    public override function getFloorJunkNames(): String {
        return "veganFloorJunk";
    }

    public override function getWallJunkNames(): String {
        return "veganWallJunk";
    }

    public override function getSpecificJunkName(): String {
        return "flower";
    }

    public override function getSpecificJunkGlowName(): String {
        return "flowerGlow";
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        this.level.fx.biomeCastle(14397467);
    }
}

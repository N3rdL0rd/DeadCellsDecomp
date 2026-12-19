// This file has been completely decompiled.
package level.disp;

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
                var rX: Int;
                rX = r.x;
                super.addTile(this.groupBackWallProps, "landmarkVegan", r.x + m.cx, r.y + m.cy, 0.0, 0.0, 0.0, 0.0, 262144, null, null, null, null, null);
                var var48: Null<Float>;
                var48 = 0.0;
                var var50: Null<Float>;
                var50 = cast 0;
                if (var50 == null) {
                    var50 = 0.0;
                }
                if (var48 == null) {
                    var48 = 0.0;
                }
                var glow: HSprite;
                glow = new HSprite(this.level.slib, "landmarkVeganGlow", 0, null);
                if (null != null) {
                    null.addChild(glow);
                }
                var glowPivot: SpritePivot;
                glowPivot = glow.pivot;
                glowPivot.centerFactorX = cast(var48, Float);
                glowPivot.centerFactorY = cast(var50, Float);
                glowPivot.usingFactor = true;
                glowPivot.isUndefined = false;
                if (null != null) {
                    glow.smooth = null;
                }
                glow.posChanged = true;
                var var66: Int;
                var66 = (r.x + m.cx) * 24;
                glow.x = var66;
                glow.posChanged = true;
                var var73: Int;
                var73 = (r.y + m.cy) * 24;
                glow.y = var73;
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

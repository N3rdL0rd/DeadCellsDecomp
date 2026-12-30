// This file has been completely decompiled.
package en.inter.zdoor;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;

class TrainingArenaZDoor extends en.inter.ZDoor {
    @:generated public static var __eclids: Array<Int> = [24158, 3929, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int) {
        super(lvl, x, y, destMap, linkId);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var loreAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Lore);
        super.initSprite(loreAtlas, "porteTrainingRoom", 0.5, cast 1, this.backLayer, true, 0.85, loreAtlas.getNormalMapFromGroup("porteTrainingRoom"));
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.TrainingArenaZDoor.__eclids;
    }
}

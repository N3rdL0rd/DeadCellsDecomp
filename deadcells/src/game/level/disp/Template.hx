// This file has been completely decompiled.
package level.disp;

import level.JunkMode;
import level.LevelMap;
import level.BiomeDisp;

class Template extends BiomeDisp {
    public function new(p: pr.Level, map: LevelMap) {
        super(p, map, null);
        this.junkMode = JunkMode.OnlyInside;
        this.fxTorch = "fxTorchTurquoise";
        this.fxCauldron = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
    }
}

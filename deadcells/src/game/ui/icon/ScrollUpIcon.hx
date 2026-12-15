// This file has been completely decompiled.
package ui.icon;

import shader.RGBReplace;
import ui.icon.Icon;

class ScrollUpIcon extends Icon {
    public function new(fgTile: h2d.Tile, parent: h2d.Object<Dynamic>) {
        var bgTile: h2d.Tile = Assets.ui.getTile("scrollUpBg", 0, (null : libs.heaps.slib.TileFlipMode));
        super(bgTile, parent);
        super.addForeground(fgTile);
        if (fgTile != null) {
            var RGBReplace: RGBReplace = new RGBReplace(Main.ME.options.getTierColor("Brutality"), Main.ME.options.getTierColor("Survival"), Main.ME.options.getTierColor("Tactic"));
            (cast this.foreground.addShader(RGBReplace) : RGBReplace);
        }
    }
}

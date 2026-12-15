// This file has been completely decompiled.
package ui.icon;

import shader.GradientHiLo;
import ui.icon.Icon;

class PerkIcon extends Icon {
    public function new(tierKind: String, fgTile: h2d.Tile, parent: h2d.Object<Dynamic>) {
        var bgTile: h2d.Tile = Assets.ui.getTile("perkBg", 0, (null : libs.heaps.slib.TileFlipMode));
        super(bgTile, parent);
        var gradientHiLo: GradientHiLo = new GradientHiLo(0, Main.ME.options.getTierColor(tierKind), null);
        (cast super.addShader(gradientHiLo) : GradientHiLo);
        super.addForeground(fgTile);
    }
}

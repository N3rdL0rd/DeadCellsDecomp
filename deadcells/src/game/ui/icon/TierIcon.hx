// This file has been completely decompiled.
package ui.icon;

import shader.GradientHiLo;

class TierIcon extends h2d.Bitmap {
    public var tierKind: String;
    public var tileName: String;

    public function new(tierKind: String, parent: h2d.Object<Dynamic>) {
        this.tileName = "iconNeutral";
        super(null, parent);
        this.tierKind = tierKind;
        this.initTierIcon();
        this.tile = Assets.ui.getTile(this.tileName, 0, (null : libs.heaps.slib.TileFlipMode));
    }

    public function initTierIcon(): Void {
        if (this.tierKind == null) {
            return;
        }
        var var15: String = this.tierKind;
        switch (var15) {
            case "Brutality":
                var15 = "iconBrutality";
            case "Survival":
                var15 = "iconSurvive";
            case "Tactic":
                var15 = "iconTactic";
        }
        this.tileName = var15;
        var gradientHiLo: GradientHiLo = new GradientHiLo(0, Main.ME.options.getTierColor(this.tierKind), null);
        (cast super.addShader(gradientHiLo) : GradientHiLo);
    }
}

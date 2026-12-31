// This file has been completely decompiled.
package ui.icon;

import shader.GradientHiLo;

class TierIcon extends h2d.Bitmap {
    public var tierKind: String;
    public var tileName: String;

    public function new(tierKind: String, parent: h2d.Object) {
        this.tileName = "iconNeutral";
        super(null, parent);
        this.tierKind = tierKind;
        this.initTierIcon();
        this.tile = Assets.ui.getTile(this.tileName, (null : libs.heaps.slib.TileFlipMode));
    }

    public function initTierIcon(): Void {
        if (this.tierKind == null) {
            return;
        }
        var tierKind: String = this.tierKind;
        switch (tierKind) {
            case "Brutality":
                tierKind = "iconBrutality";
            case "Survival":
                tierKind = "iconSurvive";
            case "Tactic":
                tierKind = "iconTactic";
        }
        this.tileName = tierKind;
        var gradientHiLo: GradientHiLo = new GradientHiLo(0, Main.ME.options.getTierColor(this.tierKind), null);
        (cast super.addShader(gradientHiLo) : GradientHiLo);
    }
}

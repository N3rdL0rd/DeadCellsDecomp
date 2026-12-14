// This file has been completely decompiled.
package ui.hud.map;

import ui.hud.map.MapFow;

class MapMask extends h2d.Mask {
    public var fow: MapFow;

    public function new(fow: MapFow) {
        super(1, 1, null);
        this.fow = fow;
    }

    public override function drawRec(ctx: h2d.RenderContext): Void {
        this.fow.drawRec(ctx);
        super.drawRec(ctx);
    }
}

// This file has been completely decompiled.
package light;

import light.LightedLayers;

class Background extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var lightedLayers: LightedLayers;

    public function new(parent: h2d.Object<Dynamic>) {
        super(parent);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        this.lightedLayers = null;
        var p: h2d.Object<Dynamic> = this;
        while (true) {
            if (!p.visible) {
                return;
            }
            var lr: LightedLayers = Std.downcast(p, LightedLayers);
            if (lr != null) {
                this.lightedLayers = lr;
                break;
            }
            p = p.parent;
            if (p == null) {
                break;
            }
        }
    }

    public override function drawRec(ctx: h2d.RenderContext): Void {
        if (this.lightedLayers == null) {
            return;
        }
        var o: Bool = this.lightedLayers.drawingBackground;
        this.lightedLayers.drawingBackground = true;
        super.drawRec(ctx);
        this.lightedLayers.drawingBackground = o;
    }
}

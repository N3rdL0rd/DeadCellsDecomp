// This file has been completely decompiled.
package light;

import light.LightedLayers;

class Background extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var lightedLayers: LightedLayers;

    public function new(parent: h2d.Object<Dynamic>) {
        super(parent);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        var lr: LightedLayers;
        super.sync(ctx);
        this.lightedLayers = null;
        var p: h2d.Object<Dynamic> = this;
        while (true) {
            if (!p.visible) {
                return;
            }
            var check: Bool = Std.is(p, LightedLayers);
            if (check) {
                lr = (cast p : LightedLayers);
            } else {
                lr = null;
            }
            if (lr != null) {
                this.lightedLayers = lr;
                break;
            }
            var pParent: h2d.Object<Dynamic> = p.parent;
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

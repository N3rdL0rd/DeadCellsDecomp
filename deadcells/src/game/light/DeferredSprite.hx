// This file has been completely decompiled.
package light;


class DeferredSprite extends h2d.Object {
    public var next: DeferredSprite;
    public var lightedLayers: LightedLayers;
    public var groups: Int;
    public var culled: Bool;

    public function new(p: h2d.Object) {
        this.groups = -1;
        super(p);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        this.lightedLayers = null;
        var p: h2d.Object = this;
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
        this.culled = this.lightedLayers == null || this.cull(ctx);
        if (!this.culled) {
            var lightedLayersDeferreds: light.LightedLayers.LightDeferredList = this.lightedLayers.deferreds;
            this.next = null;
            if (lightedLayersDeferreds.first == null) {
                lightedLayersDeferreds.first = this;
                lightedLayersDeferreds.last = lightedLayersDeferreds.first;
            } else {
                lightedLayersDeferreds.last.next = this;
            }
            lightedLayersDeferreds.last = this;
        }
    }

    public function cull(ctx: h2d.RenderContext): Bool {
        return false;
    }

    public override function drawRec(ctx: h2d.RenderContext): Void {
        if (this.lightedLayers == null) {
            return;
        }
        if (this.lightedLayers.deferredMask & this.groups != 0) {
            super.drawRec(ctx);
        }
    }
}

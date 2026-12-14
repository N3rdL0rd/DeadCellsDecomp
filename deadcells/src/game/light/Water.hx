// This file has been completely decompiled.
package light;

import light.LightedLayers.DeferredSprite;
import shader.SSReflection;

class Water extends DeferredSprite {
    public static var GROUP: Int = 8;

    public var stepSize: Int;
    public var shader: SSReflection;

    public function new(p: h2d.Object<Dynamic>) {
        this.stepSize = 24;
        super(p);
        this.groups = Water.GROUP;
        this.shader = new SSReflection();
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        this.shader.time__ = pr.Game.ME.ftime / hxd.Timer.wantedFPS;
        if (this.lightedLayers != null) {
            this.shader.stepSize__ = this.stepSize / this.lightedLayers.maxHei;
        }
    }
}

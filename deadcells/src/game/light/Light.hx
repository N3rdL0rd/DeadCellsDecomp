// This file has been completely decompiled.
package light;

import light.LightGraphics;
import light.LightedLayers.DeferredSprite;

class Light extends DeferredSprite {
    public static var GROUP: Int = 1;

    public var color: h3d.Vector;
    public var depth: Float;
    public var volume: LightGraphics;

    public function new(p: h2d.Object<Dynamic>) {
        super(p);
        this.color = new h3d.Vector(0.5, 0.5, 0.5);
        this.depth = 0.0;
        this.volume = new LightGraphics(this);
        this.volume.blendMode = h2d.BlendMode.Add;
        this.groups = Light.GROUP;
    }

    public function setColor(c: Int): Void {
        var color2: h3d.Vector = this.color;
        color2.x = (c >>> 16 & 255) / 255.0;
        color2.y = (c >>> 8 & 255) / 255.0;
        color2.z = (c & 255) / 255.0;
        color2.w = 1.0;
    }
}

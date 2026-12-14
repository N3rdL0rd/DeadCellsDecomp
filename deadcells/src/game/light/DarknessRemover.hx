// This file has been completely decompiled.
package light;

import light.LightedLayers.DeferredSprite;

class DarknessRemover extends DeferredSprite {
    public static var GROUP: Int = 64;

    public function new(p: h2d.Object<Dynamic>) {
        super(p);
        this.groups = DarknessRemover.GROUP;
    }
}

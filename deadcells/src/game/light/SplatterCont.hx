// This file has been completely decompiled.
package light;

import light.LightedLayers.DeferredSprite;

class SplatterCont extends DeferredSprite {
    public static var GROUP: Int = 32;

    public function new(p: h2d.Object<Dynamic>) {
        super(p);
        this.groups = SplatterCont.GROUP;
    }
}

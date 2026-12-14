// This file has been completely decompiled.
package light;

import light.LightedLayers.DeferredSprite;

class TopFx extends DeferredSprite {
    public static var GROUP: Int = 16;

    public function new(p: h2d.Object<Dynamic>) {
        super(p);
        this.groups = TopFx.GROUP;
    }
}

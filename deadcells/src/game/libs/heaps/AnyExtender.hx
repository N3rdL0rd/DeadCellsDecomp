// This file has been completely decompiled.
package libs.heaps;

import libs.heaps.ImageExtender;

class AnyExtender {
    public static function toNormalMap(any: hxd.res.Any): h3d.mat.Texture {
        return ImageExtender.toNormalMap(any.toImage());
    }
}

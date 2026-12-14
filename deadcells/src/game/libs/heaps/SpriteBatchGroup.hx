// This file has been completely decompiled.
package libs.heaps;

import libs.heaps.MultiTileObject.MultiTileObject_libs_heaps_slib_HSpriteBatch;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;

class SpriteBatchGroup extends MultiTileObject_libs_heaps_slib_HSpriteBatch {
    public function new(libs_: Array<SpriteLib>, parent: h2d.Object<Dynamic>) {
        super(libs_, parent);
    }

    public function setHasRotationScale(hasRotationScale: Bool): Void {
        var spriteBatch: { function hasNext(): Bool; function next(): HSpriteBatch; } = this.objectsByTextureId.iterator();
        while (spriteBatch.hasNext()) {
            var spriteBatch1: HSpriteBatch = spriteBatch.next();
            spriteBatch1.hasRotationScale = hasRotationScale;
        }
    }
}

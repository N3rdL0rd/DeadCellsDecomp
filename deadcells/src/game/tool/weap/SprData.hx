// This file has been completely decompiled.
package tool.weap;

import libs.heaps.slib.AnimManager.StateAnim;
import libs.heaps.slib.AnimManager.SpriteLib;

class SprData {
    public var lib: SpriteLib;
    public var mob: en.Mob;
    public var pivotY: Float;
    public var stateAnims: Array<StateAnim>;

    public function new() {
        this.stateAnims = ([] : Array<StateAnim>);
    }
}

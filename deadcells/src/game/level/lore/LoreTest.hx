// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;

class LoreTest extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(LoreTest);

    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public override function getCLID(): Int {
        return LoreTest.__clid;
    }
}

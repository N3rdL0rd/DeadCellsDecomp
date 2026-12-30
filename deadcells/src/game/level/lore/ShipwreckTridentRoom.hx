// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
import libs.heaps.slib.HSprite;

class ShipwreckTridentRoom extends LoreManager {
    public var swordY: Float;

    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public override function onDropLoot(e: en.inter.Examinable, by: Entity, examinableId: String): Void {
        super.onDropLoot(e, by, examinableId);
        var tridentSprite: HSprite = super.getSprite("tridentRoomWeapons");
        if (tridentSprite != null && tridentSprite != null && tridentSprite.parent != null) {
            tridentSprite.parent.removeChild(tridentSprite);
        }
    }
}

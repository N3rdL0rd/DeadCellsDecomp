// This file has been completely decompiled.
package pow;

class SlowOrb extends Power {
    public function new(e: Entity, item: tool.InventItem) {
        super(e, null);
        for (e in this.owner._level.getEntities(en.bu.Orb)) {
            if (e.item == item) {
                e.destroy();
            }
        }
        (new en.bu.Orb(this.owner, item)).init();
    }
}

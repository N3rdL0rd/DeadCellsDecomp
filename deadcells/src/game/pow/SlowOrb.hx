// This file has been completely decompiled.
package pow;

class SlowOrb extends Power {
    public function new(e: Entity, item: tool.InventItem) {
        super(e, null);
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 37167) : Array<en.bu.Orb>)) {
            if (e.item == item) {
                e.destroy();
            }
        }
        (new en.bu.Orb(this.owner, item)).init();
    }
}

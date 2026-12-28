// This file has been completely decompiled.
package tool.weap.sh;
class GreedShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "blockGreedShield";
        this.parryAnimId = "blockEndGreedShield";
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (sourceAtk != null) {
            var iid: String;
            if (sourceAtk.source != null && !sourceAtk.source.destroyed && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29)) && Std.is(sourceAtk.source, en.Mob) && !sourceAtk.source.cd.fastCheck.exists(1495269376)) {
                sourceAtk.source.cd._setF(1495269376, 10.0 * sourceAtk.source.cd.baseFps, false);
                iid = "GreedGem";
                var e: en.loot.PreciousItem;
                e = new en.loot.PreciousItem(this.owner._level, sourceAtk.source.lastStablePt.cx, sourceAtk.source.lastStablePt.cy, tool.InventItem.fromItem(iid, this.owner._level.map.lootLevel));
                e.init();
                e.cancelVelocities();
                e.bump(-sourceAtk.dirSourceToTarget() * 0.3, -0.2, null);
            }
            if (sourceAtk.source != null && !sourceAtk.hasTag(18) && (sourceAtk.source == null || sourceAtk.carrier != null || sourceAtk.hasTag(14) || sourceAtk.hasTag(29)) && sourceAtk.carrier != null && !this.owner.cd.fastCheck.exists(1495269376 | (sourceAtk.source.__uid & 2097151))) {
                this.owner.cd._setF((1495269376 | (sourceAtk.source.__uid & 2097151)), 10.0 * this.owner.cd.baseFps, false);
                iid = "GreedArrow";
                var preciousItem: en.loot.PreciousItem;
                preciousItem = new en.loot.PreciousItem(this.owner._level, (((sourceAtk.carrier != null ? sourceAtk.carrier : sourceAtk.source)).lastStablePt.cx), ((sourceAtk.carrier != null ? sourceAtk.carrier : sourceAtk.source)).lastStablePt.cy, tool.InventItem.fromItem(iid, this.owner._level.map.lootLevel));
                preciousItem.init();
                preciousItem.cancelVelocities();
                preciousItem.bump(-sourceAtk.dirSourceToTarget() * 0.3, -0.2, null);
            }
        }
    }
}

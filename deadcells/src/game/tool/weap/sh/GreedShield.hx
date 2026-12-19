// This file has been completely decompiled.
package tool.weap.sh;
class GreedShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "blockGreedShield";
        this.parryAnimId = "blockEndGreedShield";
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        var sourceCd: tool.Cooldown;
        var iid: String;
        var e: en.loot.PreciousItem;
        var ownerCd: tool.Cooldown;
        var var104: Int;
        var var132: pr.Level;
        var var134: Entity;
        var lastStablePtCx: Int;
        var var138: Entity;
        var preciousItem: en.loot.PreciousItem;
        super.onShieldBlock(sourceAtk, fullParry);
        if (sourceAtk != null) {
            if (sourceAtk.source != null && !sourceAtk.source.destroyed && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29)) && Std.is(sourceAtk.source, en.Mob) && !sourceAtk.source.cd.fastCheck.exists(1495269376)) {
                sourceCd = sourceAtk.source.cd;
                sourceCd._setF(1495269376, 10.0 * sourceAtk.source.cd.baseFps, false);
                iid = "GreedGem";
                e = new en.loot.PreciousItem(this.owner._level, sourceAtk.source.lastStablePt.cx, sourceAtk.source.lastStablePt.cy, tool.InventItem.fromItem(iid, this.owner._level.map.lootLevel));
                e.init();
                e.cancelVelocities();
                e.bump(-sourceAtk.dirSourceToTarget() * 0.3, -0.2, null);
            }
            if (sourceAtk.source != null && !sourceAtk.hasTag(18) && (sourceAtk.source == null || sourceAtk.carrier != null || sourceAtk.hasTag(14) || sourceAtk.hasTag(29)) && sourceAtk.carrier != null && !this.owner.cd.fastCheck.exists(1495269376 | (sourceAtk.source.__uid & 2097151))) {
                ownerCd = this.owner.cd;
                var104 = 1495269376 | (sourceAtk.source.__uid & 2097151);
                ownerCd._setF(var104, 10.0 * this.owner.cd.baseFps, false);
                iid = "GreedArrow";
                var132 = this.owner._level;
                if (sourceAtk.carrier != null) {
                    var134 = sourceAtk.carrier;
                } else {
                    var134 = sourceAtk.source;
                }
                lastStablePtCx = var134.lastStablePt.cx;
                if (sourceAtk.carrier != null) {
                    var138 = sourceAtk.carrier;
                } else {
                    var138 = sourceAtk.source;
                }
                preciousItem = new en.loot.PreciousItem(var132, lastStablePtCx, var138.lastStablePt.cy, tool.InventItem.fromItem(iid, this.owner._level.map.lootLevel));
                preciousItem.init();
                preciousItem.cancelVelocities();
                preciousItem.bump(-sourceAtk.dirSourceToTarget() * 0.3, -0.2, null);
            }
        }
    }
}

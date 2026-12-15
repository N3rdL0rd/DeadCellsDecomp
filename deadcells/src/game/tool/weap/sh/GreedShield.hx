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
        var var50: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var iid: String;
        var e: en.loot.PreciousItem;
        var ownerCd: tool.Cooldown;
        var var104: Int;
        var var114: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var132: pr.Level;
        var var134: Entity;
        var lastStablePtCx: Int;
        var var138: Entity;
        var preciousItem: en.loot.PreciousItem;
        super.onShieldBlock(sourceAtk, fullParry);
        if (sourceAtk != null) {
            if (sourceAtk.source != null && !sourceAtk.source.destroyed && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29)) && Std.is(sourceAtk.source, en.Mob) && !sourceAtk.source.cd.fastCheck.exists(1495269376)) {
                sourceCd = sourceAtk.source.cd;
                var50 = Math.ffloor(10.0 * sourceAtk.source.cd.baseFps * 1000.0) / 1000.0;
                get2 = sourceCd.fastCheck.get(1495269376);
                if (get2 == null || !(var50 < get2.frames) || !false) {
                    if (var50 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            sourceCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            sourceCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var50;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1495269376, var50);
                            sourceCd.fastCheck.set(1495269376, cdInst);
                            sourceCd.cdList.push(cdInst);
                        }
                    }
                }
                iid = "GreedGem";
                e = new en.loot.PreciousItem(this.owner._level, sourceAtk.source.lastStablePt.cx, sourceAtk.source.lastStablePt.cy, tool.InventItem.fromItem(iid, this.owner._level.map.lootLevel));
                e.init();
                e.cancelVelocities();
                e.bump(-sourceAtk.dirSourceToTarget() * 0.3, -0.2, null);
            }
            if (sourceAtk.source != null && !sourceAtk.hasTag(18) && (sourceAtk.source == null || sourceAtk.carrier != null || sourceAtk.hasTag(14) || sourceAtk.hasTag(29)) && sourceAtk.carrier != null && !this.owner.cd.fastCheck.exists(1495269376 | (sourceAtk.source.__uid & 2097151))) {
                ownerCd = this.owner.cd;
                var104 = 1495269376 | (sourceAtk.source.__uid & 2097151);
                var114 = Math.ffloor(10.0 * this.owner.cd.baseFps * 1000.0) / 1000.0;
                get3 = ownerCd.fastCheck.get(var104);
                if (get3 == null || !(var114 < get3.frames) || !false) {
                    if (var114 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            ownerCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            ownerCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var114;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(var104, var114);
                            ownerCd.fastCheck.set(var104, cdInst2);
                            ownerCd.cdList.push(cdInst2);
                        }
                    }
                }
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

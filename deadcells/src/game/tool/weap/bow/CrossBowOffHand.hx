// This file has been completely decompiled.
package tool.weap.bow;
class CrossBowOffHand extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function playReleaseSfx(volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float> = null, pitch: Null<Float> = null): Void {
        if (!this.owner.cd.fastCheck.exists(1530920960)) {
            super.customPlaySfx("Release", null, volume, holdCond, loop, fadeOutTime, pitch);
        }
    }

    public override function onExecute(): Bool {
        var var21: Bool;
        var var40: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onExecute();
        var crossBowWeapon: tool.Cooldown.Weapon = null;
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            if (weapon.wInfos.item == "CrossBow") {
                crossBowWeapon = weapon;
                break;
            }
        }
        if (crossBowWeapon != null) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var35: Float = 99999.0 * this.owner.cd.baseFps;
            if (ownerCd.fastCheck.exists(1530920960)) {
                var21 = true;
            } else {
                var40 = Math.ffloor(var35 * 1000.0) / 1000.0;
                get2 = ownerCd.fastCheck.get(1530920960);
                if (get2 == null || var40 >= get2.frames || !false) {
                    if (var40 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            ownerCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            ownerCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var40;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1530920960, var40);
                            ownerCd.fastCheck.set(1530920960, cdInst);
                            ownerCd.cdList.push(cdInst);
                        }
                    }
                }
                var21 = false;
            }
            if (!var21) {
                crossBowWeapon.setCritFeedback(null);
            }
            for (ammo in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
                if (ammo.item == crossBowWeapon.item) {
                    ammo.fallFromEntity(true);
                }
            }
            crossBowWeapon.item.refillAmmo();
        }
        return false;
    }
}

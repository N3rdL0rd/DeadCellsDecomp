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
        var hasSetF: Bool;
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
            hasSetF = ownerCd._hasSetF(1530920960, 99999.0 * this.owner.cd.baseFps, false);
            if (!hasSetF) {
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

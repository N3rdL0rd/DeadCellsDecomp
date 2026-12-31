// This file has been completely decompiled.
package tool.weap.dual;
class SharedComboWeapon extends tool.Cooldown.Weapon {
    public static var sharedCycle: Int = 0;
    public static var sharedCombo: Array<tool.Cooldown.Weapon> = [];

    public var share: Bool;

    public function new(owner: en.Hero, i: tool.InventItem) {
        this.share = true;
        super(owner, i);
    }

    public override function get_cycle(): Int {
        if (this.share) {
            if (this.skills != null) {
                var sharedComboWeaponSharedCycle: Int;
                sharedComboWeaponSharedCycle = tool.weap.dual.SharedComboWeapon.sharedCycle;
                var prevSkillCount: Int;
                prevSkillCount = this.skills.length - 1;
                return (sharedComboWeaponSharedCycle < prevSkillCount ? sharedComboWeaponSharedCycle : prevSkillCount);
            }
            return 0;
        }
        return super.get_cycle();
    }

    public override function set_cycle(v: Int): Int {
        if (this.share) {
            tool.weap.dual.SharedComboWeapon.sharedCycle = v;
            return v;
        }
        return super.set_cycle(v);
    }

    public override function cancelChain(): Void {
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            if (weapon != null && weapon != this && weapon.get_curSkill().chargeF > 0.0) {
                return;
            }
        }
        super.cancelChain();
        tool.weap.dual.SharedComboWeapon.sharedCombo = ([] : Array<tool.Cooldown.Weapon>);
    }

    public override function incrementCycle(): Void {
        var self = this;
        if (this.share) {
            if (super.isLastCycle()) {
                this.set_cycle(0);
                tool.weap.dual.SharedComboWeapon.sharedCombo = ([] : Array<tool.Cooldown.Weapon>);
            } else {
                self.set_cycle(self.get_cycle() + 1);
                tool.weap.dual.SharedComboWeapon.sharedCombo.push(this);
            }
        } else {
            super.incrementCycle();
        }
    }

    public override function setCycleLossCD(): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.setF("atkCycleLossShared", (cast 1) * this.owner.cd.baseFps, false);
    }

    public override function hasCycleLossCD(): Bool {
        return this.owner.cd.has("atkCycleLossShared");
    }
}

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
        var sharedComboWeaponSharedCycle: Int;
        var var8: Int;
        if (this.share) {
            if (this.skills != null) {
                sharedComboWeaponSharedCycle = tool.weap.dual.SharedComboWeapon.sharedCycle;
                var8 = this.skills.length - 1;
                return (sharedComboWeaponSharedCycle < var8 ? sharedComboWeaponSharedCycle : var8);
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
        var cdInst: tool.Cooldown.CdInst;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var20: Float = Math.ffloor((cast 1) * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1451229184);
        if (get2 == null || !(var20 < get2.frames) || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1451229184, var20);
                    ownerCd.fastCheck.set(1451229184, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
    }

    public override function hasCycleLossCD(): Bool {
        return this.owner.cd.fastCheck.exists(1451229184);
    }
}

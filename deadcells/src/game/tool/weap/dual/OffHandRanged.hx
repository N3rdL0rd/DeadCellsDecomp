// This file has been completely decompiled.
package tool.weap.dual;

import ui.HUD;
import tool.Cooldown.Weapon;
import en.Active;

class OffHandRanged extends tool.weap.BaseBow {
    public function new(owner: en.Hero, item: tool.InventItem) {
        super(owner, item);
    }

    public function getMainWeapon(): tool.Cooldown.Weapon {
        var item: tool.InventItem = this.item;
        var k: String = item.getItemData().commonProps.item;
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            if (weapon != null && weapon.wInfos.item == k) {
                return weapon;
            }
        }
        return null;
    }

    public override function consumeAmmo(): Bool {
        var mainItem: tool.InventItem = this.getMainWeapon().item;
        if (mainItem == null) {
            return false;
        }
        var flag: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            flag = mainItem.getKindId() != null;
        }
        var flag2: Bool;
        if (flag) {
            flag2 = mainItem.getItemData().commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (!flag2) {
            return true;
        }
        if (mainItem.ammo <= 0) {
            return false;
        }
        var n: Int = mainItem.ammo - 1;
        var flag3: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag3 = false;
        } else {
            flag3 = mainItem.getKindId() != null;
        }
        var flag4: Bool;
        if (flag3) {
            flag4 = mainItem.getItemData().commonProps.ammo != null;
        } else {
            flag4 = false;
        }
        var ammo: Int;
        if (flag4) {
            var maxAmmo: Int = mainItem.getMaxAmmo();
            var maxAmmo2: Int;
            if (n < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < n) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = n;
                }
            }
            ammo = maxAmmo2;
        } else {
            ammo = n;
        }
        @:bypassAccessor mainItem.ammo = ammo;
        var flag5: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag5 = false;
        } else {
            flag5 = mainItem.getKindId() != null;
        }
        var flag6: Bool;
        if (flag5) {
            flag6 = mainItem.getItemData().commonProps.ammo != null;
        } else {
            flag6 = false;
        }
        var flag7: Bool;
        if (flag6) {
            flag7 = cast(mainItem.getItemData().commonProps.ammoRecoveryStart, Float) > 0.0;
        } else {
            flag7 = false;
        }
        if (flag7) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var n2: Int = 1109393408 | (mainItem.permanentId & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var flag8: Bool;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag8 = false;
            } else {
                flag8 = mainItem.getKindId() != null;
            }
            var flag9: Bool;
            if (flag8) {
                flag9 = mainItem.getItemData().commonProps.ammo != null;
            } else {
                flag9 = false;
            }
            var flag10: Bool;
            if (flag9) {
                flag10 = cast(mainItem.getItemData().commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                flag10 = false;
            }
            var ammoRecoveryStart: Float;
            if (flag10) {
                ammoRecoveryStart = cast(mainItem.getItemData().commonProps.ammoRecoveryStart, Float);
            } else {
                ammoRecoveryStart = 0.0;
            }
            ownerCd._setF(n2, ammoRecoveryStart * ownerCd2.baseFps, false);
        }
        this.updateAmmoHud();
        return true;
    }

    public override function updateAmmoHud(): Void {
        var mainItem: tool.InventItem = this.getMainWeapon().item;
        var flag: Bool;
        if (mainItem != null) {
            var flag2: Bool;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag2 = false;
            } else {
                flag2 = mainItem.getKindId() != null;
            }
            var flag3: Bool;
            if (flag2) {
                flag3 = mainItem.getItemData().commonProps.ammo != null;
            } else {
                flag3 = false;
            }
            flag = !flag3;
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        HUD.ME.updateAmmo(mainItem);
    }
}

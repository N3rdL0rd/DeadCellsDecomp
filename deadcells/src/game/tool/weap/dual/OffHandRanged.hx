// This file has been completely decompiled.
package tool.weap.dual;

import ui.HUD;
import tool.Weapon;
import en.Active;

class OffHandRanged extends tool.weap.BaseBow {
    public function new(owner: en.Hero, item: tool.InventItem) {
        super(owner, item);
    }

    public function getMainWeapon(): tool.Weapon {
        var item: tool.InventItem = this.item;
        var k: String = item.getItemData().commonProps.itemId.toString();
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            if (weapon != null && weapon.wInfos.itemId.toString() == k) {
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
        var hasAmmo: Bool;
        if (flag) {
            hasAmmo = mainItem.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        if (!hasAmmo) {
            return true;
        }
        if (mainItem.ammo <= 0) {
            return false;
        }
        var prevAmmo: Int = mainItem.ammo - 1;
        var flag3: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag3 = false;
        } else {
            flag3 = mainItem.getKindId() != null;
        }
        var hasAmmo2: Bool;
        if (flag3) {
            hasAmmo2 = mainItem.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo2 = false;
        }
        var ammo: Int;
        if (hasAmmo2) {
            var maxAmmo: Int = mainItem.getMaxAmmo();
            var maxAmmo2: Int;
            if (prevAmmo < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < prevAmmo) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = prevAmmo;
                }
            }
            ammo = maxAmmo2;
        } else {
            ammo = prevAmmo;
        }
        @:bypassAccessor mainItem.ammo = ammo;
        var flag5: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag5 = false;
        } else {
            flag5 = mainItem.getKindId() != null;
        }
        var hasAmmo3: Bool;
        if (flag5) {
            hasAmmo3 = mainItem.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo3 = false;
        }
        var flag7: Bool;
        if (hasAmmo3) {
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
            var hasAmmo: Bool;
            if (flag8) {
                hasAmmo = mainItem.getItemData().commonProps.ammo != null;
            } else {
                hasAmmo = false;
            }
            var flag10: Bool;
            if (hasAmmo) {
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
            var hasAmmo: Bool;
            if (flag2) {
                hasAmmo = mainItem.getItemData().commonProps.ammo != null;
            } else {
                hasAmmo = false;
            }
            flag = !hasAmmo;
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        HUD.ME.updateAmmo(mainItem);
    }
}

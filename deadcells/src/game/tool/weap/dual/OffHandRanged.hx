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
        var hasAmmo: Bool = !(pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo)
            && mainItem.getKindId() != null
            && mainItem.getItemData().commonProps.ammo != null;
        if (!hasAmmo) {
            return true;
        }
        if (mainItem.ammo <= 0) {
            return false;
        }
        var prevAmmo: Int = mainItem.ammo - 1;
        var hasAmmo2: Bool = !(pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo)
            && mainItem.getKindId() != null
            && mainItem.getItemData().commonProps.ammo != null;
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
        var hasAmmo3: Bool = !(pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo)
            && mainItem.getKindId() != null
            && mainItem.getItemData().commonProps.ammo != null;
        if (hasAmmo3 && cast(mainItem.getItemData().commonProps.ammoRecoveryStart, Float) > 0.0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var n2: Int = 1109393408 | (mainItem.permanentId & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var hasAmmo: Bool = !(pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo)
                && mainItem.getKindId() != null
                && mainItem.getItemData().commonProps.ammo != null;
            var flag10: Bool = hasAmmo && cast(mainItem.getItemData().commonProps.ammoRecoveryStart, Float) > 0.0;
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
            var hasAmmo: Bool = !(pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo)
                && mainItem.getKindId() != null
                && mainItem.getItemData().commonProps.ammo != null;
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

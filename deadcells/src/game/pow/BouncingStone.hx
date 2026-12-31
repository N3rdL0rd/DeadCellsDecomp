// This file has been completely decompiled.
package pow;

import ui.HUD;
import ui.hud.Skill;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class BouncingStone extends Power {
    public function new(o: Entity, i: tool.InventItem) {
        var itemData;
        super(o, i);
        this.throwStone();
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent(loaderTmp.loadCache("sfx/weapon/purpleDLC_boucingStone.wav", hxd.res.Sound), null, null, null);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
        }
        super.setDurationS(super.getModifiedDuration(cast(itemData.props.duration, Float)));
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().hideIcon();
        }
    }

    public function get_hudSkill(): Skill {
        var inventoryNbActives: Int = (cast this.owner : en.Hero).inventory.nbActives;
        for (i in 0...inventoryNbActives) {
            var owner: en.Hero;
            owner = (cast this.owner : en.Hero);
            var inventory: tool.Inventory;
            inventory = owner.inventory;
            if (owner.inventory.getActiveOn(i) == this.item) {
                return HUD.ME.skillPowers[i];
            }
        }
        return null;
    }

    public override function onEnd(): Void {
        super.onEnd();
        (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().showIcon();
        }
    }

    public function throwStone(): Void {
        var owner2: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData = (cast item4.getItemData());
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner2, item3, itemData.props.power);
        atk.addTag(14);
        atk.addTag(7);
        atk.breachBonus = -0.5;
        var ang: Float = (this.owner.dir == 1 ? Math.PI * 1.8 : Math.PI * 1.2);
        var item5: tool.InventItem = this.item;
        var owner3: en.Hero = (cast this.owner : en.Hero);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData2 = (cast item6.getItemData());
        }
        var b: en.bu.BouncingStoneBullet = new en.bu.BouncingStoneBullet(item5, owner3, atk, ang, cast(itemData2.props.speed, Float), this.owner.dir);
        b.init();
        b.pierceCount += 99999;
        b.ignoreWalls = false;
        b.maxDist = 2399976.0;
        var bCd: tool.Cooldown = b.cd;
        bCd._setF(-1998585856, 0.4 * b.cd.baseFps, false);
        var bCd2: tool.Cooldown = b.cd;
        var bCd3: tool.Cooldown = b.cd;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item7: tool.InventItem = this.item;
            itemData3 = (cast item7.getItemData());
        }
        bCd2._setF(1035993088, super.getModifiedDuration(cast(itemData3.props.duration, Float)) * bCd3.baseFps, false);
    }
}

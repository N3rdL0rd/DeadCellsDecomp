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
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        super(o, i);
        this.throwStone();
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent(loaderTmp.loadCache("sfx/weapon/purpleDLC_boucingStone.wav", hxd.res.Sound), null, null, null);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam48):
                        enumParam = enumParam48;
                    case Active(enumParam49):
                        enumParam = enumParam49;
                    case Talisman(enumParam50):
                        enumParam = enumParam50;
                    case BagItem(enumParam51):
                        enumParam = enumParam51;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam52):
                        enumParam = enumParam52;
                    case PreciousLoot(enumParam53):
                        enumParam = enumParam53;
                    case Meta(enumParam54):
                        enumParam = enumParam54;
                    case Perk(enumParam55):
                        enumParam = enumParam55;
                    case Skin(enumParam56):
                        enumParam = enumParam56;
                    case Head(enumParam57):
                        enumParam = enumParam57;
                    case Aspect(enumParam58):
                        enumParam = enumParam58;
                    case BossRushStatueUnlock(enumParam59):
                        enumParam = enumParam59;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item._itemData;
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
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam169):
                        enumParam = enumParam169;
                    case Active(enumParam170):
                        enumParam = enumParam170;
                    case Talisman(enumParam171):
                        enumParam = enumParam171;
                    case BagItem(enumParam172):
                        enumParam = enumParam172;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam173):
                        enumParam = enumParam173;
                    case PreciousLoot(enumParam174):
                        enumParam = enumParam174;
                    case Meta(enumParam175):
                        enumParam = enumParam175;
                    case Perk(enumParam176):
                        enumParam = enumParam176;
                    case Skin(enumParam177):
                        enumParam = enumParam177;
                    case Head(enumParam178):
                        enumParam = enumParam178;
                    case Aspect(enumParam179):
                        enumParam = enumParam179;
                    case BossRushStatueUnlock(enumParam180):
                        enumParam = enumParam180;
                }
                item4._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item4._itemData);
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
            if (item6._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item6.kind;
                switch (kind3) {
                    case Weapon(enumParam181):
                        enumParam = enumParam181;
                    case Active(enumParam182):
                        enumParam = enumParam182;
                    case Talisman(enumParam183):
                        enumParam = enumParam183;
                    case BagItem(enumParam184):
                        enumParam = enumParam184;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam185):
                        enumParam = enumParam185;
                    case PreciousLoot(enumParam186):
                        enumParam = enumParam186;
                    case Meta(enumParam187):
                        enumParam = enumParam187;
                    case Perk(enumParam188):
                        enumParam = enumParam188;
                    case Skin(enumParam189):
                        enumParam = enumParam189;
                    case Head(enumParam190):
                        enumParam = enumParam190;
                    case Aspect(enumParam191):
                        enumParam = enumParam191;
                    case BossRushStatueUnlock(enumParam192):
                        enumParam = enumParam192;
                }
                item6._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item6._itemData);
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
            if (item7._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item7.kind;
                switch (kind4) {
                    case Weapon(enumParam193):
                        enumParam = enumParam193;
                    case Active(enumParam194):
                        enumParam = enumParam194;
                    case Talisman(enumParam195):
                        enumParam = enumParam195;
                    case BagItem(enumParam196):
                        enumParam = enumParam196;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam197):
                        enumParam = enumParam197;
                    case PreciousLoot(enumParam198):
                        enumParam = enumParam198;
                    case Meta(enumParam199):
                        enumParam = enumParam199;
                    case Perk(enumParam200):
                        enumParam = enumParam200;
                    case Skin(enumParam201):
                        enumParam = enumParam201;
                    case Head(enumParam202):
                        enumParam = enumParam202;
                    case Aspect(enumParam203):
                        enumParam = enumParam203;
                    case BossRushStatueUnlock(enumParam204):
                        enumParam = enumParam204;
                }
                item7._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item7._itemData);
        }
        bCd2._setF(1035993088, super.getModifiedDuration(cast(itemData3.props.duration, Float)) * bCd3.baseFps, false);
    }
}

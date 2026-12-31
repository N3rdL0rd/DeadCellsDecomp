// This file has been completely decompiled.
package pow;

import ui.HUD;
import ui.hud.Skill;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class BouncingStone extends Power {
    public function new(o: Entity, i: tool.InventItem) {
        var var16;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var21: String;
        super(o, i);
        this.throwStone();
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent(loaderTmp1.loadCache("sfx/weapon/purpleDLC_boucingStone.wav", hxd.res.Sound), null, null, null);
        if (this.item == null) {
            var16 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam48):
                        var21 = enumParam48;
                    case Active(enumParam49):
                        var21 = enumParam49;
                    case Talisman(enumParam50):
                        var21 = enumParam50;
                    case BagItem(enumParam51):
                        var21 = enumParam51;
                    case __D_Passive:
                        var21 = null;
                    case Consumable(enumParam52):
                        var21 = enumParam52;
                    case PreciousLoot(enumParam53):
                        var21 = enumParam53;
                    case Meta(enumParam54):
                        var21 = enumParam54;
                    case Perk(enumParam55):
                        var21 = enumParam55;
                    case Skin(enumParam56):
                        var21 = enumParam56;
                    case Head(enumParam57):
                        var21 = enumParam57;
                    case Aspect(enumParam58):
                        var21 = enumParam58;
                    case BossRushStatueUnlock(enumParam59):
                        var21 = enumParam59;
                }
                item3._itemData = dataItem.byId.get(var21);
            }
            var16 = item3._itemData;
        }
        super.setDurationS(super.getModifiedDuration(cast(var16.props.duration, Float)));
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().hideIcon();
        }
    }

    public function get_hudSkill(): Skill {
        var inventoryNbActives: Int = (cast this.owner : en.Hero).inventory.nbActives;
        for (i in 0...inventoryNbActives) {
            var owner2: en.Hero;
            owner2 = (cast this.owner : en.Hero);
            var inventory2: tool.Inventory;
            inventory2 = owner2.inventory;
            if (owner2.inventory.getActiveOn(i) == this.item) {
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
        var var5: Rows.ItemRow2;
        var var12: String;
        if (this.item == null) {
            var5 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam169):
                        var12 = enumParam169;
                    case Active(enumParam170):
                        var12 = enumParam170;
                    case Talisman(enumParam171):
                        var12 = enumParam171;
                    case BagItem(enumParam172):
                        var12 = enumParam172;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam173):
                        var12 = enumParam173;
                    case PreciousLoot(enumParam174):
                        var12 = enumParam174;
                    case Meta(enumParam175):
                        var12 = enumParam175;
                    case Perk(enumParam176):
                        var12 = enumParam176;
                    case Skin(enumParam177):
                        var12 = enumParam177;
                    case Head(enumParam178):
                        var12 = enumParam178;
                    case Aspect(enumParam179):
                        var12 = enumParam179;
                    case BossRushStatueUnlock(enumParam180):
                        var12 = enumParam180;
                }
                item4._itemData = dataItem.byId.get(var12);
            }
            var5 = (cast item4._itemData);
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner2, item3, var5.props.power);
        atk.addTag(14);
        atk.addTag(7);
        atk.breachBonus = -0.5;
        var ang: Float = (this.owner.dir == 1 ? Math.PI * 1.8 : Math.PI * 1.2);
        var item5: tool.InventItem = this.item;
        var owner3: en.Hero = (cast this.owner : en.Hero);
        var var23: Rows.ItemRow2;
        if (this.item == null) {
            var23 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item6.kind;
                switch (kind3) {
                    case Weapon(enumParam181):
                        var12 = enumParam181;
                    case Active(enumParam182):
                        var12 = enumParam182;
                    case Talisman(enumParam183):
                        var12 = enumParam183;
                    case BagItem(enumParam184):
                        var12 = enumParam184;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam185):
                        var12 = enumParam185;
                    case PreciousLoot(enumParam186):
                        var12 = enumParam186;
                    case Meta(enumParam187):
                        var12 = enumParam187;
                    case Perk(enumParam188):
                        var12 = enumParam188;
                    case Skin(enumParam189):
                        var12 = enumParam189;
                    case Head(enumParam190):
                        var12 = enumParam190;
                    case Aspect(enumParam191):
                        var12 = enumParam191;
                    case BossRushStatueUnlock(enumParam192):
                        var12 = enumParam192;
                }
                item6._itemData = dataItem2.byId.get(var12);
            }
            var23 = (cast item6._itemData);
        }
        var b: en.bu.BouncingStoneBullet = new en.bu.BouncingStoneBullet(item5, owner3, atk, ang, cast(var23.props.speed, Float), this.owner.dir);
        b.init();
        b.pierceCount += 99999;
        b.ignoreWalls = false;
        b.maxDist = 2399976.0;
        var bCd: tool.Cooldown = b.cd;
        bCd._setF(-1998585856, 0.4 * b.cd.baseFps, false);
        var bCd2: tool.Cooldown = b.cd;
        var bCd3: tool.Cooldown = b.cd;
        var var36: Rows.ItemRow2;
        if (this.item == null) {
            var36 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item7.kind;
                switch (kind4) {
                    case Weapon(enumParam193):
                        var12 = enumParam193;
                    case Active(enumParam194):
                        var12 = enumParam194;
                    case Talisman(enumParam195):
                        var12 = enumParam195;
                    case BagItem(enumParam196):
                        var12 = enumParam196;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam197):
                        var12 = enumParam197;
                    case PreciousLoot(enumParam198):
                        var12 = enumParam198;
                    case Meta(enumParam199):
                        var12 = enumParam199;
                    case Perk(enumParam200):
                        var12 = enumParam200;
                    case Skin(enumParam201):
                        var12 = enumParam201;
                    case Head(enumParam202):
                        var12 = enumParam202;
                    case Aspect(enumParam203):
                        var12 = enumParam203;
                    case BossRushStatueUnlock(enumParam204):
                        var12 = enumParam204;
                }
                item7._itemData = dataItem3.byId.get(var12);
            }
            var36 = (cast item7._itemData);
        }
        bCd2._setF(1035993088, super.getModifiedDuration(cast(var36.props.duration, Float)) * bCd3.baseFps, false);
    }
}

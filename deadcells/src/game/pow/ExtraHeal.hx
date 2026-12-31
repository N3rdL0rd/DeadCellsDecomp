// This file has been completely decompiled.
package pow;

import tool.skill.OldSkill;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import ui.hud.Skill;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class ExtraHeal extends Power {
    public var cooldownToSet: Float;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var itemData: Rows.ItemRow2;
        var spd: Float = 3.0;
        var play: AnimManager = this.owner.spr.get_anim().play("headPopStart", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = spd;
        }
        play.stopOnLastFrame();
        var d: Float = this.owner.spr.get_anim().getDurationS(30.0) / spd - 0.05;
        (cast this.owner : en.Hero).lockControlsS(d + 0.1);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("casting", d * this.cd.baseFps, false);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        super.setDurationS(d + super.getModifiedDuration(cast(itemData.props.duration, Float)));
        var oldSkill: OldSkill = (cast this.owner : en.Hero).activeSkillsManager.getOldSkill(i);
        this.cooldownToSet = oldSkill.framesToSec(oldSkill.coolDownF);
        (cast this.owner : en.Hero).resetCooldownForItem(i);
        this.owner._level.lAudio.playEvent(hxd.Res.sfx.active.active_dmgup, null, null, null);
        this.get_hudSkill().hideIcon();
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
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
        (cast this.owner : en.Hero).startCooldownForItem(this.item, this.cooldownToSet);
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().showIcon();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        var enumParam: String = "casting";
        if (k == "casting") {
            var c: Int = 1109865;
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(id):
                            enumParam = id;
                        case Active(id):
                            enumParam = id;
                        case Talisman(id):
                            enumParam = id;
                        case BagItem(id):
                            enumParam = id;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(id):
                            enumParam = id;
                        case PreciousLoot(id):
                            enumParam = id;
                        case Meta(id):
                            enumParam = id;
                        case Perk(id):
                            enumParam = id;
                        case Skin(id):
                            enumParam = id;
                        case Head(id):
                            enumParam = id;
                        case Aspect(id):
                            enumParam = id;
                        case BossRushStatueUnlock(id):
                            enumParam = id;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
            }
            var duration: Float = super.getModifiedDuration(cast(itemData.props.duration, Float));
            var tier: Int = this.owner.getRelevantTierFor(this.item);
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(id):
                            enumParam = id;
                        case Active(id):
                            enumParam = id;
                        case Talisman(id):
                            enumParam = id;
                        case BagItem(id):
                            enumParam = id;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(id):
                            enumParam = id;
                        case PreciousLoot(id):
                            enumParam = id;
                        case Meta(id):
                            enumParam = id;
                        case Perk(id):
                            enumParam = id;
                        case Skin(id):
                            enumParam = id;
                        case Head(id):
                            enumParam = id;
                        case Aspect(id):
                            enumParam = id;
                        case BossRushStatueUnlock(id):
                            enumParam = id;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
            }
            var propsPrct: Null<Float> = itemData2.props.prct;
            var propsPrct2: Float;
            if (propsPrct == null) {
                propsPrct2 = 0.0;
            } else {
                var typeof: Type.ValueType;
                typeof = Type.typeof(propsPrct);
                switch (typeof) {
                    case TInt, TFloat:
                        propsPrct2 = cast(propsPrct, Float);
                    case TBool:
                        propsPrct2 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                    case TClass(var27):
                        if (var27 != hl.types.ArrayBase) {
                            if (var27 != String) {
                                propsPrct2 = 0.0;
                            } else {
                                var propsPrct3: String = (propsPrct == null ? null : Std.string(propsPrct));
                                enumParam = propsPrct3.substr(1, 999);
                                propsPrct2 = cast(Std.parseInt("0x" + enumParam), Int);
                            }
                        } else {
                            var propsPrct4: Array<Float>;
                            propsPrct4 = cast cast propsPrct;
                            if (propsPrct4.length == 1) {
                                propsPrct2 = propsPrct4[0];
                            } else {
                                propsPrct2 = (propsPrct4[0] + propsPrct4[1]) * 0.5;
                            }
                        }
                    default:
                        propsPrct2 = 0.0;
                }
            }
            var itemData3: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(id):
                            enumParam = id;
                        case Active(id):
                            enumParam = id;
                        case Talisman(id):
                            enumParam = id;
                        case BagItem(id):
                            enumParam = id;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(id):
                            enumParam = id;
                        case PreciousLoot(id):
                            enumParam = id;
                        case Meta(id):
                            enumParam = id;
                        case Perk(id):
                            enumParam = id;
                        case Skin(id):
                            enumParam = id;
                        case Head(id):
                            enumParam = id;
                        case Aspect(id):
                            enumParam = id;
                        case BossRushStatueUnlock(id):
                            enumParam = id;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item5._itemData);
            }
            var scale: Float = propsPrct2 + cast(itemData3.commonProps.customScaling, Float) * (tier - 1);
            var itemData4: Rows.ItemRow2;
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                if (item6._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(id):
                            enumParam = id;
                        case Active(id):
                            enumParam = id;
                        case Talisman(id):
                            enumParam = id;
                        case BagItem(id):
                            enumParam = id;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(id):
                            enumParam = id;
                        case PreciousLoot(id):
                            enumParam = id;
                        case Meta(id):
                            enumParam = id;
                        case Perk(id):
                            enumParam = id;
                        case Skin(id):
                            enumParam = id;
                        case Head(id):
                            enumParam = id;
                        case Aspect(id):
                            enumParam = id;
                        case BossRushStatueUnlock(id):
                            enumParam = id;
                    }
                    item6._itemData = dataItem4.byId.get(enumParam);
                }
                itemData4 = (cast item6._itemData);
            }
            var commonPropsScaledValueCap: Float = cast(itemData4.commonProps.scaledValueCap, Float);
            var scale2: Float;
            if (scale < 0.0) {
                scale2 = 0.0;
            } else {
                if (commonPropsScaledValueCap < scale) {
                    scale2 = commonPropsScaledValueCap;
                } else {
                    scale2 = scale;
                }
            }
            scale = scale2;
            var missingLife: Int = this.owner.maxLife - this.owner.life;
            this.owner.setAffectS(125, duration, missingLife * scale, null);
            var owner3: Entity = this.owner;
            var itemData5: Rows.ItemRow2;
            if (this.item == null) {
                itemData5 = null;
            } else {
                var item7: tool.InventItem;
                item7 = this.item;
                if (item7._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem5 = Data.item;
                    var kind6: tool.InventItemKind;
                    kind6 = item7.kind;
                    switch (kind6) {
                        case Weapon(id):
                            enumParam = id;
                        case Active(id):
                            enumParam = id;
                        case Talisman(id):
                            enumParam = id;
                        case BagItem(id):
                            enumParam = id;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(id):
                            enumParam = id;
                        case PreciousLoot(id):
                            enumParam = id;
                        case Meta(id):
                            enumParam = id;
                        case Perk(id):
                            enumParam = id;
                        case Skin(id):
                            enumParam = id;
                        case Head(id):
                            enumParam = id;
                        case Aspect(id):
                            enumParam = id;
                        case BossRushStatueUnlock(id):
                            enumParam = id;
                    }
                    item7._itemData = dataItem5.byId.get(enumParam);
                }
                itemData5 = (cast item7._itemData);
            }
            owner3.setAffectS(120, duration, itemData5.props.prct2, null);
            this.owner.setAffectS(77, duration);
            var owner4: Entity = this.owner;
            var itemData6: Rows.ItemRow2;
            if (this.item == null) {
                itemData6 = null;
            } else {
                var item8: tool.InventItem;
                item8 = this.item;
                if (item8._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem6 = Data.item;
                    var kind7: tool.InventItemKind;
                    kind7 = item8.kind;
                    switch (kind7) {
                        case Weapon(id):
                            enumParam = id;
                        case Active(id):
                            enumParam = id;
                        case Talisman(id):
                            enumParam = id;
                        case BagItem(id):
                            enumParam = id;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(id):
                            enumParam = id;
                        case PreciousLoot(id):
                            enumParam = id;
                        case Meta(id):
                            enumParam = id;
                        case Perk(id):
                            enumParam = id;
                        case Skin(id):
                            enumParam = id;
                        case Head(id):
                            enumParam = id;
                        case Aspect(id):
                            enumParam = id;
                        case BossRushStatueUnlock(id):
                            enumParam = id;
                    }
                    item8._itemData = dataItem6.byId.get(enumParam);
                }
                itemData6 = (cast item8._itemData);
            }
            owner4.setAffectS(28, cast(itemData6.props.duration2, Float));
            var anim: AnimManager = this.owner.spr.get_anim();
            var secToFrames: Float = super.secToFrames(0.2);
            if (secToFrames > 0.0) {
                anim.play("headPopLoop", null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = secToFrames;
                }
            }
            (cast this.owner : en.Hero).setHeadMode(tool.HeadMode.Electric(c, c), duration, null);
            this.owner._level.fx.customMask(c, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            var owner5: Entity = this.owner;
            var owner2: Entity = this.owner;
            FlashLight.create(this.owner._level, (owner5.cx + owner5.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, c, 192.0, cast 2, cast 2, null);
            this.owner._level.fx.heroHeadPopFinal((cast this.owner : en.Hero), c, null, null);
            this.owner._level.viewport.shakeS(0.2, 0.8, 1.0);
        }
    }
}

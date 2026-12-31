// This file has been completely decompiled.
package pow;

import Power;
import tool.Cooldown.Weapon;
import en.Active;

class BulletKiller extends Power {
    @:s public var c: Int = 3058129;

    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        var itemData;
        var itemData2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                var enumParam: String;
                switch (kind2) {
                    case Weapon(enumParam72):
                        enumParam = enumParam72;
                    case Active(enumParam73):
                        enumParam = enumParam73;
                    case Talisman(enumParam74):
                        enumParam = enumParam74;
                    case BagItem(enumParam75):
                        enumParam = enumParam75;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam76):
                        enumParam = enumParam76;
                    case PreciousLoot(enumParam77):
                        enumParam = enumParam77;
                    case Meta(enumParam78):
                        enumParam = enumParam78;
                    case Perk(enumParam79):
                        enumParam = enumParam79;
                    case Skin(enumParam80):
                        enumParam = enumParam80;
                    case Head(enumParam81):
                        enumParam = enumParam81;
                    case Aspect(enumParam82):
                        enumParam = enumParam82;
                    case BossRushStatueUnlock(enumParam83):
                        enumParam = enumParam83;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item3._itemData;
        }
        super.setDurationS(cast(itemData.props.effectCharge, Float));
        var level2: pr.Level = owner._level;
        var shootX: Float = owner.get_shootX();
        var shootY: Float = owner.get_shootY();
        var c2: Int = this.c;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                var enumParam: String;
                switch (kind3) {
                    case Weapon(enumParam84):
                        enumParam = enumParam84;
                    case Active(enumParam85):
                        enumParam = enumParam85;
                    case Talisman(enumParam86):
                        enumParam = enumParam86;
                    case BagItem(enumParam87):
                        enumParam = enumParam87;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam88):
                        enumParam = enumParam88;
                    case PreciousLoot(enumParam89):
                        enumParam = enumParam89;
                    case Meta(enumParam90):
                        enumParam = enumParam90;
                    case Perk(enumParam91):
                        enumParam = enumParam91;
                    case Skin(enumParam92):
                        enumParam = enumParam92;
                    case Head(enumParam93):
                        enumParam = enumParam93;
                    case Aspect(enumParam94):
                        enumParam = enumParam94;
                    case BossRushStatueUnlock(enumParam95):
                        enumParam = enumParam95;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = item4._itemData;
        }
        FlashLight.create(level2, shootX, shootY, c2, 24.0 * cast(itemData2.props.range, Float), 0.8, null, null);
    }

    public function counter(e: Entity): Void {
        var owner: Entity = this.owner;
        var itemData;
        var itemData2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                var enumParam: String;
                switch (kind2) {
                    case Weapon(enumParam65):
                        enumParam = enumParam65;
                    case Active(enumParam66):
                        enumParam = enumParam66;
                    case Talisman(enumParam67):
                        enumParam = enumParam67;
                    case BagItem(enumParam68):
                        enumParam = enumParam68;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam69):
                        enumParam = enumParam69;
                    case PreciousLoot(enumParam70):
                        enumParam = enumParam70;
                    case Meta(enumParam71):
                        enumParam = enumParam71;
                    case Perk(enumParam72):
                        enumParam = enumParam72;
                    case Skin(enumParam73):
                        enumParam = enumParam73;
                    case Head(enumParam74):
                        enumParam = enumParam74;
                    case Aspect(enumParam75):
                        enumParam = enumParam75;
                    case BossRushStatueUnlock(enumParam76):
                        enumParam = enumParam76;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item3._itemData;
        }
        tool.atk.AttackUtils.createFromHeroAndHit(owner, itemData.props.power, this.tier, e);
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                var enumParam: String;
                switch (kind3) {
                    case Weapon(enumParam77):
                        enumParam = enumParam77;
                    case Active(enumParam78):
                        enumParam = enumParam78;
                    case Talisman(enumParam79):
                        enumParam = enumParam79;
                    case BagItem(enumParam80):
                        enumParam = enumParam80;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam81):
                        enumParam = enumParam81;
                    case PreciousLoot(enumParam82):
                        enumParam = enumParam82;
                    case Meta(enumParam83):
                        enumParam = enumParam83;
                    case Perk(enumParam84):
                        enumParam = enumParam84;
                    case Skin(enumParam85):
                        enumParam = enumParam85;
                    case Head(enumParam86):
                        enumParam = enumParam86;
                    case Aspect(enumParam87):
                        enumParam = enumParam87;
                    case BossRushStatueUnlock(enumParam88):
                        enumParam = enumParam88;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = item4._itemData;
        }
        e.setAffectS(8, cast(itemData2.props.duration, Float));
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.2 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(1463812096)) {
            flag = true;
        } else {
            cd2._setF(1463812096, value, false);
            flag = false;
        }
        if (!flag) {
            var enumParam: String;
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                var flag2: Bool;
                if (this.owner.isOpponent(e)) {
                    var owner2: Entity;
                    owner2 = this.owner;
                    var value2: Float;
                    if (e == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        if (e == null) {
                            value3 = 99999.0;
                        } else {
                            var value4: Float;
                            value4 = owner2.cx + owner2.xr - (e.cx + e.xr);
                            var value5: Float;
                            value5 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                            value3 = value4 * value4 + value5 * value5;
                        }
                        value2 = Math.sqrt(value3);
                    }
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
                                case Weapon(enumParam206):
                                    enumParam = enumParam206;
                                case Active(enumParam207):
                                    enumParam = enumParam207;
                                case Talisman(enumParam208):
                                    enumParam = enumParam208;
                                case BagItem(enumParam209):
                                    enumParam = enumParam209;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam210):
                                    enumParam = enumParam210;
                                case PreciousLoot(enumParam211):
                                    enumParam = enumParam211;
                                case Meta(enumParam212):
                                    enumParam = enumParam212;
                                case Perk(enumParam213):
                                    enumParam = enumParam213;
                                case Skin(enumParam214):
                                    enumParam = enumParam214;
                                case Head(enumParam215):
                                    enumParam = enumParam215;
                                case Aspect(enumParam216):
                                    enumParam = enumParam216;
                                case BossRushStatueUnlock(enumParam217):
                                    enumParam = enumParam217;
                            }
                            item3._itemData = dataItem.byId.get(enumParam);
                        }
                        itemData = (cast item3._itemData);
                    }
                    flag2 = value2 <= cast(itemData.props.range, Float);
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    this.owner._level.fx.projectileBlocked(e, this.owner, 5602700);
                    e.block(true);
                    if (e.parent != null) {
                        this.counter(e.parent);
                    }
                }
            }
            for (e1 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
                var flag3: Bool;
                if (this.owner.isOpponent(e1)) {
                    var owner3: Entity;
                    owner3 = this.owner;
                    var value6: Float;
                    if (e1 == null) {
                        value6 = 99999.0;
                    } else {
                        var value7: Float;
                        if (e1 == null) {
                            value7 = 99999.0;
                        } else {
                            var value8: Float;
                            value8 = owner3.cx + owner3.xr - (e1.cx + e1.xr);
                            var value9: Float;
                            value9 = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                            value7 = value8 * value8 + value9 * value9;
                        }
                        value6 = Math.sqrt(value7);
                    }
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
                                case Weapon(enumParam218):
                                    enumParam = enumParam218;
                                case Active(enumParam219):
                                    enumParam = enumParam219;
                                case Talisman(enumParam220):
                                    enumParam = enumParam220;
                                case BagItem(enumParam221):
                                    enumParam = enumParam221;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam222):
                                    enumParam = enumParam222;
                                case PreciousLoot(enumParam223):
                                    enumParam = enumParam223;
                                case Meta(enumParam224):
                                    enumParam = enumParam224;
                                case Perk(enumParam225):
                                    enumParam = enumParam225;
                                case Skin(enumParam226):
                                    enumParam = enumParam226;
                                case Head(enumParam227):
                                    enumParam = enumParam227;
                                case Aspect(enumParam228):
                                    enumParam = enumParam228;
                                case BossRushStatueUnlock(enumParam229):
                                    enumParam = enumParam229;
                            }
                            item4._itemData = dataItem2.byId.get(enumParam);
                        }
                        itemData2 = (cast item4._itemData);
                    }
                    flag3 = value6 <= cast(itemData2.props.range, Float);
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    this.owner._level.fx.projectileBlocked(e1, this.owner, cast(e1.color, Int));
                    e1.block(this.owner);
                    if (e1.parent != null) {
                        this.counter(e1.parent);
                    }
                }
            }
        }
    }
}

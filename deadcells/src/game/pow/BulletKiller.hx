// This file has been completely decompiled.
package pow;

import Power;
import tool.Cooldown.Weapon;
import en.Active;
class BulletKiller extends Power {
    @:s public var c: Int = 3058129;

    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        var var6;
        var var19;
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                var var11: String;
                switch (kind2) {
                    case Weapon(enumParam72):
                        var11 = enumParam72;
                    case Active(enumParam73):
                        var11 = enumParam73;
                    case Talisman(enumParam74):
                        var11 = enumParam74;
                    case BagItem(enumParam75):
                        var11 = enumParam75;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam76):
                        var11 = enumParam76;
                    case PreciousLoot(enumParam77):
                        var11 = enumParam77;
                    case Meta(enumParam78):
                        var11 = enumParam78;
                    case Perk(enumParam79):
                        var11 = enumParam79;
                    case Skin(enumParam80):
                        var11 = enumParam80;
                    case Head(enumParam81):
                        var11 = enumParam81;
                    case Aspect(enumParam82):
                        var11 = enumParam82;
                    case BossRushStatueUnlock(enumParam83):
                        var11 = enumParam83;
                }
                item3._itemData = dataItem.byId.get(var11);
            }
            var6 = item3._itemData;
        }
        super.setDurationS(cast(var6.props.effectCharge, Float));
        var var17: pr.Level = owner._level;
        var shootX: Float = owner.get_shootX();
        var shootY: Float = owner.get_shootY();
        var c2: Int = this.c;
        if (this.item == null) {
            var19 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                var var11: String;
                switch (kind3) {
                    case Weapon(enumParam84):
                        var11 = enumParam84;
                    case Active(enumParam85):
                        var11 = enumParam85;
                    case Talisman(enumParam86):
                        var11 = enumParam86;
                    case BagItem(enumParam87):
                        var11 = enumParam87;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam88):
                        var11 = enumParam88;
                    case PreciousLoot(enumParam89):
                        var11 = enumParam89;
                    case Meta(enumParam90):
                        var11 = enumParam90;
                    case Perk(enumParam91):
                        var11 = enumParam91;
                    case Skin(enumParam92):
                        var11 = enumParam92;
                    case Head(enumParam93):
                        var11 = enumParam93;
                    case Aspect(enumParam94):
                        var11 = enumParam94;
                    case BossRushStatueUnlock(enumParam95):
                        var11 = enumParam95;
                }
                item4._itemData = dataItem2.byId.get(var11);
            }
            var19 = item4._itemData;
        }
        FlashLight.create(var17, shootX, shootY, c2, 24.0 * cast(var19.props.range, Float), 0.8, null, null);
    }

    public function counter(e: Entity): Void {
        var owner2: Entity = this.owner;
        var var5;
        var var17;
        if (this.item == null) {
            var5 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                var var11: String;
                switch (kind2) {
                    case Weapon(enumParam65):
                        var11 = enumParam65;
                    case Active(enumParam66):
                        var11 = enumParam66;
                    case Talisman(enumParam67):
                        var11 = enumParam67;
                    case BagItem(enumParam68):
                        var11 = enumParam68;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam69):
                        var11 = enumParam69;
                    case PreciousLoot(enumParam70):
                        var11 = enumParam70;
                    case Meta(enumParam71):
                        var11 = enumParam71;
                    case Perk(enumParam72):
                        var11 = enumParam72;
                    case Skin(enumParam73):
                        var11 = enumParam73;
                    case Head(enumParam74):
                        var11 = enumParam74;
                    case Aspect(enumParam75):
                        var11 = enumParam75;
                    case BossRushStatueUnlock(enumParam76):
                        var11 = enumParam76;
                }
                item3._itemData = dataItem.byId.get(var11);
            }
            var5 = item3._itemData;
        }
        tool.atk.AttackUtils.createFromHeroAndHit(owner2, var5.props.power, this.tier, e);
        if (this.item == null) {
            var17 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                var var11: String;
                switch (kind3) {
                    case Weapon(enumParam77):
                        var11 = enumParam77;
                    case Active(enumParam78):
                        var11 = enumParam78;
                    case Talisman(enumParam79):
                        var11 = enumParam79;
                    case BagItem(enumParam80):
                        var11 = enumParam80;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam81):
                        var11 = enumParam81;
                    case PreciousLoot(enumParam82):
                        var11 = enumParam82;
                    case Meta(enumParam83):
                        var11 = enumParam83;
                    case Perk(enumParam84):
                        var11 = enumParam84;
                    case Skin(enumParam85):
                        var11 = enumParam85;
                    case Head(enumParam86):
                        var11 = enumParam86;
                    case Aspect(enumParam87):
                        var11 = enumParam87;
                    case BossRushStatueUnlock(enumParam88):
                        var11 = enumParam88;
                }
                item4._itemData = dataItem2.byId.get(var11);
            }
            var17 = item4._itemData;
        }
        e.setAffectS(8, cast(var17.props.duration, Float));
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var41: Float = 0.2 * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(1463812096)) {
            var9 = true;
        } else {
            cd2._setF(1463812096, var41, false);
            var9 = false;
        }
        if (!var9) {
            var var33: String;
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                var var35: Bool;
                if (this.owner.isOpponent(e)) {
                    var owner2: Entity;
                    owner2 = this.owner;
                    var var70: Float;
                    if (e == null) {
                        var70 = 99999.0;
                    } else {
                        var var72: Float;
                        if (e == null) {
                            var72 = 99999.0;
                        } else {
                            var var79: Float;
                            var79 = owner2.cx + owner2.xr - (e.cx + e.xr);
                            var var92: Float;
                            var92 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                            var72 = var79 * var79 + var92 * var92;
                        }
                        var70 = Math.sqrt(var72);
                    }
                    var var28: Rows.ItemRow2;
                    if (this.item == null) {
                        var28 = null;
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
                                    var33 = enumParam206;
                                case Active(enumParam207):
                                    var33 = enumParam207;
                                case Talisman(enumParam208):
                                    var33 = enumParam208;
                                case BagItem(enumParam209):
                                    var33 = enumParam209;
                                case __D_Passive:
                                    var33 = null;
                                case Consumable(enumParam210):
                                    var33 = enumParam210;
                                case PreciousLoot(enumParam211):
                                    var33 = enumParam211;
                                case Meta(enumParam212):
                                    var33 = enumParam212;
                                case Perk(enumParam213):
                                    var33 = enumParam213;
                                case Skin(enumParam214):
                                    var33 = enumParam214;
                                case Head(enumParam215):
                                    var33 = enumParam215;
                                case Aspect(enumParam216):
                                    var33 = enumParam216;
                                case BossRushStatueUnlock(enumParam217):
                                    var33 = enumParam217;
                            }
                            item3._itemData = dataItem.byId.get(var33);
                        }
                        var28 = (cast item3._itemData);
                    }
                    var35 = var70 <= cast(var28.props.range, Float);
                } else {
                    var35 = false;
                }
                if (var35) {
                    this.owner._level.fx.projectileBlocked(e, this.owner, 5602700);
                    e.block(true);
                    if (e.parent != null) {
                        this.counter(e.parent);
                    }
                }
            }
            for (e1 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
                var var196: Bool;
                if (this.owner.isOpponent(e1)) {
                    var owner3: Entity;
                    owner3 = this.owner;
                    var var137: Float;
                    if (e1 == null) {
                        var137 = 99999.0;
                    } else {
                        var var139: Float;
                        if (e1 == null) {
                            var139 = 99999.0;
                        } else {
                            var var149: Float;
                            var149 = owner3.cx + owner3.xr - (e1.cx + e1.xr);
                            var var164: Float;
                            var164 = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                            var139 = var149 * var149 + var164 * var164;
                        }
                        var137 = Math.sqrt(var139);
                    }
                    var var170: Rows.ItemRow2;
                    if (this.item == null) {
                        var170 = null;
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
                                    var33 = enumParam218;
                                case Active(enumParam219):
                                    var33 = enumParam219;
                                case Talisman(enumParam220):
                                    var33 = enumParam220;
                                case BagItem(enumParam221):
                                    var33 = enumParam221;
                                case __D_Passive:
                                    var33 = null;
                                case Consumable(enumParam222):
                                    var33 = enumParam222;
                                case PreciousLoot(enumParam223):
                                    var33 = enumParam223;
                                case Meta(enumParam224):
                                    var33 = enumParam224;
                                case Perk(enumParam225):
                                    var33 = enumParam225;
                                case Skin(enumParam226):
                                    var33 = enumParam226;
                                case Head(enumParam227):
                                    var33 = enumParam227;
                                case Aspect(enumParam228):
                                    var33 = enumParam228;
                                case BossRushStatueUnlock(enumParam229):
                                    var33 = enumParam229;
                            }
                            item4._itemData = dataItem2.byId.get(var33);
                        }
                        var170 = (cast item4._itemData);
                    }
                    var196 = var137 <= cast(var170.props.range, Float);
                } else {
                    var196 = false;
                }
                if (var196) {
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

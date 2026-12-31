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
            itemData = item3.getItemData();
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
            itemData2 = item4.getItemData();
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
            itemData = item3.getItemData();
        }
        tool.atk.AttackUtils.createFromHeroAndHit(owner, itemData.props.power, this.tier, e);
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = item4.getItemData();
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
                        itemData = (cast item3.getItemData());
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
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
                var flag3: Bool;
                if (this.owner.isOpponent(e)) {
                    var owner3: Entity;
                    owner3 = this.owner;
                    var value6: Float;
                    if (e == null) {
                        value6 = 99999.0;
                    } else {
                        var value7: Float;
                        if (e == null) {
                            value7 = 99999.0;
                        } else {
                            var value8: Float;
                            value8 = owner3.cx + owner3.xr - (e.cx + e.xr);
                            var value9: Float;
                            value9 = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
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
                        itemData2 = (cast item4.getItemData());
                    }
                    flag3 = value6 <= cast(itemData2.props.range, Float);
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    this.owner._level.fx.projectileBlocked(e, this.owner, cast(e.color, Int));
                    e.block(this.owner);
                    if (e.parent != null) {
                        this.counter(e.parent);
                    }
                }
            }
        }
    }
}

// This file has been completely decompiled.
package en.gr;

import tool.Cooldown.Weapon;
import en.Active;

class Explosive extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [59922, 27854, 27931, 38538];

    public var prevDir: Int = 0;

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = hxd.Res.sfx.active.active_grenade_explo;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "explosiveBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
    super.postUpdate();
    this._level.fx.sparkBomb((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei, 16745984);
    if (this.prevDir != this.dir) {
        this.prevDir = this.dir;
        this.cd.setF("tailLock", 0.05 * this.cd.baseFps, false);
    }
    if (!this.cd.has("tailLock")) {
        this._level.fx.tailLine(this, 16745984, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
    }
}

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.Explosive.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var commonProps: Rows.ItemRowCommonProps;
        var itemData2: Rows.ItemRow2;
        var propsPower3: Float;
        var value: Float;
        var itemData3: Rows.ItemRow2;
        var props: Rows.ItemRowProps;
        var propsPower4: Float;
        var value2: Float;
        var dist: Float;
        var distSq: Float;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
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
        th.filterByGrenadeDistance(cast(item3._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float), null);
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        var targets: Array<Entity> = entitys;
        for (e in targets) {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item5.kind;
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
                item5._itemData = dataItem2.byId.get(enumParam);
            }
            itemData = (cast item5._itemData);
            var ratio: Float = super.getIntensityFromDist(e, cast(item5._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float));
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item6.kind;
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
                item6._itemData = dataItem3.byId.get(enumParam);
            }
            itemData2 = (cast item6._itemData);
            var propsPower: Dynamic = item6._itemData.props.power;
            var valueRnd1: libs.Rand = null;
            var valueAvg1: Bool = false;
            if (propsPower == null) {
                propsPower3 = 0.0;
            } else {
                var typeof2: Type.ValueType = Type.typeof(propsPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        propsPower3 = cast(propsPower, Float);
                    case TBool:
                        propsPower3 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                            var propsPower5: Array<Float> = propsPower;
                            if (propsPower5.length == 1) {
                                if (valueAvg1 || Cdb.NO_RANDOM) {
                                    propsPower3 = propsPower5[0];
                                } else {
                                    var propsPower6: Float = propsPower5[0];
                                    if (valueRnd1 == null) {
                                        value = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value = 0.9 + valueRnd1.rand() * 0.20000000000000007;
                                    }
                                    var value5: Float = propsPower6 * value;
                                    var propsPower: Float = (Type.typeof(propsPower5[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                    propsPower3 = propsPower;
                                }
                            } else {
                                if (valueAvg1) {
                                    propsPower3 = (propsPower5[0] + propsPower5[1]) * 0.5;
                                } else {
                                    if (valueRnd1 == null) {
                                        var propsPower7: Float = propsPower5[0];
                                        var propsPower8: Float;
                                        propsPower8 = propsPower5[1];
                                        propsPower3 = propsPower7 + Math.random() * (propsPower8 - propsPower7);
                                    } else {
                                        var propsPower9: Float = propsPower5[0];
                                        propsPower3 = propsPower9 + valueRnd1.rand() * (propsPower5[1] - propsPower9);
                                    }
                                }
                            }
                    case TClass(String):
                        enumParam = (propsPower == null ? null : Std.string(propsPower)).substr(1, 999);
                        propsPower3 = cast(Std.parseInt("0x" + enumParam), Int);
                    default:
                        propsPower3 = 0.0;
                }
            }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, propsPower3 * ratio);
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item4.kind;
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
                item4._itemData = dataItem4.byId.get(enumParam);
            }
            itemData3 = (cast item4._itemData);
            atk.breachBonus = cast(item4._itemData.props.bonus, Float);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                e.bump(0.5 * (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * ratio, ratio * -0.5);
            }
        }
        var item7: tool.InventItem = this.item;
        if (item7._itemData == null) {
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind6: tool.InventItemKind = item7.kind;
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
        var maxRangeCase: Float = cast(item7._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float);
        var item8: tool.InventItem = this.item;
        if (item8._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item8.kind;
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
        var propsPower2: Dynamic = item8._itemData.props.power;
        var valueRnd2: libs.Rand = null;
        var valueAvg2: Bool = false;
        if (propsPower2 == null) {
            propsPower4 = 0.0;
        } else {
            var typeof3: Type.ValueType = Type.typeof(propsPower2);
            switch (typeof3) {
                case TInt, TFloat:
                    propsPower4 = cast(propsPower2, Float);
                case TBool:
                    propsPower4 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                        var propsPower10: Array<Float> = propsPower2;
                        if (propsPower10.length == 1) {
                            if (valueAvg2 || Cdb.NO_RANDOM) {
                                propsPower4 = propsPower10[0];
                            } else {
                                var propsPower11: Float = propsPower10[0];
                                if (valueRnd2 == null) {
                                    value2 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    value2 = 0.9 + valueRnd2.rand() * 0.20000000000000007;
                                }
                                var value8: Float = propsPower11 * value2;
                                var propsPower: Float = (Type.typeof(propsPower10[0]) == Type.ValueType.TInt ? Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) : value8);
                                propsPower4 = propsPower;
                            }
                        } else {
                            if (valueAvg2) {
                                propsPower4 = (propsPower10[0] + propsPower10[1]) * 0.5;
                            } else {
                                if (valueRnd2 == null) {
                                    var propsPower12: Float = propsPower10[0];
                                    var propsPower13: Float = propsPower10[1];
                                    propsPower4 = propsPower12 + Math.random() * (propsPower13 - propsPower12);
                                } else {
                                    var propsPower14: Float = propsPower10[0];
                                    propsPower4 = propsPower14 + valueRnd2.rand() * (propsPower10[1] - propsPower14);
                                }
                            }
                        }
                case TClass(String):
                    enumParam = (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999);
                    propsPower4 = cast(Std.parseInt("0x" + enumParam), Int);
                default:
                    propsPower4 = 0.0;
            }
        }
        if (!(0.0 >= propsPower4) && this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var n: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visualBit: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            var flag: Bool = (genBit != null ? infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0 : (n != null ? infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0 : (metaBit != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0 : (visualBit != null ? infosFlagsProps.visualFlags & 1 << cast(visualBit, Int) != 0 : true)))));
            if (flag) {
                for (listCurrentQuadElement in this._level.listCurrentQuadElements) {
                    if (listCurrentQuadElement == null) {
                        dist = 99999.0;
                    } else {
                        if (listCurrentQuadElement == null) {
                            distSq = 99999.0;
                        } else {
                            var dx: Float = this.cx + this.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                            var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - 0.020833333333333332 * listCurrentQuadElement.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    if (dist < maxRangeCase) {
                        var baseDmg: Float = propsPower4 * super.getIntensityFromDist(listCurrentQuadElement, maxRangeCase);
                        if (baseDmg <= 0.0) {
                            continue;
                        }
                        var is2: Bool = true;
                        if (this.parent != null) {
                            is2 = Std.is(this.parent, en.Hero);
                        }
                        if (is2) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, baseDmg, null, listCurrentQuadElement);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, baseDmg, null, listCurrentQuadElement);
                        }
                    }
                }
            }
        }
        var level2: pr.Level = this._level;
        var xPx: Float = (this.cx + this.xr) * 24.0;
        var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item9.kind;
            switch (kind8) {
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
            item9._itemData = dataItem7.byId.get(enumParam);
        }
        FlashLight.create(level2, xPx, centerY, 7625956, cast(item9._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float) * 24.0 * 1.3, 2.5, 1.5, null);
        var fx2: Fx = this._level.fx;
        var xPx2: Float = (this.cx + this.xr) * 24.0;
        var centerY2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item10: tool.InventItem = this.item;
        if (item10._itemData == null) {
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind9: tool.InventItemKind = item10.kind;
            switch (kind9) {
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
            item10._itemData = dataItem8.byId.get(enumParam);
        }
        fx2.deflagration(xPx2, centerY2, cast(item10._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float) * 24.0, 300543, 4871097);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}

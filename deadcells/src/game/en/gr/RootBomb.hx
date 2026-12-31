// This file has been completely decompiled.
package en.gr;

import tool.Cooldown.Weapon;
import en.Active;

class RootBomb extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [55016, 27854, 27931, 38538];

    public var prevDir: Int = 0;

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = hxd.Res.sfx.active.active_grenade_root;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "rootBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var fx2: Fx = this._level.fx;
        fx2.sparkBomb((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("tailLock", 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.has("tailLock")) {
            this._level.fx.tailLine(this, 11665199, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.RootBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var enumParam: String;
        var item: Rows.ItemRow2;
        var props2: Rows.ItemRowProps;
        var item2: Rows.ItemRow2;
        var props3: Rows.ItemRowProps;
        var item13: Rows.ItemRow2;
        var props4: Rows.ItemRowProps;
        var item14: Rows.ItemRow2;
        var props5: Rows.ItemRowProps;
        var propsPower2: Float;
        var str: String;
        var value: Float;
        var propsPower5: Float;
        var flag: Bool;
        var dist: Float;
        var distSq: Float;
        var c: Int = 5290069;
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
            if (!Std.is(e, en.Mob)) {
                continue;
            }
            e.addAllAffixesFrom(this.item);
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item8.kind;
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
                item8._itemData = dataItem2.byId.get(enumParam);
            }
            e.setAffectS(15, cast(item8._itemData.props.duration, Float) * e.getDiminishingFactor(17, 5, 15, null));
            var parent: en.Hero = (cast this.parent : en.Hero);
            var item4: tool.InventItem = this.item;
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item5.kind;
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
            var dotDmg: Float = parent.getDoTValue(item4, item5._itemData.props.dps, e, null);
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item6.kind;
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
            e.setAffectS(102, cast(item6._itemData.props.duration, Float), dotDmg, null);
            e.cancelVelocities();
            var fx2: Fx = this._level.fx;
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
            fx2.roots(e, cast(item7._itemData.props.duration, Float), c);
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, 1);
            tool.atk.AttackUtils.hit(atk, e);
        }
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item9.kind;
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
            item9._itemData = dataItem6.byId.get(enumParam);
        }
        var maxRangeCase: Float = cast(item9._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float);
        var item10: tool.InventItem = this.item;
        if (item10._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item10.kind;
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
            item10._itemData = dataItem7.byId.get(enumParam);
        }
        var propsPower: Dynamic = item10._itemData.props.power;
        var valueRnd: libs.Rand = null;
        var valueAvg: Bool = false;
        if (propsPower == null) {
            propsPower2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(propsPower);
            switch (typeof) {
                case TInt, TFloat:
                    propsPower2 = cast(propsPower, Float);
                case TBool:
                    propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                        var propsPower3: Array<Float> = propsPower;
                        if (propsPower3.length == 1) {
                            if (valueAvg || Cdb.NO_RANDOM) {
                                propsPower2 = propsPower3[0];
                            } else {
                                var propsPower4: Float = propsPower3[0];
                                if (valueRnd == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    value = 0.9 + valueRnd.rand() * 0.20000000000000007;
                                }
                                var value6: Float = propsPower4 * value;
                                propsPower5 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) : value6);
                                propsPower2 = propsPower5;
                            }
                        } else {
                            if (valueAvg) {
                                propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                            } else {
                                if (valueRnd == null) {
                                    var propsPower5: Float = propsPower3[0];
                                    var propsPower6: Float = propsPower3[1];
                                    propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                } else {
                                    var propsPower7: Float = propsPower3[0];
                                    propsPower2 = propsPower7 + valueRnd.rand() * (propsPower3[1] - propsPower7);
                                }
                            }
                        }
                case TClass(String):
                    enumParam = (propsPower == null ? null : Std.string(propsPower)).substr(1, 999);
                    propsPower2 = cast(Std.parseInt("0x" + enumParam), Int);
                default:
                    propsPower2 = 0.0;
            }
        }
        if (!(0.0 >= propsPower2) && this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var n: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visualBit: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            flag = (genBit != null ? infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0 : (n != null ? infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0 : (metaBit != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0 : (visualBit != null ? infosFlagsProps.visualFlags & 1 << cast(visualBit, Int) != 0 : true)))));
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
                        var baseDmg: Float = propsPower2 * super.getIntensityFromDist(listCurrentQuadElement, maxRangeCase);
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
        var fx3: Fx = this._level.fx;
        var xPx: Float = (this.cx + this.xr) * 24.0;
        var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item11: tool.InventItem = this.item;
        if (item11._itemData == null) {
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind9: tool.InventItemKind = item11.kind;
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
            item11._itemData = dataItem8.byId.get(enumParam);
        }
        fx3.rootNova(xPx, centerY, cast(item11._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float) * 24.0, c);
        var value12: Null<Float> = 0.2;
        var value13: Null<Float> = 0.1;
        if (value13 == null) {
            value13 = 0.1;
        }
        if (value12 == null) {
            value12 = 0.35;
        }
        this._level.fx.customMask(c, cast(value12, Float), 0.04, cast(value13, Float), cast(value13, Float) * 1.5, null);
        var level2: pr.Level = this._level;
        var xPx2: Float = (this.cx + this.xr) * 24.0;
        var centerY2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item12: tool.InventItem = this.item;
        if (item12._itemData == null) {
            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind10: tool.InventItemKind = item12.kind;
            switch (kind10) {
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
            item12._itemData = dataItem9.byId.get(enumParam);
        }
        FlashLight.create(level2, xPx2, centerY2, c, 24.0 * (cast(item12._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float)), 1.5, cast 2, null);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}

// This file has been completely decompiled.
package en.gr;

import tool.Cooldown.Weapon;
import en.Active;

class FastGrenade extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [17740, 27854, 27931, 38538];

    public var prevDir: Int = 0;

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
        this.hei = 18.0;
        this.radius = this.hei * 0.5;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "infantryGrenade", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.sparkBomb(((this.spr != null) ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir, ((this.spr != null) ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            this.cd._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 16745984, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.FastGrenade.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var enumParam: String;
        var item: Rows.ItemRow2;
        var commonProps: Rows.ItemRowCommonProps;
        var item2: Rows.ItemRow2;
        var propsPower3: Float;
        var value: Float;
        var propsPower4: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam749):
                    enumParam = enumParam749;
                case Active(enumParam750):
                    enumParam = enumParam750;
                case Talisman(enumParam751):
                    enumParam = enumParam751;
                case BagItem(enumParam752):
                    enumParam = enumParam752;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam753):
                    enumParam = enumParam753;
                case PreciousLoot(enumParam754):
                    enumParam = enumParam754;
                case Meta(enumParam755):
                    enumParam = enumParam755;
                case Perk(enumParam756):
                    enumParam = enumParam756;
                case Skin(enumParam757):
                    enumParam = enumParam757;
                case Head(enumParam758):
                    enumParam = enumParam758;
                case Aspect(enumParam759):
                    enumParam = enumParam759;
                case BossRushStatueUnlock(enumParam760):
                    enumParam = enumParam760;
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
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam761):
                        enumParam = enumParam761;
                    case Active(enumParam762):
                        enumParam = enumParam762;
                    case Talisman(enumParam763):
                        enumParam = enumParam763;
                    case BagItem(enumParam764):
                        enumParam = enumParam764;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam765):
                        enumParam = enumParam765;
                    case PreciousLoot(enumParam766):
                        enumParam = enumParam766;
                    case Meta(enumParam767):
                        enumParam = enumParam767;
                    case Perk(enumParam768):
                        enumParam = enumParam768;
                    case Skin(enumParam769):
                        enumParam = enumParam769;
                    case Head(enumParam770):
                        enumParam = enumParam770;
                    case Aspect(enumParam771):
                        enumParam = enumParam771;
                    case BossRushStatueUnlock(enumParam772):
                        enumParam = enumParam772;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            var ratio: Float = super.getIntensityFromDist(e, cast(item4._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float));
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam773):
                        enumParam = enumParam773;
                    case Active(enumParam774):
                        enumParam = enumParam774;
                    case Talisman(enumParam775):
                        enumParam = enumParam775;
                    case BagItem(enumParam776):
                        enumParam = enumParam776;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam777):
                        enumParam = enumParam777;
                    case PreciousLoot(enumParam778):
                        enumParam = enumParam778;
                    case Meta(enumParam779):
                        enumParam = enumParam779;
                    case Perk(enumParam780):
                        enumParam = enumParam780;
                    case Skin(enumParam781):
                        enumParam = enumParam781;
                    case Head(enumParam782):
                        enumParam = enumParam782;
                    case Aspect(enumParam783):
                        enumParam = enumParam783;
                    case BossRushStatueUnlock(enumParam784):
                        enumParam = enumParam784;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            var propsPower: Dynamic = item5._itemData.props.power;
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
                                    var value6: Float = (Type.typeof(propsPower5[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                    propsPower3 = value6;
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
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                e.bump(0.4 * (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * ratio, ratio * -0.2);
            }
        }
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind5: tool.InventItemKind = item6.kind;
            switch (kind5) {
                case Weapon(enumParam785):
                    enumParam = enumParam785;
                case Active(enumParam786):
                    enumParam = enumParam786;
                case Talisman(enumParam787):
                    enumParam = enumParam787;
                case BagItem(enumParam788):
                    enumParam = enumParam788;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam789):
                    enumParam = enumParam789;
                case PreciousLoot(enumParam790):
                    enumParam = enumParam790;
                case Meta(enumParam791):
                    enumParam = enumParam791;
                case Perk(enumParam792):
                    enumParam = enumParam792;
                case Skin(enumParam793):
                    enumParam = enumParam793;
                case Head(enumParam794):
                    enumParam = enumParam794;
                case Aspect(enumParam795):
                    enumParam = enumParam795;
                case BossRushStatueUnlock(enumParam796):
                    enumParam = enumParam796;
            }
            item6._itemData = dataItem4.byId.get(enumParam);
        }
        var value7: Float = cast(item6._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float);
        var item7: tool.InventItem = this.item;
        if (item7._itemData == null) {
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind6: tool.InventItemKind = item7.kind;
            switch (kind6) {
                case Weapon(enumParam797):
                    enumParam = enumParam797;
                case Active(enumParam798):
                    enumParam = enumParam798;
                case Talisman(enumParam799):
                    enumParam = enumParam799;
                case BagItem(enumParam800):
                    enumParam = enumParam800;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam801):
                    enumParam = enumParam801;
                case PreciousLoot(enumParam802):
                    enumParam = enumParam802;
                case Meta(enumParam803):
                    enumParam = enumParam803;
                case Perk(enumParam804):
                    enumParam = enumParam804;
                case Skin(enumParam805):
                    enumParam = enumParam805;
                case Head(enumParam806):
                    enumParam = enumParam806;
                case Aspect(enumParam807):
                    enumParam = enumParam807;
                case BossRushStatueUnlock(enumParam808):
                    enumParam = enumParam808;
            }
            item7._itemData = dataItem5.byId.get(enumParam);
        }
        var propsPower2: Dynamic = item7._itemData.props.power;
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
                                var value9: Float = (Type.typeof(propsPower10[0]) == Type.ValueType.TInt ? Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) : value8);
                                propsPower4 = value9;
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
                        value3 = 99999.0;
                    } else {
                        if (listCurrentQuadElement == null) {
                            value4 = 99999.0;
                        } else {
                            var value10: Float = this.cx + this.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                            var value11: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - 0.020833333333333332 * listCurrentQuadElement.hei);
                            value4 = value10 * value10 + value11 * value11;
                        }
                        value3 = Math.sqrt(value4);
                    }
                    if (value3 < value7) {
                        var value12: Float = propsPower4 * super.getIntensityFromDist(listCurrentQuadElement, value7);
                        if (value12 <= 0.0) {
                            continue;
                        }
                        var is2: Bool = true;
                        if (this.parent != null) {
                            is2 = Std.is(this.parent, en.Hero);
                        }
                        if (is2) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, value12, null, listCurrentQuadElement);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, value12, null, listCurrentQuadElement);
                        }
                    }
                }
            }
        }
        var level2: pr.Level = this._level;
        var value13: Float = (this.cx + this.xr) * 24.0;
        var value14: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item8: tool.InventItem = this.item;
        if (item8._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item8.kind;
            switch (kind7) {
                case Weapon(enumParam809):
                    enumParam = enumParam809;
                case Active(enumParam810):
                    enumParam = enumParam810;
                case Talisman(enumParam811):
                    enumParam = enumParam811;
                case BagItem(enumParam812):
                    enumParam = enumParam812;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam813):
                    enumParam = enumParam813;
                case PreciousLoot(enumParam814):
                    enumParam = enumParam814;
                case Meta(enumParam815):
                    enumParam = enumParam815;
                case Perk(enumParam816):
                    enumParam = enumParam816;
                case Skin(enumParam817):
                    enumParam = enumParam817;
                case Head(enumParam818):
                    enumParam = enumParam818;
                case Aspect(enumParam819):
                    enumParam = enumParam819;
                case BossRushStatueUnlock(enumParam820):
                    enumParam = enumParam820;
            }
            item8._itemData = dataItem6.byId.get(enumParam);
        }
        FlashLight.create(level2, value13, value14, 7625956, cast(item8._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float) * 24.0 * 1.3, 2.5, 1.5, null);
        var fx2: Fx = this._level.fx;
        var value15: Float = (this.cx + this.xr) * 24.0;
        var value16: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item9.kind;
            switch (kind8) {
                case Weapon(enumParam821):
                    enumParam = enumParam821;
                case Active(enumParam822):
                    enumParam = enumParam822;
                case Talisman(enumParam823):
                    enumParam = enumParam823;
                case BagItem(enumParam824):
                    enumParam = enumParam824;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam825):
                    enumParam = enumParam825;
                case PreciousLoot(enumParam826):
                    enumParam = enumParam826;
                case Meta(enumParam827):
                    enumParam = enumParam827;
                case Perk(enumParam828):
                    enumParam = enumParam828;
                case Skin(enumParam829):
                    enumParam = enumParam829;
                case Head(enumParam830):
                    enumParam = enumParam830;
                case Aspect(enumParam831):
                    enumParam = enumParam831;
                case BossRushStatueUnlock(enumParam832):
                    enumParam = enumParam832;
            }
            item9._itemData = dataItem7.byId.get(enumParam);
        }
        fx2.deflagration(value15, value16, cast(item9._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float) * 24.0, 300543, 4871097);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}

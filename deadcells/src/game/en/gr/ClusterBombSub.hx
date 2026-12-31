// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;

class ClusterBombSub extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [52826, 27854, 27931, 38538];

    public function new(h: en.Hero, i: tool.InventItem, t: Float) {
        super(h, i);
        this.triggerOnTouchOpponent = false;
        this.triggerOnGround = false;
        this.isMinorGrenade = true;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(369098752, t * this.cd.baseFps, false);
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
                spr.set(null, "alchemyGrenade");
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.ClusterBombSub.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var commonProps: Rows.ItemRowCommonProps;
        var itemData2: Rows.ItemRow2;
        var propsPower: Float;
        var value: Float;
        var itemData3: Rows.ItemRow2;
        var props: Rows.ItemRowProps;
        var propsPower3: Float;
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
                case Weapon(enumParam776):
                    enumParam = enumParam776;
                case Active(enumParam777):
                    enumParam = enumParam777;
                case Talisman(enumParam778):
                    enumParam = enumParam778;
                case BagItem(enumParam779):
                    enumParam = enumParam779;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam780):
                    enumParam = enumParam780;
                case PreciousLoot(enumParam781):
                    enumParam = enumParam781;
                case Meta(enumParam782):
                    enumParam = enumParam782;
                case Perk(enumParam783):
                    enumParam = enumParam783;
                case Skin(enumParam784):
                    enumParam = enumParam784;
                case Head(enumParam785):
                    enumParam = enumParam785;
                case Aspect(enumParam786):
                    enumParam = enumParam786;
                case BossRushStatueUnlock(enumParam787):
                    enumParam = enumParam787;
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
                    case Weapon(enumParam788):
                        enumParam = enumParam788;
                    case Active(enumParam789):
                        enumParam = enumParam789;
                    case Talisman(enumParam790):
                        enumParam = enumParam790;
                    case BagItem(enumParam791):
                        enumParam = enumParam791;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam792):
                        enumParam = enumParam792;
                    case PreciousLoot(enumParam793):
                        enumParam = enumParam793;
                    case Meta(enumParam794):
                        enumParam = enumParam794;
                    case Perk(enumParam795):
                        enumParam = enumParam795;
                    case Skin(enumParam796):
                        enumParam = enumParam796;
                    case Head(enumParam797):
                        enumParam = enumParam797;
                    case Aspect(enumParam798):
                        enumParam = enumParam798;
                    case BossRushStatueUnlock(enumParam799):
                        enumParam = enumParam799;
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
                    case Weapon(enumParam800):
                        enumParam = enumParam800;
                    case Active(enumParam801):
                        enumParam = enumParam801;
                    case Talisman(enumParam802):
                        enumParam = enumParam802;
                    case BagItem(enumParam803):
                        enumParam = enumParam803;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam804):
                        enumParam = enumParam804;
                    case PreciousLoot(enumParam805):
                        enumParam = enumParam805;
                    case Meta(enumParam806):
                        enumParam = enumParam806;
                    case Perk(enumParam807):
                        enumParam = enumParam807;
                    case Skin(enumParam808):
                        enumParam = enumParam808;
                    case Head(enumParam809):
                        enumParam = enumParam809;
                    case Aspect(enumParam810):
                        enumParam = enumParam810;
                    case BossRushStatueUnlock(enumParam811):
                        enumParam = enumParam811;
                }
                item6._itemData = dataItem3.byId.get(enumParam);
            }
            itemData2 = (cast item6._itemData);
            var propsPower2: Dynamic = item6._itemData.props.power2;
            var valueRnd1: libs.Rand = null;
            var valueAvg1: Bool = false;
            if (propsPower2 == null) {
                propsPower = 0.0;
            } else {
                var typeof2: Type.ValueType = Type.typeof(propsPower2);
                switch (typeof2) {
                    case TInt, TFloat:
                        propsPower = cast(propsPower2, Float);
                    case TBool:
                        propsPower = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                            var propsPower4: Array<Float> = propsPower2;
                            if (propsPower4.length == 1) {
                                if (valueAvg1 || Cdb.NO_RANDOM) {
                                    propsPower = propsPower4[0];
                                } else {
                                    var propsPower5: Float = propsPower4[0];
                                    if (valueRnd1 == null) {
                                        value = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value = 0.9 + valueRnd1.rand() * 0.20000000000000007;
                                    }
                                    var value5: Float = propsPower5 * value;
                                    var value6: Float = (Type.typeof(propsPower4[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                    propsPower = value6;
                                }
                            } else {
                                if (valueAvg1) {
                                    propsPower = (propsPower4[0] + propsPower4[1]) * 0.5;
                                } else {
                                    if (valueRnd1 == null) {
                                        var propsPower6: Float = propsPower4[0];
                                        var propsPower7: Float;
                                        propsPower7 = propsPower4[1];
                                        propsPower = propsPower6 + Math.random() * (propsPower7 - propsPower6);
                                    } else {
                                        var propsPower8: Float = propsPower4[0];
                                        propsPower = propsPower8 + valueRnd1.rand() * (propsPower4[1] - propsPower8);
                                    }
                                }
                            }
                    case TClass(String):
                        enumParam = (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999);
                        propsPower = cast(Std.parseInt("0x" + enumParam), Int);
                    default:
                        propsPower = 0.0;
                }
            }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, propsPower * ratio);
            tool.atk.AttackUtils.hit(atk, e);
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item4.kind;
                switch (kind5) {
                    case Weapon(enumParam812):
                        enumParam = enumParam812;
                    case Active(enumParam813):
                        enumParam = enumParam813;
                    case Talisman(enumParam814):
                        enumParam = enumParam814;
                    case BagItem(enumParam815):
                        enumParam = enumParam815;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam816):
                        enumParam = enumParam816;
                    case PreciousLoot(enumParam817):
                        enumParam = enumParam817;
                    case Meta(enumParam818):
                        enumParam = enumParam818;
                    case Perk(enumParam819):
                        enumParam = enumParam819;
                    case Skin(enumParam820):
                        enumParam = enumParam820;
                    case Head(enumParam821):
                        enumParam = enumParam821;
                    case Aspect(enumParam822):
                        enumParam = enumParam822;
                    case BossRushStatueUnlock(enumParam823):
                        enumParam = enumParam823;
                }
                item4._itemData = dataItem4.byId.get(enumParam);
            }
            itemData3 = (cast item4._itemData);
            atk.breachBonus = cast(item4._itemData.props.bonus, Float);
            if (atk.isSuccess()) {
                e.bump(0.1 * (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * ratio, ratio * -0.05);
            }
        }
        var item7: tool.InventItem = this.item;
        if (item7._itemData == null) {
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind6: tool.InventItemKind = item7.kind;
            switch (kind6) {
                case Weapon(enumParam824):
                    enumParam = enumParam824;
                case Active(enumParam825):
                    enumParam = enumParam825;
                case Talisman(enumParam826):
                    enumParam = enumParam826;
                case BagItem(enumParam827):
                    enumParam = enumParam827;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam828):
                    enumParam = enumParam828;
                case PreciousLoot(enumParam829):
                    enumParam = enumParam829;
                case Meta(enumParam830):
                    enumParam = enumParam830;
                case Perk(enumParam831):
                    enumParam = enumParam831;
                case Skin(enumParam832):
                    enumParam = enumParam832;
                case Head(enumParam833):
                    enumParam = enumParam833;
                case Aspect(enumParam834):
                    enumParam = enumParam834;
                case BossRushStatueUnlock(enumParam835):
                    enumParam = enumParam835;
            }
            item7._itemData = dataItem5.byId.get(enumParam);
        }
        var value7: Float = cast(item7._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float);
        var item8: tool.InventItem = this.item;
        if (item8._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item8.kind;
            switch (kind7) {
                case Weapon(enumParam836):
                    enumParam = enumParam836;
                case Active(enumParam837):
                    enumParam = enumParam837;
                case Talisman(enumParam838):
                    enumParam = enumParam838;
                case BagItem(enumParam839):
                    enumParam = enumParam839;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam840):
                    enumParam = enumParam840;
                case PreciousLoot(enumParam841):
                    enumParam = enumParam841;
                case Meta(enumParam842):
                    enumParam = enumParam842;
                case Perk(enumParam843):
                    enumParam = enumParam843;
                case Skin(enumParam844):
                    enumParam = enumParam844;
                case Head(enumParam845):
                    enumParam = enumParam845;
                case Aspect(enumParam846):
                    enumParam = enumParam846;
                case BossRushStatueUnlock(enumParam847):
                    enumParam = enumParam847;
            }
            item8._itemData = dataItem6.byId.get(enumParam);
        }
        var propsPower22: Dynamic = item8._itemData.props.power2;
        var valueRnd2: libs.Rand = null;
        var valueAvg2: Bool = false;
        if (propsPower22 == null) {
            propsPower3 = 0.0;
        } else {
            var typeof3: Type.ValueType = Type.typeof(propsPower22);
            switch (typeof3) {
                case TInt, TFloat:
                    propsPower3 = cast(propsPower22, Float);
                case TBool:
                    propsPower3 = (cast(propsPower22, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                        var propsPower9: Array<Float> = propsPower22;
                        if (propsPower9.length == 1) {
                            if (valueAvg2 || Cdb.NO_RANDOM) {
                                propsPower3 = propsPower9[0];
                            } else {
                                var propsPower10: Float = propsPower9[0];
                                if (valueRnd2 == null) {
                                    value2 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    value2 = 0.9 + valueRnd2.rand() * 0.20000000000000007;
                                }
                                var value8: Float = propsPower10 * value2;
                                var value9: Float = (Type.typeof(propsPower9[0]) == Type.ValueType.TInt ? Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) : value8);
                                propsPower3 = value9;
                            }
                        } else {
                            if (valueAvg2) {
                                propsPower3 = (propsPower9[0] + propsPower9[1]) * 0.5;
                            } else {
                                if (valueRnd2 == null) {
                                    var propsPower11: Float = propsPower9[0];
                                    var propsPower12: Float = propsPower9[1];
                                    propsPower3 = propsPower11 + Math.random() * (propsPower12 - propsPower11);
                                } else {
                                    var propsPower13: Float = propsPower9[0];
                                    propsPower3 = propsPower13 + valueRnd2.rand() * (propsPower9[1] - propsPower13);
                                }
                            }
                        }
                case TClass(String):
                    enumParam = (propsPower22 == null ? null : Std.string(propsPower22)).substr(1, 999);
                    propsPower3 = cast(Std.parseInt("0x" + enumParam), Int);
                default:
                    propsPower3 = 0.0;
            }
        }
        if (!(0.0 >= propsPower3) && this._level != null) {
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
                        var value12: Float = propsPower3 * super.getIntensityFromDist(listCurrentQuadElement, value7);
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
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item9.kind;
            switch (kind8) {
                case Weapon(enumParam848):
                    enumParam = enumParam848;
                case Active(enumParam849):
                    enumParam = enumParam849;
                case Talisman(enumParam850):
                    enumParam = enumParam850;
                case BagItem(enumParam851):
                    enumParam = enumParam851;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam852):
                    enumParam = enumParam852;
                case PreciousLoot(enumParam853):
                    enumParam = enumParam853;
                case Meta(enumParam854):
                    enumParam = enumParam854;
                case Perk(enumParam855):
                    enumParam = enumParam855;
                case Skin(enumParam856):
                    enumParam = enumParam856;
                case Head(enumParam857):
                    enumParam = enumParam857;
                case Aspect(enumParam858):
                    enumParam = enumParam858;
                case BossRushStatueUnlock(enumParam859):
                    enumParam = enumParam859;
            }
            item9._itemData = dataItem7.byId.get(enumParam);
        }
        FlashLight.create(level2, value13, value14, 7625956, cast(item9._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float) * 24.0 * 1.3, 1.5, 1.5, null);
        var fx2: Fx = this._level.fx;
        var value15: Float = (this.cx + this.xr) * 24.0;
        var value16: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item10: tool.InventItem = this.item;
        if (item10._itemData == null) {
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind9: tool.InventItemKind = item10.kind;
            switch (kind9) {
                case Weapon(enumParam860):
                    enumParam = enumParam860;
                case Active(enumParam861):
                    enumParam = enumParam861;
                case Talisman(enumParam862):
                    enumParam = enumParam862;
                case BagItem(enumParam863):
                    enumParam = enumParam863;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam864):
                    enumParam = enumParam864;
                case PreciousLoot(enumParam865):
                    enumParam = enumParam865;
                case Meta(enumParam866):
                    enumParam = enumParam866;
                case Perk(enumParam867):
                    enumParam = enumParam867;
                case Skin(enumParam868):
                    enumParam = enumParam868;
                case Head(enumParam869):
                    enumParam = enumParam869;
                case Aspect(enumParam870):
                    enumParam = enumParam870;
                case BossRushStatueUnlock(enumParam871):
                    enumParam = enumParam871;
            }
            item10._itemData = dataItem8.byId.get(enumParam);
        }
        fx2.minorDeflagration(value15, value16, cast(item10._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float) * 24.0, 300543, cast 1);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
        this.onExplode();
    }

    public dynamic function onExplode(): Void {
    }
}

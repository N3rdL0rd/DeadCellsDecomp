// This file has been completely decompiled.
package en.gr;

class Stunning extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [46152, 27854, 27931, 38538];

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_flash.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "stunningGrenade", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.sparkBomb((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir * 0.8, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei * 0.8, 16769471);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.Stunning.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var props: Rows.ItemRowProps;
        var propsPower2: Float;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam607):
                    enumParam = enumParam607;
                case Active(enumParam608):
                    enumParam = enumParam608;
                case Talisman(enumParam609):
                    enumParam = enumParam609;
                case BagItem(enumParam610):
                    enumParam = enumParam610;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam611):
                    enumParam = enumParam611;
                case PreciousLoot(enumParam612):
                    enumParam = enumParam612;
                case Meta(enumParam613):
                    enumParam = enumParam613;
                case Perk(enumParam614):
                    enumParam = enumParam614;
                case Skin(enumParam615):
                    enumParam = enumParam615;
                case Head(enumParam616):
                    enumParam = enumParam616;
                case Aspect(enumParam617):
                    enumParam = enumParam617;
                case BossRushStatueUnlock(enumParam618):
                    enumParam = enumParam618;
            }
            item3._itemData = dataItem.byId.get(enumParam);
        }
        th.filterByGrenadeDistance(cast(item3._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float), null);
        var value4: Null<Float> = 0.1;
        var value5: Null<Float> = 0.1;
        if (value5 == null) {
            value5 = 0.1;
        }
        if (value4 == null) {
            value4 = 0.35;
        }
        this._level.fx.customMask(16773303, cast(value4, Float), 0.04, cast(value5, Float), cast(value5, Float) * 1.5, null);
        var level2: pr.Level = this._level;
        var value6: Float = (this.cx + this.xr) * 24.0;
        var value7: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item5: tool.InventItem = this.item;
        if (item5._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item5.kind;
            switch (kind3) {
                case Weapon(enumParam619):
                    enumParam = enumParam619;
                case Active(enumParam620):
                    enumParam = enumParam620;
                case Talisman(enumParam621):
                    enumParam = enumParam621;
                case BagItem(enumParam622):
                    enumParam = enumParam622;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam623):
                    enumParam = enumParam623;
                case PreciousLoot(enumParam624):
                    enumParam = enumParam624;
                case Meta(enumParam625):
                    enumParam = enumParam625;
                case Perk(enumParam626):
                    enumParam = enumParam626;
                case Skin(enumParam627):
                    enumParam = enumParam627;
                case Head(enumParam628):
                    enumParam = enumParam628;
                case Aspect(enumParam629):
                    enumParam = enumParam629;
                case BossRushStatueUnlock(enumParam630):
                    enumParam = enumParam630;
            }
            item5._itemData = dataItem2.byId.get(enumParam);
        }
        FlashLight.create(level2, value6, value7, 16773303, cast(item5._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float) * 24.0 * 1.3, 1.5, 1.5, null);
        var fx2: Fx = this._level.fx;
        var value8: Float = (this.cx + this.xr) * 24.0;
        var value9: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = item6.kind;
            switch (kind4) {
                case Weapon(enumParam631):
                    enumParam = enumParam631;
                case Active(enumParam632):
                    enumParam = enumParam632;
                case Talisman(enumParam633):
                    enumParam = enumParam633;
                case BagItem(enumParam634):
                    enumParam = enumParam634;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam635):
                    enumParam = enumParam635;
                case PreciousLoot(enumParam636):
                    enumParam = enumParam636;
                case Meta(enumParam637):
                    enumParam = enumParam637;
                case Perk(enumParam638):
                    enumParam = enumParam638;
                case Skin(enumParam639):
                    enumParam = enumParam639;
                case Head(enumParam640):
                    enumParam = enumParam640;
                case Aspect(enumParam641):
                    enumParam = enumParam641;
                case BossRushStatueUnlock(enumParam642):
                    enumParam = enumParam642;
            }
            item6._itemData = dataItem3.byId.get(enumParam);
        }
        fx2.deflagration(value8, value9, cast(item6._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float) * 24.0, 16777215, 14869218);
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        for (e in entitys) {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item7.kind;
                switch (kind5) {
                    case Weapon(enumParam643):
                        enumParam = enumParam643;
                    case Active(enumParam644):
                        enumParam = enumParam644;
                    case Talisman(enumParam645):
                        enumParam = enumParam645;
                    case BagItem(enumParam646):
                        enumParam = enumParam646;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam647):
                        enumParam = enumParam647;
                    case PreciousLoot(enumParam648):
                        enumParam = enumParam648;
                    case Meta(enumParam649):
                        enumParam = enumParam649;
                    case Perk(enumParam650):
                        enumParam = enumParam650;
                    case Skin(enumParam651):
                        enumParam = enumParam651;
                    case Head(enumParam652):
                        enumParam = enumParam652;
                    case Aspect(enumParam653):
                        enumParam = enumParam653;
                    case BossRushStatueUnlock(enumParam654):
                        enumParam = enumParam654;
                }
                item7._itemData = dataItem4.byId.get(enumParam);
            }
            itemData = (cast item7._itemData);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, item7._itemData.props.power);
            tool.atk.AttackUtils.hit(a, e);
            if (a.isSuccess()) {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind6: tool.InventItemKind = item4.kind;
                    switch (kind6) {
                        case Weapon(enumParam655):
                            enumParam = enumParam655;
                        case Active(enumParam656):
                            enumParam = enumParam656;
                        case Talisman(enumParam657):
                            enumParam = enumParam657;
                        case BagItem(enumParam658):
                            enumParam = enumParam658;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam659):
                            enumParam = enumParam659;
                        case PreciousLoot(enumParam660):
                            enumParam = enumParam660;
                        case Meta(enumParam661):
                            enumParam = enumParam661;
                        case Perk(enumParam662):
                            enumParam = enumParam662;
                        case Skin(enumParam663):
                            enumParam = enumParam663;
                        case Head(enumParam664):
                            enumParam = enumParam664;
                        case Aspect(enumParam665):
                            enumParam = enumParam665;
                        case BossRushStatueUnlock(enumParam666):
                            enumParam = enumParam666;
                    }
                    item4._itemData = dataItem5.byId.get(enumParam);
                }
                var t: Float = cast(item4._itemData.props.duration, Float) * e.getDiminishingFactor(18, 10, 35, null);
                if (this.item.hasAffix("LongStun")) {
                    t *= 1.0 + cast((cast Data.affix.byId.get("LongStun") : Rows.AffixRow).props.prct, Float);
                }
                e.setAffectS(8, t);
            }
        }
        var item8: tool.InventItem = this.item;
        if (item8._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item8.kind;
            switch (kind7) {
                case Weapon(enumParam667):
                    enumParam = enumParam667;
                case Active(enumParam668):
                    enumParam = enumParam668;
                case Talisman(enumParam669):
                    enumParam = enumParam669;
                case BagItem(enumParam670):
                    enumParam = enumParam670;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam671):
                    enumParam = enumParam671;
                case PreciousLoot(enumParam672):
                    enumParam = enumParam672;
                case Meta(enumParam673):
                    enumParam = enumParam673;
                case Perk(enumParam674):
                    enumParam = enumParam674;
                case Skin(enumParam675):
                    enumParam = enumParam675;
                case Head(enumParam676):
                    enumParam = enumParam676;
                case Aspect(enumParam677):
                    enumParam = enumParam677;
                case BossRushStatueUnlock(enumParam678):
                    enumParam = enumParam678;
            }
            item8._itemData = dataItem6.byId.get(enumParam);
        }
        var value10: Float = cast(item8._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float);
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item9.kind;
            switch (kind8) {
                case Weapon(enumParam679):
                    enumParam = enumParam679;
                case Active(enumParam680):
                    enumParam = enumParam680;
                case Talisman(enumParam681):
                    enumParam = enumParam681;
                case BagItem(enumParam682):
                    enumParam = enumParam682;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam683):
                    enumParam = enumParam683;
                case PreciousLoot(enumParam684):
                    enumParam = enumParam684;
                case Meta(enumParam685):
                    enumParam = enumParam685;
                case Perk(enumParam686):
                    enumParam = enumParam686;
                case Skin(enumParam687):
                    enumParam = enumParam687;
                case Head(enumParam688):
                    enumParam = enumParam688;
                case Aspect(enumParam689):
                    enumParam = enumParam689;
                case BossRushStatueUnlock(enumParam690):
                    enumParam = enumParam690;
            }
            item9._itemData = dataItem7.byId.get(enumParam);
        }
        var propsPower: Dynamic = item9._itemData.props.power;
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
                                var value11: Float = propsPower4 * value;
                                var value12: Float = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) : value11);
                                propsPower2 = value12;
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
            var flag: Bool = (genBit != null ? infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0 : (n != null ? infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0 : (metaBit != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0 : (visualBit != null ? infosFlagsProps.visualFlags & 1 << cast(visualBit, Int) != 0 : true)))));
            if (flag) {
                for (listCurrentQuadElement in this._level.listCurrentQuadElements) {
                    if (listCurrentQuadElement == null) {
                        value2 = 99999.0;
                    } else {
                        if (listCurrentQuadElement == null) {
                            value3 = 99999.0;
                        } else {
                            var value13: Float = this.cx + this.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                            var value14: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - 0.020833333333333332 * listCurrentQuadElement.hei);
                            value3 = value13 * value13 + value14 * value14;
                        }
                        value2 = Math.sqrt(value3);
                    }
                    if (value2 < value10 && !(0.0 >= propsPower2)) {
                        var is2: Bool = true;
                        if (this.parent != null) {
                            is2 = Std.is(this.parent, en.Hero);
                        }
                        if (is2) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, propsPower2, null, listCurrentQuadElement);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, propsPower2, null, listCurrentQuadElement);
                        }
                    }
                }
            }
        }
    }
}

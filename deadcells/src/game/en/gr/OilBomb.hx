// This file has been completely decompiled.
package en.gr;

import libs.misc.Bresenham;
import tool.Cooldown.Weapon;
import en.Active;

class OilBomb extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [58061, 27854, 27931, 38538];

    public var prevDir: Int = 0;

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_oil.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "oilBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.sparkBomb((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            this.cd._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 11380222, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.OilBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var enumParam: String;
        var item: Rows.ItemRow2;
        var props2: Rows.ItemRowProps;
        var item2: Rows.ItemRow2;
        var props3: Rows.ItemRowProps;
        var propsPower2: Float;
        var str: String;
        var value: Float;
        var value2: Float;
        var flag: Bool;
        var value3: Float;
        var value4: Float;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterBySight(null, (null : Null<Int>));
        th.filterUntargetables();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = item3.kind;
            switch (kind4) {
                case Weapon(enumParam615):
                    enumParam = enumParam615;
                case Active(enumParam616):
                    enumParam = enumParam616;
                case Talisman(enumParam617):
                    enumParam = enumParam617;
                case BagItem(enumParam618):
                    enumParam = enumParam618;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam619):
                    enumParam = enumParam619;
                case PreciousLoot(enumParam620):
                    enumParam = enumParam620;
                case Meta(enumParam621):
                    enumParam = enumParam621;
                case Perk(enumParam622):
                    enumParam = enumParam622;
                case Skin(enumParam623):
                    enumParam = enumParam623;
                case Head(enumParam624):
                    enumParam = enumParam624;
                case Aspect(enumParam625):
                    enumParam = enumParam625;
                case BossRushStatueUnlock(enumParam626):
                    enumParam = enumParam626;
            }
            item3._itemData = dataItem3.byId.get(enumParam);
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
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item5.kind;
                switch (kind5) {
                    case Weapon(enumParam627):
                        enumParam = enumParam627;
                    case Active(enumParam628):
                        enumParam = enumParam628;
                    case Talisman(enumParam629):
                        enumParam = enumParam629;
                    case BagItem(enumParam630):
                        enumParam = enumParam630;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam631):
                        enumParam = enumParam631;
                    case PreciousLoot(enumParam632):
                        enumParam = enumParam632;
                    case Meta(enumParam633):
                        enumParam = enumParam633;
                    case Perk(enumParam634):
                        enumParam = enumParam634;
                    case Skin(enumParam635):
                        enumParam = enumParam635;
                    case Head(enumParam636):
                        enumParam = enumParam636;
                    case Aspect(enumParam637):
                        enumParam = enumParam637;
                    case BossRushStatueUnlock(enumParam638):
                        enumParam = enumParam638;
                }
                item5._itemData = dataItem4.byId.get(enumParam);
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, item5._itemData.props.power);
            tool.atk.AttackUtils.hit(a, e);
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind6: tool.InventItemKind = item4.kind;
                switch (kind6) {
                    case Weapon(enumParam639):
                        enumParam = enumParam639;
                    case Active(enumParam640):
                        enumParam = enumParam640;
                    case Talisman(enumParam641):
                        enumParam = enumParam641;
                    case BagItem(enumParam642):
                        enumParam = enumParam642;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam643):
                        enumParam = enumParam643;
                    case PreciousLoot(enumParam644):
                        enumParam = enumParam644;
                    case Meta(enumParam645):
                        enumParam = enumParam645;
                    case Perk(enumParam646):
                        enumParam = enumParam646;
                    case Skin(enumParam647):
                        enumParam = enumParam647;
                    case Head(enumParam648):
                        enumParam = enumParam648;
                    case Aspect(enumParam649):
                        enumParam = enumParam649;
                    case BossRushStatueUnlock(enumParam650):
                        enumParam = enumParam650;
                }
                item4._itemData = dataItem5.byId.get(enumParam);
            }
            e.setAffectS(94, cast(item4._itemData.props.aoeDuration, Float), cast 0, null);
        }
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item6.kind;
            switch (kind7) {
                case Weapon(enumParam651):
                    enumParam = enumParam651;
                case Active(enumParam652):
                    enumParam = enumParam652;
                case Talisman(enumParam653):
                    enumParam = enumParam653;
                case BagItem(enumParam654):
                    enumParam = enumParam654;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam655):
                    enumParam = enumParam655;
                case PreciousLoot(enumParam656):
                    enumParam = enumParam656;
                case Meta(enumParam657):
                    enumParam = enumParam657;
                case Perk(enumParam658):
                    enumParam = enumParam658;
                case Skin(enumParam659):
                    enumParam = enumParam659;
                case Head(enumParam660):
                    enumParam = enumParam660;
                case Aspect(enumParam661):
                    enumParam = enumParam661;
                case BossRushStatueUnlock(enumParam662):
                    enumParam = enumParam662;
            }
            item6._itemData = dataItem6.byId.get(enumParam);
        }
        var value5: Float = cast(item6._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float);
        var item7: tool.InventItem = this.item;
        if (item7._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item7.kind;
            switch (kind8) {
                case Weapon(enumParam663):
                    enumParam = enumParam663;
                case Active(enumParam664):
                    enumParam = enumParam664;
                case Talisman(enumParam665):
                    enumParam = enumParam665;
                case BagItem(enumParam666):
                    enumParam = enumParam666;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam667):
                    enumParam = enumParam667;
                case PreciousLoot(enumParam668):
                    enumParam = enumParam668;
                case Meta(enumParam669):
                    enumParam = enumParam669;
                case Perk(enumParam670):
                    enumParam = enumParam670;
                case Skin(enumParam671):
                    enumParam = enumParam671;
                case Head(enumParam672):
                    enumParam = enumParam672;
                case Aspect(enumParam673):
                    enumParam = enumParam673;
                case BossRushStatueUnlock(enumParam674):
                    enumParam = enumParam674;
            }
            item7._itemData = dataItem7.byId.get(enumParam);
        }
        var propsPower: Dynamic = item7._itemData.props.power;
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
                                value2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) : value6);
                                propsPower2 = value2;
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
                        value3 = 99999.0;
                    } else {
                        if (listCurrentQuadElement == null) {
                            value4 = 99999.0;
                        } else {
                            var value7: Float = this.cx + this.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                            var value8: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - 0.020833333333333332 * listCurrentQuadElement.hei);
                            value4 = value7 * value7 + value8 * value8;
                        }
                        value3 = Math.sqrt(value4);
                    }
                    if (value3 < value5 && !(0.0 >= propsPower2)) {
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
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var item8: tool.InventItem = this.item;
        if (item8._itemData == null) {
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind9: tool.InventItemKind = item8.kind;
            switch (kind9) {
                case Weapon(enumParam675):
                    enumParam = enumParam675;
                case Active(enumParam676):
                    enumParam = enumParam676;
                case Talisman(enumParam677):
                    enumParam = enumParam677;
                case BagItem(enumParam678):
                    enumParam = enumParam678;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam679):
                    enumParam = enumParam679;
                case PreciousLoot(enumParam680):
                    enumParam = enumParam680;
                case Meta(enumParam681):
                    enumParam = enumParam681;
                case Perk(enumParam682):
                    enumParam = enumParam682;
                case Skin(enumParam683):
                    enumParam = enumParam683;
                case Head(enumParam684):
                    enumParam = enumParam684;
                case Aspect(enumParam685):
                    enumParam = enumParam685;
                case BossRushStatueUnlock(enumParam686):
                    enumParam = enumParam686;
            }
            item8._itemData = dataItem8.byId.get(enumParam);
        }
        Bresenham.iterateDisc(cx2, cy2, Std.int(cast(item8._itemData.props.distance, Float)), function(x: Int, y: Int) {
        var kind4: String;
        var level2: pr.Level = this._level;
        var arg0Item: tool.InventItem = this.item;
        if (arg0Item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = arg0Item.kind;
            switch (kind2) {
                case Weapon(enumParam62):
                    kind4 = enumParam62;
                case Active(enumParam63):
                    kind4 = enumParam63;
                case Talisman(enumParam64):
                    kind4 = enumParam64;
                case BagItem(enumParam65):
                    kind4 = enumParam65;
                case __D_Passive:
                    kind4 = null;
                case Consumable(enumParam66):
                    kind4 = enumParam66;
                case PreciousLoot(enumParam67):
                    kind4 = enumParam67;
                case Meta(enumParam68):
                    kind4 = enumParam68;
                case Perk(enumParam69):
                    kind4 = enumParam69;
                case Skin(enumParam70):
                    kind4 = enumParam70;
                case Head(enumParam71):
                    kind4 = enumParam71;
                case Aspect(enumParam72):
                    kind4 = enumParam72;
                case BossRushStatueUnlock(enumParam73):
                    kind4 = enumParam73;
            }
            arg0Item._itemData = dataItem.byId.get(kind4);
        }
        var propsAoeDuration: Null<Float> = arg0Item._itemData.props.aoeDuration;
        var arg0Item2: tool.InventItem = this.item;
        if (arg0Item2._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = arg0Item2.kind;
            switch (kind3) {
                case Weapon(enumParam74):
                    kind4 = enumParam74;
                case Active(enumParam75):
                    kind4 = enumParam75;
                case Talisman(enumParam76):
                    kind4 = enumParam76;
                case BagItem(enumParam77):
                    kind4 = enumParam77;
                case __D_Passive:
                    kind4 = null;
                case Consumable(enumParam78):
                    kind4 = enumParam78;
                case PreciousLoot(enumParam79):
                    kind4 = enumParam79;
                case Meta(enumParam80):
                    kind4 = enumParam80;
                case Perk(enumParam81):
                    kind4 = enumParam81;
                case Skin(enumParam82):
                    kind4 = enumParam82;
                case Head(enumParam83):
                    kind4 = enumParam83;
                case Aspect(enumParam84):
                    kind4 = enumParam84;
                case BossRushStatueUnlock(enumParam85):
                    kind4 = enumParam85;
            }
            arg0Item2._itemData = dataItem2.byId.get(kind4);
        }
        level2.addAreaAffectS(x, y, cast(propsAoeDuration, Float), 94, cast(arg0Item2._itemData.props.aoeDuration, Float), 0.0, null);
    });
        var fx2: Fx = this._level.fx;
        var value9: Float = (this.cx + this.xr) * 24.0;
        var value10: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind10: tool.InventItemKind = item9.kind;
            switch (kind10) {
                case Weapon(enumParam687):
                    enumParam = enumParam687;
                case Active(enumParam688):
                    enumParam = enumParam688;
                case Talisman(enumParam689):
                    enumParam = enumParam689;
                case BagItem(enumParam690):
                    enumParam = enumParam690;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam691):
                    enumParam = enumParam691;
                case PreciousLoot(enumParam692):
                    enumParam = enumParam692;
                case Meta(enumParam693):
                    enumParam = enumParam693;
                case Perk(enumParam694):
                    enumParam = enumParam694;
                case Skin(enumParam695):
                    enumParam = enumParam695;
                case Head(enumParam696):
                    enumParam = enumParam696;
                case Aspect(enumParam697):
                    enumParam = enumParam697;
                case BossRushStatueUnlock(enumParam698):
                    enumParam = enumParam698;
            }
            item9._itemData = dataItem9.byId.get(enumParam);
        }
        fx2.oilNova(value9, value10, 24.0 * (cast(item9._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float)));
        var value11: Null<Float> = 0.2;
        var value12: Null<Float> = 0.1;
        if (value12 == null) {
            value12 = 0.1;
        }
        if (value11 == null) {
            value11 = 0.35;
        }
        this._level.fx.customMask(5661097, cast(value11, Float), 0.04, cast(value12, Float), cast(value12, Float) * 1.5, null);
        var level3: pr.Level = this._level;
        var value13: Float = (this.cx + this.xr) * 24.0;
        var value14: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item10: tool.InventItem = this.item;
        if (item10._itemData == null) {
            var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind11: tool.InventItemKind = item10.kind;
            switch (kind11) {
                case Weapon(enumParam699):
                    enumParam = enumParam699;
                case Active(enumParam700):
                    enumParam = enumParam700;
                case Talisman(enumParam701):
                    enumParam = enumParam701;
                case BagItem(enumParam702):
                    enumParam = enumParam702;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam703):
                    enumParam = enumParam703;
                case PreciousLoot(enumParam704):
                    enumParam = enumParam704;
                case Meta(enumParam705):
                    enumParam = enumParam705;
                case Perk(enumParam706):
                    enumParam = enumParam706;
                case Skin(enumParam707):
                    enumParam = enumParam707;
                case Head(enumParam708):
                    enumParam = enumParam708;
                case Aspect(enumParam709):
                    enumParam = enumParam709;
                case BossRushStatueUnlock(enumParam710):
                    enumParam = enumParam710;
            }
            item10._itemData = dataItem10.byId.get(enumParam);
        }
        FlashLight.create(level3, value13, value14, 16711680, 24.0 * (cast(item10._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float)), 0.8, cast 2, null);
        this._level.viewport.shakeS(0.5, 0.5, 0.5);
    }
}

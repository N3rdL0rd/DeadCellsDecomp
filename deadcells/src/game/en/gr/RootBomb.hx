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
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_root.wav", hxd.res.Sound); }) : hxd.res.Sound);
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
            cd2._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(364904448)) {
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
        var value2: Float;
        var flag: Bool;
        var value3: Float;
        var value4: Float;
        var c: Int = 5290069;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam661):
                    enumParam = enumParam661;
                case Active(enumParam662):
                    enumParam = enumParam662;
                case Talisman(enumParam663):
                    enumParam = enumParam663;
                case BagItem(enumParam664):
                    enumParam = enumParam664;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam665):
                    enumParam = enumParam665;
                case PreciousLoot(enumParam666):
                    enumParam = enumParam666;
                case Meta(enumParam667):
                    enumParam = enumParam667;
                case Perk(enumParam668):
                    enumParam = enumParam668;
                case Skin(enumParam669):
                    enumParam = enumParam669;
                case Head(enumParam670):
                    enumParam = enumParam670;
                case Aspect(enumParam671):
                    enumParam = enumParam671;
                case BossRushStatueUnlock(enumParam672):
                    enumParam = enumParam672;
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
                    case Weapon(enumParam673):
                        enumParam = enumParam673;
                    case Active(enumParam674):
                        enumParam = enumParam674;
                    case Talisman(enumParam675):
                        enumParam = enumParam675;
                    case BagItem(enumParam676):
                        enumParam = enumParam676;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam677):
                        enumParam = enumParam677;
                    case PreciousLoot(enumParam678):
                        enumParam = enumParam678;
                    case Meta(enumParam679):
                        enumParam = enumParam679;
                    case Perk(enumParam680):
                        enumParam = enumParam680;
                    case Skin(enumParam681):
                        enumParam = enumParam681;
                    case Head(enumParam682):
                        enumParam = enumParam682;
                    case Aspect(enumParam683):
                        enumParam = enumParam683;
                    case BossRushStatueUnlock(enumParam684):
                        enumParam = enumParam684;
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
                    case Weapon(enumParam685):
                        enumParam = enumParam685;
                    case Active(enumParam686):
                        enumParam = enumParam686;
                    case Talisman(enumParam687):
                        enumParam = enumParam687;
                    case BagItem(enumParam688):
                        enumParam = enumParam688;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam689):
                        enumParam = enumParam689;
                    case PreciousLoot(enumParam690):
                        enumParam = enumParam690;
                    case Meta(enumParam691):
                        enumParam = enumParam691;
                    case Perk(enumParam692):
                        enumParam = enumParam692;
                    case Skin(enumParam693):
                        enumParam = enumParam693;
                    case Head(enumParam694):
                        enumParam = enumParam694;
                    case Aspect(enumParam695):
                        enumParam = enumParam695;
                    case BossRushStatueUnlock(enumParam696):
                        enumParam = enumParam696;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            var dotDmg: Float = parent.getDoTValue(item4, item5._itemData.props.dps, e, null);
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam697):
                        enumParam = enumParam697;
                    case Active(enumParam698):
                        enumParam = enumParam698;
                    case Talisman(enumParam699):
                        enumParam = enumParam699;
                    case BagItem(enumParam700):
                        enumParam = enumParam700;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam701):
                        enumParam = enumParam701;
                    case PreciousLoot(enumParam702):
                        enumParam = enumParam702;
                    case Meta(enumParam703):
                        enumParam = enumParam703;
                    case Perk(enumParam704):
                        enumParam = enumParam704;
                    case Skin(enumParam705):
                        enumParam = enumParam705;
                    case Head(enumParam706):
                        enumParam = enumParam706;
                    case Aspect(enumParam707):
                        enumParam = enumParam707;
                    case BossRushStatueUnlock(enumParam708):
                        enumParam = enumParam708;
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
                    case Weapon(enumParam709):
                        enumParam = enumParam709;
                    case Active(enumParam710):
                        enumParam = enumParam710;
                    case Talisman(enumParam711):
                        enumParam = enumParam711;
                    case BagItem(enumParam712):
                        enumParam = enumParam712;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam713):
                        enumParam = enumParam713;
                    case PreciousLoot(enumParam714):
                        enumParam = enumParam714;
                    case Meta(enumParam715):
                        enumParam = enumParam715;
                    case Perk(enumParam716):
                        enumParam = enumParam716;
                    case Skin(enumParam717):
                        enumParam = enumParam717;
                    case Head(enumParam718):
                        enumParam = enumParam718;
                    case Aspect(enumParam719):
                        enumParam = enumParam719;
                    case BossRushStatueUnlock(enumParam720):
                        enumParam = enumParam720;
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
                case Weapon(enumParam721):
                    enumParam = enumParam721;
                case Active(enumParam722):
                    enumParam = enumParam722;
                case Talisman(enumParam723):
                    enumParam = enumParam723;
                case BagItem(enumParam724):
                    enumParam = enumParam724;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam725):
                    enumParam = enumParam725;
                case PreciousLoot(enumParam726):
                    enumParam = enumParam726;
                case Meta(enumParam727):
                    enumParam = enumParam727;
                case Perk(enumParam728):
                    enumParam = enumParam728;
                case Skin(enumParam729):
                    enumParam = enumParam729;
                case Head(enumParam730):
                    enumParam = enumParam730;
                case Aspect(enumParam731):
                    enumParam = enumParam731;
                case BossRushStatueUnlock(enumParam732):
                    enumParam = enumParam732;
            }
            item9._itemData = dataItem6.byId.get(enumParam);
        }
        var value5: Float = cast(item9._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float);
        var item10: tool.InventItem = this.item;
        if (item10._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item10.kind;
            switch (kind8) {
                case Weapon(enumParam733):
                    enumParam = enumParam733;
                case Active(enumParam734):
                    enumParam = enumParam734;
                case Talisman(enumParam735):
                    enumParam = enumParam735;
                case BagItem(enumParam736):
                    enumParam = enumParam736;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam737):
                    enumParam = enumParam737;
                case PreciousLoot(enumParam738):
                    enumParam = enumParam738;
                case Meta(enumParam739):
                    enumParam = enumParam739;
                case Perk(enumParam740):
                    enumParam = enumParam740;
                case Skin(enumParam741):
                    enumParam = enumParam741;
                case Head(enumParam742):
                    enumParam = enumParam742;
                case Aspect(enumParam743):
                    enumParam = enumParam743;
                case BossRushStatueUnlock(enumParam744):
                    enumParam = enumParam744;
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
                    if (value3 < value5) {
                        var value9: Float = propsPower2 * super.getIntensityFromDist(listCurrentQuadElement, value5);
                        if (value9 <= 0.0) {
                            continue;
                        }
                        var is2: Bool = true;
                        if (this.parent != null) {
                            is2 = Std.is(this.parent, en.Hero);
                        }
                        if (is2) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, value9, null, listCurrentQuadElement);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, value9, null, listCurrentQuadElement);
                        }
                    }
                }
            }
        }
        var fx3: Fx = this._level.fx;
        var value10: Float = (this.cx + this.xr) * 24.0;
        var value11: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item11: tool.InventItem = this.item;
        if (item11._itemData == null) {
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind9: tool.InventItemKind = item11.kind;
            switch (kind9) {
                case Weapon(enumParam745):
                    enumParam = enumParam745;
                case Active(enumParam746):
                    enumParam = enumParam746;
                case Talisman(enumParam747):
                    enumParam = enumParam747;
                case BagItem(enumParam748):
                    enumParam = enumParam748;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam749):
                    enumParam = enumParam749;
                case PreciousLoot(enumParam750):
                    enumParam = enumParam750;
                case Meta(enumParam751):
                    enumParam = enumParam751;
                case Perk(enumParam752):
                    enumParam = enumParam752;
                case Skin(enumParam753):
                    enumParam = enumParam753;
                case Head(enumParam754):
                    enumParam = enumParam754;
                case Aspect(enumParam755):
                    enumParam = enumParam755;
                case BossRushStatueUnlock(enumParam756):
                    enumParam = enumParam756;
            }
            item11._itemData = dataItem8.byId.get(enumParam);
        }
        fx3.rootNova(value10, value11, cast(item11._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float) * 24.0, c);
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
        var value14: Float = (this.cx + this.xr) * 24.0;
        var value15: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item12: tool.InventItem = this.item;
        if (item12._itemData == null) {
            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind10: tool.InventItemKind = item12.kind;
            switch (kind10) {
                case Weapon(enumParam757):
                    enumParam = enumParam757;
                case Active(enumParam758):
                    enumParam = enumParam758;
                case Talisman(enumParam759):
                    enumParam = enumParam759;
                case BagItem(enumParam760):
                    enumParam = enumParam760;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam761):
                    enumParam = enumParam761;
                case PreciousLoot(enumParam762):
                    enumParam = enumParam762;
                case Meta(enumParam763):
                    enumParam = enumParam763;
                case Perk(enumParam764):
                    enumParam = enumParam764;
                case Skin(enumParam765):
                    enumParam = enumParam765;
                case Head(enumParam766):
                    enumParam = enumParam766;
                case Aspect(enumParam767):
                    enumParam = enumParam767;
                case BossRushStatueUnlock(enumParam768):
                    enumParam = enumParam768;
            }
            item12._itemData = dataItem9.byId.get(enumParam);
        }
        FlashLight.create(level2, value14, value15, c, 24.0 * (cast(item12._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float)), 1.5, cast 2, null);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}

// This file has been completely decompiled.
package en.gr;

class ClusterBomb extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [26001, 27854, 27931, 38538];

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "clusterBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.ClusterBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var enumParam: String;
        var prct: Null<Float>;
        var propsPower3: Float;
        var value: Float;
        var propsPower4: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var byId: haxe.ds.StringMap<Dynamic>;
        var props: Rows.ItemRowProps;
        var count: Null<Int>;
        var item11: tool.InventItem;
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e11: Entity = e.next();
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (item4.kind) {
                    case Weapon(enumParam820):
                        enumParam820;
                    case Active(enumParam821):
                        enumParam821;
                    case Talisman(enumParam822):
                        enumParam822;
                    case BagItem(enumParam823):
                        enumParam823;
                    case __D_Passive:
                        null;
                    case Consumable(enumParam824):
                        enumParam824;
                    case PreciousLoot(enumParam825):
                        enumParam825;
                    case Meta(enumParam826):
                        enumParam826;
                    case Perk(enumParam827):
                        enumParam827;
                    case Skin(enumParam828):
                        enumParam828;
                    case Head(enumParam829):
                        enumParam829;
                    case Aspect(enumParam830):
                        enumParam830;
                    case BossRushStatueUnlock(enumParam831):
                        enumParam831;
                };
                item4._itemData = dataItem2.byId.get(itemKey);
            }
            var commonProps: Rows.ItemRowCommonProps = item4._itemData.commonProps;
            var explosionRange: Float = cast(commonProps.explosionRange, Float);
            if (this.item.hasAffix("BiggerExplosion")) {
                prct = (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct;
            } else {
                prct = cast 1;
            }
            var ratio: Float = super.getIntensityFromDist(e11, explosionRange * cast(prct, Float));
            var item12: tool.InventItem = this.item;
            if (item12._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (item12.kind) {
                    case Weapon(enumParam832):
                        enumParam832;
                    case Active(enumParam833):
                        enumParam833;
                    case Talisman(enumParam834):
                        enumParam834;
                    case BagItem(enumParam835):
                        enumParam835;
                    case __D_Passive:
                        null;
                    case Consumable(enumParam836):
                        enumParam836;
                    case PreciousLoot(enumParam837):
                        enumParam837;
                    case Meta(enumParam838):
                        enumParam838;
                    case Perk(enumParam839):
                        enumParam839;
                    case Skin(enumParam840):
                        enumParam840;
                    case Head(enumParam841):
                        enumParam841;
                    case Aspect(enumParam842):
                        enumParam842;
                    case BossRushStatueUnlock(enumParam843):
                        enumParam843;
                };
                item12._itemData = dataItem3.byId.get(itemKey);
            }
            var propsPower: Dynamic = item12._itemData.props.power;
            var rng: libs.Rand = null;
        var avg: Bool = false;
        if (propsPower == null) {
            propsPower3 = 0.0;
        } else {
            switch (Type.typeof(propsPower)) {
                case TInt, TFloat:
                    propsPower3 = cast(propsPower, Float);
                case TBool:
                    propsPower3 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = propsPower;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            propsPower3 = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            propsPower3 = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            propsPower3 = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                propsPower3 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                propsPower3 = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    propsPower3 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    propsPower3 = 0.0;
            }
        }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, propsPower3 * ratio);
            tool.atk.AttackUtils.hit(atk, e11);
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (item6.kind) {
                    case Weapon(enumParam844):
                        enumParam844;
                    case Active(enumParam845):
                        enumParam845;
                    case Talisman(enumParam846):
                        enumParam846;
                    case BagItem(enumParam847):
                        enumParam847;
                    case __D_Passive:
                        null;
                    case Consumable(enumParam848):
                        enumParam848;
                    case PreciousLoot(enumParam849):
                        enumParam849;
                    case Meta(enumParam850):
                        enumParam850;
                    case Perk(enumParam851):
                        enumParam851;
                    case Skin(enumParam852):
                        enumParam852;
                    case Head(enumParam853):
                        enumParam853;
                    case Aspect(enumParam854):
                        enumParam854;
                    case BossRushStatueUnlock(enumParam855):
                        enumParam855;
                };
                item6._itemData = dataItem4.byId.get(itemKey);
            }
            atk.breachBonus = cast(item6._itemData.props.bonus, Float);
            if (atk.isSuccess()) {
                e11.bump(0.1 * (e11 == null ? this.dir : (((e11.cx : Float) + e11.xr) * 24.0 < ((this.cx : Float) + this.xr : Float) * 24.0 ? -1 : 1)) * ratio, ratio * -0.05, null);
            }
        }
        var item13: tool.InventItem = this.item;
        if (item13._itemData == null) {
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item13.kind) {
                case Weapon(enumParam856):
                    enumParam856;
                case Active(enumParam857):
                    enumParam857;
                case Talisman(enumParam858):
                    enumParam858;
                case BagItem(enumParam859):
                    enumParam859;
                case __D_Passive:
                    null;
                case Consumable(enumParam860):
                    enumParam860;
                case PreciousLoot(enumParam861):
                    enumParam861;
                case Meta(enumParam862):
                    enumParam862;
                case Perk(enumParam863):
                    enumParam863;
                case Skin(enumParam864):
                    enumParam864;
                case Head(enumParam865):
                    enumParam865;
                case Aspect(enumParam866):
                    enumParam866;
                case BossRushStatueUnlock(enumParam867):
                    enumParam867;
            };
            item13._itemData = dataItem5.byId.get(itemKey);
        }
        var value5: Float = cast(item13._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float);
        var item14: tool.InventItem = this.item;
        if (item14._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item14.kind) {
                case Weapon(enumParam868):
                    enumParam868;
                case Active(enumParam869):
                    enumParam869;
                case Talisman(enumParam870):
                    enumParam870;
                case BagItem(enumParam871):
                    enumParam871;
                case __D_Passive:
                    null;
                case Consumable(enumParam872):
                    enumParam872;
                case PreciousLoot(enumParam873):
                    enumParam873;
                case Meta(enumParam874):
                    enumParam874;
                case Perk(enumParam875):
                    enumParam875;
                case Skin(enumParam876):
                    enumParam876;
                case Head(enumParam877):
                    enumParam877;
                case Aspect(enumParam878):
                    enumParam878;
                case BossRushStatueUnlock(enumParam879):
                    enumParam879;
            };
            item14._itemData = dataItem6.byId.get(itemKey);
        }
        var propsPower2: Dynamic = item14._itemData.props.power;
        var rng: libs.Rand = null;
        var avg: Bool = false;
        if (propsPower2 == null) {
            propsPower4 = 0.0;
        } else {
            switch (Type.typeof(propsPower2)) {
                case TInt, TFloat:
                    propsPower4 = cast(propsPower2, Float);
                case TBool:
                    propsPower4 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = propsPower2;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            propsPower4 = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            propsPower4 = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            propsPower4 = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                propsPower4 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                propsPower4 = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    propsPower4 = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
                default:
                    propsPower4 = 0.0;
            }
        }
        if (!(0.0 >= propsPower4) && this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var n: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visBit: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if ((genBit != null ? infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0 : (n != null ? infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0 : (metaBit != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0 : (visBit != null ? infosFlagsProps.visualFlags & 1 << cast(visBit, Int) != 0 : true)))))) {
                for (listCurrentQuadElement in this._level.listCurrentQuadElements) {
                    if (listCurrentQuadElement == null) {
                        value3 = 99999.0;
                    } else {
                        if (listCurrentQuadElement == null) {
                            value4 = 99999.0;
                        } else {
                            var k: Float = 0.020833333333333332;
                            var value6: Float = ((this.cx : Float) + this.xr : Float) - ((listCurrentQuadElement.cx : Float) + listCurrentQuadElement.xr);
                            var value7: Float = (((this.cy : Float) + this.yr : Float) - k * this.hei : Float) - (((listCurrentQuadElement.cy : Float) + listCurrentQuadElement.yr : Float) - k * listCurrentQuadElement.hei);
                            value4 = value6 * value6 + value7 * value7;
                        }
                        value3 = Math.sqrt(value4);
                    }
                    if (value3 < value5) {
                        var value8: Float = propsPower4 * super.getIntensityFromDist(listCurrentQuadElement, value5);
                        if (value8 <= 0.0) {
                            continue;
                        }
                        var is2: Bool = true;
                        if (this.parent != null) {
                            is2 = Std.is(this.parent, en.Hero);
                        }
                        if (is2) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, value8, null, listCurrentQuadElement);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, value8, null, listCurrentQuadElement);
                        }
                    }
                }
            }
        }
        var item15: tool.InventItem = this.item;
        if (item15._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item15.kind) {
                case Weapon(enumParam880):
                    enumParam880;
                case Active(enumParam881):
                    enumParam881;
                case Talisman(enumParam882):
                    enumParam882;
                case BagItem(enumParam883):
                    enumParam883;
                case __D_Passive:
                    null;
                case Consumable(enumParam884):
                    enumParam884;
                case PreciousLoot(enumParam885):
                    enumParam885;
                case Meta(enumParam886):
                    enumParam886;
                case Perk(enumParam887):
                    enumParam887;
                case Skin(enumParam888):
                    enumParam888;
                case Head(enumParam889):
                    enumParam889;
                case Aspect(enumParam890):
                    enumParam890;
                case BossRushStatueUnlock(enumParam891):
                    enumParam891;
            };
            item15._itemData = dataItem7.byId.get(itemKey);
        }
        var throwPow: Null<Float> = item15._itemData.props.bump;
        var item16: tool.InventItem = this.item;
        if (item16._itemData == null) {
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item16.kind) {
                case Weapon(enumParam892):
                    enumParam892;
                case Active(enumParam893):
                    enumParam893;
                case Talisman(enumParam894):
                    enumParam894;
                case BagItem(enumParam895):
                    enumParam895;
                case __D_Passive:
                    null;
                case Consumable(enumParam896):
                    enumParam896;
                case PreciousLoot(enumParam897):
                    enumParam897;
                case Meta(enumParam898):
                    enumParam898;
                case Perk(enumParam899):
                    enumParam899;
                case Skin(enumParam900):
                    enumParam900;
                case Head(enumParam901):
                    enumParam901;
                case Aspect(enumParam902):
                    enumParam902;
                case BossRushStatueUnlock(enumParam903):
                    enumParam903;
            };
            item16._itemData = dataItem8.byId.get(itemKey);
        }
        for (i in 0...item16._itemData.props.count) {
            var downcast: en.Hero = Std.downcast(this.parent, en.Hero);
            var item17: tool.InventItem = this.item;
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (item7.kind) {
                    case Weapon(enumParam904):
                        enumParam904;
                    case Active(enumParam905):
                        enumParam905;
                    case Talisman(enumParam906):
                        enumParam906;
                    case BagItem(enumParam907):
                        enumParam907;
                    case __D_Passive:
                        null;
                    case Consumable(enumParam908):
                        enumParam908;
                    case PreciousLoot(enumParam909):
                        enumParam909;
                    case Meta(enumParam910):
                        enumParam910;
                    case Perk(enumParam911):
                        enumParam911;
                    case Skin(enumParam912):
                        enumParam912;
                    case Head(enumParam913):
                        enumParam913;
                    case Aspect(enumParam914):
                        enumParam914;
                    case BossRushStatueUnlock(enumParam915):
                        enumParam915;
                };
                item7._itemData = dataItem9.byId.get(itemKey);
            }
            var propsCastTime: Null<Float> = item7._itemData.props.castTime;
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (item8.kind) {
                    case Weapon(enumParam916):
                        enumParam916;
                    case Active(enumParam917):
                        enumParam917;
                    case Talisman(enumParam918):
                        enumParam918;
                    case BagItem(enumParam919):
                        enumParam919;
                    case __D_Passive:
                        null;
                    case Consumable(enumParam920):
                        enumParam920;
                    case PreciousLoot(enumParam921):
                        enumParam921;
                    case Meta(enumParam922):
                        enumParam922;
                    case Perk(enumParam923):
                        enumParam923;
                    case Skin(enumParam924):
                        enumParam924;
                    case Head(enumParam925):
                        enumParam925;
                    case Aspect(enumParam926):
                        enumParam926;
                    case BossRushStatueUnlock(enumParam927):
                        enumParam927;
                };
                item8._itemData = dataItem10.byId.get(itemKey);
            }
            var value9: Float = cast(item8._itemData.props.duration, Float) * i;
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (item9.kind) {
                    case Weapon(enumParam928):
                        enumParam928;
                    case Active(enumParam929):
                        enumParam929;
                    case Talisman(enumParam930):
                        enumParam930;
                    case BagItem(enumParam931):
                        enumParam931;
                    case __D_Passive:
                        null;
                    case Consumable(enumParam932):
                        enumParam932;
                    case PreciousLoot(enumParam933):
                        enumParam933;
                    case Meta(enumParam934):
                        enumParam934;
                    case Perk(enumParam935):
                        enumParam935;
                    case Skin(enumParam936):
                        enumParam936;
                    case Head(enumParam937):
                        enumParam937;
                    case Aspect(enumParam938):
                        enumParam938;
                    case BossRushStatueUnlock(enumParam939):
                        enumParam939;
                };
                item9._itemData = dataItem11.byId.get(itemKey);
            }
            var propsCastTime2: Float = cast(propsCastTime, Float);
            var e1: en.gr.ClusterBombSub = new en.gr.ClusterBombSub(downcast, item17, propsCastTime2 + value9 / ((cast(item9._itemData.props.count, Int) : Int) - 1));
            e1.init();
            e1.setPosPixel(((this.cx : Float) + this.xr : Float) * 24.0, ((this.cy : Float) + this.yr) * 24.0 - 1.0);
            var throwPow2: Float = cast(throwPow, Float);
            var throwPow3: Float = cast(throwPow, Float);
            var value10: Float = i;
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                switch (item10.kind) {
                    case Weapon(enumParam940):
                        enumParam = enumParam940;
                    case Active(enumParam941):
                        enumParam = enumParam941;
                    case Talisman(enumParam942):
                        enumParam = enumParam942;
                    case BagItem(enumParam943):
                        enumParam = enumParam943;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam944):
                        enumParam = enumParam944;
                    case PreciousLoot(enumParam945):
                        enumParam = enumParam945;
                    case Meta(enumParam946):
                        enumParam = enumParam946;
                    case Perk(enumParam947):
                        enumParam = enumParam947;
                    case Skin(enumParam948):
                        enumParam = enumParam948;
                    case Head(enumParam949):
                        enumParam = enumParam949;
                    case Aspect(enumParam950):
                        enumParam = enumParam950;
                    case BossRushStatueUnlock(enumParam951):
                        enumParam = enumParam951;
                }
                byId = dataItem12.byId;
                item10._itemData = dataItem12.byId.get(enumParam);
            }
            props = item10._itemData.props;
            count = props.count;
            e1.throwFree(-throwPow2 * 0.5 + throwPow3 * value10 / ((cast(props.count, Int) : Int) - 1) + Math.random() * 0.1 * (Std.random(2) * 2 - 1), -(0.4 + Math.random() * 0.29999999999999993));
            item11 = this.item;
            if (this.item.hasAffix("Echo")) {
                e1.onExplode = () -> {
        var parent: en.Hero = (cast this.parent : en.Hero);
        var item2: tool.InventItem = this.item;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item3.kind) {
                case Weapon(enumParam60):
                    enumParam60;
                case Active(enumParam61):
                    enumParam61;
                case Talisman(enumParam62):
                    enumParam62;
                case BagItem(enumParam63):
                    enumParam63;
                case __D_Passive:
                    null;
                case Consumable(enumParam64):
                    enumParam64;
                case PreciousLoot(enumParam65):
                    enumParam65;
                case Meta(enumParam66):
                    enumParam66;
                case Perk(enumParam67):
                    enumParam67;
                case Skin(enumParam68):
                    enumParam68;
                case Head(enumParam69):
                    enumParam69;
                case Aspect(enumParam70):
                    enumParam70;
                case BossRushStatueUnlock(enumParam71):
                    enumParam71;
            };
            item3._itemData = dataItem.byId.get(itemKey);
        }
        var echoGr: en.gr.ClusterBombSub = new en.gr.ClusterBombSub(parent, item2, cast(item3._itemData.props.duration, Float));
        echoGr.init();
        echoGr.setPosPixel((e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0);
        echoGr.throwFree(0.0, -(0.4 + Math.random() * 0.29999999999999993));
        return;
    };
            }
        }
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 7625956, 48.0, 1.5, 1.5, null);
    }
}

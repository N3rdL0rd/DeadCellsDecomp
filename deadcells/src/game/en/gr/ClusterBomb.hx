// This file has been completely decompiled.
package en.gr;

class ClusterBomb extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.ClusterBomb);
    public static var __eclids: Array<Int> = [26001, 27854, 27931, 38538];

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

    public override function getCLID(): Int {
        return en.gr.ClusterBomb.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.ClusterBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var16: String;
        var var104: Null<Float>;
        var var133: Float;
        var var42: Float;
        var var367: Float;
        var var401: Float;
        var var544: Float;
        var var546: Float;
        var byId9: haxe.ds.StringMap<Dynamic>;
        var props5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var count3: Null<Int>;
        var item11: tool.InventItem;
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var80: tool.Team = this._team;
            e = var80.opponentsIterator.reset(var80);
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
            var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; } = item4._itemData.commonProps;
            var explosionRange2: Float = cast(commonProps2.explosionRange, Float);
            if (this.item.hasAffix("BiggerExplosion")) {
                var104 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
            } else {
                var104 = cast 1;
            }
            var ratio: Float = super.getIntensityFromDist(e11, explosionRange2 * cast(var104, Float));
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
            var133 = 0.0;
        } else {
            switch (Type.typeof(propsPower)) {
                case TInt, TFloat:
                    var133 = cast(propsPower, Float);
                case TBool:
                    var133 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = propsPower;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            var133 = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            var133 = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            var133 = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                var133 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                var133 = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    var133 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    var133 = 0.0;
            }
        }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, var133 * ratio);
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
        var var338: Float = cast(item13._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1) : Null<Float>), Float);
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
            var367 = 0.0;
        } else {
            switch (Type.typeof(propsPower2)) {
                case TInt, TFloat:
                    var367 = cast(propsPower2, Float);
                case TBool:
                    var367 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = propsPower2;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            var367 = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            var367 = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            var367 = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                var367 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                var367 = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    var367 = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
                default:
                    var367 = 0.0;
            }
        }
        if (!(0.0 >= var367) && this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var var54: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visBit: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if ((genBit != null ? infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0 : (var54 != null ? infosFlagsProps.gameplayFlags & 1 << cast(var54, Int) != 0 : (metaBit != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0 : (visBit != null ? infosFlagsProps.visualFlags & 1 << cast(visBit, Int) != 0 : true)))))) {
                for (var7 in this._level.listCurrentQuadElements) {
                    if (var7 == null) {
                        var544 = 99999.0;
                    } else {
                        if (var7 == null) {
                            var546 = 99999.0;
                        } else {
                            var k: Float = 0.020833333333333332;
                            var var556: Float = ((this.cx : Float) + this.xr : Float) - ((var7.cx : Float) + var7.xr);
                            var var569: Float = (((this.cy : Float) + this.yr : Float) - k * this.hei : Float) - (((var7.cy : Float) + var7.yr : Float) - k * var7.hei);
                            var546 = var556 * var556 + var569 * var569;
                        }
                        var544 = Math.sqrt(var546);
                    }
                    if (var544 < var338) {
                        var var575: Float = var367 * super.getIntensityFromDist(var7, var338);
                        if (var575 <= 0.0) {
                            continue;
                        }
                        var var577: Bool = true;
                        if (this.parent != null) {
                            var577 = Std.is(this.parent, en.Hero);
                        }
                        if (var577) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var575, null, var7);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var575, null, var7);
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
            var var67: en.Hero = Std.downcast(this.parent, en.Hero);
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
            var var689: Float = cast(item8._itemData.props.duration, Float) * i;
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
            var var711: Float = cast(propsCastTime, Float);
            var e1: en.gr.ClusterBombSub = new en.gr.ClusterBombSub(var67, item17, var711 + var689 / ((cast(item9._itemData.props.count, Int) : Int) - 1));
            e1.init();
            e1.setPosPixel(((this.cx : Float) + this.xr : Float) * 24.0, ((this.cy : Float) + this.yr) * 24.0 - 1.0);
            var var734: Float = cast(throwPow, Float);
            var var738: Float = cast(throwPow, Float);
            var var739: Float = i;
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                switch (item10.kind) {
                    case Weapon(enumParam940):
                        var16 = enumParam940;
                    case Active(enumParam941):
                        var16 = enumParam941;
                    case Talisman(enumParam942):
                        var16 = enumParam942;
                    case BagItem(enumParam943):
                        var16 = enumParam943;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam944):
                        var16 = enumParam944;
                    case PreciousLoot(enumParam945):
                        var16 = enumParam945;
                    case Meta(enumParam946):
                        var16 = enumParam946;
                    case Perk(enumParam947):
                        var16 = enumParam947;
                    case Skin(enumParam948):
                        var16 = enumParam948;
                    case Head(enumParam949):
                        var16 = enumParam949;
                    case Aspect(enumParam950):
                        var16 = enumParam950;
                    case BossRushStatueUnlock(enumParam951):
                        var16 = enumParam951;
                }
                byId9 = dataItem12.byId;
                item10._itemData = dataItem12.byId.get(var16);
            }
            props5 = item10._itemData.props;
            count3 = props5.count;
            e1.throwFree(-var734 * 0.5 + var738 * var739 / ((cast(props5.count, Int) : Int) - 1) + Math.random() * 0.1 * (Std.random(2) * 2 - 1), -(0.4 + Math.random() * 0.29999999999999993));
            item11 = this.item;
            if (this.item.hasAffix("Echo")) {
                e1.onExplode = () -> {
        var parent2: en.Hero = (cast this.parent : en.Hero);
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
        var echoGr: en.gr.ClusterBombSub = new en.gr.ClusterBombSub(parent2, item2, cast(item3._itemData.props.duration, Float));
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

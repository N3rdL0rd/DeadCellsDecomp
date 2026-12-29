// This file has been completely decompiled.
package en.gr;

import level.LevelMap;
import libs.misc.Bresenham;
import tool.Cooldown.Weapon;
import en.Active;
class Ice extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.Ice);
    public static var __eclids: Array<Int> = [31958, 27854, 27931, 38538];

    public var prevDir: Int;

    public function new(h: en.Hero, i: tool.InventItem) {
        this.prevDir = 0;
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_ice.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "IceBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.sparkBomb((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 10810879, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getCLID(): Int {
        return en.gr.Ice.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.Ice.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var228: Float;
        var var55: Float;
        var var471: Float;
        var var651: Float;
        var var653: Float;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item3.kind) {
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
            item3._itemData = dataItem2.byId.get(itemKey);
        }
        th.filterByGrenadeDistance(cast(item3._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1) : Null<Float>), Float), null);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item6.kind) {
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
            item6._itemData = dataItem3.byId.get(itemKey);
        }
        Bresenham.iterateDisc(cx2, cy2, Std.int(cast(item6._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1) : Null<Float>), Float)), function(x: Int, y: Int) {
        if (((this._level == null ? null : this._level.map).hasColl(x, y + 1) ? !((this._level == null ? null : this._level.map).hasColl(x, y)) : false) && this.sightCheckCase(x, y, (null : Null<Int>))) {
            var var63: pr.Level = this._level;
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (arg0Item.kind) {
                    case Weapon(enumParam81):
                        enumParam81;
                    case Active(enumParam82):
                        enumParam82;
                    case Talisman(enumParam83):
                        enumParam83;
                    case BagItem(enumParam84):
                        enumParam84;
                    case __D_Passive:
                        null;
                    case Consumable(enumParam85):
                        enumParam85;
                    case PreciousLoot(enumParam86):
                        enumParam86;
                    case Meta(enumParam87):
                        enumParam87;
                    case Perk(enumParam88):
                        enumParam88;
                    case Skin(enumParam89):
                        enumParam89;
                    case Head(enumParam90):
                        enumParam90;
                    case Aspect(enumParam91):
                        enumParam91;
                    case BossRushStatueUnlock(enumParam92):
                        enumParam92;
                };
                arg0Item._itemData = dataItem.byId.get(itemKey);
            }
            var63.addTickAreaAffectS(x, y, 92, cast(arg0Item._itemData.props.duration, Float), 0.0);
        }
    });
        var var31: Array<Entity> = ([] : Array<Entity>);
        for (var36 in th.currents) {
            if (!var36.out) {
                var31.push(var36.e);
            }
        }
        for (e in var31) {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (item7.kind) {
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
                item7._itemData = dataItem4.byId.get(itemKey);
            }
            var ratio: Float = super.getIntensityFromDist(e, cast(item7._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1), Float));
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (item8.kind) {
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
                item8._itemData = dataItem5.byId.get(itemKey);
            }
            var propsPower: Dynamic = item8._itemData.props.power;
            var rng: libs.Rand = null;
        var avg: Bool = false;
        if (propsPower == null) {
            var228 = 0.0;
        } else {
            switch (Type.typeof(propsPower)) {
                case TInt, TFloat:
                    var228 = cast(propsPower, Float);
                case TBool:
                    var228 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = propsPower;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            var228 = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            var228 = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            var228 = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                var228 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                var228 = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    var228 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    var228 = 0.0;
            }
        }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, var228 * ratio);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var itemKey: String = switch (item5.kind) {
                        case Weapon(enumParam940):
                            enumParam940;
                        case Active(enumParam941):
                            enumParam941;
                        case Talisman(enumParam942):
                            enumParam942;
                        case BagItem(enumParam943):
                            enumParam943;
                        case __D_Passive:
                            null;
                        case Consumable(enumParam944):
                            enumParam944;
                        case PreciousLoot(enumParam945):
                            enumParam945;
                        case Meta(enumParam946):
                            enumParam946;
                        case Perk(enumParam947):
                            enumParam947;
                        case Skin(enumParam948):
                            enumParam948;
                        case Head(enumParam949):
                            enumParam949;
                        case Aspect(enumParam950):
                            enumParam950;
                        case BossRushStatueUnlock(enumParam951):
                            enumParam951;
                    };
                    item5._itemData = dataItem6.byId.get(itemKey);
                }
                e.setAffectS(23, cast(item5._itemData.props.duration, Float) * e.getDiminishingFactor(16, 3, 30, null));
                if (e.hasGravity) {
                    e.bump(0.5 * (e == null ? this.dir : (((e.cx : Float) + e.xr) * 24.0 < ((this.cx : Float) + this.xr : Float) * 24.0 ? -1 : 1)) * ratio, ratio * -0.5, null);
                }
            }
        }
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item9.kind) {
                case Weapon(enumParam952):
                    enumParam952;
                case Active(enumParam953):
                    enumParam953;
                case Talisman(enumParam954):
                    enumParam954;
                case BagItem(enumParam955):
                    enumParam955;
                case __D_Passive:
                    null;
                case Consumable(enumParam956):
                    enumParam956;
                case PreciousLoot(enumParam957):
                    enumParam957;
                case Meta(enumParam958):
                    enumParam958;
                case Perk(enumParam959):
                    enumParam959;
                case Skin(enumParam960):
                    enumParam960;
                case Head(enumParam961):
                    enumParam961;
                case Aspect(enumParam962):
                    enumParam962;
                case BossRushStatueUnlock(enumParam963):
                    enumParam963;
            };
            item9._itemData = dataItem7.byId.get(itemKey);
        }
        var var442: Float = cast(item9._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1) : Null<Float>), Float);
        var item10: tool.InventItem = this.item;
        if (item10._itemData == null) {
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item10.kind) {
                case Weapon(enumParam964):
                    enumParam964;
                case Active(enumParam965):
                    enumParam965;
                case Talisman(enumParam966):
                    enumParam966;
                case BagItem(enumParam967):
                    enumParam967;
                case __D_Passive:
                    null;
                case Consumable(enumParam968):
                    enumParam968;
                case PreciousLoot(enumParam969):
                    enumParam969;
                case Meta(enumParam970):
                    enumParam970;
                case Perk(enumParam971):
                    enumParam971;
                case Skin(enumParam972):
                    enumParam972;
                case Head(enumParam973):
                    enumParam973;
                case Aspect(enumParam974):
                    enumParam974;
                case BossRushStatueUnlock(enumParam975):
                    enumParam975;
            };
            item10._itemData = dataItem8.byId.get(itemKey);
        }
        var propsPower2: Dynamic = item10._itemData.props.power;
        var rng: libs.Rand = null;
        var avg: Bool = false;
        if (propsPower2 == null) {
            var471 = 0.0;
        } else {
            switch (Type.typeof(propsPower2)) {
                case TInt, TFloat:
                    var471 = cast(propsPower2, Float);
                case TBool:
                    var471 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = propsPower2;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            var471 = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            var471 = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            var471 = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                var471 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                var471 = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    var471 = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
                default:
                    var471 = 0.0;
            }
        }
        if (!(0.0 >= var471) && this._level != null) {
                        var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var var69: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visBit: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if ((genBit != null ? infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0 : (var69 != null ? infosFlagsProps.gameplayFlags & 1 << cast(var69, Int) != 0 : (metaBit != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0 : (visBit != null ? infosFlagsProps.visualFlags & 1 << cast(visBit, Int) != 0 : true)))))) {
                for (var647 in this._level.listCurrentQuadElements) {
                    if (var647 == null) {
                        var651 = 99999.0;
                    } else {
                        if (var647 == null) {
                            var653 = 99999.0;
                        } else {
                            var k: Float = 0.020833333333333332;
                            var var663: Float = ((this.cx : Float) + this.xr : Float) - ((var647.cx : Float) + var647.xr);
                            var var676: Float = (((this.cy : Float) + this.yr : Float) - k * this.hei : Float) - (((var647.cy : Float) + var647.yr : Float) - k * var647.hei);
                            var653 = var663 * var663 + var676 * var676;
                        }
                        var651 = Math.sqrt(var653);
                    }
                    if (var651 < var442) {
                        var var682: Float = var471 * super.getIntensityFromDist(var647, var442);
                        if (var682 <= 0.0) {
                            continue;
                        }
                        var var684: Bool = true;
                        if (this.parent != null) {
                            var684 = Std.is(this.parent, en.Hero);
                        }
                        if (var684) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var682, null, var647);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var682, null, var647);
                        }
                    }
                }
            }
        }
        var var693: pr.Level = this._level;
        var var697: Float = (this.cx + this.xr) * 24.0;
        var var709: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item11: tool.InventItem = this.item;
        if (item11._itemData == null) {
            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item11.kind) {
                case Weapon(enumParam976):
                    enumParam976;
                case Active(enumParam977):
                    enumParam977;
                case Talisman(enumParam978):
                    enumParam978;
                case BagItem(enumParam979):
                    enumParam979;
                case __D_Passive:
                    null;
                case Consumable(enumParam980):
                    enumParam980;
                case PreciousLoot(enumParam981):
                    enumParam981;
                case Meta(enumParam982):
                    enumParam982;
                case Perk(enumParam983):
                    enumParam983;
                case Skin(enumParam984):
                    enumParam984;
                case Head(enumParam985):
                    enumParam985;
                case Aspect(enumParam986):
                    enumParam986;
                case BossRushStatueUnlock(enumParam987):
                    enumParam987;
            };
            item11._itemData = dataItem9.byId.get(itemKey);
        }
        FlashLight.create(var693, var697, var709, 7625956, cast(item11._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1) : Null<Float>), Float) * 24.0 * 1.3, 2.5, 1.5, null);
        var fx2: Fx = this._level.fx;
        var var762: Float = (this.cx + this.xr) * 24.0;
        var var774: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item12: tool.InventItem = this.item;
        if (item12._itemData == null) {
            var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item12.kind) {
                case Weapon(enumParam988):
                    enumParam988;
                case Active(enumParam989):
                    enumParam989;
                case Talisman(enumParam990):
                    enumParam990;
                case BagItem(enumParam991):
                    enumParam991;
                case __D_Passive:
                    null;
                case Consumable(enumParam992):
                    enumParam992;
                case PreciousLoot(enumParam993):
                    enumParam993;
                case Meta(enumParam994):
                    enumParam994;
                case Perk(enumParam995):
                    enumParam995;
                case Skin(enumParam996):
                    enumParam996;
                case Head(enumParam997):
                    enumParam997;
                case Aspect(enumParam998):
                    enumParam998;
                case BossRushStatueUnlock(enumParam999):
                    enumParam999;
            };
            item12._itemData = dataItem10.byId.get(itemKey);
        }
        fx2.frostNova(var762, var774, cast(item12._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1) : Null<Float>), Float) * 24.0, null);
        var fx3: Fx = this._level.fx;
        var var823: Float = (this.cx + this.xr) * 24.0;
        var var835: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item13: tool.InventItem = this.item;
        if (item13._itemData == null) {
            var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item13.kind) {
                case Weapon(enumParam1000):
                    enumParam1000;
                case Active(enumParam1001):
                    enumParam1001;
                case Talisman(enumParam1002):
                    enumParam1002;
                case BagItem(enumParam1003):
                    enumParam1003;
                case __D_Passive:
                    null;
                case Consumable(enumParam1004):
                    enumParam1004;
                case PreciousLoot(enumParam1005):
                    enumParam1005;
                case Meta(enumParam1006):
                    enumParam1006;
                case Perk(enumParam1007):
                    enumParam1007;
                case Skin(enumParam1008):
                    enumParam1008;
                case Head(enumParam1009):
                    enumParam1009;
                case Aspect(enumParam1010):
                    enumParam1010;
                case BossRushStatueUnlock(enumParam1011):
                    enumParam1011;
            };
            item13._itemData = dataItem11.byId.get(itemKey);
        }
        fx3.deflagration(var823, var835, cast(item13._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1) : Null<Float>), Float) * 24.0, 300543, 4871097);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}

// This file has been completely decompiled.
package en.gr;

import level.LevelMap;
import libs.misc.Bresenham;
import tool.Cooldown.Weapon;
import en.Active;
class FireBomb extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.FireBomb);
    public static var __eclids: Array<Int> = [56335, 27854, 27931, 38538];

    public var prevDir: Int;

    public function new(h: en.Hero, i: tool.InventItem) {
        this.prevDir = 0;
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_fire.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "fireBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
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
            this._level.fx.tailLine(this, 16593201, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getCLID(): Int {
        return en.gr.FireBomb.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.FireBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var306: Float;
        var var62: Float;
        var var469: Float;
        var var471: Float;
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item3.kind) {
                case Weapon(enumParam661):
                    enumParam661;
                case Active(enumParam662):
                    enumParam662;
                case Talisman(enumParam663):
                    enumParam663;
                case BagItem(enumParam664):
                    enumParam664;
                case __D_Passive:
                    null;
                case Consumable(enumParam665):
                    enumParam665;
                case PreciousLoot(enumParam666):
                    enumParam666;
                case Meta(enumParam667):
                    enumParam667;
                case Perk(enumParam668):
                    enumParam668;
                case Skin(enumParam669):
                    enumParam669;
                case Head(enumParam670):
                    enumParam670;
                case Aspect(enumParam671):
                    enumParam671;
                case BossRushStatueUnlock(enumParam672):
                    enumParam672;
            };
            item3._itemData = dataItem4.byId.get(itemKey);
        }
        Bresenham.iterateDisc(cx2, cy2, Std.int(cast(item3._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1) : Null<Float>), Float)), function(x: Int, y: Int) {
        if (((this._level == null ? null : this._level.map).hasColl(x, y + 1) ? !((this._level == null ? null : this._level.map).hasColl(x, y)) : false) && this.sightCheckCase(x, y, (null : Null<Int>))) {
            var var74: pr.Level = this._level;
            var var76: Float = 0.8 + Math.random() * 0.3999999999999999;
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (arg0Item.kind) {
                    case Weapon(enumParam154):
                        enumParam154;
                    case Active(enumParam155):
                        enumParam155;
                    case Talisman(enumParam156):
                        enumParam156;
                    case BagItem(enumParam157):
                        enumParam157;
                    case __D_Passive:
                        null;
                    case Consumable(enumParam158):
                        enumParam158;
                    case PreciousLoot(enumParam159):
                        enumParam159;
                    case Meta(enumParam160):
                        enumParam160;
                    case Perk(enumParam161):
                        enumParam161;
                    case Skin(enumParam162):
                        enumParam162;
                    case Head(enumParam163):
                        enumParam163;
                    case Aspect(enumParam164):
                        enumParam164;
                    case BossRushStatueUnlock(enumParam165):
                        enumParam165;
                };
                arg0Item._itemData = dataItem.byId.get(itemKey);
            }
            var var93: Float = var76 * cast(arg0Item._itemData.props.aoeDuration, Float);
            var arg0Item2: tool.InventItem = this.item;
            if (arg0Item2._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (arg0Item2.kind) {
                    case Weapon(enumParam166):
                        enumParam166;
                    case Active(enumParam167):
                        enumParam167;
                    case Talisman(enumParam168):
                        enumParam168;
                    case BagItem(enumParam169):
                        enumParam169;
                    case __D_Passive:
                        null;
                    case Consumable(enumParam170):
                        enumParam170;
                    case PreciousLoot(enumParam171):
                        enumParam171;
                    case Meta(enumParam172):
                        enumParam172;
                    case Perk(enumParam173):
                        enumParam173;
                    case Skin(enumParam174):
                        enumParam174;
                    case Head(enumParam175):
                        enumParam175;
                    case Aspect(enumParam176):
                        enumParam176;
                    case BossRushStatueUnlock(enumParam177):
                        enumParam177;
                };
                arg0Item2._itemData = dataItem2.byId.get(itemKey);
            }
            var propsDuration: Null<Float> = arg0Item2._itemData.props.duration;
            var arg0Item3: tool.InventItem = this.item;
            if (arg0Item3._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (arg0Item3.kind) {
                    case Weapon(enumParam178):
                        enumParam178;
                    case Active(enumParam179):
                        enumParam179;
                    case Talisman(enumParam180):
                        enumParam180;
                    case BagItem(enumParam181):
                        enumParam181;
                    case __D_Passive:
                        null;
                    case Consumable(enumParam182):
                        enumParam182;
                    case PreciousLoot(enumParam183):
                        enumParam183;
                    case Meta(enumParam184):
                        enumParam184;
                    case Perk(enumParam185):
                        enumParam185;
                    case Skin(enumParam186):
                        enumParam186;
                    case Head(enumParam187):
                        enumParam187;
                    case Aspect(enumParam188):
                        enumParam188;
                    case BossRushStatueUnlock(enumParam189):
                        enumParam189;
                };
                arg0Item3._itemData = dataItem3.byId.get(itemKey);
            }
            var74.addAreaAffectS(x, y, var93, 88, cast(propsDuration, Float), Const.scaleHeroValueToTier(arg0Item3._itemData.props.dps, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
        }
    });
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        var item7: tool.InventItem = this.item;
        if (item7._itemData == null) {
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item7.kind) {
                case Weapon(enumParam673):
                    enumParam673;
                case Active(enumParam674):
                    enumParam674;
                case Talisman(enumParam675):
                    enumParam675;
                case BagItem(enumParam676):
                    enumParam676;
                case __D_Passive:
                    null;
                case Consumable(enumParam677):
                    enumParam677;
                case PreciousLoot(enumParam678):
                    enumParam678;
                case Meta(enumParam679):
                    enumParam679;
                case Perk(enumParam680):
                    enumParam680;
                case Skin(enumParam681):
                    enumParam681;
                case Head(enumParam682):
                    enumParam682;
                case Aspect(enumParam683):
                    enumParam683;
                case BossRushStatueUnlock(enumParam684):
                    enumParam684;
            };
            item7._itemData = dataItem5.byId.get(itemKey);
        }
        th.filterByGrenadeDistance(cast(item7._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1) : Null<Float>), Float), null);
        var var32: Array<Entity> = ([] : Array<Entity>);
        for (var37 in th.currents) {
            if (!var37.out) {
                var32.push(var37.e);
            }
        }
        for (e in var32) {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var itemKey: String = switch (item8.kind) {
                    case Weapon(enumParam685):
                        enumParam685;
                    case Active(enumParam686):
                        enumParam686;
                    case Talisman(enumParam687):
                        enumParam687;
                    case BagItem(enumParam688):
                        enumParam688;
                    case __D_Passive:
                        null;
                    case Consumable(enumParam689):
                        enumParam689;
                    case PreciousLoot(enumParam690):
                        enumParam690;
                    case Meta(enumParam691):
                        enumParam691;
                    case Perk(enumParam692):
                        enumParam692;
                    case Skin(enumParam693):
                        enumParam693;
                    case Head(enumParam694):
                        enumParam694;
                    case Aspect(enumParam695):
                        enumParam695;
                    case BossRushStatueUnlock(enumParam696):
                        enumParam696;
                };
                item8._itemData = dataItem6.byId.get(itemKey);
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, item8._itemData.props.power);
            tool.atk.AttackUtils.hit(a, e);
            if (a.isSuccess()) {
                var parent2: en.Hero = (cast this.parent : en.Hero);
                var item4: tool.InventItem = this.item;
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var itemKey: String = switch (item5.kind) {
                        case Weapon(enumParam697):
                            enumParam697;
                        case Active(enumParam698):
                            enumParam698;
                        case Talisman(enumParam699):
                            enumParam699;
                        case BagItem(enumParam700):
                            enumParam700;
                        case __D_Passive:
                            null;
                        case Consumable(enumParam701):
                            enumParam701;
                        case PreciousLoot(enumParam702):
                            enumParam702;
                        case Meta(enumParam703):
                            enumParam703;
                        case Perk(enumParam704):
                            enumParam704;
                        case Skin(enumParam705):
                            enumParam705;
                        case Head(enumParam706):
                            enumParam706;
                        case Aspect(enumParam707):
                            enumParam707;
                        case BossRushStatueUnlock(enumParam708):
                            enumParam708;
                    };
                    item5._itemData = dataItem7.byId.get(itemKey);
                }
                var dotDmg: Float = parent2.getDoTValue(item4, item5._itemData.props.dps, e, null);
                var item6: tool.InventItem = this.item;
                if (item6._itemData == null) {
                    var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var itemKey: String = switch (item6.kind) {
                        case Weapon(enumParam709):
                            enumParam709;
                        case Active(enumParam710):
                            enumParam710;
                        case Talisman(enumParam711):
                            enumParam711;
                        case BagItem(enumParam712):
                            enumParam712;
                        case __D_Passive:
                            null;
                        case Consumable(enumParam713):
                            enumParam713;
                        case PreciousLoot(enumParam714):
                            enumParam714;
                        case Meta(enumParam715):
                            enumParam715;
                        case Perk(enumParam716):
                            enumParam716;
                        case Skin(enumParam717):
                            enumParam717;
                        case Head(enumParam718):
                            enumParam718;
                        case Aspect(enumParam719):
                            enumParam719;
                        case BossRushStatueUnlock(enumParam720):
                            enumParam720;
                    };
                    item6._itemData = dataItem8.byId.get(itemKey);
                }
                e.setAffectS(88, cast(item6._itemData.props.duration, Float), dotDmg, null);
            }
        }
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item9.kind) {
                case Weapon(enumParam721):
                    enumParam721;
                case Active(enumParam722):
                    enumParam722;
                case Talisman(enumParam723):
                    enumParam723;
                case BagItem(enumParam724):
                    enumParam724;
                case __D_Passive:
                    null;
                case Consumable(enumParam725):
                    enumParam725;
                case PreciousLoot(enumParam726):
                    enumParam726;
                case Meta(enumParam727):
                    enumParam727;
                case Perk(enumParam728):
                    enumParam728;
                case Skin(enumParam729):
                    enumParam729;
                case Head(enumParam730):
                    enumParam730;
                case Aspect(enumParam731):
                    enumParam731;
                case BossRushStatueUnlock(enumParam732):
                    enumParam732;
            };
            item9._itemData = dataItem9.byId.get(itemKey);
        }
        var var279: Float = cast(item9._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1) : Null<Float>), Float);
        var item10: tool.InventItem = this.item;
        if (item10._itemData == null) {
            var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item10.kind) {
                case Weapon(enumParam733):
                    enumParam733;
                case Active(enumParam734):
                    enumParam734;
                case Talisman(enumParam735):
                    enumParam735;
                case BagItem(enumParam736):
                    enumParam736;
                case __D_Passive:
                    null;
                case Consumable(enumParam737):
                    enumParam737;
                case PreciousLoot(enumParam738):
                    enumParam738;
                case Meta(enumParam739):
                    enumParam739;
                case Perk(enumParam740):
                    enumParam740;
                case Skin(enumParam741):
                    enumParam741;
                case Head(enumParam742):
                    enumParam742;
                case Aspect(enumParam743):
                    enumParam743;
                case BossRushStatueUnlock(enumParam744):
                    enumParam744;
            };
            item10._itemData = dataItem10.byId.get(itemKey);
        }
        var propsPower: Dynamic = item10._itemData.props.power;
        var rng: libs.Rand = null;
        var avg: Bool = false;
        if (propsPower == null) {
            var306 = 0.0;
        } else {
            switch (Type.typeof(propsPower)) {
                case TInt, TFloat:
                    var306 = cast(propsPower, Float);
                case TBool:
                    var306 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = propsPower;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            var306 = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            var306 = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            var306 = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                var306 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                var306 = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    var306 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    var306 = 0.0;
            }
        }
        if (!(0.0 >= var306) && this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var var70: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visBit: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if ((genBit != null ? infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0 : (var70 != null ? infosFlagsProps.gameplayFlags & 1 << cast(var70, Int) != 0 : (metaBit != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0 : (visBit != null ? infosFlagsProps.visualFlags & 1 << cast(visBit, Int) != 0 : true)))))) {
                for (var465 in this._level.listCurrentQuadElements) {
                    if (var465 == null) {
                        var469 = 99999.0;
                    } else {
                        if (var465 == null) {
                            var471 = 99999.0;
                        } else {
                            var k: Float = 0.020833333333333332;
                            var var481: Float = this.cx + this.xr - (var465.cx + var465.xr);
                            var var494: Float = this.cy + this.yr - k * this.hei - (var465.cy + var465.yr - k * var465.hei);
                            var471 = var481 * var481 + var494 * var494;
                        }
                        var469 = Math.sqrt(var471);
                    }
                    if (var469 < var279) {
                        if (0.0 >= var306) {
                            continue;
                        }
                        var var500: Bool = true;
                        if (this.parent != null) {
                            var500 = Std.is(this.parent, en.Hero);
                        }
                        if (var500) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var306, null, var465);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var306, null, var465);
                        }
                    }
                }
            }
        }
        var fx2: Fx = this._level.fx;
        var var514: Float = (this.cx + this.xr) * 24.0;
        var var526: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item11: tool.InventItem = this.item;
        if (item11._itemData == null) {
            var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item11.kind) {
                case Weapon(enumParam745):
                    enumParam745;
                case Active(enumParam746):
                    enumParam746;
                case Talisman(enumParam747):
                    enumParam747;
                case BagItem(enumParam748):
                    enumParam748;
                case __D_Passive:
                    null;
                case Consumable(enumParam749):
                    enumParam749;
                case PreciousLoot(enumParam750):
                    enumParam750;
                case Meta(enumParam751):
                    enumParam751;
                case Perk(enumParam752):
                    enumParam752;
                case Skin(enumParam753):
                    enumParam753;
                case Head(enumParam754):
                    enumParam754;
                case Aspect(enumParam755):
                    enumParam755;
                case BossRushStatueUnlock(enumParam756):
                    enumParam756;
            };
            item11._itemData = dataItem11.byId.get(itemKey);
        }
        fx2.fireNova(var514, var526, 24.0 * (cast(item11._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1) : Null<Float>), Float)));
        var var571: Null<Float> = 0.2;
        var var82: Null<Float> = 0.1;
        if (var82 == null) {
            var82 = 0.1;
        }
        if (var571 == null) {
            var571 = 0.35;
        }
        this._level.fx.customMask(16291847, cast(var571, Float), 0.04, cast(var82, Float), cast(var82, Float) * 1.5, null);
        var var585: pr.Level = this._level;
        var var589: Float = (this.cx + this.xr) * 24.0;
        var var601: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item12: tool.InventItem = this.item;
        if (item12._itemData == null) {
            var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKey: String = switch (item12.kind) {
                case Weapon(enumParam757):
                    enumParam757;
                case Active(enumParam758):
                    enumParam758;
                case Talisman(enumParam759):
                    enumParam759;
                case BagItem(enumParam760):
                    enumParam760;
                case __D_Passive:
                    null;
                case Consumable(enumParam761):
                    enumParam761;
                case PreciousLoot(enumParam762):
                    enumParam762;
                case Meta(enumParam763):
                    enumParam763;
                case Perk(enumParam764):
                    enumParam764;
                case Skin(enumParam765):
                    enumParam765;
                case Head(enumParam766):
                    enumParam766;
                case Aspect(enumParam767):
                    enumParam767;
                case BossRushStatueUnlock(enumParam768):
                    enumParam768;
            };
            item12._itemData = dataItem12.byId.get(itemKey);
        }
        FlashLight.create(var585, var589, var601, 16711680, 24.0 * (cast(item12._itemData.commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1) : Null<Float>), Float)), 0.8, cast 2, null);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}

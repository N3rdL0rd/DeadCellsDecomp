// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.misc.Bresenham;

class LightningWhip extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootX(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cx + owner2.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5 + (super.isLastCycle() ? -6 : 0);
    }

    public function getNextTarget(prevTargets: Array<Entity>, rangeCase: Float): Entity {
        var lastTarget: Entity;
        if (prevTargets != null && prevTargets.length != 0) {
            lastTarget = prevTargets[prevTargets.length - 1];
        } else {
            lastTarget = this.owner;
        }
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.filterOutIf((e) -> prevTargets.indexOf(e, null) != -1);
        if (lastTarget == this.owner) {
            th.filterOnlyInFront();
        } else {
            th.removeBreakables();
        }
        th.filterBySight(lastTarget, 30);
        th.filterUntargetables();
        th.filterByDistance(rangeCase + 3.0, null, lastTarget);
        th.closestTo(lastTarget, rangeCase, null);
        th.wounded(cast 1);
        th.weaks(cast 2);
        th.front(cast 3);
        th.breakables(-10.0);
        th.is(en.Mob, cast 5);
        return th.getBest();
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var range: Null<Float> = super.get_curSkillInf().props.range;
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var19: String;
            switch (kind2) {
                case Weapon(enumParam759):
                    var19 = enumParam759;
                case Active(enumParam760):
                    var19 = enumParam760;
                case Talisman(enumParam761):
                    var19 = enumParam761;
                case BagItem(enumParam762):
                    var19 = enumParam762;
                case __D_Passive:
                    var19 = null;
                case Consumable(enumParam763):
                    var19 = enumParam763;
                case PreciousLoot(enumParam764):
                    var19 = enumParam764;
                case Meta(enumParam765):
                    var19 = enumParam765;
                case Perk(enumParam766):
                    var19 = enumParam766;
                case Skin(enumParam767):
                    var19 = enumParam767;
                case Head(enumParam768):
                    var19 = enumParam768;
                case Aspect(enumParam769):
                    var19 = enumParam769;
                case BossRushStatueUnlock(enumParam770):
                    var19 = enumParam770;
            }
            item3._itemData = dataItem.byId.get(var19);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var anyHit: Bool = false;
        var targets: Array<Entity> = ([] : Array<Entity>);
        var e: Entity = this.getNextTarget(targets, cast(range, Float));
        var tx: Float;
        var ty: Float;
        var var44: Float;
        if (e == null) {
            var d: Int = 0;
            while (true) {
                var var94: Float;
                var94 = d;
                var var42: Bool;
                if (var94 < cast(range, Float)) {
                    var map2: LevelMap;
                    map2 = this.owner._level.map;
                    var var100: Int;
                    var100 = this.owner.cx + this.owner.dir * d;
                    var var104: Int;
                    var104 = Std.int(this.get_shootY() / 24.0);
                    if (var100 < 0 || var100 >= map2.wid || var104 < 0 || var104 >= map2.hei || map2.collisions[var100 + var104 * map2.wid] & 1 != 0) {
                        var map3: LevelMap;
                        map3 = this.owner._level.map;
                        var var129: Int;
                        var129 = this.owner.cx + this.owner.dir * d + Std.int(this.get_shootY() / 24.0) * map3.wid;
                        if (var129 >= map3.fastSpots.length) {
                            var42 = false;
                        } else {
                            var var43: SpotFlags;
                            var43 = map3.fastSpots[var129];
                            if (var43 != null) {
                                var var136: Int;
                                if (31 < 30) {
                                    var136 = var43.high;
                                } else {
                                    var136 = var43.low;
                                }
                                var42 = var136 & 1 << 30 != 0;
                            } else {
                                var42 = false;
                            }
                        }
                    } else {
                        var42 = true;
                    }
                } else {
                    var42 = false;
                }
                if (!var42) {
                    break;
                }
                d++;
            }
            tx = (this.owner.cx + 0.5) * 24.0 + this.owner.dir * d * 24;
            ty = this.get_shootY() + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
            this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY(), tx, ty, 8.0 + Math.random() * 7.0, 14886952, 16755035, false);
            if (super.isLastCycle()) {
                var fx2: Fx;
                fx2 = this.owner._level.fx;
                var shootX: Float;
                shootX = this.get_shootX();
                var44 = this.get_shootY();
                var44 += (1.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1);
                fx2.lightningBoltWhip(shootX, var44, tx, ty + (10.0 + Math.random() * 5.0) * (Std.random(2) * 2 - 1), 8.0 + Math.random() * 7.0, 16363027, 16755035, false);
            }
            this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), tx, ty, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
            this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), tx, ty);
            return false;
        }
        var owner3: en.Hero = this.owner;
        var owner2: en.Hero = this.owner;
        var var222: Int;
        if (e == null) {
            var222 = owner2.dir;
        } else {
            var222 = ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
        }
        var var236: Int = (var222 >= 0 ? 1 : -1);
        if (owner3.onDirChange != null && owner3.dir != var236) {
            owner3.onDirChange(var236);
        }
        owner3.dir = var236;
        var owner4: en.Hero = this.owner;
        var var241: Float;
        if (e == null) {
            var241 = 99999.0;
        } else {
            var var243: Float;
            if (e == null) {
                var243 = 99999.0;
            } else {
                var44 = owner4.cx + owner4.xr - (e.cx + e.xr);
                var var265: Float;
                var265 = owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var243 = var44 * var44 + var265 * var265;
            }
            var241 = Math.sqrt(var243);
        }
        if (cast(range, Float) < var241 - e.radius) {
            var owner5: en.Hero = this.owner;
            var a1: Float;
            if (e == null) {
                a1 = 0.0;
            } else {
                a1 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5), (e.cx + e.xr) * 24.0 - (owner5.cx + owner5.xr) * 24.0);
            }
            var r: Float = cast(range, Float) - 1.5;
            tx = this.get_shootX() + Math.cos(a1) * r * 24.0;
            ty = this.get_shootY() + Math.sin(a1) * r * 24.0;
            this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY(), tx, ty, 8.0 + Math.random() * 7.0, 14886952, 16755035, false);
            if (super.isLastCycle()) {
                this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY() + (1.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1), tx, ty + (10.0 + Math.random() * 5.0) * (Std.random(2) * 2 - 1), 8.0 + Math.random() * 7.0, 16036631, 16755035, false);
            }
            this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), tx, ty, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
            this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), tx, ty);
            return false;
        }
        if (super.isLastCycle()) {
            this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 8.0 + Math.random() * 7.0, 14165865, 8240895, true);
            var fx3: Fx = this.owner._level.fx;
            var shootX2: Float = this.get_shootX();
            var shootY: Float = this.get_shootY();
            var44 = 3.0 + Math.random() * 2.0;
            var44 *= Std.random(2) * 2 - 1;
            fx3.lightningBoltWhip(shootX2, shootY + var44, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5 + (10.0 + Math.random() * 5.0) * (Std.random(2) * 2 - 1), 8.0 + Math.random() * 7.0, 14165865, 8240895, true);
        } else {
            this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 8.0 + Math.random() * 7.0, 16691261, 16777153, true);
        }
        this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5);
        this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        a.dmgType = DamageType.Electricity;
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, e);
        var isSuccess2: Bool = a.isSuccess();
        if (isSuccess2) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps2, e, this);
            e.setAffectS(91, cast 3, dotDmg, null);
            var i: Int = 0;
            var propsCount: Null<Int> = this.itemInf.props.count;
            while (i < cast(propsCount, Int)) {
                i++;
                targets.push(e);
                var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                itemInfProps = this.itemInf.props;
                var range2: Null<Float>;
                range2 = itemInfProps.range;
                var next: Entity;
                next = this.getNextTarget(targets, cast(itemInfProps.range, Float));
                if (next == null) {
                    break;
                }
                var fx4: Fx;
                fx4 = this.owner._level.fx;
                var eCx: Int;
                eCx = e.cx;
                var eCx2: Float;
                eCx2 = e.cx;
                var eXr: Float;
                eXr = e.xr;
                var var539: Float;
                var539 = eCx2 + e.xr;
                var eCy: Int;
                eCy = e.cy;
                var eCy2: Float;
                eCy2 = e.cy;
                var eYr: Float;
                eYr = e.yr;
                var var547: Float;
                var547 = (eCy2 + e.yr) * 24.0;
                var eHei: Float;
                eHei = e.hei;
                var var551: Float;
                var551 = var547 - e.hei * 0.5;
                var nextCx: Int;
                nextCx = next.cx;
                var nextCx2: Float;
                nextCx2 = next.cx;
                var nextXr: Float;
                nextXr = next.xr;
                var var555: Float;
                var555 = nextCx2 + next.xr;
                var nextCy: Int;
                nextCy = next.cy;
                var nextCy2: Float;
                nextCy2 = next.cy;
                var nextYr: Float;
                nextYr = next.yr;
                var var563: Float;
                var563 = (nextCy2 + next.yr) * 24.0;
                var nextHei: Float;
                nextHei = next.hei;
                fx4.lightningBoltWhip(var539 * 24.0, var551, var555 * 24.0, var563 - next.hei * 0.5, 8.0 + Math.random() * 7.0, 16691261, 16777153, true);
                var eCx3: Int;
                eCx3 = e.cx;
                var eCx4: Float;
                eCx4 = e.cx;
                var eXr2: Float;
                eXr2 = e.xr;
                var var579: Float;
                var579 = eCx4 + e.xr;
                var eCy3: Int;
                eCy3 = e.cy;
                var eCy4: Float;
                eCy4 = e.cy;
                var eYr2: Float;
                eYr2 = e.yr;
                var var587: Float;
                var587 = (eCy4 + e.yr) * 24.0;
                var eHei2: Float;
                eHei2 = e.hei;
                var var591: Float;
                var591 = var587 - e.hei * 0.5;
                var nextCx3: Int;
                nextCx3 = next.cx;
                var nextCx4: Float;
                nextCx4 = next.cx;
                var nextXr2: Float;
                nextXr2 = next.xr;
                var var595: Float;
                var595 = nextCx4 + next.xr;
                var nextCy3: Int;
                nextCy3 = next.cy;
                var nextCy4: Float;
                nextCy4 = next.cy;
                var nextYr2: Float;
                nextYr2 = next.yr;
                var var601: Float;
                var601 = nextCy4 + next.yr;
                var nextHei2: Float;
                nextHei2 = next.hei;
                this.checkForQuadTreeElementsOnWay(var579 * 24.0, var591, var595 * 24.0, var601 * 24.0 - next.hei * 0.5);
                e = next;
                a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var power4: Dynamic;
                power4 = super.get_curSkillInf().power;
                var var613: Float;
                if (power4 == null) {
                    var613 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(power4);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var613 = cast(power4, Float);
                        case TBool:
                            var613 = (cast(power4, Bool) == true ? 1.0 : 0.0);
                        case TClass(var71):
                            if (var71 != hl.types.ArrayBase) {
                                if (var71 != String) {
                                    var613 = 0.0;
                                } else {
                                    var var732: String;
                                    if (power4 == null) {
                                        var732 = null;
                                    } else {
                                        var732 = Std.string(power4);
                                    }
                                    var613 = cast(Std.parseInt("0x" + var732.substr(1, 999)), Int);
                                }
                            } else {
                                var var74: Array<Float>;
                                var74 = power4;
                                if (var74.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var631: Float;
                                        var631 = var74[0];
                                        var var640: Float;
                                        if (null == null) {
                                            var640 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var645: Float;
                                            var645 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var645;
                                            var640 = 0.9 + ((Std.int(var645) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var658: Float;
                                        var658 = var631 * var640;
                                        var var671: Float;
                                        if (Type.typeof(var74[0]) == Type.ValueType.TInt) {
                                            var671 = Std.int((var658 > 0.0 ? var658 + 0.5 : (var658 < 0.0 ? var658 - 0.5 : 0.0)));
                                        } else {
                                            var671 = var658;
                                        }
                                        var613 = var671;
                                    } else {
                                        var613 = var74[0];
                                    }
                                } else {
                                    if (false) {
                                        var613 = (var74[0] + var74[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var689: Float;
                                            var689 = var74[0];
                                            var613 = var689 + Math.random() * (var74[1] - var689);
                                        } else {
                                            var var705: Float;
                                            var705 = var74[0];
                                            var var713: Float;
                                            var713 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var713;
                                            var613 = var705 + ((Std.int(var713) & 1073741823) : Int) % 10007 / 10007.0 * (var74[1] - var705);
                                        }
                                    }
                                }
                            }
                        default:
                            var613 = 0.0;
                    }
                }
                var itemInfProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                itemInfProps2 = this.itemInf.props;
                var prct4: Null<Float>;
                prct4 = itemInfProps2.prct;
                a.overrideBaseDamage(var613 * cast(itemInfProps2.prct, Float));
                a.dmgType = DamageType.Electricity;
                a.addTag(7);
                tool.atk.AttackUtils.hit(a, next);
                if (!a.isSuccess()) {
                    break;
                }
            }
        }
        return true;
    }

    public function checkForQuadTreeElementsOnWay(startX: Float, startY: Float, endX: Float, endY: Float): Void {
        var var89: Bool;
        if (this.owner._level != null) {
            var var11: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            var var17: Bool;
            if (null != null) {
                var17 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var17 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var11 != null) {
                        var17 = infosFlagsProps.gameplayFlags & 1 << cast(var11, Int) != 0;
                    } else {
                        if (null != null) {
                            var17 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var17 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            var89 = !var17;
        } else {
            var89 = true;
        }
        if (var89) {
            return;
        }
        var startCaseX: Int = Std.int(startX * 0.041666666666666664);
        var startCaseY: Int = Std.int(startY * 0.041666666666666664);
        var endCaseX: Int = Std.int(endX * 0.041666666666666664);
        var endCaseY: Int = Std.int(endY * 0.041666666666666664);
        var casesOnWay: Array<{ var x: Int; var y: Int; }> = Bresenham.getFatLine(startCaseX, startCaseY, endCaseX, endCaseY, null);
        for (checkCase in casesOnWay) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (entity.cx == checkCase.x && entity.cy == checkCase.y) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    var power2: Dynamic;
                    power2 = super.get_curSkillInf().power;
                    var var110: Float;
                    if (power2 == null) {
                        var110 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(power2);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var110 = cast(power2, Float);
                            case TBool:
                                var110 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                            case TClass(var42):
                                if (var42 != hl.types.ArrayBase) {
                                    if (var42 != String) {
                                        var110 = 0.0;
                                    } else {
                                        var var55: String;
                                        if (power2 == null) {
                                            var55 = null;
                                        } else {
                                            var55 = Std.string(power2);
                                        }
                                        var110 = cast(Std.parseInt("0x" + var55.substr(1, 999)), Int);
                                    }
                                } else {
                                    var var45: Array<Float>;
                                    var45 = power2;
                                    if (var45.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var var126: Float;
                                            var126 = var45[0];
                                            var var48: Float;
                                            if (null == null) {
                                                var48 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var var136: Float;
                                                var136 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var136;
                                                var48 = 0.9 + ((Std.int(var136) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var148: Float;
                                            var148 = var126 * var48;
                                            var var161: Float;
                                            if (Type.typeof(var45[0]) == Type.ValueType.TInt) {
                                                var161 = Std.int((var148 > 0.0 ? var148 + 0.5 : (var148 < 0.0 ? var148 - 0.5 : 0.0)));
                                            } else {
                                                var161 = var148;
                                            }
                                            var110 = var161;
                                        } else {
                                            var110 = var45[0];
                                        }
                                    } else {
                                        if (false) {
                                            var110 = (var45[0] + var45[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var var179: Float;
                                                var179 = var45[0];
                                                var110 = var179 + Math.random() * (var45[1] - var179);
                                            } else {
                                                var var195: Float;
                                                var195 = var45[0];
                                                var var203: Float;
                                                var203 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var203;
                                                var110 = var195 + ((Std.int(var203) & 1073741823) : Int) % 10007 / 10007.0 * (var45[1] - var195);
                                            }
                                        }
                                    }
                                }
                            default:
                                var110 = 0.0;
                        }
                    }
                    a.overrideBaseDamage(var110 * cast(this.itemInf.props.prct, Float));
                    tool.atk.AttackUtils.hit(a, entity);
                    break;
                }
            }
        }
    }
}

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
        var owner: en.Hero = this.owner;
        return (owner.cx + owner.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5 + (super.isLastCycle() ? -6 : 0);
    }

    public function getNextTarget(prevTargets: Array<Entity>, rangeCase: Float): Entity {
        var lastTarget: Entity = (prevTargets != null && prevTargets.length != 0 ? prevTargets[prevTargets.length - 1] : this.owner);
        var owner: en.Hero = this.owner;
        var th: tool.TargetHelper = owner._team.get_targetHelper().init(owner);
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
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var enumParam: String;
            switch (item.kind) {
                case Weapon(enumParam759):
                    enumParam = enumParam759;
                case Active(enumParam760):
                    enumParam = enumParam760;
                case Talisman(enumParam761):
                    enumParam = enumParam761;
                case BagItem(enumParam762):
                    enumParam = enumParam762;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam763):
                    enumParam = enumParam763;
                case PreciousLoot(enumParam764):
                    enumParam = enumParam764;
                case Meta(enumParam765):
                    enumParam = enumParam765;
                case Perk(enumParam766):
                    enumParam = enumParam766;
                case Skin(enumParam767):
                    enumParam = enumParam767;
                case Head(enumParam768):
                    enumParam = enumParam768;
                case Aspect(enumParam769):
                    enumParam = enumParam769;
                case BossRushStatueUnlock(enumParam770):
                    enumParam = enumParam770;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
        var anyHit: Bool = false;
        var targets: Array<Entity> = ([] : Array<Entity>);
        var e: Entity = this.getNextTarget(targets, cast(range, Float));
        if (e == null) {
            var d: Int = 0;
            while (true) {
                var flag: Bool;
                if (d < cast(range, Float)) {
                    var map2: LevelMap;
                    map2 = this.owner._level.map;
                    var n: Int;
                    n = this.owner.cx + this.owner.dir * d;
                    var n2: Int;
                    n2 = Std.int(this.get_shootY() / 24.0);
                    if (n >= 0 && n < map2.wid && n2 >= 0 && n2 < map2.hei ? map2.collisions[n + n2 * map2.wid] & 1 != 0 : true) {
                        var map3: LevelMap;
                        map3 = this.owner._level.map;
                        var n3: Int;
                        var spotBit: Int = 30;
                        n3 = this.owner.cx + this.owner.dir * d + Std.int(this.get_shootY() / 24.0) * map3.wid;
                        if (n3 >= map3.fastSpots.length) {
                            flag = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = map3.fastSpots[n3];
                            flag = fastSpot != null && ((31 < spotBit ? fastSpot.high : fastSpot.low)) & 1 << spotBit != 0;
                        }
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
                if (!flag) {
                    break;
                }
                d++;
            }
            var tx: Float = (this.owner.cx + 0.5) * 24.0 + this.owner.dir * d * 24;
            var ty: Float = this.get_shootY() + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
            this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY(), tx, ty, 8.0 + Math.random() * 7.0, 14886952, 16755035, false);
            if (super.isLastCycle()) {
                this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY() + (1.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1), tx, ty + (10.0 + Math.random() * 5.0) * (Std.random(2) * 2 - 1), 8.0 + Math.random() * 7.0, 16363027, 16755035, false);
            }
            this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), tx, ty, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
            this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), tx, ty);
            return false;
        }
        var owner3: en.Hero = this.owner;
        var owner2: en.Hero = this.owner;
        var dir: Int = (((e == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1))) >= 0 ? 1 : -1);
        if (owner3.onDirChange != null && owner3.dir != dir) {
            owner3.onDirChange(dir);
        }
        @:bypassAccessor owner3.dir = dir;
        var owner4: en.Hero = this.owner;
        var value: Float;
        if (e == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (e == null) {
                value2 = 99999.0;
            } else {
                var value3: Float = owner4.cx + owner4.xr - (e.cx + e.xr);
                var value4: Float;
                value4 = owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        if (value - e.radius > cast(range, Float)) {
            var owner5: en.Hero = this.owner;
            var a1: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5), (e.cx + e.xr) * 24.0 - (owner5.cx + owner5.xr) * 24.0));
            var r: Float = cast(range, Float) - 1.5;
            var tx: Float = this.get_shootX() + Math.cos(a1) * r * 24.0;
            var ty: Float = this.get_shootY() + Math.sin(a1) * r * 24.0;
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
            this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY() + (3.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5 + (10.0 + Math.random() * 5.0) * (Std.random(2) * 2 - 1), 8.0 + Math.random() * 7.0, 14165865, 8240895, true);
        } else {
            this.owner._level.fx.lightningBoltWhip(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 8.0 + Math.random() * 7.0, 16691261, 16777153, true);
        }
        this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5);
        this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        a.dmgType = DamageType.Electricity;
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, e);
        if (a.isSuccess()) {
            var dotValue: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps2, e, this);
            e.setAffectS(91, cast 3, dotValue, null);
            var i: Int = 0;
            var count: Null<Int> = this.itemInf.props.count;
            while (i < cast(count, Int)) {
                i++;
                targets.push(e);
                var next: Entity;
                next = this.getNextTarget(targets, cast(this.itemInf.props.range, Float));
                if (next == null) {
                    break;
                }
                var fx4: Fx;
                fx4 = this.owner._level.fx;
                fx4.lightningBoltWhip((e.cx + e.xr) * 24.0, (((e.cy + e.yr) * 24.0) - e.hei * 0.5), (next.cx + next.xr) * 24.0, ((next.cy + next.yr) * 24.0) - next.hei * 0.5, 8.0 + Math.random() * 7.0, 16691261, 16777153, true);
                var value5: Float;
                value5 = e.cx + e.xr;
                this.checkForQuadTreeElementsOnWay(value5 * 24.0, (((e.cy + e.yr) * 24.0) - e.hei * 0.5), (next.cx + next.xr) * 24.0, (next.cy + next.yr) * 24.0 - next.hei * 0.5);
                e = next;
                a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var power: Dynamic;
                power = super.get_curSkillInf().power;
                var rand: libs.Rand;
                rand = null;
                var flag2: Bool;
                flag2 = false;
                var power2: Float;
                if (power == null) {
                    power2 = 0.0;
                } else {
                    switch (Type.typeof(power)) {
                        case TInt, TFloat:
                            power2 = cast(power, Float);
                        case TBool:
                            power2 = (cast(power, Bool) == true ? 1.0 : 0.0);
                        case TClass(var71):
                            if (var71 != hl.types.ArrayBase) {
                                if (var71 != String) {
                                    power2 = 0.0;
                                } else {
                                    power2 = cast(Std.parseInt("0x" + ((power == null ? null : Std.string(power))).substr(1, 999)), Int);
                                }
                            } else {
                                var power3: Array<Float>;
                                power3 = power;
                                if (power3.length == 1) {
                                    if (flag2 || Cdb.NO_RANDOM) {
                                        power2 = power3[0];
                                    } else {
                                        var base: Float = power3[0];
                                        var value6: Float;
                                        if (rand == null) {
                                            value6 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            value6 = 0.9 + rand.rand() * 0.20000000000000007;
                                        }
                                        var value7: Float;
                                        value7 = base * value6;
                                        power2 = ((Type.typeof(power3[0]) == Type.ValueType.TInt ? Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) : value7));
                                    }
                                } else {
                                    if (flag2) {
                                        power2 = (power3[0] + power3[1]) * 0.5;
                                    } else {
                                        if (rand == null) {
                                            var power5: Float;
                                            power5 = power3[0];
                                            var power6: Float;
                                            power6 = power3[1];
                                            power2 = power5 + Math.random() * (power6 - power5);
                                        } else {
                                            var power7: Float;
                                            power7 = power3[0];
                                            power2 = power7 + rand.rand() * (power3[1] - power7);
                                        }
                                    }
                                }
                            }
                        default:
                            power2 = 0.0;
                    }
                }
                a.overrideBaseDamage(power2 * cast(this.itemInf.props.prct, Float));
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
        var flag: Bool;
        if (this.owner._level != null) {
            var n: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            var flag2: Bool;
            if (null != null) {
                flag2 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag2 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n != null) {
                        flag2 = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (null != null) {
                            flag2 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag2 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            flag = !flag2;
        } else {
            flag = true;
        }
        if (flag) {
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
                    var power: Dynamic;
                    power = super.get_curSkillInf().power;
                    var power3: Float;
                    var rangeRng: libs.Rand = null;
                    var rangeDeterministic: Bool = false;
                    if (power == null) {
                        power3 = 0.0;
                    } else {
                        var typeof: Type.ValueType;
                        typeof = Type.typeof(power);
                        switch (typeof) {
                            case TInt, TFloat:
                                power3 = cast(power, Float);
                            case TBool:
                                power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                            case TClass(var42):
                                if (var42 != hl.types.ArrayBase) {
                                    if (var42 != String) {
                                        power3 = 0.0;
                                    } else {
                                        var power4: String;
                                        if (power == null) {
                                            power4 = null;
                                        } else {
                                            power4 = Std.string(power);
                                        }
                                        power3 = cast(Std.parseInt("0x" + power4.substr(1, 999)), Int);
                                    }
                                } else {
                                    var power5: Array<Float>;
                                    power5 = power;
                                    if (power5.length == 1) {
                                        if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                            var power6: Float;
                                            power6 = power5[0];
                                            var value: Float;
                                            if (rangeRng == null) {
                                                value = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var seed: Float;
                                                seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                                rangeRng.seed = seed;
                                                value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var value2: Float;
                                            value2 = power6 * value;
                                            var value3: Float;
                                            if (Type.typeof(power5[0]) == Type.ValueType.TInt) {
                                                value3 = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
                                            } else {
                                                value3 = value2;
                                            }
                                            power3 = value3;
                                        } else {
                                            power3 = power5[0];
                                        }
                                    } else {
                                        if (rangeDeterministic) {
                                            power3 = (power5[0] + power5[1]) * 0.5;
                                        } else {
                                            if (rangeRng == null) {
                                                var power7: Float;
                                                power7 = power5[0];
                                                var rangeUpper: Float = power5[1];
                                                power3 = power7 + Math.random() * (rangeUpper - power7);
                                            } else {
                                                var power8: Float;
                                                power8 = power5[0];
                                                var seed2: Float;
                                                seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                                rangeRng.seed = seed2;
                                                power3 = power8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (power5[1] - power8);
                                            }
                                        }
                                    }
                                }
                            default:
                                power3 = 0.0;
                        }
                    }
                    a.overrideBaseDamage(power3 * cast(this.itemInf.props.prct, Float));
                    tool.atk.AttackUtils.hit(a, entity);
                    break;
                }
            }
        }
    }
}

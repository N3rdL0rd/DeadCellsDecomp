// This file has been completely decompiled.
package tool.weap.sh;

import libs.misc.Bresenham;

class IceShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "blockIceShield";
        this.parryAnimId = "blockEndIceShield";
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry) {
            this.iceExplosion(sourceAtk);
        }
    }

    public function addIceClonesOn(e: Entity): Void {
        e.setAffectS(23, 10.0);
    }

    public override function counterGrenade(source: en.Grenade): Void {
        var repelled: Array<Entity> = cast source.counter(this.item, this.owner.getRelevantTierFor(this.item));
        for (e in repelled) {
            e.addAllAffixesFrom(this.item);
            if (Std.is(e, en.gr.RepeledGrenade)) {
                this.addIceClonesOn(e);
                (cast e : en.gr.RepeledGrenade).onAfterHit = (target2, atk) -> {
        if (atk.isSuccess()) {
            target2.setAffectS(23, cast(this.itemInf.props.duration, Float) * e.getDiminishingFactor(46, 3, 30, null));
        }
        return;
    };
            }
        }
        super.interrupt();
        this.requireRelease = true;
        this.owner.unlockControls();
        var owner: Entity = this.owner;
        this.owner.recoil((owner == null ? source.dir : ((source.cx + source.xr) * 24.0 > (owner.cx + owner.xr) * 24.0 ? -1 : 1)) * 7);
        this.onShieldBlock(null, true);
    }

    public override function counterBullet(sourceAtk: tool.atk.AttackData, cBullet: en.Bullet, fullParry: Bool): en.Bullet {
        if (fullParry) {
            var b: en.Bullet = tool.weap.BaseShield.createCounterBullet(this.owner, this.item, sourceAtk, cBullet);
            this.addIceClonesOn(b);
            b.onBulletHit = function(e: Entity, atk: tool.atk.AttackData) {
        if (atk.isSuccess()) {
            e.setAffectS(23, cast(this.itemInf.props.duration, Float) * e.getDiminishingFactor(46, 3, 30, null));
        }
    };
            this.parriedSomething = true;
            return b;
        }
        return super.counterBullet(sourceAtk, cBullet, fullParry);
    }

    public function getIntensityFromDist(target: Entity, maxRangeCase: Float): Float {
        var fullDist: Int = 3;
        var owner: en.Hero = this.owner;
        var dist: Float;
        if (target == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (target == null) {
                distSq = 99999.0;
            } else {
                var dx: Float;
                dx = owner.cx + owner.xr - (target.cx + target.xr);
                var ownerCenterY: Float;
                ownerCenterY = owner.cy + owner.yr - 0.020833333333333332 * owner.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                distSq = dx * dx + ownerCenterY * ownerCenterY;
            }
            dist = Math.sqrt(distSq);
        }
        var dc: Float = dist - target.radius / 24.0;
        if (fullDist >= dc) {
            return 1.0;
        }
        return 0.6 + 0.4 * (1.0 - (dc - fullDist) / (maxRangeCase - fullDist));
    }

    public function iceExplosion(sourceAtk: tool.atk.AttackData): Void {
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        var range: Null<Float> = this.itemInf.props.range;
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(cast(range, Float));
        libs.misc.Bresenham.iterateDisc(this.owner.cx, this.owner.cy, Std.int(cast(range, Float)), function(x: Int, y: Int) {
        var levelMap: level.LevelMap = this.owner._level.map;
        var n: Int = y + 1;
        var flag: Bool;
        if ((x >= 0 && x < levelMap.wid && n >= 0 && n < levelMap.hei ? levelMap.collisions[x + n * levelMap.wid] & 1 != 0 : true)) {
            var levelMap: level.LevelMap = this.owner._level.map;
            flag = !(x < 0 || x >= levelMap.wid || y < 0 || y >= levelMap.hei || levelMap.collisions[x + y * levelMap.wid] & 1 != 0);
        } else {
            flag = false;
        }
        if (flag && this.owner.sightCheckCase(x, y, (null : Null<Int>))) {
            this.owner._level.addTickAreaAffectS(x, y, 92, cast(this.itemInf.props.duration, Float), 0.0);
        }
    });
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        var targets: Array<Entity> = cast entitys;
        if (sourceAtk != null && sourceAtk.source != null && Std.is(sourceAtk.source, en.Mob) && targets.indexOf(sourceAtk.source, null) == -1) {
            entitys.push(sourceAtk.source);
        }
        for (e in targets) {
            var ratio: Float;
            ratio = this.getIntensityFromDist(e, cast(range, Float));
            var owner6: en.Hero;
            owner6 = this.owner;
            var item: tool.InventItem;
            item = this.item;
            var propsPower: Dynamic;
            propsPower = this.itemInf.props.power;
            var rand: libs.Rand;
            rand = null;
            var flag2: Bool;
            flag2 = false;
            var propsPower2: Float;
            if (propsPower == null) {
                propsPower2 = 0.0;
            } else {
                var typeof: Type.ValueType;
                typeof = Type.typeof(propsPower);
                switch (typeof) {
                    case TInt, TFloat:
                        propsPower2 = cast(propsPower, Float);
                    case TBool:
                        propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var propsPower3: Array<Float>;
                        propsPower3 = propsPower;
                        if (propsPower3.length == 1) {
                            if (flag2 || Cdb.NO_RANDOM) {
                                propsPower2 = propsPower3[0];
                            } else {
                                var propsPower4: Float;
                                propsPower4 = propsPower3[0];
                                var value: Float;
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float;
                                    seed = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float;
                                value2 = propsPower4 * value;
                                propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            }
                        } else {
                            if (flag2) {
                                propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var propsPower5: Float;
                                    propsPower5 = propsPower3[0];
                                    var propsPower6: Float;
                                    propsPower6 = propsPower3[1];
                                    propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                } else {
                                    var propsPower7: Float;
                                    propsPower7 = propsPower3[0];
                                    var seed2: Float;
                                    seed2 = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed2;
                                    propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                }
                            }
                        }
                    case TClass(String):
                        propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                    default:
                        propsPower2 = 0.0;
                }
            }
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroItem(owner6, item, propsPower2 * ratio);
            atk.addTag(14);
            atk.addTag(12);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                e.setAffectS(23, cast(this.itemInf.props.duration, Float) * e.getDiminishingFactor(46, 3, 30, null));
                if (e.hasGravity) {
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var dir: Int;
                    if (e == null) {
                        dir = owner3.dir;
                    } else {
                        dir = ((owner3.cx + owner3.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1);
                    }
                    e.bump(0.5 * dir * ratio, ratio * -0.5);
                }
            }
        }
        var owner7: en.Hero = this.owner;
        var owner8: en.Hero = this.owner;
        FlashLight.create(this.owner._level, (owner7.cx + owner7.xr) * 24.0, (owner8.cy + owner8.yr) * 24.0 - owner8.hei * 0.5, 7625956, cast(range, Float) * 24.0 * 1.3, 2.5, 1.5, null);
        var owner9: en.Hero = this.owner;
        var owner4: en.Hero = this.owner;
        this.owner._level.fx.frostNova((owner9.cx + owner9.xr) * 24.0, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5, cast(range, Float) * 24.0);
        var owner10: en.Hero = this.owner;
        var owner5: en.Hero = this.owner;
        this.owner._level.fx.deflagration((owner10.cx + owner10.xr) * 24.0, (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5, cast(range, Float) * 24.0, 300543, 4871097);
        this.owner._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}

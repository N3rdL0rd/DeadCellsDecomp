// This file has been completely decompiled.
package tool.weap.sh;

import level.LevelMap;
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
                (cast e : en.gr.RepeledGrenade).onAfterHit = (this_, target) -> {
        if (target.isSuccess()) {
            this_.setAffectS(23, cast(this.itemInf.props.duration, Float) * e.getDiminishingFactor(46, 3, 30, null));
        }
        return;
    };
            }
        }
        super.interrupt();
        this.requireRelease = true;
        this.owner.unlockControls();
        var owner2: Entity = this.owner;
        var owner3: en.Hero = this.owner;
        var var32: Int;
        if (owner2 == null) {
            var32 = source.dir;
        } else {
            var32 = ((source.cx + source.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? 1 : -1);
        }
        owner3.recoil(var32 * 7);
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
        var owner2: en.Hero = this.owner;
        var var5: Float;
        if (target == null) {
            var5 = 99999.0;
        } else {
            var var14: Float;
            if (target == null) {
                var14 = 99999.0;
            } else {
                var var20: Float;
                var20 = owner2.cx + owner2.xr - (target.cx + target.xr);
                var var33: Float;
                var33 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                var14 = var20 * var20 + var33 * var33;
            }
            var5 = Math.sqrt(var14);
        }
        var dc: Float = var5 - target.radius / 24.0;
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
        th.filterBySight(null, false, null);
        th.filterByGrenadeDistance(cast(range, Float), null);
        Bresenham.iterateDisc(this.owner.cx, this.owner.cy, Std.int(cast(range, Float)), function(x: Int, y: Int) {
        var var53: Bool;
        var map2: LevelMap = this.owner._level.map;
        if (x < 0 || x >= map2.wid || y + 1 < 0 || y + 1 >= map2.hei || map2.collisions[x + (y + 1) * map2.wid] & 1 != 0) {
            var map3: LevelMap = this.owner._level.map;
            var53 = !(x < 0 || x >= map3.wid || y < 0 || y >= map3.hei || map3.collisions[x + y * map3.wid] & 1 != 0);
        } else {
            var53 = false;
        }
        if (var53 && this.owner.sightCheckCase(x, y, false, null)) {
            this.owner._level.addTickAreaAffectS(x, y, 92, cast(this.itemInf.props.duration, Float), 0.0);
        }
    });
        var var20: Array<Entity> = ([] : Array<Entity>);
        for (var24 in th.currents) {
            if (!var24.out) {
                var20.push(var24.e);
            }
        }
        var targets: Array<Entity> = var20;
        if (sourceAtk != null && sourceAtk.source != null && Std.is(sourceAtk.source, en.Mob) && targets.indexOf(sourceAtk.source, null) == -1) {
            var20.push(sourceAtk.source);
        }
        for (e in targets) {
            var ratio: Float;
            ratio = this.getIntensityFromDist(e, cast(range, Float));
            var owner6: en.Hero;
            owner6 = this.owner;
            var item2: tool.InventItem;
            item2 = this.item;
            var propsPower: Dynamic;
            propsPower = this.itemInf.props.power;
            var var32: Float;
            if (propsPower == null) {
                var32 = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(propsPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        var32 = cast(propsPower, Float);
                    case TBool:
                        var32 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var38):
                        if (var38 != hl.types.ArrayBase) {
                            if (var38 != String) {
                                var32 = 0.0;
                            } else {
                                var var51: String;
                                if (propsPower == null) {
                                    var51 = null;
                                } else {
                                    var51 = Std.string(propsPower);
                                }
                                var32 = cast(Std.parseInt("0x" + var51.substr(1, 999)), Int);
                            }
                        } else {
                            var var41: Array<Float>;
                            var41 = propsPower;
                            if (var41.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var var111: Float;
                                    var111 = var41[0];
                                    var var44: Float;
                                    if (null == null) {
                                        var44 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var121: Float;
                                        var121 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var121;
                                        var44 = 0.9 + ((Std.int(var121) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var133: Float;
                                    var133 = var111 * var44;
                                    var var146: Float;
                                    if (Type.typeof(var41[0]) == Type.ValueType.TInt) {
                                        var146 = Std.int((var133 > 0.0 ? var133 + 0.5 : (var133 < 0.0 ? var133 - 0.5 : 0.0)));
                                    } else {
                                        var146 = var133;
                                    }
                                    var32 = var146;
                                } else {
                                    var32 = var41[0];
                                }
                            } else {
                                if (false) {
                                    var32 = (var41[0] + var41[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var var164: Float;
                                        var164 = var41[0];
                                        var32 = var164 + Math.random() * (var41[1] - var164);
                                    } else {
                                        var var180: Float;
                                        var180 = var41[0];
                                        var var188: Float;
                                        var188 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var188;
                                        var32 = var180 + ((Std.int(var188) & 1073741823) : Int) % 10007 / 10007.0 * (var41[1] - var180);
                                    }
                                }
                            }
                        }
                    default:
                        var32 = 0.0;
                }
            }
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroItem(owner6, item2, var32 * ratio);
            atk.addTag(14);
            atk.addTag(12);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                e.setAffectS(23, cast(this.itemInf.props.duration, Float) * e.getDiminishingFactor(46, 3, 30, null));
                if (e.hasGravity) {
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var var230: Int;
                    if (e == null) {
                        var230 = owner3.dir;
                    } else {
                        var230 = ((e.cx + e.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1);
                    }
                    e.bump(0.5 * var230 * ratio, ratio * -0.5, null);
                }
            }
        }
        var owner7: en.Hero = this.owner;
        var owner8: en.Hero = this.owner;
        FlashLight.create(this.owner._level, (owner7.cx + owner7.xr) * 24.0, (owner8.cy + owner8.yr) * 24.0 - owner8.hei * 0.5, 7625956, cast(range, Float) * 24.0 * 1.3, 2.5, 1.5, null);
        var owner9: en.Hero = this.owner;
        var owner4: en.Hero = this.owner;
        this.owner._level.fx.frostNova((owner9.cx + owner9.xr) * 24.0, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5, cast(range, Float) * 24.0, null);
        var owner10: en.Hero = this.owner;
        var owner5: en.Hero = this.owner;
        this.owner._level.fx.deflagration((owner10.cx + owner10.xr) * 24.0, (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5, cast(range, Float) * 24.0, 300543, 4871097);
        this.owner._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}

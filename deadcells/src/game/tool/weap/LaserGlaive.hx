// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;

class LaserGlaive extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (cinf.animId != null) {
            var play: AnimManager = this.owner.spr.get_anim().play(cinf.animId, null, null);
            var cinfAnimSpd3: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                cinfAnimSpd3 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                cinfAnimSpd3 = 1.0;
            }
            var speed: Float = cinfAnimSpd3 * super.get_curSkill().getCastSpeed();
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = speed;
            }
            play.play(cinf.animId + "_endNoGlaive", 1, true);
            var cinfAnimSpd4: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd2: Float;
                cinfAnimSpd2 = cast(cinf.animSpd, Float);
                cinfAnimSpd4 = (cinfAnimSpd2 < 0.0 ? -cinfAnimSpd2 : cinfAnimSpd2);
            } else {
                cinfAnimSpd4 = 1.0;
            }
            var speed2: Float = cinfAnimSpd4 * super.get_curSkill().getCastSpeed();
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = speed2;
            }
            var a: AnimManager = play.stopOnLastFrame();
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (this.item.hasAffix("ExtraAmmoFew")) {
            var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
            var value: Float = super.get_curSkill().coolDownF / 60.0 * 0.7;
            if (curSkill.coolDownF > 0.0) {
                curSkill.coolDownF -= curSkill.secToFrames(value);
                if (curSkill.coolDownF <= 0.0) {
                    curSkill.dynOnCoolDownComplete();
                }
            }
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props2: Data.Weapon_strikeChain_props = super.get_curSkillInf().props;
        if (props2.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var value2: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int;
                n = (value2 > 0.0 ? 1 : -1);
                var value3: Float;
                value3 = 0.5 + (owner2.dx + owner2.bdx + (value2 < 0.0 ? -value2 : value2)) * 5.0;
                var absDiff: Float;
                if (owner2.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float;
                    ownerCellX = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value3 < absDiff) {
                    (cast owner2 : Entity).bump(value2, 0.0, true);
                }
            }
        }
        var props3: Data.Weapon_strikeChain_props = super.get_curSkillInf().props;
        var spd: Null<Float> = (props3.speed == null ? 1.0 : super.get_curSkillInf().props.speed);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var power: Dynamic = super.get_curSkillInf().power;
        var power2: Float;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (power == null) {
            power2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(power);
            switch (typeof) {
                case TInt, TFloat:
                    power2 = cast(power, Float);
                case TBool:
                    power2 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(var36):
                    if (var36 != hl.types.ArrayBase) {
                        if (var36 != String) {
                            power2 = 0.0;
                        } else {
                            var power4: String = (power == null ? null : Std.string(power));
                            power2 = cast(Std.parseInt("0x" + power4.substr(1, 999)), Int);
                        }
                    } else {
                        var power5: Array<Float>;
                        power5 = power;
                        if (power5.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var power6: Float;
                                power6 = power5[0];
                                var value7: Float;
                                if (rangeRng == null) {
                                    value7 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float;
                                    seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed;
                                    value7 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value8: Float;
                                value8 = power6 * value7;
                                var power: Float = (Type.typeof(power5[0]) == Type.ValueType.TInt ? Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) : value8);
                                power2 = power;
                            } else {
                                power2 = power5[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                power2 = (power5[0] + power5[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var power7: Float;
                                    power7 = power5[0];
                                    var rangeUpper: Float = power5[1];
                                    power2 = power7 + Math.random() * (rangeUpper - power7);
                                } else {
                                    var power8: Float;
                                    power8 = power5[0];
                                    var seed2: Float;
                                    seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed2;
                                    power2 = power8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (power5[1] - power8);
                                }
                            }
                        }
                    }
                default:
                    power2 = 0.0;
            }
        }
        atk.overrideBaseDamage(power2);
        atk.addTag(14);
        atk.breachBonus = (super.isLastCycle() ? 0.5 : -0.8);
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var owner3: en.Hero = this.owner;
        var propsPct: Float = cast(super.get_curSkillInf().props.pct, Float);
        var propsBonus: Float = cast(this.itemInf.props.bonus, Float);
        var b: en.bu.LaserGlaiveBullet = new en.bu.LaserGlaiveBullet(owner3, atk, ang, cast(spd, Float), propsPct, Std.int(propsBonus), cast(super.get_curSkillInf().props.count, Int));
        b.init();
        b.shootFromWeapon(this);
        b.canStickInWall = false;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        b.maxDist = (cast Const.value0("ShootRange")) * 1.5 * 24.0;
        return false;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
    }
}

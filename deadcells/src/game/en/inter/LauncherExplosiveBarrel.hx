// This file has been completely decompiled.
package en.inter;

class LauncherExplosiveBarrel extends en.inter.ExplosiveBarrel {
    @:generated public static var __eclids: Array<Int> = [18704, 51275, 47977, 38538];

    public var shouldCrit: Bool;
    public var attackData: tool.atk.AttackData;

    public function new(lvl: pr.Level, x: Float, y: Float, atk: tool.atk.AttackData, lessBright: Bool = false) {
        super(lvl, Std.int(x / 24.0), Std.int(y / 24.0), true, lessBright);
        super.setPosPixel(x, y);
        this.attackData = atk;
        this.attackData.carrier = this;
    }

    public override function getSkillId(): String {
        return "Launched";
    }

    public override function init(): Void {
        super.init();
        var attackDataBaseDmg: Dynamic = this.attackData.baseDmg;
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var attackDataBaseDmg2: Float;
        if (attackDataBaseDmg == null) {
            attackDataBaseDmg2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(attackDataBaseDmg);
            switch (typeof) {
                case TInt, TFloat:
                    attackDataBaseDmg2 = cast(attackDataBaseDmg, Float);
                case TBool:
                    attackDataBaseDmg2 = (cast(attackDataBaseDmg, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var attackDataBaseDmg3: Array<Float>;
                    attackDataBaseDmg3 = attackDataBaseDmg;
                    if (attackDataBaseDmg3.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            attackDataBaseDmg2 = attackDataBaseDmg3[0];
                        } else {
                            var attackDataBaseDmg4: Float = attackDataBaseDmg3[0];
                            var value: Float;
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value2: Float = attackDataBaseDmg4 * value;
                            attackDataBaseDmg2 = (Type.typeof(attackDataBaseDmg3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                        }
                    } else {
                        if (flag) {
                            attackDataBaseDmg2 = (attackDataBaseDmg3[0] + attackDataBaseDmg3[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var attackDataBaseDmg5: Float = attackDataBaseDmg3[0];
                                var attackDataBaseDmg6: Float = attackDataBaseDmg3[1];
                                attackDataBaseDmg2 = attackDataBaseDmg5 + Math.random() * (attackDataBaseDmg6 - attackDataBaseDmg5);
                            } else {
                                var attackDataBaseDmg7: Float = attackDataBaseDmg3[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                attackDataBaseDmg2 = attackDataBaseDmg7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (attackDataBaseDmg3[1] - attackDataBaseDmg7);
                            }
                        }
                    }
                case TClass(String):
                    attackDataBaseDmg2 = cast(Std.parseInt("0x" + (attackDataBaseDmg == null ? null : Std.string(attackDataBaseDmg)).substr(1, 999)), Int);
                default:
                    attackDataBaseDmg2 = 0.0;
            }
        }
        this.mobDamage = attackDataBaseDmg2;
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.bouncing) {
            this.shouldCrit = true;
        }
    }

    public override function createAttack(target: Entity, dmg: Float): tool.atk.AttackData {
        var atk: tool.atk.AttackData = (this.activatedByHero ? this.attackData : super.createAttack(target, dmg));
        atk.setTag(2, this.activatedByHero && this.shouldCrit);
        return atk;
    }

    public override function setActivatedByHero(byHero: Bool): Void {
        super.setActivatedByHero(byHero);
        if (byHero) {
            var attackDataBaseDmg: Dynamic = this.attackData.baseDmg;
            var rand: libs.Rand = null;
            var flag = false;
            var attackDataBaseDmg2: Float;
            if (attackDataBaseDmg == null) {
                attackDataBaseDmg2 = 0.0;
            } else {
                var typeof: Type.ValueType = Type.typeof(attackDataBaseDmg);
                switch (typeof) {
                    case TInt, TFloat:
                        attackDataBaseDmg2 = cast(attackDataBaseDmg, Float);
                    case TBool:
                        attackDataBaseDmg2 = (cast(attackDataBaseDmg, Bool) == true ? 1.0 : 0.0);
                    case TClass(var15):
                        if (var15 != hl.types.ArrayBase) {
                            if (var15 != String) {
                                attackDataBaseDmg2 = 0.0;
                            } else {
                                var attackDataBaseDmg3: String = (attackDataBaseDmg == null ? null : Std.string(attackDataBaseDmg));
                                attackDataBaseDmg2 = cast(Std.parseInt("0x" + attackDataBaseDmg3.substr(1, 999)), Int);
                            }
                        } else {
                            var attackDataBaseDmg4: Array<Float>;
                            attackDataBaseDmg4 = attackDataBaseDmg;
                            if (attackDataBaseDmg4.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    attackDataBaseDmg2 = attackDataBaseDmg4[0];
                                } else {
                                    var attackDataBaseDmg5: Float = attackDataBaseDmg4[0];
                                    var value: Float;
                                    if (rand == null) {
                                        value = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed;
                                        value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value2: Float = attackDataBaseDmg5 * value;
                                    var attackDataBaseDmg: Float = (Type.typeof(attackDataBaseDmg4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                    attackDataBaseDmg2 = attackDataBaseDmg;
                                }
                            } else {
                                if (flag) {
                                    attackDataBaseDmg2 = (attackDataBaseDmg4[0] + attackDataBaseDmg4[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var attackDataBaseDmg6: Float = attackDataBaseDmg4[0];
                                        var attackDataBaseDmg7: Float = attackDataBaseDmg4[1];
                                        attackDataBaseDmg2 = attackDataBaseDmg6 + Math.random() * (attackDataBaseDmg7 - attackDataBaseDmg6);
                                    } else {
                                        var attackDataBaseDmg8: Float = attackDataBaseDmg4[0];
                                        var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed2;
                                        attackDataBaseDmg2 = attackDataBaseDmg8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (attackDataBaseDmg4[1] - attackDataBaseDmg8);
                                    }
                                }
                            }
                        }
                    default:
                        attackDataBaseDmg2 = 0.0;
                }
            }
            this.mobDamage = attackDataBaseDmg2;
            this.shouldCrit = true;
        }
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.LauncherExplosiveBarrel.__eclids;
    }
}

// This file has been completely decompiled.
package en.inter;

class LauncherExplosiveBarrel extends en.inter.ExplosiveBarrel {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.LauncherExplosiveBarrel);
    public static var __eclids: Array<Int> = [18704, 51275, 47977, 38538];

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
        var var7: Float;
        if (attackDataBaseDmg == null) {
            var7 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(attackDataBaseDmg);
            switch (typeof2) {
                case TInt, TFloat:
                    var7 = cast(attackDataBaseDmg, Float);
                case TBool:
                    var7 = (cast(attackDataBaseDmg, Bool) == true ? 1.0 : 0.0);
                case TClass(var14):
                    if (var14 != hl.types.ArrayBase) {
                        if (var14 != String) {
                            var7 = 0.0;
                        } else {
                            var var29: String;
                            if (attackDataBaseDmg == null) {
                                var29 = null;
                            } else {
                                var29 = Std.string(attackDataBaseDmg);
                            }
                            var7 = cast(Std.parseInt("0x" + var29.substr(1, 999)), Int);
                        }
                    } else {
                        var var17: Array<Float>;
                        var17 = attackDataBaseDmg;
                        if (var17.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var43: Float;
                                var43 = var17[0];
                                var var21: Float;
                                if (null == null) {
                                    var21 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var53: Float;
                                    var53 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var53;
                                    var21 = 0.9 + ((Std.int(var53) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var65: Float;
                                var65 = var43 * var21;
                                var var78: Float;
                                if (Type.typeof(var17[0]) == Type.ValueType.TInt) {
                                    var78 = Std.int((var65 > 0.0 ? var65 + 0.5 : (var65 < 0.0 ? var65 - 0.5 : 0.0)));
                                } else {
                                    var78 = var65;
                                }
                                var7 = var78;
                            } else {
                                var7 = var17[0];
                            }
                        } else {
                            if (false) {
                                var7 = (var17[0] + var17[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var96: Float;
                                    var96 = var17[0];
                                    var7 = var96 + Math.random() * (var17[1] - var96);
                                } else {
                                    var var112: Float;
                                    var112 = var17[0];
                                    var var120: Float;
                                    var120 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var120;
                                    var7 = var112 + ((Std.int(var120) & 1073741823) : Int) % 10007 / 10007.0 * (var17[1] - var112);
                                }
                            }
                        }
                    }
                default:
                    var7 = 0.0;
            }
        }
        this.mobDamage = var7;
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.bouncing) {
            this.shouldCrit = true;
        }
    }

    public override function createAttack(target: Entity, dmg: Float): tool.atk.AttackData {
        var atk: tool.atk.AttackData;
        if (this.activatedByHero) {
            atk = this.attackData;
        } else {
            atk = super.createAttack(target, dmg);
        }
        atk.setTag(2, this.activatedByHero && this.shouldCrit);
        return atk;
    }

    public override function setActivatedByHero(byHero: Bool): Void {
        super.setActivatedByHero(byHero);
        if (byHero) {
            var attackDataBaseDmg: Dynamic = this.attackData.baseDmg;
            var var8: Float;
            if (attackDataBaseDmg == null) {
                var8 = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(attackDataBaseDmg);
                switch (typeof2) {
                    case TInt, TFloat:
                        var8 = cast(attackDataBaseDmg, Float);
                    case TBool:
                        var8 = (cast(attackDataBaseDmg, Bool) == true ? 1.0 : 0.0);
                    case TClass(var15):
                        if (var15 != hl.types.ArrayBase) {
                            if (var15 != String) {
                                var8 = 0.0;
                            } else {
                                var var30: String;
                                if (attackDataBaseDmg == null) {
                                    var30 = null;
                                } else {
                                    var30 = Std.string(attackDataBaseDmg);
                                }
                                var8 = cast(Std.parseInt("0x" + var30.substr(1, 999)), Int);
                            }
                        } else {
                            var var18: Array<Float>;
                            var18 = attackDataBaseDmg;
                            if (var18.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var var44: Float;
                                    var44 = var18[0];
                                    var var22: Float;
                                    if (null == null) {
                                        var22 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var54: Float;
                                        var54 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var54;
                                        var22 = 0.9 + ((Std.int(var54) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var66: Float;
                                    var66 = var44 * var22;
                                    var var79: Float;
                                    if (Type.typeof(var18[0]) == Type.ValueType.TInt) {
                                        var79 = Std.int((var66 > 0.0 ? var66 + 0.5 : (var66 < 0.0 ? var66 - 0.5 : 0.0)));
                                    } else {
                                        var79 = var66;
                                    }
                                    var8 = var79;
                                } else {
                                    var8 = var18[0];
                                }
                            } else {
                                if (false) {
                                    var8 = (var18[0] + var18[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var var97: Float;
                                        var97 = var18[0];
                                        var8 = var97 + Math.random() * (var18[1] - var97);
                                    } else {
                                        var var113: Float;
                                        var113 = var18[0];
                                        var var121: Float;
                                        var121 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var121;
                                        var8 = var113 + ((Std.int(var121) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var113);
                                    }
                                }
                            }
                        }
                    default:
                        var8 = 0.0;
                }
            }
            this.mobDamage = var8;
            this.shouldCrit = true;
        }
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function getCLID(): Int {
        return en.inter.LauncherExplosiveBarrel.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.LauncherExplosiveBarrel.__eclids;
    }
}

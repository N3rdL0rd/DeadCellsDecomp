// This file has been completely decompiled.
package tool.atk;

import libs.misc.Bresenham;

class AttackTargetImpl<T:Entity> implements tool.atk.AttackTarget {
    public var parent: T;

    public function new(parent: T) {
        this.parent = parent;
    }

    public function onHitInit(atk: tool.atk.AttackData): Void {
    }

    public function shouldMissEarly(atk: tool.atk.AttackData): Bool {
        if (this.parent._level.game != null && !this.parent._level.game.paused) {
            if (this.parent._level.game.hasCinematic()) {
                return true;
            }
            var parent: Entity = this.parent;
            if (parent.life > 0 && !parent.destroyed) {
                if (!this.parent.canBeHit()) {
                    return true;
                }
                if (atk.source != null && !this.parent.canBeHitBy(atk.source)) {
                    return true;
                }
                if (!this.parent.canReceiveAttack(atk)) {
                    return true;
                }
                return false;
            }
            return true;
        } else {
            return true;
        }
    }

    public function preAttack(atk: tool.atk.AttackData): Void {
        if (this.parent.affects[22].length > 0) {
            atk.dmgMultiplier = 0.0;
        }
    }

    public function updateAffixes(atk: tool.atk.AttackData): Void {
    }

    public function updateHitResult(hitResult: HitResult, atk: tool.atk.AttackData): HitResult {
        if (!atk.hasTag(7)) {
            if (!this.isFrontBlockingAttack(atk) && !this.isBackBlockingAttack(atk)) {
                if (hitResult != HitResult.Block && this.isFacingAttack(atk)) {
                    if (this.parent.affects[100].length > 0 && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) {
                        hitResult = HitResult.Block;
                    } else {
                        if (hitResult != HitResult.Block && this.isFacingAttack(atk)) {
                            if (this.parent.affects[99].length > 0 && atk.carrier != null) {
                                hitResult = HitResult.Partial;
                            } else {
                                if (hitResult != HitResult.Block && this.isFacingAttack(atk)) {
                                    if (this.parent.affects[98].length > 0) {
                                        hitResult = HitResult.Partial;
                                    } else {
                                        if (hitResult != HitResult.Block) {
                                            if (this.parent.affects[101].length > 0) {
                                                hitResult = HitResult.Partial;
                                            }
                                        }
                                    }
                                } else {
                                    if (hitResult != HitResult.Block) {
                                        if (this.parent.affects[101].length > 0) {
                                            hitResult = HitResult.Partial;
                                        }
                                    }
                                }
                            }
                        } else {
                            if (hitResult != HitResult.Block && this.isFacingAttack(atk)) {
                                if (this.parent.affects[98].length > 0) {
                                    hitResult = HitResult.Partial;
                                } else {
                                    if (hitResult != HitResult.Block) {
                                        if (this.parent.affects[101].length > 0) {
                                            hitResult = HitResult.Partial;
                                        }
                                    }
                                }
                            } else {
                                if (hitResult != HitResult.Block) {
                                    if (this.parent.affects[101].length > 0) {
                                        hitResult = HitResult.Partial;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    if (hitResult != HitResult.Block && this.isFacingAttack(atk)) {
                        if (this.parent.affects[99].length > 0 && atk.carrier != null) {
                            hitResult = HitResult.Partial;
                        } else {
                            if (hitResult != HitResult.Block && this.isFacingAttack(atk)) {
                                if (this.parent.affects[98].length > 0) {
                                    hitResult = HitResult.Partial;
                                } else {
                                    if (hitResult != HitResult.Block) {
                                        if (this.parent.affects[101].length > 0) {
                                            hitResult = HitResult.Partial;
                                        }
                                    }
                                }
                            } else {
                                if (hitResult != HitResult.Block) {
                                    if (this.parent.affects[101].length > 0) {
                                        hitResult = HitResult.Partial;
                                    }
                                }
                            }
                        }
                    } else {
                        if (hitResult != HitResult.Block && this.isFacingAttack(atk)) {
                            if (this.parent.affects[98].length > 0) {
                                hitResult = HitResult.Partial;
                            } else {
                                if (hitResult != HitResult.Block) {
                                    if (this.parent.affects[101].length > 0) {
                                        hitResult = HitResult.Partial;
                                    }
                                }
                            }
                        } else {
                            if (hitResult != HitResult.Block) {
                                if (this.parent.affects[101].length > 0) {
                                    hitResult = HitResult.Partial;
                                }
                            }
                        }
                    }
                }
            } else {
                hitResult = HitResult.Block;
            }
        }
        if (!atk.hasTag(8) && !atk.hasAffix("IgnoreGlobalShield")) {
            if (this.parent.affects[28].length <= 0) {
                if (this.parent.affects[29].length <= 0) {
                    if (this.parent.affects[86].length > 0) {
                        hitResult = HitResult.Block;
                    }
                } else {
                    hitResult = HitResult.Block;
                }
            } else {
                hitResult = HitResult.Block;
            }
        }
        if (hitResult == HitResult.Critical) {
            if (this.parent.affects[21].length > 0) {
                hitResult = HitResult.Normal;
            }
        }
        if (hitResult == HitResult.Miss) {
            if (this.parent.affects[18].length > 0) {
                hitResult = HitResult.Normal;
            }
        }
        if (atk.hasTag(2) && hitResult == HitResult.Normal) {
            hitResult = HitResult.Critical;
        }
        if (atk.hasTag(3) && (hitResult == HitResult.Miss || hitResult == HitResult.Block)) {
            hitResult = HitResult.Normal;
        }
        return hitResult;
    }

    public function computeBonusMul(atk: tool.atk.AttackData): Float {
        var dmgBonusMul: Float = 0.0;
        if (atk.hasAffix("IceDamage")) {
            if (this.parent.affects[23].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("IceDamage") : Rows.AffixRow).props.prct, Float);
            }
        }
        if (atk.hasAffix("SlowDamage")) {
            if (this.parent.affects[133].length <= 0) {
                if (this.parent.affects[24].length > 0) {
                    dmgBonusMul += cast((cast Data.affix.byId.get("SlowDamage") : Rows.AffixRow).props.prct, Float);
                }
            } else {
                dmgBonusMul += cast((cast Data.affix.byId.get("SlowDamage") : Rows.AffixRow).props.prct, Float);
            }
        }
        if (atk.hasAffix("FireDamage")) {
            if (this.parent.affects[88].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("FireDamage") : Rows.AffixRow).props.prct, Float);
            }
        }
        if (atk.dmgType == DamageType.Fire) {
            if (this.parent.affects[94].length > 0) {
                dmgBonusMul += 0.12;
            }
        }
        if (atk.hasAffix("PoisonDamageWeap")) {
            if (this.parent.affects[90].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("PoisonDamageWeap") : Rows.AffixRow).props.prct, Float);
            }
        }
        if (atk.hasAffix("PoisonDamageAct")) {
            if (this.parent.affects[90].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("PoisonDamageAct") : Rows.AffixRow).props.prct, Float);
            }
        }
        if (atk.hasAffix("BleedDamage")) {
            if (this.parent.affects[89].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("BleedDamage") : Rows.AffixRow).props.prct, Float);
            }
        }
        if (atk.hasAffix("ShockDamage")) {
            if (this.parent.affects[91].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("ShockDamage") : Rows.AffixRow).props.prct, Float);
            }
        }
        if (atk.hasAffix("StunDamage")) {
            if (this.parent.affects[8].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("StunDamage") : Rows.AffixRow).props.prct, Float);
            }
        }
        if (atk.hasAffix("RootDamage")) {
            if (this.parent.affects[15].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("RootDamage") : Rows.AffixRow).props.prct, Float);
            }
        }
        if (atk.hasAffix("BlueFireDamage")) {
            if (this.parent.affects[88].length > 0) {
                if (this.parent.affects[94].length > 0) {
                    dmgBonusMul += cast((cast Data.affix.byId.get("BlueFireDamage") : Rows.AffixRow).props.prct, Float);
                }
            }
        }
        var n: Int;
        if (atk.hasAffix("QuadDamage")) {
            n = atk.countAffix("QuadDamage");
            if (n > 0) {
                var propsPrct: Null<Float>;
                propsPrct = (cast Data.affix.byId.get("QuadDamage") : Rows.AffixRow).props.prct;
                var propsPrct11: Float;
                var rangeRng: libs.Rand = null;
                var rangeDeterministic: Bool = false;
                if (propsPrct == null) {
                    propsPrct11 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsPrct);
                    switch (typeof2) {
                        case TInt, TFloat:
                            propsPrct11 = cast(propsPrct, Float);
                        case TBool:
                            propsPrct11 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                        case TClass(var28):
                            if (var28 != hl.types.ArrayBase) {
                                if (var28 != String) {
                                    propsPrct11 = 0.0;
                                } else {
                                    var propsPrct12: String = (propsPrct == null ? null : Std.string(propsPrct));
                                    propsPrct11 = cast(Std.parseInt("0x" + propsPrct12.substr(1, 999)), Int);
                                }
                            } else {
                                var propsPrct13: Array<Float>;
                                propsPrct13 = cast cast propsPrct;
                                if (propsPrct13.length == 1) {
                                    if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                        var propsPrct14: Float;
                                        propsPrct14 = propsPrct13[0];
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
                                        value2 = propsPrct14 * value;
                                        var propsPrct: Float = (Type.typeof(propsPrct13[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                        propsPrct11 = propsPrct;
                                    } else {
                                        propsPrct11 = propsPrct13[0];
                                    }
                                } else {
                                    if (rangeDeterministic) {
                                        propsPrct11 = (propsPrct13[0] + propsPrct13[1]) * 0.5;
                                    } else {
                                        if (rangeRng == null) {
                                            var propsPrct15: Float;
                                            propsPrct15 = propsPrct13[0];
                                            var rangeUpper: Float = propsPrct13[1];
                                            propsPrct11 = propsPrct15 + Math.random() * (rangeUpper - propsPrct15);
                                        } else {
                                            var propsPrct16: Float;
                                            propsPrct16 = propsPrct13[0];
                                            var seed2: Float;
                                            seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                            rangeRng.seed = seed2;
                                            propsPrct11 = propsPrct16 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct13[1] - propsPrct16);
                                        }
                                    }
                                }
                            }
                        default:
                            propsPrct11 = 0.0;
                    }
                }
                dmgBonusMul += n * propsPrct11;
            }
        }
        if (atk.hasAffix("MoreDamage")) {
            var countAffix2: Int = atk.countAffix("MoreDamage");
            var propsPrct2: Null<Float> = (cast Data.affix.byId.get("MoreDamage") : Rows.AffixRow).props.prct;
            var propsPrct17: Float;
            var rangeRng2: libs.Rand = null;
            var rangeDeterministic2: Bool = false;
            if (propsPrct2 == null) {
                propsPrct17 = 0.0;
            } else {
                var typeof3: Type.ValueType;
                typeof3 = Type.typeof(propsPrct2);
                switch (typeof3) {
                    case TInt, TFloat:
                        propsPrct17 = cast(propsPrct2, Float);
                    case TBool:
                        propsPrct17 = (cast(propsPrct2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var425):
                        if (var425 != hl.types.ArrayBase) {
                            if (var425 != String) {
                                propsPrct17 = 0.0;
                            } else {
                                var propsPrct18: String = (propsPrct2 == null ? null : Std.string(propsPrct2));
                                propsPrct17 = cast(Std.parseInt("0x" + propsPrct18.substr(1, 999)), Int);
                            }
                        } else {
                            var propsPrct19: Array<Float>;
                            propsPrct19 = cast cast propsPrct2;
                            if (propsPrct19.length == 1) {
                                if (!rangeDeterministic2 && !Cdb.NO_RANDOM) {
                                    var propsPrct20: Float;
                                    propsPrct20 = propsPrct19[0];
                                    var value4: Float;
                                    if (rangeRng2 == null) {
                                        value4 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed3: Float;
                                        seed3 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                        rangeRng2.seed = seed3;
                                        value4 = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value5: Float;
                                    value5 = propsPrct20 * value4;
                                    var propsPrct: Float = (Type.typeof(propsPrct19[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                    propsPrct17 = propsPrct;
                                } else {
                                    propsPrct17 = propsPrct19[0];
                                }
                            } else {
                                if (rangeDeterministic2) {
                                    propsPrct17 = (propsPrct19[0] + propsPrct19[1]) * 0.5;
                                } else {
                                    if (rangeRng2 == null) {
                                        var propsPrct21: Float;
                                        propsPrct21 = propsPrct19[0];
                                        var rangeUpper2: Float = propsPrct19[1];
                                        propsPrct17 = propsPrct21 + Math.random() * (rangeUpper2 - propsPrct21);
                                    } else {
                                        var propsPrct22: Float;
                                        propsPrct22 = propsPrct19[0];
                                        var seed4: Float;
                                        seed4 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                        rangeRng2.seed = seed4;
                                        propsPrct17 = propsPrct22 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct19[1] - propsPrct22);
                                    }
                                }
                            }
                        }
                    default:
                        propsPrct17 = 0.0;
                }
            }
            dmgBonusMul += countAffix2 * propsPrct17;
        }
        if (atk.hasAffix("DoubleDamage")) {
            n = atk.countAffix("DoubleDamage");
            if (n > 0) {
                var propsPrct3: Null<Float>;
                propsPrct3 = (cast Data.affix.byId.get("DoubleDamage") : Rows.AffixRow).props.prct;
                var propsPrct23: Float;
                var rangeRng3: libs.Rand = null;
                var rangeDeterministic3: Bool = false;
                if (propsPrct3 == null) {
                    propsPrct23 = 0.0;
                } else {
                    var typeof4: Type.ValueType;
                    typeof4 = Type.typeof(propsPrct3);
                    switch (typeof4) {
                        case TInt, TFloat:
                            propsPrct23 = cast(propsPrct3, Float);
                        case TBool:
                            propsPrct23 = (cast(propsPrct3, Bool) == true ? 1.0 : 0.0);
                        case TClass(var581):
                            if (var581 != hl.types.ArrayBase) {
                                if (var581 != String) {
                                    propsPrct23 = 0.0;
                                } else {
                                    var propsPrct24: String = (propsPrct3 == null ? null : Std.string(propsPrct3));
                                    propsPrct23 = cast(Std.parseInt("0x" + propsPrct24.substr(1, 999)), Int);
                                }
                            } else {
                                var propsPrct25: Array<Float>;
                                propsPrct25 = cast cast propsPrct3;
                                if (propsPrct25.length == 1) {
                                    if (!rangeDeterministic3 && !Cdb.NO_RANDOM) {
                                        var propsPrct26: Float;
                                        propsPrct26 = propsPrct25[0];
                                        var value7: Float;
                                        if (rangeRng3 == null) {
                                            value7 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed5: Float;
                                            seed5 = (rangeRng3.seed * 16807.0) % 2147483647.0;
                                            rangeRng3.seed = seed5;
                                            value7 = 0.9 + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value8: Float;
                                        value8 = propsPrct26 * value7;
                                        var propsPrct: Float = (Type.typeof(propsPrct25[0]) == Type.ValueType.TInt ? Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) : value8);
                                        propsPrct23 = propsPrct;
                                    } else {
                                        propsPrct23 = propsPrct25[0];
                                    }
                                } else {
                                    if (rangeDeterministic3) {
                                        propsPrct23 = (propsPrct25[0] + propsPrct25[1]) * 0.5;
                                    } else {
                                        if (rangeRng3 == null) {
                                            var propsPrct27: Float;
                                            propsPrct27 = propsPrct25[0];
                                            var rangeUpper3: Float = propsPrct25[1];
                                            propsPrct23 = propsPrct27 + Math.random() * (rangeUpper3 - propsPrct27);
                                        } else {
                                            var propsPrct28: Float;
                                            propsPrct28 = propsPrct25[0];
                                            var seed6: Float;
                                            seed6 = (rangeRng3.seed * 16807.0) % 2147483647.0;
                                            rangeRng3.seed = seed6;
                                            propsPrct23 = propsPrct28 + ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct25[1] - propsPrct28);
                                        }
                                    }
                                }
                            }
                        default:
                            propsPrct23 = 0.0;
                    }
                }
                dmgBonusMul += n * propsPrct23;
            }
        }
        if (atk.hasAffix("DoubleDamageFree")) {
            n = atk.countAffix("DoubleDamageFree");
            if (n > 0) {
                var propsPrct4: Null<Float>;
                propsPrct4 = (cast Data.affix.byId.get("DoubleDamageFree") : Rows.AffixRow).props.prct;
                var propsPrct29: Float;
                var rangeRng4: libs.Rand = null;
                var rangeDeterministic4: Bool = false;
                if (propsPrct4 == null) {
                    propsPrct29 = 0.0;
                } else {
                    var typeof5: Type.ValueType;
                    typeof5 = Type.typeof(propsPrct4);
                    switch (typeof5) {
                        case TInt, TFloat:
                            propsPrct29 = cast(propsPrct4, Float);
                        case TBool:
                            propsPrct29 = (cast(propsPrct4, Bool) == true ? 1.0 : 0.0);
                        case TClass(var737):
                            if (var737 != hl.types.ArrayBase) {
                                if (var737 != String) {
                                    propsPrct29 = 0.0;
                                } else {
                                    var propsPrct30: String = (propsPrct4 == null ? null : Std.string(propsPrct4));
                                    propsPrct29 = cast(Std.parseInt("0x" + propsPrct30.substr(1, 999)), Int);
                                }
                            } else {
                                var propsPrct31: Array<Float>;
                                propsPrct31 = cast cast propsPrct4;
                                if (propsPrct31.length == 1) {
                                    if (!rangeDeterministic4 && !Cdb.NO_RANDOM) {
                                        var propsPrct32: Float;
                                        propsPrct32 = propsPrct31[0];
                                        var value10: Float;
                                        if (rangeRng4 == null) {
                                            value10 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed7: Float;
                                            seed7 = (rangeRng4.seed * 16807.0) % 2147483647.0;
                                            rangeRng4.seed = seed7;
                                            value10 = 0.9 + ((Std.int(seed7) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value11: Float;
                                        value11 = propsPrct32 * value10;
                                        var propsPrct: Float = (Type.typeof(propsPrct31[0]) == Type.ValueType.TInt ? Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) : value11);
                                        propsPrct29 = propsPrct;
                                    } else {
                                        propsPrct29 = propsPrct31[0];
                                    }
                                } else {
                                    if (rangeDeterministic4) {
                                        propsPrct29 = (propsPrct31[0] + propsPrct31[1]) * 0.5;
                                    } else {
                                        if (rangeRng4 == null) {
                                            var propsPrct33: Float;
                                            propsPrct33 = propsPrct31[0];
                                            var rangeUpper4: Float = propsPrct31[1];
                                            propsPrct29 = propsPrct33 + Math.random() * (rangeUpper4 - propsPrct33);
                                        } else {
                                            var propsPrct34: Float;
                                            propsPrct34 = propsPrct31[0];
                                            var seed8: Float;
                                            seed8 = (rangeRng4.seed * 16807.0) % 2147483647.0;
                                            rangeRng4.seed = seed8;
                                            propsPrct29 = propsPrct34 + ((Std.int(seed8) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct31[1] - propsPrct34);
                                        }
                                    }
                                }
                            }
                        default:
                            propsPrct29 = 0.0;
                    }
                }
                dmgBonusMul += n * propsPrct29;
            }
        }
        if (atk.hasAffix("QuadDamageFree")) {
            n = atk.countAffix("QuadDamageFree");
            if (n > 0) {
                var propsPrct5: Null<Float>;
                propsPrct5 = (cast Data.affix.byId.get("QuadDamageFree") : Rows.AffixRow).props.prct;
                var propsPrct35: Float;
                var rangeRng5: libs.Rand = null;
                var rangeDeterministic5: Bool = false;
                if (propsPrct5 == null) {
                    propsPrct35 = 0.0;
                } else {
                    var typeof6: Type.ValueType;
                    typeof6 = Type.typeof(propsPrct5);
                    switch (typeof6) {
                        case TInt, TFloat:
                            propsPrct35 = cast(propsPrct5, Float);
                        case TBool:
                            propsPrct35 = (cast(propsPrct5, Bool) == true ? 1.0 : 0.0);
                        case TClass(var893):
                            if (var893 != hl.types.ArrayBase) {
                                if (var893 != String) {
                                    propsPrct35 = 0.0;
                                } else {
                                    var propsPrct36: String = (propsPrct5 == null ? null : Std.string(propsPrct5));
                                    propsPrct35 = cast(Std.parseInt("0x" + propsPrct36.substr(1, 999)), Int);
                                }
                            } else {
                                var propsPrct37: Array<Float>;
                                propsPrct37 = cast cast propsPrct5;
                                if (propsPrct37.length == 1) {
                                    if (!rangeDeterministic5 && !Cdb.NO_RANDOM) {
                                        var propsPrct38: Float;
                                        propsPrct38 = propsPrct37[0];
                                        var value13: Float;
                                        if (rangeRng5 == null) {
                                            value13 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed9: Float;
                                            seed9 = (rangeRng5.seed * 16807.0) % 2147483647.0;
                                            rangeRng5.seed = seed9;
                                            value13 = 0.9 + ((Std.int(seed9) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value14: Float;
                                        value14 = propsPrct38 * value13;
                                        var propsPrct: Float = (Type.typeof(propsPrct37[0]) == Type.ValueType.TInt ? Std.int((value14 > 0.0 ? value14 + 0.5 : (value14 < 0.0 ? value14 - 0.5 : 0.0))) : value14);
                                        propsPrct35 = propsPrct;
                                    } else {
                                        propsPrct35 = propsPrct37[0];
                                    }
                                } else {
                                    if (rangeDeterministic5) {
                                        propsPrct35 = (propsPrct37[0] + propsPrct37[1]) * 0.5;
                                    } else {
                                        if (rangeRng5 == null) {
                                            var propsPrct39: Float;
                                            propsPrct39 = propsPrct37[0];
                                            var rangeUpper5: Float = propsPrct37[1];
                                            propsPrct35 = propsPrct39 + Math.random() * (rangeUpper5 - propsPrct39);
                                        } else {
                                            var propsPrct40: Float;
                                            propsPrct40 = propsPrct37[0];
                                            var seed10: Float;
                                            seed10 = (rangeRng5.seed * 16807.0) % 2147483647.0;
                                            rangeRng5.seed = seed10;
                                            propsPrct35 = propsPrct40 + ((Std.int(seed10) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct37[1] - propsPrct40);
                                        }
                                    }
                                }
                            }
                        default:
                            propsPrct35 = 0.0;
                    }
                }
                dmgBonusMul += n * propsPrct35;
            }
        }
        if (atk.hasAffix("HeavyDamage")) {
            var propsPrct6: Null<Float> = (cast Data.affix.byId.get("HeavyDamage") : Rows.AffixRow).props.prct;
            var propsPrct41: Float;
            var rangeRng6: libs.Rand = null;
            var rangeDeterministic6: Bool = false;
            if (propsPrct6 == null) {
                propsPrct41 = 0.0;
            } else {
                var typeof7: Type.ValueType;
                typeof7 = Type.typeof(propsPrct6);
                switch (typeof7) {
                    case TInt, TFloat:
                        propsPrct41 = cast(propsPrct6, Float);
                    case TBool:
                        propsPrct41 = (cast(propsPrct6, Bool) == true ? 1.0 : 0.0);
                    case TClass(var1047):
                        if (var1047 != hl.types.ArrayBase) {
                            if (var1047 != String) {
                                propsPrct41 = 0.0;
                            } else {
                                var propsPrct42: String = (propsPrct6 == null ? null : Std.string(propsPrct6));
                                propsPrct41 = cast(Std.parseInt("0x" + propsPrct42.substr(1, 999)), Int);
                            }
                        } else {
                            var propsPrct43: Array<Float>;
                            propsPrct43 = cast cast propsPrct6;
                            if (propsPrct43.length == 1) {
                                if (!rangeDeterministic6 && !Cdb.NO_RANDOM) {
                                    var propsPrct44: Float;
                                    propsPrct44 = propsPrct43[0];
                                    var value16: Float;
                                    if (rangeRng6 == null) {
                                        value16 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed11: Float;
                                        seed11 = (rangeRng6.seed * 16807.0) % 2147483647.0;
                                        rangeRng6.seed = seed11;
                                        value16 = 0.9 + ((Std.int(seed11) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value17: Float;
                                    value17 = propsPrct44 * value16;
                                    var propsPrct: Float = (Type.typeof(propsPrct43[0]) == Type.ValueType.TInt ? Std.int((value17 > 0.0 ? value17 + 0.5 : (value17 < 0.0 ? value17 - 0.5 : 0.0))) : value17);
                                    propsPrct41 = propsPrct;
                                } else {
                                    propsPrct41 = propsPrct43[0];
                                }
                            } else {
                                if (rangeDeterministic6) {
                                    propsPrct41 = (propsPrct43[0] + propsPrct43[1]) * 0.5;
                                } else {
                                    if (rangeRng6 == null) {
                                        var propsPrct45: Float;
                                        propsPrct45 = propsPrct43[0];
                                        var rangeUpper6: Float = propsPrct43[1];
                                        propsPrct41 = propsPrct45 + Math.random() * (rangeUpper6 - propsPrct45);
                                    } else {
                                        var propsPrct46: Float;
                                        propsPrct46 = propsPrct43[0];
                                        var seed12: Float;
                                        seed12 = (rangeRng6.seed * 16807.0) % 2147483647.0;
                                        rangeRng6.seed = seed12;
                                        propsPrct41 = propsPrct46 + ((Std.int(seed12) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct43[1] - propsPrct46);
                                    }
                                }
                            }
                        }
                    default:
                        propsPrct41 = 0.0;
                }
            }
            dmgBonusMul += propsPrct41;
        }
        if (atk.hasAffix("HeavyDamageRare")) {
            var propsPrct7: Null<Float> = (cast Data.affix.byId.get("HeavyDamageRare") : Rows.AffixRow).props.prct;
            var propsPrct47: Float;
            var rangeRng7: libs.Rand = null;
            var rangeDeterministic7: Bool = false;
            if (propsPrct7 == null) {
                propsPrct47 = 0.0;
            } else {
                var typeof8: Type.ValueType;
                typeof8 = Type.typeof(propsPrct7);
                switch (typeof8) {
                    case TInt, TFloat:
                        propsPrct47 = cast(propsPrct7, Float);
                    case TBool:
                        propsPrct47 = (cast(propsPrct7, Bool) == true ? 1.0 : 0.0);
                    case TClass(var1199):
                        if (var1199 != hl.types.ArrayBase) {
                            if (var1199 != String) {
                                propsPrct47 = 0.0;
                            } else {
                                var propsPrct48: String = (propsPrct7 == null ? null : Std.string(propsPrct7));
                                propsPrct47 = cast(Std.parseInt("0x" + propsPrct48.substr(1, 999)), Int);
                            }
                        } else {
                            var propsPrct49: Array<Float>;
                            propsPrct49 = cast cast propsPrct7;
                            if (propsPrct49.length == 1) {
                                if (!rangeDeterministic7 && !Cdb.NO_RANDOM) {
                                    var propsPrct50: Float;
                                    propsPrct50 = propsPrct49[0];
                                    var value19: Float;
                                    if (rangeRng7 == null) {
                                        value19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed13: Float;
                                        seed13 = (rangeRng7.seed * 16807.0) % 2147483647.0;
                                        rangeRng7.seed = seed13;
                                        value19 = 0.9 + ((Std.int(seed13) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value20: Float;
                                    value20 = propsPrct50 * value19;
                                    var propsPrct: Float = (Type.typeof(propsPrct49[0]) == Type.ValueType.TInt ? Std.int((value20 > 0.0 ? value20 + 0.5 : (value20 < 0.0 ? value20 - 0.5 : 0.0))) : value20);
                                    propsPrct47 = propsPrct;
                                } else {
                                    propsPrct47 = propsPrct49[0];
                                }
                            } else {
                                if (rangeDeterministic7) {
                                    propsPrct47 = (propsPrct49[0] + propsPrct49[1]) * 0.5;
                                } else {
                                    if (rangeRng7 == null) {
                                        var propsPrct51: Float;
                                        propsPrct51 = propsPrct49[0];
                                        var rangeUpper7: Float = propsPrct49[1];
                                        propsPrct47 = propsPrct51 + Math.random() * (rangeUpper7 - propsPrct51);
                                    } else {
                                        var propsPrct52: Float;
                                        propsPrct52 = propsPrct49[0];
                                        var seed14: Float;
                                        seed14 = (rangeRng7.seed * 16807.0) % 2147483647.0;
                                        rangeRng7.seed = seed14;
                                        propsPrct47 = propsPrct52 + ((Std.int(seed14) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct49[1] - propsPrct52);
                                    }
                                }
                            }
                        }
                    default:
                        propsPrct47 = 0.0;
                }
            }
            dmgBonusMul += propsPrct47;
        }
        if (atk.hitResult == HitResult.Critical && atk.hasAffix("SuperCrit")) {
            var countAffix3: Int = atk.countAffix("SuperCrit");
            var propsPrct8: Float = cast((cast Data.affix.byId.get("SuperCrit") : Rows.AffixRow).props.prct, Float);
            dmgBonusMul += countAffix3 * propsPrct8;
        }
        if (atk.hitResult == HitResult.Critical && atk.hasAffix("HeavyCrit")) {
            var countAffix4: Int = atk.countAffix("HeavyCrit");
            var propsPrct9: Float = cast((cast Data.affix.byId.get("HeavyCrit") : Rows.AffixRow).props.prct, Float);
            dmgBonusMul += countAffix4 * propsPrct9;
        }
        if (atk.hitResult == HitResult.Critical && atk.hasAffix("MegaCrit")) {
            var countAffix5: Int = atk.countAffix("MegaCrit");
            var propsPrct10: Float = cast((cast Data.affix.byId.get("MegaCrit") : Rows.AffixRow).props.prct, Float);
            dmgBonusMul += countAffix5 * propsPrct10;
        }
        return dmgBonusMul;
    }

    public function computeBonusAdd(atk: tool.atk.AttackData): Float {
        return 0.0;
    }

    public function computeReduceMul(atk: tool.atk.AttackData): Float {
        var dmgReduceMul: Float = 1.0;
        dmgReduceMul *= this.parent.getDamageReduction(atk);
        if (atk.carrier != null && atk.hitResult == HitResult.Partial && this.parent.affects[99].length > 0) {
            dmgReduceMul *= 1.0 - this.parent.getHighestAffectValue(99);
        } else if (atk.hitResult == HitResult.Partial && this.parent.affects[98].length > 0) {
            dmgReduceMul *= 1.0 - this.parent.getHighestAffectValue(98);
        } else if (atk.hitResult == HitResult.Partial && this.parent.affects[101].length > 0) {
            dmgReduceMul *= 1.0 - this.parent.getHighestAffectValue(101);
        }
        if (this.parent.affects[120].length > 0) {
            dmgReduceMul *= 1.0 - this.parent.getHighestAffectValue(120);
        }
        return dmgReduceMul;
    }

    public function computeDamageCap(atk: tool.atk.AttackData): Float {
        return -1.0;
    }

    public function computeDamageNegation(atk: tool.atk.AttackData): Float {
        return 0.0;
    }

    public function preHitResultUpdate(atk: tool.atk.AttackData): Void {
    }

    public function applyHit(atk: tool.atk.AttackData): Void {
        if (atk.affixes != null) {
            for (a in atk.affixes) {
                this.parent.addReceivedAffix(a);
            }
        }
        this.parent.applyAttackResult(atk);
    }

    public function applyMiss(atk: tool.atk.AttackData): Void {
        this.parent.onAttackMissed(atk);
    }

    public function postHitResultUpdate(atk: tool.atk.AttackData): Void {
        if (atk.isSuccess() && atk.targetFreezeCast > 0.0 && !atk.hasTag(5)) {
            this.parent.setAffectS(9, atk.targetFreezeCast);
        }
        if (this.parent.affects[86].length > 0) {
            this.parent.removeAllAffects(86);
        }
        if (atk.isSuccess()) {
            var flag: Bool;
            if (!atk.hasTag(27) && atk.hasAffix("PoisonOnHit")) {
                var parentCd: tool.Cooldown = this.parent.cd;
                var parentCd2: tool.Cooldown = this.parent.cd;
                var value: Float = cast((cast Data.affix.byId.get("PoisonOnHit") : Rows.AffixRow).props.coolDown, Float) * parentCd2.baseFps;
                var flag2: Bool;
                if (parentCd.has("poisonAffixAdd")) {
                    flag2 = true;
                } else {
                    var ffloor: Float = Math.ffloor(value * 1000.0);
                    ffloor /= 1000.0;
                    var toolCdInst: tool.Cooldown.ToolCdInst = parentCd.fastCheck.get(parentCd.key("poisonAffixAdd"));
                    if (!(toolCdInst != null && ffloor < toolCdInst.frames && false)) {
                        if (ffloor <= 0.0 && toolCdInst != null) {
                            if (toolCdInst != null) {
                                parentCd.cdList.remove(toolCdInst);
                                toolCdInst.frames = 0.0;
                                parentCd.fastCheck.remove(toolCdInst.k);
                            }
                        } else {
                            if (toolCdInst != null) {
                                toolCdInst.frames = ffloor;
                            } else {
                                var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(-1923088384, ffloor);
                                parentCd.fastCheck.set(parentCd.key("poisonAffixAdd"), cdInst);
                                parentCd.cdList.push(cdInst);
                            }
                        }
                    }
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            if (flag) {
                var parent2: Entity = this.parent;
                var propsDuration: Float;
                parent2.setAffectS(90, cast((cast Data.affix.byId.get("PoisonOnHit") : Rows.AffixRow).props.duration, Float), Const.scaleHeroValueToTier((cast Data.affix.byId.get("PoisonOnHit") : Rows.AffixRow).props.dps, atk.sourceTier) * atk.dmgMultiplier, null);
            }
            var flag3: Bool;
            if (atk.hasAffix("BleedOnHit")) {
                var parentCd3: tool.Cooldown = this.parent.cd;
                var parentCd4: tool.Cooldown = this.parent.cd;
                var value2: Float = cast((cast Data.affix.byId.get("BleedOnHit") : Rows.AffixRow).props.coolDown, Float) * parentCd4.baseFps;
                var flag4: Bool;
                if (parentCd3.has("bleedAffixAdd")) {
                    flag4 = true;
                } else {
                    var ffloor2: Float = Math.ffloor(value2 * 1000.0);
                    ffloor2 /= 1000.0;
                    var toolCdInst: tool.Cooldown.ToolCdInst = parentCd3.fastCheck.get(parentCd3.key("bleedAffixAdd"));
                    if (!(toolCdInst != null && ffloor2 < toolCdInst.frames && false)) {
                        if (ffloor2 <= 0.0 && toolCdInst != null) {
                            if (toolCdInst != null) {
                                parentCd3.cdList.remove(toolCdInst);
                                toolCdInst.frames = 0.0;
                                parentCd3.fastCheck.remove(toolCdInst.k);
                            }
                        } else {
                            if (toolCdInst != null) {
                                toolCdInst.frames = ffloor2;
                            } else {
                                var cdInst2: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(-1920991232, ffloor2);
                                parentCd3.fastCheck.set(parentCd3.key("bleedAffixAdd"), cdInst2);
                                parentCd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    flag4 = false;
                }
                flag3 = !flag4;
            } else {
                flag3 = false;
            }
            if (flag3) {
                var parent3: Entity = this.parent;
                var propsDuration2: Float;
                parent3.setAffectS(89, cast((cast Data.affix.byId.get("BleedOnHit") : Rows.AffixRow).props.duration, Float), Const.scaleHeroValueToTier((cast Data.affix.byId.get("BleedOnHit") : Rows.AffixRow).props.dps, atk.sourceTier) * atk.dmgMultiplier, null);
            }
            var flag5: Bool;
            if (atk.hasAffix("FireOnHit")) {
                var parentCd5: tool.Cooldown = this.parent.cd;
                var parentCd6: tool.Cooldown = this.parent.cd;
                var value3: Float = cast((cast Data.affix.byId.get("FireOnHit") : Rows.AffixRow).props.coolDown, Float) * parentCd6.baseFps;
                var flag6: Bool;
                if (parentCd5.has("fireAffixAdd")) {
                    flag6 = true;
                } else {
                    var ffloor3: Float = Math.ffloor(value3 * 1000.0);
                    ffloor3 /= 1000.0;
                    var toolCdInst: tool.Cooldown.ToolCdInst = parentCd5.fastCheck.get(parentCd5.key("fireAffixAdd"));
                    if (!(toolCdInst != null && ffloor3 < toolCdInst.frames && false)) {
                        if (ffloor3 <= 0.0 && toolCdInst != null) {
                            if (toolCdInst != null) {
                                parentCd5.cdList.remove(toolCdInst);
                                toolCdInst.frames = 0.0;
                                parentCd5.fastCheck.remove(toolCdInst.k);
                            }
                        } else {
                            if (toolCdInst != null) {
                                toolCdInst.frames = ffloor3;
                            } else {
                                var cdInst3: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(-1918894080, ffloor3);
                                parentCd5.fastCheck.set(parentCd5.key("fireAffixAdd"), cdInst3);
                                parentCd5.cdList.push(cdInst3);
                            }
                        }
                    }
                    flag6 = false;
                }
                flag5 = !flag6;
            } else {
                flag5 = false;
            }
            if (flag5) {
                var parent4: Entity = this.parent;
                var propsDuration3: Float;
                parent4.setAffectS(88, cast((cast Data.affix.byId.get("FireOnHit") : Rows.AffixRow).props.duration, Float), Const.scaleHeroValueToTier((cast Data.affix.byId.get("FireOnHit") : Rows.AffixRow).props.dps, atk.sourceTier) * atk.dmgMultiplier, null);
            }
            var flag7: Bool;
            if (atk.hasAffix("SuperBleedOnCrit") && atk.hitResult == HitResult.Critical) {
                var parentCd7: tool.Cooldown = this.parent.cd;
                var parentCd8: tool.Cooldown = this.parent.cd;
                var frames: Float = cast((cast Data.affix.byId.get("SuperBleedOnCrit") : Rows.AffixRow).props.coolDown, Float) * parentCd8.baseFps;
                var flag8: Bool;
                if (parentCd7.has("bleedAffixAdd")) {
                    flag8 = true;
                } else {
                    parentCd7.setF("bleedAffixAdd", frames, false);
                    flag8 = false;
                }
                flag7 = !flag8;
            } else {
                flag7 = false;
            }
            if (flag7) {
                var parent5: Entity = this.parent;
                var propsDuration4: Float;
                parent5.setAffectS(130, cast((cast Data.affix.byId.get("SuperBleedOnCrit") : Rows.AffixRow).props.duration, Float), Const.scaleHeroValueToTier((cast Data.affix.byId.get("SuperBleedOnCrit") : Rows.AffixRow).props.dps, atk.sourceTier) * atk.dmgMultiplier, null);
            }
            if (atk.hasAffix("Oil")) {
                this.parent.setAffectS(94, cast((cast Data.affix.byId.get("Oil") : Rows.AffixRow).props.duration, Float), cast 0, null);
            }
            if (atk.hasAffix("RandomEffect")) {
                var random: Int = Std.random(9);
                var value5: Float;
                var propsDuration5: Null<Float>;
                var value6: Float;
                var propsDuration6: Null<Float>;
                var value7: Float;
                var propsDuration7: Null<Float>;
                switch (random) {
                    case 0:
                        this.parent.setAffectS(8, cast((cast Data.affix.byId.get("HeavyStun") : Rows.AffixRow).props.duration, Float) * this.parent.getDiminishingFactor(6, 5, 12, null));
                    case 1:
                        this.parent.setAffectS(15, cast((cast Data.affix.byId.get("DeathRoot") : Rows.AffixRow).props.duration, Float));
                    case 2:
                        this.parent.setAffectS(23, cast((cast Data.affix.byId.get("DeathFreeze") : Rows.AffixRow).props.duration, Float));
                    case 3:
                        this.parent.setAffectS(133, cast((cast Data.affix.byId.get("HeavyDeathThaw") : Rows.AffixRow).props.duration, Float), cast 1, null);
                    case 4:
                        var parent6: Entity = this.parent;
                        parent6.setAffectS(88, Const.scaleHeroValueToTier((cast Data.affix.byId.get("FireOnHit") : Rows.AffixRow).props.dps, atk.sourceTier) * atk.dmgMultiplier, (cast Data.affix.byId.get("FireOnHit") : Rows.AffixRow).props.duration, null);
                    case 5:
                        this.parent.setAffectS(94, cast((cast Data.affix.byId.get("Oil") : Rows.AffixRow).props.duration, Float), cast 0, null);
                    case 6:
                        var parent7: Entity = this.parent;
                        parent7.setAffectS(90, Const.scaleHeroValueToTier((cast Data.affix.byId.get("PoisonOnHit") : Rows.AffixRow).props.dps, atk.sourceTier) * atk.dmgMultiplier, (cast Data.affix.byId.get("PoisonOnHit") : Rows.AffixRow).props.duration, null);
                    case 7:
                        var parent8: Entity = this.parent;
                        parent8.setAffectS(89, Const.scaleHeroValueToTier((cast Data.affix.byId.get("BleedOnHit") : Rows.AffixRow).props.dps, atk.sourceTier) * atk.dmgMultiplier, (cast Data.affix.byId.get("BleedOnHit") : Rows.AffixRow).props.duration, null);
                    case 8:
                        this.parent.setAffectS(91, Const.scaleHeroValueToTier((cast Data.affix.byId.get("RandomEffect") : Rows.AffixRow).props.power, atk.sourceTier) * atk.dmgMultiplier, cast 3, null);
                    default:
                        tool.log.LogUtils.logError("Random effect length too large, pls change irnd range", cast { fileName: "src/tool/atk/AttackTarget.hx", lineNumber: 319, className: "tool.atk.AttackTargetImpl", methodName: "postHitResultUpdate" });
                }
            }
            if (this.parent._level != null && atk.hasAffix("PoisonCloudOnHit")) {
                var inf: Rows.AffixRow;
                inf = Data.affix.byId.get("PoisonCloudOnHit");
                Bresenham.iterateDisc(this.parent.cx, this.parent.cy, Std.int(cast(inf.props.radius, Float)), function(x: Int, y: Int): Void {
                    if (this.parent.sightCheckCase(x, y, false, null)) {
                        this.parent._level.addAreaAffectS(x, y, (0.7 + Math.random() * 0.5) * cast(inf.props.aoeDuration, Float), 90, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, atk.sourceTier) * atk.dmgMultiplier, null);
                    }
                });
            }
            if (atk.hasAffix("AmmoRetrieval")) {
                en.loot.Ammo.dropFromEntity(this.parent, null, true);
            }
        }
    }

    public function isFrontBlockingAttack(atk: tool.atk.AttackData): Bool {
        if (!this.parent.isUnconscious()) {
            if (this.parent.affects[96].length > 0) {
                if (this.isFacingAttack(atk)) {
                    return true;
                }
                return false;
            }
        }
        return false;
    }

    public function isBackBlockingAttack(atk: tool.atk.AttackData): Bool {
        if (this.parent.affects[97].length <= 0) {
            return false;
        }
        if (this.isFacingAttack(atk)) {
            return false;
        }
        return true;
    }

    public function isFacingAttack(atk: tool.atk.AttackData): Bool {
        var source: Entity = (atk.carrier != null ? atk.carrier : atk.source);
        if (source != null && Std.is(source, en.Bullet)) {
            var ang: Float = Math.atan2(source.dy + source.bdy, source.dx + source.bdx);
            var pi: Float = (this.parent.dir == 1 ? Math.PI : 0.0);
            var ang2: Float = ang;
            while (ang2 < -3.141592653589793) {
                ang2 += 6.283185307179586;
            }
            while (ang2 > 3.141592653589793) {
                ang2 -= 6.283185307179586;
            }
            var pi2: Float = pi;
            while (pi2 < -3.141592653589793) {
                pi2 += 6.283185307179586;
            }
            while (pi2 > 3.141592653589793) {
                pi2 -= 6.283185307179586;
            }
            var value: Float = ang2 - pi2;
            while (value < -3.141592653589793) {
                value += 6.283185307179586;
            }
            while (value > 3.141592653589793) {
                value -= 6.283185307179586;
            }
            if (Math.PI * 0.4 >= (value < 0.0 ? -value : value)) {
                return true;
            }
            return false;
        }
        var flag: Bool;
        if (source != null) {
            var parent: Entity = this.parent;
            var dir: Int = (source == null ? parent.dir : ((source.cx + source.xr) * 24.0 < (parent.cx + parent.xr) * 24.0 ? -1 : 1));
            flag = dir == this.parent.dir;
        } else {
            flag = false;
        }
        if (flag) {
            return true;
        }
        return false;
    }

    public function onAffectChange(x: Int, isActive: Bool): Void {
    }
}

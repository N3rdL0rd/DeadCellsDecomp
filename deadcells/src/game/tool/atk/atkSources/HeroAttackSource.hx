// This file has been completely decompiled.
package tool.atk.atkSources;
class HeroAttackSource extends tool.atk.AttackSource.AttackSourceImpl<en.Hero> {
    public var invisibilityDmgBonus: Float;

    public function new(parent: en.Hero) {
        super(parent);
    }

    public override function onHitInit(atk: tool.atk.AttackData): Void {
        super.onHitInit(atk);
        var parent2: en.Hero = this.parent;
        if (parent2 == null) {
            this.parent = (this.parent : en.Hero);
        }
        var parent3: en.Hero = this.parent;
        if (parent3.life > 0 && !parent3.destroyed) {
            this.parent.onCombatAction();
        }
    }

    public override function updateAffixes(atk: tool.atk.AttackData): Void {
        super.updateAffixes(atk);
        if (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) {
            if (this.parent.affects[82].length > 0) {
                atk.addAffix("PoisonOnHit");
            }
        }
    }

    public override function preAttack(atk: tool.atk.AttackData): Void {
        super.preAttack(atk);
        if (!atk.hasTag(29)) {
            if (this.parent.affects[48].length > 0 && this.parent.affects[123].length > 0) {
                this.invisibilityDmgBonus = this.parent.getHighestAffectValue(123);
            } else if (atk.carrier != null) {
                var carrier: Entity = (atk.carrier != null ? atk.carrier : atk.source);
                if (carrier.affects[123].length > 0) {
                    this.invisibilityDmgBonus = (atk.carrier != null ? atk.carrier : atk.source).getHighestAffectValue(123);
                } else {
                    this.invisibilityDmgBonus = 0.0;
                }
            } else {
                this.invisibilityDmgBonus = 0.0;
            }
            this.parent.onInvisibilityBreakingAction();
        }
    }

    public override function computeBonusMul(atk: tool.atk.AttackData, target: Entity): Float {
        var dmgBonusMul: Float = super.computeBonusMul(atk, target);
        if (this.parent.affects[52].length > 0) {
            dmgBonusMul += cast((cast Data.affix.byId.get("DeployedDmg") : Rows.AffixRow).props.prct, Float);
        }
        if (this.parent.affects[51].length > 0) {
            dmgBonusMul += cast((cast Data.item.byId.get("HeavyTurret") : Rows.ItemRow2).props.prct, Float);
        }
        if (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) {
            if (this.parent.affects[112].length > 0) {
                dmgBonusMul += this.parent.getHighestAffectValue(112);
            }
        }
        if (atk.hitResult != HitResult.Block && this.invisibilityDmgBonus > 0.0) {
            dmgBonusMul += this.invisibilityDmgBonus;
        }
        if (atk.hasAffix("GoldDamageBuff")) {
            var obj: Dynamic = cast((cast Data.affix.byId.get("GoldDamageBuff") : Rows.AffixRow).props.prct, Float) * this.parent._level.game.data.money / 100.0;
            var obj2: Float;
            var rangeRng: libs.Rand = null;
            var rangeDeterministic: Bool = false;
            if (obj == null) {
                obj2 = 0.0;
            } else {
                var typeof: Type.ValueType;
                typeof = Type.typeof(obj);
                switch (typeof) {
                    case TInt, TFloat:
                        obj2 = cast(obj, Float);
                    case TBool:
                        obj2 = (cast(obj, Bool) == true ? 1.0 : 0.0);
                    case TClass(var34):
                        if (var34 != hl.types.ArrayBase) {
                            if (var34 != String) {
                                obj2 = 0.0;
                            } else {
                                var obj3: String = (obj == null ? null : Std.string(obj));
                                obj2 = cast(Std.parseInt("0x" + obj3.substr(1, 999)), Int);
                            }
                        } else {
                            var obj4: Array<Float>;
                            obj4 = obj;
                            if (obj4.length == 1) {
                                if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                    var obj5: Float;
                                    obj5 = obj4[0];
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
                                    value2 = obj5 * value;
                                    var value3: Float = (Type.typeof(obj4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                    obj2 = value3;
                                } else {
                                    obj2 = obj4[0];
                                }
                            } else {
                                if (rangeDeterministic) {
                                    obj2 = (obj4[0] + obj4[1]) * 0.5;
                                } else {
                                    if (rangeRng == null) {
                                        var obj6: Float;
                                        obj6 = obj4[0];
                                        var rangeUpper: Float = obj4[1];
                                        obj2 = obj6 + Math.random() * (rangeUpper - obj6);
                                    } else {
                                        var obj7: Float;
                                        obj7 = obj4[0];
                                        var seed2: Float;
                                        seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                        rangeRng.seed = seed2;
                                        obj2 = obj7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (obj4[1] - obj7);
                                    }
                                }
                            }
                        }
                    default:
                        obj2 = 0.0;
                }
            }
            dmgBonusMul += obj2;
        }
        if (this.parent.affects[135].length > 0) {
            var inf: Rows.AffixRow = Data.affix.byId.get("MobiusString");
            dmgBonusMul += cast(inf.props.prct, Float) * this.parent.countAffect(135);
        }
        return dmgBonusMul;
    }

    public override function computeExtraBonusMul(atk: tool.atk.AttackData, target: Entity): Float {
        var extraMul: Float = super.computeExtraBonusMul(atk, target);
        if (!atk.hasTag(27)) {
            extraMul *= this.computePerksBonusMul(atk, target);
            extraMul *= this.computeAspectsBonusMul(atk, target);
        }
        return extraMul;
    }

    public function computePerksBonusMul(atk: tool.atk.AttackData, target: Entity): Float {
        var dist: Float;
        var distSq: Float;
        var isCloseRange: Bool;
        var inf: Rows.ItemRow2;
        var flag: Bool;
        var dmgBonusMulPerks: Float = 1.0;
        var self = this;
        var applyMutationDmgMult: ((String, Int) -> Void) = (itemKind2, affect) -> {
        var length: Int = self.parent.affects[affect].length;
        if (length > 0) {
            var inf: Rows.ItemRow2 = Data.item.byId.get(itemKind2);
            var scale: Float = cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * self.parent.getRelevantPerkTier(itemKind2);
            dmgBonusMulPerks += scale;
        }
        return;
    };
        var applyStackMutationDmgMult: ((String, Int) -> Void) = (itemKind2, affect) -> {
        var length: Int = self.parent.affects[affect].length;
        if (length > 0) {
            var inf: Rows.ItemRow2 = Data.item.byId.get(itemKind2);
            var scale: Float = (cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * self.parent.getRelevantPerkTier(itemKind2)) * self.parent.countAffect(affect);
            dmgBonusMulPerks += scale;
        }
        return;
    };
        applyStackMutationDmgMult("P_DmgKill", 132);
        applyMutationDmgMult("P_NoMobAround", 54);
        applyMutationDmgMult("P_CorruptedHealing", 55);
        applyMutationDmgMult("P_Hot", 56);
        applyMutationDmgMult("P_DmgRevenge", 57);
        applyMutationDmgMult("P_DeployedDmg", 58);
        applyStackMutationDmgMult("P_Food", 118);
        if (target != null) {
            var parent2: en.Hero = this.parent;
            if (target == null) {
                dist = 99999.0;
            } else {
                if (target == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = parent2.cx + parent2.xr - (target.cx + target.xr);
                    var footOffset: Float = 0.020833333333333332;
                    var parentCenterY: Float = parent2.cy + parent2.yr - footOffset * parent2.hei - (target.cy + target.yr - footOffset * target.hei);
                    distSq = dx * dx + parentCenterY * parentCenterY;
                }
                dist = Math.sqrt(distSq);
            }
            isCloseRange = dist <= (cast 4);
        } else {
            isCloseRange = false;
        }
        if (this.parent.inventory.hasItem("P_DmgNearRanged") && (atk.carrier != null || atk.hasTag(14)) && isCloseRange) {
            inf = Data.item.byId.get("P_DmgNearRanged");
            var prct: Float = cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * this.parent.getRelevantPerkTier("P_DmgNearRanged");
            var commonPropsScaledValueCap: Float = cast(inf.commonProps.scaledValueCap, Float);
            prct = ((prct < commonPropsScaledValueCap ? prct : commonPropsScaledValueCap));
            dmgBonusMulPerks += prct;
        }
        if (this.parent.inventory.hasItem("P_DemonicForce")) {
            var parent3: en.Hero = this.parent;
            flag = parent3.affects[32].length > 0 || parent3.hasWeaponEquipped("EvilSword") || parent3.hasWeaponEquippedInBackpack("EvilSword");
        } else {
            flag = false;
        }
        if (flag) {
            inf = Data.item.byId.get("P_DemonicForce");
            var prevCurseCounter: Int = this.parent.curseCounter - 1;
            var propsCount: Int = cast(inf.props.count, Int);
            var propsPrct: Float = cast(inf.props.prct, Float);
            var propsPrct2: Float = cast(inf.props.prct2, Float);
            var propsCount2: Int = (prevCurseCounter < 0 ? 0 : (propsCount < prevCurseCounter ? propsCount : prevCurseCounter));
            dmgBonusMulPerks += propsPrct + propsPrct2 * propsCount2;
        }
        return dmgBonusMulPerks;
    }

    public function computeAspectsBonusMul(atk: tool.atk.AttackData, target: Entity): Float {
        var dmgBonusMulAspect: Float = 1.0;
        var inf: Rows.ItemRow2;
        var mult: Float;
        if (this.parent.inventory.hasItem("ASP_Berzerker")) {
            inf = Data.item.byId.get("ASP_Berzerker");
            var hpDiff: Int = this.parent.maxLife - this.parent.life;
            var hpDiffPct: Float = 100 * hpDiff / this.parent.maxLife;
            mult = cast(inf.props.prct, Float) * hpDiffPct;
            dmgBonusMulAspect += mult;
        }
        if (this.parent.inventory.hasItem("ASP_GottaGoFast") && this.parent.hasAnySpeedBuff()) {
            inf = Data.item.byId.get("ASP_GottaGoFast");
            dmgBonusMulAspect += cast(inf.props.prct2, Float);
        }
        if (atk.dmgType == DamageType.Fire && this.parent.inventory.hasItem("ASP_Firestarter")) {
            inf = Data.item.byId.get("ASP_Firestarter");
            mult = 0.0;
            if (this.parent.affects[94].length > 0) {
                mult = cast(inf.props.prct2, Float);
            } else {
                mult = cast(inf.props.prct, Float);
            }
            dmgBonusMulAspect += mult;
        }
        if (this.parent.inventory.hasItem("ASP_Menagerie")) {
            inf = Data.item.byId.get("ASP_Menagerie");
            dmgBonusMulAspect += ((cast this.parent._level.entitiesByClass.get(48197) : Array<en.Pet>).length + (cast this.parent._level.entitiesByClass.get(35936) : Array<en.pet.PetMob>).length) * cast(inf.props.prct, Float) + (cast this.parent._level.entitiesByClass.get(43454) : Array<en.mob.S_HeroWorm>).length * cast(inf.props.prct2, Float);
        }
        var flag: Bool;
        if (this.parent.inventory.hasItem("ASP_Damned")) {
            var parent: en.Hero = this.parent;
            flag = parent.affects[32].length > 0 || parent.hasWeaponEquipped("EvilSword") || parent.hasWeaponEquippedInBackpack("EvilSword");
        } else {
            flag = false;
        }
        if (flag) {
            inf = Data.item.byId.get("ASP_Damned");
            dmgBonusMulAspect += cast(inf.props.prct, Float);
        }
        return dmgBonusMulAspect;
    }

    public override function computeBonusAdd(atk: tool.atk.AttackData, target: Entity): Float {
        var dmgScaledAdd: Float = super.computeBonusAdd(atk, target);
        if (this.parent.inventory.hasItem("P_SuperParry")) {
            if (atk.hasTag(13) || (atk.carrier != null && Std.is((atk.carrier != null ? atk.carrier : atk.source), en.bu.CounteredBullet))) {
                dmgScaledAdd += Const.scaleHeroValueToTier((cast Data.item.byId.get("P_SuperParry") : Rows.ItemRow2).props.power, this.parent.getRelevantPerkTier("P_SuperParry"));
            }
        }
        return dmgScaledAdd;
    }

    public override function onHit(atk: tool.atk.AttackData, target: Entity): Void {
        this.parent.onOwnAttackDealt(atk, target);
    }

    public override function postHitResultUpdate(atk: tool.atk.AttackData, target: Entity): Void {
        super.postHitResultUpdate(atk, target);
        var targetIsMob: Bool = Std.is(target, en.Mob);
        var inf: Rows.ItemRow2;
        if (targetIsMob && atk.hasTag(25)) {
            if ((atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && atk.hasAffix("CounterAttack")) {
                var inf: Rows.AffixRow;
                inf = Data.affix.byId.get("CounterAttack");
                this.parent.setAffectS(50, cast(inf.props.duration, Float));
            }
            if (this.parent.inventory.hasItem("P_DmgParry")) {
                inf = Data.item.byId.get("P_DmgParry");
                var propsPower: Dynamic = inf.props.power;
                var propsPower2: Float;
                var rangeRng: libs.Rand = null;
                var rangeDeterministic: Bool = false;
                if (propsPower == null) {
                    propsPower2 = 0.0;
                } else {
                    var typeof2: Type.ValueType = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            propsPower2 = cast(propsPower, Float);
                        case TBool:
                            propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                                var propsPower3: Array<Float> = propsPower;
                                if (propsPower3.length == 1) {
                                    if (rangeDeterministic || Cdb.NO_RANDOM) {
                                        propsPower2 = propsPower3[0];
                                    } else {
                                        var propsPower4: Float = propsPower3[0];
                                        var value: Float;
                                        var value2: Float;
                                        if (rangeRng == null) {
                                            value = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            value = 0.9 + rangeRng.rand() * 0.20000000000000007;
                                        }
                                        value2 = propsPower4 * value;
                                        var propsPower: Float;
                                        propsPower = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                        propsPower2 = propsPower;
                                    }
                                } else {
                                    if (rangeDeterministic) {
                                        propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                                    } else {
                                        if (rangeRng == null) {
                                            var propsPower5: Float = propsPower3[0];
                                            var rangeUpper: Float = propsPower3[1];
                                            propsPower2 = propsPower5 + Math.random() * (rangeUpper - propsPower5);
                                        } else {
                                            var propsPower6: Float = propsPower3[0];
                                            propsPower2 = propsPower6 + rangeRng.rand() * (propsPower3[1] - propsPower6);
                                        }
                                    }
                                }
                        case TClass(String):
                                    propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        case TClass(_):
                                    propsPower2 = 0.0;
                        default:
                            propsPower2 = 0.0;
                    }
                }
                var dmg: Float = Const.scaleHeroValueToTier(propsPower2, this.parent.getRelevantPerkTier(inf.id));
                this.parent.setAffectS(108, cast(inf.props.duration, Float), dmg, null);
                var cd2: tool.Cooldown = this.parent.cd;
                cd2.setF("ignoreShieldBuff", 1.0, false);
            }
            inf = Data.item.byId.get("P_HealOnParry");
            var flag: Bool = !(!atk.hasTag(18) && (atk.source == null || atk.carrier != null || atk.hasTag(14) || atk.hasTag(29)) || (cast target : en.Mob).isTrashMob() || !this.parent.inventory.hasItem("P_HealOnParry")) && !({
                var cd3: tool.Cooldown = this.parent.cd;
                var n: Int = -1776287744 | (target.__uid & 2097151);
                var frames: Float = cast(inf.props.duration, Float) * this.parent.cd.baseFps;
                var flag2: Bool;
                if (cd3.fastCheck.exists(n)) {
                    flag2 = true;
                } else {
                    cd3._setF(n, frames, false);
                    flag2 = false;
                }
                flag2;
            });
            if (flag) {
                var propsPrct: Null<Float> = inf.props.prct;
                var propsPrct2: Float;
                var rangeRng2: libs.Rand = null;
                var rangeDeterministic2: Bool = false;
                if (propsPrct == null) {
                    propsPrct2 = 0.0;
                } else {
                    var typeof3: Type.ValueType = Type.typeof(propsPrct);
                    switch (typeof3) {
                        case TInt, TFloat:
                            propsPrct2 = cast(propsPrct, Float);
                        case TBool:
                            propsPrct2 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                                var propsPrct3: Array<Float> = cast cast propsPrct;
                                if (propsPrct3.length == 1) {
                                    if (rangeDeterministic2 || Cdb.NO_RANDOM) {
                                        propsPrct2 = propsPrct3[0];
                                    } else {
                                        var propsPrct4: Float = propsPrct3[0];
                                        var value5: Float;
                                        if (rangeRng2 == null) {
                                            value5 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            value5 = 0.9 + rangeRng2.rand() * 0.20000000000000007;
                                        }
                                        var value6: Float = propsPrct4 * value5;
                                        var propsPrct: Float;
                                        propsPrct = (Type.typeof(propsPrct3[0]) == Type.ValueType.TInt ? Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) : value6);
                                        propsPrct2 = propsPrct;
                                    }
                                } else {
                                    if (rangeDeterministic2) {
                                        propsPrct2 = (propsPrct3[0] + propsPrct3[1]) * 0.5;
                                    } else {
                                        if (rangeRng2 == null) {
                                            var propsPrct5: Float = propsPrct3[0];
                                            var rangeUpper2: Float = propsPrct3[1];
                                            propsPrct2 = propsPrct5 + Math.random() * (rangeUpper2 - propsPrct5);
                                        } else {
                                            var propsPrct6: Float = propsPrct3[0];
                                            propsPrct2 = propsPrct6 + rangeRng2.rand() * (propsPrct3[1] - propsPrct6);
                                        }
                                    }
                                }
                        case TClass(String):
                                    propsPrct2 = cast(Std.parseInt("0x" + (propsPrct == null ? null : Std.string(propsPrct)).substr(1, 999)), Int);
                        case TClass(_):
                                    propsPrct2 = 0.0;
                        default:
                            propsPrct2 = 0.0;
                    }
                }
                var scaleValueToTier: Float = Const.scaleValueToTier(propsPrct2, this.parent.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float));
                var commonPropsScaledValueCap: Float = cast(inf.commonProps.scaledValueCap, Float);
                var pct: Float;
                pct = (scaleValueToTier < commonPropsScaledValueCap ? scaleValueToTier : commonPropsScaledValueCap);
                if (this.parent.inventory.hasItem("P_Health")) {
                    pct = 0.0;
                }
                var parent2: en.Hero = this.parent;
                var value8: Float = this.parent.maxLife * pct;
                var n2: Int;
                if (value8 > 0.0) {
                    var n3: Int = Std.int(value8 + 0.5);
                    n2 = (n3 < value8 ? n3 + 1 : n3);
                } else {
                    if (value8 < 0.0) {
                        var n4: Int = Std.int(value8 - 0.5);
                        n2 = (n4 < value8 ? n4 + 1 : n4);
                    } else {
                        n2 = 0;
                    }
                }
                new pow.Heal(parent2, n2, cast 1, 0.2);
            }
            if (this.parent.inventory.hasItem("P_CDR_Parry")) {
                inf = Data.item.byId.get("P_CDR_Parry");
                var parent3: en.Hero = this.parent;
                var relevantPerkTier: Int = this.parent.getRelevantPerkTier(inf.id);
                var scaledValueCap: Float;
                scaledValueCap = (inf.commonProps.scaledValueCap == null ? 999.0 : cast(inf.commonProps.scaledValueCap, Float));
                var value9: Float = cast(inf.commonProps.actcdr, Float) + (relevantPerkTier - 1) * cast(inf.commonProps.actcdrIncPerTier, Float);
                parent3.reduceAllActiveCooldowns((value9 < scaledValueCap ? value9 : scaledValueCap));
            }
            this.parent.onPerfectParry(atk);
        }
        if (this.parent.inventory.hasItem("P_CDR_Crit") && atk.hitResult == HitResult.Critical && targetIsMob && !this.parent.cd.has("cdrCritLimit")) {
            inf = Data.item.byId.get("P_CDR_Crit");
            var cd4: tool.Cooldown = this.parent.cd;
            cd4.setF("cdrCritLimit", cast(inf.props.effectCD, Float) * this.parent.cd.baseFps, false);
            var parent4: en.Hero = this.parent;
            var relevantPerkTier2: Int = this.parent.getRelevantPerkTier(inf.id);
            var scaledValueCap2: Float;
            scaledValueCap2 = (inf.commonProps.scaledValueCap == null ? 999.0 : cast(inf.commonProps.scaledValueCap, Float));
            var value10: Float = cast(inf.commonProps.actcdr, Float) + (relevantPerkTier2 - 1) * cast(inf.commonProps.actcdrIncPerTier, Float);
            parent4.reduceAllActiveCooldowns((value10 < scaledValueCap2 ? value10 : scaledValueCap2));
        }
        if (!this.parent.inventory.hasItem("P_Health")) {
            var parentAlive: Bool;
            if (atk.hasAffix("Leech") && (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && targetIsMob) {
                var parent5: en.Hero = this.parent;
                parentAlive = parent5.life > 0 && !parent5.destroyed;
            } else {
                parentAlive = false;
            }
            var a: Rows.AffixRow;
            if (parentAlive && !this.parent.cd.has("leechAffix") && atk.hitResult != HitResult.Block) {
                a = Data.affix.byId.get("Leech");
                var parent6: en.Hero = this.parent;
                var value11: Float = cast(a.props.prct, Float) * this.parent.maxLife;
                var n5: Int;
                if (value11 > 0.0) {
                    var n6: Int = Std.int(value11 + 0.5);
                    n5 = (n6 < value11 ? n6 + 1 : n6);
                } else {
                    if (value11 < 0.0) {
                        var n7: Int = Std.int(value11 - 0.5);
                        n5 = (n7 < value11 ? n7 + 1 : n7);
                    } else {
                        n5 = 0;
                    }
                }
                parent6.heal(n5);
                var cd5: tool.Cooldown = this.parent.cd;
                cd5.setF("leechAffix", cast(a.props.coolDown, Float) * this.parent.cd.baseFps, false);
            }
            var parentAlive2: Bool;
            if (this.parent.affects[78].length > 0 && (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && targetIsMob) {
                var parent7: en.Hero = this.parent;
                parentAlive2 = parent7.life > 0 && !parent7.destroyed;
            } else {
                parentAlive2 = false;
            }
            if (parentAlive2 && !this.parent.cd.has("leechBuffCd") && atk.hitResult != HitResult.Block) {
                var itemStat: Rows.ItemRow2;
                itemStat = Data.item.byId.get("LeechBuff");
                a = Data.affix.byId.get("Leech");
                if (atk.sourceWeapon != null && atk.sourceWeapon.item != null && atk.sourceWeapon.item.hasTag("HeavyWeapon")) {
                    var parent8: en.Hero = this.parent;
                    var value12: Float = cast(itemStat.props.prct3, Float) * this.parent.maxLife;
                    var n8: Int;
                    if (value12 > 0.0) {
                        var n9: Int;
                        n9 = Std.int(value12 + 0.5);
                        n8 = (n9 < value12 ? n9 + 1 : n9);
                    } else {
                        if (value12 < 0.0) {
                            var n10: Int;
                            n10 = Std.int(value12 - 0.5);
                            n8 = (n10 < value12 ? n10 + 1 : n10);
                        } else {
                            n8 = 0;
                        }
                    }
                    parent8.heal(n8);
                } else {
                    var parent9: en.Hero;
                    parent9 = this.parent;
                    var value13: Float;
                    value13 = cast(itemStat.props.prct2, Float) * this.parent.maxLife;
                    var n11: Int;
                    if (value13 > 0.0) {
                        var n12: Int;
                        n12 = Std.int(value13 + 0.5);
                        n11 = (n12 < value13 ? n12 + 1 : n12);
                    } else {
                        if (value13 < 0.0) {
                            var n13: Int;
                            n13 = Std.int(value13 - 0.5);
                            n11 = (n13 < value13 ? n13 + 1 : n13);
                        } else {
                            n11 = 0;
                        }
                    }
                    parent9.heal(n11);
                }
                var cd6: tool.Cooldown;
                cd6 = this.parent.cd;
                cd6.setF("leechBuffCd", cast(a.props.coolDown, Float) * this.parent.cd.baseFps, false);
            }
            var parentAlive3: Bool;
            if (atk.hasAffix("HealMidLife") && (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && targetIsMob) {
                var parent10: en.Hero;
                parent10 = this.parent;
                parentAlive3 = parent10.life > 0 && !parent10.destroyed;
            } else {
                parentAlive3 = false;
            }
            if (parentAlive3 && !this.parent.cd.has("leechAffix") && atk.hitResult != HitResult.Block) {
                a = Data.affix.byId.get("HealMidLife");
                var value14: Float;
                value14 = this.parent.maxLife * cast(a.props.prct2, Float);
                var value15: Int;
                if (value14 >= 0.0) {
                    value15 = Std.int(value14);
                } else {
                    var value16: Int;
                    value16 = Std.int(value14);
                    value15 = (value14 == value16 ? value16 : value16 - 1);
                }
                var maxLife: Int = value15 - 1;
                var value17: Float;
                value17 = cast(a.props.prct, Float) * this.parent.maxLife;
                var n14: Int;
                if (value17 > 0.0) {
                    var n15: Int;
                    n15 = Std.int(value17 + 0.5);
                    n14 = (n15 < value17 ? n15 + 1 : n15);
                } else {
                    if (value17 < 0.0) {
                        var n16: Int;
                        n16 = Std.int(value17 - 0.5);
                        n14 = (n16 < value17 ? n16 + 1 : n16);
                    } else {
                        n14 = 0;
                    }
                }
                var diff: Int;
                diff = maxLife - this.parent.life;
                var n18: Int;
                n18 = (diff > 0 ? diff : 0);
                var heal: Int;
                heal = (n14 < n18 ? n14 : n18);
                this.parent.heal(heal);
                var cd7: tool.Cooldown;
                cd7 = this.parent.cd;
                cd7.setF("leechAffix", cast(a.props.coolDown, Float) * this.parent.cd.baseFps, false);
            }
        }
        if (atk.isSuccess() && (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29))) {
            var cd8: tool.Cooldown = this.parent.cd;
            cd8.setF("airControlAvail", this.parent.cd.baseFps, false);
        }
        if (atk.isSuccess() && atk.hitResult == HitResult.Critical && atk.hasAffix("RunSpeedOnCrit")) {
            this.parent.setAffectS(71, cast((cast Data.affix.byId.get("RunSpeedOnCrit") : Rows.AffixRow).props.duration, Float));
        }
        var isCloseRange: Bool;
        if (!atk.hasTag(18) && (atk.source == null || atk.carrier != null || atk.hasTag(14) || atk.hasTag(29))) {
            var parent11: en.Hero = this.parent;
            var dist: Float;
            if (target == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (target == null) {
                    distSq = 99999.0;
                } else {
                    var k: Float = 0.020833333333333332;
                    var dx: Float;
                    dx = parent11.cx + parent11.xr - (target.cx + target.xr);
                    var parentCenterY: Float;
                    parentCenterY = parent11.cy + parent11.yr - k * parent11.hei - (target.cy + target.yr - k * target.hei);
                    distSq = dx * dx + parentCenterY * parentCenterY;
                }
                dist = Math.sqrt(distSq);
            }
            isCloseRange = dist <= (cast 4);
        } else {
            isCloseRange = true;
        }
        var targetIsLocked: Bool;
        targetIsLocked = !(target.affects[15].length <= 0) || !(target.affects[8].length <= 0) || target.affects[23].length > 0 || target.affects[133].length > 0;
        if (this.parent.inventory.hasItem("P_CDR_locked") && !this.parent.cd.has("P_CDR_Locked_CD") && targetIsMob && targetIsLocked && isCloseRange && atk.hasTag(17) && !atk.hasTag(13)) {
            inf = Data.item.byId.get("P_CDR_locked");
            var parent12: en.Hero = this.parent;
            var relevantPerkTier3: Int = this.parent.getRelevantPerkTier(inf.id);
            var scaledValueCap3: Float;
            scaledValueCap3 = (inf.commonProps.scaledValueCap == null ? 999.0 : cast(inf.commonProps.scaledValueCap, Float));
            var value22: Float = cast(inf.commonProps.actcdr, Float) + (relevantPerkTier3 - 1) * cast(inf.commonProps.actcdrIncPerTier, Float);
            parent12.reduceAllActiveCooldowns((value22 < scaledValueCap3 ? value22 : scaledValueCap3));
            var cd9: tool.Cooldown = this.parent.cd;
            cd9.setF("P_CDR_Locked_CD", cast(inf.props.cooldown, Float) * this.parent.cd.baseFps, false);
        }
        if (atk.hasTag(1) && atk.finalDmg > 0 && targetIsMob) {
            var heroProps: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = this.parent.get_infos().props;
            var heal: Float = atk.finalDmg * heroProps.rallyPerHit;
            var value23: Float = this.parent.maxLife * heroProps.rallyPerHitCap;
            var heal2: Float = (value23 < heal ? value23 : heal);
            if (this.parent.affects[28].length > 0) {
                heal2 *= 1.0 - heroProps.globalShieldRallyMalus;
            }
            var value25: Int;
            if (heal2 >= 0.0) {
                value25 = Std.int(heal2);
            } else {
                var heal: Int;
                heal = Std.int(heal2);
                value25 = (heal2 == heal ? heal : heal - 1);
            }
            var heal3: Int = Const.getIdealMobTier(value25);
            var value27: Float = this.parent.life + heal3;
            if (this.parent.curRally < value27) {
                heal3 = Std.int(this.parent.curRally) - this.parent.life;
            }
            if (heal3 > 0) {
                if (ui.Console.ME.flags.exists("rally")) {
                    ui.Console.ME.log("Rally heal=+" + heal3 + " HP", 8453888);
                }
                this.parent.heal(heal3);
            }
        }
        this.applyNetworkingPerk(atk, target);
        if (atk.dmgType != DamageType.ExtraDamage && atk.isSuccess() && !atk.hasTag(27) && !atk.hasTag(29) && !atk.hasTag(20)) {
            this.extraDamageEffects(atk, target);
        }
    }

    public function extraDamageEffects(atk: tool.atk.AttackData, target: Entity): Void {
        var inf: Rows.ItemRow2;
        var f: Float;
        var sec: Float;
        var scaleHeroValueToTier: Float;
        var targetCd: tool.Cooldown;
        var a: tool.atk.AttackData;
        var propsPower: Dynamic;
        var rand: libs.Rand;
        rand = null;
        var flag: Bool;
        flag = false;
        var propsPower2: Float;
        var typeof: Type.ValueType;
        var propsPower3: String;
        var propsPower4: Array<Float>;
        var propsPower5: Float;
        var value2: Float;
        var seed: Float;
        var value3: Float;
        var value4: Float;
        var propsPower6: Float;
        var propsPower7: Float;
        var seed2: Float;
        var damages: Float;
        var targetCd2: tool.Cooldown;
        var targetIsMob: Bool = Std.is(target, en.Mob);
        if (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) {
            if (this.parent.inventory.hasItem("P_Bleed") && !target.cd.has("bleedPerkLimit")) {
                inf = Data.item.byId.get("P_Bleed");
                f = target.getDiminishingFactor(36, Std.int(cast(inf.props.count, Int) * 0.66), cast(inf.props.count, Int), null);
                sec = cast(inf.props.duration, Float) * (0.2 + 0.8 * f);
                scaleHeroValueToTier = Const.scaleHeroValueToTier(inf.props.dps, atk.sourceTier);
                scaleHeroValueToTier *= atk.dmgMultiplier;
                target.setAffectS(89, sec, scaleHeroValueToTier, null);
                targetCd = target.cd;
                targetCd.setF("bleedPerkLimit", cast(inf.props.effectCD, Float) * target.cd.baseFps, false);
            }
            if (!atk.hasTag(13)) {
                if (this.parent.affects[121].length > 0 && targetIsMob && !atk.hasTag(12)) {
                    a = tool.atk.AttackUtils.createFromHero(null, this.parent.getHighestAffectValue(121), 1);
                    a.dmgType = DamageType.ExtraDamage;
                    tool.atk.AttackUtils.hit(a, target);
                    if (!this.parent.delayer.hasId("removeActiveMeleeDmgBuff")) {
                        this.parent.delayer.addF("removeActiveMeleeDmgBuff", () -> this.parent.removeAllAffects(121), 1.0);
                    }
                }
            }
            if (!atk.hasTag(13) && this.parent.inventory.countItemKind("P_DmgFirstHit") > 0 && !atk.hasTag(12) && targetIsMob && !target.cd.has("firstHitDealtAlready")) {
                inf = Data.item.byId.get("P_DmgFirstHit");
                propsPower = inf.props.power;
                if (propsPower == null) {
                    propsPower2 = 0.0;
                } else {
                    typeof = Type.typeof(propsPower);
                    switch (typeof) {
                        case TInt, TFloat:
                            propsPower2 = cast(propsPower, Float);
                        case TBool:
                            propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var48):
                            if (var48 != hl.types.ArrayBase) {
                                if (var48 != String) {
                                    propsPower2 = 0.0;
                                } else {
                                    if (propsPower == null) {
                                        propsPower3 = null;
                                    } else {
                                        propsPower3 = Std.string(propsPower);
                                    }
                                    propsPower2 = cast(Std.parseInt("0x" + propsPower3.substr(1, 999)), Int);
                                }
                            } else {
                                propsPower4 = propsPower;
                                if (propsPower4.length == 1) {
                                    if (flag || Cdb.NO_RANDOM) {
                                        propsPower2 = propsPower4[0];
                                    } else {
                                        propsPower5 = propsPower4[0];
                                        if (rand == null) {
                                            value2 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            seed = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed;
                                            value2 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        value3 = propsPower5 * value2;
                                        if (Type.typeof(propsPower4[0]) == Type.ValueType.TInt) {
                                            value4 = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0)));
                                        } else {
                                            value4 = value3;
                                        }
                                        propsPower2 = value4;
                                    }
                                } else {
                                    if (flag) {
                                        propsPower2 = (propsPower4[0] + propsPower4[1]) * 0.5;
                                    } else {
                                        if (rand == null) {
                                            propsPower6 = propsPower4[0];
                                            var propsPower8: Float = propsPower4[1];
                                            propsPower2 = propsPower6 + Math.random() * (propsPower8 - propsPower6);
                                        } else {
                                            propsPower7 = propsPower4[0];
                                            seed2 = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed2;
                                            propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower4[1] - propsPower7);
                                        }
                                    }
                                }
                            }
                        default:
                            propsPower2 = 0.0;
                    }
                }
                damages = Const.scaleHeroValueToTier(propsPower2, this.parent.getRelevantPerkTier(inf.id));
                a = tool.atk.AttackUtils.createFromHero(null, damages, 1);
                a.dmgType = DamageType.ExtraDamage;
                tool.atk.AttackUtils.hit(a, target);
                targetCd2 = target.cd;
                targetCd2.setF("firstHitDealtAlready", 99999.0 * target.cd.baseFps, false);
            }
        }
        if (this.parent.affects[108].length > 0 && !this.parent.cd.has("ignoreShieldBuff")) {
            a = tool.atk.AttackUtils.createFromHero(null, this.parent.getHighestAffectValue(108), 1);
            a.dmgType = DamageType.ExtraDamage;
            tool.atk.AttackUtils.hit(a, target);
            this.parent.removeAllAffects(108);
        }
        if (atk.hasTag(17) && (atk.carrier != null || atk.hasTag(14))) {
            if (this.parent.affects[122].length > 0 && targetIsMob && !atk.hasTag(12)) {
                a = tool.atk.AttackUtils.createFromHero(null, this.parent.getHighestAffectValue(122), 1);
                a.dmgType = DamageType.ExtraDamage;
                tool.atk.AttackUtils.hit(a, target);
                if (!this.parent.delayer.hasId("removeActiveRangedDmgBuff")) {
                    this.parent.delayer.addF("removeActiveRangedDmgBuff", () -> this.parent.removeAllAffects(122), 1.0);
                }
            }
        }
        if (this.parent.affects[95].length > 0) {
            a = tool.atk.AttackUtils.createFromHero(null, this.parent.getHighestAffectValue(95) * atk.finalDmg, 1);
            a.dmgType = DamageType.ExtraDamage;
            tool.atk.AttackUtils.hit(a, target);
        }
    }

    public function applyNetworkingPerk(atk: tool.atk.AttackData, target: Entity): Void {
        if (!atk.hasTag(20) && (atk.carrier != null || atk.hasTag(14)) && atk.hasTag(17) && atk.isSuccess() && Std.is(target, en.Mob) && target._targetable && this.parent.isOpponent(target) && this.parent.inventory.hasItem("P_ShareDamage")) {
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_ShareDamage");
            if (atk.carrier != null || atk.hasTag(14)) {
                target.setAffectS(87, cast(inf.props.duration, Float));
            }
        }
    }
}

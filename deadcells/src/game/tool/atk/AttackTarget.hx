// This file has been completely decompiled.
package tool.atk;

import libs.misc.Bresenham;

interface AttackTarget {
    function updateHitResult(a0: HitResult, a1: tool.atk.AttackData): HitResult;
    function updateAffixes(a0: tool.atk.AttackData): Void;
    function shouldMissEarly(a0: tool.atk.AttackData): Bool;
    function preHitResultUpdate(a0: tool.atk.AttackData): Void;
    function preAttack(a0: tool.atk.AttackData): Void;
    function postHitResultUpdate(a0: tool.atk.AttackData): Void;
    function onHitInit(a0: tool.atk.AttackData): Void;
    function onAffectChange(a0: Int, a1: Bool): Void;
    function computeReduceMul(a0: tool.atk.AttackData): Float;
    function computeDamageNegation(a0: tool.atk.AttackData): Float;
    function computeDamageCap(a0: tool.atk.AttackData): Float;
    function computeBonusMul(a0: tool.atk.AttackData): Float;
    function computeBonusAdd(a0: tool.atk.AttackData): Float;
    function applyMiss(a0: tool.atk.AttackData): Void;
    function applyHit(a0: tool.atk.AttackData): Void;
}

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
                dmgBonusMul += cast(Data.affix.byId.get("IceDamage").props.prct, Float);
            }
        }
        if (atk.hasAffix("SlowDamage")) {
            if (this.parent.affects[133].length <= 0) {
                if (this.parent.affects[24].length > 0) {
                    dmgBonusMul += cast(Data.affix.byId.get("SlowDamage").props.prct, Float);
                }
            } else {
                dmgBonusMul += cast(Data.affix.byId.get("SlowDamage").props.prct, Float);
            }
        }
        if (atk.hasAffix("FireDamage")) {
            if (this.parent.affects[88].length > 0) {
                dmgBonusMul += cast(Data.affix.byId.get("FireDamage").props.prct, Float);
            }
        }
        if (atk.dmgType == DamageType.Fire) {
            if (this.parent.affects[94].length > 0) {
                dmgBonusMul += Const.value0("FireOnOilBonus");
            }
        }
        if (atk.hasAffix("PoisonDamageWeap")) {
            if (this.parent.affects[90].length > 0) {
                dmgBonusMul += cast(Data.affix.byId.get("PoisonDamageWeap").props.prct, Float);
            }
        }
        if (atk.hasAffix("PoisonDamageAct")) {
            if (this.parent.affects[90].length > 0) {
                dmgBonusMul += cast(Data.affix.byId.get("PoisonDamageAct").props.prct, Float);
            }
        }
        if (atk.hasAffix("BleedDamage")) {
            if (this.parent.affects[89].length > 0) {
                dmgBonusMul += cast(Data.affix.byId.get("BleedDamage").props.prct, Float);
            }
        }
        if (atk.hasAffix("ShockDamage")) {
            if (this.parent.affects[91].length > 0) {
                dmgBonusMul += cast(Data.affix.byId.get("ShockDamage").props.prct, Float);
            }
        }
        if (atk.hasAffix("StunDamage")) {
            if (this.parent.affects[8].length > 0) {
                dmgBonusMul += cast(Data.affix.byId.get("StunDamage").props.prct, Float);
            }
        }
        if (atk.hasAffix("RootDamage")) {
            if (this.parent.affects[15].length > 0) {
                dmgBonusMul += cast(Data.affix.byId.get("RootDamage").props.prct, Float);
            }
        }
        if (atk.hasAffix("BlueFireDamage")) {
            if (this.parent.affects[88].length > 0) {
                if (this.parent.affects[94].length > 0) {
                    dmgBonusMul += cast(Data.affix.byId.get("BlueFireDamage").props.prct, Float);
                }
            }
        }
        var n: Int;
        if (atk.hasAffix("QuadDamage")) {
            n = atk.countAffix("QuadDamage");
            if (n > 0) {
                var propsPrct: Null<Float> = Data.affix.byId.get("QuadDamage").props.prct;
                var propsPrct11: Float = Const.toFloat(propsPrct);
                dmgBonusMul += n * propsPrct11;
            }
        }
        if (atk.hasAffix("MoreDamage")) {
            var countAffix2: Int = atk.countAffix("MoreDamage");
            var propsPrct2: Null<Float> = Data.affix.byId.get("MoreDamage").props.prct;
            var propsPrct17: Float = Const.toFloat(propsPrct2);
            dmgBonusMul += countAffix2 * propsPrct17;
        }
        if (atk.hasAffix("DoubleDamage")) {
            n = atk.countAffix("DoubleDamage");
            if (n > 0) {
                var propsPrct3: Null<Float> = Data.affix.byId.get("DoubleDamage").props.prct;
                var propsPrct23: Float = Const.toFloat(propsPrct3);
                dmgBonusMul += n * propsPrct23;
            }
        }
        if (atk.hasAffix("DoubleDamageFree")) {
            n = atk.countAffix("DoubleDamageFree");
            if (n > 0) {
                var propsPrct4: Null<Float> = Data.affix.byId.get("DoubleDamageFree").props.prct;
                var propsPrct29: Float = Const.toFloat(propsPrct4);
                dmgBonusMul += n * propsPrct29;
            }
        }
        if (atk.hasAffix("QuadDamageFree")) {
            n = atk.countAffix("QuadDamageFree");
            if (n > 0) {
                var propsPrct5: Null<Float> = Data.affix.byId.get("QuadDamageFree").props.prct;
                var propsPrct35: Float = Const.toFloat(propsPrct5);
                dmgBonusMul += n * propsPrct35;
            }
        }
        if (atk.hasAffix("HeavyDamage")) {
            var propsPrct6: Null<Float> = Data.affix.byId.get("HeavyDamage").props.prct;
            var propsPrct41: Float = Const.toFloat(propsPrct6);
            dmgBonusMul += propsPrct41;
        }
        if (atk.hasAffix("HeavyDamageRare")) {
            var propsPrct7: Null<Float> = Data.affix.byId.get("HeavyDamageRare").props.prct;
            var propsPrct47: Float = Const.toFloat(propsPrct7);
            dmgBonusMul += propsPrct47;
        }
        if (atk.hitResult == HitResult.Critical && atk.hasAffix("SuperCrit")) {
            var countAffix3: Int = atk.countAffix("SuperCrit");
            var propsPrct8: Float = cast(Data.affix.byId.get("SuperCrit").props.prct, Float);
            dmgBonusMul += countAffix3 * propsPrct8;
        }
        if (atk.hitResult == HitResult.Critical && atk.hasAffix("HeavyCrit")) {
            var countAffix4: Int = atk.countAffix("HeavyCrit");
            var propsPrct9: Float = cast(Data.affix.byId.get("HeavyCrit").props.prct, Float);
            dmgBonusMul += countAffix4 * propsPrct9;
        }
        if (atk.hitResult == HitResult.Critical && atk.hasAffix("MegaCrit")) {
            var countAffix5: Int = atk.countAffix("MegaCrit");
            var propsPrct10: Float = cast(Data.affix.byId.get("MegaCrit").props.prct, Float);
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
                var value: Float = cast(Data.affix.byId.get("PoisonOnHit").props.coolDown, Float) * parentCd2.baseFps;
                var flag2: Bool;
                if (parentCd.has("poisonAffixAdd")) {
                    flag2 = true;
                } else {
                    parentCd.setF("poisonAffixAdd", value, false);
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            if (flag) {
                var parent2: Entity = this.parent;
                var propsDuration: Float;
                parent2.setAffectS(90, cast(Data.affix.byId.get("PoisonOnHit").props.duration, Float), Const.scaleHeroValueToTier(Data.affix.byId.get("PoisonOnHit").props.dps, atk.sourceTier) * atk.dmgMultiplier, null);
            }
            var flag3: Bool;
            if (atk.hasAffix("BleedOnHit")) {
                var parentCd3: tool.Cooldown = this.parent.cd;
                var parentCd4: tool.Cooldown = this.parent.cd;
                var value2: Float = cast(Data.affix.byId.get("BleedOnHit").props.coolDown, Float) * parentCd4.baseFps;
                var flag4: Bool;
                if (parentCd3.has("bleedAffixAdd")) {
                    flag4 = true;
                } else {
                    parentCd3.setF("bleedAffixAdd", value2, false);
                    flag4 = false;
                }
                flag3 = !flag4;
            } else {
                flag3 = false;
            }
            if (flag3) {
                var parent3: Entity = this.parent;
                var propsDuration2: Float;
                parent3.setAffectS(89, cast(Data.affix.byId.get("BleedOnHit").props.duration, Float), Const.scaleHeroValueToTier(Data.affix.byId.get("BleedOnHit").props.dps, atk.sourceTier) * atk.dmgMultiplier, null);
            }
            var flag5: Bool;
            if (atk.hasAffix("FireOnHit")) {
                var parentCd5: tool.Cooldown = this.parent.cd;
                var parentCd6: tool.Cooldown = this.parent.cd;
                var value3: Float = cast(Data.affix.byId.get("FireOnHit").props.coolDown, Float) * parentCd6.baseFps;
                var flag6: Bool;
                if (parentCd5.has("fireAffixAdd")) {
                    flag6 = true;
                } else {
                    parentCd5.setF("fireAffixAdd", value3, false);
                    flag6 = false;
                }
                flag5 = !flag6;
            } else {
                flag5 = false;
            }
            if (flag5) {
                var parent4: Entity = this.parent;
                var propsDuration3: Float;
                parent4.setAffectS(88, cast(Data.affix.byId.get("FireOnHit").props.duration, Float), Const.scaleHeroValueToTier(Data.affix.byId.get("FireOnHit").props.dps, atk.sourceTier) * atk.dmgMultiplier, null);
            }
            var flag7: Bool;
            if (atk.hasAffix("SuperBleedOnCrit") && atk.hitResult == HitResult.Critical) {
                var parentCd7: tool.Cooldown = this.parent.cd;
                var parentCd8: tool.Cooldown = this.parent.cd;
                var frames: Float = cast(Data.affix.byId.get("SuperBleedOnCrit").props.coolDown, Float) * parentCd8.baseFps;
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
                parent5.setAffectS(130, cast(Data.affix.byId.get("SuperBleedOnCrit").props.duration, Float), Const.scaleHeroValueToTier(Data.affix.byId.get("SuperBleedOnCrit").props.dps, atk.sourceTier) * atk.dmgMultiplier, null);
            }
            if (atk.hasAffix("Oil")) {
                this.parent.setAffectS(94, cast(Data.affix.byId.get("Oil").props.duration, Float), cast 0, null);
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
                        this.parent.setAffectS(8, cast(Data.affix.byId.get("HeavyStun").props.duration, Float) * this.parent.getDiminishingFactor(6, 5, 12, null));
                    case 1:
                        this.parent.setAffectS(15, cast(Data.affix.byId.get("DeathRoot").props.duration, Float));
                    case 2:
                        this.parent.setAffectS(23, cast(Data.affix.byId.get("DeathFreeze").props.duration, Float));
                    case 3:
                        this.parent.setAffectS(133, cast(Data.affix.byId.get("HeavyDeathThaw").props.duration, Float), cast 1, null);
                    case 4:
                        var parent6: Entity = this.parent;
                        parent6.setAffectS(88, Const.scaleHeroValueToTier(Data.affix.byId.get("FireOnHit").props.dps, atk.sourceTier) * atk.dmgMultiplier, Data.affix.byId.get("FireOnHit").props.duration, null);
                    case 5:
                        this.parent.setAffectS(94, cast(Data.affix.byId.get("Oil").props.duration, Float), cast 0, null);
                    case 6:
                        var parent7: Entity = this.parent;
                        parent7.setAffectS(90, Const.scaleHeroValueToTier(Data.affix.byId.get("PoisonOnHit").props.dps, atk.sourceTier) * atk.dmgMultiplier, Data.affix.byId.get("PoisonOnHit").props.duration, null);
                    case 7:
                        var parent8: Entity = this.parent;
                        parent8.setAffectS(89, Const.scaleHeroValueToTier(Data.affix.byId.get("BleedOnHit").props.dps, atk.sourceTier) * atk.dmgMultiplier, Data.affix.byId.get("BleedOnHit").props.duration, null);
                    case 8:
                        this.parent.setAffectS(91, Const.scaleHeroValueToTier(Data.affix.byId.get("RandomEffect").props.power, atk.sourceTier) * atk.dmgMultiplier, cast Const.value0("ShockAffectDuration"), null);
                    default:
                        tool.log.LogUtils.logError("Random effect length too large, pls change irnd range", cast { fileName: "src/tool/atk/AttackTarget.hx", lineNumber: 319, className: "tool.atk.AttackTargetImpl", methodName: "postHitResultUpdate" });
                }
            }
            if (this.parent._level != null && atk.hasAffix("PoisonCloudOnHit")) {
                var inf: Data.Affix = Data.affix.byId.get("PoisonCloudOnHit");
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

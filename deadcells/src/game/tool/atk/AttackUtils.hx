// This file has been completely decompiled.
package tool.atk;

class AttackUtils {

    public static function createFromEntity(source: Entity, baseDmg: Dynamic): tool.atk.AttackData {
        var a: tool.atk.AttackData = tool.atk.AttackData._create(source, baseDmg, null);
        return a;
    }

    public static function createFromHero(source: Entity, baseDmg: Dynamic, tier: Null<Int>): tool.atk.AttackData {
        var a: tool.atk.AttackData = tool.atk.AttackData._create(source, baseDmg, tier);
        a.useHeroScaling = true;
        if (source != null && source._level.game.user.br_hasInfection() && source._level.game.infection.heroDamageBonus.isActive) {
            a.dmgMultiplier += source._level.game.infection.heroDamageBonus.value;
        }
        return a;
    }

    public static function createFromDot(target: Entity, baseDmg: Dynamic, type: DamageType): tool.atk.AttackData {
        var a: tool.atk.AttackData;
        if (target._team != target._level.teamHero) {
            a = tool.atk.AttackUtils.createFromHero(pr.Game.ME.hero, baseDmg, 1);
        } else {
            a = tool.atk.AttackData._create(null, baseDmg, null);
        }
        a.addTag(7);
        a.addTag(8);
        a.addTag(9);
        a.addTag(5);
        a.addTag(12);
        a.addTag(29);
        a.breachBonus = -1.0;
        a.dmgType = type;
        return a;
    }

    public static function createFromCollector(source: en.mob.boss.Collector, baseDmg: Dynamic, tier: Null<Int>): tool.atk.AttackData {
        var var6: Float;
        if (baseDmg == null) {
            var6 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(baseDmg);
            switch (typeof2) {
                case TInt, TFloat:
                    var6 = cast(baseDmg, Float);
                case TBool:
                    var6 = (cast(baseDmg, Bool) == true ? 1.0 : 0.0);
                case TClass(var13):
                    if (var13 != hl.types.ArrayBase) {
                        if (var13 != String) {
                            var6 = 0.0;
                        } else {
                            var var28: String;
                            if (baseDmg == null) {
                                var28 = null;
                            } else {
                                var28 = Std.string(baseDmg);
                            }
                            var6 = cast(Std.parseInt("0x" + var28.substr(1, 999)), Int);
                        }
                    } else {
                        var var16: Array<Float>;
                        var16 = baseDmg;
                        if (var16.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var45: Float;
                                var45 = var16[0];
                                var var20: Float;
                                if (null == null) {
                                    var20 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var55: Float;
                                    var55 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var55;
                                    var20 = 0.9 + ((Std.int(var55) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var67: Float;
                                var67 = var45 * var20;
                                var var80: Float;
                                if (Type.typeof(var16[0]) == Type.ValueType.TInt) {
                                    var80 = Std.int((var67 > 0.0 ? var67 + 0.5 : (var67 < 0.0 ? var67 - 0.5 : 0.0)));
                                } else {
                                    var80 = var67;
                                }
                                var6 = var80;
                            } else {
                                var6 = var16[0];
                            }
                        } else {
                            if (false) {
                                var6 = (var16[0] + var16[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var98: Float;
                                    var98 = var16[0];
                                    var6 = var98 + Math.random() * (var16[1] - var98);
                                } else {
                                    var var114: Float;
                                    var114 = var16[0];
                                    var var122: Float;
                                    var122 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var122;
                                    var6 = var114 + ((Std.int(var122) & 1073741823) : Int) % 10007 / 10007.0 * (var16[1] - var114);
                                }
                            }
                        }
                    }
                default:
                    var6 = 0.0;
            }
        }
        baseDmg = Const.scaleCollectorBossDamage(var6);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(source, baseDmg, tier);
        if (source != null && source._level.game.isTraining()) {
            a.dmgMultiplier /= Const.scaleMobValueToTier(1, 26);
        }
        return a;
    }

    public static function createFromMob<T>(source: Entity, baseDmg: T, tier: Null<Int>): tool.atk.AttackData {
        var a: tool.atk.AttackData = tool.atk.AttackData._create(source, baseDmg, tier);
        if (source != null && source._level.game.user.br_hasInfection() && source._level.game.infection.mobsDamageBonus.isActive) {
            a.dmgMultiplier += source._level.game.infection.mobsDamageBonus.value;
        }
        if (source != null && Std.is(source, en.Mob)) {
            a.dmgMultiplier *= (cast source : en.Mob).getAttackDamageGlobalMul();
        }
        a.useHeroScaling = false;
        return a;
    }

    public static function createFromHeroItem(source: Entity, item: tool.InventItem, baseDmg: Dynamic): tool.atk.AttackData {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(source, baseDmg, source.getRelevantTierFor(item));
        a.useItemAffixes(item);
        a.dmgMultiplier += item.getDamageBonus();
        a.sourceItem = item;
        return a;
    }

    public static function createFromHeroWeapon(w: tool.Cooldown.Weapon, forcedSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): tool.atk.AttackData {
        var skillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        if (forcedSkillInf == null) {
            skillInf = w.get_curSkillInf();
        } else {
            skillInf = forcedSkillInf;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(w.owner, skillInf.power, w.owner.getRelevantTierFor(w.item));
        a.breachBonus = skillInf.breachBonus;
        var var21: Float;
        if (skillInf.dynamicCharge == 0) {
            var21 = skillInf.lockCtrlAfter;
        } else {
            var21 = 0.0;
        }
        a.targetFreezeCast = var21;
        a.setTag(14, w.item.hasTag("Ranged"));
        a.setTag(23, w.item.hasTag("DualWeaponBase") || w.item.hasTag("DualWeaponOffhand"));
        a.useItemAffixes(w.item);
        a.addTag(17);
        a.addTag(1);
        if (w.wInfos.item == "SpikedBoots" || w.wInfos.item == "BumpBoots" || w.wInfos.item == "MultiKickBoots" || w.wInfos.item == "QuickFists") {
            a.addTag(26);
        }
        if (skillInf.critMul != null) {
            var aCritMul: Float = a.critMul;
            var skillInfCritMul: Float = cast(skillInf.critMul, Float);
            a.critMul = aCritMul * skillInfCritMul;
        }
        a.dmgMultiplier += w.item.getDamageBonus();
        if (w.owner != null) {
            a.dmgMultiplier *= w.owner.weaponsManager.getWeaponDamageMultiplier(w);
        }
        a.sourceWeapon = w;
        return a;
    }

    public static function createFromHeroActive(source: en.Active, baseDmg: Dynamic): tool.atk.AttackData {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(source, baseDmg, Std.int((source.brutalityTier + source.survivalTier + source.tacticTier) / 3.0));
        a.setTag(14, source.item.hasTag("Ranged"));
        a.useItemAffixes(source.item);
        a.dmgMultiplier += source.item.getDamageBonus();
        return a;
    }

    public static function createFromHeroGrenade(source: en.gr.GrenadeSkill, baseDmg: Dynamic): tool.atk.AttackData {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(source, baseDmg, Std.int((source.brutalityTier + source.survivalTier + source.tacticTier) / 3.0));
        a.setTag(14, source.item.hasTag("Ranged"));
        a.setTag(24, true);
        a.useItemAffixes(source.item);
        a.dmgMultiplier += source.item.getDamageBonus();
        return a;
    }

    public static function createRetaliation(a: tool.atk.AttackData): tool.atk.AttackData {
        var aFinalDmg: Dynamic = a.finalDmg;
        a = tool.atk.AttackData._create(null, aFinalDmg, 1);
        a.addTag(7);
        return a;
    }

    public static function createFromHeroAndHit(source: Entity, baseDmg: Dynamic, tier: Null<Int>, target: Entity): tool.atk.AttackData {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(source, baseDmg, tier);
        tool.atk.AttackUtils.hit(a, target);
        return a;
    }

    public static function createFromMobAndHit(source: Entity, baseDmg: Dynamic, tier: Null<Int>, target: Entity): tool.atk.AttackData {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(source, baseDmg, tier);
        tool.atk.AttackUtils.hit(a, target);
        return a;
    }

    public static function hit(atk: tool.atk.AttackData, target: Entity): Void {
        tool.atk.AttackUtils.hitInit(atk, target);
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        if (atkTarget.shouldMissEarly(atk)) {
            atk.hitResult = HitResult.Miss;
            target.onAttackMissedEarly(atk);
            return;
        }
        tool.atk.AttackUtils.preAttack(atk, target);
        tool.atk.AttackUtils.updateAffixes(atk, target);
        tool.atk.AttackUtils.updateHitResult(atk, target);
        tool.atk.AttackUtils.updateDamages(atk, target);
        tool.atk.AttackUtils.preHitResultUpdate(atk, target);
        tool.atk.AttackUtils.applyHitResult(atk, target);
        tool.atk.AttackUtils.postHitResultUpdate(atk, target);
    }

    public static function hitInit(atk: tool.atk.AttackData, target: Entity): Void {
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        var atkSource: tool.atk.AttackSource;
        if (atk.source != null) {
            atkSource = atk.source.attackSource;
        } else {
            atkSource = null;
        }
        atk.rawFinalDmg = 0.0;
        atk.dmgBonusMul = 0.0;
        atk.dmgScaledAdd = 0.0;
        atk.lastHitTarget = target;
        atk.hitResult = HitResult.Normal;
        if (atkSource != null) {
            atkSource.onHitInit(atk);
        }
        atkTarget.onHitInit(atk);
    }

    public static function preAttack(atk: tool.atk.AttackData, target: Entity): Void {
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        var atkSource: tool.atk.AttackSource;
        if (atk.source != null) {
            atkSource = atk.source.attackSource;
        } else {
            atkSource = null;
        }
        if (atkSource != null) {
            atkSource.preAttack(atk);
        }
        atkTarget.preAttack(atk);
    }

    public static function updateAffixes(atk: tool.atk.AttackData, target: Entity): Void {
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        var atkSource: tool.atk.AttackSource;
        if (atk.source != null) {
            atkSource = atk.source.attackSource;
        } else {
            atkSource = null;
        }
        if (atkSource != null) {
            atkSource.updateAffixes(atk);
        }
        atkTarget.updateAffixes(atk);
    }

    public static function updateHitResult(atk: tool.atk.AttackData, target: Entity): Void {
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        atk.hitResult = atkTarget.updateHitResult(atk.hitResult, atk);
    }

    public static function updateDamages(atk: tool.atk.AttackData, target: Entity): Void {
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        var atkSource: tool.atk.AttackSource;
        if (atk.source != null) {
            atkSource = atk.source.attackSource;
        } else {
            atkSource = null;
        }
        var atkBaseDmg: Dynamic = atk.baseDmg;
        var dmg: Float;
        if (atkBaseDmg == null) {
            dmg = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(atkBaseDmg);
            switch (typeof2) {
                case TInt, TFloat:
                    dmg = cast(atkBaseDmg, Float);
                case TBool:
                    dmg = (cast(atkBaseDmg, Bool) == true ? 1.0 : 0.0);
                case TClass(var17):
                    if (var17 != hl.types.ArrayBase) {
                        if (var17 != String) {
                            dmg = 0.0;
                        } else {
                            var var32: String;
                            if (atkBaseDmg == null) {
                                var32 = null;
                            } else {
                                var32 = Std.string(atkBaseDmg);
                            }
                            dmg = cast(Std.parseInt("0x" + var32.substr(1, 999)), Int);
                        }
                    } else {
                        var var20: Array<Float>;
                        var20 = atkBaseDmg;
                        if (var20.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var50: Float;
                                var50 = var20[0];
                                var var24: Float;
                                if (null == null) {
                                    var24 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var60: Float;
                                    var60 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var60;
                                    var24 = 0.9 + ((Std.int(var60) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var72: Float;
                                var72 = var50 * var24;
                                var var85: Float;
                                if (Type.typeof(var20[0]) == Type.ValueType.TInt) {
                                    var85 = Std.int((var72 > 0.0 ? var72 + 0.5 : (var72 < 0.0 ? var72 - 0.5 : 0.0)));
                                } else {
                                    var85 = var72;
                                }
                                dmg = var85;
                            } else {
                                dmg = var20[0];
                            }
                        } else {
                            if (false) {
                                dmg = (var20[0] + var20[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var103: Float;
                                    var103 = var20[0];
                                    dmg = var103 + Math.random() * (var20[1] - var103);
                                } else {
                                    var var119: Float;
                                    var119 = var20[0];
                                    var var127: Float;
                                    var127 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var127;
                                    dmg = var119 + ((Std.int(var127) & 1073741823) : Int) % 10007 / 10007.0 * (var20[1] - var119);
                                }
                            }
                        }
                    }
                default:
                    dmg = 0.0;
            }
        }
        var missedDmg: Float = 0.0;
        dmg *= atk.dmgMultiplier;
        var dmgScaledAdd: Float = 0.0;
        var dmgBonusMul: Float = 1.0;
        var dmgReduceMul: Float = 1.0;
        dmgBonusMul += atkTarget.computeBonusMul(atk);
        dmgScaledAdd += atkTarget.computeBonusAdd(atk);
        dmgReduceMul *= atkTarget.computeReduceMul(atk);
        if (atkSource != null) {
            dmgBonusMul += atkSource.computeBonusMul(atk, target);
            dmgBonusMul *= atkSource.computeExtraBonusMul(atk, target);
            dmgScaledAdd += atkSource.computeBonusAdd(atk, target);
            dmgReduceMul *= atkSource.computeReduceMul(atk, target);
        }
        var finalDmgCap: Float = atkTarget.computeDamageCap(atk);
        dmg *= dmgReduceMul * dmgBonusMul;
        dmgScaledAdd *= dmgBonusMul;
        var var168: Float;
        if (atk.hitResult == HitResult.Critical) {
            var168 = atk.critMul;
        } else {
            var168 = 1.0;
        }
        var var169: Float = dmg * var168;
        dmg = var169;
        if (atk.hitResult == HitResult.Miss || atk.hitResult == HitResult.Block) {
            missedDmg = var169;
            var169 = 0.0;
            dmg = 0.0;
        }
        if (var169 > 0.0 && var169 < 1.0) {
            var169 = 1.0;
            dmg = 1.0;
        }
        atk.rawFinalDmg = var169;
        if (!atk.isSuccess()) {
            dmgScaledAdd = 0.0;
        }
        atk.dmgBonusMul = dmgBonusMul;
        atk.dmgScaledAdd = dmgScaledAdd;
        atk.finalDmg = tool.atk.AttackUtils.computeFinalDmg(atk, dmg, finalDmgCap);
        atk.finalDmg -= Math.ceil(atkTarget.computeDamageNegation(atk));
        atk.finalMissedDmg = tool.atk.AttackUtils.computeFinalDmg(atk, missedDmg, finalDmgCap);
    }

    public static function computeFinalDmg(atk: tool.atk.AttackData, dmg: Float, dmgCap: Float): Int {
        var atkSource: tool.atk.AttackSource;
        if (atk.source != null) {
            atkSource = atk.source.attackSource;
        } else {
            atkSource = null;
        }
        var damage: Float;
        if (atk.useHeroScaling) {
            damage = Const.scaleHeroValueToTier(dmg, atk.sourceTier);
        } else {
            damage = Const.scaleMobValueToTier(dmg, atk.sourceTier);
        }
        damage += atk.dmgScaledAdd;
        if (dmgCap > -1.0) {
            var var15: Float;
            if (dmgCap < damage) {
                var15 = dmgCap;
            } else {
                var15 = damage;
            }
            damage = var15;
        }
        return Std.int(damage);
    }

    public static function preHitResultUpdate(atk: tool.atk.AttackData, target: Entity): Void {
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        atkTarget.preHitResultUpdate(atk);
    }

    public static function applyHitResult(atk: tool.atk.AttackData, target: Entity): Void {
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        var atkSource: tool.atk.AttackSource;
        if (atk.source != null) {
            atkSource = atk.source.attackSource;
        } else {
            atkSource = null;
        }
        if (atk.hitResult != HitResult.Miss) {
            atkTarget.applyHit(atk);
            if (atkSource != null) {
                atkSource.onHit(atk, target);
            }
            if (atk.onHit != null) {
                var atkOnHit: ((Entity, Entity) -> Void);
                atkOnHit = atk.onHit;
                var var12: Entity;
                if (atk.carrier != null) {
                    var12 = atk.carrier;
                } else {
                    var12 = atk.source;
                }
                atkOnHit(var12, target);
            }
        } else {
            atkTarget.applyMiss(atk);
        }
    }

    public static function postHitResultUpdate(atk: tool.atk.AttackData, target: Entity): Void {
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        var atkSource: tool.atk.AttackSource;
        if (atk.source != null) {
            atkSource = atk.source.attackSource;
        } else {
            atkSource = null;
        }
        if (atkSource != null) {
            atkSource.postHitResultUpdate(atk, target);
        }
        atkTarget.postHitResultUpdate(atk);
    }

}

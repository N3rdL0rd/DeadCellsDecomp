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
        var a: tool.atk.AttackData = (target._team != target._level.teamHero ? tool.atk.AttackUtils.createFromHero(pr.Game.ME.hero, baseDmg, 1) : tool.atk.AttackData._create(null, baseDmg, null));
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
        var baseDmg2: Float = Const.toFloat(baseDmg);
        baseDmg = Const.scaleCollectorBossDamage(baseDmg2);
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

    public static function createFromHeroWeapon(w: tool.Weapon, forcedSkillInf: Data.Weapon_strikeChain): tool.atk.AttackData {
        var skillInf: Data.Weapon_strikeChain = (forcedSkillInf == null ? w.get_curSkillInf() : forcedSkillInf);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(w.owner, skillInf.power, w.owner.getRelevantTierFor(w.item));
        a.breachBonus = skillInf.breachBonus;
        var lockCtrlAfter: Float = (skillInf.dynamicCharge == Data.Weapon_strikeChain_dynamicCharge.None ? skillInf.lockCtrlAfter : 0.0);
        a.targetFreezeCast = lockCtrlAfter;
        a.setTag(14, w.item.hasTag("Ranged"));
        a.setTag(23, w.item.hasTag("DualWeaponBase") || w.item.hasTag("DualWeaponOffhand"));
        a.useItemAffixes(w.item);
        a.addTag(17);
        a.addTag(1);
        if (w.wInfos.itemId == Data.ItemKind.SpikedBoots || w.wInfos.itemId == Data.ItemKind.BumpBoots || w.wInfos.itemId == Data.ItemKind.MultiKickBoots || w.wInfos.itemId == Data.ItemKind.QuickFists) {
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
        var atkSource: tool.atk.AttackSource = (atk.source != null ? atk.source.attackSource : null);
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
        var atkSource: tool.atk.AttackSource = (atk.source != null ? atk.source.attackSource : null);
        if (atkSource != null) {
            atkSource.preAttack(atk);
        }
        atkTarget.preAttack(atk);
    }

    public static function updateAffixes(atk: tool.atk.AttackData, target: Entity): Void {
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        var atkSource: tool.atk.AttackSource = (atk.source != null ? atk.source.attackSource : null);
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
        var dmg: Float = Const.toFloat(atkBaseDmg);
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
        var critMul: Float;
        if (atk.hitResult == HitResult.Critical) {
            critMul = atk.critMul;
        } else {
            critMul = 1.0;
        }
        var dmg2: Float = dmg * critMul;
        dmg = dmg2;
        if (atk.hitResult == HitResult.Miss || atk.hitResult == HitResult.Block) {
            missedDmg = dmg2;
            dmg2 = 0.0;
            dmg = 0.0;
        }
        if (dmg2 > 0.0 && dmg2 < 1.0) {
            dmg2 = 1.0;
            dmg = 1.0;
        }
        atk.rawFinalDmg = dmg2;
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
        var atkSource: tool.atk.AttackSource = (atk.source != null ? atk.source.attackSource : null);
        var damage: Float = (atk.useHeroScaling ? Const.scaleHeroValueToTier(dmg, atk.sourceTier) : Const.scaleMobValueToTier(dmg, atk.sourceTier));
        damage += atk.dmgScaledAdd;
        if (dmgCap > -1.0) {
            var dmgCap2: Float = (dmgCap < damage ? dmgCap : damage);
            damage = dmgCap2;
        }
        return Std.int(damage);
    }

    public static function preHitResultUpdate(atk: tool.atk.AttackData, target: Entity): Void {
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        atkTarget.preHitResultUpdate(atk);
    }

    public static function applyHitResult(atk: tool.atk.AttackData, target: Entity): Void {
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        var atkSource: tool.atk.AttackSource = (atk.source != null ? atk.source.attackSource : null);
        if (atk.hitResult != HitResult.Miss) {
            atkTarget.applyHit(atk);
            if (atkSource != null) {
                atkSource.onHit(atk, target);
            }
            if (atk.onHit != null) {
                var atkOnHit: ((Entity, Entity) -> Void) = atk.onHit;
                var carrier: Entity = (atk.carrier != null ? atk.carrier : atk.source);
                atkOnHit(carrier, target);
            }
        } else {
            atkTarget.applyMiss(atk);
        }
    }

    public static function postHitResultUpdate(atk: tool.atk.AttackData, target: Entity): Void {
        var atkTarget: tool.atk.AttackTarget = target.attackTarget;
        var atkSource: tool.atk.AttackSource = (atk.source != null ? atk.source.attackSource : null);
        if (atkSource != null) {
            atkSource.postHitResultUpdate(atk, target);
        }
        atkTarget.postHitResultUpdate(atk);
    }
}

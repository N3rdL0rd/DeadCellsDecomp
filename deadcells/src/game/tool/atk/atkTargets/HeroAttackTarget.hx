// This file has been completely decompiled.
package tool.atk.atkTargets;

import libs.misc.Bresenham;

class HeroAttackTarget extends tool.atk.AttackTarget.AttackTargetImpl<en.Hero> {
    public function new(parent: en.Hero) {
        super(parent);
    }

    public override function preAttack(atk: tool.atk.AttackData): Void {
        super.preAttack(atk);
    }

    public override function preHitResultUpdate(atk: tool.atk.AttackData): Void {
        if (atk.hitResult != HitResult.Miss && pr.Game.ME.hero.inventory.hasItem("ASP_Damned")) {
            atk.addTag(11);
        }
    }

    public override function updateHitResult(hitResult: HitResult, atk: tool.atk.AttackData): HitResult {
        if (this.parent.affects[3].length > 0) {
            var backpackShield: tool.Weapon = this.parent.weaponsManager.findInBackpack(tool.weap.BaseShield);
            if (backpackShield != null && !atk.hasTag(7) && this.parent.inventory.hasItem("P_Backpack_Shield") && this.parent.cd.has("BackPack_Shield_Active")) {
                hitResult = HitResult.Block;
                this.parent.setAffectS(96, 0.016666666666666666, backpackShield.owner.getRelevantTierFor(backpackShield.item), null);
            } else {
                if (!atk.hasTag(9)) {
                    hitResult = HitResult.Miss;
                }
            }
        }
        return super.updateHitResult(hitResult, atk);
    }

    public override function computeBonusMul(atk: tool.atk.AttackData): Float {
        var dmgBonusMul: Float = super.computeBonusMul(atk);
        if (this.parent.affects[95].length > 0 && !atk.hasTag(27)) {
            var inf = Data.item.byId.get("DamageBuff");
            dmgBonusMul += cast(inf.props.prct, Float) * this.parent.countAffect(95);
        }
        var inventory2: tool.Inventory = this.parent.inventory;
        var n2: Int = 0;
        var nbWeapons2: Int = inventory2.nbWeapons;
        for (i in 0...nbWeapons2) {
            if (inventory2.getEquippedWeaponOn(i) != null) {
                var equippedWeaponOn: tool.InventItem = inventory2.getEquippedWeaponOn(i);
                var n3: Int = 0;
                var affixesLength: Int = equippedWeaponOn.affixes.length;
                for (i2 in 0...affixesLength) {
                    if (equippedWeaponOn.affixes[i2] == "DoubleDamage") {
                        n3++;
                    }
                }
                n2 += n3;
            }
        }
        var nbActives2: Int = inventory2.nbActives;
        for (i3 in 0...nbActives2) {
            if (inventory2.getActiveOn(i3) != null) {
                var activeOn: tool.InventItem = inventory2.getActiveOn(i3);
                var n4: Int = 0;
                var affixesLength2: Int = activeOn.affixes.length;
                for (i4 in 0...affixesLength2) {
                    if (activeOn.affixes[i4] == "DoubleDamage") {
                        n4++;
                    }
                }
                n2 += n4;
            }
        }
        var n5: Int;
        if (inventory2.hasTalisman()) {
            var talisman: tool.InventItem = inventory2.getTalisman();
            var n6: Int = 0;
            var affixesLength3: Int = talisman.affixes.length;
            for (i5 in 0...affixesLength3) {
                if (talisman.affixes[i5] == "DoubleDamage") {
                    n6++;
                }
            }
            n5 = n6;
        } else {
            n5 = 0;
        }
        var n: Int = n2 + n5;
        if (n > 0) {
            var propsPrct2: Null<Float> = Data.affix.byId.get("DoubleDamage").props.prct2;
            var propsPrct: Float = Const.toFloat(propsPrct2);
            dmgBonusMul += n * propsPrct;
        }
        var inventory3: tool.Inventory = this.parent.inventory;
        var n7: Int = 0;
        var nbWeapons3: Int = inventory3.nbWeapons;
        for (i6 in 0...nbWeapons3) {
            if (inventory3.getEquippedWeaponOn(i6) != null) {
                var equippedWeaponOn2: tool.InventItem = inventory3.getEquippedWeaponOn(i6);
                var n8: Int = 0;
                var affixesLength4: Int = equippedWeaponOn2.affixes.length;
                for (i7 in 0...affixesLength4) {
                    if (equippedWeaponOn2.affixes[i7] == "QuadDamage") {
                        n8++;
                    }
                }
                n7 += n8;
            }
        }
        var nbActives3: Int = inventory3.nbActives;
        for (i8 in 0...nbActives3) {
            if (inventory3.getActiveOn(i8) != null) {
                var activeOn2: tool.InventItem = inventory3.getActiveOn(i8);
                var n9: Int = 0;
                var affixesLength5: Int = activeOn2.affixes.length;
                for (i9 in 0...affixesLength5) {
                    if (activeOn2.affixes[i9] == "QuadDamage") {
                        n9++;
                    }
                }
                n7 += n9;
            }
        }
        var n10: Int;
        if (inventory3.hasTalisman()) {
            var talisman2: tool.InventItem = inventory3.getTalisman();
            var n11: Int = 0;
            var affixesLength6: Int = talisman2.affixes.length;
            for (i10 in 0...affixesLength6) {
                if (talisman2.affixes[i10] == "QuadDamage") {
                    n11++;
                }
            }
            n10 = n11;
        } else {
            n10 = 0;
        }
        n = n7 + n10;
        if (n > 0) {
            var propsPrct22: Null<Float> = Data.affix.byId.get("QuadDamage").props.prct2;
            var propsPrct8: Float = Const.toFloat(propsPrct22);
            dmgBonusMul += n * propsPrct8;
        }
        var inventory4: tool.Inventory = this.parent.inventory;
        var n12: Int = 0;
        var nbWeapons4: Int = inventory4.nbWeapons;
        for (i11 in 0...nbWeapons4) {
            if (inventory4.getEquippedWeaponOn(i11) != null) {
                var equippedWeaponOn3: tool.InventItem = inventory4.getEquippedWeaponOn(i11);
                var n13: Int = 0;
                var affixesLength7: Int = equippedWeaponOn3.affixes.length;
                for (i12 in 0...affixesLength7) {
                    if (equippedWeaponOn3.affixes[i12] == "Leech") {
                        n13++;
                    }
                }
                n12 += n13;
            }
        }
        var nbActives4: Int = inventory4.nbActives;
        for (i13 in 0...nbActives4) {
            if (inventory4.getActiveOn(i13) != null) {
                var activeOn3: tool.InventItem = inventory4.getActiveOn(i13);
                var n14: Int = 0;
                var affixesLength8: Int = activeOn3.affixes.length;
                for (i14 in 0...affixesLength8) {
                    if (activeOn3.affixes[i14] == "Leech") {
                        n14++;
                    }
                }
                n12 += n14;
            }
        }
        var n15: Int;
        if (inventory4.hasTalisman()) {
            var talisman3: tool.InventItem = inventory4.getTalisman();
            var n16: Int = 0;
            var affixesLength9: Int = talisman3.affixes.length;
            for (i15 in 0...affixesLength9) {
                if (talisman3.affixes[i15] == "Leech") {
                    n16++;
                }
            }
            n15 = n16;
        } else {
            n15 = 0;
        }
        n = n12 + n15;
        if (n > 0) {
            var propsPrct23: Null<Float> = Data.affix.byId.get("Leech").props.prct2;
            var propsPrct14: Float = Const.toFloat(propsPrct23);
            dmgBonusMul += n * propsPrct14;
        }
        return dmgBonusMul;
    }

    public override function computeReduceMul(atk: tool.atk.AttackData): Float {
        var dmgReduceMul: Float = super.computeReduceMul(atk);
        var reduce: Float = this.parent.inventory.getDamageReduction();
        if (this.parent.affects[53].length > 0) {
            reduce += cast(Data.affix.byId.get("DeployedResist").props.prct, Float);
        }
        var carrier: Entity = (atk.carrier != null ? atk.carrier : atk.source);
        if (carrier != null) {
            var carrier2: Entity = (atk.carrier != null ? atk.carrier : atk.source);
            if (Std.is(carrier2, en.Bullet)) {
                var inventory: tool.Inventory;
                inventory = this.parent.inventory;
                var n2: Int = 0;
                var nbWeapons: Int;
                nbWeapons = inventory.nbWeapons;
                for (i in 0...nbWeapons) {
                    if (inventory.getEquippedWeaponOn(i) != null) {
                        var equippedWeaponOn: tool.InventItem = inventory.getEquippedWeaponOn(i);
                        var n3: Int = 0;
                        var affixesLength: Int = equippedWeaponOn.affixes.length;
                        for (i2 in 0...affixesLength) {
                            if (equippedWeaponOn.affixes[i2] == "BulletArmor") {
                                n3++;
                            }
                        }
                        n2 += n3;
                    }
                }
                var nbActives: Int;
                nbActives = inventory.nbActives;
                for (i3 in 0...nbActives) {
                    if (inventory.getActiveOn(i3) != null) {
                        var activeOn: tool.InventItem = inventory.getActiveOn(i3);
                        var n4: Int = 0;
                        var affixesLength2: Int = activeOn.affixes.length;
                        for (i4 in 0...affixesLength2) {
                            if (activeOn.affixes[i4] == "BulletArmor") {
                                n4++;
                            }
                        }
                        n2 += n4;
                    }
                }
                var n5: Int;
                if (inventory.hasTalisman()) {
                    var talisman: tool.InventItem = inventory.getTalisman();
                    var n6: Int = 0;
                    var affixesLength3: Int = talisman.affixes.length;
                    for (i5 in 0...affixesLength3) {
                        if (talisman.affixes[i5] == "BulletArmor") {
                            n6++;
                        }
                    }
                    n5 = n6;
                } else {
                    n5 = 0;
                }
                var n: Int = n2 + n5;
                reduce += cast(Data.affix.byId.get("BulletArmor").props.prct, Float) * n;
            }
        }
        var reduce2: Float = (reduce > Const.value0("MaxDamageReduction") ? Const.value0("MaxDamageReduction") : reduce);
        var dmgReduceMul2: Float = dmgReduceMul * (1.0 - reduce2);
        dmgReduceMul = dmgReduceMul2;
        if (this.parent.affects[117].length > 0) {
            dmgReduceMul = dmgReduceMul2 * (1.0 - cast(Data.item.byId.get("P_DmgRevenge").props.prct2, Float));
        }
        var inf: Data.Item;
        if (this.parent.affects[134].length > 0) {
            inf = Data.item.byId.get("P_DeathShield");
            var reduc: Float = 0.0;
            for (stck in (cast this.parent.affects[134] : Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>)) {
                reduc += stck.val;
            }
            var value2: Float = 1.0 - reduc;
            var value3: Float = 1.0 - cast(inf.props.prct2, Float);
            dmgReduceMul *= (value2 < value3 ? value3 : (value2 > 1.0 ? 1.0 : value2));
        }
        if (this.parent.inventory.hasItem("ASP_GottaGoFast") && this.parent.hasAnySpeedBuff()) {
            inf = Data.item.byId.get("ASP_GottaGoFast");
            dmgReduceMul *= 1.0 - cast(inf.props.prct, Float);
        }
        return dmgReduceMul;
    }

    public override function computeDamageCap(atk: tool.atk.AttackData): Float {
        if (atk.hasTag(19)) {
            if (this.parent.inventory.hasItem("P_Traps")) {
                var inf: Data.Item = Data.item.byId.get("P_Traps");
                this.parent.setAffectS(72, cast(inf.props.duration, Float));
                return this.parent.maxLife * cast(inf.props.prct, Float);
            }
            return this.parent.maxLife * Const.value0("TrapDamageMax");
        }
        if (atk.dmgType == DamageType.Fall) {
            return this.parent.maxLife * Const.value0("HeroFallDamageMax");
        }
        return super.computeDamageCap(atk);
    }

    public override function computeDamageNegation(atk: tool.atk.AttackData): Float {
        var negDmg: Float = 0.0;
        if (this.parent.inventory.hasItem("P_U28_PerkGoldShield") && atk.isSuccess() && !atk.hasTag(27) && !atk.hasTag(8) && this.parent.curseCounter <= 0) {
            var inf = Data.item.byId.get("P_U28_PerkGoldShield");
            var goldToLoose: Float = cast(inf.props.count, Int) * (atk.finalDmg / this.parent.maxLife * 100.0);
            if (goldToLoose > 0.0) {
                this.parent.heroSignals.attackReceivedSignal.dispatch(atk);
                if (!atk.hasTag(16)) {
                    this.parent.resetKillCount();
                }
                this.parent.removeFlawlessLoot(atk);
                this.parent.checkCursedWeaponHit(atk);
                if (atk.source != null && Std.is(atk.source, en.LevelTrap)) {
                    var gameData: tool.GameData = this.parent._level.game.data;
                    gameData.trapHitCount++;
                }
                if (this.parent._level.game.data.money > 0) {
                    var value: Float = this.parent._level.game.data.money / goldToLoose;
                    var ratio: Float = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
                    var canhitFeedback: Bool = atk.dmgType != DamageType.Poison
                        && atk.dmgType != DamageType.Fire
                        && atk.dmgType != DamageType.Fall;
                    if (this.parent._level.game.data.money < goldToLoose) {
                        var damageGoldFactor: Float = this.parent._level.game.data.money / goldToLoose;
                        negDmg = atk.finalDmg * damageGoldFactor;
                        this.parent.substractMoney(this.parent._level.game.data.money);
                    } else {
                        if (canhitFeedback) {
                            Boot.ME.slowMo(0.35, 0.5, false, null);
                            this.parent._level.lAudio.playEventOn(hxd.Res.sfx.env.explode, this.parent, null, null, null);
                        }
                        this.parent.onHitGlobalShield(atk);
                        this.parent.substractMoney(Math.ceil(goldToLoose));
                        negDmg = atk.finalDmg;
                    }
                    if (atk.source != null && canhitFeedback) {
                        var parent2: en.Hero = this.parent;
                        var parent3: en.Hero = this.parent;
                        this.parent._level.fx.smokeBomb((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5, 48.0, cast(inf.props.color, Int), 1, ratio / 2.0);
                        this.parent._level.viewport.shakeS(ratio / 2.0, ratio / 2.0, 0.3);
                        this.parent._level.fx.flashMask(cast(inf.props.color, Int), 0.17, ratio / 10.0);
                    }
                }
            }
        }
        return negDmg;
    }

    public override function postHitResultUpdate(atk: tool.atk.AttackData): Void {
        super.postHitResultUpdate(atk);
        if ((atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && this.parent.inventory.hasEquipedAffix("IceArmor") && atk.hitResult != HitResult.Miss && !atk.hasTag(27)) {
            var f: Float = this.parent.getDiminishingFactor(19, 2, 5, null);
            atk.source.setAffectS(23, cast(Data.affix.byId.get("IceArmor").props.duration, Float) * f);
        }
        if (atk.isSuccess()) {
            var flag: Bool;
            if (atk.hitResult != HitResult.Partial && !atk.hasTag(6) && atk.source != null && atk.source.affects[115].length > 0) {
                var parent3: en.Hero = this.parent;
                flag = !(parent3._level.game.data.heroInfection >= parent3.getInfectionMax());
            } else {
                flag = false;
            }
            var noSetF: Bool;
            if (flag) {
                var cd2: tool.Cooldown = this.parent.cd;
                var cd3: tool.Cooldown = this.parent.cd;
                noSetF = !cd2.hasSetF("infectIncLimit", cast(this.parent.getInfectionTickLimitS(), Float) * cd3.baseFps, false);
            } else {
                noSetF = false;
            }
            if (noSetF) {
                this.parent.addInfection(cast(Data.truelle.byId.get("MobHitAddInfection").value1, Float), null, null);
            }
            if ((atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && this.parent.inventory.hasEquipedAffix("PoisonSkin") && atk.source.canBeHitBy(this.parent) && !atk.hasTag(27)) {
                var atkSource: Entity = atk.source;
                var propsDuration: Null<Float> = Data.affix.byId.get("PoisonSkin").props.duration;
                var propsDps: Null<Int> = Data.affix.byId.get("PoisonSkin").props.dps;
                var parent4: en.Hero = this.parent;
                var brutalityTier: Int;
                brutalityTier = parent4.brutalityTier;
                var survivalTier: Int;
                survivalTier = parent4.survivalTier;
                var tacticTier: Int;
                tacticTier = parent4.tacticTier;
                var survivalTier4: Int = (tacticTier < survivalTier ? survivalTier : tacticTier);
                atkSource.setAffectS(90, cast(propsDuration, Float), Const.scaleHeroValueToTier(propsDps, (survivalTier4 < brutalityTier ? brutalityTier : survivalTier4)), null);
            }
            if (this.parent.inventory.hasEquipedAffix("PoisonSkinArea")) {
                var inf: Data.Affix = Data.affix.byId.get("PoisonSkinArea");
                Bresenham.iterateDisc(this.parent.cx, this.parent.cy, Std.int(cast(inf.props.radius, Float)), (x2, y) -> {
        var survivalTier3: Int;
        if (this.parent.sightCheckCase(x2, y, false, null) && Std.random(100) < 66) {
            var level2: pr.Level = this.parent._level;
            var rand: Float = 0.7 + Math.random() * 0.5;
            var parent2: en.Hero = this.parent;
            var brutalityTier2: Int = parent2.brutalityTier;
            var survivalTier2: Int = parent2.survivalTier;
            var tacticTier2: Int = parent2.tacticTier;
            if (tacticTier2 < survivalTier2) {
                survivalTier3 = survivalTier2;
            } else {
                survivalTier3 = tacticTier2;
            }
            level2.addAreaAffectS(x2, y, rand * cast(inf.props.aoeDuration, Float), 90, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, (survivalTier3 < brutalityTier2 ? brutalityTier2 : survivalTier3)), null);
        }
        return;
    });
            }
            if (this.parent != null && this.parent.inventory.hasItem("P_U28_PerkGoldPerDamage")) {
                var inf: Data.Item = Data.item.byId.get("P_U28_PerkGoldPerDamage");
                var n: Int = Math.ceil((atk.finalDmg - this.parent.bonusLife) * cast(inf.props.duration, Float));
                var goldToGain: Int = (n < 0 ? 0 : (n > 99999 ? 99999 : n));
                this.parent.addMoney(goldToGain, true);
            }
        }
    }
}

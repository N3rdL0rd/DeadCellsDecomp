// This file has been completely decompiled.
package tool.atk.atkTargets;

import libs.misc.Bresenham;

class HeroAttackTarget extends tool.atk.AttackTargetImpl<en.Hero> {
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
            var backpackShield: tool.Cooldown.Weapon = this.parent.weaponsManager.findInBackpack(tool.weap.BaseShield);
            if (backpackShield != null && !atk.hasTag(7) && this.parent.inventory.hasItem("P_Backpack_Shield") && this.parent.cd.fastCheck.exists(0)) {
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
            var inf: Rows.ItemRow2 = Data.item.byId.get("DamageBuff");
            dmgBonusMul += cast(inf.props.prct, Float) * this.parent.countAffect(95);
        }
        var inventory2: tool.Inventory = this.parent.inventory;
        var n2: Int = 0;
        var nbWeapons2: Int = inventory2.nbWeapons;
        for (i in 0...nbWeapons2) {
            if (inventory2.getEquippedWeaponOn(i) != null) {
                var equippedWeaponOn: tool.InventItem;
                equippedWeaponOn = inventory2.getEquippedWeaponOn(i);
                var n3: Int;
                n3 = 0;
                var affixesLength: Int;
                affixesLength = equippedWeaponOn.affixes.length;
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
                var activeOn: tool.InventItem;
                activeOn = inventory2.getActiveOn(i3);
                var n4: Int;
                n4 = 0;
                var affixesLength2: Int;
                affixesLength2 = activeOn.affixes.length;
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
            var propsPrct2: Null<Float> = (cast Data.affix.byId.get("DoubleDamage") : Rows.AffixRow).props.prct2;
            var propsPrct: Float;
            var rangeRng: libs.Rand = null;
            var rangeDeterministic: Bool = false;
            if (propsPrct2 == null) {
                propsPrct = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(propsPrct2);
                switch (typeof2) {
                    case TInt, TFloat:
                        propsPrct = cast(propsPrct2, Float);
                    case TBool:
                        propsPrct = (cast(propsPrct2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var42):
                        if (var42 != hl.types.ArrayBase) {
                            if (var42 != String) {
                                propsPrct = 0.0;
                            } else {
                                var propsPrct3: String = (propsPrct2 == null ? null : Std.string(propsPrct2));
                                propsPrct = cast(Std.parseInt("0x" + propsPrct3.substr(1, 999)), Int);
                            }
                        } else {
                            var propsPrct4: Array<Float>;
                            propsPrct4 = cast cast propsPrct2;
                            if (propsPrct4.length == 1) {
                                if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                    var propsPrct5: Float;
                                    propsPrct5 = propsPrct4[0];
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
                                    value2 = propsPrct5 * value;
                                    var value3: Float = (Type.typeof(propsPrct4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                    propsPrct = value3;
                                } else {
                                    propsPrct = propsPrct4[0];
                                }
                            } else {
                                if (rangeDeterministic) {
                                    propsPrct = (propsPrct4[0] + propsPrct4[1]) * 0.5;
                                } else {
                                    if (rangeRng == null) {
                                        var propsPrct6: Float;
                                        propsPrct6 = propsPrct4[0];
                                        var rangeUpper: Float = propsPrct4[1];
                                        propsPrct = propsPrct6 + Math.random() * (rangeUpper - propsPrct6);
                                    } else {
                                        var propsPrct7: Float;
                                        propsPrct7 = propsPrct4[0];
                                        var seed2: Float;
                                        seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                        rangeRng.seed = seed2;
                                        propsPrct = propsPrct7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct4[1] - propsPrct7);
                                    }
                                }
                            }
                        }
                    default:
                        propsPrct = 0.0;
                }
            }
            dmgBonusMul += n * propsPrct;
        }
        var inventory3: tool.Inventory = this.parent.inventory;
        var n7: Int = 0;
        var nbWeapons3: Int = inventory3.nbWeapons;
        for (i6 in 0...nbWeapons3) {
            if (inventory3.getEquippedWeaponOn(i6) != null) {
                var equippedWeaponOn2: tool.InventItem;
                equippedWeaponOn2 = inventory3.getEquippedWeaponOn(i6);
                var n8: Int;
                n8 = 0;
                var affixesLength4: Int;
                affixesLength4 = equippedWeaponOn2.affixes.length;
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
                var activeOn2: tool.InventItem;
                activeOn2 = inventory3.getActiveOn(i8);
                var n9: Int;
                n9 = 0;
                var affixesLength5: Int;
                affixesLength5 = activeOn2.affixes.length;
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
            var propsPrct22: Null<Float> = (cast Data.affix.byId.get("QuadDamage") : Rows.AffixRow).props.prct2;
            var propsPrct8: Float;
            var rangeRng2: libs.Rand = null;
            var rangeDeterministic2: Bool = false;
            if (propsPrct22 == null) {
                propsPrct8 = 0.0;
            } else {
                var typeof3: Type.ValueType;
                typeof3 = Type.typeof(propsPrct22);
                switch (typeof3) {
                    case TInt, TFloat:
                        propsPrct8 = cast(propsPrct22, Float);
                    case TBool:
                        propsPrct8 = (cast(propsPrct22, Bool) == true ? 1.0 : 0.0);
                    case TClass(var312):
                        if (var312 != hl.types.ArrayBase) {
                            if (var312 != String) {
                                propsPrct8 = 0.0;
                            } else {
                                var propsPrct9: String = (propsPrct22 == null ? null : Std.string(propsPrct22));
                                propsPrct8 = cast(Std.parseInt("0x" + propsPrct9.substr(1, 999)), Int);
                            }
                        } else {
                            var propsPrct10: Array<Float>;
                            propsPrct10 = cast cast propsPrct22;
                            if (propsPrct10.length == 1) {
                                if (!rangeDeterministic2 && !Cdb.NO_RANDOM) {
                                    var propsPrct11: Float;
                                    propsPrct11 = propsPrct10[0];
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
                                    value5 = propsPrct11 * value4;
                                    var value6: Float = (Type.typeof(propsPrct10[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                    propsPrct8 = value6;
                                } else {
                                    propsPrct8 = propsPrct10[0];
                                }
                            } else {
                                if (rangeDeterministic2) {
                                    propsPrct8 = (propsPrct10[0] + propsPrct10[1]) * 0.5;
                                } else {
                                    if (rangeRng2 == null) {
                                        var propsPrct12: Float;
                                        propsPrct12 = propsPrct10[0];
                                        var rangeUpper2: Float = propsPrct10[1];
                                        propsPrct8 = propsPrct12 + Math.random() * (rangeUpper2 - propsPrct12);
                                    } else {
                                        var propsPrct13: Float;
                                        propsPrct13 = propsPrct10[0];
                                        var seed4: Float;
                                        seed4 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                        rangeRng2.seed = seed4;
                                        propsPrct8 = propsPrct13 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct10[1] - propsPrct13);
                                    }
                                }
                            }
                        }
                    default:
                        propsPrct8 = 0.0;
                }
            }
            dmgBonusMul += n * propsPrct8;
        }
        var inventory4: tool.Inventory = this.parent.inventory;
        var n12: Int = 0;
        var nbWeapons4: Int = inventory4.nbWeapons;
        for (i11 in 0...nbWeapons4) {
            if (inventory4.getEquippedWeaponOn(i11) != null) {
                var equippedWeaponOn3: tool.InventItem;
                equippedWeaponOn3 = inventory4.getEquippedWeaponOn(i11);
                var n13: Int;
                n13 = 0;
                var affixesLength7: Int;
                affixesLength7 = equippedWeaponOn3.affixes.length;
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
                var activeOn3: tool.InventItem;
                activeOn3 = inventory4.getActiveOn(i13);
                var n14: Int;
                n14 = 0;
                var affixesLength8: Int;
                affixesLength8 = activeOn3.affixes.length;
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
            var propsPrct23: Null<Float> = (cast Data.affix.byId.get("Leech") : Rows.AffixRow).props.prct2;
            var propsPrct14: Float;
            var rangeRng3: libs.Rand = null;
            var rangeDeterministic3: Bool = false;
            if (propsPrct23 == null) {
                propsPrct14 = 0.0;
            } else {
                var typeof4: Type.ValueType;
                typeof4 = Type.typeof(propsPrct23);
                switch (typeof4) {
                    case TInt, TFloat:
                        propsPrct14 = cast(propsPrct23, Float);
                    case TBool:
                        propsPrct14 = (cast(propsPrct23, Bool) == true ? 1.0 : 0.0);
                    case TClass(var511):
                        if (var511 != hl.types.ArrayBase) {
                            if (var511 != String) {
                                propsPrct14 = 0.0;
                            } else {
                                var propsPrct15: String = (propsPrct23 == null ? null : Std.string(propsPrct23));
                                propsPrct14 = cast(Std.parseInt("0x" + propsPrct15.substr(1, 999)), Int);
                            }
                        } else {
                            var propsPrct16: Array<Float>;
                            propsPrct16 = cast cast propsPrct23;
                            if (propsPrct16.length == 1) {
                                if (!rangeDeterministic3 && !Cdb.NO_RANDOM) {
                                    var propsPrct17: Float;
                                    propsPrct17 = propsPrct16[0];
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
                                    value8 = propsPrct17 * value7;
                                    var value9: Float = (Type.typeof(propsPrct16[0]) == Type.ValueType.TInt ? Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) : value8);
                                    propsPrct14 = value9;
                                } else {
                                    propsPrct14 = propsPrct16[0];
                                }
                            } else {
                                if (rangeDeterministic3) {
                                    propsPrct14 = (propsPrct16[0] + propsPrct16[1]) * 0.5;
                                } else {
                                    if (rangeRng3 == null) {
                                        var propsPrct18: Float;
                                        propsPrct18 = propsPrct16[0];
                                        var rangeUpper3: Float = propsPrct16[1];
                                        propsPrct14 = propsPrct18 + Math.random() * (rangeUpper3 - propsPrct18);
                                    } else {
                                        var propsPrct19: Float;
                                        propsPrct19 = propsPrct16[0];
                                        var seed6: Float;
                                        seed6 = (rangeRng3.seed * 16807.0) % 2147483647.0;
                                        rangeRng3.seed = seed6;
                                        propsPrct14 = propsPrct19 + ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct16[1] - propsPrct19);
                                    }
                                }
                            }
                        }
                    default:
                        propsPrct14 = 0.0;
                }
            }
            dmgBonusMul += n * propsPrct14;
        }
        return dmgBonusMul;
    }

    public override function computeReduceMul(atk: tool.atk.AttackData): Float {
        var dmgReduceMul: Float = super.computeReduceMul(atk);
        var reduce: Float = this.parent.inventory.getDamageReduction();
        if (this.parent.affects[53].length > 0) {
            reduce += cast((cast Data.affix.byId.get("DeployedResist") : Rows.AffixRow).props.prct, Float);
        }
        var carrier: Entity = (atk.carrier != null ? atk.carrier : atk.source);
        if (carrier != null) {
            var carrier2: Entity = (atk.carrier != null ? atk.carrier : atk.source);
            if (Std.is(carrier2, en.Bullet)) {
                var inventory: tool.Inventory;
                inventory = this.parent.inventory;
                var n2: Int;
                n2 = 0;
                var nbWeapons: Int;
                nbWeapons = inventory.nbWeapons;
                for (i in 0...nbWeapons) {
                    if (inventory.getEquippedWeaponOn(i) != null) {
                        var equippedWeaponOn: tool.InventItem;
                        equippedWeaponOn = inventory.getEquippedWeaponOn(i);
                        var n3: Int;
                        n3 = 0;
                        var affixesLength: Int;
                        affixesLength = equippedWeaponOn.affixes.length;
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
                        var activeOn: tool.InventItem;
                        activeOn = inventory.getActiveOn(i3);
                        var n4: Int;
                        n4 = 0;
                        var affixesLength2: Int;
                        affixesLength2 = activeOn.affixes.length;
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
                    var talisman: tool.InventItem;
                    talisman = inventory.getTalisman();
                    var n6: Int;
                    n6 = 0;
                    var affixesLength3: Int;
                    affixesLength3 = talisman.affixes.length;
                    for (i5 in 0...affixesLength3) {
                        if (talisman.affixes[i5] == "BulletArmor") {
                            n6++;
                        }
                    }
                    n5 = n6;
                } else {
                    n5 = 0;
                }
                var n: Int;
                n = n2 + n5;
                reduce += cast((cast Data.affix.byId.get("BulletArmor") : Rows.AffixRow).props.prct, Float) * n;
            }
        }
        var reduce2: Float = (reduce > 0.3 ? 0.3 : reduce);
        var value: Float = dmgReduceMul * (1.0 - reduce2);
        dmgReduceMul = value;
        if (this.parent.affects[117].length > 0) {
            dmgReduceMul = value * (1.0 - cast((cast Data.item.byId.get("P_DmgRevenge") : Rows.ItemRow2).props.prct2, Float));
        }
        var inf: Rows.ItemRow2;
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
                var inf: Rows.ItemRow2;
                inf = Data.item.byId.get("P_Traps");
                this.parent.setAffectS(72, cast(inf.props.duration, Float));
                return this.parent.maxLife * cast(inf.props.prct, Float);
            }
            return this.parent.maxLife * 0.3;
        }
        if (atk.dmgType == DamageType.Fall) {
            return this.parent.maxLife * 0.15;
        }
        return super.computeDamageCap(atk);
    }

    public override function computeDamageNegation(atk: tool.atk.AttackData): Float {
        var negDmg: Float = 0.0;
        if (this.parent.inventory.hasItem("P_U28_PerkGoldShield") && atk.isSuccess() && !atk.hasTag(27) && !atk.hasTag(8) && this.parent.curseCounter <= 0) {
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_U28_PerkGoldShield");
            var goldToLoose: Float = cast(inf.props.count, Int) * (atk.finalDmg / this.parent.maxLife * 100.0);
            if (goldToLoose > 0.0) {
                this.parent.heroSignals.attackReceivedSignal.dispatch(atk);
                if (!atk.hasTag(16)) {
                    this.parent.resetKillCount();
                }
                this.parent.removeFlawlessLoot(atk);
                this.parent.checkCursedWeaponHit(atk);
                if (atk.source != null && Std.is(atk.source, en.LevelTrap)) {
                    var gameData: tool.GameData;
                    gameData = this.parent._level.game.data;
                    gameData.trapHitCount++;
                }
                if (this.parent._level.game.data.money > 0) {
                    var value: Float;
                    value = this.parent._level.game.data.money / goldToLoose;
                    var ratio: Float;
                    ratio = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
                    var canhitFeedback: Bool;
                    canhitFeedback = atk.dmgType != DamageType.Poison && atk.dmgType != DamageType.Fire && atk.dmgType != DamageType.Fall;
                    if (this.parent._level.game.data.money < goldToLoose) {
                        var damageGoldFactor: Float;
                        damageGoldFactor = this.parent._level.game.data.money / goldToLoose;
                        negDmg = atk.finalDmg * damageGoldFactor;
                        this.parent.substractMoney(this.parent._level.game.data.money);
                    } else {
                        if (canhitFeedback) {
                            Boot.ME.slowMo(0.35, 0.5, false, null);
                            this.parent._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/explode.wav", hxd.res.Sound); }) : hxd.res.Sound), this.parent, null, null, null);
                        }
                        this.parent.onHitGlobalShield(atk);
                        this.parent.substractMoney(Math.ceil(goldToLoose));
                        negDmg = atk.finalDmg;
                    }
                    if (atk.source != null && canhitFeedback) {
                        var parent2: en.Hero;
                        parent2 = this.parent;
                        var parent3: en.Hero;
                        parent3 = this.parent;
                        this.parent._level.fx.smokeBomb((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5, 48.0, cast(inf.props.color, Int), 1, ratio / 2.0);
                        this.parent._level.viewport.shakeS(ratio / 2.0, ratio / 2.0, 0.3);
                        var value2: Null<Float>;
                        value2 = 0.17;
                        var value3: Null<Float>;
                        value3 = ratio / 10.0;
                        if (value3 == null) {
                            value3 = 0.1;
                        }
                        if (value2 == null) {
                            value2 = 0.35;
                        }
                        this.parent._level.fx.customMask(cast(inf.props.color, Int), cast(value2, Float), 0.04, cast(value3, Float), cast(value3, Float) * 1.5, null);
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
            atk.source.setAffectS(23, cast((cast Data.affix.byId.get("IceArmor") : Rows.AffixRow).props.duration, Float) * f);
        }
        if (atk.isSuccess()) {
            var flag: Bool;
            if (atk.hitResult != HitResult.Partial && !atk.hasTag(6) && atk.source != null && atk.source.affects[115].length > 0) {
                var parent3: en.Hero;
                parent3 = this.parent;
                flag = !(parent3._level.game.data.heroInfection >= parent3.getInfectionMax());
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var cd2: tool.Cooldown;
                cd2 = this.parent.cd;
                var cd3: tool.Cooldown;
                cd3 = this.parent.cd;
                flag2 = !cd2._hasSetF(-1761607680, cast(this.parent.getInfectionTickLimitS(), Float) * cd3.baseFps, false);
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.parent.addInfection(cast((cast Data.truelle.byId.get("MobHitAddInfection") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value1, Float), null, null);
            }
            if ((atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && this.parent.inventory.hasEquipedAffix("PoisonSkin") && atk.source.canBeHitBy(this.parent) && !atk.hasTag(27)) {
                var atkSource: Entity;
                atkSource = atk.source;
                var propsDuration: Null<Float>;
                propsDuration = (cast Data.affix.byId.get("PoisonSkin") : Rows.AffixRow).props.duration;
                var propsDps: Null<Int>;
                propsDps = (cast Data.affix.byId.get("PoisonSkin") : Rows.AffixRow).props.dps;
                var parent4: en.Hero;
                parent4 = this.parent;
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
                var inf1: Rows.AffixRow;
                inf1 = Data.affix.byId.get("PoisonSkinArea");
                Bresenham.iterateDisc(this.parent.cx, this.parent.cy, Std.int(cast(inf1.props.radius, Float)), (this_, x) -> {
        var survivalTier3: Int;
        var n2: Int;
        if (this.parent.sightCheckCase(this_, x, false, null) && Std.random(100) < 66) {
            var level2: pr.Level = this.parent._level;
            var value: Float = 0.7 + Math.random() * 0.5;
            var parent2: en.Hero = this.parent;
            var brutalityTier2: Int = parent2.brutalityTier;
            var survivalTier2: Int = parent2.survivalTier;
            var tacticTier2: Int = parent2.tacticTier;
            if (tacticTier2 < survivalTier2) {
                survivalTier3 = survivalTier2;
            } else {
                survivalTier3 = tacticTier2;
            }
            level2.addAreaAffectS(this_, x, value * cast(inf1.props.aoeDuration, Float), 90, cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps, (survivalTier3 < brutalityTier2 ? brutalityTier2 : survivalTier3)), null);
        }
        return;
    });
            }
            if (this.parent != null && this.parent.inventory.hasItem("P_U28_PerkGoldPerDamage")) {
                var inf: Rows.ItemRow2;
                inf = Data.item.byId.get("P_U28_PerkGoldPerDamage");
                var n: Int;
                n = Math.ceil((atk.finalDmg - this.parent.bonusLife) * cast(inf.props.duration, Float));
                var goldToGain: Int;
                goldToGain = (n < 0 ? 0 : (n > 99999 ? 99999 : n));
                this.parent.addMoney(goldToGain, true);
            }
        }
    }
}

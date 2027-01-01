// This file has been completely decompiled.
package tool.atk.atkTargets;
class MobAttackTarget extends tool.atk.AttackTarget.AttackTargetImpl<en.Mob> {
    public var extraTargetAffixes: haxe.ds.IntMap<Array<String>>;

    public function new(parent: en.Mob) {
        super(parent);
        this.extraTargetAffixes = new haxe.ds.IntMap<Array<String>>();
    }

    public override function updateAffixes(atk: tool.atk.AttackData): Void {
        super.updateAffixes(atk);
        if (this.parent.affects[107].length > 0 && this.extraTargetAffixes.exists(107)) {
            atk.addAffixes(cast this.extraTargetAffixes.get(107));
        }
        if (atk.source != null && Std.is(atk.source, en.Hero)) {
            if (this.parent.affects[111].length > 0 && this.extraTargetAffixes.exists(111)) {
                atk.addAffixes(cast this.extraTargetAffixes.get(111));
            }
            if (atk.hitResult != HitResult.Block) {
                if (this.parent.affects[113].length > 0 && !atk.hasTag(12) && this.extraTargetAffixes.exists(113)) {
                    atk.addAffixes(cast this.extraTargetAffixes.get(113));
                }
            }
        }
        if ((this.parent.cd.has("inWater") || this.parent.affects[137].length > 0) && atk.dmgType == DamageType.Electricity) {
            atk.addTag(2);
        }
    }

    public override function computeBonusMul(atk: tool.atk.AttackData): Float {
        var dmgBonusMul: Float = super.computeBonusMul(atk);
        var source: Entity = atk.source;
        if (source != null && atk.hasAffix("BackDamage") && source.isBehind(this.parent) && this.parent.canBeBackStabbed()) {
            dmgBonusMul += cast((cast Data.affix.byId.get("BackDamage") : Rows.AffixRow).props.prct, Float);
        }
        if (source != null && atk.hasAffix("SuperBackDamage") && source.isBehind(this.parent) && this.parent.canBeBackStabbed()) {
            dmgBonusMul += cast((cast Data.affix.byId.get("SuperBackDamage") : Rows.AffixRow).props.prct, Float);
        }
        if (atk.hitResult != HitResult.Block) {
            if (this.parent.affects[113].length > 0 && !atk.hasTag(12)) {
                dmgBonusMul += this.parent.getHighestAffectValue(113);
                this.parent.removeAllAffects(113);
            }
        }
        if (atk.hasTag(18) || atk.source != null && Std.is(atk.source, en.Hero) && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) {
            if (this.parent.affects[85].length > 0) {
                dmgBonusMul += pow.Taunt.DMGMULT;
            }
        }
        return dmgBonusMul;
    }

    public override function computeBonusAdd(atk: tool.atk.AttackData): Float {
        var dmgScaledAdd: Float = super.computeBonusAdd(atk);
        if (atk.source != null && Std.is(atk.source, en.Hero)) {
            if (this.parent.affects[111].length > 0) {
                dmgScaledAdd += this.parent.getHighestAffectValue(111);
                this.parent.removeAllAffects(111);
            }
        }
        return dmgScaledAdd;
    }

    public override function preHitResultUpdate(atk: tool.atk.AttackData): Void {
        super.preHitResultUpdate(atk);
        if (atk.hitResult != HitResult.Miss) {
            var parent: en.Mob = this.parent;
            var threshold: Float = Const.scaleMobLifeToTier(5.0, Std.int((parent.brutalityTier + parent.survivalTier + parent.tacticTier) / 3.0));
            if (this.parent.affects[23].length > 0 && !atk.hasTag(13) && atk.dmgType != DamageType.ExtraDamage && (threshold < atk.finalDmg || atk.dmgType == DamageType.Fire) && atk.dmgType != DamageType.Poison && atk.dmgType != DamageType.Bleed && atk.dmgType != DamageType.Frost && (!this.parent.hasReceivedAffix("StrongIce") || Math.random() < cast((cast Data.affix.byId.get("StrongIce") : Rows.AffixRow).props.prct, Float))) {
                this.parent.removeAllAffects(23);
                var hero: en.Hero;
                hero = pr.Game.ME.hero;
                if (hero.inventory.hasItem("ASP_Shatter")) {
                    var inf: Rows.ItemRow2;
                    inf = Data.item.byId.get("ASP_Shatter");
                    var propsPower: Dynamic;
                    propsPower = inf.props.power;
                    var propsPower2: Float;
                    var rand: libs.Rand;
                    rand = null;
                    var flag: Bool;
                    flag = false;
                    if (propsPower == null) {
                        propsPower2 = 0.0;
                    } else {
                        var typeof: Type.ValueType;
                        typeof = Type.typeof(propsPower);
                        switch (typeof) {
                            case TInt, TFloat:
                                propsPower2 = cast(propsPower, Float);
                            case TBool:
                                propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var propsPower3: Array<Float>;
                                propsPower3 = propsPower;
                                if (propsPower3.length == 1) {
                                    if (flag || Cdb.NO_RANDOM) {
                                        propsPower2 = propsPower3[0];
                                    } else {
                                        var propsPower4: Float = propsPower3[0];
                                        var value: Float;
                                        if (rand == null) {
                                            value = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed;
                                            value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value2: Float = propsPower4 * value;
                                        propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                    }
                                } else {
                                    if (flag) {
                                        propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                                    } else {
                                        if (rand == null) {
                                            var propsPower5: Float = propsPower3[0];
                                            var propsPower6: Float = propsPower3[1];
                                            propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                        } else {
                                            var propsPower7: Float = propsPower3[0];
                                            var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed2;
                                            propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                        }
                                    }
                                }
                            case TClass(String):
                                propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                            default:
                                propsPower2 = 0.0;
                        }
                    }
                    var heroBrutalityTier: Int;
                    heroBrutalityTier = hero.brutalityTier;
                    var heroSurvivalTier: Int;
                    heroSurvivalTier = hero.survivalTier;
                    var heroTacticTier: Int;
                    heroTacticTier = hero.tacticTier;
                    var heroSurvivalTier2: Int = (heroTacticTier < heroSurvivalTier ? heroSurvivalTier : heroTacticTier);
                    var propsPower8: Dynamic;
                    propsPower8 = propsPower2;
                    var heroBrutalityTier2: Int = (heroSurvivalTier2 < heroBrutalityTier ? heroBrutalityTier : heroSurvivalTier2);
                    var dmg: Float;
                    dmg = Const.scaleValueToTier(propsPower8, heroBrutalityTier2, cast(inf.commonProps.customScaling, Float));
                    var atk2: tool.atk.AttackData;
                    atk2 = tool.atk.AttackUtils.createFromHero(hero, dmg, null);
                    atk2.addTag(7);
                    tool.atk.AttackUtils.hit(atk2, this.parent);
                }
            }
        }
    }

    public override function postHitResultUpdate(atk: tool.atk.AttackData): Void {
        var inf: Rows.AffixRow;
        var hasDirectHitStunChance: Bool;
        var f: Float;
        var parent9: en.Mob;
        var parent3: en.Mob;
        var props: Rows.MobRowProps;
        var directHitStunDuration: Null<Float>;
        var parent4: en.Mob;
        var duration: Float;
        super.postHitResultUpdate(atk);
        if ((atk.hasTag(18) || atk.source != null && Std.is(atk.source, en.Hero) && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && atk.hasTag(25)) {
            if (atk.hasAffix("FireShield")) {
                inf = Data.affix.byId.get("FireShield");
                this.parent.setAffectS(88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, atk.sourceTier) * atk.dmgMultiplier);
            }
            if (atk.hasAffix("PoisonShield")) {
                inf = Data.affix.byId.get("PoisonShield");
                this.parent.setAffectS(90, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, atk.sourceTier) * atk.dmgMultiplier);
            }
            if (atk.hasAffix("BleedShield")) {
                inf = Data.affix.byId.get("BleedShield");
                this.parent.setAffectS(89, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, atk.sourceTier) * atk.dmgMultiplier);
            }
            if (atk.hasAffix("FrostShield")) {
                inf = Data.affix.byId.get("FrostShield");
                this.parent.setAffectS(23, cast(inf.props.duration, Float));
            }
            if (atk.hasAffix("StunShield")) {
                inf = Data.affix.byId.get("StunShield");
                this.parent.setAffectS(8, cast(inf.props.duration, Float));
            }
        }
        if (atk.hitResult != HitResult.Miss && atk.hitResult != HitResult.Block && (atk.hasTag(18) || atk.source != null && Std.is(atk.source, en.Hero) && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && atk.dmgType == DamageType.Physical) {
            var parent7: en.Mob = this.parent;
            if (parent7._infos == null) {
                parent7._infos = Data.mob.byId.get(parent7.type);
            }
            hasDirectHitStunChance = parent7._infos.props.directHitStunChance != null;
        } else {
            hasDirectHitStunChance = false;
        }
        if (hasDirectHitStunChance && atk.breachBonus > -1.0) {
            var parent8: en.Mob = this.parent;
            if (parent8._infos == null) {
                parent8._infos = Data.mob.byId.get(parent8.type);
            }
            var c: Float = cast(parent8._infos.props.directHitStunChance, Float) * (this.parent.elite ? 0.15 : 1.0);
            if (this.parent.elite) {
                f = this.parent.getDiminishingFactor(5, 1, 5, null);
            } else {
                f = this.parent.getDiminishingFactor(5, 3, 10, null);
            }
            if (Math.random() < c) {
                parent9 = this.parent;
                parent3 = this.parent;
                if (parent3._infos == null) {
                    parent3._infos = Data.mob.byId.get(parent3.type);
                }
                props = parent3._infos.props;
                if (props.directHitStunDuration == null) {
                    directHitStunDuration = 0.45;
                } else {
                    parent4 = this.parent;
                    if (parent4._infos == null) {
                        parent4._infos = Data.mob.byId.get(parent4.type);
                    }
                    directHitStunDuration = parent4._infos.props.directHitStunDuration;
                }
                parent9.setAffectS(8, cast(directHitStunDuration, Float) * f);
            }
        }
        if (atk.isSuccess()) {
            if (atk.hasAffix("HeavyStun")) {
                this.parent.setAffectS(8, cast((cast Data.affix.byId.get("HeavyStun") : Rows.AffixRow).props.duration, Float) * this.parent.getDiminishingFactor(6, 5, 12, null));
            }
            if (atk.hasAffix("RootOnHit")) {
                duration = cast((cast Data.affix.byId.get("RootOnHit") : Rows.AffixRow).props.duration, Float) * this.parent.getDiminishingFactor(73, 5, 12, null);
                this.parent.setAffectS(15, duration);
                this.parent._level.fx.roots(this.parent, duration, 5290069);
            }
        }
        this.applyNetworkingPerk(atk);
        if (atk.dmgType != DamageType.ExtraDamage && atk.isSuccess() && !atk.hasTag(27)) {
            this.extraDamageEffects(atk);
        }
    }

    public function extraDamageEffects(atk: tool.atk.AttackData): Void {
        var flag: Bool;
        if (this.parent.affects[107].length > 0) {
            var cd2: tool.Cooldown = this.parent.cd;
            var cd3: tool.Cooldown = this.parent.cd;
            var frames: Float = cast((cast Data.item.byId.get("RootTrap") : Rows.ItemRow2).props.effectCD, Float) * cd3.baseFps;
            var flag2: Bool;
            if (cd2.has("rootTrapBuffLimit")) {
                flag2 = true;
            } else {
                cd2.setF("rootTrapBuffLimit", frames, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        var a: tool.atk.AttackData;
        if (flag) {
            a = tool.atk.AttackUtils.createFromHero(null, this.parent.getHighestAffectValue(107), 1);
            a.dmgType = DamageType.ExtraDamage;
            tool.atk.AttackUtils.hit(a, this.parent);
        }
        var flag3: Bool;
        if (this.parent.affects[106].length > 0) {
            var cd4: tool.Cooldown = this.parent.cd;
            var cd5: tool.Cooldown = this.parent.cd;
            var frames: Float = cast((cast Data.item.byId.get("MarkBow") : Rows.ItemRow2).props.effectCD, Float) * cd5.baseFps;
            var flag4: Bool;
            if (cd4.has("bowMarkLimit")) {
                flag4 = true;
            } else {
                cd4.setF("bowMarkLimit", frames, false);
                flag4 = false;
            }
            flag3 = !flag4;
        } else {
            flag3 = false;
        }
        if (flag3) {
            a = tool.atk.AttackUtils.createFromHero(null, this.parent.getHighestAffectValue(106), 1);
            a.dmgType = DamageType.ExtraDamage;
            tool.atk.AttackUtils.hit(a, this.parent);
        }
    }

    public function applyNetworkingPerk(atk: tool.atk.AttackData): Void {
        var self = this;
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero != null && atk.isSuccess()) {
            if (this.parent.affects[87].length > 0 && !atk.hasTag(20)) {
                var inf: Rows.ItemRow2 = Data.item.byId.get("P_ShareDamage");
                var mobs: Array<en.Mob> = ([] : Array<en.Mob>);
                for (item in (cast this.parent._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
                    var inRange: Bool;
                    if (item != self.parent && item.affects[87].length > 0) {
                        var parent2: Entity = self.parent;
                        var dist: Float;
                        if (parent2 == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (parent2 == null) {
                                distSq = 99999.0;
                            } else {
                                var heiScale: Float = 0.020833333333333332;
                                var dx: Float = item.cx + item.xr - (parent2.cx + parent2.xr);
                                var targetCenterY: Float = item.cy + item.yr - heiScale * item.hei - (parent2.cy + parent2.yr - heiScale * parent2.hei);
                                distSq = dx * dx + targetCenterY * targetCenterY;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        inRange = dist < cast(inf.props.range, Float);
                    } else {
                        inRange = false;
                    }
                    if (inRange) {
                        mobs.push(item);
                    }
                }
                var connected: Array<en.Mob> = mobs;
                if (connected.length > 0) {
                    var prct: Float = Math.min(cast(inf.commonProps.scaledValueCap, Float), Const.scaleValueToTier(inf.props.prct, hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float)));
                    for (e in connected) {
                        var atk2: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(hero, atk.finalDmg * prct, 1);
                        atk2.addTag(20);
                        atk2.addTag(14);
                        atk2.addTag(7);
                        tool.atk.AttackUtils.hit(atk2, e);
                        var flag2: Bool;
                        if (e.life > 0 && e.cd != null) {
                            var eCd: tool.Cooldown = e.cd;
                            var hasSetF: Bool = eCd.hasSetF("shareDmgFx", cast(inf.props.tick, Float) * e.cd.baseFps, false);
                            flag2 = !hasSetF;
                        } else {
                            flag2 = true;
                        }
                        if (flag2) {
                            var parent3: en.Mob = this.parent;
                            var parent4: en.Mob = this.parent;
                            this.parent._level.fx.lightningBolt((parent3.cx + parent3.xr) * 24.0, (parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 0.2, 3276031, 56774, null, null, null);
                        }
                    }
                }
            }
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        if (!isActive) {
            this.extraTargetAffixes.remove(x);
        }
    }

    public function addTargetAffixes(affect: Int, aff: Array<String>): Void {
        this.extraTargetAffixes.set(affect, aff);
    }
}

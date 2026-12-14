// This file has been completely decompiled.
package tool.atk.atkTargets;
class MobAttackTarget extends tool.atk.AttackTargetImpl {
    public var extraTargetAffixes: haxe.ds.IntMap<Array<Dynamic>>;

    public function new(parent: en.Mob) {
        super(parent);
        this.extraTargetAffixes = new haxe.ds.IntMap<Array<Dynamic>>();
    }

    public override function updateAffixes(atk: tool.atk.AttackData): Void {
        super.updateAffixes(atk);
        if ((cast this.parent : en.Mob).affects[107].length > 0 && this.extraTargetAffixes.exists(107)) {
            atk.addAffixes(cast this.extraTargetAffixes.get(107));
        }
        if (atk.source != null && Std.is(atk.source, en.Hero)) {
            if ((cast this.parent : en.Mob).affects[111].length > 0 && this.extraTargetAffixes.exists(111)) {
                atk.addAffixes(cast this.extraTargetAffixes.get(111));
            }
            if (atk.hitResult != HitResult.Block) {
                if ((cast this.parent : en.Mob).affects[113].length > 0 && !atk.hasTag(12) && this.extraTargetAffixes.exists(113)) {
                    atk.addAffixes(cast this.extraTargetAffixes.get(113));
                }
            }
        }
        if (!(cast this.parent : en.Mob).cd.fastCheck.exists(10485760)) {
            if ((cast this.parent : en.Mob).affects[137].length > 0 && atk.dmgType == DamageType.Electricity) {
                atk.addTag(2);
            }
        } else {
            if (atk.dmgType == DamageType.Electricity) {
                atk.addTag(2);
            }
        }
    }

    public override function computeBonusMul(atk: tool.atk.AttackData): Float {
        var dmgBonusMul: Float = super.computeBonusMul(atk);
        var source: Entity = atk.source;
        if (source != null && atk.hasAffix("BackDamage") && source.isBehind((cast this.parent : en.Mob)) && (cast this.parent : en.Mob).canBeBackStabbed()) {
            dmgBonusMul += cast((cast Data.affix.byId.get("BackDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float);
        }
        if (source != null && atk.hasAffix("SuperBackDamage") && source.isBehind((cast this.parent : en.Mob)) && (cast this.parent : en.Mob).canBeBackStabbed()) {
            dmgBonusMul += cast((cast Data.affix.byId.get("SuperBackDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float);
        }
        if (atk.hitResult != HitResult.Block) {
            if ((cast this.parent : en.Mob).affects[113].length > 0 && !atk.hasTag(12)) {
                dmgBonusMul += (cast this.parent : en.Mob).getHighestAffectValue(113);
                (cast this.parent : en.Mob).removeAllAffects(113);
            }
        }
        if (atk.hasTag(18) || atk.source != null && Std.is(atk.source, en.Hero) && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) {
            if ((cast this.parent : en.Mob).affects[85].length > 0) {
                dmgBonusMul += pow.Taunt.DMGMULT;
            }
        }
        return dmgBonusMul;
    }

    public override function computeBonusAdd(atk: tool.atk.AttackData): Float {
        var dmgScaledAdd: Float = super.computeBonusAdd(atk);
        if (atk.source != null && Std.is(atk.source, en.Hero)) {
            if ((cast this.parent : en.Mob).affects[111].length > 0) {
                dmgScaledAdd += (cast this.parent : en.Mob).getHighestAffectValue(111);
                (cast this.parent : en.Mob).removeAllAffects(111);
            }
        }
        return dmgScaledAdd;
    }

    public override function preHitResultUpdate(atk: tool.atk.AttackData): Void {
        var hero: en.Hero;
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var propsPower: Dynamic;
        var var101: Float;
        var typeof2: Type.ValueType;
        var var53: String;
        var var43: Array<Float>;
        var var117: Float;
        var var46: Float;
        var var127: Float;
        var var139: Float;
        var var152: Float;
        var var170: Float;
        var var186: Float;
        var var194: Float;
        var heroBrutalityTier: Int;
        var heroSurvivalTier: Int;
        var heroTacticTier: Int;
        var var55: Int;
        var var222: Dynamic;
        var var56: Int;
        var dmg: Float;
        var atk2: tool.atk.AttackData;
        super.preHitResultUpdate(atk);
        if (atk.hitResult != HitResult.Miss) {
            var parent2: en.Mob = (cast this.parent : en.Mob);
            var threshold: Float = Const.scaleMobLifeToTier(cast 5, Std.int((parent2.brutalityTier + parent2.survivalTier + parent2.tacticTier) / 3.0));
            if ((cast this.parent : en.Mob).affects[23].length > 0 && !atk.hasTag(13) && atk.dmgType != DamageType.ExtraDamage && (threshold < atk.finalDmg || atk.dmgType == DamageType.Fire) && atk.dmgType != DamageType.Poison && atk.dmgType != DamageType.Bleed && atk.dmgType != DamageType.Frost && (!(cast this.parent : en.Mob).hasReceivedAffix("StrongIce") || Math.random() < cast((cast Data.affix.byId.get("StrongIce") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float))) {
                (cast this.parent : en.Mob).removeAllAffects(23);
                hero = pr.Game.ME.hero;
                if (hero.inventory.hasItem("ASP_Shatter")) {
                    inf = Data.item.byId.get("ASP_Shatter");
                    propsPower = inf.props.power;
                    if (propsPower == null) {
                        var101 = 0.0;
                    } else {
                        typeof2 = Type.typeof(propsPower);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var101 = cast(propsPower, Float);
                            case TBool:
                                var101 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(var40):
                                if (var40 != hl.types.ArrayBase) {
                                    if (var40 != String) {
                                        var101 = 0.0;
                                    } else {
                                        if (propsPower == null) {
                                            var53 = null;
                                        } else {
                                            var53 = Std.string(propsPower);
                                        }
                                        var101 = cast(Std.parseInt("0x" + var53.substr(1, 999)), Int);
                                    }
                                } else {
                                    var43 = propsPower;
                                    if (var43.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var117 = var43[0];
                                            if (null == null) {
                                                var46 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var127 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var127;
                                                var46 = 0.9 + ((Std.int(var127) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var139 = var117 * var46;
                                            if (Type.typeof(var43[0]) == Type.ValueType.TInt) {
                                                var152 = Std.int((var139 > 0.0 ? var139 + 0.5 : (var139 < 0.0 ? var139 - 0.5 : 0.0)));
                                            } else {
                                                var152 = var139;
                                            }
                                            var101 = var152;
                                        } else {
                                            var101 = var43[0];
                                        }
                                    } else {
                                        if (false) {
                                            var101 = (var43[0] + var43[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var170 = var43[0];
                                                var101 = var170 + Math.random() * (var43[1] - var170);
                                            } else {
                                                var186 = var43[0];
                                                var194 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var194;
                                                var101 = var186 + ((Std.int(var194) & 1073741823) : Int) % 10007 / 10007.0 * (var43[1] - var186);
                                            }
                                        }
                                    }
                                }
                            default:
                                var101 = 0.0;
                        }
                    }
                    heroBrutalityTier = hero.brutalityTier;
                    heroSurvivalTier = hero.survivalTier;
                    heroTacticTier = hero.tacticTier;
                    if (heroTacticTier < heroSurvivalTier) {
                        var55 = heroSurvivalTier;
                    } else {
                        var55 = heroTacticTier;
                    }
                    var222 = var101;
                    if (var55 < heroBrutalityTier) {
                        var56 = heroBrutalityTier;
                    } else {
                        var56 = var55;
                    }
                    dmg = Const.scaleValueToTier(var222, var56, cast(inf.commonProps.customScaling, Float));
                    atk2 = tool.atk.AttackUtils.createFromHero(hero, dmg, null);
                    atk2.addTag(7);
                    tool.atk.AttackUtils.hit(atk2, (cast this.parent : en.Mob));
                }
            }
        }
    }

    public override function postHitResultUpdate(atk: tool.atk.AttackData): Void {
        var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var parent2: en.Mob;
        var propsDuration: Float;
        var var17: Float;
        var parent5: en.Mob;
        var propsDuration2: Float;
        var var20: Float;
        var parent6: en.Mob;
        var propsDuration3: Float;
        var var23: Float;
        var var32: Bool;
        var f: Float;
        var parent9: en.Mob;
        var parent3: en.Mob;
        var props2: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
        var var191: Null<Float>;
        var parent4: en.Mob;
        var var248: Float;
        super.postHitResultUpdate(atk);
        if ((atk.hasTag(18) || atk.source != null && Std.is(atk.source, en.Hero) && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && atk.hasTag(25)) {
            if (atk.hasAffix("FireShield")) {
                inf = Data.affix.byId.get("FireShield");
                parent2 = (cast this.parent : en.Mob);
                propsDuration = cast(inf.props.duration, Float);
                var17 = Const.scaleHeroValueToTier(inf.props.dps, atk.sourceTier);
                var17 *= atk.dmgMultiplier;
                parent2.setAffectS(88, propsDuration, var17, null);
            }
            if (atk.hasAffix("PoisonShield")) {
                inf = Data.affix.byId.get("PoisonShield");
                parent5 = (cast this.parent : en.Mob);
                propsDuration2 = cast(inf.props.duration, Float);
                var20 = Const.scaleHeroValueToTier(inf.props.dps, atk.sourceTier);
                var20 *= atk.dmgMultiplier;
                parent5.setAffectS(90, propsDuration2, var20, null);
            }
            if (atk.hasAffix("BleedShield")) {
                inf = Data.affix.byId.get("BleedShield");
                parent6 = (cast this.parent : en.Mob);
                propsDuration3 = cast(inf.props.duration, Float);
                var23 = Const.scaleHeroValueToTier(inf.props.dps, atk.sourceTier);
                var23 *= atk.dmgMultiplier;
                parent6.setAffectS(89, propsDuration3, var23, null);
            }
            if (atk.hasAffix("FrostShield")) {
                inf = Data.affix.byId.get("FrostShield");
                (cast this.parent : en.Mob).setAffectS(23, cast(inf.props.duration, Float), 0.0, null);
            }
            if (atk.hasAffix("StunShield")) {
                inf = Data.affix.byId.get("StunShield");
                (cast this.parent : en.Mob).setAffectS(8, cast(inf.props.duration, Float), 0.0, null);
            }
        }
        if (atk.hitResult != HitResult.Miss && atk.hitResult != HitResult.Block && (atk.hasTag(18) || atk.source != null && Std.is(atk.source, en.Hero) && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && atk.dmgType == DamageType.Physical) {
            var parent7: en.Mob = (cast this.parent : en.Mob);
            if (parent7._infos == null) {
                parent7._infos = Data.mob.byId.get(parent7.type);
            }
            var32 = parent7._infos.props.directHitStunChance != null;
        } else {
            var32 = false;
        }
        if (var32 && atk.breachBonus > -1.0) {
            var parent8: en.Mob = (cast this.parent : en.Mob);
            if (parent8._infos == null) {
                parent8._infos = Data.mob.byId.get(parent8.type);
            }
            var c: Float = cast(parent8._infos.props.directHitStunChance, Float) * ((cast this.parent : en.Mob).elite ? 0.15 : 1.0);
            if ((cast this.parent : en.Mob).elite) {
                f = (cast this.parent : en.Mob).getDiminishingFactor(5, 1, 5, null);
            } else {
                f = (cast this.parent : en.Mob).getDiminishingFactor(5, 3, 10, null);
            }
            if (Math.random() < c) {
                parent9 = (cast this.parent : en.Mob);
                parent3 = (cast this.parent : en.Mob);
                if (parent3._infos == null) {
                    parent3._infos = Data.mob.byId.get(parent3.type);
                }
                props2 = parent3._infos.props;
                if (props2.directHitStunDuration == null) {
                    var191 = 0.45;
                } else {
                    parent4 = (cast this.parent : en.Mob);
                    if (parent4._infos == null) {
                        parent4._infos = Data.mob.byId.get(parent4.type);
                    }
                    var191 = parent4._infos.props.directHitStunDuration;
                }
                parent9.setAffectS(8, cast(var191, Float) * f, 0.0, null);
            }
        }
        if (atk.isSuccess()) {
            if (atk.hasAffix("HeavyStun")) {
                (cast this.parent : en.Mob).setAffectS(8, cast((cast Data.affix.byId.get("HeavyStun") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.duration, Float) * (cast this.parent : en.Mob).getDiminishingFactor(6, 5, 12, null), 0.0, null);
            }
            if (atk.hasAffix("RootOnHit")) {
                var248 = cast((cast Data.affix.byId.get("RootOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.duration, Float) * (cast this.parent : en.Mob).getDiminishingFactor(73, 5, 12, null);
                (cast this.parent : en.Mob).setAffectS(15, var248, 0.0, null);
                (cast this.parent : en.Mob)._level.fx.roots((cast this.parent : en.Mob), var248, 5290069);
            }
        }
        this.applyNetworkingPerk(atk);
        if (atk.dmgType != DamageType.ExtraDamage && atk.isSuccess() && !atk.hasTag(27)) {
            this.extraDamageEffects(atk);
        }
    }

    public function extraDamageEffects(atk: tool.atk.AttackData): Void {
        var var23: Bool;
        var var46: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var64: Bool;
        var a: tool.atk.AttackData;
        var var104: Bool;
        var var109: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var129: Bool;
        if ((cast this.parent : en.Mob).affects[107].length > 0) {
            var cd2: tool.Cooldown = (cast this.parent : en.Mob).cd;
            var cd3: tool.Cooldown = (cast this.parent : en.Mob).cd;
            var var42: Float = cast((cast Data.item.byId.get("RootTrap") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.effectCD, Float) * cd3.baseFps;
            if (cd2.fastCheck.exists(-1914699776)) {
                var23 = true;
            } else {
                var46 = Math.ffloor(var42 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1914699776);
                if (get2 == null || var46 >= get2.frames || !false) {
                    if (var46 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var46;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1914699776, var46);
                            cd2.fastCheck.set(-1914699776, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var23 = false;
            }
            var64 = !var23;
        } else {
            var64 = false;
        }
        if (var64) {
            a = tool.atk.AttackUtils.createFromHero(null, (cast this.parent : en.Mob).getHighestAffectValue(107), 1);
            a.dmgType = DamageType.ExtraDamage;
            tool.atk.AttackUtils.hit(a, (cast this.parent : en.Mob));
        }
        if ((cast this.parent : en.Mob).affects[106].length > 0) {
            var cd4: tool.Cooldown = (cast this.parent : en.Mob).cd;
            var cd5: tool.Cooldown = (cast this.parent : en.Mob).cd;
            var var100: Float = cast((cast Data.item.byId.get("MarkBow") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.effectCD, Float) * cd5.baseFps;
            if (cd4.fastCheck.exists(-1912602624)) {
                var104 = true;
            } else {
                var109 = Math.ffloor(var100 * 1000.0) / 1000.0;
                get3 = cd4.fastCheck.get(-1912602624);
                if (get3 == null || var109 >= get3.frames || !false) {
                    if (var109 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd4.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd4.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var109;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(-1912602624, var109);
                            cd4.fastCheck.set(-1912602624, cdInst2);
                            cd4.cdList.push(cdInst2);
                        }
                    }
                }
                var104 = false;
            }
            var129 = !var104;
        } else {
            var129 = false;
        }
        if (var129) {
            a = tool.atk.AttackUtils.createFromHero(null, (cast this.parent : en.Mob).getHighestAffectValue(106), 1);
            a.dmgType = DamageType.ExtraDamage;
            tool.atk.AttackUtils.hit(a, (cast this.parent : en.Mob));
        }
    }

    public function applyNetworkingPerk(atk: tool.atk.AttackData): Void {
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var60: Array<en.Mob>;
        var parent2: en.Mob;
        var var29: Float;
        var var80: Float;
        var var87: Float;
        var var100: Float;
        var var37: Bool;
        var connected: Array<en.Mob>;
        var prct: Float;
        var atk2: tool.atk.AttackData;
        var eCd: tool.Cooldown;
        var var138: Float;
        var var142: Bool;
        var var147: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var165: Bool;
        var parent3: en.Mob;
        var parent4: en.Mob;
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero != null && atk.isSuccess()) {
            if ((cast this.parent : en.Mob).affects[87].length > 0 && !atk.hasTag(20)) {
                inf = Data.item.byId.get("P_ShareDamage");
                var60 = ([] : Array<en.Mob>);
                for (var67 in (cast pr.Level.inlineL41((cast this.parent : en.Mob)._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    if (var67 != (cast this.parent : en.Mob)) {
                        if (var67.affects[87].length > 0) {
                            parent2 = (cast this.parent : en.Mob);
                            if (parent2 == null) {
                                var29 = 99999.0;
                            } else {
                                if (parent2 == null) {
                                    var80 = 99999.0;
                                } else {
                                    var87 = var67.cx + var67.xr - (parent2.cx + parent2.xr);
                                    var100 = var67.cy + var67.yr - 0.020833333333333332 * var67.hei - (parent2.cy + parent2.yr - 0.020833333333333332 * parent2.hei);
                                    var80 = var87 * var87 + var100 * var100;
                                }
                                var29 = Math.sqrt(var80);
                            }
                            var37 = var29 < cast(inf.props.range, Float);
                        } else {
                            var37 = false;
                        }
                    } else {
                        var37 = false;
                    }
                    if (var37) {
                        var60.push(var67);
                    }
                }
                connected = var60;
                if (connected.length > 0) {
                    prct = Math.min(cast(inf.commonProps.scaledValueCap, Float), Const.scaleValueToTier(inf.props.prct, hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float)));
                    for (e in connected) {
                        atk2 = tool.atk.AttackUtils.createFromHero(hero, atk.finalDmg * prct, 1);
                        atk2.addTag(20);
                        atk2.addTag(14);
                        atk2.addTag(7);
                        tool.atk.AttackUtils.hit(atk2, e);
                        if (e.life > 0 && e.cd != null) {
                            eCd = e.cd;
                            var138 = cast(inf.props.tick, Float) * e.cd.baseFps;
                            if (eCd.fastCheck.exists(-1916796928)) {
                                var142 = true;
                            } else {
                                var147 = Math.ffloor(var138 * 1000.0) / 1000.0;
                                get2 = eCd.fastCheck.get(-1916796928);
                                if (get2 == null || var147 >= get2.frames || !false) {
                                    if (var147 <= 0.0 && get2 != null) {
                                        if (get2 != null) {
                                            eCd.cdList.remove(get2);
                                            get2.frames = 0.0;
                                            eCd.fastCheck.remove(get2.k);
                                        }
                                    } else {
                                        if (get2 != null) {
                                            get2.frames = var147;
                                        } else {
                                            cdInst = new tool.Cooldown.CdInst(-1916796928, var147);
                                            eCd.fastCheck.set(-1916796928, cdInst);
                                            eCd.cdList.push(cdInst);
                                        }
                                    }
                                }
                                var142 = false;
                            }
                            var165 = !var142;
                        } else {
                            var165 = true;
                        }
                        if (var165) {
                            parent3 = (cast this.parent : en.Mob);
                            parent4 = (cast this.parent : en.Mob);
                            (cast this.parent : en.Mob)._level.fx.lightningBolt((parent3.cx + parent3.xr) * 24.0, (parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 0.2, 3276031, 56774, null, null, null);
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

    public function addTargetAffixes(affect: Int, aff: Array<Dynamic>): Void {
        this.extraTargetAffixes.set(affect, cast aff);
    }
}

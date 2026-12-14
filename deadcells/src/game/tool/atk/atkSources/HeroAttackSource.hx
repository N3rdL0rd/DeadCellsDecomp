// This file has been completely decompiled.
package tool.atk.atkSources;
class HeroAttackSource extends tool.atk.AttackSource.AttackSourceImpl {
    public var invisibilityDmgBonus: Float;

    public function new(parent: en.Hero) {
        super(parent);
    }

    public override function onHitInit(atk: tool.atk.AttackData): Void {
        super.onHitInit(atk);
        var parent2: en.Hero = (cast this.parent : en.Hero);
        if (parent2 == null) {
            this.parent = (cast this.parent : en.Hero);
        }
        var parent3: en.Hero = (cast this.parent : en.Hero);
        if (parent3.life > 0 && !parent3.destroyed) {
            (cast this.parent : en.Hero).onCombatAction();
        }
    }

    public override function updateAffixes(atk: tool.atk.AttackData): Void {
        super.updateAffixes(atk);
        if (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) {
            if ((cast this.parent : en.Hero).affects[82].length > 0) {
                atk.addAffix("PoisonOnHit");
            }
        }
    }

    public override function preAttack(atk: tool.atk.AttackData): Void {
        var var31: Entity;
        var var38: Int;
        var var41: Entity;
        super.preAttack(atk);
        if (!atk.hasTag(29)) {
            if ((cast this.parent : en.Hero).affects[48].length > 0) {
                if ((cast this.parent : en.Hero).affects[123].length > 0) {
                    this.invisibilityDmgBonus = (cast this.parent : en.Hero).getHighestAffectValue(123);
                } else {
                    if (atk.carrier != null) {
                        if (atk.carrier != null) {
                            var31 = atk.carrier;
                        } else {
                            var31 = atk.source;
                        }
                        var38 = var31.affects[123].length;
                        if (var38 > 0) {
                            if (atk.carrier != null) {
                                var41 = atk.carrier;
                            } else {
                                var41 = atk.source;
                            }
                            this.invisibilityDmgBonus = var41.getHighestAffectValue(123);
                        } else {
                            this.invisibilityDmgBonus = 0.0;
                        }
                    } else {
                        this.invisibilityDmgBonus = 0.0;
                    }
                }
            } else {
                if (atk.carrier != null) {
                    if (atk.carrier != null) {
                        var31 = atk.carrier;
                    } else {
                        var31 = atk.source;
                    }
                    var38 = var31.affects[123].length;
                    if (var38 > 0) {
                        if (atk.carrier != null) {
                            var41 = atk.carrier;
                        } else {
                            var41 = atk.source;
                        }
                        this.invisibilityDmgBonus = var41.getHighestAffectValue(123);
                    } else {
                        this.invisibilityDmgBonus = 0.0;
                    }
                } else {
                    this.invisibilityDmgBonus = 0.0;
                }
            }
            (cast this.parent : en.Hero).onInvisibilityBreakingAction();
        }
    }

    public override function computeBonusMul(atk: tool.atk.AttackData, target: Entity): Float {
        var var117: Float;
        var typeof2: Type.ValueType;
        var var47: String;
        var var37: Array<Float>;
        var var133: Float;
        var var40: Float;
        var var143: Float;
        var var155: Float;
        var var168: Float;
        var var186: Float;
        var var202: Float;
        var var210: Float;
        var dmgBonusMul: Float = super.computeBonusMul(atk, target);
        if ((cast this.parent : en.Hero).affects[52].length > 0) {
            dmgBonusMul += cast((cast Data.affix.byId.get("DeployedDmg") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float);
        }
        if ((cast this.parent : en.Hero).affects[51].length > 0) {
            dmgBonusMul += cast((cast Data.item.byId.get("HeavyTurret") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.prct, Float);
        }
        if (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) {
            if ((cast this.parent : en.Hero).affects[112].length > 0) {
                dmgBonusMul += (cast this.parent : en.Hero).getHighestAffectValue(112);
            }
        }
        if (atk.hitResult != HitResult.Block && this.invisibilityDmgBonus > 0.0) {
            dmgBonusMul += this.invisibilityDmgBonus;
        }
        if (atk.hasAffix("GoldDamageBuff")) {
            var var114: Dynamic = cast((cast Data.affix.byId.get("GoldDamageBuff") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float) * (cast this.parent : en.Hero)._level.game.data.money / 100.0;
            if (var114 == null) {
                var117 = 0.0;
            } else {
                typeof2 = Type.typeof(var114);
                switch (typeof2) {
                    case TInt, TFloat:
                        var117 = cast(var114, Float);
                    case TBool:
                        var117 = (cast(var114, Bool) == true ? 1.0 : 0.0);
                    case TClass(var34):
                        if (var34 != hl.types.ArrayBase) {
                            if (var34 != String) {
                                var117 = 0.0;
                            } else {
                                if (var114 == null) {
                                    var47 = null;
                                } else {
                                    var47 = Std.string(var114);
                                }
                                var117 = cast(Std.parseInt("0x" + var47.substr(1, 999)), Int);
                            }
                        } else {
                            var37 = var114;
                            if (var37.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var133 = var37[0];
                                    if (null == null) {
                                        var40 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var143 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var143;
                                        var40 = 0.9 + ((Std.int(var143) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var155 = var133 * var40;
                                    if (Type.typeof(var37[0]) == Type.ValueType.TInt) {
                                        var168 = Std.int((var155 > 0.0 ? var155 + 0.5 : (var155 < 0.0 ? var155 - 0.5 : 0.0)));
                                    } else {
                                        var168 = var155;
                                    }
                                    var117 = var168;
                                } else {
                                    var117 = var37[0];
                                }
                            } else {
                                if (false) {
                                    var117 = (var37[0] + var37[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var186 = var37[0];
                                        var117 = var186 + Math.random() * (var37[1] - var186);
                                    } else {
                                        var202 = var37[0];
                                        var210 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var210;
                                        var117 = var202 + ((Std.int(var210) & 1073741823) : Int) % 10007 / 10007.0 * (var37[1] - var202);
                                    }
                                }
                            }
                        }
                    default:
                        var117 = 0.0;
                }
            }
            dmgBonusMul += var117;
        }
        if ((cast this.parent : en.Hero).affects[135].length > 0) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("MobiusString");
            dmgBonusMul += cast(inf.props.prct, Float) * (cast this.parent : en.Hero).countAffect(135);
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
        var var57: Float;
        var var58: Float;
        var var65: Float;
        var var78: Float;
        var isCloseRange: Bool;
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var106: Float;
        var var130: Bool;
        var var37: Int;
        var dmgBonusMulPerks: Array<Float> = [1.0];
        var applyMutationDmgMult: ((String, Int) -> Void) = (this_, itemKind) -> {
        var length2: Int = (cast this.parent : en.Hero).affects[itemKind].length;
        if (length2 > 0) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get(this_);
            var scale: Float = cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * (cast this.parent : en.Hero).getRelevantPerkTier(this_);
            var var22: Array<Float> = dmgBonusMulPerks;
            var22[0] = var22[0] + scale;
        }
        return;
    };
        var applyStackMutationDmgMult: ((String, Int) -> Void) = (this_, itemKind) -> {
        var length2: Int = (cast this.parent : en.Hero).affects[itemKind].length;
        if (length2 > 0) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get(this_);
            var scale: Float = (cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * (cast this.parent : en.Hero).getRelevantPerkTier(this_)) * (cast this.parent : en.Hero).countAffect(itemKind);
            var var22: Array<Float> = dmgBonusMulPerks;
            var22[0] = var22[0] + scale;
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
            var parent2: en.Hero = (cast this.parent : en.Hero);
            if (target == null) {
                var57 = 99999.0;
            } else {
                if (target == null) {
                    var58 = 99999.0;
                } else {
                    var65 = parent2.cx + parent2.xr - (target.cx + target.xr);
                    var78 = parent2.cy + parent2.yr - 0.020833333333333332 * parent2.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                    var58 = var65 * var65 + var78 * var78;
                }
                var57 = Math.sqrt(var58);
            }
            isCloseRange = var57 <= (cast 4);
        } else {
            isCloseRange = false;
        }
        if ((cast this.parent : en.Hero).inventory.hasItem("P_DmgNearRanged") && (atk.carrier != null || atk.hasTag(14)) && isCloseRange) {
            inf = Data.item.byId.get("P_DmgNearRanged");
            var prct: Float = cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * (cast this.parent : en.Hero).getRelevantPerkTier("P_DmgNearRanged");
            var commonPropsScaledValueCap: Float = cast(inf.commonProps.scaledValueCap, Float);
            if (prct < commonPropsScaledValueCap) {
                var106 = prct;
            } else {
                var106 = commonPropsScaledValueCap;
            }
            prct = var106;
            dmgBonusMulPerks[0] = dmgBonusMulPerks[0] + prct;
        }
        if ((cast this.parent : en.Hero).inventory.hasItem("P_DemonicForce")) {
            var parent3: en.Hero = (cast this.parent : en.Hero);
            var130 = parent3.affects[32].length > 0 || parent3.hasWeaponEquipped("EvilSword") || parent3.hasWeaponEquippedInBackpack("EvilSword");
        } else {
            var130 = false;
        }
        if (var130) {
            inf = Data.item.byId.get("P_DemonicForce");
            var var140: Int = (cast this.parent : en.Hero).curseCounter - 1;
            var propsCount: Int = cast(inf.props.count, Int);
            var propsPrct: Float = cast(inf.props.prct, Float);
            var propsPrct2: Float = cast(inf.props.prct2, Float);
            if (var140 < 0) {
                var37 = 0;
            } else {
                if (propsCount < var140) {
                    var37 = propsCount;
                } else {
                    var37 = var140;
                }
            }
            dmgBonusMulPerks[0] = dmgBonusMulPerks[0] + (propsPrct + propsPrct2 * var37);
        }
        return dmgBonusMulPerks[0];
    }

    public function computeAspectsBonusMul(atk: tool.atk.AttackData, target: Entity): Float {
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var mult: Float;
        var var143: Bool;
        var dmgBonusMulAspect: Float = 1.0;
        if ((cast this.parent : en.Hero).inventory.hasItem("ASP_Berzerker")) {
            inf = Data.item.byId.get("ASP_Berzerker");
            var hpDiff: Int = (cast this.parent : en.Hero).maxLife - (cast this.parent : en.Hero).life;
            var hpDiffPct: Float = 100 * hpDiff / (cast this.parent : en.Hero).maxLife;
            mult = cast(inf.props.prct, Float) * hpDiffPct;
            dmgBonusMulAspect += mult;
        }
        if ((cast this.parent : en.Hero).inventory.hasItem("ASP_GottaGoFast") && (cast this.parent : en.Hero).hasAnySpeedBuff()) {
            inf = Data.item.byId.get("ASP_GottaGoFast");
            dmgBonusMulAspect += cast(inf.props.prct2, Float);
        }
        if (atk.dmgType == DamageType.Fire && (cast this.parent : en.Hero).inventory.hasItem("ASP_Firestarter")) {
            inf = Data.item.byId.get("ASP_Firestarter");
            mult = 0.0;
            if ((cast this.parent : en.Hero).affects[94].length > 0) {
                mult = cast(inf.props.prct2, Float);
            } else {
                mult = cast(inf.props.prct, Float);
            }
            dmgBonusMulAspect += mult;
        }
        if ((cast this.parent : en.Hero).inventory.hasItem("ASP_Menagerie")) {
            inf = Data.item.byId.get("ASP_Menagerie");
            dmgBonusMulAspect += ((pr.Level.inlineL41((cast this.parent : en.Hero)._level.entitiesByClass, 48197) : Array<Dynamic>).length + (pr.Level.inlineL41((cast this.parent : en.Hero)._level.entitiesByClass, 35936) : Array<Dynamic>).length) * cast(inf.props.prct, Float) + (pr.Level.inlineL41((cast this.parent : en.Hero)._level.entitiesByClass, 43454) : Array<Dynamic>).length * cast(inf.props.prct2, Float);
        }
        if ((cast this.parent : en.Hero).inventory.hasItem("ASP_Damned")) {
            var parent2: en.Hero = (cast this.parent : en.Hero);
            var143 = parent2.affects[32].length > 0 || parent2.hasWeaponEquipped("EvilSword") || parent2.hasWeaponEquippedInBackpack("EvilSword");
        } else {
            var143 = false;
        }
        if (var143) {
            inf = Data.item.byId.get("ASP_Damned");
            dmgBonusMulAspect += cast(inf.props.prct, Float);
        }
        return dmgBonusMulAspect;
    }

    public override function computeBonusAdd(atk: tool.atk.AttackData, target: Entity): Float {
        var var22: Entity;
        var dmgScaledAdd: Float = super.computeBonusAdd(atk, target);
        if ((cast this.parent : en.Hero).inventory.hasItem("P_SuperParry")) {
            if (!atk.hasTag(13)) {
                if (atk.carrier != null) {
                    if (atk.carrier != null) {
                        var22 = atk.carrier;
                    } else {
                        var22 = atk.source;
                    }
                    if (Std.is(var22, en.bu.CounteredBullet)) {
                        dmgScaledAdd += Const.scaleHeroValueToTier((cast Data.item.byId.get("P_SuperParry") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.power, (cast this.parent : en.Hero).getRelevantPerkTier("P_SuperParry"));
                    }
                }
            } else {
                dmgScaledAdd += Const.scaleHeroValueToTier((cast Data.item.byId.get("P_SuperParry") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.power, (cast this.parent : en.Hero).getRelevantPerkTier("P_SuperParry"));
            }
        }
        return dmgScaledAdd;
    }

    public override function onHit(atk: tool.atk.AttackData, target: Entity): Void {
        (cast this.parent : en.Hero).onOwnAttackDealt(atk, target);
    }

    public override function postHitResultUpdate(atk: tool.atk.AttackData, target: Entity): Void {
        var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var inf1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var propsPower: Dynamic;
        var var100: Float;
        var typeof2: Type.ValueType;
        var var46: String;
        var var35: Array<Float>;
        var var115: Float;
        var var39: Float;
        var var40: Float;
        var var145: Float;
        var var163: Float;
        var var178: Float;
        var var184: Float;
        var dmg: Float;
        var cd2: tool.Cooldown;
        var var229: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var303: Bool;
        var cd3: tool.Cooldown;
        var var270: Int;
        var var277: Float;
        var var280: Bool;
        var var285: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var propsPrct: Null<Float>;
        var var310: Float;
        var typeof3: Type.ValueType;
        var var437: String;
        var var321: Array<Float>;
        var var334: Float;
        var var343: Float;
        var var348: Float;
        var var360: Float;
        var var376: Float;
        var var394: Float;
        var var410: Float;
        var var418: Float;
        var scaleValueToTier2: Float;
        var commonPropsScaledValueCap: Float;
        var pct: Float;
        var parent2: en.Hero;
        var var468: Float;
        var var472: Int;
        var var475: Int;
        var var479: Int;
        var parent3: en.Hero;
        var relevantPerkTier: Int;
        var var506: Float;
        var var519: Float;
        var var520: Float;
        var cdInst3: tool.Cooldown.CdInst;
        var var582: Float;
        var var596: Float;
        var parent5: en.Hero;
        var var617: Bool;
        var a: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var parent6: en.Hero;
        var var640: Float;
        var var644: Int;
        var var648: Int;
        var var652: Int;
        var cd5: tool.Cooldown;
        var var672: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var parent7: en.Hero;
        var var714: Bool;
        var itemStat: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var parent8: en.Hero;
        var var747: Float;
        var var751: Int;
        var var755: Int;
        var var759: Int;
        var parent9: en.Hero;
        var var773: Float;
        var var777: Int;
        var var781: Int;
        var var785: Int;
        var cd6: tool.Cooldown;
        var var805: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var parent10: en.Hero;
        var var840: Bool;
        var var861: Float;
        var var864: Int;
        var var865: Int;
        var maxLife: Int;
        var var877: Float;
        var var881: Int;
        var var883: Int;
        var var887: Int;
        var var895: Int;
        var var897: Int;
        var heal1001: Int;
        var cd7: tool.Cooldown;
        var var915: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var var1003: Float;
        var var1005: Float;
        var var1015: Float;
        var var1029: Float;
        var isCloseRange: Bool;
        var targetIsLocked: Bool;
        var var1098: Float;
        var var1112: Float;
        var cdInst8: tool.Cooldown.CdInst;
        var var3911: Float;
        var var1178: Int;
        var var1179: Int;
        super.postHitResultUpdate(atk, target);
        var targetIsMob: Bool = Std.is(target, en.Mob);
        if (targetIsMob && atk.hasTag(25)) {
            if ((atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && atk.hasAffix("CounterAttack")) {
                inf = Data.affix.byId.get("CounterAttack");
                (cast this.parent : en.Hero).setAffectS(50, cast(inf.props.duration, Float), 0.0, null);
            }
            if ((cast this.parent : en.Hero).inventory.hasItem("P_DmgParry")) {
                inf1 = Data.item.byId.get("P_DmgParry");
                propsPower = inf1.props.power;
                if (propsPower == null) {
                    var100 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var100 = cast(propsPower, Float);
                        case TBool:
                            var100 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var32):
                            if (var32 != hl.types.ArrayBase) {
                                if (var32 != String) {
                                    var100 = 0.0;
                                } else {
                                    if (propsPower == null) {
                                        var46 = null;
                                    } else {
                                        var46 = Std.string(propsPower);
                                    }
                                    var100 = cast(Std.parseInt("0x" + var46.substr(1, 999)), Int);
                                }
                            } else {
                                var35 = propsPower;
                                if (var35.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var115 = var35[0];
                                        if (null == null) {
                                            var39 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var40 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var40;
                                            var39 = 0.9 + ((Std.int(var40) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var40 = var115 * var39;
                                        if (Type.typeof(var35[0]) == Type.ValueType.TInt) {
                                            var145 = Std.int((var40 > 0.0 ? var40 + 0.5 : (var40 < 0.0 ? var40 - 0.5 : 0.0)));
                                        } else {
                                            var145 = var40;
                                        }
                                        var100 = var145;
                                    } else {
                                        var100 = var35[0];
                                    }
                                } else {
                                    if (false) {
                                        var100 = (var35[0] + var35[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var163 = var35[0];
                                            var100 = var163 + Math.random() * (var35[1] - var163);
                                        } else {
                                            var178 = var35[0];
                                            var184 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var184;
                                            var100 = var178 + ((Std.int(var184) & 1073741823) : Int) % 10007 / 10007.0 * (var35[1] - var178);
                                        }
                                    }
                                }
                            }
                        default:
                            var100 = 0.0;
                    }
                }
                dmg = Const.scaleHeroValueToTier(var100, (cast this.parent : en.Hero).getRelevantPerkTier(inf1.id));
                (cast this.parent : en.Hero).setAffectS(108, cast(inf1.props.duration, Float), dmg, null);
                cd2 = (cast this.parent : en.Hero).cd;
                var229 = Math.ffloor(1.0 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1778384896);
                if (get2 == null || var229 >= get2.frames || !false) {
                    if (var229 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var229;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1778384896, var229);
                            cd2.fastCheck.set(-1778384896, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
            inf1 = Data.item.byId.get("P_HealOnParry");
            if (!atk.hasTag(18) && (atk.source == null || atk.carrier != null || atk.hasTag(14) || atk.hasTag(29)) || (cast target : en.Mob).isTrashMob() || !(cast this.parent : en.Hero).inventory.hasItem("P_HealOnParry")) {
                var303 = false;
            } else {
                cd3 = (cast this.parent : en.Hero).cd;
                var270 = -1776287744 | (target.__uid & 2097151);
                var277 = cast(inf1.props.duration, Float) * (cast this.parent : en.Hero).cd.baseFps;
                if (cd3.fastCheck.exists(var270)) {
                    var280 = true;
                } else {
                    var285 = Math.ffloor(var277 * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(var270);
                    if (get3 == null || var285 >= get3.frames || !false) {
                        if (var285 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var285;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(var270, var285);
                                cd3.fastCheck.set(var270, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var280 = false;
                }
                var303 = !var280;
            }
            if (var303) {
                propsPrct = inf1.props.prct;
                if (propsPrct == null) {
                    var310 = 0.0;
                } else {
                    typeof3 = Type.typeof(propsPrct);
                    switch (typeof3) {
                        case TInt, TFloat:
                            var310 = cast(propsPrct, Float);
                        case TBool:
                            var310 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                        case TClass(var317):
                            if (var317 != hl.types.ArrayBase) {
                                if (var317 != String) {
                                    var310 = 0.0;
                                } else {
                                    if (propsPrct == null) {
                                        var437 = null;
                                    } else {
                                        var437 = Std.string(propsPrct);
                                    }
                                    var310 = cast(Std.parseInt("0x" + var437.substr(1, 999)), Int);
                                }
                            } else {
                                var321 = cast cast propsPrct;
                                if (var321.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var334 = var321[0];
                                        if (null == null) {
                                            var343 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var348 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var348;
                                            var343 = 0.9 + ((Std.int(var348) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var360 = var334 * var343;
                                        if (Type.typeof(var321[0]) == Type.ValueType.TInt) {
                                            var376 = Std.int((var360 > 0.0 ? var360 + 0.5 : (var360 < 0.0 ? var360 - 0.5 : 0.0)));
                                        } else {
                                            var376 = var360;
                                        }
                                        var310 = var376;
                                    } else {
                                        var310 = var321[0];
                                    }
                                } else {
                                    if (false) {
                                        var310 = (var321[0] + var321[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var394 = var321[0];
                                            var310 = var394 + Math.random() * (var321[1] - var394);
                                        } else {
                                            var410 = var321[0];
                                            var418 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var418;
                                            var310 = var410 + ((Std.int(var418) & 1073741823) : Int) % 10007 / 10007.0 * (var321[1] - var410);
                                        }
                                    }
                                }
                            }
                        default:
                            var310 = 0.0;
                    }
                }
                scaleValueToTier2 = Const.scaleValueToTier(var310, (cast this.parent : en.Hero).getRelevantPerkTier(inf1.id), cast(inf1.commonProps.customScaling, Float));
                commonPropsScaledValueCap = cast(inf1.commonProps.scaledValueCap, Float);
                if (scaleValueToTier2 < commonPropsScaledValueCap) {
                    pct = scaleValueToTier2;
                } else {
                    pct = commonPropsScaledValueCap;
                }
                if ((cast this.parent : en.Hero).inventory.hasItem("P_Health")) {
                    pct = 0.0;
                }
                parent2 = (cast this.parent : en.Hero);
                var468 = (cast this.parent : en.Hero).maxLife * pct;
                if (var468 > 0.0) {
                    var472 = Std.int(var468 + 0.5);
                    var475 = (var472 < var468 ? var472 + 1 : var472);
                } else {
                    if (var468 < 0.0) {
                        var479 = Std.int(var468 - 0.5);
                        var475 = (var479 < var468 ? var479 + 1 : var479);
                    } else {
                        var475 = 0;
                    }
                }
                new pow.Heal(parent2, var475, cast 1, 0.2);
            }
            if ((cast this.parent : en.Hero).inventory.hasItem("P_CDR_Parry")) {
                inf1 = Data.item.byId.get("P_CDR_Parry");
                parent3 = (cast this.parent : en.Hero);
                relevantPerkTier = (cast this.parent : en.Hero).getRelevantPerkTier(inf1.id);
                if (inf1.commonProps.scaledValueCap == null) {
                    var506 = 999.0;
                } else {
                    var506 = cast(inf1.commonProps.scaledValueCap, Float);
                }
                var519 = cast(inf1.commonProps.actcdr, Float) + (relevantPerkTier - 1) * cast(inf1.commonProps.actcdrIncPerTier, Float);
                if (var519 < var506) {
                    var520 = var519;
                } else {
                    var520 = var506;
                }
                parent3.reduceAllActiveCooldowns(var520);
            }
            (cast this.parent : en.Hero).onPerfectParry(atk);
        }
        if ((cast this.parent : en.Hero).inventory.hasItem("P_CDR_Crit") && atk.hitResult == HitResult.Critical && targetIsMob && !(cast this.parent : en.Hero).cd.fastCheck.exists(-1774190592)) {
            inf1 = Data.item.byId.get("P_CDR_Crit");
            var cd4: tool.Cooldown = (cast this.parent : en.Hero).cd;
            var var554: Float = Math.ffloor(cast(inf1.props.effectCD, Float) * (cast this.parent : en.Hero).cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(-1774190592);
            if (get4 == null || var554 >= get4.frames || !false) {
                if (var554 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var554;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(-1774190592, var554);
                        cd4.fastCheck.set(-1774190592, cdInst3);
                        cd4.cdList.push(cdInst3);
                    }
                }
            }
            var parent4: en.Hero = (cast this.parent : en.Hero);
            var relevantPerkTier2: Int = (cast this.parent : en.Hero).getRelevantPerkTier(inf1.id);
            if (inf1.commonProps.scaledValueCap == null) {
                var582 = 999.0;
            } else {
                var582 = cast(inf1.commonProps.scaledValueCap, Float);
            }
            var var595: Float = cast(inf1.commonProps.actcdr, Float) + (relevantPerkTier2 - 1) * cast(inf1.commonProps.actcdrIncPerTier, Float);
            if (var595 < var582) {
                var596 = var595;
            } else {
                var596 = var582;
            }
            parent4.reduceAllActiveCooldowns(var596);
        }
        if (!(cast this.parent : en.Hero).inventory.hasItem("P_Health")) {
            if (atk.hasAffix("Leech") && (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && targetIsMob) {
                parent5 = (cast this.parent : en.Hero);
                var617 = parent5.life > 0 && !parent5.destroyed;
            } else {
                var617 = false;
            }
            if (var617 && !(cast this.parent : en.Hero).cd.fastCheck.exists(-1772093440) && atk.hitResult != HitResult.Block) {
                a = Data.affix.byId.get("Leech");
                parent6 = (cast this.parent : en.Hero);
                var640 = cast(a.props.prct, Float) * (cast this.parent : en.Hero).maxLife;
                if (var640 > 0.0) {
                    var644 = Std.int(var640 + 0.5);
                    var648 = (var644 < var640 ? var644 + 1 : var644);
                } else {
                    if (var640 < 0.0) {
                        var652 = Std.int(var640 - 0.5);
                        var648 = (var652 < var640 ? var652 + 1 : var652);
                    } else {
                        var648 = 0;
                    }
                }
                parent6.heal(var648);
                cd5 = (cast this.parent : en.Hero).cd;
                var672 = Math.ffloor(cast(a.props.coolDown, Float) * (cast this.parent : en.Hero).cd.baseFps * 1000.0) / 1000.0;
                get5 = cd5.fastCheck.get(-1772093440);
                if (get5 == null || var672 >= get5.frames || !false) {
                    if (var672 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            cd5.cdList.remove(get5);
                            get5.frames = 0.0;
                            cd5.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var672;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(-1772093440, var672);
                            cd5.fastCheck.set(-1772093440, cdInst4);
                            cd5.cdList.push(cdInst4);
                        }
                    }
                }
            }
            if ((cast this.parent : en.Hero).affects[78].length > 0 && (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && targetIsMob) {
                parent7 = (cast this.parent : en.Hero);
                var714 = parent7.life > 0 && !parent7.destroyed;
            } else {
                var714 = false;
            }
            if (var714 && !(cast this.parent : en.Hero).cd.fastCheck.exists(-1769996288) && atk.hitResult != HitResult.Block) {
                itemStat = Data.item.byId.get("LeechBuff");
                a = Data.affix.byId.get("Leech");
                if (atk.sourceWeapon != null && atk.sourceWeapon.item != null && atk.sourceWeapon.item.hasTag("HeavyWeapon")) {
                    parent8 = (cast this.parent : en.Hero);
                    var747 = cast(itemStat.props.prct3, Float) * (cast this.parent : en.Hero).maxLife;
                    if (var747 > 0.0) {
                        var751 = Std.int(var747 + 0.5);
                        var755 = (var751 < var747 ? var751 + 1 : var751);
                    } else {
                        if (var747 < 0.0) {
                            var759 = Std.int(var747 - 0.5);
                            var755 = (var759 < var747 ? var759 + 1 : var759);
                        } else {
                            var755 = 0;
                        }
                    }
                    parent8.heal(var755);
                } else {
                    parent9 = (cast this.parent : en.Hero);
                    var773 = cast(itemStat.props.prct2, Float) * (cast this.parent : en.Hero).maxLife;
                    if (var773 > 0.0) {
                        var777 = Std.int(var773 + 0.5);
                        var781 = (var777 < var773 ? var777 + 1 : var777);
                    } else {
                        if (var773 < 0.0) {
                            var785 = Std.int(var773 - 0.5);
                            var781 = (var785 < var773 ? var785 + 1 : var785);
                        } else {
                            var781 = 0;
                        }
                    }
                    parent9.heal(var781);
                }
                cd6 = (cast this.parent : en.Hero).cd;
                var805 = Math.ffloor(cast(a.props.coolDown, Float) * (cast this.parent : en.Hero).cd.baseFps * 1000.0) / 1000.0;
                get6 = cd6.fastCheck.get(-1769996288);
                if (get6 == null || var805 >= get6.frames || !false) {
                    if (var805 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            cd6.cdList.remove(get6);
                            get6.frames = 0.0;
                            cd6.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var805;
                        } else {
                            cdInst5 = new tool.Cooldown.CdInst(-1769996288, var805);
                            cd6.fastCheck.set(-1769996288, cdInst5);
                            cd6.cdList.push(cdInst5);
                        }
                    }
                }
            }
            if (atk.hasAffix("HealMidLife") && (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && targetIsMob) {
                parent10 = (cast this.parent : en.Hero);
                var840 = parent10.life > 0 && !parent10.destroyed;
            } else {
                var840 = false;
            }
            if (var840 && !(cast this.parent : en.Hero).cd.fastCheck.exists(-1772093440) && atk.hitResult != HitResult.Block) {
                a = Data.affix.byId.get("HealMidLife");
                var861 = (cast this.parent : en.Hero).maxLife * cast(a.props.prct2, Float);
                if (var861 >= 0.0) {
                    var864 = Std.int(var861);
                } else {
                    var865 = Std.int(var861);
                    var864 = (var861 == var865 ? var865 : var865 - 1);
                }
                maxLife = var864 - 1;
                var877 = cast(a.props.prct, Float) * (cast this.parent : en.Hero).maxLife;
                if (var877 > 0.0) {
                    var881 = Std.int(var877 + 0.5);
                    var883 = (var881 < var877 ? var881 + 1 : var881);
                } else {
                    if (var877 < 0.0) {
                        var887 = Std.int(var877 - 0.5);
                        var883 = (var887 < var877 ? var887 + 1 : var887);
                    } else {
                        var883 = 0;
                    }
                }
                var895 = maxLife - (cast this.parent : en.Hero).life;
                var897 = (var895 > 0 ? var895 : 0);
                if (var883 < var897) {
                    heal1001 = var883;
                } else {
                    heal1001 = var897;
                }
                (cast this.parent : en.Hero).heal(heal1001);
                cd7 = (cast this.parent : en.Hero).cd;
                var915 = Math.ffloor(cast(a.props.coolDown, Float) * (cast this.parent : en.Hero).cd.baseFps * 1000.0) / 1000.0;
                get7 = cd7.fastCheck.get(-1772093440);
                if (get7 == null || var915 >= get7.frames || !false) {
                    if (var915 <= 0.0 && get7 != null) {
                        if (get7 != null) {
                            cd7.cdList.remove(get7);
                            get7.frames = 0.0;
                            cd7.fastCheck.remove(get7.k);
                        }
                    } else {
                        if (get7 != null) {
                            get7.frames = var915;
                        } else {
                            cdInst6 = new tool.Cooldown.CdInst(-1772093440, var915);
                            cd7.fastCheck.set(-1772093440, cdInst6);
                            cd7.cdList.push(cdInst6);
                        }
                    }
                }
            }
        }
        if (atk.isSuccess() && (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29))) {
            var cd8: tool.Cooldown = (cast this.parent : en.Hero).cd;
            var var954: Float = Math.ffloor((cast this.parent : en.Hero).cd.baseFps * 1000.0) / 1000.0;
            var get8: tool.Cooldown.CdInst = cd8.fastCheck.get(1090519040);
            if (get8 == null || var954 >= get8.frames || !false) {
                if (var954 <= 0.0 && get8 != null) {
                    if (get8 != null) {
                        cd8.cdList.remove(get8);
                        get8.frames = 0.0;
                        cd8.fastCheck.remove(get8.k);
                    }
                } else {
                    if (get8 != null) {
                        get8.frames = var954;
                    } else {
                        cdInst7 = new tool.Cooldown.CdInst(1090519040, var954);
                        cd8.fastCheck.set(1090519040, cdInst7);
                        cd8.cdList.push(cdInst7);
                    }
                }
            }
        }
        if (atk.isSuccess() && atk.hitResult == HitResult.Critical && atk.hasAffix("RunSpeedOnCrit")) {
            (cast this.parent : en.Hero).setAffectS(71, cast((cast Data.affix.byId.get("RunSpeedOnCrit") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.duration, Float), 0.0, null);
        }
        if (!atk.hasTag(18) && (atk.source == null || atk.carrier != null || atk.hasTag(14) || atk.hasTag(29))) {
            var parent11: en.Hero = (cast this.parent : en.Hero);
            if (target == null) {
                var1003 = 99999.0;
            } else {
                if (target == null) {
                    var1005 = 99999.0;
                } else {
                    var1015 = parent11.cx + parent11.xr - (target.cx + target.xr);
                    var1029 = parent11.cy + parent11.yr - 0.020833333333333332 * parent11.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                    var1005 = var1015 * var1015 + var1029 * var1029;
                }
                var1003 = Math.sqrt(var1005);
            }
            isCloseRange = var1003 <= (cast 4);
        } else {
            isCloseRange = true;
        }
        if (target.affects[15].length <= 0) {
            if (target.affects[8].length <= 0) {
                targetIsLocked = target.affects[23].length > 0 || target.affects[133].length > 0;
            } else {
                targetIsLocked = true;
            }
        } else {
            targetIsLocked = true;
        }
        if ((cast this.parent : en.Hero).inventory.hasItem("P_CDR_locked") && !(cast this.parent : en.Hero).cd.fastCheck.exists(-1767899136) && targetIsMob && targetIsLocked && isCloseRange && atk.hasTag(17) && !atk.hasTag(13)) {
            inf1 = Data.item.byId.get("P_CDR_locked");
            var parent12: en.Hero = (cast this.parent : en.Hero);
            var relevantPerkTier3: Int = (cast this.parent : en.Hero).getRelevantPerkTier(inf1.id);
            if (inf1.commonProps.scaledValueCap == null) {
                var1098 = 999.0;
            } else {
                var1098 = cast(inf1.commonProps.scaledValueCap, Float);
            }
            var var1111: Float = cast(inf1.commonProps.actcdr, Float) + (relevantPerkTier3 - 1) * cast(inf1.commonProps.actcdrIncPerTier, Float);
            if (var1111 < var1098) {
                var1112 = var1111;
            } else {
                var1112 = var1098;
            }
            parent12.reduceAllActiveCooldowns(var1112);
            var cd9: tool.Cooldown = (cast this.parent : en.Hero).cd;
            var var1128: Float = Math.ffloor(cast(inf1.props.cooldown, Float) * (cast this.parent : en.Hero).cd.baseFps * 1000.0) / 1000.0;
            var get9: tool.Cooldown.CdInst = cd9.fastCheck.get(-1767899136);
            if (get9 == null || var1128 >= get9.frames || !false) {
                if (var1128 <= 0.0 && get9 != null) {
                    if (get9 != null) {
                        cd9.cdList.remove(get9);
                        get9.frames = 0.0;
                        cd9.fastCheck.remove(get9.k);
                    }
                } else {
                    if (get9 != null) {
                        get9.frames = var1128;
                    } else {
                        cdInst8 = new tool.Cooldown.CdInst(-1767899136, var1128);
                        cd9.fastCheck.set(-1767899136, cdInst8);
                        cd9.cdList.push(cdInst8);
                    }
                }
            }
        }
        if (atk.hasTag(1) && atk.finalDmg > 0 && targetIsMob) {
            var heroProps: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = (cast this.parent : en.Hero).get_infos().props;
            var heal: Float = atk.finalDmg * heroProps.rallyPerHit;
            var var1162: Float = (cast this.parent : en.Hero).maxLife * heroProps.rallyPerHitCap;
            var var3910: Float = (var1162 < heal ? var1162 : heal);
            if ((cast this.parent : en.Hero).affects[28].length > 0) {
                heal = var3910 * (1.0 - heroProps.globalShieldRallyMalus);
                var3911 = heal;
            } else {
                var3911 = var3910;
            }
            if (var3911 >= 0.0) {
                var1178 = Std.int(var3911);
            } else {
                var1179 = Std.int(var3911);
                var1178 = (var3911 == var1179 ? var1179 : var1179 - 1);
            }
            var heal1: Int = Const.getIdealMobTier(var1178);
            var var1188: Float = (cast this.parent : en.Hero).life + heal1;
            if ((cast this.parent : en.Hero).curRally < var1188) {
                heal1 = Std.int((cast this.parent : en.Hero).curRally) - (cast this.parent : en.Hero).life;
            }
            if (heal1 > 0) {
                if (ui.Console.ME.flags.exists("rally")) {
                    ui.Console.ME.log("Rally heal=+" + heal1 + " HP", 8453888);
                }
                (cast this.parent : en.Hero).heal(heal1);
            }
        }
        this.applyNetworkingPerk(atk, target);
        if (atk.dmgType != DamageType.ExtraDamage && atk.isSuccess() && !atk.hasTag(27) && !atk.hasTag(29) && !atk.hasTag(20)) {
            this.extraDamageEffects(atk, target);
        }
    }

    public function extraDamageEffects(atk: tool.atk.AttackData, target: Entity): Void {
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var f: Float;
        var var77: Float;
        var var28: Float;
        var targetCd: tool.Cooldown;
        var var91: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var a: tool.atk.AttackData;
        var propsPower: Dynamic;
        var var160: Float;
        var typeof2: Type.ValueType;
        var var57: String;
        var var51: Array<Float>;
        var var176: Float;
        var var184: Float;
        var var189: Float;
        var var201: Float;
        var var214: Float;
        var var232: Float;
        var var248: Float;
        var var256: Float;
        var damages: Float;
        var targetCd2: tool.Cooldown;
        var var302: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var targetIsMob: Bool = Std.is(target, en.Mob);
        if (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) {
            if ((cast this.parent : en.Hero).inventory.hasItem("P_Bleed") && !target.cd.fastCheck.exists(-1765801984)) {
                inf = Data.item.byId.get("P_Bleed");
                f = target.getDiminishingFactor(36, Std.int(cast(inf.props.count, Int) * 0.66), cast(inf.props.count, Int), null);
                var77 = cast(inf.props.duration, Float) * (0.2 + 0.8 * f);
                var28 = Const.scaleHeroValueToTier(inf.props.dps, atk.sourceTier);
                var28 *= atk.dmgMultiplier;
                target.setAffectS(89, var77, var28, null);
                targetCd = target.cd;
                var91 = Math.ffloor(cast(inf.props.effectCD, Float) * target.cd.baseFps * 1000.0) / 1000.0;
                get2 = targetCd.fastCheck.get(-1765801984);
                if (get2 == null || var91 >= get2.frames || !false) {
                    if (var91 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            targetCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            targetCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var91;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1765801984, var91);
                            targetCd.fastCheck.set(-1765801984, cdInst);
                            targetCd.cdList.push(cdInst);
                        }
                    }
                }
            }
            if (!atk.hasTag(13)) {
                if ((cast this.parent : en.Hero).affects[121].length > 0 && targetIsMob && !atk.hasTag(12)) {
                    a = tool.atk.AttackUtils.createFromHero(null, (cast this.parent : en.Hero).getHighestAffectValue(121), 1);
                    a.dmgType = DamageType.ExtraDamage;
                    tool.atk.AttackUtils.hit(a, target);
                    if (!(cast this.parent : en.Hero).delayer.hasId("removeActiveMeleeDmgBuff")) {
                        (cast this.parent : en.Hero).delayer.addF("removeActiveMeleeDmgBuff", () -> (cast this.parent : en.Hero).removeAllAffects(121), 1.0);
                    }
                }
            }
            if (!atk.hasTag(13) && (cast this.parent : en.Hero).inventory.countItemKind("P_DmgFirstHit") > 0 && !atk.hasTag(12) && targetIsMob && !target.cd.fastCheck.exists(-1763704832)) {
                inf = Data.item.byId.get("P_DmgFirstHit");
                propsPower = inf.props.power;
                if (propsPower == null) {
                    var160 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var160 = cast(propsPower, Float);
                        case TBool:
                            var160 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var48):
                            if (var48 != hl.types.ArrayBase) {
                                if (var48 != String) {
                                    var160 = 0.0;
                                } else {
                                    if (propsPower == null) {
                                        var57 = null;
                                    } else {
                                        var57 = Std.string(propsPower);
                                    }
                                    var160 = cast(Std.parseInt("0x" + var57.substr(1, 999)), Int);
                                }
                            } else {
                                var51 = propsPower;
                                if (var51.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var176 = var51[0];
                                        if (null == null) {
                                            var184 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var189 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var189;
                                            var184 = 0.9 + ((Std.int(var189) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var201 = var176 * var184;
                                        if (Type.typeof(var51[0]) == Type.ValueType.TInt) {
                                            var214 = Std.int((var201 > 0.0 ? var201 + 0.5 : (var201 < 0.0 ? var201 - 0.5 : 0.0)));
                                        } else {
                                            var214 = var201;
                                        }
                                        var160 = var214;
                                    } else {
                                        var160 = var51[0];
                                    }
                                } else {
                                    if (false) {
                                        var160 = (var51[0] + var51[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var232 = var51[0];
                                            var160 = var232 + Math.random() * (var51[1] - var232);
                                        } else {
                                            var248 = var51[0];
                                            var256 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var256;
                                            var160 = var248 + ((Std.int(var256) & 1073741823) : Int) % 10007 / 10007.0 * (var51[1] - var248);
                                        }
                                    }
                                }
                            }
                        default:
                            var160 = 0.0;
                    }
                }
                damages = Const.scaleHeroValueToTier(var160, (cast this.parent : en.Hero).getRelevantPerkTier(inf.id));
                a = tool.atk.AttackUtils.createFromHero(null, damages, 1);
                a.dmgType = DamageType.ExtraDamage;
                tool.atk.AttackUtils.hit(a, target);
                targetCd2 = target.cd;
                var302 = Math.ffloor(99999.0 * target.cd.baseFps * 1000.0) / 1000.0;
                get3 = targetCd2.fastCheck.get(-1763704832);
                if (get3 == null || var302 >= get3.frames || !false) {
                    if (var302 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            targetCd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            targetCd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var302;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(-1763704832, var302);
                            targetCd2.fastCheck.set(-1763704832, cdInst2);
                            targetCd2.cdList.push(cdInst2);
                        }
                    }
                }
            }
        }
        if ((cast this.parent : en.Hero).affects[108].length > 0 && !(cast this.parent : en.Hero).cd.fastCheck.exists(-1778384896)) {
            a = tool.atk.AttackUtils.createFromHero(null, (cast this.parent : en.Hero).getHighestAffectValue(108), 1);
            a.dmgType = DamageType.ExtraDamage;
            tool.atk.AttackUtils.hit(a, target);
            (cast this.parent : en.Hero).removeAllAffects(108);
        }
        if (atk.hasTag(17) && (atk.carrier != null || atk.hasTag(14))) {
            if ((cast this.parent : en.Hero).affects[122].length > 0 && targetIsMob && !atk.hasTag(12)) {
                a = tool.atk.AttackUtils.createFromHero(null, (cast this.parent : en.Hero).getHighestAffectValue(122), 1);
                a.dmgType = DamageType.ExtraDamage;
                tool.atk.AttackUtils.hit(a, target);
                if (!(cast this.parent : en.Hero).delayer.hasId("removeActiveRangedDmgBuff")) {
                    (cast this.parent : en.Hero).delayer.addF("removeActiveRangedDmgBuff", () -> (cast this.parent : en.Hero).removeAllAffects(122), 1.0);
                }
            }
        }
        if ((cast this.parent : en.Hero).affects[95].length > 0) {
            a = tool.atk.AttackUtils.createFromHero(null, (cast this.parent : en.Hero).getHighestAffectValue(95) * atk.finalDmg, 1);
            a.dmgType = DamageType.ExtraDamage;
            tool.atk.AttackUtils.hit(a, target);
        }
    }

    public function applyNetworkingPerk(atk: tool.atk.AttackData, target: Entity): Void {
        if (!atk.hasTag(20) && (atk.carrier != null || atk.hasTag(14)) && atk.hasTag(17) && atk.isSuccess() && Std.is(target, en.Mob) && target._targetable && (cast this.parent : en.Hero).isOpponent(target) && (cast this.parent : en.Hero).inventory.hasItem("P_ShareDamage")) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get("P_ShareDamage");
            if (atk.carrier != null || atk.hasTag(14)) {
                target.setAffectS(87, cast(inf.props.duration, Float), 0.0, null);
            }
        }
    }
}

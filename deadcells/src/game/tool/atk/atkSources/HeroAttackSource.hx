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
            var var31: Entity;
            var var38: Int;
            var var41: Entity;
            if (this.parent.affects[48].length > 0) {
                if (this.parent.affects[123].length > 0) {
                    this.invisibilityDmgBonus = this.parent.getHighestAffectValue(123);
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
            this.parent.onInvisibilityBreakingAction();
        }
    }

    public override function computeBonusMul(atk: tool.atk.AttackData, target: Entity): Float {
        var dmgBonusMul: Float = super.computeBonusMul(atk, target);
        if (this.parent.affects[52].length > 0) {
            dmgBonusMul += cast((cast Data.affix.byId.get("DeployedDmg") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
        }
        if (this.parent.affects[51].length > 0) {
            dmgBonusMul += cast((cast Data.item.byId.get("HeavyTurret") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.prct, Float);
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
            var var114: Dynamic = cast((cast Data.affix.byId.get("GoldDamageBuff") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float) * this.parent._level.game.data.money / 100.0;
            var var117: Float;
            if (var114 == null) {
                var117 = 0.0;
            } else {
                var typeof2: Type.ValueType;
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
                                var var47: String = (var114 == null ? null : Std.string(var114));
                                var117 = cast(Std.parseInt("0x" + var47.substr(1, 999)), Int);
                            }
                        } else {
                            var var37: Array<Float>;
                            var37 = var114;
                            if (var37.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var var133: Float;
                                    var133 = var37[0];
                                    var var40: Float;
                                    if (null == null) {
                                        var40 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var143: Float;
                                        var143 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var143;
                                        var40 = 0.9 + ((Std.int(var143) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var155: Float;
                                    var155 = var133 * var40;
                                    var var168: Float = (Type.typeof(var37[0]) == Type.ValueType.TInt ? Std.int((var155 > 0.0 ? var155 + 0.5 : (var155 < 0.0 ? var155 - 0.5 : 0.0))) : var155);
                                    var117 = var168;
                                } else {
                                    var117 = var37[0];
                                }
                            } else {
                                if (false) {
                                    var117 = (var37[0] + var37[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var var186: Float;
                                        var186 = var37[0];
                                        var117 = var186 + Math.random() * (var37[1] - var186);
                                    } else {
                                        var var202: Float;
                                        var202 = var37[0];
                                        var var210: Float;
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
        if (this.parent.affects[135].length > 0) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; } = Data.affix.byId.get("MobiusString");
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
        var var57: Float;
        var var58: Float;
        var var65: Float;
        var var78: Float;
        var isCloseRange: Bool;
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var106: Float;
        var var130: Bool;
        var var37: Int;
        var dmgBonusMulPerks: Array<Float> = [1.0];
        var applyMutationDmgMult: ((String, Int) -> Void) = (this_, itemKind) -> {
        var length2: Int = this.parent.affects[itemKind].length;
        if (length2 > 0) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get(this_);
            var scale: Float = cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * this.parent.getRelevantPerkTier(this_);
            var var22: Array<Float> = dmgBonusMulPerks;
            var22[0] = var22[0] + scale;
        }
        return;
    };
        var applyStackMutationDmgMult: ((String, Int) -> Void) = (this_, itemKind) -> {
        var length2: Int = this.parent.affects[itemKind].length;
        if (length2 > 0) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get(this_);
            var scale: Float = (cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * this.parent.getRelevantPerkTier(this_)) * this.parent.countAffect(itemKind);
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
            var parent2: en.Hero = this.parent;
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
        if (this.parent.inventory.hasItem("P_DmgNearRanged") && (atk.carrier != null || atk.hasTag(14)) && isCloseRange) {
            inf = Data.item.byId.get("P_DmgNearRanged");
            var prct: Float = cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * this.parent.getRelevantPerkTier("P_DmgNearRanged");
            var commonPropsScaledValueCap: Float = cast(inf.commonProps.scaledValueCap, Float);
            if (prct < commonPropsScaledValueCap) {
                var106 = prct;
            } else {
                var106 = commonPropsScaledValueCap;
            }
            prct = var106;
            dmgBonusMulPerks[0] = dmgBonusMulPerks[0] + prct;
        }
        if (this.parent.inventory.hasItem("P_DemonicForce")) {
            var parent3: en.Hero = this.parent;
            var130 = parent3.affects[32].length > 0 || parent3.hasWeaponEquipped("EvilSword") || parent3.hasWeaponEquippedInBackpack("EvilSword");
        } else {
            var130 = false;
        }
        if (var130) {
            inf = Data.item.byId.get("P_DemonicForce");
            var var140: Int = this.parent.curseCounter - 1;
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
        var dmgBonusMulAspect: Float = 1.0;
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
            dmgBonusMulAspect += ((pr.Level.inlineL41(this.parent._level.entitiesByClass, 48197) : Array<en.Pet>).length + (pr.Level.inlineL41(this.parent._level.entitiesByClass, 35936) : Array<en.pet.PetMob>).length) * cast(inf.props.prct, Float) + (pr.Level.inlineL41(this.parent._level.entitiesByClass, 43454) : Array<en.mob.S_HeroWorm>).length * cast(inf.props.prct2, Float);
        }
        var var143: Bool;
        if (this.parent.inventory.hasItem("ASP_Damned")) {
            var parent2: en.Hero = this.parent;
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
        var dmgScaledAdd: Float = super.computeBonusAdd(atk, target);
        if (this.parent.inventory.hasItem("P_SuperParry")) {
            if (!atk.hasTag(13)) {
                if (atk.carrier != null) {
                    var var22: Entity = (atk.carrier != null ? atk.carrier : atk.source);
                    if (Std.is(var22, en.bu.CounteredBullet)) {
                        dmgScaledAdd += Const.scaleHeroValueToTier((cast Data.item.byId.get("P_SuperParry") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.power, this.parent.getRelevantPerkTier("P_SuperParry"));
                    }
                }
            } else {
                dmgScaledAdd += Const.scaleHeroValueToTier((cast Data.item.byId.get("P_SuperParry") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.power, this.parent.getRelevantPerkTier("P_SuperParry"));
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
        var inf1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var maxLife: Int;
        if (targetIsMob && atk.hasTag(25)) {
            if ((atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && atk.hasAffix("CounterAttack")) {
                var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
                inf = Data.affix.byId.get("CounterAttack");
                this.parent.setAffectS(50, cast(inf.props.duration, Float));
            }
            if (this.parent.inventory.hasItem("P_DmgParry")) {
                inf1 = Data.item.byId.get("P_DmgParry");
                var propsPower: Dynamic;
                propsPower = inf1.props.power;
                var var100: Float;
                if (propsPower == null) {
                    var100 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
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
                                    var var46: String;
                                    if (propsPower == null) {
                                        var46 = null;
                                    } else {
                                        var46 = Std.string(propsPower);
                                    }
                                    var100 = cast(Std.parseInt("0x" + var46.substr(1, 999)), Int);
                                }
                            } else {
                                var var35: Array<Float>;
                                var35 = propsPower;
                                if (var35.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var115: Float;
                                        var115 = var35[0];
                                        var var39: Float;
                                        var var40: Float;
                                        if (null == null) {
                                            var39 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var40 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var40;
                                            var39 = 0.9 + ((Std.int(var40) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var40 = var115 * var39;
                                        var var145: Float;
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
                                            var var163: Float;
                                            var163 = var35[0];
                                            var100 = var163 + Math.random() * (var35[1] - var163);
                                        } else {
                                            var var178: Float;
                                            var178 = var35[0];
                                            var var184: Float;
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
                var dmg: Float;
                dmg = Const.scaleHeroValueToTier(var100, this.parent.getRelevantPerkTier(inf1.id));
                this.parent.setAffectS(108, cast(inf1.props.duration, Float), dmg, null);
                var cd2: tool.Cooldown;
                cd2 = this.parent.cd;
                cd2._setF(-1778384896, 1.0, false);
            }
            inf1 = Data.item.byId.get("P_HealOnParry");
            var var303: Bool;
            if (!atk.hasTag(18) && (atk.source == null || atk.carrier != null || atk.hasTag(14) || atk.hasTag(29)) || (cast target : en.Mob).isTrashMob() || !this.parent.inventory.hasItem("P_HealOnParry")) {
                var303 = false;
            } else {
                var cd3: tool.Cooldown;
                cd3 = this.parent.cd;
                var var270: Int;
                var270 = -1776287744 | (target.__uid & 2097151);
                var var277: Float;
                var277 = cast(inf1.props.duration, Float) * this.parent.cd.baseFps;
                var var280: Bool;
                if (cd3.fastCheck.exists(var270)) {
                    var280 = true;
                } else {
                    cd3._setF(var270, var277, false);
                    var280 = false;
                }
                var303 = !var280;
            }
            if (var303) {
                var propsPrct: Null<Float>;
                propsPrct = inf1.props.prct;
                var var310: Float;
                if (propsPrct == null) {
                    var310 = 0.0;
                } else {
                    var typeof3: Type.ValueType;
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
                                    var var437: String;
                                    if (propsPrct == null) {
                                        var437 = null;
                                    } else {
                                        var437 = Std.string(propsPrct);
                                    }
                                    var310 = cast(Std.parseInt("0x" + var437.substr(1, 999)), Int);
                                }
                            } else {
                                var var321: Array<Float>;
                                var321 = cast cast propsPrct;
                                if (var321.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var334: Float;
                                        var334 = var321[0];
                                        var var343: Float;
                                        if (null == null) {
                                            var343 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var348: Float;
                                            var348 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var348;
                                            var343 = 0.9 + ((Std.int(var348) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var360: Float;
                                        var360 = var334 * var343;
                                        var var376: Float;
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
                                            var var394: Float;
                                            var394 = var321[0];
                                            var310 = var394 + Math.random() * (var321[1] - var394);
                                        } else {
                                            var var410: Float;
                                            var410 = var321[0];
                                            var var418: Float;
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
                var scaleValueToTier2: Float;
                scaleValueToTier2 = Const.scaleValueToTier(var310, this.parent.getRelevantPerkTier(inf1.id), cast(inf1.commonProps.customScaling, Float));
                var commonPropsScaledValueCap: Float;
                commonPropsScaledValueCap = cast(inf1.commonProps.scaledValueCap, Float);
                var pct: Float;
                if (scaleValueToTier2 < commonPropsScaledValueCap) {
                    pct = scaleValueToTier2;
                } else {
                    pct = commonPropsScaledValueCap;
                }
                if (this.parent.inventory.hasItem("P_Health")) {
                    pct = 0.0;
                }
                var parent2: en.Hero;
                parent2 = this.parent;
                var var468: Float;
                var468 = this.parent.maxLife * pct;
                var var475: Int;
                if (var468 > 0.0) {
                    var var472: Int;
                    var472 = Std.int(var468 + 0.5);
                    var475 = (var472 < var468 ? var472 + 1 : var472);
                } else {
                    if (var468 < 0.0) {
                        var var479: Int;
                        var479 = Std.int(var468 - 0.5);
                        var475 = (var479 < var468 ? var479 + 1 : var479);
                    } else {
                        var475 = 0;
                    }
                }
                new pow.Heal(parent2, var475, cast 1, 0.2);
            }
            if (this.parent.inventory.hasItem("P_CDR_Parry")) {
                inf1 = Data.item.byId.get("P_CDR_Parry");
                var parent3: en.Hero;
                parent3 = this.parent;
                var relevantPerkTier: Int;
                relevantPerkTier = this.parent.getRelevantPerkTier(inf1.id);
                var var506: Float;
                if (inf1.commonProps.scaledValueCap == null) {
                    var506 = 999.0;
                } else {
                    var506 = cast(inf1.commonProps.scaledValueCap, Float);
                }
                var var519: Float;
                var519 = cast(inf1.commonProps.actcdr, Float) + (relevantPerkTier - 1) * cast(inf1.commonProps.actcdrIncPerTier, Float);
                var var520: Float;
                if (var519 < var506) {
                    var520 = var519;
                } else {
                    var520 = var506;
                }
                parent3.reduceAllActiveCooldowns(var520);
            }
            this.parent.onPerfectParry(atk);
        }
        if (this.parent.inventory.hasItem("P_CDR_Crit") && atk.hitResult == HitResult.Critical && targetIsMob && !this.parent.cd.fastCheck.exists(-1774190592)) {
            inf1 = Data.item.byId.get("P_CDR_Crit");
            var cd4: tool.Cooldown = this.parent.cd;
            cd4._setF(-1774190592, cast(inf1.props.effectCD, Float) * this.parent.cd.baseFps, false);
            var parent4: en.Hero = this.parent;
            var relevantPerkTier2: Int = this.parent.getRelevantPerkTier(inf1.id);
            var var582: Float;
            if (inf1.commonProps.scaledValueCap == null) {
                var582 = 999.0;
            } else {
                var582 = cast(inf1.commonProps.scaledValueCap, Float);
            }
            var var595: Float = cast(inf1.commonProps.actcdr, Float) + (relevantPerkTier2 - 1) * cast(inf1.commonProps.actcdrIncPerTier, Float);
            var var596: Float;
            if (var595 < var582) {
                var596 = var595;
            } else {
                var596 = var582;
            }
            parent4.reduceAllActiveCooldowns(var596);
        }
        if (!this.parent.inventory.hasItem("P_Health")) {
            var var617: Bool;
            if (atk.hasAffix("Leech") && (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && targetIsMob) {
                var parent5: en.Hero;
                parent5 = this.parent;
                var617 = parent5.life > 0 && !parent5.destroyed;
            } else {
                var617 = false;
            }
            var a: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
            if (var617 && !this.parent.cd.fastCheck.exists(-1772093440) && atk.hitResult != HitResult.Block) {
                a = Data.affix.byId.get("Leech");
                var parent6: en.Hero;
                parent6 = this.parent;
                var var640: Float;
                var640 = cast(a.props.prct, Float) * this.parent.maxLife;
                var var648: Int;
                if (var640 > 0.0) {
                    var var644: Int;
                    var644 = Std.int(var640 + 0.5);
                    var648 = (var644 < var640 ? var644 + 1 : var644);
                } else {
                    if (var640 < 0.0) {
                        var var652: Int;
                        var652 = Std.int(var640 - 0.5);
                        var648 = (var652 < var640 ? var652 + 1 : var652);
                    } else {
                        var648 = 0;
                    }
                }
                parent6.heal(var648);
                var cd5: tool.Cooldown;
                cd5 = this.parent.cd;
                cd5._setF(-1772093440, cast(a.props.coolDown, Float) * this.parent.cd.baseFps, false);
            }
            var var714: Bool;
            if (this.parent.affects[78].length > 0 && (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && targetIsMob) {
                var parent7: en.Hero;
                parent7 = this.parent;
                var714 = parent7.life > 0 && !parent7.destroyed;
            } else {
                var714 = false;
            }
            if (var714 && !this.parent.cd.fastCheck.exists(-1769996288) && atk.hitResult != HitResult.Block) {
                var itemStat: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                itemStat = Data.item.byId.get("LeechBuff");
                a = Data.affix.byId.get("Leech");
                if (atk.sourceWeapon != null && atk.sourceWeapon.item != null && atk.sourceWeapon.item.hasTag("HeavyWeapon")) {
                    var parent8: en.Hero;
                    parent8 = this.parent;
                    var var747: Float;
                    var747 = cast(itemStat.props.prct3, Float) * this.parent.maxLife;
                    var var755: Int;
                    if (var747 > 0.0) {
                        var var751: Int;
                        var751 = Std.int(var747 + 0.5);
                        var755 = (var751 < var747 ? var751 + 1 : var751);
                    } else {
                        if (var747 < 0.0) {
                            var var759: Int;
                            var759 = Std.int(var747 - 0.5);
                            var755 = (var759 < var747 ? var759 + 1 : var759);
                        } else {
                            var755 = 0;
                        }
                    }
                    parent8.heal(var755);
                } else {
                    var parent9: en.Hero;
                    parent9 = this.parent;
                    var var773: Float;
                    var773 = cast(itemStat.props.prct2, Float) * this.parent.maxLife;
                    var var781: Int;
                    if (var773 > 0.0) {
                        var var777: Int;
                        var777 = Std.int(var773 + 0.5);
                        var781 = (var777 < var773 ? var777 + 1 : var777);
                    } else {
                        if (var773 < 0.0) {
                            var var785: Int;
                            var785 = Std.int(var773 - 0.5);
                            var781 = (var785 < var773 ? var785 + 1 : var785);
                        } else {
                            var781 = 0;
                        }
                    }
                    parent9.heal(var781);
                }
                var cd6: tool.Cooldown;
                cd6 = this.parent.cd;
                cd6._setF(-1769996288, cast(a.props.coolDown, Float) * this.parent.cd.baseFps, false);
            }
            var var840: Bool;
            if (atk.hasAffix("HealMidLife") && (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && targetIsMob) {
                var parent10: en.Hero;
                parent10 = this.parent;
                var840 = parent10.life > 0 && !parent10.destroyed;
            } else {
                var840 = false;
            }
            if (var840 && !this.parent.cd.fastCheck.exists(-1772093440) && atk.hitResult != HitResult.Block) {
                a = Data.affix.byId.get("HealMidLife");
                var var861: Float;
                var861 = this.parent.maxLife * cast(a.props.prct2, Float);
                var var864: Int;
                if (var861 >= 0.0) {
                    var864 = Std.int(var861);
                } else {
                    var var865: Int;
                    var865 = Std.int(var861);
                    var864 = (var861 == var865 ? var865 : var865 - 1);
                }
                maxLife = var864 - 1;
                var var877: Float;
                var877 = cast(a.props.prct, Float) * this.parent.maxLife;
                var var883: Int;
                if (var877 > 0.0) {
                    var var881: Int;
                    var881 = Std.int(var877 + 0.5);
                    var883 = (var881 < var877 ? var881 + 1 : var881);
                } else {
                    if (var877 < 0.0) {
                        var var887: Int;
                        var887 = Std.int(var877 - 0.5);
                        var883 = (var887 < var877 ? var887 + 1 : var887);
                    } else {
                        var883 = 0;
                    }
                }
                var var895: Int;
                var895 = maxLife - this.parent.life;
                var var897: Int;
                var897 = (var895 > 0 ? var895 : 0);
                var heal1001: Int;
                if (var883 < var897) {
                    heal1001 = var883;
                } else {
                    heal1001 = var897;
                }
                this.parent.heal(heal1001);
                var cd7: tool.Cooldown;
                cd7 = this.parent.cd;
                cd7._setF(-1772093440, cast(a.props.coolDown, Float) * this.parent.cd.baseFps, false);
            }
        }
        if (atk.isSuccess() && (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29))) {
            var cd8: tool.Cooldown = this.parent.cd;
            cd8._setF(1090519040, this.parent.cd.baseFps, false);
        }
        if (atk.isSuccess() && atk.hitResult == HitResult.Critical && atk.hasAffix("RunSpeedOnCrit")) {
            this.parent.setAffectS(71, cast((cast Data.affix.byId.get("RunSpeedOnCrit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration, Float));
        }
        var isCloseRange: Bool;
        if (!atk.hasTag(18) && (atk.source == null || atk.carrier != null || atk.hasTag(14) || atk.hasTag(29))) {
            var parent11: en.Hero = this.parent;
            var var1003: Float;
            if (target == null) {
                var1003 = 99999.0;
            } else {
                var var1005: Float;
                if (target == null) {
                    var1005 = 99999.0;
                } else {
                    var var1015: Float;
                    var1015 = parent11.cx + parent11.xr - (target.cx + target.xr);
                    var var1029: Float;
                    var1029 = parent11.cy + parent11.yr - 0.020833333333333332 * parent11.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                    var1005 = var1015 * var1015 + var1029 * var1029;
                }
                var1003 = Math.sqrt(var1005);
            }
            isCloseRange = var1003 <= (cast 4);
        } else {
            isCloseRange = true;
        }
        var targetIsLocked: Bool;
        if (target.affects[15].length <= 0) {
            if (target.affects[8].length <= 0) {
                targetIsLocked = target.affects[23].length > 0 || target.affects[133].length > 0;
            } else {
                targetIsLocked = true;
            }
        } else {
            targetIsLocked = true;
        }
        if (this.parent.inventory.hasItem("P_CDR_locked") && !this.parent.cd.fastCheck.exists(-1767899136) && targetIsMob && targetIsLocked && isCloseRange && atk.hasTag(17) && !atk.hasTag(13)) {
            inf1 = Data.item.byId.get("P_CDR_locked");
            var parent12: en.Hero = this.parent;
            var relevantPerkTier3: Int = this.parent.getRelevantPerkTier(inf1.id);
            var var1098: Float;
            if (inf1.commonProps.scaledValueCap == null) {
                var1098 = 999.0;
            } else {
                var1098 = cast(inf1.commonProps.scaledValueCap, Float);
            }
            var var1111: Float = cast(inf1.commonProps.actcdr, Float) + (relevantPerkTier3 - 1) * cast(inf1.commonProps.actcdrIncPerTier, Float);
            var var1112: Float;
            if (var1111 < var1098) {
                var1112 = var1111;
            } else {
                var1112 = var1098;
            }
            parent12.reduceAllActiveCooldowns(var1112);
            var cd9: tool.Cooldown = this.parent.cd;
            cd9._setF(-1767899136, cast(inf1.props.cooldown, Float) * this.parent.cd.baseFps, false);
        }
        if (atk.hasTag(1) && atk.finalDmg > 0 && targetIsMob) {
            var heroProps: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = this.parent.get_infos().props;
            var heal: Float = atk.finalDmg * heroProps.rallyPerHit;
            var var1162: Float = this.parent.maxLife * heroProps.rallyPerHitCap;
            var var3910: Float = (var1162 < heal ? var1162 : heal);
            var var3911: Float;
            if (this.parent.affects[28].length > 0) {
                heal = var3910 * (1.0 - heroProps.globalShieldRallyMalus);
                var3911 = heal;
            } else {
                var3911 = var3910;
            }
            var var1178: Int;
            if (var3911 >= 0.0) {
                var1178 = Std.int(var3911);
            } else {
                var var1179: Int;
                var1179 = Std.int(var3911);
                var1178 = (var3911 == var1179 ? var1179 : var1179 - 1);
            }
            var heal1: Int = Const.getIdealMobTier(var1178);
            var var1188: Float = this.parent.life + heal1;
            if (this.parent.curRally < var1188) {
                heal1 = Std.int(this.parent.curRally) - this.parent.life;
            }
            if (heal1 > 0) {
                if (ui.Console.ME.flags.exists("rally")) {
                    ui.Console.ME.log("Rally heal=+" + heal1 + " HP", 8453888);
                }
                this.parent.heal(heal1);
            }
        }
        this.applyNetworkingPerk(atk, target);
        if (atk.dmgType != DamageType.ExtraDamage && atk.isSuccess() && !atk.hasTag(27) && !atk.hasTag(29) && !atk.hasTag(20)) {
            this.extraDamageEffects(atk, target);
        }
    }

    public function extraDamageEffects(atk: tool.atk.AttackData, target: Entity): Void {
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var f: Float;
        var var77: Float;
        var var28: Float;
        var targetCd: tool.Cooldown;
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
        var targetIsMob: Bool = Std.is(target, en.Mob);
        if (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) {
            if (this.parent.inventory.hasItem("P_Bleed") && !target.cd.fastCheck.exists(-1765801984)) {
                inf = Data.item.byId.get("P_Bleed");
                f = target.getDiminishingFactor(36, Std.int(cast(inf.props.count, Int) * 0.66), cast(inf.props.count, Int), null);
                var77 = cast(inf.props.duration, Float) * (0.2 + 0.8 * f);
                var28 = Const.scaleHeroValueToTier(inf.props.dps, atk.sourceTier);
                var28 *= atk.dmgMultiplier;
                target.setAffectS(89, var77, var28, null);
                targetCd = target.cd;
                targetCd._setF(-1765801984, cast(inf.props.effectCD, Float) * target.cd.baseFps, false);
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
            if (!atk.hasTag(13) && this.parent.inventory.countItemKind("P_DmgFirstHit") > 0 && !atk.hasTag(12) && targetIsMob && !target.cd.fastCheck.exists(-1763704832)) {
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
                damages = Const.scaleHeroValueToTier(var160, this.parent.getRelevantPerkTier(inf.id));
                a = tool.atk.AttackUtils.createFromHero(null, damages, 1);
                a.dmgType = DamageType.ExtraDamage;
                tool.atk.AttackUtils.hit(a, target);
                targetCd2 = target.cd;
                targetCd2._setF(-1763704832, 99999.0 * target.cd.baseFps, false);
            }
        }
        if (this.parent.affects[108].length > 0 && !this.parent.cd.fastCheck.exists(-1778384896)) {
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
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get("P_ShareDamage");
            if (atk.carrier != null || atk.hasTag(14)) {
                target.setAffectS(87, cast(inf.props.duration, Float));
            }
        }
    }
}
